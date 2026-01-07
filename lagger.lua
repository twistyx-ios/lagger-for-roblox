-- SERVER LAGGER WITH GUI
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- RemoteEvent для управления GUI
local lagEvent = Instance.new("RemoteEvent")
lagEvent.Name = "LagEvent"
lagEvent.Parent = ReplicatedStorage

-- Таблица для всех частей
local parts = {}

-- Сила лагов
local PART_COUNT = 3000
local ROTATE = true

-- Функция создать объекты
local function createParts()
    for i = 1, PART_COUNT do
        local p = Instance.new("Part")
        p.Size = Vector3.new(2,2,2)
        p.Anchored = true
        p.Position = Vector3.new(
            math.random(-300,300),
            math.random(50,300),
            math.random(-300,300)
        )
        p.Parent = workspace
        parts[#parts+1] = p
    end
end

createParts()

local enabled = false
local initiator = nil

-- RenderStepped для движения объектов
RunService.Heartbeat:Connect(function()
    if not enabled then return end
    for _, p in ipairs(parts) do
        p.CFrame = p.CFrame * CFrame.Angles(0.05, 0.05, 0)
    end
end)

-- Обработка кнопки GUI
lagEvent.OnServerEvent:Connect(function(player)
    if enabled then
        enabled = false
        initiator = nil
    else
        enabled = true
        initiator = player
    end
end)

-- Ключевой момент: только клиенты кроме инициатора получают лаг
Players.PlayerAdded:Connect(function(plr)
    if plr ~= initiator then
        lagEvent:FireClient(plr)
    end
end)
