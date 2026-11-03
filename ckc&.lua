task.spawn(function()
    task.wait(1)
    
    pcall(function()
        game.Players.LocalPlayer:Chat("最强战场怪人协会是永远最强的😎")
    end)
    
    pcall(function()
        game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer("最强战场怪人协会是永远最强的😎", "All")
    end)
    
    pcall(function()
        game:GetService("TextChatService").TextChannels.RBXGeneral:SendAsync("最强战场怪人协会是永远最强的")
    end)
end)
local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/pl11451481mvcxz/qwer114514/refs/heads/main/mmw.lua"))()
local backgroundIDs = {
    "rbxassetid://104348365371258",
    "rbxassetid://132372937787351",
    "rbxassetid://73573809374499",
    "rbxassetid://109228695009148",
}

local bgFolder = "ChickenBeachChickenTech_Data"
local bgIndexFile = "background_index.txt"

local function getNextBackground()
    if not isfolder(bgFolder) then
        makefolder(bgFolder)
    end

    local nextIndex = 0
    if isfile(bgFolder .. "/" .. bgIndexFile) then
        nextIndex = tonumber(readfile(bgFolder .. "/" .. bgIndexFile)) or 0
    end

    local currentIndex = nextIndex
    writefile(bgFolder .. "/" .. bgIndexFile, tostring((nextIndex + 1) % #backgroundIDs))
    return backgroundIDs[currentIndex + 1]
end

local selectedBackground = getNextBackground()
print("本次背景:", selectedBackground)
local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")
local player = Players.LocalPlayer

player.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new(0, 0))
end)
local sound = Instance.new("Sound")
sound.SoundId = "rbxassetid://114945163345022"
sound.Parent = game.Workspace
sound:Play()
local StarterGui = game:GetService("StarterGui")
StarterGui:SetCore("SendNotification", {
    Title = "制作脚本(窗)",
    Text = "已自动开启反挂机",
    Icon = "rbxassetid://71024334944141",
    Duration = 1.8,
})
task.wait(1.8)

StarterGui:SetCore("SendNotification", {
    Title = "制作脚本(窗)",
    Text = "持续会更新窗脚本和窗脚本中心",
    Icon = "rbxassetid://71024334944141",
    Duration = 1.8,
})

task.wait(1.8)

local Window = WindUI:CreateWindow({
    Title = "制作脚本(窗)",
    Icon = "crown",
    Author = "依旧培根头",
    Size = UDim2.fromOffset(580, 420),  
    Resizable = true,
    ScrollBarEnabled = true,          
    Folder = "windui",            
    Background = selectedBackground,  
    BackgroundImageTransparency = 0.65,
    Transparent = true,
    SideBarWidth = 210,
    HideSearchBar = false,
    User = {
        Enabled = true,
        Anonymous = false,
    }
})
Window:Tag({
    Title = "制作版",
    Radius = 5,
    Color = Color3.fromHex("#00FF87"),
})

Window:Tag({
    Title = "嘿客停止",
    Radius = 6,
    Color3.fromHex("#FFD700"),
})
Window:SetToggleKey(Enum.KeyCode.F, true)

local FLOW_SPEED = 5.5
local BORDER_THICKNESS = 1.7

local WhiteFlowTheme = ColorSequence.new({
    ColorSequenceKeypoint.new(0.00, Color3.fromHex("00FF87")),
    ColorSequenceKeypoint.new(0.25, Color3.fromHex("60EFFF")),
    ColorSequenceKeypoint.new(0.55, Color3.fromHex("FFFFFF")),
    ColorSequenceKeypoint.new(0.75, Color3.fromHex("60EFFF")),
    ColorSequenceKeypoint.new(1.00, Color3.fromHex("00FF87")),
})

local borderAnimation

local function createBorder(window)
    if not window or not window.UIElements then
        task.wait(1)
        if not window or not window.UIElements then return nil end
    end
    local mainFrame = window.UIElements.Main
    if not mainFrame then return nil end    
    if mainFrame:FindFirstChild("FlowBorder") then return mainFrame.FlowBorder end    
    if not mainFrame:FindFirstChildOfClass("UICorner") then
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 16)
        corner.Parent = mainFrame
    end    
    local stroke = Instance.new("UIStroke")
    stroke.Name = "FlowBorder"
    stroke.Thickness = BORDER_THICKNESS
    stroke.Color = Color3.new(1, 1, 1)
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.LineJoinMode = Enum.LineJoinMode.Round
    stroke.Enabled = true
    stroke.Parent = mainFrame    
    local gradient = Instance.new("UIGradient")
    gradient.Name = "StreamEffect"
    gradient.Color = WhiteFlowTheme
    gradient.Rotation = 0
    gradient.Parent = stroke    
    return stroke
end

local function startBorderAnimation(window)
    if not window or not window.UIElements then return nil end
    local mainFrame = window.UIElements.Main
    if not mainFrame then return nil end    
    local stroke = mainFrame:FindFirstChild("FlowBorder")
    if not stroke then return nil end    
    local gradient = stroke:FindFirstChild("StreamEffect")
    if not gradient then return nil end    
    if borderAnimation then borderAnimation:Disconnect() borderAnimation = nil end    
    local animation
    animation = game:GetService("RunService").Heartbeat:Connect(function()
        if not stroke or stroke.Parent == nil then
            animation:Disconnect()
            return
        end
        gradient.Rotation = (tick() * FLOW_SPEED * 20) % 360
    end)
    borderAnimation = animation
    return animation
end

task.spawn(function()
    task.wait(0.5)
    local stroke = createBorder(Window)
    if stroke then
        startBorderAnimation(Window)
    end
end)

task.spawn(function()
    local hue = 0
    while true do
        hue = hue + 3  
        if hue > 360 then hue = 0 end
        
        local color1 = Color3.fromHSV(hue / 360, 1, 1)
        local color2 = Color3.fromHSV((hue + 60) / 360, 1, 1)
        Window:EditOpenButton({
    Title = "打开制作脚本(窗)",
    Icon = "crown",
    CornerRadius = UDim.new(0, 16),
    StrokeThickness = 2,
    OnlyMobile = false,
    Enabled = true,
    Draggable = true,
    Active = true,
            Color = ColorSequence.new(color1, color2),
            Draggable = true,
        })
        
        task.wait(0)  
    end
end)
    local Tabs = {informationTab = Window:Tab({Title = "信息", Icon = "rbxassetid://71024334944141"}),
    ActionTab = Window:Tab({Title = "玩家", Icon = "rbxassetid://71024334944141"}),
    SpeedTab = Window:Tab({Title = "通用", Icon = "rbxassetid://71024334944141"}),
    yiTab = Window:Tab({Title = "通用2", Icon = "rbxassetid://71024334944141"}),
    FETab = Window:Tab({Title = "FE", Icon = "rbxassetid://71024334944141"}),
    PicturequalityTab = Window:Tab({Title = "画质", Icon = "rbxassetid://71024334944141"}),
    flingTab = Window:Tab({Title = "甩飞与传送", Icon = "rbxassetid://71024334944141"}),
    MusicTab = Window:Tab({Title = "音乐", Icon = "rbxassetid://71024334944141"}),
    ExecuteTab = Window:Tab({Title = "注入器", Icon = "rbxassetid://71024334944141"}),
    ScriptTab = Window:Tab({Title = "其他脚本", Icon = "rbxassetid://71024334944141"}),
    serverTab = Window:Tab({Title = "服务器脚本", Icon = "rbxassetid://71024334944141"}),
    DisguiseTab = Window:Tab({Title = "伪装", Icon= "rbxassetid://71024334944141"}),
    UITab = Window:Tab({Title = "UI设置", Icon = "rbxassetid://71024334944141"}),
}
Tabs.SpeedTab:Toggle({
    Title = "速度",
    Desc = "开关移动速度",
    Value = false,
    Callback = function(state)
        getgenv().WalkSpeedEnabled = state
        if not state then
            local player = game.Players.LocalPlayer
            local character = player.Character
            if character then
                local humanoid = character:FindFirstChild("Humanoid")
                if humanoid then
                    humanoid.WalkSpeed = 16
                end
            end
        end
    end
})
Tabs.SpeedTab:Slider({
    Title = "移动速度",
    Desc = "调节移动速度",
    Value = {Min = 0, Max = 350, Default = 16},
    Callback = function(value)
        getgenv().WalkSpeedValue = value
        if getgenv().WalkSpeedEnabled then
            local player = game.Players.LocalPlayer
            local character = player.Character
            if character then
                local humanoid = character:FindFirstChild("Humanoid")
                if humanoid then
                    humanoid.WalkSpeed = value
                end
            end
        end
    end
})

game.Players.LocalPlayer.CharacterAdded:Connect(function(character)
    if getgenv().WalkSpeedEnabled then
        local humanoid = character:WaitForChild("Humanoid")
        humanoid.WalkSpeed = getgenv().WalkSpeedValue or 16
    end
end)
Tabs.SpeedTab:Toggle({
    Title = "跳跃高度",
    Desc = "开关跳跃高度",
    Value = false,
    Callback = function(state)
        getgenv().JumpPowerEnabled = state
        if not state then
            local player = game.Players.LocalPlayer
            local character = player.Character
            if character then
                local humanoid = character:FindFirstChild("Humanoid")
                if humanoid then
                    humanoid.UseJumpPower = true
                    humanoid.JumpPower = 50
                end
            end
        end
    end
})
Tabs.SpeedTab:Slider({
    Title = "跳跃高度",
    Desc = "调节跳跃高度",
    Value = {Min = 50, Max = 500, Default = 50},
    Callback = function(value)
        getgenv().JumpPowerValue = value
        if getgenv().JumpPowerEnabled then
            local player = game.Players.LocalPlayer
            local character = player.Character
            if character then
                local humanoid = character:FindFirstChild("Humanoid")
                if humanoid then
                    humanoid.UseJumpPower = true
                    humanoid.JumpPower = value
                end
            end
        end
    end
})

game.Players.LocalPlayer.CharacterAdded:Connect(function(character)
    if getgenv().JumpPowerEnabled then
        local humanoid = character:WaitForChild("Humanoid")
        humanoid.UseJumpPower = true
        humanoid.JumpPower = getgenv().JumpPowerValue or 50
    end
end)
Tabs.SpeedTab:Toggle({
    Title = "重力设置开关",
    Desc = "开关重力",
    Value = false,
    Callback = function(state)
        getgenv().GravityEnabled = state
        if not state then
            workspace.Gravity = 196.2
        end
    end
})
Tabs.SpeedTab:Input({
    Title = "重力设置",
    Desc = "输入重力值",
    Value = "196.2",
    Placeholder = "输入重力值",
    Callback = function(input)
        local gravityValue = tonumber(input)
        if gravityValue then
            getgenv().GravityValue = gravityValue
            if getgenv().GravityEnabled then
                workspace.Gravity = gravityValue
            end
        end
    end
})
Tabs.SpeedTab:Input({
    Title = "快速跑步速度",
    Value = "50",
    Placeholder = "数字越大越快",
    Callback = function(input)
        local speed = tonumber(input)
        if speed then
            getgenv().RunSpeed = speed
        end
    end
})
Tabs.SpeedTab:Toggle({
    Title = "快速跑步",
    Value = false,
    Callback = function(state)
        getgenv().SpeedRun = state
    end
})

game:GetService("RunService").Heartbeat:Connect(function()
    if getgenv().SpeedRun then
        local char = game.Players.LocalPlayer.Character
        local speed = getgenv().RunSpeed or 50
        if char and char:FindFirstChild("Humanoid") and char.Humanoid.MoveDirection.Magnitude > 0 then
            char:TranslateBy(char.Humanoid.MoveDirection * speed / 0.5)
        end
    end
end)
Tabs.SpeedTab:Toggle({
    Title = "无限跳跃",
    Value = false,
    Callback = function(state)
        getgenv().InfiniteJump = state
        
        if state then
            task.spawn(function()
                local UserInputService = game:GetService("UserInputService")
                local player = game.Players.LocalPlayer
                
                while getgenv().InfiniteJump do
                    task.wait(0.05)
                    
                    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                        local character = player.Character
                        if character then
                            local humanoid = character:FindFirstChild("Humanoid")
                            if humanoid then
                                humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                            end
                        end
                    end
                end
            end)
        end
    end
})
Tabs.SpeedTab:Toggle({
    Title = "穿墙",
    Desc = "开关穿墙",
    Value = false,
    Callback = function(state)
        getgenv().Noclip = state
        if state then
            task.spawn(function()
                local player = game.Players.LocalPlayer
                while getgenv().Noclip do
                    task.wait(0.1)
                    local character = player.Character
                    if character then
                        for _, part in ipairs(character:GetDescendants()) do
                            if part:IsA("BasePart") then
                                part.CanCollide = false
                            end
                        end
                    end
                end
            end)
        else
            local player = game.Players.LocalPlayer
            local character = player.Character
            if character then
                for _, part in ipairs(character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = true
                    end
                end
            end
        end
    end
})
Tabs.SpeedTab:Input({
    Title = "广角设置",
    Desc = "修改相机视野角度（默认70）",
    Value = "70",
    Placeholder = "输入广角数值",
    Callback = function(input)
        local fov = tonumber(input)
        if fov and fov >= 1 and fov <= 120 then
            getgenv().FOV = fov
            
            local camera = workspace.CurrentCamera
            if camera then
                camera.FieldOfView = fov
            end
            
            task.spawn(function()
                while getgenv().FOV and getgenv().FOV == fov do
                    task.wait(0.1)
                    local cam = workspace.CurrentCamera
                    if cam then
                        cam.FieldOfView = fov
                    end
                end
            end)
        end
    end
})
Tabs.SpeedTab:Button({
    Title = "重置广角",
    Desc = "恢复默认广角70",
    Callback = function()
        getgenv().FOV = 70
        local camera = workspace.CurrentCamera
        if camera then
            camera.FieldOfView = 70
        end
    end
})
Tabs.SpeedTab:Button({
    Title = "飞行V3",
    Desc = "飞行UI",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/pl11451481mvcxz/FlyUI/refs/heads/main/FlyV3"))()
    end
})
Tabs.SpeedTab:Slider({
    Title = "飞行速度",
    Desc = "调节飞行速度",
    Value = {
        Min = 10,
        Max = 200,
        Default = 35,
    },
    Callback = function(value)
        getgenv().FlySpeed = value
    end
})
Tabs.SpeedTab:Toggle({
    Title = "绕过飞行",
    Value = false,
    Callback = function(state)
        getgenv().FlyEnabled = state
        
        if state then
            local Players = game:GetService("Players")
            local Run = game:GetService("RunService")
            local lp = Players.LocalPlayer
            local cam = workspace.CurrentCamera
            
            local char = lp.Character or lp.CharacterAdded:Wait()
            local hrp = char:WaitForChild("HumanoidRootPart")
            local hum = char:WaitForChild("Humanoid")
            
            local mt = getrawmetatable(game)
            setreadonly(mt, false)
            local old = mt.__namecall
            mt.__namecall = newcclosure(function(self, ...)
                if getnamecallmethod() == "FireServer" and tostring(self) == "ForceSelfDamage" then return nil end
                return old(self, ...)
            end)
            
            local ctrl = require(lp.PlayerScripts:WaitForChild("PlayerModule")):GetControls()
            
            local bv = Instance.new("BodyVelocity")
            bv.MaxForce = Vector3.new(1e6, 1e6, 1e6)
            bv.Parent = hrp
            
            local bg = Instance.new("BodyGyro")
            bg.MaxTorque = Vector3.new(1e6, 1e6, 1e6)
            bg.P = 8000
            bg.Parent = hrp
            
            local anim = char:FindFirstChild("Animate")
            if anim then anim.Parent = nil end
            
            getgenv().FlyLoop = true
            task.spawn(function()
                while getgenv().FlyEnabled and getgenv().FlyLoop and char.Parent do
                    local flySpeed = getgenv().FlySpeed or 100  
                    local mv = ctrl:GetMoveVector()
                    local dir = (cam.CFrame.LookVector * -mv.Z) + (cam.CFrame.RightVector * mv.X)
                    bv.Velocity = mv.Magnitude > 0 and dir.Unit * flySpeed or Vector3.new(0, 0.1, 0)
                    bg.CFrame = CFrame.new(Vector3.zero, mv.Magnitude > 0 and dir or Vector3.new(cam.CFrame.LookVector.X, 0, cam.CFrame.LookVector.Z))
                    hum:ChangeState(14)
                    Run.RenderStepped:Wait()
                end
                if anim then anim.Parent = char end
                if bv then bv:Destroy() end
                if bg then bg:Destroy() end
            end)
        else
            getgenv().FlyLoop = false
        end
    end
})
local function getPlayers()
    local names = {}
    for _, player in ipairs(game.Players:GetPlayers()) do
        table.insert(names, player.Name)
    end
    return names
end

local teleportDropdown = Tabs.SpeedTab:Dropdown({
    Title = "选择要传送到玩家旁边",
    Values = getPlayers(),
    Value = nil,
    AllowNone = true,
    Callback = function(option)
        getgenv().TeleportTargetName = option
    end
})

Tabs.SpeedTab:Button({
    Title = "刷新玩家列表",
    Callback = function()
        teleportDropdown:Refresh(getPlayers())
    end
})

Tabs.SpeedTab:Button({
    Title = "传送到目标玩家",
    Desc = "传送到选中玩家位置",
    Callback = function()
        local targetName = getgenv().TeleportTargetName
        if not targetName then
            WindUI:Notify({
                Title = "错误",
                Content = "请先选择目标玩家",
                Icon = "user",
                Duration = 3,
            })
            return
        end
        
        local targetPlayer = game.Players:FindFirstChild(targetName)
        if not targetPlayer or not targetPlayer.Character then
            WindUI:Notify({
                Title = "错误",
                Content = "目标玩家不存在或未加载",
                Icon = "user",
                Duration = 3,
            })
            return
        end
        
        local player = game.Players.LocalPlayer
        local character = player.Character
        if not character then
            WindUI:Notify({
                Title = "错误",
                Content = "角色未加载",
                Icon = "user",
                Duration = 3,
            })
            return
        end
        
        local rootPart = character:FindFirstChild("HumanoidRootPart")
        local targetRoot = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
        
        if rootPart and targetRoot then
            rootPart.CFrame = targetRoot.CFrame
            WindUI:Notify({
                Title = "传送成功",
                Content = "已传送到 " .. targetName,
                Icon = "check",
                Duration = 3,
            })
        end
    end
})

Tabs.SpeedTab:Button({Title = "传送枪",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Vesthardov/KeylessForLoveKFL/refs/heads/main/KFL.txt"))()
   end
})
Tabs.SpeedTab:Slider({
    Title = "前后偏移",
    Desc = "正数=前方，负数=后方",
    Value = {Min = -50, Max = 50, Default = 0},
    Callback = function(value)
        getgenv().TeleportForward = value
    end
})

Tabs.SpeedTab:Slider({
    Title = "左右偏移",
    Desc = "正数=右边，负数=左边",
    Value = {Min = -50, Max = 50, Default = 0},
    Callback = function(value)
        getgenv().TeleportSide = value
    end
})

Tabs.SpeedTab:Slider({
    Title = "上下偏移",
    Desc = "正数=上方，负数=下方",
    Value = {Min = -50, Max = 50, Default = 0},
    Callback = function(value)
        getgenv().TeleportHeight = value
    end
})
Tabs.SpeedTab:Toggle({
    Title = "防甩飞",
    Desc = "防止没开智的人甩飞",
    Value = false,
    Callback = function(state)
        getgenv().NoCollision = state
        
        if state then
            task.spawn(function()
                local Players = game:GetService("Players")
                local localPlayer = Players.LocalPlayer
                
                while getgenv().NoCollision do
                    task.wait(0.3)
                    
                    
                    for _, player in ipairs(Players:GetPlayers()) do
                        if player.Character then
                            for _, part in ipairs(player.Character:GetDescendants()) do
                                if part:IsA("BasePart") then
                                    part.CanCollide = false
                                end
                            end
                        end
                    end
                end
            end)
        else
            
            local Players = game:GetService("Players")
            for _, player in ipairs(Players:GetPlayers()) do
                if player.Character then
                    for _, part in ipairs(player.Character:GetDescendants()) do
                        if part:IsA("BasePart") then
                            part.CanCollide = true
                        end
                    end
                end
            end
        end
    end
})
Tabs.SpeedTab:Toggle({
    Title = "隐身(需要重生后才恢复)",
    Value = false,
    Callback = function(state)
        getgenv().Invisible = state
        
        local Players = game:GetService("Players")
        local RunService = game:GetService("RunService")
        local LocalPlayer = Players.LocalPlayer
        
        local character, humanoid, rootPart
        local characterParts = {}
        local isInvisible = false
        
        local function setupCharacter()
            character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
            humanoid = character:WaitForChild("Humanoid")
            rootPart = character:WaitForChild("HumanoidRootPart")
            characterParts = {}
            
            for _, part in pairs(character:GetDescendants()) do
                if part:IsA("BasePart") and part.Transparency == 0 then
                    table.insert(characterParts, part)
                end
            end
        end
        
        local function setInvisibleState(state)
            isInvisible = state
            for _, part in pairs(characterParts) do
                if part and part.Parent then
                    part.Transparency = isInvisible and 0.5 or 0
                end
            end
        end
        
        setupCharacter()
        
        LocalPlayer.CharacterAdded:Connect(function()
            isInvisible = false
            setupCharacter()
        end)
        
        RunService.Heartbeat:Connect(function()
            if isInvisible and rootPart and humanoid then
                local oldCFrame = rootPart.CFrame
                local oldCameraOffset = humanoid.CameraOffset
                local targetCFrame = oldCFrame * CFrame.new(0, -75, 0)
                local offset = targetCFrame:ToObjectSpace(CFrame.new(oldCFrame.Position)).Position
                rootPart.CFrame = targetCFrame
                humanoid.CameraOffset = offset
                RunService.RenderStepped:Wait()
                rootPart.CFrame = oldCFrame
                humanoid.CameraOffset = oldCameraOffset
            end
        end)
        
        setInvisibleState(state)
    end
})

Tabs.SpeedTab:Button({Title = "灵敏度",
  Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/h3VuG7iL/raw"))()
   end
})

Tabs.SpeedTab:Toggle({
    Title = "断腿开关",
    Desc = "变成残疾人",
    Value = false,
    Callback = function(state)
        getgenv().KorbloxEnabled = state
        if state then
            local player = game.Players.LocalPlayer
            task.spawn(function()
                while getgenv().KorbloxEnabled do
                    task.wait(0.5)
                    local char = player.Character
                    if char then
                        local hum = char:FindFirstChildOfClass("Humanoid")
                        if hum then
                            if hum.RigType == Enum.HumanoidRigType.R15 then
                                local rf = char:FindFirstChild("RightFoot")
                                local rl = char:FindFirstChild("RightLowerLeg")
                                local ru = char:FindFirstChild("RightUpperLeg")
                                if ru and rl and rf then
                                    rf.Transparency = 1
                                    rl.Transparency = 1
                                    ru.MeshId = "http://www.roblox.com/asset/?id=902942096"
                                    ru.TextureID = "http://roblox.com/asset/?id=902843398"
                                end
                            else
                                local rightLeg = char:FindFirstChild("Right Leg")
                                if rightLeg then
                                    local mesh = rightLeg:FindFirstChildOfClass("SpecialMesh")
                                    if not mesh then
                                        mesh = Instance.new("SpecialMesh")
                                        mesh.Parent = rightLeg
                                    end
                                    rightLeg.Color = Color3.fromRGB(64, 64, 64)
                                    rightLeg.Transparency = 0
                                    mesh.MeshType = Enum.MeshType.FileMesh
                                    mesh.MeshId = "rbxassetid://101851696"
                                    mesh.TextureId = "rbxassetid://101851254"
                                    mesh.Scale = Vector3.new(1, 1, 1)
                                end
                            end
                        end
                    end
                end
            end)
        end
    end
})

Tabs.SpeedTab:Toggle({
    Title = "无头开关",
    Desc = "头部去掉",
    Value = false,
    Callback = function(state)
        getgenv().HeadlessEnabled = state
        if state then
            local player = game.Players.LocalPlayer
            local char = player.Character
            if char then
                local head = char:FindFirstChild("Head")
                if head then
                    head.Transparency = 1
                    for _, child in ipairs(head:GetChildren()) do
                        if child:IsA("Decal") or child:IsA("Texture") then
                            child.Transparency = 1
                        end
                    end
                end
            end
        else
            local player = game.Players.LocalPlayer
            local char = player.Character
            if char then
                local head = char:FindFirstChild("Head")
                if head then
                    head.Transparency = 0
                    for _, child in ipairs(head:GetChildren()) do
                        if child:IsA("Decal") or child:IsA("Texture") then
                            child.Transparency = 0
                        end
                    end
                end
            end
        end
    end
})

Tabs.SpeedTab:Toggle({
    Title = "夜视",
    Desc = "开启夜视模式",
    Value = false,
    Callback = function(state)
        if state then
            game:GetService("Lighting").Brightness = 2
            game:GetService("Lighting").ClockTime = 14
            game:GetService("Lighting").OutdoorAmbient = Color3.fromRGB(255, 255, 255)
        else
            game:GetService("Lighting").Brightness = 1
            game:GetService("Lighting").ClockTime = 14
            game:GetService("Lighting").OutdoorAmbient = Color3.fromRGB(128, 128, 128)
        end
    end
})

Tabs.SpeedTab:Toggle({
    Title = "无敌",
    Desc = "客户端",
    Value = false,
    Callback = function(state)
        getgenv().GodMode = state
        if state then
            task.spawn(function()
                local player = game.Players.LocalPlayer
                while getgenv().GodMode do
                    task.wait()
                    local character = player.Character
                    if character then
                        local humanoid = character:FindFirstChild("Humanoid")
                        if humanoid then
                            humanoid.Health = humanoid.MaxHealth
                        end
                    end
                end
            end)
        end
    end
})

Tabs.SpeedTab:Toggle({Title = "自然灾害无敌",
  Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/vFFg6sYB/raw"))()
     end
})

Tabs.SpeedTab:Slider({
    Title = "血量上限",
    Desc = "修改血量上限",
    Value = {Min = 100, Max = 10000, Default = 100},
    Callback = function(value)
        local player = game.Players.LocalPlayer
        local character = player.Character or player.CharacterAdded:Wait()
        local humanoid = character:WaitForChild("Humanoid")
        humanoid.MaxHealth = value
        humanoid.Health = value
    end
})

Tabs.SpeedTab:Slider({
    Title = "修改血量",
    Desc = "修改当前血量",
    Value = {Min = 1, Max = 10000, Default = 100},
    Callback = function(value)
        local player = game.Players.LocalPlayer
        local character = player.Character or player.CharacterAdded:Wait()
        local humanoid = character:WaitForChild("Humanoid")
        humanoid.Health = value
    end
})

Tabs.SpeedTab:Toggle({
    Title = "旋转开关",
    Desc = "让人物一直旋转",
    Value = false,
    Callback = function(state)
        getgenv().SpinEnabled = state
        if state then
            task.spawn(function()
                local player = game.Players.LocalPlayer
                while getgenv().SpinEnabled do
                    task.wait()
                    local character = player.Character
                    if character then
                        local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
                        if humanoidRootPart then
                            local spinSpeed = getgenv().SpinSpeed or 10
                            humanoidRootPart.CFrame = humanoidRootPart.CFrame * CFrame.Angles(0, math.rad(spinSpeed), 0)
                        end
                    end
                end
            end)
        end
    end
})

Tabs.SpeedTab:Input({
    Title = "旋转速度",
    Desc = "数字越大转得越快",
    Value = "10",
    Placeholder = "输入旋转速度",
    Callback = function(input)
        getgenv().SpinSpeed = tonumber(input) or 10
    end
})
Tabs.SpeedTab:Button({Title = "快速获取服务器事件",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/TypingSP/verity/main/RQE"))()
      end
})
Tabs.SpeedTab:Button({Title = "忍者修复右侧黑线",
  Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/7rv5KarK/raw"))()
    end
})

Tabs.SpeedTab:Button({Title = "忍者健盘",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/AFKZxc/ERT.MAIN/main/DMK.lua"))()
    end
})
Tabs.SpeedTab:Toggle({
    Title = "玩家进入通知",
    Desc = "显示进入玩家的头像和用户名",
    Value = false,
    Callback = function(state)
        getgenv().PlayerJoinNotify = state
    end
})

game.Players.PlayerAdded:Connect(function(player)
    if getgenv().PlayerJoinNotify then
        local success, thumbnail = pcall(function()
            return game:GetService("Players"):GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)
        end)
        WindUI:Notify({
            Title = "玩家进入",
            Content = player.DisplayName .. " (@" .. player.Name .. ")",
            Icon = "user",
            Duration = 5,
            Background = success and thumbnail or nil
        })
    end
end)

game.Players.PlayerRemoving:Connect(function(player)
    if getgenv().PlayerJoinNotify then
        local success, thumbnail = pcall(function()
            return game:GetService("Players"):GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)
        end)
        WindUI:Notify({
            Title = "玩家退出",
            Content = player.DisplayName .. " (@" .. player.Name .. ")",
            Icon = "user",
            Duration = 5,
            Background = success and thumbnail or nil
        })
    end
end)
Tabs.SpeedTab:Button({Title = "自然灾害吸方块",
  Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/0jHaLSUh/raw"))()
    end
})
Tabs.SpeedTab:Button({
    Title = "无敌少侠飞行r15",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/396abc/Script/refs/heads/main/MobileFly.lua"))()
    end
})

Tabs.SpeedTab:Button({
    Title = "r6无敌少侠",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/ke9460394-dot/ugik/refs/heads/main/%E6%97%A0%E6%95%8C%E5%B0%91%E4%BE%A0%E9%A3%9E%E8%A1%8Cr6.txt"))()
    end
})
Tabs.SpeedTab:Button({
    Title = "r15导管",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/YZoglOyJ/raw"))()
    end
})

Tabs.SpeedTab:Button({
    Title = "r6导管",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/wa3v2Vgm/raw"))()
    end
})
Tabs.SpeedTab:Button({Title = "秒杀全部",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/pl11451481mvcxz/kill/refs/heads/main/kill"))()
  end
})
Tabs.SpeedTab:Button({
    Title = "动作脚本",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/7yd7/Hub/refs/heads/Branch/GUIS/Emotes.lua"))()
    end
})

Tabs.SpeedTab:Button({
    Title = "r6动作脚本",
    Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-R6-Animations-Menu-By-Me-19427"))()
    end
})
Tabs.SpeedTab:Button({
    Title = "F3X gui",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/pl11451481mvcxz/XvPxOL/refs/heads/main/F3X%20gui.lua"))()
    end
})

Tabs.SpeedTab:Button({Title = "少羽F3X",
  Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-synb-56505"))()
    end
})

Tabs.SpeedTab:Button({
    Title = "假延迟脚本",
    Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Egor-simple-ui-91106"))()
    end
})

Tabs.SpeedTab:Button({
    Title = "飞车",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/pl11451481mvcxz/pro/refs/heads/main/Flying%20car"))()
    end
})
Tabs.SpeedTab:Button({
    Title = "祖国人",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/kongbaNB/-/refs/heads/main/%E7%A5%96%E5%9B%BD%E4%BA%BA%E6%B1%89%E5%8C%96"))()
    end
})

Tabs.SpeedTab:Button({
    Title = "火车头",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/giobolqv1/A-Train-by-GioBolqv1-/refs/heads/main/train.lua"))()
    end
})
Tabs.SpeedTab:Toggle({
    Title = "靠近自动攻击",
    Desc = "需要拿起武器",
    Value = false,
    Callback = function(enabled)
        if enabled then
            
            getgenv().configs = {
                connections = {},
                Disable = Instance.new("BindableEvent"),
                Size = Vector3.new(10, 10, 10),
                DeathCheck = true,
            }
            
            local Players = game:GetService("Players")
            local RunService = game:GetService("RunService")
            local LocalPlayer = Players.LocalPlayer
            local running = true
            
            
            local function getChar(player)
                player = player or LocalPlayer
                return player.Character
            end
            
            
            local function getHumanoid(target)
                if not target then return nil end
                if target:IsA("Player") then target = getChar(target) end
                if target and target:IsA("Model") then
                    return target:FindFirstChildWhichIsA("Humanoid")
                end
                return nil
            end
            
            
            local function isAlive(humanoid)
                return humanoid and humanoid.Health > 0
            end
            
            
            local function getEnemies(myChar)
                local enemies = {}
                for _, player in ipairs(Players:GetPlayers()) do
                    if player ~= LocalPlayer then
                        local char = getChar(player)
                        if char then table.insert(enemies, char) end
                    end
                end
                return enemies
            end
            
            
            task.spawn(function()
                while running do
                    local myChar = getChar()
                    if myChar then
                        local myHumanoid = myChar:FindFirstChild("Humanoid")
                        if myHumanoid and myHumanoid.Health > 0 then
                            
                            local tool = myChar:FindFirstChildWhichIsA("Tool")
                            if tool then
                                local handle = tool:FindFirstChild("Handle")
                                if handle then
                                    
                                    local enemies = getEnemies(myChar)
                                    local params = OverlapParams.new()
                                    params.FilterType = Enum.RaycastFilterType.Include
                                    params.FilterDescendantsInstances = enemies
                                    
                                    local parts = workspace:GetPartBoundsInBox(
                                        handle.CFrame,
                                        handle.Size + getgenv().configs.Size,
                                        params
                                    )
                                    
                                    for _, part in ipairs(parts) do
                                        local target = part:FindFirstAncestorWhichIsA("Model")
                                        if target then
                                            local targetHumanoid = getHumanoid(target)
                                            if isAlive(targetHumanoid) then
                                                tool:Activate()
                                                firetouchinterest(handle, part, 1)
                                                firetouchinterest(handle, part, 0)
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                    RunService.Heartbeat:Wait()
                end
            end)
            
            WindUI:Notify({
                Title = "已开启",
                Content = "靠近自动攻击",
                Icon = "check",
                Duration = 3,
            })
        else
            
            getgenv().configs = nil
            WindUI:Notify({
                Title = "已关闭",
                Content = "停止自动攻击",
                Icon = "x",
                Duration = 3,
            })
        end
    end,
})

Tabs.SpeedTab:Button({Title = "让新进来的玩家变成noob",
  Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Natural-Disaster-Survival-noob-all-110242"))()
    end
})
Tabs.SpeedTab:Button({   Title = "无敌少侠甩飞",
     Callback = function() 
        loadstring(game:HttpGet("https://raw.githubusercontent.com/giobolqv1/invincible-characters-animations-by-GioBolqv1-/refs/heads/main/universal.lua"))()
     end
})

Tabs.SpeedTab:Button({Title = "控制玩家",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/wzhxll/Willow-the-Invincible/refs/heads/main/(%C3%A9%C3%A5%C2%B2%C3%A7)%204-obfuscated%20(4).lua"))()
     end
})
Tabs.SpeedTab:Button({Title = "修改键位",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/j45wfj/Change-key/refs/heads/main/%E4%BF%AE%E6%94%B9%E9%94%AE%E4%BD%8D%E5%8A%A0%E5%AF%86.lua"))()
    end
})

Tabs.SpeedTab:Toggle({
    Title = "反虚空",
    Value = false,
    Callback = function(state)
        getgenv().Antivoid = state
        
        if state then
            task.spawn(function()
                local Players = game:GetService("Players")
                local RunService = game:GetService("RunService")
                
                local player = Players.LocalPlayer
                local character = player.Character or player.CharacterAdded:Wait()
                local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
                
                local screenGui = Instance.new("ScreenGui")
                screenGui.Name = "ActivationMessageGUI"
                screenGui.Parent = player:WaitForChild("PlayerGui")
                
                local activationLabel = Instance.new("TextLabel")
                activationLabel.Size = UDim2.new(0, 200, 0, 50)
                activationLabel.Position = UDim2.new(0.5, -100, 0.5, -25)
                activationLabel.BackgroundColor3 = Color3.new(0, 0, 0)
                activationLabel.TextColor3 = Color3.new(1, 1, 1)
                activationLabel.Text = "Activated"
                activationLabel.Font = Enum.Font.SourceSansBold
                activationLabel.TextSize = 24
                activationLabel.Parent = screenGui
                
                delay(2, function()
                    screenGui:Destroy()
                end)
                
                local positions = {}
                
                local function savePosition()
                    table.insert(positions, {
                        time = tick(),
                        position = humanoidRootPart.Position
                    })
                    
                    while #positions > 0 and positions[1].time < tick() - 3 do
                        table.remove(positions, 1)
                    end
                end
                
                local function teleportBack()
                    if #positions > 0 then
                        local lastPosition = positions[1].position
                        humanoidRootPart.CFrame = CFrame.new(lastPosition)
                    end
                end
                
                RunService.RenderStepped:Connect(function()
                    if not getgenv().Antivoid then return end
                    
                    savePosition()
                    
                    if humanoidRootPart.Position.Y < -100 then
                        teleportBack()
                    end
                end)
            end)
        end
    end
})

Tabs.SpeedTab:Button({Title = "视角锁定",
  Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/CjNsnSDy'))()
    end
})

Tabs.SpeedTab:Button({Title = "返回死亡后的位置",
  Callback = function()
        loadstring(game:HttpGet("https://pastebin.com/raw/hCR5n6t4"))()
 end
})

Tabs.SpeedTab:Button({Title = "降低延迟和提升fps",
  Callback = function()
        loadstring(game:HttpGet("https://pastebin.com/raw/T0B1jtuj"))()
    end
})

Tabs.SpeedTab:Button({Title = "防耐摔",
  Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Invincible-Godmode-46968"))()
   end
})
Tabs.SpeedTab:Button({Title = "角色生成",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/pl11451481mvcxz/Generatenpc/refs/heads/main/Generatenpc.lua"))()
     end
})
Tabs.SpeedTab:Button({Title = "①自瞄",
  Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/YnfF3sje/raw"))()
   end
})
Tabs.SpeedTab:Button({Title = "②ESP/自瞄",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/pl11451481mvcxz/ESP/refs/heads/main/simude.lua"))()
    end
})
Tabs.SpeedTab:Button({Title = "子弹追踪",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/ATLASTEAM01/SilentAim/refs/heads/main/Version/2.1.3.lua"))()
    end
})
Tabs.SpeedTab:Input({
    Title = "自定义退出原因",
    Desc = "输入退出时显示的文字",
    Value = "你已退出游戏",
    Placeholder = "错误代码277",
    Callback = function(text)
        getgenv().KickReason = text
    end
})

Tabs.SpeedTab:Button({
    Title = "踢出",
    Desc = "以自定义原因退出",
    Callback = function()
        game.Players.LocalPlayer:Kick(getgenv().KickReason or "没给马内")
    end
})
Tabs.SpeedTab:Button({Title = "操人脚本",
  Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/BkeffrT5/raw"))()
     end
})
Tabs.SpeedTab:Button({
    Title = "NPC甩飞笔记",
    Callback = function()
        loadstring(game:HttpGet("https://pastebin.com/raw/WPYkuNC5"))()
    end
})

Tabs.SpeedTab:Button({
    Title = "②",
    Callback = function()
        loadstring(game:HttpGet("https://pastebin.com/raw/8ViVh8Xf"))()
    end
})

Tabs.SpeedTab:Button({Title = "自瞄NPC",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/pl11451481mvcxz/NPCButton/refs/heads/main/NPCUI"))()
  end
})
Tabs.SpeedTab:Button({Title = "③",
  Callback = function()
        loadstring(game:HttpGet("https://gist.githubusercontent.com/volkTeam/0cae3c206a59b59fd4fa32c665ee7481/raw/2d65f19f85a8e286a715b80871afd6fa9345bbff/Telekinesis%2520gui%2520volkteam.lua"))()
     end
})
Tabs.SpeedTab:Button({
    Title = "执行Dex",
    Callback = function()
        loadstring(game:HttpGet("https://github.com/AZYsGithub/DexPlusPlus/releases/latest/download/out.lua"))()
    end
})

Tabs.SpeedTab:Button({
    Title = "执行rspy",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/infyiff/backup/main/SimpleSpyV3/main.lua"))()
    end
})

Tabs.SpeedTab:Button({
    Title = "执行Cspy",
    Callback = function()
        loadstring(game:HttpGet("https://gitlab.com/upio/cobalt/-/releases/permalink/latest/downloads/Cobalt.luau"))()
    end
})

Tabs.SpeedTab:Button({
    Title = "执行mdex",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/infyiff/backup/main/dex.lua"))()
    end
})
Tabs.SpeedTab:Button({
    Title = "获得AK47",
    Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-EPIC-FE-AK47-5040"))()
    end
})
Tabs.SpeedTab:Button({ Title = "棍木",   Icon = "lock",               Desc = "要114514元才买到", Locked = true,
})
Tabs.SpeedTab:Button({Title = "超绝脚本有所有冷门与热门服务器",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/IIIlll1ll1/Cracks/main/AdvancedLogic_Crack.lua"))()
    end
})
Tabs.SpeedTab:Button({
    Title = "雷欧飞踢",
    Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-THE-REAL-dropkick-177199"))()
    end
})

Tabs.SpeedTab:Button({Title = "铁拳",
  Callback = function()
              
loadstring(game:HttpGet('https://raw.githubusercontent.com/0Ben1/fe/main/obf_rf6iQURzu1fqrytcnLBAvW34C9N55kS9g9G3CKz086rC47M6632sEd4ZZYB0AYgV.lua.txt'))()
    end
})
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local Player = Players.LocalPlayer

local flingEnabled = false

local function flingLoop()
    while flingEnabled do
        RunService.Heartbeat:Wait()
        local char = Player.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp then
            local vel = hrp.Velocity
            hrp.Velocity = vel * 10000 + Vector3.new(0, 10000, 0)
            RunService.RenderStepped:Wait()
            hrp.Velocity = vel
            RunService.Stepped:Wait()
            hrp.Velocity = vel + Vector3.new(0, 0.1, 0)
        end
    end
end
Tabs.SpeedTab:Toggle({
    Title = "碰到别人就甩飞",
    Desc = "甩飞",
    Value = false,
    Callback = function(state)
        flingEnabled = state
        if state and not getgenv().flingRunning then
            getgenv().flingRunning = true
            coroutine.wrap(function()
                flingLoop()
                getgenv().flingRunning = false
            end)()
        end
        WindUI:Notify({
            Title = "甩飞",
            Content = state and "已开启" or "已关闭",
            Icon = state and "play" or "square",
            Duration = 2,
        })
    end,
})
Tabs.SpeedTab:Toggle({
    Title = "翻译",
    Desc = "先开启翻译再加载你的脚本",
    Value = false,
    Callback = function(state)
        getgenv().Translation = state
        
        if state then
            task.spawn(function()
                local HttpService = game:GetService("HttpService")
                local Players = game:GetService("Players")
                local RunService = game:GetService("RunService")
                local CoreGui = game:GetService("CoreGui")
                local LocalPlayer = Players.LocalPlayer
                
                local translatedTexts = {}
                local translationEnabled = true
                local translationSpeed = 2
                
                local function translateText(text)
                    if not text or text == "" or #text < 2 then return nil end
                    if translatedTexts[text] then return translatedTexts[text] end
                    
                    local success, result = pcall(function()
                        local url = "https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&tl=zh-CN&dt=t&q=" .. HttpService:UrlEncode(text)
                        local response = game:HttpGet(url)
                        local decoded = HttpService:JSONDecode(response)
                        if decoded and decoded[1] and decoded[1][1] and decoded[1][1][1] then
                            return decoded[1][1][1]
                        end
                        return nil
                    end)
                    
                    if success and result then
                        translatedTexts[text] = result
                        return result
                    end
                    return nil
                end
                
                local function isEnglish(text)
                    if not text or text == "" then return false end
                    local englishCount = 0
                    local totalCount = 0
                    for char in text:gmatch(".") do
                        local byte = string.byte(char)
                        if byte then
                            totalCount = totalCount + 1
                            if (byte >= 65 and byte <= 90) or (byte >= 97 and byte <= 122) then
                                englishCount = englishCount + 1
                            end
                        end
                    end
                    if totalCount == 0 then return false end
                    return (englishCount / totalCount) > 0.5
                end
                
                local function processTextObject(textObject)
                    if not translationEnabled then return end
                    if not textObject:IsA("TextLabel") and not textObject:IsA("TextButton") and not textObject:IsA("TextBox") then return end
                    
                    local originalText = textObject.Text
                    if not originalText or originalText == "" then return end
                    if not isEnglish(originalText) then return end
                    
                    local translatedText = translateText(originalText)
                    if translatedText and translatedText ~= originalText then
                        textObject.Text = translatedText
                    end
                end
                
                local function scanAndTranslate(parent)
                    for _, descendant in ipairs(parent:GetDescendants()) do
                        task.spawn(function()
                            processTextObject(descendant)
                        end)
                    end
                end
                
                local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
                
                
                PlayerGui.DescendantAdded:Connect(function(descendant)
                    if getgenv().Translation then
                        task.delay(0.1, function()
                            processTextObject(descendant)
                        end)
                    end
                end)
                
                CoreGui.DescendantAdded:Connect(function(descendant)
                    if getgenv().Translation then
                        task.delay(0.1, function()
                            processTextObject(descendant)
                        end)
                    end
                end)
                
                
                while getgenv().Translation do
                    local scanInterval = 1.5 / (getgenv().TranslationSpeed or 2)
                    task.wait(scanInterval)
                    
                    scanAndTranslate(PlayerGui)
                    
                    pcall(function()
                        for _, gui in ipairs(CoreGui:GetChildren()) do
                            if gui:IsA("ScreenGui") then
                                scanAndTranslate(gui)
                            end
                        end
                    end)
                end
            end)
        end
    end
})

Tabs.SpeedTab:Slider({
    Title = "翻译速度",
    Desc = "调整翻译",
    Value = {Min = 1, Default = 2, Max = 5},
    Callback = function(value)
        getgenv().TranslationSpeed = value
    end
})

Tabs.FETab:Button({
    Title = "096脚本(仅限r6)",
    Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-FE-SCP-096-36948"))()
    end
})

Tabs.FETab:Button({
    Title = "海绵宝宝(需要饰品)",
    Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Fe-Emote-Player-51936"))()
    end
})

Tabs.FETab:Button({Title = "Tubers93",
  Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Tufoos93-Gui-V1-153864"))()
    end
})

Tabs.FETab:Button({Title = "Coolkid",
  Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Coolkid-gui-2.0-224364"))()
    end
})

Tabs.FETab:Button({Title = "1x1x1x1",
  Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/JipYNCht'))()
    end
})

Tabs.FETab:Button({Title = "动画中心",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/ke9460394-dot/ugik/refs/heads/main/Kenny动画中心.lua"))()
    end
})

Tabs.FETab:Button({Title = "变玩家r6",
  Callback = function()
        loadstring(game:HttpGet("https://pastebin.com/raw/XR4sGcgJ"))()
    end
})
Tabs.FETab:Button({Title = "fe无碰撞甩飞",
  Callback = function()
        loadstring(game:HttpGet("https://gist.githubusercontent.com/MelonsStuff/e7b408abcb813525d37e9b7a6bf301c9/raw/6421f9000e90e8a4c2ed57052208acbd6f9648dd/Minigun.txt"))()
   end
})
Tabs.FETab:Button({Title = "另一种动画",
  Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Fe-Emote-Player-51936"))()
    end
})
Tabs.FETab:Button({Title = "仿vr",
  Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/XuozWTqG/raw"))()
    end
})

Tabs.FETab:Button({Title = "FE大锤",
  Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/3nfhEHQi/raw"))()
   end
})
Tabs.FETab:Button({Title = "verity(需要梯子才能运行)",
  Callback = function()
        loadstring(game:HttpGet("https://pastebin.com/raw/Mb49LJyU"))()
end
})
Tabs.FETab:Button({Title = "不知名fe",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/STEVE-916-create/Uhhhhhh/heads/main/source/reanimdev.lua"))()
end
})
Tabs.FETab:Button({Title = "FE通用隐身",
  Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Invisible-script-20557"))()
   end
})
Tabs.FETab:Button({Title = "被遗弃访客(只在服务器是r15才能运行)",
  Callback = function()
        loadstring(game:HttpGet("https://pastebin.com/raw/r862rtmj"))()
        end
})
Tabs.FETab:Button({Title = "FE大运",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/3LD4D0/Crazy-Man-R6/36ec60d16bf8d208c40807aa0fd2662af76a5385/Crazy%20Man%20R6"))()
  end
})
Tabs.ScriptTab:Button({
    Title = "皮脚本",
    Callback = function()
        getgenv().XiaoPi = "皮脚本QQ群1002100032"
        loadstring(game:HttpGet("https://raw.githubusercontent.com/xiaopi77/xiaopi77/main/QQ1002100032-Roblox-Pi-script.lua"))()
    end
})

Tabs.ScriptTab:Button({
    Title = "XK",
    Callback = function()
        loadstring(game:HttpGet('https://github.com/devslopo/DVES/raw/main/XK%20Hub'))()
    end
})

Tabs.ScriptTab:Button({
    Title = "窗脚本中心",
    Callback = function()
        loadstring(game:HttpGet("https://githubusercontent.com/pl11451481mvcxz/chuangjiaobenzhongxin/raw/refs/heads/main/Script.lua"))()
    end
})

Tabs.ScriptTab:Button({
    Title = "窗脚本",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/pl11451481mvcxz/nb/refs/heads/main/%E7%AA%97%E8%84%9A%E6%9C%AC%E5%8A%A0%E8%BD%BD%E5%99%A8.lua"))()
    end
})

Tabs.ScriptTab:Button({
    Title = "叶脚本",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/roblox-ye/QQ515966991/refs/heads/main/ROBLOX-CNVIP-XIAOYE.lua"))()
    end
})

Tabs.ScriptTab:Button({
    Title = "夜脚本",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/61646764343/ye-script/refs/heads/main/ye%20script.lua", true))()
    end
})

Tabs.ScriptTab:Button({
    Title = "情云脚本中心",
    Callback = function()
        loadstring(utf8.char((function() return table.unpack({108,111,97,100,115,116,114,105,110,103,40,103,97,109,101,58,72,116,116,112,71,101,116,40,34,104,116,116,112,115,58,47,47,114,97,119,46,103,105,116,104,117,98,117,115,101,114,99,111,110,116,101,110,116,46,99,111,109,47,67,104,105,110,97,81,89,47,45,47,109,97,105,110,47,37,69,54,37,56,51,37,56,53,37,69,52,37,66,65,37,57,49,34,41,41,40,41})end)()))()
    end
})

Tabs.ScriptTab:Button({
    Title = "ROB",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Zyb150933/ROB/refs/heads/main/ROB.V2"))()
    end
})

Tabs.ScriptTab:Button({
    Title = "黑白脚本",
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/tfcygvunbind/Apple/main/黑白脚本加载器'))()
    end
})

Tabs.ScriptTab:Button({
    Title = "大司马(V6)",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/whenheer/dasimav6/refs/heads/main/dasimaV6.txt"))()
    end
})
Tabs.ScriptTab:Button({
    Title = "落叶中心",
    Callback = function()
        getgenv().LS = "落叶中心"
        loadstring(game:HttpGet("https://raw.githubusercontent.com/krlpl/Deciduous-center-LS/main/%E8%90%BD%E5%8F%B6%E4%B8%AD%E5%BF%83%E6%B7%B7%E6%B7%86.txt"))()
    end
})

Tabs.ScriptTab:Button({
    Title = "沙脚本",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Yb666TX-Free-YDYS/main/ShuHUB.lua"))()
    end
})

Tabs.ScriptTab:Button({
    Title = "XA",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Xingdiandian/Script3/rw/penu/LoadiQ192095711/lua"))()
    end
})

Tabs.ScriptTab:Button({
    Title = "导管脚本",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/CheekSB/X-pro/refs/heads/main/SBX(Pro).lua"))()
    end
})

Tabs.ScriptTab:Button({
    Title = "XK脚本中心",
    Callback = function()
        loadstring("\108\111\97\100\115\116\114\105\110\103\40\103\97\109\101\58\72\116\116\112\71\101\116\40\34\104\116\116\112\115\58\47\47\114\97\119\46\103\105\116\104\117\98\117\115\101\114\99\111\110\116\101\110\116\46\99\111\109\47\66\73\78\106\105\97\111\98\122\120\54\47\66\73\78\106\105\97\111\47\109\97\105\110\47\88\75\46\84\88\84\34\41\41\40\41\10")()
    end
})

Tabs.ScriptTab:Button({
    Title = "BS脚本轻量版",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/vbxfhcd/BS/refs/heads/main/BS-loves_you.txt"))()
    end
})

Tabs.ScriptTab:Button({
    Title = "RB",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Yungengxin/roblox/refs/heads/main/Rb-Hub"))()
    end
})

Tabs.ScriptTab:Button({
    Title = "恐脚本",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/kongbaNB/9178/refs/heads/main/QQ3999698324.NB"))()
    end
})
Tabs.UITab:Input({
    Title = "设置背景",
    Desc = "输入你的图片ID",
    Value = "",
    Placeholder = "输入 rbxassetid:// 图片ID",
    Callback = function(input)
        if input ~= "" then
            local imageId = "rbxassetid://" .. input
            
            pcall(function()
                Window:SetBackgroundImage(imageId)
            end)
            WindUI:Notify({
                Title = "背景已更改",
                Content = "新背景：rbxassetid://" .. input,
                Icon = "check",
                Duration = 3,
            })
        end
    end
})
Tabs.UITab:Dropdown({
    Title = "选择主题",
    Desc = "切换UI主题",
    Values = { "Dark", "Light", "Mocha", "Aqua", "Rose" },
    Value = "Dark",
    Callback = function(theme)
        WindUI:SetTheme(theme)
    end
})    

Tabs.UITab:Dropdown({
    Title = "UI背景图片",
    Desc = "选择背景图片",
    Values = { "无背景", "培根", "猫戴耳机", "怪人协会rk", "迷你世界" },
    Value = "培根",
    Callback = function(imageName)
        local imageMap = {
            ["培根"] = "rbxassetid://104348365371258",
            ["猫戴耳机"] = "rbxassetid://132372937787351",
            ["怪人协会rk"] = "rbxassetid://73573809374499",
            ["迷你世界"] = "rbxassetid://109228695009148",
        }
        
        local imageId = imageMap[imageName] or ""  
        
        
        local success = pcall(function()
            if Window.SetBackgroundImage then
                Window:SetBackgroundImage(imageId)
            elseif Window.SetBackground then
                Window:SetBackground(imageId)
            else
              
                Window.Background = imageId
            end
        end)
        
        if not success then
            warn("设置背景失败，当前 WindUI 版本可能不支持此方法")
        end
    end
})        
Tabs.UITab:Slider({
    Title = "窗口透明度",
    Desc = "调节窗口背景透明度",
    Value = { Min = 0, Max = 1, Default = 0 },
    Step = 0.05,
    Callback = function(value)
        
        Window:SetBackgroundTransparency(value)
        Window:SetBackgroundImageTransparency(value)
    end
})

Tabs.UITab:Button({
    Title = "完全透明",
    Callback = function()
        Window:SetBackgroundTransparency(1)
        Window:SetBackgroundImageTransparency(1)
    end
})

Tabs.UITab:Button({
    Title = "半透明",
    Callback = function()
        Window:SetBackgroundTransparency(0.5)
        Window:SetBackgroundImageTransparency(0.5)
    end
})

Tabs.UITab:Button({
    Title = "恢复不透明",
    Callback = function()
        Window:SetBackgroundTransparency(0)
        Window:SetBackgroundImageTransparency(0)
    end
})

Tabs.serverTab:Section({Title = "gb"})

Tabs.serverTab:Button({
    Title = "经典大黄牙",
    Callback = function()
        
 loadstring(game:HttpGet("https://raw.githubusercontent.com/pl11451481mvcxz/Yellowtooth/refs/heads/main/GB.HUB"))()
    end
})

Tabs.serverTab:Button({
    Title = "柳叶(免费版)",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/wzhxll/Liu-Ye-is-aguest/refs/heads/main/Skin%20HUB%20%E5%85%8D%E8%B4%B9%E7%89%88.lua"))()
    end
})

Tabs.serverTab:Button({Title = "军团包检测",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/pl11451481mvcxz/Legio197/refs/heads/main/GBHUB.lua"))()
    end
})

Tabs.serverTab:Button({Title = "清风",
  Callback = function()
        getgenv().SCRIPT_KEY = ""
        loadstring(game:HttpGet("https://api.jnkie.com/api/v1/luascripts/public/8d36cbb0e44bb4a4a844499c7f7140bc7734f8072eebf59a4d4784773bf17dfa/download"))()
    end
})

Tabs.serverTab:Button({Title = "GB害人精",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/sleenndn/Sleenndn-/refs/heads/main/cnm"))()
    end
})

Tabs.serverTab:Button({Title = "甩飞",
  Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/xOXIJXr9/raw"))()
    end
})

Tabs.serverTab:Button({Title = "绕过飞行",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/pl11451481mvcxz/gbfly/refs/heads/main/fly.lua"))()
    end
})

Tabs.serverTab:Section({Title = "监狱人生"})

Tabs.serverTab:Button({Title = "删除门",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/pl11451481mvcxz/Bilibili-yijiupeigenton/refs/heads/main/DeleteDoor%20.lua", true))()
    end
})

Tabs.serverTab:Button({Title = "监狱人生①",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/f34p9fh3a4/.xyz/refs/heads/main/loader.lua"))()
      end
})

Tabs.serverTab:Button({Title = "监狱人生②",
  Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/nlzzpro/rscripts/refs/heads/main/prisonlife'))()
      end
})

Tabs.serverTab:Section({Title = "最强战场"})

Tabs.serverTab:Button({Title = "vexonhub最强脚本（需要解卡）",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/DiosDi/VexonHub/refs/heads/main/VexonHub"))()
    end
})

Tabs.serverTab:Button({Title = "TSB①",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/ke9460394-dot/ugik/refs/heads/main/phantasm.lua"))()
    end
})

Tabs.serverTab:Button({Title = "跟随地下",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/cytj777i/Deliver-through-the-wall-perspective/main/天下布武"))()
    end
})

Tabs.serverTab:Button({Title = "远程打人",
  Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/The-Strongest-Battlegrounds-SION-ELTNAM-ATLASIA-61168"))()
    end
})

Tabs.serverTab:Button({Title = "自动刷人头",
  Callback = function()
        loadstring(game:HttpGet("https://gitlab.com/zkay404-group/ProjectYielding/-/raw/main/ZKPublicFarm"))()
    end
})

Tabs.serverTab:Button({Title = "虚空秒杀",
  Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/REPoaFWC/raw",true))();
    end
})
Tabs.serverTab:Section({Title = "doors"})
Tabs.serverTab:Button({Title = "Doors①",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/MaxPikaa/AbysallContinued/refs/heads/main/DOORS"))()
    end
})
Tabs.serverTab:Button({Title = "Doors②",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/KINGHUB01/BlackKing-obf/main/Doors%20Blackking%20And%20BobHub"))()
   end
})
Tabs.serverTab:Button({Title = "Doors③",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/atnew2025/Chinese-scripts/refs/heads/main/mshax(prohax).txt"))()
   end
})
Tabs.serverTab:Section({Title = "竞争对手"})
Tabs.serverTab:Button({Title = "XK竞争对手",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/SyndromeXph/XK-Script/refs/heads/main/RIVALS.luau"))()
   end
})
Tabs.serverTab:Button({Title = "竞争对手②",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/W1lteGameYT/W1lteGame-Hub-Best-Rivals-Aimbot-Script-NO-KEY-/refs/heads/main/script"))()
   end
})
Tabs.serverTab:Section({Title = "偷走一个蛋"})
Tabs.serverTab:Button({Title = "XK偷走一个蛋",
  Callback = function()
        loadstring(game:HttpGet("https://flowauth.net/v1/loaders/96375b1fd63f4db25d72e74746853b27.lua"))()
   end
})
Tabs.serverTab:Button({Title = "偷走一个蛋②",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/qq122565661/-/refs/heads/main/%E8%84%9A%E6%AD%A5.lua"))()
    end
})
Tabs.serverTab:Section({Title = "MM2"})
Tabs.serverTab:Button({Title = "MM2①",
  Callback = function()
        loadstring(game:HttpGet("https://onyxscripts.xyz"))()
   end
})
Tabs.PicturequalityTab:Button({Title = "光影",
  Callback = function()
        loadstring(game:HttpGet("https://pastebin.com/raw/arzRCgwS"))()
        end
})      
Tabs.PicturequalityTab:Button({Title = "光影2",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/MZEEN2424/Graphics/main/Graphics.xml"))()
        end
})
Tabs.ExecuteTab:Button({Title = "忍者注入器",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/ke9460394-dot/ugik/refs/heads/main/忍者.lua"))()
    end
})
Tabs.ExecuteTab:Button({Title = "阿尔宙斯注入器",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/AZYsGithub/chillz-workshop/main/Arceus%20X%20V3"))()
   end
})
Tabs.informationTab:Button({Title = "如果去掉了Librayui你想弄回来话就在B站私信",
  Icon = "eye",
  Callback = function()
  end
})
Tabs.informationTab:Paragraph({
    Title = "你觉得我这个脚本制作版不错的话就关注我吧",
    Desc = "信息",
    Image = "rbxassetid://71024334944141",
    ImageSize = 50,
    Thumbnail = "rbxassetid://90738680026244",
    ThumbnailSize = 210,
    Buttons = {
        {
            Title = "想制作的就复制QQ群",
            Variant = "Primary",
            Icon = "copy",
            Callback = function()
                setclipboard("1107181697")
                WindUI:Notify({
                    Title = "复制成功",
                    Content = "QQ 群号已复制",
                    Duration = 2,
                })
            end,
        },
        {
            Title = "复制作者的名字",
            Variant = "Primary",
            Icon = "copy",
            Callback = function()
                setclipboard("依旧培根头")
                WindUI:Notify({
                    Title = "复制成功",
                    Content = "已复制",
                    Duration = 2,
                })
            end,
        },
        {
            Title = "棍木",
            Variant = "Primary",
            Icon = "copy",
            Callback = function()
                setclipboard("棍木")
                WindUI:Notify({
                    Title = "复制成功",
                    Content = "棍木",
                    Duration = 2,
                })
            end,
        },
    }
})
Tabs.informationTab:Paragraph({
    Title = "混淆器网站",
    Desc = "信息",
    Image = "rbxassetid://71024334944141",
    ImageSize = 50,
    Thumbnail = "rbxassetid://132372937787351",
    ThumbnailSize = 360,
    Buttons = {
        {
            Title = "复制wearedevs.net",
            Variant = "Primary",
            Icon = "copy",
            Callback = function()
                setclipboard("https://wearedevs.net/obfuscator")
                WindUI:Notify({
                    Title = "复制成功",
                    Content = "已复制",
                    Duration = 2,
                })
            end,
        },
        {
            Title = "复制免费Luraph",
            Variant = "Primary",
            Icon = "copy",
            Callback = function()
                setclipboard("https://junkie-development.de/")
                WindUI:Notify({
                    Title = "复制成功",
                    Content = "已复制",
                    Duration = 2,
                })
            end,
        },
        {
            Title = "复制Luraph",
            Variant = "Primary",
            Icon = "copy",
            Callback = function()
                setclipboard("https://lura.ph/")
                WindUI:Notify({
                    Title = "复制成功",
                    Content = "已复制",
                    Duration = 2,
                })
            end,
        },
        {
             Title = "复制moonveil",
            Variant = "Primary",
            Icon = "copy",
            Callback = function()
                setclipboard("https://moonveil.cc")
                WindUI:Notify({
                    Title = "复制成功",
                    Content = "已复制",
                    Duration = 2,
                })
            end,
        },
        {
             Title = "复制goofyscator",
            Variant = "Primary",
            Icon = "copy",
            Callback = function()
                setclipboard("https://goofyscator.lua.cz/")
                WindUI:Notify({
                    Title = "复制成功",
                    Content = "已复制",
                    Duration = 2,
               })
            end,
        },
    }
})
Tabs.informationTab:Paragraph({
    Title = "反混淆(dc)",
    Desc = "信息",
    Image = "rbxassetid://104348365371258",
    ImageSize = 50,
    Thumbnail = "rbxassetid://104348365371258",
    ThumbnailSize = 360,
    Buttons = {
        {
            Title = "复制Moonsec V3",
            Variant = "Primary",
            Icon = "copy",
            Callback = function()
                setclipboard(".gg/25ms")
                WindUI:Notify({
                    Title = "复制成功",
                    Content = "已复制",
                    Duration = 2,
                })
            end,
        },
        {
             Title = "复制WeAreDabs",
            Variant = "Primary",
            Icon = "copy",
            Callback = function()
                setclipboard(".gg/threaded")
                WindUI:Notify({
                    Title = "复制成功",
                    Content = "已复制",
                    Duration = 2,
               })
            end,
        },
    }
})

local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local function getSortedServers(sortMode)
    local url = string.format(
        "https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100",
        game.PlaceId, sortMode
    )
    local success, response = pcall(function()
        return HttpService:JSONDecode(game:HttpGet(url))
    end)
    if success and response and response.data then
        return response.data
    end
    return nil
end
local function joinLeastPopulatedServer()
    local servers = getSortedServers("Asc")
    if not servers then
        WindUI:Notify({
            Title = "错误",
            Content = "获取服务器列表失败",
            Icon = "alert-triangle",
            Duration = 3,
        })
        return
    end

    for _, server in ipairs(servers) do
        if server.playing < server.maxPlayers then
            WindUI:Notify({
                Title = "服务器跳转",
                Content = string.format("正在加入人少服务器 (%d/%d)", server.playing, server.maxPlayers),
                Icon = "users",
                Duration = 3,
            })
            task.wait(1)
            TeleportService:TeleportToPlaceInstance(game.PlaceId, server.id, player)
            return
        end
    end

    WindUI:Notify({
        Title = "错误",
        Content = "没有找到可加入的服务器",
        Icon = "alert-triangle",
        Duration = 3,
    })
end
local function joinMostPopulatedServer()
    local servers = getSortedServers("Desc")
    if not servers then
        WindUI:Notify({
            Title = "错误",
            Content = "获取服务器列表失败",
            Icon = "alert-triangle",
            Duration = 3,
        })
        return
    end

    for _, server in ipairs(servers) do
        if server.playing < server.maxPlayers then
            WindUI:Notify({
                Title = "服务器跳转",
                Content = string.format("正在加入人多服务器 (%d/%d)", server.playing, server.maxPlayers),
                Icon = "users",
                Duration = 3,
            })
            task.wait(1)
            TeleportService:TeleportToPlaceInstance(game.PlaceId, server.id, player)
            return
        end
    end

    WindUI:Notify({
        Title = "错误",
        Content = "没有找到可加入的服务器",
        Icon = "alert-triangle",
        Duration = 3,
    })
end
local function rejoinCurrentServer()
    WindUI:Notify({
        Title = "服务器跳转",
        Content = "正在重新加入当前服务器...",
        Icon = "refresh-cw",
        Duration = 3,
    })
    task.wait(1)
    TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, player)
end

Tabs.informationTab:Button({
    Title = "加入最少人服务器",
    Desc = "传送到当前游戏人数最少的服务器",
    Icon = "users",
    Callback = function()
        joinLeastPopulatedServer()
    end,
})
Tabs.informationTab:Button({
    Title = "加入最多人服务器",
    Desc = "传送到当前游戏人数最多的服务器",
    Icon = "users",
    Callback = function()
        joinMostPopulatedServer()
    end,
})
Tabs.informationTab:Button({
    Title = "重新加入服务器",
    Desc = "重新加入当前所在的服务器",
    Icon = "refresh-cw",
    Callback = function()
        rejoinCurrentServer()
    end,
})
Tabs.informationTab:Button({
    Title = "脚本是制作",
    Callback = function() end,
})

Tabs.informationTab:Paragraph({
    Title = "注入器",
    Desc = (identifyexecutor and identifyexecutor() or "未知"),
    Image = "rbxassetid://71024334944141",
    ImageSize = 50,
    Thumbnail = "rbxassetid://907386",
    ThumbnailSize = 100,
    Buttons = {},
})

Tabs.informationTab:Paragraph({
    Title = "用户名",
    Desc = game.Players.LocalPlayer.Name,
    Image = "rbxassetid://71024334944141",
    ImageSize = 50,
    Thumbnail = "rbxassetid://907386800262",
    ThumbnailSize = 100,
    Buttons = {},
})
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local SelectedPlayer = nil

local function IsAppearanceItem(obj)
    return obj:IsA("Accessory") or obj:IsA("Shirt") or obj:IsA("Pants")
        or obj:IsA("ShirtGraphic") or obj:IsA("BodyColors") or obj:IsA("CharacterMesh")
end

local function GetAttachPointName(attName)
    local map = {
        HatAttachment="Head", HairAttachment="Head",
        FaceFrontAttachment="Head", FaceCenterAttachment="Head", FaceBackAttachment="Head",
        NeckAttachment="UpperTorso", ShoulderAttachment="UpperTorso", BackAttachment="UpperTorso",
        WaistCenterAttachment="LowerTorso", WaistFrontAttachment="LowerTorso", WaistBackAttachment="LowerTorso",
        LeftCollarAttachment="UpperTorso", RightCollarAttachment="UpperTorso",
        FrontAttachment="UpperTorso",
    }
    return map[attName]
end

local function FindBodyPart(char, partName)
    return char:FindFirstChild(partName)
        or char:FindFirstChild("UpperTorso")
        or char:FindFirstChild("Torso")
        or char:FindFirstChild("Head")
end

local function CloneAccessory(acc, myChar)
    local srcHandle = acc:FindFirstChild("Handle")
    if not srcHandle then return false end

    local srcAttachment
    for _, d in ipairs(acc:GetDescendants()) do
        if d:IsA("Attachment") then srcAttachment = d break end
    end

    local partName = srcAttachment and GetAttachPointName(srcAttachment.Name) or "Head"
    local bodyPart = FindBodyPart(myChar, partName)
    if not bodyPart then return false end

    local clone = acc:Clone()
    clone.Parent = myChar
    local newHandle = clone:FindFirstChild("Handle")
    if not newHandle then clone:Destroy() return false end

    for _, w in ipairs(newHandle:GetChildren()) do
        if w:IsA("Weld") or w:IsA("WeldConstraint") then w:Destroy() end
    end

    local cloneAttachment
    for _, d in ipairs(clone:GetDescendants()) do
        if d:IsA("Attachment") then cloneAttachment = d break end
    end

    local bodyAtt
    if cloneAttachment then
        bodyAtt = bodyPart:FindFirstChild(cloneAttachment.Name)
        if not bodyAtt and cloneAttachment.Name == "HatAttachment" then
            bodyAtt = bodyPart:FindFirstChild("HairAttachment")
        end
        if not bodyAtt and cloneAttachment.Name == "HairAttachment" then
            bodyAtt = bodyPart:FindFirstChild("HatAttachment")
        end
    end
    if not bodyAtt then
        for _, a in ipairs(bodyPart:GetChildren()) do
            if a:IsA("Attachment") then bodyAtt = a break end
        end
    end
    if not bodyAtt then clone:Destroy() return false end

    if cloneAttachment then
        newHandle.CFrame = bodyPart.CFrame * bodyAtt.CFrame * cloneAttachment.CFrame:Inverse()
    end

    local weld = Instance.new("Weld")
    weld.Name = "AccessoryWeld"
    weld.Part0 = newHandle
    weld.Part1 = bodyPart
    weld.C0 = cloneAttachment and cloneAttachment.CFrame or CFrame.new()
    weld.C1 = bodyAtt.CFrame
    weld.Parent = newHandle
    return true
end

local function SyncScale(myHum, targetHum)
    if not myHum or not targetHum then return end
    for _, name in ipairs({
        "BodyDepthScale","BodyHeightScale","BodyWidthScale","BodyProportionScale","HeadScale"
    }) do
        local src = targetHum:FindFirstChild(name)
        local dst = myHum:FindFirstChild(name)
        if src and dst then dst.Value = src.Value end
    end
end

local function CopyAppearanceSafe(targetPlayer)
    local myChar = LocalPlayer.Character
    if not myChar then
        WindUI:Notify({Title="错误", Content="你还没有角色", Duration=3}) return
    end
    local targetChar = targetPlayer.Character
    if not targetChar then
        WindUI:Notify({Title="错误", Content="目标玩家还没有角色", Duration=3}) return
    end
    local myHum = myChar:FindFirstChildOfClass("Humanoid")
    if not myHum then
        WindUI:Notify({Title="错误", Content="找不到 Humanoid", Duration=3}) return
    end

    local targetHum = targetChar:FindFirstChildOfClass("Humanoid")
    SyncScale(myHum, targetHum)

    local backup = {}
    for _, obj in ipairs(myChar:GetChildren()) do
        if IsAppearanceItem(obj) then table.insert(backup, obj:Clone()) end
    end
    for _, obj in ipairs(myChar:GetChildren()) do
        if IsAppearanceItem(obj) then obj:Destroy() end
    end

    local copied, skipped = 0, 0
    for _, obj in ipairs(targetChar:GetChildren()) do
        if IsAppearanceItem(obj) then
            local ok
            if obj:IsA("Accessory") then
                ok = pcall(CloneAccessory, obj, myChar)
            else
                ok = pcall(function()
                    local c = obj:Clone()
                    c.Parent = myChar
                end)
            end
            if ok then copied = copied + 1 else skipped = skipped + 1 end
        end
    end

    if copied == 0 then
        for _, obj in ipairs(backup) do obj.Parent = myChar end
        WindUI:Notify({Title="失败", Content="目标物品都无法使用，已还原", Duration=4})
        return
    end

    WindUI:Notify({Title="完成", Content=("复制 %d，跳过 %d"):format(copied, skipped), Duration=3})
end

local function GetPlayerNames()
    local t = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then table.insert(t, p.Name) end
    end
    return t
end
local PlayerDropdown
PlayerDropdown = Tabs.DisguiseTab:Dropdown({
    Title = "选择目标玩家",
    Values = GetPlayerNames(),
    Value = nil,
    Multi = false,
    AllowNone = true,
    Callback = function(option)
        SelectedPlayer = option
    end,
})

Tabs.DisguiseTab:Button({
    Title = "刷新玩家列表",
    Callback = function()
        PlayerDropdown:Refresh(GetPlayerNames(), true)
        WindUI:Notify({Title="已刷新", Content="玩家列表已更新", Duration=2})
    end,
})

Tabs.DisguiseTab:Button({
    Title = "伪装玩家（只在r6服务器才可以）",
    Callback = function()
        if not SelectedPlayer then
            WindUI:Notify({Title="错误", Content="请先选择目标玩家", Duration=3}) return
        end
        local t = Players:FindFirstChild(SelectedPlayer)
        if t then
            CopyAppearanceSafe(t)
        else
            WindUI:Notify({Title="错误", Content="找不到玩家", Duration=3})
        end
    end,
})

Tabs.DisguiseTab:Button({
    Title = "还原自己的外观",
    Callback = function()
        LocalPlayer:LoadCharacter()
        WindUI:Notify({Title="已还原", Content="角色已重新加载", Duration=2})
    end,
})
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local LocalPlayer = Players.LocalPlayer
local Workspace = game:GetService("Workspace")

local v9 = {
    dropdown = {},
    playernamedied = nil,
    LoopTeleport = false,
}

local v82 = ""
local v83 = 3
local v84 = 4

local function Notify(title, text, icon, duration)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = title,
            Text = text,
            Icon = icon or "rbxassetid://71024334944141",
            Duration = duration or 3,
        })
    end)
end

local function getPlayerList()
    local list = {}
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            table.insert(list, player.Name)
        end
    end
    if #list == 0 then
        table.insert(list, "无在线玩家")
    end
    return list
end
local function newFlingPlayer(selectedName)
    if not selectedName or selectedName == "" or selectedName == "无其他玩家" then return end
    local targetNames = { selectedName }
    local Players = game:GetService("Players")
    local localPlayer = Players.LocalPlayer
    local isAllOrOthers = false

    local function FindPlayerByName(name)
        name = name:lower()
        if name == "all" or name == "others" then
            isAllOrOthers = true
            return
        end
        if name == "random" then
            local allPlayers = Players:GetPlayers()
            if table.find(allPlayers, localPlayer) then
                table.remove(allPlayers, table.find(allPlayers, localPlayer))
            end
            return allPlayers[math.random(#allPlayers)]
        end
        if name ~= "random" and name ~= "all" and name ~= "others" then
            for _, p in next, Players:GetPlayers() do
                if p ~= localPlayer then
                    if p.Name:lower():match("^" .. name) then
                        return p
                    end
                    if p.DisplayName:lower():match("^" .. name) then
                        return p
                    end
                end
            end
        else
            return
        end
    end

    local function ThrowPlayer(targetPlayer)
        local localCharacter = localPlayer.Character
        local localHumanoid = localCharacter and localCharacter:FindFirstChildOfClass("Humanoid")
        local localRootPart = localHumanoid and localHumanoid.RootPart
        local targetCharacter = targetPlayer.Character
        local targetHumanoid = nil
        local targetRootPart = nil
        local targetHead = nil
        local targetAccessory = nil
        local accessoryHandle = nil

        if targetCharacter:FindFirstChildOfClass("Humanoid") then
            targetHumanoid = targetCharacter:FindFirstChildOfClass("Humanoid")
        end
        if targetHumanoid and targetHumanoid.RootPart then
            targetRootPart = targetHumanoid.RootPart
        end
        if targetCharacter:FindFirstChild("Head") then
            targetHead = targetCharacter.Head
        end
        if targetCharacter:FindFirstChildOfClass("Accessory") then
            targetAccessory = targetCharacter:FindFirstChildOfClass("Accessory")
        end
        if targetAccessory and targetAccessory:FindFirstChild("Handle") then
            accessoryHandle = targetAccessory.Handle
        end

        if localCharacter and localHumanoid and localRootPart then
            if localRootPart.Velocity.Magnitude < 50 then
                getgenv().OldPos = localRootPart.CFrame
            end

            if targetHumanoid and targetHumanoid.Sit and not isAllOrOthers then
                Notify("窗", "玩家消失，已停止", "rbxassetid://71024334944141", 3)
                return
            end

            if targetHead then
                workspace.CurrentCamera.CameraSubject = targetHead
            elseif not targetHead and accessoryHandle then
                workspace.CurrentCamera.CameraSubject = accessoryHandle
            elseif targetHumanoid and targetRootPart then
                workspace.CurrentCamera.CameraSubject = targetHumanoid
            end

            if not targetCharacter:FindFirstChildWhichIsA("BasePart") then
                return
            end

            local function ApplyThrowForce(part, offset, rotation)
                localRootPart.CFrame = CFrame.new(part.Position) * offset * rotation
                localCharacter:SetPrimaryPartCFrame(CFrame.new(part.Position) * offset * rotation)
                localRootPart.Velocity = Vector3.new(90000000, 900000000, 90000000)
                localRootPart.RotVelocity = Vector3.new(900000000, 900000000, 900000000)
            end

            local function PerformThrowAnimation(part)
                local timeoutDuration = 2
                local startTime = tick()
                local rotationAngle = 0

                while localRootPart do
                    local velocityMagnitude = part.Velocity.Magnitude
                    if velocityMagnitude < 50 then
                        rotationAngle = rotationAngle + 100
                        ApplyThrowForce(part, CFrame.new(0, 1.5, 0) + targetHumanoid.MoveDirection * part.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(rotationAngle), 0, 0))
                        task.wait()
                        ApplyThrowForce(part, CFrame.new(0, -1.5, 0) + targetHumanoid.MoveDirection * part.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(rotationAngle), 0, 0))
                        task.wait()
                        ApplyThrowForce(part, CFrame.new(2.25, 1.5, -2.25) + targetHumanoid.MoveDirection * part.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(rotationAngle), 0, 0))
                        task.wait()
                        ApplyThrowForce(part, CFrame.new(-2.25, -1.5, 2.25) + targetHumanoid.MoveDirection * part.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(rotationAngle), 0, 0))
                        task.wait()
                        ApplyThrowForce(part, CFrame.new(0, 1.5, 0) + targetHumanoid.MoveDirection, CFrame.Angles(math.rad(rotationAngle), 0, 0))
                        task.wait()
                        ApplyThrowForce(part, CFrame.new(0, -1.5, 0) + targetHumanoid.MoveDirection, CFrame.Angles(math.rad(rotationAngle), 0, 0))
                        task.wait()
                    else
                        ApplyThrowForce(part, CFrame.new(0, 1.5, targetHumanoid.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()
                        ApplyThrowForce(part, CFrame.new(0, -1.5, -targetHumanoid.WalkSpeed), CFrame.Angles(0, 0, 0))
                        task.wait()
                        ApplyThrowForce(part, CFrame.new(0, 1.5, targetHumanoid.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()
                        ApplyThrowForce(part, CFrame.new(0, 1.5, targetRootPart.Velocity.Magnitude / 1.25), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()
                        ApplyThrowForce(part, CFrame.new(0, -1.5, -targetRootPart.Velocity.Magnitude / 1.25), CFrame.Angles(0, 0, 0))
                        task.wait()
                        ApplyThrowForce(part, CFrame.new(0, 1.5, targetRootPart.Velocity.Magnitude / 1.25), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()
                        ApplyThrowForce(part, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()
                        ApplyThrowForce(part, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0))
                        task.wait()
                        ApplyThrowForce(part, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(-90), 0, 0))
                        task.wait()
                        ApplyThrowForce(part, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0))
                        task.wait()
                    end

                    velocityMagnitude = part.Velocity.Magnitude
                    if velocityMagnitude <= 500 then
                        local partParent = part.Parent
                        if partParent == targetPlayer.Character then
                            partParent = targetPlayer.Parent
                            if partParent == Players then
                                local hasCharacter = not targetPlayer.Character
                                if hasCharacter ~= targetCharacter then
                                    local isSitting = targetHumanoid.Sit
                                    if not isSitting then
                                        local health = localHumanoid.Health
                                        if health > 0 then
                                            local currentTime = tick()
                                            if startTime + timeoutDuration < currentTime then
                                                break
                                            end
                                        else
                                            break
                                        end
                                    else
                                        break
                                    end
                                else
                                    break
                                end
                            else
                                break
                            end
                        else
                            break
                        end
                    else
                        break
                    end
                end
            end

            workspace.FallenPartsDestroyHeight = 0 / 0
            local bodyVelocity = Instance.new("BodyVelocity")
            bodyVelocity.Name = "EpixVel"
            bodyVelocity.Parent = localRootPart
            bodyVelocity.Velocity = Vector3.new(900000000, 900000000, 900000000)
            bodyVelocity.MaxForce = Vector3.new(1 / 0, 1 / 0, 1 / 0)
            localHumanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

            if targetRootPart and targetHead then
                if (targetRootPart.CFrame.p - targetHead.CFrame.p).Magnitude > 5 then
                    PerformThrowAnimation(targetHead)
                else
                    PerformThrowAnimation(targetRootPart)
                end
            elseif targetRootPart and not targetHead then
                PerformThrowAnimation(targetRootPart)
            elseif not targetRootPart and targetHead then
                PerformThrowAnimation(targetHead)
            elseif not targetRootPart and not targetHead and targetAccessory and accessoryHandle then
                PerformThrowAnimation(accessoryHandle)
            else
                Notify("窗", "无法甩飞该玩家", "rbxassetid://71024334944141", 3)
                return
            end

            bodyVelocity:Destroy()
            localHumanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
            workspace.CurrentCamera.CameraSubject = localHumanoid

            repeat
                localRootPart.CFrame = getgenv().OldPos * CFrame.new(0, 0.5, 0)
                localCharacter:SetPrimaryPartCFrame(getgenv().OldPos * CFrame.new(0, 0.5, 0))
                localHumanoid:ChangeState("GettingUp")
                table.foreach(localCharacter:GetChildren(), function(_, child)
                    if child:IsA("BasePart") then
                        local zeroVector = Vector3.new()
                        child.RotVelocity = Vector3.new()
                        child.Velocity = zeroVector
                    end
                end)
                task.wait()
            until (localRootPart.Position - getgenv().OldPos.p).Magnitude < 25
            workspace.FallenPartsDestroyHeight = getgenv().FPDH
        else
            Notify("窗", "玩家消失，已停止", "rbxassetid://71024334944141", 3)
        end
    end

    if targetNames[1] then
        for _, name in next, targetNames, nil do
            local foundPlayer = FindPlayerByName(name)
            if foundPlayer then
                ThrowPlayer(foundPlayer)
            end
        end
    else
        return
    end

    if isAllOrOthers then
        for _, p in next, Players:GetPlayers() do
            if p ~= localPlayer then
                ThrowPlayer(p)
            end
        end
    end

    for _, name in next, targetNames, nil do
        local foundPlayer = FindPlayerByName(name)
        if foundPlayer and foundPlayer ~= localPlayer then
            if foundPlayer.UserId ~= 1414978355 then
                ThrowPlayer(foundPlayer)
            else
                Notify("窗", "检测到玩家消失，已停止", "rbxassetid://71024334944141", 3)
            end
        elseif not FindPlayerByName(name) and not isAllOrOthers then
            Notify("窗", "未获取到玩家或工具，已停止", "rbxassetid://71024334944141", 3)
        end
    end
end
local dropdown = Tabs.flingTab:Dropdown({
    Title = "选择玩家的名称",
    Desc = "选择目标玩家",
    Values = getPlayerList(),
    Value = nil,
    AllowNone = true,
    Callback = function(option)
        v9.playernamedied = option
    end,
})

Tabs.flingTab:Button({
    Title = "刷新玩家名称",
    Callback = function()
        dropdown:Refresh(getPlayerList())
        Notify("窗", "玩家列表已刷新", "rbxassetid://71024334944141", 3)
    end,
})

Tabs.flingTab:Button({
    Title = "传送到玩家旁边",
    Callback = function()
        local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        local target = v9.playernamedied and Players:FindFirstChild(v9.playernamedied)
        if myRoot and target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
            myRoot.CFrame = target.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
            Notify("窗", "已传送到玩家旁边", "rbxassetid://71024334944141", 3)
        else
            Notify("窗", "无法传送，玩家已消失", "rbxassetid://71024334944141", 3)
        end
    end,
})

Tabs.flingTab:Toggle({
    Title = "锁定传送",
    Desc = "持续传送到玩家旁边",
    Value = false,
    Callback = function(state)
        v9.LoopTeleport = state
        if state then
            Notify("窗", "已开启循环传送", "rbxassetid://71024334944141", 3)
            task.spawn(function()
                while v9.LoopTeleport do
                    task.wait()
                    local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    local target = v9.playernamedied and Players:FindFirstChild(v9.playernamedied)
                    if myRoot and target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                        myRoot.CFrame = target.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
                    end
                end
            end)
        else
            Notify("窗", "已关闭循环传送", "rbxassetid://71024334944141", 3)
        end
    end,
})

Tabs.flingTab:Button({
    Title = "把玩家传送过来",
    Callback = function()
        local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        local target = v9.playernamedied and Players:FindFirstChild(v9.playernamedied)
        if myRoot and target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
            target.Character.HumanoidRootPart.CFrame = myRoot.CFrame + Vector3.new(0, 3, 0)
            Notify("窗", "已将玩家传送过来", "rbxassetid://71024334944141", 3)
        else
            Notify("窗", "无法传送，玩家已消失", "rbxassetid://71024334944141", 3)
        end
    end,
})

Tabs.flingTab:Toggle({
    Title = "循环传送玩家过来",
    Value = false,
    Callback = function(state)
        v9.LoopTeleport = state
        if state then
            Notify("窗", "已开启循环传送玩家过来", "rbxassetid://71024334944141", 3)
            task.spawn(function()
                while v9.LoopTeleport do
                    task.wait()
                    local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    local target = v9.playernamedied and Players:FindFirstChild(v9.playernamedied)
                    if myRoot and target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                        target.Character.HumanoidRootPart.CFrame = myRoot.CFrame + Vector3.new(0, 3, 0)
                    end
                end
            end)
        else
            Notify("窗", "已关闭循环传送玩家过来", "rbxassetid://71024334944141", 3)
        end
    end,
})

Tabs.flingTab:Toggle({
    Title = "查看玩家",
    Value = false,
    Callback = function(state)
        local target = v9.playernamedied and Players:FindFirstChild(v9.playernamedied)
        if state then
            if target and target.Character and target.Character:FindFirstChild("Humanoid") then
                Workspace.CurrentCamera.CameraSubject = target.Character.Humanoid
                Notify("窗", "已开启查看玩家", "rbxassetid://71024334944141", 3)
            end
        else
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                Workspace.CurrentCamera.CameraSubject = LocalPlayer.Character.Humanoid
                Notify("窗", "已关闭查看玩家", "rbxassetid://71024334944141", 3)
            end
        end
    end,
})

Tabs.flingTab:Button({
    Title = "甩飞一次",
    Callback = function()
        if not v9.playernamedied then
            Notify("窗", "请先选择玩家", "rbxassetid://71024334944141", 3)
            return
        end
        local target = Players:FindFirstChild(v9.playernamedied)
        if target then
            newFlingPlayer(v9.playernamedied)
            Notify("窗", "已甩飞 " .. v9.playernamedied, "rbxassetid://71024334944141", 3)
        else
            Notify("窗", "找不到玩家", "rbxassetid://71024334944141", 3)
        end
    end,
})

Tabs.flingTab:Toggle({
    Title = "循环甩飞",
    Value = false,
    Callback = function(state)
        if state then
            if not v9.playernamedied then
                Notify("窗", "请先选择玩家", "rbxassetid://71024334944141", 3)
                return
            end
            getgenv().autofling = true
            task.spawn(function()
                while getgenv().autofling do
                    task.wait(0.5)
                    local target = v9.playernamedied and Players:FindFirstChild(v9.playernamedied)
                    if target then pcall(newFlingPlayer, v9.playernamedied) end
                end
            end)
            Notify("窗", "已开启循环甩飞", "rbxassetid://71024334944141", 3)
        else
            getgenv().autofling = false
            Notify("窗", "已关闭循环甩飞", "rbxassetid://71024334944141", 3)
        end
    end,
})

Tabs.flingTab:Button({
    Title = "甩飞所有人",
    Callback = function()
        newFlingPlayer("all")
        Notify("窗", "已甩飞所有人", "rbxassetid://71024334944141", 3)
    end,
})

Tabs.flingTab:Toggle({
    Title = "开启指定自瞄目标",
    Value = false,
    Callback = function(state)
        if state then
            getgenv().TD = true
            task.spawn(function()
                while getgenv().TD do
                    task.wait()
                    local cam = Workspace.CurrentCamera
                    local target = v9.playernamedied and Players:FindFirstChild(v9.playernamedied)
                    local targetRoot = target and target.Character and target.Character:FindFirstChild("HumanoidRootPart")
                    if targetRoot and cam then
                        cam.CFrame = CFrame.new(cam.CFrame.Position, cam.CFrame.Position + (targetRoot.Position - cam.CFrame.Position).unit)
                    else
                        getgenv().TD = false
                    end
                end
            end)
        else
            getgenv().TD = false
        end
    end,
})
local v118 = {}
local connect = nil

local function f29()
    table.clear(v118)
    for _, player in ipairs(Players:GetPlayers()) do
        table.insert(v118, player.Name)
    end
    if #v118 == 0 then
        table.insert(v118, "无在线玩家")
    end
end

f29()

local dropdown2 = Tabs.flingTab:Dropdown({
    Title = "选择玩家",
    Desc = "选择目标玩家",
    Values = v118,
    Value = nil,
    AllowNone = true,
    Callback = function(option)
        v82 = option
    end,
})

Tabs.flingTab:Button({
    Title = "刷新玩家名称",
    Callback = function()
        f29()
        dropdown2:Refresh(v118)
    end,
})

Tabs.flingTab:Slider({
    Title = "传送至玩家前方距离",
    Value = { Min = 3, Max = 25, Default = 3 },
    Step = 1,
    Callback = function(value)
        v83 = value
    end,
})

Tabs.flingTab:Toggle({
    Title = "循环传送至玩家前方",
    Value = false,
    Callback = function(state)
        if state then
            local target = v82 and Players:FindFirstChild(v82)
            if not target or not target.Character then
                Notify("窗", "玩家或角色不存在", "rbxassetid://71024334944141", 3)
                return
            end
            local timer = 0
            connect = RunService.Heartbeat:Connect(function(delta)
                timer = timer + delta
                if timer >= 0.01 then
                    timer = 0
                    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                        local targetRoot = target.Character.HumanoidRootPart
                        LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new((targetRoot.CFrame * CFrame.new(0, 0, -v83)).Position, targetRoot.Position)
                    end
                end
            end)
        else
            if connect then connect:Disconnect() connect = nil end
            Notify("窗", "已停止循环传送至玩家前方", "rbxassetid://71024334944141", 3)
        end
    end,
})

Tabs.flingTab:Slider({
    Title = "循环传送至玩家头顶高度",
    Value = { Min = 4, Max = 25, Default = 4 },
    Step = 1,
    Callback = function(value)
        v84 = value
    end,
})

Tabs.flingTab:Toggle({
    Title = "循环传送至玩家头顶",
    Value = false,
    Callback = function(state)
        if state then
            local target = v82 and Players:FindFirstChild(v82)
            if not target or not target.Character then
                Notify("窗", "玩家或角色不存在", "rbxassetid://71024334944141", 3)
                return
            end
            local timer = 0
            connect = RunService.Heartbeat:Connect(function(delta)
                timer = timer + delta
                if timer >= 0.01 then
                    timer = 0
                    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                        LocalPlayer.Character.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame * CFrame.new(0, v84, 0)
                    end
                end
            end)
        else
            if connect then connect:Disconnect() connect = nil end
            Notify("窗", "已停止循环传送至玩家头顶", "rbxassetid://71024334944141", 3)
        end
    end,
})

Tabs.flingTab:Slider({
    Title = "循环传送至玩家后面的距离",
    Value = { Min = 4, Max = 30, Default = 4 },
    Step = 1,
    Callback = function(value)
        v83 = value
    end,
})

Tabs.flingTab:Toggle({
    Title = "循环传送至玩家后面",
    Value = false,
    Callback = function(state)
        if state then
            local target = v82 and Players:FindFirstChild(v82)
            if not target or not target.Character then
                Notify("窗", "玩家或角色不存在", "rbxassetid://71024334944141", 3)
                return
            end
            local timer = 0
            connect = RunService.Heartbeat:Connect(function(delta)
                timer = timer + delta
                if timer >= 0.01 then
                    timer = 0
                    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                        local targetRoot = target.Character.HumanoidRootPart
                        LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new((targetRoot.CFrame * CFrame.new(0, 0, v83)).Position, targetRoot.Position - targetRoot.CFrame.LookVector)
                    end
                end
            end)
        else
            if connect then connect:Disconnect() connect = nil end
            Notify("窗", "已停止循环", "rbxassetid://71024334944141", 3)
        end
    end,
})
Tabs.flingTab:Slider({
    Title = "环绕半径",
    Desc = "环绕距离",
    Value = {Min = 1, Max = 60, Default = 10},
    Callback = function(value)
        getgenv().OrbitRadius = value
    end
})

Tabs.flingTab:Slider({
    Title = "环绕速度",
    Desc = "环绕速度",
    Value = {Min = 1, Max = 120, Default = 5},
    Callback = function(value)
        getgenv().OrbitSpeed = value / 10
    end
})

Tabs.flingTab:Slider({
    Title = "环绕高度",
    Desc = "环绕高度",
    Value = {Min = -20, Max = 25, Default = 0},
    Callback = function(value)
        getgenv().OrbitHeight = value
    end
})

Tabs.flingTab:Toggle({
    Title = "环绕玩家",
    Desc = "开启环绕",
    Value = false,
    Callback = function(state)
        getgenv().OrbitEnabled = state
        
        if state then
            local targetName = getgenv().OrbitTargetName
            if not targetName then
                Notify("错误", "请先选择目标玩家", "rbxassetid://71024334944141", 3)
                return
            end
            
            local targetPlayer = game.Players:FindFirstChild(targetName)
            if not targetPlayer then
                Notify("错误", "目标玩家不存在", "rbxassetid://71024334944141", 3)
                return
            end
            
            getgenv().OrbitAngle = 0
            task.spawn(function()
                local player = game.Players.LocalPlayer
                while getgenv().OrbitEnabled do
                    task.wait()
                    
                    local character = player.Character
                    local targetCharacter = targetPlayer.Character
                    
                    if not character or not targetCharacter then break end
                    
                    local rootPart = character:FindFirstChild("HumanoidRootPart")
                    local targetRoot = targetCharacter:FindFirstChild("HumanoidRootPart")
                    
                    if not rootPart or not targetRoot then break end
                    
                    getgenv().OrbitAngle = getgenv().OrbitAngle + (getgenv().OrbitSpeed or 0.5)
                    
                    local radius = getgenv().OrbitRadius or 10
                    local height = getgenv().OrbitHeight or 0
                    
                    local x = math.cos(getgenv().OrbitAngle) * radius
                    local z = math.sin(getgenv().OrbitAngle) * radius
                    
                    rootPart.CFrame = CFrame.new(
                        targetRoot.Position + Vector3.new(x, height, z)
                    )
                    
                    local lookAt = Vector3.new(targetRoot.Position.X, rootPart.Position.Y, targetRoot.Position.Z)
                    rootPart.CFrame = CFrame.lookAt(rootPart.Position, lookAt)
                end
            end)
        end
    end
})
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local function Notify(title, content, duration)
    pcall(function()
        WindUI:Notify({
            Title = title,
            Content = content,
            Icon = "check",
            Duration = duration or 3,
        })
    end)
end

local TrailEnabled = false
local currentTrail = nil

local TrailColors = {
    ["蓝色"] = Color3.fromRGB(0, 100, 255),
    ["绿色"] = Color3.fromRGB(0, 255, 100),
    ["红色"] = Color3.fromRGB(255, 0, 0),
    ["青色"] = Color3.fromRGB(0, 255, 255),
    ["黄色"] = Color3.fromRGB(255, 255, 0),
    ["橙色"] = Color3.fromRGB(255, 150, 0),
    ["紫色"] = Color3.fromRGB(150, 0, 255),
    ["粉色"] = Color3.fromRGB(255, 105, 180),
    ["黑色"] = Color3.fromRGB(0, 0, 0),
    ["白色"] = Color3.fromRGB(255, 255, 255),
    ["彩虹"] = "rainbow",
}

local CurrentColorName = "青色"

local RainbowColors = ColorSequence.new({
    ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
    ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 165, 0)),
    ColorSequenceKeypoint.new(0.33, Color3.fromRGB(255, 255, 0)),
    ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 0)),
    ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 100, 255)),
    ColorSequenceKeypoint.new(0.83, Color3.fromRGB(75, 0, 130)),
    ColorSequenceKeypoint.new(1.00, Color3.fromRGB(238, 130, 238)),
})

local function addTrail(character, colorName)
    local hrp = character:WaitForChild("HumanoidRootPart")

    for _, name in ipairs({"PlayerTrail", "TrailAttachment0", "TrailAttachment1"}) do
        local old = hrp:FindFirstChild(name)
        if old then old:Destroy() end
    end

    local a0 = Instance.new("Attachment")
    a0.Name = "TrailAttachment0"
    a0.Position = Vector3.new(0, 0.5, 0)
    a0.Parent = hrp

    local a1 = Instance.new("Attachment")
    a1.Name = "TrailAttachment1"
    a1.Position = Vector3.new(0, -0.5, 0)
    a1.Parent = hrp

    local trail = Instance.new("Trail")
    trail.Name = "PlayerTrail"
    trail.Attachment0 = a0
    trail.Attachment1 = a1
    trail.Lifetime = 0.8
    trail.MinLength = 0
    trail.MaxLength = 0
    trail.LightEmission = 1
    trail.LightInfluence = 0
    trail.FaceCamera = true
    trail.WidthScale = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(1, 0),
    })
    trail.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.7, 0.3),
        NumberSequenceKeypoint.new(1, 1),
    })

    if colorName == "彩虹" then
        trail.Color = RainbowColors
    else
        local color = TrailColors[colorName] or Color3.fromRGB(0, 255, 255)
        trail.Color = ColorSequence.new(color)
    end

    trail.Parent = hrp
    currentTrail = trail
end

local function removeTrail()
    if currentTrail then
        currentTrail:Destroy()
        currentTrail = nil
    end

    local char = player.Character
    if char then
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hrp then
            for _, name in ipairs({"PlayerTrail", "TrailAttachment0", "TrailAttachment1"}) do
                local obj = hrp:FindFirstChild(name)
                if obj then obj:Destroy() end
            end
        end
    end
end

local function updateTrailColor(colorName)
    CurrentColorName = colorName
    if not currentTrail then return end

    if colorName == "彩虹" then
        currentTrail.Color = RainbowColors
    else
        local color = TrailColors[colorName] or Color3.fromRGB(0, 255, 255)
        currentTrail.Color = ColorSequence.new(color)
    end
end

player.CharacterAdded:Connect(function(character)
    if TrailEnabled then
        task.wait(1)
        addTrail(character, CurrentColorName)
    end
end)

Tabs.ActionTab:Toggle({
    Title = "启用尾迹",
    Desc = "给玩家添加彩色尾迹",
    Value = false,
    Callback = function(state)
        TrailEnabled = state
        if state then
            local char = player.Character
            if char then addTrail(char, CurrentColorName) end
            Notify("尾迹", "已开启尾迹", 2)
        else
            removeTrail()
            Notify("尾迹", "已关闭尾迹", 2)
        end
    end,
})

Tabs.ActionTab:Dropdown({
    Title = "尾迹颜色",
    Desc = "选择尾迹的颜色",
    Values = {"蓝色", "绿色", "红色", "青色", "黄色", "橙色", "彩虹", "黑色", "白色", "紫色", "粉色"},
    Value = "青色",
    Callback = function(option)
        updateTrailColor(option)
    end,
})
local function SetAnimations(animData, packName)
    local char = player.Character
    if not char then
        Notify("错误", "角色未加载", 3)
        return
    end

    local Animate = char:FindFirstChild("Animate")
    local humanoid = char:FindFirstChildOfClass("Humanoid")

    if not Animate or not humanoid then
        Notify("错误", "找不到 Animate 或 Humanoid", 3)
        return
    end

    Animate.Disabled = true

    local animator = humanoid:FindFirstChildOfClass("Animator")
    if animator then
        for _, track in pairs(animator:GetPlayingAnimationTracks()) do
            track:Stop()
        end
    end

    pcall(function()
        Animate.idle.Animation1.AnimationId = animData.idle1
        Animate.idle.Animation2.AnimationId = animData.idle2
        Animate.walk.WalkAnim.AnimationId = animData.walk
        Animate.run.RunAnim.AnimationId = animData.run
        Animate.jump.JumpAnim.AnimationId = animData.jump
        Animate.climb.ClimbAnim.AnimationId = animData.climb
        Animate.fall.FallAnim.AnimationId = animData.fall
    end)

    humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    task.wait(0.1)

    Animate.Disabled = false

    Notify("动画已应用", (packName or "未知") .. " 动画已设置", 3)
end

local AnimationPacks = {
    { name = "吸血鬼", data = { idle1 = "rbxassetid://1083445855", idle2 = "rbxassetid://1083450166", walk = "rbxassetid://1083473930", run = "rbxassetid://1083462077", jump = "rbxassetid://1083455352", climb = "rbxassetid://1083439238", fall = "rbxassetid://1083443587" } },
    { name = "英雄", data = { idle1 = "rbxassetid://616111295", idle2 = "rbxassetid://616113536", walk = "rbxassetid://616122287", run = "rbxassetid://616117076", jump = "rbxassetid://616115533", climb = "rbxassetid://616104706", fall = "rbxassetid://616108001" } },
    { name = "经典僵尸", data = { idle1 = "rbxassetid://616158929", idle2 = "rbxassetid://616160636", walk = "rbxassetid://616168032", run = "rbxassetid://616163682", jump = "rbxassetid://616161997", climb = "rbxassetid://616156119", fall = "rbxassetid://616157476" } },
    { name = "法师", data = { idle1 = "rbxassetid://707742142", idle2 = "rbxassetid://707855907", walk = "rbxassetid://707897309", run = "rbxassetid://707861613", jump = "rbxassetid://707853694", climb = "rbxassetid://707826056", fall = "rbxassetid://707829716" } },
    { name = "幽灵", data = { idle1 = "rbxassetid://616006778", idle2 = "rbxassetid://616008087", walk = "rbxassetid://616010382", run = "rbxassetid://616013216", jump = "rbxassetid://616008936", climb = "rbxassetid://616003713", fall = "rbxassetid://616005863" } },
    { name = "长者", data = { idle1 = "rbxassetid://845397899", idle2 = "rbxassetid://845400520", walk = "rbxassetid://845403856", run = "rbxassetid://845386501", jump = "rbxassetid://845398858", climb = "rbxassetid://845392038", fall = "rbxassetid://845396048" } },
    { name = "悬浮", data = { idle1 = "rbxassetid://616006778", idle2 = "rbxassetid://616008087", walk = "rbxassetid://616013216", run = "rbxassetid://616010382", jump = "rbxassetid://616008936", climb = "rbxassetid://616003713", fall = "rbxassetid://616005863" } },
    { name = "宇航员", data = { idle1 = "rbxassetid://891621366", idle2 = "rbxassetid://891633237", walk = "rbxassetid://891667138", run = "rbxassetid://891636393", jump = "rbxassetid://891627522", climb = "rbxassetid://891609353", fall = "rbxassetid://891617961" } },
    { name = "忍者", data = { idle1 = "rbxassetid://656117400", idle2 = "rbxassetid://656118341", walk = "rbxassetid://656121766", run = "rbxassetid://656118852", jump = "rbxassetid://656117878", climb = "rbxassetid://656114359", fall = "rbxassetid://656115606" } },
    { name = "狼人", data = { idle1 = "rbxassetid://1083195517", idle2 = "rbxassetid://1083214717", walk = "rbxassetid://1083178339", run = "rbxassetid://1083216690", jump = "rbxassetid://1083218792", climb = "rbxassetid://1083182000", fall = "rbxassetid://1083189019" } },
    { name = "卡通", data = { idle1 = "rbxassetid://742637544", idle2 = "rbxassetid://742638445", walk = "rbxassetid://742640026", run = "rbxassetid://742638842", jump = "rbxassetid://742637942", climb = "rbxassetid://742636889", fall = "rbxassetid://742637151" } },
    { name = "海盗", data = { idle1 = "rbxassetid://750781874", idle2 = "rbxassetid://750782770", walk = "rbxassetid://750785693", run = "rbxassetid://750783738", jump = "rbxassetid://750782230", climb = "rbxassetid://750779899", fall = "rbxassetid://750780242" } },
    { name = "潜行", data = { idle1 = "rbxassetid://1132473842", idle2 = "rbxassetid://1132477671", walk = "rbxassetid://1132510133", run = "rbxassetid://1132494274", jump = "rbxassetid://1132489853", climb = "rbxassetid://1132461372", fall = "rbxassetid://1132469004" } },
    { name = "玩具", data = { idle1 = "rbxassetid://782841498", idle2 = "rbxassetid://782845736", walk = "rbxassetid://782843345", run = "rbxassetid://782842708", jump = "rbxassetid://782847020", climb = "rbxassetid://782843869", fall = "rbxassetid://782846423" } },
    { name = "骑士", data = { idle1 = "rbxassetid://657595757", idle2 = "rbxassetid://657568135", walk = "rbxassetid://657552124", run = "rbxassetid://657564596", jump = "rbxassetid://658409194", climb = "rbxassetid://658360781", fall = "rbxassetid://657600338" } },
    { name = "自信", data = { idle1 = "rbxassetid://1069977950", idle2 = "rbxassetid://1069987858", walk = "rbxassetid://1070017263", run = "rbxassetid://1070001516", jump = "rbxassetid://1069984524", climb = "rbxassetid://1069946257", fall = "rbxassetid://1069973677" } },
    { name = "流行明星", data = { idle1 = "rbxassetid://1212900985", idle2 = "rbxassetid://1212900985", walk = "rbxassetid://1212980338", run = "rbxassetid://1212980348", jump = "rbxassetid://1212954642", climb = "rbxassetid://1213044953", fall = "rbxassetid://1212900995" } },
    { name = "公主", data = { idle1 = "rbxassetid://941003647", idle2 = "rbxassetid://941013098", walk = "rbxassetid://941028902", run = "rbxassetid://941015281", jump = "rbxassetid://941008832", climb = "rbxassetid://940996062", fall = "rbxassetid://941000007" } },
    { name = "牛仔", data = { idle1 = "rbxassetid://1014390418", idle2 = "rbxassetid://1014398616", walk = "rbxassetid://1014421541", run = "rbxassetid://1014401683", jump = "rbxassetid://1014394726", climb = "rbxassetid://1014380606", fall = "rbxassetid://1014384571" } },
    { name = "巡逻", data = { idle1 = "rbxassetid://1149612882", idle2 = "rbxassetid://1150842221", walk = "rbxassetid://1151231493", run = "rbxassetid://1150967949", jump = "rbxassetid://1150944216", climb = "rbxassetid://1148811837", fall = "rbxassetid://1148863382" } },
}

for _, pack in ipairs(AnimationPacks) do
    Tabs.ActionTab:Button({
        Title = pack.name,
        Desc = "点击应用 " .. pack.name .. " 动画包",
        Icon = "play",
        Callback = function()
            local char = player.Character
            if char and char:FindFirstChild("Animate") then
                SetAnimations(pack.data, pack.name)
            else
                Notify("错误", "角色未加载完成，请稍后再试", 3)
            end
        end,
    })
end
Tabs.yiTab:Toggle({
    Title = "无法移动",
    Desc = "人物将移动不了",
    Value = false,
    Callback = function(state)
        getgenv().FrozenEnabled = state
        if state then
            WindUI:Notify({Title = "无法移动已开", Content = "", Duration = 3})
            task.spawn(function()
                while getgenv().FrozenEnabled do
                    local char = game.Players.LocalPlayer.Character
                    if char then
                        local hum = char:FindFirstChildOfClass("Humanoid")
                        if hum then
                            hum.WalkSpeed = 0
                            hum.JumpPower = 0
                        end
                    end
                    task.wait(0.1)
                end
            end)
        else
            local char = game.Players.LocalPlayer.Character
            if char then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then
                    hum.WalkSpeed = 16
                    hum.JumpPower = 50
                end
            end
            WindUI:Notify({Title = "无法移动", Content = "", Duration = 3})
        end
    end,
})
Tabs.yiTab:Button({
    Title = "击杀所有人",
    Desc = "客户端",
    Icon = "skull",
    Callback = function()
        for _, p in ipairs(game.Players:GetPlayers()) do
            if p ~= game.Players.LocalPlayer and p.Character then
                local hum = p.Character:FindFirstChildOfClass("Humanoid")
                if hum then
                    hum.Health = 0
                end
            end
        end
        WindUI:Notify({Title = "已击杀所有人", Content = "本地效果", Duration = 3})
    end,
})

Tabs.yiTab:Button({
    Title = "自杀",
    Icon = "skull",
    Callback = function()
        local char = game.Players.LocalPlayer.Character
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.Health = 0 end
        end
        WindUI:Notify({Title = "已自杀", Content = "本地效果", Duration = 3})
    end,
})
Tabs.yiTab:Toggle({
    Title = "获取所有玩家背包",
    Desc = "拿走玩家的物品",
    Value = false,
    Callback = function(state)
        getgenv().GetBackpackEnabled = state
        if state then
            task.spawn(function()
                while getgenv().GetBackpackEnabled do
                    for _, p in ipairs(game.Players:GetChildren()) do
                        local bp = p:FindFirstChild("Backpack")
                        if bp then
                            for _, tool in ipairs(bp:GetChildren()) do
                                if tool:IsA("Tool") then
                                    tool.Parent = game.Players.LocalPlayer.Backpack
                                end
                            end
                        end
                        task.wait()
                    end
                    task.wait()
                end
            end)
            WindUI:Notify({Title = "已开启", Content = "获取所有玩家背包", Duration = 3})
        else
            WindUI:Notify({Title = "已关闭", Content = "获取所有玩家背包", Duration = 3})
        end
    end,
})
Tabs.yiTab:Button({Title = "踏空行走",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/GhostPlayer352/Test4/main/Float"))()
    end
})
Tabs.yiTab:Button({Title = "查看游戏中的所有玩家包括血条",
  Callback = function()
        loadstring(game:HttpGet("https://pastebin.com/raw/G2zb992X", true))()
   end
})
Tabs.yiTab:Button({Title = "工具包",
  Callback = function()
        loadstring(game:HttpGet("https://cdn.wearedevs.net/scripts/BTools.txt"))()
   end
})
Tabs.yiTab:Button({Title = "老外传送至玩家身边",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Infinity2346/Tect-Menu/main/Teleport%20Gui.lua"))()
     end
})
Tabs.yiTab:Button({Title = "删掉道具",
  Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/r4LHK4p0/raw"))()
    end
})
Tabs.yiTab:Button({Title = "删掉所有道具",
  Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/8HB71Lbj/raw"))()
     end
})
Tabs.yiTab:Button({Title = "爬墙",
  Callback = function()
        loadstring(game:HttpGet("https://pastebin.com/raw/zXk4Rq2r"))()
     end
})
Tabs.yiTab:Button({Title = "替身",
  Callback = function()
        loadstring(game:HttpGet([[https://raw.githubusercontent.com/SkrillexMe/SkrillexLoader/main/SkrillexLoadMain]]))()
    end
})
Tabs.yiTab:Button({Title = "人物螺旋上天",
  Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/xV1T3PAi/raw"))()
    end
})
Tabs.yiTab:Button({Title = "聊天气泡",
  Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/lCEPuiQO/raw"))()
   end
})
Tabs.yiTab:Button({Title = "获取管理员",
  Callback = function()
         loadstring(game:HttpGet("https://pastebin.com/raw/sZpgTVas"))()
    end
})
Tabs.yiTab:Button({Title = "死亡笔记",
  Callback = function()
         loadstring(game:HttpGet("https://raw.githubusercontent.com/dingding123hhh/tt/main/%E6%AD%BB%E4%BA%A1%E7%AC%94%E8%AE%B0%20(1).txt"))()
    end
})
Tabs.yiTab:Button({Title = "肘人",
  Callback = function()
         loadstring(game:HttpGet("https://pastebin.com/raw/acUSx6XU"))()
    end
})
Tabs.yiTab:Button({Title = "计算机",
  Callback = function()
         loadstring(game:HttpGet("https://raw.githubusercontent.com/GhostPlayer352/Test4/refs/heads/main/Calculator"))()
    end
})
Tabs.yiTab:Button({Title = "解锁所有商城动作",
  Callback = function()
         loadstring(game:HttpGet("https://raw.githubusercontent.com/BS58dL/BS/refs/heads/main/解锁所有商城动画.txt"))()
    end
})
Tabs.yiTab:Button({Title = "越跑越快",
  Callback = function()
         loadstring(game:HttpGet("https://raw.githubusercontent.com/1379qpalzmtygvezimaliexcvbnqplasdfg/BOOSBS/main/%E7%94%A8%E6%88%B7%E5%90%8D.txt"))()
    end
})
Tabs.yiTab:Button({Title = "变成车",
  Callback = function()
         loadstring(game:HttpGet("https://pastefy.app/UqDElOpO/raw"))()
    end
})
Tabs.yiTab:Button({Title = "全饰品(仅自己看得见)",
  Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/ian49972/SCRIPTS/refs/heads/main/Catalog"))()
  end
})
Tabs.yiTab:Button({Title = "R6动作包第二个",
  Callback = function()
        loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-RobHub-55801"))()
   end
})
Tabs.yiTab:Button({Title = "后门脚本执行器",
  Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-LALOL-hub-without-hint-19587"))()
   end
})
Tabs.yiTab:Button({Title = "断腿无头R6",
  Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/The-Strongest-Battlegrounds-tsb-client-sided-headless-and-korblox-74593"))()
    end
})
Tabs.yiTab:Button({Title = "捕捉动作ID全游戏通用",
  Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/sky2mPTi/raw"))()
    end
})
local SoundService = game:GetService("SoundService")

local music = Instance.new("Sound")
music.Name = "CustomMusic"
music.Parent = SoundService
music.Looped = true
music.Volume = 0.5

local currentMusicId = ""

Tabs.MusicTab:Input({
    Title = "音乐ID",
    Placeholder = "输入",
    Callback = function(text)
        currentMusicId = text
    end
})
Tabs.MusicTab:Button({
    Title = "播放音乐",
    Callback = function()
        
        local id = tostring(currentMusicId):gsub("%D", "")  

        if id == "" then
            WindUI:Notify({
                Title = "错误",
                Content = "请输入音乐ld",
                Duration = 3
            })
            return
        end

        music:Stop()
        music.SoundId = "rbxassetid://" .. id
        
        
        local conn
        conn = music.Loaded:Connect(function()
            conn:Disconnect()
            music:Play()
            WindUI:Notify({
                Title = "音乐播放",
                Content = "开始播放 ID: " .. id,
                Duration = 2
            })
        end)

        
        task.delay(5, function()
            if conn.Connected then
                conn:Disconnect()
                WindUI:Notify({
                    Title = "播放失败",
                    Content = "不知道怎么回事",
                    Duration = 3
                })
            end
        end)
    end
})
Tabs.MusicTab:Button({
    Title = "停止音乐",
    Callback = function()
        music:Stop()
        WindUI:Notify({
            Title = "音乐",
            Content = "已停止播放",
            Duration = 2
        })
    end
})
Tabs.MusicTab:Slider({
    Title = "音量",
    Value = {
        Min = 0,
        Max = 1,
        Default = 0.5,
    },
    Callback = function(value)
        music.Volume = value
    end
})