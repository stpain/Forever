

local addonName, addon = ...;

local ThisCharacter;
local MyCharacters = {};
local SavedVars = addon.SavedVars;

local chatBubbleFont = "GameFontWhite";
local FontStringHeightChecker = UIParent:CreateFontString(string.format("%s_HiddenFontStringHeightChecker", addonName), "BACKGROUND", chatBubbleFont);
FontStringHeightChecker:SetPoint("RIGHT", UIParent, "LEFT", -10);
FontStringHeightChecker:SetSize(320, 1000);
FontStringHeightChecker:SetWordWrap(true);






ForeverTBDWhisperCharacterMixin = {};

function ForeverTBDWhisperCharacterMixin:ClearCharacter()
    self.Name:SetText("");
    self.ClassIcon:SetTexture(nil);
    self.onClick = nil;
    self.character = nil;
end

function ForeverTBDWhisperCharacterMixin:SetCharacter(character)
    self.character = character;
    self.Name:SetText(character.name);
    if character.class then
        self.ClassIcon:SetAtlas(string.format("UI-HUD-UnitFrame-Player-Portrait-ClassIcon-%s", character.class));
    end
    if character.faction then
        self.Faction:SetAtlas(string.format("glues-characterSelect-icon-faction-%s-selected", character.faction));
        self.Faction:Show();
    else
        self.Faction:Hide();
    end
    self.onClick = character.onClick;
end

function ForeverTBDWhisperCharacterMixin:OnClick(hwButton)
    
    if (hwButton == "RightButton") then
        MenuUtil.CreateContextMenu(self, function(_, rootDescription)
            rootDescription:CreateTitle(OPTIONS);
            rootDescription:CreateDivider();
            rootDescription:CreateButton(DELETE, function()
               addon.CallbackRegistry:TriggerEvent(addon.Callbacks.Whisper_OnChatHistoryDeleted, self.character.name);
            end)
        end)
    else
        if self.onClick then
            self.onClick();
        end
    end

end



--UI-HUD-Minimap-Mail-New-Flipbook




ForeverTBDWhisperMessageMixin = {};

function ForeverTBDWhisperMessageMixin:OnLoad()
    self.Bubble.MessageText:SetFontObject(chatBubbleFont);
    NineSliceUtil.ApplyLayout(self.Bubble, NineSliceLayouts.ChatBubble)
end

function ForeverTBDWhisperMessageMixin:SetMessage(message)

    if (message.isDateDivider) then
        self.Bubble:Hide();
        self.DateDividerText:Show();
        self.DateDividerText:SetText(date("%A %d-%m-%Y", message.timeStamp))
    else
        self.DateDividerText:Hide();
        self.Bubble:Show();

        self.Bubble.MessageText:SetText(message.messageText);

        self.Bubble.TimeStamp:SetText(date("%H:%M", message.timeStamp));

        self.Bubble.AltName:Hide();

        if (message.sender == ThisCharacter) then
            self.Bubble:ClearAllPoints();
            self.Bubble:SetPoint("TOPRIGHT", -5, -5);
            self.Bubble:SetPoint("BOTTOMRIGHT", -5, 5);

        elseif (MyCharacters[message.sender] ~= nil) then
            self.Bubble:ClearAllPoints();
            self.Bubble:SetPoint("TOPRIGHT", -5, -17);
            self.Bubble:SetPoint("BOTTOMRIGHT", -5, 5);
            self.Bubble.AltName:SetText(MyCharacters[message.sender].name);
            self.Bubble.AltName:Show();
        else
            self.Bubble:ClearAllPoints();
            self.Bubble:SetPoint("TOPLEFT", 5, -5);
            self.Bubble:SetPoint("BOTTOMLEFT", 5, 5);
        end
    end

end







ForeverTBDWhispersMixin = {};

local events = {
    "CHAT_MSG_WHISPER",
    "CHAT_MSG_WHISPER_INFORM",
    --"CHAT_MSG_SYSTEM",
    --"CHAT_MSG_BN_WHISPER_INFORM",
    --"CHAT_MSG_BN_WHISPER",
    --"PLAYER_ENTERING_WORLD",
}

function ForeverTBDWhispersMixin:OnLoad()

    for _, event in ipairs(events) do
        self:RegisterEvent(event);
    end

    local function SendMessage()
        if (self.currentChatHistoryRecipient == nil) then
            return;
        end
        --local messageText = self.SendMessageInput.EditBox:GetText();
        local messageText = self.SendMessageInput:GetText();
        if (messageText == "") then
            return;
        end
        C_ChatInfo.SendChatMessage(messageText, "WHISPER", nil, self.currentChatHistoryRecipient);
        self.SendMessageInput:SetText("");
        self.SendMessageInput:ClearFocus();
    end

    self.SendMessageButton:Disable()
    self.SendMessageButton:SetScript("OnClick", function()
        SendMessage();
    end)

    self.SendMessageInput:SetAutoFocus(false)
    --self.SendMessageInput:SetMultiLine(true)
    self.SendMessageInput:SetScript("OnEnterPressed", function(editbox)
        SendMessage();
    end)
    self.SendMessageInput:SetScript("OnTextChanged", function(editbox)
        local text = editbox:GetText();
        if (text == "") then
            self.SendMessageButton:Disable();
        else
            self.SendMessageButton:Enable();
        end
    end)

    --character list on the left
    local characterList = CreateScrollBoxListLinearView();
    characterList:SetElementExtent(54);
    characterList:SetElementResetter(function(frame)
        frame:ClearCharacter();
    end)
    characterList:SetElementInitializer("ForeverTBDWhisperCharacterTemplate", function(frame, data)
        frame:SetCharacter(data);
    end)
    ScrollUtil.InitScrollBoxListWithScrollBar(self.CharacterScrollBox, self.CharacterScrollBar, characterList);

    --message history
    local bubblePadding = 40;
    local messageHistory = CreateScrollBoxListLinearView();
    messageHistory:SetElementExtentCalculator(function(dataIndex, elementData)

        if (elementData.isDateDivider == true) then
            return 18;
        end

        FontStringHeightChecker:SetText(elementData.messageText);
        local height = FontStringHeightChecker:GetStringHeight();

        --if it was an alt we'll show theirname above the bubble
        --add some height to allow for this
        if (MyCharacters[elementData.sender] ~= nil) then
            height = height + 12;
        end

        return (height + bubblePadding);
    end)
    messageHistory:SetElementResetter(function(frame)
        
    end)
    messageHistory:SetElementInitializer("ForeverTBDWhisperMessageTemplate", function(frame, data)
        frame:SetMessage(data);
    end)
    ScrollUtil.InitScrollBoxListWithScrollBar(self.MessagesScrollBox, self.MessagesScrollBar, messageHistory);

    addon.CallbackRegistry:RegisterCallback(addon.Callbacks.SavedVars_OnInitialized, self.SavedVars_OnInitialized, self);
    addon.CallbackRegistry:RegisterCallback(addon.Callbacks.Whisper_OnChatHistoryDeleted, self.Whisper_OnChatHistoryDeleted, self);
end

function ForeverTBDWhispersMixin:SavedVars_OnInitialized(...)
    --SavedVars:ResetTable("whispers");
    self.whispers = SavedVars:GetTable("whispers");
    local f, s = UnitName("player");

    --this is used to check where messages filter
    ThisCharacter = string.format("%s %s", f, s);

    --this is used to show the name for our alts when viewing chat history from different characters
    for _, character in ipairs(addon.Characters) do
        local name = character:GetName("chat"); --"first last" (with a space not a hyphen)
        if (name ~= ThisCharacter) then
            MyCharacters[name] = { name = character:GetName("colourized"), faction = character:GetFaction() };
        end
    end

    self:RefreshCharacterList();
end


function ForeverTBDWhispersMixin:Whisper_OnChatHistoryDeleted(character)
    if self.whispers then
        local newWhispers = {}
        for k, whisper in ipairs(self.whispers) do
            -- if (whisper.sender ~= character.name) then
            --     table.insert(newWhispers, whisper);
            -- end
            -- if k < 5 then
            --     print(character, whisper.sender, whisper.recipient)
            -- end

            if (whisper.sender == character) or (whisper.recipient == character) then
                --print("ignoring message");
                --DevTools_Dump({whisper})
            else
                table.insert(newWhispers, whisper);
            end
        end

        SavedVars:ResetTable("whispers", newWhispers);
        self.whispers = SavedVars:GetTable("whispers");
        
        self:RefreshCharacterList();

        if (self.currentChatHistoryRecipient == character) then
            self:LoadChatHistory();
        end
    end
end

function ForeverTBDWhispersMixin:OnEvent(event, ...)
    if self[event] then
        self[event](self, ...);
    end
end

local onHold = {};
local f = CreateFrame("Frame");
f.elapsed = 0;
f:SetScript("OnUpdate", function(_, elapsed)
    if (f.module == nil) then
        return;
    end
    f.elapsed = (f.elapsed + elapsed);
    if (f.elapsed > 30) then
        local isRestricted = C_ChatInfo.InChatMessagingLockdown()
        if (isRestricted == true) then
            return;
        end
        print("Checking for whispers on hold from addon restrictions.")
        for uKey, info in pairs(onHold) do
            local lineID, timeStamp = strsplit(":", uKey);
            lineID = tonumber(lineID);
            timeStamp = tonumber(timeStamp);
            if (lineID and timeStamp) then
                local playerLocation = PlayerLocation:CreateFromChatLineID(lineID);
                if playerLocation then
                    local _, playerClass = C_PlayerInfo.GetClass(playerLocation);
                    local playerName = C_PlayerInfo.GetName(playerLocation);
                    if (playerName and playerClass) then
                        --sender or recipient will be ThisCharacter
                        --if we know the .sender then playerName is the recipient
                        --if we know the .recipient then playerName is the sender
                        if info.recipient then
                            f.module:HandleMessage(playerName, info.recipient, info.messageText, lineID, timeStamp, playerClass);
                        elseif info.sender then
                            f.module:HandleMessage(info.sender, playerName, info.messageText, lineID, timeStamp, playerClass);
                        end
                    end
                end
            end
            onHold[uKey] = nil;
        end
        f.elapsed = 0;
    end
end)

function ForeverTBDWhispersMixin:HandleMessage(sender, recipient, messageText, lineID, timeStamp, playerClass)
    local isRestricted = addon.Api.CheckChatSecrets()
    if (isRestricted == true) then
        f.module = self;

        local uKey = string.format("%d:%d", lineID, timeStamp);

        if issecretvalue(sender) then
            onHold[uKey] = {
                messageText = messageText,
                recipient = ThisCharacter,
            }

        elseif issecretvalue(recipient) then
            onHold[uKey] = {
                messageText = messageText,
                sender = ThisCharacter,
            }
        end

        return;
    end

    -- if issecretvalue(sender) then
    --     print("sender is secret")
    --     return;
    -- end
    -- if issecretvalue(recipient) then
    --     print("recipient is secret")
    --     return;
    -- end

    if (playerClass) then
        table.insert(self.whispers, {
            sender = sender,
            recipient = recipient,
            timeStamp = timeStamp,
            messageText = messageText,
            playerClass = playerClass,
        })
    else
        local playerLocation = PlayerLocation:CreateFromChatLineID(lineID);
        if playerLocation then
            local _, playerClass = C_PlayerInfo.GetClass(playerLocation);
            if playerClass then
                table.insert(self.whispers, {
                    sender = sender,
                    recipient = recipient,
                    timeStamp = timeStamp,
                    messageText = messageText,
                    playerClass = playerClass,
                })
            end
        end
    end
    self:RefreshCharacterList();
    if (self.currentChatHistoryRecipient ~= nil) then
        self:LoadChatHistory(self.currentChatHistoryRecipient);
    end
end

function ForeverTBDWhispersMixin:CHAT_MSG_WHISPER(...)
    --local text, playerName, languageName, channelName, playerName2, specialFlags, zoneChannelID, channelIndex, channelBaseName, languageID, lineID, guid, bnSenderID, isMobile, isSubtitle, hideSenderInLetterbox, suppressRaidIcons = ...;
    local messageText, playerName, languageName, channelName, player2Name = ...;
    local lineID = select(11, ...);
    local timestamp = time();
    self:HandleMessage(playerName, ThisCharacter, messageText, lineID, timestamp);
end

function ForeverTBDWhispersMixin:CHAT_MSG_WHISPER_INFORM(...)
    --local text, playerName, languageName, channelName, playerName2, specialFlags, zoneChannelID, channelIndex, channelBaseName, languageID, lineID, guid, bnSenderID, isMobile, isSubtitle, hideSenderInLetterbox, suppressRaidIcons = ...;
    local messageText, playerName, languageName, channelName, player2Name = ...;
    --print(playerName, player2Name, messageText);
    local lineID = select(11, ...);
    local timestamp = time();
    self:HandleMessage(ThisCharacter, playerName, messageText, lineID, timestamp);
end


function ForeverTBDWhispersMixin:LoadChatHistory(playerName)

    --if its false it means we deleted a chat and that chat is the current active chat
    --kill the comms and chat history
    -- if (playerName == false) then
    --     self.currentChatHistoryRecipient = nil;
    --     self.ChatHistoryRecipientName:SetText("");
    --     self.MessagesScrollBox:SetDataProvider(CreateDataProvider());
    --     return;
    -- end

    self.currentChatHistoryRecipient = playerName;
    self.ChatHistoryRecipientName:SetText(playerName);
    if self.whispers then
        local t = {};
        local dateTable;
        for _, whisper in ipairs(self.whispers) do
            if (whisper.sender == playerName) or (whisper.recipient == playerName) then
                if dateTable == nil then
                    dateTable = date("*t", whisper.timeStamp);
                    table.insert(t, {
                        isDateDivider = true,
                        timeStamp = whisper.timeStamp
                    })
                else
                    local dt = date("*t", whisper.timeStamp);
                    --print(dateTable.year, dt.year, dateTable.yday, dt.yday)
                    if dt.year == dateTable.year then
                        if dt.yday > dateTable.yday then
                            table.insert(t, {
                                isDateDivider = true,
                                timeStamp = whisper.timeStamp
                            })
                            dateTable = date("*t", whisper.timeStamp);
                        end
                    elseif (dt.year > dateTable.year) then
                        table.insert(t, {
                            isDateDivider = true,
                            timeStamp = whisper.timeStamp
                        })
                        dateTable = date("*t", whisper.timeStamp);
                    end
                end
                table.insert(t, whisper);
            end
        end
        if (#t > 1) then
            table.sort(t, function(a,b)
                return a.timeStamp < b.timeStamp;
            end)
        end
        local DataProvider = CreateDataProvider(t);
        self.MessagesScrollBox:SetDataProvider(DataProvider);
        self.MessagesScrollBox:ScrollToEnd();
    end
end

local function GetMyCharactersFaction(name)
    for _, character in ipairs(addon.Characters) do
        if (name == character:GetName("chat")) then
            return character:GetFaction();
        end
    end
end

function ForeverTBDWhispersMixin:RefreshCharacterList()
    local DataProvider = CreateDataProvider();
    local playersSeen = {};

    -- table.sort(self.whispers, function(a, b)
    --     return a.timeStamp < b.timeStamp;
    -- end)

    --is this wise for a bigger chat data table?
    local timeSortedCharacterList = {}
    for _, whisper in ipairs(self.whispers) do
        table.insert(timeSortedCharacterList, whisper)
    end
    table.sort(timeSortedCharacterList, function(a, b)
        return a.timeStamp > b.timeStamp;
    end)

    local faction;

    --if timeSortedCharacterList then
    for _, whisper in ipairs(timeSortedCharacterList) do

        if whisper.sender and whisper.recipient then
        
            faction = nil;

            if MyCharacters[whisper.sender] then
                faction = MyCharacters[whisper.sender].faction;
                --print("sender", whisper.messageText, faction);
            elseif MyCharacters[whisper.recipient] then
                faction = MyCharacters[whisper.recipient].faction;
                --print("recipient", whisper.messageText, faction);
            else
                if (whisper.sender == ThisCharacter) or (whisper.recipient == ThisCharacter) then
                    faction = UnitFactionGroup("player");
                end
            end

            --print(whisper.sender, whisper.recipient)

            --[[
                Can I extract a faction for the other player based on my characters that /w them?
            ]]

            --handle the inbound messages using the .sender field
            if (playersSeen[whisper.sender] == nil) and (whisper.sender ~= ThisCharacter) and (MyCharacters[whisper.sender] == nil) then
                DataProvider:Insert({
                    name = whisper.sender,
                    class = whisper.playerClass,
                    faction = faction,
                    onClick = function()
                        self:LoadChatHistory(whisper.sender);
                    end,
                });
                playersSeen[whisper.sender] = true;
            end

            --for instances where we send a message before receiving one
            if ((whisper.sender == ThisCharacter) or (MyCharacters[whisper.sender] ~= nil)) and (whisper.recipient ~= ThisCharacter) then

                --check we haven't loaded this chat already from a message received
                if (playersSeen[whisper.recipient] == nil) then
                    DataProvider:Insert({
                        name = whisper.recipient,
                        class = whisper.playerClass,
                        faction = faction,
                        onClick = function()
                            self:LoadChatHistory(whisper.recipient);
                        end,
                    });
                    playersSeen[whisper.recipient] = true;
                end
            end
        end
    end

    timeSortedCharacterList = nil;

    self.CharacterScrollBox:SetDataProvider(DataProvider);
end