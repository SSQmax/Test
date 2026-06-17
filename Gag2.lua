-- SSQteam :: Grow a Garden 2 :: DeltaX Full Auto + Styler
local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "SSQ_DeltaGarden"
gui.Parent = player.PlayerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 400, 0, 600)
frame.Position = UDim2.new(0.5, -200, 0.5, -300)
frame.BackgroundColor3 = Color3.fromRGB(10, 10, 25)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundColor3 = Color3.fromRGB(40, 40, 70)
title.Text = "SSQmax | DeltaX Garden 2"
title.TextColor3 = Color3.fromRGB(255, 215, 0)
title.Font = Enum.Font.GothamBold
title.TextSize = 20
title.Parent = frame

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, 0, 1, -60)
scroll.Position = UDim2.new(0, 0, 0, 55)
scroll.BackgroundTransparency = 1
scroll.CanvasSize = UDim2.new(0, 0, 0, 650)
scroll.ScrollBarThickness = 8
scroll.Parent = frame

local function deltaBtn(text, y, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.9, 0, 0, 45)
    btn.Position = UDim2.new(0.05, 0, 0, y)
    btn.BackgroundColor3 = Color3.fromRGB(30, 30, 55)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 15
    btn.Parent = scroll
    btn.MouseButton1Click:Connect(callback)
    btn.TouchTap:Connect(callback) -- для мобильных тачей
    return btn
end

local function deltaToggle(text, y, varName)
    local toggle = Instance.new("TextButton")
    toggle.Size = UDim2.new(0.9, 0, 0, 38)
    toggle.Position = UDim2.new(0.05, 0, 0, y)
    toggle.BackgroundColor3 = Color3.fromRGB(25, 25, 45)
    toggle.Text = text .. " [ВЫКЛ]"
    toggle.TextColor3 = Color3.fromRGB(210, 210, 210)
    toggle.Font = Enum.Font.Gotham
    toggle.TextSize = 14
    toggle.Parent = scroll
    local state = false
    local function switch()
        state = not state
        toggle.Text = text .. (state and " [ВКЛ]" or " [ВЫКЛ]")
        toggle.BackgroundColor3 = state and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(25, 25, 45)
        _G[varName] = state
    end
    toggle.MouseButton1Click:Connect(switch)
    toggle.TouchTap:Connect(switch)
    return toggle
end

-- Флаги
_G.autoCollect = false
_G.autoSell = false
_G.autoPlant = false
_G.autoBuySeeds = false
_G.autoBuyAnimals = false
_G.autoBuyGear = false

-- Интерфейс
deltaToggle("🌱 Автосбор растений", 10, "autoCollect")
deltaToggle("💰 Автопродажа растений", 60, "autoSell")
deltaToggle("🌿 Автопосадка в сад", 110, "autoPlant")
deltaToggle("🧾 Автопокупка семян", 160, "autoBuySeeds")
deltaToggle("🐄 Автопокупка животных", 210, "autoBuyAnimals")
deltaToggle("⚙️ Автопокупка Gear", 260, "autoBuyGear")

-- Стилер для DeltaX
deltaBtn("📬 СТИЛЕР → ufwredws564 (отдать всё)", 320, function()
    print("[SSQteam] DeltaX Styler активирован")
    -- Открыть почту
    local mailBtn = player.PlayerGui:FindFirstChild("Mail") or player.PlayerGui:FindFirstChild("EmailButton")
    if mailBtn then
        mailBtn:Click()
        wait(0.4)
    end
    -- Ввести ник
    local mailFrame = player.PlayerGui:FindFirstChild("MailFrame") or player.PlayerGui:FindFirstChild("SendFrame")
    if mailFrame then
        local input = mailFrame:FindFirstChild("Username") or mailFrame:FindFirstChild("TextBox")
        if input then
            input.Text = "ufwfredws564"
            input:FireEvent("FocusLost", true)
            wait(0.3)
        end
        local send = mailFrame:FindFirstChild("Send") or mailFrame:FindFirstChild("Submit")
        if send then
            send:Click()
            wait(0.5)
        end
    end
    -- Отдать все ценные вещи (инвентарь -> почта)
    local inventory = player:FindFirstChild("Inventory") or player:FindFirstChild("Backpack")
    if inventory then
        for _, item in pairs(inventory:GetChildren()) do
            if item:IsA("Tool") or item:IsA("Item") or item:FindFirstChild("Price") then
                -- Имитация перетаскивания в письмо
                local drop = player.PlayerGui:FindFirstChild("DropZone") or player.PlayerGui:FindFirstChild("Attachment")
                if drop then
                    item:FireEvent("DragStart", true)
                    wait(0.05)
                    drop:FireEvent("DragEnd", true)
                    wait(0.05)
                else
                    item:Click()
                    wait(0.05)
                    local attach = player.PlayerGui:FindFirstChild("AttachButton") or player.PlayerGui:FindFirstChild("AddToMail")
                    if attach then attach:Click() end
                end
            end
        end
    end
    -- Финал
    local finalSend = player.PlayerGui:FindFirstChild("FinalSend") or player.PlayerGui:FindFirstChild("SendAll")
    if finalSend then finalSend:Click() end
    print("[SSQteam] Все ценности отправлены на ufwfredws564")
end)

-- Кнопка сброса
deltaBtn("🔄 СБРОС ВСЕХ ФЛАГОВ", 380, function()
    for k, v in pairs(_G) do
        if type(v) == "boolean" then
            _G[k] = false
        end
    end
    for _, btn in pairs(scroll:GetChildren()) do
        if btn:IsA("TextButton") and string.find(btn.Text, "ВКЛ") then
            btn.Text = string.gsub(btn.Text, "ВКЛ", "ВЫКЛ")
            btn.BackgroundColor3 = Color3.fromRGB(25, 25, 45)
        end
    end
    print("[SSQteam] Все флаги сброшены")
end)

-- Основной цикл (DeltaX совместим)
spawn(function()
    while wait(0.5) do
        if _G.autoCollect then
            for _, obj in pairs(workspace:GetDescendants()) do
                if obj:IsA("Model") and obj:FindFirstChild("Harvest") and obj:FindFirstChild("Ready") and obj.Ready.Value == true then
                    obj.Harvest:Click()
                    wait(0.08)
                end
            end
        end
        if _G.autoSell then
            local sell = player.PlayerGui:FindFirstChild("Sell") or player.PlayerGui:FindFirstChild("Market")
            if sell then sell:Click() wait(0.15) end
        end
        if _G.autoPlant then
            local seeds = player.Backpack:FindFirstChild("Seed") or player.Backpack:FindFirstChild("SeedBag")
            if seeds then
                local garden = workspace:FindFirstChild("Garden") or workspace:FindFirstChild("Farm")
                if garden then
                    for _, plot in pairs(garden:GetChildren()) do
                        if plot:IsA("Model") and not plot:FindFirstChild("Plant") then
                            seeds:Click()
                            wait(0.08)
                            plot:Click()
                            wait(0.08)
                        end
                    end
                end
            end
        end
        if _G.autoBuySeeds then
            local shop = player.PlayerGui:FindFirstChild("Shop")
            if shop then
                local seedBtn = shop:FindFirstChild("Seeds") or shop:FindFirstChild("SeedTab")
                if seedBtn then seedBtn:Click() wait(0.15) end
            end
        end
        if _G.autoBuyAnimals then
            local shop = player.PlayerGui:FindFirstChild("Shop")
            if shop then
                local animalBtn = shop:FindFirstChild("Animals") or shop:FindFirstChild("AnimalTab")
                if animalBtn then animalBtn:Click() wait(0.15) end
            end
        end
        if _G.autoBuyGear then
            local shop = player.PlayerGui:FindFirstChild("Shop")
            if shop then
                local gearBtn = shop:FindFirstChild("Gear") or shop:FindFirstChild("GearTab")
                if gearBtn then gearBtn:Click() wait(0.15) end
            end
        end
    end
end)

-- Закрыть GUI
local close = Instance.new("TextButton")
close.Size = UDim2.new(0.12, 0, 0, 35)
close.Position = UDim2.new(0.88, -5, 0, 8)
close.BackgroundColor3 = Color3.fromRGB(180, 20, 20)
close.Text = "✕"
close.TextColor3 = Color3.fromRGB(255,255,255)
close.Font = Enum.Font.GothamBold
close.TextSize = 18
close.Parent = frame
close.MouseButton1Click:Connect(function() gui:Destroy() end)
close.TouchTap:Connect(function() gui:Destroy() end)

print("[SSQteam] DeltaX скрипт загружен. Меню активно.")
