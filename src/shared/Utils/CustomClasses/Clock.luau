local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Signal = require(ReplicatedStorage.Packages.Signal)

local Clock = {}
Clock.__index = Clock

function Clock.new()
	local self = setmetatable({}, Clock)

	self.running = false
	self.startTime = 0
	self.elapsed = 0

	self.conn = nil

	self.Started = Signal.new()
	self.Stopped = Signal.new()
	self.Tick = Signal.new()
	self.ResetSignal = Signal.new()

	return self
end

function Clock:Start()
	if self.running then return end

	self.running = true
	self.startTime = os.clock() - self.elapsed

	self.Started:Fire()

	self.conn = RunService.RenderStepped:Connect(function()
		self.elapsed = os.clock() - self.startTime
		self.Tick:Fire(self.elapsed)
	end)
end

function Clock:Stop()
	if not self.running then return end

	self.running = false

	if self.conn then
		self.conn:Disconnect()
		self.conn = nil
	end

	self.Stopped:Fire(self.elapsed)

	return self.elapsed
end

function Clock:Reset()
	self:Stop()
	self.elapsed = 0
	self.startTime = 0
	self.ResetSignal:Fire()
end

function Clock:GetTime()
	return self.elapsed
end

function Clock:IsRunning()
	return self.running
end

function Clock:Destroy()
	if not self.Started then return end

	self:Stop()
	self.Started:Destroy()
	self.Stopped:Destroy()
	self.Tick:Destroy()
	self.ResetSignal:Destroy()
end

return Clock
