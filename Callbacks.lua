

local addonName, addon = ...;

addon.Callbacks = {

    Auction_OnDbUpdate = "AUCTION_DB_UPDATE",

    SavedVars_OnInitialized = "SAVED_VARS_INIT",
    SavedVars_OnDataChanged = "SAVED_VARS_DATA_CHANGED",
    SavedVars_OnConfigChanged = "SAVED_VARS_CONFIG_CHANGED",

    Character_OnChanged = "CHARACTER_CHANGED",
    
    Tradeskill_OnSelected = "TRADESKILL_SELECTED",

    Whisper_OnChatHistoryDeleted = "WHISPER_DELETE_CHAT_HISTORY",
}

local callbacks = {};

for k, v in pairs(addon.Callbacks) do
    table.insert(callbacks, v);
end

addon.CallbackRegistry = CreateFromMixins(CallbackRegistryMixin)
addon.CallbackRegistry:OnLoad()
addon.CallbackRegistry:GenerateCallbackEvents(callbacks);

--move this later
addon.SecondsFormatter = CreateFromMixins(SecondsFormatterMixin)
addon.SecondsFormatter:Init(1, 1, false, false)



--move this later
addon.Api = {}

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

