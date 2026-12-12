-- Untitled Hub | Script Loader
-- Detects the game you are in. Supported game: its script starts on its own.
-- Any other game: a menu opens so you can pick a script and run it anyway.
 
local UNTITLED_LOGO = "rbxassetid://105696917730833"
local UNTITLED_LOGO_B64 = "" -- embedded copy removed; logo loads from the asset id above
 
--------------------------------------------------------------------------
-- CATALOG: add one block per game.
-- Loader = the raw link that hosts that game's script
--          (for example a raw.githubusercontent.com link).
--------------------------------------------------------------------------
local CATALOG = {
	{
		Key = "bloxfruits",
		Name = "Blox Fruits",
		Places = { 2753915549, 4442272183, 7449423635 },
		Universe = 994732206,
		Loader = "https://cdn.luaprotect.dev/u/8953a7/NMASlsiIziPJTACV",
		Listed = true,
		Tone = Color3.fromRGB(90, 169, 255),
	},
	{
		Key = "tsb",
		Name = "The Strongest Battlegrounds",
		Places = { 10449761463 },
		Universe = 3808081382,
		Loader = "https://raw.githubusercontent.com/bittygame123-ship-it/saitama-farm/refs/heads/main/88583875.lua",
		Listed = true,
		Tone = Color3.fromRGB(226, 96, 96),
	},
	{
		Key = "rivals",
		Name = "Rivals",
		Places = { 17625359962 },
		Universe = 6035872082,
		Loader = "https://raw.githubusercontent.com/bittygame123-ship-it/Project-Eternal-0_0/refs/heads/main/rivals.lua",
		Listed = true,
		Tone = Color3.fromRGB(167, 120, 255),
	},
	{
		Key = "mm2",
		Name = "Murder Mystery 2",
		Places = { 142823291 },
		Universe = 66654135,
		Loader = "https://cdn.luaprotect.dev/u/8953a7/T3-eHKTFzkQDg80j",
		Listed = true,
		Tone = Color3.fromRGB(235, 80, 80),
	},
	{
		Key = "arsenal",
		Name = "Arsenal",
		Places = { 286090429 },
		Universe = 111958650,
		Loader = "https://cdn.luaprotect.dev/u/8953a7/tavpn9FUGXgWFyNE",
		Listed = true,
		Tone = Color3.fromRGB(255, 165, 60),
	},
	{
		Key = "99nights",
		Name = "99 Nights In The Forest",
		Places = { 79546208627805, 126509999114328 },
		Universe = 7326934954,
		Loader = "https://cdn.luaprotect.dev/u/8953a7/3SlKyPszH69_eoja",
		Listed = true,
		Tone = Color3.fromRGB(80, 200, 120),
	},
}
 
local TOGGLE_KEY = Enum.KeyCode.LeftControl
 
--------------------------------------------------------------------------
-- services / helpers
--------------------------------------------------------------------------
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local MarketplaceService = game:GetService("MarketplaceService")
 
local genv = (getgenv and getgenv()) or _G
 
--------------------------------------------------------------------------
-- Key System
-- Asks for the passcode once, saves it, and skips the prompt next time.
-- If you change PASSCODE, everyone has to enter the new one again.
--------------------------------------------------------------------------
local PASSCODE = "UNTITLED-HUB-ON-TOP!"
local DISCORD_LINK = "https://discord.com/invite/XTsS4jhEbJ"
local KEY_FOLDER = "UntitledHub"
local KEY_FILE = KEY_FOLDER .. "/KeySystem.txt"

do
	local RunService = game:GetService("RunService")
	local Lighting = game:GetService("Lighting")

	local function trim(text)
		return (tostring(text or ""):gsub("^%s*(.-)%s*$", "%1"))
	end

	local function readSavedKey()
		if type(isfile) ~= "function" or type(readfile) ~= "function" then
			return nil
		end
		local ok, data = pcall(function()
			if isfile(KEY_FILE) then
				return readfile(KEY_FILE)
			end
			return nil
		end)
		if ok and type(data) == "string" and data ~= "" then
			return trim(data)
		end
		return nil
	end

	local function saveKey(key)
		if type(writefile) ~= "function" then
			return
		end
		pcall(function()
			if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder(KEY_FOLDER) then
				makefolder(KEY_FOLDER)
			end
			writefile(KEY_FILE, key)
		end)
	end

	local savedKey = readSavedKey()
	local keyOk = savedKey ~= nil and savedKey == PASSCODE

	if not keyOk then
		local expired = savedKey ~= nil -- a key was saved, but the passcode has changed

		local WHITE = Color3.fromRGB(255, 255, 255)
		local BLACK = Color3.fromRGB(0, 0, 0)
		local DIM = Color3.fromRGB(150, 150, 150)

		local function make(class, props, parent)
			local inst = Instance.new(class)
			for k, v in pairs(props) do
				inst[k] = v
			end
			if parent then
				inst.Parent = parent
			end
			return inst
		end

		local function corner(inst, radius)
			return make("UICorner", { CornerRadius = UDim.new(0, radius) }, inst)
		end

		local function tween(inst, props, time, style, dir)
			local t = TweenService:Create(
				inst,
				TweenInfo.new(time or 0.2, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out),
				props
			)
			t:Play()
			return t
		end

		local gui = make("ScreenGui", {
			Name = "KeySystem",
			ResetOnSpawn = false,
			IgnoreGuiInset = true,
			DisplayOrder = 1000,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		})
		pcall(function()
			if syn and syn.protect_gui then
				syn.protect_gui(gui)
			elseif protect_gui then
				protect_gui(gui)
			end
		end)
		local parented = pcall(function()
			gui.Parent = (gethui and gethui()) or game:GetService("CoreGui")
		end)
		if not parented or not gui.Parent then
			gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
		end

		-- background dim + blur
		local dim = make("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = BLACK,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
		}, gui)
		tween(dim, { BackgroundTransparency = 0.35 }, 0.5)

		local blur = nil
		pcall(function()
			blur = make("BlurEffect", { Size = 0, Name = "KeySystemBlur" }, Lighting)
			tween(blur, { Size = 18 }, 0.5)
		end)

		-- card
		local card = make("CanvasGroup", {
			Name = "Card",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(440, 340),
			BackgroundColor3 = Color3.fromRGB(8, 8, 8),
			BorderSizePixel = 0,
			GroupTransparency = 1,
		}, gui)
		corner(card, 18)
		local cardScale = make("UIScale", { Scale = 0.9 }, card)

		local cardStroke = make("UIStroke", {
			Color = WHITE,
			Thickness = 1.5,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}, card)
		local strokeGradient = make("UIGradient", {
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, WHITE),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(40, 40, 40)),
				ColorSequenceKeypoint.new(1, WHITE),
			}),
		}, cardStroke)

		-- subtle top highlight
		local shine = make("Frame", {
			Size = UDim2.new(1, 0, 0, 120),
			BackgroundColor3 = WHITE,
			BackgroundTransparency = 0.94,
			BorderSizePixel = 0,
		}, card)
		make("UIGradient", {
			Rotation = 90,
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0),
				NumberSequenceKeypoint.new(1, 1),
			}),
		}, shine)

		-- drag handle (top part of the card)
		local handle = make("Frame", {
			Size = UDim2.new(1, 0, 0, 120),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 2,
		}, card)

		-- logo tile (falls back to "UH" if the image does not load)
		local tile = make("Frame", {
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 26),
			Size = UDim2.fromOffset(58, 58),
			BackgroundColor3 = WHITE,
			BorderSizePixel = 0,
			ZIndex = 3,
		}, card)
		corner(tile, 16)
		local fallback = make("TextLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "UH",
			TextColor3 = BLACK,
			Font = Enum.Font.GothamBlack,
			TextSize = 24,
			ZIndex = 4,
		}, tile)
		local logo = make("ImageLabel", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(42, 42),
			BackgroundTransparency = 1,
			ScaleType = Enum.ScaleType.Fit,
			Image = UNTITLED_LOGO,
			ImageTransparency = 1,
			ZIndex = 5,
		}, tile)
		task.spawn(function()
			local LOGO_ID = "105696917730833"

			local function tryImage(source)
				if type(source) ~= "string" or source == "" then
					return false
				end
				logo.Image = source
				local waited = 0
				while waited < 2.5 and not logo.IsLoaded do
					task.wait(0.1)
					waited = waited + 0.1
				end
				return logo.IsLoaded
			end

			local sources = {
				function()
					return UNTITLED_LOGO
				end,
				function()
					return "rbxthumb://type=Asset&id=" .. LOGO_ID .. "&w=420&h=420"
				end,
				-- the id may be a Decal: read the real image id out of it
				function()
					local ok, texture = pcall(function()
						local objects = game:GetObjects("rbxassetid://" .. LOGO_ID)
						local obj = objects and objects[1]
						if obj and (obj:IsA("Decal") or obj:IsA("Texture")) then
							return obj.Texture
						end
						if obj and obj:IsA("ImageLabel") then
							return obj.Image
						end
						return nil
					end)
					return ok and texture or nil
				end,
				-- last resort: download the thumbnail and load it from disk
				function()
					local getasset = (type(getcustomasset) == "function" and getcustomasset)
						or (type(getsynasset) == "function" and getsynasset)
					if not getasset or type(writefile) ~= "function" then
						return nil
					end
					local ok, path = pcall(function()
						local HttpService = game:GetService("HttpService")
						local info = HttpService:JSONDecode(game:HttpGet(
							"https://thumbnails.roblox.com/v1/assets?assetIds=" .. LOGO_ID
								.. "&returnPolicy=PlaceHolder&size=420x420&format=Png&isCircular=false"
						))
						local bytes = game:HttpGet(info.data[1].imageUrl)
						if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder(KEY_FOLDER) then
							makefolder(KEY_FOLDER)
						end
						local file = KEY_FOLDER .. "/Logo.png"
						writefile(file, bytes)
						return getasset(file)
					end)
					return ok and path or nil
				end,
			}

			for _, getSource in ipairs(sources) do
				local ok, source = pcall(getSource)
				if ok and tryImage(source) then
					logo.ImageTransparency = 0
					fallback.Visible = false
					return
				end
			end
		end)

		make("TextLabel", {
			Position = UDim2.new(0, 0, 0, 94),
			Size = UDim2.new(1, 0, 0, 30),
			BackgroundTransparency = 1,
			Text = "Key System",
			TextColor3 = WHITE,
			Font = Enum.Font.GothamBlack,
			TextSize = 26,
			ZIndex = 3,
		}, card)
		make("TextLabel", {
			Position = UDim2.new(0, 0, 0, 124),
			Size = UDim2.new(1, 0, 0, 18),
			BackgroundTransparency = 1,
			Text = "Enter The Passcode To Continue",
			TextColor3 = DIM,
			Font = Enum.Font.Gotham,
			TextSize = 13,
			ZIndex = 3,
		}, card)

		-- close button
		local closeBtn = make("TextButton", {
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -14, 0, 14),
			Size = UDim2.fromOffset(28, 28),
			BackgroundColor3 = Color3.fromRGB(24, 24, 24),
			Text = "X",
			TextColor3 = DIM,
			Font = Enum.Font.GothamBold,
			TextSize = 13,
			AutoButtonColor = false,
			ZIndex = 6,
		}, card)
		corner(closeBtn, 8)

		-- key input
		local inputFrame = make("Frame", {
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 160),
			Size = UDim2.new(1, -56, 0, 48),
			BackgroundColor3 = Color3.fromRGB(18, 18, 18),
			BorderSizePixel = 0,
			ZIndex = 3,
		}, card)
		corner(inputFrame, 12)
		local inputStroke = make("UIStroke", {
			Color = Color3.fromRGB(60, 60, 60),
			Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}, inputFrame)
		local box = make("TextBox", {
			Position = UDim2.new(0, 16, 0, 0),
			Size = UDim2.new(1, -32, 1, 0),
			BackgroundTransparency = 1,
			Text = "",
			PlaceholderText = "Enter Key Here...",
			PlaceholderColor3 = Color3.fromRGB(110, 110, 110),
			TextColor3 = WHITE,
			Font = Enum.Font.GothamMedium,
			TextSize = 15,
			TextXAlignment = Enum.TextXAlignment.Left,
			ClearTextOnFocus = false,
			ZIndex = 4,
		}, inputFrame)
		box.Focused:Connect(function()
			tween(inputStroke, { Color = WHITE }, 0.2)
		end)
		box.FocusLost:Connect(function()
			tween(inputStroke, { Color = Color3.fromRGB(60, 60, 60) }, 0.2)
		end)

		-- buttons
		local verifyBtn = make("TextButton", {
			Position = UDim2.new(0, 28, 0, 224),
			Size = UDim2.new(0.6, -28, 0, 46),
			BackgroundColor3 = WHITE,
			Text = "Verify Key",
			TextColor3 = BLACK,
			Font = Enum.Font.GothamBold,
			TextSize = 15,
			AutoButtonColor = false,
			ZIndex = 3,
		}, card)
		corner(verifyBtn, 12)

		local getKeyBtn = make("TextButton", {
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -28, 0, 224),
			Size = UDim2.new(0.4, -14, 0, 46),
			BackgroundColor3 = BLACK,
			Text = "Get Key",
			TextColor3 = WHITE,
			Font = Enum.Font.GothamBold,
			TextSize = 15,
			AutoButtonColor = false,
			ZIndex = 3,
		}, card)
		corner(getKeyBtn, 12)
		make("UIStroke", {
			Color = WHITE,
			Thickness = 1.2,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}, getKeyBtn)

		local function hover(btn, normal, over, textNormal, textOver)
			btn.MouseEnter:Connect(function()
				tween(btn, { BackgroundColor3 = over, TextColor3 = textOver }, 0.15)
			end)
			btn.MouseLeave:Connect(function()
				tween(btn, { BackgroundColor3 = normal, TextColor3 = textNormal }, 0.15)
			end)
		end
		hover(verifyBtn, WHITE, Color3.fromRGB(215, 215, 215), BLACK, BLACK)
		hover(getKeyBtn, BLACK, WHITE, WHITE, BLACK)
		hover(closeBtn, Color3.fromRGB(24, 24, 24), WHITE, DIM, BLACK)

		-- status + footer
		local status = make("TextLabel", {
			Position = UDim2.new(0, 0, 0, 284),
			Size = UDim2.new(1, 0, 0, 18),
			BackgroundTransparency = 1,
			Text = expired and "Passcode Updated - Enter The New Key" or "Awaiting Key",
			TextColor3 = DIM,
			Font = Enum.Font.GothamMedium,
			TextSize = 13,
			ZIndex = 3,
		}, card)
		make("TextLabel", {
			Position = UDim2.new(0, 0, 0, 310),
			Size = UDim2.new(1, 0, 0, 16),
			BackgroundTransparency = 1,
			Text = "Untitled Hub  |  discord.com/invite/XTsS4jhEbJ",
			TextColor3 = Color3.fromRGB(85, 85, 85),
			Font = Enum.Font.Gotham,
			TextSize = 11,
			ZIndex = 3,
		}, card)

		-- animated border + responsive scale
		local fit = 1
		local spin = RunService.RenderStepped:Connect(function()
			strokeGradient.Rotation = (os.clock() * 70) % 360
		end)
		local function refit()
			local cam = workspace.CurrentCamera
			if not cam then
				return
			end
			local vp = cam.ViewportSize
			fit = math.min(vp.X * 0.92 / 440, vp.Y * 0.92 / 340, 1)
			cardScale.Scale = fit
		end
		refit()
		if workspace.CurrentCamera then
			workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(refit)
		end

		-- dragging
		do
			local dragging, dragStart, startPos = false, nil, nil
			handle.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					dragging = true
					dragStart = input.Position
					startPos = card.Position
					input.Changed:Connect(function()
						if input.UserInputState == Enum.UserInputState.End then
							dragging = false
						end
					end)
				end
			end)
			UserInputService.InputChanged:Connect(function(input)
				if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
					local delta = input.Position - dragStart
					card.Position = UDim2.new(
						startPos.X.Scale,
						startPos.X.Offset + delta.X / fit,
						startPos.Y.Scale,
						startPos.Y.Offset + delta.Y / fit
					)
				end
			end)
		end

		-- intro
		tween(card, { GroupTransparency = 0 }, 0.4)
		cardScale.Scale = fit * 0.9
		tween(cardScale, { Scale = fit }, 0.5, Enum.EasingStyle.Back)

		-- logic
		local result = nil -- "ok" or "closed"
		local busy = false

		local function setStatus(text, color)
			status.Text = text
			status.TextColor3 = color or DIM
		end

		local function shake()
			local base = card.Position
			for _, offset in ipairs({ 12, -12, 8, -8, 4, 0 }) do
				tween(card, { Position = UDim2.new(base.X.Scale, base.X.Offset + offset, base.Y.Scale, base.Y.Offset) }, 0.05, Enum.EasingStyle.Linear)
				task.wait(0.05)
			end
		end

		local function finish(outcome)
			result = outcome
			spin:Disconnect()
			tween(card, { GroupTransparency = 1 }, 0.35)
			tween(cardScale, { Scale = fit * 0.92 }, 0.35)
			tween(dim, { BackgroundTransparency = 1 }, 0.35)
			if blur then
				tween(blur, { Size = 0 }, 0.35)
			end
			task.delay(0.45, function()
				gui:Destroy()
				if blur then
					blur:Destroy()
				end
			end)
		end

		local function verify()
			if busy or result then
				return
			end
			busy = true
			local entered = trim(box.Text)
			if entered == "" then
				setStatus("Please Enter A Key", WHITE)
				shake()
			elseif entered == PASSCODE then
				saveKey(entered)
				setStatus("Access Granted", WHITE)
				tween(inputStroke, { Color = WHITE }, 0.2)
				verifyBtn.Text = "Welcome"
				task.wait(0.7)
				finish("ok")
				return
			else
				setStatus("Invalid Key - Try Again", WHITE)
				tween(inputStroke, { Color = Color3.fromRGB(255, 255, 255) }, 0.1)
				shake()
				tween(inputStroke, { Color = Color3.fromRGB(60, 60, 60) }, 0.4)
			end
			busy = false
		end

		verifyBtn.MouseButton1Click:Connect(verify)
		box.FocusLost:Connect(function(enterPressed)
			if enterPressed then
				verify()
			end
		end)

		getKeyBtn.MouseButton1Click:Connect(function()
			local copied = false
			local copier = setclipboard or toclipboard
			if type(copier) == "function" then
				copied = pcall(copier, DISCORD_LINK)
			end
			if copied then
				setStatus("Discord Link Copied - Paste It In Your Browser", WHITE)
			else
				setStatus("Join Our Discord: " .. DISCORD_LINK, WHITE)
			end
		end)

		closeBtn.MouseButton1Click:Connect(function()
			if not result then
				finish("closed")
			end
		end)

		-- wait here until the key is entered (or the window is closed)
		repeat
			task.wait(0.1)
		until result ~= nil

		if result ~= "ok" then
			return
		end
	end

	-- "Checking Authentication" bar (bottom right), only shown when a saved key is accepted
	if keyOk then
		local WHITE = Color3.fromRGB(255, 255, 255)

		local function make(class, props, parent)
			local inst = Instance.new(class)
			for k, v in pairs(props) do
				inst[k] = v
			end
			if parent then
				inst.Parent = parent
			end
			return inst
		end

		local function tween(inst, props, time, style, dir)
			local t = TweenService:Create(
				inst,
				TweenInfo.new(time or 0.2, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out),
				props
			)
			t:Play()
			return t
		end

		local authGui = make("ScreenGui", {
			Name = "KeySystemAuth",
			ResetOnSpawn = false,
			IgnoreGuiInset = true,
			DisplayOrder = 1000,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		})
		pcall(function()
			if syn and syn.protect_gui then
				syn.protect_gui(authGui)
			elseif protect_gui then
				protect_gui(authGui)
			end
		end)
		local parented = pcall(function()
			authGui.Parent = (gethui and gethui()) or game:GetService("CoreGui")
		end)
		if not parented or not authGui.Parent then
			authGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
		end

		-- holder moves everything together (panel + white shade box behind it)
		local holder = make("Frame", {
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, 340, 1, -20),
			Size = UDim2.fromOffset(310, 72),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
		}, authGui)

		-- white shade box sitting slightly behind and above-left of the panel
		local shade = make("Frame", {
			Position = UDim2.new(0, -9, 0, -9),
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = WHITE,
			BackgroundTransparency = 0.9,
			BorderSizePixel = 0,
		}, holder)
		make("UIStroke", {
			Color = WHITE,
			Thickness = 1,
			Transparency = 0.82,
			LineJoinMode = Enum.LineJoinMode.Miter,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}, shade)
		make("UIGradient", {
			Rotation = 45,
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0),
				NumberSequenceKeypoint.new(1, 0.85),
			}),
		}, shade)

		-- square panel
		local panel = make("CanvasGroup", {
			Position = UDim2.fromScale(0, 0),
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Color3.fromRGB(8, 8, 8),
			BorderSizePixel = 0,
		}, holder)
		local panelStroke = make("UIStroke", {
			Color = WHITE,
			Thickness = 1.5,
			LineJoinMode = Enum.LineJoinMode.Miter,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}, panel)
		local panelGradient = make("UIGradient", {
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, WHITE),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(40, 40, 40)),
				ColorSequenceKeypoint.new(1, WHITE),
			}),
		}, panelStroke)

		-- white accent bar on the left edge
		make("Frame", {
			Size = UDim2.new(0, 4, 1, 0),
			BackgroundColor3 = WHITE,
			BorderSizePixel = 0,
		}, panel)

		-- very faint tilted line texture (clipped by the panel)
		for i = 0, 7 do
			make("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0, 150 + i * 22, 0.5, 0),
				Size = UDim2.new(0, 1, 0, 140),
				Rotation = 35,
				BackgroundColor3 = WHITE,
				BackgroundTransparency = 0.95,
				BorderSizePixel = 0,
			}, panel)
		end

		local title = make("TextLabel", {
			Position = UDim2.new(0, 22, 0, 12),
			Size = UDim2.new(1, -44, 0, 18),
			BackgroundTransparency = 1,
			Text = "Checking Authentication",
			TextColor3 = WHITE,
			Font = Enum.Font.GothamBold,
			TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, panel)
		local sub = make("TextLabel", {
			Position = UDim2.new(0, 22, 0, 30),
			Size = UDim2.new(1, -44, 0, 14),
			BackgroundTransparency = 1,
			Text = "Verifying Your Saved Key",
			TextColor3 = Color3.fromRGB(130, 130, 130),
			Font = Enum.Font.Gotham,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, panel)
		-- simple square line loader
		local track = make("Frame", {
			Position = UDim2.new(0, 22, 0, 54),
			Size = UDim2.new(1, -44, 0, 3),
			BackgroundColor3 = Color3.fromRGB(35, 35, 35),
			BorderSizePixel = 0,
			ClipsDescendants = true,
		}, panel)
		local FILL_WIDTH = 0.3
		local fill = make("Frame", {
			Position = UDim2.fromScale(0, 0),
			Size = UDim2.fromScale(FILL_WIDTH, 1),
			BackgroundColor3 = WHITE,
			BorderSizePixel = 0,
		}, track)

		local spin = RunService.RenderStepped:Connect(function()
			panelGradient.Rotation = (os.clock() * 70) % 360
		end)

		tween(holder, { Position = UDim2.new(1, -20, 1, -20) }, 0.5, Enum.EasingStyle.Back)

		-- the line sweeps right, then left, for 3 to 5 seconds
		local duration = 3 + math.random() * 2
		local started = os.clock()
		while true do
			local elapsed = os.clock() - started
			if elapsed >= duration then
				break
			end

			-- ping-pong: one full sweep every 0.55 seconds, eased at both ends
			local phase = (elapsed / 0.55) % 2
			local t = phase < 1 and phase or (2 - phase)
			t = t * t * (3 - 2 * t)
			fill.Position = UDim2.fromScale(t * (1 - FILL_WIDTH), 0)

			task.wait(0.016)
		end

		-- done: the line fills up
		title.Text = "Authentication Complete"
		sub.Text = "Welcome Back"
		tween(fill, { Position = UDim2.fromScale(0, 0), Size = UDim2.fromScale(1, 1) }, 0.3)
		task.wait(0.8)
		tween(holder, { Position = UDim2.new(1, 340, 1, -20) }, 0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
		task.wait(0.45)
		spin:Disconnect()
		authGui:Destroy()
	end
end
 
local function launch(entry)
	if type(entry.Loader) ~= "string" or entry.Loader == "" then
		return false, "no loader link set for " .. entry.Name
	end
	return pcall(function()
		return loadstring(game:HttpGet(entry.Loader), "@" .. entry.Key)()
	end)
end
 
local function matchPlace(placeId, universeId)
	for _, entry in ipairs(CATALOG) do
		if entry.Universe and entry.Universe == universeId then
			return entry
		end
	end
	for _, entry in ipairs(CATALOG) do
		for _, id in ipairs(entry.Places) do
			if id == placeId then
				return entry
			end
		end
	end
	return nil
end
 
--------------------------------------------------------------------------
-- supported game: start its script and stop here
--------------------------------------------------------------------------
local supported = matchPlace(game.PlaceId, game.GameId)
if supported then
	local ok, err = launch(supported)
	if not ok then
		warn("Untitled Hub: " .. supported.Name .. " failed to start - " .. tostring(err))
	end
	return
end
 
--------------------------------------------------------------------------
-- unsupported game: show the menu
--------------------------------------------------------------------------
if genv.UntitledHubLoader and genv.UntitledHubLoader.Gui then
	pcall(function()
		genv.UntitledHubLoader.Gui:Destroy()
	end)
end
genv.UntitledHubLoader = {}
 
local C = {
	Bg = Color3.fromRGB(0, 0, 0),
	Panel = Color3.fromRGB(24, 24, 30),
	PanelHover = Color3.fromRGB(40, 40, 50),
	Stroke = Color3.fromRGB(80, 80, 98),
	Text = Color3.fromRGB(250, 250, 253),
	Dim = Color3.fromRGB(165, 165, 182),
	Green = Color3.fromRGB(74, 222, 128),
	Red = Color3.fromRGB(248, 113, 113),
	Amber = Color3.fromRGB(251, 191, 36),
}
 
local function mk(class, props, parent)
	local inst = Instance.new(class)
	for k, val in pairs(props) do
		inst[k] = val
	end
	if parent then
		inst.Parent = parent
	end
	return inst
end
 
local function round(inst, radius)
	return mk("UICorner", { CornerRadius = UDim.new(0, radius) }, inst)
end
 
local function outline(inst, color, thickness, transparency)
	return mk("UIStroke", {
		Color = color,
		Thickness = thickness or 1,
		Transparency = transparency or 0,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	}, inst)
end
 
local function tw(inst, props, time, style, dir)
	local t = TweenService:Create(inst, TweenInfo.new(time or 0.15, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
	t:Play()
	return t
end
 
local function label(parent, str, size, font, color, pos, sz, align)
	return mk("TextLabel", {
		Text = str,
		TextSize = size,
		Font = font,
		TextColor3 = color,
		Position = pos,
		Size = sz,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		TextXAlignment = align or Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
	}, parent)
end
 
--------------------------------------------------------------------------
-- logo: embedded PNG (written once, loaded with getcustomasset), with fallbacks
--------------------------------------------------------------------------
local customLogo = nil
local function getCustomLogo()
	if customLogo ~= nil then
		return customLogo or nil
	end
	customLogo = false
	if #UNTITLED_LOGO_B64 == 0 then
		return nil
	end
	pcall(function()
		local getasset = (typeof(getcustomasset) == "function" and getcustomasset)
			or (typeof(getsynasset) == "function" and getsynasset)
		if type(writefile) ~= "function" or typeof(getasset) ~= "function" then
			return
		end
 
		local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
		local lookup = {}
		for i = 1, #alphabet do
			lookup[alphabet:byte(i)] = i - 1
		end
		local out = {}
		for i = 1, #UNTITLED_LOGO_B64, 4 do
			local a, b, c, d = UNTITLED_LOGO_B64:byte(i, i + 3)
			local n = lookup[a] * 262144 + lookup[b] * 4096 + (lookup[c] or 0) * 64 + (lookup[d] or 0)
			local x, y, z = n // 65536, n // 256 % 256, n % 256
			if d ~= 61 then
				out[#out + 1] = string.char(x, y, z)
			elseif c ~= 61 then
				out[#out + 1] = string.char(x, y)
			else
				out[#out + 1] = string.char(x)
			end
		end
		local png = table.concat(out)
 
		local folder = "UntitledHubAssets"
		if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder(folder) then
			makefolder(folder)
		end
		local path = folder .. "/UntitledHubLogo.png"
		local fresh = type(isfile) == "function" and type(readfile) == "function" and isfile(path) and readfile(path) == png
		if not fresh then
			writefile(path, png)
		end
		local asset = getasset(path)
		if type(asset) == "string" and asset ~= "" then
			customLogo = asset
		end
	end)
	return customLogo or nil
end
 
local function loadLogo(img)
	local sources = {}
	local custom = getCustomLogo()
	if custom then
		sources[#sources + 1] = custom
	end
	sources[#sources + 1] = UNTITLED_LOGO
	sources[#sources + 1] = "rbxthumb://type=Asset&id=105696917730833&w=420&h=420"
 
	task.spawn(function()
		for _, source in ipairs(sources) do
			img.Image = source
			local t = 0
			while t < 2 and not img.IsLoaded do
				task.wait(0.1)
				t = t + 0.1
			end
			if img.IsLoaded then
				return
			end
		end
 
		img.Image = ""
		local mark = Instance.new("TextLabel")
		mark.Text = "UH"
		mark.Font = Enum.Font.GothamBlack
		mark.TextScaled = true
		mark.TextColor3 = Color3.fromRGB(255, 255, 255)
		mark.BackgroundTransparency = 1
		mark.Size = img.Size
		mark.Position = img.Position
		mark.Parent = img.Parent
	end)
	return img
end
 
--------------------------------------------------------------------------
-- gui
--------------------------------------------------------------------------
local uiParent = nil
pcall(function()
	if gethui then
		uiParent = gethui()
	end
end)
if not uiParent then
	pcall(function()
		uiParent = game:GetService("CoreGui")
	end)
end
if not uiParent then
	uiParent = Players.LocalPlayer:WaitForChild("PlayerGui")
end
 
local gui = mk("ScreenGui", {
	Name = "UntitledHubLoader",
	ResetOnSpawn = false,
	DisplayOrder = 999,
	IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, uiParent)
genv.UntitledHubLoader.Gui = gui
 
local WIN_W, WIN_H = 480, 532
 
local win = mk("CanvasGroup", {
	Name = "Window",
	Size = UDim2.fromOffset(WIN_W, WIN_H),
	Position = UDim2.fromScale(0.5, 0.5),
	AnchorPoint = Vector2.new(0.5, 0.5),
	BackgroundColor3 = C.Bg,
	BorderSizePixel = 0,
	Active = true,
	GroupTransparency = 1,
}, gui)
round(win, 18)
local uiScale = mk("UIScale", { Scale = 1 }, win)
 
local winBorder = mk("Frame", {
	Size = UDim2.new(1, -2, 1, -2),
	Position = UDim2.fromOffset(1, 1),
	BackgroundTransparency = 1,
	ZIndex = 50,
}, win)
round(winBorder, 17)
outline(winBorder, C.Stroke, 1, 0)
 
-- title bar
local titleBar = mk("Frame", {
	Size = UDim2.new(1, 0, 0, 64),
	BackgroundTransparency = 1,
}, win)
 
local logoTile = mk("Frame", {
	Size = UDim2.fromOffset(46, 46),
	Position = UDim2.fromOffset(14, 9),
	BackgroundColor3 = Color3.fromRGB(10, 10, 12),
	BorderSizePixel = 0,
}, titleBar)
round(logoTile, 12)
outline(logoTile, C.Stroke, 1, 0)
local logoImg = loadLogo(mk("ImageLabel", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	ScaleType = Enum.ScaleType.Fit,
}, logoTile))
round(logoImg, 12)
 
label(titleBar, "Untitled Hub", 17, Enum.Font.GothamBold, C.Text, UDim2.fromOffset(68, 13), UDim2.new(1, -90, 0, 20))
label(titleBar, "Script Loader", 11, Enum.Font.Gotham, C.Dim, UDim2.fromOffset(68, 33), UDim2.new(1, -90, 0, 14))
 
mk("Frame", {
	Size = UDim2.new(1, -32, 0, 1),
	Position = UDim2.fromOffset(16, 64),
	BackgroundColor3 = C.Stroke,
	BorderSizePixel = 0,
}, win)
 
-- notice card
local placeName = "this game"
pcall(function()
	local info = MarketplaceService:GetProductInfo(game.PlaceId)
	if info and info.Name then
		placeName = info.Name
	end
end)
 
local notice = mk("Frame", {
	Position = UDim2.fromOffset(16, 78),
	Size = UDim2.fromOffset(448, 66),
	BackgroundColor3 = C.Panel,
	BorderSizePixel = 0,
}, win)
round(notice, 12)
outline(notice, C.Stroke, 1, 0)
local noticeDot = mk("Frame", {
	Size = UDim2.fromOffset(8, 8),
	Position = UDim2.fromOffset(16, 14),
	BackgroundColor3 = C.Amber,
	BorderSizePixel = 0,
}, notice)
round(noticeDot, 4)
label(notice, "Unsupported game", 12, Enum.Font.GothamBold, C.Amber, UDim2.fromOffset(32, 8), UDim2.new(1, -48, 0, 20))
local noticeText = label(notice, "No script for " .. placeName .. ". Pick one below to run it anyway.", 11, Enum.Font.Gotham, C.Dim, UDim2.fromOffset(16, 30), UDim2.new(1, -32, 0, 28))
noticeText.TextWrapped = true
noticeText.TextYAlignment = Enum.TextYAlignment.Top
 
-- script list
label(win, "AVAILABLE SCRIPTS", 10, Enum.Font.GothamMedium, C.Dim, UDim2.fromOffset(18, 156), UDim2.fromOffset(200, 14))
 
local listFrame = mk("ScrollingFrame", {
	Position = UDim2.fromOffset(16, 176),
	Size = UDim2.fromOffset(448, 286),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 3,
	ScrollBarImageColor3 = C.Dim,
	CanvasSize = UDim2.fromOffset(0, 0),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	ScrollingDirection = Enum.ScrollingDirection.Y,
}, win)
mk("UIGridLayout", {
	CellSize = UDim2.new(0.5, -6, 0, 114),
	CellPadding = UDim2.fromOffset(12, 12),
	SortOrder = Enum.SortOrder.LayoutOrder,
}, listFrame)
mk("UIPadding", { PaddingRight = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4) }, listFrame)
 
-- toasts
local toasts = mk("Frame", {
	Name = "Toasts",
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -16, 0, 16),
	Size = UDim2.fromOffset(300, 0),
	AutomaticSize = Enum.AutomaticSize.Y,
	BackgroundTransparency = 1,
	ZIndex = 100,
}, gui)
mk("UIListLayout", {
	Padding = UDim.new(0, 8),
	SortOrder = Enum.SortOrder.LayoutOrder,
	HorizontalAlignment = Enum.HorizontalAlignment.Right,
}, toasts)
 
local toastOrder = 0
local function notify(description, tone, duration)
	toastOrder = toastOrder + 1
	local toast = mk("Frame", {
		LayoutOrder = toastOrder,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = C.Panel,
		BorderSizePixel = 0,
		ZIndex = 100,
	}, toasts)
	round(toast, 10)
	outline(toast, tone or C.Stroke, 1, 0)
	mk("UIPadding", {
		PaddingTop = UDim.new(0, 10),
		PaddingBottom = UDim.new(0, 10),
		PaddingLeft = UDim.new(0, 14),
		PaddingRight = UDim.new(0, 14),
	}, toast)
	mk("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, toast)
 
	local title = mk("TextLabel", {
		LayoutOrder = 1,
		Text = "Untitled Hub",
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		TextColor3 = tone or C.Text,
		TextXAlignment = Enum.TextXAlignment.Left,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 16),
		ZIndex = 100,
	}, toast)
	local body = mk("TextLabel", {
		LayoutOrder = 2,
		Text = description,
		Font = Enum.Font.Gotham,
		TextSize = 11,
		TextColor3 = C.Dim,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		TextWrapped = true,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		ZIndex = 100,
	}, toast)
 
	task.delay(duration or 6, function()
		if toast.Parent then
			tw(toast, { BackgroundTransparency = 1 }, 0.25)
			tw(title, { TextTransparency = 1 }, 0.25)
			tw(body, { TextTransparency = 1 }, 0.25)
			task.wait(0.3)
			toast:Destroy()
		end
	end)
end
 
-- running a script (reports back if it fails or hangs)
local function start(entry)
	notify("Starting " .. entry.Name, C.Text, 5)
	task.spawn(function()
		local finished, ok, err = false, nil, nil
		task.spawn(function()
			ok, err = launch(entry)
			finished = true
		end)
		local waited = 0
		while not finished and waited < 6 do
			task.wait(0.25)
			waited = waited + 0.25
		end
		if not finished then
			notify(entry.Name .. " is still loading (stuck waiting for its own game data?)", C.Amber, 10)
		elseif not ok then
			notify(entry.Name .. " failed: " .. tostring(err), C.Red, 10)
		else
			notify(entry.Name .. " started", C.Green, 8)
		end
	end)
end
 
-- cards
local order = 0
for _, entry in ipairs(CATALOG) do
	if entry.Listed then
		order = order + 1
		local card = mk("Frame", {
			LayoutOrder = order,
			BackgroundColor3 = C.Panel,
			BorderSizePixel = 0,
		}, listFrame)
		round(card, 12)
		outline(card, C.Stroke, 1, 0)
 
		local icon = mk("ImageLabel", {
			Image = string.format("rbxthumb://type=GameIcon&id=%d&w=150&h=150", entry.Universe),
			Size = UDim2.fromOffset(40, 40),
			Position = UDim2.fromOffset(12, 12),
			BackgroundColor3 = C.PanelHover,
			BorderSizePixel = 0,
			ScaleType = Enum.ScaleType.Crop,
		}, card)
		round(icon, 10)
 
		local nameLabel = label(card, entry.Name, 13, Enum.Font.GothamBold, C.Text, UDim2.fromOffset(60, 12), UDim2.new(1, -70, 0, 20))
		nameLabel.TextScaled = true
		mk("UITextSizeConstraint", { MaxTextSize = 13, MinTextSize = 8 }, nameLabel)
 
		local dot = mk("Frame", {
			Size = UDim2.fromOffset(6, 6),
			Position = UDim2.fromOffset(62, 39),
			BackgroundColor3 = entry.Tone,
			BorderSizePixel = 0,
		}, card)
		round(dot, 3)
		label(card, "Place " .. tostring(entry.Places[1]), 10, Enum.Font.Gotham, C.Dim, UDim2.fromOffset(74, 33), UDim2.new(1, -84, 0, 16))
 
		local run = mk("TextButton", {
			Text = "Run",
			Font = Enum.Font.GothamBold,
			TextSize = 13,
			TextColor3 = Color3.fromRGB(8, 8, 10),
			BackgroundColor3 = entry.Tone,
			BorderSizePixel = 0,
			AutoButtonColor = false,
			Size = UDim2.new(1, -24, 0, 32),
			Position = UDim2.new(0, 12, 1, -44),
		}, card)
		round(run, 10)
 
		run.MouseEnter:Connect(function()
			tw(run, { BackgroundTransparency = 0.15 })
		end)
		run.MouseLeave:Connect(function()
			tw(run, { BackgroundTransparency = 0 })
		end)
 
		local last = 0
		run.MouseButton1Click:Connect(function()
			if os.clock() - last < 0.5 then
				return
			end
			last = os.clock()
			start(entry)
		end)
	end
end
 
-- close button
local closeBtn = mk("TextButton", {
	Text = "Close menu",
	Font = Enum.Font.GothamBold,
	TextSize = 13,
	TextColor3 = C.Text,
	BackgroundColor3 = C.Panel,
	BorderSizePixel = 0,
	AutoButtonColor = false,
	Size = UDim2.fromOffset(448, 42),
	Position = UDim2.fromOffset(16, 474),
}, win)
round(closeBtn, 12)
outline(closeBtn, C.Stroke, 1, 0)
closeBtn.MouseEnter:Connect(function()
	tw(closeBtn, { BackgroundColor3 = C.PanelHover })
end)
closeBtn.MouseLeave:Connect(function()
	tw(closeBtn, { BackgroundColor3 = C.Panel })
end)
closeBtn.MouseButton1Click:Connect(function()
	pcall(function()
		gui:Destroy()
	end)
	genv.UntitledHubLoader = nil
end)
 
-- dragging (mouse + touch)
do
	local dragging, dragStart, startPos = false, nil, nil
	titleBar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = win.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - dragStart
			local s = uiScale.Scale
			win.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X / s, startPos.Y.Scale, startPos.Y.Offset + delta.Y / s)
		end
	end)
end
 
-- show / hide with the toggle key
local shown = true
UserInputService.InputBegan:Connect(function(input, processed)
	if processed or input.KeyCode ~= TOGGLE_KEY or not gui.Parent then
		return
	end
	shown = not shown
	if shown then
		win.Visible = true
		tw(win, { GroupTransparency = 0 }, 0.2)
	else
		tw(win, { GroupTransparency = 1 }, 0.2)
		task.delay(0.2, function()
			if not shown then
				win.Visible = false
			end
		end)
	end
end)
 
-- responsive scale (bigger in portrait)
local fitScale = 1
local function refit()
	local cam = workspace.CurrentCamera
	if not cam then
		return
	end
	local vp = cam.ViewportSize
	local portrait = vp.Y > vp.X
	local fillX = portrait and 0.97 or 0.9
	local fillY = portrait and 0.94 or 0.9
	fitScale = math.min(vp.X * fillX / WIN_W, vp.Y * fillY / WIN_H, 1)
	uiScale.Scale = fitScale
end
refit()
if workspace.CurrentCamera then
	workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(refit)
end
 
-- intro
uiScale.Scale = fitScale * 0.94
tw(win, { GroupTransparency = 0 }, 0.35)
tw(uiScale, { Scale = fitScale }, 0.5, Enum.EasingStyle.Back)
 
notify("No script for " .. placeName .. ". Pick one to run it anyway.", C.Amber, 8)
