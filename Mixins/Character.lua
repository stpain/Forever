

local addonName, addon = ...;

local Character = {};

function Character:GetName(format)
    if (format == "chat") then
        local name = string.gsub(self.data.name, "-", " ");
        return name;
    elseif (format == "colourized") then
        local _, class = GetClassInfo(self.data.classID);
        if class then
            local name = string.gsub(self.data.name, "-", " ");
            return RAID_CLASS_COLORS[class]:WrapTextInColorCode(name);
        end
    end
    return self.data.name;
end

function Character:SetName(name)
    local isNew = false;
    if (self.data.name ~= name) then
        isNew = true;
    end
    self.data.name = name;
    if (isNew == true) then
        addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Character_OnChanged);
    end
end

function Character:SetGuild(guild)
    self.data.guild = guild;
end

function Character:GetGuild()
    return self.data.guild;
end

function Character:SetResting(isResting)
    self.data.isResting = isResting;
    --print("Character > ", tostring(self.data.isResting));
    addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Character_OnChanged);
end

function Character:GetResting()
    return self.data.isResting;
end

function Character:GetSex()
    return self.data.sex;
end

function Character:SetSex(sex)
    local isNew = false;
    if (self.data.sex ~= sex) then
        isNew = true;
    end
    self.data.sex = sex;
    if (isNew == true) then
        addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Character_OnChanged);
    end
end

function Character:GetRaceID()
    return self.data.raceID;
end

function Character:SetRaceID(raceID)
    local isNew = false;
    if (self.data.raceID ~= raceID) then
        isNew = true;
    end
    self.data.raceID = raceID;
    if (isNew == true) then
        addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Character_OnChanged);
    end
end

function Character:GetFaction(returnAtlas)
    if (returnAtlas == true) then
        --return (self.data.faction == 1) and "UI-HUD-UnitFrame-SmallCircle-Horde" or "UI-HUD-UnitFrame-SmallCircle-Alliance";
        return (self.data.faction == "Horde") and "questlog-questtypeicon-horde" or "questlog-questtypeicon-alliance";
    else
        return self.data.faction;
    end
end

function Character:SetFaction(faction)
    local isNew = false;
    if (self.data.faction ~= faction) then
        isNew = true;
    end
    self.data.faction = faction;
    if (isNew == true) then
        addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Character_OnChanged);
    end
end

function Character:GetClassID()
    return self.data.classID;
end

function Character:SetClassID(classID)
    local isNew = false;
    if (self.data.classID ~= classID) then
        isNew = true;
    end
    self.data.classID = classID;
    if (isNew == true) then
        addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Character_OnChanged);
    end
end

function Character:GetLevel()
    return self.data.level;
end

function Character:SetLevel(level)
    local isNew = false;
    if (self.data.level ~= level) then
        isNew = true;
    end
    self.data.level = level;
    if (isNew == true) then
        addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Character_OnChanged);
    end
end

function Character:GetMoney()
    return self.data.money;
end

function Character:SetMoney(money)
    local isNew = false;
    if (self.data.money ~= money) then
        isNew = true;
    end
    self.data.money = money;
    if (isNew == true) then
        addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Character_OnChanged);
    end
end

function Character:SetLoginTime(time)
    local isNew = false;
    if (self.data.loginTime ~= time) then
        isNew = true;
    end
    self.data.loginTime = time;
    if (isNew == true) then
        addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Character_OnChanged);
    end
end

function Character:SetWellRestedRank(rank)
    local isNew = false;
    if (self.data.wellRestedRank ~= rank) then
        isNew = true;
    end
    self.data.wellRestedRank = rank;
    if (isNew == true) then
        addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Character_OnChanged);
    end
end

function Character:GetWellRestedRank()
    return self.data.wellRestedRank or 0;
end

function Character:CalculateRestedXP()
    local isRested = self:GetResting();
    local xp, maxXP = self:GetXP();
    local logoutTime = self:GetLogoutTime();

    if logoutTime == 0 then
        return self:GetExhaustion();
    end

    local elapsed = math.max(0, GetServerTime() - logoutTime);
    local interval = isRested and 28800 or 115200;
    local multiplier = 1 + (self:GetWellRestedRank() * 0.04);

    local restedXP = (elapsed / interval) * (maxXP * 0.05) * multiplier;

    local previousExhaustionXP = self:GetExhaustion();
    restedXP = restedXP + previousExhaustionXP;

    return math.floor(math.min(restedXP, maxXP * 1.5));
end

function Character:GetLogoutTime()
    return self.data.logoutTime or 0;
end

function Character:SetLogoutTime(time)
    local isNew = false;
    if (self.data.logoutTime ~= time) then
        isNew = true;
    end
    self.data.logoutTime = time;
    if (isNew == true) then
        addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Character_OnChanged);
    end
end

function Character:GetLoginTime()
    return self.data.loginTime or 0;
end

function Character:WipeProfession(slot)
    self.data[slot] = nil;
    self.data[string.format("%sRecipes", slot)] = nil;
    addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Character_OnChanged);
end

function Character:SetProfession(slot, data)
    --1=name 3=skillLevel 4=maxSkillLevel
    local isNew = false;
    if (self.data[slot] == nil) then
        isNew = true;
    end
    if (self.data[slot] ~= nil) then
        if (self.data[slot][1] ~= data[1]) or (self.data[slot][3] ~= data[3]) or (self.data[slot][4] ~= data[4]) then
            isNew = true;
        end
    end
    --print("[Character:SetProfession]", slot, data[1], tostring(isNew));
    self.data[slot] = data;
    if (isNew == true) then
        addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Character_OnChanged);
    end
end

function Character:GetProfession(slot)
    return self.data[slot] or {};
end

function Character:GetProfessionID(slot)
    if self.data[slot] then
        return self.data[slot][7] or nil;
    end
end

function Character:GetProfessionKey(professionID)
    local keys = { "prof1", "prof2", "cooking", "fishing", "firstAid" };
    for _, key in ipairs(keys) do
        if self.data[key] and self.data[key][7] and (self.data[key][7] == professionID) then
            return key;
        end
    end
end

-- function Character:AddRecipe(slot, recipe)
--     if self.data[slot]
-- end

function Character:SetProfessionRecipes(slot, recipes)
    local isNew = false;
    local key = string.format("%sRecipes", slot);
    if self.data[key] and (#self.data[key] ~= #recipes) then
        isNew = true;
    end
    self.data[key] = recipes;
    if (isNew == true) then
        addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Character_OnChanged);
    end
end

function Character:GetProfessionRecipeIDs(slot)
    local key = string.format("%sRecipes", slot);
    return self.data[key] or {};
end

function Character:HasRecipe(recipeID)
    local keys = { "prof1Recipes", "prof2Recipes", "cookingRecipes", "fishingRecipes", "firstAidRecipes" };
    for _, key in ipairs(keys) do
        if self.data[key] then
            -- for _, _recipeID in ipairs(self.data[key]) do

            -- end
            if tContains(self.data[key], recipeID) then
                return true;
            end
        end
    end
    return false;
end

function Character:SetXP(xp, xpMax)
    local isNew = false;
    if (self.data.xp ~= xp) then
        isNew = true;
    end
    self.data.xp = xp;
    self.data.xpMax = xpMax;
    if (isNew == true) then
        addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Character_OnChanged);
    end
end

function Character:GetXP()
    return self.data.xp, self.data.xpMax;
end

function Character:SetExhaustion(exhaustion)
    self.data.exhaustion = exhaustion;
end

function Character:GetExhaustion()
    return self.data.exhaustion or 0;
end

function Character:SetHome(home)
    local isNew = false;
    if (self.data.home ~= home) then
        isNew = true;
    end
    self.data.home = home;
    if (isNew == true) then
        addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Character_OnChanged);
    end
end

function Character:GetHome()
    return self.data.home;
end

function Character:SetLocation(location)
    local isNew = false;
    if (self.data.location ~= location) then
        isNew = true;
    end
    self.data.location = location;
    if (isNew == true) then
        addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Character_OnChanged);
    end
end

function Character:GetLocation()
    return self.data.location;
end

function Character:SetEquipment(equipment, id)
    if self.data.equipment == nil then
        self.data.equipment = {};
    end
    self.data.equipment[id] = equipment;
end

function Character:GetEquipment(id)
    if self.data.equipment then
        return self.data.equipment[id] or {};
    end
    return {};
end

function Character:SetTransmog(transmog, id)
    if self.data.transmog == nil then
        self.data.transmog = {};
    end
    self.data.transmog[id] = transmog;
end

function Character:GetTransmog(id)
    if self.data.transmog then
        return self.data.transmog[id] or {};
    end
    return {};
end


--[[
    Only call this on the ActiveCharacter or logged-in Character
]]
function Character:CheckAttunements()

    if not self.data.attunements then
        self.data.attunements = {};
    end

    local data = addon.Data.Attunements;

    if (self.data.attunements.onyxia ~= true) then
        local drakeFireAmuletItemID = 16309;
        local hasAmulet = C_Item.GetItemCount(drakeFireAmuletItemID, true);
        if (hasAmulet == 1) then
            self.data.attunements.onyxia = true;
        else
            --loop the quest series to find which step hasn't been completed
            local faction = self:GetFaction()
            for _, questID in ipairs(data.Onyxia[faction]) do
                local isCompleted = C_QuestLog.IsQuestFlaggedCompleted(questID);
                if (isCompleted == false) then
                    self.data.attunements.onyxia = questID;
                end
            end
        end
    end

    local moltenCore = C_QuestLog.IsQuestFlaggedCompleted(data.MoltenCore);
    self.data.attunements.moltenCore = moltenCore;

    local bwl = C_QuestLog.IsQuestFlaggedCompleted(data.BlackwingLair);
    self.data.attunements.blackwingLair = bwl;

    --needs a default value
    self.data.attunements.naxxramas = false;
    for _, questID in ipairs(data.Naxxramas) do
        local isComplete = C_QuestLog.IsQuestFlaggedCompleted(questID);
        if (isComplete == true) then
            self.data.attunements.naxxramas = true;
        end
    end

    for key, itemID in pairs(data.Keys) do
        local hasItem = C_Item.GetItemCount(itemID);
        --local keyName = key:gsub("^%u", string.lower)
        self.data.attunements[key] = (hasItem == 1) and true or false;
    end

end

function Character:GetAttunements()
    return self.data.attunements or {};
end

function Character:SetPvpProgressionInfo(pvpProgressionInfo)
    self.data.pvpProgressionInfo = pvpProgressionInfo;
end

function Character:GetPvpProgressionInfo()
    return self.data.pvpProgressionInfo or {};
end






function Character:CreateFromData(data)
    return Mixin({data=data,}, self);
end

function Character:CreateEmpty()
    return Mixin({data={},}, self);
end


addon.Character = Character;










local Profile = {}

function Profile:SetName(name)
    self.data.name = name;
end

function Profile:GetName(format)
    if (format == "chat") then
        local name = string.gsub(self.data.name, "-", " ");
        return name;
    elseif (format == "colourized") then
        local _, class = GetClassInfo(self.data.classID);
        if class then
            local name = string.gsub(self.data.name, "-", " ");
            return RAID_CLASS_COLORS[class]:WrapTextInColorCode(name);
        end
    end
    return self.data.name;
end

function Profile:SetClass(classID)
    self.data.classID = classID;
end

function Profile:GetClass()
    return self.data.classID;
end

function Profile:SetRace(raceID)
    self.data.raceID = raceID;
end

function Profile:GetRace()
    return self.data.raceID;
end

function Profile:SetEquipment(equipment, id)
    if self.data.equipment == nil then
        self.data.equipment = {};
    end
    self.data.equipment[id] = equipment;
end

function Profile:GetEquipment(id)
    return self.data.equipment[id] or {};
end

function Profile:SetAppearances(appearances, id)
    if self.data.appearances == nil then
        self.data.appearances = {};
    end
    self.data.appearances[id] = appearances;
end

function Profile:GetAppearances(id)
    return self.data.appearances[id] or {};
end

function Profile:RequestData()
    
end

function Profile:SetData(data)
    self.data = data;
end



function Profile:CreateFromData(data)
    return Mixin({data=data,}, self);
end


addon.Profile = Profile;