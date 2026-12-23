

local addonName, addon = ...;


local locales = {}

locales.enUS = {

    --whats new table list - the addon will format this as a list of lines
    whatsNew = {
        [0.3] = {
            "Added tooltips to the profession reagents.",
            "Profession crafted item tooltip now persists when closing.",
            "Added a QoL Send Mail button, this will open a list of your characters names.",
            "Fixed a bug with Enchanting recipes not loading.",
            "Added a description for Enchanting recipes.",
            "Added a disenchant interface to the enchanting profession recipe list.",
            "Fixed a bug with interactions and secret values.",
            "Added a min level filter to character summary (slider bar)."
        },
        [0.311] = {
            "Added faction icons to chat character list.",
            "Send mail menu now only shows current faction alts.",
            "Fixed bug when deleting a chat history.",
            --"Added a guild nickname option for chat messages.",
            "Added regaent counts to profession recipes.",
            "Fixed a bug in professions where all recipes were listed per character.",
        },
        [0.312] = {
            "Fixed minor bug with right clicking chat names to add interaction",
            "Added faction icon to profession character headers",
        },
        [0.4] = {
            "Added guild chat nickname setting."
        },
        [0.5] = {
            "Added Auctionator panel to profession recipe.",
            "Fixed bug with Journal entries and negative copper values."
        },
        [0.6] = {
            "Reworked professions, you can now view all recipes on the left menu.",
            "You can search for guild crafters (requires guild members to have the addon).",
            "Also you can view your own crafters.",
            "Removed the Auctionator panel and added costs to the reagent list.",
            "Added rested XP to character summary XP bar.",
            "Recipe search functionality working for enUS/enGB and deDE clients at the moment."
        },
        [0.7] = {
            "Coloured recipe names as per output item quality.",
            "Added right click the output icon to send reagents cost message to your guild.",
            "Added rested xp % text to character summary.",
            "Added checks for chat restrictions to fix bugs with whispers in certain game play.",
            "Whispers should process when safe to do so.",
            "Added guild tab, shows members their class, level and professions.",
            "Guild tab also shows guild stats, class/profession charts and members counts.",
        },
        [0.8] = {
            "Added character profiles, click your character in the summary view to view its profile.",
            "You can also click guild members to view their profile (subject to installing addon).",
            "You can click professions and alts in the profile as well as toggle transmog.",
            "Updated the character summary to show attunements.",
            "Character summary professions can be clicked to load recipes.",
            "Added a 'Back' button so you can navigate back through the addon.",
            "Fixed a bug for interactions loading in reverse.",
            "Fixed a bug with fresh installs trying to load character summary."
        },
        [0.81] = {
            "[BUG] fixed decompressing profile data error",
            "[BUG] Added check for secret value when nameplates added",
        }
    },
    
    --config display text and _TT (tooltip text)
    autoVendorJunk = "Auto vendor junk.",
    autoVendorJunk_TT = "Enabling this will skip the 'Sell Junk' button and dialog and immediately vendor your junk when you open the merchant window.",

    disableInboxGold = "Confirm taking inbox mail gold.",
    disableInboxGold_TT = "Adds a confirmation dialog box when trying to take gold from the mail inbox.",

    displayRestedFlipbook = "Show character resting animations.",
    displayRestedFlipbook_TT = "Shows the Zz animation on the character summary list if the character is currently in a rested area.",

    useServerTimeForJournal = "Use server time for journal events.",
    useServerTimeForJournal_TT = "Setting this will cause the journal to use the game server time (as shown in the minimap clock) to track when events happen.",

    addSendMailCharacterListButton = "Enable the send mail character list button.",
    addSendMailCharacterListButton_TT = "This setting will add a button next to the Send Mail recipient edit box which will open a menu listing your characters names. Clicking a name will set it as the mail recipient.",

    enableDisenchantingRecipeButton = "Enable the disenchanting interface.",
    enableDisenchantingRecipeButton_TT = "This adds a Disenchanting category to your profession UI (if you have enchanting). Select the category recipe to see items which can be disenchanted.",

    guildChatMessageIdentityMessage = "Set a nickname for guild chat.",
    guildChatMessageIdentityMessage_TT = "You can set a nickname to apply as a prefix to your guild chat messages.\n\nLeave blank to remove.",

    --profile
    profileModelTooltip = "Character models are taken from characters around you when you enter the world. The character customization options will show differently to the actual profile character.\n\nTransmog data may not always be available.",

    --dialogs
    confirmTakeInboxGoldDialogText_S = "Are you sure you want to take this gold?\n\nDo you trust the sender: %s.",
    interactionsNewInteractionDialogText_S = "Add a new note for %s",

    --journal activity entries, the event name is added as a suffix and used to create the display text
    journalActivity_TAXI_FLIGHT = "Took a taxi flight to: %s",
    journalActivity_QUEST_ACCEPTED = "Accepted quest: %s",
    journalActivity_QUEST_TURNED_IN = "Turned in quest: %s\nReceived %d XP and %s.",
    journalActivity_ZONE_CHANGED_NEW_AREA = "Travelled to: %s",
    journalActivity_PLAYER_LEVEL_UP = "Reached level %s!", --technically a number value but its saved as part of a string and there is little gain in using tonumber when it'll work fine as a string value

    --interactions
    interactionEnumRelationshipLevel_1 = "Ignore",
    interactionEnumRelationshipLevel_2 = "Unfriendy",
    interactionEnumRelationshipLevel_3 = "Neutral",
    interactionEnumRelationshipLevel_4 = "Friendly",
    interactionEnumRelationshipLevel_5 = "Good",
    interactionEnumRelationshipLevel_6 = "Epic",
}





local locale = GetLocale();
addon.locales = locales.enUS;
--addon.locales = locales[locale];