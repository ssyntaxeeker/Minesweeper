local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Signal = require(ReplicatedStorage.Packages.Signal)

local GameInterface = {
	RunningGame = false,

	currentJanitor = nil,
	rootUI = nil,

	Signals = {
		HookBoardSignals = Signal.new(),
	},
}

return GameInterface
