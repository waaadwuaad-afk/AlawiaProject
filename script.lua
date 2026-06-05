local P,R,CG,UIS,SG2=game:GetService("Players"),game:GetService("RunService"),game:GetService("CoreGui"),game:GetService("UserInputService"),game:GetService("StarterGui")
local LP=P.LocalPlayer local ESP_En,UI_Vis,Conns,Fly_En,Fly_Conn,Speed_En,Jump_En,Noclip_En,Is_Min=true,true,{},false,nil,false,false,false,false
local WalkSpeed_Value,JumpPower_Value,FlySpeed_Value=50,100,60
local Themes={Color3.fromRGB(25,25,25),Color3.fromRGB(150,0,0),Color3.fromRGB(0,120,0),Color3.fromRGB(180,150,0),Color3.fromRGB(200,200,200),Color3.fromRGB(100,0,150)}
local TextThemes={Color3.fromRGB(255,255,255),Color3.fromRGB(255,255,255),Color3.fromRGB(255,255,255),Color3.fromRGB(0,0,0),Color3.fromRGB(0,0,0),Color3.fromRGB(255,255,255)}
local CurrentTheme=1 local function safeCall(f,...)local s,r=pcall(f,...)if s then return r end end

pcall(function() SG2:SetCore("SendNotification",{Title="Script Status",Text="منور\\ة",Duration=5})end)

local SG=Instance.new("ScreenGui")SG.Name=tostring(math.random(100000,999999))
if not safeCall(function()SG.Parent=CG end)then SG.Parent=LP:WaitForChild("PlayerGui") end
local Frame=Instance.new("Frame")Frame.Size,Frame.Position=UDim2.new(0,140,0,290),UDim2.new(0.5,-70,0.5,-145)
Frame.BackgroundColor3,Frame.BorderSizePixel,Frame.Visible=Themes[CurrentTheme],0,UI_Vis Frame.Parent=SG
Instance.new("UICorner",Frame).CornerRadius=UDim.new(0,8)

local Title=Instance.new("TextLabel")Title.Size,Title.Position,Title.BackgroundTransparency,Title.TextColor3,Title.TextSize,Title.Font,Title.Text=UDim2.new(0,70,0,25),UDim2.new(0,10,0,5),1,Color3.fromRGB(255,255,255),12,Enum.Font.SourceSansBold,"XعلاويA" Title.Parent=Frame
local BtnClose=Instance.new("TextButton")BtnClose.Size,BtnClose.Position,BtnClose.BackgroundTransparency,BtnClose.TextColor3,BtnClose.TextSize,BtnClose.Font,BtnClose.Text=UDim2.new(0,20,0,25),UDim2.new(0,110,0,5),1,Color3.fromRGB(255,0,0),14,Enum.Font.SourceSansBold,"X" BtnClose.Parent=Frame
local BtnMin=Instance.new("TextButton")BtnMin.Size,BtnMin.Position,BtnMin.BackgroundTransparency,BtnMin.TextColor3,BtnMin.TextSize,BtnMin.Font,BtnMin.Text=UDim2.new(0,20,0,25),UDim2.new(0,90,0,5),1,Color3.fromRGB(200,200,200),14,Enum.Font.SourceSansBold,"-" BtnMin.Parent=Frame

local dragToggle,dragStart,startPos,dragInput
Frame.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragToggle=true dragStart=i.Position startPos=Frame.Position i.Changed:Connect(function()if i.UserInputState==Enum.UserInputState.End then dragToggle=false end end)end end)
Frame.InputChanged:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch then dragInput=i end end)
UIS.InputChanged:Connect(function(i)if i==dragInput and dragToggle then local delta=i.Position-dragStart Frame.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+delta.X,startPos.Y.Scale,startPos.Y.Offset+delta.Y)end end)

local function createBtn(t,p,c)local b=Instance.new("TextButton")
b.Size,b.Position,b.BackgroundColor3,b.TextColor3,b.TextSize,b.Font,b.Text,b.BorderSizePixel=UDim2.new(0,120,0,35),p,Color3.fromRGB(40,40,40),c,14,Enum.Font.SourceSansBold,t,0
b.Parent=Frame Instance.new("UICorner",b).CornerRadius=UDim.new(0,6)return b end
local BtnESP=createBtn("ESP: ON",UDim2.new(0,10,0,40),Color3.fromRGB(0,255,0))
local BtnSpeed=createBtn("Speed: OFF",UDim2.new(0,10,0,80),Color3.fromRGB(255,0,0))
local BtnJump=createBtn("Jump: OFF",UDim2.new(0,10,0,120),Color3.fromRGB(255,0,0))
local BtnFly=createBtn("Fly: OFF",UDim2.new(0,10,0,160),Color3.fromRGB(255,0,0))
local BtnClip=createBtn("Noclip: OFF",UDim2.new(0,10,0,200),Color3.fromRGB(255,0,0))
local BtnTheme=createBtn("Theme: Cycle",UDim2.new(0,10,0,240),Color3.fromRGB(255,255,255))

BtnClose.MouseButton1Click:Connect(function()SG:Destroy()if Fly_Conn then Fly_Conn:Disconnect() end end)
BtnMin.MouseButton1Click:Connect(function()Is_Min=!Is_Min 
    if Is_Min then 
        Frame.Size=UDim2.new(0,140,0,35)
        Frame.Position=UDim2.new(0.5,-70,0,10)
    else 
        Frame.Size=UDim2.new(0,140,0,290)
        Frame.Position=UDim2.new(0.5,-70,0.5,-145)
    end 
    BtnMin.Text=Is_Min and"+"or"-"
    for _,v in pairs(Frame:GetChildren()) do if v:IsA("TextButton") and v!=BtnMin and v!=BtnClose then v.Visible=!Is_Min end end 
end)

local function applyESP(p)if p==LP then return end p.CharacterAdded:Connect(function(c)
local h=c:WaitForChild("Head",10)if not h then return end safeCall(function()if c:FindFirstChild("P_ESP")then c.P_ESP:Destroy() end end)
safeCall(function()if h:FindFirstChild("P_BB")then h.P_BB:Destroy() end end)
local hl=Instance.new("Highlight")hl.Name,hl.FillColor,hl.FillTransparency,hl.OutlineColor,hl.OutlineTransparency,hl.Adornee,hl.Enabled,hl.Parent="P_ESP",Color3.fromRGB(255,0,0),0.5,Color3.fromRGB(255,0,0),0,c,ESP_En,c
local bb=Instance.new("BillboardGui")bb.Name,bb.Size,bb.StudsOffset,bb.AlwaysOnTop,bb.Enabled,bb.Parent="P_BB",UDim2.new(0,200,0,50),Vector3.new(0,2.5,0),true,ESP_En,h
local tl=Instance.new("TextLabel")tl.Size,tl.BackgroundTransparency,tl.TextColor3,tl.TextSize,tl.Font,tl.TextStrokeTransparency,tl.Parent=UDim2.new(1,0,1,0),1,Color3.fromRGB(255,255,255),13,Enum.Font.SourceSansBold,0,bb
local conn conn=R.RenderStepped:Connect(function()safeCall(function()
if not c:IsDescendantOf(workspace)or not LP.Character or not LP.Character:FindFirstChild("HumanoidRootPart")or not c:FindFirstChild("HumanoidRootPart")then conn:Disconnect()return end
tl.Text=p.Name.." ["..math.floor((LP.Character.HumanoidRootPart.Position-c.HumanoidRootPart.Position).Magnitude).." studs]" end)end)table.insert(Conns,conn)end)
if p.Character then safeCall(function()task.spawn(p.CharacterAdded.Fire,p.CharacterAdded,p.Character) end)end end
for _,p in ipairs(P:GetPlayers()) do applyESP(p) end P.PlayerAdded:Connect(applyESP)
BtnESP.MouseButton1Click:Connect(function()ESP_En=not ESP_En BtnESP.Text,BtnESP.TextColor3=ESP_En and"ESP: ON"or"ESP: OFF",ESP_En and Color3.fromRGB(0,255,0)or Color3.fromRGB(255,0,0)
for _,p in ipairs(P:GetPlayers())do if p.Character then safeCall(function()if p.Character:FindFirstChild("P_ESP")then p.Character.P_ESP.Enabled=ESP_En end end)
safeCall(function()if p.Character:FindFirstChild("Head")and p.Character.Head:FindFirstChild("P_BB")then p.Character.Head.P_BB.Enabled=ESP_En end end)end end end)
task.spawn(function()R.Stepped:Connect(function()safeCall(function()if Noclip_En and LP.Character then for _,v in pairs(LP.Character:GetDescendants()) do if v:IsA("BasePart") then v.CanCollide=false end end end end)end)end)
task.spawn(function()R.RenderStepped:Connect(function()safeCall(function()local hum=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
if hum then hum.WalkSpeed=Speed_En and WalkSpeed_Value or 16 hum.JumpPower=Jump_En and JumpPower_Value or 50 hum.UseJumpPower=true end end)end)end)
BtnSpeed.MouseButton1Click:Connect(function()Speed_En=not Speed_En BtnSpeed.Text,BtnSpeed.TextColor3=Speed_En and"Speed: ON"or"Speed: OFF",Speed_En and Color3.fromRGB(0,255,0)or Color3.fromRGB(255,0,0)end)
BtnJump.MouseButton1Click:Connect(function()Jump_En=not Jump_En BtnJump.Text,BtnJump.TextColor3=Jump_En and"Jump: ON"or"Jump: OFF",Jump_En and Color3.fromRGB(0,255,0)or Color3.fromRGB(255,0,0)end)
BtnClip.MouseButton1Click:Connect(function()Noclip_En=not Noclip_En BtnClip.Text,BtnClip.TextColor3=Noclip_En and"Noclip: ON"or"Noclip: OFF",Noclip_En and Color3.fromRGB(0,255,0)or Color3.fromRGB(255,0,0)end)
BtnTheme.MouseButton1Click:Connect(function()CurrentTheme=CurrentTheme+1 if CurrentTheme>#Themes then CurrentTheme=1 end Frame.BackgroundColor3=Themes[CurrentTheme]BtnTheme.TextColor3=TextThemes[CurrentTheme]end)
local function toggleFly()if Fly_En then local hrp=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")if not hrp then return end
local bv=Instance.new("BodyVelocity")bv.Name,bv.MaxForce,bv.Velocity,bv.Parent="FlyBV",Vector3.new(1e5,1e5,1e5),Vector3.new(0,0,0),hrp local cam=workspace.CurrentCamera
Fly_Conn=R.RenderStepped:Connect(function()safeCall(function()if not Fly_En or not hrp.Parent then if Fly_Conn then Fly_Conn:Disconnect() end bv:Destroy()return end
local m=Vector3.new(0,0,0)if UIS:IsKeyDown(Enum.KeyCode.W)then m=m+cam.CFrame.LookVector end if UIS:IsKeyDown(Enum.KeyCode.S)then m=m-cam.CFrame.LookVector end
if UIS:IsKeyDown(Enum.KeyCode.A)then m=m-cam.CFrame.RightVector end if UIS:IsKeyDown(Enum.KeyCode.D)then m=m+cam.CFrame.RightVector end
if UIS:IsKeyDown(Enum.KeyCode.Space)then m=m+Vector3.new(0,1,0)end if UIS:IsKeyDown(Enum.KeyCode.LeftShift)then m=m-Vector3.new(0,1,0)end
bv.Velocity=m.Unit*FlySpeed_Value if m==Vector3.new(0,0,0)then bv.Velocity=Vector3.new(0,0,0)end end)end)else if Fly_Conn then Fly_Conn:Disconnect() end
safeCall(function()if LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")and LP.Character.HumanoidRootPart:FindFirstChild("FlyBV")then LP.Character.HumanoidRootPart.FlyBV:Destroy()end end)end end
BtnFly.MouseButton1Click:Connect(function()Fly_En=not Fly_En BtnFly.Text,BtnFly.TextColor3=Fly_En and"Fly: ON"or"Fly: OFF",Fly_En and Color3.fromRGB(0,255,0)or Color3.fromRGB(255,0,0)toggleFly()end)
UIS.InputBegan:Connect(function(i,g)if not g and i.KeyCode==Enum.KeyCode.K then UI_Vis=not UI_Vis Frame.Visible=UI_Vis end end)
