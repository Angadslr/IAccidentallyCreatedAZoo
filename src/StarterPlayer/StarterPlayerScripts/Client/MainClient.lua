-- // StarterPlayer/StarterPlayerScripts/Client/MainClient.lua
-- This is your main client script. Rojo will sync it to StarterPlayerScripts in Roblox Studio.

local Players = game:GetService("Players")
local player = Players.LocalPlayer

print("[MainClient] Client initialized!")

-- Example: When the character spawns
player.CharacterAdded:Connect(function(character)
	print($"[MainClient] {player.Name}'s character spawned!")
end)
