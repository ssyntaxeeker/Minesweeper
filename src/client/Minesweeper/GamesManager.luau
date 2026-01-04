local ReplicatedStorage = game:GetService("ReplicatedStorage")

local BindComboVisuals = require(ReplicatedStorage.Modules.Minesweeper.Combo.BindComboVisuals)
local BindLivesUI = require(ReplicatedStorage.Modules.Minesweeper.ExtraUI.BindLivesUI)
local Board = require(ReplicatedStorage.Shared.Utils.CustomClasses.Board)
local BoardUIBuilder = require(ReplicatedStorage.Modules.Minesweeper.BoardUIBuilder)
local ChangeLevelUI = require(ReplicatedStorage.Modules.Minesweeper.ExtraUI.ChangeLevelUI)
local Combo = require(ReplicatedStorage.Shared.Utils.CustomClasses.Combo)
local FallbackSettings = require(ReplicatedStorage.Shared.Config.FallbackSettings)
local GameInterface = require(ReplicatedStorage.Modules.Minesweeper.GameInterface)
local Janitor = require(ReplicatedStorage.Packages.Janitor)

local GamesManager = {}

local function reconcileSettings(settings, fallbackSettings)
	for fallbackName, fallbackValue in fallbackSettings do
		if settings[fallbackName] then continue end

		settings[fallbackName] = fallbackValue
	end
end

function GamesManager.Start(UI, boardSettings, comboSettings)
	if GameInterface.RunningGame == true then return end
	GameInterface.RunningGame = true

	local gameFrame = UI:FindFirstChild("Main")
	local comboFrame = UI:FindFirstChild("Combo")
	local livesFrame = UI:FindFirstChild("Lives")
	local levelFrame = UI:FindFirstChild("Level")
	if not gameFrame then
		warn(`Failed to start game - Not every necessary frame was found`)
		return
	end

	-- Initializing this here because I know I'll get lazy when testing and won't put anything in the params other than the rootFrame
	boardSettings = boardSettings or {}
	comboSettings = comboSettings or {}

	reconcileSettings(boardSettings, FallbackSettings.Board)
	reconcileSettings(comboSettings, FallbackSettings.Combo)

	boardSettings.gameType = UI:GetAttribute("Gamemode")

	local janitor = Janitor.new()

	local board = Board.new(boardSettings)
	janitor:Add(board, "Destroy")

	local UIMap = BoardUIBuilder(board, gameFrame, janitor)

	GameInterface.Signals.HookBoardSignals:Fire(board, UIMap)

	BindLivesUI(livesFrame, board)
	ChangeLevelUI(levelFrame, board)

	local combo = Combo.new(comboSettings)
	janitor:Add(combo, "Destroy")

	BindComboVisuals(combo, comboFrame, janitor)
	board:attachCombo(combo)

	GameInterface.currentJanitor = janitor
	GameInterface.rootUI = UI

	janitor:Add(function()
		GameInterface.rootUI = nil
		GameInterface.currentJanitor = nil

		GameInterface.RunningGame = false
	end)

	return janitor
end

return GamesManager
