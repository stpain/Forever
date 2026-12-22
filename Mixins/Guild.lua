

local addonName, addon = ...;

local Comms = addon.Comms;

local professions = {
    171,
    164,
    333,
    202,
    165,
    197,
    --185,
    --356,
    --129,
    182,
    186,
    393,
}

--local professionBarColor = CreateColor(62 / 255, 128 / 255, 32 / 255);
local professionBarColor = CreateColor(75 / 255, 143 / 255, 44 / 255);
local chartBarHeight = 160;

local MemberRowLabelWidths = {
    180, --name
    30, --level
    180, --zone
    120, --profession1
    120, --profession2
    180, --publicNote
}


--[[
    Move this into a shared table?
]]
local Keys = {
    "scarletKey",
    "workshopKey",
    "malletOfZulfarrak",
    "scepterOfCelebras",
    "shadowforgeKey",
    "crescentKey",
    "skeletonKey",
    "keyToTheCity" ,
    "sealOfAscension",
}

--[[
    Keep these 3 tables in sync, or make a proper table of tables
]]
local Attunements = {
    "naxxramas",
    "blackwingLair" ,
    "moltenCore",
    "onyxia",
}
local AttunementsIcons = {
    254094, --kel
    134154, --nef
    135790, --rag
    134153, --ony
}
local AttunementsNpcIDs = {
    15990, --kel
    11583, --nef
    11502, --rag
    10184, --ony
}


ForeverTBDGuildRosterMemberRowMixin = {};

function ForeverTBDGuildRosterMemberRowMixin:OnLoad()
    local lastLabel;
    for k, label in ipairs(self.Labels) do
        label:SetSize(MemberRowLabelWidths[k], 22);
        if (k == 1) then
            label:SetPoint("LEFT");
            lastLabel = label;
        else
            label:SetPoint("LEFT", lastLabel, "RIGHT", 5, 0);
            lastLabel = label;
        end
    end
end

function ForeverTBDGuildRosterMemberRowMixin:OnClick()
    if (self.characterName) then
        --print("Requesting profile data...")
        addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Character_OnProfileSelected, self.characterName);

        --dont make a comms request for ourselves
        -- for _, character in ipairs(addon.Characters) do
        --     if character:GetName("chat") == self.characterName then
        --         addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Character_OnProfileSelected, self.characterName);
        --         return
        --     end
        -- end

        -- Comms:SendWhisperMessage("GuildMemberProfileRequest", { name = self.characterName, }, self.characterName);
    end
end

function ForeverTBDGuildRosterMemberRowMixin:OnEnter()
    self.Highlight:Show()
end

function ForeverTBDGuildRosterMemberRowMixin:OnLeave()
    self.Highlight:Hide()
end
function ForeverTBDGuildRosterMemberRowMixin:RefreshCharacter(data)

    self.characterName = data.name;

    if (data.lastOnlineHour == nil) then
        local _, class = GetClassInfo(data.classID);
        local r, g, b = RAID_CLASS_COLORS[class]:GetRGB()
        for k, label in ipairs(self.Labels) do
            label:SetTextColor(r, g, b, 1);
        end
    else
        for k, label in ipairs(self.Labels) do
            label:SetTextColor(0.5, 0.5, 0.5, 1);
        end
    end

    --print(data.name, data.lastOnlineHour)

    --DevTools_Dump({data})
    self.Name:SetText(data.name);
    self.Level:SetText(data.level);
    self.Zone:SetText(data.zone);
    self.Profession1:SetText(data.profession1Name);
    self.Profession2:SetText(data.profession2Name);

end

function ForeverTBDGuildRosterMemberRowMixin:ClearCharacter()
    self.characterName = nil;
    self.Name:SetText("");
    self.Level:SetText("");
    self.Zone:SetText("");
    self.Profession1:SetText("");
    self.Profession2:SetText("");
end

















ForeverTBDGuildRosterMixin = {};

function ForeverTBDGuildRosterMixin:OnLoad()

    local function ResetFunc(_bar)
        bar:SetValue(0);
        bar:ClearAllPoints();
        bar:Hide();
        if bar.icon then
            bar.icon:Hide();
        end
    end

    self.chartBarPool = CreateFramePool("StatusBar", self.Charts, ResetFunc);

    self.Charts.isChartsMaxLevelOnly = false;
    local function SetMaxLevelOnly()
        self.Charts.isChartsMaxLevelOnly = not self.Charts.isChartsMaxLevelOnly;
        self:RefreshChart();
    end
    local function IsMaxLevelOnly()
        return self.Charts.isChartsMaxLevelOnly;
    end

    self.Charts.isChartsOnlineOnly = false;
    local function SetOnlineOnly()
        self.Charts.isChartsOnlineOnly = not self.Charts.isChartsOnlineOnly;
        self:RefreshChart();
    end
    local function IsOnlineOnly()
        return self.Charts.isChartsOnlineOnly;
    end

    self.Charts.Options:SetScript("OnClick", function()
        local menu = MenuUtil.CreateContextMenu(self.Charts.Options, function(owner, rootDescription)
            rootDescription:CreateTitle(OPTIONS);
            rootDescription:CreateDivider();

            rootDescription:CreateButton(CLASS, function()
                self:RefreshChart("class");
            end)
            rootDescription:CreateButton(PROFESSIONS_BUTTON, function()
                self:RefreshChart("professions");
            end)

            rootDescription:CreateCheckbox("Level 60 only", IsMaxLevelOnly, SetMaxLevelOnly);
            rootDescription:CreateCheckbox("Online only", IsOnlineOnly, SetOnlineOnly);
        end)
    end)

    self.roster = {};
    self.rosterFilters = {
        offline = function(memberData)
            return (memberData.lastOnlineHour == nil) and true or false;
        end,
    };

    self.Roster.ToggleOffline.Text:ClearAllPoints();
    self.Roster.ToggleOffline.Text:SetPoint("RIGHT", self.Roster.ToggleOffline, "LEFT", -5, 0)
    self.Roster.ToggleOffline.Text:SetText(SHOW_OFFLINE_MEMBERS)
    self.Roster.ToggleOffline:SetChecked(false);
    self.Roster.ToggleOffline:SetScript("OnClick", function(checkbox)
        local checked = checkbox:GetChecked();
        self:RefreshRoster("offline", function(memberData)
            if (checked == false) then
                return (memberData.lastOnlineHour == nil) and true or false;
            else
                return true;
            end
        end)
    end)

    self.Roster.DropdownButtonClass.OpenMenu:SetScript("OnClick", function()
        local menu = MenuUtil.CreateContextMenu(self.Roster.DropdownButtonClass, function(owner, rootDescription)
            rootDescription:CreateTitle(FILTER);
            rootDescription:CreateButton(ALL, function()
                self.Roster.DropdownButtonClass.Text:SetText(CLASS);
                self:RefreshRoster("classID")
            end)
            rootDescription:CreateDivider();

            for i = 1, 12 do
                    local class, _, classID = GetClassInfo(i);
                if (class and classID) then
                    rootDescription:CreateButton(class, function()
                        self.Roster.DropdownButtonClass.Text:SetText(class);
                        local filter = function(character)
                            return character.classID == classID;
                        end
                        self:RefreshRoster("classID", filter);
                    end)
                end
            end
        end)

        menu:ClearAllPoints();
        menu:SetPoint("TOPLEFT", self.Roster.DropdownButtonClass, "BOTTOMLEFT", 3, 0);
    end)

    self.Roster.DropdownButtonProfession.OpenMenu:SetScript("OnClick", function()
        local menu = MenuUtil.CreateContextMenu(self.Roster.DropdownButtonProfession, function(owner, rootDescription)
            rootDescription:CreateTitle(FILTER);
            rootDescription:CreateButton(ALL, function()
                self.Roster.DropdownButtonProfession.Text:SetText(PROFESSIONS_BUTTON);
                self:RefreshRoster("profession")
            end)
            rootDescription:CreateDivider();
                for _, id in ipairs(professions) do
                local profName = C_TradeSkillUI.GetTradeSkillDisplayName(id)
                rootDescription:CreateButton(profName, function()
                    self.Roster.DropdownButtonProfession.Text:SetText(profName);
                    local filter = function(character)
                        if (character.profession1Name == profName) then
                            return true;
                        end
                        if (character.profession2Name == profName) then
                            return true;
                        end
                    end
                    self:RefreshRoster("profession", filter);
                end)
            end
        end)

        menu:ClearAllPoints();
        menu:SetPoint("TOPLEFT", self.Roster.DropdownButtonProfession, "BOTTOMLEFT", 3, 0);
    end)

    --roster
    local roster = CreateScrollBoxListLinearView();
    roster:SetElementExtent(24);
    roster:SetElementResetter(function(frame)
        frame:ClearCharacter();
    end)
    roster:SetElementInitializer("ForeverTBDGuildRosterMemberRowTemplate", function(frame, data)
        frame:RefreshCharacter(data);
    end)
    ScrollUtil.InitScrollBoxListWithScrollBar(self.Roster.ScrollBox, self.Roster.ScrollBar, roster);

    self:RegisterEvent("GUILD_ROSTER_UPDATE");

end

function ForeverTBDGuildRosterMixin:OnShow()
    C_GuildInfo.GuildRoster();
end

function ForeverTBDGuildRosterMixin:OnEvent(event, ...)
    if (event == "GUILD_ROSTER_UPDATE") then
        if (self:IsShown() == false) then
            return;
        end
        local isRestricted = addon.Api.CheckChatSecrets()
        if (isRestricted == true) then
            return;
        end
        if InCombatLockdown() then
            return;
        end
        self:RefreshRoster();
        self:RefreshChart();
        self:RefreshInfo();
        self.GMOT.Text:SetText(C_GuildInfo.GetMOTD());

        local guildName = GetGuildInfo("player");
        if IsInGuild() and guildName then
            --print("Guild UI, set guild", guildName)
            addon.ActiveCharacter:SetGuild(guildName)
        else
            --print("Guild UI - no guild name")
            addon.ActiveCharacter:SetGuild("")
        end
    end
end

function ForeverTBDGuildRosterMixin:RefreshInfo()

    local guildName = GetGuildInfo("player"); --:SetGuild(guild)
    self.Info.GuildName:SetText(guildName);

    local totalMembers, onlineMembers, uniqueMembers = 0, 0, 0;
    --local levelBrackets = { 0, 0, 0, 0, 0, 0, 0, }

    local bnetSeen = {}

    for _, memberInfo in ipairs(self.roster) do
        totalMembers = totalMembers + 1; --could also just be #self.roster go figure

        if (memberInfo.lastOnlineHour == nil) then
            onlineMembers = onlineMembers + 1; --sure you can get this via the guild api but here we are
        end


        -- local id = C_AccountInfo.GetIDFromBattleNetAccountGUID(memberInfo.guid)
        -- print(memberInfo.name, memberInfo.bnetAccountId, id);

        

        -- if (memberInfo.level <= 9) then
        --     levelBrackets[1] = levelBrackets[1] + 1;
        -- elseif (memberInfo.level >= 10) and (memberInfo.level <= 19) then
        --     levelBrackets[2] = levelBrackets[2] + 1;
        -- elseif (memberInfo.level >= 20) and (memberInfo.level <= 29) then
        --     levelBrackets[3] = levelBrackets[3] + 1;
        -- elseif (memberInfo.level >= 30) and (memberInfo.level <= 39) then
        --     levelBrackets[4] = levelBrackets[4] + 1;
        -- elseif (memberInfo.level >= 40) and (memberInfo.level <= 49) then
        --     levelBrackets[5] = levelBrackets[5] + 1;
        -- elseif (memberInfo.level >= 50) and (memberInfo.level <= 59) then
        --     levelBrackets[6] = levelBrackets[6] + 1;
        -- elseif (memberInfo.level == 60) then
        --     levelBrackets[7] = levelBrackets[7] + 1;
        -- end

    end

    --DevTools_Dump({bnetSeen})

    self.Info.TotalMembersValue:SetText(totalMembers);
    self.Info.OnlineMembersValue:SetText(onlineMembers);

    --self.Info.MemberTotalsCounts:SetText(string.format("Online: %d\n|cffffffffTotal: %d|r", onlineMembers, totalMembers));
    --self.Info.MemberLevelCountsLabels:SetText("1-9\n10-19\n20-29\n30-39\n40-49\n50-59\n60");

    -- local levelsText = "";
    -- for _, bracket in ipairs(levelBrackets) do
    --     levelsText = levelsText..bracket.."\n";
    -- end
    -- self.Info.MemberLevelCountsValues:SetText(levelsText);

end

function ForeverTBDGuildRosterMixin:RefreshRoster(filterKey, filterFunc)

    local isRestricted = addon.Api.CheckChatSecrets()
    if (isRestricted) then
        return;
    end

    if (filterKey) then
        self.rosterFilters[filterKey] = filterFunc;
    end

    local rosterDataProvider = CreateDataProvider();
    local guildClubID = C_Club.GetGuildClubId();
    if (guildClubID == nil) then
        return;
    end

    self.roster = {};
    local memberData;
    local members = C_Club.GetClubMembers(guildClubID);
    for _, memberID in ipairs(members) do
        memberData = C_Club.GetMemberInfo(guildClubID, memberID);
        table.insert(self.roster, memberData);
    end

    table.sort(self.roster, function(a, b)
        if (a.level == b.level) then
            if (a.classID == b.classID) then
                return a.name < b.name;
            else
                return a.classID < b.classID;
            end
        else
            return a.level > b.level;
        end
    end)

    if next(self.rosterFilters) ~= nil then
        local isMatch;
        for _, memberData in ipairs(self.roster) do
            isMatch = true;
            for _, filter in pairs(self.rosterFilters) do
                if filter(memberData) ~= true then
                    isMatch = false;
                end
            end
            if (isMatch == true) then
                rosterDataProvider:Insert(memberData);
            end
        end
    else
        for _, memberData in ipairs(self.roster) do
            rosterDataProvider:Insert(memberData)
        end
    end



    -- local t = {}
    -- for k, v in ipairs(C_Club.GetClubMembers(guildClubID)) do
    --     for k in pairs(C_Club.GetMemberInfo(c, m) or {}) do
    --         t[k] = true
    --     end
    --     rosterDataProvider:Insert(C_Club.GetMemberInfo(guildClubID, v))
    -- end
    -- for k in pairs(t) do
    --     print(k)
    -- end


    self.Roster.ScrollBox:SetDataProvider(rosterDataProvider, true);
end

function ForeverTBDGuildRosterMixin:RefreshChart(dataSource)

    local isRestricted = addon.Api.CheckChatSecrets()
    if (isRestricted) then
        return;
    end

    self.chartBarPool:ReleaseAll()

    self.Charts.dataSource = (dataSource ~= nil) and dataSource or self.Charts.dataSource;
    if (self.Charts.dataSource == nil) then
        self.Charts.dataSource = "class";
    end

    if #self.roster == 0 then
        return;
    end

    local filters = {
        function(memberInfo)
            if (self.Charts.isChartsMaxLevelOnly == true) then
                return (memberInfo.level == 60) and true or false;
            else
                return true;
            end
        end,
        function(memberInfo)
            if (self.Charts.isChartsOnlineOnly == true) then
                return (memberInfo.lastOnlineHour == nil)
            else
                return true;
            end
        end,
    }

    local tempRoster = {};
    for _, memberInfo in ipairs(self.roster) do
        local include = true;
        for _, filter in ipairs(filters) do
            if filter(memberInfo) ~= true then
                include = false;
            end
        end
        if (include == true) then
            table.insert(tempRoster, memberInfo);
        end
    end
    
    if (self.Charts.dataSource == "class") then
        self.Charts.Header:SetText(CLASS);
        local classCounts = {
            [1] = 0,
            [2] = 0,
            [3] = 0,
            [4] = 0,
            [5] = 0,
            [6] = 0,
            [7] = 0,
            [8] = 0,
            [9] = 0,
            [10] = 0,
            [11] = 0,
            [12] = 0,
        };
        for _, memberInfo in ipairs(tempRoster) do
            classCounts[memberInfo.classID] = classCounts[memberInfo.classID] + 1;
        end
        local maxCount = 0;
        for k, v in ipairs(classCounts) do
            if (v > maxCount) then
                maxCount = v;
            end
        end
        local lastBar;
        for i = 1, 12 do
            local class, fileName, id = GetClassInfo(i);
            if (class and id) then
                local r, g, b = RAID_CLASS_COLORS[fileName]:GetRGB();

                local percent = (classCounts[id] / maxCount);
                local barHeight = (chartBarHeight * percent);

                local bar = self.chartBarPool:Acquire();
                bar:SetOrientation("VERTICAL");
                bar:SetMinMaxValues(0, 1);
                bar:SetValue(percent) --#self.roster);
                bar:SetSize(28, chartBarHeight);
                bar:SetStatusBarTexture("Interface\\TargetingFrame\\UI-TargetingFrame-BarFill")
                bar:SetStatusBarColor(r, g, b);

                bar.icon = bar.icon or bar:CreateTexture(nil, "ARTWORK");
                bar.icon:SetSize(28, 28);
                bar.icon:SetPoint("TOP", bar, "BOTTOM", 0, -2);
                bar.icon:SetAtlas(string.format("groupfinder-icon-class-%s", fileName:lower()));

                bar.label = bar.label or bar:CreateFontString(nil, "OVERLAY", "GameFontWhite");
                bar.label:SetPoint("BOTTOM", 0, barHeight + 2);
                bar.label:SetText(classCounts[id]);

                if (lastBar == nil) then
                    bar:SetPoint("BOTTOMLEFT", 6, 34);
                    lastBar = bar;
                else
                    bar:SetPoint("BOTTOMLEFT", lastBar, "BOTTOMRIGHT", 2, 0)
                    lastBar = bar;
                end

                bar:Show();
            end
        end

        return;
    end

    if (self.Charts.dataSource == "professions") then
        self.Charts.Header:SetText(PROFESSIONS_BUTTON);
        local profs, profsSorted = {}, {}
        for k, id in ipairs(professions) do
            local profName = C_TradeSkillUI.GetTradeSkillDisplayName(id)
            table.insert(profsSorted, {
                name = profName,
                id = id,
            });
            profs[profName] = 0;
        end

        for _, memberInfo in ipairs(tempRoster) do
            if profs[memberInfo.profession1Name] then
                profs[memberInfo.profession1Name] = profs[memberInfo.profession1Name] + 1;
            end
            if profs[memberInfo.profession2Name] then
                profs[memberInfo.profession2Name] = profs[memberInfo.profession2Name] + 1;
            end
        end

        local maxCount = 0;
        for k, v in pairs(profs) do
            if (v > maxCount) then
                maxCount = v;
            end
        end

        local r, g, b = professionBarColor:GetRGB();

        local lastBar;
        for k, prof in ipairs(profsSorted) do

            local percent = (profs[prof.name] / maxCount);
            local barHeight = (chartBarHeight * percent);
            
            local bar = self.chartBarPool:Acquire();
            bar:SetOrientation("VERTICAL");
            bar:SetMinMaxValues(0, 1);
            bar:SetValue(percent) --#self.roster);
            bar:SetSize(28, chartBarHeight);
            bar:SetStatusBarTexture("Interface\\TargetingFrame\\UI-TargetingFrame-BarFill")
            bar:SetStatusBarColor(r, g, b, 0.8);

            bar.icon = bar.icon or bar:CreateTexture(nil, "ARTWORK");
            bar.icon:SetSize(28, 28);
            bar.icon:SetPoint("TOP", bar, "BOTTOM", 0, -2);
            bar.icon:SetAtlas(addon.ProfessionAtlas[prof.id])

            bar.label = bar.label or bar:CreateFontString(nil, "OVERLAY", "GameFontWhite");
            bar.label:SetPoint("BOTTOM", 0, barHeight + 2);
            bar.label:SetText(profs[prof.name]);

            --print(k, profs[prof.name], addon.ProfessionAtlas[prof.id])

            if (lastBar == nil) then
                bar:SetPoint("BOTTOMLEFT", 6, 34);
                lastBar = bar;
            else
                bar:SetPoint("BOTTOMLEFT", lastBar, "BOTTOMRIGHT", 2, 0)
                lastBar = bar;
            end

            bar:Show();

        end

    end
end