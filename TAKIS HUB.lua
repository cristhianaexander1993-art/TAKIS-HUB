
-- 🌶️ TAKIS HUB
-- Version 1.0
-- Roblox Studio - LocalScript

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "TAKIS_HUB"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(290, 300)
main.Position = UDim2.new(0.5, -145, 0.5, -150)
main.BackgroundColor3 = Color3.fromRGB(65, 20, 95)
main.Active = true
main.Draggable = true
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 16)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 55)
title.BackgroundColor3 = Color3.fromRGB(120, 35, 145)
title.Text = "🌶️ TAKIS HUB"
title.TextColor3 = Color3.fromRGB(255, 225, 0)
title.Font = Enum.Font.GothamBold
title.TextSize = 23
title.Parent = main

local function makeButton(name, y, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.85, 0, 0, 42)
    btn.Position = UDim2.new(0.075, 0, 0, y)
    btn.BackgroundColor3 = Color3.fromRGB(125, 40, 150)
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 15
    btn.Text = name .. " : OFF"
    btn.Parent = main

    Instance.new("UICorner", btn)

    local active = false

    btn.Activated:Connect(function()
        active = not active
        btn.Text = name .. (active and " : ON" or " : OFF")
        callback(active)
    end)
end

local function practiceESP(enabled)
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Model") and obj.Name == "PracticeDummy" then
            local highlight = obj:FindFirstChild("PracticeHighlight")

            if enabled then
                if not highlight then
                    highlight = Instance.new("Highlight")
                    highlight.Name = "PracticeHighlight"
                    highlight.FillColor = Color3.fromRGB(255, 220, 0)
                    highlight.OutlineColor = Color3.fromRGB(180, 0, 255)
                    highlight.Parent = obj
                end
            elseif highlight then
                highlight:Destroy()
            end
        end
    end
end

makeButton("ESP PRACTICA", 75, practiceESP)

makeButton("AIM TRAINER", 130, function(on)
    print("Entrenamiento de puntería:", on)
end)

makeButton("AUTO PRACTICA", 185, function(on)
    print("Práctica automática:", on)
end)

local close = Instance.new("TextButton")
close.Size = UDim2.new(0.85, 0, 0, 35)
close.Position = UDim2.new(0.075, 0, 0, 245)
close.Text = "CERRAR"
close.TextColor3 = Color3.new(1, 1, 1)
close.BackgroundColor3 = Color3.fromRGB(180, 35, 50)
close.Parent = main

close.Activated:Connect(function()
    gui:Destroy()
end)

print("🌶️ TAKIS HUB cargado correctamente")
