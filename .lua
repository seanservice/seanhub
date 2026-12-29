--!optimize 2
-- ============================================================
-- SEAN HUB v8.9 | SAVE-CHRISTMAS SAFE + ZERO-SPAM + FROST-SPEED MAX (2250) + ULTRA OPTI ANDROID + 20M ANTI-AFK
-- ============================================================
local genv = (type(getgenv) == "function" and getgenv()) or _G

genv.Config = {
    -- === 1. WEBHOOK DISCORD (FORM EBLANS - GỬI MỖI 1 TIẾNG) ===
    WebhookURL = "",              -- Dán link Discord Webhook vào đây
    PingID = "",                  -- ID Discord cần tag (để trống nếu không cần)
    WebhookInterval = 3600,       -- 3600 giây = 1 tiếng
    HideAccountName = true,       -- true: ẩn tên acc dạng ||name|| giống Eblans
    SendWebhookOnStart = false,   -- true: gửi ngay 1 tin khi vừa chạy script

    -- === 2. PHI XE NIGHT SLED FROST-SPEED MAX (ZERO-SPAM + 2250 SPD + RIDE NON-STOP + NIGHT 1 RESET) ===
    SelectedNight = 1,
    UseInGameAutoRide = true,     -- Ride Non-Stop: giữ Auto Ride ON để chạy liên tục không bị out sảnh sau mỗi màn
    AutoRideGraceSec = 0.8,       -- Chờ ngắn cho Auto Ride của game tự lặp vòng mới trước khi mở lại deck
    EnableSledSpeedBoost = true,  -- Bật tăng tốc độ xe giống Frost Hub (Fast 2100 -> Max 2250)
    TargetSledSpeed = 2250,       -- Tốc độ mục tiêu: 2250 (Max Frost Hub) | đổi 2100 (Fast) nếu mạng lag
    QuickRideStart = true,        -- Quick Ride Start: triệt tiêu countdown/delay khởi động & kết thúc màn
    InstantLaneSnap = true,       -- Ghim tọa độ X tức thì cùng aim để bám lane chuẩn tuyệt đối ở 2250 SPD
    AutoResetHighNight = true,    -- Nếu kẹt ở Night cao (vd Night 3,819 / 4,655!), tự out 1 lần về Night 1 rồi Ride Non-Stop tiếp
    MaxNightBeforeReset = 150,    -- Chạy liên tục Night 1 -> 150 không out sảnh; chỉ reset về Night 1 nếu vượt mốc này
    AntiUpgradeWindow = true,     -- Tự đóng popup nâng cấp / shop để không làm gián đoạn Ride Non-Stop
    AutoUseSledBoost = true,
    AutoLeaveEvilSanta = true,
    SkipEvilSantaImmediately = false, -- An toàn tuyệt đối khi sự kiện Save Christmas! bật; chỉ thoát Boss khi đúng intent=="boss" (đổi true nếu muốn bỏ ngay Boss thật)
    AutoBuySledUpgrades = true,
    StrictUpgradeOrder = false,
    SledUpgradePriority = {
        "NightSledSpeed",         -- Extra Power (ưu tiên #1 để tông cổng sâu hơn)
        "NightSledSeats",         -- Team Power (tăng sức mạnh đội pet trên xe)
        "NightSledLaunch",        -- Starting Team (nhiều pet ngay từ cổng đầu)
        "NightSledRaidBoost",     -- Longer Boost (kéo dài trạng thái 1/2 Power yêu cầu)
        "NightSledRaidClock",     -- Reservoir Tank (tăng nhịp nạp Boost)
        "NightSledXP",            -- More Sled XP (lên Lv.125 mở khóa xe Aurora nhanh nhất)
        "NightSledCoinGain",      -- More Ride Coins (gom đủ 85B mua xe Aurora nhanh hơn)
        "NightSledRaidSanta",     -- Snowman Smasher
        "NightSledRaidChest",     -- Bigger Chest
    },
    AutoBuyNextSled = true,
    AutoEquipBestSled = true,

    -- === 3. AUTO ROLL, SMART DICE & RESCUE MITTENS (TỐI ƯU KHÔNG NGỐN RAM/CPU) ===
    AutoRoll = true,
    AutoRollInMinigames = true,
    LobbyRollThreads = 3,         -- 3 luồng vừa đủ chạm trần tốc độ roll server, giảm 70% ngốn RAM/CPU so với 6 luồng
    MinigameRollThreads = 1,      -- 1 luồng khi đang trượt: vừa buff Power xe vừa giữ FPS/RAM siêu mượt
    RollDelay = 0.08,             -- Giãn nhịp 80ms chống nghẽn hàng đợi remote & giảm rác GC

    AutoBuyDice = true,           -- Bật Auto Buy Dice trong game
    AutoSmartDice = true,         -- Đợi hết buff / hết lượt mới dùng dice tiếp
    AutoUseRescueMittens = true,  -- Use Rescue Mittens: tự dùng Rescue/Ghost Mittens khi có trong túi (0 spam nếu hết)
    UseTimedDice = {
        ["Icey Dice V3"] = true,         -- 10x Roll Speed (phá giới hạn tốc độ roll trong 1 phút)
        ["Icey Dice"] = true,
        ["Lucky Dice III V3"] = true,    -- +20,000% Luck (5 phút)
        ["Lucky Dice III"] = true,
        ["Lucky Dice II V3"] = true,     -- +10,000% Luck (5 phút)
        ["Lucky Dice V3"] = true,        -- +1,000% Luck (5 phút)
    },
    UseMegaDice = {
        ["Mega Lucky Dice II V3"] = true,
        ["Mega Lucky Dice V3"] = true,
    },
    TimedDiceRefreshAt = 2,

    -- === 4. MOBILE ULTRA FIX LAG V6.3 + ULTRA OPTI ANDROID RAM + BLACK SCREEN ===
    EnableFixLag = true,
    FixLagMode = "AFK_ULTRA",     -- "AFK_ULTRA" (tắt 3D + đen xì siêu nhẹ) | "PLAY_MOBILE" (giữ 3D)
    Disable3DRender = true,       -- true: tắt 3D + ẩn toàn bộ màn game thành đen xì, chỉ chừa lại GUI (bấm nút 3D trên HUD để bật/tắt)
    BlackScreen = true,           -- true: phủ màn đen xì #000000 che sạch mọi UI game (NightSledStart, Boosts, Main...)
    SledRunFPS = 35,              -- 35 FPS khi đang phi xe 2250 SPD (bám lane & vật lý mượt, nhẹ hơn 45 FPS ~25% CPU)
    ActiveFPS = 18,               -- FPS khi tải map/hoạt động ở sảnh
    IdleFPS = 12,                 -- FPS khi ở sảnh chờ (siêu tiết kiệm CPU/RAM/nhiệt Cloud Phone)
    BackgroundFPS = 12,           -- FPS khi ẩn tab (trong lúc đang phi xe tự đẩy lên SledRunFPS)
    RamTier1MB = 480,             -- Ngưỡng xả RAM tầng 1
    RamTier2MB = 600,             -- Ngưỡng xả RAM tầng 2 + GPU GC Pulse (tự xả khi tổng RAM >= 900MB kể cả khi CoreMemory=0)

    -- === 5. ANTI-AFK NGẦM 5 KÊNH CHỐNG VĂNG 20P (ANDROID CLOUD PHONE + PC, KHÔNG GUI) ===
    EnableAntiAFK = true,
    AntiAFKInterval = 60,         -- Gửi xung 5 kênh mỗi 60 giây (Button2Down/Up + MouseMove + TouchEvent + F15/Space + Stop Timer)
    AutoRejoinOnDisconnect = true, -- Tự động Rejoin nếu mạng/server rớt bất ngờ
}

if not game:IsLoaded() then
    pcall(function() game.Loaded:Wait() end)
end

if type(genv.XuanTamHub) == "table" and type(genv.XuanTamHub.Stop) == "function" then
    pcall(genv.XuanTamHub.Stop)
    task.wait(0.25)
end

local task_wait, task_spawn, task_defer, task_delay = task.wait, task.spawn, task.defer, task.delay
local os_clock = os.clock
local math_floor, math_max, math_min, math_clamp, math_abs, math_huge = math.floor, math.max, math.min, math.clamp, math.abs, math.huge
local string_format, string_lower = string.format, string.lower
local table_clear, table_concat, table_remove = table.clear, table.concat, table.remove

local cfg = genv.Config
cfg.SelectedNight = math_max(1, math_floor(tonumber(cfg.SelectedNight) or 1))
cfg.LobbyRollThreads = math_clamp(math_floor(tonumber(cfg.LobbyRollThreads) or 3), 1, 12)
cfg.MinigameRollThreads = math_clamp(math_floor(tonumber(cfg.MinigameRollThreads) or 1), 1, cfg.LobbyRollThreads)

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local StatsService = game:GetService("Stats")
local VirtualUser = game:GetService("VirtualUser")
local VirtualInputManager = game:GetService("VirtualInputManager")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local TeleportService = game:GetService("TeleportService")

local LocalPlayer = Players.LocalPlayer
while not LocalPlayer do
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
    LocalPlayer = Players.LocalPlayer
end

local EVENT_ID = "ChristmasRng"
local COIN_ID = "ChristmasRngCoins"
local GUI_NAME = "XuanTamHub_NightSled"
local BLACK_GUI_NAME = "XuanTamHub_BlackScreen"
local ANTIAFK_OLD_GUI = "XuantamAntiAFK_UI"
local MAX_DISPLAY_ORDER = 2147483647

local K = {
    alive = true,
    farming = true,
    inSledRun = false,
    syncFpsNow = nil,
    conns = {},
    startTime = os_clock(),
    lastValidCoins = 0,
    tempAllowGui = nil,
    blackScreenGui = nil,
    blackScreenOn = false,
    setBlackScreen = nil,
    stats = {
        Runs = 0,
        Rolls = 0,
        DiceUsed = 0,
        SledUpgrades = 0,
        SledsBought = 0,
        AntiAFKPulses = 0,
        AutoRideState = "--",
        DiceStatus = "Idle",
        SledStatus = "Initializing...",
        TreeProgress = "0/0",
    },
    modCache = {},
    modRetryAt = {},
}

local function alive() return K.alive == true end
local function track(c)
    if c then K.conns[#K.conns + 1] = c end
    return c
end

local function destroyGuiByNameEverywhere(name)
    local roots = { CoreGui }
    local pg = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")
    if pg then roots[#roots + 1] = pg end
    if type(gethui) == "function" then
        local okH, hui = pcall(gethui)
        if okH and typeof(hui) == "Instance" and hui ~= CoreGui then
            roots[#roots + 1] = hui
        end
    end
    for i = 1, #roots do
        local old = roots[i]:FindFirstChild(name)
        if old then pcall(old.Destroy, old) end
    end
end

-- Dọn ngay GUI Anti-AFK cũ (nếu có) & tạo màn đen xì toàn phần che sạch UI game
destroyGuiByNameEverywhere(ANTIAFK_OLD_GUI)
destroyGuiByNameEverywhere(BLACK_GUI_NAME)

do
    local wantBlackInit = (cfg.BlackScreen ~= false)
        and ((cfg.Disable3DRender ~= nil and cfg.Disable3DRender == true) or (cfg.FixLagMode ~= "PLAY_MOBILE"))

    local function ensureBlackScreen()
        if K.blackScreenGui and K.blackScreenGui.Parent then
            return K.blackScreenGui
        end
        destroyGuiByNameEverywhere(BLACK_GUI_NAME)
        local bsg = Instance.new("ScreenGui")
        bsg.Name = BLACK_GUI_NAME
        bsg.ResetOnSpawn = false
        bsg.IgnoreGuiInset = true
        bsg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        pcall(function() bsg.ScreenInsets = Enum.ScreenInsets.None end)
        pcall(function() bsg.ClipToDeviceSafeArea = false end)

        -- Đặt ở CoreGui với DisplayOrder âm (-9999): luôn nằm TRÊN 100% PlayerGui (che kín NightSledStart, Main, Boosts...)
        -- nhưng nằm DƯỚI XuanTamHub HUD (2147483647) & các GUI script/executor khác (>= 0).
        local parented = false
        if pcall(function() bsg.Parent = CoreGui end) and bsg.Parent == CoreGui then
            bsg.DisplayOrder = -9999
            parented = true
        end
        if not parented and type(gethui) == "function" then
            local okH, hui = pcall(gethui)
            if okH and typeof(hui) == "Instance" and pcall(function() bsg.Parent = hui end) and bsg.Parent == hui then
                bsg.DisplayOrder = -9999
                parented = true
            end
        end
        if not parented then
            local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 15)
            if pg then
                bsg.DisplayOrder = 2147483640
                pcall(function() bsg.Parent = pg end)
            end
        end

        local curtain = Instance.new("Frame")
        curtain.Name = "BlackCurtain"
        curtain.Size = UDim2.new(1, 16, 1, 16)
        curtain.Position = UDim2.new(0, -8, 0, -8)
        curtain.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        curtain.BackgroundTransparency = 0
        curtain.BorderSizePixel = 0
        curtain.Active = false
        curtain.Selectable = false
        pcall(function() curtain.Interactable = false end)
        curtain.Parent = bsg

        bsg.Enabled = K.blackScreenOn
        track(bsg:GetPropertyChangedSignal("Enabled"):Connect(function()
            if alive() and bsg.Parent and bsg.Enabled ~= K.blackScreenOn then
                bsg.Enabled = K.blackScreenOn
            end
        end))

        K.blackScreenGui = bsg
        return bsg
    end

    K.setBlackScreen = function(enabled)
        local state = alive() and (enabled == true) and (cfg.BlackScreen ~= false)
        K.blackScreenOn = state
        if state then
            local bsg = ensureBlackScreen()
            if bsg and bsg.Parent then bsg.Enabled = true end
        elseif K.blackScreenGui and K.blackScreenGui.Parent then
            K.blackScreenGui.Enabled = false
        end
        return state
    end

    K.setBlackScreen(wantBlackInit)
end

-- ============================================================
-- 0. MOBILE ULTRA FIX LAG V6.3 (ĐÃ TƯƠNG THÍCH 100% NIGHT SLED + BLACK SCREEN)
-- ============================================================
local function initMobileUltraFixLag()
    if cfg.EnableFixLag == false then return end

    local SCRIPT_SIG = "XUANTAM_PS99_MOBILE_V6"
    local MODE = (cfg.FixLagMode == "PLAY_MOBILE") and "PLAY_MOBILE" or "AFK_ULTRA"
    local DISABLE_3D_RENDER = (cfg.Disable3DRender ~= nil) and (cfg.Disable3DRender == true) or (MODE == "AFK_ULTRA")
    local SLED_RUN_FPS_CAP = tonumber(cfg.SledRunFPS) or (DISABLE_3D_RENDER and 35 or 60)
    local TARGET_FPS_CAP = tonumber(cfg.ActiveFPS) or (DISABLE_3D_RENDER and 18 or 60)
    local IDLE_FPS_CAP = tonumber(cfg.IdleFPS) or (DISABLE_3D_RENDER and 12 or 30)
    local BACKGROUND_FPS_CAP = tonumber(cfg.BackgroundFPS) or (DISABLE_3D_RENDER and 12 or 15)
    local RAM_TIER1_MB = tonumber(cfg.RamTier1MB) or 480
    local RAM_TIER2_MB = tonumber(cfg.RamTier2MB) or 600

    local function makeWeakKeys()
        return setmetatable({}, { __mode = "k" })
    end

    local function _disconnectConn(c) c:Disconnect() end
    local function _enableConn(c) c:Enable() end
    local function _disableConn(c) c:Disable() end
    local function _destroyInst(inst) inst:Destroy() end
    local function _enableScript(s) if s and s.Parent then s.Disabled = false end end
    local function _disableScript(s) s.Disabled = true end
    local function _enableGui(g) if g and g.Parent then g.Enabled = true end end
    local function _disableEnabled(o) o.Enabled = false end
    local function _showGuiObj(o) if o and o.Parent then o.Visible = true end end
    local function _hideVisible(o) o.Visible = false end
    local function _stopTrackZero(trk) trk:Stop(0) end
    local function _writePropDirect(inst, prop, val) inst[prop] = val end

    local runAlive = true
    local genvRef = genv
    local RUN_ID = 0

    if genvRef then
        if type(genvRef.XuantamOptiStop) == "function" and genvRef.__XUANTAM_PS99_ACTIVE then
            pcall(genvRef.XuantamOptiStop, 60)
        end
        genvRef.__XUANTAM_PS99_ACTIVE = true
        genvRef.__XUANTAM_PS99_SIG = SCRIPT_SIG
        genvRef.__XUANTAM_PS99_RUN = (tonumber(genvRef.__XUANTAM_PS99_RUN) or 0) + 1
        RUN_ID = genvRef.__XUANTAM_PS99_RUN
    end

    local function syncRunAlive()
        if not alive() then runAlive = false; return false end
        if genvRef then
            if genvRef.__XUANTAM_PS99_ACTIVE ~= true or genvRef.__XUANTAM_PS99_RUN ~= RUN_ID then
                runAlive = false
            end
        end
        return runAlive
    end

    -- Dọn GUI fix lag thừa đời cũ
    pcall(function()
        local roots = { CoreGui }
        local pg = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")
        if pg then roots[#roots + 1] = pg end
        if gethui then
            local okH, hui = pcall(gethui)
            if okH and typeof(hui) == "Instance" and hui ~= CoreGui then roots[#roots + 1] = hui end
        end
        for _, root in ipairs(roots) do
            for _, name in ipairs({
                "XuantamFixLagUI", "XuantamToggleUI", "XuantamWhiteScreen",
                "OneClickTabLabel", "OneClickNo3dBackdrop", "XuantamAntiAFK_UI",
            }) do
                local old = root:FindFirstChild(name)
                if old then pcall(_destroyInst, old) end
            end
        end
    end)

    local Services = {
        Players = Players,
        RunService = RunService,
        Lighting = game:GetService("Lighting"),
        Workspace = game:GetService("Workspace"),
        ReplicatedStorage = ReplicatedStorage,
        SoundService = game:GetService("SoundService"),
        TweenService = game:GetService("TweenService"),
        Debris = game:GetService("Debris"),
        Stats = StatsService,
        CoreGui = CoreGui,
        StarterGui = game:GetService("StarterGui"),
        GuiService = GuiService,
        Chat = game:GetService("Chat"),
    }
    do
        for _, svcName in ipairs({ "MaterialService", "TextChatService", "UserInputService", "ReplicatedFirst" }) do
            local ok, svc = pcall(game.GetService, game, svcName)
            if ok and svc then Services[svcName] = svc end
        end
    end

    local Runtime = {
        bootClock = os.clock(),
        fpsBoostUntil = os.clock() + 25,
        windowBackgrounded = false,
        lastAppliedFpsCap = -1,
        engineCapsOnce = false,
        stripped = 0,
        simplified = 0,
        destroyed = 0,
        queueDropped = 0,
        ramTier = 0,
        lastFps = TARGET_FPS_CAP,
    }

    local hasSetHidden = (type(sethiddenproperty) == "function")
    local function setHiddenOnly(inst, prop, val)
        if not inst or not hasSetHidden then return false end
        return pcall(sethiddenproperty, inst, prop, val)
    end

    local applySafeFastFlags, setOneFflag
    do
        local SAFE_MOBILE_FFLAGS = {
            { "DFFlagDebugPauseVoxelizer", "DebugPauseVoxelizer", "true", true },
            { "FFlagDebugSkyGray", "DebugSkyGray", "true", false },
            { "DFIntDebugFRMQualityLevelOverride", "DebugFRMQualityLevelOverride", "1", true },
            { "FIntFRMMinGrassDistance", "FRMMinGrassDistance", "0", false },
            { "FIntFRMMaxGrassDistance", "FRMMaxGrassDistance", "0", false },
            { "FIntGrassMovementReducedMotionFactor", "GrassMovementReducedMotionFactor", "0", false },
            { "FIntRenderMaxShadowAtlasUsageBeforeDownscale", "RenderMaxShadowAtlasUsageBeforeDownscale", "0", false },
            { "FIntDebugForceMSAASamples", "DebugForceMSAASamples", "0", false },
            { "FIntRenderLocalLightUpdatesMax", "RenderLocalLightUpdatesMax", "0", false },
            { "FIntRenderLocalLightUpdatesMin", "RenderLocalLightUpdatesMin", "0", false },
            { "FIntRenderLocalLightFadeInMs", "RenderLocalLightFadeInMs", "0", false },
            { "FFlagRenderNoLowFrmBloom", "RenderNoLowFrmBloom", "true", false },
            { "FFlagRenderAllocateShadowMapResourcesOnDemand2", "RenderAllocateShadowMapResourcesOnDemand2", "true", false },
            { "FFlagFastGPULightCulling3", "FastGPULightCulling3", "true", false },
            { "DFIntRenderClampRoughnessMax", "RenderClampRoughnessMax", "0", true },
            { "DFIntRenderPostFxBasePixelCount", "RenderPostFxBasePixelCount", "32768", true },
            { "DFFlagDisableDPIScale", "DisableDPIScale", "true", true },
            { "DFIntTextureCompositorActiveJobs", "TextureCompositorActiveJobs", "1", true },
            { "DFIntTextureCompositorLowResFactor", "TextureCompositorLowResFactor", "4", true },
            { "FFlagTextureCompositorEagerRebake", "TextureCompositorEagerRebake", "false", false },
            { "DFIntPerformanceControlTextureQualityBestUtility", "PerformanceControlTextureQualityBestUtility", "-1", true },
            { "DFFlagPerformanceControlLowPowerTextureQualityEnabled", "PerformanceControlLowPowerTextureQualityEnabled", "true", true },
            { "DFIntPerformanceControlLowPowerTextureQualityPercent", "PerformanceControlLowPowerTextureQualityPercent", "10", true },
            { "DFIntRenderTextureTargetPercentUsageOfRam", "RenderTextureTargetPercentUsageOfRam", "5", true },
            { "DFIntRenderTextureMipBias", "RenderTextureMipBias", "4", true },
            { "DFIntDebugLimitMinTextureResolutionWhenSkipMips", "DebugLimitMinTextureResolutionWhenSkipMips", "8", true },
            { "FIntDebugTextureManagerSkipMips", "DebugTextureManagerSkipMips", "8", false },
            { "DFIntRenderMeshLodMinBudgetMB", "RenderMeshLodMinBudgetMB", "2", true },
            { "DFIntCSGLevelOfDetailSwitchingDistance", "CSGLevelOfDetailSwitchingDistance", "0", true },
            { "DFIntCSGLevelOfDetailSwitchingDistanceL12", "CSGLevelOfDetailSwitchingDistanceL12", "0", true },
            { "DFIntCSGLevelOfDetailSwitchingDistanceL23", "CSGLevelOfDetailSwitchingDistanceL23", "0", true },
            { "DFIntCSGLevelOfDetailSwitchingDistanceL34", "CSGLevelOfDetailSwitchingDistanceL34", "0", true },
            { "DFFlagDebugContentProviderSkipPreloadFromTextureManager", "DebugContentProviderSkipPreloadFromTextureManager", "true", true },
            { "DFIntAssetPreloading", "AssetPreloading", "0", true },
            { "DFIntNumAssetsMaxToPreload", "NumAssetsMaxToPreload", "0", true },
            { "DFIntBatchThumbnailResultsSizeCap", "BatchThumbnailResultsSizeCap", "1", true },
            { "DFIntUITextureHighMaxTotalTextureMemoryMB", "UITextureHighMaxTotalTextureMemoryMB", "6", true },
            { "DFIntUITextureMediumMaxTotalTextureMemoryMB", "UITextureMediumMaxTotalTextureMemoryMB", "4", true },
            { "DFIntUITextureLowMaxTotalTextureMemoryMB", "UITextureLowMaxTotalTextureMemoryMB", "2", true },
            { "DFIntUITextureHighMaxRenderTextureSize", "UITextureHighMaxRenderTextureSize", "256", true },
            { "DFIntUITextureLowMaxRenderTextureSize", "UITextureLowMaxRenderTextureSize", "128", true },
            { "DFIntUITextureGCFrameCount", "UITextureGCFrameCount", "5", true },
            { "DFIntUIGradientCacheResolution", "UIGradientCacheResolution", "32", true },
            { "FFlagCanvasGroupSkipCacheForDefaults", "CanvasGroupSkipCacheForDefaults", "true", false },
            { "FFlagCanvasGroupSkipCacheOrphansTexture2", "CanvasGroupSkipCacheOrphansTexture2", "true", false },
            { "DFFlagCanvasGroupIndividualDrawWhenOOM", "CanvasGroupIndividualDrawWhenOOM", "true", true },
            { "FFlagRenderReleaseDeviceCacheOnGarbageCollect", "RenderReleaseDeviceCacheOnGarbageCollect", "true", false },
            { "FFlagGpuGeometryManagerSizeBucketing", "GpuGeometryManagerSizeBucketing", "true", false },
            { "FFlagVulkanCompressedTextureAliasing", "VulkanCompressedTextureAliasing", "true", false },
            { "FFlagRenderParticlesCapNonVisibleEmission", "RenderParticlesCapNonVisibleEmission", "true", false },
            { "FFlagRenderParticlesNonVisibleSimBudget", "RenderParticlesNonVisibleSimBudget", "true", false },
            { "DFIntRenderParticlesNonVisibleSimBudgetMicros", "RenderParticlesNonVisibleSimBudgetMicros", "25", true },
            { "DFIntAnimationLodCleanupIntervalSeconds", "AnimationLodCleanupIntervalSeconds", "3", true },
            { "DFIntAnimationLodThrottleMaxFramesToSkip", "AnimationLodThrottleMaxFramesToSkip", "120", true },
            { "DFIntAnimationParallelTimeBudgetUs", "AnimationParallelTimeBudgetUs", "100", true },
            { "DFIntTerrainGpuMeshMemoryTargetMib", "TerrainGpuMeshMemoryTargetMib", "1", true },
            { "DFFlagStreamingUnsubscribedTerrainGCEveryStep", "StreamingUnsubscribedTerrainGCEveryStep", "true", true },
            { "FFlagStreamingIntermediateTerrainLODGC", "StreamingIntermediateTerrainLODGC", "true", false },
            { "DFIntVoxelGridChunkCacheSoftCap", "VoxelGridChunkCacheSoftCap", "16", true },
            { "DFIntVoxelGridChunkCacherHardCap", "VoxelGridChunkCacherHardCap", "32", true },
            { "DFIntPerformanceControlSoundCacheFixedHeadroomMB", "PerformanceControlSoundCacheFixedHeadroomMB", "1", true },
            { "DFIntMinAudibleSoundChannels", "MinAudibleSoundChannels", "1", true },
            { "DFIntMaxAudibleSoundChannels", "MaxAudibleSoundChannels", "2", true },
            { "DFFlagDebugMuteVoiceOutputThroughFmod", "DebugMuteVoiceOutputThroughFmod", "true", true },
            { "DFIntFontSubsystemEvictionThresholdMs", "FontSubsystemEvictionThresholdMs", "5000", true },
            { "DFIntComposeDecalCacheMaxSize", "ComposeDecalCacheMaxSize", "8", true },
            { "DFIntDynamicTextureManagerPrepareBudgetMicroSeconds", "DynamicTextureManagerPrepareBudgetMicroSeconds", "150", true },
            { "DFIntLuauGcStepMul", "LuauGcStepMul", "450", true },
            { "DFIntLuauGcStepSizeKb", "LuauGcStepSizeKb", "64", true },
            { "DFIntNetworkStreamingGCMaxMicroSecondLimit", "NetworkStreamingGCMaxMicroSecondLimit", "12000", true },
            { "DFIntNetworkStreamingGCUrgentMaxMicroSecondLimit", "NetworkStreamingGCUrgentMaxMicroSecondLimit", "20000", true },
            { "DFIntMaxCompressedStreamsMemory", "MaxCompressedStreamsMemory", "16777216", true },
            { "DFIntMaxMissedWorldStepsRemembered", "MaxMissedWorldStepsRemembered", "4", true },
            { "DFIntWorldStepMax", "WorldStepMax", "6", true },
            { "DFIntInterpolationNumParallelTasks", "InterpolationNumParallelTasks", "1", true },
            { "DFFlagRakNetCapSplitPacketAllocation", "RakNetCapSplitPacketAllocation", "true", true },
            { "DFFlagRakNetLimitReceiveQueue", "RakNetLimitReceiveQueue", "true", true },
            { "DFFlagRakNetEnsureAckSendLoopIsFinite", "RakNetEnsureAckSendLoopIsFinite", "true", true },
            { "DFFlagRakNetDetectRecvThreadOverload", "RakNetDetectRecvThreadOverload", "true", true },
            { "FFlagVideoCaptureServiceEnabled", "VideoCaptureServiceEnabled", "false", false },
            { "FFlagAdServiceEnabled", "AdServiceEnabled", "false", false },
            { "FFlagEnableExperienceNotificationOptInPrompt", "EnableExperienceNotificationOptInPrompt", "false", false },
            { "FFlagEnableBubbleChatFromChatService", "EnableBubbleChatFromChatService", "false", false },
            { "FFlagEnableMaterialGenerator", "EnableMaterialGenerator", "false", false },
            { "FFlagEnablePerfAudioCollection", "EnablePerfAudioCollection", "false", false },
            { "DFIntTrackCountryRegionAPIHundredthsPercent", "TrackCountryRegionAPIHundredthsPercent", "0", true },
            { "DFIntHttpInfluxHundredthsPercentage", "HttpInfluxHundredthsPercentage", "0", true },
            { "DFIntClientLightingTechnologyChangedTelemetryHundredthsPercent", "ClientLightingTechnologyChangedTelemetryHundredthsPercent", "0", true },
            { "DFIntContentProviderPreloadHangTelemetryHundredthsPercent", "ContentProviderPreloadHangTelemetryHundredthsPercent", "0", true },
        }
        local CRITICAL_DYNAMIC = {
            { "DFIntDebugFRMQualityLevelOverride", "DebugFRMQualityLevelOverride", "1" },
            { "DFIntRenderTextureTargetPercentUsageOfRam", "RenderTextureTargetPercentUsageOfRam", "5" },
            { "DFIntRenderTextureMipBias", "RenderTextureMipBias", "4" },
            { "DFIntUITextureLowMaxTotalTextureMemoryMB", "UITextureLowMaxTotalTextureMemoryMB", "2" },
            { "DFIntUITextureGCFrameCount", "UITextureGCFrameCount", "5" },
            { "DFIntLuauGcStepMul", "LuauGcStepMul", "450" },
            { "DFIntRenderParticlesNonVisibleSimBudgetMicros", "RenderParticlesNonVisibleSimBudgetMicros", "25" },
            { "DFFlagPerformanceControlLowPowerTextureQualityEnabled", "PerformanceControlLowPowerTextureQualityEnabled", "true" },
            { "DFIntPerformanceControlLowPowerTextureQualityPercent", "PerformanceControlLowPowerTextureQualityPercent", "10" },
        }

        local fflagMode, blockedFflags, appliedOnce = nil, {}, false
        local function probeMode()
            if fflagMode ~= nil then return fflagMode end
            if type(setfflag) ~= "function" then fflagMode = "off"
            elseif pcall(setfflag, "DFIntDebugFRMQualityLevelOverride", "1") then fflagMode = "full"
            elseif pcall(setfflag, "DebugFRMQualityLevelOverride", "1") then fflagMode = "bare"
            else fflagMode = "off" end
            return fflagMode
        end

        setOneFflag = function(fullName, bareName, val)
            local m = probeMode()
            if m == "off" then return false end
            local k = (m == "full") and fullName or bareName
            if blockedFflags[k] then return false end
            local ok = pcall(setfflag, k, val)
            if not ok then blockedFflags[k] = true end
            return ok
        end

        applySafeFastFlags = function(dynamicOnly)
            if probeMode() == "off" then return end
            if dynamicOnly then
                for i = 1, #CRITICAL_DYNAMIC do
                    local f = CRITICAL_DYNAMIC[i]
                    setOneFflag(f[1], f[2], f[3])
                end
                return
            end
            if appliedOnce then return end
            appliedOnce = true
            for i = 1, #SAFE_MOBILE_FFLAGS do
                local f = SAFE_MOBILE_FFLAGS[i]
                if f[4] or not blockedFflags.__SKIP_STATIC then
                    if not setOneFflag(f[1], f[2], f[3]) and not f[4] then
                        blockedFflags.__SKIP_STATIC = true
                    end
                end
            end
        end
    end

    local isPs99Cached = nil
    local function isPs99GameFast()
        if isPs99Cached == true then return true end
        local lib = Services.ReplicatedStorage:FindFirstChild("Library")
        if not lib then return false end
        local cli = lib:FindFirstChild("Client")
        local found = (lib:FindFirstChild("Variables") ~= nil) or (cli ~= nil and cli:FindFirstChild("Variables") ~= nil)
        if found then isPs99Cached = true end
        return found
    end

    local function currentFpsCap()
        if K.inSledRun == true then
            return (Runtime.windowBackgrounded and not DISABLE_3D_RENDER) and math.min(SLED_RUN_FPS_CAP, 30) or SLED_RUN_FPS_CAP
        end
        if Runtime.windowBackgrounded then return BACKGROUND_FPS_CAP end
        local nowC = os.clock()
        if IDLE_FPS_CAP >= TARGET_FPS_CAP or nowC < Runtime.fpsBoostUntil or (nowC - Runtime.bootClock) < 25 then
            return TARGET_FPS_CAP
        end
        if LocalPlayer and isPs99GameFast() then
            local okA, loaded = pcall(LocalPlayer.GetAttribute, LocalPlayer, "__LOADED")
            if okA and loaded ~= true and (nowC - Runtime.bootClock) < 75 then
                return TARGET_FPS_CAP
            end
        end
        return IDLE_FPS_CAP
    end

    local function enforceFpsGovernor(force)
        local capNow = currentFpsCap()
        if not force and capNow == Runtime.lastAppliedFpsCap then return end
        Runtime.lastAppliedFpsCap = capNow
        Runtime.lastFps = capNow

        setOneFflag("DFIntTaskSchedulerTargetFps", "TaskSchedulerTargetFps", tostring(capNow))

        local g = genvRef
        local rawCap = (g and g.__XT_ORIG_SETFPSCAP) or setfpscap
        if g and type(rawCap) == "function" then
            g.__XT_ORIG_SETFPSCAP = rawCap
            g.__XT_FPS_CAP = capNow
            if not g.__XT_FPS_WRAPPED or g.setfpscap ~= g.__XT_FPS_WRAPPER then
                local wrapper = function(n)
                    local cap = tonumber(g.__XT_FPS_CAP) or 0
                    local v = tonumber(n) or cap
                    if g.__XUANTAM_PS99_ACTIVE and cap > 0 and (v <= 0 or v > cap) then v = cap end
                    return rawCap(v)
                end
                local fnWrap = wrapper
                if newcclosure then
                    local okW, cw = pcall(newcclosure, wrapper)
                    if okW and type(cw) == "function" then fnWrap = cw end
                end
                g.__XT_FPS_WRAPPER = fnWrap
                g.__XT_FPS_WRAPPED = true
                pcall(function() g.setfpscap = fnWrap end)
            end
        end
        if type(rawCap) == "function" then pcall(rawCap, capNow) end
    end

    K.syncFpsNow = function()
        if syncRunAlive() then enforceFpsGovernor(false) end
    end

    local function setStreamingRadiusSmart(minR, tgtR)
        local ws = Services.Workspace
        if not ws.StreamingEnabled or not hasSetHidden then return false end
        local ok1 = setHiddenOnly(ws, "StreamingMinRadius", minR)
        local ok2 = setHiddenOnly(ws, "StreamingTargetRadius", tgtR)
        return ok1 or ok2
    end

    local function applyEngineCaps(forceAll)
        enforceFpsGovernor(forceAll)
        pcall(function()
            local rs = settings().Rendering
            rs.QualityLevel = Enum.QualityLevel.Level01
            rs.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
        end)
        pcall(function()
            local ugs = UserSettings():GetService("UserGameSettings")
            ugs.MasterVolume = 0
            ugs.SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1
            pcall(function() ugs.ReducedMotion = true end)
            pcall(function() ugs.VignetteEnabled = false end)
        end)
        pcall(Services.RunService.Set3dRenderingEnabled, Services.RunService, not DISABLE_3D_RENDER)

        if Runtime.engineCapsOnce and not forceAll then return end
        Runtime.engineCapsOnce = true

        local ws, lt = Services.Workspace, Services.Lighting
        if hasSetHidden then
            setHiddenOnly(lt, "Technology", Enum.Technology.Compatibility)
            setHiddenOnly(lt, "PrioritizeLightingQuality", false)
            setHiddenOnly(ws, "PhysicsSteppingMethod", Enum.PhysicsSteppingMethod.Adaptive)
            setHiddenOnly(ws, "InterpolationThrottling", Enum.InterpolationThrottlingMode.Enabled)
            setHiddenOnly(ws, "MeshPartHeadsAndAccessories", Enum.MeshPartHeadsAndAccessories.Disabled)
            setHiddenOnly(ws, "ClientAnimatorThrottling", Enum.ClientAnimatorThrottlingMode.Enabled)
            setHiddenOnly(ws, "Retargeting", Enum.AnimatorRetargetingMode.Disabled)
            setHiddenOnly(ws, "FluidForces", Enum.FluidForces.Default)
            setHiddenOnly(ws, "RenderingCacheOptimizations", Enum.RenderingCacheOptimizationMode.Enabled)
            setHiddenOnly(ws, "PlayerCharacterDestroyBehavior", Enum.PlayerCharacterDestroyBehavior.Enabled)
        end

        pcall(function()
            lt.EnvironmentDiffuseScale = 0; lt.EnvironmentSpecularScale = 0; lt.ShadowSoftness = 0
        end)
        pcall(function() ws.GlobalWind = Vector3.zero; ws.AirDensity = 0 end)
        if ws.StreamingEnabled and hasSetHidden then
            local curTgt, curMin = 96, 32
            pcall(function()
                curTgt = math.min(96, ws.StreamingTargetRadius)
                curMin = math.min(32, ws.StreamingMinRadius, curTgt)
            end)
            setStreamingRadiusSmart(curMin, curTgt)
        end

        pcall(function()
            local stg = Services.StarterGui
            if DISABLE_3D_RENDER then
                stg:SetCoreGuiEnabled(Enum.CoreGuiType.All, false)
            else
                stg:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
                stg:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
                stg:SetCoreGuiEnabled(Enum.CoreGuiType.EmotesMenu, false)
            end
            pcall(stg.SetCore, stg, "BadgesNotificationsActive", false)
            pcall(stg.SetCore, stg, "PointsNotificationsActive", false)
            pcall(stg.SetCore, stg, "ChatActive", false)
        end)
        if Services.TextChatService then
            pcall(function()
                local tcs = Services.TextChatService
                for _, cls in ipairs({ "ChatWindowConfiguration", "ChatInputBarConfiguration", "BubbleChatConfiguration" }) do
                    local c = tcs:FindFirstChildOfClass(cls)
                    if c then c.Enabled = false end
                end
            end)
        end
        pcall(function()
            local gs = Services.GuiService
            gs.AutoSelectGuiEnabled = false
            pcall(function() gs.GuiNavigationEnabled = false end)
            gs.TouchControlsEnabled = not DISABLE_3D_RENDER
        end)
        pcall(function() Services.Chat.BubbleChatEnabled = false end)
        pcall(function()
            local ss = Services.SoundService
            ss.AmbientReverb = Enum.ReverbType.NoReverb
            ss.DopplerScale = 0; ss.RolloffScale = 0
        end)
    end

    applySafeFastFlags(false)
    applyEngineCaps(true)

    -- Đã GỠ "Message" và "_INSTANCES" khỏi danh sách mute để không chặn popup Night Sled & đọc Sled Level
    local PS99_RUNTIME_MUTE_GUIS = {
        ["GUIFX Holder"] = true, ["WelcomeBackFlyLayer"] = true, ["EggOpenAnimation"] = true,
        ["ArrowHolder"] = true, ["RandomDrops"] = true, ["GoalsSide"] = true,
        ["MainLeft"] = true, ["ProgressBars"] = true, ["Notifications"] = true,
        ["Tutorial"] = true, ["DummyGui"] = true, ["IslandChanged"] = true,
        ["RankUp"] = true, ["MasteryPerk"] = true, ["Rebirth"] = true,
        ["_PETMODELS"] = true, ["ExclusiveShop"] = true, ["Inventory"] = true,
        ["_MACHINES"] = true, ["Guilds"] = true, ["Rank"] = true,
        ["Leagues"] = true, ["_MISC"] = true,
        ["EventPass"] = true, ["InventorySelect"] = true, ["PaidPowerup"] = true,
        ["TradeWindow"] = true, ["ExclusiveRaffle"] = true, ["FeastPass"] = true,
        ["WagerWindow"] = true, ["Enchants"] = true, ["Mastery"] = true,
        ["Ultimates"] = true, ["TeleportMap"] = true, ["BoothHistory"] = true,
        ["SecurityPin"] = true, ["BoothPrompt"] = true,
        ["FarmInventory"] = true, ["Box"] = true, ["FreePet"] = true,
        ["PlayerProfile"] = true, ["LoginStreak"] = true, ["InviteFriends"] = true,
        ["TradeHistory"] = true, ["Settings"] = true, ["LuckyBlockDeal"] = true,
        ["FantasypackDeal"] = true, ["StarterpackDeal"] = true, ["Changelog"] = true,
        ["RaidSummary"] = true, ["GrinchRaidSummary"] = true, ["Keybinds"] = true,
        ["FarmingGoalsSide"] = true, ["Goal"] = true, ["FarmMessage"] = true,
        ["WelcomeBack"] = true, ["WelcomeBackIntro"] = true, ["HatchSettings"] = true,
        ["RebirthDetails"] = true, ["MainMobile"] = true, ["WelcomeBackReveal"] = true,
        ["DamageNumbers"] = true, ["BreakableOverlays"] = true, ["HoverboardUI"] = true,
        ["RngRollAnimation"] = true, ["RollingUI"] = true, ["ChristmasTreeFX"] = true,
        ["GiftsplosionFX"] = true, ["WorkshopFX"] = true,
    }
    local PLAY_MODE_MUTE_GUIS = {
        ["GUIFX Holder"] = true, ["WelcomeBackFlyLayer"] = true, ["EggOpenAnimation"] = true,
        ["RandomDrops"] = true, ["Notifications"] = true, ["DamageNumbers"] = true,
        ["BreakableOverlays"] = true, ["RngRollAnimation"] = true, ["ChristmasTreeFX"] = true,
        ["GiftsplosionFX"] = true, ["WorkshopFX"] = true,
    }

    task.spawn(function()
        if not syncRunAlive() then return end
        local Lighting = Services.Lighting
        local Workspace = Services.Workspace
        local SoundService = Services.SoundService
        local Stats = Services.Stats
        local CoreGuiSvc = Services.CoreGui
        local lp = LocalPlayer
        task.wait(0.6)
        if not syncRunAlive() then return end

        applyEngineCaps(false)

        local S = {
            hiddenUiRoot = nil,
            disabledScripts = {}, seenDisabledScripts = makeWeakKeys(),
            disabledGuis = makeWeakKeys(), disabledCGuis = makeWeakKeys(),
            guiEnforceConns = {},
            hiddenRGuiFrames = makeWeakKeys(),
            disabledRunConns = {}, trackedDisabledRun = makeWeakKeys(),
            disabledRemoteConns = {}, trackedDisabledRem = makeWeakKeys(),
            hookedModulesBackup = {}, mutedModules = makeWeakKeys(),
            fxStubs = {}, animConns = {}, extraConns = {}, playerConns = {},
            strippedGuiRoots = makeWeakKeys(), simplifiedEntities = makeWeakKeys(),
            clutterHidden = makeWeakKeys(), sceneryCleaned = makeWeakKeys(),
            prunedPlotShells = makeWeakKeys(), frozenNpcModels = makeWeakKeys(),
            prunedDecorFolders = makeWeakKeys(), quietAncestorCache = makeWeakKeys(),
            scriptVerdictCache = makeWeakKeys(), dynFolderSet = makeWeakKeys(),
            origCamType = nil, origPotatoMode = nil, varsTableRef = nil,
            cachedDebrisF = nil, cachedThingsF = nil, lastStreamFocusPos = nil,
            gpuPulseRunning = false, starterGuiStripped = false, repFirstStripped = false,
        }
        local Ops = {}

        if gethui then
            local okH, hui = pcall(gethui)
            if okH and typeof(hui) == "Instance" then S.hiddenUiRoot = hui end
        end

        local function getDebrisFolder()
            if not S.cachedDebrisF or not S.cachedDebrisF.Parent then
                S.cachedDebrisF = Workspace:FindFirstChild("__DEBRIS")
            end
            return S.cachedDebrisF
        end
        local function getThingsFolder()
            if not S.cachedThingsF or not S.cachedThingsF.Parent then
                S.cachedThingsF = Workspace:FindFirstChild("__THINGS")
            end
            return S.cachedThingsF
        end

        local function safeRequire(mod, timeoutSec)
            local box = nil
            task.spawn(function() box = { pcall(require, mod) } end)
            local t0, lim = os.clock(), timeoutSec or 2.5
            while box == nil and (os.clock() - t0) < lim do task.wait(0.05) end
            if box == nil then return false, "timeout" end
            return box[1], box[2]
        end

        -- Đăng ký lệnh điều khiển nhanh 1 dòng
        if genvRef then
            local env = genvRef
            env.XuantamToggle3D = function(forceState)
                if not syncRunAlive() then return false end
                if forceState ~= nil then DISABLE_3D_RENDER = not (forceState == true)
                else DISABLE_3D_RENDER = not DISABLE_3D_RENDER end
                pcall(RunService.Set3dRenderingEnabled, RunService, not DISABLE_3D_RENDER)
                if type(K.setBlackScreen) == "function" then
                    K.setBlackScreen(DISABLE_3D_RENDER)
                end
                if DISABLE_3D_RENDER then
                    if Ops.mutePlayerGuiViewports then pcall(Ops.mutePlayerGuiViewports, true) end
                    if Ops.muteNonCriticalCoreGuis then pcall(Ops.muteNonCriticalCoreGuis) end
                else
                    for sg in pairs(S.disabledGuis) do
                        if sg and sg.Parent and not PLAY_MODE_MUTE_GUIS[sg.Name] then
                            pcall(_enableGui, sg)
                        end
                    end
                end
                pcall(function() GuiService.TouchControlsEnabled = not DISABLE_3D_RENDER end)
                pcall(function()
                    local cam = Workspace.CurrentCamera
                    if cam then
                        if DISABLE_3D_RENDER then
                            if S.origCamType == nil then S.origCamType = cam.CameraType end
                            cam.CameraType = Enum.CameraType.Scriptable
                        else
                            cam.CameraType = S.origCamType or Enum.CameraType.Custom
                        end
                    end
                end)
                SLED_RUN_FPS_CAP = DISABLE_3D_RENDER and (tonumber(cfg.SledRunFPS) or 35) or 60
                IDLE_FPS_CAP = DISABLE_3D_RENDER and (tonumber(cfg.IdleFPS) or 12) or 30
                TARGET_FPS_CAP = DISABLE_3D_RENDER and (tonumber(cfg.ActiveFPS) or 18) or 60
                enforceFpsGovernor(true)
                return not DISABLE_3D_RENDER
            end

            env.XuantamIs3DOn = function()
                return not DISABLE_3D_RENDER
            end

            env.XuantamStats = function()
                local ramMb = 0
                pcall(function() ramMb = math.floor(Stats:GetTotalMemoryUsageMb() + 0.5) end)
                local info = string.format(
                    "[XUANTAM V6.3] Mode=%s | 3D=%s | Black=%s | FPS=%d | RAM=%dMB (T%d) | Strip=%d | Simp=%d | Del=%d",
                    MODE, tostring(not DISABLE_3D_RENDER), tostring(K.blackScreenOn), Runtime.lastFps, ramMb, Runtime.ramTier,
                    Runtime.stripped, Runtime.simplified, Runtime.destroyed
                )
                print(info)
                return info
            end

            env.XuantamOptiStop = function(restoreFps)
                runAlive = false
                K.syncFpsNow = nil
                K.inSledRun = false
                env.__XUANTAM_PS99_ACTIVE = false
                env.__XUANTAM_PS99_SIG = nil
                env.__XUANTAM_PS99_RUN = (tonumber(env.__XUANTAM_PS99_RUN) or 0) + 1

                for _, k in ipairs({ "__XT_WS_CONN", "__XT_REP_CONN", "__XT_FX_NET_CONN" }) do
                    local c = env[k]
                    if c then pcall(_disconnectConn, c) end
                    env[k] = nil
                end
                for i = 1, #S.extraConns do pcall(_disconnectConn, S.extraConns[i]) end
                table.clear(S.extraConns)
                for sg, c in pairs(S.guiEnforceConns) do pcall(_disconnectConn, c); S.guiEnforceConns[sg] = nil end
                for p, c in pairs(S.playerConns) do pcall(_disconnectConn, c); S.playerConns[p] = nil end
                for a, c in pairs(S.animConns) do pcall(_disconnectConn, c); S.animConns[a] = nil end
                for inst, sc in pairs(S.fxStubs) do pcall(_disconnectConn, sc); S.fxStubs[inst] = nil end

                for i = 1, #S.disabledRunConns do pcall(_enableConn, S.disabledRunConns[i]) end
                table.clear(S.disabledRunConns)
                for i = 1, #S.disabledRemoteConns do pcall(_enableConn, S.disabledRemoteConns[i]) end
                table.clear(S.disabledRemoteConns)

                for i = 1, #S.hookedModulesBackup do
                    local b = S.hookedModulesBackup[i]
                    pcall(function() b.tbl[b.key] = b.orig end)
                end
                table.clear(S.hookedModulesBackup)
                if S.varsTableRef ~= nil and S.origPotatoMode ~= nil then
                    pcall(function() S.varsTableRef.PotatoMode = S.origPotatoMode end)
                end

                for i = 1, #S.disabledScripts do pcall(_enableScript, S.disabledScripts[i]) end
                table.clear(S.disabledScripts)
                for sg in pairs(S.disabledGuis) do pcall(_enableGui, sg) end
                for cg in pairs(S.disabledCGuis) do pcall(_enableGui, cg) end
                for rf in pairs(S.hiddenRGuiFrames) do pcall(_showGuiObj, rf) end

                if S.origCamType ~= nil then
                    pcall(function()
                        local cam = Workspace.CurrentCamera
                        if cam then cam.CameraType = S.origCamType end
                    end)
                    S.origCamType = nil
                end

                if type(K.setBlackScreen) == "function" then pcall(K.setBlackScreen, false) end
                pcall(RunService.Set3dRenderingEnabled, RunService, true)
                pcall(function()
                    GuiService.TouchControlsEnabled = true
                    GuiService.AutoSelectGuiEnabled = true
                    pcall(function() GuiService.GuiNavigationEnabled = true end)
                end)
                pcall(function() Services.Chat.BubbleChatEnabled = true end)
                pcall(function()
                    SoundService.DopplerScale = 1
                    SoundService.RolloffScale = 1
                    setHiddenOnly(SoundService, "DefaultListenerLocation", Enum.ListenerLocation.Default)
                end)

                local raw = env.__XT_ORIG_SETFPSCAP
                env.__XT_FPS_WRAPPER = nil
                env.__XT_FPS_WRAPPED = false
                if type(raw) == "function" then
                    pcall(function() env.setfpscap = raw end)
                    pcall(raw, tonumber(restoreFps) or 60)
                end
                return true
            end
        end

        -- [BLOCK A] Hook TweenService & Debris (có ngoại lệ an toàn cho NightSled)
        do
            local PURE_FX = {
                ParticleEmitter = true, Sound = true, Explosion = true,
                BillboardGui = true, SurfaceGui = true, Beam = true, Trail = true,
                PointLight = true, SpotLight = true, SurfaceLight = true,
            }
            local function isTweenCollapsible(obj, props)
                if obj:IsA("ValueBase") or obj:IsA("Camera") or obj:IsA("Humanoid") then return false end
                if obj:IsA("Seat") or obj:IsA("VehicleSeat") or obj:IsA("BodyMover") or obj:IsA("Constraint") then return false end
                if obj.Name == "HumanoidRootPart" then return false end
                local ch = lp.Character
                if ch and (obj == ch or obj:IsDescendantOf(ch)) then return false end
                if obj:IsDescendantOf(CoreGuiSvc) then return false end
                if S.hiddenUiRoot and obj:IsDescendantOf(S.hiddenUiRoot) then return false end
                -- Không ép tween vật lý bên trong instance NightSled
                local thF = getThingsFolder()
                local ic = thF and thF:FindFirstChild("__INSTANCE_CONTAINER")
                local act = ic and ic:FindFirstChild("Active")
                local ns = act and act:FindFirstChild("NightSled")
                if ns and (obj == ns or obj:IsDescendantOf(ns)) then return false end
                if type(props) == "table" and (props.CFrame ~= nil or props.Position ~= nil or props.WorldPivot ~= nil) then
                    if obj:IsA("BasePart") or obj:IsA("Model") then
                        local debF = getDebrisFolder()
                        if not ((debF and obj:IsDescendantOf(debF)) or (thF and obj:IsDescendantOf(thF))) then
                            return false
                        end
                    end
                end
                return true
            end

            if hookfunction and newcclosure and genvRef and not genvRef.__XT_TWEEN_HOOKED then
                genvRef.__XT_TWEEN_HOOKED = true
                pcall(function()
                    local COLLAPSED = TweenInfo.new(0.001, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0)
                    local origCreate
                    origCreate = hookfunction(Services.TweenService.Create, newcclosure(function(self, obj, info, props, ...)
                        if genvRef.__XUANTAM_PS99_ACTIVE and typeof(info) == "TweenInfo" and typeof(obj) == "Instance" then
                            if info.Time > 0.01 or info.RepeatCount ~= 0 then
                                local okC, collapse = pcall(isTweenCollapsible, obj, props)
                                if okC and collapse then info = COLLAPSED end
                            end
                        end
                        return origCreate(self, obj, info, props, ...)
                    end))
                end)
                pcall(function()
                    local origAdd
                    origAdd = hookfunction(Services.Debris.AddItem, newcclosure(function(self, item, lifetime, ...)
                        if genvRef.__XUANTAM_PS99_ACTIVE and typeof(item) == "Instance" then
                            local lt = tonumber(lifetime) or 0
                            if lt > 0.02 then
                                local ch = lp.Character
                                if not (ch and (item == ch or item:IsDescendantOf(ch))) then
                                    local iName = item.Name
                                    if iName ~= "Medium" and iName ~= "Small" and iName ~= "Large"
                                        and not iName:find("SafeFloor", 1, true) and not iName:find("Arrow", 1, true) then
                                        local debF = getDebrisFolder()
                                        if PURE_FX[item.ClassName] or (debF and item:IsDescendantOf(debF)) then
                                            lifetime = 0.02
                                        end
                                    end
                                end
                            end
                        end
                        return origAdd(self, item, lifetime, ...)
                    end))
                end)
            end
        end

        -- [BLOCK B] Phân loại Script / RenderLoop / Remote / PS99 Modules (bảo vệ tuyệt đối NightSled)
        do
            local VISUAL_PATTERNS = {
                "eggopeningfrontend", "egg opening", "guifx", "worldfx", "machine animations",
                "vfx", "turkeyfx", "particle", "sound", "music", "ambient", "footstep",
                "minimap", "balloon", "rainbow trail", "guifx.rainbow", "arrow3d", "arrowpointer",
                "camerashake", "screenshake", "screen shake", "firework", "confetti",
                "wings hud", "ultimates hud", "leveling xp bar", "bottom buttons",
                "hide important ui", "achievements", "weather", "popup", "toast", "banner",
                "lighting manager", "card flashing", "player statues", "mini leaderboards",
                "spawn leaderboards", "league leaderboards", "trials monday", "join event sidebar",
                "adminshows", "misc.water", "tilevisibility", "pumpkintycooncmds.shore",
                "clientboat", "blunder", "statue", "emotes", "emotewheel", "emote wheel",
                "splash", "ripple", "bobbing", "notificationinstance", "coinsounds",
                "breakprofiler", "damagenumber", "snowflakes", "sleighfx", "workshopfx",
            }
            local AFK_ONLY_VISUAL = { "cameramodule", "dynamicthumbstick", "touchjump", "touchthumbstick" }
            local CORE_WHITELIST = {
                "nightsled", "sleddeck", "slednight", "sledglide", "sledmerchant", "bossgate",
                "breakablefrontend", "leaderboardcmds", "tabcontroller", "instancingcmds",
                "clientplot", "plotcmds", "playerpet", "custompet", "petcmds", "petnetworking",
                "eggcmds", "customeggscmds", "eventupgradecmds", "machinecmds", "machines.",
                "boostcmds", "fruitcmds", "potioncmds", "enchantcmds", "lootboxcmds", "sprinklercmds",
                "presentcmds", "settingscmds", "currencycmds", "daycarecmds", "inventorycmds",
                "rapcmds", "globalexistcmds", "autofarmcmds", "orbcmds", "variables",
                "signal", "fflags", "auto tapper", "auto farm", "auto hatch", "autobreak",
                "network", "save", "smartcache", "clientlootable", "breakables", "orbs",
                "lootbags", "zone", "rebirth", "mastery", "quest", "merchant", "vending",
                "ultimate", "upgrade", "pad", "teleport", "pickup", "collect", "clan",
                "rank", "mining", "digsite", "fishing", "trade notification", "tycoon",
                "event", "boss", "hunt", "sighting", "mail", "cannon", "arena",
                "island", "turkey", "pedestal", "pass", "craft", "fusion",
                "contest", "gift", "wild", "cocoa", "workshop", "christmas", "sleigh", "rng",
                "mysterystorecmds", "buffcmds", "flexibleflagcmds", "foreverpacks", "hoverboard",
            }
            local HARD_PROTECT = {
                "nightsled", "sleddeck", "slednight", "sledglide", "christmasrng",
                "handshake", "anticheat", "anti-cheat", "antiafk", "anti afk", "antiidle", "idled", "kick", "ping",
                "replicat", "loader", "remote", "network", "teleport", "heartbeatcheck",
                "library.functions.adddebris", "adddebris",
                "mysterystorecmds.swap", "mysterystorecmds.pad", "mysterystorecmds.boxdropfx",
            }
            local RENDER_KEEP = {
                "nightsled", "sleddeck", "slednight", "sledglide", "christmasrng", "raid",
                "controlmodule", "playerpet", "custompet", "breakablefrontend",
                "hoverboard", "autofarm", "auto farm", "auto tapper", "auto hatch", "autobreak",
                "orbcmds", "lootbag", "tradingcmds", "trade", "combat", "weapon", "tool", "aim",
                "movement", "character", "controller", "mysterystorecmds",
            }
            local RENDER_ONLY = {
                "frontend", "gui", "ui.", ".ui", "hud", "hotbar", "scaling",
                "cameramodule", "camerashake", "tween", "vfx", "guifx", "worldfx", "tilefx",
                "animate", "animation", "wings", "flying", "xpball", "portal", "customcard",
                "forever pack", "foreverpacks", "ultimates.", "devicetier", "performance",
                "consolecmds", "balloon", "gifting", "lootui", "ranks",
                "dynamicthumbstick", "touchthumbstick", "damagenumber",
            }
            local RENDER_3D_ON = { "camerashake", "vfx", "guifx", "worldfx", "damagenumber", "eggopeningfrontend" }
            local PROTECTED_GUI_KW = {
                "xuantam", "kaitun", "dashboard", "hub", "delta", "codex", "arceus", "krnl", "cryptic",
                "fluent", "rayfield", "orion", "windui", "linoria", "maclib",
                "eblans", "luarmor", "redz", "hoho", "banana", "speedhub", "autolb", "auto lb",
            }
            local LOGIC_ENABLED_GUIS = { NightSledStart = true, NightSledSummary = true, Message = true }
            local DATA_READ_GAME_GUIS = { Main = true, _INSTANCES = true }
            local REMOTE_FX_PAT = {
                "vfx", "fx", "effect", "sound", "audio", "music", "particle", "notification",
                "popup", "camerashake", "screenshake", "firework", "confetti", "toast", "banner", "explosion",
            }
            local REMOTE_KEEP_PAT = {
                "sled", "night", "christmas", "rng", "dice", "breakable", "orb", "lootbag",
                "egg", "pet", "trade", "mail", "currency", "item", "inventory", "teleport",
                "zone", "instance", "damage", "reward", "hatch", "quest", "rank", "booth", "claim", "ping",
            }
            local PS99_EXACT_FX = {
                ["TNT_Animate"] = true, ["Breakables_UpdatePets"] = true,
                ["Breakables_Bonus"] = true, ["Breakables_DestroyEffect"] = true, ["Enchant_Equip_Animation"] = true,
                ["Random Events: Coin Jar Data"] = true, ["Fruits: Activated"] = true, ["Potions: Activated"] = true,
                ["Potions: Particles"] = true, ["XPPotions: Particles"] = true, ["New Machine VFX"] = true,
                ["Magic Orbs: Fire"] = true, ["Lootbags_Effect"] = true, ["Gold Machine: Activate"] = true,
                ["Rainbow Machine: Activate"] = true, ["Eggs_PlayOpenAnimation"] = true, ["Orbs: Render"] = true,
            }

            local function matchesAnyLow(low, list)
                for i = 1, #list do
                    if low:find(list[i], 1, true) then return true end
                end
                return false
            end

            local SVC_PRE = { "Players." .. lp.Name .. ".", "Workspace." .. lp.Name .. ".", "ReplicatedStorage.", "ReplicatedFirst.", "StarterPlayer." }
            local function relPath(str)
                local sp = tostring(str or "")
                for i = 1, #SVC_PRE do
                    local pre = SVC_PRE[i]
                    if sp:sub(1, #pre) == pre then return sp:sub(#pre + 1) end
                end
                return sp
            end

            local function isProtectedCoreLow(low)
                for i = 1, #HARD_PROTECT do
                    if low:find(HARD_PROTECT[i], 1, true) then return true end
                end
                if low:find("eggopening", 1, true) or low:find("egg opening", 1, true)
                    or low:find("worldfx", 1, true) or low:find("guifx", 1, true) or low:find("ultimates hud", 1, true)
                    or low:find("notificationcmds.notificationinstance", 1, true) or low:find("coinsounds", 1, true)
                    or low:find("breakprofiler", 1, true) or low:find("damagenumber", 1, true)
                    or low:find("turkeyfx", 1, true) or low:find("pumpkintycooncmds.shore", 1, true)
                    or low:find("join event sidebar", 1, true) or low:find("player statues", 1, true) then
                    return false
                end
                if DISABLE_3D_RENDER and (low:find("dynamicthumbstick", 1, true) or low:find("touchjump", 1, true) or low:find("cameramodule", 1, true)) then
                    return false
                end
                if low:find("controlmodule", 1, true) then return true end
                return matchesAnyLow(low, CORE_WHITELIST)
            end

            local function isProtectedRenderLow(low)
                if low:find("scripts.guis.teleport map", 1, true) or low:find("scripts.guis.trade notification", 1, true) then return false end
                for i = 1, #HARD_PROTECT do
                    if low:find(HARD_PROTECT[i], 1, true) then return true end
                end
                if low:find("eggopening", 1, true) or low:find("egg opening", 1, true)
                    or low:find("worldfx", 1, true) or low:find("guifx", 1, true) or low:find("ultimates hud", 1, true)
                    or low:find("notificationcmds.notificationinstance", 1, true) or low:find("coinsounds", 1, true)
                    or low:find("breakprofiler", 1, true) or low:find("damagenumber", 1, true) then
                    return false
                end
                if DISABLE_3D_RENDER and (low:find("dynamicthumbstick", 1, true) or low:find("touchthumbstick", 1, true) or low:find("cameramodule", 1, true)) then
                    return false
                end
                return matchesAnyLow(low, RENDER_KEEP)
            end

            local function isVisualLow(low)
                return matchesAnyLow(low, VISUAL_PATTERNS) or (DISABLE_3D_RENDER and matchesAnyLow(low, AFK_ONLY_VISUAL))
            end

            Ops.isExternalHubGui = function(sg)
                if not sg then return true end
                local n = sg.Name
                if n == GUI_NAME or n == BLACK_GUI_NAME or n == "Kaitun_Dashboard_UI" then
                    return true
                end
                local low = string.lower(n)
                for i = 1, #PROTECTED_GUI_KW do
                    if low:find(PROTECTED_GUI_KW[i], 1, true) ~= nil then return true end
                end
                return false
            end

            Ops.isLogicEnabledGui = function(sg)
                return sg ~= nil and LOGIC_ENABLED_GUIS[sg.Name] == true
            end

            Ops.isDataReadGameGui = function(sg)
                return sg ~= nil and DATA_READ_GAME_GUIS[sg.Name] == true
            end

            Ops.isProtectedGui = function(sg)
                if not sg then return true end
                if Ops.isExternalHubGui(sg) then return true end
                local n = sg.Name
                if LOGIC_ENABLED_GUIS[n] then return true end
                if n == "_FullscreenTestGui" or n == "_DeviceTestGui" then return false end
                local isPs99 = isPs99GameFast()
                if not DISABLE_3D_RENDER then
                    return not (isPs99 and PLAY_MODE_MUTE_GUIS[n] == true)
                end
                -- Chế độ Blackout / tắt 3D: ẩn sạch mọi ScreenGui của game (kể cả Main, _INSTANCES, Boosts, TouchGui...)
                if DATA_READ_GAME_GUIS[n] then return false end
                if isPs99 and PS99_RUNTIME_MUTE_GUIS[n] then return false end
                return false
            end

            Ops.disableVisualLocalScripts = function()
                if not isPs99GameFast() then return end
                local ps = lp:FindFirstChildOfClass("PlayerScripts")
                if not ps then return end
                for _, inst in ipairs(ps:GetDescendants()) do
                    if inst.ClassName == "LocalScript" and not inst.Disabled then
                        local verdict = S.scriptVerdictCache[inst]
                        if verdict == nil then
                            local low = string.lower(relPath(inst:GetFullName()))
                            verdict = (not isProtectedCoreLow(low) and isVisualLow(low)) and "disable" or "keep"
                            S.scriptVerdictCache[inst] = verdict
                        end
                        if verdict == "disable" and pcall(_disableScript, inst) and not S.seenDisabledScripts[inst] then
                            S.seenDisabledScripts[inst] = true
                            S.disabledScripts[#S.disabledScripts + 1] = inst
                        end
                    end
                end
            end

            local renderSrcCache = {}
            Ops.pruneVisualRenderLoops = function(coreSignalsOnly)
                if not getconnections then return end
                local isPs99 = isPs99GameFast()
                local modeTag = DISABLE_3D_RENDER and "0:" or "1:"
                local function scan(sig, isRenderSig)
                    if not sig then return end
                    local okC, conns = pcall(getconnections, sig)
                    if not okC or type(conns) ~= "table" then return end
                    local pfx = modeTag .. (isRenderSig and "R:" or "H:")
                    for i = 1, #conns do
                        local c = conns[i]
                        if c and c.Enabled then
                            local fn = c.Function
                            if fn and not (iscclosure and iscclosure(fn)) then
                                local okS, src = pcall(debug.info, fn, "s")
                                if okS and type(src) == "string" and src ~= "" and src ~= "[C]" then
                                    local ck = pfx .. src
                                    local verdict = renderSrcCache[ck]
                                    if verdict == nil then
                                        local isGame = (src:sub(1, 18) == "ReplicatedStorage." or src:sub(1, 8) == "Players."
                                            or src:sub(1, 14) == "StarterPlayer." or src:sub(1, 16) == "ReplicatedFirst."
                                            or src:sub(1, 10) == "Workspace.")
                                        if not isGame then
                                            verdict = "ignore"
                                        else
                                            local low = string.lower(relPath(src))
                                            local keep = (isRenderSig and DISABLE_3D_RENDER) and isProtectedRenderLow(low) or isProtectedCoreLow(low)
                                            if keep then
                                                verdict = "keep"
                                            elseif isRenderSig then
                                                if not isPs99 then
                                                    verdict = (DISABLE_3D_RENDER and matchesAnyLow(low, RENDER_3D_ON)) and "disable" or "ignore"
                                                else
                                                    local rPats = DISABLE_3D_RENDER and RENDER_ONLY or RENDER_3D_ON
                                                    verdict = (isVisualLow(low) or matchesAnyLow(low, rPats)) and "disable" or "ignore"
                                                end
                                            else
                                                verdict = (isPs99 and isVisualLow(low)) and "disable" or "ignore"
                                            end
                                        end
                                        renderSrcCache[ck] = verdict
                                    end
                                    if verdict == "disable" and pcall(_disableConn, c) and not S.trackedDisabledRun[c] then
                                        S.trackedDisabledRun[c] = true
                                        S.disabledRunConns[#S.disabledRunConns + 1] = c
                                    end
                                end
                            end
                        end
                    end
                end
                scan(RunService.RenderStepped, true)
                scan(RunService.Heartbeat, false)
                if not coreSignalsOnly then
                    if RunService.PreRender then scan(RunService.PreRender, true) end
                    if RunService.PreAnimation then scan(RunService.PreAnimation, true) end
                    scan(RunService.Stepped, false)
                    if RunService.PreSimulation then scan(RunService.PreSimulation, false) end
                    if RunService.PostSimulation then scan(RunService.PostSimulation, false) end
                end
            end

            local function SHARED_FX_NOOP() end
            local fxRemoteCache, fxNetWatched, fxNetDirty, fxNetWatchConn = nil, nil, true, nil
            Ops.muteVisualRemoteListeners = function()
                if not getconnections or not isPs99GameFast() then return end
                local netFolder = ReplicatedStorage:FindFirstChild("Network")
                if netFolder and fxNetWatched ~= netFolder then
                    fxNetWatched, fxNetDirty = netFolder, true
                    if fxNetWatchConn then pcall(_disconnectConn, fxNetWatchConn); fxNetWatchConn = nil end
                    fxNetWatchConn = netFolder.ChildAdded:Connect(function(ch)
                        if not runAlive or not ch then return end
                        local cls = ch.ClassName
                        if cls == "Folder" or cls == "RemoteEvent" or cls == "UnreliableRemoteEvent" then fxNetDirty = true end
                    end)
                    if genvRef then
                        if genvRef.__XT_FX_NET_CONN then pcall(_disconnectConn, genvRef.__XT_FX_NET_CONN) end
                        genvRef.__XT_FX_NET_CONN = fxNetWatchConn
                    end
                elseif not netFolder and fxNetWatched ~= false then
                    fxNetWatched, fxNetDirty = false, true
                end

                if fxRemoteCache == nil or fxNetDirty then
                    local target = netFolder or ReplicatedStorage
                    local okD, desc = pcall(target.GetDescendants, target)
                    if not okD or not desc then return end
                    local found = {}
                    for i = 1, #desc do
                        if not netFolder and (i % 1500) == 0 then task.wait() end
                        local inst = desc[i]
                        local cls = inst.ClassName
                        if cls == "RemoteEvent" or cls == "UnreliableRemoteEvent" then
                            local nm = inst.Name
                            if PS99_EXACT_FX[nm] then
                                found[#found + 1] = { inst, true }
                            else
                                local low = string.lower(nm)
                                if matchesAnyLow(low, REMOTE_FX_PAT) and not matchesAnyLow(low, REMOTE_KEEP_PAT) then
                                    found[#found + 1] = { inst, false }
                                end
                            end
                        end
                    end
                    fxRemoteCache, fxNetDirty = found, false
                end

                for i = 1, #fxRemoteCache do
                    local entry = fxRemoteCache[i]
                    local inst, exactPs99 = entry[1], entry[2]
                    if inst and inst.Parent then
                        local okC, conns = pcall(getconnections, inst.OnClientEvent)
                        if okC and type(conns) == "table" then
                            local ownStub = S.fxStubs[inst]
                            local disabledAny, hasActiveOther = false, false
                            for j = 1, #conns do
                                local c = conns[j]
                                if c and c ~= ownStub and c.Enabled then
                                    local fn = c.Function
                                    if not fn or (iscclosure and iscclosure(fn)) or fn == SHARED_FX_NOOP then
                                        hasActiveOther = true
                                    else
                                        local okS, src = pcall(debug.info, fn, "s")
                                        if okS and type(src) == "string" and (
                                            src:sub(1, 18) == "ReplicatedStorage." or src:sub(1, 8) == "Players." or src:sub(1, 14) == "StarterPlayer."
                                        ) then
                                            if exactPs99 or not isProtectedCoreLow(string.lower(relPath(src))) then
                                                if pcall(_disableConn, c) then
                                                    disabledAny = true
                                                    if not S.trackedDisabledRem[c] then
                                                        S.trackedDisabledRem[c] = true
                                                        S.disabledRemoteConns[#S.disabledRemoteConns + 1] = c
                                                    end
                                                end
                                            else
                                                hasActiveOther = true
                                            end
                                        else
                                            hasActiveOther = true
                                        end
                                    end
                                end
                            end
                            if disabledAny and not ownStub and not hasActiveOther then
                                local okSt, stub = pcall(inst.OnClientEvent.Connect, inst.OnClientEvent, SHARED_FX_NOOP)
                                if okSt and stub then S.fxStubs[inst] = stub end
                            end
                        end
                    end
                end
            end

            Ops.pruneRemoteCache = function()
                if type(fxRemoteCache) == "table" and #fxRemoteCache > 0 then
                    local writeIdx = 0
                    for i = 1, #fxRemoteCache do
                        local e = fxRemoteCache[i]
                        if e and e[1] and e[1].Parent then
                            writeIdx += 1
                            fxRemoteCache[writeIdx] = e
                        end
                    end
                    for i = writeIdx + 1, #fxRemoteCache do fxRemoteCache[i] = nil end
                end
            end

            local NOOP_OBJ = {}
            local function NOOP_FN() return NOOP_OBJ end
            setmetatable(NOOP_OBJ, {
                __index = function() return NOOP_FN end,
                __newindex = function() end,
                __call = function() return NOOP_OBJ end,
            })
            local function hookRev(tbl, key, rep)
                local orig = tbl[key]
                if type(orig) == "function" and orig ~= rep then
                    if pcall(function() tbl[key] = rep end) then
                        S.hookedModulesBackup[#S.hookedModulesBackup + 1] = { tbl = tbl, key = key, orig = orig }
                    end
                end
            end
            local function neuterMod(modInst, skipPfx)
                if not modInst or modInst.ClassName ~= "ModuleScript" or S.mutedModules[modInst] then return end
                S.mutedModules[modInst] = true
                local okM, mod = safeRequire(modInst, 2.5)
                if okM and type(mod) == "table" then
                    for k, v in pairs(mod) do
                        if type(v) == "function" then
                            local kl = string.lower(tostring(k))
                            local skip = false
                            if skipPfx then
                                for i = 1, #skipPfx do
                                    if kl:sub(1, #skipPfx[i]) == skipPfx[i] then skip = true; break end
                                end
                            end
                            if not skip then hookRev(mod, k, NOOP_FN) end
                        end
                    end
                end
            end

            Ops.muteVisualWorldFxModules = function()
                local libF = ReplicatedStorage:FindFirstChild("Library")
                if not libF then return end
                local audioMod = libF:FindFirstChild("Audio")
                if audioMod then neuterMod(audioMod, { "is", "has", "get" }) end
                local cliF = libF:FindFirstChild("Client")
                if not cliF then return end
                for _, fn in ipairs({ "WorldFX", "GUIFX" }) do
                    local f = cliF:FindFirstChild(fn)
                    if f then
                        for _, sub in ipairs(f:GetDescendants()) do
                            if sub.ClassName == "ModuleScript" then neuterMod(sub, { "is", "has", "get" }) end
                        end
                    end
                end
                for _, eggName in ipairs({ "EggOpeningFrontend", "EggOpeningCmds" }) do
                    local em = cliF:FindFirstChild(eggName)
                    if em and em.ClassName == "ModuleScript" and not S.mutedModules[em] then
                        S.mutedModules[em] = true
                        local okE, mod = safeRequire(em, 2.5)
                        if okE and type(mod) == "table" then
                            for _, k in ipairs({ "Play", "OpenEgg", "Animate", "Render" }) do hookRev(mod, k, NOOP_FN) end
                        end
                    end
                end
                for _, fmName in ipairs({ "CurrencyBurst", "DamageNumbers" }) do
                    local fm = cliF:FindFirstChild(fmName)
                    if fm then neuterMod(fm, { "is", "has", "get" }) end
                end
                local notifMod = cliF:FindFirstChild("NotificationCmds")
                if notifMod and notifMod.ClassName == "ModuleScript" and not S.mutedModules[notifMod] then
                    S.mutedModules[notifMod] = true
                    local okN, mod = safeRequire(notifMod, 2.5)
                    if okN and type(mod) == "table" then
                        if type(mod.Message) == "table" then
                            for k, v in pairs(mod.Message) do
                                if type(v) == "function" then hookRev(mod.Message, k, NOOP_FN) end
                            end
                        end
                        hookRev(mod, "Alert", NOOP_FN)
                    end
                end
            end
        end

        -- [BLOCK C] Fast Instance Stripper + Lighting/Terrain/Audio/GUI
        local STRIP_FAST_CLASSES, STRIP_INITIAL_CLASSES, STRIP_REP_CLASSES, UI_SKIP_ANCESTOR
        local MAT_SMOOTH = Enum.Material.SmoothPlastic
        do
            local ZERO_LIFE = NumberRange.new(0)
            local ZERO_SIZE = NumberSequence.new(0)
            local ONE_TR = NumberSequence.new(1)
            local FID_PERF = Enum.RenderFidelity.Performance
            local LOD_DIS = Enum.ModelLevelOfDetail.Disabled
            local FLUID_COL = Enum.FluidFidelity.UseCollisionGeometry
            local HUM_DISP_NONE = Enum.HumanoidDisplayDistanceType.None
            local HUM_HP_OFF = Enum.HumanoidHealthDisplayType.AlwaysOff
            local PROMPT_CUSTOM = Enum.ProximityPromptStyle.Custom
            local UNSAFE_ANC = { INTERACT = true, Breakables = true, Lootbags = true, Orbs = true, NightSled = true }

            local mAudioCol, mFluidF, mMeshTex, mMeshPerf, mMeshDbl, mMeshFluid, mModelLod, mSaProps = 0, 0, 0, 0, 0, 0, 0, 0
            local function probeFastMode(inst, prop, val)
                if pcall(_writePropDirect, inst, prop, val) then return 1 end
                if hasSetHidden and pcall(sethiddenproperty, inst, prop, val) then return 2 end
                return -1
            end

            local function isLocalAnim(inst)
                local ch = lp.Character
                if ch and inst:IsDescendantOf(ch) then return true end
                local m = inst:FindFirstAncestorOfClass("Model")
                return m ~= nil and m.Name == lp.Name
            end

            Ops.silenceAnimator = function(anim)
                if not anim or anim.ClassName ~= "Animator" or isLocalAnim(anim) then return end
                pcall(_writePropDirect, anim, "PreferLodEnabled", true)
                local okT, trks = pcall(anim.GetPlayingAnimationTracks, anim)
                if okT and trks then
                    for i = 1, #trks do pcall(_stopTrackZero, trks[i]) end
                end
                if not S.animConns[anim] then
                    local okC, c = pcall(anim.AnimationPlayed.Connect, anim.AnimationPlayed, function(trk)
                        if runAlive then pcall(_stopTrackZero, trk) end
                    end)
                    if okC and c then S.animConns[anim] = c end
                end
            end

            local function isParentSafeForNoQuery(parent)
                if not parent or parent == Workspace then return true end
                local cached = S.quietAncestorCache[parent]
                if cached ~= nil then return cached end
                local cur, safe = parent, true
                while cur and cur ~= Workspace do
                    if UNSAFE_ANC[cur.Name] or cur:FindFirstChildOfClass("Humanoid") ~= nil then
                        safe = false; break
                    end
                    cur = cur.Parent
                end
                if cur ~= Workspace then safe = false end
                S.quietAncestorCache[parent] = safe
                return safe
            end

            local function stripBasePart(inst)
                inst.Material = MAT_SMOOTH
                inst.Reflectance = 0
                inst.CastShadow = false
                if mAudioCol == 1 then inst.AudioCanCollide = false
                elseif mAudioCol == 2 then pcall(sethiddenproperty, inst, "AudioCanCollide", false)
                elseif mAudioCol == 0 then mAudioCol = probeFastMode(inst, "AudioCanCollide", false) end
                if mFluidF == 1 then inst.EnableFluidForces = false
                elseif mFluidF == 2 then pcall(sethiddenproperty, inst, "EnableFluidForces", false)
                elseif mFluidF == 0 then mFluidF = probeFastMode(inst, "EnableFluidForces", false) end

                if not inst.CanCollide then
                    local cls = inst.ClassName
                    if cls ~= "Seat" and cls ~= "VehicleSeat" then
                        local p = inst.Parent
                        if p and isParentSafeForNoQuery(p)
                            and inst:FindFirstChildOfClass("TouchTransmitter") == nil
                            and inst:FindFirstChildOfClass("ClickDetector") == nil
                            and inst:FindFirstChildOfClass("ProximityPrompt") == nil then
                            inst.CanTouch = false
                            inst.CanQuery = false
                        end
                    end
                end
            end

            local function stripMeshPart(inst)
                stripBasePart(inst)
                if mMeshTex == 1 then inst.TextureID = ""
                elseif mMeshTex == 2 then pcall(sethiddenproperty, inst, "TextureID", "")
                elseif mMeshTex == 0 then mMeshTex = probeFastMode(inst, "TextureID", "") end
                if not DISABLE_3D_RENDER and inst.RenderFidelity ~= FID_PERF then
                    if mMeshPerf == 1 then inst.RenderFidelity = FID_PERF
                    elseif mMeshPerf == 2 then pcall(sethiddenproperty, inst, "RenderFidelity", FID_PERF)
                    elseif mMeshPerf == 0 then mMeshPerf = probeFastMode(inst, "RenderFidelity", FID_PERF) end
                end
                if inst.DoubleSided then
                    if mMeshDbl == 1 then inst.DoubleSided = false
                    elseif mMeshDbl == 2 then pcall(sethiddenproperty, inst, "DoubleSided", false)
                    elseif mMeshDbl == 0 then mMeshDbl = probeFastMode(inst, "DoubleSided", false) end
                end
                if mMeshFluid == 1 then inst.FluidFidelity = FLUID_COL
                elseif mMeshFluid == 2 then pcall(sethiddenproperty, inst, "FluidFidelity", FLUID_COL)
                elseif mMeshFluid == 0 then mMeshFluid = probeFastMode(inst, "FluidFidelity", FLUID_COL) end
            end

            local function stripSurfaceAppearance(inst)
                if mSaProps == 1 then
                    inst.ColorMap = ""; inst.MetalnessMap = ""; inst.NormalMap = ""; inst.RoughnessMap = ""
                elseif mSaProps == 2 then
                    pcall(sethiddenproperty, inst, "ColorMap", "")
                    pcall(sethiddenproperty, inst, "MetalnessMap", "")
                    pcall(sethiddenproperty, inst, "NormalMap", "")
                    pcall(sethiddenproperty, inst, "RoughnessMap", "")
                elseif mSaProps == 0 then
                    mSaProps = probeFastMode(inst, "ColorMap", "")
                    if mSaProps == 1 then
                        inst.MetalnessMap = ""; inst.NormalMap = ""; inst.RoughnessMap = ""
                    elseif mSaProps == 2 then
                        pcall(sethiddenproperty, inst, "MetalnessMap", "")
                        pcall(sethiddenproperty, inst, "NormalMap", "")
                        pcall(sethiddenproperty, inst, "RoughnessMap", "")
                    end
                end
            end
            local function stripSound(s) s.Volume = 0; if s.Looped then s.Looped = false; s:Stop(); s.SoundId = "" end end
            local function stripAudioPlayer(s) s.Volume = 0; if s.Looping then s.Looping = false; s:Stop(); s.Asset = "" end end
            local function stripSoundGroup(s) s.Volume = 0 end
            local function stripAudioInput(s) s.Muted = true end
            local function stripAudioDsp(s) s.Bypass = true end
            local function stripAudioSpatial(s) setHiddenOnly(s, "AcousticSimulationEnabled", false) end
            local function stripParticle(i) i.Enabled = false; i.Rate = 0; i.Lifetime = ZERO_LIFE; i.Size = ZERO_SIZE; i.Transparency = ONE_TR; i.Texture = ""; i:Clear() end
            local function stripBeam(i) i.Enabled = false; i.Texture = ""; i.Segments = 1; i.Transparency = ONE_TR; i.Width0 = 0; i.Width1 = 0 end
            local function stripTrail(i) i.Enabled = false; i.Texture = ""; i.Lifetime = 0; i.MinLength = 9999; i.Transparency = ONE_TR end
            local function stripFire(i) i.Enabled = false; i.Size = 0; i.Heat = 0 end
            local function stripSmoke(i) i.Enabled = false; i.Opacity = 0; i.Size = 0; i.RiseVelocity = 0 end
            local function stripLight(i) i.Enabled = false; i.Brightness = 0 end
            local function stripHighlight(i) i.Enabled = false; i.FillTransparency = 1; i.OutlineTransparency = 1 end
            local function stripBillboard(i) i.Enabled = false; i.MaxDistance = 1 end
            local function stripSurfaceGui(i) i.Enabled = false; i.PixelsPerStud = 1; i.LightInfluence = 0 end
            local function stripDecal(i) i.Transparency = 1; i.Texture = "" end
            local function stripExplosion(i) i.BlastPressure = 1; i.BlastRadius = 1; i.Visible = false end
            local function stripSpecialMesh(i) i.TextureId = "" end
            local function stripVideo(i) i.Visible = false; i.Playing = false; i.Volume = 0 end
            local function stripImage(i) i.Image = "" end
            local function stripBtnImage(i) i.Image = ""; i.HoverImage = ""; i.PressedImage = "" end
            local function stripScrollImage(i) i.TopImage = ""; i.MidImage = ""; i.BottomImage = "" end
            local function stripShirt(i) i.ShirtTemplate = "" end
            local function stripPants(i) i.PantsTemplate = "" end
            local function stripGraphic(i) i.Graphic = "" end
            local function stripCharMesh(i) i.BaseTextureId = 0; i.OverlayTextureId = 0 end
            local function stripPrompt(i) if DISABLE_3D_RENDER then i.Style = PROMPT_CUSTOM end end
            local function stripIk(i) if not isLocalAnim(i) then i.Enabled = false end end
            local function stripHum(h)
                if not h or h.ClassName ~= "Humanoid" or isLocalAnim(h) then return end
                h.DisplayDistanceType = HUM_DISP_NONE; h.HealthDisplayType = HUM_HP_OFF
            end
            local function stripModelLod(i)
                if DISABLE_3D_RENDER and i.LevelOfDetail ~= LOD_DIS then
                    if mModelLod == 1 then i.LevelOfDetail = LOD_DIS
                    elseif mModelLod == 2 then pcall(sethiddenproperty, i, "LevelOfDetail", LOD_DIS)
                    elseif mModelLod == 0 then mModelLod = probeFastMode(i, "LevelOfDetail", LOD_DIS) end
                end
            end

            Ops.stripHumanoid = stripHum
            Ops.stripMaterialVariant = function(mv) if mv and mv.ClassName == "MaterialVariant" then stripSurfaceAppearance(mv) end end
            Ops.stripLightingChild = function(c)
                if not c then return end
                local cls = c.ClassName
                if c:IsA("PostEffect") then pcall(_disableEnabled, c)
                elseif cls == "Atmosphere" then pcall(function() c.Density = 0; c.Offset = 0; c.Glare = 0; c.Haze = 0 end)
                elseif cls == "Clouds" then pcall(function() c.Enabled = false; c.Cover = 0 end)
                elseif cls == "Sky" then
                    pcall(function()
                        c.SkyboxBk = ""; c.SkyboxDn = ""; c.SkyboxFt = ""
                        c.SkyboxLf = ""; c.SkyboxRt = ""; c.SkyboxUp = ""
                        c.SunTextureId = ""; c.MoonTextureId = ""; c.StarCount = 0; c.CelestialBodiesShown = false
                    end)
                end
            end
            Ops.stripSoundObject = function(s)
                local cls = s.ClassName
                if cls == "Sound" then pcall(stripSound, s)
                elseif cls == "SoundGroup" or cls == "AudioFader" then pcall(stripSoundGroup, s)
                elseif cls == "AudioPlayer" then pcall(stripAudioPlayer, s)
                elseif cls == "AudioDeviceInput" then pcall(stripAudioInput, s)
                elseif s:IsA("SoundEffect") then pcall(_disableEnabled, s)
                elseif cls:sub(1, 5) == "Audio" then pcall(stripAudioDsp, s) end
            end
            Ops.clearTerrainVoxels = function()
                local ter = Workspace:FindFirstChildOfClass("Terrain")
                if not ter then return end
                pcall(ter.Clear, ter)
                pcall(function() ter.WaterWaveSize = 0; ter.WaterWaveSpeed = 0; ter.WaterReflectance = 0; ter.WaterTransparency = 1 end)
                setHiddenOnly(ter, "Decoration", false)
                for _, tc in ipairs(ter:GetChildren()) do
                    if tc.ClassName == "Clouds" then Ops.stripLightingChild(tc) end
                end
            end
            Ops.stripLightingAndTerrain = function()
                pcall(function()
                    local lib = ReplicatedStorage:FindFirstChild("Library")
                    local vi = lib and (lib:FindFirstChild("Variables") or (lib:FindFirstChild("Client") and lib.Client:FindFirstChild("Variables")))
                    if vi and vi.ClassName == "ModuleScript" then
                        local okV, vars = safeRequire(vi, 2.5)
                        if okV and type(vars) == "table" then
                            if S.origPotatoMode == nil then S.origPotatoMode = vars.PotatoMode end
                            S.varsTableRef = vars
                            vars.PotatoMode = true
                        end
                    end
                end)
                pcall(function()
                    Lighting.GlobalShadows = false; Lighting.FogEnd = 9e9
                    Lighting.Brightness = DISABLE_3D_RENDER and 0 or 1
                    Lighting.ShadowSoftness = 0; Lighting.EnvironmentDiffuseScale = 0; Lighting.EnvironmentSpecularScale = 0
                    for _, c in ipairs(Lighting:GetChildren()) do Ops.stripLightingChild(c) end
                end)
                if Services.MaterialService then
                    local ms = Services.MaterialService
                    setHiddenOnly(ms, "Use2022Materials", false)
                    local okD, desc = pcall(ms.GetDescendants, ms)
                    if okD and desc then
                        for i = 1, #desc do
                            if (i % 128) == 0 then task.wait() end
                            if desc[i].ClassName == "MaterialVariant" then stripSurfaceAppearance(desc[i]) end
                        end
                    end
                end
                Ops.clearTerrainVoxels()
                pcall(function()
                    SoundService.AmbientReverb = Enum.ReverbType.NoReverb
                    SoundService.RespectFilteringEnabled = true
                    SoundService.DopplerScale = 0; SoundService.RolloffScale = 0
                end)
                setHiddenOnly(SoundService, "VolumetricAudio", Enum.VolumetricAudio.Disabled)
                setHiddenOnly(SoundService, "AcousticSimulationEnabled", false)
                setHiddenOnly(SoundService, "DefaultListenerLocation", Enum.ListenerLocation.None)
                local okSD, sDesc = pcall(SoundService.GetDescendants, SoundService)
                if okSD and sDesc then
                    for i = 1, #sDesc do Ops.stripSoundObject(sDesc[i]) end
                end
            end

            local STRIP_HANDLERS = {
                MeshPart = stripMeshPart, Part = stripBasePart, WedgePart = stripBasePart,
                CornerWedgePart = stripBasePart, TrussPart = stripBasePart, UnionOperation = stripBasePart,
                SpawnLocation = stripBasePart, Seat = stripBasePart, VehicleSeat = stripBasePart,
                SurfaceAppearance = stripSurfaceAppearance, WrapLayer = _disableEnabled,
                BillboardGui = stripBillboard, SurfaceGui = stripSurfaceGui,
                ProximityPrompt = stripPrompt, IKControl = stripIk,
                AudioReverb = stripAudioDsp, AudioEcho = stripAudioDsp, AudioChorus = stripAudioDsp,
                AudioEqualizer = stripAudioDsp, AudioDistortion = stripAudioDsp, AudioFlanger = stripAudioDsp,
                AudioPitchShifter = stripAudioDsp, AudioCompressor = stripAudioDsp, AudioLimiter = stripAudioDsp,
                AudioFilter = stripAudioDsp, AudioEmitter = stripAudioSpatial, AudioListener = stripAudioSpatial,
                Decal = stripDecal, Texture = stripDecal,
                ParticleEmitter = stripParticle, Trail = stripTrail, Beam = stripBeam,
                Fire = stripFire, Smoke = stripSmoke, Sparkles = _disableEnabled,
                PointLight = stripLight, SpotLight = stripLight, SurfaceLight = stripLight,
                Explosion = stripExplosion, Highlight = stripHighlight,
                ForceField = _hideVisible, SelectionBox = _hideVisible, SelectionSphere = _hideVisible,
                BoxHandleAdornment = _hideVisible, SphereHandleAdornment = _hideVisible,
                CylinderHandleAdornment = _hideVisible, ConeHandleAdornment = _hideVisible,
                LineHandleAdornment = _hideVisible, ImageHandleAdornment = _hideVisible,
                WireframeHandleAdornment = _hideVisible, Path2D = _hideVisible,
                SpecialMesh = stripSpecialMesh, Sound = stripSound, AudioPlayer = stripAudioPlayer,
                AudioFader = stripSoundGroup, AudioDeviceInput = stripAudioInput,
                Shirt = stripShirt, Pants = stripPants, ShirtGraphic = stripGraphic, CharacterMesh = stripCharMesh,
                ViewportFrame = _hideVisible, VideoFrame = stripVideo,
                ImageLabel = stripImage, ImageButton = stripBtnImage, ScrollingFrame = stripScrollImage,
                UIGradient = _disableEnabled, UIStroke = _disableEnabled,
                Animator = Ops.silenceAnimator, Humanoid = stripHum, Model = stripModelLod,
            }

            STRIP_FAST_CLASSES = {
                ParticleEmitter = true, Trail = true, Beam = true, Fire = true, Smoke = true, Sparkles = true,
                Decal = true, Texture = true, Sound = true, AudioPlayer = true, AudioFader = true, AudioDeviceInput = true,
                BillboardGui = true, SurfaceGui = true, PointLight = true, SpotLight = true, SurfaceLight = true,
                Explosion = true, Highlight = true, ForceField = true, SelectionBox = true, SelectionSphere = true,
                BoxHandleAdornment = true, SphereHandleAdornment = true, CylinderHandleAdornment = true,
                ConeHandleAdornment = true, LineHandleAdornment = true, ImageHandleAdornment = true,
                WireframeHandleAdornment = true, Path2D = true, SpecialMesh = true, MeshPart = true, Part = true,
                WedgePart = true, CornerWedgePart = true, TrussPart = true, UnionOperation = true,
                Shirt = true, Pants = true, ShirtGraphic = true, CharacterMesh = true, ViewportFrame = true,
                VideoFrame = true, Animator = true, Humanoid = true, IKControl = true, ProximityPrompt = true,
                SurfaceAppearance = true, WrapLayer = true, WrapTarget = true,
                AudioReverb = true, AudioEcho = true, AudioChorus = true, AudioEqualizer = true,
                AudioDistortion = true, AudioFlanger = true, AudioPitchShifter = true,
                AudioCompressor = true, AudioLimiter = true, AudioFilter = true,
                AudioEmitter = true, AudioListener = true,
            }
            STRIP_INITIAL_CLASSES = {
                SpawnLocation = true, Seat = true, VehicleSeat = true, Model = true,
                ImageLabel = true, ImageButton = true, UIGradient = true, UIStroke = true,
            }
            for k, v in pairs(STRIP_FAST_CLASSES) do STRIP_INITIAL_CLASSES[k] = v end

            STRIP_REP_CLASSES = {
                Sound = true, AudioPlayer = true, AudioFader = true, AudioDeviceInput = true,
                ParticleEmitter = true, Trail = true, Beam = true, Fire = true, Smoke = true, Sparkles = true,
                PointLight = true, SpotLight = true, SurfaceLight = true, Highlight = true, Explosion = true,
                ForceField = true, SelectionBox = true, SelectionSphere = true,
                Decal = true, Texture = true, SurfaceAppearance = true, VideoFrame = true,
                MeshPart = true, SpecialMesh = true, Model = true,
                BillboardGui = true, SurfaceGui = true, ViewportFrame = true,
                UIGradient = true, UIStroke = true, Shirt = true, Pants = true, ShirtGraphic = true, CharacterMesh = true,
            }
            UI_SKIP_ANCESTOR = { ImageLabel = true, ImageButton = true, UIGradient = true, UIStroke = true }

            local function stripInstanceUnsafe(inst)
                local iName = inst.Name
                if iName:find("SafeFloor", 1, true) then return end
                if iName == "Highlight" and inst.Parent and inst.Parent.Name == "RenderedEggs" then return end
                local h = STRIP_HANDLERS[inst.ClassName]
                if h then h(inst); Runtime.stripped += 1
                elseif inst:IsA("SoundEffect") then inst.Enabled = false; Runtime.stripped += 1
                elseif inst:IsA("BasePart") then stripBasePart(inst); Runtime.stripped += 1 end
            end

            Ops.stripInstance = function(inst) if inst then pcall(stripInstanceUnsafe, inst) end end

            local GUI_HANDLERS_AFK = {
                ViewportFrame = _hideVisible, VideoFrame = stripVideo, Path2D = _hideVisible,
                BillboardGui = _disableEnabled, SurfaceGui = _disableEnabled,
                ImageLabel = stripImage, ImageButton = stripBtnImage, ScrollingFrame = stripScrollImage,
                UIGradient = _disableEnabled, UIStroke = _disableEnabled,
                Sound = stripSound, AudioPlayer = stripAudioPlayer, AudioFader = stripSoundGroup,
            }
            local GUI_HANDLERS_PLAY = {
                ViewportFrame = _hideVisible, VideoFrame = stripVideo, Path2D = _hideVisible,
                BillboardGui = _disableEnabled, SurfaceGui = _disableEnabled,
                UIGradient = _disableEnabled, UIStroke = _disableEnabled,
                Sound = stripSound, AudioPlayer = stripAudioPlayer, AudioFader = stripSoundGroup,
            }
            local GUI_3D_CLASSES = {
                MeshPart = true, SpecialMesh = true, Part = true, Decal = true, Texture = true,
                SurfaceAppearance = true, ParticleEmitter = true, Trail = true, Beam = true,
                PointLight = true, SpotLight = true, SurfaceLight = true, Highlight = true,
            }
            local OFF_SHOP_TEXT = {
                ExclusiveShop = true, EventPass = true, FeastPass = true,
                PaidPowerup = true, ExclusiveRaffle = true, WagerWindow = true,
            }

            Ops.stripGuiSubtreeVisuals = function(root, keepUi)
                local hideCanvas = DISABLE_3D_RENDER and not keepUi
                local clearText = hideCanvas and root.ClassName == "ScreenGui" and (not root.Enabled) and OFF_SHOP_TEXT[root.Name] == true
                local handlers = (DISABLE_3D_RENDER or not keepUi) and GUI_HANDLERS_AFK or GUI_HANDLERS_PLAY
                local okD, desc = pcall(root.GetDescendants, root)
                if not okD or not desc then return end
                local t0 = os.clock()
                for gi = 1, #desc do
                    if not runAlive then break end
                    local inst = desc[gi]
                    local cls = inst.ClassName
                    local fn = handlers[cls]
                    if fn then pcall(fn, inst)
                    elseif (not keepUi) and GUI_3D_CLASSES[cls] then
                        local h3d = STRIP_HANDLERS[cls]
                        if h3d then pcall(h3d, inst) end
                    elseif hideCanvas and cls == "CanvasGroup" then pcall(_hideVisible, inst)
                    elseif clearText and cls == "TextLabel" then pcall(_writePropDirect, inst, "Text", "") end
                    if (gi % 64) == 0 and (os.clock() - t0) >= 0.0012 then task.wait(); t0 = os.clock() end
                end
            end

            local function attachGuiMuteGuard(sg)
                if not sg or S.guiEnforceConns[sg] then return end
                local okC, conn = pcall(function()
                    return sg:GetPropertyChangedSignal("Enabled"):Connect(function()
                        if runAlive and DISABLE_3D_RENDER and sg.Parent and sg.Enabled and K.tempAllowGui ~= sg then
                            if pcall(_disableEnabled, sg) and Ops.isDataReadGameGui and Ops.isDataReadGameGui(sg) then
                                S.disabledGuis[sg] = true
                            end
                        end
                    end)
                end)
                if okC and conn then
                    S.guiEnforceConns[sg] = conn
                end
            end

            Ops.handlePlayerGuiScreenGui = function(sg, topOnly, deferStrip, forceResweep)
                if not sg or sg.ClassName ~= "ScreenGui" then return end
                if Ops.isExternalHubGui and Ops.isExternalHubGui(sg) then return end
                -- NightSledStart & Message: giữ nguyên trạng thái Enabled để readStartGui() hoạt động chuẩn,
                -- toàn bộ hình ảnh đã được XuanTamHub_BlackScreen (CoreGui) che đen xì 100%.
                if Ops.isLogicEnabledGui and Ops.isLogicEnabledGui(sg) then return end

                local isDataGame = (Ops.isDataReadGameGui and Ops.isDataReadGameGui(sg)) == true
                local shouldMute = DISABLE_3D_RENDER or (not Ops.isProtectedGui(sg))
                if shouldMute then
                    if sg.Enabled and K.tempAllowGui ~= sg then
                        if pcall(_disableEnabled, sg) then S.disabledGuis[sg] = true end
                    end
                    if DISABLE_3D_RENDER then
                        attachGuiMuteGuard(sg)
                    end
                end
                if not topOnly and (forceResweep or not S.strippedGuiRoots[sg]) and shouldMute then
                    S.strippedGuiRoots[sg] = true
                    local keepDataNodes = isDataGame
                    if deferStrip then
                        task.defer(function()
                            if runAlive and sg.Parent then
                                pcall(Ops.stripGuiSubtreeVisuals, sg, keepDataNodes)
                            end
                        end)
                    else
                        pcall(Ops.stripGuiSubtreeVisuals, sg, keepDataNodes)
                    end
                end
            end

            Ops.mutePlayerGuiViewports = function(topOnly, forceResweep)
                local pg = lp:FindFirstChildOfClass("PlayerGui")
                if pg then
                    for _, sg in ipairs(pg:GetChildren()) do
                        local cls = sg.ClassName
                        if cls == "ScreenGui" then
                            Ops.handlePlayerGuiScreenGui(sg, topOnly, false, forceResweep)
                        elseif cls == "BillboardGui" or cls == "SurfaceGui" then
                            pcall(_disableEnabled, sg)
                        elseif cls == "Folder" and not Ops.isProtectedGui(sg) then
                            if not topOnly and (forceResweep or not S.strippedGuiRoots[sg]) then
                                S.strippedGuiRoots[sg] = true
                                pcall(Ops.stripGuiSubtreeVisuals, sg, false)
                            end
                        end
                    end
                end
                if not topOnly and not S.starterGuiStripped then
                    S.starterGuiStripped = true
                    if DISABLE_3D_RENDER then pcall(Ops.stripGuiSubtreeVisuals, Services.StarterGui, true) end
                end
                if not topOnly and not S.repFirstStripped and Services.ReplicatedFirst then
                    S.repFirstStripped = true
                    if DISABLE_3D_RENDER then pcall(Ops.stripGuiSubtreeVisuals, Services.ReplicatedFirst, true) end
                end
            end
        end

        -- [BLOCK D] 1-Pass Entity Simplifier, Scenery, Debris, Players, Plots, NPC, Chunked Sweep
        do
            local ENTITY_DESTROY = {
                SpecialMesh = true, Decal = true, Texture = true,
                ParticleEmitter = true, Trail = true, Beam = true, Fire = true, Smoke = true, Sparkles = true,
                BillboardGui = true, SurfaceGui = true, PointLight = true, SpotLight = true, SurfaceLight = true,
                Highlight = true, SurfaceAppearance = true, Sound = true, AudioPlayer = true,
                Animator = true, AnimationController = true, Motor6D = true, Weld = true,
            }
            local ENTITY_INTERACT = { ClickDetector = true, TouchTransmitter = true, ProximityPrompt = true }
            local protScratch = {}

            local function safeDestroy(inst)
                if pcall(_destroyInst, inst) then Runtime.destroyed += 1; return true end
                return false
            end

            local function setMinimalPart(p, hideTr, noTouch, allowQuery)
                if hideTr then p.Transparency = 1 end
                p.CastShadow = false; p.Material = MAT_SMOOTH; p.Reflectance = 0; p.CanCollide = false
                if noTouch then p.CanTouch = false; p.CanQuery = allowQuery end
            end

            Ops.simplifyEntityModel = function(model, isPickup)
                if not model or not model.Parent or S.simplifiedEntities[model] then return end
                S.simplifiedEntities[model] = true
                Runtime.simplified += 1

                local clsM = model.ClassName
                if clsM ~= "Model" and model:IsA("BasePart") then
                    pcall(setMinimalPart, model, DISABLE_3D_RENDER, not isPickup, false)
                    local ch = model:GetChildren()
                    for i = 1, #ch do if ENTITY_DESTROY[ch[i].ClassName] then safeDestroy(ch[i]) end end
                    return
                end

                local keepPart = (clsM == "Model") and (model.PrimaryPart or model:FindFirstChild("HumanoidRootPart") or model:FindFirstChildWhichIsA("BasePart")) or nil
                local pFolder = model.Parent
                local isBreakable = (pFolder and pFolder.Name == "Breakables") == true
                if keepPart and keepPart:IsA("BasePart") then
                    pcall(setMinimalPart, keepPart, DISABLE_3D_RENDER, not isPickup, isBreakable)
                end

                local okD, desc = pcall(model.GetDescendants, model)
                if not okD or not desc or #desc == 0 then return end

                local hasProt = false
                for i = 1, #desc do
                    local d = desc[i]
                    if ENTITY_INTERACT[d.ClassName] then
                        local anc = d.Parent
                        while anc and anc ~= model do protScratch[anc] = true; hasProt = true; anc = anc.Parent end
                    end
                end
                for i = 1, #desc do
                    local d = desc[i]
                    if d ~= keepPart and d.Parent then
                        local cls = d.ClassName
                        if not ENTITY_INTERACT[cls] then
                            if ENTITY_DESTROY[cls] then safeDestroy(d)
                            elseif d:IsA("BasePart") then
                                if hasProt and protScratch[d] then pcall(setMinimalPart, d, DISABLE_3D_RENDER, false, true)
                                else safeDestroy(d) end
                            end
                        end
                    end
                end
                if hasProt then table.clear(protScratch) end
            end

            local DEBRIS_PRESERVE = {
                PERSISTENT = true, TravelingMerchant = true, Currency = true, GREYBOX_WIP = true,
                Ragdolls = true, ASSETS = true, TurkeyTag = true, MysteryStoreSwap = true,
                Medium = true, Small = true, Large = true, Arrow = true, ArrowPointer = true, ArrowPointer3D = true,
            }
            local WORLD_CLUTTER = {
                ["PSX Portal"] = true, ["Border"] = true, ["PSX Hall"] = true,
                ["FlyBorder"] = true, ["GREYBOX_WIP"] = true, ["Tiles"] = true, ["__INSTANCE_SCENERY"] = true,
            }
            local WORLD_CLUTTER_DECOR = {
                ["PSX Portal"] = true, ["PSX Hall"] = true, ["GREYBOX_WIP"] = true, ["__INSTANCE_SCENERY"] = true,
            }
            local CLUTTER_DESTROY = {
                Decal = true, Texture = true, ParticleEmitter = true, Trail = true, Beam = true,
                Fire = true, Smoke = true, Sparkles = true, PointLight = true, SpotLight = true,
                SurfaceLight = true, SurfaceAppearance = true, Sound = true, Highlight = true,
                BillboardGui = true, SurfaceGui = true,
            }

            local function ghostPart(p) p.Transparency = 1; p.CastShadow = false; p.CanCollide = false; p.CanTouch = false; p.CanQuery = false end
            local function ghostPartMassless(p) p.Transparency = 1; p.CastShadow = false; p.CanCollide = false; p.CanTouch = false; p.CanQuery = false; p.Massless = true end
            local function hidePartVisual(p) p.Transparency = 1; p.CastShadow = false end

            local function hidePooledDebris(inst)
                Ops.stripInstance(inst)
                if inst:IsA("BasePart") then pcall(ghostPart, inst) end
                for _, d in ipairs(inst:GetDescendants()) do
                    Ops.stripInstance(d)
                    if d:IsA("BasePart") then pcall(ghostPart, d) end
                end
            end

            local function hideWorldClutter(wc)
                if S.clutterHidden[wc] then return end
                S.clutterHidden[wc] = true
                local isDecor = WORLD_CLUTTER_DECOR[wc.Name] == true
                local n, t0 = 0, os.clock()
                local function proc(d, allowDel)
                    if allowDel and CLUTTER_DESTROY[d.ClassName] then safeDestroy(d)
                    else
                        Ops.stripInstance(d)
                        if d:IsA("BasePart") then
                            if isDecor then pcall(ghostPart, d)
                            elseif DISABLE_3D_RENDER then pcall(hidePartVisual, d) end
                        end
                    end
                    n += 1
                    if (n % 64) == 0 and (os.clock() - t0) >= 0.0012 then task.wait(); t0 = os.clock() end
                end
                proc(wc, false)
                for _, d in ipairs(wc:GetDescendants()) do if d and d.Parent then proc(d, isDecor) end end
            end

            Ops.cleanTopDebrisFolder = function(folder)
                if not folder then return end
                for _, c in ipairs(folder:GetChildren()) do
                    local cn = c.Name
                    if cn == "Medium" or cn == "Small" or cn == "Large" or cn:find("Arrow", 1, true) ~= nil then
                        hidePooledDebris(c)
                    else
                        local keep = (c.ClassName == "Folder") or DEBRIS_PRESERVE[cn]
                            or cn:sub(-3) == "Tag" or cn:sub(1, 1) == "_" or cn:find("SafeFloor", 1, true) ~= nil
                        if not keep then safeDestroy(c) end
                    end
                end
            end

            Ops.purgePureScenery = function()
                if not DISABLE_3D_RENDER then return end
                local things = getThingsFolder()
                if not things then return end
                local t0, steps = os.clock(), 0
                local function maybeYield()
                    steps += 1
                    if (steps % 48) == 0 and ((os.clock() - t0) >= 0.0012 or (steps % 160) == 0) then task.wait(); t0 = os.clock() end
                end
                local function isKeep(d)
                    if d:IsA("BasePart") and d.CanCollide then return true end
                    local cls = d.ClassName
                    return cls == "ClickDetector" or cls == "ProximityPrompt" or cls == "TouchTransmitter"
                        or cls == "RemoteEvent" or cls == "RemoteFunction" or cls == "Humanoid"
                        or cls == "Seat" or cls == "VehicleSeat" or d:IsA("BaseScript")
                end
                local function hasImportant(node)
                    if not node or isKeep(node) then return true end
                    if #node:GetChildren() == 0 then return false end
                    local okD, desc = pcall(node.GetDescendants, node)
                    if not okD or not desc then return true end
                    for i = 1, #desc do if isKeep(desc[i]) then return true end end
                    return false
                end
                local function stripND(node)
                    Ops.stripInstance(node)
                    if node:IsA("BasePart") then pcall(hidePartVisual, node) end
                    for _, d in ipairs(node:GetDescendants()) do
                        if not runAlive then break end
                        Ops.stripInstance(d)
                        if d:IsA("BasePart") then pcall(hidePartVisual, d) end
                        maybeYield()
                    end
                end
                local function cullLod(lod)
                    for _, lc in ipairs(lod:GetChildren()) do
                        if not runAlive then break end
                        if not hasImportant(lc) then safeDestroy(lc)
                        elseif lc.ClassName == "Model" or lc.ClassName == "Folder" then
                            for _, sub in ipairs(lc:GetChildren()) do
                                if not runAlive then break end
                                if not hasImportant(sub) then safeDestroy(sub) else stripND(sub) end
                                maybeYield()
                            end
                        else stripND(lc) end
                        maybeYield()
                    end
                end

                local hasMap = false
                for _, ch in ipairs(Workspace:GetChildren()) do
                    if not runAlive then break end
                    if ch.Name == "Map" or ch.Name:match("^Map%d+$") then
                        for _, zone in ipairs(ch:GetChildren()) do
                            if not runAlive then break end
                            if zone:FindFirstChild("INTERACT") ~= nil then hasMap = true end
                            local lod = zone:FindFirstChild("PARTS_LOD")
                            if lod and not S.sceneryCleaned[lod] then S.sceneryCleaned[lod] = true; cullLod(lod) end
                        end
                    end
                end
                if hasMap then
                    local ph = things:FindFirstChild("PetsHidden")
                    if ph and not S.sceneryCleaned[ph] then S.sceneryCleaned[ph] = true; stripND(ph) end
                    for _, ch in ipairs(Workspace:GetChildren()) do
                        if not runAlive then break end
                        if ch.Name:sub(1, 16) == "ALWAYS_RENDERING" and not S.sceneryCleaned[ch] then
                            S.sceneryCleaned[ch] = true
                            for _, ac in ipairs(ch:GetChildren()) do
                                if not runAlive then break end
                                local an = ac.Name
                                local keepAr = (an == "Ground" or an == "SAFETY" or an == "CENTER"
                                    or an:find("Spawn", 1, true) ~= nil or an:find("Floor", 1, true) ~= nil or an:find("Border", 1, true) ~= nil)
                                if not keepAr then
                                    if not hasImportant(ac) then safeDestroy(ac) else stripND(ac) end
                                end
                                maybeYield()
                            end
                        end
                    end
                end
            end

            local ENTITY_FOLDERS = { "Pets", "Breakables", "Orbs", "Lootbags", "Ornaments", "Ski Chairs" }
            Ops.purgeGameDebris = function()
                Ops.purgePureScenery()
                for _, plr in ipairs(Players:GetPlayers()) do
                    local ch = plr and plr.Character
                    local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        for _, s in ipairs(hrp:GetChildren()) do
                            if s.ClassName == "Sound" and s.Name == "Sound" and s.SoundId == "" and s.Volume == 0 and not s.IsPlaying then
                                safeDestroy(s)
                            end
                        end
                    end
                end
                local things = getThingsFolder()
                local ic = things and things:FindFirstChild("__INSTANCE_CONTAINER")
                local act = ic and ic:FindFirstChild("Active")
                local inEvt = (act and #act:GetChildren() > 0) == true
                for _, wc in ipairs(Workspace:GetChildren()) do
                    if WORLD_CLUTTER_DECOR[wc.Name] or (inEvt and WORLD_CLUTTER[wc.Name]) then hideWorldClutter(wc) end
                end
                if things then
                    local tSub, cnt = os.clock(), 0
                    for _, sName in ipairs(ENTITY_FOLDERS) do
                        local sub = things:FindFirstChild(sName)
                        if sub then
                            local isPick = (sName == "Orbs" or sName == "Lootbags")
                            for _, item in ipairs(sub:GetChildren()) do
                                if not runAlive then break end
                                if not S.simplifiedEntities[item] then
                                    Ops.simplifyEntityModel(item, isPick)
                                    cnt += 1
                                    if (cnt % 24) == 0 and ((os.clock() - tSub) >= 0.0012 or (cnt % 72) == 0) then task.wait(); tSub = os.clock() end
                                end
                            end
                        end
                    end
                end
                for _, dName in ipairs({ "__DEBRIS", "Debris" }) do
                    local df = Workspace:FindFirstChild(dName)
                    if df then Ops.cleanTopDebrisFolder(df) end
                end
            end

            local DISABLED_STATES = {
                Enum.HumanoidStateType.Ragdoll, Enum.HumanoidStateType.FallingDown,
                Enum.HumanoidStateType.GettingUp, Enum.HumanoidStateType.PlatformStanding,
            }
            local OTHER_DESTROY = {
                Accessory = true, Hat = true, Shirt = true, Pants = true, ShirtGraphic = true,
                CharacterMesh = true, SurfaceAppearance = true, WrapLayer = true, WrapTarget = true,
                FaceControls = true, IKControl = true,
            }
            local OTHER_DISABLE = {
                AnimationConstraint = true, BallSocketConstraint = true, NoCollisionConstraint = true,
                AlignPosition = true, AlignOrientation = true, RopeConstraint = true, SpringConstraint = true,
            }

            Ops.freezeCharacterAnimations = function(char, isOther)
                if not char then return end
                local animS = char:FindFirstChild("Animate")
                if animS and animS.ClassName == "LocalScript" then pcall(_disableScript, animS) end
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then
                    if isOther then
                        pcall(_writePropDirect, hum, "EvaluateStateMachine", false)
                        pcall(Ops.stripHumanoid, hum)
                    else
                        pcall(hum.SetStateEnabled, hum, Enum.HumanoidStateType.Climbing, true)
                        pcall(hum.SetStateEnabled, hum, Enum.HumanoidStateType.Swimming, true)
                    end
                    for i = 1, #DISABLED_STATES do
                        local st = DISABLED_STATES[i]
                        if isOther or st ~= Enum.HumanoidStateType.PlatformStanding then pcall(hum.SetStateEnabled, hum, st, false) end
                    end
                    local anim = hum:FindFirstChildOfClass("Animator")
                    if anim then
                        if isOther then Ops.silenceAnimator(anim)
                        else
                            local okT, trks = pcall(anim.GetPlayingAnimationTracks, anim)
                            if okT and trks then for i = 1, #trks do pcall(_stopTrackZero, trks[i]) end end
                        end
                    end
                end
                for _, inst in ipairs(char:GetDescendants()) do
                    local cls = inst.ClassName
                    if isOther and (OTHER_DESTROY[cls] or inst:IsA("Accessory")) then safeDestroy(inst)
                    elseif isOther and OTHER_DISABLE[cls] then pcall(_disableEnabled, inst)
                    else
                        Ops.stripInstance(inst)
                        if isOther and inst:IsA("BasePart") then pcall(ghostPartMassless, inst) end
                    end
                end
            end

            Ops.muteOtherPlayers = function()
                for _, plr in ipairs(Players:GetPlayers()) do
                    if plr ~= lp and plr.Character then Ops.freezeCharacterAnimations(plr.Character, true) end
                end
            end

            local PLOT_SUBS = { Sections = true, Booth = true, Plinths = true, ShopSign = true, Decorations = true, DECORATIONS = true, Props = true }
            local MAP_DECOR = { DECORATIONS = true, Decorations = true, Props = true, Trees = true, Foliage = true, Clouds = true }
            local MAP_SKIP = { INTERACT = true, PERSISTENT = true, SPAWNS = true }
            local clientPlotRef, clientPlotMod = nil, nil

            Ops.resolveLocalPlotModel = function()
                if not isPs99GameFast() then return nil end
                if not clientPlotRef or not clientPlotRef.Parent then
                    clientPlotRef = nil
                    clientPlotMod = nil
                    local lib = ReplicatedStorage:FindFirstChild("Library")
                    local cli = lib and lib:FindFirstChild("Client")
                    local pc = cli and cli:FindFirstChild("PlotCmds")
                    local cpI = (pc and pc:FindFirstChild("ClientPlot")) or (cli and cli:FindFirstChild("ClientPlot"))
                    if cpI and cpI.ClassName == "ModuleScript" then clientPlotRef = cpI end
                end
                if not clientPlotRef then return nil end
                if type(clientPlotMod) ~= "table" then
                    local okM, cp = safeRequire(clientPlotRef, 2.5)
                    if not okM or type(cp) ~= "table" then return nil end
                    clientPlotMod = cp
                end
                local cp = clientPlotMod
                if type(cp.GetLocal) == "function" then
                    for idx = 1, 2 do
                        local okP, pObj = pcall(cp.GetLocal, (idx == 1) and "MysteryStore" or nil)
                        if okP and type(pObj) == "table" and type(pObj.GetModel) == "function" then
                            local okMd, mdl = pcall(pObj.GetModel, pObj)
                            if okMd and typeof(mdl) == "Instance" and mdl.Parent then return mdl end
                        end
                    end
                end
                return nil
            end

            Ops.pruneOneOtherPlot = function(plotMdl, myPlot)
                if not plotMdl or not plotMdl.Parent or not myPlot or plotMdl == myPlot or S.prunedPlotShells[plotMdl] then return end
                S.prunedPlotShells[plotMdl] = true
                local del = 0
                for _, sub in ipairs(plotMdl:GetChildren()) do
                    if not runAlive then break end
                    if PLOT_SUBS[sub.Name] then
                        for _, item in ipairs(sub:GetChildren()) do
                            if not runAlive then break end
                            safeDestroy(item); del += 1
                            if (del % 128) == 0 then task.wait() end
                        end
                    end
                end
            end

            Ops.pruneOtherPlayerPlots = function()
                if not isPs99GameFast() then return end
                local things = getThingsFolder()
                local plots = things and things:FindFirstChild("Plots")
                if not plots then return end
                local myPlot = Ops.resolveLocalPlotModel()
                if not myPlot then return end
                for _, pm in ipairs(plots:GetChildren()) do
                    if not runAlive then break end
                    if pm ~= myPlot then Ops.pruneOneOtherPlot(pm, myPlot) end
                end
            end

            Ops.freezeOneNpc = function(npc)
                if not npc or not npc.Parent or S.frozenNpcModels[npc] then return end
                S.frozenNpcModels[npc] = true
                Ops.freezeCharacterAnimations(npc, true)
            end

            Ops.pruneNpcCustomers = function()
                local cust = Workspace:FindFirstChild("__MysteryStoreCustomers")
                if not cust then return end
                for i, npc in ipairs(cust:GetChildren()) do
                    if not runAlive then break end
                    Ops.freezeOneNpc(npc)
                    if (i % 6) == 0 then task.wait() end
                end
            end

            Ops.stripMapDecorFolders = function()
                if not isPs99GameFast() then return end
                local mapF = Workspace:FindFirstChild("Map")
                if not mapF then return end
                local del = 0
                local function walk(node, depth)
                    if not node or not node.Parent or depth > 3 or not runAlive then return end
                    if node.ClassName == "Folder" then
                        if MAP_SKIP[node.Name] then return end
                        if MAP_DECOR[node.Name] then
                            if S.prunedDecorFolders[node] then return end
                            S.prunedDecorFolders[node] = true
                            for _, item in ipairs(node:GetChildren()) do
                                safeDestroy(item); del += 1
                                if (del % 128) == 0 then task.wait() end
                            end
                            return
                        end
                    end
                    for _, ch in ipairs(node:GetChildren()) do
                        if ch.ClassName == "Folder" or ch.ClassName == "Model" then walk(ch, depth + 1) end
                    end
                end
                walk(mapF, 0)
            end

            local VIS_STEPS = { "ItemUI_TileAnimations", "ItemUI_VariantTileFX", "SpawnDoorLockShake", "ClickToMoveResizeTrail", "UpgradeFruitsSelectorMachine" }
            local CAM_STEPS = { "cameraRenderUpdate", "RbxCameraRenderStep", "CameraController", "ControlScriptRenderstep", "Freecam", "RbxCharacterSounds" }
            Ops.unbindVisualRenderSteps = function()
                for i = 1, #VIS_STEPS do pcall(RunService.UnbindFromRenderStep, RunService, VIS_STEPS[i]) end
                if DISABLE_3D_RENDER then
                    for i = 1, #CAM_STEPS do pcall(RunService.UnbindFromRenderStep, RunService, CAM_STEPS[i]) end
                    local cam = Workspace.CurrentCamera
                    if cam and cam.CameraType ~= Enum.CameraType.Scriptable then
                        if S.origCamType == nil then S.origCamType = cam.CameraType end
                        pcall(_writePropDirect, cam, "CameraType", Enum.CameraType.Scriptable)
                    end
                end
            end

            local INST_FX = {
                ParticleEmitter = true, BillboardGui = true, SurfaceGui = true,
                Trail = true, Beam = true, PointLight = true, SpotLight = true, SurfaceLight = true,
            }
            Ops.sweepStreamedInstanceFx = function()
                local things = getThingsFolder()
                local instF = things and things:FindFirstChild("Instances")
                if not instF then return end
                local okD, desc = pcall(instF.GetDescendants, instF)
                if not okD or not desc then return end
                local t0 = os.clock()
                for i = 1, #desc do
                    if not runAlive then break end
                    if INST_FX[desc[i].ClassName] then Ops.stripInstance(desc[i]) end
                    if (i % 64) == 0 and (os.clock() - t0) >= 0.0012 then task.wait(); t0 = os.clock() end
                end
            end

            local NON_CRIT_CG = {
                "ExperienceChat", "CaptureManager", "CaptureOverlay", "ScreenshotsCarousel",
                "MomentsCreationFlow", "ImmersiveBrandedAds", "RewardedVideoAdPlayer",
                "ShortcutBar", "PurchasePromptApp", "InExperienceInterventionApp",
                "SystemScrim", "SelfView", "FaceAnimatorGui", "PlayerList", "EmotesMenu",
                "_FullscreenTestGui", "_DeviceTestGui",
            }
            local RGUI_HIDE = { "ControlFrame", "AvatarContextMenu", "ScreenshotHudFrame", "VehicleHudFrame" }
            Ops.muteNonCriticalCoreGuis = function()
                if not DISABLE_3D_RENDER then return end
                for i = 1, #NON_CRIT_CG do
                    local cg = CoreGuiSvc:FindFirstChild(NON_CRIT_CG[i])
                    if cg and cg.ClassName == "ScreenGui" then
                        if cg.Enabled and pcall(_disableEnabled, cg) then S.disabledCGuis[cg] = true end
                        if not S.strippedGuiRoots[cg] then S.strippedGuiRoots[cg] = true; pcall(Ops.stripGuiSubtreeVisuals, cg, false) end
                    end
                end
                local rg = CoreGuiSvc:FindFirstChild("RobloxGui")
                if rg then
                    for i = 1, #RGUI_HIDE do
                        local fr = rg:FindFirstChild(RGUI_HIDE[i])
                        if fr and fr:IsA("GuiObject") then
                            if fr.Visible and pcall(_hideVisible, fr) then S.hiddenRGuiFrames[fr] = true end
                            if not S.strippedGuiRoots[fr] then S.strippedGuiRoots[fr] = true; pcall(Ops.stripGuiSubtreeVisuals, fr, false) end
                        end
                    end
                end
            end

            Ops.syncStreamingFocus = function()
                if not DISABLE_3D_RENDER or not Workspace.StreamingEnabled or lp.ReplicationFocus ~= nil then return end
                local ch = lp.Character
                local hrp = ch and (ch:FindFirstChild("HumanoidRootPart") or ch.PrimaryPart)
                if not hrp or not hrp:IsA("BasePart") then return end
                local cam = Workspace.CurrentCamera
                if not cam then return end
                local pos = hrp.Position
                if S.lastStreamFocusPos and (pos - S.lastStreamFocusPos).Magnitude <= 24 and (pos - cam.Focus.Position).Magnitude <= 24 then return end
                S.lastStreamFocusPos = pos
                local cf = CFrame.new(pos)
                cam.Focus = cf
                if cam.CameraType == Enum.CameraType.Scriptable then cam.CFrame = cf end
            end

            Ops.sweepSubtree = function(container, classSet)
                if not container or not container.Parent then return end
                local okD, desc = pcall(container.GetDescendants, container)
                if not okD or not desc then return end
                local t0 = os.clock()
                for i = 1, #desc do
                    if not runAlive then break end
                    if classSet[desc[i].ClassName] then Ops.stripInstance(desc[i]) end
                    if (i % 64) == 0 and ((os.clock() - t0) >= 0.0012 or (i % 160) == 0) then task.wait(); t0 = os.clock() end
                end
            end

            local SKIP_WS_TOP = { Terrain = true, Camera = true, __DEBRIS = true, Debris = true }
            local SKIP_THINGS_SUB = { Pets = true, Breakables = true, Orbs = true, Lootbags = true, Plots = true }
            Ops.sweepWorkspaceChunked = function()
                for _, top in ipairs(Workspace:GetChildren()) do
                    if not runAlive then break end
                    local tn = top.Name
                    if not SKIP_WS_TOP[tn] and top.ClassName ~= "Camera" and top.ClassName ~= "Terrain" then
                        if tn == "__THINGS" then
                            for _, sub in ipairs(top:GetChildren()) do
                                if not runAlive then break end
                                if not SKIP_THINGS_SUB[sub.Name] then pcall(Ops.sweepSubtree, sub, STRIP_INITIAL_CLASSES); task.wait() end
                            end
                        elseif Players:FindFirstChild(tn) == nil then
                            pcall(Ops.sweepSubtree, top, STRIP_INITIAL_CLASSES); task.wait()
                        end
                    end
                end
            end
        end

        -- Khởi chạy chia nhịp
        Ops.stripLightingAndTerrain()
        Ops.syncStreamingFocus()
        Ops.unbindVisualRenderSteps()
        Ops.disableVisualLocalScripts()
        Ops.pruneVisualRenderLoops(false)
        Ops.muteVisualRemoteListeners()
        Ops.muteVisualWorldFxModules()
        task.wait()
        if not runAlive then return end

        Ops.mutePlayerGuiViewports(false)
        Ops.muteNonCriticalCoreGuis()
        task.wait()
        if not runAlive then return end

        Ops.muteOtherPlayers()
        if lp.Character then Ops.freezeCharacterAnimations(lp.Character, false) end
        task.wait()
        if not runAlive then return end

        task.spawn(function()
            if not runAlive then return end
            Ops.purgeGameDebris(); task.wait()
            if not runAlive then return end
            Ops.pruneOtherPlayerPlots(); Ops.pruneNpcCustomers(); Ops.stripMapDecorFolders(); task.wait()
            if not runAlive then return end
            Ops.sweepStreamedInstanceFx()
            Ops.sweepWorkspaceChunked()
            pcall(Ops.sweepSubtree, ReplicatedStorage, STRIP_REP_CLASSES)
        end)

        -- [BLOCK E] Hàng đợi Zero-Closure 1.2ms/frame
        local bindThingsEntities
        do
            local entityQ, entityPickQ, entityQueued = {}, {}, makeWeakKeys()
            local eqHead, eqTail = 1, 0
            local stripQ, stripQueued = {}, makeWeakKeys()
            local sqHead, sqTail = 1, 0
            local draining = false
            local Q_MAX, FRAME_MAX, FRAME_BUDGET = 4096, 80, 0.0012
            local LOW_PRIO = { Part = true, WedgePart = true, CornerWedgePart = true, TrussPart = true, UnionOperation = true }
            local LOW_CAP = math.floor(Q_MAX * 0.45)
            local lastDropAt, lastDropVal, catchupSched = 0, 0, false

            local function scheduleCatchup()
                if catchupSched or (os.clock() - lastDropAt) < 45 then return end
                catchupSched = true
                task.delay(4.0, function()
                    catchupSched = false
                    if not runAlive or (Runtime.queueDropped - lastDropVal) < 200 then return end
                    lastDropAt, lastDropVal = os.clock(), Runtime.queueDropped
                    Ops.sweepSubtree(getThingsFolder() or Workspace, STRIP_FAST_CLASSES)
                end)
            end

            local function drainQueues()
                pcall(function()
                    while runAlive and (eqHead <= eqTail or sqHead <= sqTail) do
                        local tStart, work = os.clock(), 0
                        while runAlive and eqHead <= eqTail and work < 20 do
                            local mdl, isPick = entityQ[eqHead], entityPickQ[eqHead]
                            entityQ[eqHead], entityPickQ[eqHead] = nil, nil
                            eqHead += 1
                            if mdl then
                                entityQueued[mdl] = nil
                                if mdl.Parent and not S.simplifiedEntities[mdl] then pcall(Ops.simplifyEntityModel, mdl, isPick) end
                            end
                            work += 1
                            if (work % 8) == 0 and (os.clock() - tStart) >= FRAME_BUDGET then break end
                        end
                        while runAlive and sqHead <= sqTail and work < FRAME_MAX do
                            if (work % 16) == 0 and (os.clock() - tStart) >= FRAME_BUDGET then break end
                            local inst = stripQ[sqHead]
                            stripQ[sqHead] = nil
                            sqHead += 1
                            if inst then
                                stripQueued[inst] = nil
                                if inst.Parent then
                                    local skip = false
                                    if UI_SKIP_ANCESTOR[inst.ClassName] then
                                        local bb = inst:FindFirstAncestorOfClass("BillboardGui") or inst:FindFirstAncestorOfClass("SurfaceGui")
                                        if bb and bb.Enabled == false then skip = true end
                                    end
                                    if not skip then Ops.stripInstance(inst) end
                                end
                            end
                            work += 1
                        end
                        if (eqHead <= eqTail or sqHead <= sqTail) and runAlive then task.wait() end
                    end
                end)
                if not runAlive or eqHead > eqTail then table.clear(entityQ); table.clear(entityPickQ); eqHead, eqTail = 1, 0 end
                if not runAlive or sqHead > sqTail then table.clear(stripQ); sqHead, sqTail = 1, 0 end
                draining = false
                if runAlive and (eqHead <= eqTail or sqHead <= sqTail) then draining = true; task.defer(drainQueues) end
            end

            local function kickDrain() if not draining then draining = true; task.defer(drainQueues) end end

            local watchedDyn = makeWeakKeys()
            local function attachDyn(sub, isPick)
                if not sub or watchedDyn[sub] then return end
                watchedDyn[sub] = true; S.dynFolderSet[sub] = true
                S.extraConns[#S.extraConns + 1] = sub.ChildAdded:Connect(function(item)
                    if not runAlive or not item or entityQueued[item] or S.simplifiedEntities[item] then return end
                    entityQueued[item] = true; eqTail += 1; entityQ[eqTail] = item; entityPickQ[eqTail] = isPick
                    kickDrain()
                end)
            end

            bindThingsEntities = function(thingsF)
                if not thingsF then return end
                for _, sName in ipairs({ "Pets", "Breakables", "Orbs", "Lootbags" }) do
                    local sub = thingsF:FindFirstChild(sName)
                    if sub then attachDyn(sub, sName == "Orbs" or sName == "Lootbags") end
                end
                S.extraConns[#S.extraConns + 1] = thingsF.ChildAdded:Connect(function(ch)
                    if not runAlive or not ch then return end
                    local n = ch.Name
                    if n == "Pets" or n == "Breakables" or n == "Orbs" or n == "Lootbags" then attachDyn(ch, n == "Orbs" or n == "Lootbags") end
                end)
            end

            local wsConn = Workspace.DescendantAdded:Connect(function(inst)
                if not runAlive then return end
                local cls = inst.ClassName
                if not STRIP_FAST_CLASSES[cls] or stripQueued[inst] then return end
                local p = inst.Parent
                if p then
                    if S.dynFolderSet[p] then return end
                    local gp = p.Parent
                    if gp and S.dynFolderSet[gp] then return end
                    local ggp = gp and gp.Parent
                    if ggp and S.dynFolderSet[ggp] then return end
                end
                if cls == "ParticleEmitter" then if (not inst.Enabled) and inst.Rate == 0 then return end
                elseif cls == "Decal" or cls == "Texture" then if inst.Transparency == 1 then return end
                elseif cls == "Sound" then if inst.Volume == 0 and not inst.Looped then return end
                elseif cls == "MeshPart" then if (not inst.CastShadow) and inst.Material == MAT_SMOOTH and inst.TextureID == "" then return end end
                local qLen = sqTail - sqHead + 1
                if LOW_PRIO[cls] and qLen >= LOW_CAP then return end
                if qLen >= Q_MAX then
                    Runtime.queueDropped += 1
                    if (Runtime.queueDropped - lastDropVal) >= 200 then scheduleCatchup() end
                    return
                end
                stripQueued[inst] = true; sqTail += 1; stripQ[sqTail] = inst
                kickDrain()
            end)

            local repConn = ReplicatedStorage.DescendantAdded:Connect(function(inst)
                if runAlive and STRIP_REP_CLASSES[inst.ClassName] then Ops.stripInstance(inst) end
            end)
            if genvRef then
                if genvRef.__XT_WS_CONN then pcall(_disconnectConn, genvRef.__XT_WS_CONN) end
                if genvRef.__XT_REP_CONN then pcall(_disconnectConn, genvRef.__XT_REP_CONN) end
                genvRef.__XT_WS_CONN = wsConn
                genvRef.__XT_REP_CONN = repConn
            end
        end

        -- [BLOCK F] Watchers (không trùng Anti-AFK)
        do
            S.extraConns[#S.extraConns + 1] = Lighting.ChildAdded:Connect(function(ch) if runAlive then Ops.stripLightingChild(ch) end end)
            local ter = Workspace:FindFirstChildOfClass("Terrain")
            if ter then
                S.extraConns[#S.extraConns + 1] = ter.ChildAdded:Connect(function(ch)
                    if runAlive and ch and ch.ClassName == "Clouds" then Ops.stripLightingChild(ch) end
                end)
            end
            S.extraConns[#S.extraConns + 1] = SoundService.DescendantAdded:Connect(function(ch) if runAlive then Ops.stripSoundObject(ch) end end)
            if Services.MaterialService then
                S.extraConns[#S.extraConns + 1] = Services.MaterialService.DescendantAdded:Connect(function(ch)
                    if runAlive and ch and ch.ClassName == "MaterialVariant" then Ops.stripMaterialVariant(ch) end
                end)
            end

            local function hookPlayer(plr)
                if not plr or S.playerConns[plr] then return end
                S.playerConns[plr] = plr.CharacterAdded:Connect(function(ch)
                    task.delay(0.25, function()
                        if not runAlive or not ch or not ch.Parent then return end
                        Ops.freezeCharacterAnimations(ch, plr ~= lp)
                        if plr == lp then S.lastStreamFocusPos = nil; Ops.syncStreamingFocus()
                        else task.delay(3.0, function() if runAlive and ch and ch.Parent then Ops.freezeCharacterAnimations(ch, true) end end) end
                    end)
                end)
            end
            for _, plr in ipairs(Players:GetPlayers()) do hookPlayer(plr) end
            S.extraConns[#S.extraConns + 1] = Players.PlayerAdded:Connect(hookPlayer)
            S.extraConns[#S.extraConns + 1] = Players.PlayerRemoving:Connect(function(plr)
                local pc = S.playerConns[plr]
                if pc then pcall(_disconnectConn, pc); S.playerConns[plr] = nil end
            end)

            local wPlots, wCust, wThings = nil, nil, nil
            local function attachPlots(pf)
                if not pf or wPlots == pf then return end
                wPlots = pf
                S.extraConns[#S.extraConns + 1] = pf.ChildAdded:Connect(function(pm)
                    if not runAlive then return end
                    task.delay(1.5, function()
                        if not runAlive or not pm or not pm.Parent then return end
                        local myP = Ops.resolveLocalPlotModel()
                        if myP and pm ~= myP then Ops.pruneOneOtherPlot(pm, myP) end
                    end)
                end)
            end
            local function attachCust(cf)
                if not cf or wCust == cf then return end
                wCust = cf
                S.extraConns[#S.extraConns + 1] = cf.ChildAdded:Connect(function(npc)
                    if not runAlive then return end
                    task.delay(0.2, function() if runAlive and npc and npc.Parent then Ops.freezeOneNpc(npc) end end)
                end)
            end
            local function attachThings(tf)
                if not tf or wThings == tf then return end
                wThings = tf; S.cachedThingsF = tf
                bindThingsEntities(tf)
                attachPlots(tf:FindFirstChild("Plots"))
                S.extraConns[#S.extraConns + 1] = tf.ChildAdded:Connect(function(ch)
                    if runAlive and ch and ch.Name == "Plots" then attachPlots(ch) end
                end)
            end
            attachThings(getThingsFolder())
            attachCust(Workspace:FindFirstChild("__MysteryStoreCustomers"))
            S.extraConns[#S.extraConns + 1] = Workspace.ChildAdded:Connect(function(ch)
                if not runAlive or not ch then return end
                if ch.Name == "__MysteryStoreCustomers" then attachCust(ch)
                elseif ch.Name == "__THINGS" then attachThings(ch) end
            end)

            if Services.UserInputService then
                local uis = Services.UserInputService
                pcall(function()
                    S.extraConns[#S.extraConns + 1] = uis.WindowFocusReleased:Connect(function()
                        if runAlive then Runtime.windowBackgrounded = true; enforceFpsGovernor(true) end
                    end)
                    S.extraConns[#S.extraConns + 1] = uis.WindowFocused:Connect(function()
                        if runAlive then Runtime.windowBackgrounded = false; enforceFpsGovernor(true) end
                    end)
                end)
            end

            pcall(function()
                S.extraConns[#S.extraConns + 1] = lp.OnTeleport:Connect(function(st)
                    if not runAlive then return end
                    if st == Enum.TeleportState.Started or st == Enum.TeleportState.InProgress then
                        Runtime.fpsBoostUntil = os.clock() + 25; enforceFpsGovernor(true)
                        if DISABLE_3D_RENDER then pcall(RunService.Set3dRenderingEnabled, RunService, false) end
                    end
                end)
                S.extraConns[#S.extraConns + 1] = lp:GetPropertyChangedSignal("GameplayPaused"):Connect(function()
                    if runAlive and lp.GameplayPaused then
                        local bTo = os.clock() + 18
                        if Runtime.fpsBoostUntil < bTo then Runtime.fpsBoostUntil = bTo end
                        enforceFpsGovernor(true); applySafeFastFlags(true)
                    end
                end)
            end)

            if DISABLE_3D_RENDER then
                pcall(function()
                    S.extraConns[#S.extraConns + 1] = Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
                        if not runAlive then return end
                        S.lastStreamFocusPos = nil
                        task.defer(function()
                            if not runAlive then return end
                            local cam = Workspace.CurrentCamera
                            if cam and DISABLE_3D_RENDER and cam.CameraType ~= Enum.CameraType.Scriptable then
                                pcall(_writePropDirect, cam, "CameraType", Enum.CameraType.Scriptable)
                            end
                            Ops.syncStreamingFocus()
                        end)
                    end)
                end)
            end

            pcall(function()
                local pg = lp:FindFirstChildOfClass("PlayerGui") or lp:WaitForChild("PlayerGui", 10)
                if pg then
                    S.extraConns[#S.extraConns + 1] = pg.ChildAdded:Connect(function(sg)
                        if not runAlive or not sg then return end
                        local cls = sg.ClassName
                        if cls == "ScreenGui" then
                            if Ops.handlePlayerGuiScreenGui then
                                Ops.handlePlayerGuiScreenGui(sg, false, true)
                            end
                        elseif cls == "BillboardGui" or cls == "SurfaceGui" then
                            pcall(_disableEnabled, sg)
                        end
                    end)
                end
            end)

            pcall(function()
                local lastZonePrune = 0
                local tf = getThingsFolder()
                local ic = tf and tf:FindFirstChild("__INSTANCE_CONTAINER")
                local act = ic and ic:FindFirstChild("Active")
                if act then
                    S.extraConns[#S.extraConns + 1] = act.ChildAdded:Connect(function(zone)
                        if not runAlive then return end
                        local nowZ = os.clock()
                        if (nowZ - lastZonePrune) < 5 then return end
                        lastZonePrune = nowZ
                        task.delay(1.2, function()
                            if not runAlive then return end
                            Ops.purgeGameDebris(); task.wait()
                            if not runAlive then return end
                            Ops.pruneOtherPlayerPlots(); Ops.pruneNpcCustomers(); Ops.stripMapDecorFolders()
                            Ops.sweepStreamedInstanceFx(); Ops.sweepSubtree(zone, STRIP_INITIAL_CLASSES)
                            Ops.mutePlayerGuiViewports(false); Ops.syncStreamingFocus()
                            Ops.muteNonCriticalCoreGuis(); Ops.unbindVisualRenderSteps()
                            Ops.disableVisualLocalScripts(); Ops.pruneVisualRenderLoops(false)
                            Ops.muteVisualRemoteListeners(); Ops.muteVisualWorldFxModules()
                        end)
                    end)
                end
            end)
        end

        task.delay(12, function()
            if not syncRunAlive() then return end
            Ops.pruneOtherPlayerPlots(); Ops.pruneNpcCustomers(); Ops.stripMapDecorFolders()
            Ops.sweepStreamedInstanceFx(); Ops.mutePlayerGuiViewports(true)
            Ops.syncStreamingFocus(); Ops.muteNonCriticalCoreGuis(); Ops.unbindVisualRenderSteps()
            Ops.disableVisualLocalScripts(); Ops.pruneVisualRenderLoops(false)
            Ops.muteVisualRemoteListeners(); Ops.muteVisualWorldFxModules()
            applySafeFastFlags(true)
            if lp.Character and (not isPs99GameFast() or lp:GetAttribute("__LOADED") == true) then
                local settleAt = math.max(os.clock() + 8, Runtime.bootClock + 25)
                if Runtime.fpsBoostUntil > settleAt then Runtime.fpsBoostUntil = settleAt end
            end
        end)

        -- Vòng duy trì RAM 2 tầng + GPU GC Pulse chống tràn 2GB trên Android Cloud Phone
        local canManualGc = (type(collectgarbage) == "function") and pcall(collectgarbage, "collect") or false
        local lastManualGc, lastStepGc, lastGpuPulse, lastTier1, lastTier2 = 0, 0, 0, 0, 0
        local lastPingBoost, pingStreak = 0, 0

        local function pruneActiveConns(includeRemotes)
            if next(S.animConns) ~= nil then
                for anim, ac in pairs(S.animConns) do
                    if not anim or not anim.Parent or not anim:IsDescendantOf(game) then
                        pcall(_disconnectConn, ac); S.animConns[anim] = nil
                    end
                end
            end
            if next(S.fxStubs) ~= nil then
                for oldInst, oldStub in pairs(S.fxStubs) do
                    if not oldInst or not oldInst.Parent then
                        pcall(_disconnectConn, oldStub); S.fxStubs[oldInst] = nil
                    end
                end
            end
            if next(S.guiEnforceConns) ~= nil then
                for sg, gc in pairs(S.guiEnforceConns) do
                    if not sg or not sg.Parent then
                        pcall(_disconnectConn, gc); S.guiEnforceConns[sg] = nil
                    end
                end
            end
            if includeRemotes then Ops.pruneRemoteCache() end
        end

        local function maybeSmartLuaGc(nowC, thresholdKb)
            if not canManualGc then return end
            if (nowC - lastStepGc) >= 10 then
                lastStepGc = nowC
                pcall(collectgarbage, "step", 200)
            end
            if (nowC - lastManualGc) < 30 then return end
            local okK, kb = pcall(collectgarbage, "count")
            local effThreshold = K.inSledRun and math.max(thresholdKb or 24000, 50000) or (thresholdKb or 24000)
            if okK and type(kb) == "number" and kb >= effThreshold then
                lastManualGc = nowC; pcall(collectgarbage, "collect")
            end
        end

        local function pulseGpuGcSafe(nowC, coreMb, totMb)
            if not DISABLE_3D_RENDER or Runtime.windowBackgrounded or S.gpuPulseRunning then return end
            -- Không bật 3D giữa lúc đang trượt sled để giữ 0 khựng; chỉ xả cache GPU khi ở sảnh hoặc sau khi kết thúc vòng
            if K.inSledRun then return end
            if (nowC - Runtime.bootClock) < 30 or (nowC - lastGpuPulse) < 120 then return end
            if coreMb < 165 and (totMb or 0) < 900 then return end
            lastGpuPulse = nowC; S.gpuPulseRunning = true
            task.spawn(function()
                local done, frames, rConn = false, 0, nil
                pcall(RunService.Set3dRenderingEnabled, RunService, true)
                local okC, c = pcall(RunService.RenderStepped.Connect, RunService.RenderStepped, function()
                    frames += 1; if frames >= 3 then done = true end
                end)
                if okC then rConn = c end
                local tEnd = os.clock() + 0.45
                while not done and runAlive and os.clock() < tEnd do task.wait(0.08) end
                if rConn then pcall(_disconnectConn, rConn) end
                if runAlive and DISABLE_3D_RENDER then pcall(RunService.Set3dRenderingEnabled, RunService, false) end
                S.gpuPulseRunning = false
            end)
        end

        local function checkMobileMemory(nowC)
            if (nowC - Runtime.bootClock) < 15 or lp.GameplayPaused == true then return end
            local totMb, bpMb, coreMb = 0, 0, 0
            pcall(function() totMb = math.floor(Stats:GetTotalMemoryUsageMb() + 0.5) end)
            pcall(function() bpMb = math.floor(Stats:GetMemoryUsageMbForTag(Enum.DeveloperMemoryTag.BaseParts) + 0.5) end)
            pcall(function()
                local ps = Stats:FindFirstChild("PerformanceStats")
                local mn = ps and ps:FindFirstChild("Memory")
                local cm = mn and mn:FindFirstChild("CoreMemory")
                if cm then coreMb = cm:GetValue() end
            end)

            if totMb >= RAM_TIER2_MB or bpMb >= 95 or coreMb >= 190 then
                Runtime.ramTier = 2
                if not K.inSledRun then setStreamingRadiusSmart(16, 48) end
                pulseGpuGcSafe(nowC, coreMb, totMb)
                if (nowC - lastTier2) >= 35 then
                    lastTier2 = nowC
                    Ops.purgeGameDebris(); task.wait()
                    if not runAlive then return end
                    Ops.sweepStreamedInstanceFx(); Ops.mutePlayerGuiViewports(true, false)
                    pruneActiveConns(true); Ops.clearTerrainVoxels(); task.wait()
                    if runAlive then maybeSmartLuaGc(nowC, 22000) end
                else
                    maybeSmartLuaGc(nowC, 24000)
                end
            elseif totMb >= RAM_TIER1_MB or bpMb >= 65 or coreMb >= 150 then
                Runtime.ramTier = 1
                local shrunk = (not K.inSledRun) and setStreamingRadiusSmart(24, 64) or false
                pulseGpuGcSafe(nowC, coreMb, totMb)
                if (nowC - lastTier1) >= 25 then
                    lastTier1 = nowC
                    pruneActiveConns(false)
                    for _, dn in ipairs({ "__DEBRIS", "Debris" }) do
                        local df = Workspace:FindFirstChild(dn)
                        if df then Ops.cleanTopDebrisFolder(df) end
                    end
                    if not shrunk then Ops.clearTerrainVoxels() end
                    Ops.sweepStreamedInstanceFx()
                    maybeSmartLuaGc(nowC, 26000)
                end
            elseif Runtime.ramTier > 0 and totMb > 0 and totMb < (RAM_TIER1_MB - 80) then
                Runtime.ramTier = 0
                setStreamingRadiusSmart(32, 96)
            end
        end

        local function checkPingBurst(nowC)
            if IDLE_FPS_CAP >= TARGET_FPS_CAP or Runtime.windowBackgrounded then return end
            if nowC < Runtime.fpsBoostUntil or (nowC - lastPingBoost) < 40 then pingStreak = 0; return end
            local okP, pSec = pcall(function() return lp.GetNetworkPing and lp:GetNetworkPing() end)
            local pSpike = (okP and type(pSec) == "number" and pSec >= 0.45 and pSec < 60)
            local severe = (pSpike and pSec >= 1.2)
            local fSpike = false
            if not pSpike then
                local okF, hbMs = pcall(function() return Stats.HeartbeatTimeMs end)
                if okF and type(hbMs) == "number" and hbMs >= 260 and hbMs < 30000 then
                    fSpike = true; if hbMs >= 650 then severe = true end
                end
            end
            if pSpike or fSpike then
                pingStreak += 1
                if severe or pingStreak >= 2 then
                    pingStreak = 0; lastPingBoost = nowC
                    Runtime.fpsBoostUntil = nowC + 15; applySafeFastFlags(true)
                end
            else
                pingStreak = 0
            end
        end

        local tabJitter = ((tonumber(lp.UserId) or 0) % 13) * 0.6
        local tickIdx = 0
        while syncRunAlive() do
            tickIdx += 1
            local sleepSec = (tickIdx == 1) and 2.5 or (tickIdx == 2 and 4.0 or (tickIdx == 3 and 5.0 + tabJitter or 5.0))
            task.wait(sleepSec)
            if not syncRunAlive() then break end
            local nowC = os.clock()
            if DISABLE_3D_RENDER then
                Ops.syncStreamingFocus()
                if not S.gpuPulseRunning then pcall(RunService.Set3dRenderingEnabled, RunService, false) end
            end
            if (tickIdx % 2) == 0 then
                checkPingBurst(nowC); enforceFpsGovernor(false)
                if tickIdx >= 4 then
                    for _, dn in ipairs({ "__DEBRIS", "Debris" }) do
                        local df = Workspace:FindFirstChild(dn)
                        if df then Ops.cleanTopDebrisFolder(df) end
                    end
                end
            end
            if tickIdx >= 6 and (tickIdx % 6) == 0 then
                Ops.mutePlayerGuiViewports(true)
                if DISABLE_3D_RENDER then Ops.muteNonCriticalCoreGuis() end
                Ops.unbindVisualRenderSteps(); pruneActiveConns(false)
                checkMobileMemory(nowC); maybeSmartLuaGc(nowC, 45000)
            end
            if tickIdx >= 18 and (tickIdx % 18) == 0 then
                Ops.pruneVisualRenderLoops(true); pruneActiveConns(true)
                Ops.sweepStreamedInstanceFx(); Ops.purgePureScenery(); applySafeFastFlags(true)
            end
            if DISABLE_3D_RENDER and tickIdx >= 60 and (tickIdx % 60) == 0 and lp.GameplayPaused ~= true then
                Ops.purgeGameDebris()
            end
        end
    end)
end
pcall(initMobileUltraFixLag)

-- ============================================================
-- 1. HELPERS & ANTI-AFK HỢP NHẤT (KHÔNG GUI - AN TOÀN NIGHT SLED)
-- ============================================================
local getIdentityFn = getthreadidentity or get_thread_identity or (syn and syn.get_thread_identity)
local setIdentityFn = setthreadidentity or set_thread_identity or (syn and syn.set_thread_identity)

local function getIdentity()
    if type(getIdentityFn) == "function" then
        local ok, id = pcall(getIdentityFn)
        if ok and type(id) == "number" and id >= 7 then return id end
    end
    return 7
end

local function setIdentity(n)
    if type(setIdentityFn) == "function" then pcall(setIdentityFn, n) end
end

local function sledCall(fn, ...)
    if type(fn) ~= "function" then return false, "unavailable" end
    local prevId = getIdentity()
    setIdentity(2)
    local res = table.pack(pcall(fn, ...))
    setIdentity(prevId)
    return table.unpack(res, 1, res.n)
end

local function fmtComma(value, fallback)
    if type(value) ~= "number" or value ~= value or value == math_huge or value == -math_huge then
        return fallback or "0"
    end
    local digits = string_format("%.0f", math_floor(math_abs(value)))
    local formatted = (digits:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
    return value < 0 and ("-" .. formatted) or formatted
end

local SHORTEN_UNITS = { { 1e15, "Qa" }, { 1e12, "T" }, { 1e9, "B" }, { 1e6, "M" }, { 1e3, "K" } }
local function shorten(n)
    n = tonumber(n) or 0
    local absN = math_abs(n)
    for i = 1, #SHORTEN_UNITS do
        local u = SHORTEN_UNITS[i]
        if absN >= u[1] then
            local s = string_format("%.2f%s", n / u[1], u[2]):gsub("%.00([A-Za-z]+)$", "%1")
            return s
        end
    end
    return tostring(math_floor(n))
end

local function fmtClock(sec)
    sec = math_max(0, math_floor(tonumber(sec) or 0))
    local h = math_floor(sec / 3600)
    local m = math_floor((sec % 3600) / 60)
    local s = sec % 60
    if h > 0 then return string_format("%d:%02d:%02d", h, m, s) end
    return string_format("%02d:%02d", m, s)
end

local function fmtDuration(sec)
    sec = math_max(0, math_floor(tonumber(sec) or 0))
    local d = math_floor(sec / 86400)
    local h = math_floor((sec % 86400) / 3600)
    local m = math_floor((sec % 3600) / 60)
    if d > 0 then return string_format("%dd %dh", d, h) end
    if h > 0 then return string_format("%dh %dm", h, m) end
    return string_format("%dm", math_max(1, m))
end

local function parseCountdown(text)
    text = tostring(text or "")
    local h, m, s = text:match("(%d+):(%d+):(%d+)")
    if h then return tonumber(h) * 3600 + tonumber(m) * 60 + tonumber(s) end
    m, s = text:match("(%d+):(%d+)")
    if m then return tonumber(m) * 60 + tonumber(s) end
    local only = text:match("(%d+)")
    return only and tonumber(only) or nil
end

local function SafeRequire(parent, ...)
    local cur = parent
    local n = select("#", ...)
    for i = 1, n do
        if not cur then return nil end
        local name = select(i, ...)
        if type(name) ~= "string" then return nil end
        cur = cur:FindFirstChild(name)
    end
    if not cur or not cur:IsA("ModuleScript") then return nil end
    local ok, mod = pcall(require, cur)
    return ok and mod or nil
end

local function rmod(key, ...)
    local cached = K.modCache[key]
    if cached ~= nil then return cached end
    local now = os_clock()
    if (K.modRetryAt[key] or 0) > now then return nil end
    local mod = SafeRequire(ReplicatedStorage, ...)
    if mod ~= nil then
        K.modCache[key] = mod
        K.modRetryAt[key] = nil
    else
        K.modRetryAt[key] = now + 3
    end
    return mod
end

local function Instancing() return rmod("Instancing", "Library", "Client", "InstancingCmds") end
local function SaveMod() return rmod("Save", "Library", "Client", "Save") end
local function safeGetSave()
    local S = SaveMod()
    if type(S) ~= "table" or type(S.Get) ~= "function" then return nil end
    local ok, data = pcall(S.Get)
    return (ok and type(data) == "table") and data or nil
end
local function Currency() return rmod("Currency", "Library", "Client", "CurrencyCmds") end
local function TreeCmds()
    rmod("TreeTypes", "Library", "Types", "ChristmasRngTree")
    return rmod("TreeCmds", "Library", "Client", "ChristmasRngTreeCmds")
end
local function TreeUtil()
    rmod("TreeTypes", "Library", "Types", "ChristmasRngTree")
    return rmod("TreeUtil", "Library", "Util", "ChristmasRngTree")
end

local function netRemote(name)
    local net = ReplicatedStorage:FindFirstChild("Network")
    return net and net:FindFirstChild(name)
end

local function netInvoke(name, ...)
    local r = netRemote(name)
    if not r then return false, "missing remote" end
    if r:IsA("RemoteFunction") then return pcall(r.InvokeServer, r, ...) end
    return pcall(r.FireServer, r, ...)
end

local function invokeCustom(name, ...)
    local r = netRemote("Instancing_InvokeCustomFromClient")
    if not r then return false, "missing remote" end
    return pcall(r.InvokeServer, r, EVENT_ID, name, ...)
end

local function rootPart()
    local c = LocalPlayer.Character
    return c and c:FindFirstChild("HumanoidRootPart")
end

local function isInInstance(name)
    local I = Instancing()
    if I and type(I.IsInInstance) == "function" then
        local ok, res = pcall(I.IsInInstance, name)
        if ok then return res == true end
    end
    local things = workspace:FindFirstChild("__THINGS")
    local cont = things and things:FindFirstChild("__INSTANCE_CONTAINER")
    local act = cont and cont:FindFirstChild("Active")
    return (act and act:FindFirstChild(name) ~= nil) or false
end

local function inEvent() return isInInstance(EVENT_ID) end
local function inNightSled() return isInInstance("NightSled") end

local function balance()
    local okBal, result = pcall(function()
        local val = 0
        local C = Currency()
        if type(C) == "table" and type(C.Get) == "function" then
            local ok, v = sledCall(C.Get, COIN_ID)
            if ok and tonumber(v) and tonumber(v) > 0 then val = tonumber(v) end
        end
        if val <= 0 then
            local T = TreeCmds()
            if type(T) == "table" and type(T.Balance) == "function" then
                local ok, v = sledCall(T.Balance)
                if ok and tonumber(v) and tonumber(v) > 0 then val = tonumber(v) end
            end
        end
        if val <= 0 then
            local data = safeGetSave()
            local cur = data and type(data.Inventory) == "table" and data.Inventory.Currency
            if type(cur) == "table" then
                for _, item in pairs(cur) do
                    if type(item) == "table" and item.id == COIN_ID then
                        val = val + (tonumber(item._am) or 0)
                    end
                end
            end
        end
        if val > 0 then
            K.lastValidCoins = val
            return val
        end
        return K.lastValidCoins
    end)
    return (okBal and tonumber(result)) or K.lastValidCoins or 0
end

local function readTreeProgress()
    local T = TreeUtil()
    if not T or type(T.All) ~= "function" or type(T.Owns) ~= "function" then return K.stats.TreeProgress end
    local ok, all = pcall(T.All)
    if not ok or type(all) ~= "table" then return K.stats.TreeProgress end
    local owned, total = 0, 0
    for id, node in pairs(all) do
        if type(node) == "table" and not node.Root then
            total += 1
            local okO, has = pcall(T.Owns, LocalPlayer, id)
            if okO and has == true then owned += 1 end
        end
    end
    if total > 0 then K.stats.TreeProgress = string_format("%d/%d", owned, total) end
    return K.stats.TreeProgress
end

local function inventoryAmount(itemId)
    local data = safeGetSave()
    local inv = data and data.Inventory
    if type(inv) ~= "table" then return 0 end
    local total = 0
    for _, category in pairs(inv) do
        if type(category) == "table" then
            for _, item in pairs(category) do
                if type(item) == "table" and item.id == itemId then
                    total += (tonumber(item._am) or 1)
                end
            end
        end
    end
    return total
end

local function hasActiveConns(sig)
    if not (sig and type(getconnections) == "function") then return false, nil end
    local ok, conns = pcall(getconnections, sig)
    if ok and type(conns) == "table" and #conns > 0 then
        return true, conns
    end
    return false, nil
end

local function fireSignalConns(sig, allowFuncCall)
    if not sig then return false end
    local fire = firesignal or fire_signal
    local hasC, conns = hasActiveConns(sig)
    if hasC and conns then
        local hit = false
        for i = 1, #conns do
            local c = conns[i]
            if c then
                if type(c.Fire) == "function" and pcall(c.Fire, c) then
                    hit = true
                elseif allowFuncCall and type(c.Function) == "function" and pcall(task_spawn, c.Function) then
                    hit = true
                end
            end
        end
        if hit then return true end
        if type(fire) == "function" and pcall(fire, sig) then
            return true
        end
        return false
    end
    if type(getconnections) ~= "function" and type(fire) == "function" and pcall(fire, sig) then
        return true
    end
    return false
end

local function vimTapAt(x, y)
    if not VirtualInputManager then return false end
    local isTouch = false
    pcall(function() isTouch = (UserInputService.TouchEnabled == true) end)
    local function doTouch()
        local ok1 = pcall(VirtualInputManager.SendTouchEvent, VirtualInputManager, 777, 0, x, y)
        if not ok1 then return false end
        task_wait(0.04)
        local ok2 = pcall(VirtualInputManager.SendTouchEvent, VirtualInputManager, 777, 2, x, y)
        return ok1 and ok2
    end
    local function doMouse()
        local ok1 = pcall(VirtualInputManager.SendMouseButtonEvent, VirtualInputManager, x, y, 0, true, game, 1)
        if not ok1 then return false end
        task_wait(0.04)
        local ok2 = pcall(VirtualInputManager.SendMouseButtonEvent, VirtualInputManager, x, y, 0, false, game, 1)
        return ok1 and ok2
    end
    -- Giữ nguyên identity cao (>=7) cho VirtualInputManager trên Delta Android; chỉ thử identity 2 nếu thất bại
    local ok = isTouch and (doTouch() or doMouse()) or (doMouse() or doTouch())
    if not ok then
        local prevId = getIdentity()
        setIdentity(2)
        ok = isTouch and (doTouch() or doMouse()) or (doMouse() or doTouch())
        setIdentity(prevId)
    end
    return ok
end

local function vimTapGuiButton(btn)
    local ancSg = btn:FindFirstAncestorOfClass("ScreenGui")
    local wasDisabled = (ancSg ~= nil and ancSg.Enabled == false)
    if wasDisabled then
        K.tempAllowGui = ancSg
        pcall(function() ancSg.Enabled = true end)
        task_wait()
    end
    local ignoreInset = (ancSg ~= nil and ancSg.IgnoreGuiInset == true)
    local inset = ignoreInset and Vector2.zero or GuiService:GetGuiInset()
    local pos, sz = btn.AbsolutePosition, btn.AbsoluteSize
    local okTap = false
    if sz.X > 1 and sz.Y > 1 then
        local x = math_floor(pos.X + sz.X * 0.5 + inset.X)
        local y = math_floor(pos.Y + sz.Y * 0.5 + inset.Y)
        okTap = vimTapAt(x, y)
    end
    if wasDisabled then
        pcall(function() ancSg.Enabled = false end)
        K.tempAllowGui = nil
    end
    return okTap
end

-- Bấm nút Toggle (Auto Ride): CHỈ bắn đúng 1 signal để tuyệt đối không bật rồi tắt lại
local function clickToggleBtn(btn, allowVimFallback)
    if not (btn and btn:IsA("GuiButton") and btn.Visible and btn.Active) then return false end
    if fireSignalConns(btn.Activated, false) then return true end
    if fireSignalConns(btn.MouseButton1Click, false) then return true end
    if hasActiveConns(btn.MouseButton1Down) or hasActiveConns(btn.MouseButton1Up) then
        local ok1 = fireSignalConns(btn.MouseButton1Down, false)
        local ok2 = fireSignalConns(btn.MouseButton1Up, false)
        if ok1 or ok2 then return true end
    end
    if type(btn.Activate) == "function" and pcall(btn.Activate, btn) then return true end
    if allowVimFallback then
        return vimTapGuiButton(btn)
    end
    return false
end

-- Bấm nút Action (Start! / Yes / Okay!): lần 1 bắn đúng 1 Lua signal trong RAM (chống double-submit), chỉ leo thang từ lần 2+
local function clickActionBtn(btn, attempt)
    if not (btn and btn:IsA("GuiButton") and btn.Visible and btn.Active) then return false end
    local tries = tonumber(attempt) or 1
    if tries <= 1 then
        if fireSignalConns(btn.Activated, false) then return true end
        if fireSignalConns(btn.MouseButton1Click, false) then return true end
        if hasActiveConns(btn.MouseButton1Down) or hasActiveConns(btn.MouseButton1Up) then
            local ok1 = fireSignalConns(btn.MouseButton1Down, false)
            local ok2 = fireSignalConns(btn.MouseButton1Up, false)
            if ok1 or ok2 then return true end
        end
        if type(btn.Activate) == "function" and pcall(btn.Activate, btn) then return true end
        return vimTapGuiButton(btn)
    end
    local fired = false
    if fireSignalConns(btn.Activated, true) then fired = true end
    if fireSignalConns(btn.MouseButton1Click, true) then fired = true end
    if hasActiveConns(btn.MouseButton1Down) or hasActiveConns(btn.MouseButton1Up) then
        if fireSignalConns(btn.MouseButton1Down, true) then fired = true end
        if fireSignalConns(btn.MouseButton1Up, true) then fired = true end
    end
    if type(btn.Activate) == "function" and pcall(btn.Activate, btn) then
        fired = true
    end
    -- Chỉ fallback sang chạm tọa độ VirtualInputManager từ lần thử >= 3 nếu Lua signal thực sự không phản hồi
    if tries >= 3 or not fired then
        if vimTapGuiButton(btn) then fired = true end
    end
    return fired
end

local function GetSafeGuiParent()
    if type(gethui) == "function" then
        local ok, hui = pcall(gethui)
        if ok and hui then return hui end
    end
    if pcall(function() return CoreGui.Name end) then return CoreGui end
    return LocalPlayer and (LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 15))
end

-- Anti-AFK Hợp Nhất (Không GUI, Chống Văng 20 Phút Android/CloudPhone + PC) + Auto Rejoin
do
    destroyGuiByNameEverywhere(ANTIAFK_OLD_GUI)
    genv.XuantamAntiAFK = (cfg.EnableAntiAFK ~= false)

    local intervalSec = math_max(30, math_floor(tonumber(cfg.AntiAFKInterval) or 60))
    local pulsing, watchedCore, rejoining, lastRejoinAt = false, nil, false, 0

    local function triggerAutoRejoin(reason)
        if not alive() or cfg.AutoRejoinOnDisconnect == false or rejoining then return end
        local now = os_clock()
        if (now - lastRejoinAt) < 10 then return end
        rejoining = true
        lastRejoinAt = now
        warn("[XUANTAM HUB] Disconnect/Error detected (" .. tostring(reason) .. ") -> Auto Rejoin...")
        task_spawn(function()
            task_wait(2.0)
            if not alive() then rejoining = false; return end
            local okTp = false
            if game.JobId and game.JobId ~= "" then
                okTp = pcall(function()
                    TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
                end)
            end
            if not okTp then
                pcall(function()
                    TeleportService:Teleport(game.PlaceId, LocalPlayer)
                end)
            end
            task_wait(8.0)
            rejoining = false
        end)
    end

    pcall(function()
        track(GuiService.ErrorMessageChanged:Connect(function(msg)
            if alive() and msg and msg ~= "" then
                triggerAutoRejoin(msg)
            end
        end))
    end)

    pcall(function()
        local promptGui = CoreGui:FindFirstChild("RobloxPromptGui")
        local overlay = promptGui and promptGui:FindFirstChild("promptOverlay")
        if overlay then
            track(overlay.ChildAdded:Connect(function(child)
                if alive() and child and child.Name == "ErrorPrompt" then
                    triggerAutoRejoin("ErrorPrompt")
                end
            end))
        end
    end)

    local function coreFolder()
        local ps = LocalPlayer:FindFirstChild("PlayerScripts")
        local scripts = ps and ps:FindFirstChild("Scripts")
        return scripts and scripts:FindFirstChild("Core")
    end

    local function disableIdleScripts(core)
        core = core or coreFolder()
        if not core then return end
        for _, name in ipairs({ "Idle Tracking", "Server Closing" }) do
            local s = core:FindFirstChild(name)
            if s then pcall(function() if s.Enabled ~= false then s.Enabled = false end end) end
        end
        if watchedCore ~= core then
            watchedCore = core
            track(core.ChildAdded:Connect(function(child)
                if alive() and (child.Name == "Idle Tracking" or child.Name == "Server Closing") then
                    task_defer(disableIdleScripts, core)
                end
            end))
        end
    end

    local cachedNetMod = nil
    local function stopIdleTimer()
        pcall(function()
            if not cachedNetMod then
                local lib = ReplicatedStorage:FindFirstChild("Library") or ReplicatedStorage:WaitForChild("Library", 10)
                local client = lib and (lib:FindFirstChild("Client") or lib:WaitForChild("Client", 10))
                local mod = client and (client:FindFirstChild("Network") or client:WaitForChild("Network", 10))
                if mod then
                    local okR, net = pcall(require, mod)
                    if okR and type(net) == "table" and type(net.Fire) == "function" then
                        cachedNetMod = net
                    end
                end
            end
            if cachedNetMod then
                cachedNetMod.Fire("Idle Tracking: Stop Timer")
            end
        end)
    end

    local function sendActivityPulse()
        if not alive() or not genv.XuantamAntiAFK or pulsing then return end
        pulsing = true
        -- Kênh 1: VirtualUser Button2Down -> giữ 0.35s -> Button2Up + ClickButton2 (chuẩn reset timer 20p C++ Roblox)
        pcall(function()
            local cam = workspace.CurrentCamera
            local cf = cam and cam.CFrame or CFrame.new()
            VirtualUser:CaptureController()
            VirtualUser:Button2Down(Vector2.new(0, 0), cf)
            task_wait(0.35)
            VirtualUser:Button2Up(Vector2.new(0, 0), cf)
            VirtualUser:ClickButton2(Vector2.new(0, 0), cf)
        end)
        -- Kênh 2 & 3: MouseMove + Android TouchEvent tại góc trống (2, 2) để reset timer C++ trên Cloud Phone / Mobile
        if VirtualInputManager then
            pcall(function()
                VirtualInputManager:SendMouseMoveEvent(2, 2, game)
                task_wait(0.05)
                VirtualInputManager:SendMouseMoveEvent(3, 3, game)
            end)
            pcall(function()
                VirtualInputManager:SendTouchEvent(999, 0, 2, 2)
                task_wait(0.05)
                VirtualInputManager:SendTouchEvent(999, 2, 2, 2)
            end)
        end
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local inSledOrSeated = inNightSled() or (hum ~= nil and (hum.Sit == true or hum.SeatPart ~= nil))
        -- Kênh 4: Phím non-modifier (F15 khi đang trên xe để không nhảy khỏi xe; Space khi ở sảnh)
        pcall(function()
            if VirtualInputManager then
                local key = inSledOrSeated and Enum.KeyCode.F15 or Enum.KeyCode.Space
                VirtualInputManager:SendKeyEvent(true, key, false, game)
                task_wait(0.05)
                VirtualInputManager:SendKeyEvent(false, key, false, game)
            end
        end)
        pcall(function()
            if not inSledOrSeated and hrp and hrp:IsA("BasePart") and hum and hum.Health > 0 then
                local velOk, vel = pcall(function() return hrp.AssemblyLinearVelocity end)
                local speed = (velOk and typeof(vel) == "Vector3") and vel.Magnitude or 0
                if speed < 5 then
                    local origin = hrp.CFrame
                    hrp.CFrame = origin * CFrame.new(0.25, 0, 0)
                    task_wait(0.15)
                    if alive() and hrp.Parent and not inNightSled() then
                        hrp.CFrame = origin
                    end
                end
            end
        end)
        -- Kênh 5: Gửi lại gói Stop Timer của PS99 trên mỗi xung
        stopIdleTimer()
        K.stats.AntiAFKPulses += 1
        pulsing = false
    end

    local function onIdled()
        if alive() and genv.XuantamAntiAFK then
            sendActivityPulse()
        end
    end

    local myIdledConn = nil
    local function ensureIdledListener()
        if not myIdledConn then
            myIdledConn = track(LocalPlayer.Idled:Connect(onIdled))
        end
    end

    local function unhookIdled()
        if type(getconnections) ~= "function" then return end
        local ok, list = pcall(getconnections, LocalPlayer.Idled)
        if not ok or type(list) ~= "table" then return end
        if myIdledConn and #list <= 1 then return end
        local keptMine = false
        for _, conn in pairs(list) do
            local isMine = (conn == myIdledConn)
            if not isMine then
                pcall(function() isMine = (conn.Function == onIdled) end)
            end
            if isMine then
                keptMine = true
            else
                pcall(function()
                    if conn.Disable then conn:Disable()
                    elseif conn.Disconnect then conn:Disconnect() end
                end)
            end
        end
        if myIdledConn and not keptMine then
            pcall(function() myIdledConn:Disconnect() end)
            myIdledConn = nil
            ensureIdledListener()
        end
    end

    unhookIdled()
    ensureIdledListener()
    track(LocalPlayer.CharacterAdded:Connect(function()
        task_wait(1)
        if alive() and genv.XuantamAntiAFK then
            unhookIdled()
            disableIdleScripts()
            stopIdleTimer()
        end
    end))

    task_spawn(function()
        pcall(function()
            local ps = LocalPlayer:FindFirstChild("PlayerScripts") or LocalPlayer:WaitForChild("PlayerScripts", 20)
            local scripts = ps and (ps:FindFirstChild("Scripts") or ps:WaitForChild("Scripts", 20))
            if scripts then
                local _ = scripts:FindFirstChild("Core") or scripts:WaitForChild("Core", 20)
            end
        end)
        if not alive() then return end
        pcall(disableIdleScripts)
        pcall(unhookIdled)
        stopIdleTimer()
        -- Bắn 1 xung mồi sớm ngay sau khi vào game để đồng bộ timer C++
        sendActivityPulse()

        local nextPulseAt = os_clock() + intervalSec
        local nextGuardAt = os_clock() + 15
        while alive() do
            task_wait(2)
            if not alive() then break end
            local now = os_clock()
            if genv.XuantamAntiAFK then
                if now >= nextGuardAt then
                    nextGuardAt = now + 15
                    pcall(disableIdleScripts)
                    pcall(unhookIdled)
                end
                if now >= nextPulseAt then
                    nextPulseAt = now + intervalSec
                    sendActivityPulse()
                end
            end
        end
    end)
end

-- ============================================================
-- 2. BXH SERVER THẬT 100% (LỌC SẠCH BẢNG TRÙNG & KHÔNG SỐ ẢO)
-- ============================================================
local EXCLUDED_BOARDS = {
    RAP = true, Power = true, Clans = true, BestPet = true,
    Achievements = true, Quests = true, MysteryStoreSales = true,
}

local LeaderboardCmds = nil
local cachedIds, lastIdScan = {}, 0

local function GetLeaderboardCmds()
    if LeaderboardCmds then return LeaderboardCmds end
    local lib = ReplicatedStorage:FindFirstChild("Library")
    if lib then LeaderboardCmds = SafeRequire(lib, "Client", "LeaderboardCmds") end
    return LeaderboardCmds
end

local function cleanBoardId(raw)
    if type(raw) ~= "string" then return nil end
    local cleaned = raw:match("|%s*(.+)$") or raw
    cleaned = cleaned:match("^%s*(.-)%s*$")
    return (cleaned ~= "" and not EXCLUDED_BOARDS[cleaned]) and cleaned or nil
end

local function CollectCleanBoardIds()
    local ids, seen = {}, {}
    local function Add(raw)
        local id = cleanBoardId(raw)
        if id and not seen[id] then seen[id] = true; ids[#ids + 1] = id end
    end
    Add("NightSledGates"); Add("ChristmasRngRolls"); Add("RngRolls")

    local dirNames = { "LeaderboardContests", "LeaderboardsV2", "Leaderboards" }
    local lib = ReplicatedStorage:FindFirstChild("Library")
    local dir = lib and lib:FindFirstChild("Directory")
    if dir then
        for _, dName in ipairs(dirNames) do
            local mod = SafeRequire(dir, dName)
            if type(mod) == "table" then for k in pairs(mod) do Add(k) end end
        end
    end
    local rawDir = ReplicatedStorage:FindFirstChild("__DIRECTORY")
    if rawDir then
        for _, dName in ipairs(dirNames) do
            local folder = rawDir:FindFirstChild(dName)
            if folder then
                if folder:IsA("ModuleScript") then
                    local ok, mod = pcall(require, folder)
                    if ok and type(mod) == "table" then for k in pairs(mod) do Add(k) end end
                else
                    for _, child in ipairs(folder:GetChildren()) do Add(child.Name) end
                end
            end
        end
    end
    local cmds = GetLeaderboardCmds()
    if cmds and type(cmds.GetAll) == "function" then
        local okAll, allBoards = pcall(cmds.GetAll)
        if okAll and type(allBoards) == "table" then
            for k, v in pairs(allBoards) do
                if type(k) == "string" then Add(k) elseif type(v) == "string" then Add(v) end
            end
        end
    end
    return ids
end

local function QueryBoardRaw(boardId)
    local cmds = GetLeaderboardCmds()
    if not cmds or not boardId then return nil, 0 end
    local function extract(st)
        if type(st) ~= "table" then return nil, 0 end
        local d = type(st.LocalPlayer) == "table" and st.LocalPlayer or st
        local r = tonumber(d.GlobalRank or d.Rank or d.Position or d.Placement)
        local s = tonumber(d.Score or d.Points or d.Value)
        local rank = (r and r >= 1 and r == r and r < math.huge) and math.floor(r) or nil
        local score = (s and s >= 0 and s == s and s < math.huge) and math.floor(s) or 0
        return rank, score
    end
    if type(cmds.Get) == "function" then
        local ok, st = pcall(cmds.Get, boardId)
        if ok and type(st) == "table" then
            local r, s = extract(st)
            if r or s > 0 then return r, s end
        end
    end
    if type(cmds.GetData) == "function" then
        local ok, st = pcall(cmds.GetData, boardId)
        if ok and type(st) == "table" then return extract(st) end
    end
    return nil, 0
end

local LB = {
    smashedId = "NightSledGates",
    smashedRank = nil, smashedScore = 0,
    startScore = nil, startRank = nil,
    lastRank = nil, rankDelta = 0,
    lastScore = nil, scoreDelta = 0,
    realSamples = {}, perHour = nil,
    rollsId = nil, rollsRank = 0, rollsScore = 0,
    leagueId = nil, leagueRank = 0,
    history = {}, lastChartScore = nil, lastChartAt = os.clock(),
}

function LB.Refresh()
    local now = os.clock()
    if #cachedIds == 0 or (now - lastIdScan) >= 20 then
        lastIdScan = now; cachedIds = CollectCleanBoardIds()
    end

    local sRank, sScore = QueryBoardRaw("NightSledGates")
    local sId = "NightSledGates"
    if not sRank and sScore == 0 then
        for _, id in ipairs(cachedIds) do
            local low = id:lower()
            if low:find("sled") or low:find("smash") then
                local r, s = QueryBoardRaw(id)
                if r or s > 0 then sRank, sScore, sId = r, s, id; break end
            end
        end
    end
    LB.smashedId = sId

    if sRank then
        if LB.startRank == nil then LB.startRank = sRank end
        if LB.lastRank and sRank ~= LB.lastRank then LB.rankDelta = LB.lastRank - sRank end
        LB.lastRank = sRank; LB.smashedRank = sRank
    end

    if sScore and sScore > 0 then
        if LB.startScore == nil then LB.startScore = sScore; LB.lastChartScore = sScore end
        if LB.lastScore and sScore > LB.lastScore then
            LB.scoreDelta = sScore - LB.lastScore
            LB.realSamples[#LB.realSamples + 1] = { t = now, s = sScore }
            while #LB.realSamples > 2 and (now - LB.realSamples[1].t) > 3600 do table.remove(LB.realSamples, 1) end
        end
        LB.lastScore = sScore; LB.smashedScore = sScore
    end

    if #LB.realSamples >= 2 then
        local first, last = LB.realSamples[1], LB.realSamples[#LB.realSamples]
        local dt, ds = last.t - first.t, last.s - first.s
        if dt >= 30 and ds > 0 then LB.perHour = (ds / dt) * 3600 end
    elseif LB.startScore and LB.smashedScore > LB.startScore then
        local elapsed = now - K.startTime
        LB.perHour = elapsed >= 90 and (((LB.smashedScore - LB.startScore) / elapsed) * 3600) or nil
    else
        LB.perHour = nil
    end

    local rFound = false
    for _, id in ipairs(cachedIds) do
        local low = id:lower()
        if low:find("roll") and not low:find("sled") then
            local r, s = QueryBoardRaw(id)
            if r or s > 0 then LB.rollsId, LB.rollsRank, LB.rollsScore, rFound = id, r or 0, s or 0, true; break end
        end
    end
    if not rFound then LB.rollsRank, LB.rollsScore = 0, 0 end

    local lFound = false
    for _, id in ipairs(cachedIds) do
        if id:lower():find("league") then
            local r = QueryBoardRaw(id)
            if r and r > 0 then LB.leagueId, LB.leagueRank, lFound = id, r, true; break end
        end
    end
    if not lFound then LB.leagueRank = 0 end
end

function LB.SampleChart()
    local now = os.clock()
    if now - LB.lastChartAt < 60 then return end
    LB.lastChartAt = now
    if not LB.lastChartScore then LB.lastChartScore = LB.smashedScore; return end
    local gain = math.max(0, (LB.smashedScore or 0) - LB.lastChartScore)
    LB.lastChartScore = LB.smashedScore or LB.lastChartScore
    LB.history[#LB.history + 1] = gain
    if #LB.history > 20 then table.remove(LB.history, 1) end
end

-- ============================================================
-- 3. AUTO ROLL & SMART ALL DICE (ĐỢI HẾT MỚI DÙNG TIẾP)
-- ============================================================
local Dice = {
    learnedBuffKey = {}, learnedGuiName = {}, nextTry = {},
    megaWaitingRoll = false, megaUsedAtRoll = 0, megaUsedAtTime = 0,
    autoBuySynced = false,
}

local TIMED_DICE = {
    { id = "Icey Dice V3", label = "ICE", remotes = { "LuckyDice_Consume_V3", "WJ_ApplyBulk" }, match = { "icey dice", "iceydice", "icy dice", "icydice", "roll speed" }, exclude = { "mega", "giga" }, fallbackCooldown = 58 },
    { id = "Icey Dice", label = "ICE", remotes = { "LuckyDice_Consume_V3", "WJ_ApplyBulk" }, match = { "icey dice", "iceydice", "icy dice", "icydice", "roll speed" }, exclude = { "mega", "giga" }, fallbackCooldown = 58 },
    { id = "Lucky Dice III V3", label = "LD3", remotes = { "LuckyDice_Consume_V3", "WJ_ApplyBulk" }, match = { "lucky dice iii", "luckydiceiii", "lucky dice 3" }, exclude = { "mega", "giga" }, fallbackCooldown = 290 },
    { id = "Lucky Dice III", label = "LD3", remotes = { "LuckyDice_Consume_V3", "WJ_ApplyBulk" }, match = { "lucky dice iii", "luckydiceiii", "lucky dice 3" }, exclude = { "mega", "giga" }, fallbackCooldown = 290 },
    { id = "Lucky Dice II V3", label = "LD2", remotes = { "LuckyDice_Consume_V3", "WJ_ApplyBulk" }, match = { "lucky dice ii", "luckydiceii", "lucky dice 2" }, exclude = { "iii", " 3", "dice3", "mega", "giga", "icey" }, fallbackCooldown = 290 },
    { id = "Lucky Dice V3", label = "LD1", remotes = { "LuckyDice_Consume_V3", "WJ_ApplyBulk" }, match = { "lucky dice v3", "lucky dice" }, exclude = { "iii", "ii", " 3", "dice3", "mega", "giga", "2", "icey" }, fallbackCooldown = 290 },
}
local MEGA_DICE = {
    { id = "Mega Lucky Dice II V3", label = "MLD2", remotes = { "WJ_ApplyBulk", "LuckyDice_ConsumeMega_V3" }, match = { "mega lucky dice ii", "mega lucky dice 2", "megaluckydiceii" }, exclude = { "iii", " 3", "dice3", "giga" } },
    { id = "Mega Lucky Dice V3", label = "MLD1", remotes = { "LuckyDice_ConsumeMega_V3", "WJ_ApplyBulk" }, match = { "mega lucky dice" }, exclude = { "iii", "ii", "2", " 3", "dice3", "giga" } },
}
local RESCUE_MITTENS = {
    { id = "Rescue Mittens", label = "RMIT", remotes = { "LuckyDice_Consume_V3", "WJ_ApplyBulk" }, match = { "rescue mitten", "rescuemitten", "mitten" }, exclude = { "ghost" }, fallbackCooldown = 290 },
    { id = "Rescue Mitten", label = "RMIT", remotes = { "LuckyDice_Consume_V3", "WJ_ApplyBulk" }, match = { "rescue mitten", "rescuemitten", "mitten" }, exclude = { "ghost" }, fallbackCooldown = 290 },
    { id = "Ghost Mittens", label = "GMIT", remotes = { "LuckyDice_Consume_V3", "WJ_ApplyBulk" }, match = { "ghost mitten", "ghostmitten" }, exclude = {}, fallbackCooldown = 290 },
    { id = "Ghost Mitten", label = "GMIT", remotes = { "LuckyDice_Consume_V3", "WJ_ApplyBulk" }, match = { "ghost mitten", "ghostmitten" }, exclude = {}, fallbackCooldown = 290 },
}

local function textMatchesEntry(str, entry)
    local low = tostring(str or ""):lower()
    if entry.exclude then for _, ex in ipairs(entry.exclude) do if low:find(ex, 1, true) then return false end end end
    for _, pat in ipairs(entry.match) do if low:find(pat, 1, true) then return true end end
    return false
end

local function readBuffRemainingValue(val)
    local serverNow = 0
    pcall(function() serverNow = workspace:GetServerTimeNow() end)
    if type(val) == "number" then return val > 1e9 and math.max(0, val - serverNow) or math.max(0, val)
    elseif type(val) == "table" then
        local rem = tonumber(val.remaining or val.Remaining or val.TimeLeft or val.timeLeft or val.Duration or val.duration)
        if rem then return math.max(0, rem) end
        local exp = tonumber(val.ExpiresAt or val.expiresAt or val.EndTime or val.endTime)
        if exp and exp > 1e9 then return math.max(0, exp - serverNow) end
        local cnt = tonumber(val.Amount or val.amount or val.Count or val.count or val.Stacks)
        if cnt and cnt > 0 then return cnt end
    elseif val == true then return 1 end
    return 0
end

local function snapshotBuffs()
    local saveSnap, guiSnap = {}, {}
    local data = safeGetSave()
    local buffs = data and data.Buffs
    if type(buffs) == "table" then for k, v in pairs(buffs) do saveSnap[tostring(k)] = readBuffRemainingValue(v) end end
    local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local main = pg and pg:FindFirstChild("Main")
    local boosts = main and main:FindFirstChild("Boosts")
    if boosts then
        for _, child in ipairs(boosts:GetChildren()) do
            if child:IsA("GuiObject") and child.Visible then
                local tl = child:FindFirstChild("TimeLeft", true)
                guiSnap[child.Name] = (tl and tl:IsA("TextLabel") and tl.Visible) and (parseCountdown(tl.Text) or 1) or 1
            end
        end
    end
    return saveSnap, guiSnap
end

function Dice.GetActiveRemaining(entry)
    local data = safeGetSave()
    local buffs = data and data.Buffs
    local learnedKey = Dice.learnedBuffKey[entry.id]
    if learnedKey and type(buffs) == "table" and buffs[learnedKey] ~= nil then
        local rem = readBuffRemainingValue(buffs[learnedKey])
        if rem > 0 then return true, rem end
    end
    local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local main = pg and pg:FindFirstChild("Main")
    local boosts = main and main:FindFirstChild("Boosts")
    local learnedGui = Dice.learnedGuiName[entry.id]
    if learnedGui and boosts then
        local node = boosts:FindFirstChild(learnedGui)
        if node and node:IsA("GuiObject") and node.Visible then
            local tl = node:FindFirstChild("TimeLeft", true)
            if tl and tl:IsA("TextLabel") and tl.Visible then
                local secs = parseCountdown(tl.Text)
                if secs and secs > 0 then return true, secs end
            else return true, 1 end
        end
    end
    if type(buffs) == "table" then
        for k, v in pairs(buffs) do
            if textMatchesEntry(k, entry) then
                local rem = readBuffRemainingValue(v)
                if rem > 0 then Dice.learnedBuffKey[entry.id] = k; return true, rem end
            end
        end
    end
    if boosts then
        for _, child in ipairs(boosts:GetChildren()) do
            if child:IsA("GuiObject") and child.Visible and textMatchesEntry(child.Name, entry) then
                local tl = child:FindFirstChild("TimeLeft", true)
                if tl and tl:IsA("TextLabel") and tl.Visible then
                    local secs = parseCountdown(tl.Text)
                    if secs and secs > 0 then Dice.learnedGuiName[entry.id] = child.Name; return true, secs end
                else Dice.learnedGuiName[entry.id] = child.Name; return true, 1 end
            end
        end
    end
    return false, 0
end

local function consumeDiceEntry(entry)
    local before = inventoryAmount(entry.id)
    if before < 1 then return false, "empty" end
    local snapSaveBefore, snapGuiBefore = snapshotBuffs()
    for _, rName in ipairs(entry.remotes) do
        local remote = netRemote(rName)
        if remote then
            if remote:IsA("RemoteFunction") then pcall(remote.InvokeServer, remote, entry.id, 1)
            else pcall(remote.FireServer, remote, entry.id, 1) end
            local t0, after = os_clock(), before
            repeat
                task_wait(0.1)
                if not alive() then return false, "stopped" end
                after = inventoryAmount(entry.id)
            until after < before or (os_clock() - t0) >= 1.0
            if after < before then
                K.stats.DiceUsed += 1
                task_wait(0.15)
                if not alive() then return true, "consumed" end
                local snapSaveAfter, snapGuiAfter = snapshotBuffs()
                local learned = false
                for k, v in pairs(snapSaveAfter) do
                    local kl = string_lower(k)
                    if v > (snapSaveBefore[k] or 0) and (kl:find("dice", 1, true) or kl:find("luck", 1, true) or kl:find("icey", 1, true) or kl:find("roll", 1, true) or kl:find("mitten", 1, true) or kl:find("rescue", 1, true) or kl:find("ghost", 1, true)) then
                        Dice.learnedBuffKey[entry.id] = k; learned = true; break
                    end
                end
                for gName, secs in pairs(snapGuiAfter) do
                    local gl = string_lower(gName)
                    if secs > (snapGuiBefore[gName] or 0) and (gl:find("dice", 1, true) or gl:find("luck", 1, true) or gl:find("icey", 1, true) or gl:find("roll", 1, true) or gl:find("mitten", 1, true) or gl:find("rescue", 1, true) or gl:find("ghost", 1, true)) then
                        Dice.learnedGuiName[entry.id] = gName; learned = true; break
                    end
                end
                return true, learned and "learned" or "consumed"
            end
        end
    end
    return false, "rejected"
end

local diceActiveParts = {}
local diceShownLabels = {}
function Dice.Pass()
    local useDice = cfg.AutoSmartDice == true
    local useMittens = cfg.AutoUseRescueMittens ~= false
    if not (K.farming and (useDice or useMittens)) then return end
    if not (inEvent() or inNightSled()) then return end
    if useDice and cfg.AutoBuyDice and not Dice.autoBuySynced and inEvent() then
        local ok, res = invokeCustom("ChristmasRng_AutoDiceBuy", true)
        if ok and res == true then Dice.autoBuySynced = true end
    end
    local now = os_clock()
    local refreshAt = math_max(1, tonumber(cfg.TimedDiceRefreshAt) or 2)
    table_clear(diceActiveParts)
    table_clear(diceShownLabels)

    if useDice then
        for _, entry in ipairs(TIMED_DICE) do
            if cfg.UseTimedDice and cfg.UseTimedDice[entry.id] then
                local active, rem = Dice.GetActiveRemaining(entry)
                if active and rem > refreshAt then
                    if not diceShownLabels[entry.label] then
                        diceShownLabels[entry.label] = true
                        diceActiveParts[#diceActiveParts + 1] = string_format("%s:%ds", entry.label, math_floor(rem))
                    end
                elseif not diceShownLabels[entry.label] and now >= (Dice.nextTry[entry.id] or 0) and inventoryAmount(entry.id) >= 1 then
                    local ok, mode = consumeDiceEntry(entry)
                    if ok then
                        if mode == "learned" or Dice.learnedBuffKey[entry.id] or Dice.learnedGuiName[entry.id] then
                            Dice.nextTry[entry.id] = os_clock() + 3
                        else
                            Dice.nextTry[entry.id] = os_clock() + (entry.fallbackCooldown or 290)
                        end
                        if not diceShownLabels[entry.label] then
                            diceShownLabels[entry.label] = true
                            diceActiveParts[#diceActiveParts + 1] = entry.label .. ":ON"
                        end
                    else
                        Dice.nextTry[entry.id] = os_clock() + 5
                    end
                end
            end
        end
    end

    if useMittens then
        for _, entry in ipairs(RESCUE_MITTENS) do
            local active, rem = Dice.GetActiveRemaining(entry)
            if active and rem > refreshAt then
                if not diceShownLabels[entry.label] then
                    diceShownLabels[entry.label] = true
                    diceActiveParts[#diceActiveParts + 1] = string_format("%s:%ds", entry.label, math_floor(rem))
                end
            elseif not diceShownLabels[entry.label] and now >= (Dice.nextTry[entry.id] or 0) and inventoryAmount(entry.id) >= 1 then
                local ok, mode = consumeDiceEntry(entry)
                if ok then
                    if mode == "learned" or Dice.learnedBuffKey[entry.id] or Dice.learnedGuiName[entry.id] then
                        Dice.nextTry[entry.id] = os_clock() + 3
                    else
                        Dice.nextTry[entry.id] = os_clock() + (entry.fallbackCooldown or 290)
                    end
                    if not diceShownLabels[entry.label] then
                        diceShownLabels[entry.label] = true
                        diceActiveParts[#diceActiveParts + 1] = entry.label .. ":ON"
                    end
                else
                    Dice.nextTry[entry.id] = os_clock() + 5
                end
            end
        end
    end

    if useDice then
        local anyMegaActive = false
        for _, entry in ipairs(MEGA_DICE) do
            if Dice.GetActiveRemaining(entry) then anyMegaActive = true; diceActiveParts[#diceActiveParts + 1] = entry.label .. ":ACT"; break end
        end
        if Dice.megaWaitingRoll then
            if (K.stats.Rolls > Dice.megaUsedAtRoll and not anyMegaActive) or ((now - Dice.megaUsedAtTime) > 8 and not anyMegaActive) then
                Dice.megaWaitingRoll = false
            end
        end
        if not anyMegaActive and not Dice.megaWaitingRoll and cfg.AutoRoll then
            for _, entry in ipairs(MEGA_DICE) do
                if cfg.UseMegaDice and cfg.UseMegaDice[entry.id] and now >= (Dice.nextTry[entry.id] or 0) and inventoryAmount(entry.id) >= 1 then
                    if consumeDiceEntry(entry) then
                        Dice.megaWaitingRoll = true; Dice.megaUsedAtRoll = K.stats.Rolls; Dice.megaUsedAtTime = os_clock()
                        Dice.nextTry[entry.id] = os_clock() + 0.5; diceActiveParts[#diceActiveParts + 1] = entry.label .. ":USE"; break
                    else
                        Dice.nextTry[entry.id] = os_clock() + 4
                    end
                end
            end
        end
    end
    K.stats.DiceStatus = #diceActiveParts > 0 and table_concat(diceActiveParts, " ") or "Idle"
end

local function startRollWorkers()
    local workerCount = math_clamp(math_floor(tonumber(cfg.LobbyRollThreads) or 6), 1, 12)
    for idx = 1, workerCount do
        task_spawn(function()
            local cachedTickRemote = nil
            while alive() do
                if K.farming and cfg.AutoRoll then
                    local inSled, inEv = inNightSled(), inEvent()
                    local allow = (inEv and idx <= cfg.LobbyRollThreads)
                        or (inSled and cfg.AutoRollInMinigames and idx <= cfg.MinigameRollThreads)
                    if allow then
                        if not cachedTickRemote or not cachedTickRemote.Parent then
                            cachedTickRemote = netRemote("QW_Tick")
                        end
                        local ok, success = false, false
                        if cachedTickRemote then
                            if cachedTickRemote:IsA("RemoteFunction") then
                                ok, success = pcall(cachedTickRemote.InvokeServer, cachedTickRemote)
                            else
                                ok, success = pcall(cachedTickRemote.FireServer, cachedTickRemote)
                            end
                        end
                        if ok and success then
                            K.stats.Rolls += 1
                            local delaySec = tonumber(cfg.RollDelay) or 0
                            if delaySec > 0 then task_wait(delaySec) else task_wait() end
                        else
                            task_wait(inSled and 0.12 or 0.1)
                        end
                    else
                        task_wait(0.4)
                    end
                else
                    task_wait(0.5)
                end
            end
        end)
    end
end

-- ============================================================
-- 4. LÕI PHI XE NIGHT 1 TỐI ƯU TỐC ĐỘ TỐI ĐA
-- ============================================================
local Sled = {
    entering = false, purchasePending = false, purchasePendingSince = 0,
    upgradeBlocked = {}, upgradeNext = 0, buyBlocked = 0, buySkipped = {},
    equipNext = 0, equipLastTarget = nil, equipLastTry = 0,
    autoRideOn = false, autoRideClickCooldown = 0, autoRideClickTries = 0,
    justFinishedRun = false, runFinishedAt = 0,
    actualNight = nil, nightMismatchTries = 0, lastSummaryNight = nil, highNightResetNext = 0,
    cachedAutoRideBtn = nil, cachedAutoRideMode = nil, autoRideRescanAt = 0,
    cachedOkayBtn = nil, summaryCloseTries = 0,
    cachedLevelLabel = nil, levelRescanAt = 0,
    selectorNext = 0, selectorBusy = false, sawRun = false, sawRaidActive = false, deckEnterNext = 0, selectorOpenNext = 0,
    startStuckCount = 0, yesStuckCount = 0, launchLockUntil = 0, nextStartClickAt = 0, nextYesClickAt = 0, upgradeDismissNext = 0,
    raidInactiveSince = nil, crashBannerSeenAt = nil, stuckReturnTries = 0, stuckReturnNext = 0, liveNightScanNext = 0,
    cachedGlide = nil, cachedRaid = nil, cachedRaidState = nil,
    origSledSpeeds = {}, origSpeedPatches = setmetatable({}, { __mode = "k" }),
    staticSpeedAppliedFor = 0, lastSpeedApplied = 0, lastSpeedShown = 0,
    lastBoost = 0, boostCount = 0, lastLaneStr = nil, lastBoostShown = -1,
    evilSeen = false, evilEndsAt = 0, evilLeaveNext = 0,
}

local SLED_UPGRADES = {
    NightSledSpeed = "Extra Power", NightSledLaunch = "Starting Team", NightSledSeats = "Team Power",
    NightSledCoinGain = "More Ride Coins", NightSledXP = "More Sled XP", NightSledRaidClock = "Reservoir Tank",
    NightSledRaidBoost = "Longer Boost", NightSledRaidSanta = "Snowman Smasher", NightSledRaidChest = "Bigger Chest",
}
local SLEDS = {
    { Id = "Classic", Name = "Classic", Level = 1, Price = 0 },
    { Id = "CandyCane", Name = "Candy Cane Runner", Level = 3, Price = 5000 },
    { Id = "Toboggan", Name = "Toboggan", Level = 5, Price = 50000 },
    { Id = "Gingerbread", Name = "Gingerbread Cruiser", Level = 10, Price = 500000 },
    { Id = "Present", Name = "Present Box Racer", Level = 15, Price = 3000000 },
    { Id = "Bobsled", Name = "Alpine Sleigh", Level = 22, Price = 15000000 },
    { Id = "Crystal", Name = "Snowman Sled", Level = 32, Price = 75000000 },
    { Id = "Coffin", Name = "Elf Sleigh", Level = 45, Price = 300000000 },
    { Id = "Rocket", Name = "North Pole Express", Level = 60, Price = 1000000000 },
    { Id = "Krampus", Name = "Reindeer Sleigh", Level = 75, Price = 7500000000 },
    { Id = "Firework", Name = "Santa's Sleigh", Level = 100, Price = 25000000000 },
    { Id = "Aurora", Name = "Royal Christmas Sleigh", Level = 125, Price = 85000000000 },
}

function Sled.EnterEvent()
    if inEvent() then return true end
    if inNightSled() or Sled.entering then return false end
    local I = Instancing()
    if not (I and type(I.Enter) == "function") then return false end
    Sled.entering = true
    local okCall, ok = pcall(sledCall, I.Enter, EVENT_ID)
    if not okCall or not ok then Sled.entering = false; return false end
    local t = os_clock()
    while os_clock() - t < 10 and not inEvent() and alive() do task_wait(0.15) end
    Sled.entering = false
    return inEvent()
end

local function isGuiNodeVisibleOnScreen(obj)
    if not (obj and obj.Parent) then return false end
    local cur = obj
    while cur do
        if cur:IsA("ScreenGui") then
            return cur.Enabled == true
        elseif cur:IsA("GuiObject") then
            if cur.Visible == false then return false end
        end
        cur = cur.Parent
    end
    return false
end

local UPGRADE_TAB_NAMES = { "NightSledUpgrades", "SledUpgrades", "EventUpgrades", "SledShop", "NightSledShop" }

function Sled.DismissUpgradeWindow()
    if cfg.AntiUpgradeWindow == false then return false end
    local dismissed = false
    local Tabs = rmod("TabController", "Library", "Client", "TabController")
    if Tabs and type(Tabs.IsOpen) == "function" and type(Tabs.CloseTab) == "function" then
        for i = 1, #UPGRADE_TAB_NAMES do
            local okU, openU = sledCall(Tabs.IsOpen, UPGRADE_TAB_NAMES[i])
            if okU and openU then
                sledCall(Tabs.CloseTab)
                dismissed = true
                break
            end
        end
    end
    local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    if pg then
        for i = 1, #UPGRADE_TAB_NAMES do
            local ug = pg:FindFirstChild(UPGRADE_TAB_NAMES[i])
            if ug and ug:IsA("ScreenGui") and ug.Enabled then
                pcall(function() ug.Enabled = false end)
                dismissed = true
            end
        end
    end
    return dismissed
end

function Sled.CloseSummary()
    local closed = false
    local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local sumGui = pg and pg:FindFirstChild("NightSledSummary")
    -- Đọc số Night trên NightSledSummary TRƯỚC khi CloseTab đóng nó (để AutoResetHighNight luôn bắt chính xác Night 3,819!)
    if sumGui and sumGui:IsA("ScreenGui") and sumGui.Enabled then
        for _, obj in ipairs(sumGui:GetDescendants()) do
            if obj:IsA("TextLabel") then
                local rawN = tostring(obj.Text or ""):match("Night%s+([%d,]+)")
                if rawN then
                    local numN = tonumber((rawN:gsub(",", "")))
                    if numN and numN >= 1 then
                        Sled.lastSummaryNight = numN
                        Sled.actualNight = numN
                    end
                end
            end
        end
    end

    local Tabs = rmod("TabController", "Library", "Client", "TabController")
    if Tabs and type(Tabs.IsOpen) == "function" and type(Tabs.CloseTab) == "function" then
        local ok, open = sledCall(Tabs.IsOpen, "NightSledSummary")
        if ok and open then
            sledCall(Tabs.CloseTab)
            closed = true
        end
    end
    if cfg.AntiUpgradeWindow ~= false and Sled.DismissUpgradeWindow() then
        closed = true
    end

    if pg then
        if sumGui and sumGui:IsA("ScreenGui") and sumGui.Enabled then
            local btn = Sled.cachedOkayBtn
            if not (btn and btn.Parent and btn:IsDescendantOf(sumGui)) then
                btn = nil
                for _, obj in ipairs(sumGui:GetDescendants()) do
                    if obj:IsA("GuiButton") then
                        local nameLow = string_lower(obj.Name)
                        local txtLow = obj:IsA("TextButton") and string_lower(tostring(obj.Text or "")) or ""
                        if txtLow == "" then
                            local tl = obj:FindFirstChildWhichIsA("TextLabel", true)
                            if tl then txtLow = string_lower(tostring(tl.Text or "")) end
                        end
                        if txtLow:find("okay", 1, true) or txtLow == "ok" or nameLow == "ok" or nameLow == "okay" or nameLow == "close" then
                            btn = obj
                            Sled.cachedOkayBtn = obj
                            break
                        end
                    end
                end
            end
            if btn and btn.Visible and btn.Active and isGuiNodeVisibleOnScreen(btn) then
                Sled.summaryCloseTries = (Sled.summaryCloseTries or 0) + 1
                if clickActionBtn(btn, Sled.summaryCloseTries) then
                    closed = true
                end
            end
        else
            Sled.summaryCloseTries = 0
        end
    end
    return closed
end

function Sled.EnforceSelectedNight()
    if not K.farming then return end
    if os_clock() < (Sled.launchLockUntil or 0) then return end
    local SledNight = rmod("SledNightSelector", "Library", "Client", "ChristmasRngCmds", "SledNight")
    if SledNight and type(SledNight.Night) == "function" and type(SledNight.SetNight) == "function" then
        local okC, cur = sledCall(SledNight.Night)
        if okC and tonumber(cur) then
            Sled.actualNight = tonumber(cur)
            if Sled.actualNight ~= cfg.SelectedNight then
                sledCall(SledNight.SetNight, cfg.SelectedNight)
                local okC2, cur2 = sledCall(SledNight.Night)
                if okC2 and tonumber(cur2) then Sled.actualNight = tonumber(cur2) end
            end
        end
    end
end

local function readAutoRideButtonState(btn, mode)
    if not (btn and btn.Parent and btn.Visible) then return false, nil end
    if mode == "name" then
        local allTxt = ""
        for _, d in ipairs(btn:GetDescendants()) do
            if d:IsA("TextLabel") or d:IsA("TextButton") then
                allTxt = allTxt .. " " .. string_lower(tostring(d.Text or ""))
            end
        end
        return true, (allTxt:find("on", 1, true) ~= nil) and (allTxt:find("off", 1, true) == nil)
    end
    local txt = ""
    if btn:IsA("TextButton") then
        txt = string_lower(tostring(btn.Text or ""))
    end
    if not txt:find("auto%s*ride") then
        for _, d in ipairs(btn:GetDescendants()) do
            if d:IsA("TextLabel") or d:IsA("TextButton") then
                local dt = string_lower(tostring(d.Text or ""))
                if dt:find("auto%s*ride") then txt = dt; break end
            end
        end
    end
    if txt:find("on", 1, true) and not txt:find("off", 1, true) then
        return true, true
    elseif txt:find("off", 1, true) then
        return true, false
    end
    local root = btn.Parent or btn
    local chk = root:FindFirstChild("Check", true) or root:FindFirstChild("Checkmark", true)
    return true, (chk and chk:IsA("GuiObject") and chk.Visible == true) or false
end

function Sled.CheckInGameAutoRide()
    local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local foundBtn, isOn = nil, nil
    if pg then
        local cached = Sled.cachedAutoRideBtn
        if cached and cached.Parent and cached:IsDescendantOf(pg) then
            local okVis, state = readAutoRideButtonState(cached, Sled.cachedAutoRideMode)
            if okVis then
                foundBtn, isOn = cached, state
            end
        else
            Sled.cachedAutoRideBtn = nil
            Sled.cachedAutoRideMode = nil
        end

        local now = os_clock()
        if not foundBtn and now >= Sled.autoRideRescanAt then
            Sled.autoRideRescanAt = now + 2.0
            for _, obj in ipairs(pg:GetDescendants()) do
                if obj:IsA("TextLabel") or obj:IsA("TextButton") then
                    local txt = string_lower(tostring(obj.Text or ""))
                    if txt:find("auto%s*ride") then
                        local btn = obj:IsA("GuiButton") and obj or obj:FindFirstAncestorWhichIsA("GuiButton")
                        if not btn and obj.Parent then btn = obj.Parent:FindFirstChildWhichIsA("GuiButton") end
                        if btn and btn.Visible then
                            foundBtn = btn
                            Sled.cachedAutoRideBtn = btn
                            Sled.cachedAutoRideMode = "text"
                            if txt:find("on", 1, true) and not txt:find("off", 1, true) then isOn = true
                            elseif txt:find("off", 1, true) then isOn = false
                            else
                                local root = btn.Parent or btn
                                local chk = root:FindFirstChild("Check", true) or root:FindFirstChild("Checkmark", true)
                                isOn = (chk and chk:IsA("GuiObject") and chk.Visible == true) or false
                            end
                            break
                        end
                    end
                elseif obj:IsA("GuiButton") and obj.Visible and string_lower(obj.Name):find("autoride", 1, true) then
                    foundBtn = obj
                    Sled.cachedAutoRideBtn = obj
                    Sled.cachedAutoRideMode = "name"
                    local _, state = readAutoRideButtonState(obj, "name")
                    isOn = state
                    break
                end
            end
        end
    end
    if foundBtn then
        Sled.autoRideOn = (isOn == true)
        K.stats.AutoRideState = Sled.autoRideOn and "ON" or "OFF"
        local wantOn = (cfg.UseInGameAutoRide == true)
        if Sled.autoRideOn == wantOn then
            Sled.autoRideClickTries = 0
        elseif K.farming and os_clock() >= Sled.autoRideClickCooldown then
            Sled.autoRideClickTries = (Sled.autoRideClickTries or 0) + 1
            Sled.autoRideClickCooldown = os_clock() + 2.0
            -- Thử gọi API module trực tiếp nếu có trước khi bấm nút UI (1 lần duy nhất, không toggle kép)
            local SledNight = rmod("SledNightSelector", "Library", "Client", "ChristmasRngCmds", "SledNight")
            if SledNight and type(SledNight.SetAutoRide) == "function" then
                pcall(sledCall, SledNight.SetAutoRide, wantOn)
            end
            clickToggleBtn(foundBtn, Sled.autoRideClickTries >= 3)
        end
    else
        K.stats.AutoRideState = Sled.autoRideOn and "ON" or "--"
    end
end

function Sled.ReadLevel()
    local Run = rmod("NightSledRunState", "Library", "Client", "NightSledCmds", "Run")
    if Run and type(Run.State) == "function" then
        local ok, st = sledCall(Run.State)
        if ok and type(st) == "table" then
            local lv = tonumber(st.Level or st.SledLevel or st.level)
            if lv and lv > 0 then return lv end
        end
    end
    local cachedLbl = Sled.cachedLevelLabel
    if cachedLbl and cachedLbl.Parent then
        local lv = tostring(cachedLbl.Text or ""):match("Sled Level%s+(%d+)")
        if lv then return tonumber(lv) end
    else
        Sled.cachedLevelLabel = nil
    end
    local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    if not pg then return nil end
    local inst = pg:FindFirstChild("_INSTANCES")
    local root = inst and inst:FindFirstChild("NightSledLevel")
    if not root then
        local now = os_clock()
        if now < Sled.levelRescanAt then return nil end
        Sled.levelRescanAt = now + 5.0
        root = pg
    end
    for _, obj in ipairs(root:GetDescendants()) do
        if obj:IsA("TextLabel") or obj:IsA("TextButton") then
            local lv = tostring(obj.Text or ""):match("Sled Level%s+(%d+)")
            if lv then
                Sled.cachedLevelLabel = obj
                return tonumber(lv)
            end
        end
    end
    return nil
end

function Sled.OwnedInSave(sledId)
    if Sled.buySkipped[sledId] then return true end
    local Run = rmod("NightSledRunState", "Library", "Client", "NightSledCmds", "Run")
    if Run and type(Run.State) == "function" then
        local ok, st = sledCall(Run.State)
        if ok and type(st) == "table" and type(st.Sleds) == "table" then
            for k, v in pairs(st.Sleds) do
                if k == sledId or v == sledId then
                    Sled.buySkipped[sledId] = true
                    return true
                end
            end
        end
    end
    local data = safeGetSave()
    if type(data) ~= "table" then return false end
    local visited = 0
    local function scan(node, depth, ctx)
        if type(node) ~= "table" or depth > 8 then return false end
        for k, v in pairs(node) do
            visited += 1; if visited > 6000 then return false end
            local kt = tostring(k)
            local nextCtx = ctx or string_lower(kt):find("sled", 1, true) ~= nil
            if kt == sledId then
                if v == true or (type(v) == "number" and v > 0) then return true end
                if type(v) == "table" and (v.Owned or v.owned or v.Purchased or v.purchased) then return true end
            end
            if nextCtx and type(v) == "string" and v == sledId then return true end
            if type(v) == "table" and scan(v, depth + 1, nextCtx) then return true end
        end
        return false
    end
    local owned = scan(data, 0, false)
    if owned then Sled.buySkipped[sledId] = true end
    return owned
end

function Sled.NextToBuy()
    for i = 2, #SLEDS do
        local s = SLEDS[i]
        if not Sled.buySkipped[s.Id] and not Sled.OwnedInSave(s.Id) then return i, s end
    end
    return nil, nil
end

function Sled.AutoEquipBest()
    if not (K.farming and cfg.AutoEquipBestSled) or not inEvent() or inNightSled() then return end
    if os_clock() < Sled.equipNext then return end
    local Merchant = rmod("SledMerchantEquip", "Library", "Client", "NightSledCmds", "SledMerchant")
    local Run = rmod("NightSledRunState", "Library", "Client", "NightSledCmds", "Run")
    local SledData = rmod("NightSledData", "Library", "Util", "NightSledSleds")
    local NType = rmod("NightSledTypeEquip", "Library", "Types", "NightSled")
    if not (Run and type(Run.State) == "function" and SledData and type(SledData.Get) == "function" and NType and type(NType.NET) == "table") then
        Sled.equipNext = os_clock() + 8; return
    end
    local okS, rState = sledCall(Run.State)
    if not okS or type(rState) ~= "table" or type(rState.Sleds) ~= "table" then Sled.equipNext = os_clock() + 4; return end
    local bestId, bestInfo, bestSpd, seen = nil, nil, -math_huge, {}
    for _, sid in pairs(rState.Sleds) do
        if type(sid) == "string" and not seen[sid] then
            seen[sid] = true
            local okI, info = sledCall(SledData.Get, sid)
            local spd = okI and type(info) == "table" and tonumber(Sled.origSledSpeeds[sid] or info.Speed) or nil
            if spd and spd > bestSpd then bestId, bestInfo, bestSpd = (info.Id or sid), info, spd end
        end
    end
    if not bestId or rState.Sled == bestId then Sled.equipLastTarget = nil; Sled.equipNext = os_clock() + 5; return end
    if Sled.equipLastTarget == bestId and os_clock() - Sled.equipLastTry < 12 then Sled.equipNext = Sled.equipLastTry + 12; return end
    local act = NType.NET.EquipSled
    if type(act) ~= "string" or act == "" then Sled.equipNext = os_clock() + 12; return end
    Sled.equipLastTarget = bestId; Sled.equipLastTry = os_clock()
    local okE, res
    local getUps = (debug and type(debug.getupvalues) == "function" and debug.getupvalues)
        or (type(getupvalues) == "function" and getupvalues)
        or nil
    if Merchant and type(Merchant.Bind) == "function" and type(getUps) == "function" then
        local okU, ups = pcall(getUps, Merchant.Bind)
        local ctx = okU and type(ups) == "table" and ups[1] or nil
        if type(ctx) == "table" and type(ctx.InvokeCustom) == "function" and ctx.instanceID == EVENT_ID then
            okE, res = sledCall(ctx.InvokeCustom, ctx, act, bestInfo.Id or bestId)
        end
    end
    if not okE then
        local prevId = getIdentity()
        setIdentity(2)
        okE, res = invokeCustom(act, bestInfo.Id or bestId)
        setIdentity(prevId)
    end
    if okE and res == true then K.stats.SledStatus = "Equipped: " .. tostring(bestInfo.DisplayName or bestId); Sled.equipLastTarget = nil end
    Sled.equipNext = os_clock() + 4
end

function Sled.UpgradePass()
    if not (K.farming and cfg.AutoBuySledUpgrades) or not inEvent() or inNightSled() or Sled.purchasePending then return end
    if os_clock() < Sled.upgradeNext then return end
    if cfg.AutoBuyNextSled and os_clock() >= Sled.buyBlocked then
        local _, nxt = Sled.NextToBuy()
        local lv = Sled.ReadLevel()
        if nxt and lv and lv >= nxt.Level and balance() >= nxt.Price then
            Sled.purchasePending = true; Sled.purchasePendingSince = os_clock()
            task_spawn(Sled.BuyPass)
            return
        end
    end
    local remote = netRemote("EventUpgrades: Purchase")
    if not (remote and remote:IsA("RemoteFunction")) then Sled.upgradeNext = os_clock() + 8; return end
    local bought = 0
    local maxBatch = 5
    for _ = 1, maxBatch do
        if not (alive() and K.farming) or inNightSled() or Sled.purchasePending then break end
        local boughtOne = false
        local seen = {}
        for _, id in ipairs(cfg.SledUpgradePriority or {}) do
            if SLED_UPGRADES[id] and not seen[id] then
                seen[id] = true
                if (Sled.upgradeBlocked[id] or 0) <= os_clock() then
                    local before = balance()
                    local ok, res, detail = sledCall(remote.InvokeServer, remote, id)
                    local after = balance()
                    if ok and res == nil and after >= before then task_wait(0.08); after = balance() end
                    local msg = type(res) == "table" and (res.Message or res.message or res.Error or res.error or res.Reason) or res
                    local txt = string_lower(tostring(detail or "") .. " " .. tostring(msg or ""))
                    local maxed = txt:find("max", 1, true) or txt:find("fully upgraded", 1, true)
                    local poor = txt:find("not enough", 1, true) or txt:find("insufficient", 1, true)
                    local bad = res == false or poor or txt:find("failed", 1, true) or txt:find("cannot", 1, true)
                    local good = ok and not bad and not maxed and (
                        res == true or (type(res) == "string" and string_lower(res):find("success", 1, true) ~= nil)
                        or (type(res) == "table" and (res.Success == true or res.success == true)) or after < before
                    )
                    if good then
                        K.stats.SledUpgrades += 1
                        bought += 1
                        boughtOne = true
                        break
                    elseif maxed then
                        Sled.upgradeBlocked[id] = math_huge
                    else
                        Sled.upgradeBlocked[id] = os_clock() + (poor and 5 or 8)
                        if cfg.StrictUpgradeOrder then
                            Sled.upgradeNext = os_clock() + 3
                            return
                        end
                    end
                end
            end
        end
        if not boughtOne then break end
    end
    Sled.upgradeNext = os_clock() + (bought > 0 and 0.15 or 1.5)
end

function Sled.BuyPass()
    if not (K.farming and cfg.AutoBuyNextSled) or inNightSled() then Sled.purchasePending = false; return end
    if os_clock() < Sled.buyBlocked then Sled.purchasePending = false; return end
    local _, s = Sled.NextToBuy()
    if not s then Sled.purchasePending = false; return end
    local lv = Sled.ReadLevel()
    if not lv or lv < s.Level or balance() < s.Price then Sled.purchasePending = false; return end
    Sled.purchasePending = true; Sled.purchasePendingSince = os_clock()
    if not inEvent() then
        if not Sled.EnterEvent() then Sled.purchasePending = false; Sled.buyBlocked = os_clock() + 4 end
        return
    end
    local before = balance()
    local prevId = getIdentity()
    setIdentity(2)
    local ok, res, detail = invokeCustom("NightSled_BuySled", s.Id)
    setIdentity(prevId)
    local after = balance()
    if ok and res == nil and after >= before then task_wait(0.12); after = balance() end
    local txt = string_lower(tostring(detail or res or ""))
    if txt:find("already", 1, true) or txt:find("owned", 1, true) then Sled.buySkipped[s.Id] = true; Sled.purchasePending = false; return end
    local good = ok and (res == true or (type(res) == "string" and string_lower(res):find("success", 1, true) ~= nil)
        or (type(res) == "table" and (res.Success == true or res.success == true)) or after < before)
    local bad = (not ok) or res == false or txt:find("not enough", 1, true) or txt:find("level", 1, true) or txt:find("failed", 1, true)
    if good and not bad then
        K.stats.SledsBought += 1; Sled.buySkipped[s.Id] = true; Sled.purchasePending = false
        Sled.equipNext = 0; task_defer(Sled.AutoEquipBest); return
    end
    Sled.purchasePending = false; Sled.buyBlocked = os_clock() + 6
end

local function readStartGui()
    local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    if not pg then return false, nil, false, nil end
    local sg = pg:FindFirstChild("NightSledStart")
    local sf = sg and sg:FindFirstChild("Frame")
    local startVis = sg and sg.Enabled and sf and sf.Visible
    local items = sf and sf:FindFirstChild("ItemsFrame")
    items = items and items:FindFirstChild("Items")
    local holder = items and items:FindFirstChild("StartHolder")
    local open = holder and holder:FindFirstChild("Open")
    local startBtn = open and open:FindFirstChild("Button")
    if startVis and not (startBtn and startBtn:IsA("GuiButton") and startBtn.Visible and startBtn.Active) and sf then
        startBtn = nil
        for _, d in ipairs(sf:GetDescendants()) do
            if d:IsA("GuiButton") and d.Visible and d.Active then
                local t = d:IsA("TextButton") and string_lower(tostring(d.Text or "")) or ""
                if t == "" then
                    local tl = d:FindFirstChildWhichIsA("TextLabel", true)
                    if tl then t = string_lower(tostring(tl.Text or "")) end
                end
                if t:find("start", 1, true) then startBtn = d; break end
            end
        end
    end

    local msg = pg:FindFirstChild("Message")
    local mf = msg and msg:FindFirstChild("Frame")
    local contents = mf and mf:FindFirstChild("Contents")
    local yesBtn = contents and contents:FindFirstChild("Yes")
    local desc = contents and (contents:FindFirstChild("CustomDesc") or contents:FindFirstChild("Desc"))
    local dtxt = desc and string_lower(tostring(desc.Text or "")) or ""
    if msg and msg.Enabled and mf and mf.Visible and not (yesBtn and yesBtn:IsA("GuiButton") and yesBtn.Visible and yesBtn.Active) then
        for _, d in ipairs(mf:GetDescendants()) do
            if d:IsA("GuiButton") and d.Visible and d.Active then
                local nm = string_lower(d.Name)
                local tx = d:IsA("TextButton") and string_lower(tostring(d.Text or "")) or ""
                if tx == "" then
                    local tl = d:FindFirstChildWhichIsA("TextLabel", true)
                    if tl then tx = string_lower(tostring(tl.Text or "")) end
                end
                if nm == "yes" or tx == "yes" or tx == "confirm" then
                    yesBtn = d; break
                end
            end
        end
    end
    local blockedPrompt = dtxt:find("robux", 1, true) or dtxt:find("delete", 1, true) or dtxt:find("trade", 1, true) or dtxt:find("gift", 1, true) or dtxt:find("purchase", 1, true)
    local sledPrompt = (dtxt == "")
        or dtxt:find("sled", 1, true) ~= nil
        or dtxt:find("night", 1, true) ~= nil
        or dtxt:find("ride", 1, true) ~= nil
        or dtxt:find("mini game", 1, true) ~= nil
        or dtxt:find("start", 1, true) ~= nil
    local yesVis = msg and msg.Enabled and mf and mf.Visible and yesBtn and yesBtn:IsA("GuiButton")
        and yesBtn.Visible and yesBtn.Active and (not blockedPrompt) and sledPrompt
    return startVis == true, yesBtn, yesVis == true, startBtn
end

function Sled.DriveNight1Instant(inRun)
    local SledNight = rmod("SledNightSelector", "Library", "Client", "ChristmasRngCmds", "SledNight")
    local Deck = rmod("SledDeck", "Library", "Client", "ChristmasRngCmds", "SledDeck")
    if not (SledNight and Deck) then return false, "Loading modules...", 0.25 end

    if not cfg.UseInGameAutoRide and Sled.autoRideOn then
        pcall(Sled.CheckInGameAutoRide)
    end

    local now = os_clock()
    local startVis, yesBtn, yesVis, startBtn = readStartGui()
    if yesVis then
        if now < (Sled.nextYesClickAt or 0) then
            return false, "Confirming Yes...", 0.20
        end
        Sled.yesStuckCount = (Sled.yesStuckCount or 0) + 1
        local ok = clickActionBtn(yesBtn, Sled.yesStuckCount)
        Sled.nextYesClickAt = os_clock() + 0.90
        Sled.launchLockUntil = os_clock() + 3.2
        return ok, ok and "Confirmed Yes" or "Clicking Yes...", 0.35
    else
        Sled.yesStuckCount = 0
        Sled.nextYesClickAt = 0
    end

    if startVis then
        local target = cfg.SelectedNight
        local okCur, cur = sledCall(SledNight.Night)
        if okCur and tonumber(cur) then Sled.actualNight = tonumber(cur) end
        if not okCur or tonumber(cur) ~= target then
            local okSet, res = sledCall(SledNight.SetNight, target)
            if not okSet or res == false then return false, "SetNight(" .. target .. ")...", 0.20 end
            task_wait(0.05)
            local okVerify, curAfter = sledCall(SledNight.Night)
            if okVerify and tonumber(curAfter) then
                Sled.actualNight = tonumber(curAfter)
                if Sled.actualNight ~= target then
                    Sled.nightMismatchTries = (Sled.nightMismatchTries or 0) + 1
                    if Sled.nightMismatchTries < 8 then
                        return false, string_format("Locking Night %d (now %d)...", target, Sled.actualNight), 0.18
                    end
                end
            end
        end
        Sled.nightMismatchTries = 0

        -- Chống spam Start!: giữ giãn cách >= 1.25s (tự giãn 2.0s nếu thử >=4 lần) để tuyệt đối không đơ máy
        if now < (Sled.nextStartClickAt or 0) then
            return false, "Launching Night " .. target .. "...", 0.20
        end

        local _, _, _, freshBtn = readStartGui()
        Sled.startStuckCount = (Sled.startStuckCount or 0) + 1
        if Sled.startStuckCount >= 2 then
            for _, fnName in ipairs({ "Start", "Confirm", "Launch", "Play", "Begin", "Submit" }) do
                if type(SledNight[fnName]) == "function" then
                    pcall(sledCall, SledNight[fnName])
                end
            end
        end
        local ok = clickActionBtn(freshBtn or startBtn, Sled.startStuckCount)
        local backoff = Sled.startStuckCount >= 4 and 2.0 or 1.25
        local afterClick = os_clock()
        Sled.nextStartClickAt = afterClick + backoff
        -- Khóa 3.2s không gọi lại Deck.Enter / SledNight.Open khi bảng Start! vừa đóng và game đang đưa vào màn
        Sled.launchLockUntil = afterClick + 3.2
        return ok, ok and ("Start Night " .. target) or "Clicking Start...", 0.30
    else
        Sled.startStuckCount = 0
        Sled.nightMismatchTries = 0
        Sled.nextStartClickAt = 0
    end

    if inRun then
        if Sled.sawRaidActive and Sled.CloseSummary() then return true, "Closed Summary", 0.15 end
        if Sled.raidInactiveSince then
            if not Sled.sawRaidActive then
                return false, "Starting Ride...", 0.20
            end
            return false, string_format("Waiting Next Ride (%.1fs)", math_max(0, os_clock() - Sled.raidInactiveSince)), 0.20
        end
        return false, "Smashing Night " .. cfg.SelectedNight, 0.12
    end

    -- Launch Flight Lock: bảng Start! vừa đóng sau khi bấm -> chờ server load vào NightSled, TUYỆT ĐỐI không mở lại menu!
    if now < (Sled.launchLockUntil or 0) then
        return false, string_format("Entering Night %d (%.1fs)", cfg.SelectedNight, math_max(0, Sled.launchLockUntil - now)), 0.20
    end

    local okH, holding = sledCall(Deck.Holding); holding = okH and holding == true
    local okI, intent = sledCall(Deck.Intent); intent = okI and intent or nil
    local okO, open = sledCall(SledNight.IsOpen); open = okO and open == true

    if intent == "boss" then return false, "Evil Santa active", 0.25 end
    if open and not startVis then return false, "Opening Night " .. cfg.SelectedNight, 0.20 end

    if cfg.UseInGameAutoRide and Sled.autoRideOn and Sled.justFinishedRun then
        local waited = now - Sled.runFinishedAt
        local grace = tonumber(cfg.AutoRideGraceSec) or 0.8
        if waited < grace then
            Sled.CloseSummary(); Sled.EnforceSelectedNight()
            return false, string_format("Auto Ride loop (%.1fs)", math_max(0, grace - waited)), 0.12
        end
    end

    if not holding and intent == nil and not open then
        if now < Sled.deckEnterNext then return false, "Launching deck...", 0.18 end
        Sled.CloseSummary(); Sled.EnforceSelectedNight()
        local hrp = rootPart()
        if not hrp then return false, "No character", 0.30 end
        local okE, entered = sledCall(Deck.Enter, "ride", hrp.CFrame)
        Sled.deckEnterNext = os_clock() + (okE and entered and 1.60 or 0.80)
        return okE and entered == true, (okE and entered) and "Launched deck" or "Deck retry", 0.25
    end

    if not open and now >= Sled.selectorOpenNext then
        Sled.EnforceSelectedNight()
        local okOpen, res = sledCall(SledNight.Open)
        Sled.selectorOpenNext = os_clock() + 1.20
        return okOpen and res ~= false, "Opening Night " .. cfg.SelectedNight, 0.25
    end
    return false, "Preparing Night " .. cfg.SelectedNight .. "...", 0.18
end

local function readLiveRunStateHints(now)
    if now < (Sled.liveNightScanNext or 0) then return end
    Sled.liveNightScanNext = now + 1.5
    local Run = rmod("NightSledRunState", "Library", "Client", "NightSledCmds", "Run")
    if Run and type(Run.State) == "function" then
        local okS, st = sledCall(Run.State)
        if okS and type(st) == "table" then
            local rn = tonumber(st.Night or st.night or st.CurrentNight or st.RaidNight)
            if rn and rn >= 1 and rn <= 1e7 then
                Sled.lastSummaryNight = rn
                Sled.actualNight = rn
            end
        end
    end
    local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    if not pg then return end
    local root = pg:FindFirstChild("_INSTANCES") or pg
    local sawNeedPower = false
    for _, obj in ipairs(root:GetDescendants()) do
        if obj:IsA("TextLabel") and obj.Visible and isGuiNodeVisibleOnScreen(obj) then
            local txt = tostring(obj.Text or "")
            if txt ~= "" then
                local rawN = txt:match("^%s*Night%s+([%d,]+)%s*!?$")
                if rawN then
                    local numN = tonumber((rawN:gsub(",", "")))
                    if numN and numN >= 1 and numN <= 1e7 then
                        Sled.lastSummaryNight = numN
                        Sled.actualNight = numN
                    end
                elseif txt:find("more Power", 1, true) then
                    sawNeedPower = true
                end
            end
        end
    end
    if sawNeedPower then
        Sled.crashBannerSeenAt = Sled.crashBannerSeenAt or now
    else
        Sled.crashBannerSeenAt = nil
    end
end

local function forceResetStuckRun(Deck, now, label)
    Sled.stuckReturnTries = (Sled.stuckReturnTries or 0) + 1
    Sled.stuckReturnNext = now + 10.0
    Sled.raidInactiveSince = now
    Sled.crashBannerSeenAt = nil
    Sled.CloseSummary()
    Sled.EnforceSelectedNight()
    local returned = false
    if Deck and type(Deck.Return) == "function" then
        local okR, resR = sledCall(Deck.Return)
        if okR and resR ~= false then returned = true end
    end
    -- Nếu Deck.Return chưa đẩy ra sảnh sau 1 nhịp, dùng Instancing.Enter(EVENT_ID) để thoát kẹt chắc chắn 100%
    if Sled.stuckReturnTries >= 2 or not returned then
        local I = Instancing()
        if I and type(I.Enter) == "function" then
            pcall(sledCall, I.Enter, EVENT_ID)
        end
    end
    K.stats.SledStatus = label or "Unstuck -> Reset Run"
    Sled.selectorNext = now + 0.50
end

function Sled.SelectorPass()
    if not K.farming or Sled.selectorBusy then return end
    if Sled.purchasePending and (os_clock() - Sled.purchasePendingSince) > 2.0 then Sled.purchasePending = false end
    local now, inRun = os_clock(), inNightSled()
    if K.inSledRun ~= inRun then
        K.inSledRun = inRun
        if type(K.syncFpsNow) == "function" then pcall(K.syncFpsNow) end
    end
    if cfg.AntiUpgradeWindow ~= false and now >= (Sled.upgradeDismissNext or 0) then
        Sled.upgradeDismissNext = now + 1.0
        Sled.DismissUpgradeWindow()
    end
    if inRun then
        Sled.justFinishedRun = false; Sled.purchasePending = false
        Sled.launchLockUntil = 0; Sled.nextStartClickAt = 0
        Sled.startStuckCount = 0; Sled.yesStuckCount = 0
        local Deck = rmod("SledDeck", "Library", "Client", "ChristmasRngCmds", "SledDeck")
        if Deck and type(Deck.Intent) == "function" then
            local okI, intent = sledCall(Deck.Intent)
            if okI and intent == "boss" then
                Sled.raidInactiveSince = nil
                K.stats.SledStatus = "Evil Santa boss"
                return
            end
        end
        if not Sled.sawRun then
            Sled.sawRun = true; Sled.sawRaidActive = false
            Sled.lastSummaryNight = nil
            Sled.raidInactiveSince = nil; Sled.crashBannerSeenAt = nil
            Sled.stuckReturnTries = 0; Sled.stuckReturnNext = 0
            Sled.cachedGlide = nil; Sled.cachedRaid = nil; Sled.cachedRaidState = nil
            Sled.boostCount = 0; Sled.lastLaneStr = nil; Sled.lastBoostShown = -1
            Sled.lastSpeedShown = 0; Sled.summaryCloseTries = 0
            K.stats.Runs += 1; K.stats.SledStatus = "Running Night " .. cfg.SelectedNight
        end
        readLiveRunStateHints(now)
        local raidActive = false
        local Night = rmod("NightSled", "Library", "Client", "NightSledCmds")
        if Night and type(Night.Feature) == "function" then
            local okR, raid = sledCall(Night.Feature, "Raid")
            if okR and type(raid) == "table" and type(raid.Active) == "function" then
                local okA, act = sledCall(raid.Active)
                if okA and act == true then raidActive = true end
            end
        end
        if raidActive then
            -- Đang trượt bình thường: TUYỆT ĐỐI không can thiệp/reset giữa chừng!
            Sled.sawRaidActive = true
            Sled.raidInactiveSince = nil
            Sled.crashBannerSeenAt = nil
            Sled.stuckReturnTries = 0
            Sled.selectorNext = 0
            Sled.summaryCloseTries = 0
            return
        end

        -- Khi raidActive == false trong NightSled (đang tải map HOẶC vừa tông cổng / chờ tổng kết)
        Sled.raidInactiveSince = Sled.raidInactiveSince or now
        local inactiveSec = now - Sled.raidInactiveSince
        local maxNight = math_max(cfg.SelectedNight, math_floor(tonumber(cfg.MaxNightBeforeReset) or 150))

        -- Đóng nhanh NightSledSummary SAU KHI run thực sự đã chạy & kết thúc để nối vòng Auto Ride tức thì
        if Sled.sawRaidActive and Sled.CloseSummary() then
            Sled.EnforceSelectedNight()
            if cfg.AutoResetHighNight == true and Sled.lastSummaryNight and Sled.lastSummaryNight > maxNight and now >= (Sled.highNightResetNext or 0) then
                Sled.highNightResetNext = now + 60
                local badNight = Sled.lastSummaryNight
                Sled.lastSummaryNight = nil
                forceResetStuckRun(Deck, now, string_format("Reset Night %d -> %d", badNight, cfg.SelectedNight))
                return
            end
            Sled.selectorNext = now + 0.20
            K.stats.SledStatus = "Next Ride..."
            return
        end

        -- Nếu run đã kết thúc (sawRaidActive=true) ở Night cao (vd Night 3,774) mà không hiện Summary -> đợi 4.0s rồi mới reset về Night 1
        if Sled.sawRaidActive and cfg.AutoResetHighNight == true and Sled.lastSummaryNight and Sled.lastSummaryNight > maxNight
            and inactiveSec >= 4.0 and now >= (Sled.highNightResetNext or 0) then
            Sled.highNightResetNext = now + 60
            local badNight = Sled.lastSummaryNight
            Sled.lastSummaryNight = nil
            forceResetStuckRun(Deck, now, string_format("Reset Night %d -> %d", badNight, cfg.SelectedNight))
            return
        end

        -- Watchdog chống kẹt an toàn tuyệt đối:
        -- - Nếu chưa bắt đầu chạy (đang tải map): chờ tối đa 20s mới coi là treo load
        -- - Nếu đã chạy xong & va chạm (sawRaidActive=true): chờ 7.0s (nếu dính chữ "Need ... more Power") hoặc 9.0s (tránh cắt nhầm Auto Ride 2-5s)
        local stuckThreshold = Sled.sawRaidActive and (Sled.crashBannerSeenAt and 7.0 or 9.0) or 20.0
        if inactiveSec >= stuckThreshold and now >= (Sled.stuckReturnNext or 0) then
            forceResetStuckRun(Deck, now, "Unstuck -> Reset Run")
            return
        end
    else
        Sled.cachedGlide = nil; Sled.cachedRaid = nil; Sled.cachedRaidState = nil
        Sled.raidInactiveSince = nil; Sled.crashBannerSeenAt = nil
        Sled.lastSummaryNight = nil; Sled.stuckReturnTries = 0
        if Sled.sawRun then
            Sled.sawRun = false; Sled.sawRaidActive = false
            Sled.justFinishedRun = true; Sled.runFinishedAt = now
            Sled.CloseSummary(); Sled.EnforceSelectedNight()
            Sled.selectorNext = now + 0.12; return
        end
        if Sled.purchasePending or not inEvent() then return end
    end
    if now < Sled.selectorNext then return end
    Sled.selectorBusy = true
    local callOk, ok, detail, waitSec = pcall(Sled.DriveNight1Instant, inRun)
    Sled.selectorBusy = false
    if not callOk then
        Sled.selectorNext = os_clock() + 0.30
        K.stats.SledStatus = "Selector err: " .. tostring(ok)
        return
    end
    Sled.selectorNext = os_clock() + (tonumber(waitSec) or (ok and 0.20 or 0.15))
    K.stats.SledStatus = tostring(detail)
end

local function getUpvaluesSafe(fn)
    local fnGet = (debug and type(debug.getupvalues) == "function" and debug.getupvalues)
        or (type(getupvalues) == "function" and getupvalues)
        or nil
    if not (fnGet and type(fn) == "function") then return nil end
    local ok, ups = pcall(fnGet, fn)
    return (ok and type(ups) == "table") and ups or nil
end

local function isTableWritable(t)
    if type(t) ~= "table" then return false end
    if type(table.isfrozen) == "function" then
        local ok, frz = pcall(table.isfrozen, t)
        if ok and frz == true then return false end
    end
    return true
end

local SLED_SPEED_SPEC = {
    speedFields = {
        speed = true, basespeed = true, maxspeed = true, topspeed = true, targetspeed = true,
        curspeed = true, currentspeed = true, movespeed = true, glidespeed = true, sledspeed = true,
        forwardspeed = true, boostspeed = true, minspeed = true, startspeed = true, ridespeed = true,
        runspeed = true, zspeed = true, velz = true, vz = true,
        spd = true, basespd = true, maxspd = true, topspd = true, targetspd = true,
        curspd = true, boostspd = true, sledspd = true, velocity = true, vel = true,
        forward = true, pace = true,
    },
    countdownFields = {
        countdown = true, startdelay = true, launchdelay = true, introtime = true,
        preptime = true, readytime = true, starttimer = true, launchtimer = true,
    },
    glideFns = { "Step", "Update", "Move", "Center", "Start", "Init" },
    raidFns = { "Active", "Next", "Boost", "Steer", "Start", "Step", "Update" },
    subKeys = { "sled", "run", "stats", "config", "physics", "motion" },
    keyCache = setmetatable({}, { __mode = "k" }),
}

local function patchSpeedTable(tbl, targetSpeed, saveBackup, collapseCountdown, now)
    if not isTableWritable(tbl) then return false end
    local cache = SLED_SPEED_SPEC.keyCache[tbl]
    if not cache or (now and (now - cache.scanAt) >= 1.0) then
        local spKeys, cdKeys = {}, {}
        local speedSet, cdSet = SLED_SPEED_SPEC.speedFields, SLED_SPEED_SPEC.countdownFields
        for k, v in pairs(tbl) do
            if type(k) == "string" and type(v) == "number" then
                local kl = string_lower(k)
                if speedSet[kl] then
                    spKeys[#spKeys + 1] = k
                elseif cdSet[kl] then
                    cdKeys[#cdKeys + 1] = k
                end
            end
        end
        cache = { sp = spKeys, cd = cdKeys, scanAt = now or os_clock() }
        SLED_SPEED_SPEC.keyCache[tbl] = cache
    end
    local touched = false
    local spKeys = cache.sp
    for i = 1, #spKeys do
        local k = spKeys[i]
        local v = tbl[k]
        if type(v) == "number" and v > 10 and v < targetSpeed then
            if saveBackup then
                local bk = Sled.origSpeedPatches[tbl]
                if not bk then bk = {}; Sled.origSpeedPatches[tbl] = bk end
                if bk[k] == nil then bk[k] = v end
            end
            if pcall(function() tbl[k] = targetSpeed end) then touched = true end
        end
    end
    if collapseCountdown then
        local cdKeys = cache.cd
        for i = 1, #cdKeys do
            local k = cdKeys[i]
            local v = tbl[k]
            -- Rút về 0.01 (KHÔNG ghi 0) để state machine dạng `if timer > 0` của game luôn tự kích ở frame kế tiếp, không bị kẹt chết!
            if type(v) == "number" and v > 0.05 and v <= 10 then
                if pcall(function() tbl[k] = 0.01 end) then touched = true end
            end
        end
    end
    return touched
end

function Sled.RestoreSpeeds()
    local SledData = rmod("NightSledData", "Library", "Util", "NightSledSleds")
    if SledData and type(SledData.Get) == "function" then
        for sid, origSpd in pairs(Sled.origSledSpeeds) do
            local okI, info = sledCall(SledData.Get, sid)
            if okI and isTableWritable(info) then
                pcall(function() info.Speed = origSpd end)
            end
        end
    end
    for tbl, bk in pairs(Sled.origSpeedPatches) do
        if isTableWritable(tbl) and type(bk) == "table" then
            for k, origVal in pairs(bk) do
                pcall(function() tbl[k] = origVal end)
            end
        end
    end
    table_clear(Sled.origSpeedPatches)
    table_clear(SLED_SPEED_SPEC.keyCache)
    Sled.staticSpeedAppliedFor = 0
    Sled.lastSpeedApplied = 0
end

local function applyStaticSledSpeeds(Glide, targetSpeed, raid, now)
    if Sled.staticSpeedAppliedFor == targetSpeed then return end
    Sled.staticSpeedAppliedFor = targetSpeed
    -- 1) Boost tốc độ gốc trong NightSledSleds (có backup để AutoEquipBest chọn đúng xe xịn & RestoreSpeeds khi Stop)
    local SledData = rmod("NightSledData", "Library", "Util", "NightSledSleds")
    if SledData and type(SledData.Get) == "function" then
        for i = 1, #SLEDS do
            local sid = SLEDS[i].Id
            local okI, info = sledCall(SledData.Get, sid)
            if okI and type(info) == "table" and type(info.Speed) == "number" then
                if Sled.origSledSpeeds[sid] == nil then Sled.origSledSpeeds[sid] = info.Speed end
                if isTableWritable(info) and info.Speed < targetSpeed then
                    pcall(function() info.Speed = targetSpeed end)
                end
            end
        end
    end
    -- 2) Boost hằng số tốc độ trên module SledGlide & upvalues của nó
    if type(Glide) == "table" then
        patchSpeedTable(Glide, targetSpeed, true, false, now)
        local gFns = SLED_SPEED_SPEC.glideFns
        for i = 1, #gFns do
            local ups = getUpvaluesSafe(Glide[gFns[i]])
            if ups then
                for _, v in pairs(ups) do
                    if type(v) == "table" then patchSpeedTable(v, targetSpeed, true, false, now) end
                end
            end
        end
    end
    -- 3) Boost hằng số cấu hình tốc độ trong upvalues của Raid feature (backup để RestoreSpeeds khôi phục)
    if type(raid) == "table" then
        local rFns = SLED_SPEED_SPEC.raidFns
        for i = 1, #rFns do
            local ups = getUpvaluesSafe(raid[rFns[i]])
            if ups then
                for _, v in pairs(ups) do
                    if type(v) == "table" then patchSpeedTable(v, targetSpeed, true, false, now) end
                end
            end
        end
    end
end

function Sled.ApplySpeedBoost(raidState, glideTbl, Glide, raid)
    if cfg.EnableSledSpeedBoost == false then return false end
    local targetSpeed = math_clamp(tonumber(cfg.TargetSledSpeed) or 2250, 100, 2250)
    -- Chỉ rút ngắn countdown TRƯỚC KHI vòng trượt bắt đầu; tuyệt đối không đụng timer sau va chạm để game tự reset vòng sạch sẽ
    local quickStart = (cfg.QuickRideStart ~= false) and (not Sled.sawRaidActive)
    local now = os_clock()
    applyStaticSledSpeeds(Glide, targetSpeed, raid, now)

    local boosted = false
    if type(glideTbl) == "table" then
        if patchSpeedTable(glideTbl, targetSpeed, false, quickStart, now) then boosted = true end
    end
    if type(raidState) == "table" then
        if patchSpeedTable(raidState, targetSpeed, false, quickStart, now) then boosted = true end
        local subKeys = SLED_SPEED_SPEC.subKeys
        for i = 1, #subKeys do
            local sub = raidState[subKeys[i]]
            if type(sub) == "table" and sub ~= glideTbl then
                if patchSpeedTable(sub, targetSpeed, false, quickStart, now) then boosted = true end
            end
        end
    end
    if boosted or Sled.staticSpeedAppliedFor == targetSpeed then
        Sled.lastSpeedApplied = targetSpeed
    end
    return boosted
end

local function bindGlide(raid)
    if Sled.cachedGlide and Sled.cachedRaid == raid then return Sled.cachedGlide, Sled.cachedRaidState end
    Sled.cachedGlide = nil
    Sled.cachedRaid = nil
    Sled.cachedRaidState = nil
    if type(raid) ~= "table" then return nil, nil end
    local fallbackState = nil
    local rFns = SLED_SPEED_SPEC.raidFns
    for i = 1, #rFns do
        local ups = getUpvaluesSafe(raid[rFns[i]])
        if ups then
            for _, v in pairs(ups) do
                if type(v) == "table" then
                    if type(v.glide) == "table" then
                        Sled.cachedGlide = v.glide
                        Sled.cachedRaid = raid
                        Sled.cachedRaidState = v
                        return v.glide, v
                    elseif type(v.aim) == "number" then
                        Sled.cachedGlide = v
                        Sled.cachedRaid = raid
                        Sled.cachedRaidState = v
                        return v, v
                    elseif not fallbackState then
                        fallbackState = v
                    end
                end
            end
        end
    end
    return nil, fallbackState
end

local function sledCallFast2(fn, a1)
    local prevId = getIdentity()
    setIdentity(2)
    local ok, r1, r2 = pcall(fn, a1)
    setIdentity(prevId)
    return ok, r1, r2
end

local function stepNightSledHeartbeat(Night)
    local raid = Night.Feature("Raid")
    if type(raid) ~= "table" or type(raid.Active) ~= "function" then return nil, nil end
    if raid.Active() ~= true then return raid, nil end
    local gate = type(raid.Next) == "function" and raid.Next() or nil
    if type(gate) ~= "table" then return raid, nil end
    local now = os_clock()
    if cfg.AutoUseSledBoost and (now - Sled.lastBoost) > 0.04 and type(raid.Boost) == "function" then
        local ready = (gate.BoostReady == true)
            or (type(raid.CanBoost) == "function" and raid.CanBoost() == true)
        if ready then
            Sled.lastBoost = now
            Sled.boostCount += 1
            pcall(raid.Boost)
        end
    end
    return raid, gate
end

local cachedNightMod, cachedGlideMod = nil, nil
local function runSledSteeringStep()
    if not (alive() and K.farming) then return end
    if not inNightSled() then return end
    local Night = cachedNightMod
    if not Night then
        Night = rmod("NightSled", "Library", "Client", "NightSledCmds")
        cachedNightMod = Night
    end
    if not (Night and type(Night.Feature) == "function") then return end
    local okStep, raid, gate = sledCallFast2(stepNightSledHeartbeat, Night)
    if not okStep or type(raid) ~= "table" then return end

    local Glide = cachedGlideMod
    if not Glide then
        Glide = rmod("SledGlide", "Library", "Client", "NightSledCmds", "Sleds", "SledGlide")
        cachedGlideMod = Glide
    end
    local glideTbl, raidState = bindGlide(raid)
    pcall(Sled.ApplySpeedBoost, raidState, glideTbl, Glide, raid)

    if type(raidState) == "table" then
        local rn = tonumber(raidState.night or raidState.Night)
        if rn and rn >= 1 and rn <= 1e7 then
            Sled.lastSummaryNight = rn
        end
        if cfg.AutoUseSledBoost and (raidState.boostReady == true or raidState.BoostReady == true)
            and (os_clock() - Sled.lastBoost) > 0.04 and type(raid.Boost) == "function" then
            Sled.lastBoost = os_clock()
            Sled.boostCount += 1
            sledCallFast2(raid.Boost)
        end
    end

    if type(gate) ~= "table" then return end
    local targetLane = gate.Cheap or gate.BoostLane or gate.Lane
    if targetLane ~= nil and Glide and type(Glide.Center) == "function" and glideTbl then
        local okC, targetX = pcall(Glide.Center, targetLane)
        if okC and type(targetX) == "number" then
            if glideTbl.aim ~= targetX then
                pcall(function() glideTbl.aim = targetX end)
            end
            if cfg.InstantLaneSnap ~= false and math_abs(targetX) < 500 then
                if type(glideTbl.x) == "number" and math_abs(glideTbl.x - targetX) > 0.01 then
                    pcall(function() glideTbl.x = targetX end)
                end
                if type(glideTbl.posX) == "number" and math_abs(glideTbl.posX - targetX) > 0.01 then
                    pcall(function() glideTbl.posX = targetX end)
                end
            end
        end
    end
    local laneStr = tostring(targetLane or "-")
    local spdNow = Sled.lastSpeedApplied or 0
    if laneStr ~= Sled.lastLaneStr or Sled.boostCount ~= Sled.lastBoostShown or spdNow ~= Sled.lastSpeedShown then
        Sled.lastLaneStr = laneStr
        Sled.lastBoostShown = Sled.boostCount
        Sled.lastSpeedShown = spdNow
        if spdNow > 0 then
            K.stats.SledStatus = string_format("Lane %s | Spd:%d | Boost:%d", laneStr, spdNow, Sled.boostCount)
        else
            K.stats.SledStatus = string_format("Lane %s | Boost:%d", laneStr, Sled.boostCount)
        end
    end
end

-- Chỉ chạy duy nhất trên Heartbeat (1 lần/frame, 0 tạo rác table.pack) để giảm 50% CPU trên Android Cloud Phone
track(RunService.Heartbeat:Connect(runSledSteeringStep))

function Sled.EvilSantaPass()
    if not (K.farming and cfg.AutoLeaveEvilSanta) then return end
    local inRun = inNightSled()
    if not inRun then
        Sled.evilSeen, Sled.evilEndsAt, Sled.evilLeaveNext = false, 0, 0
        return
    end
    local deck = rmod("SledDeck", "Library", "Client", "ChristmasRngCmds", "SledDeck")
    local okI, intent = false, nil
    if deck and type(deck.Intent) == "function" then okI, intent = sledCall(deck.Intent) end
    -- TUYỆT ĐỐI không đá ra sảnh khi đang ở vòng trượt thường (intent == "ride" hoặc đã chạy Raid),
    -- kể cả khi sự kiện Save Christmas! toàn server bật Boss.Active() hoặc map có sẵn model NightSledEvilSanta!
    if intent ~= "boss" or Sled.sawRaidActive then
        Sled.evilSeen, Sled.evilEndsAt, Sled.evilLeaveNext = false, 0, 0
        return
    end
    local things = workspace:FindFirstChild("__THINGS")
    local cont = things and things:FindFirstChild("__INSTANCE_CONTAINER")
    local act = cont and cont:FindFirstChild("Active")
    local ns = act and act:FindFirstChild("NightSled")
    local model = ns and ns:FindFirstChild("NightSledEvilSanta")
    local Boss = rmod("NightSledBoss", "Library", "Client", "NightSledCmds", "Boss")
    local bAct, endsAt = false, 0
    if Boss and type(Boss.Active) == "function" then
        local okB, v, u = sledCall(Boss.Active)
        if okB then bAct = v == true; endsAt = tonumber(u) or 0 end
    end
    if bAct or model then Sled.evilSeen = true; if endsAt > 0 then Sled.evilEndsAt = endsAt end end
    local sNow = 0
    pcall(function() sNow = workspace:GetServerTimeNow() end)
    local shouldLeave = (cfg.SkipEvilSantaImmediately == true)
        or (Sled.evilSeen and not bAct and (model == nil or (Sled.evilEndsAt > 0 and sNow >= Sled.evilEndsAt + 0.5)))
    if shouldLeave and os_clock() >= (Sled.evilLeaveNext or 0) then
        Sled.evilLeaveNext = os_clock() + 2.0
        if deck and type(deck.Return) == "function" then
            local okR, resR = sledCall(deck.Return)
            if not okR or resR == false then Sled.evilLeaveNext = 0 end
        else
            Sled.evilLeaveNext = 0
        end
    end
end

-- ============================================================
-- 5. WEBHOOK DISCORD CHUẨN FORM EBLANS (GỬI MỖI 1 TIẾNG)
-- ============================================================
local WH = {
    interval = math.max(60, tonumber(cfg.WebhookInterval) or 3600),
    nextSendAt = os.clock() + math.max(60, tonumber(cfg.WebhookInterval) or 3600),
    prevRank = nil, prevScore = nil, lastSentAt = os.clock(), baselineCaptured = false,
}

local function GetHttpRequestFunc()
    if type(request) == "function" then return request end
    if type(http_request) == "function" then return http_request end
    if type(syn) == "table" and type(syn.request) == "function" then return syn.request end
    if type(fluxus) == "table" and type(fluxus.request) == "function" then return fluxus.request end
    if type(http) == "table" and type(http.request) == "function" then return http.request end
    return nil
end

function WH.CaptureBaseline()
    if WH.baselineCaptured then return end
    if LB.smashedScore > 0 or LB.smashedRank ~= nil then
        WH.prevRank = LB.smashedRank; WH.prevScore = LB.smashedScore
        WH.lastSentAt = os.clock(); WH.baselineCaptured = true
    end
end

function WH.SendReport(reason)
    local url = tostring(cfg.WebhookURL or ""):gsub("%s+", "")
    if url == "" then K.stats.SledStatus = "Chưa gắn WebhookURL"; return false end
    local reqFunc = GetHttpRequestFunc()
    if not reqFunc then K.stats.SledStatus = "No HTTP request"; return false end

    pcall(LB.Refresh); pcall(readTreeProgress)
    local now = os.clock()
    local curRank, curScore = LB.smashedRank or 0, LB.smashedScore or 0
    local scoreGain = (WH.prevScore and curScore >= WH.prevScore) and (curScore - WH.prevScore) or 0
    local periodSec = math.max(1, now - WH.lastSentAt)
    local periodLabel = periodSec >= 3500 and "1h" or (math.max(1, math.floor(periodSec / 60 + 0.5)) .. "m")

    local smashedRankLine
    if curRank > 0 then
        if WH.prevRank and WH.prevRank > 0 then
            local rDiff = WH.prevRank - curRank
            if rDiff > 0 then smashedRankLine = string.format("🟢 Rank: `#%d` +%d", curRank, rDiff)
            elseif rDiff < 0 then smashedRankLine = string.format("🔴 Rank: `#%d` -%d", curRank, math.abs(rDiff))
            else smashedRankLine = string.format("Rank: `#%d` +0", curRank) end
        else smashedRankLine = string.format("Rank: `#%d`", curRank) end
    else smashedRankLine = "Rank: `#0`" end

    local rateStr = LB.perHour and (" | " .. shorten(LB.perHour) .. "/h") or ""
    local scoreLine = string.format("Score: `%s` (+%s / %s%s)", shorten(curScore), fmtComma(scoreGain), periodLabel, rateStr)
    local accDisplay = cfg.HideAccountName and ("||" .. LocalPlayer.Name .. "||") or ("`" .. LocalPlayer.Name .. "`")

    local descLines = {
        "Account: " .. accDisplay,
        "",
        "**Leaderboard Most Smashed**",
        smashedRankLine,
        scoreLine,
        "**Leaderboard RNG Rolls**",
        string.format("Rank: `#%d`", LB.rollsRank or 0),
        string.format("Score: `%s`", LB.rollsScore > 0 and shorten(LB.rollsScore) or "0"),
        "**League**",
        string.format("Rank: `#%d`", LB.leagueRank or 0),
        "**Upgrade Tree**",
        string.format("Progress: `%s`", tostring(K.stats.TreeProgress)),
    }

    if reason ~= "manual" then
        WH.prevRank = curRank > 0 and curRank or WH.prevRank
        WH.prevScore = curScore > 0 and curScore or WH.prevScore
        WH.lastSentAt = now
    end

    local mention
    local rawPing = tostring(cfg.PingID or ""):match("^%s*(.-)%s*$")
    if rawPing ~= "" then mention = rawPing:match("^%d+$") and ("<@" .. rawPing .. ">") or rawPing end

    local payload = {
        username = "XuanTam Hub",
        content = mention,
        allowed_mentions = { parse = { "users", "roles", "everyone" } },
        embeds = {
            {
                title = "State",
                description = table.concat(descLines, "\n"),
                color = 16777215,
                footer = { text = "Made by XuanTam Hub" },
                timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
            },
        },
    }

    local okEnc, body = pcall(HttpService.JSONEncode, HttpService, payload)
    if not okEnc then return false end
    task.spawn(function()
        local okReq = pcall(reqFunc, { Url = url, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = body })
        K.stats.SledStatus = okReq and "Webhook sent!" or "Webhook error"
    end)
    return true
end

-- ============================================================
-- 6. GIAO DIỆN XUANTAM HUB (THÊM NÚT 3D + HIỆN RAM LIVE)
-- ============================================================
local UI = {}
do
    local guiParent = GetSafeGuiParent()
    if guiParent then
        local old1 = guiParent:FindFirstChild(GUI_NAME)
        if old1 then pcall(old1.Destroy, old1) end
        local pg = LocalPlayer:FindFirstChild("PlayerGui")
        if pg then
            local old2 = pg:FindFirstChild(GUI_NAME)
            if old2 then pcall(old2.Destroy, old2) end
        end

        local sg = Instance.new("ScreenGui")
        sg.Name = GUI_NAME
        sg.ResetOnSpawn = false
        sg.IgnoreGuiInset = true
        sg.DisplayOrder = MAX_DISPLAY_ORDER
        sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        sg.Parent = guiParent
        UI.ScreenGui = sg

        local C_BG = Color3.fromRGB(13, 19, 27)
        local C_PANEL = Color3.fromRGB(20, 29, 41)
        local C_PILL = Color3.fromRGB(142, 214, 246)
        local C_PILL_DARK = Color3.fromRGB(26, 37, 51)
        local C_ORANGE = Color3.fromRGB(246, 126, 86)
        local C_GREEN = Color3.fromRGB(64, 196, 134)
        local C_TEXT = Color3.fromRGB(242, 247, 252)
        local C_MUTED = Color3.fromRGB(132, 150, 168)
        local C_STROKE = Color3.fromRGB(36, 51, 68)

        local main = Instance.new("Frame")
        main.Name = "Main"
        main.Size = UDim2.fromOffset(358, 260)
        main.Position = UDim2.new(1, -372, 0, 50)
        main.BackgroundColor3 = C_BG
        main.BorderSizePixel = 0
        main.Active = true
        main.Parent = sg
        Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)
        local ms = Instance.new("UIStroke", main)
        ms.Color = C_STROKE; ms.Thickness = 1.2
        UI.Main = main

        local miniBtn = Instance.new("TextButton")
        miniBtn.Size = UDim2.fromOffset(132, 30)
        miniBtn.Position = UDim2.new(1, -146, 0, 50)
        miniBtn.BackgroundColor3 = C_BG
        miniBtn.TextColor3 = C_PILL
        miniBtn.Font = Enum.Font.GothamBold
        miniBtn.TextSize = 11
        miniBtn.Text = "XUANTAM HUB"
        miniBtn.Visible = false
        miniBtn.Parent = sg
        Instance.new("UICorner", miniBtn).CornerRadius = UDim.new(0, 9)
        local mbs = Instance.new("UIStroke", miniBtn)
        mbs.Color = C_PILL; mbs.Thickness = 1.2

        local dragging, activeInput, dragStart, startPos = false, nil, Vector2.zero, main.Position
        main.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true; activeInput = input
                dragStart = Vector2.new(input.Position.X, input.Position.Y)
                startPos = main.Position
            end
        end)
        track(UserInputService.InputChanged:Connect(function(input)
            if dragging and input == activeInput and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                local d = Vector2.new(input.Position.X, input.Position.Y) - dragStart
                main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
            end
        end))
        track(UserInputService.InputEnded:Connect(function(input)
            if input == activeInput then dragging = false; activeInput = nil end
        end))

        local topBar = Instance.new("Frame")
        topBar.Size = UDim2.new(1, -20, 0, 26)
        topBar.Position = UDim2.fromOffset(10, 8)
        topBar.BackgroundTransparency = 1
        topBar.Parent = main

        local smashedPill = Instance.new("TextLabel")
        smashedPill.Size = UDim2.fromOffset(60, 22)
        smashedPill.Position = UDim2.fromOffset(0, 2)
        smashedPill.BackgroundColor3 = C_PILL
        smashedPill.TextColor3 = Color3.fromRGB(11, 18, 26)
        smashedPill.Font = Enum.Font.GothamBold
        smashedPill.TextSize = 11
        smashedPill.Text = "Smashed"
        smashedPill.Parent = topBar
        Instance.new("UICorner", smashedPill).CornerRadius = UDim.new(1, 0)

        local brandBadge = Instance.new("TextLabel")
        brandBadge.Size = UDim2.fromOffset(142, 22)
        brandBadge.Position = UDim2.fromOffset(64, 2)
        brandBadge.BackgroundColor3 = Color3.fromRGB(18, 26, 36)
        brandBadge.TextColor3 = C_TEXT
        brandBadge.Font = Enum.Font.GothamBold
        brandBadge.TextSize = 10
        brandBadge.Text = "XUANTAM | " .. LocalPlayer.Name
        brandBadge.TextTruncate = Enum.TextTruncate.AtEnd
        brandBadge.Parent = topBar
        Instance.new("UICorner", brandBadge).CornerRadius = UDim.new(0, 7)

        -- Nút 3D (Bật/Tắt 3D Render + Màn đen xì nhanh)
        local btn3d = Instance.new("TextButton")
        btn3d.Size = UDim2.fromOffset(26, 22)
        btn3d.Position = UDim2.new(1, -126, 0, 2)
        btn3d.BackgroundColor3 = C_PILL_DARK
        btn3d.TextColor3 = ((cfg.EnableFixLag and cfg.Disable3DRender) or K.blackScreenOn) and C_ORANGE or C_GREEN
        btn3d.Font = Enum.Font.GothamBold
        btn3d.TextSize = 10
        btn3d.Text = "3D"
        btn3d.Parent = topBar
        Instance.new("UICorner", btn3d).CornerRadius = UDim.new(0, 6)
        btn3d.MouseButton1Click:Connect(function()
            local isOn
            if type(genv.XuantamToggle3D) == "function" then
                isOn = genv.XuantamToggle3D()
            elseif type(genv.XuanTamHub) == "table" and type(genv.XuanTamHub.Toggle3D) == "function" then
                isOn = genv.XuanTamHub.Toggle3D()
            end
            if isOn ~= nil then
                btn3d.TextColor3 = isOn and C_GREEN or C_ORANGE
                K.stats.SledStatus = isOn and "3D Render: ON" or "BlackScreen + 3D: OFF"
            end
        end)

        local whBtn = Instance.new("TextButton")
        whBtn.Size = UDim2.fromOffset(22, 22)
        whBtn.Position = UDim2.new(1, -97, 0, 2)
        whBtn.BackgroundColor3 = C_PILL_DARK
        whBtn.TextColor3 = C_GREEN
        whBtn.Font = Enum.Font.GothamBold
        whBtn.TextSize = 10
        whBtn.Text = "W"
        whBtn.Parent = topBar
        Instance.new("UICorner", whBtn).CornerRadius = UDim.new(0, 6)
        whBtn.MouseButton1Click:Connect(function() task.spawn(WH.SendReport, "manual") end)

        local refreshBtn = Instance.new("TextButton")
        refreshBtn.Size = UDim2.fromOffset(22, 22)
        refreshBtn.Position = UDim2.new(1, -72, 0, 2)
        refreshBtn.BackgroundColor3 = C_PILL_DARK
        refreshBtn.TextColor3 = C_PILL
        refreshBtn.Font = Enum.Font.GothamBold
        refreshBtn.TextSize = 11
        refreshBtn.Text = "R"
        refreshBtn.Parent = topBar
        Instance.new("UICorner", refreshBtn).CornerRadius = UDim.new(0, 6)
        refreshBtn.MouseButton1Click:Connect(function()
            task.spawn(function() pcall(LB.Refresh); pcall(UI.Update) end)
        end)

        local minBtn = Instance.new("TextButton")
        minBtn.Size = UDim2.fromOffset(22, 22)
        minBtn.Position = UDim2.new(1, -47, 0, 2)
        minBtn.BackgroundColor3 = C_PILL_DARK
        minBtn.TextColor3 = C_TEXT
        minBtn.Font = Enum.Font.GothamBold
        minBtn.TextSize = 13
        minBtn.Text = "-"
        minBtn.Parent = topBar
        Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 6)

        local closeBtn = Instance.new("TextButton")
        closeBtn.Size = UDim2.fromOffset(22, 22)
        closeBtn.Position = UDim2.new(1, -22, 0, 2)
        closeBtn.BackgroundColor3 = C_PILL_DARK
        closeBtn.TextColor3 = C_MUTED
        closeBtn.Font = Enum.Font.GothamBold
        closeBtn.TextSize = 11
        closeBtn.Text = "X"
        closeBtn.Parent = topBar
        Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)

        minBtn.MouseButton1Click:Connect(function() main.Visible = false; miniBtn.Visible = true end)
        miniBtn.MouseButton1Click:Connect(function() main.Visible = true; miniBtn.Visible = false end)
        closeBtn.MouseButton1Click:Connect(function()
            if genv.XuanTamHub and genv.XuanTamHub.Stop then genv.XuanTamHub.Stop() end
        end)

        local hero = Instance.new("Frame")
        hero.Size = UDim2.new(1, -20, 0, 128)
        hero.Position = UDim2.fromOffset(10, 40)
        hero.BackgroundColor3 = C_PANEL
        hero.BorderSizePixel = 0
        hero.Parent = main
        Instance.new("UICorner", hero).CornerRadius = UDim.new(0, 10)

        local rankLbl = Instance.new("TextLabel")
        rankLbl.Size = UDim2.fromOffset(180, 34)
        rankLbl.Position = UDim2.fromOffset(12, 5)
        rankLbl.BackgroundTransparency = 1
        rankLbl.RichText = true
        rankLbl.Font = Enum.Font.GothamBlack
        rankLbl.TextSize = 25
        rankLbl.TextColor3 = C_TEXT
        rankLbl.TextXAlignment = Enum.TextXAlignment.Left
        rankLbl.Text = "#--"
        rankLbl.Parent = hero
        UI.RankLbl = rankLbl

        local gatesNumLbl = Instance.new("TextLabel")
        gatesNumLbl.Size = UDim2.fromOffset(142, 19)
        gatesNumLbl.Position = UDim2.new(1, -154, 0, 7)
        gatesNumLbl.BackgroundTransparency = 1
        gatesNumLbl.RichText = true
        gatesNumLbl.Font = Enum.Font.GothamBold
        gatesNumLbl.TextSize = 14
        gatesNumLbl.TextColor3 = C_TEXT
        gatesNumLbl.TextXAlignment = Enum.TextXAlignment.Right
        gatesNumLbl.Text = "--"
        gatesNumLbl.Parent = hero
        UI.GatesNumLbl = gatesNumLbl

        local gatesSubLbl = Instance.new("TextLabel")
        gatesSubLbl.Size = UDim2.fromOffset(142, 13)
        gatesSubLbl.Position = UDim2.new(1, -154, 0, 26)
        gatesSubLbl.BackgroundTransparency = 1
        gatesSubLbl.Font = Enum.Font.Gotham
        gatesSubLbl.TextSize = 10
        gatesSubLbl.TextColor3 = C_MUTED
        gatesSubLbl.TextXAlignment = Enum.TextXAlignment.Right
        gatesSubLbl.Text = "NightSledGates"
        gatesSubLbl.Parent = hero
        UI.GatesSubLbl = gatesSubLbl

        local chartFrame = Instance.new("Frame")
        chartFrame.Size = UDim2.fromOffset(176, 26)
        chartFrame.Position = UDim2.fromOffset(12, 46)
        chartFrame.BackgroundTransparency = 1
        chartFrame.Parent = hero
        local chartLayout = Instance.new("UIListLayout")
        chartLayout.FillDirection = Enum.FillDirection.Horizontal
        chartLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
        chartLayout.Padding = UDim.new(0, 2)
        chartLayout.Parent = chartFrame

        UI.Bars = {}
        for i = 1, 20 do
            local bar = Instance.new("Frame")
            bar.Size = UDim2.fromOffset(6, 3)
            bar.BackgroundColor3 = C_PILL
            bar.BackgroundTransparency = 0.75
            bar.BorderSizePixel = 0
            bar.Parent = chartFrame
            Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 2)
            UI.Bars[i] = bar
        end

        local rateLbl = Instance.new("TextLabel")
        rateLbl.Size = UDim2.fromOffset(120, 20)
        rateLbl.Position = UDim2.new(1, -132, 0, 44)
        rateLbl.BackgroundTransparency = 1
        rateLbl.Font = Enum.Font.GothamBlack
        rateLbl.TextSize = 18
        rateLbl.TextColor3 = C_PILL
        rateLbl.TextXAlignment = Enum.TextXAlignment.Right
        rateLbl.Text = "Sync..."
        rateLbl.Parent = hero
        UI.RateLbl = rateLbl

        local rateSubLbl = Instance.new("TextLabel")
        rateSubLbl.Size = UDim2.fromOffset(120, 13)
        rateSubLbl.Position = UDim2.new(1, -132, 0, 64)
        rateSubLbl.BackgroundTransparency = 1
        rateSubLbl.Font = Enum.Font.Gotham
        rateSubLbl.TextSize = 10
        rateSubLbl.TextColor3 = C_MUTED
        rateSubLbl.TextXAlignment = Enum.TextXAlignment.Right
        rateSubLbl.Text = "per hour (real)"
        rateSubLbl.Parent = hero

        local etaLbl = Instance.new("TextLabel")
        etaLbl.Size = UDim2.new(1, -24, 0, 15)
        etaLbl.Position = UDim2.fromOffset(12, 79)
        etaLbl.BackgroundTransparency = 1
        etaLbl.Font = Enum.Font.GothamBold
        etaLbl.TextSize = 11
        etaLbl.TextColor3 = C_TEXT
        etaLbl.TextXAlignment = Enum.TextXAlignment.Left
        etaLbl.Text = "Night 1 | Runs:0 | +0 gates"
        etaLbl.Parent = hero
        UI.EtaLbl = etaLbl

        local subRowLbl = Instance.new("TextLabel")
        subRowLbl.Size = UDim2.new(1, -24, 0, 14)
        subRowLbl.Position = UDim2.fromOffset(12, 95)
        subRowLbl.BackgroundTransparency = 1
        subRowLbl.Font = Enum.Font.Gotham
        subRowLbl.TextSize = 10
        subRowLbl.TextColor3 = C_MUTED
        subRowLbl.TextXAlignment = Enum.TextXAlignment.Left
        subRowLbl.Text = "Dice[0]: Idle | Coins:-- | AR:--"
        subRowLbl.Parent = hero
        UI.SubRowLbl = subRowLbl

        local whRowLbl = Instance.new("TextLabel")
        whRowLbl.Size = UDim2.new(1, -24, 0, 13)
        whRowLbl.Position = UDim2.fromOffset(12, 111)
        whRowLbl.BackgroundTransparency = 1
        whRowLbl.Font = Enum.Font.Gotham
        whRowLbl.TextSize = 10
        whRowLbl.TextColor3 = C_MUTED
        whRowLbl.TextXAlignment = Enum.TextXAlignment.Left
        whRowLbl.Text = "Webhook: Đang kiểm tra..."
        whRowLbl.Parent = hero
        UI.WhRowLbl = whRowLbl

        local sledInfoLbl = Instance.new("TextLabel")
        sledInfoLbl.Size = UDim2.new(1, -24, 0, 28)
        sledInfoLbl.Position = UDim2.fromOffset(12, 174)
        sledInfoLbl.BackgroundTransparency = 1
        sledInfoLbl.Font = Enum.Font.GothamMedium
        sledInfoLbl.TextSize = 11
        sledInfoLbl.TextColor3 = C_MUTED
        sledInfoLbl.TextXAlignment = Enum.TextXAlignment.Left
        sledInfoLbl.TextYAlignment = Enum.TextYAlignment.Top
        sledInfoLbl.TextWrapped = true
        sledInfoLbl.Text = "Sled: Starting Night 1..."
        sledInfoLbl.Parent = main
        UI.SledInfoLbl = sledInfoLbl

        local toggleBtn = Instance.new("TextButton")
        toggleBtn.Size = UDim2.new(1, -20, 0, 36)
        toggleBtn.Position = UDim2.new(0, 10, 1, -44)
        toggleBtn.BackgroundColor3 = C_ORANGE
        toggleBtn.TextColor3 = Color3.fromRGB(16, 18, 22)
        toggleBtn.Font = Enum.Font.GothamBlack
        toggleBtn.TextSize = 14
        toggleBtn.Text = "Stop farm"
        toggleBtn.Parent = main
        Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(0, 9)
        UI.ToggleBtn = toggleBtn

        toggleBtn.MouseButton1Click:Connect(function()
            K.farming = not K.farming
            toggleBtn.BackgroundColor3 = K.farming and C_ORANGE or C_GREEN
            toggleBtn.Text = K.farming and "Stop farm" or "Start farm"
            K.stats.SledStatus = K.farming and "Resumed Night 1" or "Paused"
        end)
    end
end

local function deltaTag(delta)
    if type(delta) ~= "number" or delta == 0 then return "" end
    if delta > 0 then return string.format(' <font color="#3CE87A" size="12"><b>↑%s</b></font>', fmtComma(delta))
    else return string.format(' <font color="#FF4D4F" size="12"><b>↓%s</b></font>', fmtComma(math.abs(delta))) end
end

function UI.Update()
    if not UI.RankLbl then return end
    pcall(function()
        local rankStr = LB.smashedRank and ("#" .. fmtComma(LB.smashedRank)) or "Unranked"
        UI.RankLbl.Text = rankStr .. deltaTag(LB.rankDelta)
        UI.GatesNumLbl.Text = LB.smashedScore > 0 and (fmtComma(LB.smashedScore) .. deltaTag(LB.scoreDelta)) or "--"
        UI.GatesSubLbl.Text = tostring(LB.smashedId)
        UI.RateLbl.Text = LB.perHour and shorten(LB.perHour) or "Sync..."
    end)
    pcall(function()
        local realGain = (LB.startScore and LB.smashedScore >= LB.startScore) and (LB.smashedScore - LB.startScore) or 0
        local nightTag = (Sled.actualNight and Sled.actualNight ~= cfg.SelectedNight)
            and string.format("N%d[Real:%d!]", cfg.SelectedNight, Sled.actualNight)
            or ("Night " .. tostring(cfg.SelectedNight))
        UI.EtaLbl.Text = string.format("%s | Runs:%d | +%s gates | %s",
            nightTag, K.stats.Runs, fmtComma(realGain), fmtDuration(os.clock() - K.startTime))
    end)
    pcall(function()
        local coinsVal = balance()
        local coinsStr = coinsVal > 0 and shorten(coinsVal) or "--"
        UI.SubRowLbl.Text = string.format("Dice[%d]: %s | Coins:%s | AR:%s",
            tonumber(K.stats.DiceUsed) or 0, tostring(K.stats.DiceStatus or "Idle"), coinsStr, tostring(K.stats.AutoRideState or "--"))
    end)
    pcall(function()
        local url = tostring(cfg.WebhookURL or ""):gsub("%s+", "")
        UI.WhRowLbl.Text = url ~= ""
            and ("Webhook 1h sau: " .. fmtClock(WH.nextSendAt - os.clock()) .. "  (W: test | 3D: toggle)")
            or "Webhook: Chưa gắn URL  (3D: bật/tắt 3D)"
    end)
    pcall(function()
        local maxVal = 1
        for _, v in ipairs(LB.history) do if v > maxVal then maxVal = v end end
        local offset = math.max(0, 20 - #LB.history)
        for i = 1, 20 do
            local bar = UI.Bars[i]
            if bar then
                local val = LB.history[i - offset]
                if val and val > 0 then
                    bar.Size = UDim2.fromOffset(6, math.clamp(math.floor((val / maxVal) * 22) + 4, 4, 26))
                    bar.BackgroundTransparency = 0.1
                else
                    bar.Size = UDim2.fromOffset(6, 3); bar.BackgroundTransparency = 0.75
                end
            end
        end
    end)
    pcall(function()
        local ramMb = 0
        pcall(function() ramMb = math.floor(StatsService:GetTotalMemoryUsageMb() + 0.5) end)
        local loc = inNightSled() and "In Run" or (inEvent() and "Lobby" or "Joining")
        UI.SledInfoLbl.Text = string.format("Sled [%s]: %s | Rolls:%s | RAM:%dMB",
            loc, tostring(K.stats.SledStatus or ""), shorten(K.stats.Rolls), ramMb)
    end)
end

-- ============================================================
-- 7. KHỞI CHẠY TOÀN BỘ VÒNG LẶP
-- ============================================================
local function spawnLoop(name, interval, fn)
    task.spawn(function()
        while alive() do
            local ok, err = pcall(fn)
            if not ok then K.stats.SledStatus = name .. ": " .. tostring(err) end
            task.wait(interval)
        end
    end)
end

startRollWorkers()

local joinFails = 0
spawnLoop("Join", 4, function()
    if not K.farming or inEvent() or inNightSled() then joinFails = 0; return end
    if joinFails >= 3 then joinFails = 0; task.wait(25); return end
    if not Sled.EnterEvent() then joinFails += 1 end
end)

spawnLoop("Night1", 0.12, Sled.SelectorPass)
spawnLoop("AutoRide", 1.0, Sled.CheckInGameAutoRide)
spawnLoop("LockNight1", 1.5, Sled.EnforceSelectedNight)
spawnLoop("SmartDice", 0.6, Dice.Pass)
spawnLoop("SledBuy", 1.5, Sled.BuyPass)
spawnLoop("SledUp", 1.2, Sled.UpgradePass)
spawnLoop("Equip", 4.0, Sled.AutoEquipBest)
spawnLoop("Santa", 0.6, Sled.EvilSantaPass)
spawnLoop("TreeCheck", 30, readTreeProgress)

spawnLoop("Leaderboard", 3.0, function()
    LB.Refresh()
    WH.CaptureBaseline()
    local now = os.clock()
    if now >= WH.nextSendAt then
        WH.nextSendAt = now + WH.interval
        if tostring(cfg.WebhookURL or ""):gsub("%s+", "") ~= "" then
            WH.SendReport("hourly")
        end
    end
end)

spawnLoop("GUI", 1.25, function()
    LB.SampleChart()
    UI.Update()
end)

task.spawn(function()
    task.wait(0.4)
    if alive() then
        pcall(Sled.CheckInGameAutoRide)
        pcall(Sled.EnforceSelectedNight)
        pcall(Sled.AutoEquipBest)
        pcall(readTreeProgress)
        pcall(LB.Refresh)
        WH.CaptureBaseline()
        pcall(UI.Update)
        if K.farming and not inEvent() and not inNightSled() then Sled.EnterEvent() end
        if cfg.SendWebhookOnStart and tostring(cfg.WebhookURL or ""):gsub("%s+", "") ~= "" then
            task.wait(2); WH.SendReport("manual")
        end
    end
end)

local function toggle3DUnified(forceState)
    if type(genv.XuantamToggle3D) == "function" then
        return genv.XuantamToggle3D(forceState)
    end
    local nextOn = (forceState ~= nil) and (forceState == true) or K.blackScreenOn
    pcall(RunService.Set3dRenderingEnabled, RunService, nextOn)
    if type(K.setBlackScreen) == "function" then
        K.setBlackScreen(not nextOn)
    end
    return nextOn
end

genv.XuanTamHub = {
    Config = cfg,
    Stats = K.stats,
    Leaderboard = LB,
    SendWebhook = function() return WH.SendReport("manual") end,
    Toggle3D = toggle3DUnified,
    ToggleBlackScreen = function(v)
        if type(K.setBlackScreen) == "function" then
            return K.setBlackScreen(v ~= nil and (v == true) or (not K.blackScreenOn))
        end
        return false
    end,
    FixLagStats = function() return type(genv.XuantamStats) == "function" and genv.XuantamStats() end,
    RefreshLB = LB.Refresh,
    Stop = function()
        K.alive = false
        K.farming = false
        K.inSledRun = false
        K.syncFpsNow = nil
        if type(Sled.RestoreSpeeds) == "function" then pcall(Sled.RestoreSpeeds) end
        genv.XuantamAntiAFK = false
        K.blackScreenOn = false
        K.tempAllowGui = nil
        for i = 1, #K.conns do
            pcall(function() K.conns[i]:Disconnect() end)
        end
        table_clear(K.conns)
        if UI.ScreenGui then pcall(UI.ScreenGui.Destroy, UI.ScreenGui); UI.ScreenGui = nil end
        if K.blackScreenGui then pcall(K.blackScreenGui.Destroy, K.blackScreenGui); K.blackScreenGui = nil end
        destroyGuiByNameEverywhere(BLACK_GUI_NAME)
        destroyGuiByNameEverywhere(ANTIAFK_OLD_GUI)
        if type(genv.XuantamOptiStop) == "function" then
            pcall(genv.XuantamOptiStop, 60)
        else
            pcall(RunService.Set3dRenderingEnabled, RunService, true)
        end
    end,
}
