local MacLib = (function()
local MacLib = { 
	Options = {}, 
	Folder = "Maclib", 
	GetService = function(service)
		return cloneref and cloneref(game:GetService(service)) or game:GetService(service)
	end
}

--// Services
local TweenService = MacLib.GetService("TweenService")
local RunService = MacLib.GetService("RunService")
local HttpService = MacLib.GetService("HttpService")
local ContentProvider = MacLib.GetService("ContentProvider")
local UserInputService = MacLib.GetService("UserInputService")
local Lighting = MacLib.GetService("Lighting")
local Players = MacLib.GetService("Players")

--// Variables
local isStudio = RunService:IsStudio()
local LocalPlayer = Players.LocalPlayer

local windowState
local acrylicBlur
local hasGlobalSetting

local tabs = {}
local currentTabInstance = nil
local tabIndex = 0
local unloaded = false

local assets = {
	interFont = "rbxassetid://12187365364",
	userInfoBlurred = "rbxassetid://18824089198",
	toggleBackground = "rbxassetid://18772190202",
	togglerHead = "rbxassetid://18772309008",
	buttonImage = "rbxassetid://10709791437",
	searchIcon = "rbxassetid://86737463322606",
	colorWheel = "rbxassetid://2849458409",
	colorTarget = "rbxassetid://73265255323268",
	grid = "rbxassetid://121484455191370",
	globe = "rbxassetid://108952102602834",
	transform = "rbxassetid://90336395745819",
	dropdown = "rbxassetid://18865373378",
	sliderbar = "rbxassetid://18772615246",
	sliderhead = "rbxassetid://18772834246",
}

--// Functions
local function GetGui()
	local newGui = Instance.new("ScreenGui")
	newGui.ScreenInsets = Enum.ScreenInsets.None
	newGui.ResetOnSpawn = false
	newGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	newGui.DisplayOrder = 2147483647

	local parent = RunService:IsStudio() 
		and LocalPlayer:FindFirstChild("PlayerGui")
		or (gethui and gethui())
		or (cloneref and cloneref(MacLib.GetService("CoreGui")) or MacLib.GetService("CoreGui"))

	newGui.Parent = parent
	return newGui
end

local function Tween(instance, tweeninfo, propertytable)
	return TweenService:Create(instance, tweeninfo, propertytable)
end

--// Library Functions
function MacLib:Window(Settings)
	local WindowFunctions = {Settings = Settings}
	if Settings.AcrylicBlur ~= nil then
		acrylicBlur = Settings.AcrylicBlur
	else
		acrylicBlur = true
	end

	local macLib = GetGui()

	local notifications = Instance.new("Frame")
	notifications.Name = "Notifications"
	notifications.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	notifications.BackgroundTransparency = 1
	notifications.BorderColor3 = Color3.fromRGB(0, 0, 0)
	notifications.BorderSizePixel = 0
	notifications.Size = UDim2.fromScale(1, 1)
	notifications.Parent = macLib
	notifications.ZIndex = 2

	local notificationsUIListLayout = Instance.new("UIListLayout")
	notificationsUIListLayout.Name = "NotificationsUIListLayout"
	notificationsUIListLayout.Padding = UDim.new(0, 10)
	notificationsUIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
	notificationsUIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	notificationsUIListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
	notificationsUIListLayout.Parent = notifications

	local notificationsUIPadding = Instance.new("UIPadding")
	notificationsUIPadding.Name = "NotificationsUIPadding"
	notificationsUIPadding.PaddingBottom = UDim.new(0, 10)
	notificationsUIPadding.PaddingLeft = UDim.new(0, 10)
	notificationsUIPadding.PaddingRight = UDim.new(0, 10)
	notificationsUIPadding.PaddingTop = UDim.new(0, 10)
	notificationsUIPadding.Parent = notifications

	local base = Instance.new("Frame")
	base.Name = "Base"
	base.Active = true
	base.AnchorPoint = Vector2.new(0.5, 0.5)
	base.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
	base.BackgroundTransparency = Settings.AcrylicBlur and 0.05 or 0
	base.BorderColor3 = Color3.fromRGB(0, 0, 0)
	base.BorderSizePixel = 0
	base.Position = UDim2.fromScale(0.5, 0.5)
	base.Size = Settings.Size or UDim2.fromOffset(868, 650)

	local baseUIScale = Instance.new("UIScale")
	baseUIScale.Name = "BaseUIScale"
	baseUIScale.Parent = base

	local baseUICorner = Instance.new("UICorner")
	baseUICorner.Name = "BaseUICorner"
	baseUICorner.CornerRadius = UDim.new(0, 10)
	baseUICorner.Parent = base

	local baseUIStroke = Instance.new("UIStroke")
	baseUIStroke.Name = "BaseUIStroke"
	baseUIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	baseUIStroke.Color = Color3.fromRGB(255, 255, 255)
	baseUIStroke.Transparency = 0.9
	baseUIStroke.Parent = base

	local sidebar = Instance.new("Frame")
	sidebar.Name = "Sidebar"
	sidebar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	sidebar.BackgroundTransparency = 1
	sidebar.BorderColor3 = Color3.fromRGB(0, 0, 0)
	sidebar.BorderSizePixel = 0
	sidebar.Position = UDim2.fromScale(-3.52e-08, 4.69e-08)
	sidebar.Size = UDim2.fromScale(0.325, 1)

	local divider = Instance.new("Frame")
	divider.Name = "Divider"
	divider.AnchorPoint = Vector2.new(1, 0)
	divider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	divider.BackgroundTransparency = 0.9
	divider.BorderColor3 = Color3.fromRGB(0, 0, 0)
	divider.BorderSizePixel = 0
	divider.Position = UDim2.fromScale(1, 0)
	divider.Size = UDim2.new(0, 1, 1, 0)
	divider.Parent = sidebar

	local dividerInteract = Instance.new("TextButton")
	dividerInteract.Name = "DividerInteract"
	dividerInteract.AnchorPoint = Vector2.new(0.5, 0)
	dividerInteract.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	dividerInteract.BackgroundTransparency = 1
	dividerInteract.BorderColor3 = Color3.fromRGB(0, 0, 0)
	dividerInteract.BorderSizePixel = 0
	dividerInteract.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
	dividerInteract.Position = UDim2.fromScale(0.5, 0)
	dividerInteract.Size = UDim2.new(1, 6, 1, 0)
	dividerInteract.Text = ""
	dividerInteract.TextColor3 = Color3.fromRGB(0, 0, 0)
	dividerInteract.TextSize = 14
	dividerInteract.Parent = divider

	local windowControls = Instance.new("Frame")
	windowControls.Name = "WindowControls"
	windowControls.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	windowControls.BackgroundTransparency = 1
	windowControls.BorderColor3 = Color3.fromRGB(0, 0, 0)
	windowControls.BorderSizePixel = 0
	windowControls.Size = UDim2.new(1, 0, 0, 31)

	local controls = Instance.new("Frame")
	controls.Name = "Controls"
	controls.BackgroundColor3 = Color3.fromRGB(119, 174, 94)
	controls.BackgroundTransparency = 1
	controls.BorderColor3 = Color3.fromRGB(0, 0, 0)
	controls.BorderSizePixel = 0
	controls.Size = UDim2.fromScale(1, 1)

	local uIListLayout = Instance.new("UIListLayout")
	uIListLayout.Name = "UIListLayout"
	uIListLayout.Padding = UDim.new(0, 5)
	uIListLayout.FillDirection = Enum.FillDirection.Horizontal
	uIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	uIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	uIListLayout.Parent = controls

	local uIPadding = Instance.new("UIPadding")
	uIPadding.Name = "UIPadding"
	uIPadding.PaddingLeft = UDim.new(0, 11)
	uIPadding.Parent = controls

	local windowControlSettings = {
		sizes = { enabled = UDim2.fromOffset(8, 8), disabled = UDim2.fromOffset(7, 7) },
		transparencies = { enabled = 0, disabled = 1 },
		strokeTransparency = 0.9,
	}

	local stroke = Instance.new("UIStroke")
	stroke.Name = "BaseUIStroke"
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Color = Color3.fromRGB(255, 255, 255)
	stroke.Transparency = windowControlSettings.strokeTransparency

	local exit = Instance.new("TextButton")
	exit.Name = "Exit"
	exit.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
	exit.Text = ""
	exit.TextColor3 = Color3.fromRGB(0, 0, 0)
	exit.TextSize = 14
	exit.AutoButtonColor = false
	exit.BackgroundColor3 = Color3.fromRGB(250, 93, 86)
	exit.BorderColor3 = Color3.fromRGB(0, 0, 0)
	exit.BorderSizePixel = 0

	local uICorner = Instance.new("UICorner")
	uICorner.Name = "UICorner"
	uICorner.CornerRadius = UDim.new(1, 0)
	uICorner.Parent = exit

	exit.Parent = controls

	local minimize = Instance.new("TextButton")
	minimize.Name = "Minimize"
	minimize.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
	minimize.Text = "−"
	minimize.TextColor3 = Color3.fromRGB(0, 0, 0)
	minimize.TextSize = 18
	minimize.AutoButtonColor = false
	minimize.BackgroundColor3 = Color3.fromRGB(252, 190, 57)
	minimize.BorderColor3 = Color3.fromRGB(0, 0, 0)
	minimize.BorderSizePixel = 0
	minimize.LayoutOrder = 1

	local uICorner1 = Instance.new("UICorner")
	uICorner1.Name = "UICorner"
	uICorner1.CornerRadius = UDim.new(1, 0)
	uICorner1.Parent = minimize

	minimize.Parent = controls

	local maximize = Instance.new("TextButton")
	maximize.Name = "Maximize"
	maximize.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
	maximize.Text = ""
	maximize.TextColor3 = Color3.fromRGB(0, 0, 0)
	maximize.TextSize = 14
	maximize.AutoButtonColor = false
	maximize.BackgroundColor3 = Color3.fromRGB(119, 174, 94)
	maximize.BorderColor3 = Color3.fromRGB(0, 0, 0)
	maximize.BorderSizePixel = 0
	maximize.LayoutOrder = 1

	local uICorner2 = Instance.new("UICorner")
	uICorner2.Name = "UICorner"
	uICorner2.CornerRadius = UDim.new(1, 0)
	uICorner2.Parent = maximize

	maximize.Parent = controls

	local function applyState(button, enabled)
		local size = enabled and windowControlSettings.sizes.enabled or windowControlSettings.sizes.disabled
		local transparency = enabled and windowControlSettings.transparencies.enabled or windowControlSettings.transparencies.disabled

		button.Size = size
		button.BackgroundTransparency = transparency
		button.Active = enabled
		button.Interactable = enabled

		for _, child in ipairs(button:GetChildren()) do
			if child:IsA("UIStroke") then
				child.Transparency = transparency
			end
		end
		if not enabled then
			stroke:Clone().Parent = button
		end
	end

	applyState(maximize, false)
	minimize.Visible = false

	local controlsList = {exit, minimize}
	for _, button in pairs(controlsList) do
		local buttonName = button.Name
		local isEnabled = true

		if Settings.DisabledWindowControls and table.find(Settings.DisabledWindowControls, buttonName) then
			isEnabled = false
		end

		applyState(button, isEnabled)
	end

	controls.Parent = windowControls

	local divider1 = Instance.new("Frame")
	divider1.Name = "Divider"
	divider1.AnchorPoint = Vector2.new(0, 1)
	divider1.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	divider1.BackgroundTransparency = 0.9
	divider1.BorderColor3 = Color3.fromRGB(0, 0, 0)
	divider1.BorderSizePixel = 0
	divider1.Position = UDim2.fromScale(0, 1)
	divider1.Size = UDim2.new(1, 0, 0, 1)
	divider1.Parent = windowControls

	windowControls.Parent = sidebar

	local information = Instance.new("Frame")
	information.Name = "Information"
	information.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	information.BackgroundTransparency = 1
	information.BorderColor3 = Color3.fromRGB(0, 0, 0)
	information.BorderSizePixel = 0
	information.Position = UDim2.fromOffset(0, 31)
	information.Size = UDim2.new(1, 0, 0, 60)

	local divider2 = Instance.new("Frame")
	divider2.Name = "Divider"
	divider2.AnchorPoint = Vector2.new(0, 1)
	divider2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	divider2.BackgroundTransparency = 0.9
	divider2.BorderColor3 = Color3.fromRGB(0, 0, 0)
	divider2.BorderSizePixel = 0
	divider2.Position = UDim2.fromScale(0, 1)
	divider2.Size = UDim2.new(1, 0, 0, 1)
	divider2.Parent = information

	local informationHolder = Instance.new("Frame")
	informationHolder.Name = "InformationHolder"
	informationHolder.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	informationHolder.BackgroundTransparency = 1
	informationHolder.BorderColor3 = Color3.fromRGB(0, 0, 0)
	informationHolder.BorderSizePixel = 0
	informationHolder.Size = UDim2.fromScale(1, 1)

	local informationHolderUIPadding = Instance.new("UIPadding")
	informationHolderUIPadding.Name = "InformationHolderUIPadding"
	informationHolderUIPadding.PaddingBottom = UDim.new(0, 10)
	informationHolderUIPadding.PaddingLeft = UDim.new(0, 23)
	informationHolderUIPadding.PaddingRight = UDim.new(0, 22)
	informationHolderUIPadding.PaddingTop = UDim.new(0, 10)
	informationHolderUIPadding.Parent = informationHolder

	local globalSettingsButton = Instance.new("ImageButton")
	globalSettingsButton.Name = "GlobalSettingsButton"
	globalSettingsButton.Image = assets.globe
	globalSettingsButton.ImageTransparency = 0.5
	globalSettingsButton.AnchorPoint = Vector2.new(1, 0.5)
	globalSettingsButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	globalSettingsButton.BackgroundTransparency = 1
	globalSettingsButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
	globalSettingsButton.BorderSizePixel = 0
	globalSettingsButton.Position = UDim2.fromScale(1, 0.5)
	globalSettingsButton.Size = UDim2.fromOffset(16,16)
	globalSettingsButton.Parent = informationHolder

	local function ChangeGlobalSettingsButtonState(State)
		if State == "Default" then
			Tween(globalSettingsButton, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
				ImageTransparency = 0.5
			}):Play()
		elseif State == "Hover" then
			Tween(globalSettingsButton, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
				ImageTransparency = 0.3
			}):Play()
		end
	end

	globalSettingsButton.MouseEnter:Connect(function()
		ChangeGlobalSettingsButtonState("Hover")
	end)
	globalSettingsButton.MouseLeave:Connect(function()
		ChangeGlobalSettingsButtonState("Default")
	end)

	local titleFrame = Instance.new("Frame")
	titleFrame.Name = "TitleFrame"
	titleFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	titleFrame.BackgroundTransparency = 1
	titleFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	titleFrame.BorderSizePixel = 0
	titleFrame.Size = UDim2.fromScale(1, 1)

	local title = Instance.new("TextLabel")
	title.Name = "Title"
	title.FontFace = Font.new(
		assets.interFont,
		Enum.FontWeight.SemiBold,
		Enum.FontStyle.Normal
	)
	title.Text = Settings.Title
	title.TextColor3 = Color3.fromRGB(255, 255, 255)
	title.RichText = true
	title.TextSize = 18
	title.TextTransparency = 0.1
	title.TextTruncate = Enum.TextTruncate.SplitWord
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.TextYAlignment = Enum.TextYAlignment.Top
	title.AutomaticSize = Enum.AutomaticSize.Y
	title.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	title.BackgroundTransparency = 1
	title.BorderColor3 = Color3.fromRGB(0, 0, 0)
	title.BorderSizePixel = 0
	title.Size = UDim2.new(1, -20, 0, 0)
	title.Parent = titleFrame

	local subtitle = Instance.new("TextLabel")
	subtitle.Name = "Subtitle"
	subtitle.FontFace = Font.new(
		assets.interFont,
		Enum.FontWeight.Medium,
		Enum.FontStyle.Normal
	)
	subtitle.RichText = true
	subtitle.Text = Settings.Subtitle
	subtitle.RichText = true
	subtitle.TextColor3 = Color3.fromRGB(255, 255, 255)
	subtitle.TextSize = 12
	subtitle.TextTransparency = 0.7
	subtitle.TextTruncate = Enum.TextTruncate.SplitWord
	subtitle.TextXAlignment = Enum.TextXAlignment.Left
	subtitle.TextYAlignment = Enum.TextYAlignment.Top
	subtitle.AutomaticSize = Enum.AutomaticSize.Y
	subtitle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	subtitle.BackgroundTransparency = 1
	subtitle.BorderColor3 = Color3.fromRGB(0, 0, 0)
	subtitle.BorderSizePixel = 0
	subtitle.LayoutOrder = 1
	subtitle.Size = UDim2.new(1, -20, 0, 0)
	subtitle.Parent = titleFrame

	local titleFrameUIListLayout = Instance.new("UIListLayout")
	titleFrameUIListLayout.Name = "TitleFrameUIListLayout"
	titleFrameUIListLayout.Padding = UDim.new(0, 3)
	titleFrameUIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	titleFrameUIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	titleFrameUIListLayout.Parent = titleFrame

	titleFrame.Parent = informationHolder

	informationHolder.Parent = information

	information.Parent = sidebar

	local sidebarGroup = Instance.new("Frame")
	sidebarGroup.Name = "SidebarGroup"
	sidebarGroup.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	sidebarGroup.BackgroundTransparency = 1
	sidebarGroup.BorderColor3 = Color3.fromRGB(0, 0, 0)
	sidebarGroup.BorderSizePixel = 0
	sidebarGroup.Position = UDim2.fromOffset(0, 91)
	sidebarGroup.Size = UDim2.new(1, 0, 1, -91)

	local userInfo = Instance.new("Frame")
	userInfo.Name = "UserInfo"
	userInfo.AnchorPoint = Vector2.new(0, 1)
	userInfo.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	userInfo.BackgroundTransparency = 1
	userInfo.BorderColor3 = Color3.fromRGB(0, 0, 0)
	userInfo.BorderSizePixel = 0
	userInfo.Position = UDim2.fromScale(0, 1)
	userInfo.Size = UDim2.new(1, 0, 0, 107)

	local informationGroup = Instance.new("Frame")
	informationGroup.Name = "InformationGroup"
	informationGroup.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	informationGroup.BackgroundTransparency = 1
	informationGroup.BorderColor3 = Color3.fromRGB(0, 0, 0)
	informationGroup.BorderSizePixel = 0
	informationGroup.Size = UDim2.fromScale(1, 1)

	local informationGroupUIPadding = Instance.new("UIPadding")
	informationGroupUIPadding.Name = "InformationGroupUIPadding"
	informationGroupUIPadding.PaddingBottom = UDim.new(0, 17)
	informationGroupUIPadding.PaddingLeft = UDim.new(0, 25)
	informationGroupUIPadding.Parent = informationGroup

	local informationGroupUIListLayout = Instance.new("UIListLayout")
	informationGroupUIListLayout.Name = "InformationGroupUIListLayout"
	informationGroupUIListLayout.FillDirection = Enum.FillDirection.Horizontal
	informationGroupUIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	informationGroupUIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	informationGroupUIListLayout.Parent = informationGroup

	local userId = LocalPlayer.UserId
	local thumbType = Enum.ThumbnailType.AvatarBust
	local thumbSize = Enum.ThumbnailSize.Size48x48
	local headshotImage, isReady = Players:GetUserThumbnailAsync(userId, thumbType, thumbSize)

	local headshot = Instance.new("ImageLabel")
	headshot.Name = "Headshot"
	headshot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	headshot.BackgroundTransparency = 1
	headshot.BorderColor3 = Color3.fromRGB(0, 0, 0)
	headshot.BorderSizePixel = 0
	headshot.Size = UDim2.fromOffset(32, 32)
	headshot.Image = (isReady and headshotImage) or "rbxassetid://0"

	local uICorner3 = Instance.new("UICorner")
	uICorner3.Name = "UICorner"
	uICorner3.CornerRadius = UDim.new(1, 0)
	uICorner3.Parent = headshot

	local baseUIStroke2 = Instance.new("UIStroke")
	baseUIStroke2.Name = "BaseUIStroke"
	baseUIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	baseUIStroke2.Color = Color3.fromRGB(255, 255, 255)
	baseUIStroke2.Transparency = 0.9
	baseUIStroke2.Parent = headshot

	headshot.Parent = informationGroup

	local userAndDisplayFrame = Instance.new("Frame")
	userAndDisplayFrame.Name = "UserAndDisplayFrame"
	userAndDisplayFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	userAndDisplayFrame.BackgroundTransparency = 1
	userAndDisplayFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	userAndDisplayFrame.BorderSizePixel = 0
	userAndDisplayFrame.LayoutOrder = 1
	userAndDisplayFrame.Size = UDim2.new(1, -42, 0, 32)

	local displayName = Instance.new("TextLabel")
	displayName.Name = "DisplayName"
	displayName.FontFace = Font.new(
		assets.interFont,
		Enum.FontWeight.SemiBold,
		Enum.FontStyle.Normal
	)
	displayName.Text = LocalPlayer.DisplayName
	displayName.TextColor3 = Color3.fromRGB(255, 255, 255)
	displayName.TextSize = 13
	displayName.TextTransparency = 0.1
	displayName.TextTruncate = Enum.TextTruncate.SplitWord
	displayName.TextXAlignment = Enum.TextXAlignment.Left
	displayName.TextYAlignment = Enum.TextYAlignment.Top
	displayName.AutomaticSize = Enum.AutomaticSize.XY
	displayName.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	displayName.BackgroundTransparency = 1
	displayName.BorderColor3 = Color3.fromRGB(0, 0, 0)
	displayName.BorderSizePixel = 0
	displayName.Parent = userAndDisplayFrame
	displayName.Size = UDim2.fromScale(1,0)

	local userAndDisplayFrameUIPadding = Instance.new("UIPadding")
	userAndDisplayFrameUIPadding.Name = "UserAndDisplayFrameUIPadding"
	userAndDisplayFrameUIPadding.PaddingLeft = UDim.new(0, 8)
	userAndDisplayFrameUIPadding.PaddingTop = UDim.new(0, 3)
	userAndDisplayFrameUIPadding.Parent = userAndDisplayFrame

	local userAndDisplayFrameUIListLayout = Instance.new("UIListLayout")
	userAndDisplayFrameUIListLayout.Name = "UserAndDisplayFrameUIListLayout"
	userAndDisplayFrameUIListLayout.Padding = UDim.new(0, 1)
	userAndDisplayFrameUIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	userAndDisplayFrameUIListLayout.Parent = userAndDisplayFrame

	local username = Instance.new("TextLabel")
	username.Name = "Username"
	username.FontFace = Font.new(
		assets.interFont,
		Enum.FontWeight.SemiBold,
		Enum.FontStyle.Normal
	)
	username.Text = "@" .. LocalPlayer.Name
	username.TextColor3 = Color3.fromRGB(255, 255, 255)
	username.TextSize = 12
	username.TextTransparency = 0.7
	username.TextTruncate = Enum.TextTruncate.SplitWord
	username.TextXAlignment = Enum.TextXAlignment.Left
	username.TextYAlignment = Enum.TextYAlignment.Top
	username.AutomaticSize = Enum.AutomaticSize.XY
	username.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	username.BackgroundTransparency = 1
	username.BorderColor3 = Color3.fromRGB(0, 0, 0)
	username.BorderSizePixel = 0
	username.LayoutOrder = 1
	username.Parent = userAndDisplayFrame
	username.Size = UDim2.fromScale(1,0)

	userAndDisplayFrame.Parent = informationGroup

	informationGroup.Parent = userInfo

	local userInfoUIPadding = Instance.new("UIPadding")
	userInfoUIPadding.Name = "UserInfoUIPadding"
	userInfoUIPadding.PaddingLeft = UDim.new(0, 10)
	userInfoUIPadding.PaddingRight = UDim.new(0, 10)
	userInfoUIPadding.Parent = userInfo

	userInfo.Parent = sidebarGroup

	local sidebarGroupUIPadding = Instance.new("UIPadding")
	sidebarGroupUIPadding.Name = "SidebarGroupUIPadding"
	sidebarGroupUIPadding.PaddingLeft = UDim.new(0, 10)
	sidebarGroupUIPadding.PaddingRight = UDim.new(0, 10)
	sidebarGroupUIPadding.PaddingTop = UDim.new(0, 31)
	sidebarGroupUIPadding.Parent = sidebarGroup

	local tabSwitchers = Instance.new("Frame")
	tabSwitchers.Name = "TabSwitchers"
	tabSwitchers.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	tabSwitchers.BackgroundTransparency = 1
	tabSwitchers.BorderColor3 = Color3.fromRGB(0, 0, 0)
	tabSwitchers.BorderSizePixel = 0
	tabSwitchers.Size = UDim2.new(1, 0, 1, -107)

	local tabSwitchersScrollingFrame = Instance.new("ScrollingFrame")
	tabSwitchersScrollingFrame.Name = "TabSwitchersScrollingFrame"
	tabSwitchersScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
	tabSwitchersScrollingFrame.BottomImage = ""
	tabSwitchersScrollingFrame.CanvasSize = UDim2.new()
	tabSwitchersScrollingFrame.ScrollBarImageTransparency = 0.8
	tabSwitchersScrollingFrame.ScrollBarThickness = 1
	tabSwitchersScrollingFrame.TopImage = ""
	tabSwitchersScrollingFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	tabSwitchersScrollingFrame.BackgroundTransparency = 1
	tabSwitchersScrollingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	tabSwitchersScrollingFrame.BorderSizePixel = 0
	tabSwitchersScrollingFrame.Size = UDim2.fromScale(1, 1)

	local tabSwitchersScrollingFrameUIListLayout = Instance.new("UIListLayout")
	tabSwitchersScrollingFrameUIListLayout.Name = "TabSwitchersScrollingFrameUIListLayout"
	tabSwitchersScrollingFrameUIListLayout.Padding = UDim.new(0, 17)
	tabSwitchersScrollingFrameUIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	tabSwitchersScrollingFrameUIListLayout.Parent = tabSwitchersScrollingFrame

	local tabSwitchersScrollingFrameUIPadding = Instance.new("UIPadding")
	tabSwitchersScrollingFrameUIPadding.Name = "TabSwitchersScrollingFrameUIPadding"
	tabSwitchersScrollingFrameUIPadding.PaddingTop = UDim.new(0, 2)
	tabSwitchersScrollingFrameUIPadding.Parent = tabSwitchersScrollingFrame

	tabSwitchersScrollingFrame.Parent = tabSwitchers

	tabSwitchers.Parent = sidebarGroup

	sidebarGroup.Parent = sidebar

	sidebar.Parent = base

	local content = Instance.new("Frame")
	content.Name = "Content"
	content.AnchorPoint = Vector2.new(1, 0)
	content.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	content.BackgroundTransparency = 1
	content.BorderColor3 = Color3.fromRGB(0, 0, 0)
	content.BorderSizePixel = 0
	content.Position = UDim2.fromScale(1, 4.69e-08)
	content.Size = UDim2.new(0, (base.AbsoluteSize.X - sidebar.AbsoluteSize.X), 1, 0)

	local resizingContent = false
	local defaultSidebarWidth = sidebar.AbsoluteSize.X
	local initialMouseX, initialSidebarWidth
	local snapRange = 20
	local minSidebarWidth = 107
	local maxSidebarWidth = base.AbsoluteSize.X - minSidebarWidth

	local TweenSettings = {
		DefaultTransparency = 0.9,
		HoverTransparency = 0.85,

		EasingStyle = Enum.EasingStyle.Sine
	}

	local function ChangeState(State)
		Tween(divider, TweenInfo.new(0.2, TweenSettings.EasingStyle), {
			BackgroundTransparency = State == "Idle" and TweenSettings.DefaultTransparency or TweenSettings.HoverTransparency
		}):Play()  
	end

	dividerInteract.MouseEnter:Connect(function()
		ChangeState("Hover")
	end)
	dividerInteract.MouseLeave:Connect(function()
		ChangeState("Idle")
	end)

	dividerInteract.MouseButton1Down:Connect(function()
		resizingContent = true
		initialMouseX = UserInputService:GetMouseLocation().X
		initialSidebarWidth = sidebar.AbsoluteSize.X
	end)

	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			resizingContent = false
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if resizingContent and input.UserInputType == Enum.UserInputType.MouseMovement then
			local deltaX = UserInputService:GetMouseLocation().X - initialMouseX
			local newSidebarWidth = initialSidebarWidth + deltaX

			if math.abs(newSidebarWidth - defaultSidebarWidth) < snapRange then
				newSidebarWidth = defaultSidebarWidth
			else
				newSidebarWidth = math.clamp(newSidebarWidth, minSidebarWidth, maxSidebarWidth)
			end

			sidebar.Size = UDim2.new(0, newSidebarWidth, 1, 0)
			content.Size = UDim2.new(0, base.AbsoluteSize.X - newSidebarWidth, 1, 0)
		end
	end)

	local topbar = Instance.new("Frame")
	topbar.Name = "Topbar"
	topbar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	topbar.BackgroundTransparency = 1
	topbar.BorderColor3 = Color3.fromRGB(0, 0, 0)
	topbar.BorderSizePixel = 0
	topbar.Size = UDim2.new(1, 0, 0, 63)

	local divider4 = Instance.new("Frame")
	divider4.Name = "Divider"
	divider4.AnchorPoint = Vector2.new(0, 1)
	divider4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	divider4.BackgroundTransparency = 0.9
	divider4.BorderColor3 = Color3.fromRGB(0, 0, 0)
	divider4.BorderSizePixel = 0
	divider4.Position = UDim2.fromScale(0, 1)
	divider4.Size = UDim2.new(1, 0, 0, 1)
	divider4.Parent = topbar

	local elements = Instance.new("Frame")
	elements.Name = "Elements"
	elements.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	elements.BackgroundTransparency = 1
	elements.BorderColor3 = Color3.fromRGB(0, 0, 0)
	elements.BorderSizePixel = 0
	elements.Size = UDim2.fromScale(1, 1)

	local uIPadding2 = Instance.new("UIPadding")
	uIPadding2.Name = "UIPadding"
	uIPadding2.PaddingLeft = UDim.new(0, 20)
	uIPadding2.PaddingRight = UDim.new(0, 20)
	uIPadding2.Parent = elements

	local moveIcon = Instance.new("ImageButton")
	moveIcon.Name = "MoveIcon"
	moveIcon.Image = ""
	moveIcon.ImageTransparency = 1
	moveIcon.AnchorPoint = Vector2.new(1, 0.5)
	moveIcon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	moveIcon.BackgroundTransparency = 1
	moveIcon.BorderColor3 = Color3.fromRGB(0, 0, 0)
	moveIcon.BorderSizePixel = 0
	moveIcon.Position = UDim2.fromScale(1, 0.5)
	moveIcon.Size = UDim2.fromOffset(15, 15)
	moveIcon.Parent = elements
	moveIcon.Visible = true

	local interact = Instance.new("TextButton")
	interact.Name = "Interact"
	interact.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
	interact.Text = ""
	interact.TextColor3 = Color3.fromRGB(0, 0, 0)
	interact.TextSize = 14
	interact.AnchorPoint = Vector2.new(0.5, 0.5)
	interact.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	interact.BackgroundTransparency = 1
	interact.BorderColor3 = Color3.fromRGB(0, 0, 0)
	interact.BorderSizePixel = 0
	interact.Position = UDim2.fromScale(0.5, 0.5)
	interact.Size = UDim2.fromOffset(40, 40)
	interact.Parent = moveIcon
	interact.Visible = true
	interact.Active = true
	local moveMinus = Instance.new("TextLabel")
	moveMinus.Name = "CollapseGlyph"
	moveMinus.BackgroundTransparency = 1
	moveMinus.Size = UDim2.fromScale(1, 1)
	moveMinus.Font = Enum.Font.GothamSemibold
	moveMinus.Text = "−"
	moveMinus.TextColor3 = Color3.fromRGB(255, 255, 255)
	moveMinus.TextSize = 24
	moveMinus.Parent = moveIcon
	moveIcon.Active = true

	local function ChangemoveIconState(State)
		if State == "Default" then
			Tween(moveIcon, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
				ImageTransparency = 0.7
			}):Play()
		elseif State == "Hover" then
			Tween(moveIcon, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
				ImageTransparency = 0.4
			}):Play()
		end
	end

	interact.MouseEnter:Connect(function()
		ChangemoveIconState("Hover")
	end)
	interact.MouseLeave:Connect(function()
		ChangemoveIconState("Default")
	end)

	local dragging_ = false
	local dragInput
	local dragStart
	local startPos

	local function update(input)
		local delta = input.Position - dragStart
		base.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end

	local function onDragStart(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging_ = true
			dragStart = input.Position
			startPos = base.Position

			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging_ = false
				end
			end)
		end
	end

	local function onDragUpdate(input)
		if dragging_ and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			dragInput = input
		end
	end

	if not Settings.DragStyle or Settings.DragStyle == 1 then
		interact.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				onDragStart(input)
			end
		end)

		interact.InputChanged:Connect(onDragUpdate)

		UserInputService.InputChanged:Connect(function(input)
			if input == dragInput and dragging_ then
				update(input)
			end
		end)

		interact.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging_ = false
			end
		end)
	elseif Settings.DragStyle == 2 then
		base.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				onDragStart(input)
			end
		end)

		base.InputChanged:Connect(onDragUpdate)

		UserInputService.InputChanged:Connect(function(input)
			if input == dragInput and dragging_ then
				update(input)
			end
		end)

		base.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging_ = false
			end
		end)
	end

	local currentTab = Instance.new("TextLabel")
	currentTab.Name = "CurrentTab"
	currentTab.FontFace = Font.new(assets.interFont)
	currentTab.RichText = true
	currentTab.Text = ""
	currentTab.RichText = true
	currentTab.TextColor3 = Color3.fromRGB(255, 255, 255)
	currentTab.TextSize = 15
	currentTab.TextTransparency = 0.5
	currentTab.TextTruncate = Enum.TextTruncate.SplitWord
	currentTab.TextXAlignment = Enum.TextXAlignment.Left
	currentTab.TextYAlignment = Enum.TextYAlignment.Top
	currentTab.AnchorPoint = Vector2.new(0, 0.5)
	currentTab.AutomaticSize = Enum.AutomaticSize.Y
	currentTab.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	currentTab.BackgroundTransparency = 1
	currentTab.BorderColor3 = Color3.fromRGB(0, 0, 0)
	currentTab.BorderSizePixel = 0
	currentTab.Position = UDim2.fromScale(0, 0.5)
	currentTab.Size = UDim2.fromScale(0.9, 0)
	currentTab.Parent = elements

	elements.Parent = topbar

	topbar.Parent = content

	content.Parent = base

	local globalSettings = Instance.new("Frame")
	globalSettings.Name = "GlobalSettings"
	globalSettings.AutomaticSize = Enum.AutomaticSize.XY
	globalSettings.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
	globalSettings.BorderColor3 = Color3.fromRGB(0, 0, 0)
	globalSettings.BorderSizePixel = 0
	globalSettings.Position = UDim2.fromScale(0.298, 0.104)

	local globalSettingsUIStroke = Instance.new("UIStroke")
	globalSettingsUIStroke.Name = "GlobalSettingsUIStroke"
	globalSettingsUIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	globalSettingsUIStroke.Color = Color3.fromRGB(255, 255, 255)
	globalSettingsUIStroke.Transparency = 0.9
	globalSettingsUIStroke.Parent = globalSettings

	local globalSettingsUICorner = Instance.new("UICorner")
	globalSettingsUICorner.Name = "GlobalSettingsUICorner"
	globalSettingsUICorner.CornerRadius = UDim.new(0, 10)
	globalSettingsUICorner.Parent = globalSettings

	local globalSettingsUIPadding = Instance.new("UIPadding")
	globalSettingsUIPadding.Name = "GlobalSettingsUIPadding"
	globalSettingsUIPadding.PaddingBottom = UDim.new(0, 10)
	globalSettingsUIPadding.PaddingTop = UDim.new(0, 10)
	globalSettingsUIPadding.Parent = globalSettings

	local globalSettingsUIListLayout = Instance.new("UIListLayout")
	globalSettingsUIListLayout.Name = "GlobalSettingsUIListLayout"
	globalSettingsUIListLayout.Padding = UDim.new(0, 5)
	globalSettingsUIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	globalSettingsUIListLayout.Parent = globalSettings

	local globalSettingsUIScale = Instance.new("UIScale")
	globalSettingsUIScale.Name = "GlobalSettingsUIScale"
	globalSettingsUIScale.Scale = 1e-07
	globalSettingsUIScale.Parent = globalSettings
	globalSettings.Parent = base
	base.Parent = macLib

	function WindowFunctions:UpdateTitle(NewTitle)
		title.Text = NewTitle
	end

	function WindowFunctions:UpdateSubtitle(NewSubtitle)
		subtitle.Text = NewSubtitle
	end

	local hovering
	local toggled = globalSettingsUIScale.Scale == 1 and true or false
	local function toggle()
		if not toggled then
			local intween = Tween(globalSettingsUIScale, TweenInfo.new(0.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
				Scale = 1
			})
			intween:Play()
			intween.Completed:Wait()
			toggled = true
		elseif toggled then
			local outtween = Tween(globalSettingsUIScale, TweenInfo.new(0.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
				Scale = 0
			})
			outtween:Play()
			outtween.Completed:Wait()
			toggled = false
		end
	end
	globalSettingsButton.MouseButton1Click:Connect(function()
		if not hasGlobalSetting then return end
		toggle()
	end)
	globalSettings.MouseEnter:Connect(function()
		hovering = true
	end)
	globalSettings.MouseLeave:Connect(function()
		hovering = false
	end)
	UserInputService.InputEnded:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 and toggled and not hovering then
			toggle()
		end
	end)

	local BlurTarget = base

	local HS = HttpService
	local camera = workspace.CurrentCamera
	local MTREL = "Glass"
	local binds = {}
	local wedgeguid = HS:GenerateGUID(true)

	local DepthOfField

	for _,v in pairs(Lighting:GetChildren()) do
		if not v:IsA("DepthOfFieldEffect") and v:HasTag(".") then
			DepthOfField = Instance.new('DepthOfFieldEffect')
			DepthOfField.FarIntensity = 0
			DepthOfField.FocusDistance = 51.6
			DepthOfField.InFocusRadius = 50
			DepthOfField.NearIntensity = 1
			DepthOfField.Name = HS:GenerateGUID(true)
			DepthOfField:AddTag(".")
		elseif v:IsA("DepthOfFieldEffect") and v:HasTag(".") then
			DepthOfField = v
		end
	end

	if not DepthOfField then
		DepthOfField = Instance.new('DepthOfFieldEffect')
		DepthOfField.FarIntensity = 0
		DepthOfField.FocusDistance = 51.6
		DepthOfField.InFocusRadius = 50
		DepthOfField.NearIntensity = 1
		DepthOfField.Name = HS:GenerateGUID(true)
		DepthOfField:AddTag(".")
	end

	local frame = Instance.new('Frame')
	frame.Parent = BlurTarget
	frame.Size = UDim2.new(0.97, 0, 0.97, 0)
	frame.Position = UDim2.new(0.5, 0, 0.5, 0)
	frame.AnchorPoint = Vector2.new(0.5, 0.5)
	frame.BackgroundTransparency = 1
	frame.Name = HS:GenerateGUID(true)

	do
		local function IsNotNaN(x)
			return x == x
		end
		local continue = IsNotNaN(camera:ScreenPointToRay(0,0).Origin.x)
		while not continue do
			RunService.RenderStepped:Wait()
			continue = IsNotNaN(camera:ScreenPointToRay(0,0).Origin.x)
		end
	end

	local DrawQuad; do
		local acos, max, pi, sqrt = math.acos, math.max, math.pi, math.sqrt
		local sz = 0.2

		local function DrawTriangle(v1, v2, v3, p0, p1)
			local s1 = (v1 - v2).magnitude
			local s2 = (v2 - v3).magnitude
			local s3 = (v3 - v1).magnitude
			local smax = max(s1, s2, s3)
			local A, B, C
			if s1 == smax then
				A, B, C = v1, v2, v3
			elseif s2 == smax then
				A, B, C = v2, v3, v1
			elseif s3 == smax then
				A, B, C = v3, v1, v2
			end

			local para = ( (B-A).x*(C-A).x + (B-A).y*(C-A).y + (B-A).z*(C-A).z ) / (A-B).magnitude
			local perp = sqrt((C-A).magnitude^2 - para*para)
			local dif_para = (A - B).magnitude - para

			local st = CFrame.new(B, A)
			local za = CFrame.Angles(pi/2,0,0)

			local cf0 = st

			local Top_Look = (cf0 * za).lookVector
			local Mid_Point = A + CFrame.new(A, B).lookVector * para
			local Needed_Look = CFrame.new(Mid_Point, C).lookVector
			local dot = Top_Look.x*Needed_Look.x + Top_Look.y*Needed_Look.y + Top_Look.z*Needed_Look.z

			local ac = CFrame.Angles(0, 0, acos(dot))

			cf0 = cf0 * ac
			if ((cf0 * za).lookVector - Needed_Look).magnitude > 0.01 then
				cf0 = cf0 * CFrame.Angles(0, 0, -2*acos(dot))
			end
			cf0 = cf0 * CFrame.new(0, perp/2, -(dif_para + para/2))

			local cf1 = st * ac * CFrame.Angles(0, pi, 0)
			if ((cf1 * za).lookVector - Needed_Look).magnitude > 0.01 then
				cf1 = cf1 * CFrame.Angles(0, 0, 2*acos(dot))
			end
			cf1 = cf1 * CFrame.new(0, perp/2, dif_para/2)

			if not p0 then
				p0 = Instance.new('Part')
				p0.FormFactor = 'Custom'
				p0.TopSurface = 0
				p0.BottomSurface = 0
				p0.Anchored = true
				p0.CanCollide = false
				p0.CastShadow = false
				p0.Material = MTREL
				p0.Size = Vector3.new(sz, sz, sz)
				p0.Name = HS:GenerateGUID(true)
				local mesh = Instance.new('SpecialMesh', p0)
				mesh.MeshType = 2
				mesh.Name = wedgeguid
			end
			p0[wedgeguid].Scale = Vector3.new(0, perp/sz, para/sz)
			p0.CFrame = cf0

			if not p1 then
				p1 = p0:clone()
			end
			p1[wedgeguid].Scale = Vector3.new(0, perp/sz, dif_para/sz)
			p1.CFrame = cf1

			return p0, p1
		end

		function DrawQuad(v1, v2, v3, v4, parts)
			parts[1], parts[2] = DrawTriangle(v1, v2, v3, parts[1], parts[2])
			parts[3], parts[4] = DrawTriangle(v3, v2, v4, parts[3], parts[4])
		end
	end

	if binds[frame] then
		return binds[frame].parts
	end

	local parts = {}

	local parents = {}
	do
		local function add(child)
			if child:IsA'GuiObject' then
				parents[#parents + 1] = child
				add(child.Parent)
			end
		end
		add(frame)
	end

	local function IsVisible(instance)
		while instance do
			if instance:IsA("GuiObject") then
				if not instance.Visible then
					return false
				end
			elseif instance:IsA("ScreenGui") then
				if not instance.Enabled then
					return false
				end
				break
			end
			instance = instance.Parent
		end
		return true
	end

	local function UpdateOrientation(fetchProps)
		if not IsVisible(frame) or not acrylicBlur or unloaded then
			for _, pt in pairs(parts) do
				pt.Parent = nil
				DepthOfField.Enabled = false
				DepthOfField.Parent = nil
			end
			return
		end
		if not DepthOfField.Parent then
			DepthOfField.Parent = Lighting
		end
		DepthOfField.Enabled = true
		local properties = {
			Transparency = 0.98;
			BrickColor = BrickColor.new('Institutional white');
		}
		local zIndex = 1 - 0.05*frame.ZIndex

		local tl, br = frame.AbsolutePosition, frame.AbsolutePosition + frame.AbsoluteSize
		local tr, bl = Vector2.new(br.x, tl.y), Vector2.new(tl.x, br.y)
		do
			local rot = 0;
			for _, v in ipairs(parents) do
				rot = rot + v.Rotation
			end
			if rot ~= 0 and rot%180 ~= 0 then
				local mid = tl:lerp(br, 0.5)
				local s, c = math.sin(math.rad(rot)), math.cos(math.rad(rot))
				local vec = tl
				tl = Vector2.new(c*(tl.x - mid.x) - s*(tl.y - mid.y), s*(tl.x - mid.x) + c*(tl.y - mid.y)) + mid
				tr = Vector2.new(c*(tr.x - mid.x) - s*(tr.y - mid.y), s*(tr.x - mid.x) + c*(tr.y - mid.y)) + mid
				bl = Vector2.new(c*(bl.x - mid.x) - s*(bl.y - mid.y), s*(bl.x - mid.x) + c*(bl.y - mid.y)) + mid
				br = Vector2.new(c*(br.x - mid.x) - s*(br.y - mid.y), s*(br.x - mid.x) + c*(br.y - mid.y)) + mid
			end
		end
		DrawQuad(
			camera:ScreenPointToRay(tl.x, tl.y, zIndex).Origin, 
			camera:ScreenPointToRay(tr.x, tr.y, zIndex).Origin, 
			camera:ScreenPointToRay(bl.x, bl.y, zIndex).Origin, 
			camera:ScreenPointToRay(br.x, br.y, zIndex).Origin, 
			parts
		)
		if fetchProps then
			for _, pt in pairs(parts) do
				pt.Parent = camera
			end
			for propName, propValue in pairs(properties) do
				for _, pt in pairs(parts) do
					pt[propName] = propValue
				end
			end
		end
	end

	UpdateOrientation(true)

	RunService.RenderStepped:Connect(UpdateOrientation)

	function WindowFunctions:GlobalSetting(Settings)
		hasGlobalSetting = true
		local GlobalSettingFunctions = {}
		local globalSetting = Instance.new("TextButton")
		globalSetting.Name = "GlobalSetting"
		globalSetting.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
		globalSetting.Text = ""
		globalSetting.TextColor3 = Color3.fromRGB(0, 0, 0)
		globalSetting.TextSize = 14
		globalSetting.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		globalSetting.BackgroundTransparency = 1
		globalSetting.BorderColor3 = Color3.fromRGB(0, 0, 0)
		globalSetting.BorderSizePixel = 0
		globalSetting.Size = UDim2.fromOffset(200, 30)

		local globalSettingToggleUIPadding = Instance.new("UIPadding")
		globalSettingToggleUIPadding.Name = "GlobalSettingToggleUIPadding"
		globalSettingToggleUIPadding.PaddingLeft = UDim.new(0, 15)
		globalSettingToggleUIPadding.Parent = globalSetting

		local settingName = Instance.new("TextLabel")
		settingName.Name = "SettingName"
		settingName.FontFace = Font.new(assets.interFont)
		settingName.Text = Settings.Name
		settingName.RichText = true
		settingName.TextColor3 = Color3.fromRGB(255, 255, 255)
		settingName.TextSize = 13
		settingName.TextTransparency = 0.5
		settingName.TextTruncate = Enum.TextTruncate.SplitWord
		settingName.TextXAlignment = Enum.TextXAlignment.Left
		settingName.TextYAlignment = Enum.TextYAlignment.Top
		settingName.AnchorPoint = Vector2.new(0, 0.5)
		settingName.AutomaticSize = Enum.AutomaticSize.Y
		settingName.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		settingName.BackgroundTransparency = 1
		settingName.BorderColor3 = Color3.fromRGB(0, 0, 0)
		settingName.BorderSizePixel = 0
		settingName.Position = UDim2.fromScale(1.3e-07, 0.5)
		settingName.Size = UDim2.new(1,-40,0,0)
		settingName.Parent = globalSetting

		local globalSettingToggleUIListLayout = Instance.new("UIListLayout")
		globalSettingToggleUIListLayout.Name = "GlobalSettingToggleUIListLayout"
		globalSettingToggleUIListLayout.Padding = UDim.new(0, 10)
		globalSettingToggleUIListLayout.FillDirection = Enum.FillDirection.Horizontal
		globalSettingToggleUIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		globalSettingToggleUIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
		globalSettingToggleUIListLayout.Parent = globalSetting

		local checkmark = Instance.new("TextLabel")
		checkmark.Name = "Checkmark"
		checkmark.FontFace = Font.new(
			assets.interFont,
			Enum.FontWeight.Medium,
			Enum.FontStyle.Normal
		)
		checkmark.Text = "✓"
		checkmark.TextColor3 = Color3.fromRGB(255, 255, 255)
		checkmark.TextSize = 13
		checkmark.TextTransparency = 1
		checkmark.TextXAlignment = Enum.TextXAlignment.Left
		checkmark.TextYAlignment = Enum.TextYAlignment.Top
		checkmark.AnchorPoint = Vector2.new(0, 0.5)
		checkmark.AutomaticSize = Enum.AutomaticSize.Y
		checkmark.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		checkmark.BackgroundTransparency = 1
		checkmark.BorderColor3 = Color3.fromRGB(0, 0, 0)
		checkmark.BorderSizePixel = 0
		checkmark.LayoutOrder = -1
		checkmark.Position = UDim2.fromScale(1.3e-07, 0.5)
		checkmark.Size = UDim2.fromOffset(-10, 0)
		checkmark.Parent = globalSetting

		globalSetting.Parent = globalSettings

		local tweensettings = {
			duration = 0.2,
			easingStyle = Enum.EasingStyle.Quint,
			transparencyIn = 0.2,
			transparencyOut = 0.5,
			checkSizeIncrease = 12,
			checkSizeDecrease = -globalSettingToggleUIListLayout.Padding.Offset,
			waitTime = 1
		}

		local tweens = {
			checkIn = Tween(checkmark, TweenInfo.new(tweensettings.duration, tweensettings.easingStyle), {
				Size = UDim2.new(checkmark.Size.X.Scale, tweensettings.checkSizeIncrease, checkmark.Size.Y.Scale, checkmark.Size.Y.Offset)
			}),
			checkOut = Tween(checkmark, TweenInfo.new(tweensettings.duration, tweensettings.easingStyle),{
				Size = UDim2.new(checkmark.Size.X.Scale, tweensettings.checkSizeDecrease, checkmark.Size.Y.Scale, checkmark.Size.Y.Offset)
			}),
			nameIn = Tween(settingName, TweenInfo.new(tweensettings.duration, tweensettings.easingStyle),{
				TextTransparency = tweensettings.transparencyIn
			}),
			nameOut = Tween(settingName, TweenInfo.new(tweensettings.duration, tweensettings.easingStyle),{
				TextTransparency = tweensettings.transparencyOut
			})
		}

		local function Toggle(State)
			if not State then
				tweens.checkOut:Play()
				tweens.nameOut:Play()
				checkmark:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
					if checkmark.AbsoluteSize.X <= 0 then
						checkmark.TextTransparency = 1
					end
				end)
			else
				tweens.checkIn:Play()
				tweens.nameIn:Play()
				checkmark:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
					if checkmark.AbsoluteSize.X > 0 then
						checkmark.TextTransparency = 0
					end
				end)
			end
		end

		local toggled = Settings.Default
		Toggle(toggled)

		globalSetting.MouseButton1Click:Connect(function()
			toggled = not toggled
			Toggle(toggled)

			task.spawn(function()
				if Settings.Callback then
					Settings.Callback(toggled)
				end
			end)
		end)

		function GlobalSettingFunctions:UpdateName(NewName)
			settingName.Text = NewName
		end

		function GlobalSettingFunctions:UpdateState(NewState)
			Toggle(NewState)
			toggled = NewState
		end

		return GlobalSettingFunctions
	end

	function WindowFunctions:TabGroup()
		local SectionFunctions = {}

		local tabGroup = Instance.new("Frame")
		tabGroup.Name = "Section"
		tabGroup.AutomaticSize = Enum.AutomaticSize.Y
		tabGroup.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		tabGroup.BackgroundTransparency = 1
		tabGroup.BorderColor3 = Color3.fromRGB(0, 0, 0)
		tabGroup.BorderSizePixel = 0
		tabGroup.Size = UDim2.fromScale(1, 0)

		local divider3 = Instance.new("Frame")
		divider3.Name = "Divider"
		divider3.AnchorPoint = Vector2.new(0.5, 1)
		divider3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		divider3.BackgroundTransparency = 0.9
		divider3.BorderColor3 = Color3.fromRGB(0, 0, 0)
		divider3.BorderSizePixel = 0
		divider3.Position = UDim2.fromScale(0.5, 1)
		divider3.Size = UDim2.new(1, -21, 0, 1)
		divider3.Parent = tabGroup

		local sectionTabSwitchers = Instance.new("Frame")
		sectionTabSwitchers.Name = "SectionTabSwitchers"
		sectionTabSwitchers.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		sectionTabSwitchers.BackgroundTransparency = 1
		sectionTabSwitchers.BorderColor3 = Color3.fromRGB(0, 0, 0)
		sectionTabSwitchers.BorderSizePixel = 0
		sectionTabSwitchers.Size = UDim2.fromScale(1, 1)

		local uIListLayout1 = Instance.new("UIListLayout")
		uIListLayout1.Name = "UIListLayout"
		uIListLayout1.Padding = UDim.new(0, 15)
		uIListLayout1.HorizontalAlignment = Enum.HorizontalAlignment.Center
		uIListLayout1.SortOrder = Enum.SortOrder.LayoutOrder
		uIListLayout1.Parent = sectionTabSwitchers

		local uIPadding1 = Instance.new("UIPadding")
		uIPadding1.Name = "UIPadding"
		uIPadding1.PaddingBottom = UDim.new(0, 15)
		uIPadding1.Parent = sectionTabSwitchers

		sectionTabSwitchers.Parent = tabGroup
		tabGroup.Parent = tabSwitchersScrollingFrame

		function SectionFunctions:Tab(Settings)
			local TabFunctions = {Settings = Settings}
			local tabSwitcher = Instance.new("TextButton")
			tabSwitcher.Name = "TabSwitcher"
			tabSwitcher.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
			tabSwitcher.Text = ""
			tabSwitcher.TextColor3 = Color3.fromRGB(0, 0, 0)
			tabSwitcher.TextSize = 14
			tabSwitcher.AutoButtonColor = false
			tabSwitcher.AnchorPoint = Vector2.new(0.5, 0)
			tabSwitcher.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			tabSwitcher.BackgroundTransparency = 1
			tabSwitcher.BorderColor3 = Color3.fromRGB(0, 0, 0)
			tabSwitcher.BorderSizePixel = 0
			tabSwitcher.Position = UDim2.fromScale(0.5, 0)
			tabSwitcher.Size = UDim2.new(1, -21, 0, 40)

			tabIndex += 1
			tabSwitcher.LayoutOrder = tabIndex

			local tabSwitcherUICorner = Instance.new("UICorner")
			tabSwitcherUICorner.Name = "TabSwitcherUICorner"
			tabSwitcherUICorner.Parent = tabSwitcher

			local tabSwitcherUIStroke = Instance.new("UIStroke")
			tabSwitcherUIStroke.Name = "TabSwitcherUIStroke"
			tabSwitcherUIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			tabSwitcherUIStroke.Color = Color3.fromRGB(255, 255, 255)
			tabSwitcherUIStroke.Transparency = 1
			tabSwitcherUIStroke.Parent = tabSwitcher

			local tabSwitcherUIListLayout = Instance.new("UIListLayout")
			tabSwitcherUIListLayout.Name = "TabSwitcherUIListLayout"
			tabSwitcherUIListLayout.Padding = UDim.new(0, 9)
			tabSwitcherUIListLayout.FillDirection = Enum.FillDirection.Horizontal
			tabSwitcherUIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
			tabSwitcherUIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
			tabSwitcherUIListLayout.Parent = tabSwitcher

			local tabImage

			if Settings.Image then
				tabImage = Instance.new("ImageLabel")
				tabImage.Name = "TabImage"
				tabImage.Image = Settings.Image
				tabImage.ImageTransparency = 0.5
				tabImage.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				tabImage.BackgroundTransparency = 1
				tabImage.BorderColor3 = Color3.fromRGB(0, 0, 0)
				tabImage.BorderSizePixel = 0
				tabImage.Size = UDim2.fromOffset(18, 18)
				tabImage.Parent = tabSwitcher
			end

			local tabSwitcherName = Instance.new("TextLabel")
			tabSwitcherName.Name = "TabSwitcherName"
			tabSwitcherName.FontFace = Font.new(
				assets.interFont,
				Enum.FontWeight.Medium,
				Enum.FontStyle.Normal
			)
			tabSwitcherName.Text = Settings.Name
			tabSwitcherName.RichText = true
			tabSwitcherName.TextColor3 = Color3.fromRGB(255, 255, 255)
			tabSwitcherName.TextSize = 16
			tabSwitcherName.TextTransparency = 0.5
			tabSwitcherName.TextTruncate = Enum.TextTruncate.SplitWord
			tabSwitcherName.TextXAlignment = Enum.TextXAlignment.Left
			tabSwitcherName.TextYAlignment = Enum.TextYAlignment.Top
			tabSwitcherName.AutomaticSize = Enum.AutomaticSize.Y
			tabSwitcherName.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			tabSwitcherName.BackgroundTransparency = 1
			tabSwitcherName.BorderColor3 = Color3.fromRGB(0, 0, 0)
			tabSwitcherName.BorderSizePixel = 0
			tabSwitcherName.Size = UDim2.fromScale(1, 0)
			tabSwitcherName.Parent = tabSwitcher
			tabSwitcherName.LayoutOrder = 1

			local tabSwitcherUIPadding = Instance.new("UIPadding")
			tabSwitcherUIPadding.Name = "TabSwitcherUIPadding"
			tabSwitcherUIPadding.PaddingLeft = UDim.new(0, 24)
			tabSwitcherUIPadding.PaddingRight = UDim.new(0, 35)
			tabSwitcherUIPadding.PaddingTop = UDim.new(0, 1)
			tabSwitcherUIPadding.Parent = tabSwitcher

			tabSwitcher.Parent = sectionTabSwitchers

			local elements1 = Instance.new("Frame")
			elements1.Name = "Elements"
			elements1.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			elements1.BackgroundTransparency = 1
			elements1.BorderColor3 = Color3.fromRGB(0, 0, 0)
			elements1.BorderSizePixel = 0
			elements1.Position = UDim2.fromOffset(0, 63)
			elements1.Size = UDim2.new(1, 0, 1, -63)
			elements1.ClipsDescendants = true

			local elementsUIPadding = Instance.new("UIPadding")
			elementsUIPadding.Name = "ElementsUIPadding"
			elementsUIPadding.PaddingRight = UDim.new(0, 5)
			elementsUIPadding.PaddingTop = UDim.new(0, 10)
			elementsUIPadding.PaddingBottom = UDim.new(0, 10)
			elementsUIPadding.Parent = elements1

			local elementsScrolling = Instance.new("ScrollingFrame")
			elementsScrolling.Name = "ElementsScrolling"
			elementsScrolling.AutomaticCanvasSize = Enum.AutomaticSize.Y
			elementsScrolling.BottomImage = ""
			elementsScrolling.CanvasSize = UDim2.new()
			elementsScrolling.ScrollBarImageTransparency = 0.5
			elementsScrolling.ScrollBarThickness = 1
			elementsScrolling.TopImage = ""
			elementsScrolling.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			elementsScrolling.BackgroundTransparency = 1
			elementsScrolling.BorderColor3 = Color3.fromRGB(0, 0, 0)
			elementsScrolling.BorderSizePixel = 0
			elementsScrolling.Size = UDim2.fromScale(1, 1)
			elementsScrolling.ClipsDescendants = false

			local elementsScrollingUIPadding = Instance.new("UIPadding")
			elementsScrollingUIPadding.Name = "ElementsScrollingUIPadding"
			elementsScrollingUIPadding.PaddingBottom = UDim.new(0, 5)
			elementsScrollingUIPadding.PaddingLeft = UDim.new(0, 11)
			elementsScrollingUIPadding.PaddingRight = UDim.new(0, 3)
			elementsScrollingUIPadding.PaddingTop = UDim.new(0, 5)
			elementsScrollingUIPadding.Parent = elementsScrolling

			local elementsScrollingUIListLayout = Instance.new("UIListLayout")
			elementsScrollingUIListLayout.Name = "ElementsScrollingUIListLayout"
			elementsScrollingUIListLayout.Padding = UDim.new(0, 15)
			elementsScrollingUIListLayout.FillDirection = Enum.FillDirection.Horizontal
			elementsScrollingUIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
			elementsScrollingUIListLayout.Parent = elementsScrolling

			local left = Instance.new("Frame")
			left.Name = "Left"
			left.AutomaticSize = Enum.AutomaticSize.Y
			left.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
			left.BackgroundTransparency = 1
			left.BorderColor3 = Color3.fromRGB(0, 0, 0)
			left.BorderSizePixel = 0
			left.Position = UDim2.fromScale(0.512, 0)
			left.Size = UDim2.new(0.5, -10, 0, 0)

			local leftUIListLayout = Instance.new("UIListLayout")
			leftUIListLayout.Name = "LeftUIListLayout"
			leftUIListLayout.Padding = UDim.new(0, 15)
			leftUIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
			leftUIListLayout.Parent = left

			left.Parent = elementsScrolling

			local right = Instance.new("Frame")
			right.Name = "Right"
			right.AutomaticSize = Enum.AutomaticSize.Y
			right.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
			right.BackgroundTransparency = 1
			right.BorderColor3 = Color3.fromRGB(0, 0, 0)
			right.BorderSizePixel = 0
			right.LayoutOrder = 1
			right.Position = UDim2.fromScale(0.512, 0)
			right.Size = UDim2.new(0.5, -10, 0, 0)

			local rightUIListLayout = Instance.new("UIListLayout")
			rightUIListLayout.Name = "RightUIListLayout"
			rightUIListLayout.Padding = UDim.new(0, 15)
			rightUIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
			rightUIListLayout.Parent = right

			right.Parent = elementsScrolling

			elementsScrolling.Parent = elements1

			function TabFunctions:Section(Settings)
				local SectionFunctions = {}
				local section = Instance.new("Frame")
				section.Name = "Section"
				section.AutomaticSize = Enum.AutomaticSize.Y
				section.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				section.BackgroundTransparency = 0.98
				section.BorderColor3 = Color3.fromRGB(0, 0, 0)
				section.BorderSizePixel = 0
				section.Position = UDim2.fromScale(0, 6.78e-08)
				section.Size = UDim2.fromScale(1, 0)
				section.ClipsDescendants = true
				section.Parent = Settings.Side == "Left" and left or right

				local sectionUICorner = Instance.new("UICorner")
				sectionUICorner.Name = "SectionUICorner"
				sectionUICorner.Parent = section

				local sectionUIStroke = Instance.new("UIStroke")
				sectionUIStroke.Name = "SectionUIStroke"
				sectionUIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				sectionUIStroke.Color = Color3.fromRGB(255, 255, 255)
				sectionUIStroke.Transparency = 0.95
				sectionUIStroke.Parent = section

				local sectionUIListLayout = Instance.new("UIListLayout")
				sectionUIListLayout.Name = "SectionUIListLayout"
				sectionUIListLayout.Padding = UDim.new(0, 10)
				sectionUIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
				sectionUIListLayout.Parent = section

				local sectionUIPadding = Instance.new("UIPadding")
				sectionUIPadding.Name = "SectionUIPadding"
				sectionUIPadding.PaddingBottom = UDim.new(0, 20)
				sectionUIPadding.PaddingLeft = UDim.new(0, 20)
				sectionUIPadding.PaddingRight = UDim.new(0, 18)
				sectionUIPadding.PaddingTop = UDim.new(0, 22)
				sectionUIPadding.Parent = section

				function SectionFunctions:Button(Settings, Flag)
					local ButtonFunctions = {Settings = Settings}
					local button = Instance.new("Frame")
					button.Name = "Button"
					button.AutomaticSize = Enum.AutomaticSize.Y
					button.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
					button.BackgroundTransparency = 1
					button.BorderColor3 = Color3.fromRGB(0, 0, 0)
					button.BorderSizePixel = 0
					button.Size = UDim2.new(1, 0, 0, 38)
					button.Parent = section

					local buttonInteract = Instance.new("TextButton")
					buttonInteract.Name = "ButtonInteract"
					buttonInteract.FontFace = Font.new(assets.interFont)
					buttonInteract.RichText = true
					buttonInteract.TextColor3 = Color3.fromRGB(255, 255, 255)
					buttonInteract.TextSize = 13
					buttonInteract.TextTransparency = 0.5
					buttonInteract.TextTruncate = Enum.TextTruncate.AtEnd
					buttonInteract.TextXAlignment = Enum.TextXAlignment.Left
					buttonInteract.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					buttonInteract.BackgroundTransparency = 1
					buttonInteract.BorderColor3 = Color3.fromRGB(0, 0, 0)
					buttonInteract.BorderSizePixel = 0
					buttonInteract.Size = UDim2.fromScale(1, 1)
					buttonInteract.Parent = button
					buttonInteract.Text = ButtonFunctions.Settings.Name

					local buttonImage = Instance.new("ImageLabel")
					buttonImage.Name = "ButtonImage"
					buttonImage.Image = assets.buttonImage
					buttonImage.ImageTransparency = 0.5
					buttonImage.AnchorPoint = Vector2.new(1, 0.5)
					buttonImage.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					buttonImage.BackgroundTransparency = 1
					buttonImage.BorderColor3 = Color3.fromRGB(0, 0, 0)
					buttonImage.BorderSizePixel = 0
					buttonImage.Position = UDim2.fromScale(1, 0.5)
					buttonImage.Size = UDim2.fromOffset(15, 15)
					buttonImage.Parent = button

					local TweenSettings = {
						DefaultTransparency = 0.5,
						HoverTransparency = 0.3,

						EasingStyle = Enum.EasingStyle.Sine
					}

					local function ChangeState(State)
						if State == "Idle" then
							Tween(buttonInteract, TweenInfo.new(0.2, TweenSettings.EasingStyle), {
								TextTransparency = TweenSettings.DefaultTransparency
							}):Play()
							Tween(buttonImage, TweenInfo.new(0.2, TweenSettings.EasingStyle), {
								ImageTransparency = TweenSettings.DefaultTransparency
							}):Play()
						elseif State == "Hover" then
							Tween(buttonInteract, TweenInfo.new(0.2, TweenSettings.EasingStyle), {
								TextTransparency = TweenSettings.HoverTransparency
							}):Play()
							Tween(buttonImage, TweenInfo.new(0.2, TweenSettings.EasingStyle), {
								ImageTransparency = TweenSettings.HoverTransparency
							}):Play()
						end
					end

					local function Callback()
						if ButtonFunctions.Settings.Callback then
							ButtonFunctions.Settings.Callback()
						end
					end

					buttonInteract.MouseEnter:Connect(function()
						ChangeState("Hover")
					end)
					buttonInteract.MouseLeave:Connect(function()
						ChangeState("Idle")
					end)

					buttonInteract.MouseButton1Click:Connect(Callback)
					function ButtonFunctions:UpdateName(Name)
						buttonInteract.Text = Name
					end
					function ButtonFunctions:SetVisibility(State)
						button.Visible = State
					end

					if Flag then
						MacLib.Options[Flag] = ButtonFunctions
					end
					return ButtonFunctions
				end

				function SectionFunctions:Toggle(Settings, Flag)
					local ToggleFunctions = { Settings = Settings, IgnoreConfig = false, Class = "Toggle" }
					local toggle = Instance.new("Frame")
					toggle.Name = "Toggle"
					toggle.AutomaticSize = Enum.AutomaticSize.Y
					toggle.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
					toggle.BackgroundTransparency = 1
					toggle.BorderColor3 = Color3.fromRGB(0, 0, 0)
					toggle.BorderSizePixel = 0
					toggle.Size = UDim2.new(1, 0, 0, 38)
					toggle.Parent = section

					local toggleName = Instance.new("TextLabel")
					toggleName.Name = "ToggleName"
					toggleName.FontFace = Font.new(assets.interFont)
					toggleName.Text = ToggleFunctions.Settings.Name
					toggleName.RichText = true
					toggleName.TextColor3 = Color3.fromRGB(255, 255, 255)
					toggleName.TextSize = 13
					toggleName.TextTransparency = 0.5
					toggleName.TextTruncate = Enum.TextTruncate.AtEnd
					toggleName.TextXAlignment = Enum.TextXAlignment.Left
					toggleName.TextYAlignment = Enum.TextYAlignment.Top
					toggleName.AnchorPoint = Vector2.new(0, 0.5)
					toggleName.AutomaticSize = Enum.AutomaticSize.Y
					toggleName.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					toggleName.BackgroundTransparency = 1
					toggleName.BorderColor3 = Color3.fromRGB(0, 0, 0)
					toggleName.BorderSizePixel = 0
					toggleName.Position = UDim2.fromScale(0, 0.5)
					toggleName.Size = UDim2.new(1, -50, 0, 0)
					toggleName.Parent = toggle

					local toggle1 = Instance.new("ImageButton")
					toggle1.Name = "Toggle"
					toggle1.Image = assets.toggleBackground
					toggle1.ImageColor3 = Color3.fromRGB(87, 86, 86)
					toggle1.AutoButtonColor = false
					toggle1.AnchorPoint = Vector2.new(1, 0.5)
					toggle1.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					toggle1.BackgroundTransparency = 1
					toggle1.BorderColor3 = Color3.fromRGB(0, 0, 0)
					toggle1.BorderSizePixel = 0
					toggle1.Position = UDim2.fromScale(1, 0.5)
					toggle1.Size = UDim2.fromOffset(41, 21)
					toggle1.ImageTransparency = 0.5

					local toggleUIPadding = Instance.new("UIPadding")
					toggleUIPadding.Name = "ToggleUIPadding"
					toggleUIPadding.PaddingBottom = UDim.new(0, 1)
					toggleUIPadding.PaddingLeft = UDim.new(0, -2)
					toggleUIPadding.PaddingRight = UDim.new(0, 3)
					toggleUIPadding.PaddingTop = UDim.new(0, 1)
					toggleUIPadding.Parent = toggle1

					local togglerHead = Instance.new("ImageLabel")
					togglerHead.Name = "TogglerHead"
					togglerHead.Image = assets.togglerHead
					togglerHead.ImageColor3 = Color3.fromRGB(255, 255, 255)
					togglerHead.AnchorPoint = Vector2.new(1, 0.5)
					togglerHead.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					togglerHead.BackgroundTransparency = 1
					togglerHead.BorderColor3 = Color3.fromRGB(0, 0, 0)
					togglerHead.BorderSizePixel = 0
					togglerHead.Position = UDim2.fromScale(0.5, 0.5)
					togglerHead.Size = UDim2.fromOffset(15, 15)
					togglerHead.ZIndex = 2
					togglerHead.Parent = toggle1
					togglerHead.ImageTransparency = 0.8

					toggle1.Parent = toggle

					local toggle1Transparency = {Enabled = 0, Disabled = 0.5}
					local togglerHeadTransparency = {Enabled = 0, Disabled = 0.85}

					local TweenSettings = {
						Info = TweenInfo.new(0.15, Enum.EasingStyle.Quad),

						EnabledPosition = UDim2.new(1, 0, 0.5, 0),
						DisabledPosition = UDim2.new(0.5, 0, 0.5, 0),
					}

					local togglebool = ToggleFunctions.Settings.Default

					local function NewState(State, callback)
						local transparencyValues = State and {toggle1Transparency.Enabled, togglerHeadTransparency.Enabled}
							or {toggle1Transparency.Disabled, togglerHeadTransparency.Disabled}
						local position = State and TweenSettings.EnabledPosition or TweenSettings.DisabledPosition

						Tween(toggle1, TweenSettings.Info, {
							ImageTransparency = transparencyValues[1]
						}):Play()

						Tween(togglerHead, TweenSettings.Info, {
							ImageTransparency = transparencyValues[2]
						}):Play()

						Tween(togglerHead, TweenSettings.Info, {
							Position = position
						}):Play()

						ToggleFunctions.State = State
						if callback then
							callback(togglebool)
						end
					end

					NewState(togglebool)

					local function Toggle()
						togglebool = not togglebool
						NewState(togglebool, ToggleFunctions.Settings.Callback)
					end

					toggle1.MouseButton1Click:Connect(Toggle)

					function ToggleFunctions:Toggle()
						Toggle()
					end
					function ToggleFunctions:UpdateState(State)
						togglebool = State
						NewState(togglebool, ToggleFunctions.Settings.Callback)
					end
					function ToggleFunctions:GetState()
						return togglebool
					end
					function ToggleFunctions:UpdateName(Name)
						toggleName.Text = Name
					end
					function ToggleFunctions:SetVisibility(State)
						toggle.Visible = State
					end

					if Flag then
						MacLib.Options[Flag] = ToggleFunctions
					end
					return ToggleFunctions
				end

				function SectionFunctions:Slider(Settings, Flag)
					local SliderFunctions = { Settings = Settings, IgnoreConfig = false, Class = "Slider" }
					local slider = Instance.new("Frame")
					slider.Name = "Slider"
					slider.AutomaticSize = Enum.AutomaticSize.Y
					slider.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
					slider.BackgroundTransparency = 1
					slider.BorderColor3 = Color3.fromRGB(0, 0, 0)
					slider.BorderSizePixel = 0
					slider.Size = UDim2.new(1, 0, 0, 38)
					slider.Parent = section

					local sliderName = Instance.new("TextLabel")
					sliderName.Name = "SliderName"
					sliderName.FontFace = Font.new(assets.interFont)
					sliderName.Text = SliderFunctions.Settings.Name
					sliderName.RichText = true
					sliderName.TextColor3 = Color3.fromRGB(255, 255, 255)
					sliderName.TextSize = 13
					sliderName.TextTransparency = 0.5
					sliderName.TextTruncate = Enum.TextTruncate.AtEnd
					sliderName.TextXAlignment = Enum.TextXAlignment.Left
					sliderName.TextYAlignment = Enum.TextYAlignment.Top
					sliderName.AnchorPoint = Vector2.new(0, 0.5)
					sliderName.AutomaticSize = Enum.AutomaticSize.XY
					sliderName.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					sliderName.BackgroundTransparency = 1
					sliderName.BorderColor3 = Color3.fromRGB(0, 0, 0)
					sliderName.BorderSizePixel = 0
					sliderName.Position = UDim2.fromScale(1.3e-07, 0.5)
					sliderName.Parent = slider

					local sliderElements = Instance.new("Frame")
					sliderElements.Name = "SliderElements"
					sliderElements.AnchorPoint = Vector2.new(1, 0)
					sliderElements.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					sliderElements.BackgroundTransparency = 1
					sliderElements.BorderColor3 = Color3.fromRGB(0, 0, 0)
					sliderElements.BorderSizePixel = 0
					sliderElements.Position = UDim2.fromScale(1, 0)
					sliderElements.Size = UDim2.fromScale(1, 1)

					local sliderValue = Instance.new(Settings.DisplayOnly and "TextLabel" or "TextBox")
					sliderValue.Name = "SliderValue"
					sliderValue.FontFace = Font.new(assets.interFont)
					sliderValue.TextColor3 = Color3.fromRGB(255, 255, 255)
					sliderValue.TextSize = 12
					sliderValue.TextTransparency = 0.1
					--sliderValue.TextTruncate = Enum.TextTruncate.AtEnd
					sliderValue.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					sliderValue.BackgroundTransparency = 0.95
					sliderValue.BorderColor3 = Color3.fromRGB(0, 0, 0)
					sliderValue.BorderSizePixel = 0
					sliderValue.LayoutOrder = 1
					sliderValue.Position = UDim2.fromScale(-0.0789, 0.171)
					sliderValue.Size = UDim2.fromOffset(41, 21)
					sliderValue.ClipsDescendants = true

					local sliderValueUICorner = Instance.new("UICorner")
					sliderValueUICorner.Name = "SliderValueUICorner"
					sliderValueUICorner.CornerRadius = UDim.new(0, 4)
					sliderValueUICorner.Parent = sliderValue

					local sliderValueUIStroke = Instance.new("UIStroke")
					sliderValueUIStroke.Name = "SliderValueUIStroke"
					sliderValueUIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					sliderValueUIStroke.Color = Color3.fromRGB(255, 255, 255)
					sliderValueUIStroke.Transparency = 0.9
					sliderValueUIStroke.Parent = sliderValue

					local sliderValueUIPadding = Instance.new("UIPadding")
					sliderValueUIPadding.Name = "SliderValueUIPadding"
					sliderValueUIPadding.PaddingLeft = UDim.new(0, 2)
					sliderValueUIPadding.PaddingRight = UDim.new(0, 2)
					sliderValueUIPadding.Parent = sliderValue

					sliderValue.Parent = sliderElements

					local sliderElementsUIListLayout = Instance.new("UIListLayout")
					sliderElementsUIListLayout.Name = "SliderElementsUIListLayout"
					sliderElementsUIListLayout.Padding = UDim.new(0, 20)
					sliderElementsUIListLayout.FillDirection = Enum.FillDirection.Horizontal
					sliderElementsUIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
					sliderElementsUIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
					sliderElementsUIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
					sliderElementsUIListLayout.Parent = sliderElements

					local sliderBar = Instance.new("ImageLabel")
					sliderBar.Name = "SliderBar"
					sliderBar.Image = assets.sliderbar
					sliderBar.ImageColor3 = Color3.fromRGB(87, 86, 86)
					sliderBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					sliderBar.BackgroundTransparency = 1
					sliderBar.BorderColor3 = Color3.fromRGB(0, 0, 0)
					sliderBar.BorderSizePixel = 0
					sliderBar.Position = UDim2.fromScale(0.219, 0.457)
					sliderBar.Size = UDim2.fromOffset(178, 5)

					local sliderHead = Instance.new("ImageButton")
					sliderHead.Name = "SliderHead"
					sliderHead.Image = assets.sliderhead
					sliderHead.AnchorPoint = Vector2.new(0.5, 0.5)
					sliderHead.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					sliderHead.BackgroundTransparency = 1
					sliderHead.BorderColor3 = Color3.fromRGB(0, 0, 0)
					sliderHead.BorderSizePixel = 0
					sliderHead.Position = UDim2.fromScale(1, 0.5)
					sliderHead.Size = UDim2.fromOffset(16, 16)
					sliderHead.Parent = sliderBar

					sliderBar.Parent = sliderElements

					local sliderElementsUIPadding = Instance.new("UIPadding")
					sliderElementsUIPadding.Name = "SliderElementsUIPadding"
					sliderElementsUIPadding.PaddingTop = UDim.new(0, 3)
					sliderElementsUIPadding.Parent = sliderElements

					sliderElements.Parent = slider

					local dragging = false

					local DisplayMethods = {
						Hundredths = function(sliderValue) -- Deprecated use Settings.Precision
							return string.format("%.2f", sliderValue)
						end,
						Tenths = function(sliderValue) -- Deprecated use Settings.Precision
							return string.format("%.1f", sliderValue)
						end,
						Round = function(sliderValue, precision)
							if precision then
								return string.format("%." .. precision .. "f", sliderValue)
							else
								return tostring(math.round(sliderValue))
							end
						end,
						Degrees = function(sliderValue, precision)
							local formattedValue = precision and string.format("%." .. precision .. "f", sliderValue) or tostring(sliderValue)
							return formattedValue .. "°"
						end,
						Percent = function(sliderValue, precision)
							local percentage = (sliderValue - SliderFunctions.Settings.Minimum) / (SliderFunctions.Settings.Maximum - SliderFunctions.Settings.Minimum) * 100
							return precision and string.format("%." .. precision .. "f", percentage) .. "%" or tostring(math.round(percentage)) .. "%"
						end,
						Value = function(sliderValue, precision)
							return precision and string.format("%." .. precision .. "f", sliderValue) or tostring(sliderValue)
						end
					}

					local ValueDisplayMethod = DisplayMethods[SliderFunctions.Settings.DisplayMethod] or DisplayMethods.Value
					local finalValue

					local function SetValue(val, ignorecallback)
						local posXScale

						if typeof(val) == "Instance" then
							local input = val
							posXScale = math.clamp((input.Position.X - sliderBar.AbsolutePosition.X) / sliderBar.AbsoluteSize.X, 0, 1)
						else
							local value = val
							posXScale = (value - SliderFunctions.Settings.Minimum) / (SliderFunctions.Settings.Maximum - Settings.Minimum)
						end

						finalValue = posXScale * (SliderFunctions.Settings.Maximum - SliderFunctions.Settings.Minimum) + Settings.Minimum
						local step = tonumber(SliderFunctions.Settings.Step)
						if step and step > 0 then
							finalValue = SliderFunctions.Settings.Minimum + math.floor(((finalValue - SliderFunctions.Settings.Minimum) / step) + 0.5) * step
							finalValue = math.clamp(finalValue, SliderFunctions.Settings.Minimum, SliderFunctions.Settings.Maximum)
							posXScale = (finalValue - SliderFunctions.Settings.Minimum) / (SliderFunctions.Settings.Maximum - SliderFunctions.Settings.Minimum)
						end
						local pos = UDim2.new(posXScale, 0, 0.5, 0)
						sliderHead.Position = pos

						sliderValue.Text = (Settings.Prefix or "") .. ValueDisplayMethod(finalValue, SliderFunctions.Settings.Precision) .. (Settings.Suffix or "")

						if not ignorecallback then
							task.spawn(function()
								if SliderFunctions.Settings.Callback then
									SliderFunctions.Settings.Callback(finalValue)
								end
							end)
						end

						SliderFunctions.Value = finalValue
					end

					SetValue(SliderFunctions.Settings.Default, true)

					sliderHead.InputBegan:Connect(function(input)
						if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
							dragging = true
							SetValue(input)
						end
					end)

					sliderHead.InputEnded:Connect(function(input)
						if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
							dragging = false
							if SliderFunctions.Settings.onInputComplete then
								SliderFunctions.Settings.onInputComplete(finalValue)
							end
						end
					end)

if not SliderFunctions.Settings.DisplayOnly then
					sliderValue.FocusLost:Connect(function(enterPressed)
						local inputText = sliderValue.Text
						local value, isPercent = inputText:match("^(%-?%d+%.?%d*)(%%?)$")

						if value then
							value = tonumber(value)
							isPercent = isPercent == "%"

							if isPercent then
								value = SliderFunctions.Settings.Minimum + (value / 100) * (SliderFunctions.Settings.Maximum - SliderFunctions.Settings.Minimum)
							end

							local newValue = math.clamp(value, SliderFunctions.Settings.Minimum, SliderFunctions.Settings.Maximum)
							SetValue(newValue)
						else
							sliderValue.Text = ValueDisplayMethod(sliderValue)
						end

						if SliderFunctions.Settings.onInputComplete then
							SliderFunctions.Settings.onInputComplete(finalValue)
						end
					end)
					end

					UserInputService.InputChanged:Connect(function(input)
						if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
							SetValue(input)
						end
					end)

					local function updateSliderBarSize()
						local padding = sliderElementsUIListLayout.Padding.Offset
						local sliderValueWidth = sliderValue.AbsoluteSize.X
						local sliderNameWidth = sliderName.AbsoluteSize.X
						local totalWidth = sliderElements.AbsoluteSize.X

						local newBarWidth = (totalWidth - (padding + sliderValueWidth + sliderNameWidth - 10)) / baseUIScale.Scale
						if SliderFunctions.Settings.Extended then newBarWidth = newBarWidth + 24 end
						newBarWidth = math.max(70, math.min(132, newBarWidth))
						sliderBar.Size = UDim2.new(sliderBar.Size.X.Scale, newBarWidth, sliderBar.Size.Y.Scale, sliderBar.Size.Y.Offset)
					end

					updateSliderBarSize()

					sliderName:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateSliderBarSize)
					section:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateSliderBarSize)

					function SliderFunctions:UpdateName(Name)
						sliderName = Name
					end
					function SliderFunctions:SetVisibility(State)
						slider.Visible = State
					end
					function SliderFunctions:UpdateValue(Value)
						SetValue(tonumber(Value), true)
					end
					function SliderFunctions:GetValue()
						return finalValue
					end

					if Flag then
						MacLib.Options[Flag] = SliderFunctions
					end
					return SliderFunctions
				end

				function SectionFunctions:Input(Settings, Flag)
					local InputFunctions = { Settings = Settings, IgnoreConfig = false, Class = "Input" }
					local input = Instance.new("Frame")
					input.Name = "Input"
					input.AutomaticSize = Enum.AutomaticSize.Y
					input.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
					input.BackgroundTransparency = 1
					input.BorderColor3 = Color3.fromRGB(0, 0, 0)
					input.BorderSizePixel = 0
					input.Size = UDim2.new(1, 0, 0, 38)
					input.Parent = section

					local inputName = Instance.new("TextLabel")
					inputName.Name = "InputName"
					inputName.FontFace = Font.new(assets.interFont)
					inputName.Text = InputFunctions.Settings.Name
					inputName.RichText = true
					inputName.TextColor3 = Color3.fromRGB(255, 255, 255)
					inputName.TextSize = 13
					inputName.TextTransparency = 0.5
					inputName.TextTruncate = Enum.TextTruncate.AtEnd
					inputName.TextXAlignment = Enum.TextXAlignment.Left
					inputName.TextYAlignment = Enum.TextYAlignment.Top
					inputName.AnchorPoint = Vector2.new(0, 0.5)
					inputName.AutomaticSize = Enum.AutomaticSize.XY
					inputName.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					inputName.BackgroundTransparency = 1
					inputName.BorderColor3 = Color3.fromRGB(0, 0, 0)
					inputName.BorderSizePixel = 0
					inputName.Position = UDim2.fromScale(0, 0.5)
					inputName.Parent = input

					local inputBox = Instance.new("TextBox")
					inputBox.Name = "InputBox"
					inputBox.FontFace = Font.new(assets.interFont)
					inputBox.Text = "Hello world!"
					inputBox.TextColor3 = Color3.fromRGB(255, 255, 255)
					inputBox.TextSize = 12
					inputBox.TextTransparency = 0.1
					inputBox.AnchorPoint = Vector2.new(1, 0.5)
					inputBox.AutomaticSize = Enum.AutomaticSize.X
					inputBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					inputBox.BackgroundTransparency = 0.95
					inputBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
					inputBox.BorderSizePixel = 0
					inputBox.ClipsDescendants = true
					inputBox.LayoutOrder = 1
					inputBox.Position = UDim2.fromScale(1, 0.5)
					inputBox.Size = UDim2.fromOffset(21, 21)
					inputBox.TextXAlignment = Enum.TextXAlignment.Right

					local inputBoxUICorner = Instance.new("UICorner")
					inputBoxUICorner.Name = "InputBoxUICorner"
					inputBoxUICorner.CornerRadius = UDim.new(0, 4)
					inputBoxUICorner.Parent = inputBox

					local inputBoxUIStroke = Instance.new("UIStroke")
					inputBoxUIStroke.Name = "InputBoxUIStroke"
					inputBoxUIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					inputBoxUIStroke.Color = Color3.fromRGB(255, 255, 255)
					inputBoxUIStroke.Transparency = 0.9
					inputBoxUIStroke.Parent = inputBox

					local inputBoxUIPadding = Instance.new("UIPadding")
					inputBoxUIPadding.Name = "InputBoxUIPadding"
					inputBoxUIPadding.PaddingLeft = UDim.new(0, 5)
					inputBoxUIPadding.PaddingRight = UDim.new(0, 5)
					inputBoxUIPadding.Parent = inputBox

					local inputBoxUISizeConstraint = Instance.new("UISizeConstraint")
					inputBoxUISizeConstraint.Name = "InputBoxUISizeConstraint"
					inputBoxUISizeConstraint.Parent = inputBox

					inputBox.Parent = input

					local Input = input
					local InputBox = inputBox
					local InputName = inputName
					local Constraint = inputBoxUISizeConstraint

					local function applyCharacterLimit(value)
						if InputFunctions.Settings.CharacterLimit then
							return value:sub(1, InputFunctions.Settings.CharacterLimit)
						end
						return value
					end

					local CharacterSubs = {
						All = function(value)
							return applyCharacterLimit(value)
						end,
						Numeric = function(value)
							local result = value:match("^%-?%d*$") and value or value:gsub("[^%d-]", ""):gsub("(%-)", function(match, pos)
								return pos == 1 and match or ""
							end)
							return applyCharacterLimit(result)
						end,
						Alphabetic = function(value)
							return applyCharacterLimit(value:gsub("[^a-zA-Z ]", ""))
						end,
						AlphaNumeric = function(value)
							return applyCharacterLimit(value:gsub("[^a-zA-Z0-9]", ""))
						end,
					}

					local AcceptedCharacters

					if type(InputFunctions.Settings.AcceptedCharacters) == "function" then
						AcceptedCharacters = InputFunctions.Settings.AcceptedCharacters
					else
						AcceptedCharacters = CharacterSubs[InputFunctions.Settings.AcceptedCharacters] or CharacterSubs.All
					end

					InputBox.AutomaticSize = Enum.AutomaticSize.X

					local function checkSize()
						local nameWidth = InputName.AbsoluteSize.X
						local totalWidth = Input.AbsoluteSize.X

						local maxWidth = (totalWidth - nameWidth - 20) / baseUIScale.Scale
						Constraint.MaxSize = Vector2.new(maxWidth, 9e9)
					end

					checkSize()
					InputName:GetPropertyChangedSignal("AbsoluteSize"):Connect(checkSize)

					InputBox.FocusLost:Connect(function()
						local inputText = InputBox.Text
						local filteredText = AcceptedCharacters(inputText)
						InputBox.Text = filteredText
						task.spawn(function()
							if InputFunctions.Settings.Callback then
								InputFunctions.Settings.Callback(filteredText)
							end
						end)
					end)
					InputBox.Text = InputFunctions.Settings.Default or ""
					InputBox.PlaceholderText = InputFunctions.Settings.Placeholder or ""

					InputBox:GetPropertyChangedSignal("Text"):Connect(function()
						InputBox.Text = AcceptedCharacters(InputBox.Text)
						if InputFunctions.Settings.onChanged then
							InputFunctions.Settings.onChanged(InputBox.Text)
						end
						InputFunctions.Text = InputBox.Text
					end)

					function InputFunctions:UpdateName(Name)
						inputName.Text = Name
					end
					function InputFunctions:SetVisibility(State)
						input.Visible = State
					end
					function InputFunctions:GetInput()
						return InputBox.Text
					end
					function InputFunctions:UpdatePlaceholder(Placeholder)
						inputBox.PlaceholderText = Placeholder
					end
					function InputFunctions:UpdateText(Text)
						local filteredText = AcceptedCharacters(Text)
						InputBox.Text = filteredText
						InputFunctions.Text = filteredText
						task.spawn(function()
							if InputFunctions.Settings.Callback then
								InputFunctions.Settings.Callback(filteredText)
							end
						end)
					end

					if Flag then
						MacLib.Options[Flag] = InputFunctions
					end
					return InputFunctions
				end

				function SectionFunctions:Keybind(Settings, Flag)
					local KeybindFunctions = { Settings = Settings, IgnoreConfig = false, Class = "Keybind" }
					local keybind = Instance.new("Frame")
					keybind.Name = "Keybind"
					keybind.AutomaticSize = Enum.AutomaticSize.Y
					keybind.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
					keybind.BackgroundTransparency = 1
					keybind.BorderColor3 = Color3.fromRGB(0, 0, 0)
					keybind.BorderSizePixel = 0
					keybind.Size = UDim2.new(1, 0, 0, 38)
					keybind.Parent = section

					local keybindName = Instance.new("TextLabel")
					keybindName.Name = "KeybindName"
					keybindName.FontFace = Font.new(assets.interFont)
					keybindName.Text = KeybindFunctions.Settings.Name
					keybindName.RichText = true
					keybindName.TextColor3 = Color3.fromRGB(255, 255, 255)
					keybindName.TextSize = 13
					keybindName.TextTransparency = 0.5
					keybindName.TextTruncate = Enum.TextTruncate.AtEnd
					keybindName.TextXAlignment = Enum.TextXAlignment.Left
					keybindName.TextYAlignment = Enum.TextYAlignment.Top
					keybindName.AnchorPoint = Vector2.new(0, 0.5)
					keybindName.AutomaticSize = Enum.AutomaticSize.XY
					keybindName.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					keybindName.BackgroundTransparency = 1
					keybindName.BorderColor3 = Color3.fromRGB(0, 0, 0)
					keybindName.BorderSizePixel = 0
					keybindName.Position = UDim2.fromScale(0, 0.5)
					keybindName.Parent = keybind

					local binderBox = Instance.new("TextBox")
					binderBox.Name = "BinderBox"
					binderBox.CursorPosition = -1
					binderBox.FontFace = Font.new(assets.interFont)
					binderBox.PlaceholderText = "..."
					binderBox.Text = ""
					binderBox.TextColor3 = Color3.fromRGB(255, 255, 255)
					binderBox.TextSize = 12
					binderBox.TextTransparency = 0.1
					binderBox.AnchorPoint = Vector2.new(1, 0.5)
					binderBox.AutomaticSize = Enum.AutomaticSize.X
					binderBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					binderBox.BackgroundTransparency = 0.95
					binderBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
					binderBox.BorderSizePixel = 0
					binderBox.ClipsDescendants = true
					binderBox.LayoutOrder = 1
					binderBox.Position = UDim2.fromScale(1, 0.5)
					binderBox.Size = UDim2.fromOffset(21, 21)

					local binderBoxUICorner = Instance.new("UICorner")
					binderBoxUICorner.Name = "BinderBoxUICorner"
					binderBoxUICorner.CornerRadius = UDim.new(0, 4)
					binderBoxUICorner.Parent = binderBox

					local binderBoxUIStroke = Instance.new("UIStroke")
					binderBoxUIStroke.Name = "BinderBoxUIStroke"
					binderBoxUIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					binderBoxUIStroke.Color = Color3.fromRGB(255, 255, 255)
					binderBoxUIStroke.Transparency = 0.9
					binderBoxUIStroke.Parent = binderBox

					local binderBoxUIPadding = Instance.new("UIPadding")
					binderBoxUIPadding.Name = "BinderBoxUIPadding"
					binderBoxUIPadding.PaddingLeft = UDim.new(0, 5)
					binderBoxUIPadding.PaddingRight = UDim.new(0, 5)
					binderBoxUIPadding.Parent = binderBox

					local binderBoxUISizeConstraint = Instance.new("UISizeConstraint")
					binderBoxUISizeConstraint.Name = "BinderBoxUISizeConstraint"
					binderBoxUISizeConstraint.Parent = binderBox

					binderBox.Parent = keybind

					local focused
					local isBinding = false
					local reset = false
					local binded = KeybindFunctions.Settings.Default

					local function resetFocusState()
						focused = false
						isBinding = false
						binderBox:ReleaseFocus()
					end

					if binded then
						binderBox.Text = binded.Name
					end

					binderBox.Focused:Connect(function()
						focused = true
					end)

					binderBox.FocusLost:Connect(function()
						focused = false
					end)

					UserInputService.InputBegan:Connect(function(inp)
						if focused and not isBinding then
							isBinding = true

							local Event
							Event = UserInputService.InputBegan:Connect(function(input)
								if KeybindFunctions.Settings.Blacklist and (table.find(KeybindFunctions.KeybindFunctions.Settings.Blacklist, input.KeyCode) or table.find(KeybindFunctions.Settings.Blacklist, input.UserInputType)) then
									binderBox:ReleaseFocus()
									resetFocusState()
									Event:Disconnect()
									return
								end

								if input.UserInputType == Enum.UserInputType.Keyboard then
									binded = input.KeyCode
									binderBox.Text = input.KeyCode.Name
								elseif input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.MouseButton2 then
									binded = input.UserInputType
									binderBox.Text = input.UserInputType.Name
								end

								if KeybindFunctions.Settings.onBinded then
									KeybindFunctions.Settings.onBinded(binded)
								end
								reset = true
								resetFocusState()
								Event:Disconnect()
							end)
						else
							if not reset and (inp.KeyCode == binded or inp.UserInputType == binded) then
								if KeybindFunctions.Settings.Callback then
									KeybindFunctions.Settings.Callback(binded)
								end
								if KeybindFunctions.Settings.onBindHeld then
									KeybindFunctions.Settings.onBindHeld(true, binded)
								end
							else
								reset = false
							end
						end
					end)

					UserInputService.InputEnded:Connect(function(inp)
						if not focused and not isBinding then
							if inp.KeyCode == binded or inp.UserInputType == binded then
								if Settings.onBindHeld then
									Settings.onBindHeld(false, binded)
								end
							end
						end
					end)

					function KeybindFunctions:Bind(Key)
						binded = Key
						binderBox.Text = Key.Name
					end

					function KeybindFunctions:Unbind()
						binded = nil
						binderBox.Text = ""
					end

					function KeybindFunctions:GetBind()
						return binded
					end

					function KeybindFunctions:UpdateName(Name)
						keybindName = Name
					end

					function KeybindFunctions:SetVisibility(State)
						keybind.Visible = State
					end

					if Flag then
						MacLib.Options[Flag] = KeybindFunctions
					end

					return KeybindFunctions
				end

				function SectionFunctions:Dropdown(Settings, Flag)
					local DropdownFunctions = { Settings = Settings, IgnoreConfig = false, Class = "Dropdown" }
					local Selected = {}
					local OptionObjs = {}

					local dropdown = Instance.new("Frame")
					dropdown.Name = "Dropdown"
					dropdown.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					dropdown.BackgroundTransparency = 0.985
					dropdown.BorderColor3 = Color3.fromRGB(0, 0, 0)
					dropdown.BorderSizePixel = 0
					dropdown.Size = UDim2.new(1, 0, 0, 38)
					dropdown.Parent = section
					dropdown.ClipsDescendants = true

					local dropdownUIPadding = Instance.new("UIPadding")
					dropdownUIPadding.Name = "DropdownUIPadding"
					dropdownUIPadding.PaddingLeft = UDim.new(0, 15)
					dropdownUIPadding.PaddingRight = UDim.new(0, 15)
					dropdownUIPadding.Parent = dropdown

					local interact = Instance.new("TextButton")
					interact.Name = "Interact"
					interact.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
					interact.Text = ""
					interact.TextColor3 = Color3.fromRGB(0, 0, 0)
					interact.TextSize = 14
					interact.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					interact.BackgroundTransparency = 1
					interact.BorderColor3 = Color3.fromRGB(0, 0, 0)
					interact.BorderSizePixel = 0
					interact.Size = UDim2.new(1, 0, 0, 38)
					interact.Parent = dropdown

					local dropdownName = Instance.new("TextLabel")
					dropdownName.Name = "DropdownName"
					dropdownName.FontFace = Font.new(assets.interFont)
					dropdownName.Text = Settings.Default and (DropdownFunctions.Settings.Name .. " • " .. table.concat(Selected, ", ")) or (DropdownFunctions.Settings.Name .. "...")
					dropdownName.RichText = true
					dropdownName.TextColor3 = Color3.fromRGB(255, 255, 255)
					dropdownName.TextSize = 13
					dropdownName.TextTransparency = 0.5
					dropdownName.TextTruncate = Enum.TextTruncate.SplitWord
					dropdownName.TextXAlignment = Enum.TextXAlignment.Left
					dropdownName.AutomaticSize = Enum.AutomaticSize.Y
					dropdownName.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					dropdownName.BackgroundTransparency = 1
					dropdownName.BorderColor3 = Color3.fromRGB(0, 0, 0)
					dropdownName.BorderSizePixel = 0
					dropdownName.Size = UDim2.new(1, -20, 0, 38)
					dropdownName.Parent = dropdown

					local dropdownUIStroke = Instance.new("UIStroke")
					dropdownUIStroke.Name = "DropdownUIStroke"
					dropdownUIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					dropdownUIStroke.Color = Color3.fromRGB(255, 255, 255)
					dropdownUIStroke.Transparency = 0.95
					dropdownUIStroke.Parent = dropdown

					local dropdownUICorner = Instance.new("UICorner")
					dropdownUICorner.Name = "DropdownUICorner"
					dropdownUICorner.CornerRadius = UDim.new(0, 6)
					dropdownUICorner.Parent = dropdown

					local dropdownImage = Instance.new("ImageLabel")
					dropdownImage.Name = "DropdownImage"
					dropdownImage.Image = assets.dropdown
					dropdownImage.ImageTransparency = 0.5
					dropdownImage.AnchorPoint = Vector2.new(1, 0)
					dropdownImage.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					dropdownImage.BackgroundTransparency = 1
					dropdownImage.BorderColor3 = Color3.fromRGB(0, 0, 0)
					dropdownImage.BorderSizePixel = 0
					dropdownImage.Position = UDim2.new(1, 0, 0, 12)
					dropdownImage.Size = UDim2.fromOffset(14, 14)
					dropdownImage.Parent = dropdown

					local dropdownFrame = Instance.new("Frame")
					dropdownFrame.Name = "DropdownFrame"
					dropdownFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					dropdownFrame.BackgroundTransparency = 1
					dropdownFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
					dropdownFrame.BorderSizePixel = 0
					dropdownFrame.ClipsDescendants = true
					dropdownFrame.Size = UDim2.fromScale(1, 1)
					dropdownFrame.Visible = false
					dropdownFrame.AutomaticSize = Enum.AutomaticSize.Y

					local dropdownFrameUIPadding = Instance.new("UIPadding")
					dropdownFrameUIPadding.Name = "DropdownFrameUIPadding"
					dropdownFrameUIPadding.PaddingTop = UDim.new(0, 38)
					dropdownFrameUIPadding.PaddingBottom = UDim.new(0, 10)
					dropdownFrameUIPadding.Parent = dropdownFrame

					local dropdownFrameUIListLayout = Instance.new("UIListLayout")
					dropdownFrameUIListLayout.Name = "DropdownFrameUIListLayout"
					dropdownFrameUIListLayout.Padding = UDim.new(0, 5)
					dropdownFrameUIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
					dropdownFrameUIListLayout.Parent = dropdownFrame

					local search = Instance.new("Frame")
					search.Name = "Search"
					search.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					search.BackgroundTransparency = 0.95
					search.BorderColor3 = Color3.fromRGB(0, 0, 0)
					search.BorderSizePixel = 0
					search.LayoutOrder = -1
					search.Size = UDim2.new(1, 0, 0, 30)
					search.Parent = dropdownFrame
					search.Visible = DropdownFunctions.Settings.Search

					local sectionUICorner = Instance.new("UICorner")
					sectionUICorner.Name = "SectionUICorner"
					sectionUICorner.Parent = search

					local searchIcon = Instance.new("ImageLabel")
					searchIcon.Name = "SearchIcon"
					searchIcon.Image = assets.searchIcon
					searchIcon.ImageColor3 = Color3.fromRGB(180, 180, 180)
					searchIcon.AnchorPoint = Vector2.new(0, 0.5)
					searchIcon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					searchIcon.BackgroundTransparency = 1
					searchIcon.BorderColor3 = Color3.fromRGB(0, 0, 0)
					searchIcon.BorderSizePixel = 0
					searchIcon.Position = UDim2.fromScale(0, 0.5)
					searchIcon.Size = UDim2.fromOffset(12, 12)
					searchIcon.Parent = search

					local uIPadding = Instance.new("UIPadding")
					uIPadding.Name = "UIPadding"
					uIPadding.PaddingLeft = UDim.new(0, 15)
					uIPadding.Parent = search

					local searchBox = Instance.new("TextBox")
					searchBox.Name = "SearchBox"
					searchBox.CursorPosition = -1
					searchBox.FontFace = Font.new(
						assets.interFont,
						Enum.FontWeight.Medium,
						Enum.FontStyle.Normal
					)
					searchBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
					searchBox.PlaceholderText = "Search..."
					searchBox.Text = ""
					searchBox.TextColor3 = Color3.fromRGB(200, 200, 200)
					searchBox.TextSize = 14
					searchBox.TextXAlignment = Enum.TextXAlignment.Left
					searchBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					searchBox.BackgroundTransparency = 1
					searchBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
					searchBox.BorderSizePixel = 0
					searchBox.Size = UDim2.fromScale(1, 1)

					local function CalculateDropdownSize()
						local totalHeight = 0
						local visibleChildrenCount = 0
						local padding = dropdownFrameUIPadding.PaddingTop.Offset + dropdownFrameUIPadding.PaddingBottom.Offset

						for _, v in pairs(dropdownFrame:GetChildren()) do
							if not v:IsA("UIComponent") and v.Visible then
								totalHeight += v.AbsoluteSize.Y
								visibleChildrenCount += 1
							end
						end

						local spacing = dropdownFrameUIListLayout.Padding.Offset * (visibleChildrenCount - 1)

						return totalHeight + spacing + padding
					end

					local function findOption()
						local searchTerm = searchBox.Text:lower()

						for _, v in pairs(OptionObjs) do
							local optionText = v.NameLabel.Text:lower()
							local isVisible = string.find(optionText, searchTerm) ~= nil

							if v.Button.Visible ~= isVisible then
								v.Button.Visible = isVisible
							end
						end

						dropdown.Size = UDim2.new(1, 0, 0, CalculateDropdownSize())
					end

					searchBox:GetPropertyChangedSignal("Text"):Connect(findOption)

					local uIPadding1 = Instance.new("UIPadding")
					uIPadding1.Name = "UIPadding"
					uIPadding1.PaddingLeft = UDim.new(0, 23)
					uIPadding1.Parent = searchBox

					searchBox.Parent = search

					local tweensettings = {
						duration = 0.2,
						easingStyle = Enum.EasingStyle.Quint,
						transparencyIn = 0.2,
						transparencyOut = 0.5,
						checkSizeIncrease = 12,
						checkSizeDecrease = -13,
						waitTime = 1
					}

					local function Toggle(optionName, State)
						local option = OptionObjs[optionName]

						if not option then return end

						local checkmark = option.Checkmark
						local optionNameLabel = option.NameLabel

						if State then
							if DropdownFunctions.Settings.Multi then
								if not table.find(Selected, optionName) then
									table.insert(Selected, optionName)
									DropdownFunctions.Value = Selected
								end
							else
								for name, opt in pairs(OptionObjs) do
									if name ~= optionName then
										Tween(opt.Checkmark, TweenInfo.new(tweensettings.duration, tweensettings.easingStyle), {
											Size = UDim2.new(opt.Checkmark.Size.X.Scale, tweensettings.checkSizeDecrease, opt.Checkmark.Size.Y.Scale, opt.Checkmark.Size.Y.Offset)
										}):Play()
										Tween(opt.NameLabel, TweenInfo.new(tweensettings.duration, tweensettings.easingStyle), {
											TextTransparency = tweensettings.transparencyOut
										}):Play()
										opt.Checkmark.TextTransparency = 1
									end
								end
								Selected = {optionName}
								DropdownFunctions.Value = Selected[1]
							end
							Tween(checkmark, TweenInfo.new(tweensettings.duration, tweensettings.easingStyle), {
								Size = UDim2.new(checkmark.Size.X.Scale, tweensettings.checkSizeIncrease, checkmark.Size.Y.Scale, checkmark.Size.Y.Offset)
							}):Play()
							Tween(optionNameLabel, TweenInfo.new(tweensettings.duration, tweensettings.easingStyle), {
								TextTransparency = tweensettings.transparencyIn
							}):Play()
							checkmark.TextTransparency = 0
						else
							if DropdownFunctions.Settings.Multi then
								local idx = table.find(Selected, optionName)
								if idx then
									table.remove(Selected, idx)
								end
							else
								Selected = {}
							end
							Tween(checkmark, TweenInfo.new(tweensettings.duration, tweensettings.easingStyle), {
								Size = UDim2.new(checkmark.Size.X.Scale, tweensettings.checkSizeDecrease, checkmark.Size.Y.Scale, checkmark.Size.Y.Offset)
							}):Play()
							Tween(optionNameLabel, TweenInfo.new(tweensettings.duration, tweensettings.easingStyle), {
								TextTransparency = tweensettings.transparencyOut
							}):Play()
							checkmark.TextTransparency = 1
						end

						if Settings.Required and #Selected == 0 and not State then
							return
						end

						if #Selected > 0 then
							dropdownName.Text = DropdownFunctions.Settings.Name .. " • " .. table.concat(Selected, ", ")
						else
							dropdownName.Text = DropdownFunctions.Settings.Name .. "..."
						end
					end

					local dropped = false
					local db = false

					local function ToggleDropdown()
						if db then return end
						db = true
						local defaultDropdownSize = 38
						local isDropdownOpen = not dropped
						local targetSize = isDropdownOpen and UDim2.new(1, 0, 0, CalculateDropdownSize()) or UDim2.new(1, 0, 0, defaultDropdownSize)

						local dropTween = Tween(dropdown, TweenInfo.new(0.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
							Size = targetSize
						})
						local iconTween = Tween(dropdownImage, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
							Rotation = isDropdownOpen and -90 or 0
						})

						dropTween:Play()
						iconTween:Play()

						if isDropdownOpen then
							dropdownFrame.Visible = true
							dropTween.Completed:Connect(function()
								db = false
							end)
						else
							dropTween.Completed:Connect(function()
								dropdownFrame.Visible = false
								db = false
							end)
						end

						dropped = isDropdownOpen
					end

					interact.MouseButton1Click:Connect(ToggleDropdown)

					local function addOption(i, v)
						local option = Instance.new("TextButton")
						option.Name = "Option"
						option.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
						option.Text = ""
						option.TextColor3 = Color3.fromRGB(0, 0, 0)
						option.TextSize = 14
						option.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						option.BackgroundTransparency = 1
						option.BorderColor3 = Color3.fromRGB(0, 0, 0)
						option.BorderSizePixel = 0
						option.Size = UDim2.new(1, 0, 0, 30)

						local optionUIPadding = Instance.new("UIPadding")
						optionUIPadding.Name = "OptionUIPadding"
						optionUIPadding.PaddingLeft = UDim.new(0, 15)
						optionUIPadding.Parent = option

						local optionName = Instance.new("TextLabel")
						optionName.Name = "OptionName"
						optionName.FontFace = Font.new(assets.interFont)
						optionName.Text = v
						optionName.RichText = true
						optionName.TextColor3 = Color3.fromRGB(255, 255, 255)
						optionName.TextSize = 13
						optionName.TextTransparency = 0.5
						optionName.TextTruncate = Enum.TextTruncate.AtEnd
						optionName.TextXAlignment = Enum.TextXAlignment.Left
						optionName.TextYAlignment = Enum.TextYAlignment.Top
						optionName.AnchorPoint = Vector2.new(0, 0.5)
						optionName.AutomaticSize = Enum.AutomaticSize.XY
						optionName.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						optionName.BackgroundTransparency = 1
						optionName.BorderColor3 = Color3.fromRGB(0, 0, 0)
						optionName.BorderSizePixel = 0
						optionName.Position = UDim2.fromScale(1.3e-07, 0.5)
						optionName.Parent = option

						local optionUIListLayout = Instance.new("UIListLayout")
						optionUIListLayout.Name = "OptionUIListLayout"
						optionUIListLayout.Padding = UDim.new(0, 10)
						optionUIListLayout.FillDirection = Enum.FillDirection.Horizontal
						optionUIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
						optionUIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
						optionUIListLayout.Parent = option

						local checkmark = Instance.new("TextLabel")
						checkmark.Name = "Checkmark"
						checkmark.FontFace = Font.new(assets.interFont)
						checkmark.Text = "✓"
						checkmark.TextColor3 = Color3.fromRGB(255, 255, 255)
						checkmark.TextSize = 13
						checkmark.TextTransparency = 1
						checkmark.TextXAlignment = Enum.TextXAlignment.Left
						checkmark.TextYAlignment = Enum.TextYAlignment.Top
						checkmark.AnchorPoint = Vector2.new(0, 0.5)
						checkmark.AutomaticSize = Enum.AutomaticSize.Y
						checkmark.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						checkmark.BackgroundTransparency = 1
						checkmark.BorderColor3 = Color3.fromRGB(0, 0, 0)
						checkmark.BorderSizePixel = 0
						checkmark.LayoutOrder = -1
						checkmark.Position = UDim2.fromScale(1.3e-07, 0.5)
						checkmark.Size = UDim2.fromOffset(-10, 0)
						checkmark.Parent = option

						option.Parent = dropdownFrame

						dropdownFrame.Parent = dropdown
						OptionObjs[v] = {
							Index = i,
							Button = option,
							NameLabel = optionName,
							Checkmark = checkmark
						}

						local tweensettings = {
							duration = 0.2,
							easingStyle = Enum.EasingStyle.Quint,
							transparencyIn = 0.2,
							transparencyOut = 0.5,
							checkSizeIncrease = 12,
							checkSizeDecrease = -optionUIListLayout.Padding.Offset,
							waitTime = 1
						}
						local tweens = {
							checkIn = Tween(checkmark, TweenInfo.new(tweensettings.duration, tweensettings.easingStyle), {
								Size = UDim2.new(checkmark.Size.X.Scale, tweensettings.checkSizeIncrease, checkmark.Size.Y.Scale, checkmark.Size.Y.Offset)
							}),
							checkOut = Tween(checkmark, TweenInfo.new(tweensettings.duration, tweensettings.easingStyle),{
								Size = UDim2.new(checkmark.Size.X.Scale, tweensettings.checkSizeDecrease, checkmark.Size.Y.Scale, checkmark.Size.Y.Offset)
							}),
							nameIn = Tween(optionName, TweenInfo.new(tweensettings.duration, tweensettings.easingStyle),{
								TextTransparency = tweensettings.transparencyIn
							}),
							nameOut = Tween(optionName, TweenInfo.new(tweensettings.duration, tweensettings.easingStyle),{
								TextTransparency = tweensettings.transparencyOut
							})
						}

						local isSelected = false
						if DropdownFunctions.Settings.Default then
							if DropdownFunctions.Settings.Multi then
								isSelected = table.find(DropdownFunctions.Settings.Default, v) and true or false
							else
								isSelected = (DropdownFunctions.Settings.Default == i) and true or false
							end
						end
						Toggle(v, isSelected)

						local option = OptionObjs[v].Button

						option.MouseButton1Click:Connect(function()
							local isSelected = table.find(Selected, v) and true or false
							local newSelected = not isSelected

							if DropdownFunctions.Settings.Required and not newSelected and #Selected <= 1 then
								return
							end

							Toggle(v, newSelected)

							task.spawn(function()
								if DropdownFunctions.Settings.Multi then
									local Return = {}
									for _, opt in ipairs(Selected) do
										Return[opt] = true
									end
									if DropdownFunctions.Settings.Callback then
										DropdownFunctions.Settings.Callback(Return)
									end

								else
									if newSelected and DropdownFunctions.Settings.Callback then
										DropdownFunctions.Settings.Callback(Selected[1] or nil)
									end
								end
							end)
						end)

						if dropped then
							dropdown.Size = UDim2.new(1, 0, 0, CalculateDropdownSize())
						end
					end

					if DropdownFunctions.Settings.Options then
						for i, v in pairs(DropdownFunctions.Settings.Options) do
							addOption(i, v)
						end
					end

					function DropdownFunctions:UpdateName(New)
						dropdownName.Text = New
					end
					function DropdownFunctions:SetVisibility(State)
						dropdown.Visible = State
					end
					function DropdownFunctions:UpdateSelection(newSelection)
						if not newSelection then return end

						for option, _ in pairs(OptionObjs) do
							Toggle(option, false)
						end

						local selectedOptions = {}
						if type(newSelection) == "number" then
							for option, data in pairs(OptionObjs) do
								local isSelected = data.Index == newSelection
								Toggle(option, isSelected)
								if isSelected then
									table.insert(selectedOptions, option)
								end
							end
						elseif type(newSelection) == "string" then
							for option, data in pairs(OptionObjs) do
								local isSelected = option == newSelection
								Toggle(option, isSelected)
								if isSelected then
									table.insert(selectedOptions, option)
								end
							end
						elseif type(newSelection) == "table" then
							for option, _ in pairs(OptionObjs) do
								local isSelected = table.find(newSelection, option) ~= nil
								Toggle(option, isSelected)
								if isSelected then
									table.insert(selectedOptions, option)
								end
							end
						end

						if DropdownFunctions.Settings.Callback then
							if DropdownFunctions.Settings.Multi then
								local Return = {}
								for _, opt in ipairs(selectedOptions) do
									Return[opt] = true
								end
								DropdownFunctions.Settings.Callback(Return)
							else
								DropdownFunctions.Settings.Callback(selectedOptions[1] or nil)
							end
						end
					end
					function DropdownFunctions:InsertOptions(newOptions)
						if not newOptions then return end
						DropdownFunctions.Settings.Options = newOptions
						for i, v in pairs(newOptions) do
							addOption(i, v)
						end
					end
					function DropdownFunctions:ClearOptions()
						for _, optionData in pairs(OptionObjs) do
							optionData.Button:Destroy()
						end
						OptionObjs = {}
						Selected = {}

						if dropped then
							dropdown.Size = UDim2.new(1, 0, 0, CalculateDropdownSize())
						end
					end
					function DropdownFunctions:GetOptions()
						local optionsStatus = {}

						for option, data in pairs(OptionObjs) do
							local isSelected = table.find(Selected, option) and true or false
							optionsStatus[option] = isSelected
						end

						return optionsStatus
					end

					function DropdownFunctions:RemoveOptions(remove)
						if not remove then return end
						for _, optionName in ipairs(remove) do
							local optionData = OptionObjs[optionName]

							if optionData then
								for i = #Selected, 1, -1 do
									if Selected[i] == optionName then
										table.remove(Selected, i)
									end
								end

								optionData.Button:Destroy()

								OptionObjs[optionName] = nil
							end
						end

						if dropped then
							dropdown.Size = UDim2.new(1, 0, 0, CalculateDropdownSize())
						end
					end
					function DropdownFunctions:IsOption(optionName)
						if not optionName then return end
						return OptionObjs[optionName] ~= nil
					end

					if Flag then
						MacLib.Options[Flag] = DropdownFunctions
					end

					return DropdownFunctions
				end

				function SectionFunctions:Colorpicker(Settings, Flag)
					local ColorpickerFunctions = { Settings = Settings, IgnoreConfig = false, Class = "Colorpicker" }

					local isAlpha = ColorpickerFunctions.Settings.Alpha and true or false
					ColorpickerFunctions.Color = ColorpickerFunctions.Settings.Default
					ColorpickerFunctions.Alpha = isAlpha and ColorpickerFunctions.Settings.Alpha

					local colorpicker = Instance.new("Frame")
					colorpicker.Name = "Colorpicker"
					colorpicker.AutomaticSize = Enum.AutomaticSize.Y
					colorpicker.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
					colorpicker.BackgroundTransparency = 1
					colorpicker.BorderColor3 = Color3.fromRGB(0, 0, 0)
					colorpicker.BorderSizePixel = 0
					colorpicker.Size = UDim2.new(1, 0, 0, 38)
					colorpicker.Parent = section

					local colorpickerName = Instance.new("TextLabel")
					colorpickerName.Name = "KeybindName"
					colorpickerName.FontFace = Font.new(assets.interFont)
					colorpickerName.Text = Settings.Name
					colorpickerName.TextColor3 = Color3.fromRGB(255, 255, 255)
					colorpickerName.TextSize = 13
					colorpickerName.TextTransparency = 0.5
					colorpickerName.RichText = true
					colorpickerName.TextTruncate = Enum.TextTruncate.AtEnd
					colorpickerName.TextXAlignment = Enum.TextXAlignment.Left
					colorpickerName.TextYAlignment = Enum.TextYAlignment.Top
					colorpickerName.AnchorPoint = Vector2.new(0, 0.5)
					colorpickerName.AutomaticSize = Enum.AutomaticSize.XY
					colorpickerName.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					colorpickerName.BackgroundTransparency = 1
					colorpickerName.BorderColor3 = Color3.fromRGB(0, 0, 0)
					colorpickerName.BorderSizePixel = 0
					colorpickerName.Position = UDim2.fromScale(0, 0.5)
					colorpickerName.Parent = colorpicker

					local colorCbg = Instance.new("ImageLabel")
					colorCbg.Name = "NewColor"
					colorCbg.Image = assets.grid
					colorCbg.ScaleType = Enum.ScaleType.Tile
					colorCbg.TileSize = UDim2.fromOffset(500, 500)
					colorCbg.AnchorPoint = Vector2.new(1, 0.5)
					colorCbg.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					colorCbg.BackgroundTransparency = 1
					colorCbg.BorderColor3 = Color3.fromRGB(0, 0, 0)
					colorCbg.BorderSizePixel = 0
					colorCbg.Position = UDim2.fromScale(1, 0.5)
					colorCbg.Size = UDim2.fromOffset(21, 21)

					local colorC = Instance.new("Frame")
					colorC.Name = "Color"
					colorC.AnchorPoint = Vector2.new(0.5, 0.5)
					colorC.BackgroundColor3 = ColorpickerFunctions.Color
					colorC.BorderSizePixel = 0
					colorC.Position = UDim2.fromScale(0.5, 0.5)
					colorC.Size = UDim2.fromScale(1, 1)
					colorC.BackgroundTransparency = ColorpickerFunctions.Alpha or 0

					local uICorner = Instance.new("UICorner")
					uICorner.Name = "UICorner"
					uICorner.CornerRadius = UDim.new(0, 6)
					uICorner.Parent = colorC

					local interact = Instance.new("TextButton")
					interact.Name = "Interact"
					interact.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
					interact.Text = ""
					interact.TextColor3 = Color3.fromRGB(0, 0, 0)
					interact.TextSize = 14
					interact.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					interact.BackgroundTransparency = 1
					interact.BorderColor3 = Color3.fromRGB(0, 0, 0)
					interact.BorderSizePixel = 0
					interact.Size = UDim2.fromScale(1, 1)
					interact.Parent = colorC

					colorC.Parent = colorCbg

					local uICorner1 = Instance.new("UICorner")
					uICorner1.Name = "UICorner"
					uICorner1.CornerRadius = UDim.new(0, 8)
					uICorner1.Parent = colorCbg

					colorCbg.Parent = colorpicker

					local colorPicker = Instance.new("Frame")
					colorPicker.Name = "ColorPicker"
					colorPicker.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
					colorPicker.BackgroundTransparency = 0.5
					colorPicker.BorderColor3 = Color3.fromRGB(0, 0, 0)
					colorPicker.BorderSizePixel = 0
					colorPicker.Size = UDim2.fromScale(1, 1)
					colorPicker.Visible = false

					local baseUICorner = Instance.new("UICorner")
					baseUICorner.Name = "BaseUICorner"
					baseUICorner.CornerRadius = UDim.new(0, 10)
					baseUICorner.Parent = colorPicker

					local prompt = Instance.new("Frame")
					prompt.Name = "Prompt"
					prompt.AnchorPoint = Vector2.new(0.5, 0.5)
					prompt.AutomaticSize = Enum.AutomaticSize.Y
					prompt.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
					prompt.BorderColor3 = Color3.fromRGB(0, 0, 0)
					prompt.BorderSizePixel = 0
					prompt.Position = UDim2.fromScale(0.5, 0.5)
					prompt.Size = UDim2.fromOffset(420, 0)

					local promptUIScale = Instance.new("UIScale")
					promptUIScale.Name = "BaseUIScale"
					promptUIScale.Parent = prompt
					promptUIScale.Scale = 0.95

					local globalSettingsUIStroke = Instance.new("UIStroke")
					globalSettingsUIStroke.Name = "GlobalSettingsUIStroke"
					globalSettingsUIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					globalSettingsUIStroke.Color = Color3.fromRGB(255, 255, 255)
					globalSettingsUIStroke.Transparency = 0.9
					globalSettingsUIStroke.Parent = prompt

					local globalSettingsUICorner = Instance.new("UICorner")
					globalSettingsUICorner.Name = "GlobalSettingsUICorner"
					globalSettingsUICorner.CornerRadius = UDim.new(0, 10)
					globalSettingsUICorner.Parent = prompt

					local uIListLayout = Instance.new("UIListLayout")
					uIListLayout.Name = "UIListLayout"
					uIListLayout.Padding = UDim.new(0, 10)
					uIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
					uIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
					uIListLayout.Parent = prompt

					local colorOptions = Instance.new("Frame")
					colorOptions.Name = "ColorOptions"
					colorOptions.AutomaticSize = Enum.AutomaticSize.XY
					colorOptions.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					colorOptions.BackgroundTransparency = 1
					colorOptions.BorderColor3 = Color3.fromRGB(0, 0, 0)
					colorOptions.BorderSizePixel = 0
					colorOptions.LayoutOrder = 1
					colorOptions.Size = UDim2.fromScale(1, 0)

					local value = Instance.new("TextButton")
					value.Name = "Value"
					value.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json")
					value.Text = ""
					value.TextColor3 = Color3.fromRGB(0, 0, 0)
					value.TextSize = 14
					value.AutoButtonColor = false
					value.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					value.BorderColor3 = Color3.fromRGB(0, 0, 0)
					value.BorderSizePixel = 0
					value.LayoutOrder = 1
					value.Position = UDim2.fromScale(0.092, 0.886)
					value.Size = UDim2.new(1, 0, 0, 15)

					local uIGradient = Instance.new("UIGradient")
					uIGradient.Name = "UIGradient"
					uIGradient.Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
						ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
					})
					uIGradient.Parent = value

					local slide = Instance.new("Frame")
					slide.Name = "Slide"
					slide.AnchorPoint = Vector2.new(0, 0.5)
					slide.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					slide.BorderColor3 = Color3.fromRGB(27, 42, 53)
					slide.BorderSizePixel = 0
					slide.Position = UDim2.fromScale(0, 0.5)
					slide.Size = UDim2.new(0, 13, 1, 8)

					local uICorner = Instance.new("UICorner")
					uICorner.Name = "UICorner"
					uICorner.CornerRadius = UDim.new(1, 0)
					uICorner.Parent = slide

					local uIStroke = Instance.new("UIStroke")
					uIStroke.Name = "UIStroke"
					uIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					uIStroke.Transparency = 0.5
					uIStroke.Parent = slide

					slide.Parent = value

					local uICorner1 = Instance.new("UICorner")
					uICorner1.Name = "UICorner"
					uICorner1.CornerRadius = UDim.new(0, 6)
					uICorner1.Parent = value

					local uIStroke1 = Instance.new("UIStroke")
					uIStroke1.Name = "UIStroke"
					uIStroke1.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					uIStroke1.Color = Color3.fromRGB(255, 255, 255)
					uIStroke1.Transparency = 0.9

					local uIGradient1 = Instance.new("UIGradient")
					uIGradient1.Name = "UIGradient"
					uIGradient1.Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
						ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
					})
					uIGradient1.Rotation = 180
					uIGradient1.Parent = uIStroke1

					uIStroke1.Parent = value

					value.Parent = colorOptions

					local uIListLayout1 = Instance.new("UIListLayout")
					uIListLayout1.Name = "UIListLayout"
					uIListLayout1.Padding = UDim.new(0, 25)
					uIListLayout1.SortOrder = Enum.SortOrder.LayoutOrder
					uIListLayout1.Parent = colorOptions

					local wheel = Instance.new("Frame")
					wheel.Name = "Wheel"
					wheel.AutomaticSize = Enum.AutomaticSize.Y
					wheel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					wheel.BackgroundTransparency = 1
					wheel.BorderColor3 = Color3.fromRGB(0, 0, 0)
					wheel.BorderSizePixel = 0
					wheel.Size = UDim2.new(1, 0, 0, 100)

					local wheel1 = Instance.new("ImageButton")
					wheel1.Name = "Wheel"
					wheel1.Image = assets.colorWheel
					wheel1.AutoButtonColor = false
					wheel1.Active = false
					wheel1.BackgroundColor3 = Color3.fromRGB(248, 248, 248)
					wheel1.BackgroundTransparency = 1
					wheel1.BorderColor3 = Color3.fromRGB(27, 42, 53)
					wheel1.Selectable = false
					wheel1.Size = UDim2.fromOffset(220, 220)
					wheel1.SizeConstraint = Enum.SizeConstraint.RelativeYY

					local target = Instance.new("ImageLabel")
					target.Name = "Target"
					target.Image = assets.colorTarget
					target.ImageColor3 = Color3.fromRGB(0, 0, 0)
					target.AnchorPoint = Vector2.new(0.5, 0.5)
					target.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					target.BackgroundTransparency = 1
					target.BorderColor3 = Color3.fromRGB(27, 42, 53)
					target.Position = UDim2.fromScale(0.5, 0.5)
					target.Size = UDim2.fromOffset(22, 22)
					target.SizeConstraint = Enum.SizeConstraint.RelativeYY
					target.Parent = wheel1

					wheel1.Parent = wheel

					local inputs = Instance.new("Frame")
					inputs.Name = "Inputs"
					inputs.AnchorPoint = Vector2.new(1, 0.5)
					inputs.AutomaticSize = Enum.AutomaticSize.XY
					inputs.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					inputs.BackgroundTransparency = 1
					inputs.BorderColor3 = Color3.fromRGB(0, 0, 0)
					inputs.BorderSizePixel = 0
					inputs.LayoutOrder = 1
					inputs.Position = UDim2.fromScale(1, 0.5)

					local uIListLayout2 = Instance.new("UIListLayout")
					uIListLayout2.Name = "UIListLayout"
					uIListLayout2.Padding = UDim.new(0, 5)
					uIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
					uIListLayout2.Parent = inputs

					local red = Instance.new("Frame")
					red.Name = "Red"
					red.AutomaticSize = Enum.AutomaticSize.XY
					red.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
					red.BackgroundTransparency = 1
					red.BorderColor3 = Color3.fromRGB(0, 0, 0)
					red.BorderSizePixel = 0
					red.LayoutOrder = 1
					red.Size = UDim2.fromOffset(0, 38)

					local inputName = Instance.new("TextLabel")
					inputName.Name = "InputName"
					inputName.FontFace = Font.new(assets.interFont)
					inputName.Text = "Red"
					inputName.TextColor3 = Color3.fromRGB(255, 255, 255)
					inputName.TextSize = 13
					inputName.TextTransparency = 0.5
					inputName.TextTruncate = Enum.TextTruncate.AtEnd
					inputName.TextXAlignment = Enum.TextXAlignment.Left
					inputName.TextYAlignment = Enum.TextYAlignment.Top
					inputName.AnchorPoint = Vector2.new(0, 0.5)
					inputName.AutomaticSize = Enum.AutomaticSize.XY
					inputName.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					inputName.BackgroundTransparency = 1
					inputName.BorderColor3 = Color3.fromRGB(0, 0, 0)
					inputName.BorderSizePixel = 0
					inputName.LayoutOrder = 2
					inputName.Position = UDim2.fromScale(0, 0.5)
					inputName.Parent = red

					local uIListLayout3 = Instance.new("UIListLayout")
					uIListLayout3.Name = "UIListLayout"
					uIListLayout3.Padding = UDim.new(0, 15)
					uIListLayout3.FillDirection = Enum.FillDirection.Horizontal
					uIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
					uIListLayout3.VerticalAlignment = Enum.VerticalAlignment.Center
					uIListLayout3.Parent = red

					local inputBox = Instance.new("TextBox")
					inputBox.Name = "InputBox"
					inputBox.ClearTextOnFocus = false
					inputBox.CursorPosition = -1
					inputBox.FontFace = Font.new(assets.interFont)
					inputBox.Text = "255"
					inputBox.TextColor3 = Color3.fromRGB(255, 255, 255)
					inputBox.TextSize = 12
					inputBox.TextTransparency = 0.1
					inputBox.TextXAlignment = Enum.TextXAlignment.Left
					inputBox.AnchorPoint = Vector2.new(1, 0.5)
					inputBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					inputBox.BackgroundTransparency = 0.95
					inputBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
					inputBox.BorderSizePixel = 0
					inputBox.ClipsDescendants = true
					inputBox.LayoutOrder = 1
					inputBox.Position = UDim2.fromScale(1, 0.5)
					inputBox.Size = UDim2.fromOffset(75, 25)

					local inputBoxUICorner = Instance.new("UICorner")
					inputBoxUICorner.Name = "InputBoxUICorner"
					inputBoxUICorner.CornerRadius = UDim.new(0, 4)
					inputBoxUICorner.Parent = inputBox

					local inputBoxUIStroke = Instance.new("UIStroke")
					inputBoxUIStroke.Name = "InputBoxUIStroke"
					inputBoxUIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					inputBoxUIStroke.Color = Color3.fromRGB(255, 255, 255)
					inputBoxUIStroke.Transparency = 0.9
					inputBoxUIStroke.Parent = inputBox

					local inputBoxUISizeConstraint = Instance.new("UISizeConstraint")
					inputBoxUISizeConstraint.Name = "InputBoxUISizeConstraint"
					inputBoxUISizeConstraint.Parent = inputBox

					local inputBoxUIPadding = Instance.new("UIPadding")
					inputBoxUIPadding.Name = "InputBoxUIPadding"
					inputBoxUIPadding.PaddingLeft = UDim.new(0, 8)
					inputBoxUIPadding.PaddingRight = UDim.new(0, 10)
					inputBoxUIPadding.Parent = inputBox

					inputBox.Parent = red

					red.Parent = inputs

					local green = Instance.new("Frame")
					green.Name = "Green"
					green.AutomaticSize = Enum.AutomaticSize.XY
					green.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
					green.BackgroundTransparency = 1
					green.BorderColor3 = Color3.fromRGB(0, 0, 0)
					green.BorderSizePixel = 0
					green.LayoutOrder = 2
					green.Size = UDim2.fromOffset(0, 38)

					local inputName1 = Instance.new("TextLabel")
					inputName1.Name = "InputName"
					inputName1.FontFace = Font.new(assets.interFont)
					inputName1.Text = "Green"
					inputName1.TextColor3 = Color3.fromRGB(255, 255, 255)
					inputName1.TextSize = 13
					inputName1.TextTransparency = 0.5
					inputName1.TextTruncate = Enum.TextTruncate.AtEnd
					inputName1.TextXAlignment = Enum.TextXAlignment.Left
					inputName1.TextYAlignment = Enum.TextYAlignment.Top
					inputName1.AnchorPoint = Vector2.new(0, 0.5)
					inputName1.AutomaticSize = Enum.AutomaticSize.XY
					inputName1.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					inputName1.BackgroundTransparency = 1
					inputName1.BorderColor3 = Color3.fromRGB(0, 0, 0)
					inputName1.BorderSizePixel = 0
					inputName1.LayoutOrder = 2
					inputName1.Position = UDim2.fromScale(0, 0.5)
					inputName1.Parent = green

					local uIListLayout4 = Instance.new("UIListLayout")
					uIListLayout4.Name = "UIListLayout"
					uIListLayout4.Padding = UDim.new(0, 15)
					uIListLayout4.FillDirection = Enum.FillDirection.Horizontal
					uIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
					uIListLayout4.VerticalAlignment = Enum.VerticalAlignment.Center
					uIListLayout4.Parent = green

					local inputBox1 = Instance.new("TextBox")
					inputBox1.Name = "InputBox"
					inputBox1.ClearTextOnFocus = false
					inputBox1.FontFace = Font.new(assets.interFont)
					inputBox1.Text = "255"
					inputBox1.TextColor3 = Color3.fromRGB(255, 255, 255)
					inputBox1.TextSize = 12
					inputBox1.TextTransparency = 0.1
					inputBox1.TextXAlignment = Enum.TextXAlignment.Left
					inputBox1.AnchorPoint = Vector2.new(1, 0.5)
					inputBox1.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					inputBox1.BackgroundTransparency = 0.95
					inputBox1.BorderColor3 = Color3.fromRGB(0, 0, 0)
					inputBox1.BorderSizePixel = 0
					inputBox1.ClipsDescendants = true
					inputBox1.LayoutOrder = 1
					inputBox1.Position = UDim2.fromScale(1, 0.5)
					inputBox1.Size = UDim2.fromOffset(75, 25)

					local inputBoxUICorner1 = Instance.new("UICorner")
					inputBoxUICorner1.Name = "InputBoxUICorner"
					inputBoxUICorner1.CornerRadius = UDim.new(0, 4)
					inputBoxUICorner1.Parent = inputBox1

					local inputBoxUIStroke1 = Instance.new("UIStroke")
					inputBoxUIStroke1.Name = "InputBoxUIStroke"
					inputBoxUIStroke1.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					inputBoxUIStroke1.Color = Color3.fromRGB(255, 255, 255)
					inputBoxUIStroke1.Transparency = 0.9
					inputBoxUIStroke1.Parent = inputBox1

					local inputBoxUISizeConstraint1 = Instance.new("UISizeConstraint")
					inputBoxUISizeConstraint1.Name = "InputBoxUISizeConstraint"
					inputBoxUISizeConstraint1.Parent = inputBox1

					local inputBoxUIPadding1 = Instance.new("UIPadding")
					inputBoxUIPadding1.Name = "InputBoxUIPadding"
					inputBoxUIPadding1.PaddingLeft = UDim.new(0, 8)
					inputBoxUIPadding1.PaddingRight = UDim.new(0, 10)
					inputBoxUIPadding1.Parent = inputBox1

					inputBox1.Parent = green

					green.Parent = inputs

					local blue = Instance.new("Frame")
					blue.Name = "Blue"
					blue.AutomaticSize = Enum.AutomaticSize.XY
					blue.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
					blue.BackgroundTransparency = 1
					blue.BorderColor3 = Color3.fromRGB(0, 0, 0)
					blue.BorderSizePixel = 0
					blue.LayoutOrder = 3
					blue.Size = UDim2.fromOffset(0, 38)

					local inputName2 = Instance.new("TextLabel")
					inputName2.Name = "InputName"
					inputName2.FontFace = Font.new(assets.interFont)
					inputName2.Text = "Blue"
					inputName2.TextColor3 = Color3.fromRGB(255, 255, 255)
					inputName2.TextSize = 13
					inputName2.TextTransparency = 0.5
					inputName2.TextTruncate = Enum.TextTruncate.AtEnd
					inputName2.TextXAlignment = Enum.TextXAlignment.Left
					inputName2.TextYAlignment = Enum.TextYAlignment.Top
					inputName2.AnchorPoint = Vector2.new(0, 0.5)
					inputName2.AutomaticSize = Enum.AutomaticSize.XY
					inputName2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					inputName2.BackgroundTransparency = 1
					inputName2.BorderColor3 = Color3.fromRGB(0, 0, 0)
					inputName2.BorderSizePixel = 0
					inputName2.LayoutOrder = 2
					inputName2.Position = UDim2.fromScale(0, 0.5)
					inputName2.Parent = blue

					local uIListLayout5 = Instance.new("UIListLayout")
					uIListLayout5.Name = "UIListLayout"
					uIListLayout5.Padding = UDim.new(0, 15)
					uIListLayout5.FillDirection = Enum.FillDirection.Horizontal
					uIListLayout5.SortOrder = Enum.SortOrder.LayoutOrder
					uIListLayout5.VerticalAlignment = Enum.VerticalAlignment.Center
					uIListLayout5.Parent = blue

					local inputBox2 = Instance.new("TextBox")
					inputBox2.Name = "InputBox"
					inputBox2.ClearTextOnFocus = false
					inputBox2.FontFace = Font.new(assets.interFont)
					inputBox2.Text = "255"
					inputBox2.TextColor3 = Color3.fromRGB(255, 255, 255)
					inputBox2.TextSize = 12
					inputBox2.TextTransparency = 0.1
					inputBox2.TextXAlignment = Enum.TextXAlignment.Left
					inputBox2.AnchorPoint = Vector2.new(1, 0.5)
					inputBox2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					inputBox2.BackgroundTransparency = 0.95
					inputBox2.BorderColor3 = Color3.fromRGB(0, 0, 0)
					inputBox2.BorderSizePixel = 0
					inputBox2.ClipsDescendants = true
					inputBox2.LayoutOrder = 1
					inputBox2.Position = UDim2.fromScale(1, 0.5)
					inputBox2.Size = UDim2.fromOffset(75, 25)

					local inputBoxUICorner2 = Instance.new("UICorner")
					inputBoxUICorner2.Name = "InputBoxUICorner"
					inputBoxUICorner2.CornerRadius = UDim.new(0, 4)
					inputBoxUICorner2.Parent = inputBox2

					local inputBoxUIStroke2 = Instance.new("UIStroke")
					inputBoxUIStroke2.Name = "InputBoxUIStroke"
					inputBoxUIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					inputBoxUIStroke2.Color = Color3.fromRGB(255, 255, 255)
					inputBoxUIStroke2.Transparency = 0.9
					inputBoxUIStroke2.Parent = inputBox2

					local inputBoxUISizeConstraint2 = Instance.new("UISizeConstraint")
					inputBoxUISizeConstraint2.Name = "InputBoxUISizeConstraint"
					inputBoxUISizeConstraint2.Parent = inputBox2

					local inputBoxUIPadding2 = Instance.new("UIPadding")
					inputBoxUIPadding2.Name = "InputBoxUIPadding"
					inputBoxUIPadding2.PaddingLeft = UDim.new(0, 8)
					inputBoxUIPadding2.PaddingRight = UDim.new(0, 10)
					inputBoxUIPadding2.Parent = inputBox2

					inputBox2.Parent = blue

					blue.Parent = inputs

					local alpha = Instance.new("Frame")
					alpha.Name = "Alpha"
					alpha.AutomaticSize = Enum.AutomaticSize.XY
					alpha.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
					alpha.BackgroundTransparency = 1
					alpha.BorderColor3 = Color3.fromRGB(0, 0, 0)
					alpha.BorderSizePixel = 0
					alpha.LayoutOrder = 4
					alpha.Size = UDim2.fromOffset(0, 38)
					alpha.Visible = isAlpha

					local inputName3 = Instance.new("TextLabel")
					inputName3.Name = "InputName"
					inputName3.FontFace = Font.new(assets.interFont)
					inputName3.Text = "Alpha"
					inputName3.TextColor3 = Color3.fromRGB(255, 255, 255)
					inputName3.TextSize = 13
					inputName3.TextTransparency = 0.5
					inputName3.TextTruncate = Enum.TextTruncate.AtEnd
					inputName3.TextXAlignment = Enum.TextXAlignment.Left
					inputName3.TextYAlignment = Enum.TextYAlignment.Top
					inputName3.AnchorPoint = Vector2.new(0, 0.5)
					inputName3.AutomaticSize = Enum.AutomaticSize.XY
					inputName3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					inputName3.BackgroundTransparency = 1
					inputName3.BorderColor3 = Color3.fromRGB(0, 0, 0)
					inputName3.BorderSizePixel = 0
					inputName3.LayoutOrder = 2
					inputName3.Position = UDim2.fromScale(0, 0.5)
					inputName3.Parent = alpha

					local uIListLayout6 = Instance.new("UIListLayout")
					uIListLayout6.Name = "UIListLayout"
					uIListLayout6.Padding = UDim.new(0, 15)
					uIListLayout6.FillDirection = Enum.FillDirection.Horizontal
					uIListLayout6.SortOrder = Enum.SortOrder.LayoutOrder
					uIListLayout6.VerticalAlignment = Enum.VerticalAlignment.Center
					uIListLayout6.Parent = alpha

					local inputBox3 = Instance.new("TextBox")
					inputBox3.Name = "InputBox"
					inputBox3.ClearTextOnFocus = false
					inputBox3.FontFace = Font.new(assets.interFont)
					inputBox3.Text = "0"
					inputBox3.TextColor3 = Color3.fromRGB(255, 255, 255)
					inputBox3.TextSize = 12
					inputBox3.TextTransparency = 0.1
					inputBox3.TextXAlignment = Enum.TextXAlignment.Left
					inputBox3.AnchorPoint = Vector2.new(1, 0.5)
					inputBox3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					inputBox3.BackgroundTransparency = 0.95
					inputBox3.BorderColor3 = Color3.fromRGB(0, 0, 0)
					inputBox3.BorderSizePixel = 0
					inputBox3.ClipsDescendants = true
					inputBox3.LayoutOrder = 1
					inputBox3.Position = UDim2.fromScale(1, 0.5)
					inputBox3.Size = UDim2.fromOffset(75, 25)

					local inputBoxUICorner3 = Instance.new("UICorner")
					inputBoxUICorner3.Name = "InputBoxUICorner"
					inputBoxUICorner3.CornerRadius = UDim.new(0, 4)
					inputBoxUICorner3.Parent = inputBox3

					local inputBoxUIStroke3 = Instance.new("UIStroke")
					inputBoxUIStroke3.Name = "InputBoxUIStroke"
					inputBoxUIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					inputBoxUIStroke3.Color = Color3.fromRGB(255, 255, 255)
					inputBoxUIStroke3.Transparency = 0.9
					inputBoxUIStroke3.Parent = inputBox3

					local inputBoxUISizeConstraint3 = Instance.new("UISizeConstraint")
					inputBoxUISizeConstraint3.Name = "InputBoxUISizeConstraint"
					inputBoxUISizeConstraint3.Parent = inputBox3

					local inputBoxUIPadding3 = Instance.new("UIPadding")
					inputBoxUIPadding3.Name = "InputBoxUIPadding"
					inputBoxUIPadding3.PaddingLeft = UDim.new(0, 8)
					inputBoxUIPadding3.PaddingRight = UDim.new(0, 10)
					inputBoxUIPadding3.Parent = inputBox3

					inputBox3.Parent = alpha

					alpha.Parent = inputs

					local hex = Instance.new("Frame")
					hex.Name = "Hex"
					hex.AutomaticSize = Enum.AutomaticSize.XY
					hex.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
					hex.BackgroundTransparency = 1
					hex.BorderColor3 = Color3.fromRGB(0, 0, 0)
					hex.BorderSizePixel = 0
					hex.Size = UDim2.fromOffset(0, 38)

					local inputName4 = Instance.new("TextLabel")
					inputName4.Name = "InputName"
					inputName4.FontFace = Font.new(assets.interFont)
					inputName4.Text = "Hex"
					inputName4.TextColor3 = Color3.fromRGB(255, 255, 255)
					inputName4.TextSize = 13
					inputName4.TextTransparency = 0.5
					inputName4.TextTruncate = Enum.TextTruncate.AtEnd
					inputName4.TextXAlignment = Enum.TextXAlignment.Left
					inputName4.TextYAlignment = Enum.TextYAlignment.Top
					inputName4.AnchorPoint = Vector2.new(0, 0.5)
					inputName4.AutomaticSize = Enum.AutomaticSize.XY
					inputName4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					inputName4.BackgroundTransparency = 1
					inputName4.BorderColor3 = Color3.fromRGB(0, 0, 0)
					inputName4.BorderSizePixel = 0
					inputName4.LayoutOrder = 2
					inputName4.Position = UDim2.fromScale(0, 0.5)
					inputName4.Parent = hex

					local uIListLayout7 = Instance.new("UIListLayout")
					uIListLayout7.Name = "UIListLayout"
					uIListLayout7.Padding = UDim.new(0, 15)
					uIListLayout7.FillDirection = Enum.FillDirection.Horizontal
					uIListLayout7.SortOrder = Enum.SortOrder.LayoutOrder
					uIListLayout7.VerticalAlignment = Enum.VerticalAlignment.Center
					uIListLayout7.Parent = hex

					local inputBox4 = Instance.new("TextBox")
					inputBox4.Name = "InputBox"
					inputBox4.ClearTextOnFocus = false
					inputBox4.CursorPosition = -1
					inputBox4.FontFace = Font.new(assets.interFont)
					inputBox4.Text = "255"
					inputBox4.TextColor3 = Color3.fromRGB(255, 255, 255)
					inputBox4.TextSize = 12
					inputBox4.TextTransparency = 0.1
					inputBox4.TextXAlignment = Enum.TextXAlignment.Left
					inputBox4.AnchorPoint = Vector2.new(1, 0.5)
					inputBox4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					inputBox4.BackgroundTransparency = 0.95
					inputBox4.BorderColor3 = Color3.fromRGB(0, 0, 0)
					inputBox4.BorderSizePixel = 0
					inputBox4.ClipsDescendants = true
					inputBox4.LayoutOrder = 1
					inputBox4.Position = UDim2.fromScale(1, 0.5)
					inputBox4.Size = UDim2.fromOffset(75, 25)

					local inputBoxUICorner4 = Instance.new("UICorner")
					inputBoxUICorner4.Name = "InputBoxUICorner"
					inputBoxUICorner4.CornerRadius = UDim.new(0, 4)
					inputBoxUICorner4.Parent = inputBox4

					local inputBoxUIStroke4 = Instance.new("UIStroke")
					inputBoxUIStroke4.Name = "InputBoxUIStroke"
					inputBoxUIStroke4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					inputBoxUIStroke4.Color = Color3.fromRGB(255, 255, 255)
					inputBoxUIStroke4.Transparency = 0.9
					inputBoxUIStroke4.Parent = inputBox4

					local inputBoxUISizeConstraint4 = Instance.new("UISizeConstraint")
					inputBoxUISizeConstraint4.Name = "InputBoxUISizeConstraint"
					inputBoxUISizeConstraint4.Parent = inputBox4

					local inputBoxUIPadding4 = Instance.new("UIPadding")
					inputBoxUIPadding4.Name = "InputBoxUIPadding"
					inputBoxUIPadding4.PaddingLeft = UDim.new(0, 8)
					inputBoxUIPadding4.PaddingRight = UDim.new(0, 10)
					inputBoxUIPadding4.Parent = inputBox4

					inputBox4.Parent = hex

					hex.Parent = inputs

					inputs.Parent = wheel

					local uIPadding = Instance.new("UIPadding")
					uIPadding.Name = "UIPadding"
					uIPadding.PaddingRight = UDim.new(0, 5)
					uIPadding.Parent = wheel

					wheel.Parent = colorOptions

					local colorWells = Instance.new("Frame")
					colorWells.Name = "ColorWells"
					colorWells.AutomaticSize = Enum.AutomaticSize.Y
					colorWells.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					colorWells.BackgroundTransparency = 1
					colorWells.BorderColor3 = Color3.fromRGB(0, 0, 0)
					colorWells.BorderSizePixel = 0
					colorWells.LayoutOrder = 2
					colorWells.Size = UDim2.fromScale(1, 0)

					local uIGridLayout = Instance.new("UIGridLayout")
					uIGridLayout.Name = "UIGridLayout"
					uIGridLayout.CellPadding = UDim2.fromOffset(10, 0)
					uIGridLayout.CellSize = UDim2.new(0.5, -5, 0, 30)
					uIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder
					uIGridLayout.Parent = colorWells

					local newColor = Instance.new("ImageLabel")
					newColor.Name = "NewColor"
					newColor.Image = assets.grid
					newColor.ScaleType = Enum.ScaleType.Tile
					newColor.TileSize = UDim2.fromOffset(500, 500)
					newColor.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					newColor.BackgroundTransparency = 1
					newColor.BorderColor3 = Color3.fromRGB(0, 0, 0)
					newColor.BorderSizePixel = 0
					newColor.Size = UDim2.fromOffset(100, 100)

					local uICorner2 = Instance.new("UICorner")
					uICorner2.Name = "UICorner"
					uICorner2.Parent = newColor

					local color = Instance.new("Frame")
					color.Name = "Color"
					color.AnchorPoint = Vector2.new(0.5, 0.5)
					color.BorderColor3 = Color3.fromRGB(27, 42, 53)
					color.BorderSizePixel = 0
					color.Position = UDim2.fromScale(0.5, 0.5)
					color.Size = UDim2.new(1, 1, 1, 1)

					local uICorner3 = Instance.new("UICorner")
					uICorner3.Name = "UICorner"
					uICorner3.Parent = color

					color.Parent = newColor

					newColor.Parent = colorWells

					local oldColor = Instance.new("ImageLabel")
					oldColor.Name = "OldColor"
					oldColor.Image = assets.grid
					oldColor.ScaleType = Enum.ScaleType.Tile
					oldColor.TileSize = UDim2.fromOffset(500, 500)
					oldColor.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					oldColor.BackgroundTransparency = 1
					oldColor.BorderColor3 = Color3.fromRGB(0, 0, 0)
					oldColor.BorderSizePixel = 0
					oldColor.LayoutOrder = 1
					oldColor.Size = UDim2.fromOffset(100, 100)

					local uICorner4 = Instance.new("UICorner")
					uICorner4.Name = "UICorner"
					uICorner4.Parent = oldColor

					local color1 = Instance.new("Frame")
					color1.Name = "Color"
					color1.AnchorPoint = Vector2.new(0.5, 0.5)
					color1.BorderColor3 = Color3.fromRGB(27, 42, 53)
					color1.BorderSizePixel = 0
					color1.Position = UDim2.fromScale(0.5, 0.5)
					color1.Size = UDim2.new(1, 1, 1, 1)

					local uICorner5 = Instance.new("UICorner")
					uICorner5.Name = "UICorner"
					uICorner5.Parent = color1

					color1.Parent = oldColor

					oldColor.Parent = colorWells

					colorWells.Parent = colorOptions

					colorOptions.Parent = prompt

					local interactions = Instance.new("Frame")
					interactions.Name = "Interactions"
					interactions.AutomaticSize = Enum.AutomaticSize.Y
					interactions.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
					interactions.BackgroundTransparency = 1
					interactions.BorderColor3 = Color3.fromRGB(0, 0, 0)
					interactions.BorderSizePixel = 0
					interactions.LayoutOrder = 2
					interactions.Size = UDim2.fromScale(1, 0)

					local uIListLayout8 = Instance.new("UIListLayout")
					uIListLayout8.Name = "UIListLayout"
					uIListLayout8.Padding = UDim.new(0, 10)
					uIListLayout8.SortOrder = Enum.SortOrder.LayoutOrder
					uIListLayout8.Parent = interactions

					local confirm = Instance.new("TextButton")
					confirm.Name = "Confirm"
					confirm.FontFace = Font.new(
						"rbxassetid://12187365364",
						Enum.FontWeight.Medium,
						Enum.FontStyle.Normal
					)
					confirm.Text = "Confirm"
					confirm.TextColor3 = Color3.fromRGB(255, 255, 255)
					confirm.TextSize = 15
					confirm.TextTransparency = 0.5
					confirm.TextTruncate = Enum.TextTruncate.AtEnd
					confirm.AutoButtonColor = false
					confirm.AutomaticSize = Enum.AutomaticSize.Y
					confirm.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
					confirm.BorderColor3 = Color3.fromRGB(0, 0, 0)
					confirm.BorderSizePixel = 0
					confirm.Size = UDim2.fromScale(1, 0)

					local uIPadding1 = Instance.new("UIPadding")
					uIPadding1.Name = "UIPadding"
					uIPadding1.PaddingBottom = UDim.new(0, 9)
					uIPadding1.PaddingLeft = UDim.new(0, 10)
					uIPadding1.PaddingRight = UDim.new(0, 10)
					uIPadding1.PaddingTop = UDim.new(0, 9)
					uIPadding1.Parent = confirm

					local baseUICorner = Instance.new("UICorner")
					baseUICorner.Name = "BaseUICorner"
					baseUICorner.CornerRadius = UDim.new(0, 10)
					baseUICorner.Parent = confirm

					confirm.Parent = interactions

					local cancel = Instance.new("TextButton")
					cancel.Name = "Cancel"
					cancel.FontFace = Font.new(
						"rbxassetid://12187365364",
						Enum.FontWeight.Medium,
						Enum.FontStyle.Normal
					)
					cancel.Text = "Cancel"
					cancel.TextColor3 = Color3.fromRGB(255, 255, 255)
					cancel.TextSize = 15
					cancel.TextTransparency = 0.5
					cancel.TextTruncate = Enum.TextTruncate.AtEnd
					cancel.AutoButtonColor = false
					cancel.AutomaticSize = Enum.AutomaticSize.Y
					cancel.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
					cancel.BorderColor3 = Color3.fromRGB(0, 0, 0)
					cancel.BorderSizePixel = 0
					cancel.Size = UDim2.fromScale(1, 0)

					local baseUICorner1 = Instance.new("UICorner")
					baseUICorner1.Name = "BaseUICorner"
					baseUICorner1.CornerRadius = UDim.new(0, 10)
					baseUICorner1.Parent = cancel

					local uIPadding2 = Instance.new("UIPadding")
					uIPadding2.Name = "UIPadding"
					uIPadding2.PaddingBottom = UDim.new(0, 9)
					uIPadding2.PaddingLeft = UDim.new(0, 10)
					uIPadding2.PaddingRight = UDim.new(0, 10)
					uIPadding2.PaddingTop = UDim.new(0, 9)
					uIPadding2.Parent = cancel

					cancel.Parent = interactions

					local uIPadding3 = Instance.new("UIPadding")
					uIPadding3.Name = "UIPadding"
					uIPadding3.PaddingTop = UDim.new(0, 10)
					uIPadding3.Parent = interactions

					interactions.Parent = prompt

					local globalSettingsUIPadding = Instance.new("UIPadding")
					globalSettingsUIPadding.Name = "GlobalSettingsUIPadding"
					globalSettingsUIPadding.PaddingBottom = UDim.new(0, 20)
					globalSettingsUIPadding.PaddingLeft = UDim.new(0, 20)
					globalSettingsUIPadding.PaddingRight = UDim.new(0, 20)
					globalSettingsUIPadding.PaddingTop = UDim.new(0, 20)
					globalSettingsUIPadding.Parent = prompt

					local paragraph = Instance.new("Frame")
					paragraph.Name = "Paragraph"
					paragraph.AutomaticSize = Enum.AutomaticSize.Y
					paragraph.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
					paragraph.BackgroundTransparency = 1
					paragraph.BorderColor3 = Color3.fromRGB(0, 0, 0)
					paragraph.BorderSizePixel = 0
					paragraph.Size = UDim2.fromScale(1, 0)

					local paragraphHeader = Instance.new("TextLabel")
					paragraphHeader.Name = "ParagraphHeader"
					paragraphHeader.FontFace = Font.new(
						"rbxassetid://12187365364",
						Enum.FontWeight.SemiBold,
						Enum.FontStyle.Normal
					)
					paragraphHeader.RichText = true
					paragraphHeader.Text = ColorpickerFunctions.Settings.Name
					paragraphHeader.TextColor3 = Color3.fromRGB(255, 255, 255)
					paragraphHeader.TextSize = 18
					paragraphHeader.TextTransparency = 0.4
					paragraphHeader.TextWrapped = true
					paragraphHeader.TextYAlignment = Enum.TextYAlignment.Top
					paragraphHeader.AutomaticSize = Enum.AutomaticSize.XY
					paragraphHeader.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					paragraphHeader.BackgroundTransparency = 1
					paragraphHeader.BorderColor3 = Color3.fromRGB(0, 0, 0)
					paragraphHeader.BorderSizePixel = 0
					paragraphHeader.Size = UDim2.fromScale(1, 0)
					paragraphHeader.Parent = paragraph

					local uIListLayout9 = Instance.new("UIListLayout")
					uIListLayout9.Name = "UIListLayout"
					uIListLayout9.Padding = UDim.new(0, 15)
					uIListLayout9.HorizontalAlignment = Enum.HorizontalAlignment.Center
					uIListLayout9.SortOrder = Enum.SortOrder.LayoutOrder
					uIListLayout9.Parent = paragraph

					local uIPadding4 = Instance.new("UIPadding")
					uIPadding4.Name = "UIPadding"
					uIPadding4.PaddingBottom = UDim.new(0, 15)
					uIPadding4.Parent = paragraph

					local line = Instance.new("Frame")
					line.Name = "Line"
					line.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					line.BackgroundTransparency = 0.9
					line.BorderColor3 = Color3.fromRGB(0, 0, 0)
					line.BorderSizePixel = 0
					line.LayoutOrder = 1
					line.Size = UDim2.new(1, 0, 0, 1)
					line.Parent = paragraph

					paragraph.Parent = prompt

					prompt.Parent = colorPicker

					colorPicker.Parent = base

					local fromHSV, fromRGB, v2, udim2 = Color3.fromHSV, Color3.fromRGB, Vector2.new, UDim2.new

					local wheel = wheel1
					local ring = target
					local slider = value
					local colour = color

					local modifierInputs = {
						Hex = hex.InputBox,
						Red = red.InputBox,
						Green = green.InputBox,
						Blue = blue.InputBox,
						Alpha = alpha.InputBox
					}

					local Mouse = LocalPlayer:GetMouse()

					local WheelDown, SlideDown = false, false
					local hue, saturation, value = 0, 0, 1

					local function toPolar(v)
						return math.atan2(v.y, v.x), v.magnitude
					end

					local function radToDeg(x)
						return ((x + math.pi) / (2 * math.pi)) * 360
					end

					local function degToRad(degrees)
						return degrees * (math.pi / 180)
					end

					local function hexToRGB(hex)
						hex = hex:gsub("#","")
						if #hex ~= 6 then return 0, 0, 0 end
						local r = tonumber(hex:sub(1, 2), 16) or 0
						local g = tonumber(hex:sub(3, 4), 16) or 0
						local b = tonumber(hex:sub(5, 6), 16) or 0
						return r, g, b
					end

					local function clampInput(value, min, max)
						local num = tonumber(value)
						if num then
							return math.clamp(num, min, max)
						end
						return min
					end

					local function update()
						local c = fromHSV(hue, saturation, value)
						colour.BackgroundColor3 = c
						colour.BackgroundTransparency = clampInput(modifierInputs.Alpha.Text, 0, 1)

						modifierInputs.Red.Text = tostring(math.floor(c.r * 255 + 0.5))
						modifierInputs.Green.Text = tostring(math.floor(c.g * 255 + 0.5))
						modifierInputs.Blue.Text = tostring(math.floor(c.b * 255 + 0.5))
						modifierInputs.Alpha.Text = clampInput(modifierInputs.Alpha.Text, 0, 1)

						local hexColor = string.format("#%02X%02X%02X", 
							math.floor(c.r * 255 + 0.5),
							math.floor(c.g * 255 + 0.5),
							math.floor(c.b * 255 + 0.5))
						modifierInputs.Hex.Text = hexColor
					end

					local function UpdateSlide(iX)
						local rY = iX - slider.AbsolutePosition.X
						local cY = math.clamp(rY, 0, slider.AbsoluteSize.X - slide.AbsoluteSize.X)
						slide.Position = udim2(0, cY, 0.5, 0)
						value = 1 - (cY / (slider.AbsoluteSize.X - slide.AbsoluteSize.X))
						update()
					end

					local function UpdateRing(iX, iY)
						local r = wheel.AbsoluteSize.x / 2
						local d = v2(iX, iY) - wheel.AbsolutePosition - wheel.AbsoluteSize / 2

						if d:Dot(d) > r * r then
							d = d.unit * r
						end

						ring.Position = udim2(0.5, d.x, 0.5, d.y)
						local phi, len = toPolar(d * v2(1, -1))
						hue, saturation = radToDeg(phi) / 360, math.clamp(len / r, 0, 1)
						slider.BackgroundColor3 = fromHSV(hue, saturation, 1)
						update()
					end

					local function UpdateSlideFromValue(value)
						local cY = (1 - value) * (slider.AbsoluteSize.X - slide.AbsoluteSize.X)
						slide.Position = UDim2.new(0, cY, 0.5, 0)
					end

					local function UpdateRingFromHSV(hue, saturation)
						local r = wheel.AbsoluteSize.X / 2
						local phi = degToRad(hue * 360)
						local len = saturation * r
						local x = len * math.cos(phi)
						local y = len * math.sin(phi)

						ring.Position = UDim2.new(0.5, -x, 0.5, y)
						slider.BackgroundColor3 = fromHSV(hue, saturation, 1)
					end

					local function updateFromRGB()
						local r = clampInput(modifierInputs.Red.Text, 0, 255)
						local g = clampInput(modifierInputs.Green.Text, 0, 255)
						local b = clampInput(modifierInputs.Blue.Text, 0, 255)
						modifierInputs.Red.Text = r
						modifierInputs.Green.Text = g
						modifierInputs.Blue.Text = b

						hue, saturation, value = Color3.fromRGB(r, g, b):ToHSV()

						UpdateSlideFromValue(value)
						UpdateRingFromHSV(hue, saturation)
						update()
					end

					local function updateFromHex()
						local hex = modifierInputs.Hex.Text
						local r, g, b = hexToRGB(hex)

						r = clampInput(r, 0, 255)
						g = clampInput(g, 0, 255)
						b = clampInput(b, 0, 255)

						modifierInputs.Red.Text = r
						modifierInputs.Green.Text = g
						modifierInputs.Blue.Text = b

						hue, saturation, value = Color3.fromRGB(r, g, b):ToHSV()
						UpdateSlideFromValue(value)
						UpdateRingFromHSV(hue, saturation)
						update()
					end

					local function updateFromSettings()
						local r = math.floor(ColorpickerFunctions.Color.R * 255 + 0.5)
						local g = math.floor(ColorpickerFunctions.Color.G * 255 + 0.5)
						local b = math.floor(ColorpickerFunctions.Color.B * 255 + 0.5)
						modifierInputs.Red.Text = r
						modifierInputs.Green.Text = g
						modifierInputs.Blue.Text = b
						modifierInputs.Alpha.Text = isAlpha and ColorpickerFunctions.Alpha or 0

						local hexColor = string.format("#%02X%02X%02X", r,g,b)
						modifierInputs.Hex.Text = hexColor

						hue, saturation, value = Color3.fromRGB(r, g, b):ToHSV()

						color1.BackgroundColor3 = ColorpickerFunctions.Color
						color1.BackgroundTransparency = isAlpha and ColorpickerFunctions.Alpha or 0

						colour.BackgroundColor3 = Color3.fromRGB(r,g,b)
						colour.BackgroundTransparency = isAlpha and ColorpickerFunctions.Alpha or 0

						UpdateSlideFromValue(value)
						UpdateRingFromHSV(hue, saturation)
					end

					wheel.InputBegan:Connect(function(input)
						if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
							WheelDown = true
							UpdateRing(Mouse.X, Mouse.Y)
						end
					end)

					slider.InputBegan:Connect(function(input)
						if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
							SlideDown = true
							UpdateSlide(Mouse.X)
						end
					end)

					slider.InputEnded:Connect(function(input)
						if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
							SlideDown = false
						end
					end)

					wheel.InputEnded:Connect(function(input)
						if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
							WheelDown = false
						end
					end)

					UserInputService.InputChanged:Connect(function(input)
						if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
							if SlideDown then
								UpdateSlide(Mouse.X)
							elseif WheelDown then
								UpdateRing(Mouse.X, Mouse.Y)
							end
						end
					end)

					local function onFocusEnter(instance)
						local placeholder = instance.Text
						instance.Text = ""
						instance.PlaceholderText = placeholder
					end

					modifierInputs.Hex.FocusLost:Connect(updateFromHex)
					modifierInputs.Red.FocusLost:Connect(updateFromRGB)
					modifierInputs.Green.FocusLost:Connect(updateFromRGB)
					modifierInputs.Blue.FocusLost:Connect(updateFromRGB)
					modifierInputs.Alpha.FocusLost:Connect(update)

					modifierInputs.Hex.Focused:Connect(function()
						onFocusEnter(modifierInputs.Hex)
					end)
					modifierInputs.Red.Focused:Connect(function()
						onFocusEnter(modifierInputs.Red)
					end)
					modifierInputs.Green.Focused:Connect(function()
						onFocusEnter(modifierInputs.Green)
					end)
					modifierInputs.Blue.Focused:Connect(function()
						onFocusEnter(modifierInputs.Blue)
					end)
					modifierInputs.Alpha.Focused:Connect(function()
						onFocusEnter(modifierInputs.Alpha)
					end)

					local function makeCanvas()
						local ColorPickerCanvas = Instance.new("CanvasGroup")
						ColorPickerCanvas.Name = "ColorPickerCanvas"
						ColorPickerCanvas.BackgroundTransparency = 1
						ColorPickerCanvas.BorderSizePixel = 0
						ColorPickerCanvas.Size = UDim2.fromScale(1, 1)
						ColorPickerCanvas.ZIndex = 5
						ColorPickerCanvas.GroupTransparency = 1
						ColorPickerCanvas.Parent = base
						ColorPickerCanvas.Visible = false
						return ColorPickerCanvas
					end

					local function transition(isIn)
						local canvas = makeCanvas()
						local tweenTransparency = isIn and 0 or 1
						local tweenScale = isIn and 1 or 0.95
						local stateTransparency = isIn and 1 or 0
						local tweenInfo = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
						local canvasTween = Tween(canvas, tweenInfo, { GroupTransparency = tweenTransparency })
						local scaleTween = Tween(promptUIScale, tweenInfo, { Scale = tweenScale })

						colorPicker.Visible = true
						colorPicker.Parent = canvas
						canvas.Visible = true
						canvas.GroupTransparency = stateTransparency
						canvasTween:Play()
						scaleTween:Play()
						canvasTween.Completed:Wait()

						if not isIn then
							colorPicker.Visible = false
							canvas.Visible = false
						end

						colorPicker.Parent = base
						canvas:Destroy()
					end

					local function colorpickerIn()
						transition(true)
					end

					local function colorpickerOut()
						transition(false)
					end

					interact.MouseButton1Click:Connect(colorpickerIn)

					cancel.MouseButton1Click:Connect(colorpickerOut)
					confirm.MouseButton1Click:Connect(function()
						colorpickerOut()
						local c = fromHSV(hue, saturation, value)
						ColorpickerFunctions.Color = Color3.fromRGB(c.r * 255, c.g * 255, c.b * 255)
						ColorpickerFunctions.Alpha = isAlpha and clampInput(modifierInputs.Alpha.Text, 0, 1)

						color1.BackgroundColor3 = ColorpickerFunctions.Color
						color1.BackgroundTransparency = isAlpha and ColorpickerFunctions.Alpha or 0

						colorC.BackgroundColor3 = ColorpickerFunctions.Color
						colorC.BackgroundTransparency = isAlpha and ColorpickerFunctions.Alpha or 0

						if ColorpickerFunctions.Settings.Callback then
							task.spawn(function()
								ColorpickerFunctions.Settings.Callback(ColorpickerFunctions.Color, isAlpha and ColorpickerFunctions.Alpha)
							end)
						end
					end)

					updateFromSettings()

					function ColorpickerFunctions:UpdateName(New)
						colorpickerName.Text = New
					end
					function ColorpickerFunctions:SetVisibility(State)
						colorpicker.Visible = State
					end

					function ColorpickerFunctions:SetColor(color3)
						ColorpickerFunctions.Color = color3
						colorC.BackgroundColor3 = color3

						local r = math.floor(ColorpickerFunctions.Color.R * 255 + 0.5)
						local g = math.floor(ColorpickerFunctions.Color.G * 255 + 0.5)
						local b = math.floor(ColorpickerFunctions.Color.B * 255 + 0.5)
						modifierInputs.Red.Text = r
						modifierInputs.Green.Text = g
						modifierInputs.Blue.Text = b

						local hexColor = string.format("#%02X%02X%02X", r,g,b)
						modifierInputs.Hex.Text = hexColor

						hue, saturation, value = Color3.fromRGB(r, g, b):ToHSV()

						color1.BackgroundColor3 = ColorpickerFunctions.Color
						colour.BackgroundColor3 = Color3.fromRGB(r,g,b)

						UpdateSlideFromValue(value)
						UpdateRingFromHSV(hue, saturation)

						if ColorpickerFunctions.Settings.Callback then
							task.spawn(function()
								ColorpickerFunctions.Settings.Callback(ColorpickerFunctions.Color, isAlpha and ColorpickerFunctions.Alpha)
							end)
						end
					end

					function ColorpickerFunctions:SetAlpha(alpha)
						ColorpickerFunctions.Alpha = alpha
						colorC.Transparency = alpha
						updateFromSettings()
					end

					if Flag then
						MacLib.Options[Flag] = ColorpickerFunctions
					end
					return ColorpickerFunctions
				end

				function SectionFunctions:Header(Settings, Flag)
					local HeaderFunctions = {Settings = Settings}

					local header = Instance.new("Frame")
					header.Name = "Header"
					header.AutomaticSize = Enum.AutomaticSize.Y
					header.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
					header.BackgroundTransparency = 1
					header.BorderColor3 = Color3.fromRGB(0, 0, 0)
					header.BorderSizePixel = 0
					header.LayoutOrder = 0
					header.Size = UDim2.fromScale(1, 0)
					header.Parent = section

					local uIPadding = Instance.new("UIPadding")
					uIPadding.Name = "UIPadding"
					uIPadding.PaddingBottom = UDim.new(0, 5)
					uIPadding.Parent = header

					local headerText = Instance.new("TextLabel")
					headerText.Name = "HeaderText"
					headerText.FontFace = Font.new(
						assets.interFont,
						Enum.FontWeight.Medium,
						Enum.FontStyle.Normal
					)
					headerText.RichText = true
					headerText.Text = HeaderFunctions.Settings.Text or HeaderFunctions.Settings.Name
					headerText.TextColor3 = Color3.fromRGB(255, 255, 255)
					headerText.TextSize = 16
					headerText.TextTransparency = 0.3
					headerText.TextWrapped = true
					headerText.TextXAlignment = Enum.TextXAlignment.Left
					headerText.AutomaticSize = Enum.AutomaticSize.Y
					headerText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					headerText.BackgroundTransparency = 1
					headerText.BorderColor3 = Color3.fromRGB(0, 0, 0)
					headerText.BorderSizePixel = 0
					headerText.Size = UDim2.fromScale(1, 0)
					headerText.Parent = header

					function HeaderFunctions:UpdateName(New)
						headerText.Text = New
					end
					function HeaderFunctions:SetVisibility(State)
						header.Visible = State
					end

					if Flag then
						MacLib.Options[Flag] = HeaderFunctions
					end
					return HeaderFunctions
				end

				function SectionFunctions:Label(Settings, Flag)
					local LabelFunctions = {Settings = Settings}

					local label = Instance.new("Frame")
					label.Name = "Label"
					label.AutomaticSize = Enum.AutomaticSize.Y
					label.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
					label.BackgroundTransparency = 1
					label.BorderColor3 = Color3.fromRGB(0, 0, 0)
					label.BorderSizePixel = 0
					label.Size = UDim2.new(1, 0, 0, 38)
					label.Parent = section

					local labelText = Instance.new("TextLabel")
					labelText.Name = "LabelText"
					labelText.FontFace = Font.new(assets.interFont)
					labelText.RichText = true
					labelText.Text = LabelFunctions.Settings.Text or LabelFunctions.Settings.Name -- Settings.Name Deprecated use Settings.Text
					labelText.TextColor3 = Color3.fromRGB(255, 255, 255)
					labelText.TextSize = 13
					labelText.TextTransparency = 0.5
					labelText.TextWrapped = true
					labelText.TextXAlignment = Enum.TextXAlignment.Left
					labelText.AutomaticSize = Enum.AutomaticSize.Y
					labelText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					labelText.BackgroundTransparency = 1
					labelText.BorderColor3 = Color3.fromRGB(0, 0, 0)
					labelText.BorderSizePixel = 0
					labelText.Size = UDim2.fromScale(1, 1)
					labelText.Parent = label

					function LabelFunctions:UpdateName(New)
						labelText.Text = New
					end
					function LabelFunctions:SetVisibility(State)
						label.Visible = State
					end

					if Flag then
						MacLib.Options[Flag] = LabelFunctions
					end
					return LabelFunctions
				end

				function SectionFunctions:SubLabel(Settings, Flag)
					local SubLabelFunctions = {Settings = Settings}

					local subLabel = Instance.new("Frame")
					subLabel.Name = "SubLabel"
					subLabel.AutomaticSize = Enum.AutomaticSize.Y
					subLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
					subLabel.BackgroundTransparency = 1
					subLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
					subLabel.BorderSizePixel = 0
					subLabel.Size = UDim2.new(1, 0, 0, 0)
					subLabel.Parent = section

					local subLabelText = Instance.new("TextLabel")
					subLabelText.Name = "SubLabelText"
					subLabelText.FontFace = Font.new(assets.interFont)
					subLabelText.RichText = true
					subLabelText.Text = SubLabelFunctions.Settings.Text or SubLabelFunctions.Settings.Name -- Settings.Name Deprecated use Settings.Text
					subLabelText.TextColor3 = Color3.fromRGB(255, 255, 255)
					subLabelText.TextSize = 12
					subLabelText.TextTransparency = 0.7
					subLabelText.TextWrapped = true
					subLabelText.TextXAlignment = Enum.TextXAlignment.Left
					subLabelText.AutomaticSize = Enum.AutomaticSize.Y
					subLabelText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					subLabelText.BackgroundTransparency = 1
					subLabelText.BorderColor3 = Color3.fromRGB(0, 0, 0)
					subLabelText.BorderSizePixel = 0
					subLabelText.Size = UDim2.fromScale(1, 1)
					subLabelText.Parent = subLabel

					function SubLabelFunctions:UpdateName(New)
						subLabelText.Text = New
					end
					function SubLabelFunctions:SetVisibility(State)
						subLabel.Visible = State
					end

					if Flag then
						MacLib.Options[Flag] = SubLabelFunctions
					end
					return SubLabelFunctions
				end

				function SectionFunctions:Paragraph(Settings, Flag)
					local ParagraphFunctions = {Settings = Settings}

					local paragraph = Instance.new("Frame")
					paragraph.Name = "Paragraph"
					paragraph.AutomaticSize = Enum.AutomaticSize.Y
					paragraph.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
					paragraph.BackgroundTransparency = 1
					paragraph.BorderColor3 = Color3.fromRGB(0, 0, 0)
					paragraph.BorderSizePixel = 0
					paragraph.Size = UDim2.new(1, 0, 0, 38)
					paragraph.Parent = section

					local paragraphHeader = Instance.new("TextLabel")
					paragraphHeader.Name = "ParagraphHeader"
					paragraphHeader.FontFace = Font.new(
						assets.interFont,
						Enum.FontWeight.Medium,
						Enum.FontStyle.Normal
					)
					paragraphHeader.RichText = true
					paragraphHeader.Text = ParagraphFunctions.Settings.Header
					paragraphHeader.TextColor3 = Color3.fromRGB(255, 255, 255)
					paragraphHeader.TextSize = 15
					paragraphHeader.TextTransparency = 0.4
					paragraphHeader.TextWrapped = true
					paragraphHeader.TextXAlignment = Enum.TextXAlignment.Left
					paragraphHeader.AutomaticSize = Enum.AutomaticSize.Y
					paragraphHeader.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					paragraphHeader.BackgroundTransparency = 1
					paragraphHeader.BorderColor3 = Color3.fromRGB(0, 0, 0)
					paragraphHeader.BorderSizePixel = 0
					paragraphHeader.Size = UDim2.fromScale(1, 0)
					paragraphHeader.Parent = paragraph

					local uIListLayout = Instance.new("UIListLayout")
					uIListLayout.Name = "UIListLayout"
					uIListLayout.Padding = UDim.new(0, 5)
					uIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
					uIListLayout.Parent = paragraph

					local paragraphBody = Instance.new("TextLabel")
					paragraphBody.Name = "ParagraphBody"
					paragraphBody.FontFace = Font.new(assets.interFont)
					paragraphBody.RichText = true
					paragraphBody.Text = ParagraphFunctions.Settings.Body
					paragraphBody.TextColor3 = Color3.fromRGB(255, 255, 255)
					paragraphBody.TextSize = 13
					paragraphBody.TextTransparency = 0.5
					paragraphBody.TextWrapped = true
					paragraphBody.TextXAlignment = Enum.TextXAlignment.Left
					paragraphBody.AutomaticSize = Enum.AutomaticSize.Y
					paragraphBody.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					paragraphBody.BackgroundTransparency = 1
					paragraphBody.BorderColor3 = Color3.fromRGB(0, 0, 0)
					paragraphBody.BorderSizePixel = 0
					paragraphBody.LayoutOrder = 1
					paragraphBody.Size = UDim2.fromScale(1, 0)
					paragraphBody.Parent = paragraph

					function ParagraphFunctions:UpdateHeader(New)
						paragraphHeader.Text = New
					end
					function ParagraphFunctions:UpdateBody(New)
						paragraphBody.Text = New
					end
					function ParagraphFunctions:SetVisibility(State)
						paragraph.Visible = State
					end

					if Flag then
						MacLib.Options[Flag] = ParagraphFunctions
					end
					return ParagraphFunctions
				end

				function SectionFunctions:Divider()
					local DividerFunctions = {}

					local divider = Instance.new("Frame")
					divider.Name = "Divider"
					divider.AnchorPoint = Vector2.new(0, 1)
					divider.AutomaticSize = Enum.AutomaticSize.Y
					divider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					divider.BackgroundTransparency = 1
					divider.BorderColor3 = Color3.fromRGB(0, 0, 0)
					divider.BorderSizePixel = 0
					divider.Position = UDim2.fromScale(0, 1)
					divider.Size = UDim2.new(1, 0, 0, 1)
					divider.Parent = section

					local uIPadding = Instance.new("UIPadding")
					uIPadding.Name = "UIPadding"
					uIPadding.PaddingBottom = UDim.new(0, 8)
					uIPadding.PaddingTop = UDim.new(0, 8)
					uIPadding.Parent = divider

					local uIListLayout = Instance.new("UIListLayout")
					uIListLayout.Name = "UIListLayout"
					uIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
					uIListLayout.Parent = divider

					local line = Instance.new("Frame")
					line.Name = "Line"
					line.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					line.BackgroundTransparency = 0.9
					line.BorderColor3 = Color3.fromRGB(0, 0, 0)
					line.BorderSizePixel = 0
					line.Size = UDim2.new(1, 0, 0, 1)
					line.Parent = divider

					function DividerFunctions:Remove()
						divider:Destroy()
					end
					function DividerFunctions:SetVisibility(State)
						divider.Visible = State
					end

					return DividerFunctions
				end

				function SectionFunctions:Spacer()
					local SpacerFunctions = {}

					local spacer = Instance.new("Frame")
					spacer.Name = "Spacer"
					spacer.AnchorPoint = Vector2.new(0, 1)
					spacer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
					spacer.BackgroundTransparency = 1
					spacer.BorderColor3 = Color3.fromRGB(0, 0, 0)
					spacer.BorderSizePixel = 0
					spacer.Position = UDim2.fromScale(0, 1)
					spacer.Parent = section

					function SpacerFunctions:Remove()
						spacer:Destroy()
					end
					function SpacerFunctions:SetVisibility(State)
						spacer.Visible = State
					end

					return SpacerFunctions
				end

				return SectionFunctions
			end

			local function SelectCurrentTab()
				local easetime = 0.15

				if currentTabInstance then
					currentTabInstance.Parent = nil
				end

				for i, tabInfo in pairs(tabs) do
					Tween(i, TweenInfo.new(easetime, Enum.EasingStyle.Sine), {
						BackgroundTransparency = (i == tabSwitcher and 0.98 or 1)
					}):Play()

					if tabInfo.tabStroke then
						Tween(tabInfo.tabStroke, TweenInfo.new(easetime, Enum.EasingStyle.Sine), {
							Transparency = (i == tabSwitcher and 0.95 or 1)
						}):Play()
					end
					if tabInfo.switcherImage then
						Tween(tabInfo.switcherImage, TweenInfo.new(easetime, Enum.EasingStyle.Sine), {
							ImageTransparency = (i == tabSwitcher and 0.1 or 0.5)
						}):Play()
					end
					if tabInfo.switcherName then
						Tween(tabInfo.switcherName, TweenInfo.new(easetime, Enum.EasingStyle.Sine), {
							TextTransparency = (i == tabSwitcher and 0.1 or 0.5)
						}):Play()
					end
				end

				tabs[tabSwitcher].tabContent.Parent = content
				currentTabInstance = tabs[tabSwitcher].tabContent
				currentTab.Text = Settings.Name
			end

			tabSwitcher.MouseButton1Click:Connect(function()
				SelectCurrentTab()
			end)

			function TabFunctions:Select()
				SelectCurrentTab()
			end

			function TabFunctions:InsertConfigSection(Side)
				local configSection = TabFunctions:Section({ Side = "Left" })

				if isStudio then
					configSection:Label({Text = "Config system unavailable. (Environment isStudio)"})
					return "Config system unavailable." 
				end

				local inputPath = nil
				local selectedConfig = nil

				configSection:Input({
					Name = "Config Name",
					Placeholder = "Name",
					AcceptedCharacters = "All",
					Callback = function(input)
						inputPath = input
					end,
				})

				local configSelection = configSection:Dropdown({
					Name = "Select Config",
					Multi = false,
					Required = false,
					Options = MacLib:RefreshConfigList(),
					Callback = function(Value)
						selectedConfig = Value
					end,
				})

				configSection:Button({
					Name = "Create Config",
					Callback = function()
						if not inputPath or string.gsub(inputPath, " ", "") == "" then
							WindowFunctions:Notify({
								Title = "Interface",
								Description = "Config name cannot be empty."
							})
							return
						end

						local success, returned = MacLib:SaveConfig(inputPath)
						if not success then
							WindowFunctions:Notify({
								Title = "Interface",
								Description = "Unable to save config, return error: " .. returned
							})
						end

						WindowFunctions:Notify({
							Title = "Interface",
							Description = string.format("Created config %q", inputPath),
						})

						configSelection:ClearOptions()
						configSelection:InsertOptions(MacLib:RefreshConfigList())
					end,
				})

				configSection:Button({
					Name = "Load Config",
					Callback = function()
						local success, returned = MacLib:LoadConfig(configSelection.Value)
						if not success then
							WindowFunctions:Notify({
								Title = "Interface",
								Description = "Unable to load config, return error: " .. returned
							})
							return
						end

						WindowFunctions:Notify({
							Title = "Interface",
							Description = string.format("Loaded config %q", configSelection.Value),
						})
					end,
				})

				configSection:Button({
					Name = "Overwrite Config",
					Callback = function()
						local success, returned = MacLib:SaveConfig(configSelection.Value)
						if not success then
							WindowFunctions:Notify({
								Title = "Interface",
								Description = "Unable to overwrite config, return error: " .. returned
							})
							return
						end

						WindowFunctions:Notify({
							Title = "Interface",
							Description = string.format("Overwrote config %q", configSelection.Value),
						})
					end,
				})

				configSection:Button({
					Name = "Refresh Config List",
					Callback = function()
						configSelection:ClearOptions()
						configSelection:InsertOptions(MacLib:RefreshConfigList())
					end,
				})

				local autoloadLabel

				configSection:Button({
					Name = "Set as autoload",
					Callback = function()
						local name = configSelection.Value
						writefile(MacLib.Folder .. "/settings/autoload.txt", name)
						autoloadLabel:UpdateName("Autoload config: " .. name)
						WindowFunctions:Notify({
							Title = "Interface",
							Description = string.format("Set %q as autoload", name),
						})
					end,
				})

				autoloadLabel = configSection:Label({Text = "Autoload config: None"})

				if isfile(MacLib.Folder .. "/settings/autoload.txt") then
					local name = readfile(MacLib.Folder .. "/settings/autoload.txt")
					autoloadLabel:UpdateName("Autoload config: " .. name)
				end
			end

			tabs[tabSwitcher] = {
				tabContent = elements1,
				tabStroke = tabSwitcherUIStroke,
				switcherImage = tabImage,
				switcherName = tabSwitcherName,
			}

			return TabFunctions
		end

		return SectionFunctions
	end

	function WindowFunctions:Notify(Settings)
		local NotificationFunctions = {}

		local notification = Instance.new("Frame")
		notification.Name = "Notification"
		notification.AnchorPoint = Vector2.new(0.5, 0.5)
		notification.AutomaticSize = Enum.AutomaticSize.Y
		notification.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
		notification.BorderColor3 = Color3.fromRGB(0, 0, 0)
		notification.BorderSizePixel = 0
		notification.Position = UDim2.fromScale(0.5, 0.5)
		notification.Size = UDim2.fromOffset(Settings.SizeX or 250, 0)

		notification.Parent = notifications

		local notificationUIStroke = Instance.new("UIStroke")
		notificationUIStroke.Name = "NotificationUIStroke"
		notificationUIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		notificationUIStroke.Color = Color3.fromRGB(255, 255, 255)
		notificationUIStroke.Transparency = 0.9
		notificationUIStroke.Parent = notification

		local notificationUICorner = Instance.new("UICorner")
		notificationUICorner.Name = "NotificationUICorner"
		notificationUICorner.CornerRadius = UDim.new(0, 10)
		notificationUICorner.Parent = notification

		local notificationUIScale = Instance.new("UIScale")
		notificationUIScale.Name = "NotificationUIScale"
		notificationUIScale.Parent = notification
		notificationUIScale.Scale = 0

		local notificationInformation = Instance.new("Frame")
		notificationInformation.Name = "NotificationInformation"
		notificationInformation.AutomaticSize = Enum.AutomaticSize.Y
		notificationInformation.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		notificationInformation.BackgroundTransparency = 1
		notificationInformation.BorderColor3 = Color3.fromRGB(0, 0, 0)
		notificationInformation.BorderSizePixel = 0
		notificationInformation.Size = UDim2.fromScale(1, 1)

		local notificationTitle = Instance.new("TextLabel")
		notificationTitle.Name = "NotificationTitle"
		notificationTitle.FontFace = Font.new(
			assets.interFont,
			Enum.FontWeight.SemiBold,
			Enum.FontStyle.Normal
		)
		notificationTitle.RichText = true
		notificationTitle.Text = Settings.Title
		notificationTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
		notificationTitle.TextSize = 13
		notificationTitle.TextTransparency = 0.2
		notificationTitle.TextTruncate = Enum.TextTruncate.SplitWord
		notificationTitle.TextXAlignment = Enum.TextXAlignment.Left
		notificationTitle.TextYAlignment = Enum.TextYAlignment.Top
		notificationTitle.AutomaticSize = Enum.AutomaticSize.XY
		notificationTitle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		notificationTitle.BackgroundTransparency = 1
		notificationTitle.BorderColor3 = Color3.fromRGB(0, 0, 0)
		notificationTitle.BorderSizePixel = 0
		notificationTitle.Size = UDim2.new(1, -12, 0, 0)

		local notificationTitleUIPadding = Instance.new("UIPadding")
		notificationTitleUIPadding.Name = "NotificationTitleUIPadding"
		notificationTitleUIPadding.PaddingRight = UDim.new(0, 25)
		notificationTitleUIPadding.Parent = notificationTitle

		notificationTitle.Parent = notificationInformation

		local notificationDescription = Instance.new("TextLabel")
		notificationDescription.Name = "NotificationDescription"
		notificationDescription.FontFace = Font.new(
			assets.interFont,
			Enum.FontWeight.Medium,
			Enum.FontStyle.Normal
		)
		notificationDescription.Text = Settings.Description
		notificationDescription.TextColor3 = Color3.fromRGB(255, 255, 255)
		notificationDescription.TextSize = 11
		notificationDescription.TextTransparency = 0.5
		notificationDescription.TextWrapped = true
		notificationDescription.RichText = true
		notificationDescription.TextXAlignment = Enum.TextXAlignment.Left
		notificationDescription.TextYAlignment = Enum.TextYAlignment.Top
		notificationDescription.AutomaticSize = Enum.AutomaticSize.XY
		notificationDescription.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		notificationDescription.BackgroundTransparency = 1
		notificationDescription.BorderColor3 = Color3.fromRGB(0, 0, 0)
		notificationDescription.BorderSizePixel = 0
		notificationDescription.Size = UDim2.new(1, -12, 0, 0)

		local notificationDescriptionUIPadding = Instance.new("UIPadding")
		notificationDescriptionUIPadding.Name = "NotificationDescriptionUIPadding"
		notificationDescriptionUIPadding.PaddingRight = UDim.new(0, 25)
		notificationDescriptionUIPadding.PaddingTop = UDim.new(0, 17)
		notificationDescriptionUIPadding.Parent = notificationDescription

		notificationDescription.Parent = notificationInformation

		local notificationUIPadding = Instance.new("UIPadding")
		notificationUIPadding.Name = "NotificationUIPadding"
		notificationUIPadding.PaddingBottom = UDim.new(0, 12)
		notificationUIPadding.PaddingLeft = UDim.new(0, 10)
		notificationUIPadding.PaddingRight = UDim.new(0, 10)
		notificationUIPadding.PaddingTop = UDim.new(0, 10)
		notificationUIPadding.Parent = notificationInformation

		notificationInformation.Parent = notification

		local notificationControls = Instance.new("Frame")
		notificationControls.Name = "NotificationControls"
		notificationControls.AutomaticSize = Enum.AutomaticSize.Y
		notificationControls.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		notificationControls.BackgroundTransparency = 1
		notificationControls.BorderColor3 = Color3.fromRGB(0, 0, 0)
		notificationControls.BorderSizePixel = 0
		notificationControls.Size = UDim2.fromScale(1, 1)

		local interactable = Instance.new("TextButton")
		interactable.Name = "Interactable"
		interactable.FontFace = Font.new(assets.interFont)
		interactable.Text = "✓"
		interactable.TextColor3 = Color3.fromRGB(255, 255, 255)
		interactable.TextSize = 17
		interactable.TextTransparency = 0.2
		interactable.AnchorPoint = Vector2.new(1, 0.5)
		interactable.AutomaticSize = Enum.AutomaticSize.XY
		interactable.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		interactable.BackgroundTransparency = 1
		interactable.BorderColor3 = Color3.fromRGB(0, 0, 0)
		interactable.BorderSizePixel = 0
		interactable.LayoutOrder = 1
		interactable.Position = UDim2.fromScale(1, 0.5)
		interactable.Parent = notificationControls

		local uIPadding = Instance.new("UIPadding")
		uIPadding.Name = "UIPadding"
		uIPadding.PaddingBottom = UDim.new(0, 6)
		uIPadding.PaddingRight = UDim.new(0, 13)
		uIPadding.PaddingTop = UDim.new(0, 6)
		uIPadding.Parent = notificationControls

		notificationControls.Parent = notification

		local tweens = {
			In = Tween(notificationUIScale, TweenInfo.new(0.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
				Scale = Settings.Scale or 1
			}),
			Out = Tween(notificationUIScale, TweenInfo.new(0.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
				Scale = 0
			}),
		}

		local styles = {
			None = function() interactable:Destroy() end,
			Confirm = function() interactable.Text = "✓" end,
			Cancel = function() interactable.Text = "✗" end
		}

		local style = styles[Settings.Style] or function() interactable:Destroy() end
		style()

		if interactable then
			interactable.MouseButton1Click:Connect(function()
				NotificationFunctions:Cancel()
				if Settings.Callback then
					task.spawn(Settings.Callback)
				end
			end)
		end

		local AnimateNotification = task.spawn(function()
			tweens.In:Play()

			Settings.Lifetime = Settings.Lifetime or 3

			if Settings.Lifetime ~= 0 then
				task.wait(Settings.Lifetime)

				local out = tweens.Out
				out:Play()
				out.Completed:Wait()
				notification:Destroy()
			end
		end)

		function NotificationFunctions:UpdateTitle(New)
			notificationTitle.Text = New
		end

		function NotificationFunctions:UpdateDescription(New)
			notificationDescription.Text = New
		end

		function NotificationFunctions:Resize(X)
			local targ = X or 250
			notification.Size = UDim2.fromOffset(targ, 0)
		end

		function NotificationFunctions:Cancel()
			task.cancel(AnimateNotification)

			local out = tweens.Out
			out:Play()
			out.Completed:Wait()
			notification:Destroy()
		end

		return NotificationFunctions
	end

	function WindowFunctions:Dialog(Settings)
		local DialogFunctions = {}

		local dialogCanvas = Instance.new("CanvasGroup")
		dialogCanvas.Name = "DialogCanvas"
		dialogCanvas.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		dialogCanvas.BackgroundTransparency = 1
		dialogCanvas.BorderColor3 = Color3.fromRGB(0, 0, 0)
		dialogCanvas.BorderSizePixel = 0
		dialogCanvas.Size = UDim2.fromScale(1, 1)
		dialogCanvas.GroupTransparency = 1
		dialogCanvas.Parent = base

		local dialog = Instance.new("Frame")
		dialog.Name = "Dialog"
		dialog.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		dialog.BackgroundTransparency = 0.5
		dialog.BorderColor3 = Color3.fromRGB(0, 0, 0)
		dialog.BorderSizePixel = 0
		dialog.Size = UDim2.fromScale(1, 1)

		local dialogUICorner = Instance.new("UICorner")
		dialogUICorner.Name = "BaseUICorner"
		dialogUICorner.CornerRadius = UDim.new(0, 10)
		dialogUICorner.Parent = dialog

		local prompt = Instance.new("Frame")
		prompt.Name = "Prompt"
		prompt.AnchorPoint = Vector2.new(0.5, 0.5)
		prompt.AutomaticSize = Enum.AutomaticSize.Y
		prompt.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
		prompt.BorderColor3 = Color3.fromRGB(0, 0, 0)
		prompt.BorderSizePixel = 0
		prompt.Position = UDim2.fromScale(0.5, 0.5)
		prompt.Size = UDim2.fromOffset(280, 0)

		local promptUIScale = Instance.new("UIScale")
		promptUIScale.Name = "BaseUIScale"
		promptUIScale.Parent = prompt
		promptUIScale.Scale = 0.95

		local globalSettingsUIStroke = Instance.new("UIStroke")
		globalSettingsUIStroke.Name = "GlobalSettingsUIStroke"
		globalSettingsUIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		globalSettingsUIStroke.Color = Color3.fromRGB(255, 255, 255)
		globalSettingsUIStroke.Transparency = 0.9
		globalSettingsUIStroke.Parent = prompt

		local globalSettingsUICorner = Instance.new("UICorner")
		globalSettingsUICorner.Name = "GlobalSettingsUICorner"
		globalSettingsUICorner.CornerRadius = UDim.new(0, 10)
		globalSettingsUICorner.Parent = prompt

		local globalSettingsUIPadding = Instance.new("UIPadding")
		globalSettingsUIPadding.Name = "GlobalSettingsUIPadding"
		globalSettingsUIPadding.PaddingBottom = UDim.new(0, 20)
		globalSettingsUIPadding.PaddingLeft = UDim.new(0, 20)
		globalSettingsUIPadding.PaddingRight = UDim.new(0, 20)
		globalSettingsUIPadding.PaddingTop = UDim.new(0, 20)
		globalSettingsUIPadding.Parent = prompt

		local paragraph = Instance.new("Frame")
		paragraph.Name = "Paragraph"
		paragraph.AutomaticSize = Enum.AutomaticSize.Y
		paragraph.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		paragraph.BackgroundTransparency = 1
		paragraph.BorderColor3 = Color3.fromRGB(0, 0, 0)
		paragraph.BorderSizePixel = 0
		paragraph.Size = UDim2.new(1, 0, 0, 38)

		local paragraphHeader = Instance.new("TextLabel")
		paragraphHeader.Name = "ParagraphHeader"
		paragraphHeader.FontFace = Font.new(
			assets.interFont,
			Enum.FontWeight.Medium,
			Enum.FontStyle.Normal
		)
		paragraphHeader.RichText = true
		paragraphHeader.Text = Settings.Title
		paragraphHeader.TextColor3 = Color3.fromRGB(255, 255, 255)
		paragraphHeader.TextSize = 18
		paragraphHeader.TextTransparency = 0.4
		paragraphHeader.TextWrapped = true
		paragraphHeader.AutomaticSize = Enum.AutomaticSize.Y
		paragraphHeader.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		paragraphHeader.BackgroundTransparency = 1
		paragraphHeader.BorderColor3 = Color3.fromRGB(0, 0, 0)
		paragraphHeader.BorderSizePixel = 0
		paragraphHeader.Size = UDim2.fromScale(1, 0)
		paragraphHeader.Parent = paragraph

		local uIListLayout = Instance.new("UIListLayout")
		uIListLayout.Name = "UIListLayout"
		uIListLayout.Padding = UDim.new(0, 15)
		uIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		uIListLayout.Parent = paragraph

		local paragraphBody = Instance.new("TextLabel")
		paragraphBody.Name = "ParagraphBody"
		paragraphBody.FontFace = Font.new(assets.interFont)
		paragraphBody.RichText = true
		paragraphBody.Text = Settings.Description
		paragraphBody.TextColor3 = Color3.fromRGB(255, 255, 255)
		paragraphBody.TextSize = 14
		paragraphBody.TextTransparency = 0.5
		paragraphBody.TextWrapped = true
		paragraphBody.AutomaticSize = Enum.AutomaticSize.Y
		paragraphBody.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		paragraphBody.BackgroundTransparency = 1
		paragraphBody.BorderColor3 = Color3.fromRGB(0, 0, 0)
		paragraphBody.BorderSizePixel = 0
		paragraphBody.LayoutOrder = 1
		paragraphBody.Size = UDim2.fromScale(1, 0)
		paragraphBody.Parent = paragraph

		paragraph.Parent = prompt

		local interactions = Instance.new("Frame")
		interactions.Name = "Interactions"
		interactions.AutomaticSize = Enum.AutomaticSize.Y
		interactions.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		interactions.BackgroundTransparency = 1
		interactions.BorderColor3 = Color3.fromRGB(0, 0, 0)
		interactions.BorderSizePixel = 0
		interactions.LayoutOrder = 1
		interactions.Size = UDim2.fromScale(1, 0)

		local uIListLayout1 = Instance.new("UIListLayout")
		uIListLayout1.Name = "UIListLayout"
		uIListLayout1.Padding = UDim.new(0, 10)
		uIListLayout1.SortOrder = Enum.SortOrder.LayoutOrder
		uIListLayout1.Parent = interactions

		local uIPadding = Instance.new("UIPadding")
		uIPadding.Name = "UIPadding"
		uIPadding.PaddingTop = UDim.new(0, 20)
		uIPadding.Parent = interactions

		interactions.Parent = prompt

		local uIListLayout2 = Instance.new("UIListLayout")
		uIListLayout2.Name = "UIListLayout"
		uIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
		uIListLayout2.Parent = prompt

		prompt.Parent = dialog

		dialog.Parent = dialogCanvas

		local canvasIn = Tween(dialogCanvas, TweenInfo.new(0.1, Enum.EasingStyle.Sine), { GroupTransparency = 0 })
		local canvasOut = Tween(dialogCanvas, TweenInfo.new(0.1, Enum.EasingStyle.Sine), { GroupTransparency = 1 })

		local scaleIn = Tween(promptUIScale, TweenInfo.new(0.1, Enum.EasingStyle.Sine), { Scale = 1 })
		local scaleOut = Tween(promptUIScale, TweenInfo.new(0.1, Enum.EasingStyle.Sine), { Scale = 0.95 })

		local function dialogIn()
			canvasIn:Play()
			scaleIn:Play()
			canvasIn.Completed:Wait()
			dialog.Parent = base
		end

		local function dialogOut()
			if not dialog.Parent then return end
			dialog.Parent = dialogCanvas
			canvasOut:Play()
			scaleOut:Play()
			canvasOut.Completed:Wait()
			dialogCanvas:Destroy()
		end

		for _, v in pairs(Settings.Buttons) do
			local button = Instance.new("TextButton")
			button.Name = "Button"
			button.FontFace = Font.new(assets.interFont)
			button.Text = v.Name
			button.TextColor3 = Color3.fromRGB(255, 255, 255)
			button.TextSize = 15
			button.TextTransparency = 0.5
			button.TextTruncate = Enum.TextTruncate.AtEnd
			button.AutoButtonColor = false
			button.AutomaticSize = Enum.AutomaticSize.Y
			button.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
			button.BorderColor3 = Color3.fromRGB(0, 0, 0)
			button.BorderSizePixel = 0
			button.Size = UDim2.fromScale(1, 0)

			local uIPadding1 = Instance.new("UIPadding")
			uIPadding1.Name = "UIPadding"
			uIPadding1.PaddingBottom = UDim.new(0, 9)
			uIPadding1.PaddingLeft = UDim.new(0, 10)
			uIPadding1.PaddingRight = UDim.new(0, 10)
			uIPadding1.PaddingTop = UDim.new(0, 9)
			uIPadding1.Parent = button

			local baseUICorner1 = Instance.new("UICorner")
			baseUICorner1.Name = "BaseUICorner"
			baseUICorner1.CornerRadius = UDim.new(0, 10)
			baseUICorner1.Parent = button

			button.Parent = interactions

			local TweenSettings = {
				DefaultTransparency = 0,
				DefaultTransparency2 = 0.5,
				HoverTransparency = 0.3,
				HoverTransparency2 = 0.6,

				EasingStyle = Enum.EasingStyle.Sine
			}

			local function ChangeState(State)
				if State == "Idle" then
					Tween(button, TweenInfo.new(0.2, TweenSettings.EasingStyle), {
						BackgroundTransparency = TweenSettings.DefaultTransparency,
						TextTransparency = TweenSettings.DefaultTransparency2
					}):Play()
				elseif State == "Hover" then
					Tween(button, TweenInfo.new(0.2, TweenSettings.EasingStyle), {
						BackgroundTransparency = TweenSettings.HoverTransparency,
						TextTransparency = TweenSettings.HoverTransparency2
					}):Play()
				end
			end

			button.MouseButton1Click:Connect(function()
				if dialogCanvas.GroupTransparency ~= 0 then return end
				if v.Callback then
					v.Callback()
				end

				dialogOut()
			end)

			button.MouseEnter:Connect(function()
				ChangeState("Hover")
			end)
			button.MouseLeave:Connect(function()
				ChangeState("Idle")
			end)
		end

		dialogIn()

		function DialogFunctions:UpdateTitle(New)
			paragraphHeader.Text = New
		end
		function DialogFunctions:UpdateDescription(New)
			paragraphBody.Text = New
		end

		function DialogFunctions:Cancel()
			dialogOut()
		end

		return DialogFunctions
	end

	function WindowFunctions:SetNotificationsState(State)
		notifications.Visible = State
	end

	function WindowFunctions:GetNotificationsState(State)
		return notifications.Visible
	end

	local bubble, minimized

	function WindowFunctions:SetState(State)
		windowState = State
		base.Visible = State
		if bubble then
			minimized = not State
			bubble.Visible = not State
		end
	end

	function WindowFunctions:GetState()
		return windowState
	end

	local onUnloadCallback

	function WindowFunctions:Unload()
		if onUnloadCallback then
			onUnloadCallback()  
		end
		macLib:Destroy()
		unloaded = true
	end

	function WindowFunctions.onUnloaded(callback)
		onUnloadCallback = callback
	end

	local MenuKeybind = Settings.Keybind or Enum.KeyCode.RightControl
	minimized = false

	-- Compact draggable bubble shown while the full MacLib window is collapsed.
	bubble = Instance.new("TextButton")
	bubble.Name = "MacLibRestoreBubble"
	bubble.Size = UDim2.fromOffset(48, 48)
	bubble.Position = UDim2.new(0, 24, 0.5, -24)
	bubble.BackgroundColor3 = Color3.fromRGB(25, 25, 29)
	bubble.BackgroundTransparency = 0.08
	bubble.BorderSizePixel = 0
	bubble.Text = "MENU"
	bubble.TextColor3 = Color3.fromRGB(255, 255, 255)
	bubble.TextSize = 12
	bubble.Font = Enum.Font.GothamSemibold
	bubble.AutoButtonColor = true
	bubble.Visible = false
	bubble.Active = true
	bubble.ZIndex = 1000
	bubble.Parent = macLib
	local bubbleCorner = Instance.new("UICorner")
	bubbleCorner.CornerRadius = UDim.new(1, 0)
	bubbleCorner.Parent = bubble
	local bubbleStroke = Instance.new("UIStroke")
	bubbleStroke.Color = Color3.fromRGB(255, 255, 255)
	bubbleStroke.Transparency = 0.55
	bubbleStroke.Thickness = 1.25
	bubbleStroke.Parent = bubble

	local function SetMinimized(state)
		minimized = state
		base.Visible = not state
		bubble.Visible = state
		windowState = not state
	end

	local function ToggleMenu()
		SetMinimized(not minimized)
	end

	-- Drag the bubble with mouse or touch; a click restores the window.
	local bubbleDragging = false
	local bubbleMoved = false
	local bubbleDragStart, bubbleStartPos
	bubble.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			bubbleDragging = true
			bubbleMoved = false
			bubbleDragStart = input.Position
			bubbleStartPos = bubble.Position
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if bubbleDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - bubbleDragStart
			if math.abs(delta.X) + math.abs(delta.Y) > 6 then bubbleMoved = true end
			if bubbleMoved then bubble.Position = UDim2.new(bubbleStartPos.X.Scale, bubbleStartPos.X.Offset + delta.X, bubbleStartPos.Y.Scale, bubbleStartPos.Y.Offset + delta.Y)
			end
		end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			bubbleDragging = false
		end
	end)
	bubble.MouseButton1Click:Connect(function()
		if minimized and not bubbleMoved then SetMinimized(false) end
	end)

	UserInputService.InputBegan:Connect(function(inp, gpe)
		if gpe then return end
		if inp.UserInputType == Enum.UserInputType.Keyboard and inp.KeyCode == MenuKeybind then
			ToggleMenu()
		end
	end)

	-- The transparent Interact button sits above the minus glyph and receives the tap/click.
	-- Bind both surfaces so minimize works with mouse and touch.
	local function minimizeWindow()
		if not minimized then SetMinimized(true) end
	end
	interact.Activated:Connect(minimizeWindow)
	interact.MouseButton1Click:Connect(minimizeWindow)
	moveIcon.Activated:Connect(minimizeWindow)
	moveIcon.MouseButton1Click:Connect(minimizeWindow)
	-- InputBegan is a fallback for touch devices where Activated may not fire on nested controls.
	interact.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
			minimizeWindow()
		end
	end)
	exit.MouseButton1Click:Connect(function()
		WindowFunctions:Dialog({
			Title = Settings.Title,
			Description = "Are you sure you want to exit the menu? You will lose any unsaved configurations.",
			Buttons = {
				{
					Name = "Confirm",
					Callback = function()
						WindowFunctions:Unload()
					end,
				},
				{
					Name = "Cancel"
				}
			}
		})
	end)

	function WindowFunctions:SetKeybind(Keycode)
		MenuKeybind = Keycode
	end

	function WindowFunctions:SetAcrylicBlurState(State)
		acrylicBlur = State
		base.BackgroundTransparency = State and 0.05 or 0
	end

	function WindowFunctions:GetAcrylicBlurState()
		return acrylicBlur
	end

	local function _SetUserInfoState(State)
		if State then
			headshot.Image = (isReady and headshotImage) or "rbxassetid://0"
			username.Text = "@" .. LocalPlayer.Name
			displayName.Text = LocalPlayer.DisplayName
		else
			headshot.Image = assets.userInfoBlurred
			local nameLength = #LocalPlayer.Name
			local displayNameLength = #LocalPlayer.DisplayName
			username.Text = "@" .. string.rep(".", nameLength)
			displayName.Text = string.rep(".", displayNameLength)
		end
	end

	local showUserInfo
	if Settings.ShowUserInfo ~= nil then
		showUserInfo = Settings.ShowUserInfo
	else
		showUserInfo = true
	end

	_SetUserInfoState(showUserInfo)

	function WindowFunctions:SetUserInfoState(State)
		_SetUserInfoState(State)
	end
	function WindowFunctions:GetUserInfoState(State)
		return showUserInfo
	end

	function WindowFunctions:SetSize(Size)
		base.Size = Size
	end
	function WindowFunctions:GetSize(Size)
		return base.Size
	end

	function WindowFunctions:SetScale(Scale)
		baseUIScale.Scale = Scale
	end
	function WindowFunctions:GetScale()
		return baseUIScale.Scale
	end

	local ClassParser = {
		["Toggle"] = {
			Save = function(Flag, data)
				return {
					type = "Toggle", 
					flag = Flag, 
					state = data.State or false
				}
			end,
			Load = function(Flag, data)
				if MacLib.Options[Flag] and data.state then
					MacLib.Options[Flag]:UpdateState(data.state)
				end
			end
		},
		["Slider"] = {
			Save = function(Flag, data)
				return {
					type = "Slider", 
					flag = Flag, 
					value = (data.Value and tostring(data.Value)) or false
				}
			end,
			Load = function(Flag, data)
				if MacLib.Options[Flag] and data.value then
					MacLib.Options[Flag]:UpdateValue(data.value)
				end
			end
		},
		["Input"] = {
			Save = function(Flag, data)
				return {
					type = "Input", 
					flag = Flag, 
					text = data.Text
				}
			end,
			Load = function(Flag, data)
				if MacLib.Options[Flag] and data.text and type(data.text) == "string" then
					MacLib.Options[Flag]:UpdateText(data.text)
				end
			end
		},
		["Keybind"] = {
			Save = function(Flag, data)
				return {
					type = "Keybind", 
					flag = Flag, 
					bind = (typeof(data.Bind) == "EnumItem" and data.Bind.Name) or nil
				}
			end,
			Load = function(Flag, data)
				if MacLib.Options[Flag] and data.bind then
					MacLib.Options[Flag]:Bind(Enum.KeyCode[data.bind])
				end
			end
		},
		["Dropdown"] = {
			Save = function(Flag, data)
				return {
					type = "Dropdown", 
					flag = Flag, 
					value = data.Value
				}
			end,
			Load = function(Flag, data)
				if MacLib.Options[Flag] and data.value then
					MacLib.Options[Flag]:UpdateSelection(data.value)
				end
			end
		},
		["Colorpicker"] = {
			Save = function(Flag, data)
				local function Color3ToHex(color)
					return string.format("#%02X%02X%02X", math.floor(color.R * 255), math.floor(color.G * 255), math.floor(color.B * 255))
				end

				return {
					type = "Colorpicker", 
					flag = Flag, 
					color = Color3ToHex(data.Color) or nil,
					alpha = data.Alpha
				}
			end,
			Load = function(Flag, data)
				local function HexToColor3(hex)
					local r = tonumber(hex:sub(2, 3), 16) / 255
					local g = tonumber(hex:sub(4, 5), 16) / 255
					local b = tonumber(hex:sub(6, 7), 16) / 255
					return Color3.new(r, g, b)
				end

				if MacLib.Options[Flag] and data.color then
					MacLib.Options[Flag]:SetColor(HexToColor3(data.color)) 
					if data.alpha then
						MacLib.Options[Flag]:SetAlpha(data.alpha)
					end
				end
			end
		}
	}

	local function BuildFolderTree()
		if isStudio or not (isfolder and makefolder) then return "Config system unavailable." end

		local paths = {
			MacLib.Folder,
			MacLib.Folder .. "/settings"
		}

		for i = 1, #paths do
			local str = paths[i]
			if not isfolder(str) then
				makefolder(str)
			end
		end
	end

	function MacLib:LoadAutoLoadConfig()
		if isStudio or not (isfile and readfile) then return "Config system unavailable." end

		if isfile(MacLib.Folder .. "/settings/autoload.txt") then
			local name = readfile(MacLib.Folder .. "/settings/autoload.txt")

			local suc, err = MacLib:LoadConfig(name)
			if not suc then
				WindowFunctions:Notify({
					Title = "Interface",
					Description = "Error loading autoload config: " .. err
				})
			end

			WindowFunctions:Notify({
				Title = "Interface",
				Description = string.format("Autoloaded config: %q", name),
			})
		end
	end

	function MacLib:SetFolder(Folder)
		if isStudio then return "Config system unavailable." end

		MacLib.Folder = Folder;
		BuildFolderTree()
	end

	function MacLib:SaveConfig(Path)
		if isStudio or not writefile then return "Config system unavailable." end

		if (not Path) then
			return false, "Please select a config file."
		end

		local fullPath = MacLib.Folder .. "/settings/" .. Path .. ".json"

		local data = {
			objects = {}
		}

		for flag, option in next, MacLib.Options do
			if not ClassParser[option.Class] then continue end
			if option.IgnoreConfig then continue end

			table.insert(data.objects, ClassParser[option.Class].Save(flag, option))
		end	

		local success, encoded = pcall(HttpService.JSONEncode, HttpService, data)
		if not success then
			return false, "Unable to encode into JSON data"
		end

		writefile(fullPath, encoded)
		return true
	end

	function MacLib:LoadConfig(Path)
		if isStudio or not (isfile and readfile) then return "Config system unavailable." end

		if (not Path) then
			return false, "Please select a config file."
		end

		local file = MacLib.Folder .. "/settings/" .. Path .. ".json"
		if not isfile(file) then return false, "Invalid file" end

		local success, decoded = pcall(HttpService.JSONDecode, HttpService, readfile(file))
		if not success then return false, "Unable to decode JSON data." end

		for _, option in next, decoded.objects do
			if ClassParser[option.type] then
				task.spawn(function() 
					ClassParser[option.type].Load(option.flag, option) 
				end)
			end
		end

		return true
	end

	function MacLib:RefreshConfigList()
		if isStudio or not (isfolder and listfiles) then return "Config system unavailable." end

		local list = (isfolder(MacLib.Folder) and isfolder(MacLib.Folder .. "/settings")) and listfiles(MacLib.Folder .. "/settings") or {}

		local out = {}
		for i = 1, #list do
			local file = list[i]
			if file:sub(-5) == ".json" then
				local pos = file:find(".json", 1, true)
				local start = pos

				local char = file:sub(pos, pos)
				while char ~= "/" and char ~= "\\" and char ~= "" do
					pos = pos - 1
					char = file:sub(pos, pos)
				end

				if char == "/" or char == "\\" then
					local name = file:sub(pos + 1, start - 1)
					if name ~= "options" then
						table.insert(out, name)
					end
				end
			end
		end

		return out
	end

	macLib.Enabled = false

	local assetList = {}
	for _, assetId in pairs(assets) do
		table.insert(assetList, assetId)
	end

	ContentProvider:PreloadAsync(assetList)
	macLib.Enabled = true
	windowState = true

	return WindowFunctions
end

function MacLib:Demo()
	local Window = MacLib:Window({
		Title = "Maclib Demo",
		Subtitle = "This is a subtitle.",
		Size = UDim2.fromOffset(868, 650),
		DragStyle = 1,
		DisabledWindowControls = {},
		ShowUserInfo = true,
		Keybind = Enum.KeyCode.RightControl,
		AcrylicBlur = true,
	})

	local globalSettings = {
		UIBlurToggle = Window:GlobalSetting({
			Name = "UI Blur",
			Default = Window:GetAcrylicBlurState(),
			Callback = function(bool)
				Window:SetAcrylicBlurState(bool)
				Window:Notify({
					Title = Window.Settings.Title,
					Description = (bool and "Enabled" or "Disabled") .. " UI Blur",
					Lifetime = 5
				})
			end,
		}),
		NotificationToggler = Window:GlobalSetting({
			Name = "Notifications",
			Default = Window:GetNotificationsState(),
			Callback = function(bool)
				Window:SetNotificationsState(bool)
				Window:Notify({
					Title = Window.Settings.Title,
					Description = (bool and "Enabled" or "Disabled") .. " Notifications",
					Lifetime = 5
				})
			end,
		}),
		ShowUserInfo = Window:GlobalSetting({
			Name = "Show User Info",
			Default = Window:GetUserInfoState(),
			Callback = function(bool)
				Window:SetUserInfoState(bool)
				Window:Notify({
					Title = Window.Settings.Title,
					Description = (bool and "Showing" or "Redacted") .. " User Info",
					Lifetime = 5
				})
			end,
		})
	}

	local tabGroups = {
		TabGroup1 = Window:TabGroup()
	}

	local tabs = {
		Main = tabGroups.TabGroup1:Tab({ Name = "Demo", Image = "rbxassetid://18821914323" }),
		Settings = tabGroups.TabGroup1:Tab({ Name = "Settings", Image = "rbxassetid://10734950309" })
	}

	local sections = {
		MainSection1 = tabs.Main:Section({ Side = "Left" }),
	}

	sections.MainSection1:Header({
		Name = "Header #1"
	})

	sections.MainSection1:Button({
		Name = "Button",
		Callback = function()
			Window:Dialog({
				Title = Window.Settings.Title,
				Description = "Lorem ipsum odor amet, consectetuer adipiscing elit. Eros vestibulum aliquet mattis, ex platea nunc.",
				Buttons = {
					{
						Name = "Confirm",
						Callback = function()
							print("Confirmed!")
						end,
					},
					{
						Name = "Cancel"
					}
				}
			})
		end,
	})

	sections.MainSection1:Input({
		Name = "Input",
		Placeholder = "Input",
		AcceptedCharacters = "All",
		Callback = function(input)
			Window:Notify({
				Title = Window.Settings.Title,
				Description = "Successfully set input to " .. input
			})
		end,
		onChanged = function(input)
			print("Input is now " .. input)
		end,
	}, "Input")

	sections.MainSection1:Slider({
		Name = "Slider",
		Default = 50,
		Minimum = 0,
		Maximum = 100,
		DisplayMethod = "Percent",
		Precision = 0,
		Callback = function(Value)
			print("Changed to ".. Value)
		end
	}, "Slider")

	sections.MainSection1:Toggle({
		Name = "Toggle",
		Default = false,
		Callback = function(value)
			Window:Notify({
				Title = Window.Settings.Title,
				Description = (value and "Enabled " or "Disabled ") .. "Toggle"
			})
		end,
	}, "Toggle")

	sections.MainSection1:Keybind({
		Name = "Keybind",
		Blacklist = false,
		Callback = function(binded)
			Window:Notify({
				Title = "Demo Window",
				Description = "Pressed keybind - "..tostring(binded.Name),
				Lifetime = 3
			})
		end,
		onBinded = function(bind)
			Window:Notify({
				Title = "Demo Window",
				Description = "Successfully Binded Keybind to - "..tostring(bind.Name),
				Lifetime = 3
			})
		end,
	}, "Keybind")

	sections.MainSection1:Colorpicker({
		Name = "Colorpicker",
		Default = Color3.fromRGB(0, 255, 255),
		Callback = function(color)
			print("Color: ", color)
		end,
	}, "Colorpicker")

	local alphaColorPicker = sections.MainSection1:Colorpicker({
		Name = "Transparency Colorpicker",
		Default = Color3.fromRGB(255,0,0),
		Alpha = 0,
		Callback = function(color, alpha)
			print("Color: ", color, " Alpha: ", alpha)
		end,
	}, "TransparencyColorpicker")

	local rainbowActive
	local rainbowConnection
	local hue = 0

	sections.MainSection1:Toggle({
		Name = "Rainbow",
		Default = false,
		Callback = function(value)
			rainbowActive = value

			if rainbowActive then
				rainbowConnection = game:GetService("RunService").RenderStepped:Connect(function(deltaTime)
					hue = (hue + deltaTime * 0.1) % 1
					alphaColorPicker:SetColor(Color3.fromHSV(hue, 1, 1))
				end)
			elseif rainbowConnection then
				rainbowConnection:Disconnect()
				rainbowConnection = nil
			end
		end,
	}, "RainbowToggle")

	local optionTable = {
		"Apple",
		"Banana",
		"Orange",
		"Grapes",
		"Pineapple",
		"Mango",
		"Strawberry",
		"Blueberry",
		"Watermelon",
		"Peach"
	}

	local Dropdown = sections.MainSection1:Dropdown({
		Name = "Dropdown",
		Multi = false,
		Required = true,
		Options = optionTable,
		Default = 1,
		Callback = function(Value)
			print("Dropdown changed: ".. Value)
		end,
	}, "Dropdown")

	local MultiDropdown = sections.MainSection1:Dropdown({
		Name = "Multi Dropdown",
		Search = true,
		Multi = true,
		Required = false,
		Options = optionTable,
		Default = {"Apple", "Orange"},
		Callback = function(Value)
			local Values = {}
			for Value, State in next, Value do
				table.insert(Values, Value)
			end
			print("Mutlidropdown changed:", table.concat(Values, ", "))
		end,
	}, "MultiDropdown")

	sections.MainSection1:Button({
		Name = "Update Selection",
		Callback = function()
			Dropdown:UpdateSelection("Grapes")
			MultiDropdown:UpdateSelection({"Banana", "Pineapple"})
		end,
	})

	sections.MainSection1:Divider()

	sections.MainSection1:Header({
		Text = "Header #2"
	})

	sections.MainSection1:Paragraph({
		Header = "Paragraph",
		Body = "Paragraph body. Lorem ipsum odor amet, consectetuer adipiscing elit. Morbi tempus netus aliquet per velit est gravida."
	})

	sections.MainSection1:Label({
		Text = "Label. Lorem ipsum odor amet, consectetuer adipiscing elit."
	})

	sections.MainSection1:SubLabel({
		Text = "Sub-Label. Lorem ipsum odor amet, consectetuer adipiscing elit."
	})

	MacLib:SetFolder("Maclib")
	tabs.Settings:InsertConfigSection("Left")

	Window.onUnloaded(function()
    if minimapGui then minimapGui:Destroy() end
    table.clear(radarDots)
		print("Unloaded!")
	end)

	tabs.Main:Select()
	if CONFIG.AutoLoadConfig then MacLib:LoadAutoLoadConfig() end
end

return MacLib
end)()

-- ESP_Aim_V28 | LocalScript -> StarterPlayer > StarterPlayerScripts
-- ВСЁ В ОДНОМ: ESP по ролям, наводка с фокусом на одной цели,
-- авто-стрельба, ускорение машины, меню

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local localPlayer = Players.LocalPlayer

-- Удаляем интерфейсы предыдущего запуска СРАЗУ, до создания нового меню.
local startupPlayerGui = localPlayer:WaitForChild("PlayerGui")
for _, guiName in ipairs({"ESPMenuTabs", "ESPMenu"}) do
    local stale = startupPlayerGui:FindFirstChild(guiName)
    if stale then stale:Destroy() end
end

local CONFIG = {
	-- функции (меняются в меню)
	ESP = false,
	ShowNames = false,
	ShowDistance = false,
	Aim = false,
	LockTarget = false,      -- держаться на одном игроке, пока он не умер/не вышел
	AutoFire = false,       -- false = стреляешь сам, true = стреляет само
	WallCheck = false,
	FriendsAsParty = true, -- друзья Roblox считаются своими
	PartyMembersSafe = true,
	LegacyBoxes = false, -- дополнительно показывать старые 2D-боксы
	SpeedBoost = false,

	-- цвета ролей
	ColorPolice = Color3.fromRGB(60, 130, 255),     -- синий
	ColorMasked = Color3.fromRGB(255, 50, 50),      -- красный
	ColorCivilian = Color3.fromRGB(255, 255, 255),  -- белый

	FillTransparency = 0.6,
	OutlineTransparency = 0,
	MaxDistance = 1000,

	-- наводка
	FOV = 170,
	Smoothness = 0.5,       -- 0.05 медленно ... 1 мгновенно
	TargetPart = "Head",
	SwitchKey = Enum.KeyCode.T, -- сменить цель

	-- стрельба
	FireRadius = 35,
	FireDelay = 0.12,

	-- ускорение машины
	BoostAccel = 70,        -- прибавка скорости, студов/сек в секунду
	BoostMaxSpeed = 140,    -- потолок скорости, студов/сек

	MenuKey = Enum.KeyCode.M,

    -- Defaults required by the V28 menu and optional systems.
    AimGroups = {Head = true, Body = true, Arms = false, Legs = false},
    AimBind = "K:Q",
    AimBindHold = false,
    AimButton = false,
    AutoDeposit = false,
    AutoEquip = false,
    AutoLoadConfig = false,
    AutoLoot = false,
    AutoTransfer = false,
    BoxColor = Color3.fromRGB(255, 80, 80),
    Boxes = false,
    BulletTracers = false,
    CarBrake = false,
    CarGrip = 1,
    CarSpeed = 0,
    Chams = false,
    ChamsColor = Color3.fromRGB(255, 80, 80),
    ExcludeFriends = true,
    FireByClick = false,
    Fly = false,
    FlySpeed = 80,
    Fullbright = false,
    GunSkins = false,
    HealthBar = false,
    Highlight = false,
    HitChance = 100,
    HitNotifications = false,
    Hitmarkers = false,
    InstantEnterExit = false,
    ItemDetect = false,
    JumpBoostEnabled = false,
    JumpBoostValue = 50,
    LockRange = 500,
    LootESP = false,
    LootMinValue = 0,
    LootRadius = 500,
    LootWholeMap = false,
    LootWords = "loot, collect",
    MaskDeep = false,
    MaskWord = "mask",
    MaxAimDistance = 500,
    NameSize = 13,
    NoRagdoll = false,
    Noclip = false,
    OffscreenArrows = false,
    PlayerList = false,
    PoliceWord = "police, cop",
    RainbowCar = false,
    RapidFire = false,
    RapidFireDelay = 0.06,
    ShowFov = false,
    Skeleton = false,
    SkeletonColor = Color3.fromRGB(255, 255, 255),
    SpinSpeed = 18,
    Spinbot = false,
    TargetTeams = false,
    VisibleOnly = true,
    WalkSpeedEnabled = false,
    WalkSpeedValue = 16,
    WeaponInfo = false,
    NoRecoil = false,
    NoSpread = false,
    MinimapEnabled = false,
    ProximityAlertEnabled = false,
    ProximityAlertDistance = 100,
}

----------------------------------------------------------------
-- РОЛИ / PARTY
----------------------------------------------------------------
local function nameHas(name, words)
	local lower = string.lower(name)
	for _, w in ipairs(words) do
		if string.find(lower, w, 1, true) or string.find(name, w, 1, true) then
			return true
		end
	end
	return false
end

local POLICE_WORDS = { "police", "полиц", "Полиц", "ПОЛИЦ", "cop" }
local MASK_WORDS = { "mask", "маск", "Маск", "МАСК" }

local function isPolice(player)
	if player:GetAttribute("IsPolice") == true then return true end
	if player:GetAttribute("Role") == "Police" then return true end
	if player.Team and nameHas(player.Team.Name, POLICE_WORDS) then return true end
	return false
end

local function isMasked(player)
	if player:GetAttribute("Masked") == true or player:GetAttribute("Mask") == true then
		return true
	end
	local character = player.Character
	if not character then return false end

	if character:GetAttribute("Masked") == true then return true end

	for _, child in ipairs(character:GetChildren()) do
		if nameHas(child.Name, MASK_WORDS) then return true end
	end
	local head = character:FindFirstChild("Head")
	if head then
		for _, child in ipairs(head:GetChildren()) do
			if nameHas(child.Name, MASK_WORDS) then return true end
		end
	end
	return false
end

local friendCache = {}

local function isSafe(player)
	-- party
	local mine = localPlayer:GetAttribute("PartyId") or localPlayer:GetAttribute("Party")
	if mine ~= nil and mine ~= "" then
		local theirs = player:GetAttribute("PartyId") or player:GetAttribute("Party")
		if theirs == mine then return true end
	end
	return false
end

local roles = {} -- [Player] = "police" | "masked" | "civilian"
local roleTimer = 0

local function updateRoles()
	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= localPlayer then
			if isPolice(player) then
				roles[player] = "police"
			elseif isMasked(player) then
				roles[player] = "masked"
			else
				roles[player] = "civilian"
			end
		end
	end
end

local function getColor(player)
	local role = roles[player]
	if role == "police" then return CONFIG.ColorPolice end
	if role == "masked" then return CONFIG.ColorMasked end
	return CONFIG.ColorCivilian
end

----------------------------------------------------------------
-- УСКОРЕНИЕ МАШИНЫ
----------------------------------------------------------------
local currentSeat = nil

local function hookCharacter(character)
	local humanoid = character:WaitForChild("Humanoid")
	humanoid.Seated:Connect(function(active, seatPart)
		if active and seatPart and (seatPart:IsA("VehicleSeat") or seatPart:IsA("Seat")) then
			currentSeat = seatPart
		else
			currentSeat = nil
		end
	end)
end

localPlayer.CharacterAdded:Connect(hookCharacter)
if localPlayer.Character then
	task.spawn(hookCharacter, localPlayer.Character)
end

RunService.Heartbeat:Connect(function(dt)
	if not CONFIG.SpeedBoost then return end
	local seat = currentSeat
	if not (seat and seat.Parent) then return end

	local gas = false
	if seat:IsA("VehicleSeat") then
		gas = seat.ThrottleFloat > 0 -- только газ вперёд; задний ход не усиливаем
	else
		gas = UserInputService:IsKeyDown(Enum.KeyCode.W)
	end
	if not gas then return end

	local root = seat.AssemblyRootPart
	if not root then return end

	local v = root.AssemblyLinearVelocity
	local forward = seat.CFrame.LookVector
	local forwardFlat = Vector3.new(forward.X, 0, forward.Z)
	if forwardFlat.Magnitude < 0.001 then return end
	forwardFlat = forwardFlat.Unit
	local forwardSpeed = Vector3.new(v.X, 0, v.Z):Dot(forwardFlat)
	if forwardSpeed < CONFIG.BoostMaxSpeed then
		local newSpeed = math.min(math.max(0, forwardSpeed) + CONFIG.BoostAccel * dt, CONFIG.BoostMaxSpeed)
		local lateral = Vector3.new(v.X, 0, v.Z) - forwardFlat * forwardSpeed
		local newFlat = forwardFlat * newSpeed + lateral
		root.AssemblyLinearVelocity = Vector3.new(newFlat.X, v.Y, newFlat.Z)
	end
end)

----------------------------------------------------------------
-- ESP
----------------------------------------------------------------
local tracked = {}
local lockedPlayer = nil

local function clear(player)
	local data = tracked[player]
	if not data then return end
	if data.highlight then data.highlight:Destroy() end
	if data.healthConnection then data.healthConnection:Disconnect() end
	if data.maxHealthConnection then data.maxHealthConnection:Disconnect() end
	if data.weaponAddedConnection then data.weaponAddedConnection:Disconnect() end
	if data.weaponRemovedConnection then data.weaponRemovedConnection:Disconnect() end
	if data.gui then data.gui:Destroy() end
	tracked[player] = nil
end

local function setup(player, character)
	clear(player)

	local head = character:WaitForChild("Head", 5)
	local root = character:WaitForChild("HumanoidRootPart", 5)
	local humanoid = character:FindFirstChildOfClass("Humanoid") or character:WaitForChild("Humanoid", 5)
	if not head or not root or not humanoid then return end

	local highlight = Instance.new("Highlight")
	highlight.Name = "ESP_Highlight"
	highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	highlight.FillTransparency = CONFIG.FillTransparency
	highlight.OutlineTransparency = CONFIG.OutlineTransparency
	highlight.Adornee = character
	highlight.Parent = character

	local gui = Instance.new("BillboardGui")
	gui.Name = "ESP_Label"
	gui.Size = UDim2.new(0, 220, 0, 62)
	gui.StudsOffset = Vector3.new(0, 3.65, 0)
	gui.AlwaysOnTop = true
	gui.Adornee = root
	gui.Parent = root

	local healthLabel = Instance.new("TextLabel")
	healthLabel.Name = "HealthText"
	healthLabel.BackgroundTransparency = 1
	healthLabel.Position = UDim2.fromOffset(0, 20)
	healthLabel.Size = UDim2.new(1, 0, 0, 19)
	healthLabel.Font = Enum.Font.GothamBold
	healthLabel.TextSize = 14
	healthLabel.Visible = CONFIG.HealthBar == true
	healthLabel.TextStrokeTransparency = 0.25
	healthLabel.TextColor3 = Color3.new(1, 1, 1)
	healthLabel.Parent = gui

	local label = Instance.new("TextLabel")
	label.Name = "PlayerName"
	label.BackgroundTransparency = 1
	label.Position = UDim2.fromOffset(0, 40)
	label.Size = UDim2.new(1, 0, 0, 19)
	label.Font = Enum.Font.GothamBold
	label.TextSize = 14
	label.TextStrokeTransparency = 0.3
	label.Text = player.Name
	label.Parent = gui

	local weaponIcon = Instance.new("ImageLabel")
	weaponIcon.Name = "WeaponIcon"
	weaponIcon.BackgroundTransparency = 1
	weaponIcon.AnchorPoint = Vector2.new(0.5, 0)
	weaponIcon.Position = UDim2.new(0.5, 0, 0, 0)
	weaponIcon.Size = UDim2.fromOffset(22, 18)
	weaponIcon.ScaleType = Enum.ScaleType.Fit
	weaponIcon.ImageColor3 = Color3.new(1, 1, 1)
	weaponIcon.Visible = false
	weaponIcon.Parent = gui

	local weaponFallback = Instance.new("TextLabel")
	weaponFallback.Name = "WeaponIconFallback"
	weaponFallback.BackgroundTransparency = 1
	weaponFallback.AnchorPoint = Vector2.new(0.5, 0)
	weaponFallback.Position = UDim2.new(0.5, 0, 0, 0)
	weaponFallback.Size = UDim2.fromOffset(24, 18)
	weaponFallback.Font = Enum.Font.GothamBold
	weaponFallback.Text = "⚔"
	weaponFallback.TextSize = 15
	weaponFallback.TextStrokeTransparency = 0.25
	weaponFallback.TextColor3 = Color3.new(1, 1, 1)
	weaponFallback.Visible = false
	weaponFallback.Parent = gui

	local function getEquippedWeaponIcon()
		-- Standard Roblox weapons: use the equipped Tool's TextureId as its icon.
		for _, item in ipairs(character:GetChildren()) do
			if item:IsA("Tool") then
				local icon = item.TextureId
				if (not icon or icon == "") then
					icon = item:GetAttribute("Icon") or item:GetAttribute("IconId") or item:GetAttribute("TextureId") or ""
				end
				if type(icon) == "number" then icon = "rbxassetid://" .. tostring(icon) end
				return tostring(icon or "")
			end
		end
		-- Custom inventories may expose an icon through common attributes/values.
		local keys = {"EquippedWeaponIcon", "CurrentWeaponIcon", "WeaponIcon", "EquippedItemIcon", "IconId", "TextureId"}
		for _, container in ipairs({character, player}) do
			for _, key in ipairs(keys) do
				local value = container:GetAttribute(key)
				if value ~= nil and tostring(value) ~= "" then
					if type(value) == "number" then return "rbxassetid://" .. tostring(value) end
					return tostring(value)
				end
				local object = container:FindFirstChild(key, true)
				if object and (object:IsA("StringValue") or object:IsA("IntValue") or object:IsA("NumberValue")) and tostring(object.Value) ~= "" then
					local valueText = tostring(object.Value)
					if tonumber(valueText) then return "rbxassetid://" .. valueText end
					return valueText
				end
			end
		end
		return ""
	end
	local function updateRoleTint()
		local tint = (getColor and getColor(player)) or Color3.new(1, 1, 1)
		weaponFallback.TextColor3 = tint
		healthLabel.TextColor3 = tint
		label.TextColor3 = tint
	end
	local function updateWeapon()
		local icon = getEquippedWeaponIcon()
		weaponIcon.Image = icon
		local showWeapon = CONFIG.WeaponInfo == true
		weaponIcon.Visible = showWeapon and icon ~= ""
		weaponFallback.Visible = showWeapon and icon == ""
		healthLabel.TextSize = label.TextSize
		healthLabel.TextYAlignment = Enum.TextYAlignment.Center
		label.TextYAlignment = Enum.TextYAlignment.Center
		updateRoleTint()
	end
	updateWeapon()
	local weaponAddedConnection = character.DescendantAdded:Connect(function(child)
		if child:IsA("Tool") or child:IsA("StringValue") or child:IsA("ObjectValue") then task.defer(updateWeapon) end
	end)
	local weaponRemovedConnection = character.DescendantRemoving:Connect(function(child)
		if child:IsA("Tool") or child:IsA("StringValue") or child:IsA("ObjectValue") then task.defer(updateWeapon) end
	end)

	local function updateHealth()
		local current = math.max(0, math.floor(humanoid.Health + 0.5))
		local maximum = math.max(1, math.floor(humanoid.MaxHealth + 0.5))
		healthLabel.Text = string.format("HP[%d/%d]", current, maximum)
		updateRoleTint()
	end
	updateHealth()
	local healthConnection = humanoid.HealthChanged:Connect(updateHealth)
	local maxHealthConnection = humanoid:GetPropertyChangedSignal("MaxHealth"):Connect(updateHealth)
	task.spawn(function()
		while player.Parent and character.Parent do
			updateWeapon()
			task.wait(0.5)
		end
	end)

	tracked[player] = {
		highlight = highlight,
		gui = gui,
		label = label,
		healthLabel = healthLabel,
		weaponIcon = weaponIcon,
		weaponFallback = weaponFallback,
		weaponAddedConnection = weaponAddedConnection,
		weaponRemovedConnection = weaponRemovedConnection,
		healthConnection = healthConnection,
		maxHealthConnection = maxHealthConnection,
		root = root,
	}
end

local function track(player)
	if player == localPlayer then return end

	-- кэш друзей (запрос асинхронный, поэтому не в цикле)
	task.spawn(function()
		local ok, result = pcall(function()
			return localPlayer:IsFriendsWith(player.UserId)
		end)
		friendCache[player.UserId] = ok and result or false
	end)

	player.CharacterAdded:Connect(function(character)
		setup(player, character)
	end)
	player.CharacterRemoving:Connect(function()
		clear(player)
	end)

	if player.Character then
		task.spawn(setup, player, player.Character)
	end
end

for _, player in ipairs(Players:GetPlayers()) do
	track(player)
end
Players.PlayerAdded:Connect(track)
Players.PlayerRemoving:Connect(function(player)
	clear(player)
	roles[player] = nil
	if lockedPlayer == player then lockedPlayer = nil end
end)

----------------------------------------------------------------
-- МЕНЮ
----------------------------------------------------------------
local COLOR_BG = Color3.fromRGB(22, 22, 28)
local COLOR_ROW = Color3.fromRGB(36, 36, 44)
local COLOR_ON = Color3.fromRGB(70, 160, 255)
local COLOR_OFF = Color3.fromRGB(80, 80, 92)

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ESPMenu"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.Parent = localPlayer:WaitForChild("PlayerGui")

-- круг зоны захвата
local fovCircle = Instance.new("Frame")
fovCircle.AnchorPoint = Vector2.new(0.5, 0.5)
fovCircle.Position = UDim2.fromScale(0.5, 0.5)
fovCircle.Size = UDim2.fromOffset(CONFIG.FOV * 2, CONFIG.FOV * 2)
fovCircle.BackgroundTransparency = 1
fovCircle.Visible = false
fovCircle.Parent = screenGui
Instance.new("UICorner", fovCircle).CornerRadius = UDim.new(1, 0)
local fovStroke = Instance.new("UIStroke", fovCircle)
fovStroke.Color = Color3.new(1, 1, 1)
fovStroke.Thickness = 1
fovStroke.Transparency = 0.6

-- Старое меню удалено: используется только MacLib.

----------------------------------------------------------------
-- ЦЕЛЬ И НАВОДКА
----------------------------------------------------------------
local function getValidPart(player)
	if player == localPlayer or isSafe(player) then return nil end
	local character = player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	local part = character and character:FindFirstChild(CONFIG.TargetPart)
	if humanoid and part and humanoid.Health > 0 then
		return part
	end
	return nil
end

local function isVisible(camera, part)
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { localPlayer.Character }

	local origin = camera.CFrame.Position
	local result = workspace:Raycast(origin, part.Position - origin, params)
	return result == nil or result.Instance:IsDescendantOf(part.Parent)
end

local function screenDistance(camera, part)
	local pos, onScreen = camera:WorldToViewportPoint(part.Position)
	if not onScreen then return math.huge end
	local viewport = camera.ViewportSize
	return (Vector2.new(pos.X, pos.Y) - Vector2.new(viewport.X / 2, viewport.Y / 2)).Magnitude
end

local function pickTarget(camera)
	local bestPlayer, bestPart, bestDist = nil, nil, CONFIG.FOV
	for _, player in ipairs(Players:GetPlayers()) do
		local part = getValidPart(player)
		if part then
			local dist = screenDistance(camera, part)
			if dist < bestDist then
				if (not CONFIG.WallCheck) or isVisible(camera, part) then
					bestPlayer, bestPart, bestDist = player, part, dist
				end
			end
		end
	end
	return bestPlayer, bestPart
end

----------------------------------------------------------------
-- ГЛАВНЫЙ ЦИКЛ
----------------------------------------------------------------
local lastShot = 0

RunService.RenderStepped:Connect(function(dt)
	local camera = workspace.CurrentCamera
	local myChar = localPlayer.Character
	local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")

	roleTimer = roleTimer + dt
	if roleTimer >= 0.25 then
		roleTimer = 0
		updateRoles()
	end

	-- ESP
	for player, data in pairs(tracked) do
		local root = data.root
		if (not (root and root.Parent)) or isSafe(player) then
			data.highlight.Enabled = false
			data.gui.Enabled = false
		else
			local distance = myRoot and (myRoot.Position - root.Position).Magnitude or 0
			local visible = CONFIG.ESP and distance <= CONFIG.MaxDistance

			local color = getColor(player)
			data.highlight.Enabled = visible and (CONFIG.Highlight == true or CONFIG.Chams == true)
			data.highlight.FillColor = CONFIG.Chams and CONFIG.ChamsColor or color
			data.highlight.OutlineColor = CONFIG.Chams and CONFIG.ChamsColor or color
			data.highlight.FillTransparency = CONFIG.Chams and 0.48 or 0.85
			data.highlight.OutlineTransparency = CONFIG.Chams and 0.05 or 0

			data.gui.Enabled = visible and (CONFIG.ShowNames or CONFIG.ShowDistance)
			data.label.TextColor3 = color
			data.label.TextSize = CONFIG.NameSize or 14

			local text = ""
			if CONFIG.ShowNames then
				text = player.DisplayName
				if player == lockedPlayer then
					text = "> " .. text .. " <"
				end
			end
			if CONFIG.ShowDistance then
				if text ~= "" then text = text .. "\n" end
				text = text .. string.format("[%d м]", math.floor(distance))
			end
			data.label.Text = text
		end
	end

	-- круг зоны захвата (наводка вынесена в блок "наводка" ниже)
	fovCircle.Size = UDim2.fromOffset(math.max(1, CONFIG.FOV * 2), math.max(1, CONFIG.FOV * 2))
	fovCircle.Visible = CONFIG.Aim and (CONFIG.ShowFov ~= false)
end)

----------------------------------------------------------------
-- ДОПОЛНЕНИЯ (поверх V3). Каждая функция в pcall:
-- если одна сломается, меню и остальное продолжат работать.
-- Ошибки видны красным текстом внизу меню.
----------------------------------------------------------------
local extraErrors = {}
local errorLabel = nil

local function reportError(name, err)
	warn("[ESP] ошибка в " .. name .. ": " .. tostring(err))
	table.insert(extraErrors, name .. ": " .. tostring(err))
	if errorLabel then
		errorLabel.Text = "Ошибки:\n" .. table.concat(extraErrors, "\n")
		errorLabel.Visible = true
	end
end

local function safe(name, fn)
	local ok, err = pcall(fn)
	if not ok then
		reportError(name, err)
	end
end

CONFIG.CarSpeed = 0
CONFIG.Fly = false
CONFIG.FlySpeed = 80
CONFIG.Noclip = false
CONFIG.PoliceWord = ""
CONFIG.MaskWord = ""
CONFIG.ItemDetect = false  -- искать полицию по предметам (значок, наручники)
CONFIG.MaskDeep = false    -- глубокий поиск маски по всему телу
CONFIG.SpeedBoost = false -- ускорение управляется ползунком CarSpeed
CONFIG.LootESP = false
CONFIG.LootRadius = 500
CONFIG.LootWholeMap = false
CONFIG.FireRadius = 60     -- насколько близко к центру должна быть цель для выстрела (пиксели)
CONFIG.FireByClick = false  -- кроме tool:Activate() ещё и имитировать клик
CONFIG.LockRange = 600     -- дальше этого расстояния цель сбрасывается
CONFIG.Smoothness = 0.6

local restoreNoclip = function() end
local flyUpHeld = false
local flyDownHeld = false
local upButton = nil
local downButton = nil

CONFIG.Highlight = false
CONFIG.Boxes = false

-- V21: дополнительные локальные настройки персонажа и освещения.
CONFIG.WalkSpeedEnabled = false
CONFIG.WalkSpeedValue = 16
CONFIG.JumpBoostEnabled = false
CONFIG.JumpBoostValue = 50
CONFIG.Fullbright = false

local baselineCharacter = nil
local baselineWalkSpeed = nil
local baselineJumpPower = nil
local baselineJumpHeight = nil
local movementAppliedCharacter = nil
local movementAppliedWalkSpeed = false
local movementAppliedJump = false

local function captureMovementBaseline(character)
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end
    baselineCharacter = character
    baselineWalkSpeed = humanoid.WalkSpeed
    baselineJumpPower = humanoid.JumpPower
    baselineJumpHeight = humanoid.JumpHeight
    movementAppliedCharacter = nil
    movementAppliedWalkSpeed = false
    movementAppliedJump = false
end

localPlayer.CharacterAdded:Connect(function(character)
    -- Даём игровому скрипту персонажа выставить его обычные параметры после спавна.
    task.spawn(function()
        local humanoid = character:WaitForChild("Humanoid", 10)
        if not humanoid then return end
        task.wait(0.75)
        if localPlayer.Character == character then
            captureMovementBaseline(character)
        end
    end)
end)
if localPlayer.Character then
    task.spawn(function()
        local character = localPlayer.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            task.wait(0.75)
            if localPlayer.Character == character then captureMovementBaseline(character) end
        end
    end)
end

local Lighting = game:GetService("Lighting")
local originalLighting = {
    Brightness = Lighting.Brightness,
    ClockTime = Lighting.ClockTime,
    FogEnd = Lighting.FogEnd,
    GlobalShadows = Lighting.GlobalShadows,
}
local function applyFullbright(enabled)
    if enabled then
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = false
    else
        Lighting.Brightness = originalLighting.Brightness
        Lighting.ClockTime = originalLighting.ClockTime
        Lighting.FogEnd = originalLighting.FogEnd
        Lighting.GlobalShadows = originalLighting.GlobalShadows
    end
end

local function applyLocalMovement()
    local character = localPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end
    if baselineCharacter ~= character then
        -- Ждём отложенного снимка штатных параметров нового персонажа.
        -- Не применяем старую скорость к только что возродившемуся персонажу.
        return
    end

    if CONFIG.WalkSpeedEnabled then
        movementAppliedCharacter = character
        movementAppliedWalkSpeed = true
        humanoid.WalkSpeed = CONFIG.WalkSpeedValue
    elseif movementAppliedCharacter == character and movementAppliedWalkSpeed and baselineWalkSpeed then
        humanoid.WalkSpeed = baselineWalkSpeed
        movementAppliedWalkSpeed = false
    end

    if CONFIG.JumpBoostEnabled then
        movementAppliedCharacter = character
        movementAppliedJump = true
        if humanoid.UseJumpPower then
            humanoid.JumpPower = CONFIG.JumpBoostValue
        else
            humanoid.JumpHeight = CONFIG.JumpBoostValue
        end
    elseif movementAppliedCharacter == character and movementAppliedJump then
        if humanoid.UseJumpPower and baselineJumpPower then
            humanoid.JumpPower = baselineJumpPower
        elseif baselineJumpHeight then
            humanoid.JumpHeight = baselineJumpHeight
        end
        movementAppliedJump = false
    end
end

-- Автопоиск только инвентаризирует объекты. Не вызывает неизвестные RemoteEvents
-- и не пытается угадывать сетевые протоколы игры.
local discoveryReport = "Автопоиск ещё не запускался."
local function runDiscovery()
    local counts = {Tools = 0, VehicleSeats = 0, Prompts = 0, Modules = 0, RemoteEvents = 0, RemoteFunctions = 0, TaggedLoot = 0}
    local samples = {}
    local roots = {workspace, game:GetService("ReplicatedStorage"), localPlayer:FindFirstChildOfClass("PlayerGui")}
    local seen = {}
    for _, root in ipairs(roots) do
        if root then
            for _, obj in ipairs(root:GetDescendants()) do
                if not seen[obj] then
                    seen[obj] = true
                    if obj:IsA("Tool") then counts.Tools += 1
                    elseif obj:IsA("VehicleSeat") then counts.VehicleSeats += 1
                    elseif obj:IsA("ProximityPrompt") then counts.Prompts += 1
                    elseif obj:IsA("ModuleScript") then counts.Modules += 1
                    elseif obj:IsA("RemoteEvent") then counts.RemoteEvents += 1
                    elseif obj:IsA("RemoteFunction") then counts.RemoteFunctions += 1 end
                    if (#samples < 18) and (obj:IsA("Tool") or obj:IsA("VehicleSeat") or obj:IsA("ProximityPrompt") or obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction")) then
                        table.insert(samples, obj.ClassName .. ": " .. obj:GetFullName())
                    end
                end
            end
        end
    end
    local CollectionService = game:GetService("CollectionService")
    counts.TaggedLoot = #CollectionService:GetTagged("Loot")
    discoveryReport = string.format(
        "Найдено: Tools %d | VehicleSeats %d | Prompts %d | Modules %d | RemoteEvents %d | RemoteFunctions %d | Loot tags %d\nПримеры:\n%s",
        counts.Tools, counts.VehicleSeats, counts.Prompts, counts.Modules, counts.RemoteEvents, counts.RemoteFunctions, counts.TaggedLoot,
        (#samples > 0 and table.concat(samples, "\n") or "Подходящих объектов не найдено")
    )
    print("[ESP_Aim_V23 discovery]\n" .. discoveryReport)
    return discoveryReport
end
CONFIG.Skeleton = false
CONFIG.Chams = false
CONFIG.BoxColor = Color3.fromRGB(122, 84, 255)
CONFIG.SkeletonColor = Color3.fromRGB(80, 220, 255)
CONFIG.ChamsColor = Color3.fromRGB(122, 84, 255)
CONFIG.HealthBar = false
CONFIG.WeaponInfo = false
CONFIG.NameSize = 12
CONFIG.ShowFov = false
CONFIG.MaxAimDistance = 500
CONFIG.AimGroups = { Head = true, Body = false, Arms = false, Legs = false }
CONFIG.AimBind = "K:Q"    -- клавиша переключения наводки
CONFIG.AimBindHold = false  -- по умолчанию: нажал = включил/выключил
CONFIG.AimBindHold = false -- принудительно отключаем режим удержания
CONFIG.AimButton = false    -- круглая кнопка AIM на экране (для телефона)
CONFIG.PlayerList = false
CONFIG.LootWords = "loot,steal,rob,grab,take,collect,ограб,укра,взя,забр,собр,лут"
CONFIG.AutoLoadConfig = false

local aimGate = function() return true end
local bindApi = {
	startCapture = function() end,
	label = function() return "не задан" end,
}
local configApi = {
	save = function() return false, "не готово" end,
	load = function() return false, "не готово" end,
}
local refreshers = {}
local lootInfo = function() return "Лут: не запускался" end


local lowerCache = {}
local function lowered(w)
	local l = lowerCache[w]
	if not l then
		l = string.lower(w)
		lowerCache[w] = l
	end
	return l
end

local function hasWord(name, list, custom)
	if type(name) ~= "string" then return false end
	local lower = string.lower(name)
	for _, w in ipairs(list) do
		if string.find(lower, lowered(w), 1, true) or string.find(name, w, 1, true) then
			return true
		end
	end
	if custom ~= nil and custom ~= "" then
		if string.find(lower, lowered(custom), 1, true) or string.find(name, custom, 1, true) then
			return true
		end
	end
	return false
end

local describePlayer = function(player)
	return player.Name
end

----------------------------------------------------------------
-- 1. Роли: полицейский / маска (более широкий поиск) + party
----------------------------------------------------------------
safe("роли", function()
	local policeTeamWords = { "police", "полиц", "Полиц", "ПОЛИЦ" }
	local policeItemWords = { "police", "полиц", "Полиц", "ПОЛИЦ", "badge", "handcuff", "наручн", "Наручн" }
	local maskWordList = { "mask", "маск", "Маск", "МАСК", "balaclava", "балаклав", "Балаклав" }
	local partyWords = { "party", "пати", "Пати" }

	local function valueMatches(player, list, custom)
		for _, v in pairs(player:GetAttributes()) do
			if type(v) == "string" and hasWord(v, list, custom) then return true end
		end
		for _, c in ipairs(player:GetChildren()) do
			if c:IsA("StringValue") and hasWord(c.Value, list, custom) then return true end
			if c:IsA("Folder") then
				for _, c2 in ipairs(c:GetChildren()) do
					if c2:IsA("StringValue") and hasWord(c2.Value, list, custom) then return true end
				end
			end
		end
		return false
	end

	local reasons = {} -- [Player] = { police = "...", mask = "..." }

	local function setReason(player, kind, text)
		local r = reasons[player]
		if not r then
			r = {}
			reasons[player] = r
		end
		r[kind] = text
	end

	-- слово "cop" считаем только как отдельное слово (не внутри "scope", "copper")
	local function hasWholeCop(text)
		local cleaned = string.gsub(string.lower(text), "[^%a]", " ")
		cleaned = " " .. cleaned .. " "
		return string.find(cleaned, " cop ", 1, true) ~= nil
			or string.find(cleaned, " cops ", 1, true) ~= nil
	end

	local function policeText(text)
		if type(text) ~= "string" then return false end
		if hasWord(text, policeTeamWords, CONFIG.PoliceWord) then return true end
		return hasWholeCop(text)
	end

	-- смотрим только значения с "ролевыми" названиями (Team, Role, Job...)
	local ROLE_KEYS = { "team", "role", "job", "class", "side", "faction", "group", "status", "команд", "роль", "проф" }
	local function isRoleKey(name)
		local lower = string.lower(name)
		for _, k in ipairs(ROLE_KEYS) do
			if string.find(lower, k, 1, true) then return true end
		end
		return false
	end

	isPolice = function(player)
		if player:GetAttribute("IsPolice") == true or player:GetAttribute("Police") == true then
			setReason(player, "police", "атрибут IsPolice/Police")
			return true
		end
		if player.Team and policeText(player.Team.Name) then
			setReason(player, "police", "команда: " .. player.Team.Name)
			return true
		end
		for k, v in pairs(player:GetAttributes()) do
			if type(v) == "string" and isRoleKey(k) and policeText(v) then
				setReason(player, "police", "атрибут " .. k .. " = " .. v)
				return true
			end
		end
		for _, c in ipairs(player:GetChildren()) do
			if c:IsA("StringValue") and isRoleKey(c.Name) and policeText(c.Value) then
				setReason(player, "police", "значение " .. c.Name .. " = " .. c.Value)
				return true
			end
			if c:IsA("Folder") then
				for _, c2 in ipairs(c:GetChildren()) do
					if c2:IsA("StringValue") and isRoleKey(c2.Name) and policeText(c2.Value) then
						setReason(player, "police", "значение " .. c.Name .. "/" .. c2.Name .. " = " .. c2.Value)
						return true
					end
				end
			end
		end
		-- по предметам только если включено в меню (может давать ложные срабатывания)
		if CONFIG.ItemDetect then
			local character = player.Character
			if character then
				for _, child in ipairs(character:GetChildren()) do
					if hasWord(child.Name, policeItemWords, CONFIG.PoliceWord) then
						setReason(player, "police", "предмет на персонаже: " .. child.Name)
						return true
					end
				end
			end
			local backpack = player:FindFirstChildOfClass("Backpack")
			if backpack then
				for _, tool in ipairs(backpack:GetChildren()) do
					if hasWord(tool.Name, policeItemWords, CONFIG.PoliceWord) then
						setReason(player, "police", "предмет в рюкзаке: " .. tool.Name)
						return true
					end
				end
			end
		end
		setReason(player, "police", nil)
		return false
	end

	local maskScan = {}

	isMasked = function(player)
		if player:GetAttribute("Masked") == true or player:GetAttribute("Mask") == true then
			setReason(player, "mask", "атрибут Masked/Mask игрока")
			return true
		end
		local character = player.Character
		if not character then
			setReason(player, "mask", nil)
			return false
		end
		if character:GetAttribute("Masked") == true or character:GetAttribute("Mask") == true then
			setReason(player, "mask", "атрибут Masked/Mask персонажа")
			return true
		end

		-- обычный поиск: прямые дети персонажа и головы (быстро)
		for _, child in ipairs(character:GetChildren()) do
			if hasWord(child.Name, maskWordList, CONFIG.MaskWord) then
				setReason(player, "mask", "на персонаже: " .. child.Name)
				return true
			end
		end
		local head = character:FindFirstChild("Head")
		if head then
			for _, child in ipairs(head:GetChildren()) do
				if hasWord(child.Name, maskWordList, CONFIG.MaskWord) then
					setReason(player, "mask", "на голове: " .. child.Name)
					return true
				end
			end
		end

		-- глубокий поиск по всему телу (включается в меню, кэш 1.5 сек)
		if CONFIG.MaskDeep then
			local now = os.clock()
			local entry = maskScan[player]
			if entry and entry.char == character and entry.word == CONFIG.MaskWord and now - entry.t < 1.5 then
				if entry.reason then setReason(player, "mask", entry.reason) end
				return entry.value
			end
			local found = false
			local reason = nil
			for _, d in ipairs(character:GetDescendants()) do
				if hasWord(d.Name, maskWordList, CONFIG.MaskWord) then
					found = true
					reason = "глубокий поиск: " .. d:GetFullName()
					break
				end
			end
			maskScan[player] = { t = now, char = character, word = CONFIG.MaskWord, value = found, reason = reason }
			if found then
				setReason(player, "mask", reason)
				return true
			end
		end

		setReason(player, "mask", nil)
		return false
	end

	-- party: любые атрибуты/значения с "party" в названии, одинаковые у вас и у игрока
	local partyCache = {}
	local myParty = {}

	local function collectParty(player)
		local set = {}
		local function consider(name, value)
			if hasWord(name, partyWords, nil) then
				local t = type(value)
				if (t == "string" and value ~= "") or (t == "number" and value ~= 0) then
					set[tostring(value)] = true
				end
			end
		end
		for k, v in pairs(player:GetAttributes()) do
			consider(k, v)
		end
		for _, c in ipairs(player:GetChildren()) do
			if c:IsA("StringValue") or c:IsA("IntValue") or c:IsA("NumberValue") then
				consider(c.Name, c.Value)
			elseif c:IsA("Folder") then
				for _, c2 in ipairs(c:GetChildren()) do
					if c2:IsA("StringValue") or c2:IsA("IntValue") or c2:IsA("NumberValue") then
						consider(c2.Name, c2.Value)
					end
				end
			end
		end
		return set
	end

	local timer = 0
	RunService.Heartbeat:Connect(function(dt)
		timer = timer + dt
		if timer < 0.5 then return end
		timer = 0
		myParty = collectParty(localPlayer)
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= localPlayer then
				partyCache[p] = collectParty(p)
			end
		end
	end)

	isSafe = function(player)
		if CONFIG.FriendsAsParty and friendCache[player.UserId] == true then return true end
		if not CONFIG.PartyMembersSafe then return false end
		local theirs = partyCache[player]
		if theirs then
			for value in pairs(theirs) do
				if myParty[value] then return true end
			end
		end
		return false
	end

	-- диагностика
	describePlayer = function(player)
		local lines = {}
		table.insert(lines, "Игрок: " .. player.Name)
		table.insert(lines, "Роль: " .. tostring(roles[player]))
		table.insert(lines, "Team: " .. (player.Team and player.Team.Name or "нет"))
		local r = reasons[player]
		table.insert(lines, "Полиция: " .. ((r and r.police) or "не найдено"))
		table.insert(lines, "Маска: " .. ((r and r.mask) or "не найдено"))
		for k, v in pairs(player:GetAttributes()) do
			table.insert(lines, "attr " .. k .. " = " .. tostring(v))
		end
		for _, c in ipairs(player:GetChildren()) do
			if c:IsA("ValueBase") then
				table.insert(lines, "val " .. c.Name .. " = " .. tostring(c.Value))
			elseif c:IsA("Folder") then
				for _, c2 in ipairs(c:GetChildren()) do
					if c2:IsA("ValueBase") then
						table.insert(lines, "val " .. c.Name .. "/" .. c2.Name .. " = " .. tostring(c2.Value))
					end
				end
			end
		end
		local character = player.Character
		if character then
			local names = {}
			for i, child in ipairs(character:GetChildren()) do
				if i > 25 then break end
				table.insert(names, child.Name)
			end
			table.insert(lines, "Персонаж: " .. table.concat(names, ", "))
		end
		local tool = character and character:FindFirstChildOfClass("Tool")
		if tool then
			table.insert(lines, "Оружие: " .. tool.Name)
			for k, v in pairs(tool:GetAttributes()) do
				table.insert(lines, "  tool attr " .. k .. " = " .. tostring(v))
			end
			for _, d in ipairs(tool:GetDescendants()) do
				if d:IsA("ValueBase") then
					table.insert(lines, "  tool val " .. d.Name .. " = " .. tostring(d.Value))
				end
			end
		end
		return table.concat(lines, "\n")
	end
end)

----------------------------------------------------------------
-- 2. Скорость машины (ползунок), полёт, ноуклип
----------------------------------------------------------------
safe("движение", function()
	RunService.Heartbeat:Connect(function(dt)
		local character = localPlayer.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		local root = character and character:FindFirstChild("HumanoidRootPart")
		local seat = (humanoid and humanoid.SeatPart) or currentSeat
		local seated = seat ~= nil and seat.Parent ~= nil

		if upButton then upButton.Visible = CONFIG.Fly end
		if downButton then downButton.Visible = CONFIG.Fly end

		-- полёт
		if CONFIG.Fly and humanoid and root then
			local camera = workspace.CurrentCamera
			local body = root
			if seated and seat.AssemblyRootPart then
				body = seat.AssemblyRootPart
			end

			local move = camera.CFrame:VectorToObjectSpace(humanoid.MoveDirection)
			local x = move.X
			local z = -move.Z
			if UserInputService:IsKeyDown(Enum.KeyCode.W) then z = z + 1 end
			if UserInputService:IsKeyDown(Enum.KeyCode.S) then z = z - 1 end
			if UserInputService:IsKeyDown(Enum.KeyCode.D) then x = x + 1 end
			if UserInputService:IsKeyDown(Enum.KeyCode.A) then x = x - 1 end
			if seated and seat:IsA("VehicleSeat") then
				z = z + seat.ThrottleFloat
				x = x + seat.SteerFloat
			end

			local up = 0
			if UserInputService:IsKeyDown(Enum.KeyCode.Space) or flyUpHeld then up = up + 1 end
			if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
				or UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or flyDownHeld then
				up = up - 1
			end

			local dir = camera.CFrame.RightVector * x + camera.CFrame.LookVector * z + Vector3.new(0, up, 0)
			if dir.Magnitude > 1 then dir = dir.Unit end

			body.AssemblyLinearVelocity = dir * CONFIG.FlySpeed
			body.AssemblyAngularVelocity = Vector3.new(0, 0, 0)

			if not seated then
				humanoid.PlatformStand = true
				local look = camera.CFrame.LookVector
				local flat = Vector3.new(look.X, 0, look.Z)
				if flat.Magnitude > 0.01 then
					root.CFrame = CFrame.lookAt(root.Position, root.Position + flat)
				end
			end
			return
		elseif humanoid and humanoid.PlatformStand and not seated then
			humanoid.PlatformStand = false
		end

		-- Ускорение машины: добавляем скорость только при положительном газе.
		-- Задний ход и боковое движение не усиливаем и не меняем направление сами.
		if CONFIG.SpeedBoost and CONFIG.CarSpeed > 0 and seated and seat:IsA("VehicleSeat") then
			local throttle = seat.ThrottleFloat
			if throttle > 0.05 then
				local carRoot = seat.AssemblyRootPart
				if carRoot then
					local v = carRoot.AssemblyLinearVelocity
					local look = seat.CFrame.LookVector
					local forward = Vector3.new(look.X, 0, look.Z)
					if forward.Magnitude > 0.001 then
						forward = forward.Unit
						local flat = Vector3.new(v.X, 0, v.Z)
						local along = flat:Dot(forward)
						if along >= -0.5 and along < CONFIG.CarSpeed then
							local accel = math.max(70, CONFIG.CarSpeed * 0.8) * throttle
							local target = math.min(math.max(0, along) + accel * dt, CONFIG.CarSpeed)
							local lateral = flat - forward * along
							local result = forward * target + lateral
							carRoot.AssemblyLinearVelocity = Vector3.new(result.X, v.Y, result.Z)
						end
					end
				end
			end
		end
	end)

	-- ноуклип
	local noclipOriginal = {}

	restoreNoclip = function()
		for part, original in pairs(noclipOriginal) do
			if part.Parent then
				part.CanCollide = original
			end
		end
		noclipOriginal = {}
	end

	RunService.Stepped:Connect(function()
		if not CONFIG.Noclip then return end

		local parts = {}
		local character = localPlayer.Character
		if character then
			for _, d in ipairs(character:GetDescendants()) do
				if d:IsA("BasePart") then table.insert(parts, d) end
			end
		end
		local seat = currentSeat
		local stepHumanoid = character and character:FindFirstChildOfClass("Humanoid")
		if stepHumanoid and stepHumanoid.SeatPart then
			seat = stepHumanoid.SeatPart
		end
		if seat and seat.Parent and seat.AssemblyRootPart then
			for _, p in ipairs(seat.AssemblyRootPart:GetConnectedParts(true)) do
				table.insert(parts, p)
			end
		end

		for _, part in ipairs(parts) do
			if noclipOriginal[part] == nil then
				noclipOriginal[part] = part.CanCollide
			end
			part.CanCollide = false
		end
	end)
end)

----------------------------------------------------------------
-- Наводка, фокус на цели, авто-стрельба (исправленная)
-- Работает ПОСЛЕ стандартной камеры Roblox, поэтому не дёргается.
----------------------------------------------------------------
safe("наводка", function()
	local VirtualUser = nil
	pcall(function()
		VirtualUser = game:GetService("VirtualUser")
	end)

	local rayParams = RaycastParams.new()
	rayParams.FilterType = Enum.RaycastFilterType.Exclude
	rayParams.IgnoreWater = true
	rayParams.RespectCanCollide = true -- невидимые детали без коллизии не считаются стеной

	local function lineClear(camera, part, character)
		local origin = camera.CFrame.Position
		local result = workspace:Raycast(origin, part.Position - origin, rayParams)
		return result == nil or result.Instance:IsDescendantOf(character)
	end

	-- голова, а если её не видно, то торс
	local GROUP_ORDER = { "Head", "Body", "Arms", "Legs" }
	local GROUP_PARTS = {
		Head = { "Head" },
		Body = { "UpperTorso", "Torso", "LowerTorso", "HumanoidRootPart" },
		Arms = { "LeftUpperArm", "RightUpperArm", "LeftLowerArm", "RightLowerArm", "LeftHand", "RightHand", "Left Arm", "Right Arm" },
		Legs = { "LeftUpperLeg", "RightUpperLeg", "LeftLowerLeg", "RightLowerLeg", "LeftFoot", "RightFoot", "Left Leg", "Right Leg" },
	}

	-- выбранные в меню части тела по приоритету: голова, тело, руки, ноги
	local function getAimPart(camera, character)
		local anySelected = false
		for _, group in ipairs(GROUP_ORDER) do
			if CONFIG.AimGroups[group] then
				anySelected = true
				for _, name in ipairs(GROUP_PARTS[group]) do
					local part = character:FindFirstChild(name)
					if part and part:IsA("BasePart") then
						if (not CONFIG.WallCheck) or lineClear(camera, part, character) then
							return part
						end
					end
				end
			end
		end
		if not anySelected then
			local head = character:FindFirstChild("Head")
			if head and ((not CONFIG.WallCheck) or lineClear(camera, head, character)) then
				return head
			end
		end
		return nil
	end

	local function getAliveCharacter(player)
		if player == localPlayer or isSafe(player) then return nil end
        if CONFIG.ExcludeFriends and friendCache[player.UserId] == true then return nil end
        if CONFIG.TargetTeams and localPlayer.Team ~= nil and player.Team ~= localPlayer.Team then return nil end
		local character = player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		if humanoid and humanoid.Health > 0 and character:FindFirstChild("HumanoidRootPart") then
			return character
		end
		return nil
	end

	local function screenDist(camera, position)
		local p, onScreen = camera:WorldToViewportPoint(position)
		if (not onScreen) or p.Z < 0 then return math.huge end
		local vp = camera.ViewportSize
		return (Vector2.new(p.X, p.Y) - Vector2.new(vp.X / 2, vp.Y / 2)).Magnitude
	end

	local unseenTime = 0
	local lastShotTime = 0
	local aimLook = nil

    -- Aim не меняет камеру, пока экипированное оружие перезаряжается.
    -- Поддерживаются распространённые атрибуты/ValueBase с состоянием и количеством патронов.
    local RELOAD_STATE_KEYS = {"reloading", "isreloading", "reloadinprogress", "currentlyreloading", "isloading", "reloadactive"}
    local AMMO_VALUE_KEYS = {"ammo", "currentammo", "clip", "mag", "magazine", "bullets", "rounds", "ammoinclip", "clipammo", "loadedammo", "currentclip", "magazineammo"}
    local manualReloadTool = nil
    local manualReloadAmmoBefore = nil
    local manualReloadUntil = 0

    local function normalizedKey(value)
        return string.lower(tostring(value)):gsub("[_%-%s]", "")
    end
    local function nameMatches(list, name)
        local n = normalizedKey(name)
        for _, key in ipairs(list) do
            if n == normalizedKey(key) then return true end
        end
        return false
    end
    local function readToolAmmo(tool)
        if not tool then return nil end
        for name, value in pairs(tool:GetAttributes()) do
            if type(value) == "number" and nameMatches(AMMO_VALUE_KEYS, name) then return value end
        end
        for _, item in ipairs(tool:GetDescendants()) do
            if item:IsA("IntValue") or item:IsA("NumberValue") then
                if nameMatches(AMMO_VALUE_KEYS, item.Name) then return item.Value end
            elseif item:IsA("StringValue") and nameMatches(AMMO_VALUE_KEYS, item.Name) then
                local number = tonumber(item.Value)
                if number then return number end
            end
        end
        return nil
    end
    local function toolReportsReloading(tool)
        if not tool then return false end
        for name, value in pairs(tool:GetAttributes()) do
            if value == true and nameMatches(RELOAD_STATE_KEYS, name) then return true end
        end
        for _, item in ipairs(tool:GetDescendants()) do
            for name, value in pairs(item:GetAttributes()) do
                if value == true and nameMatches(RELOAD_STATE_KEYS, name) then return true end
            end
            if item:IsA("BoolValue") and item.Value and nameMatches(RELOAD_STATE_KEYS, item.Name) then return true end
        end
        return false
    end
    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == Enum.KeyCode.R then
            local character = localPlayer.Character
            local tool = character and character:FindFirstChildOfClass("Tool")
            manualReloadTool = tool
            manualReloadAmmoBefore = readToolAmmo(tool)
            manualReloadUntil = os.clock() + 10
        end
    end)
    local function isReloadingForAim(character)
        local tool = character and character:FindFirstChildOfClass("Tool")
        if not tool then
            manualReloadTool = nil
            manualReloadAmmoBefore = nil
            return false
        end
        if toolReportsReloading(tool) then return true end
        local ammo = readToolAmmo(tool)
        if ammo ~= nil and ammo <= 0 then return true end
        if manualReloadTool == tool and os.clock() < manualReloadUntil then
            if ammo ~= nil and manualReloadAmmoBefore ~= nil and ammo > manualReloadAmmoBefore then
                manualReloadTool = nil
                manualReloadAmmoBefore = nil
                return false
            end
            return true
        end
        if os.clock() >= manualReloadUntil then
            manualReloadTool = nil
            manualReloadAmmoBefore = nil
        end
        return false
    end

	local function fire(character)
		local tool = character:FindFirstChildOfClass("Tool")
		if tool then
			pcall(function() tool:Activate() end)
		end
		if CONFIG.FireByClick and VirtualUser then
			pcall(function()
				local cf = workspace.CurrentCamera.CFrame
				VirtualUser:Button1Down(Vector2.new(0, 0), cf)
				VirtualUser:Button1Up(Vector2.new(0, 0), cf)
			end)
		end
	end

	local function aimStep(dt)
		if not (CONFIG.Aim and aimGate()) then
			lockedPlayer = nil
			unseenTime = 0
			aimLook = nil
			return
		end

		local camera = workspace.CurrentCamera
		local myChar = localPlayer.Character
		if not camera or not myChar then return end
		rayParams.FilterDescendantsInstances = { myChar }

		local targetPart = nil

		-- 1) держим уже выбранную цель
		if CONFIG.LockTarget and lockedPlayer then
			local character = getAliveCharacter(lockedPlayer)
			if character then
				local root = character:FindFirstChild("HumanoidRootPart")
				if (root.Position - camera.CFrame.Position).Magnitude > CONFIG.MaxAimDistance then
					lockedPlayer = nil
				else
					targetPart = getAimPart(camera, character)
					if targetPart then
						unseenTime = 0
					else
						unseenTime = unseenTime + dt
						if unseenTime > 1.5 then
							lockedPlayer = nil
							unseenTime = 0
						end
					end
				end
			else
				lockedPlayer = nil
				unseenTime = 0
			end
		end

		-- 2) ищем новую: ближайшую к центру экрана в круге
		if not lockedPlayer then
			local bestPlayer, bestPart, bestDist = nil, nil, CONFIG.FOV
			for _, player in ipairs(Players:GetPlayers()) do
				local character = getAliveCharacter(player)
				if character and (character.HumanoidRootPart.Position - camera.CFrame.Position).Magnitude <= CONFIG.MaxAimDistance then
					local part = getAimPart(camera, character)
					if part then
						local d = screenDist(camera, part.Position)
						if d < bestDist then
							bestPlayer, bestPart, bestDist = player, part, d
						end
					end
				end
			end
			targetPart = bestPart
			if CONFIG.LockTarget then
				lockedPlayer = bestPlayer
			end
		end

		if not targetPart then
			aimLook = nil
			return
		end

        -- Во время перезарядки сохраняем обычную камеру игры.
        -- Это не отключает Aim целиком: цель остаётся выбранной, но CFrame не перезаписывается.
        if isReloadingForAim(myChar) then
            aimLook = nil
            return
        end

		-- наведение: сглаживаем от СВОЕГО прошлого направления, а не от
		-- направления стандартной камеры (из-за этого раньше всё тряслось)
		local camPos = camera.CFrame.Position
		local toTarget = targetPart.Position - camPos
		if toTarget.Magnitude < 1.5 then return end
		local goalDir = toTarget.Unit

		if not aimLook then
			aimLook = camera.CFrame.LookVector
		end
		local smooth = math.clamp(CONFIG.Smoothness, 0.01, 1)
		local alpha = 1 - (1 - smooth) ^ (dt * 60)
		local newLook = aimLook:Lerp(goalDir, alpha)
		if newLook.Magnitude < 0.05 then
			newLook = goalDir
		end
		aimLook = newLook.Unit
		camera.CFrame = CFrame.lookAt(camPos, camPos + aimLook)

		-- авто-стрельба
		if CONFIG.AutoFire then
			local now = os.clock()
			if screenDist(camera, targetPart.Position) <= CONFIG.FireRadius
				and now - lastShotTime >= CONFIG.FireDelay
                and math.random(1, 100) <= math.clamp(CONFIG.HitChance or 100, 1, 100) then
				lastShotTime = now
				fire(myChar)
			end
		end
	end

	RunService:BindToRenderStep("ESPAimAssist", Enum.RenderPriority.Camera.Value + 1, function(dt)
		local ok, err = pcall(aimStep, dt)
		if not ok then
			reportError("наводка (цикл)", err)
			RunService:UnbindFromRenderStep("ESPAimAssist")
		end
	end)
end)

----------------------------------------------------------------
-- 4. Новые строки в меню (оформление как в V3)
----------------------------------------------------------------
safe("меню: кнопки полёта", function()
	local function makeHoldButton(text, yOffset, setter)
		local button = Instance.new("TextButton")
		button.AnchorPoint = Vector2.new(1, 0.5)
		button.Position = UDim2.new(1, -20, 0.5, yOffset)
		button.Size = UDim2.fromOffset(56, 56)
		button.BackgroundColor3 = COLOR_BG
		button.BackgroundTransparency = 0.2
		button.BorderSizePixel = 0
		button.AutoButtonColor = false
		button.Font = Enum.Font.GothamBold
		button.TextSize = 22
		button.TextColor3 = Color3.new(1, 1, 1)
		button.Text = text
		button.Visible = false
		button.Parent = screenGui
		Instance.new("UICorner", button).CornerRadius = UDim.new(1, 0)
		local stroke = Instance.new("UIStroke", button)
		stroke.Color = COLOR_ON
		stroke.Thickness = 2

		button.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.Touch then
				setter(true)
				input.Changed:Connect(function()
					if input.UserInputState == Enum.UserInputState.End then
						setter(false)
					end
				end)
			end
		end)
		return button
	end

	upButton = makeHoldButton("^", -36, function(v) flyUpHeld = v end)
	downButton = makeHoldButton("v", 36, function(v) flyDownHeld = v end)
end)

-- красный текст с ошибками (виден только если что-то сломалось)
safe("меню: ошибки", function()
	order = order + 1
	errorLabel = Instance.new("TextLabel")
	errorLabel.LayoutOrder = order + 1000
	errorLabel.BackgroundTransparency = 1
	errorLabel.Size = UDim2.new(1, 0, 0, 0)
	errorLabel.AutomaticSize = Enum.AutomaticSize.Y
	errorLabel.Font = Enum.Font.Code
	errorLabel.TextSize = 11
	errorLabel.TextColor3 = Color3.fromRGB(255, 90, 90)
	errorLabel.TextWrapped = true
	errorLabel.TextXAlignment = Enum.TextXAlignment.Left
	errorLabel.Visible = #extraErrors > 0
	errorLabel.Text = "Ошибки:\n" .. table.concat(extraErrors, "\n")
	errorLabel.Parent = content
end)

----------------------------------------------------------------
-- 6. Оверлей игроков: боксы, здоровье, оружие / патроны / перезарядка
----------------------------------------------------------------
safe("оверлей игроков", function()
	local overlays = {}
	local AMMO_KEYS = { "ammo", "currentammo", "clip", "mag", "magazine", "bullets", "rounds", "ammoinclip", "clipammo", "magammo", "loadedammo", "currentmagazine", "ammocount", "currentclip", "magazineammo", "ammoingun", "loadedrounds" }
	local RESERVE_KEYS = { "reserve", "reserveammo", "totalammo", "storedammo", "spareammo", "ammoreserve", "reservecount", "backpackammo", "reservecount", "ammoinreserve", "extraammo" }
	local RELOAD_KEYS = { "reloading", "isreloading", "reload", "isreload", "reloadactive", "currentlyreloading", "reloadinprogress", "isloading" }

	local function normalizeKey(name)
		return string.lower(tostring(name)):gsub("[_%-%s]", "")
	end
	local function keyIn(list, name)
		local normalized = normalizeKey(name)
		for _, key in ipairs(list) do
			if normalized == normalizeKey(key) then return true end
		end
		return false
	end

	local function readNumber(holder, keys, deep)
		for k, v in pairs(holder:GetAttributes()) do
			if type(v) == "number" and keyIn(keys, k) then return v end
		end
		if deep then
			for _, d in ipairs(holder:GetDescendants()) do
				for k, v in pairs(d:GetAttributes()) do
					if type(v) == "number" and keyIn(keys, k) then return v end
				end
				if (d:IsA("NumberValue") or d:IsA("IntValue")) and keyIn(keys, d.Name) then
					return d.Value
				elseif d:IsA("StringValue") and keyIn(keys, d.Name) then
					local n = tonumber(d.Value)
					if n then return n end
				end
			end
		end
		return nil
	end

	local function readReloading(holder)
		for k, v in pairs(holder:GetAttributes()) do
			if v == true and keyIn(RELOAD_KEYS, k) then return true end
		end
		for _, d in ipairs(holder:GetDescendants()) do
			for k, v in pairs(d:GetAttributes()) do
				if v == true and keyIn(RELOAD_KEYS, k) then return true end
			end
			if d:IsA("BoolValue") and d.Value and keyIn(RELOAD_KEYS, d.Name) then return true end
		end
		return false
	end

	local SKELETON_LINKS = {
		{"Head", "UpperTorso"}, {"UpperTorso", "LowerTorso"},
		{"UpperTorso", "LeftUpperArm"}, {"LeftUpperArm", "LeftLowerArm"}, {"LeftLowerArm", "LeftHand"},
		{"UpperTorso", "RightUpperArm"}, {"RightUpperArm", "RightLowerArm"}, {"RightLowerArm", "RightHand"},
		{"LowerTorso", "LeftUpperLeg"}, {"LeftUpperLeg", "LeftLowerLeg"}, {"LeftLowerLeg", "LeftFoot"},
		{"LowerTorso", "RightUpperLeg"}, {"RightUpperLeg", "RightLowerLeg"}, {"RightLowerLeg", "RightFoot"},
		{"Head", "Torso"}, {"Torso", "Left Arm"}, {"Torso", "Right Arm"},
		{"Torso", "Left Leg"}, {"Torso", "Right Leg"},
	}
	local function makeSkeleton(character, color)
		local folder = Instance.new("Folder")
		folder.Name = "ESP_SkeletonBeams"
		folder.Parent = character
		local madeAttachments = {}
		local function makeAttachment(part, name, position)
			if not part or not part:IsA("BasePart") then return nil end
			local a = Instance.new("Attachment")
			a.Name = name
			a.Position = position or Vector3.zero
			a.Parent = part
			table.insert(madeAttachments, a)
			return a
		end
		local made = 0
		-- Motor6D joints are more reliable than hard-coded body-part names across R6/R15/custom rigs.
		for _, joint in ipairs(character:GetDescendants()) do
			if joint:IsA("Motor6D") and joint.Part0 and joint.Part1 then
				local a0 = makeAttachment(joint.Part0, "ESP_SkeletonA0", joint.C0.Position)
				local a1 = makeAttachment(joint.Part1, "ESP_SkeletonA1", joint.C1.Position)
				if a0 and a1 then
					local beam = Instance.new("Beam")
					beam.Name = "ESP_SkeletonLine"
					beam.Attachment0 = a0
					beam.Attachment1 = a1
					beam.FaceCamera = true
					beam.Width0 = 0.045
					beam.Width1 = 0.045
					beam.Color = ColorSequence.new(color)
					beam.LightEmission = 0.65
					beam.Parent = folder
					made += 1
				end
			end
		end
		return folder, madeAttachments
	end

	local function removeSkeleton(o)
		if not o then return end
		if o.skeletonFolder then o.skeletonFolder:Destroy() end
		for _, a in ipairs(o.skeletonAttachments or {}) do
			if a and a.Parent then a:Destroy() end
		end
		o.skeletonFolder = nil
		o.skeletonAttachments = nil
	end

	local function createOverlay(root, character)
		local box = Instance.new("BoxHandleAdornment")
		box.Name = "ESP_3D_Box"
		box.Adornee = root
		box.AlwaysOnTop = true
		box.ZIndex = 10
		box.Transparency = 0.08
		box.Color3 = CONFIG.BoxColor
		box.Parent = root
		local boxCF, boxSize = character:GetBoundingBox()
		box.Size = boxSize + Vector3.new(0.12, 0.12, 0.12)
		box.CFrame = root.CFrame:ToObjectSpace(boxCF)

		local legacyGui = Instance.new("BillboardGui")
		legacyGui.Name = "ESP_Legacy2DBox"
		legacyGui.Adornee = root
		legacyGui.AlwaysOnTop = true
		legacyGui.LightInfluence = 0
		legacyGui.Size = UDim2.new(3.4, 0, 5.8, 0)
		legacyGui.StudsOffset = Vector3.new(0, 0.2, 0)
		legacyGui.Parent = root
		local legacyFrame = Instance.new("Frame")
		legacyFrame.Name = "CornerBox"
		legacyFrame.BackgroundTransparency = 1
		legacyFrame.Size = UDim2.fromScale(1, 1)
		legacyFrame.Parent = legacyGui
		-- Eight slim segments create a minimal 2D corner-box frame.
		local function addCorner(name, position, size)
			local segment = Instance.new("Frame")
			segment.Name = name
			segment.Position = position
			segment.Size = size
			segment.BackgroundColor3 = CONFIG.BoxColor
			segment.BorderSizePixel = 0
			segment.Parent = legacyFrame
		end
		local thickness, length = 0.012, 0.24
		addCorner("TL_H", UDim2.fromScale(0, 0), UDim2.fromScale(length, thickness))
		addCorner("TL_V", UDim2.fromScale(0, 0), UDim2.fromScale(thickness, length))
		addCorner("TR_H", UDim2.fromScale(1-length, 0), UDim2.fromScale(length, thickness))
		addCorner("TR_V", UDim2.fromScale(1-thickness, 0), UDim2.fromScale(thickness, length))
		addCorner("BL_H", UDim2.fromScale(0, 1-thickness), UDim2.fromScale(length, thickness))
		addCorner("BL_V", UDim2.fromScale(0, 1-length), UDim2.fromScale(thickness, length))
		addCorner("BR_H", UDim2.fromScale(1-length, 1-thickness), UDim2.fromScale(length, thickness))
		addCorner("BR_V", UDim2.fromScale(1-thickness, 1-length), UDim2.fromScale(thickness, length))
		legacyGui.Enabled = CONFIG.LegacyBoxes

		local gui = Instance.new("BillboardGui")
		gui.Name = "ESP_OverlayInfo"
		gui.Adornee = root
		gui.AlwaysOnTop = true
		gui.LightInfluence = 0
		gui.Size = UDim2.fromOffset(260, 58)
		gui.StudsOffset = Vector3.new(0, 3.4, 0)
		gui.Parent = root

		local hpBack = Instance.new("Frame")
		hpBack.Position = UDim2.new(0, -7, 0, 0)
		hpBack.Size = UDim2.new(0, 4, 0, 54)
		hpBack.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
		hpBack.BackgroundTransparency = 0.2
		hpBack.BorderSizePixel = 0
		hpBack.Parent = gui
		local hpFill = Instance.new("Frame")
		hpFill.AnchorPoint = Vector2.new(0, 1)
		hpFill.Position = UDim2.new(0, 0, 1, 0)
		hpFill.Size = UDim2.new(1, 0, 1, 0)
		hpFill.BackgroundColor3 = Color3.fromRGB(80, 220, 90)
		hpFill.BorderSizePixel = 0
		hpFill.Parent = hpBack
		local info = Instance.new("TextLabel")
		info.BackgroundTransparency = 1
		info.Size = UDim2.new(1, 0, 1, 0)
		info.Font = Enum.Font.GothamBold
		info.TextSize = 11
		info.TextStrokeTransparency = 0.25
		info.TextColor3 = Color3.new(1, 1, 1)
		info.TextWrapped = true
		info.Text = ""
		info.Parent = gui
		return { gui = gui, box = box, legacyGui = legacyGui, legacyFrame = legacyFrame, hpBack = hpBack, hpFill = hpFill, info = info }
	end

	local function buildInfo(character, hp, maxHp)
		local parts = {}
		local reloading = false
		return "", reloading
	end

	local timer = 0
	RunService.Heartbeat:Connect(function(dt)
		timer = timer + dt
		if timer < 0.1 then return end
		timer = 0

		for p, o in pairs(overlays) do
			if not o.gui.Parent or not o.box.Parent then
				if o.gui then o.gui:Destroy() end
				if o.box then o.box:Destroy() end
				if o.legacyGui then o.legacyGui:Destroy() end
				removeSkeleton(o)
				overlays[p] = nil
			end
		end

		local myChar = localPlayer.Character
		local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
		local wanted = CONFIG.ESP and (CONFIG.Boxes or CONFIG.HealthBar or CONFIG.Skeleton or CONFIG.Chams or CONFIG.Highlight)

		for player, data in pairs(tracked) do
			local root = data.root
			local character = player.Character
			local o = overlays[player]
			local show = false
			if wanted and root and root.Parent and character and not isSafe(player) then
				local distance = myRoot and (myRoot.Position - root.Position).Magnitude or 0
				show = distance <= CONFIG.MaxDistance
			end

			if show then
				if not o or not o.gui.Parent or not o.box.Parent or o.box.Adornee ~= root then
					if o then
						if o.gui then o.gui:Destroy() end
						if o.box then o.box:Destroy() end
						if o.legacyGui then o.legacyGui:Destroy() end
						removeSkeleton(o)
					end
					o = createOverlay(root, character)
					overlays[player] = o
				end
				local color = getColor(player)
				local humanoid = character:FindFirstChildOfClass("Humanoid")
				local hp, maxHp, ratio = nil, nil, 1
				if humanoid and humanoid.MaxHealth > 0 then
					hp, maxHp = humanoid.Health, humanoid.MaxHealth
					ratio = math.clamp(hp / maxHp, 0, 1)
				end

				o.gui.Enabled = true
				o.box.Visible = false
				o.box.Color3 = CONFIG.BoxColor
				o.legacyGui.Enabled = CONFIG.Boxes and CONFIG.LegacyBoxes
				for _, segment in ipairs(o.legacyFrame:GetChildren()) do
					if segment:IsA("Frame") then segment.BackgroundColor3 = CONFIG.BoxColor end
				end
				local boxCF, boxSize = character:GetBoundingBox()
				o.box.Size = boxSize + Vector3.new(0.12, 0.12, 0.12)
				o.box.CFrame = root.CFrame:ToObjectSpace(boxCF)
				o.hpBack.Visible = CONFIG.HealthBar
				if CONFIG.Skeleton then
					if not o.skeletonFolder or not o.skeletonFolder.Parent then
						o.skeletonFolder, o.skeletonAttachments = makeSkeleton(character, CONFIG.SkeletonColor)
					end
					for _, beam in ipairs(o.skeletonFolder:GetChildren()) do
						if beam:IsA("Beam") then beam.Color = ColorSequence.new(CONFIG.SkeletonColor) end
					end
				else
					removeSkeleton(o)
				end
				local baseHighlight = tracked[player] and tracked[player].highlight
				if baseHighlight then
					baseHighlight.Enabled = CONFIG.Chams or CONFIG.Highlight
					baseHighlight.FillColor = CONFIG.Chams and CONFIG.ChamsColor or color
					baseHighlight.OutlineColor = CONFIG.Chams and CONFIG.ChamsColor or color
					baseHighlight.FillTransparency = CONFIG.Chams and 0.48 or 0.85
				end
				o.hpFill.Size = UDim2.new(1, 0, ratio, 0)
				o.hpFill.BackgroundColor3 = Color3.fromHSV(ratio * 0.33, 0.9, 1)

				local text, reloading = buildInfo(character, hp, maxHp)
				o.info.Visible = text ~= ""
				o.info.Text = text
				o.info.TextColor3 = reloading and Color3.fromRGB(255, 170, 60) or Color3.new(1, 1, 1)
			elseif o and o.gui.Parent then
				o.gui.Enabled = false
				o.box.Visible = false
				if o.legacyGui then o.legacyGui.Enabled = false end
				removeSkeleton(o)
			end
		end
	end)
end)

----------------------------------------------------------------
-- 7. Лут в зданиях
-- Находит: (1) предметы с тегом "Loot", (2) ProximityPrompt с подходящим
-- текстом действия (слова задаются в меню). Группирует по зданиям и
-- показывает над ними количество и сумму (если у предмета есть цена).
-- Цена: ищется по атрибутам/Value-объектам с ключами Price/Value/Cost/Cash/Reward и похожими именами.
-- Название здания: атрибут Building или имя ближайшей модели.
----------------------------------------------------------------
safe("лут", function()
	local CollectionService = game:GetService("CollectionService")

	local items = {}
	local markers = {}
	local scanned = false
	local scanning = false
	local lastText = "Лут: выключено"

	local folder = Instance.new("Folder")
	folder.Name = "LootESP"
	folder.Parent = workspace

	local VALUE_KEYS = { "price", "value", "worth", "sellprice", "cashvalue", "rewardvalue", "estimatedvalue", "cost", "money", "amount", "itemvalue", "marketvalue", "lootvalue", "baseprice", "resalevalue" }
	local DEFAULT_LOOT_WORDS = { "loot", "steal", "rob", "grab", "take", "collect", "ограб", "укра", "взя", "забр", "собр", "лут", "обыск", "search" }
	local function isPlayerCharacter(inst)
		for _, player in ipairs(Players:GetPlayers()) do
			local character = player.Character
			if character and inst:IsDescendantOf(character) then return true end
		end
		return false
	end
	local function promptIsLoot(prompt)
		if not prompt:IsA("ProximityPrompt") or isPlayerCharacter(prompt) then return false end
		local text = string.lower((prompt.ActionText or "") .. " " .. (prompt.ObjectText or ""))
		for _, word in ipairs(DEFAULT_LOOT_WORDS) do
			if string.find(text, word, 1, true) then return true end
		end
		return false
	end

	local function getPos(inst)
		if inst:IsA("ProximityPrompt") then
			local p = inst.Parent
			if not p then return nil end
			if p:IsA("BasePart") then return p.Position end
			if p:IsA("Attachment") then return p.WorldPosition end
			if p:IsA("Model") then return p:GetPivot().Position end
			return nil
		end
		if inst:IsA("BasePart") then return inst.Position end
		if inst:IsA("Model") then return inst:GetPivot().Position end
		return nil
	end

	local function numberFrom(inst)
		local function keyLooksLikePrice(key)
			local k = string.lower(tostring(key)):gsub("[_%-%s]", "")
			for _, word in ipairs(VALUE_KEYS) do
				local w = string.lower(word):gsub("[_%-%s]", "")
				if k == w or string.find(k, w, 1, true) then return true end
			end
			return false
		end
		for k, v in pairs(inst:GetAttributes()) do
			if keyLooksLikePrice(k) then
				if type(v) == "number" then return v end
				if type(v) == "string" then
					local n = tonumber((v:gsub("[^%d%.%-]", "")))
					if n then return n end
				end
			end
		end
		for _, d in ipairs(inst:GetDescendants()) do
			if d:IsA("ValueBase") and keyLooksLikePrice(d.Name) then
				local v = d.Value
				if type(v) == "number" then return v end
				if type(v) == "string" then
					local n = tonumber((v:gsub("[^%d%.%-]", "")))
					if n then return n end
				end
			end
		end
		return nil
	end

	local function getValue(inst)
		local cur = inst
		local depth = 0
		while cur and cur ~= workspace and depth < 12 do
			local v = numberFrom(cur)
			if v ~= nil then return v end
			cur = cur.Parent
			depth += 1
		end
		return nil
	end

	local function ownerName(inst)
		local cur = inst
		local fallback = nil
		while cur and cur ~= workspace do
			local b = cur:GetAttribute("BuildingName") or cur:GetAttribute("Building") or cur:GetAttribute("BuildingId")
			if type(b) == "string" and b ~= "" then return b end
			if cur:IsA("Model") then
				local n = string.lower(cur.Name)
				if string.find(n, "building", 1, true) or string.find(n, "house", 1, true) or string.find(n, "jewelry", 1, true) or string.find(n, "store", 1, true) or string.find(n, "bank", 1, true) or string.find(n, "shop", 1, true) or string.find(n, "interior", 1, true) then return cur.Name end
				fallback = cur.Name
			end
			cur = cur.Parent
		end
		return fallback
	end

	local function consider(inst)
		if isPlayerCharacter(inst) then return end
		local n = string.lower(inst.Name):gsub("[_%-%s]", "")
		local nameCandidate = string.find(n, "lootnode", 1, true) or string.find(n, "container", 1, true)
			or string.find(n, "cupboard", 1, true) or string.find(n, "trashcan", 1, true)
			or string.find(n, "cashregister", 1, true) or string.find(n, "displaycase", 1, true)
		if CollectionService:HasTag(inst, "Loot") or promptIsLoot(inst) or (nameCandidate and (inst:IsA("Model") or inst:IsA("BasePart"))) then
			local root = inst
			if inst:IsA("ProximityPrompt") then
				local cur = inst.Parent
				while cur and cur ~= workspace and not cur:IsA("Model") do cur = cur.Parent end
				if cur and cur:IsA("Model") then root = cur end
			elseif not inst:IsA("Model") and not CollectionService:HasTag(inst, "Loot") then
				local cur = inst.Parent
				while cur and cur ~= workspace do
					if cur:IsA("Model") and (string.find(string.lower(cur.Name), "lootnode", 1, true) or string.find(string.lower(cur.Name), "container", 1, true) or string.find(string.lower(cur.Name), "cupboard", 1, true) or string.find(string.lower(cur.Name), "trashcan", 1, true)) then root = cur break end
					cur = cur.Parent
				end
			end
			items[root] = true
		end
	end

	for _, inst in ipairs(CollectionService:GetTagged("Loot")) do
		items[inst] = true
	end
	CollectionService:GetInstanceAddedSignal("Loot"):Connect(function(inst)
		items[inst] = true
	end)
	CollectionService:GetInstanceRemovedSignal("Loot"):Connect(function(inst)
		items[inst] = nil
	end)
	workspace.DescendantAdded:Connect(function(inst)
		if scanned then consider(inst) end
	end)

	local function startScan()
		if scanned or scanning then return end
		scanning = true
		task.spawn(function()
			local n = 0
			for _, d in ipairs(workspace:GetDescendants()) do
				consider(d)
				n = n + 1
				if n % 3000 == 0 then task.wait() end
			end
			scanned = true
			scanning = false
		end)
	end

	local function clearMarkers()
		for key, m in pairs(markers) do
			m.part:Destroy()
			markers[key] = nil
		end
	end

	local function money(n)
		local s = tostring(math.floor(n + 0.5))
		while true do
			local replaced, count = string.gsub(s, "^(-?%d+)(%d%d%d)", "%1,%2")
			s = replaced
			if count == 0 then break end
		end
		return s
	end

	local function refresh()
		if not CONFIG.LootESP then
			clearMarkers()
			lastText = "Лут: выключено"
			return
		end
		startScan()

		local clusters = {}
		local total = 0
		local myCharacter = localPlayer.Character
		local myRoot = myCharacter and myCharacter:FindFirstChild("HumanoidRootPart")
		for inst in pairs(items) do
			if inst.Parent and inst:IsDescendantOf(workspace) then
				local pos = getPos(inst)
				if pos and (CONFIG.LootWholeMap or not myRoot or (pos - myRoot.Position).Magnitude <= (CONFIG.LootRadius or 500)) then
					total = total + 1
					local building = ownerName(inst)
					if not building then
						-- Без явной модели/атрибута здания предмет не показываем.
						continue
					end
					local key = building
					local c = clusters[key]
					if not c then
						c = { count = 0, sum = Vector3.new(0, 0, 0), value = 0, valued = 0, unpriced = 0, name = building, mixed = false }
						clusters[key] = c
					end
					c.count = c.count + 1
					c.sum = c.sum + pos
					local v = getValue(inst)
					if v ~= nil then
						c.value = c.value + v
						c.valued = c.valued + 1
					else
						c.unpriced = c.unpriced + 1
					end
					local nm = ownerName(inst)
					if nm then
						if c.name and c.name ~= nm then c.mixed = true end
						c.name = c.name or nm
					end
				end
			else
				items[inst] = nil
			end
		end

		local groups = 0
		for key, m in pairs(markers) do
			if not clusters[key] then
				m.part:Destroy()
				markers[key] = nil
			end
		end
		for key, c in pairs(clusters) do
			groups = groups + 1
			local m = markers[key]
			if not m then
				local part = Instance.new("Part")
				part.Anchored = true
				part.CanCollide = false
				part.CanQuery = false
				part.CanTouch = false
				part.Transparency = 1
				part.Size = Vector3.new(1, 1, 1)
				part.Parent = folder

				local gui = Instance.new("BillboardGui")
				gui.Size = UDim2.new(0, 200, 0, 44)
				gui.AlwaysOnTop = true
				gui.MaxDistance = 2500
				gui.Adornee = part
				gui.Parent = part

				local label = Instance.new("TextLabel")
				label.BackgroundTransparency = 1
				label.Size = UDim2.fromScale(1, 1)
				label.Font = Enum.Font.GothamBold
				label.TextSize = 13
				label.TextColor3 = Color3.fromRGB(255, 215, 80)
				label.TextStrokeTransparency = 0.3
				label.Parent = gui

				m = { part = part, label = label }
				markers[key] = m
			end
			m.part.Position = c.sum / c.count + Vector3.new(0, 6, 0)
			local name = c.name or "Здание"
			if c.valued > 0 and c.unpriced == 0 then
				m.label.Text = string.format("%s • %d предмета\n%s$ вынести", name, c.count, money(c.value))
			elseif c.valued > 0 then
				m.label.Text = string.format("%s • %d предмета\n%s$ + %d без цены", name, c.count, money(c.value), c.unpriced)
			else
				m.label.Text = string.format("%s • %d предмета\nстоимость не передана игрой", name, c.count)
			end
		end

		if scanning then
			lastText = string.format("Лут: идёт поиск... найдено %d", total)
		else
			lastText = string.format("Лут: предметов %d, зданий/групп %d", total, groups)
		end
	end

	lootInfo = function() return lastText end

	local timer = 0
	RunService.Heartbeat:Connect(function(dt)
		timer = timer + dt
		if timer < 1.5 then return end
		timer = 0
		local ok, err = pcall(refresh)
		if not ok then
			lastText = "Лут: ошибка " .. tostring(err)
		end
	end)
end)

----------------------------------------------------------------
-- 8. Бинд наводки + кнопка AIM на экране
----------------------------------------------------------------
safe("бинд наводки", function()
	local held = false
	local toggled = false
	local capturing = nil

	local function bindName(input)
		if input.UserInputType == Enum.UserInputType.Keyboard then
			return "K:" .. input.KeyCode.Name
		end
		if input.UserInputType == Enum.UserInputType.MouseButton2
			or input.UserInputType == Enum.UserInputType.MouseButton3 then
			return "M:" .. input.UserInputType.Name
		end
		return nil
	end

	local function matches(input)
		if CONFIG.AimBind == "" then return false end
		return bindName(input) == CONFIG.AimBind
	end

	UserInputService.InputBegan:Connect(function(input, processed)
		if capturing then
			local name = bindName(input)
			if name then
				if name == "K:Escape" then name = "" end
				CONFIG.AimBind = name
				held = false
				toggled = false
				local cb = capturing
				capturing = nil
				cb()
			end
			return
		end
		if processed then return end
		if matches(input) then
			if CONFIG.AimBindHold then
				held = true
			else
				toggled = not toggled
			end
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if CONFIG.AimBindHold and matches(input) then
			held = false
		end
	end)

	aimGate = function()
		if CONFIG.AimBindHold then return held end
		return toggled
	end

	bindApi.startCapture = function(callback)
		capturing = callback
	end

	bindApi.label = function()
		local b = CONFIG.AimBind
		if b == "" then return "не задан" end
		if b == "M:MouseButton2" then return "ПКМ" end
		if b == "M:MouseButton3" then return "СКМ" end
		return string.sub(b, 3)
	end

	-- Единая мобильная AIM-кнопка: её можно перетаскивать; короткий тап переключает общий toggled.
	local aimButton = Instance.new("TextButton")
	aimButton.Name = "AimButton"
	aimButton.AnchorPoint = Vector2.new(1, 0.5)
	aimButton.Position = UDim2.new(1, -22, 0.5, 110)
	aimButton.Size = UDim2.fromOffset(62, 62)
	aimButton.BackgroundColor3 = COLOR_BG
	aimButton.BackgroundTransparency = 0.12
	aimButton.BorderSizePixel = 0
	aimButton.AutoButtonColor = false
	aimButton.Font = Enum.Font.GothamBold
	aimButton.TextSize = 14
	aimButton.TextColor3 = Color3.new(1, 1, 1)
	aimButton.Text = "AIM"
	aimButton.Visible = false
	aimButton.Parent = screenGui
	Instance.new("UICorner", aimButton).CornerRadius = UDim.new(1, 0)
	local stroke = Instance.new("UIStroke", aimButton)
	stroke.Color = Color3.fromRGB(122, 84, 255)
	stroke.Thickness = 2
	local aimDragging = false
	local aimMoved = false
	local activeAimInput = nil
	local aimDragStart, aimStartPos
	local function finishAimTouch(input)
		if not aimDragging or input ~= activeAimInput then return end
		aimDragging = false
		activeAimInput = nil
		if not aimMoved then toggled = not toggled end
	end
	aimButton.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
			aimDragging = true
			aimMoved = false
			activeAimInput = input
			aimDragStart = input.Position
			aimStartPos = aimButton.Position
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if not aimDragging or not activeAimInput then return end
		local isSameTouch = input == activeAimInput
		local isMouseMove = activeAimInput.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement
		if isSameTouch or isMouseMove then
			local delta = input.Position - aimDragStart
			if math.abs(delta.X) + math.abs(delta.Y) > 16 then aimMoved = true end
			if aimMoved then
				aimButton.Position = UDim2.new(aimStartPos.X.Scale, aimStartPos.X.Offset + delta.X, aimStartPos.Y.Scale, aimStartPos.Y.Offset + delta.Y)
			end
		end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if input == activeAimInput or (activeAimInput and activeAimInput.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseButton1) then
			finishAimTouch(activeAimInput)
		end
	end)

	RunService.Heartbeat:Connect(function()
		aimButton.Visible = UserInputService.TouchEnabled and CONFIG.AimButton and CONFIG.Aim
		aimButton.Text = toggled and "AIM ON" or "AIM"
		stroke.Color = toggled and Color3.fromRGB(80, 220, 120) or Color3.fromRGB(122, 84, 255)
	end)

end)

----------------------------------------------------------------
-- 9. Список игроков: "ник 500м", цвет по роли
----------------------------------------------------------------
safe("список игроков", function()
	local MAX_ROWS = 14

	local panel = Instance.new("Frame")
	panel.Name = "PlayerList"
	panel.AnchorPoint = Vector2.new(1, 0)
	panel.Position = UDim2.new(1, -12, 0, 90)
	panel.Size = UDim2.new(0, 292, 0, 0)
	panel.AutomaticSize = Enum.AutomaticSize.Y
	panel.BackgroundColor3 = Color3.fromRGB(14, 14, 20)
	panel.BackgroundTransparency = 0.22
	panel.BorderSizePixel = 0
	panel.Active = true
	panel.Draggable = true
	panel.Visible = false
	panel.Parent = screenGui
	Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 12)
	local stroke = Instance.new("UIStroke", panel)
	stroke.Color = Color3.fromRGB(70, 70, 78)
	stroke.Transparency = 1

	local pad = Instance.new("UIPadding", panel)
	pad.PaddingTop = UDim.new(0, 8)
	pad.PaddingBottom = UDim.new(0, 8)
	pad.PaddingLeft = UDim.new(0, 10)
	pad.PaddingRight = UDim.new(0, 10)

	local layout = Instance.new("UIListLayout", panel)
	layout.Padding = UDim.new(0, 5)
	layout.SortOrder = Enum.SortOrder.LayoutOrder

	local header = Instance.new("Frame")
	header.LayoutOrder = 0
	header.Size = UDim2.new(1, 0, 0, 22)
	header.BackgroundTransparency = 1
	header.Parent = panel

	local title = Instance.new("TextLabel")
	title.BackgroundTransparency = 1
	title.Size = UDim2.new(1, -54, 1, 0)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 13
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.TextColor3 = Color3.fromRGB(236, 236, 246)
	title.Text = "Игроки"
	title.Parent = header

	local collapsed = false
	local collapseButton = Instance.new("TextButton")
	collapseButton.Size = UDim2.fromOffset(24, 22)
	collapseButton.Position = UDim2.new(1, -24, 0, 0)
	collapseButton.BackgroundColor3 = Color3.fromRGB(36, 36, 48)
	collapseButton.TextColor3 = Color3.new(1, 1, 1)
	collapseButton.Font = Enum.Font.GothamBold
	collapseButton.TextSize = 13
	collapseButton.Text = "−"
	collapseButton.Parent = header
	Instance.new("UICorner", collapseButton).CornerRadius = UDim.new(0, 6)

	local rowsHolder = Instance.new("Frame")
	rowsHolder.LayoutOrder = 1
	rowsHolder.Size = UDim2.new(1, 0, 0, 0)
	rowsHolder.AutomaticSize = Enum.AutomaticSize.Y
	rowsHolder.BackgroundTransparency = 1
	rowsHolder.Parent = panel
	local grid = Instance.new("UIGridLayout", rowsHolder)
	grid.CellSize = UDim2.new(0.5, -3, 0, 18)
	grid.CellPadding = UDim2.fromOffset(6, 3)
	grid.SortOrder = Enum.SortOrder.LayoutOrder

	collapseButton.Activated:Connect(function()
		collapsed = not collapsed
		rowsHolder.Visible = not collapsed
		collapseButton.Text = collapsed and "+" or "−"
	end)

	local rows = {}
	for i = 1, MAX_ROWS + 1 do
		local row = Instance.new("Frame")
		row.LayoutOrder = i
		row.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
		row.BackgroundTransparency = 0.35
		row.Size = UDim2.new(1, 0, 0, 20)
		row.Visible = false
		row.Parent = rowsHolder
		Instance.new("UICorner", row).CornerRadius = UDim.new(0, 5)
		local nameLabel = Instance.new("TextLabel")
		nameLabel.Name = "PlayerName"
		nameLabel.BackgroundTransparency = 1
		nameLabel.Position = UDim2.fromOffset(0, 0)
		nameLabel.Size = UDim2.new(1, -58, 1, 0)
		nameLabel.Font = Enum.Font.GothamMedium
		nameLabel.TextSize = 12
		nameLabel.TextXAlignment = Enum.TextXAlignment.Left
		nameLabel.TextTruncate = Enum.TextTruncate.AtEnd
		nameLabel.Parent = row
		local distanceLabel = Instance.new("TextLabel")
		distanceLabel.Name = "Distance"
		distanceLabel.AnchorPoint = Vector2.new(1, 0)
		distanceLabel.Position = UDim2.new(1, 0, 0, 0)
		distanceLabel.Size = UDim2.fromOffset(54, 20)
		distanceLabel.BackgroundTransparency = 1
		distanceLabel.Font = Enum.Font.GothamBold
		distanceLabel.TextSize = 11
		distanceLabel.TextXAlignment = Enum.TextXAlignment.Right
		distanceLabel.TextColor3 = Color3.fromRGB(190, 190, 205)
		distanceLabel.Parent = row
		rows[i] = row
	end

	local timer = 0
	RunService.Heartbeat:Connect(function(dt)
		panel.Visible = CONFIG.PlayerList
		if not CONFIG.PlayerList then return end
		timer = timer + dt
		if timer < 0.4 then return end
		timer = 0

		local myChar = localPlayer.Character
		local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
		local list = {}
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= localPlayer then
				local char = player.Character
				local root = char and char:FindFirstChild("HumanoidRootPart")
				local distance = 99999
				if root and myRoot then
					distance = (root.Position - myRoot.Position).Magnitude
				end
				table.insert(list, { player = player, distance = distance })
			end
		end
		table.sort(list, function(a, b) return a.distance < b.distance end)

		title.Text = "Игроки: " .. #list
		for i = 1, MAX_ROWS do
			local entry = list[i]
			local row = rows[i]
			if entry then
				row.Visible = true
				local dist = entry.distance < 99999 and (math.floor(entry.distance) .. "м") or "—"
				local nameLabel = row:FindFirstChild("PlayerName")
				local distanceLabel = row:FindFirstChild("Distance")
				if isSafe(entry.player) then
					nameLabel.TextColor3 = Color3.fromRGB(120, 120, 135)
					nameLabel.Text = entry.player.DisplayName .. "  • Party"
				else
					nameLabel.TextColor3 = getColor(entry.player)
					nameLabel.Text = entry.player.DisplayName
				end
				distanceLabel.Text = dist
			else
				row.Visible = false
			end
		end
		local extra = rows[MAX_ROWS + 1]
		if #list > MAX_ROWS then
			extra.Visible = true
			extra:FindFirstChild("PlayerName").TextColor3 = Color3.fromRGB(120, 120, 135)
			extra:FindFirstChild("PlayerName").Text = "... ещё " .. (#list - MAX_ROWS)
			extra:FindFirstChild("Distance").Text = ""
		else
			extra.Visible = false
		end
	end)
end)

----------------------------------------------------------------
-- 10. Сохранение настроек
-- Порядок: writefile (если есть) -> серверный Script (DataStore) -> только на время игры.
----------------------------------------------------------------
safe("конфиг", function()
	local HttpService = game:GetService("HttpService")
	local ReplicatedStorage = game:GetService("ReplicatedStorage")

	local SAVE_KEYS = {
		"ESP", "ShowNames", "ShowDistance", "Highlight", "Boxes", "Skeleton", "Chams", "HealthBar", "WeaponInfo",
		"NameSize", "MaxDistance", "FriendsAsParty", "PartyMembersSafe", "LegacyBoxes",
		"Aim", "LockTarget", "AutoFire", "FireByClick", "WallCheck", "FOV", "Smoothness",
		"MaxAimDistance", "ShowFov", "AimBind", "AimBindHold", "AimButton",
		"CarSpeed", "FlySpeed", "PlayerList", "LootESP", "LootRadius", "LootWholeMap", "LootWords",
		"PoliceWord", "MaskWord", "ItemDetect", "MaskDeep",
	}

	local memory = nil
	local fileName = "ESPAim_" .. tostring(localPlayer.UserId) .. ".json"

	local function snapshot()
		local data = {}
		for _, k in ipairs(SAVE_KEYS) do
			data[k] = CONFIG[k]
		end
		data.AimGroups = CONFIG.AimGroups
		return HttpService:JSONEncode(data)
	end

	local function applySnapshot(json)
		local ok, data = pcall(function()
			return HttpService:JSONDecode(json)
		end)
		if not ok or type(data) ~= "table" then return false end
		for _, k in ipairs(SAVE_KEYS) do
			local v = data[k]
			if k == "AimBindHold" then v = false end
			if v ~= nil and type(v) == type(CONFIG[k]) then
				CONFIG[k] = v
			end
		end
		if type(data.AimGroups) == "table" then
			for group in pairs(CONFIG.AimGroups) do
				if type(data.AimGroups[group]) == "boolean" then
					CONFIG.AimGroups[group] = data.AimGroups[group]
				end
			end
		end
		fovCircle.Size = UDim2.fromOffset(CONFIG.FOV * 2, CONFIG.FOV * 2)
		for _, f in ipairs(refreshers) do
			pcall(f)
		end
		return true
	end

	local function hasFiles()
		return type(writefile) == "function" and type(readfile) == "function"
	end

	configApi.save = function()
		local json = snapshot()
		memory = json
		if hasFiles() then
			local ok, err = pcall(function()
				writefile(fileName, json)
			end)
			if ok then return true, "Сохранено в файл" end
			return false, "Ошибка файла: " .. tostring(err)
		end
		local remote = ReplicatedStorage:FindFirstChild("ESPConfigRemote")
		if remote and remote:IsA("RemoteFunction") then
			local ok, a, b = pcall(function()
				return remote:InvokeServer("save", json)
			end)
			if ok and a then return true, "Сохранено на сервере (DataStore)" end
			return false, "Сервер не сохранил: " .. tostring(ok and b or a)
		end
		return true, "Сохранено только до конца игры (нужен серверный скрипт ESPConfigServer)"
	end

	configApi.load = function()
		if hasFiles() then
			local ok, json = pcall(function()
				return readfile(fileName)
			end)
			if ok and json and applySnapshot(json) then return true, "Загружено из файла" end
		end
		local remote = ReplicatedStorage:FindFirstChild("ESPConfigRemote")
		if remote and remote:IsA("RemoteFunction") then
			local ok, a, b = pcall(function()
				return remote:InvokeServer("load", nil)
			end)
			if ok and a and type(b) == "string" and applySnapshot(b) then
				return true, "Загружено с сервера"
			end
			if ok and a and b == nil then
				return false, "На сервере пока нет сохранения"
			end
		end
		if memory and applySnapshot(memory) then
			return true, "Загружено из памяти (текущая игра)"
		end
		return false, "Сохранённых настроек нет"
	end
end)

----------------------------------------------------------------
-- Старый промежуточный интерфейс отключён: создаётся только MacLib.
----------------------------------------------------------------

print("[ESP_Aim_V28] базовые системы загружены")

-- V22: дополнительные игровые настройки (локальные клиентские эффекты)
CONFIG.Spinbot = false
CONFIG.SpinSpeed = 18
CONFIG.NoRagdoll = false
CONFIG.CarGrip = 1
CONFIG.CarBrake = 1
CONFIG.RainbowCar = false
CONFIG.InstantEnterExit = false
CONFIG.HitChance = 100
CONFIG.VisibleOnly = true
CONFIG.ExcludeFriends = true
CONFIG.TargetTeams = false
CONFIG.RapidFire = false
CONFIG.RapidFireDelay = 0.06
CONFIG.AutoEquip = false
CONFIG.OffscreenArrows = false
CONFIG.BulletTracers = false
CONFIG.Hitmarkers = false
CONFIG.HitNotifications = false
CONFIG.GunSkins = false
CONFIG.LootMinValue = 0
CONFIG.AutoLoot = false
CONFIG.AutoDeposit = false
CONFIG.AutoTransfer = false

local v22OriginalPhysical = setmetatable({}, {__mode = "k"})
local v22RainbowHue = 0
local v22SpinConnection
local v22EffectsConnection
local v22LastCharacter
local v22LastVehicleModel

local function v22GetVehicleRoot()
    local char = localPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local seat = hum and hum.SeatPart
    return seat, seat and seat.AssemblyRootPart
end

local function v22SetVehicleGrip(multiplier)
    local seat, root = v22GetVehicleRoot()
    if not root then return false end
    local model = seat:FindFirstAncestorOfClass("Model") or root:FindFirstAncestorOfClass("Model")
    if not model then return false end
    for _, part in ipairs(model:GetDescendants()) do
        if part:IsA("BasePart") then
            if not v22OriginalPhysical[part] then v22OriginalPhysical[part] = part.CustomPhysicalProperties end
            local old = v22OriginalPhysical[part]
            local density = old and old.Density or 1
            local friction = old and old.Friction or 0.3
            local elasticity = old and old.Elasticity or 0.1
            local fw = old and old.FrictionWeight or 1
            local ew = old and old.ElasticityWeight or 1
            part.CustomPhysicalProperties = PhysicalProperties.new(density, math.clamp(friction * multiplier, 0, 2), elasticity, fw, ew)
        end
    end
    return true
end

local function v22RestoreVehicleGrip()
    for part, props in pairs(v22OriginalPhysical) do
        if part and part.Parent then part.CustomPhysicalProperties = props end
        v22OriginalPhysical[part] = nil
    end
end

local function v22ApplyRagdollGuard()
    local char = localPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum or not CONFIG.NoRagdoll then return end
    if hum.Health > 0 and (hum:GetState() == Enum.HumanoidStateType.Physics or hum:GetState() == Enum.HumanoidStateType.Ragdoll) then
        hum:ChangeState(Enum.HumanoidStateType.GettingUp)
    end
end

local function v22SetRainbow(model, dt)
    if not CONFIG.RainbowCar or not model then return end
    v22RainbowHue = (v22RainbowHue + dt * 0.12) % 1
    local color = Color3.fromHSV(v22RainbowHue, 0.9, 1)
    for _, part in ipairs(model:GetDescendants()) do
        if part:IsA("BasePart") and not part:GetAttribute("V23_OriginalColorSaved") then
            part:SetAttribute("V23_OriginalColorSaved", true)
            part:SetAttribute("V23_OriginalColor", part.Color)
        end
        if part:IsA("BasePart") then part.Color = color end
    end
end

local function v22RestoreRainbow(model)
    if not model then return end
    for _, part in ipairs(model:GetDescendants()) do
        if part:IsA("BasePart") and part:GetAttribute("V23_OriginalColorSaved") then
            local saved = part:GetAttribute("V23_OriginalColor")
            if typeof(saved) == "Color3" then part.Color = saved end
            part:SetAttribute("V23_OriginalColorSaved", nil)
            part:SetAttribute("V23_OriginalColor", nil)
        end
    end
end

local function v22RestorePlayerCamera(hum)
    -- Vehicle scripts often leave CurrentCamera following the old seat after exit.
    task.spawn(function()
        for _ = 1, 8 do
            local cameraNow = workspace.CurrentCamera
            if cameraNow and hum and hum.Parent and not hum.SeatPart then
                cameraNow.CameraType = Enum.CameraType.Custom
                cameraNow.CameraSubject = hum
            end
            task.wait(0.12)
        end
    end)
end

local function v22EnterExitVehicle()
    local char = localPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    if hum.SeatPart then
        hum.Sit = false
        hum:ChangeState(Enum.HumanoidStateType.GettingUp)
        v22RestorePlayerCamera(hum)
        return
    end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local nearest, nearestDist = nil, 12
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("VehicleSeat") and obj.Occupant == nil then
            local dist = (obj.Position - root.Position).Magnitude
            if dist < nearestDist then nearest, nearestDist = obj, dist end
        end
    end
    if nearest then
        nearest:Sit(hum)
        task.delay(0.25, function()
            local cameraNow = workspace.CurrentCamera
            if cameraNow and hum.Parent and hum.SeatPart then
                cameraNow.CameraType = Enum.CameraType.Custom
                cameraNow.CameraSubject = hum
            end
        end)
    end
end

local function v22FindEquippedTool()
    local char = localPlayer.Character
    return char and char:FindFirstChildOfClass("Tool")
end

-- V28upd14: поиск доступных клиенту числовых параметров отдачи и разброса.
-- Работает только с объектами/атрибутами, которые реально видны клиенту.
local v28WeaponOriginals = {}
local v28WeaponMatches = {Recoil = {}, Spread = {}}
local function v28RestoreWeaponParams(kind)
    local list = v28WeaponOriginals[kind] or {}
    for obj, old in pairs(list) do
        pcall(function()
            if old.isAttribute then
                if old.inst and old.inst.Parent then old.inst:SetAttribute(old.name, old.value) end
            elseif obj and obj.Parent then
                obj.Value = old.value
            end
        end)
    end
    v28WeaponOriginals[kind] = {}
end
local function v28ScanWeaponParams(kind, apply)
    local terms = kind == "Recoil" and {"recoil", "kickback", "cameraKick", "viewKick"} or {"spread", "inaccuracy", "bulletDeviation", "dispersion"}
    local roots = {}
    local char = localPlayer.Character
    local backpack = localPlayer:FindFirstChildOfClass("Backpack")
    if char then table.insert(roots, char) end
    if backpack then table.insert(roots, backpack) end
    local okRS, rs = pcall(function() return game:GetService("ReplicatedStorage") end)
    if okRS and rs then table.insert(roots, rs) end
    local found, seen = {}, {}
    local function matches(name)
        local low = string.lower(tostring(name))
        for _, term in ipairs(terms) do if string.find(low, string.lower(term), 1, true) then return true end end
        return false
    end
    local function saveAndZero(obj, setter, getter, label)
        if seen[obj] then return end
        seen[obj] = true
        table.insert(found, label)
        if apply then
            v28WeaponOriginals[kind] = v28WeaponOriginals[kind] or {}
            if not v28WeaponOriginals[kind][obj] then
                v28WeaponOriginals[kind][obj] = {value = getter(), setter = setter}
            end
            pcall(setter, 0)
        end
    end
    for _, root in ipairs(roots) do
        local descendants = {}
        pcall(function() descendants = root:GetDescendants() end)
        for _, inst in ipairs(descendants) do
            if inst:IsA("NumberValue") or inst:IsA("IntValue") then
                if matches(inst.Name) then
                    saveAndZero(inst, function(v) inst.Value = v end, function() return inst.Value end, inst:GetFullName())
                end
            end
            local attrs = {}
            pcall(function() attrs = inst:GetAttributes() end)
            for attrName, attrValue in pairs(attrs) do
                if matches(attrName) and type(attrValue) == "number" then
                    local key = inst:GetFullName() .. " [Attribute: " .. attrName .. "]"
                    local token = {inst = inst, name = attrName}
                    saveAndZero(token, function(v) inst:SetAttribute(attrName, v) end, function() return attrValue end, key)
                    if apply then
                        local saved = v28WeaponOriginals[kind][token]
                        if saved then saved.isAttribute = true; saved.inst = inst; saved.name = attrName end
                    end
                end
            end
        end
    end
    v28WeaponMatches[kind] = found
    return found
end
local function v28SetWeaponParamMode(kind, enabled)
    if not enabled then v28RestoreWeaponParams(kind); return 0 end
    local found = v28ScanWeaponParams(kind, true)
    return #found
end

local v22ToolConnections = {}
local function v22BindTool(tool)
    if not tool or not tool:IsA("Tool") or v22ToolConnections[tool] then return end
    v22ToolConnections[tool] = tool.Activated:Connect(function()
        -- Hook point for the game's own weapon controller. No unknown RemoteEvents are invoked.
    end)
end

local function v22AutoEquip()
    if not CONFIG.AutoEquip then return end
    local char = localPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local backpack = localPlayer:FindFirstChildOfClass("Backpack")
    if not hum or not backpack or char:FindFirstChildOfClass("Tool") then return end
    local tool = backpack:FindFirstChildOfClass("Tool")
    if tool then hum:EquipTool(tool) end
end

local v22Heartbeat = RunService.Heartbeat:Connect(function(dt)
    local char = localPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if char ~= v22LastCharacter then v22LastCharacter = char end
    if CONFIG.Spinbot and root and not (hum and hum.SeatPart) then
        root.AssemblyAngularVelocity = Vector3.new(0, CONFIG.SpinSpeed, 0)
    end
    v22ApplyRagdollGuard()
    v22AutoEquip()
    local seat, vehicleRoot = v22GetVehicleRoot()
    if seat and vehicleRoot then
        if CONFIG.CarSpeed and CONFIG.CarSpeed > 0 and seat:IsA("VehicleSeat") and seat.ThrottleFloat > 0 then
            local forward = seat.CFrame.LookVector
            local flat = Vector3.new(forward.X, 0, forward.Z)
            if flat.Magnitude > 0.01 then
                flat = flat.Unit
                local vel = vehicleRoot.AssemblyLinearVelocity
                local speed = Vector3.new(vel.X, 0, vel.Z):Dot(flat)
                if speed < CONFIG.CarSpeed then
                    local lateral = Vector3.new(vel.X, 0, vel.Z) - flat * speed
                    local nextSpeed = math.min(CONFIG.CarSpeed, speed + (CONFIG.BoostAccel or 70) * dt)
                    vehicleRoot.AssemblyLinearVelocity = Vector3.new((flat * nextSpeed + lateral).X, vel.Y, (flat * nextSpeed + lateral).Z)
                end
            end
        end
        if CONFIG.CarGrip and CONFIG.CarGrip ~= 1 then v22SetVehicleGrip(CONFIG.CarGrip) end
        local model = seat:FindFirstAncestorOfClass("Model")
        if CONFIG.RainbowCar then
            v22LastVehicleModel = model
            v22SetRainbow(model, dt)
        elseif v22LastVehicleModel then
            v22RestoreRainbow(v22LastVehicleModel)
            v22LastVehicleModel = nil
        end
    else
        if v22LastVehicleModel then v22RestoreRainbow(v22LastVehicleModel); v22LastVehicleModel = nil end
        if next(v22OriginalPhysical) then v22RestoreVehicleGrip() end
    end
end)

local function v25HookVehicleCamera(character)
    local hum = character:WaitForChild("Humanoid", 10)
    if not hum then return end
    hum.Seated:Connect(function(active)
        if not active then
            v22RestorePlayerCamera(hum)
        end
    end)
end
if localPlayer.Character then task.spawn(v25HookVehicleCamera, localPlayer.Character) end

local v22CharacterAdded = localPlayer.CharacterAdded:Connect(function(character)
    task.spawn(v25HookVehicleCamera, character)
    task.wait(0.5)
    local hum = character:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.StateChanged:Connect(function(_, newState)
            if CONFIG.NoRagdoll and (newState == Enum.HumanoidStateType.Ragdoll or newState == Enum.HumanoidStateType.Physics) then
                task.defer(v22ApplyRagdollGuard)
            end
        end)
    end
end)

-- V28 menu powered by the embedded original MacLib source.
local camera = workspace.CurrentCamera
local viewportSize = camera and camera.ViewportSize or Vector2.new(800, 600)
local desiredWidth = UserInputService.TouchEnabled and 620 or 760
local desiredHeight = UserInputService.TouchEnabled and 720 or 560
local menuWidth = math.max(280, math.min(desiredWidth, viewportSize.X - 20))
local menuHeight = math.max(260, math.min(desiredHeight, viewportSize.Y - 20))
local Window = MacLib:Window({
    Title = "BODYCAM",
    Subtitle = "BODYCAM  •  TACTICAL SYSTEMS",
    Size = UDim2.fromOffset(menuWidth, menuHeight),
    AcrylicBlur = true,
    ShowUserInfo = true,
    DragStyle = 2, -- перетаскивание за свободную область всего окна, не за кнопку «−»
})
MacLib:SetFolder("BODYCAM")

local group = Window:TabGroup()
local tabs = {
    AimBot = group:Tab({Name = "AimBot", Image = "rbxassetid://10734950309"}),
    Visual = group:Tab({Name = "Visual", Image = "rbxassetid://10734950309"}),
    Player = group:Tab({Name = "Player", Image = "rbxassetid://10734950309"}),
    Cars = group:Tab({Name = "Cars", Image = "rbxassetid://10734950309"}),
    Other = group:Tab({Name = "Other", Image = "rbxassetid://10734950309"}),
    Settings = group:Tab({Name = "Settings", Image = "rbxassetid://10734950309"}),
}


local function section(tab, side, heading)
    local s = tab:Section({Side = side, Name = heading})
    s:Header({Text = heading})
    return s
end
local function toggle(s, label, key, callback)
    s:Toggle({Name = label, Default = CONFIG[key] == true, Callback = function(value)
        CONFIG[key] = value
        if callback then callback(value) end
    end}, "V28_" .. key)
end
local function slider(s, label, key, min, max, default, precision, onChange, step)
    s:Slider({Name = label, Minimum = min, Maximum = max, Default = CONFIG[key] or default,
        Precision = precision or 0, Step = step, DisplayMethod = "Value", Callback = function(value)
            CONFIG[key] = value
            if onChange then onChange(value) end
        end}, "V28_" .. key)
end
local function button(s, label, callback)
    s:Button({Name = label, Callback = callback})
end


-- PLAYER MINIMAP + PROXIMITY ALERT
-- Uses existing role detection/colors; radar range is 500 Roblox studs.
local minimapGui = Instance.new("ScreenGui")
minimapGui.Name = "V28_PlayerMinimap"
minimapGui.ResetOnSpawn = false
minimapGui.IgnoreGuiInset = true
minimapGui.Parent = startupPlayerGui
local radar = Instance.new("Frame")
radar.Name = "Radar"
radar.Size = UDim2.fromOffset(164, 164)
radar.Position = UDim2.new(1, -184, 1, -194)
radar.BackgroundColor3 = Color3.fromRGB(12, 15, 20)
radar.BackgroundTransparency = 0.22
radar.BorderSizePixel = 0
radar.Visible = CONFIG.MinimapEnabled
radar.Parent = minimapGui
local radarCorner = Instance.new("UICorner")
radarCorner.CornerRadius = UDim.new(1, 0)
radarCorner.Parent = radar
local radarStroke = Instance.new("UIStroke")
radarStroke.Color = Color3.fromRGB(180, 190, 205)
radarStroke.Transparency = 0.55
radarStroke.Parent = radar
local radarCenter = Instance.new("Frame")
radarCenter.Size = UDim2.fromOffset(8, 8)
radarCenter.AnchorPoint = Vector2.new(0.5, 0.5)
radarCenter.Position = UDim2.fromScale(0.5, 0.5)
radarCenter.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
radarCenter.BorderSizePixel = 0
radarCenter.Parent = radar
local centerCorner = Instance.new("UICorner")
centerCorner.CornerRadius = UDim.new(1, 0)
centerCorner.Parent = radarCenter
local radarDots = {}
local proximityInside = {}
local RADAR_RANGE_STUDS = 500
local function getRadarDot(player)
    local dot = radarDots[player]
    if dot and dot.Parent then return dot end
    dot = Instance.new("Frame")
    dot.Name = "PlayerDot_" .. player.UserId
    dot.Size = UDim2.fromOffset(7, 7)
    dot.AnchorPoint = Vector2.new(0.5, 0.5)
    dot.BorderSizePixel = 0
    dot.Parent = radar
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = dot
    radarDots[player] = dot
    return dot
end
local function removeRadarDot(player)
    if radarDots[player] then radarDots[player]:Destroy(); radarDots[player] = nil end
    proximityInside[player] = nil
end
Players.PlayerRemoving:Connect(removeRadarDot)
local radarAccumulator = 0
RunService.Heartbeat:Connect(function(dt)
    radarAccumulator += dt
    if radarAccumulator < 0.12 then return end
    radarAccumulator = 0
    radar.Visible = CONFIG.MinimapEnabled == true
    local myChar = localPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= localPlayer then
            local character = player.Character
            local root = character and character:FindFirstChild("HumanoidRootPart")
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            if root and humanoid and humanoid.Health > 0 and myRoot then
                local delta = root.Position - myRoot.Position
                local distanceStuds = delta.Magnitude
                local distanceMeters = distanceStuds * 0.28
                if CONFIG.MinimapEnabled then
                    local dot = getRadarDot(player)
                    local localOffset = myRoot.CFrame:VectorToObjectSpace(Vector3.new(delta.X, 0, delta.Z))
                    local scale = math.min(1, Vector2.new(localOffset.X, localOffset.Z).Magnitude / RADAR_RANGE_STUDS)
                    local px = math.clamp(localOffset.X / RADAR_RANGE_STUDS, -1, 1) * 70
                    local py = math.clamp(localOffset.Z / RADAR_RANGE_STUDS, -1, 1) * 70
                    dot.Position = UDim2.new(0.5, px, 0.5, py)
                    dot.BackgroundColor3 = getColor(player)
                    dot.Visible = distanceStuds <= RADAR_RANGE_STUDS
                elseif radarDots[player] then
                    radarDots[player].Visible = false
                end
                if CONFIG.ProximityAlertEnabled then
                    local threshold = math.max(1, tonumber(CONFIG.ProximityAlertDistance) or 100)
                    if distanceMeters <= threshold and not proximityInside[player] then
                        proximityInside[player] = true
                        Window:Notify({Title = "Игрок рядом", Description = player.Name .. " приблизился на " .. tostring(math.floor(distanceMeters)) .. " м", Lifetime = 4})
                    elseif distanceMeters > threshold + 15 then
                        proximityInside[player] = false
                    end
                else
                    proximityInside[player] = false
                end
            else
                if radarDots[player] then radarDots[player].Visible = false end
                proximityInside[player] = false
            end
        end
    end
end)

-- AIMBOT: переключатели управляют уже существующими aimStep / aimGate системами.
do
    local a = section(tabs.AimBot, "Left", "Targeting")
    toggle(a, "Aim Assist", "Aim", function(on) if not on then lockedPlayer = nil end end)
    toggle(a, "Lock Target", "LockTarget", function() lockedPlayer = nil end)
    toggle(a, "Auto Fire", "AutoFire")
    toggle(a, "Wall Check", "WallCheck")
    toggle(a, "Show FOV Circle", "ShowFov")
    button(a, "Назначить клавишу AIM: " .. bindApi.label(), function()
        bindApi.startCapture(function()
            Window:Notify({Title = "AIM bind", Description = "Клавиша назначена: " .. bindApi.label(), Lifetime = 4})
        end)
        Window:Notify({Title = "AIM bind", Description = "Теперь нажми нужную клавишу на клавиатуре. Esc — снять бинд.", Lifetime = 5})
    end)
    button(a, "📎 Показать / скрыть мобильную кнопку AIM", function()
        CONFIG.AimButton = not CONFIG.AimButton
    end)
    a:Slider({Name = "FOV Radius", Minimum = 20, Maximum = 500, Default = CONFIG.FOV or 170, Precision = 0, Step = 10, DisplayMethod = "Value", DisplayOnly = true, Callback = function(value) CONFIG.FOV = value end}, "V28_FOV")
    a:Slider({Name = "Aim Speed", Minimum = 10, Maximum = 100, Default = math.clamp(math.floor((CONFIG.Smoothness or 0.6) * 100 / 10 + 0.5) * 10, 10, 100), Precision = 0, Step = 10, DisplayMethod = "Value", Callback = function(value) CONFIG.Smoothness = math.clamp(value / 100, 0.1, 1) end}, "V28_AimSpeed")
    slider(a, "Max Aim Distance", "MaxAimDistance", 50, 2000, 500, 0)
    slider(a, "Fire Radius", "FireRadius", 10, 250, 60, 0, nil, 10)
    local b = section(tabs.AimBot, "Right", "Target Parts")
    local partOptions = {"Head", "HumanoidRootPart", "UpperTorso", "Torso"}
    b:Dropdown({Name = "Target Part", Search = false, Multi = false, Required = true,
        Options = partOptions, Default = 1, Callback = function(value)
            if table.find(partOptions, value) then CONFIG.TargetPart = value end
        end}, "V28_TargetPart")
    b:Toggle({Name = "Target Head", Default = CONFIG.AimGroups.Head, Callback = function(value) CONFIG.AimGroups.Head = value end}, "V28_AimHead")
    b:Toggle({Name = "Target Body", Default = CONFIG.AimGroups.Body, Callback = function(value) CONFIG.AimGroups.Body = value end}, "V28_AimBody")
    b:Toggle({Name = "Target Arms", Default = CONFIG.AimGroups.Arms, Callback = function(value) CONFIG.AimGroups.Arms = value end}, "V28_AimArms")
    b:Toggle({Name = "Target Legs", Default = CONFIG.AimGroups.Legs, Callback = function(value) CONFIG.AimGroups.Legs = value end}, "V28_AimLegs")
    button(b, "Clear / Switch Target", function() lockedPlayer = nil end)
end

-- VISUAL: существующие ESP overlay, chams, skeleton и loot markers.
do
    local v = section(tabs.Visual, "Left", "Player ESP")
    toggle(v, "ESP Enabled", "ESP")
    toggle(v, "Names", "ShowNames")
    toggle(v, "Distance", "ShowDistance")
    toggle(v, "Corner 2D Boxes", "Boxes", function(on) CONFIG.LegacyBoxes = on end)
    toggle(v, "Highlight", "Highlight")
    toggle(v, "Chams", "Chams")
    toggle(v, "Skeleton", "Skeleton")
    toggle(v, "Health Bar", "HealthBar", function(on)
        for _, data in pairs(tracked) do
            if data.healthLabel then data.healthLabel.Visible = on end
        end
    end)
    toggle(v, "Weapon Info", "WeaponInfo", function(on)
        for player, data in pairs(tracked) do
            if data.weaponIcon and data.weaponFallback then
                local character = player.Character
                local tool = character and character:FindFirstChildOfClass("Tool")
                local icon = ""
                if tool then
                    icon = tool.TextureId or tool:GetAttribute("Icon") or tool:GetAttribute("IconId") or ""
                    if type(icon) == "number" then icon = "rbxassetid://" .. tostring(icon) end
                end
                data.weaponIcon.Image = tostring(icon or "")
                data.weaponIcon.Visible = on and data.weaponIcon.Image ~= ""
                data.weaponFallback.Visible = on and data.weaponIcon.Image == ""
            end
        end
    end)
    toggle(v, "Corner Box Style", "LegacyBoxes")
    local r = section(tabs.Visual, "Right", "Loot & Range")
    toggle(r, "Loot ESP", "LootESP")
    toggle(r, "Loot Whole Map", "LootWholeMap")
    toggle(r, "Fullbright", "Fullbright", function(value) applyFullbright(value) end)
    toggle(r, "Player Minimap", "MinimapEnabled")
    toggle(r, "Proximity Notifications", "ProximityAlertEnabled")
    slider(r, "Alert Distance (meters)", "ProximityAlertDistance", 25, 500, 100, 0, nil, 25)
    slider(r, "ESP Max Distance", "MaxDistance", 50, 3000, 1000, 0)
    slider(r, "Loot Scan Radius", "LootRadius", 50, 3000, 500, 0)
end

-- PLAYER: local movement controls already implemented in V19.
do
    local p = section(tabs.Player, "Left", "Movement")
    toggle(p, "Fly", "Fly")
    p:Keybind({Name = "Fly Keybind", Default = Enum.KeyCode.F, Callback = function()
        CONFIG.Fly = not CONFIG.Fly
        Window:Notify({Title = "Fly", Description = CONFIG.Fly and "Включено" or "Выключено", Lifetime = 2})
    end}, "V28_FlyBind")
    slider(p, "Fly Speed", "FlySpeed", 10, 250, 80, 0, nil, 10)
    toggle(p, "Noclip", "Noclip")
    p:Keybind({Name = "Noclip Keybind", Default = Enum.KeyCode.N, Callback = function()
        CONFIG.Noclip = not CONFIG.Noclip
        if not CONFIG.Noclip then pcall(restoreNoclip) end
        Window:Notify({Title = "Noclip", Description = CONFIG.Noclip and "Включён" or "Выключен", Lifetime = 2})
    end}, "V28_NoclipBind")
    toggle(p, "Custom WalkSpeed", "WalkSpeedEnabled")
    slider(p, "WalkSpeed", "WalkSpeedValue", 10, 100, 20, 0, nil, 10)
    toggle(p, "Jump Boost", "JumpBoostEnabled")
    slider(p, "Jump Power / Height", "JumpBoostValue", 10, 150, 50, 0)
    local q = section(tabs.Player, "Right", "Party & Roles")
    toggle(q, "Friends Are Safe", "FriendsAsParty")
    toggle(q, "Party Members Are Safe", "PartyMembersSafe")
    toggle(q, "Detect Police By Items", "ItemDetect")
    toggle(q, "Deep Mask Detection", "MaskDeep")
    toggle(q, "Player List", "PlayerList")
end

-- CARS: boost uses the current VehicleSeat and existing acceleration loop.
do
    local c = section(tabs.Cars, "Left", "Vehicle Handling")
    c:Keybind({Name = "Vehicle Boost Keybind", Default = Enum.KeyCode.B, Callback = function()
        CONFIG.SpeedBoost = not CONFIG.SpeedBoost
        Window:Notify({Title = "Vehicle Boost", Description = CONFIG.SpeedBoost and "Включён" or "Выключен", Lifetime = 2})
    end}, "V28_VehicleBoostBind")
    slider(c, "Vehicle Top Speed", "CarSpeed", 0, 300, 0, 0, nil, 10)
    slider(c, "Boost Acceleration", "BoostAccel", 10, 250, 70, 0, nil, 10)
    slider(c, "Boost Max Speed", "BoostMaxSpeed", 20, 350, 140, 0, nil, 10)
    local d = section(tabs.Cars, "Right", "Vehicle Status")
    button(d, "Reset Vehicle Speed", function() CONFIG.CarSpeed = 0 end)
    d:Paragraph({Header = "How it works", Body = "Назначь клавишу Vehicle Boost. Буст работает при нажатии газа, пока включён переключатель или активирован бинд. Скорости задаются ползунками выше."})
end

-- OTHER: role filters and configuration helpers.
do
    local o = section(tabs.Other, "Left", "Role Filters")
    o:Input({Name = "Police Keywords", Placeholder = "police, cop...", AcceptedCharacters = "All",
        Callback = function(value) CONFIG.PoliceWord = value end}, "V28_PoliceWords")
    o:Input({Name = "Mask Keywords", Placeholder = "mask...", AcceptedCharacters = "All",
        Callback = function(value) CONFIG.MaskWord = value end}, "V28_MaskWords")
    o:Input({Name = "Loot Keywords", Placeholder = "loot, collect...", AcceptedCharacters = "All",
        Callback = function(value) CONFIG.LootWords = value end}, "V28_LootWords")
    local z = section(tabs.Other, "Right", "Utilities & Auto Discovery")
    button(z, "Scan Game Objects", function()
        local report = runDiscovery()
        Window:Notify({Title = "V21 Auto Discovery", Description = "Сканирование завершено. Подробности в Output.", Lifetime = 6})
    end)
    z:Paragraph({Header = "Discovery", Body = "Сканер перечисляет инструменты, сиденья машин, ProximityPrompt, модули и RemoteEvents. Он не вызывает неизвестные RemoteEvents."})
    button(z, "Switch Aim Target", function() lockedPlayer = nil end)
    button(z, "Restore Noclip / Collisions", function()
        CONFIG.Noclip = false
        pcall(restoreNoclip)
    end)
    toggle(z, "UI Blur", "UIBlur", function(value) Window:SetAcrylicBlurState(value) end)
end

-- V22: дополнительные элементы управления. Каждый переключатель подключён к обработчику.
do
    local p = section(tabs.Player, "Right", "Extra Player")
    toggle(p, "Spinbot", "Spinbot")
    slider(p, "Spin Speed", "SpinSpeed", 10, 60, 20, 0, nil, 10)
    toggle(p, "Anti-Ragdoll", "NoRagdoll")
    toggle(p, "Auto Equip Tool", "AutoEquip")
    local c = section(tabs.Cars, "Right", "Advanced Vehicle")
    slider(c, "Grip Multiplier", "CarGrip", 0.2, 2, 1, 1, function(value) CONFIG.CarGrip = value; if value == 1 then v22RestoreVehicleGrip() end end, 0.1)
    toggle(c, "Rainbow Vehicle", "RainbowCar")
    button(c, "Enter / Exit Nearest Vehicle", v22EnterExitVehicle)
    button(c, "Restore Vehicle Grip", v22RestoreVehicleGrip)
    local a = section(tabs.AimBot, "Right", "Weapon Controls")
    toggle(a, "Rapid Fire Mode", "RapidFire", function(value) if value then CONFIG.AutoFire = true; CONFIG.FireDelay = CONFIG.RapidFireDelay else CONFIG.AutoFire = false end end)
    slider(a, "Rapid Fire Delay", "RapidFireDelay", 0.04, 0.5, 0.06, 2, function(value) CONFIG.RapidFireDelay = value; if CONFIG.RapidFire then CONFIG.FireDelay = value end end)
    toggle(a, "No Recoil (game API scan)", "NoRecoil", function(on)
        local count = v28SetWeaponParamMode("Recoil", on)
        Window:Notify({Title = "No Recoil", Description = on and ("Найдено параметров: " .. tostring(count)) or "Исходные значения восстановлены", Lifetime = 5})
    end)
    toggle(a, "No Spread (client-visible params)", "NoSpread", function(on)
        local count = v28SetWeaponParamMode("Spread", on)
        Window:Notify({Title = "No Spread", Description = on and ("Найдено параметров: " .. tostring(count)) or "Исходные значения восстановлены", Lifetime = 5})
    end)
    slider(a, "Hit Chance", "HitChance", 1, 100, 100, 0)
    a:Paragraph({Header = "No Recoil / No Spread", Body = "Автопоиск проверяет видимые клиенту NumberValue/IntValue и числовые Attributes по названиям. Если параметры хранятся внутри закрытого ModuleScript или управляются сервером, клиент их не обнаружит."})
    a:Paragraph({Header = "Auto Reload", Body = "Автоперезарядка пока не подключена: игра использует собственную систему оружия. Нужны название/структура ammo и событие reload из оружейного скрипта; без них универсальная перезарядка не сработает."})
    toggle(a, "Visible Targets Only", "VisibleOnly", function(value) CONFIG.WallCheck = value end)
    toggle(a, "Exclude Friends", "ExcludeFriends")
    toggle(a, "Target Same Team Only", "TargetTeams")
    local v = section(tabs.Visual, "Right", "Additional Visuals")
    v:Paragraph({Header = "Дополнительные визуалы", Body = "Постоянные ESP-метки, имена, дистанция, боксы, Highlight, Chams, Skeleton, Health Bar и Loot ESP подключены. Трассеры пуль и подтверждения попаданий требуют событий от оружейной системы игры."})
    local o = section(tabs.Other, "Left", "Loot Options")
    button(o, "Scan Game Objects", function()
        local report = runDiscovery()
        Window:Notify({Title = "V22 Scan", Description = "Сканирование завершено. Результат в Output.", Lifetime = 5})
    end)
    o:Paragraph({Header = "Integration status", Body = "Aim assist, ESP, movement, vehicle boost/grip, rainbow vehicle, anti-ragdoll and auto-equip have local implementations. Weapon spread/recoil, server-side firing, hit confirmation, skins, loot collection, deposits and transfers require the corresponding game-owned weapon/economy APIs; this client does not call unknown RemoteEvents or pretend those systems are connected."})
end

-- SETTINGS: native MacLib configuration controls.
do
    tabs.Settings:InsertConfigSection("Left")
    local info = section(tabs.Settings, "Right", "Настройки интерфейса")
    info:Paragraph({
        Header = "Управление меню",
        Body = "Выбери поле ниже и нажми клавишу, которой нужно сворачивать и разворачивать меню. По умолчанию RightControl. Кнопка «−» сворачивает меню в кружок MENU. Окно можно перетаскивать за свободную область."
    })
    info:Keybind({Name = "Клавиша меню", Default = Enum.KeyCode.RightControl, Blacklist = {Enum.KeyCode.Unknown}, onBinded = function(key)
        if key then Window:SetKeybind(key) end
    end}, "V28_MenuKeybind")
    button(info, "Reset Target", function()
        lockedPlayer = nil
    end)
end

Window.onUnloaded(function()
    CONFIG.Aim = false
    CONFIG.AutoFire = false
    CONFIG.Fly = false
    CONFIG.Noclip = false
    CONFIG.SpeedBoost = false
    CONFIG.WalkSpeedEnabled = false
    CONFIG.JumpBoostEnabled = false
    CONFIG.Fullbright = false
    pcall(restoreNoclip)
    pcall(applyLocalMovement)
    pcall(applyFullbright, false)
    CONFIG.Spinbot = false
    CONFIG.NoRagdoll = false
    CONFIG.RainbowCar = false
    v22Heartbeat:Disconnect()
    v22CharacterAdded:Disconnect()
    v22RestoreVehicleGrip()
    if v21MovementConnection then v21MovementConnection:Disconnect() end
end)

-- Поддерживаем локальные параметры включёнными, даже если другой LocalScript их периодически сбрасывает.
local v21MovementConnection = RunService.RenderStepped:Connect(function()
    pcall(applyLocalMovement)
end)

tabs.AimBot:Select()
print("[ESP_Aim_V28upd16] BODYCAM MacLib menu loaded")
