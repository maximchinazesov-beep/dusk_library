--[[
    dusk_library UI — Full Example Script
    Repository: https://github.com/maximchinazesov-beep/dusk_library
]]

-- 1. Optional global settings (set BEFORE loading the library)
local Env = (getgenv and getgenv()) or _G
Env.DuskTheme = "Dark"            -- Themes: Dark, Light, Amethelyst, Galaxy, Emerald, BlueDeepWave, Solar, RoyalCrimson, AmberMocha
Env.UIScaleSize = 125             -- 125 = 100% scale (auto-adapts to mobile screens)
Env.CloserType = "Floating Logo"  -- Minimize mode: "Floating Logo" or "Button"
Env.TransparentUI = false         -- Set true for glass-like cards with hover borders
Env.AnonymousMode = false         -- Set true to hide player avatar & DisplayName

-- 2. Load DuskLib (minified release)
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/maximchinazesov-beep/dusk_library/main/dist/lib.lua"))(Env)

-- 3. Create the Main Window
local Window = Library:CreateWindow({
    Title = "Dusk",
    AccentTitle = "Example",
    Version = "v1.0.0",
    Size = UDim2.new(0, 680, 0, 450),
    EnableSearch = true
})

-- Update the green status pill in the top header
Window:SetOnlineStatus("128 Online")

-- ==========================================
-- TAB 1: MAIN & AUTOMATION
-- ==========================================
local MainTab = Window:CreateTab({
    Name = "Main",
    Icon = "7733960981" -- Numeric Roblox Asset ID
})

-- Player greeting with automatic avatar headshot
MainTab:CreateLabel({
    Text = "Welcome back, <b>" .. game:GetService("Players").LocalPlayer.DisplayName .. "</b>!",
    Icon = "avatar"
})

-- Warning / Info box
MainTab:CreateNotice({
    Text = "<b>Tip:</b> Use the search bar in the top-right corner to quickly find any setting across all tabs."
})

MainTab:CreateSection({ Name = "Core Features" })

-- Create a nested SubPage that opens when clicking the gear icon on a Toggle
local FarmSettingsSub = MainTab:CreateSubPage({
    Name = "Auto Farm Configuration"
})

TabDivider = MainTab:CreateDivider({
    Text = "SubPage Info",
    Parent = FarmSettingsSub.Container
})

-- Toggle with a Gear button attached to FarmSettingsSub
local AutoFarmToggle = MainTab:CreateToggle({
    Name = "Auto Farm",
    Description = "Click the gear icon to open extra sub-page settings",
    Flag = "AutoFarmEnabled",
    Default = false,
    Settings = function()
        FarmSettingsSub.Open()
    end,
    Callback = function(state)
        print("[Example] Auto Farm:", state)
    end
})

-- Toggle with visual Mode Cards selector
local CombatMode = MainTab:CreateModeToggle({
    Name = "Movement Method",
    Description = "Click the gear icon to choose a movement card",
    Flag = "MoveMode",
    DefaultState = false,
    DefaultMode = "Smooth Tween",
    Modes = {
        { Name = "Smooth Tween",   Image = "rbxassetid://7733960981" },
        { Name = "Instant TP",     Image = "rbxassetid://13549782519" }
    },
    ToggleCallback = function(state)
        print("[Example] Movement Active:", state)
    end,
    ModeCallback = function(selectedMode)
        Library:Notify("Mode Changed", "Selected mode: " .. selectedMode, 2.5)
    end
})

MainTab:CreateDivider({ Text = "Adjustments" })

-- Slider (supports dragging AND typing numbers into the box)
local SpeedSlider = MainTab:CreateSlider({
    Name = "WalkSpeed",
    Min = 16,
    Max = 200,
    Default = 16,
    Flag = "PlayerWalkSpeed",
    Callback = function(value)
        local char = game:GetService("Players").LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.WalkSpeed = value
        end
    end
})

-- Dropdown menu
local ZoneDropdown = MainTab:CreateDropdown({
    Name = "Target Location",
    Options = { "Spawn", "Safe Zone", "Boss Arena", "Shop" },
    Default = "Spawn",
    Flag = "SelectedZone",
    Callback = function(selected)
        print("[Example] Selected Zone:", selected)
    end
})

-- Action Button + Toast Notification
MainTab:CreateButton({
    Name = "Test Notification",
    Callback = function()
        Library:Notify(
            "DuskLib Notification",
            "Current Zone: " .. tostring(ZoneDropdown.GetValue()),
            3,
            "10723426722"
        )
    end
})

-- ==========================================
-- TAB 2: SHOP GRID SHOWCASE
-- ==========================================
local ShopTab = Window:CreateTab({
    Name = "Shop",
    Icon = "135780702746673"
})

ShopTab:CreateSection({ Name = "Quick Items" })

ShopTab:CreateShopGrid({
    Items = {
        { Name = "Starter Pack", Price = "FREE",  Image = "rbxassetid://7733960981", Value = "starter_pack" },
        { Name = "Speed Potion", Price = "$250",  Image = "rbxassetid://6908632622", Value = "speed_potion" },
        { Name = "VIP Chest",    Price = "$1000", Image = "rbxassetid://7734068321", Value = "vip_chest", VipOnly = true },
        { Name = "Teleport Key", Price = "$500",  Image = "rbxassetid://13549782519", Value = "tp_key" }
    },
    Callback = function(itemValue)
        Library:Notify("Item Clicked", "Selected item ID: " .. tostring(itemValue), 2.5)
    end
})

-- ==========================================
-- TAB 3: INTERFACE & SETTINGS
-- ==========================================
local SettingsTab = Window:CreateTab({
    Name = "Settings",
    Icon = "7734053495"
})

SettingsTab:CreateSection({ Name = "UI Customization" })

-- Combined UI Scale + Accent Hue Bar
SettingsTab:CreateUIXPanel({
    Min = 60,
    Max = 160,
    DefaultScale = 125,
    ScaleFlag = "UIScaleSize",
    ScaleCallback = function(val)
        Library:UpdateScale(val)
    end,
    DefaultColor = Color3.fromRGB(255, 255, 255),
    ColorFlag = "ThemeAccent",
    ColorCallback = function(newColor)
        Library.CurrentTheme.Accent = newColor
    end
})

-- Theme Switcher Dropdown
SettingsTab:CreateDropdown({
    Name = "Color Theme",
    Options = Library.ThemeCycle,
    Default = Library.CurrentThemeName,
    Flag = "SelectedTheme",
    Callback = function(themeName)
        Library:SetTheme(themeName)
    end
})

-- Keybind to toggle menu visibility (default: RightShift)
local MenuBind = SettingsTab:CreateKeybind({
    Name = "Minimize / Open Keybind",
    Default = Enum.KeyCode.RightShift,
    Flag = "MenuToggleKey",
    Callback = function(newKey)
        print("[Example] Menu keybind set to:", newKey.Name)
    end
})

Library:Connect(game:GetService("UserInputService").InputBegan, function(input, gameProcessed)
    if gameProcessed then return end
    local boundKey = MenuBind.GetValue()
    if boundKey ~= Enum.KeyCode.Unknown and (input.KeyCode == boundKey or input.UserInputType == boundKey) then
        Window.ToggleMenu()
    end
end)

-- Text Input
SettingsTab:CreateInput({
    Name = "Custom Note / Webhook",
    Placeholder = "Paste text here...",
    Default = "",
    Flag = "UserNote",
    ClearTextOnFocus = false,
    Callback = function(text)
        print("[Example] Saved input:", text)
    end
})

SettingsTab:CreateSection({ Name = "Credits" })

-- One-click Copy Link card
SettingsTab:CreateCopyLink({
    Name = "UI Library — DuskLib by afont1337",
    Url = "https://github.com/maximchinazesov-beep/dusk_library"
})

-- 4. Display the Window
Window:Build()
