return function(Settings)
    local player = game.Players.LocalPlayer

    -- GUI زر
    local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
    local button = Instance.new("TextButton", gui)
    button.Size = UDim2.new(0, 200, 0, 60)
    button.Position = UDim2.new(0.5, -100, 0.9, 0)
    button.Text = Settings.ButtonText or "Send"
    button.TextScaled = true
    button.BackgroundColor3 = Color3.fromRGB(255, 150, 0)

    -- عند الضغط على الزر
    button.MouseButton1Click:Connect(function()
        if not Settings.AutoSend then return end

        -- ابحث عن أي شيء ماسكه اللاعب (مثال: Brainrot Model)
        for _, obj in pairs(workspace:GetChildren()) do
            if obj:IsA("Model") and obj.PrimaryPart and obj:IsDescendantOf(player.Character) then
                obj:SetPrimaryPartCFrame(CFrame.new(Settings.BasePosition))
                button.Text = "✅ تم الإرسال"
                task.wait(1.5)
                button.Text = Settings.ButtonText
            end
        end
    end)
end
