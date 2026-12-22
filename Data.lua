local addonName, addon = ...;

addon.Data = {}


addon.Data.Attunements = {
    Onyxia = {
        Alliance = {
            4182, 4183, 4184, 4185, 4186, 4223,
            4224, 4241, 4242, 4264, 4282, 4322,
            6402, 6403, 6501, 6502,
        },
        Horde = {
            4903, 4941, 4974, 6566, 6567, 6568,
            6569, 6570, 6584, 6582, 6583, 6585,
            6601, 6602,
        },
    },
    
    MoltenCore = 7848,
    BlackwingLair = 7761,
    Naxxramas = {
        9121,
        9122,
        9123,
    },

    --keys/items
    --these are used as keys in the Character Mixin so start as lower case
    Keys = {
        scarletKey = 7146,
        workshopKey = 6893,
        malletOfZulfarrak = 9240,
        scepterOfCelebras = 17191,
        shadowforgeKey = 11000,
        crescentKey = 18249,
        skeletonKey = 13704,
        keyToTheCity = 12382,
        sealOfAscension = 12344,
        broochOfTheWardens = 277136,
    },
}

addon.Data.LegacyAchievementIDs = {
    Classes = {
        61499, 61500, 61501, -- Warrior
        61502, 61503, 61504, -- Druid
        61989, 61992, 61993, -- Hunter
        61994, 61995, 61996, -- Mage
        61997, 61998, 61999, -- Paladin
        62000, 62001, 62002, -- Priest
        62003, 62004, 62005, -- Rogue
        62006, 62007, 62008, -- Shaman
        62009, 62010, 62011, -- Warlock
    },

    Tradeskills = {
        62012, 62013, 62014, -- Alchemy
        62015, 62016, 62017, -- Blacksmithing
        62018, 62019, 62020, -- Enchanting
        62021, 62022, 62023, -- Engineering
        62024, 62025, 62026, -- Leatherworking
        62028, 62029, 62030, -- Tailoring
    },

    Dungeons = {
        62031, -- Novice Spelunker
        62032, -- Experienced Spelunker
        62033, -- Master Spelunker
    },

    Raids = {
          684, -- Onyxia
        62034, -- Hyjal Summit
        62035, -- Barrow Deeps
    },

    PvP = {
        62041, -- Rank 3
        62042, -- Rank 7
        62043, -- Rank 10
        62044, -- Rank 13
        62045, -- Rank 14
        62046, -- Alterac Valley
        62047, -- Arathi Basin
        62048, -- Warsong Gulch
        62049, -- Darkspear Islands
        63340, -- Field of Honor: Week 4
        63341, -- Field of Honor: Week 7
        63342, -- Field of Honor: Week 10
    },

    Adventure = {
        62054, -- Lord Valthalak
        62382, -- Explorer
    },
};