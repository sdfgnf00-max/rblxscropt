-- Script (server) -> ServerScriptService
-- Keeps every character loaded on all devices, so ESP sees far players too.
local Players = game:GetService("Players")

local function keepLoaded(character)
	task.wait(1) -- setting it right at spawn is unreliable
	if character.Parent then
		character.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
	end
end

local function setup(player)
	player.CharacterAdded:Connect(keepLoaded)
	if player.Character then
		task.spawn(keepLoaded, player.Character)
	end
end

Players.PlayerAdded:Connect(setup)
for _, player in ipairs(Players:GetPlayers()) do
	task.spawn(setup, player)
end
