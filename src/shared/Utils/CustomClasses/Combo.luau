local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Signal = require(ReplicatedStorage.Packages.Signal)

local Combo = {}
Combo.__index = Combo

local function requiredForLevel(level)
	return math.max(2, (level - 1) * 2)
end

function Combo.new(comboSettings)
	local self = table.clone(comboSettings)

	self.counter = 0

	self.CounterChanged = Signal.new()
	self.LevelChanged = Signal.new()

	return setmetatable(self, Combo)
end

function Combo:_startDecay()
	if self._conn then return end

	self._conn = RunService.Heartbeat:Connect(function(dt)
		self:_update(dt)
	end)
end

function Combo:_stopDecay()
	if self._conn then
		self._conn:Disconnect()
		self._conn = nil
	end
end

function Combo:_update(dt)
	local effectiveDecay = self.decayPerSecond * (self.level ^ self.decayExponent)
	self.counter = math.max(0, self.counter - effectiveDecay * self.timeMultiplier * dt)

	if self.counter <= 0 then
		self:_loseLevel()
	else
		self.CounterChanged:Fire(self.counter, self:_maxCounter())
	end
end

function Combo:_loseLevel()
	if self.level > 1 then
		self.level -= 1
		self.LevelChanged:Fire(self.level, self.level + 1)

		self.counter = self:_maxCounter()
		self.CounterChanged:Fire(self.counter, self:_maxCounter())
	else
		self.level = 1
		self.counter = 0
		self.CounterChanged:Fire(0, self:_maxCounter())
		self:_stopDecay()
	end
end

function Combo:_maxCounter()
	return requiredForLevel(self.level)
end

function Combo:onSuccessfulAction()
	local isMaxLevel = self.level == self.maxLevel

	if isMaxLevel then
		self.counter = math.clamp(self.counter + self.gainPerAction, 0, self:_maxCounter())
	else
		self.counter += self.gainPerAction
	end

	while self.counter >= self:_maxCounter() and not isMaxLevel do
		self.counter -= (self:_maxCounter() - (self:_maxCounter() / 7))
		self.level += 1
		self.LevelChanged:Fire(self.level, self.level - 1)
	end

	self.CounterChanged:Fire(self.counter, self:_maxCounter())
	self:_startDecay()
end

function Combo:Destroy()
	if self._conn then self._conn:Disconnect() end
end

return Combo
