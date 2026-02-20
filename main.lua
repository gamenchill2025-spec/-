--[[ 
    .------. .------. .------. .------. .------.
    |A.--. | |D.--. | |O.--. | |R.--. | |I.--. |
    | (\/) | | :/\: | | :/\: | | :(): | | (\/) |
    | :\/: | | (__) | | :\/: | | ()() | | :\/: |
    | '--'A| | '--'D| | '--'O| | '--'R| | '--'I|
    `------' `------' `------' `------' `------'
    
    [ PROJECT NAME ] : アドリ Ultimate Hub
    [ VERSION      ] : 3.5.0 (Final Architecture)
    [ DEVELOPER    ] : アドリ
    [ STATUS       ] : SECURE & ENCRYPTED
    [ GAME SUPPORT ] : Brainrot, Fish It, & Security
--]]

-- [[ SECTION 1: THE WALL (ANTI-DETECTION) ]] --
-- Memblokir upaya kick dan menyembunyikan GUI dari pelacakan server
local function SecureGate()
    print("[アドリ]: Memperkuat pertahanan sistem...")
    if syn and syn.protect_gui then syn.protect_gui(game:GetService("CoreGui")) end
    
    local gmt = getrawmetatable(game)
    setreadonly(gmt, false)
    local oldNamecall = gmt.__namecall
    gmt.__namecall = newcclosure(function(self, ...)
        local method = getnamecallmethod()
        if method == "Kick" or method == "kick" then 
            warn("[アドリ PREVENTED]: Server mencoba melakukan kick!")
            return nil 
        end
        return oldNamecall(self, ...)
    end)
    setreadonly(gmt, true)
end
SecureGate()

-- [[ SECTION 2: THE DOOR (UI INITIALIZATION) ]] --
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Window = Rayfield:CreateWindow({
    Name = "アドリ | Ultimate Hub", 
    Icon = 10670510697, 
    LoadingTitle = "アドリ EXE LOADED", 
    LoadingSubtitle = "Stealth Protocol Active",    
    Theme = "Amethyst",
    ConfigurationSaving = { Enabled = true, FolderName = "AdoriData", FileName = "AdoriConfig" },
    KeySystem = false, 
})

-- [[ SECTION 3: THE MAIN HUB (GAME MODULES) ]] --

-- [[ TAB: STEAL A BRAINROT ]] --
local SABTab = Window:CreateTab("Brainrot", 92697348840041)
SABTab:CreateSection("Brainrot Module")
SABTab:CreateButton({
    Name = "Lurk V4 Script",
    Callback = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/egor2078f/lurkhackv4/refs/heads/main/main.lua", true))() end,
})
SABTab:CreateButton({
    Name = "PusarX Hub Loader",
    Callback = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/Estevansit0/KJJK/refs/heads/main/PusarX-loader.lua"))() end,
})
SABTab:CreateButton({
    Name = "Lemon Hub (Luarmor)",
    Callback = function() loadstring(game:HttpGet("https://api.luarmor.net/files/v3/loaders/ffdfeadf0af798741806ea404682a938.lua"))() end,
})

-- [[ TAB: FISH IT ]] --
local FishTab = Window:CreateTab("Fish It", 10844050212)
FishTab:CreateSection("Fish It Automation")
FishTab:CreateButton({
    Name = "Lynx Hub (Fish It)",
    Callback = function() 
        Rayfield:Notify({Title = "Sistem アドリ", Content = "Memuat Lynx Hub..."})
        loadstring(game:HttpGet("https://raw.githubusercontent.com/4LynxX/Lynx/refs/heads/main/LynxxMain.lua"))()
    end,
})
FishTab:CreateButton({
    Name = "Chloe-X (Fish It)",
    Callback = function() 
        Rayfield:Notify({Title = "Sistem アドリ", Content = "Memuat Chloe-X..."})
        loadstring(game:HttpGet("https://raw.githubusercontent.com/MajestySkie/Chloe-X/main/Main/ChloeX"))()
    end,
})

-- [[ SECTION 4: THE ARMORY (SYSTEM TOOLS) ]] --
local UtilTab = Window:CreateTab("Security", 4483362458)
UtilTab:CreateSection("Universal Protection")
UtilTab:CreateButton({
    Name = "Anti-AFK System",
    Callback = function()
        local vu = game:GetService("VirtualUser")
        game:GetService("Players").LocalPlayer.Idled:Connect(function()
            vu:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
            wait(1)
            vu:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
        end)
        Rayfield:Notify({Title = "アドリ Security", Content = "Protokol Anti-AFK Aktif."})
    end,
})

-- [[ SECTION 5: THE KEY (FOOTER & NOTIFY) ]] --
Rayfield:Notify({
    Title = "アドリ SYSTEM ONLINE",
    Content = "Senjata lengkap. Hub siap digunakan, Tuan アドリ. 🕶️",
    Duration = 5,
    Image = 10670510697,
})
print("[アドリ]: Gerbang utama terbuka. Selamat bermain!")
