# dusk_library — Modern Luau Interface Suite

A fast, responsive Luau UI library for Roblox featuring a smooth 3-stage intro loader, real-time global search, 9 built-in themes with animated accent gradients, nested sub-pages, mobile viewport auto-scaling, and zero-leak signal management.

Developed by **[afont1337](https://github.com/maximchinazesov-beep)**.

---

## Installation & Quick Start

Load the minified release build directly via `loadstring`:

```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/maximchinazesov-beep/dusk_library/main/dist/lib.lua"))()

local Window = Library:CreateWindow({
    Title = "My",
    AccentTitle = "Script",
    Version = "v1.0.0",
    LoadingTitle = "MY SCRIPT HUB",
    Size = UDim2.new(0, 680, 0, 450),
    EnableSearch = true
})

local MainTab = Window:CreateTab({
    Name = "Main",
    Icon = "7733960981" -- Numeric Roblox Asset ID
})

MainTab:CreateSection({ Name = "Automation" })

local FarmToggle = MainTab:CreateToggle({
    Name = "Auto Farm",
    Description = "Automatically collects nearby resources",
    Flag = "AutoFarm",
    Default = false,
    Callback = function(state)
        print("Auto Farm state:", state)
    end
})

local CreditsTab = Window:CreateTab({
    Name = "Settings",
    Icon = "7734053495"
})

CreditsTab:CreateCopyLink({
    Name = "UI Library — dusk_library by afont1337",
    Url = "https://github.com/maximchinazesov-beep/dusk_library"
})

-- Finalize and play loader transition
Window:Build()
```

---

## Environment Options (Optional)

You can pass a custom state table `loadstring(game:HttpGet(...))(MyEnv)` or define keys on `getgenv()` / `_G` prior to loading `DuskLib`:

| Key | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `DuskTheme` | `string` | `"Dark"` | Default theme applied on initialization. |
| `UIScaleSize` | `number` | `125` | Base interface scale (`125` = `1.0x`). Automatically scales down on screens `< 700px` wide. |
| `CloserType` | `string` | `"Button"` | Minimize widget mode: `"Floating Logo"` (circular icon) or `"Button"` (top `"Open Menu"` bar). |
| `TransparentUI` | `boolean` | `false` | Enables `0.3` card transparency and accent hover strokes on toggles and UIX panels. |
| `AnonymousMode` | `boolean` | `false` | Masks `LocalPlayer` avatar thumbnails and `DisplayName` in sidebar and avatar labels. |
| `DuskConfigCache` | `table` | `nil` | Preloaded `[flag] = value` table read automatically when components initialize. |

---

## Core `Library` API

### Properties
* `Library.Flags` (`table`) — Live dictionary of component states (`Library.Flags["AutoFarm"]`).
* `Library.ConfigUpdaters` (`table`) — Setter map (`[flag] = function(val)`) for config managers.
* `Library.Themes` (`table`) — Dictionary of registered theme palettes.
* `Library.ThemeCycle` (`table`) — Ordered list of theme names cycled by the green macOS header button.
* `Library.CurrentThemeName` (`string`) — Active theme name.
* `Library.CurrentTheme` (`table`) — Active theme color palette.
* `Library.OnThemeChange` (`BindableEvent`) — Fires `(themeName, themeTable)` on theme switch.
* `Library.AnonItems` (`table`) — Tracked UI elements (`Avatars`, `Names`, `UIDs`) for anonymous/streamer mode.

### Methods

#### `Library:CreateWindow(config)`
Creates the root `ScreenGui`, macOS window controls (Red = Close with confirmation dialog, Yellow = Minimize, Green = Cycle Theme), sidebar, online status pill, and global search bar.

| Field | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `Title` | `string` | `"Dusk &"` | Primary header text. |
| `AccentTitle` | `string` | `"Shine"` | Accent-colored header text next to `Title`. |
| `Version` | `string` | `""` | Version tag displayed in the header. |
| `LoadingTitle` | `string` | `"DUSK & SHINE"` | Center title shown during the intro loader animation. |
| `Size` | `UDim2` | `UDim2.new(0, 680, 0, 450)` | Window dimensions. |
| `EnableSearch` | `boolean` | `true` | Enables or hides the real-time global search input. |

#### `Library:Notify(title, text, duration, icon, logo)`
Displays a slide-in toast notification in the bottom-right corner with a linear timer bar.
```lua
Library:Notify(
    "Config Loaded",
    "Successfully applied 14 settings.",
    3.5,
    "10723426722",  -- Optional left icon Asset ID
    "72958619361915" -- Optional right watermark Asset ID
)
```

#### `Library:SetTheme(themeName)`
Smoothly transitions all UI elements to `themeName`. Built-in themes:
`Dark`, `Light`, `Amethelyst`, `Galaxy`, `Emerald`, `BlueDeepWave`, `Solar`, `RoyalCrimson`, `AmberMocha`.

#### `Library:ToggleTheme()`
Switches to the next theme in `Library.ThemeCycle` and returns its name.

#### `Library:UpdateScale(scaleValue)`
Dynamically resizes the UI (`25`–`175`, where `125` = `100%`).

#### `Library:Connect(signal, callback)`
Wraps `signal:Connect(callback)` and tracks the connection for automatic cleanup on `Library:Destroy()`.

#### `Library:Destroy()` / `Library:Unload()`
Disconnects all tracked signals and removes all dusk_library UI instances.

---

## `Window` API

* `Window:CreateTab({ Name = "TabName", Icon = "7733960981" })` — Adds a tab button to the sidebar and returns a `Tab` object. First tab is selected automatically.
* `Window:SelectTab(TabObj)` — Switches active view to `TabObj` and clears active search queries.
* `Window:SetOnlineStatus(text)` — Updates the text inside the green header status pill (e.g. `Window:SetOnlineStatus("142 Online")`).
* `Window.ToggleMenu()` — Minimizes or restores the main window (bindable to a keybind).
* `Window:Build()` — Plays the intro loader and reveals the window.

---

## `Tab` Elements API

### 1. Section
```lua
local Sec = Tab:CreateSection({ Name = "Player Controls" })
Sec.SetText("Updated Section")
```

### 2. Divider
```lua
local Div = Tab:CreateDivider({
    Text = "Extra Options",
    Parent = nil,   -- Optional custom parent (e.g., SubPage.Container)
    LayoutOrder = 0
})
Div.SetText("New Text")
```

### 3. Label
Supports `RichText`. Passing `Icon = "avatar"` displays the local player's headshot and automatically respects `AnonymousMode`.
```lua
local Lbl = Tab:CreateLabel({
    Text = "Logged in as <b>" .. game.Players.LocalPlayer.DisplayName .. "</b>",
    Icon = "avatar" -- "avatar", "rbxassetid://...", or nil
})
Lbl.SetText("Updated text")
```

### 4. Notice (Warning Box)
```lua
local Warn = Tab:CreateNotice({
    Text = "<b>Important:</b> Keep anti-AFK enabled during overnight sessions."
})
Warn.SetText("Updated warning")
```

### 5. Button
```lua
local Btn = Tab:CreateButton({
    Name = "Rejoin Server",
    Callback = function()
        print("Clicked")
    end
})
-- Returns the TextButton Instance
```

### 6. Copy Link Card
```lua
Tab:CreateCopyLink({
    Name = "GitHub Repository",
    Url = "https://github.com/maximchinazesov-beep/dusk_library",
    NotifyIcon = "10723426722",
    NotifyLogo = "72958619361915"
})
```

### 7. Toggle (with Optional Settings Gear)
```lua
local Sub = Tab:CreateSubPage({ Name = "Advanced AutoFarm" })

local Tgl = Tab:CreateToggle({
    Name = "Enable AutoFarm",
    Description = "Runs the main collection loop",
    Flag = "MainFarm",
    Default = false,
    Settings = function() -- Optional: adds an animated gear button next to the switch
        Sub.Open()
    end,
    Callback = function(state)
        print("State:", state)
    end
})
-- Methods: Tgl.SetState(bool), Tgl.GetValue() -> bool, Tgl.Container (Frame)
```

### 8. Mode Toggle (Toggle + Visual Card Selector SubPage)
Registers two flags in `Library.Flags`: `<Flag>_State` (`boolean`) and `<Flag>_Mode` (`string`).
```lua
local ModeTgl = Tab:CreateModeToggle({
    Name = "Movement Mode",
    Description = "Choose navigation method",
    Flag = "MoveMethod",
    DefaultState = false,
    DefaultMode = "Tween",
    Modes = {
        { Name = "Tween",    Image = "rbxassetid://7733960981" },
        { Name = "Teleport", Image = "rbxassetid://13549782519" }
    },
    ToggleCallback = function(state)
        print("Active:", state)
    end,
    ModeCallback = function(mode)
        print("Mode:", mode)
    end
})
-- Methods: ModeTgl.SetState(bool), ModeTgl.GetState(), ModeTgl.GetMode(), ModeTgl.Container
```

### 9. Slider (with Direct Number Input)
```lua
local Sld = Tab:CreateSlider({
    Name = "Tween Speed",
    Min = 10,
    Max = 300,
    Default = 60,
    Flag = "TweenSpeed",
    Callback = function(val)
        print("Speed:", val)
    end
})
-- Methods: Sld.SetValue(120), Sld.GetValue() -> number
```

### 10. Dropdown
```lua
local Drop = Tab:CreateDropdown({
    Name = "Select Location",
    Options = { "Spawn", "Shop", "Arena" },
    Default = "Spawn",
    Flag = "TargetLoc",
    Callback = function(option)
        print("Selected:", option)
    end
})
-- Methods: Drop.SetValue("Shop"), Drop.Refresh({ "A", "B" }), Drop.GetValue() -> string
```

### 11. Keybind
Supports keyboard keys and `MouseButton1`–`3`. Press `Escape` while listening to unbind (`Enum.KeyCode.Unknown`).
```lua
local Key = Tab:CreateKeybind({
    Name = "Toggle UI Keybind",
    Default = Enum.KeyCode.RightControl,
    Flag = "UIBind",
    Callback = function(newKey)
        print("New bind:", newKey.Name)
    end
})
-- Methods: Key.SetValue(Enum.KeyCode.RightShift), Key.GetValue() -> EnumItem
```

### 12. Input Box
```lua
local Box = Tab:CreateInput({
    Name = "Custom Config Name",
    Placeholder = "Enter name...",
    Default = "",
    Flag = "CfgName",
    ClearTextOnFocus = false,
    Callback = function(text)
        print("Text:", text)
    end
})
-- Methods: Box.SetValue("default"), Box.GetValue() -> string
```

### 13. SubPage (Nested View)
```lua
local SubPage = Tab:CreateSubPage({ Name = "Filter Settings" })

-- Populate SubPage.Container (ScrollingFrame) with custom elements or dividers:
Tab:CreateDivider({ Text = "Item Filters", Parent = SubPage.Container })

-- Control visibility:
-- SubPage.Open()
-- SubPage.Close()
```

### 14. Shop / Item Grid
```lua
Tab:CreateShopGrid({
    Items = {
        { Name = "Speed Coil", Price = "$250", Image = "rbxassetid://123456", Value = "coil" },
        { Name = "Daily Bonus", Price = "FREE", Image = "rbxassetid://654321", Value = "bonus", VipOnly = true }
    },
    Callback = function(val)
        print("Clicked item:", val)
    end
})
```

### 15. UIX Panel (UI Scale + Accent Hue Picker)
```lua
local UIX = Tab:CreateUIXPanel({
    Min = 50,
    Max = 175,
    DefaultScale = 125,
    ScaleFlag = "UIScaleSize",
    ScaleCallback = function(val)
        Library:UpdateScale(val)
    end,
    DefaultColor = Color3.fromRGB(255, 255, 255),
    ColorFlag = "ThemeAccent",
    ColorCallback = function(col)
        Library.CurrentTheme.Accent = col
    end
})
-- Methods: UIX.SetMin(60), UIX.SetMax(160), UIX.Container (Frame)
```

---

## Config Serialization Example

`Library.Flags` and `Library.ConfigUpdaters` allow seamless JSON saving and loading:

```lua
local HttpService = game:GetService("HttpService")

local function SaveConfig(path)
    local out = {}
    for flag, val in pairs(Library.Flags) do
        if typeof(val) == "Color3" then
            out[flag] = { __type = "Color3", R = val.R, G = val.G, B = val.B }
        elseif typeof(val) == "EnumItem" then
            out[flag] = { __type = "KeyCode", Name = val.Name }
        else
            out[flag] = val
        end
    end
    writefile(path, HttpService:JSONEncode(out))
end

local function LoadConfig(path)
    if not isfile(path) then return end
    local decoded = HttpService:JSONDecode(readfile(path))
    for flag, val in pairs(decoded) do
        if type(val) == "table" and val.__type == "Color3" then
            val = Color3.new(val.R, val.G, val.B)
        elseif type(val) == "table" and val.__type == "KeyCode" then
            val = Enum.KeyCode[val.Name]
        end
        if Library.ConfigUpdaters[flag] then
            Library.ConfigUpdaters[flag](val)
        end
    end
end
```

---

## License & Attribution

Licensed under the **BSD 3-Clause License** — Copyright (c) 2026, **afont1337**.

If you use **dusk_library** in a public script or fork this repository:
1. Keep the copyright notice and link to github.com/maximchinazesov-beep/dusk_library intact.
2. Include attribution in your script's credits/settings tab or project description.
