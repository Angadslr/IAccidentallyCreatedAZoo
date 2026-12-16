-- // ServerScriptService/ServerScripts/MainServer.lua
-- This is your main server script. Rojo will sync it to ServerScriptService in Roblox Studio.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

-- RemoteEvents go in ReplicatedStorage for server-client communication
local Remotes = Instance.new("Folder")
Remotes.Name = "Remotes"
Remotes.Parent = ReplicatedStorage

print("[MainServer] Server initialized!")

-- Example: Player joined handler
Players.PlayerAdded:Connect(function(player)
	print($"[MainServer] {player.Name} joined the zoo!")
end)

Players.PlayerRemoving:Connect(function(player)
	print($"[MainServer] {player.Name} left the zoo!")
end)
