local addonName, addon = ...

local AceComm = LibStub:GetLibrary("AceComm-3.0")
local Encoding = C_EncodingUtil
local compressionMethod = Enum.CompressionMethod.Deflate

local Comms = {
    prefix = "Forever",
    priority = "NORMAL",
    protocolVersion = 2,
    Handlers = {},
}

function Comms:Init()
    if self.initialized then
        return
    end
    AceComm:Embed(self)
    self:RegisterComm(self.prefix)
    self.initialized = true
end

function Comms:SerializeAndCompressMessage(message)
    local serialized = Encoding.SerializeCBOR(message)
    local compressed = Encoding.CompressString(serialized, compressionMethod)
    if not compressed then return nil end
    return Encoding.EncodeBase64(compressed)
end

function Comms:DecodeAndDeserializeMessage(message)
    local decoded = Encoding.DecodeBase64(message)
    if not decoded then return nil end
    local decompressed = Encoding.DecompressString(decoded, compressionMethod)
    if not decompressed then return nil end
    return Encoding.DeserializeCBOR(decompressed)
end

function Comms:SendMessage(event, data, channel, target)
    if not self.initialized then return false, "Comms not initialized" end
    if (self.Handlers[event] == nil) then
        return false, "Unregistered event"
    end
    if type(data) ~= "table" then
        return false, "Expected a table"
    end
    if channel == "GUILD" then
        if not IsInGuild() then
            return false, "Not in a guild"
        end
        target = nil
    elseif channel == "WHISPER" then
        if type(target) ~= "string" or target == "" then
            return false, "Whisper target required"
        end
    else
        return false, "Unsupported channel"
    end

    local message = {
        version = self.protocolVersion,
        event = event,
        payload = data,
    }
    local success, encoded = pcall(self.SerializeAndCompressMessage, self, message)
    if not success or type(encoded) ~= "string" then return false, "Encoding failed" end
    --print(encoded, channel, target)
    self:SendCommMessage(self.prefix, encoded, channel, target, self.priority)
    return true -- Queued for sending; not a delivery acknowledgement.
end

function Comms:SendGuildMessage(event, data)
    return self:SendMessage(event, data, "GUILD")
end

function Comms:SendWhisperMessage(event, data, target)
    return self:SendMessage(event, data, "WHISPER", target)
end

function Comms:OnCommReceived(prefix, message, distribution, sender)
    --print("OnCommReceived", distribution)
    if prefix ~= self.prefix then return end
    if distribution ~= "GUILD" and distribution ~= "WHISPER" then return end

    local success, data = pcall(self.DecodeAndDeserializeMessage, self, message)
    if not success or type(data) ~= "table" then return end
    if data.version ~= self.protocolVersion then return end
    if type(data.event) ~= "string" or type(data.payload) ~= "table" then return end

    local handler = self.Handlers[data.event]
    if type(handler) == "function" then
        handler(data.payload, sender, distribution)
    end
end

function Comms:RegisterHandler(event, handler)
    assert(type(event) == "string" and event ~= "", "Invalid event")
    assert(type(handler) == "function", "Expected a function")
    self.Handlers[event] = handler
end

function Comms:UnregisterHandler(event)
    self.Handlers[event] = nil
end

addon.Comms = Comms
