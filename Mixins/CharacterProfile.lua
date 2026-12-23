

local addonName, addon = ...;

local Comms = addon.Comms;

local races = { 1, 2, 3, 4, 5, 6, 7, 8, 95, 96, };
local allianceRaceIDs = { 1, 3, 4, 7, 95, };

local function GetFactionFromRaceID(raceID)
    for _, id in ipairs(allianceRaceIDs) do
        if (id == raceID) then
            return "Alliance";
        end
    end
    return "Horde";
end


ForeverTBDCharacterProfileMixin = {}

function ForeverTBDCharacterProfileMixin:OnLoad()

    self.professionRows = {}
    for i = 1, 5 do
        local f = CreateFrame("Button", nil, self.CharacterInfo, "ForeverTBDDoubleLabelRow");
        f:SetSize(280, 20);
        f:SetPoint("TOP", 0, -58 - (i * 20));
        self.professionRows[i] = f;
    end
    self.professionRows[3].LeftText:SetText(C_TradeSkillUI.GetTradeSkillDisplayName(185))
    self.professionRows[4].LeftText:SetText(C_TradeSkillUI.GetTradeSkillDisplayName(356))
    self.professionRows[5].LeftText:SetText(C_TradeSkillUI.GetTradeSkillDisplayName(129))

    self.Model.HelpTipButton:SetScript("OnEnter", function(button)
        GameTooltip:SetOwner(button, "ANCHOR_TOPRIGHT");
        GameTooltip:AddLine(HELP_LABEL);
        GameTooltip:AddLine(addon.locales.profileModelTooltip, 1, 1, 1, true);
        GameTooltip:Show();
    end)
    self.Model.HelpTipButton:SetScript("OnLeave", function()
        GameTooltip_SetDefaultAnchor(GameTooltip, UIParent)
    end)
    self.Model:TransitionToModelSceneID(596, 1, 1, true);
    self.actors = {}

    self.equipmentView = CreateScrollBoxListLinearView(5, 5, 1, 1);
    self.equipmentView:SetElementExtent(36);
    self.equipmentView:SetElementResetter(function(frame)

    end)
    self.equipmentView:SetElementInitializer("ForeverTBDCharacterEquipmentSlotTemplate", function(frame, data)
        frame:SetSlot(data.slotID);
        frame:SetItem(data.itemLink, data.appearanceID)
    end)
    ScrollUtil.InitScrollBoxListWithScrollBar(self.EquipmentScrollBox, self.EquipmentScrollBar, self.equipmentView);
    ScrollUtil.AddManagedScrollBarVisibilityBehavior(self.EquipmentScrollBox, self.EquipmentScrollBar);


    self.altsView = CreateScrollBoxListLinearView(1, 1, 1, 1);
    self.altsView:SetElementExtent(22);
    self.altsView:SetElementResetter(function(frame)
        frame:SetScript("OnClick", nil);
    end)
    self.altsView:SetElementInitializer("ForeverTBDProfileAltsListTemplate", function(frame, data)
        local _, class = GetClassInfo(data.classID);
        frame.Text:SetText(RAID_CLASS_COLORS[class]:WrapTextInColorCode(data.name));
        frame:SetScript("OnClick", data.onMouseDown)
    end)
    ScrollUtil.InitScrollBoxListWithScrollBar(self.CharacterInfo.AltsScrollBox, self.CharacterInfo.AltsScrollBar, self.altsView);
    ScrollUtil.AddManagedScrollBarVisibilityBehavior(self.CharacterInfo.AltsScrollBox, self.CharacterInfo.AltsScrollBar);

    self.CharacterInfo.RankProgressBarDisplay:OnLoad()

    self.ShowTransmogCheckButton:SetScript("OnClick", function()
        self:LoadProfile();
    end)
    self.ShowTransmogCheckButton.Text:ClearAllPoints();
    self.ShowTransmogCheckButton.Text:SetPoint("RIGHT", self.ShowTransmogCheckButton, "LEFT", -5, 0);
    self.ShowTransmogCheckButton.Text:SetText(TRANSMOG_AND_MOUNT_DRESSUP_FRAME_SHOW_TRANSMOG)

    addon.CallbackRegistry:RegisterCallback(addon.Callbacks.SavedVars_OnInitialized, self.SavedVars_OnInitialized, self)
end

function ForeverTBDCharacterProfileMixin:SavedVars_OnInitialized()
    self:RegisterEvent("NAME_PLATE_UNIT_ADDED");
end

local genderCaptured = {}
function ForeverTBDCharacterProfileMixin:OnEvent(event, ...)
    if (event == "NAME_PLATE_UNIT_ADDED") then
        local unit = ...;
        local sex = UnitSex(unit);
        if issecretvalue(sex) then
            return;
        end
        if (sex == nil) then
            return;
        end
        if UnitIsPlayer(unit) and (genderCaptured[sex] == nil) then
            for _, race in ipairs(races) do
                local actor = self.Model:CreateActor();
                local success = actor:SetModelByUnit(unit, false, false, false, true, false, race);
                if success then
                    table.insert(self.actors, {
                        sex = sex,
                        race = race,
                        actor = actor,
                    });
                    actor:Hide();
                    genderCaptured[sex] = true;
                    --print("added", race, sex, "actor")
                end
            end
            if ((genderCaptured[2] == true) and (genderCaptured[3] == true)) then
                self:UnregisterEvent("NAME_PLATE_UNIT_ADDED");
            end
        end
    end
end

function ForeverTBDCharacterProfileMixin:SetCharacter(character)
    --self.character = character;
end

function ForeverTBDCharacterProfileMixin:SetProfile(profile)
    self.profile = profile;
    --DevTools_Dump(self.actors)
end

function ForeverTBDCharacterProfileMixin:LoadProfile()

    local profile = self.profile;
    if profile == nil then
        return
    end

    local className, classFile = GetClassInfo(profile.classID);
    if classFile then
        self.CharacterInfo.Name:SetText(RAID_CLASS_COLORS[classFile]:WrapTextInColorCode(profile.name));
        local atlas = "dressingroom-background-" .. classFile:lower();
        addon.Api.SetCroppedAtlas(self.Model.Background, atlas)
    else
        self.CharacterInfo.Name:SetText(profile.name);
    end

    local raceInfo = C_CreatureInfo.GetRaceInfo(profile.raceID);
    if raceInfo then
        self.CharacterInfo.LevelRaceClass:SetText(string.format("%s %d %s %s", LEVEL, profile.level, raceInfo.raceName, className));
    end

    for _, f in ipairs(self.professionRows) do
        f.RightText:SetText("-")
    end

    self.professionRows[1].LeftText:SetText("-")
    self.professionRows[1]:SetScript("OnMouseDown", nil) --addon.Api.GetRecipeData(recipes)
    self.professionRows[2].LeftText:SetText("-");
    self.professionRows[2]:SetScript("OnMouseDown", nil)
    self.professionRows[3]:SetScript("OnMouseDown", nil)
    self.professionRows[4]:SetScript("OnMouseDown", nil)
    self.professionRows[5]:SetScript("OnMouseDown", nil)

    local usedRow1 = false;
    for id, info in pairs(profile.professions) do
        if (id == 185) then --cooking
            self.professionRows[3].RightText:SetText(info.level)
            self.professionRows[3]:SetScript("OnMouseDown", function()
                addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Tradeskill_OnProfileRecipesSelected, info.recipes)
            end)
            self.professionRows[3]:Show();
        elseif (id == 356) then --fishing
            self.professionRows[4].RightText:SetText(info.level)
            self.professionRows[4]:SetScript("OnMouseDown", function()
                addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Tradeskill_OnProfileRecipesSelected, info.recipes)
            end)
            self.professionRows[4]:Show();
        elseif (id == 129) then --first aid
            self.professionRows[5].RightText:SetText(info.level)
            self.professionRows[5]:SetScript("OnMouseDown", function()
                addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Tradeskill_OnProfileRecipesSelected, info.recipes)
            end)
            self.professionRows[5]:Show();
        else
            if usedRow1 == false then
                self.professionRows[1].LeftText:SetText(C_TradeSkillUI.GetTradeSkillDisplayName(id))
                self.professionRows[1].RightText:SetText(info.level)
                self.professionRows[1]:SetScript("OnMouseDown", function()
                    addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Tradeskill_OnProfileRecipesSelected, info.recipes)
                end)
                self.professionRows[1]:Show();
                usedRow1 = true;
            else
                self.professionRows[2].LeftText:SetText(C_TradeSkillUI.GetTradeSkillDisplayName(id))
                self.professionRows[2].RightText:SetText(info.level);
                self.professionRows[2]:SetScript("OnMouseDown", function()
                    addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Tradeskill_OnProfileRecipesSelected, info.recipes)
                end)
                self.professionRows[2]:Show();
            end
        end
    end

    local AltsDataProvider = CreateDataProvider();
    for _, info in ipairs(profile.alts) do
        AltsDataProvider:Insert({
            name = info.name,
            classID = info.classID,
            onMouseDown = function()
                addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Character_OnProfileSelected, info.name, profile.onlineCharacter);
                --dont make a comms request for ourselves
                -- for _, character in ipairs(addon.Characters) do
                --     if character:GetName() == info.name then
                --         addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Character_OnProfileSelected, info.name, profile.onlineCharacter);
                --         return
                --     end
                -- end
                -- Comms:SendWhisperMessage("GuildMemberProfileRequest", { name = info.name, }, profile.onlineCharacter);
            end
        });
    end
    self.altsView:SetDataProvider(AltsDataProvider);
    
    local showTransmog = self.ShowTransmogCheckButton:GetChecked();

    local EquipmentDataProvider = CreateDataProvider();
    self.equipmentView:SetDataProvider(EquipmentDataProvider)

    local ilvl, count = 0, 0;

    local actor = self:FindActor(profile.sex, profile.raceID);
    if actor then
        actor:Show();
        --actor:SetYaw(math.rad(25));
        actor:SetUseTransmogSkin(false);
        actor:SetUseTransmogChoices(false);
        actor:Undress();
    end

    for slotID = INVSLOT_FIRST_EQUIPPED, INVSLOT_LAST_EQUIPPED do
        local link = profile.equipment[slotID];
        if link then
            local item = Item:CreateFromItemLink(link);
            item:ContinueOnItemLoad(function()
                if actor then
                    actor:TryOn(link);
                end
                local itemLevel, y, z = C_Item.GetDetailedItemLevelInfo(link)
                ilvl = ilvl + itemLevel;
                count = count + 1;
                self.CharacterInfo.Itemlevel:SetText(ITEM_LEVEL:format(ilvl/count))

                local appearanceID = profile.transmog[slotID];
                if actor and (showTransmog == true) and appearanceID then
                    actor:TryOn(appearanceID);
                end
            end)
        end
        EquipmentDataProvider:Insert({
            slotID = slotID,
            itemLink = link,
            --appearanceID = appearanceID,
        })
    end

    if profile.pvpProgressionInfo then
        local faction = GetFactionFromRaceID(profile.raceID)
        self.CharacterInfo.RankProgressBarDisplay:SetProgressionInfo(profile.pvpProgressionInfo, faction, profile.sex, self.CharacterInfo.PvpLabel);
        self.CharacterInfo.RankProgressBarDisplay:Update();

    else

    end

end

function ForeverTBDCharacterProfileMixin:FindActor(sex, race)
    local actor;
    for k, v in ipairs(self.actors) do
        v.actor:Hide()
        if (v.sex == sex) and (v.race == race) then
            --print("found actor")
            actor = v.actor;
        end
    end
    return actor;
end

function ForeverTBDCharacterProfileMixin:OnShow()
    --self:LoadProfile()
end








--[[
    This is the equipment list item template mixin
]]

local EquipmentSlotInfo = {
    [INVSLOT_HEAD]     = { name = HEADSLOT, suffix = "head" },
    [INVSLOT_SHOULDER] = { name = SHOULDERSLOT, suffix = "shoulders" },
    [INVSLOT_CHEST]    = { name = CHESTSLOT, suffix = "chest" },
    [INVSLOT_BODY]     = { name = SHIRTSLOT, suffix = "shirt" },
    [INVSLOT_WAIST]    = { name = WAISTSLOT, suffix = "waist" },
    [INVSLOT_LEGS]     = { name = LEGSSLOT, suffix = "legs" },
    [INVSLOT_FEET]     = { name = FEETSLOT, suffix = "feet" },
    [INVSLOT_WRIST]    = { name = WRISTSLOT, suffix = "wrist" },
    [INVSLOT_HAND]     = { name = HANDSSLOT, suffix = "hands" },
    [INVSLOT_BACK]     = { name = BACKSLOT, suffix = "back" },
    [INVSLOT_TABARD]   = { name = TABARDSLOT, suffix = "tabard" },
    [INVSLOT_NECK]     = { name = NECKSLOT },
    [INVSLOT_FINGER1]  = { name = FINGER0SLOT },
    [INVSLOT_FINGER2]  = { name = FINGER1SLOT },
    [INVSLOT_TRINKET1] = { name = TRINKET0SLOT },
    [INVSLOT_TRINKET2] = { name = TRINKET1SLOT },
    [INVSLOT_MAINHAND] = { name = MAINHANDSLOT, suffix = "mainHand" },
    [INVSLOT_OFFHAND]  = { name = SECONDARYHANDSLOT, suffix = "offHand" },
    [INVSLOT_RANGED]   = { name = RANGEDSLOT, suffix = "ranged" },
};


ForeverTBDCharacterEquipmentSlotMixin = {};

function ForeverTBDCharacterEquipmentSlotMixin:OnLoad()
    self.ItemBorder:Hide();
end

function ForeverTBDCharacterEquipmentSlotMixin:SetSlot(slotID)
    self:SetID(slotID);

    local info = EquipmentSlotInfo[slotID];

    if info then
        self.SlotName:SetText(info.name);

        -- if info.suffix then
        --     self.SlotIcon:SetAtlas("transmog-appearance-unassigned-" .. info.suffix);
        --     self.SlotIcon:Show();
        -- else
        --     self.SlotIcon:Hide();
        -- end
    end
end

function ForeverTBDCharacterEquipmentSlotMixin:SetItem(itemLink, appearanceID)
    self.itemLink = itemLink;
    self.appearanceID = appearanceID;

    if itemLink then
        local item = Item:CreateFromItemLink(itemLink);
        item:ContinueOnItemLoad(function()
            local name, _, quality, _, _, itemType, itemSubType, _, _, icon = C_Item.GetItemInfo(itemLink);

            self.ItemIcon:SetTexture(icon);
            self.ItemName:SetText(name or itemLink);
            self.ItemDescription:SetText(itemSubType or "");

            local color = ITEM_QUALITY_COLORS[quality or 1];

            self.ItemName:SetTextColor(color.r, color.g, color.b);
            self.ItemBorder:SetVertexColor(color.r, color.g, color.b);
            self.ItemBorder:Show();

        end)
    else
        local info = EquipmentSlotInfo[self:GetID()];

        self.ItemIcon:SetAtlas(info.emptyAtlas);
        self.ItemName:SetText("Not equipped");
        self.ItemName:SetTextColor(0.5, 0.5, 0.5);
        self.ItemDescription:SetText("");
        self.ItemBorder:Hide();
    end
end

function ForeverTBDCharacterEquipmentSlotMixin:OnEnter()
    if self.itemLink then
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT");
        GameTooltip:SetHyperlink(self.itemLink);
        GameTooltip:Show();
    end
end

function ForeverTBDCharacterEquipmentSlotMixin:OnLeave()
    GameTooltip:Hide();
end



local PVP_RANK_POINTS_FACTION_ID = 2800;

local HORDE_PLAYER_FACTION_GROUP_NAME = PLAYER_FACTION_GROUP[PLAYER_FACTION_GROUP.Horde];
local ALLIANCE_PLAYER_FACTION_GROUP_NAME = PLAYER_FACTION_GROUP[PLAYER_FACTION_GROUP.Alliance];

ForeverTBDRankProgressBarDisplayMixin = {}

function ForeverTBDRankProgressBarDisplayMixin:OnLoad()
	--self:Pause();

	self.Bar:SetAtlas("UI-Character-Info-Honor-Bar");

	-- if UnitFactionGroup("player") == HORDE_PLAYER_FACTION_GROUP_NAME then
	-- 	self.Background:SetAtlas("UI-Character-Info-Honor-Bar-BG-Horde", true);
	-- else
	-- 	self.Background:SetAtlas("UI-Character-Info-Honor-Bar-BG-Alliance", true);
	-- end

	--self:UpdateFactionBadge(0);

	self.NextRewardLevel.RingBorder:SetAtlas("UI-Character-Info-Honor-RewardRing");
	self.NextRewardLevel.LevelLabel:SetText("");
	self.NextRewardLevel.LevelLabel:SetFontObject(GameFontNormalLarge);
	self.NextRewardLevel.LevelLabel:SetTextColor(GameFontNormalLarge:GetTextColor());
	self.NextRewardLevel.LevelLabel:SetPoint("CENTER");
	self.NextRewardLevel.LevelLabel:SetJustifyH("CENTER");
	self.NextRewardLevel.IconCover:SetDrawLayer("BACKGROUND", -1);
	self.NextRewardLevel.IconCover:SetColorTexture(0.1, 0.1, 0.1, 1);
	self.NextRewardLevel.IconCover:Show();
    self.NextRewardLevel.RewardIcon:Hide();
    CooldownFrame_SetDisplayAsPercentage(self, 0);
end

local function GetPVPRankText(rank, gender, faction)
	if not rank or rank <= 0 then
		return PVP_RANK_0_NAME;
	end

	local faction01 = (faction == "Alliance" and 1) or 0;
	local rankTitleKey = "PVP_RANK_" .. tostring(Enum.PvPRanks.Rank_1 + rank - 1) .. "_" .. tostring(faction01);

	return GetText(rankTitleKey, gender);
end

function ForeverTBDRankProgressBarDisplayMixin:SetProgressionInfo(progressInfo, faction, gender, header)

    self.progressInfo = progressInfo
    local rankLevel = progressInfo.renownLevel;

    local progressText = string.format(PVP_RANK_CURRENT_PROGRESS, progressInfo.renownReputationEarned, progressInfo.renownLevelThreshold)
    self.RankProgressLabel:SetText(progressText)

	if not rankLevel or rankLevel == 0 then
		header:SetText(PVP_RANK_0_NAME);
	else
		header:SetText(PVP_RANK_NUMBER_AND_TITLE:format(rankLevel, GetPVPRankText(rankLevel, gender, faction)));
	end

	if faction == HORDE_PLAYER_FACTION_GROUP_NAME then
		self.Background:SetAtlas("UI-Character-Info-Honor-Bar-BG-Horde", true);
	else
		self.Background:SetAtlas("UI-Character-Info-Honor-Bar-BG-Alliance", true);
	end

	if not rankLevel or rankLevel == 0 then
		if faction == HORDE_PLAYER_FACTION_GROUP_NAME then
			self.FactionBadge:SetAtlas("UI-Character-Info-Honor-Icon-Horde", TextureKitConstants.UseAtlasSize);
		else
			self.FactionBadge:SetAtlas("UI-Character-Info-Honor-Icon-Alliance", TextureKitConstants.UseAtlasSize);
		end
	else
		self.FactionBadge:SetAtlas(string.format("UI-Character-Info-Honor-Icon-%d", rankLevel), TextureKitConstants.UseAtlasSize);
	end

end


function ForeverTBDRankProgressBarDisplayMixin:Update()
	--local progressionInfo = C_MajorFactions.GetMajorFactionProgressionInfo(2800);

    CooldownFrame_SetDisplayAsPercentage(self, 0);

	if next(self.progressInfo) == nil then
		return;
	end

	local rankLevel = self.progressInfo.renownLevel;
	local rankPoints = self.progressInfo.renownReputationEarned;
	local nextRankPointsThreshold = self.progressInfo.renownLevelThreshold;
	local maxRankLevel = self.progressInfo.maxLevel;

	--self:UpdateFactionBadge(rankLevel);

	-- progress bar
	local progressPct = 1;
	if nextRankPointsThreshold > 0 then
		progressPct = rankPoints / nextRankPointsThreshold;
	end
	CooldownFrame_SetDisplayAsPercentage(self, progressPct);

	-- show current rank
    self.NextRewardLevel.LevelLabel:SetText(rankLevel);
    --self.MainInfoFrame.CurrentRankProgressField:SetText(string.format(PVP_RANK_CURRENT_PROGRESS, rankPoints, nextRankPointsThreshold));
end