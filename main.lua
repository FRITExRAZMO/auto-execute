local scriptUrl = "https://raw.githubusercontent.com/FRITExCN/Private-S-cript/refs/heads/main/Private.lua"

local queue = queue_on_teleport or 
              queueonteleport or
              (syn and syn.queue_on_teleport) or 
              (fluxus and fluxus.queue_on_teleport) or
              (getgenv and getgenv().queue_on_teleport) or
              (KRNL and KRNL.queue_on_teleport)

local function setupQueue()
    if queue then
        queue(string.format([[
            repeat task.wait() until game:IsLoaded()
            task.wait(1)
            loadstring(game:HttpGet('%s'))()
        ]], scriptUrl))
    end
end

setupQueue()

local success = pcall(function()
    game:GetService("Players").LocalPlayer.OnTeleport:Connect(function(State)
        if State == Enum.TeleportState.Started then
            setupQueue()
        end
    end)
end)

if not success then
    game:GetService("Players").LocalPlayer.OnTeleport:Connect(function()
        setupQueue()
    end)
end
