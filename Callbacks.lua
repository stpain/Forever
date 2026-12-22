

local addonName, addon = ...;

addon.Callbacks = {

    Auction_OnDbUpdate = "AUCTION_DB_UPDATE",

    SavedVars_OnInitialized = "SAVED_VARS_INIT",
    SavedVars_OnDataChanged = "SAVED_VARS_DATA_CHANGED",
    SavedVars_OnConfigChanged = "SAVED_VARS_CONFIG_CHANGED",

    Character_OnChanged = "CHARACTER_CHANGED",
    Character_OnProfileSelected = "CHARACTER_PROFILE_SELECTED",

    CharacterSummary_ToggleIcons = "CHARACTER_SUMMARY_TOGGLE_ICONS",
    
    Tradeskill_OnSelected = "TRADESKILL_SELECTED",
    Tradeskill_OnProfileRecipesSelected = "TRADESKILL_PROFILE_RECIPES_SELECTED",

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