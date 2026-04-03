-- [[ QOTI HUB V40 | FAKE ROBUX & BUY SYSTEM - حقوق قوطي ]] --
-- TikTok: k22v8_8 | Telegram: k22v8

local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "Qoti_FakeRobux_V40"

-- رسالة الترحيب
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "قوطي يرحب بك",
    Text = "تم تفعيل مود الملياردير الوهمي",
    Duration = 5;
})

-- 1. واجهة التحكم (غوكو نيون)
local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 300, 0, 200); Main.Position = UDim2.new(0.5, -150, 0.5, -100)
Main.BackgroundColor3 = Color3.fromRGB(10, 10, 10); Main.Active = true; Main.Draggable = true
Instance.new("UICorner", Main)
local Stroke = Instance.new("UIStroke", Main); Stroke.Color = Color3.fromRGB(255, 100, 0); Stroke.Thickness = 2

local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, 0, 0, 40); Title.Text = "روبوكس وهمي - قوطي"; Title.TextColor3 = Color3.fromRGB(255, 100, 0); Title.BackgroundTransparency = 1; Title.Font = Enum.Font.GothamBold

-- خانة إدخال عدد الروبوكس
local AmountInput = Instance.new("TextBox", Main)
AmountInput.Size = UDim2.new(0.8, 0, 0, 40); AmountInput.Position = UDim2.new(0.1, 0, 0.3, 0)
AmountInput.PlaceholderText = "ادخل عدد الروبوكس الوهمي"; AmountInput.Text = "1000212"
AmountInput.BackgroundColor3 = Color3.fromRGB(30, 30, 30); AmountInput.TextColor3 = Color3.fromRGB(255, 255, 255); Instance.new("UICorner", AmountInput)

-- زر تفعيل الواجهة الوهمية
local ActivateBtn = Instance.new("TextButton", Main)
ActivateBtn.Size = UDim2.new(0.8, 0, 0, 40); ActivateBtn.Position = UDim2.new(0.1, 0, 0.6, 0)
ActivateBtn.Text = "إظهار واجهة الشراء (مثل الصورة)"; ActivateBtn.BackgroundColor3 = Color3.fromRGB(255, 100, 0)
Instance.new("UICorner", ActivateBtn)

-- 2. واجهة الشراء الوهمية (Fake Purchase Prompt)
local FakePrompt = Instance.new("Frame", ScreenGui)
FakePrompt.Size = UDim2.new(0, 400, 0, 250); FakePrompt.Position = UDim2.new(0.5, -200, 0.5, -125)
FakePrompt.BackgroundColor3 = Color3.fromRGB(25, 25, 25); FakePrompt.Visible = false
Instance.new("UICorner", FakePrompt)

local ItemImg = Instance.new("ImageLabel", FakePrompt)
ItemImg.Size = UDim2.new(0, 100, 0, 100); ItemImg.Position = UDim2.new(0.05, 0, 0.15, 0)
ItemImg.Image = "rbxassetid://13470451554"; ItemImg.BackgroundColor3 = Color3.fromRGB(40,40,40)

local FakeBalance = Instance.new("TextLabel", FakePrompt)
FakeBalance.Size = UDim2.new(0, 150, 0, 30); FakeBalance.Position = UDim2.new(0.6, 0, 0.05, 0)
FakeBalance.Text = "R$ 1,000,212"; FakeBalance.TextColor3 = Color3.fromRGB(255, 255, 255); FakeBalance.TextXAlignment = "Right"; FakeBalance.BackgroundTransparency = 1

local BuyBtn = Instance.new("TextButton", FakePrompt)
BuyBtn.Size = UDim2.new(0.9, 0, 0, 50); BuyBtn.Position = UDim2.new(0.05, 0, 0.75, 0)
BuyBtn.Text = "Buy"; BuyBtn.BackgroundColor3 = Color3.fromRGB(0, 100, 255); BuyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
BuyBtn.Font = Enum.Font.GothamBold; Instance.new("UICorner", BuyBtn)

-- وظيفة الزر
ActivateBtn.MouseButton1Click:Connect(function()
    FakeBalance.Text = "R$ " .. AmountInput.Text
    FakePrompt.Visible = true
    Main.Visible = false
end)

BuyBtn.MouseButton1Click:Connect(function()
    BuyBtn.Text = "Purchased!"; BuyBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
    task.wait(2)
    FakePrompt.Visible = false; Main.Visible = true; BuyBtn.Text = "Buy"; BuyBtn.BackgroundColor3 = Color3.fromRGB(0, 100, 255)
end)
