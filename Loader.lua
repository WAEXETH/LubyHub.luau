if not game:IsLoaded() then
    game.Loaded:Wait()
end

local BASE = "https://raw.githubusercontent.com/WAEXETH/RubyHub.luau/refs/heads/main/"

local SAKURA_FALLBACK = true

local SAKURA = { name = "Sakura Stand", file = "SakuraStand.lua" }

local Maps = {
    [8534845015]      = SAKURA,
    [9301186334]      = { name = "Rider World",           file = "RiderWorld.lua" },
    [5130598377]      = { name = "A Universal Time",      file = "AUT.lua" },
    [137604575642443] = { name = "Last Run",              file = "LastRun.lua" },
    [80349677404572]  = { name = "Feed Your Teto",        file = "FeedYourTeto.lua" },
    [95721658376580]  = { name = "Multicrew Tank Combat", file = "MTC.lua" },
    [6608498361]      = { name = "Cursed Tank Simulator", file = "ESPCTS.lua" },
}

local function detect()
   
    local entry = Maps[game.PlaceId] or Maps[game.GameId]
    if entry then return entry end

   
    local ok, info = pcall(function()
        return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId)
    end)
    if ok and info and type(info.Name) == "string" then
        if info.Name:lower():find("sakura", 1, true) then
            return SAKURA
        end
    end

 
    if SAKURA_FALLBACK then
        return SAKURA
    end
    return nil
end

local entry = detect()

if not entry then
    warn("[Ruby Hub] แมพนี้ยังไม่รองรับ | PlaceId:", game.PlaceId)
    return
end

local ok, src = pcall(game.HttpGet, game, BASE .. entry.file)
if not ok then
    warn("[Ruby Hub] โหลดสคริปต์ไม่สำเร็จ:", src)
    return
end

local fn, err = loadstring(src)
if not fn then
    warn("[Ruby Hub] สคริปต์ error:", err)
    return
end

print("[Ruby Hub] กำลังโหลด:", entry.name)
fn()
