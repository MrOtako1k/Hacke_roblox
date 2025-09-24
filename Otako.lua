return function(Settings)
    local player = game.Players.LocalPlayer

    -- GUI زر
    local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
    local button = Instance.new("TextButton", gui)
    button.Size = UDim2.new(0, 200, 0, 60)
    button.Position = UDim2.new(0.5, -100, 0.9, 0)
    button.Text = Settings.ButtonText or "🚀 زر تجريبي"
    button.TextScaled = true
    button.BackgroundColor3 = Color3.fromRGB(50, 200, 50)

    button.MouseButton1Click:Connect(function()
        print("✅ الزر اشتغل!")
        button.Text = "✔ تم الضغط"
        task.wait(1)
        button.Text = Settings.ButtonText or "🚀 زر تجريبي"
    end)
end
