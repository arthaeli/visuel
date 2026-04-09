-- Fake Brainrot (client only)
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

local part = Instance.new("Part")
part.Size = Vector3.new(2,2,2)
part.Color = Color3.fromRGB(255, 0, 0)
part.Anchored = false
part.CanCollide = false
part.Name = "FakeBrainrot"

-- attache au joueur
part.Parent = workspace
part.CFrame = character.HumanoidRootPart.CFrame * CFrame.new(0,0,-3)

-- suit le joueur
game:GetService("RunService").RenderStepped:Connect(function()
    if character and character:FindFirstChild("HumanoidRootPart") then
        part.CFrame = character.HumanoidRootPart.CFrame * CFrame.new(0,0,-3)
    end
end)
