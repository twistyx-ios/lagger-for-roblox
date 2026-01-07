-- CLIENT LAGGER + GUI
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

-- GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player:WaitForChild("PlayerGui")

local button = Instance.new("TextButton")
button.Size = UDim2.new(0,200,0,50)
button.Position = UDim2.new(0,50,0,50)
button.Text = "Lag All Except Me"
button.Parent = screenGui

button.MouseButton1Click:Connect(function()
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= player then
            -- создаём лаг у других клиентов (через телепортацию частей)
            local p = Instance.new("Part")
            p.Size = Vector3.new(5,5,5)
            p.Anchored = true
            p.Position = Vector3.new(math.random(-200,200),50,math.random(-200,200))
            p.Parent = workspace
            RunService.RenderStepped:Connect(function()
                p.CFrame = p.CFrame * CFrame.Angles(0.1,0.1,0)
            end)
        end
    end
end)
