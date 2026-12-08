if not game:IsLoaded() then
    game.Loaded:Wait()
end

local BASE = "https://raw.githubusercontent.com/WAEXETH/LubyHub.luau/refs/heads/main/"

-- false = แมพที่ไม่รู้จักจะไม่รันอะไร (แนะนำตอนนี้)
local SAKURA_FALLBACK = false

local SAKURA = { name = "Sakura Stand", file = "SakuraStand.lua" }

local Maps = {
    [8534845015]      = SAKURA,
    [9301186334]      = { name = "Rider World",           file = "RiderWorld.lua" },
    [5130598377]      = { name = "A Universal Time",      file = "AUT.lua" },
    [137604575642443] = { name = "Last Run",              file = "LastRun.lua" },
    [95721658376580]  = { name = "Multicrew Tank Combat", file = "MTC.lua" },
    [6608498361]      = { name = "Cursed Tank Simulator", file = "ESPCTS.lua" },
}

local gameName = "?"
pcall(function()
    gameName = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
end)

print("[Luby Hub] PlaceId:", game.PlaceId, "| GameId:", game.GameId, "| ชื่อเกม:", gameName)

local function detect()
    local entry = Maps[game.PlaceId] or Maps[game.GameId]
    if entry then return entry, "ตรงกับ PlaceId/GameId" end

    if type(gameName) == "string" and gameName:lower():find("sakura", 1, true) then
        return SAKURA, "ตรงกับชื่อเกม"
    end

    if SAKURA_FALLBACK then
        return SAKURA, "fallback"
    end
    return nil
end

local entry, reason = detect()

if not entry then
    warn("[Luby Hub] แมพนี้ยังไม่รองรับ | PlaceId:", game.PlaceId, "| ชื่อเกม:", gameName)
    return
end

local ok, src = pcall(game.HttpGet, game, BASE .. entry.file)
if not ok then
    warn("[Luby Hub] โหลดสคริปต์ไม่สำเร็จ:", src)
    return
end

local fn, err = loadstring(src)
if not fn then
    warn("[Luby Hub] สคริปต์ error:", err)
    return
end

print("[Luby Hub] กำลังโหลด:", entry.name, "|", reason)
fn()
