-- // ReplicatedStorage/lib/PlayerData.lua
-- Example module script for managing player data
-- This goes in ReplicatedStorage/lib in Roblox Studio

local PlayerData = {}
PlayerData.__index = PlayerData

-- Type definition for Luau LSP
---@class PlayerData
---@field Coins number
---@field XP number
---@field Level number

function PlayerData.new(player: Player)
	local self = setmetatable({}, PlayerData)
	self.Coins = 0
	self.XP = 0
	self.Level = 1
	return self
end

return PlayerData
