local scriptUrl = "https://raw.githubusercontent.com/FRITExCN/Private-S-cript/refs/heads/main/Private.lua"

local queue = (syn and syn.queue_on_teleport) or queue_on_teleport or (fluxus and fluxus.queue_on_teleport)

if queue then
    game:GetService("Players").LocalPlayer.OnTeleport:Connect(function(State)
        if State == Enum.TeleportState.Started then
            queue(string.format([[
                repeat task.wait() until game:IsLoaded()
                task.wait(1)
                loadstring(game:HttpGet('%s'))()
            ]], scriptUrl))
        end
    end)
end
