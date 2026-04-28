-- Roblox Fly + TTS Script สำหรับ Delta Executor
-- กด F = เปิด/ปิดบิน | E = เพิ่มความเร็ว | Q = ลดความเร็ว

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TextChatService = game:GetService("TextChatService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera
local flying = false
local speed = 60
local bv, bg = nil, nil

local function speak(msg)
    pcall(function()
        TextChatService.TextChannels.RBXGeneral:SendAsync(msg)
    end)
end

local function startFlying()
    local char = player.Character or player.CharacterAdded:Wait()
    local root = char:WaitForChild("HumanoidRootPart")

    bv = Instance.new("BodyVelocity")
    bg = Instance.new("BodyGyro")

    bv.MaxForce = Vector3.new(400000, 400000, 400000)
    bg.MaxTorque = Vector3.new(400000, 400000, 400000)
    bg.P = 9000

    bv.Parent = root
    bg.Parent = root

    flying = true

    spawn(function()
        while flying and root.Parent do
            local moveDir = Vector3.new(0, 0, 0)

            if UIS:IsKeyDown(Enum.KeyCode.W) then moveDir += camera.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.S) then moveDir -= camera.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.A) then moveDir -= camera.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.D) then moveDir += camera.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.Space) then moveDir += Vector3.new(0,1,0) end
            if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then moveDir -= Vector3.new(0,1,0) end

            if moveDir.Magnitude > 0 then
                bv.Velocity = moveDir.Unit * speed
            else
                bv.Velocity = Vector3.new(0,0,0)
            end

            bg.CFrame = camera.CFrame
            RunService.RenderStepped:Wait()
        end
    end)

    speak("✈️ เริ่มบินแล้วครับ! กด F เพื่อหยุด")
end

local function stopFlying()
    flying = false
    if bv then bv:Destroy() end
    if bg then bg:Destroy() end
    speak("🛑 หยุดบินแล้ว")
end

-- Toggle Fly
UIS.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.F then
        if flying then
            stopFlying()
        else
            startFlying()
        end
    end
end)

-- ความเร็ว
UIS.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.E then
        speed = speed + 20
        speak("🚀 ความเร็ว: " .. speed)
    elseif input.KeyCode == Enum.KeyCode.Q then
        speed = math.max(40, speed - 20)
        speak("🚀 ความเร็ว: " .. speed)
    end
end)

print("✅ โหลดสคริปต์ RobloxFly สำเร็จ | กด F เพื่อบิน")
