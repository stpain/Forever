

local addonName, addon = ...;



ForeverTBDProfessionsButtonMixin = {};

function ForeverTBDProfessionsButtonMixin:OnLoad()
	-- self.IconBorder:ClearAllPoints();
	-- self.IconBorder:SetPoint("TOPLEFT", self.Icon, "TOPLEFT", -1, 1);
	-- self.IconBorder:SetPoint("BOTTOMRIGHT", self.Icon, "BOTTOMRIGHT", 1, -1);
end

function ForeverTBDProfessionsButtonMixin:SetSlotQuality(quality, name)

    quality = quality or 1;
    local atlasData = ColorManager.GetAtlasDataForProfessionsItemQuality(quality);

    if (quality > 1) then
        --print(name, quality, "anchoring on top")
        -- self.IconBorder:ClearAllPoints();
        -- self.IconBorder:SetPoint("TOPLEFT", self.Icon, "TOPLEFT", -1, 0);
        -- self.IconBorder:SetPoint("BOTTOMRIGHT", self.Icon, "BOTTOMRIGHT", 1, -1);
    else
        --print(name, quality, "anchoring outside frame")
        -- self.IconBorder:ClearAllPoints();
        -- self.IconBorder:SetPoint("TOPLEFT", self.Icon, "TOPLEFT", -5, 4);
        -- self.IconBorder:SetPoint("BOTTOMRIGHT", self.Icon, "BOTTOMRIGHT", 4, -5);
    end

    if atlasData.atlas then
        --DevTools_Dump({ atlasData })
        --print("got atlas")
		self.IconBorder:SetAtlas(atlasData.atlas, TextureKitConstants.IgnoreAtlasSize);

		local overrideColor = atlasData.overrideColor;
        if overrideColor then
            self.IconBorder:SetVertexColor(overrideColor.r, overrideColor.g, overrideColor.b);
        else
            self.IconBorder:SetVertexColor(1, 1, 1);
        end
    else
        --print("no atlas")
	end
	self.IconBorder:Show();
end


function ForeverTBDProfessionsButtonMixin:SetReagent(itemID, numRequired, inventoryCount, ahPrice)

    numRequired = numRequired or 1;
    self:SetItem(itemID);
    local name, quality = self:GetItemInfo()
    self.Name:SetText(name)
    self:SetSlotQuality(quality, name);
    
    local requirdDelta = (numRequired - inventoryCount)
    if (requirdDelta < 0) then
        requirdDelta = 0;
    end

    
    local totalString;
    if (inventoryCount >= requirdDelta) then
        totalString = GREEN_FONT_COLOR:WrapTextInColorCode(inventoryCount);
    else
        totalString = RED_FONT_COLOR:WrapTextInColorCode(inventoryCount);
    end

    self.TotalCount:SetText(totalString);

    self.RequiredCount:SetText(requirdDelta)

    self.Cost:SetText(C_CurrencyInfo.GetCoinTextureString(ahPrice * requirdDelta))
    
    -- self.InventoryLocation:SetText(string.format("%s\n%s", HUD_EDIT_MODE_BAGS_LABEL, TOTAL))
    -- self.InventoryCount:SetText(string.format("%s\n%s", bagString, totalString));

    --i'm sure there is a proper tooltip for itembuttons
    self:SetScript("OnEnter", function()
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT");
        GameTooltip:SetItemByID(itemID);
        GameTooltip:Show();
    end)

	self:SetItemButtonCount(numRequired);
end




ForeverTBDRecipeSchematicMixin = {};

function ForeverTBDRecipeSchematicMixin:OnLoad()
    self.OutputIcon.CircleMask:ClearAllPoints();
    self.OutputIcon.CircleMask:SetPoint("TOPLEFT", -1, 1);
    self.OutputIcon.CircleMask:SetPoint("BOTTOMRIGHT", 1, -1);
    NineSliceUtil.ApplyLayout(self.Tooltip, NineSliceLayouts.TooltipDefaultDarkLayout);
    self.OutputIcon.Icon:SetSize(48, 48)


    self.ShowReagents:SetScript("OnClick", function()
        self.ReagentsContainer:Show()
        self.CraftersContainer:Hide()
    end)
    self.GuildCrafters:SetScript("OnClick", function()
        self.ReagentsContainer:Hide()
        --self.CraftersContainer:Hide() --trigger the OnShow script
        self.CraftersContainer:Show()
        self.CraftersContainer:QueryGuildCrafters() --manual comms option while waiting on any news for proper Blizz api support
    end)
    self.MyCrafters:SetScript("OnClick", function()
        self.ReagentsContainer:Hide()
        self.CraftersContainer:Show()
        self.CraftersContainer:LoadMyCrafters()
    end)




    -- self.AuctionPanel.IncludeInventory.Text:SetText("Include Inventory?")
    -- self.AuctionPanel.IncludeInventory:SetScript("OnClick", function()
    --     self:UpdateAuctionHouseData();
    -- end)

        --[[
    if Auctionator then
        Auctionator.API.v1.RegisterForDBUpdate(addonName, function()
            if self.selectedRecipe then
                self:UpdateAuctionatorPanel(self.selectedRecipe)
            end
        end)
    end

    if AuctionFrame:IsVisible() then
        Auctionator.API.v1.MultiSearch(addonName, auctionatorSerachTerms)
    end

    local ahPrice = Auctionator.API.v1.GetAuctionPriceByItemID(addonName, itemID) or 0;
    ]]

    self.ReagentsContainer.NumberToCraft:SetScript("OnTextChanged", function(eb)
        if (eb:GetText() == "") then
            return;
        end
        self.numToCraft = tonumber(eb:GetText())
        self:LoadRecipe();
    end)

    -- self.AuctionPanel.NumberToCraft:SetScript("OnTextChanged", function(eb)
    --     if (eb:GetText() == "") then
    --         return;
    --     end
    --     self:UpdateAuctionHouseData();
    -- end)

    self:RegisterEvent("BAG_UPDATE_DELAYED")
    self:SetScript("OnEvent", function(_, event, ...)
        if (event == "BAG_UPDATE_DELAYED") then
            self:LoadRecipe()
        end
    end)
    
    addon.CallbackRegistry:RegisterCallback(addon.Callbacks.Auction_OnDbUpdate, self.Auction_OnDbUpdate, self)

end

local function ReagentRowResetter(_, f)
    f.Name:SetText("");
    f.Cost:SetText("");
    f:Hide();
    f:ClearAllPoints();
end
local ReagentRowsPool = CreateFramePool("Frame", UIParent, "ForeverTBDAuctionPanelReagentRow", ReagentRowResetter)--ForeverTBDAuctionPanelReagentRow
function ForeverTBDRecipeSchematicMixin:UpdateAuctionHouseData()
    if Auctionator == nil then
        self.AuctionPanel:Hide()
        return
    end

    if 1 == 1 then return end

    local numToCraft = tonumber(self.AuctionPanel.NumberToCraft:GetText())

    local includeInventory = self.AuctionPanel.IncludeInventory:GetChecked();

    ReagentRowsPool:ReleaseAll();

    self.AuctionPanel.shoppingList = {};

    local lastRow;
    local totalCost = 0;
    for _, reagent in ipairs(self.auctionData) do
        local numReq = (numToCraft * reagent.numRequired)
        local reagentCost;
        if (includeInventory == true) then
            local invCount = C_Item.GetItemCount(reagent.itemID, true);
            numReq = (numReq - invCount);
            reagentCost = (reagent.costEach * numReq);
            if reagentCost < 0 then
                reagentCost = 0;
            end
        else
            reagentCost = (reagent.costEach * reagent.numRequired * numToCraft);
        end
        
        -- using a new table here as a shoppign list, thinking maybe a popout window for reagent tracking/lists etc
        -- otherwise this is kinda pointless
        table.insert(self.AuctionPanel.shoppingList, {
            name = reagent.searchTerm,
            quantity = numReq,
        })

        totalCost = totalCost + reagentCost;
        local f = ReagentRowsPool:Acquire();
        f:SetParent(self.AuctionPanel);
        f.Name:SetText(reagent.searchTerm);
        f.Cost:SetText("|cffffffff" .. C_CurrencyInfo.GetCoinTextureString(reagentCost));

        if (lastRow == nil) then
            f:SetPoint("TOPLEFT", self.AuctionPanel, "TOPLEFT", 10, -46);
            self.AuctionPanel.ReagentListHeader:ClearAllPoints();
            self.AuctionPanel.ReagentListHeader:SetPoint("BOTTOMLEFT", f, "TOPLEFT", 0, 0)
            self.AuctionPanel.ReagentListHeader:SetPoint("BOTTOMRIGHT", f, "TOPRIGHT", 0, 0)
            lastRow = f;
        else
            f:SetPoint("TOPLEFT", lastRow, "BOTTOMLEFT", 0, 0);
            lastRow = f;
        end

        f:Show();
    end
    
    self.AuctionPanel.ReagentListFooter:ClearAllPoints();
    self.AuctionPanel.ReagentListFooter:SetPoint("TOPLEFT", lastRow, "BOTTOMLEFT", 0, 0)
    self.AuctionPanel.ReagentListFooter:SetPoint("TOPRIGHT", lastRow, "BOTTOMRIGHT", 0, 0)

    local totalRow = ReagentRowsPool:Acquire();
    totalRow.Name:SetText(TOTAL);
    totalRow.Cost:SetText("|cffffffff"..C_CurrencyInfo.GetCoinTextureString(totalCost));
    totalRow:SetPoint("TOPLEFT", lastRow, "BOTTOMLEFT", 0, -1);
    totalRow:SetParent(self.AuctionPanel);
    totalRow:Show();

    self.AuctionPanel.SearchAuctionHouse:SetScript("OnClick", function()
        if AuctionHouseFrame and AuctionHouseFrame:IsVisible() then
            local items = {}
            for _, info in ipairs(self.AuctionPanel.shoppingList) do
                if (info.quantity > 0) then
                    table.insert(items, info.name);
                end
            end
            Auctionator.API.v1.MultiSearch(addonName, items)
        end
    end)

    --self.AuctionPanel:Show()
    self.AuctionPanel:Hide()
end

function ForeverTBDRecipeSchematicMixin:OnShow()
    --self.ReagentsContainer:Hide();
    self:LoadRecipe();
end

function ForeverTBDRecipeSchematicMixin:Auction_OnDbUpdate()
    --print("Auctionator db update callback call.")
    self:LoadRecipe();
end

local Resetter = function(_, button)
    button:SetItemButtonCount(0);
    button:SetSlotQuality(0);
    button:ClearAllPoints();
    button:Hide();
    button:SetScript("OnEnter", nil);
    button:SetScript("OnClick", nil);
end

local ReagentButtonPool = CreateFramePool("ItemButton", UIParent, "ForeverTBDReagentsButtonTemplate", Resetter);
function ForeverTBDRecipeSchematicMixin:SetRecipe(professionID, skillLineID, recipeID, item, spell)
    self.recipeID = recipeID;
    self.item = item;
    self.spell = spell;
    self.skillLineID = skillLineID;
    self.professionID = professionID;
    self.ReagentsContainer:Show()
    self.CraftersContainer:Hide()
    self.numToCraft = 1;
    local showGuildCrafters = addon.Api.IsInGuild("player");
    self.GuildCrafters:SetEnabled(showGuildCrafters);

    self.AuctionPanel.NumberToCraft:SetText(1);

    self.OutputIcon:Show();
    self.OutputText:Show();
    self.ReagentsContainer:Show();
    self.Tooltip:Show()
    self.ShowReagents:Show();
    self.GuildCrafters:Show();
    self.MyCrafters:Show();

    self:LoadRecipe();
end

function ForeverTBDRecipeSchematicMixin:SetRecipe_OLD(recipeID, recipeData)
    self.recipeID = recipeID;
    self.recipeData = recipeData;
    self:LoadRecipe();

    --C_TradeSkillUI.CraftRecipe(recipeID, count, craftingReagentTbl, recipeLevel, self.order.orderID, applyConcentration);
end

function ForeverTBDRecipeSchematicMixin:UpdateDescription()

    self.Description:Hide();

    local spell = Spell:CreateFromSpellID(self.recipeID);
    spell:ContinueOnSpellLoad(function()
        --local reagentInfos = self.transaction:CreateCraftingReagentInfoTbl();
        local description = C_TradeSkillUI.GetRecipeDescription(spell:GetSpellID(), {}) --, reagentInfos, self.transaction:GetAllocationItemGUID());
        --print(">", description)
        -- If an embedded icon is present, substitute a small vertical offset so the icon is centered with the adjacent text.
        local textureID, height = string.match(description, "|T(%d+):(%d+)|t");
        if textureID then
            local size = height or 24;
            local xOffset, yOffset = 0, 3;
            description = string.gsub(description, "|T.*|t", CreateSimpleTextureMarkup(textureID, size, size, xOffset, yOffset));
        end

        if description and description ~= "" then
            self.Description:SetText(description);
            self.Description:SetWidth(395);
            --self.Description:SetWidth(self:GetDescriptionWidth());
            self.Description:SetHeight(600);
            self.Description:SetHeight(self.Description:GetStringHeight() + 1);
            self.Description:Show();
            --self.Tooltip:SetSpellByID(spell:GetSpellID())
--135913
        --     self.Tooltip:Hide();
        -- else
        --     self.Tooltip:Show();
        end

        if spell:GetSpellTexture() == 135913 then
            --self.Tooltip:SetSpellByID(spell:GetSpellID())
            self.Tooltip:Hide();
        end
    end)

end

function ForeverTBDRecipeSchematicMixin:LoadRecipe()

    self.Description:SetText("")

    if self.recipeID == nil then
        return;
    end

    if (self.item == nil) and (self.spell == nil) then
        return;
    end

    ReagentButtonPool:ReleaseAll();


    if self.item then

        if (self.item:GetItemLink() == nil) then
            return;
        end

        local quality = self.item:GetItemQuality();
        self.OutputIcon:SetItemButtonQuality(quality, self.item:GetItemLink());
        self.OutputIcon.Icon:SetTexture(self.item:GetItemIcon());
        self.OutputText:SetText(self.item:GetItemName());

        self.OutputIcon:SetScript("OnClick", function()
            if IsShiftKeyDown() then
                HandleModifiedItemClick(self.item:GetItemLink())
            end
            if IsControlKeyDown() then
                DressUpItemLink(self.item:GetItemLink())
            end
        end)

        self.Tooltip:SetOwner(self, "ANCHOR_PRESERVE");
        self.Tooltip:SetHyperlink(self.item:GetItemLink());
        self.Tooltip:Show()

    elseif self.spell then

        self.OutputIcon:SetItemButtonQuality(1)
        self.OutputIcon.Icon:SetTexture(self.spell:GetSpellTexture());
        self.OutputText:SetText(self.spell:GetSpellName());

        local description = C_TradeSkillUI.GetRecipeDescription(self.spell:GetSpellID(), {}) --, reagentInfos, self.transaction:GetAllocationItemGUID());
        -- If an embedded icon is present, substitute a small vertical offset so the icon is centered with the adjacent text.
        local textureID, height = string.match(description, "|T(%d+):(%d+)|t");
        if textureID then
            local size = height or 24;
            local xOffset, yOffset = 0, 3;
            description = string.gsub(description, "|T.*|t", CreateSimpleTextureMarkup(textureID, size, size, xOffset, yOffset));
        end

        if description and description ~= "" then
            self.Description:SetText(description);
            self.Description:SetWidth(340);
            self.Description:SetHeight(600);
            self.Description:SetHeight(self.Description:GetStringHeight() + 1);
            self.Description:Show();

        end

        if self.spell:GetSpellTexture() == 135913 then
            --self.Tooltip:SetSpellByID(spell:GetSpellID())
            self.Tooltip:Hide();
        end

    end



    --bit of a guess on this atm
    --local schematic = C_TradeSkillUI.GetRecipeSchematic(recipe.recipeID, false, recipe.maxTrivialLevel);
    local schematic = ProfessionsUtil.GetRecipeSchematic(self.recipeID, false) --, recipe.maxTrivialLevel);

    -- if self.recipeData.hyperlink then
    --     local item = Item:CreateFromItemLink(self.recipeData.hyperlink);
    --     item:ContinueOnItemLoad(function()
    --         local quality = item:GetItemQuality();
    --         self.OutputIcon:SetItemButtonQuality(quality, self.recipeData.hyperlink);
    --         self.OutputIcon.Icon:SetTexture(item:GetItemIcon());
    --         self.OutputText:SetText(item:GetItemName());

    --         self.OutputIcon:SetScript("OnClick", function()

    --         end)

    --         self.Tooltip:SetOwner(self, "ANCHOR_PRESERVE");
    --         self.Tooltip:SetHyperlink(self.recipeData.hyperlink);
    --         self.Tooltip:Show()
    --     end)

    -- else
    --     --print("Enchants have no hyperlink, grrr");
    --     self.OutputIcon:SetItemButtonQuality(1)
    --     self.OutputIcon.Icon:SetTexture(self.recipeData.icon);
    --     self.OutputText:SetText(self.recipeData.name);
    -- end

    --self:UpdateDescription()

    --DevTools_Dump({schematic})

    self.auctionData = {};

    local function UpdateAuctionatorButton()
        self.ReagentsContainer.SearchAuctionHouse:SetEnabled(Auctionator ~= nil)
        self.ReagentsContainer.SearchAuctionHouse:SetScript("OnClick", function()
            if AuctionHouseFrame and AuctionHouseFrame:IsVisible() then
                local items = {}
                for _, info in ipairs(self.auctionData) do
                    if (info.numRequired > 0) then
                        table.insert(items, info.searchTerm);
                    end
                end
                Auctionator.API.v1.MultiSearch(addonName, items)
            end
        end)
    end

    local includeUses, includeReagentBank, includeAccountBank = false, false, false;
    local totalCost = 0;
    local lastButton;
    --local height = 1;
    if schematic and schematic.reagentSlotSchematics then
        for _, reagent in ipairs(schematic.reagentSlotSchematics) do
            local numRequired = reagent.quantityRequired * self.numToCraft;
            local itemID = reagent.reagents[1].itemID;

            --for i = 1, 2 do

            local item = Item:CreateFromItemID(itemID);
            item:ContinueOnItemLoad(function()
                local button = ReagentButtonPool:Acquire();
                button:SetParent(self.ReagentsContainer);

                local inventoryCount = C_Item.GetItemCount(itemID, true, includeUses, includeReagentBank, includeAccountBank);            local includeUses, includeReagentBank, includeAccountBank = false, false, false;

                local ahPrice = 0;
                --ask AH prices
                if Auctionator then
                    ahPrice = Auctionator.API.v1.GetAuctionPriceByItemID(addonName, itemID) or 0;
                    --print("AH Price from item continue on load", item:GetItemLink(), ahPrice)
                    local itemName = item:GetItemName();
                    table.insert(self.auctionData, {
                        numRequired = numRequired,
                        searchTerm = itemName,
                    })

                    local requiredDelta = (numRequired - inventoryCount)
                    if requiredDelta < 0 then
                        requiredDelta = 0;
                    end

                    totalCost = totalCost + (requiredDelta * ahPrice);
                end

                button:SetReagent(itemID, numRequired, inventoryCount, ahPrice);

                button:SetScript("OnClick", function()
                    if IsShiftKeyDown() then
                        HandleModifiedItemClick(item:GetItemLink())
                    end
                end)

                if (lastButton == nil) then
                    button:SetPoint("TOPLEFT", 0, -23);
                    lastButton = button;
                else
                    button:SetPoint("TOPLEFT", lastButton, "BOTTOMLEFT", 0, -3);
                    lastButton = button;
                end

                --height = height + button:GetHeight() + 3;
                button:Show();

                self.ReagentsContainer.ReagentListFooter:SetPoint("TOPLEFT", lastButton, "BOTTOMLEFT", 0, -2);
                self.ReagentsContainer.TotalCostLabel:SetPoint("TOPLEFT", lastButton, "BOTTOMLEFT", 0, -3);
                self.ReagentsContainer.TotalCostGold:SetText(C_CurrencyInfo.GetCoinTextureString(totalCost))

                UpdateAuctionatorButton()
                --self:UpdateAuctionHouseData()
            end)

            --end
        end

        --self.ReagentsContainer:SetSize(320, height) --maybe make this wider
    end


end

function ForeverTBDRecipeSchematicMixin:ClearRecipe()
    self.recipeData = nil;
    self.recipeID = nil;
    ReagentButtonPool:ReleaseAll();
    self.OutputIcon:Hide();
    self.OutputText:Hide();
    self.ReagentsContainer:Hide();
    self.ShowReagents:Hide();
    self.GuildCrafters:Hide();
    self.MyCrafters:Hide();
    self.Tooltip:Hide()
    self.Description:Hide();
    self.CraftersContainer:Clear();
    self.auctionData = nil;
    self.item = nil;
    self.spell = nil;
    self.skillLineID = nil;
    self.professionID = nil;
end