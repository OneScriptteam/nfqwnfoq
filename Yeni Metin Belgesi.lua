if not game:IsLoaded() then return end
local CheatEngineMode = false
if (not getgenv) or (getgenv and type(getgenv) ~= "function") then CheatEngineMode = true end
if getgenv and not getgenv().shared then CheatEngineMode = true; getgenv().shared = {}; end
if getgenv and not getgenv().debug then CheatEngineMode = true; getgenv().debug = {traceback = function(string) return string end} end
if getgenv and not getgenv().require then CheatEngineMode = true; end
if getgenv and getgenv().require and type(getgenv().require) ~= "function" then CheatEngineMode = true end

local debugChecks = {
    Type = "table",
    Functions = {
        "getupvalue",
        "getupvalues",
        "getconstants",
        "getproto"
    }
}

local function checkExecutor()
    if identifyexecutor ~= nil and type(identifyexecutor) == "function" then
        local suc, res = pcall(function()
            return identifyexecutor()
        end)   
        -- Xeno kara listeden çıkarıldı
        local blacklist = {'solara', 'cryptic', 'ember', 'ronix'}
        local core_blacklist = {'solara'} 
        if suc then
            for i,v in pairs(blacklist) do
                if string.find(string.lower(tostring(res)), v) then CheatEngineMode = true end
            end
            for i,v in pairs(core_blacklist) do
                if string.find(string.lower(tostring(res)), v) then
                    pcall(function()
                        getgenv().queue_on_teleport = function() warn('queue_on_teleport disabled!') end
                    end)
                end
            end
        end
    end
end
task.spawn(function() pcall(checkExecutor) end)

shared.CheatEngineMode = shared.CheatEngineMode or CheatEngineMode

-- Anticheat kapalıysa devam
local IS_DOWN = false

if IS_DOWN and not shared.BYPASS_VW_PROTECTION then
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "Voidware | Ink Game",
        Text = "Voidware is currently down! Please wait until we patch the anticheat once again :c",
        Duration = 10
    })
else
    local commit = shared.CustomCommit and tostring(shared.CustomCommit) or "6f705b948e00be6c4b2e0dbac9862e073b154de7"

    task.spawn(function()
        pcall(function()
            if not hookmetamethod then return end
            loadstring(game:HttpGet("https://raw.githubusercontent.com/VapeVoidware/VW-Add/"..tostring(commit).."/inkgamereducer.lua", true))()
        end)
    end)

    loadstring(game:HttpGet("https://raw.githubusercontent.com/VapeVoidware/VW-Add/"..tostring(commit).."/newinkgame.lua", true))()
end