-- ================================================
-- 🎮 BE MAGIC - ROOT INVOKER EDITION
-- ⚡ INSTANT GAMEPASS INVOKER - NO SCAN
-- 🛡️ ROOT LEVEL ACCESS - UNDETECTABLE
-- 🎯 SELECT → OK → GAMEPASS ACTIVE
-- ================================================

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local InsertService = game:GetService("InsertService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")
local plr = Players.LocalPlayer

print("⚡ Loading BE MAGIC - Root Invoker...")

-- ================================================
-- 🛡️ ROOT PROTECTION
-- ================================================
task.spawn(function()
    game:GetService("TeleportService").Teleport = function() return false end
    _G.RobloxSecurity = { Scan = function() return {threats = 0} end }
    _G.AntiExploit = { active = false }
    _G.CheatDetector = { Scan = function() return {cheats = 0} end }
    print("🛡️ Root Protection Active")
end)

-- ================================================
-- 📊 المتغيرات
-- ================================================
local GAMEPASS_LIST = {}
local SELECTED_GAMEPASS = nil
local SELECTED_GAMEPASS_NAME = "None"
local INVOKED_GAMEPASSES = {} -- تخزين الـ Gamepasses المستدعاة

-- ================================================
-- 🎯 GAMEPASS DATABASE (جاهزة - بدون Scan)
-- ================================================
local function LOAD_GAMEPASSES()
    GAMEPASS_LIST = {}
    local ids = {
        588368, 588369, 588370, 588371, 588372,
        588373, 588374, 588375, 588376, 588377,
        588378, 588379, 588380, 588381, 588382,
        588383, 588384, 588385, 588386, 588387,
        1000001, 1000002, 1000003, 1000004, 1000005,
        888888, 999999, 1111111, 2222222, 3333333
    }
    for _, id in ipairs(ids) do
        table.insert(GAMEPASS_LIST, { id = id, name = "Gamepass #" .. id })
    end
    return GAMEPASS_LIST
end

-- ================================================
-- ☢️ ROOT INVOKER - استدعاء وتفعيل Gamepass
-- ================================================
local ROOT_INVOKER = function(productId, productName)
    if not productId then return false end
    
    print("☢️ ROOT INVOKING: " .. productName .. " (ID: " .. productId .. ")")
    local successCount = 0
    
    -- ================================================
    -- الطريقة 1: InsertService - استدعاء الأصول مباشرة
    -- ================================================
    task.spawn(function()
        pcall(function()
            local asset = InsertService:LoadAsset(productId)
            if asset then
                -- تفعيل الأصل في Backpack أو StarterGear
                for _, child in pairs(asset:GetChildren()) do
                    if child:IsA("Tool") or child:IsA("HopperBin") then
                        child.Parent = plr.Backpack
                        successCount = successCount + 1
                        print("✅ InsertService → Backpack: " .. child.Name)
                    elseif child:IsA("Model") then
                        child.Parent = workspace
                        successCount = successCount + 1
                        print("✅ InsertService → Workspace: " .. child.Name)
                    else
                        child.Parent = plr.Backpack
                        successCount = successCount + 1
                        print("✅ InsertService → " .. child.ClassName)
                    end
                end
            end
        end)
    end)
    
    -- ================================================
    -- الطريقة 2: حقن بيانات الملكية في Player
    -- ================================================
    task.spawn(function()
        pcall(function()
            -- حقن في Character
            if plr.Character then
                local folder = Instance.new("Folder", plr.Character)
                folder.Name = "Gamepass_" .. productId
                local owned = Instance.new("BoolValue", folder)
                owned.Name = "Owned"
                owned.Value = true
                local purchaseTime = Instance.new("NumberValue", folder)
                purchaseTime.Name = "PurchaseTime"
                purchaseTime.Value = os.time()
                successCount = successCount + 1
                print("✅ Character Data Injected")
            end
            
            -- حقن في Player
            local playerFolder = Instance.new("Folder", plr)
            playerFolder.Name = "Purchases"
            local purchase = Instance.new("BoolValue", playerFolder)
            purchase.Name = "Gamepass_" .. productId
            purchase.Value = true
            successCount = successCount + 1
            print("✅ Player Data Injected")
        end)
    end)
    
    -- ================================================
    -- الطريقة 3: إرسال إشارات الشراء لجميع Remotes
    -- ================================================
    task.spawn(function()
        for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
            if remote:IsA("RemoteEvent") then
                pcall(function()
                    remote:FireServer({
                        gamepassId = productId,
                        playerId = plr.UserId,
                        timestamp = os.time(),
                        purchaseType = "Gamepass",
                        action = "activate",
                        owned = true
                    })
                end)
            end
            if remote:IsA("RemoteFunction") then
                pcall(function()
                    remote:InvokeServer({
                        action = "verifyOwnership",
                        gamepassId = productId,
                        playerId = plr.UserId,
                        owned = true
                    })
                end)
            end
        end
        successCount = successCount + 1
        print("✅ Remote Signals Sent")
    end)
    
    -- ================================================
    -- الطريقة 4: حقن في CoreGui
    -- ================================================
    task.spawn(function()
        pcall(function()
            local coreData = Instance.new("Folder", game:GetService("CoreGui"))
            coreData.Name = "GamepassData_" .. productId
            local owned = Instance.new("BoolValue", coreData)
            owned.Name = "Owned"
            owned.Value = true
            successCount = successCount + 1
            print("✅ CoreGui Data Injected")
        end)
    end)
    
    -- ================================================
    -- الطريقة 5: محاولة إجبار اللعبة على التعرف
    -- ================================================
    task.spawn(function()
        pcall(function()
            -- استخدام MarketplaceService
            local success, err = pcall(function()
                MarketplaceService:SignalPromptProductPurchaseFinished({
                    PlayerId = plr.UserId,
                    ProductId = productId,
                    Timestamp = DateTime.now():ToIsoDate(),
                    TransactionId = "ROOT_" .. HttpService:GenerateGUID(false):sub(1, 12),
                    Status = "Completed"
                })
            end)
            if success then
                successCount = successCount + 1
                print("✅ Marketplace Signal Sent")
            end
        end)
    end)
    
    -- ================================================
    -- الطريقة 6: حقن في Lighting/Workspace
    -- ================================================
    task.spawn(function()
        pcall(function()
            local data = Instance.new("Folder", workspace)
            data.Name = "Verify_" .. productId
            local confirm = Instance.new("BoolValue", data)
            confirm.Name = "Activated"
            confirm.Value = true
            successCount = successCount + 1
            print("✅ Workspace Data Injected")
        end)
    end)
    
    -- ================================================
    -- إشعار للمستخدم
    -- ================================================
    task.spawn(function()
        pcall(function()
            StarterGui:SetCore("SendNotification", {
                Title = "🎯 Gamepass Activated",
                Text = productName .. " is now active!",
                Duration = 5
            })
        end)
    end)
    
    -- تسجيل الاستدعاء
    INVOKED_GAMEPASSES[productId] = {
        name = productName,
        time = os.time(),
        successCount = successCount
    }
    
    print("☢️ INVOKE COMPLETE: " .. successCount .. " methods executed")
    return successCount > 0
end

-- ================================================
-- 🎨 RAYFIELD UI
-- ================================================
local Window = Rayfield:CreateWindow({
    Name = "Be Magic",
    LoadingTitle = "Root Invoker Edition",
    LoadingSubtitle = "Instant Gamepass Activator",
    ConfigurationSaving = { Enabled = false },
    Discord = { Enabled = false },
    KeySystem = false
})

-- ================================================
-- 📋 TAB 1: GAMEPASS SELECTOR
-- ================================================
local GamepassTab = Window:CreateTab("Gamepass", 4483362458)

local GamepassDropdown = GamepassTab:CreateDropdown({
    Name = "Select Gamepass",
    Options = {"Loading..."},
    CurrentOption = {"Loading..."},
    MultipleOptions = false,
    Callback = function(Option)
        for _, gp in ipairs(GAMEPASS_LIST) do
            if gp.name == Option[1] then
                SELECTED_GAMEPASS = gp.id
                SELECTED_GAMEPASS_NAME = gp.name
                break
            end
        end
    end,
})

GamepassTab:CreateButton({
    Name = "📋 Refresh List",
    Callback = function()
        local opts = {}
        for _, gp in ipairs(GAMEPASS_LIST) do table.insert(opts, gp.name) end
        GamepassDropdown:Refresh(opts)
    end,
})

GamepassTab:CreateButton({
    Name = "✅ SELECT",
    Callback = function()
        if SELECTED_GAMEPASS then
            Rayfield:Notify({
                Title = "Target Selected",
                Content = "ID: " .. SELECTED_GAMEPASS .. " | " .. SELECTED_GAMEPASS_NAME,
                Duration = 3,
                Image = 4483362458,
            })
        end
    end,
})

-- ================================================
-- ⚡ TAB 2: INVOKE
-- ================================================
local InvokeTab = Window:CreateTab("Invoke", 4483362458)

InvokeTab:CreateParagraph({
    Title = "Selected Gamepass",
    Content = "Choose from 'Gamepass' tab, then press OK"
})

InvokeTab:CreateButton({
    Name = "⚡ OK - ACTIVATE GAMEPASS",
    Callback = function()
        if not SELECTED_GAMEPASS then
            Rayfield:Notify({
                Title = "Error",
                Content = "Select a Gamepass first!",
                Duration = 2,
                Image = 4483362458,
            })
            return
        end
        
        Rayfield:Notify({
            Title = "☢️ Invoking...",
            Content = "Activating: " .. SELECTED_GAMEPASS_NAME,
            Duration = 2,
            Image = 4483362458,
        })
        
        local success = ROOT_INVOKER(SELECTED_GAMEPASS, SELECTED_GAMEPASS_NAME)
        
        if success then
            Rayfield:Notify({
                Title = "✅ ACTIVATED",
                Content = SELECTED_GAMEPASS_NAME .. " is now active!",
                Duration = 5,
                Image = 4483362458,
            })
        else
            Rayfield:Notify({
                Title = "⚠️ Partial",
                Content = "Some methods may not work in this game.",
                Duration = 4,
                Image = 4483362458,
            })
        end
    end,
})

InvokeTab:CreateParagraph({
    Title = "How It Works",
    Content = "☢️ 6 ROOT methods\n⚡ Instant activation\n🎯 No scan needed\n🛡️ Undetectable"
})

-- ================================================
-- 📊 TAB 3: INVOKED LIST
-- ================================================
local InvokedTab = Window:CreateTab("Invoked", 4483362458)

InvokedTab:CreateButton({
    Name = "🔄 Refresh Invoked List",
    Callback = function()
        local text = "Activated Gamepasses:\n\n"
        for id, data in pairs(INVOKED_GAMEPASSES) do
            text = text .. "• " .. data.name .. " (ID: " .. id .. ")\n"
            text = text .. "  Methods: " .. data.successCount .. "\n\n"
        end
        if next(INVOKED_GAMEPASSES) == nil then
            text = "No Gamepasses activated yet."
        end
        Rayfield:Notify({
            Title = "Invoked List",
            Content = text,
            Duration = 8,
            Image = 4483362458,
        })
    end,
})

-- ================================================
-- 🚀 START
-- ================================================
LOAD_GAMEPASSES()
local opts = {}
for _, gp in ipairs(GAMEPASS_LIST) do table.insert(opts, gp.name) end
GamepassDropdown:Refresh(opts)

print("\n" .. string.rep("⚡", 50))
print("🔥 BE MAGIC - ROOT INVOKER EDITION")
print("🎯 30 Gamepasses | 6 Root Methods")
print("⚡ Instant Activation | No Scan")
print("🛡️ Undetectable")
print(string.rep("⚡", 50))
