

local addonName, addon = ...;

local SavedVars = addon.SavedVars;
local Comms = addon.Comms;
local ActiveCharacter;



--should move this later
StaticPopupDialogs['ForeverConfirmTakeInboxGoldDialog'] = {
    text = addon.locales.confirmTakeInboxGoldDialogText_S,
    button1 = YES,
    button2 = NO,
    button3 = REPORT_PLAYER,
    OnAccept = function(self, data)
        OpenMailFrame.updateButtonPositions = false;
        TakeInboxMoney(InboxFrame.openMailID);
    end,
    OnCancel = function()
        
    end,
    OnAlt = function(self, data)
        -- local reportInfo = ReportInfo:CreateMailReportInfo(Enum.ReportType.Mail, InboxFrame.openMailID);
        -- if (reportInfo) then
        --     local reportTarget = ConsortiumMailFrame:IsShown() and C_Mail.GetCraftingOrderMailInfo(InboxFrame.openMailID).crafterName or InboxFrame.openMailSender;
        --     ReportFrame:InitiateReport(reportInfo, reportTarget);
        -- end
        -- OpenMailFrame.ReportSpamButton:Disable();

        OpenMailReportSpamButton:Click();
    end,
    OnShow = function(self, data)

    end,
    timeout = 0,
    whileDead = true,
    hideOnEscape = false,
}

local function HandleMailGoldClicked(button)
    local bodyText, stationeryID1, stationeryID2, isTakeable, isInvoice, isConsortium = GetInboxText(InboxFrame.openMailID);
    if (isInvoice == true) then
        --AH invoice should be legit gold
        return;
    end

    local shouldDisableMailGold = SavedVars:GetConfig("disableInboxGold");
    if (shouldDisableMailGold.value == true) then
        --local packageIcon, stationeryIcon, sender, subject, money, CODAmount, daysLeft, itemCount, wasRead, wasReturned, textCreated, canReply = GetInboxHeaderInfo(InboxFrame.openMailID);
        local sender = select(3, GetInboxHeaderInfo(InboxFrame.openMailID));
        button:SetScript("OnClick", function()
            StaticPopup_Show("ForeverConfirmTakeInboxGoldDialog", sender)
        end)
    else
        button:SetScript("OnClick", function()
            OpenMailFrame.updateButtonPositions = false;
            TakeInboxMoney(InboxFrame.openMailID);
        end)
    end
end





local function UpdateProfessions()
    --print("UpdateProfessions")
    if (ActiveCharacter ~= nil) then
        local prof1, prof2, firstAid, fishing, cooking = GetProfessions();

        -- local slot1ID = ActiveCharacter:GetProfessionID("prof1");
        -- local slot2ID = ActiveCharacter:GetProfessionID("prof2");

        -- print(slot1ID, slot2ID)
        -- print("=================")


        -- if (slot1ID == slot2ID) then
        --     --ActiveCharacter:WipeProfession("prof1");
        -- end


        --[[
            Profession data can exists in a backwards order, for example

            Player learns first profession
            Player learns second profession
            Player unlearns first profession

            Character data now has prof1 data and recipes that no longer exist
            Character data now has prof2 data and recipes that will end up as 
            prof1 when this function is called as the GetProfessions will assign
            the only (second) profession into the prof1 return
        ]]


        if (prof1) then
            --local name, icon, skillLevel, maxSkillLevel, numAbilities, spelloffset, skillLine, skillModifier, specializationIndex, specializationOffset, skillLineName = GetProfessionInfo(prof1);
            local profInfo = {GetProfessionInfo(prof1)};

            --print("in prof 1", profInfo[1])

            local slot2ID = ActiveCharacter:GetProfessionID("prof2");

            --this data matches existsing slot2 data, update prof2 instead
            if (profInfo[7] == slot2ID) then
                --print("matches prof2 character data, setting as prof2")
                ActiveCharacter:SetProfession("prof2", profInfo);


            --either we have no prof1 data or this is a first time learn
            else
                --print("didn't match prof2 character data, setting as prof1")
                ActiveCharacter:SetProfession("prof1", profInfo);

            end
        end

        --print("=================")

        if (prof2) then
            local profInfo = {GetProfessionInfo(prof2)};

            local slot1ID = ActiveCharacter:GetProfessionID("prof1");

            --print("in prof 2", profInfo[1])

            --reverse of above is true here
            if (profInfo[7] == slot1ID) then
                --print("matches prof1 character data, setting as prof1")
                ActiveCharacter:SetProfession("prof1", profInfo);
            else
                --print("didn't match prof1 character data, setting as prof2")
                ActiveCharacter:SetProfession("prof2", profInfo);
            end
        end
        if (fishing) then
            local profInfo = {GetProfessionInfo(fishing)};
            ActiveCharacter:SetProfession("fishing", profInfo);
        end
        if (cooking) then
            local profInfo = {GetProfessionInfo(cooking)};
            ActiveCharacter:SetProfession("cooking", profInfo);
        end
        if (firstAid) then
            local profInfo = {GetProfessionInfo(firstAid)};
            ActiveCharacter:SetProfession("firstAid", profInfo);
        end
    end
end

local function UpdateXP()
    if (ActiveCharacter ~= nil) then
        local xp, xpMax = UnitXP("player"), UnitXPMax("player");
        ActiveCharacter:SetXP(xp, xpMax);
    end
end

local function UpdateLevel(newLevel)
    if (ActiveCharacter ~= nil) then
        ActiveCharacter:SetLevel(newLevel)
    end
end

local function UpdateMoney()
    if (ActiveCharacter ~= nil) then
        local money = GetMoney();
        ActiveCharacter:SetMoney(money);
    end
end

local function UpdateLocation()
    if (ActiveCharacter ~= nil) then
        local location = GetMinimapZoneText();
        ActiveCharacter:SetLocation(location);
    end
end

local function UpdateResting()
    if (ActiveCharacter ~= nil) then
        local isResting = IsResting();
        ActiveCharacter:SetResting(isResting);
    end
end

local function UpdateExhaustion()
    if (ActiveCharacter ~= nil) then
        local exhaustion = GetXPExhaustion();
        ActiveCharacter:SetExhaustion(exhaustion)

        local configID = C_Traits.GetConfigIDBySystemID(45);
        if configID then
            local nodeInfo = C_Traits.GetNodeInfo(configID, 110301);
            local rank = nodeInfo and nodeInfo.activeRank or 0;
            ActiveCharacter:SetWellRestedRank(rank);
        end
    end
end

local function UpdateLogoutTime()
    if (ActiveCharacter ~= nil) then
        ActiveCharacter:SetLogoutTime(GetServerTime());
        -- ActiveCharacter:SetExhaustion(GetXPExhaustion());
        -- local isResting = IsResting();
        -- ActiveCharacter:SetResting(isResting);
    end
end

local function UpdateEquipment()
    if (ActiveCharacter ~= nil) then
        local equipment = addon.Api.ScanCurrentEquipment("player");
        local transmog = addon.Api.ScanCurrentTransmog()

        ActiveCharacter:SetEquipment(equipment, "current");
        ActiveCharacter:SetTransmog(transmog, "current");
    end
end

local function UpdateAchievements()
    if (ActiveCharacter ~= nil) then

        for category, idList in pairs(addon.LegacyAchievementIDs) do
            if category == "Dungeons" then

            else

            end
        end
    end
end


local Events = {
    "PLAYER_ENTERING_WORLD",
    "CHAT_MSG_SKILL",
    --"CHAT_MSG_SYSTEM", --ERR_SPELL_UNLEARNED_S
    "PLAYER_XP_UPDATE",
    "PLAYER_LEVEL_UP",
    "PLAYER_MONEY",
    "ZONE_CHANGED",
    "ZONE_CHANGED_INDOORS",
    "ZONE_CHANGED_NEW_AREA",
    "ADDON_LOADED",
    --"UNIT_AURA",
    --"UI_INFO_MESSAGE",
    "PLAYER_INTERACTION_MANAGER_FRAME_SHOW",
    "PLAYER_UPDATE_RESTING",
    "PLAYER_EQUIPMENT_CHANGED",

    "PLAYER_LOGOUT",
    "UPDATE_EXHAUSTION",
}




ForeverTBDMixin = {};

--SendMailNameEditBox

function ForeverTBDMixin:OnLoad()
    SLASH_FOREVER1 = "/ftbd";
    SlashCmdList.FOREVER = function(msg, editbox)
        if (msg == "initdevtools") then
            if DevTool and DevTool.AddData then
                DevTool:AddData(ForeverTBDAccount, addonName .. "Account")
                DevTool:AddData(ForeverTBDCharacter, addonName .. "Character")
            end
            return;


        elseif (msg == "nodes") then
            -- local configID = C_Traits.GetConfigIDBySystemID(45);
            -- local configInfo = C_Traits.GetConfigInfo(configID);

            -- for _, treeID in ipairs(configInfo.treeIDs) do
            --     for _, nodeID in ipairs(C_Traits.GetTreeNodes(treeID)) do
            --         local nodeInfo = C_Traits.GetNodeInfo(configID, nodeID);

            --         for _, entryID in ipairs(nodeInfo.entryIDs) do
            --             local entryInfo = C_Traits.GetEntryInfo(configID, entryID);
            --             local definitionInfo = C_Traits.GetDefinitionInfo(entryInfo.definitionID);
            --             local name = C_Spell.GetSpellName(definitionInfo.spellID);

            --             if name == "Well Rested" then
            --                 print("TreeID:", treeID);
            --                 print("NodeID:", nodeID);
            --                 print("EntryID:", entryID);
            --                 print("SpellID:", definitionInfo.spellID);
            --                 print("Rank:", nodeInfo.activeRank);
            --             end
            --         end
            --     end
            -- end

            -- local configID = C_Traits.GetConfigIDBySystemID(45);
            -- local nodeInfo = C_Traits.GetNodeInfo(configID, 110301);
            -- local rank = nodeInfo and nodeInfo.activeRank or 0;
            -- print("Well Rested Rank:", rank)
        end
        self:Show();
    end


    self.HelpTipButton:SetFrameLevel(self.TitleContainer:GetFrameLevel() + 2);
    _G[self:GetName() .. "Portrait"]:SetTexture([[Interface\Addons\Forever\Media\tbd-icon.png]]);
    local newscasters = {
        "raceicon128-goblin-female",
        "raceicon128-mechagnome-female",
        "warfront_asset_horde_flight_master"
    }
    _G[self.WhatsNew:GetName() .. "Portrait"]:SetAtlas(newscasters[math.random(1, 2)]);
    -- _G[self.WhatsNew:GetName().."Portrait"]:ClearAllPoints();
    -- _G[self.WhatsNew:GetName().."Portrait"]:SetPoint("TOPLEFT", -10, 10)

    table.insert(UISpecialFrames, self:GetName());

    for _, event in ipairs(Events) do
        self:RegisterEvent(event);
    end

    self:RegisterForDrag("LeftButton");

    self.Options:SetScript("OnClick", function()
        self:HideAll();
        self.OptionsPanel:Show();
        --table.insert(self.tabHistory, self.OptionsPanel);
    end)


    self.OptionsPanel.RESET_EVERYTHING:SetScript("OnClick", function()
        SavedVars:Init(true);
    end)

    self.BackButton.history = {};

    self.BackButton:SetScript("OnClick", function()
       -- print("Clicked back button");

        --need to remove the end frame that's what is currently in view and we want to go backwards
        local lastIndex = #self.BackButton.history;
        if lastIndex > 1 then
            self.BackButton.history[lastIndex] = nil;
        end

        lastIndex = #self.BackButton.history;
        local lastFrame = self.BackButton.history[lastIndex];
        if lastFrame then
            --print("previous frame", lastIndex, lastFrame.name)
            self:HideAll();
            lastFrame.frame:Show();
            local id = lastFrame.frame:GetID();
            if id and (self["Tab" .. id]) then
                for _, tab in ipairs(self.Tabs) do
                    tab:SetChecked(false);
                end
                self["Tab"..id]:SetChecked(true);
            end

            -- if lastIndex > 1 then
            --     self.BackButton.history[lastIndex] = nil;
            -- end
        end
        -- print("history")
        -- for k, info in ipairs(self.BackButton.history) do
        --     print(k, info.name)
        -- end
    end)

    local function RegisterHistory(frame)
        local frameName = frame:GetName();
        local lastIndex = #self.BackButton.history;
        local lastFrame = self.BackButton.history[lastIndex];
        if lastFrame then
            if (lastFrame.name ~= frameName) then
                table.insert(self.BackButton.history, {
                    name = frameName,
                    frame = frame,
                })
               -- print("Added:", frameName, "to history")
            end
        else
            table.insert(self.BackButton.history, {
                name = frameName,
                frame = frame,
            })
            --print("Added:", frameName, "to history")
        end
        if lastIndex > 0 then
            self.BackButton:Show();
        end

        -- print("history after registered frame")
        -- for k, info in ipairs(self.BackButton.history) do
        --     print(k, info.name)
        -- end
    end

    -- table.insert(self.BackButton.history, {
    --     name = self.CharacterSummary:GetName(),
    --     frame = self.CharacterSummary,
    -- })

    for _, frame in ipairs(self.Views) do
        frame:HookScript("OnShow", function()
            RegisterHistory(frame)
        end)
    end

    self.selectedTabID = 1;
    for k, tab in ipairs(self.Tabs) do
        tab:SetChecked(false);
        tab:SetCustomOnMouseUpHandler(function(tabButton, hwButton, upInside)
            self:OnTabSelected(tab);
        end)
        if (k == self.selectedTabID) then
            self:OnTabSelected(tab);
        end
    end

    self:InitHelpTips();
    --self:SetupProfessionHooks();

    local version = C_AddOns.GetAddOnMetadata(addonName, "Version");
    version = tonumber(version);
    if (addon.locales.whatsNew[version]) then
        local whatsNewText = ""
        for _, line in ipairs(addon.locales.whatsNew[version]) do
            whatsNewText = whatsNewText .. "|A:Professions-Icon-Quality-12-Tier2:18:18:0:4|a " .. line .. "\n";
        end
        self.WhatsNew.Text:SetText(whatsNewText);
    end



    --suggested addons
    local addons = {
        {
            name = "Baganator",
            description = "The ultimate bag addon",
            url = "https://www.curseforge.com/wow/addons/baganator",
        },
        {
            name = "Chattynator",
            description = "Simple, account wide chat settings.",
            url = "https://www.curseforge.com/wow/addons/chattynator",
        },
        {
            name = "Angleur",
            description = "The best and only fishing addon.",
            url = "https://www.curseforge.com/wow/addons/angleur",
        },
    }

    local function GetAddonRow(info)
        local f = CreateFrame("Frame", nil, self.SuggestedAddons, "SuggestedAddonRowTemplate");
        f.Name:SetText(info.name);
        f.Description:SetText(info.description);
        f.Url:SetText(info.url);
        return f;
    end

    local lastRow;
    for _, addon in ipairs(addons) do
        local row = GetAddonRow(addon);
        if (lastRow == nil) then
            row:SetPoint("TOP", 0, -60);
            lastRow = row;
        else
            row:SetPoint("TOP", lastRow, "BOTTOM", 0, -5);
            lastRow = row;
        end
    end


    OpenMailMoneyButton:HookScript("OnShow", HandleMailGoldClicked)

    addon.CallbackRegistry:RegisterCallback(addon.Callbacks.SavedVars_OnInitialized, self.SavedVars_OnInitialized, self)
    addon.CallbackRegistry:RegisterCallback(addon.Callbacks.SavedVars_OnConfigChanged, self.SavedVars_OnConfigChanged, self)
    addon.CallbackRegistry:RegisterCallback(addon.Callbacks.Character_OnProfileSelected, self.Character_OnProfileSelected, self)

end

function ForeverTBDMixin:HideAll()
    for _, frame in ipairs(self.Views) do
        frame:Hide()
    end
    for _, tab in ipairs(self.Tabs) do
        tab:SetChecked(false);
    end
    self.selectedTabID = 0;
    self.helptipIndex = 0;
    HelpTip:HideAll(self)
end

function ForeverTBDMixin:OnEvent(event, ...)
    if self[event] then
        self[event](self, ...);
    end
end

function ForeverTBDMixin:OnTabSelected(tab)
    HelpTip:HideAll(self)
    self.helptipIndex = 0;
    for _, tab in ipairs(self.Tabs) do
        tab:SetChecked(false);
    end
    tab:SetChecked(true);
    for _, frame in ipairs(self.Views) do
        frame:Hide();
        if (frame:GetID() == tab:GetID()) then
            --print("showing", tab:GetID(), frame:GetName())
            frame:Show();
            --table.insert(self.tabHistory, frame);
            self.selectedTabID = tab:GetID();
        end
    end
end

--[[
    the config setup is only interested in setting up the frames and widgets
    and assigning the set/get config calls

    if a config value changes that we want to react to, it should be handle in here
]]
function ForeverTBDMixin:SavedVars_OnConfigChanged(key, value)

    --the DE panel will load in when the profession DataProvider is set, here we ust need to
    --add/remove when ther user changes options. It'll load in regardless of addon loading
    if key == "enableDisenchantingRecipeButton" then
        if self.professionInfo then
            ProfessionsFrame.CraftingPage:Init(self.professionInfo)
        end
        return;
    end

end

function ForeverTBDMixin:SavedVars_OnInitialized(isReset, isInitial)

    Comms:Init()

    self:CreateMinimapButton();
    self:CreateOptions();

    local lcf = LibStub:GetLibrary("LibChatFilter");
    local function PrependGuildNickname(text, context)
        if (context.chatType ~= "GUILD") then
            return;
        end
        local identity = SavedVars:GetConfig("guildChatMessageIdentityMessage");
        if identity.value and (identity.value ~= "") then
            return string.format("[%s] %s", identity.value, text);
        end
    end
    if (isReset ~= true) then
        lcf.RegisterTransform(PrependGuildNickname)

        if DevTool and DevTool.AddData then
            DevTool:AddData(ForeverTBDAccount, addonName .. "Account")
            DevTool:AddData(ForeverTBDCharacter, addonName .. "Character")

            -- local profData = C_EncodingUtil.DeserializeJSON(addon.ProfessionJSON);
            -- DevTool:AddData(profData, "ProfessionData")
        end
    end

    local unit = "player";

    local firstName, surname = UnitName(unit);
    local name = string.format("%s-%s", firstName, surname);

    ActiveCharacter = SavedVars:FindCharacterByPredicate(function(character)
        return character.name == name;
    end)

    local isNew = false;
    if (ActiveCharacter == nil) then
        ActiveCharacter = SavedVars:NewCharacter();
        ActiveCharacter:SetName(name);
        isNew = true;
    end

    C_GuildInfo.GuildRoster();

    if (isInitial == true) then
        local loginTime = time();
        ActiveCharacter:SetLoginTime(loginTime);
        ActiveCharacter:SetExhaustion(GetXPExhaustion()); --?
        local isResting = IsResting();
        ActiveCharacter:SetResting(isResting); --?
    end

    addon.ActiveCharacter = ActiveCharacter;

    --the player might have deleted the character and reused the name
    --set the class and race IDs to be safe
    local _, race, raceID = UnitRace(unit);
    ActiveCharacter:SetRaceID(raceID);

    local factionInfo = C_CreatureInfo.GetFactionInfo(raceID);
    ActiveCharacter:SetFaction(factionInfo.groupTag);

    local _, class, classID = UnitClass(unit);
    ActiveCharacter:SetClassID(classID);

    local sex = UnitSex(unit);
    ActiveCharacter:SetSex(sex);

    local home = GetBindLocation();
    ActiveCharacter:SetHome(home);

    local isResting = IsResting();
    ActiveCharacter:SetResting(isResting);

    local PVP_RANK_POINTS_FACTION_ID = 2800; --this didn't /dump so just hardcode locally
    local progressionInfo = C_MajorFactions.GetMajorFactionProgressionInfo(PVP_RANK_POINTS_FACTION_ID);
    ActiveCharacter:SetPvpProgressionInfo(progressionInfo);


    --can only call this on the logged in character
    ActiveCharacter:CheckAttunements();

    --[[
    local guildName = GetGuildInfo("player");
    if IsInGuild() and guildName then
        --print("SV loaded set guild", guildName)
        ActiveCharacter:SetGuild(guildName)
    else
        --print("SV loaded no guild name")
        ActiveCharacter:SetGuild("")
    end
    ]]

    UpdateLocation();
    UpdateXP();
    UpdateMoney();
    UpdateLevel(UnitLevel("player"));
    UpdateProfessions();
    UpdateEquipment();


    --local talents = addon.Api.GetTalentDistribution();
    --local talents = addon.Api.GetPurchasedTalents()
    --DevTools_Dump({talents})


    --[[
        Handle comms events here where they need to interact with the addon UI
    ]]

    -- addon.GuildUsers = {};
    -- Comms:RegisterHandler("GuildMemberHelloWorld", function(payload, sender, distribution)
    --     addon.GuildUsers[sender] = true;
    -- end)


    Comms:RegisterHandler("GuildMemberProfileReturn", function(payload, sender, distribution)
        --print("Got profile data");
        --DevTools_Dump({payload})
        --self:HideAll();
       -- self.CharacterProfile:SetProfile(payload.profile);
        --self.CharacterProfile:LoadProfile();
        --self.CharacterProfile:Show();
        -- table.insert(self.tabHistory, self.CharacterProfile);

        SavedVars:SaveProfile(payload.profile);
        self:HideAll();
        self.CharacterProfile:SetProfile(payload.profile);
        self.CharacterProfile:LoadProfile();
        self.CharacterProfile:Show();
    end)

    Comms:RegisterHandler("GuildMemberProfileRequest", function(payload, sender, distribution)
        --print("Got profile request!")
        local profileData = addon.Api.GenerateCharacterProfileData(payload.name)
        --DevTools_Dump({profileData})
        if profileData then
            --print("Sending profile data...")
            Comms:SendWhisperMessage("GuildMemberProfileReturn", {profile = profileData}, sender);
        end
    end)

    if isNew == true then
        addon.CallbackRegistry:TriggerEvent(addon.Callbacks.SavedVars_OnDataChanged);
    end
end

local PROFILE_REQUEST_DELAY = (60*60); --an hour for now
function ForeverTBDMixin:Character_OnProfileSelected(characterName, onlineCommsTarget)

    characterName = string.gsub(characterName, "-", " ")

    --print("profile_selected", characterName, onlineCommsTarget)

    --route all profile requests through here Comms:SendWhisperMessage("GuildMemberProfileRequest", { name = info.name, }, profile.onlineCharacter);

    --check if its our on character, if so set and load we don't need to save this data
    for _, character in ipairs(addon.Characters) do
        if character:GetName("chat") == characterName then
            local profileData = addon.Api.GenerateCharacterProfileData(characterName);
            if profileData then
                self.CharacterProfile:SetProfile(profileData);
                self.CharacterProfile:LoadProfile();
                self:HideAll();
                self.CharacterProfile:Show();
                --print("own character")
                return;
            end
        end
    end

    --then look for existing profile data and setup the profile view
    local localProfile = SavedVars:FindProfile(characterName)
    local requestProfile = false;
    if localProfile then
        self.CharacterProfile:SetProfile(localProfile);
        self.CharacterProfile:LoadProfile();
        self:HideAll();
        self.CharacterProfile:Show();
       -- print("local profile data")

        if localProfile.received and (localProfile.received < (time() - PROFILE_REQUEST_DELAY)) then
            requestProfile = true;
        end
    else
        requestProfile = true;
    end

    if (requestProfile == true) then
        --print("requestign via comms")
        if onlineCommsTarget then
            Comms:SendWhisperMessage("GuildMemberProfileRequest", { name = characterName, }, onlineCommsTarget);
        else
            Comms:SendWhisperMessage("GuildMemberProfileRequest", { name = characterName, }, characterName);
        end
    end

    -- local profileData = addon.Api.GenerateCharacterProfileData(characterName);
    -- self:HideAll();
    -- self.CharacterProfile:SetProfile(profileData);
    -- self.CharacterProfile:LoadProfile();
    -- self.CharacterProfile:Show();
end

function ForeverTBDMixin:CreateOptions()

    --[[
        Options panel, designed for future options,
        currently using checkboxes but open to new option templates

        The ConfigInitializer will check for a key which is used
        to determine the functionality

        for example a bool toggle uses a .Checkbox which sets up
        with a GetConfig and SetConfig 
    ]]

    local layout = {

        --this can become a menu on the left
        general = {

            -- the SavedVars .config key and template to use
            --the key is important and is also a locale lookup
            {
                configKey = "autoVendorJunk",
                configTemplate = "ForeverTBDOptionsListCheckboxTemplate"
            },
            {
                configKey = "disableInboxGold",
                configTemplate = "ForeverTBDOptionsListCheckboxTemplate"
            },
            {
                configKey = "displayRestedFlipbook",
                configTemplate = "ForeverTBDOptionsListCheckboxTemplate"
            },
            {
                configKey = "useServerTimeForJournal",
                configTemplate = "ForeverTBDOptionsListCheckboxTemplate"
            },
            {
                configKey = "addSendMailCharacterListButton",
                configTemplate = "ForeverTBDOptionsListCheckboxTemplate"
            },
            {
                configKey = "enableDisenchantingRecipeButton",
                configTemplate = "ForeverTBDOptionsListCheckboxTemplate"
            },
            {
                configKey = "guildChatMessageIdentityMessage",
                configTemplate = "ForeverTBDOptionsListInputboxTemplate"
            },
        }
    }

    -- local function TooltipFunc()

    -- end

    local function ConfigInitializer(frame, elementData)
        local currentConfig = SavedVars:GetConfig(elementData.configKey);

        --DevTools_Dump({elementData})
        --DevTools_Dump(addon.locales)
        local displayText = addon.locales[elementData.configKey];
        frame.Text:SetText(displayText);

        frame:SetScript("OnEnter", function()
            frame.HoverBackground:Show();
            if addon.locales[elementData.configKey.."_TT"] then
                GameTooltip:SetOwner(frame, "ANCHOR_NONE");
                GameTooltip:AddLine(displayText, 1,1,1);
                GameTooltip:AddLine(addon.locales[elementData.configKey.."_TT"], nil, nil, nil, true)
                GameTooltip:ClearAllPoints();
                GameTooltip:SetPoint("BOTTOMRIGHT", frame, "TOPRIGHT", 0, 0);
                GameTooltip:Show();
            end
        end)
        frame:SetScript("OnLeave", function()
            frame.HoverBackground:Hide();
            GameTooltip_SetDefaultAnchor(GameTooltip, UIParent);
        end)

        frame.NewFeature:SetShown(currentConfig.isNew)
        
        if (frame.CheckBox) then
            frame.CheckBox:SetChecked(currentConfig.value);

            frame.CheckBox:SetScript("OnClick", function(checkbox)
                SavedVars:SetConfig(elementData.configKey, checkbox:GetChecked());
            end)
            return;
        end

        if (frame.InputBox) then
            frame.InputBox:SetText(currentConfig.value);

            frame.InputBox:SetScript("OnTextChanged", function(inputBox)
                SavedVars:SetConfig(elementData.configKey, inputBox:GetText());
            end)
        end

    end

    --doing this for future reference on order
    local topPadding = 1;
    local bottomPadding = 1;
	local leftPadding = 1;
	local rightPadding = 1;
	local spacing = 1;
    local optionsList = CreateScrollBoxListLinearView(topPadding, bottomPadding, leftPadding, rightPadding, spacing);
    optionsList:SetElementExtent(26);
    optionsList:SetElementResetter(function(frame)
        
    end)
    optionsList:SetElementFactory(function(factory, elementData)
        factory(elementData.template, elementData.initializer)
    end)
    ScrollUtil.InitScrollBoxListWithScrollBar(self.OptionsPanel.ScrollBox, self.OptionsPanel.ScrollBar, optionsList);

    local dataProvider = CreateDataProvider();

    for _, opt in ipairs(layout.general) do
        dataProvider:Insert({
            template = opt.configTemplate,
            initializer = ConfigInitializer,
            configKey = opt.configKey,
        })
    end
    
    optionsList:SetDataProvider(dataProvider, true);
end

function ForeverTBDMixin:CreateMinimapButton()
    
    local iconName = addonName.."MinimapButton";
    local iconDb = SavedVars:GetTable("minimap");

    local function onClick()
        self:SetShown(not self:IsVisible())
    end

    local ldb = LibStub("LibDataBroker-1.1"):NewDataObject(iconName, {
            type = "launcher",
            icon = 132222,
            OnClick = onClick,
    })
    if ldb == nil then
        return;
    end
    LibStub("LibDBIcon-1.0"):Register(iconName, ldb, iconDb)

    local minimapButtonName = string.format("LibDBIcon10_%sMinimapButton", addonName);
    
    local button = _G[minimapButtonName];
    button.icon:SetAtlas("gamepad-radial-icon-shop");
    button.icon:ClearAllPoints();
    button.icon:SetPoint("TOPLEFT", 1, -1);
    button.icon:SetPoint("BOTTOMRIGHT", 1, -1);

    button.iconMask = button:CreateMaskTexture();
    button.iconMask:SetPoint("TOPLEFT", 4, -4);
    button.iconMask:SetPoint("BOTTOMRIGHT", 1, -1);
    button.iconMask:SetTexture("Interface/CHARACTERFRAME/TempPortraitAlphaMask", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE");
    button.icon:AddMaskTexture(button.iconMask);
    

    local flipbookAtlasName = button:GetName() .. "FlipbookTexture"
    local flipbookAtlas = button:CreateTexture(flipbookAtlasName, "OVERLAY");
    flipbookAtlas:SetPoint("CENTER", 0, 0);
    flipbookAtlas:SetSize(80, 80);
    flipbookAtlas:SetAtlas("dragonriding_sgvigor_burst_flipbook");
    flipbookAtlas:SetAlpha(0)

    local animGroup = button:CreateAnimationGroup();
    animGroup:SetToFinalAlpha(true);

    local flipbook = animGroup:CreateAnimation("FlipBook");
    flipbook:SetFlipBookColumns(4);
    flipbook:SetFlipBookRows(4);
    flipbook:SetFlipBookFrameHeight(0);
    flipbook:SetFlipBookFrameWidth(0);
    flipbook:SetFlipBookFrames(16);
    flipbook:SetTargetName(flipbookAtlasName);
    flipbook:SetDuration(0.7);
    flipbook:SetOrder(1);

    local alphaOut = animGroup:CreateAnimation("Alpha");
    alphaOut:SetOrder(1);
    alphaOut:SetStartDelay(0.7)
    alphaOut:SetDuration(0.3);
    alphaOut:SetTargetName(flipbookAtlasName);
    alphaOut:SetFromAlpha(1);
    alphaOut:SetFromAlpha(0);

    animGroup:SetScript("OnFinished", function()
        --button.icon:Show();
        C_Timer.After(0.75, function()
            if button:IsMouseOver() then
                flipbookAtlas:SetAlpha(1);
                animGroup:Play();
            end
        end)
    end)

    button.UpdateTooltip = function()
        GameTooltip:SetOwner(button, "ANCHOR_TOPRIGHT");
        GameTooltip:AddLine(addonName);
        --tt:AddLine(" ");
        --tt:AddLine("");

        GameTooltip:Show();
    end

    button:SetScript("OnEnter", function()
        button.UpdateTooltip();
        --button.icon:Hide();
        flipbookAtlas:SetAlpha(1);
        animGroup:Play();
    end)

    button:SetScript("OnLeave", function()
        GameTooltip_SetDefaultAnchor(GameTooltip, UIParent);
        animGroup:Stop();
        flipbookAtlas:SetAlpha(0);
        --button.icon:Show();
    end)

    --dragonriding_sgvigor_burst_flipbook UF-Essence-Flipbook-FX-Circ

end

function ForeverTBDMixin:InitHelpTips()
    
    local helptipAnchors = {
        [1] = {
            [1] = self.CharacterSummary.ScrollBox,
            [2] = self.CharacterSummary.DropdownButtonFaction,
            [3] = self.CharacterSummary.ScrollBox,
            [4] = self.CharacterSummary.ScrollBox,
        },

        [2] = {
            [1] = self.Professions.DropdownSelectProfession,
            [2] = self.Professions.RecipeSearchBox,
            [3] = self.Professions.CharacterTreeScrollBox,
            [4] = self.Professions.SchematicForm,
        },

        [3] = {
            [1] = self.Whispers.CharacterScrollBox,
            [2] = self.Whispers.MessagesScrollBox,
            [3] = self.Whispers.SendMessageButton,
        },

        [4] = {

        },

        [5] = {
            [1] = self.Interactions.InteractionsScrollBox,
        },

        [6] = {
            [1] = self.Guild.Roster,
        },
    }

    self.helptipIndex = 0;
    local function ProgressHelptip()
        self.helptipIndex = self.helptipIndex + 1;
        if addon.helptipData[self.selectedTabID] then
            local helptip = addon.helptipData[self.selectedTabID][self.helptipIndex];
            if helptip then
                helptip.onAcknowledgeCallback = ProgressHelptip;
                HelpTip:Show(self, helptip, helptipAnchors[self.selectedTabID][self.helptipIndex])
            else
                self.helptipIndex = 0;
            end
        end
    end
    self.HelpTipButton:SetScript("OnClick", function()
        ProgressHelptip()
    end)
end






--[[
=========================================================
 EVENTS
=========================================================
]]

function ForeverTBDMixin:ADDON_LOADED(...)
    local name = ...;
    if (name == "Blizzard_Professions") then
        self:SetupProfessionHooks();
    end

    -- if (name == "Auctionator") then
    --     Auctionator.API.v1.RegisterForDBUpdate(addonName, function()
    --         addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Auction_OnDbUpdate)
    --         print("Auctionator db update event")
    --     end)
    -- end
end

function ForeverTBDMixin:PLAYER_ENTERING_WORLD(...)
    local isInitial, isReload = ...;
    if (isInitial or isReload) then
        SavedVars:Init(nil, isInitial);
    end
end


--Handle the auto junk vendoring
local auctionatorRegistered = false;
function ForeverTBDMixin:PLAYER_INTERACTION_MANAGER_FRAME_SHOW(...)
    local id = ...;
    if (id == 5) and (MerchantSellAllJunkButton:IsVisible()) then
        local shouldVendorJunk = SavedVars:GetConfig("autoVendorJunk");
        if (shouldVendorJunk.value == true) then
            C_MerchantFrame.SellAllJunkItems();
        end
    end

    if (id == 21) and Auctionator and (auctionatorRegistered == false) then
        Auctionator.API.v1.RegisterForDBUpdate(addonName, function()
            addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Auction_OnDbUpdate)
            --print("Auctionator db update event")
        end)
    end
end

function ForeverTBDMixin:CHAT_MSG_SKILL(...)
    UpdateProfessions();
end

function ForeverTBDMixin:PLAYER_XP_UPDATE()
    UpdateXP();
end

function ForeverTBDMixin:PLAYER_LEVEL_UP(...)
    local newLevel = ...;
    UpdateLevel(newLevel);
end

function ForeverTBDMixin:PLAYER_MONEY()
    UpdateMoney();
end

function ForeverTBDMixin:ZONE_CHANGED_INDOORS()
    UpdateLocation();
end

function ForeverTBDMixin:ZONE_CHANGED_NEW_AREA()
    UpdateLocation();
end

function ForeverTBDMixin:ZONE_CHANGED()
    UpdateLocation();
end

function ForeverTBDMixin:PLAYER_LOGOUT()
    UpdateLogoutTime()
end

function ForeverTBDMixin:UPDATE_EXHAUSTION()
    UpdateExhaustion()
end

function ForeverTBDMixin:PLAYER_UPDATE_RESTING()
    UpdateResting()
end

function ForeverTBDMixin:PLAYER_EQUIPMENT_CHANGED(...)
    local equipmentSlot, hasCurrent = ...;
    UpdateEquipment()
end

--[[ end ]]






--[[
function ForeverTBDMixin:UNIT_AURA(...)
    local unitTarget, updateInfo = ...;
    if (unitTarget == "player") then
        
    end
end

function ForeverTBDMixin:CHAT_MSG_SYSTEM(...)
    -- local msg = ...;
    -- local pattern = ERR_SPELL_UNLEARNED_S:gsub("%%s", "(.+)");
    -- local text = msg:match("^"..pattern.."$");
    -- if text then
    --     print(text)
    --     DevTools_Dump(LinkUtil.SplitLink(text))
    -- end
end

local zoneXpPatternMatch = ("^"..ERR_ZONE_EXPLORED_XP:gsub("%%s", "(.+)")):gsub("%%d", "(%%d+)").."$";
local zonePatternMatch = "^"..ERR_ZONE_EXPLORED:gsub("%%s", "(.+)").."$";
function ForeverTBDMixin:UI_INFO_MESSAGE(...)
    local id, msg = ...;
    local area, xp;
    area, xp = msg:match(zoneXpPatternMatch);
    if (area == nil) then
        area = msg:match(zonePatternMatch);
    end
end
]]


--[[
    Setup the various hooks and overwrite the prof view.
]]
function ForeverTBDMixin:SetupProfessionHooks()

    local professionSelected;

    ProfessionsFrame:HookScript("OnHide", function()
        self.lastProfessionID = nil;
        self.professionInfo = nil;
    end)


    EventRegistry:RegisterCallback("Professions.ProfessionSelected", function(id, info)
        self.professionInfo = info;
        professionSelected = info.professionID;
        --print("Prof Selected", type(professionSelected))
        ForeverTBDDisenchantingSchematic:Hide();
        --DevTools_Dump({info})
        --print("selected prof id set")
    end)


    --[[
        in order to force a button into the recipe list I had to overwrite the view factory and extent functions
        this is a direct copy/paste of the blizz code but with some added lines to manage the addon DE panel

        I need to have a fallback element extent value which was added a basic final return value
        I also had to add in a new Initializer for the custom button in the factory
    ]]
    local view = ProfessionsFrame.CraftingPage.RecipeList.ScrollBox:GetView();
	view:SetElementExtentCalculator(function(dataIndex, node)
		local elementData = node:GetData();
		local baseElementHeight = 20;
		local categoryPadding = 5;

		if elementData.recipeInfo then
			return baseElementHeight;
		end

		if elementData.categoryInfo then
			return baseElementHeight + categoryPadding;
		end

		if elementData.dividerHeight then
			return elementData.dividerHeight;
		end

		if elementData.topPadding then
			return 1;
		end

        if elementData.bottomPadding then
            return 10;
        end
        
        return baseElementHeight; --added this default return
	end);

    local customDisenchantRecipeButton;
	view:SetElementFactory(function(factory, node)
		local elementData = node:GetData();
		if elementData.categoryInfo then
			local function Initializer(button, node)
				button:Init(node);

				button:SetScript("OnClick", function(button, buttonName)
					ListHeaderMixin.OnClick(button, buttonName);

					node:ToggleCollapsed();
					button:UpdateCollapsedState(node:IsCollapsed());
				end);

				button:SetScript("OnEnter", function()
					EventRegistry:TriggerEvent("ProfessionsDebug.CraftingRecipeListCategoryEntered", button, elementData.categoryInfo);
					ProfessionsRecipeListCategoryMixin.OnEnter(button);
				end);
			end
			factory("ProfessionsRecipeListCategoryTemplate", Initializer);
		elseif elementData.recipeInfo then
			local function Initializer(button, node)
				button:Init(node, ProfessionsFrame.CraftingPage.RecipeList.hideCraftableCount);
			
				local selected = ProfessionsFrame.CraftingPage.RecipeList.selectionBehavior:IsElementDataSelected(node);
				button:SetSelected(selected);

				button:SetScript("OnClick", function(button, buttonName,  down)
					EventRegistry:TriggerEvent("ProfessionsDebug.CraftingRecipeListRecipeClicked", button, buttonName, down, elementData.recipeInfo);
					
					if buttonName == "LeftButton" then
						if IsModifiedClick() then
							local link = C_TradeSkillUI.GetRecipeLink(elementData.recipeInfo.recipeID);
							if not HandleModifiedItemClick(link) and IsModifiedClick("RECIPEWATCHTOGGLE") and Professions.CanTrackRecipe(elementData.recipeInfo) then
								local recrafting = false;
								local tracked = C_TradeSkillUI.IsRecipeTracked(elementData.recipeInfo.recipeID, recrafting);
								C_TradeSkillUI.SetRecipeTracked(elementData.recipeInfo.recipeID, not tracked, recrafting);
							end
						else
							ProfessionsFrame.CraftingPage.RecipeList.selectionBehavior:Select(button);

                            --added to hide the DE panel whenever a normal recipe is selected
                            if customDisenchantRecipeButton then
                                customDisenchantRecipeButton:SetSelected(false)
                            end
                            ForeverTBDDisenchantingSchematic:Hide();
						end
					elseif buttonName == "RightButton" then
						if elementData.recipeInfo.learned and Professions.InLocalCraftingMode() then
							MenuUtil.CreateContextMenu(button, function(owner, rootDescription)
								rootDescription:SetTag("MENU_PROFESSIONS_RECIPE_LIST_FAVORITE");

								local recipeID = elementData.recipeInfo.recipeID;
								local currentlyFavorite = C_TradeSkillUI.IsRecipeFavorite(recipeID);
								if currentlyFavorite then
									rootDescription:CreateButton(BATTLE_PET_UNFAVORITE, function()
										C_TradeSkillUI.SetRecipeFavorite(recipeID, false);
									end);
								else
									rootDescription:CreateButton(BATTLE_PET_FAVORITE, function()
										C_TradeSkillUI.SetRecipeFavorite(recipeID, true);
									end);
								end
							end);
						end
					end

					PlaySound(SOUNDKIT.UI_90_BLACKSMITHING_TREEITEMCLICK);
				end);

				button:SetScript("OnEnter", function()
					ProfessionsRecipeListRecipeMixin.OnEnter(button);
					EventRegistry:TriggerEvent("ProfessionsDebug.CraftingRecipeListRecipeEntered", button, elementData.recipeInfo);
				end);
			end
			factory("ProfessionsRecipeListRecipeTemplate", Initializer);
		elseif elementData.isDivider then
            factory("ProfessionsRecipeListDividerTemplate");
            
        --new init function for the custom button
        elseif elementData.isDisenchantingButton then
            local Initializer = function(button, node)
                customDisenchantRecipeButton = button;
                button.Label:SetText(ROLL_DISENCHANT)
				button:SetSelected(ForeverTBDDisenchantingSchematic:IsShown());
                button:SetScript("OnClick", function()

                    ForeverTBDDisenchantingSchematic:SetParent(ProfessionsFrame.CraftingPage.SchematicForm);
                    ForeverTBDDisenchantingSchematic:SetPoint("TOPLEFT");
                    ForeverTBDDisenchantingSchematic:SetPoint("BOTTOMRIGHT");
                    ForeverTBDDisenchantingSchematic:SetFrameLevel(ProfessionsFrame.CraftingPage.SchematicForm:GetFrameLevel() + 9);
                    

                    for k, frame in ProfessionsFrame.CraftingPage.RecipeList.ScrollBox:EnumerateFrames() do
                        if frame.SetSelected then
                            frame:SetSelected(false);
                        end
                    end

                    button:SetSelected(true);

                    ForeverTBDDisenchantingSchematic:Show();
                    --print("Clicked")
                end)
            end
            factory("ForeverTBDProfessionsRecipeListRecipeTemplate", Initializer)
		else
			factory("Frame");
		end
	end);

    local function AddDisenchantingCategory()
        local dp = ProfessionsFrame.CraftingPage.RecipeList.ScrollBox:GetDataProvider();

        if dp:IsEmpty() then
            return
        end

        local disenchantingCategory = dp:InsertAtIndex({
            categoryInfo = {
                name = "Disenchanting",
                unlearned = false,
                hasProgressBar = false,
            },
            group = -1,
            topPadding = true,
        }, 1)

        disenchantingCategory:Insert({
            topPadding = true,
            order = -1,
        })
        disenchantingCategory:Insert({
            order = 0,
            isDisenchantingButton = true, --this key is used by the view to setup the button
        })
        disenchantingCategory:Insert({
            bottomPadding = true,
            order = 1,
        })

        if ForeverTBDDisenchantingSchematic:IsShown() then
            for k, frame in ProfessionsFrame.CraftingPage.RecipeList.ScrollBox:EnumerateFrames() do
                if frame.SetSelected then
                    frame:SetSelected(false);
                end
            end
        end
    end

    hooksecurefunc(ProfessionsFrame.CraftingPage.RecipeList.ScrollBox, "SetDataProvider", function()
        --print("Prof data provider set > hook call")

        if (ActiveCharacter == nil) then
            return;
        end
        local professionID;
        local professionLink = C_TradeSkillUI.GetTradeSkillListLink();
        if (professionLink) then
            local linkType, payload, displayText = LinkUtil.ExtractLink(professionLink);
            local guid, _, profID = strsplit(":", payload);
            if tonumber(profID) then
                --print("profID went to a number")
                professionID = tonumber(profID);
                --print(professionLink, profID)
            end
        end
        --sometimes a prof doesn't activate a list (data provider creation)
        if (professionID == nil) then
            if (professionSelected) then
                professionID = professionSelected;
                --print("professionID=nil, no link, falling back to profession selected ID")
            end
        end
        self:ScanRecipes(professionID);
        professionSelected = nil;

        --print(type(professionID))

        if professionID ~= 333 then
            --print("wrong prof ID")
            return;
        end

        local enableDE = SavedVars:GetConfig("enableDisenchantingRecipeButton");
        --DevTools_Dump({config = enableDE})
        if enableDE.value ~= true then
            return;
        end

        AddDisenchantingCategory();

    end)

    -- hooksecurefunc(Professions, "GenerateCraftingDataProvider", function(profID)
    
    -- end)

    --when the player unlearns a profession we want to wipe the Character data for it and the recipes
    --this will create a nil for the character data slot which allows the UpdateProfessions function to
    --assign the correct professions
    hooksecurefunc(C_SkillInfo, "AbandonSkill", function(skillLine)
        if (ActiveCharacter == nil) then
            return;
        end
        --print("Wiping SkillID", skillLine);
        local slot1ID = ActiveCharacter:GetProfessionID("prof1");
        if (slot1ID == skillLine) then
            ActiveCharacter:WipeProfession("prof1");
            return;
        end
        local slot2ID = ActiveCharacter:GetProfessionID("prof2");
        if (slot2ID == skillLine) then
            ActiveCharacter:WipeProfession("prof2");
            return;
        end
    end)

end


function ForeverTBDMixin:ScanRecipes(professionID)

    --must have an ID
    if (professionID == nil) then
        return;
    end

    --check its a valid number
    professionID = tonumber(professionID);
    if type(professionID) ~= "number" then
        return;
    end

    --dont scan for the same recipe (the DataProvider can get set multiple times in one showing)
    if self.lastProfessionID == professionID then
        return;
    end

    self.lastProfessionID = professionID;

    --print("ScanRecipes", time())

    --[[
        Changing the storage of prof recipe data,
        the character object will now only contain recipeIDs

        recipeData will be saved seperately to reduce duplication
    ]]

    local hasUpdated = false;

    local function ScanAndSetCharacterRecipes(recipes)
        --print("scan and set")
        local professions = {"prof1", "prof2", "cooking", "fishing", "firstAid" };
        for _, profession in ipairs(professions) do
            local profID = ActiveCharacter:GetProfessionID(profession);
            --print(profID, professionID)
            --print(type(profID), type(professionID));
            if (profID ~= nil) and (profID == professionID) then
                ActiveCharacter:SetProfessionRecipes(profession, recipes);
                hasUpdated = true;
                --print("updated prof")
            end
        end
    end

    if (ProfessionsFrame.CraftingPage.RecipeList.ScrollBox:HasDataProvider() == true) then
        local recipeIDs = {};
        local categories = {};
        for k, element in ProfessionsFrame.CraftingPage.RecipeList.ScrollBox:GetDataProvider():EnumerateEntireRange() do

            --this is the category header which it seems also has a table of recipes!
            if element.data and element.data.categoryInfo then
                --DevTools_Dump({element.data.categoryInfo});

                --print("processing", element.data.categoryInfo.name, element.data.categoryInfo.categoryID, element.data.categoryInfo.skillLineID)

                categories[element.data.categoryInfo.categoryID] = {
                    --categoryID = element.data.categoryInfo.categoryID,
                    skillLineID = element.data.categoryInfo.skillLineID,
                    parentCategoryID = element.data.categoryInfo.parentCategoryID,
                    name = element.data.categoryInfo.name,
                    recipes = {},
                }

                if element.data.categoryInfo.recipes then
                    for _, recipe in ipairs(element.data.categoryInfo.recipes) do
                        --DevTools_Dump({recipe})
                        categories[element.data.categoryInfo.categoryID].recipes[recipe.recipeID] = {
                            icon = recipe.icon,
                            name = recipe.name,
                            hyperlink = recipe.hyperlink,
                            maxTrivialLevel = recipe.maxTrivialLevel
                        }
                        --print(">>> added recipe", recipe.name)
                        table.insert(recipeIDs, recipe.recipeID); --this goes to the character object
                    end
                end
            end
            -- if element.data and element.data.recipeInfo then
            --     local capture = {}
            --     --capture.recipeID = element.data.recipeInfo.recipeID
            --     capture.name = element.data.recipeInfo.name
            --     capture.categoryID = element.data.recipeInfo.categoryID
            --     capture.hyperlink = element.data.recipeInfo.hyperlink
            --     capture.icon = element.data.recipeInfo.icon
            --     --capture.learned = element.data.recipeInfo.learned
            --     capture.maxTrivialLevel = element.data.recipeInfo.maxTrivialLevel
            --     --capture.relativeDifficulty = element.data.recipeInfo.relativeDifficulty


            --     table.insert(recipeIDs, element.data.recipeInfo.recipeID);
            --     table.insert(recipeData, capture);
            -- end
        end

        --SavedVars:UpdateProfessionRecipes(recipeIDs, recipeData)
        SavedVars:UpdateProfessionRecipes(professionID, categories)
        ScanAndSetCharacterRecipes(recipeIDs);


        --if the update failed we should check we have character prof data then try again
        if (hasUpdated == false) then
            UpdateProfessions();
            ScanAndSetCharacterRecipes(recipeIDs);
        end

        recipeIDs = nil;
        categories = nil;
        
    end


    --[[
        omg how hard is it to keep track fo this stuff without mixing prof data

        gone back to the original method which while limited is at least accurate
    ]]

end