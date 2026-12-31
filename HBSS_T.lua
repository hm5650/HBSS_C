if type(getgenv) ~= "function" or type(loadstring) ~= "function" then
    warn("[Gravel]: ur executor is missing getgenv/loadstring so gravel cant run at all :(")
    return
end
if getgenv().Graaaaaaaaaaaaaaaaaaaaaaavel_ then
    return
end

--me wants 2 choose dat a 1
local excusemesir = setmetatable({}, {
    __index = function(t, name)
        local svc = game:GetService(name)
        if cloneref then
            local ok, ref = pcall(cloneref, svc)
            if ok and ref then svc = ref end
        end
        rawset(t, name, svc)
        return svc
    end,
})
local TweenService = excusemesir.TweenService
local CoreGui = excusemesir.CoreGui
local Lighting = excusemesir.Lighting
local TextService = excusemesir.TextService
local RunService = excusemesir.RunService
local ContentProvider = excusemesir.ContentProvider
local normiee = "rbxassetid://107415934558527"
local glitchy = {
    "rbxassetid://126903901230171",
    "rbxassetid://108334175828481",
    "rbxassetid://76083829320576",
    "rbxassetid://77937445438901",
}
local soundhover = "rbxassetid://9120299810"
local soundclick = "rbxassetid://139246456147301"
local glitchsounds = {
    "rbxassetid://131507757356742",
    "rbxassetid://140043289814504",
    "rbxassetid://129687541350237",
}
local random = math.random
local rngTitles = {
    "Gravel.cc", "G.cc", "HBSS.cc", "Gravel-est", "Gravel-er",
    "Graaaavel.cc", "Gravelly.cc", "Gravel.com", "Hi! I'm Gravel.cc",
    "Gravel :3", "GRAVEL.CC >:D", "holy gravel.cc",
    "GravelGravelGravel.cc", "I like gravel", "Gravel.cheatcheat",
    "Gravel.yes", "Gravel.no", "Gravel.lua", "GRAVEL GRAVEL.CC",
    "rock solid ui", "gravel is not sand", "is gravel just sand",
    "gravel cute :3", "gravel go brr",
    "shovel upgrade 1+", "crushed rocks simulator", "the gravel experience"
}
-- only one selector at a time: a second copy would grab the camera mid-turn and leave it stuck
local shared_ = getgenv and getgenv()
if shared_ and shared_.HBSS_Selector and shared_.HBSS_Selector.Parent then return end
local ScreenGui = Instance.new("ScreenGui")
local blur = Instance.new("BlurEffect")
local bg = Instance.new("Frame")
local glitchFrame = Instance.new("Frame")
local mainImg = Instance.new("ImageLabel")
ScreenGui.Name = "option"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 2147483646
-- cover the notch too
pcall(function() ScreenGui.ScreenInsets = Enum.ScreenInsets.None end)
pcall(function() ScreenGui.ClipToDeviceSafeArea = false end)
pcall(function() ScreenGui.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None end)
ScreenGui.Parent = CoreGui
if shared_ then shared_.HBSS_Selector = ScreenGui end
blur.Size = 0
blur.Parent = Lighting
bg.Size = UDim2.fromScale(1, 1)
bg.BackgroundColor3 = Color3.new(0, 0, 0)
bg.BackgroundTransparency = 0
bg.BorderSizePixel = 0
bg.ZIndex = 0
bg.Parent = ScreenGui
glitchFrame.Size = UDim2.fromScale(1, 1)
glitchFrame.BackgroundColor3 = Color3.new(0, 0, 0)
glitchFrame.BackgroundTransparency = 1
glitchFrame.ZIndex = 100
glitchFrame.Parent = ScreenGui
mainImg.Name = "MainImage"
mainImg.ImageColor3 = Color3.fromRGB(255, 255, 255)
mainImg.AnchorPoint = Vector2.new(0.5, 0.5)
mainImg.Image = normiee
mainImg.ZIndex = 1
mainImg.BorderSizePixel = 0
mainImg.Size = UDim2.new(0, 370, 0, 320)
mainImg.Position = UDim2.new(0.5, 0, 0.5, 0)
mainImg.ScaleType = Enum.ScaleType.Fit
mainImg.BackgroundTransparency = 1
mainImg.ImageTransparency = 1
mainImg.Parent = ScreenGui
local originalPos = UDim2.new(0.5, 0, 0.5, 0)
local morphing = false
local badgeHooks = {}
local function glitch(offset)
    if morphing then return end
    if offset and offset > 0 then
        for _, hook in ipairs(badgeHooks) do hook(offset) end
        mainImg.Position = UDim2.new(
            0.5,
            (random(0, 1) == 0 and -offset or offset),
            0.5,
            (random(0, 1) == 0 and -offset or offset)
        )
        mainImg.Image = glitchy[random(1, #glitchy)]
    else
        mainImg.Position = originalPos
        mainImg.Image = normiee
    end
end
local soundPool = {}
for i, id in ipairs(glitchsounds) do
    local s = Instance.new("Sound")
    s.SoundId = id
    s.Volume = 0.12
    s.Parent = ScreenGui
    soundPool[i] = s
end
local function playGlitch()
    local s = soundPool[random(1, #soundPool)]
    if s then s:Play() end
end
local hoverSoundPool = {}
for i, id in ipairs(glitchsounds) do
    local s = Instance.new("Sound")
    s.SoundId = id
    s.Volume = 0.04
    s.Parent = ScreenGui
    hoverSoundPool[i] = s
end
local hoverIndex = 0
local function playHoverGlitch()
    hoverIndex = hoverIndex + 1
    if hoverIndex > #hoverSoundPool then
        hoverIndex = 1
    end
    local s = hoverSoundPool[hoverIndex]
    if s then
        s:Stop()
        s:Play()
    end
end
local function playSound(id, vol)
    local s = Instance.new("Sound")
    s.SoundId = id
    s.Volume = vol or 0.2
    s.Parent = ScreenGui
    s:Play()
    task.delay(3, function() s:Destroy() end)
end
local function makeLabel(name, pos, size, text, align)
    local l = Instance.new("TextLabel")
    l.Name = name
    l.BackgroundTransparency = 1
    l.TextColor3 = Color3.fromRGB(255, 255, 255)
    l.TextSize = 12
    l.Font = Enum.Font.Code
    l.TextXAlignment = align or Enum.TextXAlignment.Left
    l.TextYAlignment = Enum.TextYAlignment.Top
    l.Text = text
    l.TextTransparency = 1
    l.Size = UDim2.new(0, size.X, 0, size.Y)
    l.Position = UDim2.new(0, pos.X, 0, pos.Y)
    l.ZIndex = 2
    l.Parent = mainImg
    return l
end
local titleLabel = makeLabel(
    "Title",
    Vector2.new(120, 26),
    Vector2.new(200, 16),
    "Gravel.cc",
    Enum.TextXAlignment.Right
)
titleLabel.TextSize = 14
local subtitleLabel = makeLabel(
    "Subtitle",
    Vector2.new(80, 44),
    Vector2.new(240, 14),
    "choose ur adventure or smth",
    Enum.TextXAlignment.Right
)
subtitleLabel.TextSize = 10
subtitleLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
local closeBtn = Instance.new("TextButton")
closeBtn.Name = "TextButton"
closeBtn.Visible = true
closeBtn.TextWrapped = true
closeBtn.BorderMode = Enum.BorderMode.Outline
closeBtn.TextTransparency = 1
closeBtn.TextStrokeTransparency = 1
closeBtn.AnchorPoint = Vector2.new(0, 0)
closeBtn.AutomaticSize = Enum.AutomaticSize.None
closeBtn.ClipsDescendants = false
closeBtn.LayoutOrder = 0
closeBtn.Selectable = false
closeBtn.ZIndex = 5
closeBtn.BorderSizePixel = 0
closeBtn.Size = UDim2.new(0, 43, 0, 25)
closeBtn.Active = true
closeBtn.RichText = false
closeBtn.TextSize = 15
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.BorderColor3 = Color3.fromRGB(0, 0, 0)
closeBtn.Text = "X"
closeBtn.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
closeBtn.AutoButtonColor = true
closeBtn.Rotation = 0
closeBtn.Font = Enum.Font.Code
closeBtn.BackgroundTransparency = 1
closeBtn.Position = UDim2.new(0, 315, 0, 15)
closeBtn.TextXAlignment = Enum.TextXAlignment.Center
closeBtn.TextYAlignment = Enum.TextYAlignment.Center
closeBtn.TextScaled = false
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Parent = mainImg
local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 10)
closeCorner.Parent = closeBtn
local closeGradient = Instance.new("UIGradient")
closeGradient.Enabled = true
closeGradient.Transparency = NumberSequence.new(0)
closeGradient.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(0, 0, 0))
closeGradient.Rotation = 180
closeGradient.Parent = closeBtn
local function makeOptionButton(text, desc, yPos)
    local btn = Instance.new("TextButton")
    btn.Name = "Option_" .. text
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.AutoButtonColor = false
    btn.Size = UDim2.new(0, 200, 0, 40)
    btn.Position = UDim2.new(0, 12, 0, yPos)
    btn.ZIndex = 3
    btn.TextTransparency = 1
    btn.Parent = mainImg
    local line1 = Instance.new("TextLabel")
    line1.BackgroundTransparency = 1
    line1.Text = "> " .. text
    line1.TextColor3 = Color3.fromRGB(255, 255, 255)
    line1.TextSize = 12
    line1.Font = Enum.Font.Code
    line1.TextXAlignment = Enum.TextXAlignment.Left
    line1.TextYAlignment = Enum.TextYAlignment.Top
    line1.Size = UDim2.new(1, 0, 0, 14)
    line1.Position = UDim2.new(0, 0, 0, 0)
    line1.TextTransparency = 1
    line1.ZIndex = 4
    line1.Parent = btn
    local line2 = Instance.new("TextLabel")
    line2.BackgroundTransparency = 1
    line2.Text = "  " .. desc
    line2.TextColor3 = Color3.fromRGB(140, 140, 140)
    line2.TextSize = 10
    line2.Font = Enum.Font.Code
    line2.TextXAlignment = Enum.TextXAlignment.Left
    line2.TextYAlignment = Enum.TextYAlignment.Top
    line2.Size = UDim2.new(1, 0, 0, 24)
    line2.Position = UDim2.new(0, 0, 0, 16)
    line2.TextWrapped = true
    line2.TextTransparency = 1
    line2.ZIndex = 4
    line2.Parent = btn
    return btn, line1, line2
end
local legacyBtn, lLegacy1, lLegacy2 = makeOptionButton(
    "LEGACY VERSION",
    "ts is super old ignore ts & also It won't get updates",
    75
)
local newBtn, lNew1, lNew2 = makeOptionButton(
    "NEW VERSION",
    "new bs and more new bs and stabler",
    145
)
local testBtn, lTest1, lTest2 = makeOptionButton(
    "TESTING VERSION",
    "newer bs, expect it's buggy, unfinished & lil bit untested",
    215
)
lTest2.TextColor3 = Color3.fromRGB(255, 170, 60)

local function readIndex(file)
    local n = 0
    pcall(function()
        if writefile and isfile and not isfile(file) then
            writefile(file, "0")
        end
        if isfile and isfile(file) then
            n = tonumber((readfile(file):match("%d+"))) or 0
        end
    end)
    return n
end
local newIndex = readIndex("Index.grvl")
local testIndex = readIndex("Index.tstgrvl")
print(("[HBSS] Index.grvl is %d | Index.tstgrvl is %d"):format(newIndex, testIndex))
local newUpdated = newIndex > testIndex
local testUpdated = testIndex > newIndex
print(newUpdated and "[HBSS] New Version is the recently updated one" or testUpdated and "[HBSS] Testing Version is the recently updated one" or "[HBSS] no version is ahead of the other")

local BADGE_TEXT = "[ UPD ]"
local BADGE_GLITCH = {"[ UP? ]", "[ #PD ]", "[ U_D ]", "[ UPD_", "[ 0PD ]", "[UPD  ]", "[ UP\\ ]", "[ !PD ]"}
local WHITE, BLACK = Color3.new(1, 1, 1), Color3.new(0, 0, 0)
local function makeBadge(btn, line1)
    local huge = Vector2.new(1e4, 1e4)
    local font, size = Enum.Font.Code, 10
    local tsz = TextService:GetTextSize(BADGE_TEXT, size, font, huge)
    local w, h = math.ceil(tsz.X) + 8, math.ceil(tsz.Y) + 4
    local titleW = TextService:GetTextSize(line1.Text, line1.TextSize, line1.Font, huge).X
    local baseX = math.floor(titleW) + 10
    local badge = Instance.new("TextLabel")
    badge.Name = "UPD"
    badge.Text = BADGE_TEXT
    badge.Font = font
    badge.TextSize = size
    badge.TextColor3 = WHITE
    badge.BackgroundColor3 = BLACK
    badge.BackgroundTransparency = 1
    badge.TextTransparency = 1
    badge.BorderSizePixel = 0
    badge.Active = false
    badge.Size = UDim2.fromOffset(w, h)
    badge.Position = UDim2.fromOffset(baseX, 0)
    badge.ZIndex = 6
    badge.Parent = btn
    local S = {hovered = false, energy = 0, flash = 0, hop = 0, t = random() * 10}
    local lastInv
    local conn
    conn = RunService.Heartbeat:Connect(function(dt)
        if not badge.Parent then conn:Disconnect() return end
        S.t += dt
        S.energy = math.max(0, S.energy - dt * 2.5)
        S.flash = math.max(0, S.flash - dt)
        S.hop = S.hop * math.exp(-dt * 7)
        local speed = S.hovered and 5 or 2.2
        local amp = S.hovered and 3 or 2
        local x = math.sin(S.t * speed * 0.5) * 0.8
        local y = math.sin(S.t * speed) * amp + math.sin(S.t * speed * 2.3) * 0.6 - S.hop
        local e = S.energy
        if e > 0.05 then
            x += (random() - 0.5) * 2 * e * 7
            y += (random() - 0.5) * 2 * e * 4
            badge.Text = random() < 0.5 and BADGE_GLITCH[random(1, #BADGE_GLITCH)] or BADGE_TEXT
            badge.Rotation = (random() - 0.5) * e * 6
        else
            if badge.Text ~= BADGE_TEXT then badge.Text = BADGE_TEXT end
            badge.Rotation = 0
        end
        badge.Position = UDim2.fromOffset(baseX + math.floor(x + 0.5), math.floor(y + 0.5))
        local inv = S.hovered ~= (S.flash > 0)
        if inv ~= lastInv then
            lastInv = inv
            badge.BackgroundColor3 = inv and WHITE or BLACK
            badge.TextColor3 = inv and BLACK or WHITE
        end
    end)
    table.insert(badgeHooks, function(offset)
        S.energy = math.max(S.energy, math.clamp(offset / 12, 0.25, 1))
        if offset >= 5 and random() < 0.6 then S.flash = 0.06 end
    end)
    return {label = badge, state = S}
end
local function badgeHover(b, on)
    if not b then return end
    b.state.hovered = on
    b.state.hop = on and 4 or 0
    b.state.energy = math.max(b.state.energy, 0.4)
    b.state.flash = 0.06
end
local force = getgenv().HBSS_BadgeTest
if force then
    newUpdated = force == "new" or force == "both"
    testUpdated = force == "test" or force == "both"
end
local newBadge = newUpdated and makeBadge(newBtn, lNew1) or nil
local testBadge = testUpdated and makeBadge(testBtn, lTest1) or nil
local function onHover(l1, l2, hovered)
    TweenService:Create(l1, TweenInfo.new(0.15), {
        TextColor3 = hovered and Color3.fromRGB(120, 255, 120) or Color3.fromRGB(255, 255, 255)
    }):Play()
    TweenService:Create(l2, TweenInfo.new(0.15), {
        TextColor3 = hovered and Color3.fromRGB(180, 255, 180) or Color3.fromRGB(140, 140, 140)
    }):Play()
end
legacyBtn.MouseEnter:Connect(function()
    onHover(lLegacy1, lLegacy2, true)
    playSound(soundhover, 0.15)
    playHoverGlitch()
    glitch(random(2, 6))
    task.delay(0.1, function() glitch(0) end)
end)
legacyBtn.MouseLeave:Connect(function() onHover(lLegacy1, lLegacy2, false) end)
newBtn.MouseEnter:Connect(function()
    onHover(lNew1, lNew2, true)
    badgeHover(newBadge, true)
    playSound(soundhover, 0.15)
    playHoverGlitch()
    glitch(random(2, 6))
    task.delay(0.1, function() glitch(0) end)
end)
newBtn.MouseLeave:Connect(function()
    onHover(lNew1, lNew2, false)
    badgeHover(newBadge, false)
end)
testBtn.MouseEnter:Connect(function()
    onHover(lTest1, lTest2, true)
    badgeHover(testBadge, true)
    lTest2.TextColor3 = Color3.fromRGB(255, 210, 120)
    playSound(soundhover, 0.15)
    playHoverGlitch()
    glitch(random(2, 6))
    task.delay(0.1, function() glitch(0) end)
end)
testBtn.MouseLeave:Connect(function()
    onHover(lTest1, lTest2, false)
    badgeHover(testBadge, false)
    TweenService:Create(lTest2, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(255, 170, 60)}):Play()
end)
closeBtn.MouseEnter:Connect(function()
    playSound(soundhover, 0.15)
    playHoverGlitch()
    glitch(random(2, 6))
    task.delay(0.1, function() glitch(0) end)
    TweenService:Create(closeBtn, TweenInfo.new(0.15), {
        BackgroundTransparency = 0.7
    }):Play()
end)
closeBtn.MouseLeave:Connect(function()
    TweenService:Create(closeBtn, TweenInfo.new(0.15), {
        BackgroundTransparency = 1
    }):Play()
end)
task.spawn(function()
    local last = 0
    while ScreenGui and ScreenGui.Parent do
        if tick() - last > random(4, 9) then
            local t = TweenService:Create(titleLabel, TweenInfo.new(0.3), {TextTransparency = 1})
            t:Play()
            t.Completed:Wait()
            titleLabel.Text = rngTitles[random(1, #rngTitles)]
            TweenService:Create(titleLabel, TweenInfo.new(0.3), {TextTransparency = 0}):Play()
            last = tick()
        end
        task.wait(0.5)
    end
end)
task.spawn(function()
    while ScreenGui and ScreenGui.Parent do
        if random() < 0.55 then
            glitch(random(2, 8))
            playGlitch()
            task.wait(random(1, 4) / 10)
            glitch(0)
        end
        task.wait(1.5)
    end
end)
-- ===== intro: camera turns around (or noclips into the backrooms) =====
local WALL_URL = "https://raw.githubusercontent.com/hm5650/HBSS_C/refs/heads/main/assets/imgs/occlusionwall.png"
local WALL_PATH = "Gravel_Saves/assets/imgs/occlusionwall.png"
local wallId
task.spawn(function()
    pcall(function()
        local gca = getcustomasset or getsynasset
        if not (gca and writefile and isfile and isfolder and makefolder) then return end
        for _, d in ipairs({"Gravel_Saves", "Gravel_Saves/assets", "Gravel_Saves/assets/imgs"}) do
            if not isfolder(d) then makefolder(d) end
        end
        if not isfile(WALL_PATH) then
            local body = game:HttpGet(WALL_URL)
            if body:sub(1, 4) ~= "\137PNG" then return end
            writefile(WALL_PATH, body)
        end
        wallId = gca(WALL_PATH)
    end)
end)

-- one half of the wall image = one soft edge. its thickness never changes, only the length
local function makeEdge(parent, rightSide)
    local edge
    if wallId then
        edge = Instance.new("ImageLabel")
        edge.Image = wallId
        edge.ImageRectSize = Vector2.new(512, 1024)
        edge.ImageRectOffset = Vector2.new(rightSide and 512 or 0, 0)
        edge.BackgroundTransparency = 1
        pcall(function() ContentProvider:PreloadAsync({edge}) end)
    else
        edge = Instance.new("Frame")
        edge.BackgroundColor3 = Color3.new(0, 0, 0)
        local g = Instance.new("UIGradient")
        g.Transparency = NumberSequence.new(rightSide and 0 or 1, rightSide and 1 or 0)
        g.Parent = edge
    end
    edge.BorderSizePixel = 0
    edge.AnchorPoint = Vector2.new(0.5, 0.5)
    edge.ZIndex = 200
    edge.Parent = parent
    return edge
end
local function block(parent, color, z)
    local f = Instance.new("Frame")
    f.BackgroundColor3 = color
    f.BorderSizePixel = 0
    f.ZIndex = z
    f.Parent = parent
    return f
end

-- drives the real camera for `length` seconds, pose(a) gets 0..1
local function animate(length, step)
    local t = 0
    while t < length do
        t = t + math.min(RunService.RenderStepped:Wait(), 1 / 20)
        step(math.min(t / length, 1))
    end
end
local function ease(a) return a < 0.5 and 4 * a * a * a or 1 - (-2 * a + 2) ^ 3 / 2 end

local function intro()
    bg.BackgroundTransparency = 1
    blur.Size = 0
    mainImg.Visible = false -- no clicking the selector before you can see it
    local t0 = os.clock()
    while not wallId and os.clock() - t0 < 2.5 do task.wait() end

    local test = getgenv().HBSS_TransitionTest
    local backrooms = test == "backrooms" or (test ~= "turn" and math.random() < 0.25)
    local screen = ScreenGui.AbsoluteSize
    local W, H = screen.X, screen.Y
    local stage = Instance.new("Frame")
    stage.BackgroundTransparency = 1
    stage.Size = UDim2.fromScale(1, 1)
    stage.ZIndex = 200
    stage.Parent = ScreenGui
    local cam = excusemesir.Workspace.CurrentCamera
    local oldType, start = nil, nil
    local pose
    local bindName = tostring(math.random(1e8, 9e8))
    if cam then
        oldType, start = cam.CameraType, cam.CFrame
        cam.CameraType = Enum.CameraType.Scriptable
        pose = start
        RunService:BindToRenderStep(bindName, Enum.RenderPriority.Camera.Value + 10, function() cam.CFrame = pose end)
    end
    local function restore()
        if not start then return end
        RunService:UnbindFromRenderStep(bindName)
        cam.CFrame = start
        cam.CameraType = oldType
        start = nil
    end
    local function turned(yaw)
        return CFrame.new(start.Position) * CFrame.Angles(0, yaw, 0) * (start - start.Position)
    end

    local ok, err = pcall(function()
        if not backrooms then
            -- soft edge + solid middle + soft edge, sweeping across with the turn
            local thick, body = H / 2, W + 160
            local bar = Instance.new("Frame")
            bar.BackgroundTransparency = 1
            bar.Size = UDim2.fromOffset(body, H + 160)
            bar.ZIndex = 200
            bar.Parent = stage
            local solid = block(bar, Color3.new(0, 0, 0), 200)
            solid.Size = UDim2.fromScale(1, 1)
            for side = 1, 2 do
                local edge = makeEdge(bar, side == 2)
                edge.Size = UDim2.fromOffset(thick, H + 160)
                edge.Position = UDim2.new(side == 1 and 0 or 1, side == 1 and -thick / 2 + 1 or thick / 2 - 1, 0.5, 0)
            end
            local from, mid, to = W + thick, -80, -body - thick
            bar.Position = UDim2.fromOffset(from, -80)
            playGlitch()
            animate(0.9, function(a)
                local e = ease(a)
                if start then pose = turned(math.pi * e) end
                bar.Position = UDim2.fromOffset(from + (mid - from) * e, -80)
                blur.Size = 16 * math.sin(a * math.pi)
            end)
            bg.BackgroundTransparency = 0
            restore()
            mainImg.Visible = true
            mainImg.ImageTransparency = 0 -- the selector is already standing there behind the wall
            animate(0.7, function(a)
                bar.Position = UDim2.fromOffset(mid + (to - mid) * ease(a), -80)
            end)
        else
            -- noclip: the floor line climbs the screen as the camera goes under it
            local floorY, floorColor = nil, Color3.fromRGB(115, 105, 0)
            if start then
                local params = RaycastParams.new()
                params.FilterType = Enum.RaycastFilterType.Exclude
                local me = excusemesir.Players.LocalPlayer.Character
                params.FilterDescendantsInstances = me and {me} or {}
                local hit = excusemesir.Workspace:Raycast(start.Position, Vector3.new(0, -500, 0), params)
                if hit then
                    floorY = hit.Position.Y
                    local c = hit.Instance:IsA("Terrain") and hit.Instance:GetMaterialColor(hit.Material) or hit.Instance.Color
                    floorColor = Color3.new(c.R * 0.75, c.G * 0.75, c.B * 0.75)
                end
                floorY = floorY or start.Position.Y - 8
            end

            local band = H * 0.45
            local ground = Instance.new("Frame")
            ground.BackgroundTransparency = 1
            ground.Size = UDim2.fromOffset(W + 160, H * 3)
            ground.Position = UDim2.fromOffset(-80, H + 100)
            ground.ZIndex = 200
            ground.Parent = stage
            local lip = block(ground, Color3.new(0, 0, 0), 200) -- faint shade on the surface
            lip.Size = UDim2.new(1, 0, 0, H * 0.07)
            lip.Position = UDim2.fromOffset(0, -H * 0.07)
            local shade = Instance.new("UIGradient")
            shade.Rotation = 90
            shade.Transparency = NumberSequence.new(1, 0.85)
            shade.Parent = lip
            local cut = block(ground, floorColor, 200) -- the inside of the floor
            cut.Size = UDim2.new(1, 0, 0, band)
            local dark = makeEdge(ground, false) -- occlusion wall on its side: light dies with depth
            dark.Rotation = 90
            dark.ZIndex = 201
            dark.Size = UDim2.fromOffset(band, W + 160)
            dark.Position = UDim2.new(0.5, 0, 0, band / 2)
            local below = block(ground, Color3.new(0, 0, 0), 202)
            below.Size = UDim2.new(1, 0, 0, H * 2.5)
            below.Position = UDim2.fromOffset(0, band - 1)

            playGlitch()
            animate(0.7, function(a)
                if not start then return end
                local k = 0.04 + 0.3 * a
                pose = start * CFrame.new((math.random() - 0.5) * k, (math.random() - 0.5) * k, 0)
                    * CFrame.Angles(0, 0, (math.random() - 0.5) * k * 0.15)
            end)
            playGlitch()
            local flat, level
            if start then
                flat = Vector3.new(start.LookVector.X, 0, start.LookVector.Z)
                flat = flat.Magnitude > 0.05 and flat.Unit or Vector3.new(0, 0, -1)
                level = CFrame.lookAt(start.Position, start.Position + flat).Rotation
            end
            animate(2.4, function(a)
                if start then
                    local f = math.min(a / 0.55, 1)
                    local y = start.Position.Y + (floorY + 0.35 - start.Position.Y) * f * f
                    pose = CFrame.new(start.Position.X, y, start.Position.Z)
                        * start.Rotation:Lerp(level, math.min(a * 3, 1))
                end
                local p = math.clamp((a - 0.38) / 0.62, 0, 1)
                p = p * p * (3 - 2 * p)
                ground.Position = UDim2.fromOffset(-80, (H + 100) - p * (H + 100 + band + 100))
            end)
            bg.BackgroundTransparency = 0
            restore()
            task.wait(0.8) -- light never reaches you in here
        end
    end)
    restore()
    bg.BackgroundTransparency = 0
    stage:Destroy()
    mainImg.Visible = true
    if not ok then warn("[HBSS] intro transition failed: " .. tostring(err)) end
end

local function idk()
    intro()
    blur.Size = 24
    glitchFrame.BackgroundTransparency = mainImg.ImageTransparency == 0 and 1 or 0
    task.wait(0.05)
    for i = 1, 6 do
        glitch(random(4, 12))
        playGlitch()
        task.wait(0.05)
        glitch(0)
        task.wait(0.03)
    end
    TweenService:Create(glitchFrame, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
    task.wait(0.2)
    TweenService:Create(mainImg, TweenInfo.new(0.4), {ImageTransparency = 0}):Play()
    task.wait(0.1)
    TweenService:Create(titleLabel, TweenInfo.new(0.4), {TextTransparency = 0}):Play()
    TweenService:Create(subtitleLabel, TweenInfo.new(0.4), {TextTransparency = 0}):Play()
    TweenService:Create(closeBtn, TweenInfo.new(0.4), {TextTransparency = 0, BackgroundTransparency = 1}):Play()
    task.wait(0.2)
    TweenService:Create(lLegacy1, TweenInfo.new(0.4), {TextTransparency = 0}):Play()
    TweenService:Create(lLegacy2, TweenInfo.new(0.4), {TextTransparency = 0}):Play()
    TweenService:Create(lNew1, TweenInfo.new(0.4), {TextTransparency = 0}):Play()
    TweenService:Create(lNew2, TweenInfo.new(0.4), {TextTransparency = 0}):Play()
    TweenService:Create(lTest1, TweenInfo.new(0.4), {TextTransparency = 0}):Play()
    TweenService:Create(lTest2, TweenInfo.new(0.4), {TextTransparency = 0}):Play()
    for _, b in ipairs({newBadge or false, testBadge or false}) do
        if b then TweenService:Create(b.label, TweenInfo.new(0.4), {TextTransparency = 0, BackgroundTransparency = 0}):Play() end
    end
end
local LOADER_SIZE = UDim2.new(0, 557, 0, 254)
local function morphToLoader()
    morphing = true
    mainImg.Position = originalPos
    local fade = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    for _, v in ipairs(mainImg:GetDescendants()) do
        if v:IsA("TextLabel") or v:IsA("TextButton") then
            TweenService:Create(v, fade, {TextTransparency = 1, BackgroundTransparency = 1}):Play()
        elseif v:IsA("ImageLabel") then
            TweenService:Create(v, fade, {ImageTransparency = 1}):Play()
        end
    end
    mainImg.BackgroundColor3 = Color3.new(0, 0, 0)
    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.new(1, 1, 1)
    stroke.Thickness = 2
    stroke.LineJoinMode = Enum.LineJoinMode.Miter
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Transparency = 1
    stroke.Parent = mainImg
    TweenService:Create(mainImg, fade, {ImageTransparency = 1, BackgroundTransparency = 0}):Play()
    TweenService:Create(stroke, fade, {Transparency = 0}):Play()
    TweenService:Create(blur, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = 0}):Play()
    task.wait(0.28)
    for _, v in ipairs(mainImg:GetDescendants()) do
        if v:IsA("GuiObject") then v.Visible = false end
    end
    local grow = TweenService:Create(mainImg, TweenInfo.new(0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {
        Size = LOADER_SIZE,
        Position = originalPos,
    })
    grow:Play()
    grow.Completed:Wait()
end
local busy = false
local function get(url, morph)
    if busy then return end
    busy = true
    if morph == false then
        local info = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        TweenService:Create(blur, info, {Size = 0}):Play()
        TweenService:Create(mainImg, info, {ImageTransparency = 1}):Play()
        TweenService:Create(bg, info, {BackgroundTransparency = 1}):Play()
        for _, v in ipairs(mainImg:GetDescendants()) do
            if v:IsA("TextLabel") or v:IsA("TextButton") then
                TweenService:Create(v, info, {TextTransparency = 1}):Play()
            end
            if v:IsA("ImageLabel") then
                TweenService:Create(v, info, {ImageTransparency = 1}):Play()
            end
        end
        task.wait(0.5)
        ScreenGui:Destroy()
        blur:Destroy()
        loadstring(game:HttpGet(url))()
        return
    end
    local src, srcErr
    task.spawn(function()
        local ok, res = pcall(function() return game:HttpGet(url) end)
        if ok then src = res else srcErr = res end
    end)
    morphToLoader()
    while not src and not srcErr do task.wait() end
    if srcErr then
        warn("[HBSS] download failed: " .. tostring(srcErr))
        ScreenGui:Destroy()
        blur:Destroy()
        return
    end
    local handed = false
    local conn
    conn = CoreGui.ChildAdded:Connect(function(c)
        if c:IsA("ScreenGui") and c ~= ScreenGui and c.DisplayOrder == 2147483647 then
            handed = true
        end
    end)
    task.spawn(function()
        local t0 = tick()
        while not handed and tick() - t0 < 20 do task.wait() end
        task.wait(0.25)
        conn:Disconnect()
        ScreenGui:Destroy()
        blur:Destroy()
    end)
    loadstring(src)()
end
local function closeGui()
    local info = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    TweenService:Create(blur, info, {Size = 0}):Play()
    TweenService:Create(mainImg, info, {ImageTransparency = 1}):Play()
    TweenService:Create(bg, info, {BackgroundTransparency = 1}):Play()
    for _, v in ipairs(mainImg:GetDescendants()) do
        if v:IsA("TextLabel") or v:IsA("TextButton") then
            TweenService:Create(v, info, {TextTransparency = 1}):Play()
        end
        if v:IsA("ImageLabel") then
            TweenService:Create(v, info, {ImageTransparency = 1}):Play()
        end
    end
    task.wait(0.4)
    ScreenGui:Destroy()
    blur:Destroy()
end
legacyBtn.MouseButton1Click:Connect(function()
    playSound(soundclick, 0.3)
    get("https://raw.githubusercontent.com/hm5650/HBSS/refs/heads/main/HBSS_Old.lua", false)
end)
newBtn.MouseButton1Click:Connect(function()
    playSound(soundclick, 0.3)
    get("https://raw.githubusercontent.com/hm5650/HBSS/refs/heads/main/HBSS_New.lua")
end)
testBtn.MouseButton1Click:Connect(function()
    playSound(soundclick, 0.3)
    get("https://raw.githubusercontent.com/hm5650/HBSS_C/refs/heads/main/HBSS_C.lua")
end)
closeBtn.MouseButton1Click:Connect(function()
    playSound(soundclick, 0.3)
    closeGui()
end)
idk()
