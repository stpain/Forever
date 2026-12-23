

local addonName, addon = ...;

--addon.Characters = {};

local SavedVars = {};

local Defaults = {
    config = {},
    characters = {},
    interactions = {},
    whispers = {},
    --journal = {},
    minimap = {},
    professionRecipes = {},
    version = 0,
    profiles = {},
}

local DefaultsToDelete = {
    "journal",
    "searchData",
    "lastSpellSearchIndex",
}

local DefaultConfigOptions = {
    autoVendorJunk = {
        isNew = true,
        value = false,
    },
    disableInboxGold = {
        isNew = true,
        value = false,
    },
    displayRestedFlipbook = {
        isNew = true,
        value = true,
    },
    useServerTimeForJournal = {
        isNew = true,
        value = true,
    },
    addSendMailCharacterListButton = {
        isNew = true,
        value = true,
    },
    enableDisenchantingRecipeButton = {
        isNew = true,
        value = true,
    },
    guildChatMessageIdentityMessage = {
        isNew = true,
        value = "",
    },
}

local CharacterDefaults = {
    journal = {},
}

function SavedVars:Init(reset, isInitial)
    --ForeverTBDAccount = nil;
    if (reset == true) then
        ForeverTBDAccount = nil;
        addon.Characters = {};
    end
    if (ForeverTBDAccount == nil) then
        ForeverTBDAccount = {};
    end
    for k, v in pairs(Defaults) do
        if (ForeverTBDAccount[k] == nil) then
            ForeverTBDAccount[k] = v;
        end
    end
    for _, tableName in ipairs(DefaultsToDelete) do
        ForeverTBDAccount[tableName] = nil;
    end

    for opt, val in pairs(DefaultConfigOptions) do
        if (ForeverTBDAccount.config[opt] == nil) then
            ForeverTBDAccount.config[opt] = val;
        end
    end

    self.db = ForeverTBDAccount;

    if (reset == true) then
        ForeverTBDCharacter = nil;
    end
    if (ForeverTBDCharacter == nil) then
        ForeverTBDCharacter = {}
    end
    for k, v in pairs(CharacterDefaults) do
        if (ForeverTBDCharacter[k] == nil) then
            ForeverTBDCharacter[k] = v;
        end
    end

    self.characterDb = ForeverTBDCharacter;

    local version = C_AddOns.GetAddOnMetadata(addonName, "Version");
    version = tonumber(version);
    if self.db.version < version then
        self:RunUpdate(version);
        self.db.version = version;
    end

    self:LoadCharacters();

    --self:BuildProfessionRecipeSearchData()

    addon.CallbackRegistry:TriggerEvent(addon.Callbacks.SavedVars_OnInitialized, reset, isInitial);
end

function SavedVars:RunUpdate(version)

    print(string.format("[%s] Updating Saved Variables and Config.", addonName));

    --this should be safe to leave in for a couple of version just to check in case anyone missed an update
    for _, interaction in ipairs(self.db.interactions) do
        local firstName, surname, class = strsplit(":", interaction.playerInfo);
        if string.find(firstName, " ", nil, true) then
            local f, s = strsplit(" ", firstName);
            interaction.playerInfo = string.format("%s:%s:%s", f, surname, class);
        end
    end

    local configsSetAsSeen = {
        "guildChatMessageIdentityMessage",
    };
    for _, config in ipairs(configsSetAsSeen) do
        self:SetConfigSeen(config);
    end


    
    --anything that needs adjusting due to data changes
    --self.db is already set at this point

    --[[
        moving profession recipes into a single table source
        this is to remove duplicates on the character data table

        using a recipeID as a key so we can quickly retrieve the recipe
        data in the schematic mixin
    ]]
    -- local recipeIdsHandled = {};
    -- local recipesKeys = {"prof1Recipes", "prof2Recipes", "cookingRecipes", "firstAidRecipes", "fishingRecipes"};
    -- for _, character in ipairs(self.db.characters) do
    --     for _, key in ipairs(recipesKeys) do
    --         if character[key] and (type(character[key]) == "table") then
    --             if type(character[key][1]) == "table" then
    --                 local recipeIDs = {}
    --                 for _, recipe in ipairs(character[key]) do
    --                     table.insert(recipeIDs, recipe.recipeID);
    --                     if recipeIdsHandled[recipe.recipeID] == nil then
    --                         self.db.professionRecipes[recipe.recipeID] = {
    --                             name = recipe.name,
    --                             hyperlink = recipe.hyperlink,
    --                             icon = recipe.icon,
    --                             maxTrivialLevel = recipe.maxTrivialLevel,
    --                         }
    --                     end
    --                 end
    --                 character[key] = recipeIDs; --update the data to a recipeID list
    --             end
    --         end
    --     end
    -- end
        
end

function SavedVars:LoadCharacters()
    addon.Characters = {};
    for _, characterData in ipairs(self.db.characters) do
        --print(characterData.name);
        local character = addon.Character:CreateFromData(characterData);
        table.insert(addon.Characters, character);
    end
end

function SavedVars:FindCharacterByPredicate(func)
    for k, character in ipairs(addon.Characters) do
        --run the function on the character data table
        if func(character.data) == true then
            return character;
        end
    end
end

function SavedVars:DeleteCharacter(characterName)
    local tempTable = {};
    if self.db.characters then
        for k, character in ipairs(self.db.characters) do
            if (character.name ~= characterName) then
                table.insert(tempTable, character);
            end
        end
    end
    self.db.characters = {};
    for _, character in ipairs(tempTable) do
        table.insert(self.db.characters, character);
    end
    self:LoadCharacters();
    addon.CallbackRegistry:TriggerEvent(addon.Callbacks.SavedVars_OnDataChanged);
end

function SavedVars:NewCharacter()
    table.insert(self.db.characters, {});
    local character = addon.Character:CreateFromData(self.db.characters[#self.db.characters]);
    table.insert(addon.Characters, character);
    return character;
end


function SavedVars:SetConfig(key, value)
    if self.db and self.db.config then
        self.db.config[key].value = value;
        addon.CallbackRegistry:TriggerEvent(addon.Callbacks.SavedVars_OnConfigChanged, key, value);
    end
end
function SavedVars:SetConfigSeen(key)
    if self.db and self.db.config then
        self.db.config[key].isNew = false;
    end
end

function SavedVars:GetConfig(key)
    if self.db and self.db.config then
        return self.db.config[key];
    end
end

function SavedVars:GetTable(tableName, isCharacter)
    if (isCharacter == true) then
        return self.characterDb[tableName];
    else
        return self.db[tableName];
    end
end

function SavedVars:ResetTable(tableName, newTable, isCharacter)
    if (isCharacter == true) then
        if self.characterDb and self.characterDb[tableName] then
            self.characterDb[tableName] = newTable or {};
        end
    else
        if self.db and self.db[tableName] then
            self.db[tableName] = newTable or {};
        end
    end
end


function SavedVars:BuildProfessionRecipeSearchData()
    if self.db and self.db.searchData then

        local spells = {};

        for professionID, data in pairs(addon.ProfessionData) do
            for categoryID, info in pairs(data.categories) do
                for _, recipe in ipairs(info.recipes) do
                    table.insert(spells, recipe.recipeID);
                    --print(professionID, categoryID, recipe.recipeID)
                end
            end
        end

        table.sort(spells);

        local f = CreateFrame("Frame");

        --set this at 5 to push through first update
        f.elapsed = 5;

        local function GetSpellName(spellID)
            local spell = Spell:CreateFromSpellID(spellID);
            spell:ContinueOnSpellLoad(function ()
                local spellName = spell:GetSpellName();
                self.db.searchData[spellID] = spellName;
                self.db.lastSpellSearchIndex = self.db.lastSpellSearchIndex + 1;
                f.waiting = false;
            end)
        end

        local function QueryNextSpell()
            local nextSpellID = spells[self.db.lastSpellSearchIndex];
            f.waiting = true;
            GetSpellName(nextSpellID);
        end


        f:SetScript("OnUpdate", function(_, elapsed)
            
            if (f.waiting == true) then
                return;
            end

            f.elapsed = f.elapsed + elapsed;

            if (f.elapsed < 5) then
                return;
            end

            QueryNextSpell()
            f.elapsed = 0;

        end)

    end
end


--function SavedVars:UpdateProfessionRecipes(recipeIDs, recipeData)
function SavedVars:UpdateProfessionRecipes(professionID, categoryData)
    -- if self.db then
    --     if #recipeIDs == #recipeData then
    --         for index, recipeID in ipairs(recipeIDs) do
    --             self.db.professionRecipes[recipeID] = recipeData[index];
    --         end
    --     end
    -- end

    --print("SavedVars", professionID)

    if self.db then
        if (self.db.professionRecipes[professionID] == nil) then
            self.db.professionRecipes[professionID] = {};
            --print("SavedVars > added professionID table")
        end

        for categoryID, info in pairs(categoryData) do
            if (self.db.professionRecipes[professionID][categoryID] == nil) then
                self.db.professionRecipes[professionID][categoryID] = info;
                --print("SavedVars > added cateogryID table", info.name)

            else
                for recipeID, recipeData in pairs(info.recipes) do
                    self.db.professionRecipes[professionID][categoryID].recipes[recipeID] = recipeData;
                end
                --print("SavedVars > looped recipes")
            end
        end
    end
end

function SavedVars:GetProfessionCategories(professionID)
    if self.db and self.db.professionRecipes and self.db.professionRecipes[professionID] then
        return self.db.professionRecipes[professionID];
    end
end

function SavedVars:GetRecipeCategoryInfo(recipeID)
    if self.db and self.db.professionRecipes then
        for professionID, categories in pairs(self.db.professionRecipes) do
            for cateogryID, info in pairs(categories) do
                if info.recipes and info.recipes[recipeID] then
                    return cateogryID, info;
                end
            end
        end
    end
end

function SavedVars:GetRecipeProfessionID(recipeID)
    if self.db and self.db.professionRecipes then
        for professionID, categories in pairs(self.db.professionRecipes) do
            for cateogryID, info in pairs(categories) do
                if info.recipes and info.recipes[recipeID] then
                    return professionID;
                end
            end
        end
    end
end

function SavedVars:FindRecipeByID(recipeID)
    if self.db and self.db.professionRecipes then
        for professionID, categories in pairs(self.db.professionRecipes) do
            for cateogryID, info in pairs(categories) do
                if info.recipes and info.recipes[recipeID] then
                    return info.recipes[recipeID];
                end
            end
        end
    end
end

function SavedVars:SearchRecipesByName(term)
    term = strlower(term);
    local ret = {};
    for recipeID, name in pairs(addon.RecipeSearchData) do
        if name:find(term, nil, true) then
            table.insert(ret, recipeID);
        end
    end
    return ret;
end

function SavedVars:FindRecipeByName(name, returnOnlyRecipeIDs)
    if self.db and self.db.professionRecipes then
        local ret = {};
        name = name:lower();
        local lowerName;
        for professionID, categories in pairs(self.db.professionRecipes) do
            for cateogryID, info in pairs(categories) do
                if info.recipes then
                    for recipeID, recipeData in pairs(info.recipes) do
                        lowerName = recipeData.name:lower();
                        if (lowerName:find(name, nil, true)) then
                            if (returnOnlyRecipeIDs == true) then
                                table.insert(ret, recipeID);
                            else
                                ret[recipeID] = recipeData;
                            end
                        end
                    end
                end
            end
        end
        -- for recipeID, recipeData in pairs(self.db.professionRecipes) do
        --     lowerName = recipeData.name:lower();
        --     if (lowerName:find(name, nil, true)) then
        --         if (returnOnlyRecipeIDs == true) then
        --             table.insert(ret, recipeID);
        --         else
        --             ret[recipeID] = recipeData;
        --         end
        --     end
        -- end
        return ret;
    end
end




function SavedVars:FindProfile(characterName)
    if self.db and self.db.profiles then
        local cbor = self.db.profiles[characterName];
        if cbor then
            local decoded = C_EncodingUtil.DecodeBase64(cbor);
            if not decoded then
                return nil;
            end
            local decompressed = C_EncodingUtil.DecompressString(decoded, Enum.CompressionMethod.Deflate);
            if not decompressed then
                return nil;
            end
            return C_EncodingUtil.DeserializeCBOR(decompressed);
        end
    end
end

function SavedVars:SaveProfile(profile)
    if profile.name == nil then
        return;
    end
    if self.db and self.db.profiles then
        local received = time();
        local identifier = profile.name;
        profile.received = received;
        local serialized = C_EncodingUtil.SerializeCBOR(profile);
        local compressed = C_EncodingUtil.CompressString(serialized, Enum.CompressionMethod.Deflate);
        if not compressed then
            return nil
        end
        local base64 = C_EncodingUtil.EncodeBase64(compressed);
        self.db.profiles[identifier] = base64;
        --print(base64)
    end
end



addon.SavedVars = SavedVars;