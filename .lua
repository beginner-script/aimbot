local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local Camera = game.Workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

-- FOV 원 설정
local fovRadius = 200
local fovCircle = Drawing.new("Circle")
fovCircle.Thickness = 1
fovCircle.NumSides = 100
fovCircle.Radius = fovRadius
fovCircle.Filled = false
fovCircle.Color = Color3.fromRGB(0, 255, 0)
fovCircle.Visible = true

-- 우클릭 상태
local aiming = false

-- 원 위치 갱신
game:GetService("RunService").RenderStepped:Connect(function()
    fovCircle.Position = Vector2.new(Mouse.X, Mouse.Y + 36)
end)

-- FOV 안에서 가장 가까운 머리 찾기
local function getClosestToFOV()
    local closest, closestDist = nil, fovRadius
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Head") then
            local headPos, onScreen = Camera:WorldToViewportPoint(player.Character.Head.Position)
            if onScreen then
                local dist = (Vector2.new(headPos.X, headPos.Y) - Vector2.new(Mouse.X, Mouse.Y)).Magnitude
                if dist < closestDist then
                    closest = player.Character.Head
                    closestDist = dist
                end
            end
        end
    end
    return closest
end

-- 카메라 따라가기
game:GetService("RunService").RenderStepped:Connect(function()
    if aiming then
        local targetHead = getClosestToFOV()
        if targetHead then
            Camera.CFrame = CFrame.new(Camera.CFrame.Position, targetHead.Position)
        end
    end
end)

-- 우클릭 누르면 aiming 시작
UIS.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton2 then
        aiming = true
    end
end)

-- 우클릭 떼면 aiming 해제
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton2 then
        aiming = false
    end
end)
