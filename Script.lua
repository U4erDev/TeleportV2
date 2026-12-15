local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local Config = {
	Name = "U4erDev",
	Destroyed = false,
	HitboxEnabled = false,
	HitboxSize = Vector3.new(9, 9, 9),
	Palette = {
		Black = Color3.fromRGB(12, 12, 16),
		DarkCard = Color3.fromRGB(20, 18, 28),
		Violet = Color3.fromRGB(139, 92, 246),
		Blue = Color3.fromRGB(59, 130, 246),
		White = Color3.fromRGB(248, 250, 252),
		Muted = Color3.fromRGB(148, 163, 184),
	},
	Connections = {},
	Visuals = {},
	OriginalParts = {},
}

local function trackConnection(conn)
	table.insert(Config.Connections, conn)
	return conn
end

local function getCharacter(player)
	local char = player and player.Character
	if not char then
		return nil
	end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hrp or not hum or hum.Health <= 0 then
		return nil
	end
	return char, hrp, hum
end

local function createCorner(parent, radius)
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, radius or 8)
	corner.Parent = parent
	return corner
end

local function createStroke(parent, color, thickness)
	local stroke = Instance.new("UIStroke")
	stroke.Color = color
	stroke.Thickness = thickness or 1.5
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = parent
	return stroke
end
local existingGui = PlayerGui:FindFirstChild("U4erDev_MinimalGui")
if existingGui then
	existingGui:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "U4erDev_MinimalGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = PlayerGui

local LoadFrame = Instance.new("Frame")
LoadFrame.Name = "LoadFrame"
LoadFrame.Size = UDim2.fromOffset(320, 130)
LoadFrame.Position = UDim2.fromScale(0.5, 0.5) - UDim2.fromOffset(160, 65)
LoadFrame.BackgroundColor3 = Config.Palette.Black
LoadFrame.BorderSizePixel = 0
LoadFrame.Parent = ScreenGui
createCorner(LoadFrame, 12)
createStroke(LoadFrame, Config.Palette.Violet, 2)

local LoadTitle = Instance.new("TextLabel")
LoadTitle.Size = UDim2.new(1, -24, 0, 32)
LoadTitle.Position = UDim2.fromOffset(12, 14)
LoadTitle.BackgroundTransparency = 1
LoadTitle.Text = Config.Name .. " // LOADING"
LoadTitle.TextColor3 = Config.Palette.White
LoadTitle.Font = Enum.Font.GothamBold
LoadTitle.TextSize = 16
LoadTitle.TextXAlignment = Enum.TextXAlignment.Left
LoadTitle.Parent = LoadFrame

local LoadStatus = Instance.new("TextLabel")
LoadStatus.Size = UDim2.new(1, -24, 0, 20)
LoadStatus.Position = UDim2.fromOffset(12, 46)
LoadStatus.BackgroundTransparency = 1
LoadStatus.Text = "Menyiapkan modul..."
LoadStatus.TextColor3 = Config.Palette.Blue
LoadStatus.Font = Enum.Font.GothamMedium
LoadStatus.TextSize = 12
LoadStatus.TextXAlignment = Enum.TextXAlignment.Left
LoadStatus.Parent = LoadFrame

local BarBg = Instance.new("Frame")
BarBg.Size = UDim2.new(1, -24, 0, 12)
BarBg.Position = UDim2.fromOffset(12, 82)
BarBg.BackgroundColor3 = Config.Palette.DarkCard
BarBg.BorderSizePixel = 0
BarBg.Parent = LoadFrame
createCorner(BarBg, 6)
createStroke(BarBg, Config.Palette.Blue, 1)

local BarFill = Instance.new("Frame")
BarFill.Size = UDim2.new(0, 0, 1, 0)
BarFill.BackgroundColor3 = Config.Palette.Violet
BarFill.BorderSizePixel = 0
BarFill.Parent = BarBg
createCorner(BarFill, 6)
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.fromOffset(290, 205)
MainFrame.Position = UDim2.fromScale(0.5, 0.5) - UDim2.fromOffset(145, 102)
MainFrame.BackgroundColor3 = Config.Palette.Black
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui
createCorner(MainFrame, 12)
createStroke(MainFrame, Config.Palette.Violet, 2)

local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 40)
Header.BackgroundColor3 = Config.Palette.DarkCard
Header.BorderSizePixel = 0
Header.Parent = MainFrame
createCorner(Header, 12)

local HeaderFix = Instance.new("Frame")
HeaderFix.Size = UDim2.new(1, 0, 0, 12)
HeaderFix.Position = UDim2.new(0, 0, 1, -12)
HeaderFix.BackgroundColor3 = Config.Palette.DarkCard
HeaderFix.BorderSizePixel = 0
HeaderFix.Parent = Header

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -56, 1, 0)
TitleLabel.Position = UDim2.fromOffset(14, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "U4erDev // 2 MODULES"
TitleLabel.TextColor3 = Config.Palette.White
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 14
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = Header

local AccentLine = Instance.new("Frame")
AccentLine.Size = UDim2.new(1, 0, 0, 2)
AccentLine.Position = UDim2.fromOffset(0, 40)
AccentLine.BackgroundColor3 = Config.Palette.Blue
AccentLine.BorderSizePixel = 0
AccentLine.Parent = MainFrame

local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Size = UDim2.fromOffset(28, 28)
CloseButton.Position = UDim2.new(1, -34, 0, 6)
CloseButton.BackgroundColor3 = Config.Palette.Violet
CloseButton.Text = "X"
CloseButton.TextColor3 = Config.Palette.White
CloseButton.Font = Enum.Font.GothamBold
CloseButton.TextSize = 14
CloseButton.BorderSizePixel = 0
CloseButton.Parent = Header
createCorner(CloseButton, 6)
createStroke(CloseButton, Config.Palette.White, 1)
local function clearPlayerVisuals(player)
	local bucket = Config.Visuals[player]
	if bucket then
		if bucket.Box and bucket.Box.Parent then
			bucket.Box:Destroy()
		end
		if bucket.Billboard and bucket.Billboard.Parent then
			bucket.Billboard:Destroy()
		end
		Config.Visuals[player] = nil
	end

	local orig = Config.OriginalParts[player]
	if orig and orig.Part and orig.Part.Parent then
		pcall(function()
			orig.Part.Size = orig.Size
			orig.Part.Transparency = orig.Transparency
			orig.Part.Material = orig.Material
			orig.Part.CanCollide = orig.CanCollide
		end)
	end
	Config.OriginalParts[player] = nil
end

local function ensurePlayerVisuals(player, char, hrp)
	if Config.Visuals[player] then
		return Config.Visuals[player]
	end

	if not Config.OriginalParts[player] then
		Config.OriginalParts[player] = {
			Part = hrp,
			Size = hrp.Size,
			Transparency = hrp.Transparency,
			Material = hrp.Material,
			CanCollide = hrp.CanCollide,
		}
	end

	local box = Instance.new("BoxHandleAdornment")
	box.Name = "U4_WhiteHitbox"
	box.Adornee = hrp
	box.Size = Config.HitboxSize
	box.Color3 = Config.Palette.White
	box.Transparency = 0.65
	box.AlwaysOnTop = true
	box.ZIndex = 5
	box.Parent = ScreenGui

	local billboard = Instance.new("BillboardGui")
	billboard.Name = "U4_InfoTag"
	billboard.Adornee = hrp
	billboard.Size = UDim2.fromOffset(150, 36)
	billboard.StudsOffset = Vector3.new(0, (Config.HitboxSize.Y * 0.5) + 1.5, 0)
	billboard.AlwaysOnTop = true
	billboard.Parent = ScreenGui

	local infoLabel = Instance.new("TextLabel")
	infoLabel.Size = UDim2.fromScale(1, 1)
	infoLabel.BackgroundColor3 = Config.Palette.Black
	infoLabel.BackgroundTransparency = 0.25
	infoLabel.TextColor3 = Config.Palette.White
	infoLabel.Font = Enum.Font.GothamBold
	infoLabel.TextSize = 11
	infoLabel.TextWrapped = true
	infoLabel.Parent = billboard
	createCorner(infoLabel, 6)
	createStroke(infoLabel, Config.Palette.Blue, 1)

	local entry = {
		Box = box,
		Billboard = billboard,
		Label = infoLabel,
	}
	Config.Visuals[player] = entry
	return entry
end

local function updateAllHitboxes()
	if not Config.HitboxEnabled or Config.Destroyed then
		for player in pairs(Config.Visuals) do
			clearPlayerVisuals(player)
		end
		return
	end

	local _, myHrp = getCharacter(LocalPlayer)
	if not myHrp then
		return
	end

	local activePlayers = {}
	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer then
			local char, hrp = getCharacter(player)
			if char and hrp then
				activePlayers[player] = true
				pcall(function()
					hrp.Size = Config.HitboxSize
					hrp.Transparency = 0.8
					hrp.Material = Enum.Material.Neon
					hrp.CanCollide = false
				end)

				local entry = ensurePlayerVisuals(player, char, hrp)
				local dist = math.floor((hrp.Position - myHrp.Position).Magnitude)
				entry.Box.Size = Config.HitboxSize
				entry.Billboard.StudsOffset = Vector3.new(0, (Config.HitboxSize.Y * 0.5) + 1.5, 0)
				entry.Label.Text = string.format("%s\n%.0f studs", player.DisplayName, dist)
			else
				clearPlayerVisuals(player)
			end
		end
	end

	for player in pairs(Config.Visuals) do
		if not activePlayers[player] then
			clearPlayerVisuals(player)
		end
	end
end
local function findNearestPlayer()
	local _, myHrp = getCharacter(LocalPlayer)
	if not myHrp then
		return nil, nil, math.huge
	end

	local nearestPlayer = nil
	local nearestHrp = nil
	local shortestDistance = math.huge

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer then
			local _, targetHrp = getCharacter(player)
			if targetHrp then
				local distance = (targetHrp.Position - myHrp.Position).Magnitude
				if distance < shortestDistance then
					shortestDistance = distance
					nearestPlayer = player
					nearestHrp = targetHrp
				end
			end
		end
	end

	return nearestPlayer, nearestHrp, shortestDistance
end

local function teleportToNearestPlayer()
	if Config.Destroyed then
		return false, "Script sudah dihapus"
	end

	local char, myHrp, myHum = getCharacter(LocalPlayer)
	if not char or not myHrp or not myHum then
		return false, "Karakter belum siap"
	end

	if myHum.Sit then
		myHum.Sit = false
		task.wait()
	end

	local targetPlayer, targetHrp, dist = findNearestPlayer()
	if not targetPlayer or not targetHrp then
		return false, "Tidak ada player lain"
	end

	local safeOffset = -targetHrp.CFrame.LookVector * 3.5 + Vector3.new(0, 1.5, 0)
	local destinationCFrame = CFrame.lookAt(targetHrp.Position + safeOffset, targetHrp.Position)

	local oldAnchor = myHrp.Anchored
	myHrp.AssemblyLinearVelocity = Vector3.zero
	myHrp.AssemblyAngularVelocity = Vector3.zero
	myHrp.Anchored = true

	char:PivotTo(destinationCFrame)
	myHrp.CFrame = destinationCFrame

	task.wait(0.03)
	myHrp.Anchored = oldAnchor

	return true, string.format("TP -> %s (%.0f st)", targetPlayer.DisplayName, dist)
end
local HitboxButton = Instance.new("TextButton")
HitboxButton.Name = "HitboxButton"
HitboxButton.Size = UDim2.new(1, -28, 0, 44)
HitboxButton.Position = UDim2.fromOffset(14, 56)
HitboxButton.BackgroundColor3 = Config.Palette.DarkCard
HitboxButton.Text = "WHITE HITBOX: OFF"
HitboxButton.TextColor3 = Config.Palette.White
HitboxButton.Font = Enum.Font.GothamBold
HitboxButton.TextSize = 13
HitboxButton.BorderSizePixel = 0
HitboxButton.Parent = MainFrame
createCorner(HitboxButton, 8)
createStroke(HitboxButton, Config.Palette.Violet, 1.5)

local TpButton = Instance.new("TextButton")
TpButton.Name = "TpButton"
TpButton.Size = UDim2.new(1, -28, 0, 44)
TpButton.Position = UDim2.fromOffset(14, 110)
TpButton.BackgroundColor3 = Config.Palette.Blue
TpButton.Text = "TP NEAREST PLAYER"
TpButton.TextColor3 = Config.Palette.White
TpButton.Font = Enum.Font.GothamBold
TpButton.TextSize = 13
TpButton.BorderSizePixel = 0
TpButton.Parent = MainFrame
createCorner(TpButton, 8)
createStroke(TpButton, Config.Palette.White, 1.5)

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Name = "StatusLabel"
StatusLabel.Size = UDim2.new(1, -28, 0, 24)
StatusLabel.Position = UDim2.fromOffset(14, 164)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "Status: Siap"
StatusLabel.TextColor3 = Config.Palette.Muted
StatusLabel.Font = Enum.Font.GothamMedium
StatusLabel.TextSize = 11
StatusLabel.TextXAlignment = Enum.TextXAlignment.Center
StatusLabel.Parent = MainFrame

local function destroyScript()
	if Config.Destroyed then
		return
	end
	Config.Destroyed = true
	Config.HitboxEnabled = false

	for _, conn in ipairs(Config.Connections) do
		if conn and conn.Connected then
			conn:Disconnect()
		end
	end
	table.clear(Config.Connections)

	for player in pairs(Config.Visuals) do
		clearPlayerVisuals(player)
	end

	if ScreenGui and ScreenGui.Parent then
		ScreenGui:Destroy()
	end
end

trackConnection(HitboxButton.MouseButton1Click:Connect(function()
	if Config.Destroyed then
		return
	end
	Config.HitboxEnabled = not Config.HitboxEnabled
	if Config.HitboxEnabled then
		HitboxButton.Text = "WHITE HITBOX: ON"
		HitboxButton.BackgroundColor3 = Config.Palette.Violet
		StatusLabel.Text = "Status: Hitbox putih aktif"
		StatusLabel.TextColor3 = Config.Palette.White
		updateAllHitboxes()
	else
		HitboxButton.Text = "WHITE HITBOX: OFF"
		HitboxButton.BackgroundColor3 = Config.Palette.DarkCard
		StatusLabel.Text = "Status: Hitbox nonaktif"
		StatusLabel.TextColor3 = Config.Palette.Muted
		updateAllHitboxes()
	end
end))

trackConnection(TpButton.MouseButton1Click:Connect(function()
	local ok, msg = teleportToNearestPlayer()
	StatusLabel.Text = "Status: " .. msg
	StatusLabel.TextColor3 = ok and Config.Palette.Blue or Config.Palette.White
end))

trackConnection(CloseButton.MouseButton1Click:Connect(destroyScript))

trackConnection(Players.PlayerRemoving:Connect(function(player)
	clearPlayerVisuals(player)
end))

trackConnection(RunService.RenderStepped:Connect(function()
	if Config.HitboxEnabled and not Config.Destroyed then
		updateAllHitboxes()
	end
end))

task.spawn(function()
	local steps = {
		{0.35, "Memuat antarmuka violet & biru..."},
		{0.70, "Menyiapkan modul hitbox putih..."},
		{1.00, "Menyiapkan teleport player terdekat..."},
	}
	for _, step in ipairs(steps) do
		if Config.Destroyed then
			return
		end
		LoadStatus.Text = step[2]
		local tween = TweenService:Create(
			BarFill,
			TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			{ Size = UDim2.new(step[1], 0, 1, 0) }
		)
		tween:Play()
		tween.Completed:Wait()
	end

	task.wait(0.15)
	if Config.Destroyed then
		return
	end
	LoadFrame:Destroy()
	MainFrame.Visible = true
end)
