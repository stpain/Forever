

local addonName, addon = ...;


local SavedVars = addon.SavedVars;

--move this later
addon.Api = {}

function addon.Api.ScanCurrentEquipment(unit)
    unit = unit or "player";
    local equipment = {};
    for slotID = INVSLOT_FIRST_EQUIPPED, INVSLOT_LAST_EQUIPPED do
        equipment[slotID] = GetInventoryItemLink(unit, slotID);
    end
    return equipment;
end

local TransmogSlot = Enum.TransmogOutfitSlot;

local TransmogSlots = {
    [INVSLOT_HEAD]     = TransmogSlot.Head,
    [INVSLOT_SHOULDER] = TransmogSlot.ShoulderRight,
    [INVSLOT_BACK]     = TransmogSlot.Back,
    [INVSLOT_CHEST]    = TransmogSlot.Chest,
    [INVSLOT_BODY]     = TransmogSlot.Body,
    [INVSLOT_TABARD]   = TransmogSlot.Tabard,
    [INVSLOT_WRIST]    = TransmogSlot.Wrist,
    [INVSLOT_HAND]     = TransmogSlot.Hand,
    [INVSLOT_WAIST]    = TransmogSlot.Waist,
    [INVSLOT_LEGS]     = TransmogSlot.Legs,
    [INVSLOT_FEET]     = TransmogSlot.Feet,
    [INVSLOT_MAINHAND] = TransmogSlot.WeaponMainHand,
    [INVSLOT_OFFHAND]  = TransmogSlot.WeaponOffHand,
    [INVSLOT_RANGED]   = TransmogSlot.WeaponRanged,
};

function addon.Api.ScanCurrentTransmog()
    local transmog = {};
    local activeOutfitID = C_TransmogOutfitInfo.GetActiveOutfitID();

    if not activeOutfitID or (activeOutfitID == 0) or C_TransmogOutfitInfo.IsEquippedGearOutfitDisplayed() then
        return transmog;
    end

    if C_TransmogOutfitInfo.HasPendingOutfitTransmogs() then
        return nil;
    end

    local viewedOutfitID = C_TransmogOutfitInfo.GetCurrentlyViewedOutfitID();

    if viewedOutfitID ~= activeOutfitID then
        C_TransmogOutfitInfo.ChangeViewedOutfit(activeOutfitID);
    end

    for slotID, slot in pairs(TransmogSlots) do
        local option = C_TransmogOutfitInfo.GetEquippedSlotOptionFromTransmogSlot(slot);
        local info = C_TransmogOutfitInfo.GetViewedOutfitSlotInfo(slot, Enum.TransmogType.Appearance, option);

        if info and info.isTransmogrified then
            transmog[slotID] = info.transmogID;
        end
    end

    if viewedOutfitID ~= activeOutfitID then
        C_TransmogOutfitInfo.ChangeViewedOutfit(viewedOutfitID);
    end

    return transmog;
end

function addon.Api.SetCroppedAtlas(texture, atlas)
    local info = C_Texture.GetAtlasInfo(atlas);

    if not info then
        return;
    end

    texture:SetAtlas(atlas);

    local atlasRatio = info.width / info.height;
    local frameRatio = texture:GetWidth() / texture:GetHeight();

    local left, right, top, bottom = 0, 1, 0, 1;

    if atlasRatio > frameRatio then
        local crop = (1 - frameRatio / atlasRatio) / 2;
        left = crop;
        right = 1 - crop;
    else
        local crop = (1 - atlasRatio / frameRatio) / 2;
        top = crop;
        bottom = 1 - crop;
    end

    texture:SetTexCoord(
        Lerp(info.leftTexCoord, info.rightTexCoord, left),
        Lerp(info.leftTexCoord, info.rightTexCoord, right),
        Lerp(info.topTexCoord, info.bottomTexCoord, top),
        Lerp(info.topTexCoord, info.bottomTexCoord, bottom)
    );
end

function addon.Api.FormatMoney(amount)
    local gold = math.floor(amount / 10000);
    local silver = math.floor(amount / 100) % 100;
    local copper = amount % 100;
    return string.format("%dg%ds%dc", gold, silver, copper);
end

local lastPrint = time();
function addon.Api.CheckChatSecrets()
    local isRestricted = C_ChatInfo.InChatMessagingLockdown()
    if (isRestricted == true) then
        if (lastPrint > (time() - 30)) then
            print(string.format("[%s] warning, secret values in use, some functionality has been paused.", addonName));
            lastPrint = time()
        end
    end
    return isRestricted;
end

function addon.Api.OpenTo(tabID)
    if ForeverTBDUI["Tab"..tabID] then
        ForeverTBDUI:OnTabSelected(ForeverTBDUI["Tab" .. tabID]);
        ForeverTBDUI:Show();
    end
end

function addon.Api.IsInGuild(unit)
    local guildName, guildRankName, guildRankIndex, realm = GetGuildInfo(unit)
    if (unit == "player") then
        if IsInGuild() then
            return guildName and true
        end
    else
        return guildName and true
    end
end

function addon.Api.GetLocation(formatCoords)
    local mapID = C_Map.GetBestMapForUnit("player");
    if (mapID) then
        local zone = C_Map.GetMapInfo(mapID);
        local position = C_Map.GetPlayerMapPosition(mapID, "player");
        if position then
            if (formatCoords == true) then
                return zone.name, string.format("%0.3f", position.x) * 100, string.format("%0.3f", position.y) * 100;
            else
                return zone.name, position.x, position.y;
            end

        else
            if IsInInstance() then
                local name, instanceType, difficultyID, difficultyName, maxPlayers, dynamicDifficulty, isDynamic, instanceID, instanceGroupSize, lfgDungeonID = GetInstanceInfo();
                if name and instanceID and (instanceType ~= "none") then
                    return name, 0, 0;
                end
            end
        end
    end
end

function addon.Api.GetServerGameTime()
    local nowTable = date("*t", C_DateAndTime.GetServerTimeLocal())
    local hour, minute = GetGameTime();
    nowTable.hour = hour;
    now = time(nowTable);
    return now;
end

function addon.Api.GenerateUnitProfileData(unit)

end

function addon.Api.GenerateCharacterProfileData(characterName)

    characterName = string.gsub(characterName, " ", "-")

    local name, level, classID, raceID, sex = "", 0, 0, 0, 0;
    local equipment, transmog, professions = {}, {}, {};
    local alts = {};
    local first, last = UnitName("player");
    local onlineCharacter = string.format("%s %s", first, last);

    local Character = SavedVars:FindCharacterByPredicate(function(character)
        return character.name == characterName;
    end)
    if Character == nil then
        return;
    else
        name = Character:GetName();
        level = Character:GetLevel();
        classID = Character:GetClassID();
        raceID = Character:GetRaceID();
        equipment = Character:GetEquipment("current");
        transmog = Character:GetTransmog("current");
        sex = Character:GetSex();

        for _, character in ipairs(addon.Characters) do
            local name = character:GetName();
            local classID = character:GetClassID();
            if (name ~= characterName) and (character:GetFaction() == Character:GetFaction()) and (character:GetGuild() == Character:GetGuild()) and (Character:GetGuild() ~= "") and (Character:GetGuild() ~= nil) then
                table.insert(alts, {
                    name = name,
                    classID = classID,
                });
            end
        end

        local prof1Data = Character:GetProfession("prof1");
        if prof1Data and prof1Data[3] and prof1Data[7] then
            local id = prof1Data[7];
            professions[id] = {};
            professions[id].level = prof1Data[3];
            professions[id].recipes = Character:GetProfessionRecipeIDs("prof1");
        end

        local prof2Data = Character:GetProfession("prof2");
        if prof2Data and prof2Data[3] and prof2Data[7] then
            local id = prof2Data[7];
            professions[id] = {};
            professions[id].level = prof2Data[3];
            professions[id].recipes = Character:GetProfessionRecipeIDs("prof2");
        end

        for _, prof in ipairs({ "fishing", "cooking", "firstAid" }) do
            local data = Character:GetProfession(prof);
            if data and data[3] and data[7] then
                local id = data[7];
                professions[id] = {};
                professions[id].level = data[3];
                professions[id].recipes = Character:GetProfessionRecipeIDs(prof);
            end
        end

        local attunements = Character:GetAttunements();

        local pvpProgressionInfo = Character:GetPvpProgressionInfo()

        local data = {
            name = name,
            level = level,
            classID = classID,
            raceID = raceID,
            sex = sex,
            equipment = equipment,
            transmog = transmog,
            professions = professions,
            alts = alts,
            onlineCharacter = onlineCharacter,
            attunements = attunements,
            pvpProgressionInfo = pvpProgressionInfo,
        }

        return data;
    end

end


--[[
    Generate a list of recipes that can be passed to the tradeskills tab
]]
function addon.Api.GetRecipeData(recipes)

    local temp = {}
    for _, id in ipairs(recipes) do
        temp[id] = true;
    end
    
    local ret = {};

    for professionID, data in pairs(addon.ProfessionData) do
        for categoryID, info in pairs(data.categories) do
            for _, recipe in ipairs(info.recipes) do
                if temp[recipe.recipeID] then
                    table.insert(ret, {
                        --recipeID = recipe.recipeID,
                        skillLineID = data.skillLineID,
                        professionID = professionID,
                        recipe = recipe,
                    })
                end
            end
        end
    end

    return ret;
end


function addon.Api.GetTalentDistribution()
    local configID = C_ClassTalents.GetActiveConfigID();
    local configInfo = C_Traits.GetConfigInfo(configID);
    local talents = {};

    if not configInfo then
        return talents;
    end

    for _, treeID in ipairs(configInfo.treeIDs) do
        local groups = C_Traits.GetGroupDisplayInfoByTreeID(treeID);
        local groupIDs = {};
        local pointsSpent = {};

        for _, group in ipairs(groups) do
            table.insert(groupIDs, group.groupID);
        end

        local currencyGroups = C_Traits.GetGroupCurrencyInfo(configID, groupIDs);

        for _, group in ipairs(currencyGroups or {}) do
            local spent = 0;

            for _, currency in ipairs(group.currencyInfos) do
                spent = spent + currency.spent;
            end

            pointsSpent[group.traitNodeGroupID] = spent;
        end

        for _, group in ipairs(groups) do
            -- table.insert(talents, {
            --     groupID = group.groupID,
            --     skillLineID = group.skillLineID,
            --     name = group.displayName,
            --     icon = group.icon,
            --     orderIndex = group.orderIndex,
            --     points = pointsSpent[group.groupID] or 0,
            -- });

            talents[group.orderIndex + 1] = pointsSpent[group.groupID] or 0;
        end
    end

    -- table.sort(talents, function(a, b)
    --     return a.orderIndex < b.orderIndex;
    -- end);

    return talents;
end

function addon.Api.GetPurchasedTalents()
    local configID = C_ClassTalents.GetActiveConfigID();
    local configInfo = C_Traits.GetConfigInfo(configID);
    local talents = {};

    if not configInfo then
        return talents;
    end

    for _, treeID in ipairs(configInfo.treeIDs) do
        for _, nodeID in ipairs(C_Traits.GetTreeNodes(treeID)) do
            local info = C_Traits.GetNodeInfo(configID, nodeID);

            if info and info.ranksPurchased > 0 then
                talents[nodeID] = info.ranksPurchased;
            end
        end
    end

    return talents;
end