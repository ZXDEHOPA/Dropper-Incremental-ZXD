

-- Made by ZXD --

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GuiService = game:GetService("GuiService")
local LocalPlayer = Players.LocalPlayer

local okVIM, VIM = pcall(function()
	return game:GetService("VirtualInputManager")
end)
if not okVIM then
	VIM = nil
end

local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

-- size the spawn region gets while Auto collect coins is ON (change it here if you want)
local REGION_SIZE = Vector3.new(100, 20, 100)

-- how often the challenge Start call is sent (seconds)
local CHALLENGE_INTERVAL = 0.1

-- ===== shared state =====
local alive = true
local debugOn = false
local conn = nil
local errWarned = false

-- auto firefly (keeps the Firefly model above the local player)
local fireflyOn = false
local fireflyHeight = 6 -- studs above the player's HumanoidRootPart
local fireflyInterval = 0.05 -- seconds between position updates
local lastFireflyUpdate = 0
local fireflyWarned = false

-- auto fish
local autoOn = false
local inputMethod = "Touch"
local deadband = 12 -- px
local holding = false
local inputBroken = false
local lane, zone, fish = nil, nil, nil
local wasFound = false
local lastFishX, lastMove, lastDbg = nil, 0, 0
local reelBusy = false -- true while the reel minigame is running
local TOUCH_ID = 1

-- auto pulls debris (Auto Click tab): holds the input, and every "delay" seconds does a quick click
local autoHoldOn = false
local autoHoldInput = "Touch" -- "Touch" or "Click"
local autoHoldDelay = 60 -- seconds between quick clicks
local autoHoldRunId = 0
local autoHoldHolding = false
local autoHoldBroken = false
local AUTOHOLD_TOUCH_ID = 2 -- different id than Auto Fish so they don't collide

-- auto kite (Auto Click tab): holds the kite button through the Kite remote
local kiteOn = false
local kiteWarned = false

-- auto golden circle (kite minigame): clicks when the Ring shrinks to the gold size
local goldenOn = false
local goldenInput = "Touch" -- "Touch" or "Click"
local goldenSize = 60 -- Ring AbsoluteSize where it turns gold
local goldenEarly = 3 -- click this many px before the gold size (covers input delay)
local ringRef = nil
local lastRingSearch = 0
local goldenArmed = true
local goldenClicking = false
local goldenWarned = false
local lastGoldenDbg = 0
local GOLDEN_TOUCH_ID = 3

-- coins
local collectOn = false
local returnOn = true
local coinMethod = "Pull" -- "Pull", "Teleport" or "Touch"
local delaySec = 0.15
local pullInterval = 0.1
local maxDist = 0 -- 0 = no limit
local runId = 0
local originCF = nil
local lastPull, lastPullDbg = 0, 0
local touchWarned = false
local missingWarned = false
local attempts = setmetatable({}, { __mode = "k" })
local blacklist = setmetatable({}, { __mode = "k" })

-- challenge spam
local challengeOn = false
local challengeRunId = 0
local challengeWarned = false

-- spawn region
local regionRef = nil



