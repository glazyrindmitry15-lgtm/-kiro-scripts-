-- rpc.lua | Kiro Scripts - Discord Rich Presence (BloxstrapRPC)
local env = (getgenv and getgenv()) or _G or shared
local K = env.K or _G.K or shared.K or {}
env.K = K
_G.K = K

K.Settings = K.Settings or {}
K.Settings.Misc = K.Settings.Misc or {}
if K.Settings.Misc.RPC == nil then K.Settings.Misc.RPC = true end

if type(K.GetSetting) ~= "function" then
    function K.GetSetting(path)
        if type(path) ~= "string" then return nil end
        if K.Settings[path] ~= nil then return K.Settings[path] end
        local current = K.Settings
        for part in string.gmatch(path, "[^%.]+") do
            if type(current) == "table" and current[part] ~= nil then
                current = current[part]
            else return nil end
        end
        return current
    end
end

if type(K.SetSetting) ~= "function" then
    function K.SetSetting(path, value)
        if type(path) ~= "string" then return end
        K.Settings[path] = value
        local parts = {}
        for part in string.gmatch(path, "[^%.]+") do table.insert(parts, part) end
        local current = K.Settings
        for i = 1, #parts - 1 do
            local key = parts[i]
            if type(current[key]) ~= "table" then current[key] = {} end
            current = current[key]
        end
        current[parts[#parts]] = value
    end
end

local function G(path, default)
    local v = K.GetSetting(path)
    if v == nil then return default end
    return v
end

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local lastRPCUpdate = 0
local RPC_INTERVAL = 15

local function getGameName()
    local id = K.GameId or "unknown"
    if id == "fust" then return "FUST" end
    if id == "cs_go" then return "CS:GO" end
    if id == "valiant_district" then return "Valiant District" end
    if id == "kit_pvp_ffa" then return "Kit PvP FFA" end
    if id == "fps_one_tap" then return "FPS One Tap" end
    if id == "trident_survival" then return "Trident Survival" end
    return "Unknown"
end

local function sendRPC()
    if not G("Misc.RPC", true) then return end
    
    local now = tick()
    if now - lastRPCUpdate < 15 then return end
    lastRPCUpdate = now

    local gameName = getGameName()
    local details = "Играет с KIRO HACK v1.2.0"
    local state = "[" .. gameName .. "]"
    
    local json = string.format('{"details":"%s","state":"%s","largeImage":{"assetId":135051563569214,"hoverText":"KIRO HACK"},"smallImage":{"assetId":135051563569214,"hoverText":"v1.2.0"}}', details, state)
    print("[BloxstrapRPC] " .. json)
end

task.spawn(function()
    while task.wait(15) do
        pcall(sendRPC)
    end
end)

print("[KIRO RPC] BloxstrapRPC module loaded. Game: " .. (K.GameId or "unknown"))
return K