
-- loadstring(game:HttpGet("https://raw.githubusercontent.com/LiarRise/FLN-X/refs/heads/main/README.md"))()

-- GUI Player Selector for AcceptCarry
local Players = game:GetService('Players')
local ReplicatedStorage = game:GetService('ReplicatedStorage')
local TweenService = game:GetService('TweenService')
local Remote = ReplicatedStorage:WaitForChild('Remotes')
    :WaitForChild('AcceptCarry')

-- สร้าง ScreenGui
local screenGui = Instance.new('ScreenGui')
screenGui.Name = 'PlayerSelectorGUI'
screenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')

-- สร้าง Main Frame
local mainFrame = Instance.new('Frame')
mainFrame.Size = UDim2.new(0, 350, 0, 400)
mainFrame.Position = UDim2.new(0.5, -175, 0.5, -200)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui

-- Corner Radius
local corner = Instance.new('UICorner')
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = mainFrame

-- Drop Shadow
local shadow = Instance.new('ImageLabel')
shadow.Size = UDim2.new(1, 20, 1, 20)
shadow.Position = UDim2.new(0, -10, 0, -10)
shadow.BackgroundTransparency = 1
shadow.Image = 'rbxassetid://1316045217'
shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
shadow.ImageTransparency = 0.8
shadow.ScaleType = Enum.ScaleType.Slice
shadow.SliceCenter = Rect.new(10, 10, 118, 118)
shadow.Parent = mainFrame
shadow.ZIndex = -1

-- Title Bar
local titleBar = Instance.new('Frame')
titleBar.Size = UDim2.new(1, 0, 0, 40)
titleBar.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
titleBar.BorderSizePixel = 0
titleBar.Parent = mainFrame

local titleCorner = Instance.new('UICorner')
titleCorner.CornerRadius = UDim.new(0, 12)
titleCorner.Parent = titleBar

local title = Instance.new('TextLabel')
title.Size = UDim2.new(1, 0, 1, 0)
title.BackgroundTransparency = 1
title.Text = '🎮 Player Selector'
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.Parent = titleBar

-- Close Button
local closeButton = Instance.new('TextButton')
closeButton.Size = UDim2.new(0, 30, 0, 30)
closeButton.Position = UDim2.new(1, -35, 0, 5)
closeButton.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
closeButton.Text = '×'
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.TextSize = 20
closeButton.Font = Enum.Font.GothamBold
closeButton.Parent = titleBar

local closeCorner = Instance.new('UICorner')
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = closeButton

-- Content Frame
local contentFrame = Instance.new('Frame')
contentFrame.Size = UDim2.new(1, -20, 1, -60)
contentFrame.Position = UDim2.new(0, 10, 0, 50)
contentFrame.BackgroundTransparency = 1
contentFrame.Parent = mainFrame

-- Player Count
local playerCount = Instance.new('TextLabel')
playerCount.Size = UDim2.new(1, 0, 0, 25)
playerCount.BackgroundTransparency = 1
playerCount.Text = 'ผู้เล่นออนไลน์: 0'
playerCount.TextColor3 = Color3.fromRGB(200, 200, 200)
playerCount.TextSize = 14
playerCount.Font = Enum.Font.Gotham
playerCount.Parent = contentFrame

-- Search Box
local searchBox = Instance.new('TextBox')
searchBox.Size = UDim2.new(1, 0, 0, 35)
searchBox.Position = UDim2.new(0, 0, 0, 30)
searchBox.PlaceholderText = '🔍 ค้นหาผู้เล่น...'
searchBox.Text = ''
searchBox.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
searchBox.TextColor3 = Color3.fromRGB(255, 255, 255)
searchBox.TextSize = 14
searchBox.Font = Enum.Font.Gotham
searchBox.Parent = contentFrame

local searchCorner = Instance.new('UICorner')
searchCorner.CornerRadius = UDim.new(0, 8)
searchCorner.Parent = searchBox

local searchPadding = Instance.new('UIPadding')
searchPadding.PaddingLeft = UDim.new(0, 10)
searchPadding.Parent = searchBox

-- Player List Scrolling Frame
local scrollFrame = Instance.new('ScrollingFrame')
scrollFrame.Size = UDim2.new(1, 0, 0, 200)
scrollFrame.Position = UDim2.new(0, 0, 0, 75)
scrollFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
scrollFrame.BorderSizePixel = 0
scrollFrame.ScrollBarThickness = 6
scrollFrame.Parent = contentFrame

local scrollCorner = Instance.new('UICorner')
scrollCorner.CornerRadius = UDim.new(0, 8)
scrollCorner.Parent = scrollFrame

local listLayout = Instance.new('UIListLayout')
listLayout.Padding = UDim.new(0, 5)
listLayout.Parent = scrollFrame

-- Selected Player Display
local selectedFrame = Instance.new('Frame')
selectedFrame.Size = UDim2.new(1, 0, 0, 50)
selectedFrame.Position = UDim2.new(0, 0, 0, 285)
selectedFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
selectedFrame.Parent = contentFrame

local selectedCorner = Instance.new('UICorner')
selectedCorner.CornerRadius = UDim.new(0, 8)
selectedCorner.Parent = selectedFrame

local selectedLabel = Instance.new('TextLabel')
selectedLabel.Size = UDim2.new(0.5, -5, 1, 0)
selectedLabel.BackgroundTransparency = 1
selectedLabel.Text = 'เลือกแล้ว: ไม่มี'
selectedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
selectedLabel.TextSize = 14
selectedLabel.Font = Enum.Font.Gotham
selectedLabel.Parent = selectedFrame

local selectedPadding = Instance.new('UIPadding')
selectedPadding.PaddingLeft = UDim.new(0, 10)
selectedPadding.Parent = selectedLabel

-- Send Button
local sendButton = Instance.new('TextButton')
sendButton.Size = UDim2.new(0.5, -5, 1, 0)
sendButton.Position = UDim2.new(0.5, 5, 0, 0)
sendButton.BackgroundColor3 = Color3.fromRGB(80, 180, 80)
sendButton.Text = '🚀 ส่ง AcceptCarry'
sendButton.TextColor3 = Color3.fromRGB(255, 255, 255)
sendButton.TextSize = 14
sendButton.Font = Enum.Font.GothamBold
sendButton.Parent = selectedFrame

local sendCorner = Instance.new('UICorner')
sendCorner.CornerRadius = UDim.new(0, 8)
sendCorner.Parent = sendButton

-- Variables
local selectedPlayer = nil
local playerButtons = {}

-- อัพเดตรายชื่อผู้เล่น
local function updatePlayerList()
    local allPlayers = Players:GetPlayers()
    local searchText = string.lower(searchBox.Text)

    -- Clear existing buttons
    for _, button in pairs(playerButtons) do
        button:Destroy()
    end
    playerButtons = {}

    -- Update player count
    playerCount.Text = 'ผู้เล่นออนไลน์: '
        .. #allPlayers

    -- Create player buttons
    for i, player in ipairs(allPlayers) do
        if
            searchText == ''
            or string.find(string.lower(player.Name), searchText)
        then
            local playerButton = Instance.new('TextButton')
            playerButton.Size = UDim2.new(1, -10, 0, 40)
            playerButton.Position = UDim2.new(0, 5, 0, (i - 1) * 45)
            playerButton.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
            playerButton.Text = '👤 ' .. player.DisplayName .. " (@" .. player.Name .. ")"

            playerButton.TextColor3 = Color3.fromRGB(255, 255, 255)
            playerButton.TextSize = 14
            playerButton.Font = Enum.Font.Gotham
            playerButton.Parent = scrollFrame

            local buttonCorner = Instance.new('UICorner')
            buttonCorner.CornerRadius = UDim.new(0, 6)
            buttonCorner.Parent = playerButton

            -- Select player on click
            playerButton.MouseButton1Click:Connect(function()
                selectedPlayer = player
                selectedLabel.Text = 'เลือกแล้ว: '
                    .. player.Name

                -- Reset all buttons
                for _, btn in pairs(playerButtons) do
                    btn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
                end

                -- Highlight selected button
                playerButton.BackgroundColor3 = Color3.fromRGB(90, 120, 200)
            end)

            table.insert(playerButtons, playerButton)
        end
    end

    -- Update scroll frame size
    scrollFrame.CanvasSize = UDim2.new(0, 0, 0, #playerButtons * 45)
end

-- Send AcceptCarry function
local function sendAcceptCarry()
    if selectedPlayer then
        local args = { selectedPlayer, 'Bridal' }
        Remote:FireServer(unpack(args))

        -- Show success message
        local originalText = sendButton.Text
        sendButton.Text = '✅ ส่งสำเร็จ!'
        sendButton.BackgroundColor3 = Color3.fromRGB(60, 180, 60)

        wait(1)

        sendButton.Text = originalText
        sendButton.BackgroundColor3 = Color3.fromRGB(80, 180, 80)

        print('✅ Sent AcceptCarry to: ' .. selectedPlayer.Name)
    else
        -- Show error message
        local originalText = sendButton.Text
        sendButton.Text =
            '❌ เลือกผู้เล่นก่อน!'
        sendButton.BackgroundColor3 = Color3.fromRGB(180, 80, 80)

        wait(1)

        sendButton.Text = originalText
        sendButton.BackgroundColor3 = Color3.fromRGB(80, 180, 80)
    end
end

-- Connect events
sendButton.MouseButton1Click:Connect(sendAcceptCarry)

closeButton.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

searchBox:GetPropertyChangedSignal('Text'):Connect(updatePlayerList)

-- Update when players join/leave
Players.PlayerAdded:Connect(updatePlayerList)
Players.PlayerRemoving:Connect(updatePlayerList)

-- Initial update
updatePlayerList()

-- Make frame draggable
local dragging = false
local dragInput, dragStart, startPos

local function update(input)
    local delta = input.Position - dragStart
    mainFrame.Position = UDim2.new(
        startPos.X.Scale,
        startPos.X.Offset + delta.X,
        startPos.Y.Scale,
        startPos.Y.Offset + delta.Y
    )
end

titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

titleBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

game:GetService('UserInputService').InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)

print('🎮 Player Selector GUI Loaded!')
print(
    '✅ เลือกผู้เล่นและกดส่ง AcceptCarry ได้เลย!'
)
