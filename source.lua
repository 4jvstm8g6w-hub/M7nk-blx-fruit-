local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "M7nk Ultimate Hub | 🗿",
   LoadingTitle = "جاري شحن السيطرة...",
   LoadingSubtitle = "by M7nk",
   ConfigurationSaving = { Enabled = true, FileName = "M7nk_Data" }
})

local Tab = Window:CreateTab("الميزات الأساسية", nil)

-- 1. المحركات الخلفية (عشان تضمن العمل)
_G.AutoHit = false
_G.AutoFarm = false
_G.AutoChest = false

game:GetService("RunService").Heartbeat:Connect(function()
    -- تفعيل الأوتو هيت
    if _G.AutoHit then
        local tool = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
        if tool then tool:Activate() end
    end
    -- تفعيل الأوتو فارم
    if _G.AutoFarm then
        local E = workspace:FindFirstChild("Enemies") or workspace:FindFirstChild("NPCs")
        if E then
            for _, v in pairs(E:GetChildren()) do
                if v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.HumanoidRootPart.CFrame * CFrame.new(0,0,3)
                    break
                end
            end
        end
    end
    -- تفعيل الصناديق
    if _G.AutoChest then
        for _, v in pairs(workspace:GetDescendants()) do
            if v.Name:find("Chest") and v:FindFirstChild("Handle") then
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.Handle.CFrame
                task.wait(0.5)
            end
        end
    end
end)

-- 2. أزرار الواجهة (التفعيل الحقيقي)
Tab:CreateToggle({
   Name = "Auto Hit (الضرب التلقائي)",
   CurrentValue = false,
   Callback = function(Value) _G.AutoHit = Value end
})

Tab:CreateToggle({
   Name = "Auto Farm (التلفيل)",
   CurrentValue = false,
   Callback = function(Value) _G.AutoFarm = Value end
})

Tab:CreateToggle({
   Name = "Auto Chest (تجميع الفلوس)",
   CurrentValue = false,
   Callback = function(Value) _G.AutoChest = Value end
})

Tab:CreateButton({
   Name = "Teleport to Fruit (تجميع فواكه)",
   Callback = function()
      for _, v in pairs(workspace:GetDescendants()) do
         if v.Name:find("Fruit") and v:FindFirstChild("Handle") then
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.Handle.CFrame
            break
         end
      end
   end
})

-- 3. زر الإخفاء العائم
local ToggleBtn = Instance.new("TextButton", game.Players.LocalPlayer.PlayerGui:WaitForChild("RayfieldMain"))
ToggleBtn.Size = UDim2.new(0, 100, 0, 40); ToggleBtn.Position = UDim2.new(0.02, 0, 0.5, 0)
ToggleBtn.Text = "Show/Hide"; ToggleBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30); ToggleBtn.Draggable = true
ToggleBtn.MouseButton1Click:Connect(function() game.Players.LocalPlayer.PlayerGui.RayfieldMain.Main.Visible = not game.Players.LocalPlayer.PlayerGui.RayfieldMain.Main.Visible end)
