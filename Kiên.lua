--// √12kientomato Hub V4 - ANIME STICKER THEME - PHẦN 1/5
local CoreGui=game:GetService("CoreGui")
local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local TweenService=game:GetService("TweenService")
local UserInputService=game:GetService("UserInputService")
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local VirtualInputManager=game:GetService("VirtualInputManager")
local Lighting=game:GetService("Lighting")
local Workspace=game:GetService("Workspace")
local Player=Players.LocalPlayer
local Char=Player.Character or Player.CharacterAdded:Wait()
local Humanoid=Char:WaitForChild("Humanoid")
local HRP=Char:WaitForChild("HumanoidRootPart")
local Net=ReplicatedStorage:FindFirstChild("Modules")
if Net then Net=Net:FindFirstChild("Net")end
local RegisterAttack=Net and Net:FindFirstChild("RE/RegisterAttack")
local RegisterHit=Net and Net:FindFirstChild("RE/RegisterHit")
local Remotes=ReplicatedStorage:FindFirstChild("Remotes")
local CommF=Remotes and Remotes:FindFirstChild("CommF")
local Raids=Remotes and Remotes:FindFirstChild("Raids")
local Stats=Remotes and Remotes:FindFirstChild("Stats")
local Ship=Remotes and Remotes:FindFirstChild("Ship")
local Chest=Remotes and Remotes:FindFirstChild("Chest")
local DragonHunter=Net and Net:FindFirstChild("RF/DragonHunter")
local SharkmanMaster=Net and Net:FindFirstChild("RF/SharkmanMaster")
local DracoTrial=Remotes and Remotes:FindFirstChild("DracoTrial")
local DungeonNPC=Net and Net:FindFirstChild("RF/DungeonNPCNetworkFunction")
local FruitCustomizer=Net and Net:FindFirstChild("RF/FruitCustomizerRF")
local Leviathan=Remotes and Remotes:FindFirstChild("Leviathan")
_G.FastAttack=false
_G.AutoFarm=false
_G.AutoBoss=false
_G.AutoRaid=false
_G.AutoSeaEvents=false
_G.AutoChest=false
_G.AutoCDK=false
_G.AutoYama=false
_G.AutoTushita=false
_G.AutoSoulGuitar=false
_G.AutoGodhuman=false
_G.AutoDragonTalon=false
_G.AutoElectricClaw=false
_G.AutoSharkmanKarate=false
_G.AutoDeathStep=false
_G.AutoSuperhuman=false
_G.AutoRaceV4=false
_G.AutoHallowScythe=false
_G.AutoFruitSniper=false
_G.AutoSaber=false
_G.AutoRengoku=false
_G.AutoTrueTripleKatana=false
_G.AutoBuddySword=false
_G.AutoSpikeyTrident=false
_G.AutoDragonTrident=false
_G.AutoTwinHooks=false
_G.AutoBisento=false
_G.AutoPoleV2=false
_G.AutoHaki=false
_G.AutoObservationHaki=false
_G.AutoMeleeStat=false
_G.AutoDefenseStat=false
_G.AutoSwordStat=false
_G.AutoBloxFruitStat=false
_G.WhiteScreen=false
_G.BypassTeleport=false
_G.AntiLagMob=true
_G.TweenSpeed=250
--// √12kientomato Hub V4 - ANIME STICKER THEME - PHẦN 2/5
local BodyVelocity=nil
local FruitArmed=false
local LastTool=nil
local function fireRemote(remote,...)if remote then pcall(function()remote:FireServer(...)end)end end
local function teleport(cf)if not HRP then return end local dist=(HRP.Position-cf.Position).Magnitude
if _G.BypassTeleport then local t=TweenService:Create(HRP,TweenInfo.new(math.clamp(dist/_G.TweenSpeed,0.05,3),Enum.EasingStyle.Linear),{CFrame=cf})t:Play()t.Completed:Wait()
else if dist>300 then HRP.CFrame=cf else local t=TweenService:Create(HRP,TweenInfo.new(math.clamp(dist/_G.TweenSpeed,0.05,2),Enum.EasingStyle.Linear),{CFrame=cf})t:Play()t.Completed:Wait()end end end
local function GetTargets()local char=Player.Character if not char then return{}end local hrp=char:FindFirstChild("HumanoidRootPart")if not hrp then return{}end local list={}local function Scan(f)if not f then return end for _,v in pairs(f:GetChildren())do if v~=char and v:FindFirstChild("HumanoidRootPart")and v:FindFirstChild("Humanoid")and v.Humanoid.Health>0 then if(hrp.Position-v.HumanoidRootPart.Position).Magnitude<=100 then table.insert(list,v)end end end end Scan(Workspace:FindFirstChild("Enemies"))Scan(Workspace:FindFirstChild("Characters"))return list end
local function AttackMeleeSword(targets)if not RegisterAttack or not RegisterHit or #targets==0 then return end for _=1,10 do pcall(function()RegisterAttack:FireServer(0)end)end local args={[1]=targets[1].HumanoidRootPart,[2]={}}for i,v in ipairs(targets)do args[2][i]={v,v.HumanoidRootPart}end for _=1,10 do pcall(function()RegisterHit:FireServer(unpack(args))end)end end
local function AttackFruit(targets)local char=Player.Character if not char then return end local tool=char:FindFirstChildOfClass("Tool")if not tool or tool.ToolTip~="Blox Fruit"then return end local remote=tool:FindFirstChild("LeftClickRemote")if not remote or not targets[1]then return end if not FruitArmed then VirtualInputManager:SendMouseButtonEvent(0,0,0,true,game,1)task.wait()VirtualInputManager:SendMouseButtonEvent(0,0,0,false,game,1)FruitArmed=true return end local hrp=char:FindFirstChild("HumanoidRootPart")if not hrp then return end local dir=(targets[1].HumanoidRootPart.Position-hrp.Position).Unit for _=1,10 do pcall(function()remote:FireServer(dir,1)end)end end
task.spawn(function()RunService.Heartbeat:Connect(function()if not _G.FastAttack then return end local char=Player.Character if not char then return end local tool=char:FindFirstChildOfClass("Tool")if tool~=LastTool then FruitArmed=false LastTool=tool end local targets=GetTargets()if #targets==0 then return end if tool and(tool.ToolTip=="Melee"or tool.ToolTip=="Sword")then AttackMeleeSword(targets)elseif tool and tool.ToolTip=="Blox Fruit"then AttackFruit(targets)end end)end)
task.spawn(function()while task.wait(0.2)do if _G.AutoFarm then if not Player.Character then continue end HRP=Player.Character:FindFirstChild("HumanoidRootPart")if not HRP then continue end if not BodyVelocity or not BodyVelocity.Parent then BodyVelocity=Instance.new("BodyVelocity")BodyVelocity.MaxForce=Vector3.new(1e6,1e6,1e6)BodyVelocity.Velocity=Vector3.zero BodyVelocity.P=10000 BodyVelocity.Parent=HRP end local closest,minDist=nil,math.huge local enemies=Workspace:FindFirstChild("Enemies")if enemies then for _,e in ipairs(enemies:GetChildren())do local hrp=e:FindFirstChild("HumanoidRootPart")local hum=e:FindFirstChild("Humanoid")if hrp and hum and hum.Health>0 then local d=(HRP.Position-hrp.Position).Magnitude if d<minDist then minDist=d closest=e end end end if closest then teleport(closest.HumanoidRootPart.CFrame*CFrame.new(0,12,0))BodyVelocity.Velocity=Vector3.zero if _G.AntiLagMob then for _,e in ipairs(enemies:GetChildren())do local hrp=e:FindFirstChild("HumanoidRootPart")local hum=e:FindFirstChild("Humanoid")if hrp and hum and hum.Health>0 then local d=(HRP.Position-hrp.Position).Magnitude if d>3 and d<300 then hrp.CFrame=HRP.CFrame*CFrame.new(math.random(-5,5),-12,math.random(-5,5))hrp.Velocity=Vector3.zero hrp.RotVelocity=Vector3.zero hrp.CanCollide=false hum.PlatformStand=true end end end end end end else if BodyVelocity then BodyVelocity:Destroy()BodyVelocity=nil end end end end)
task.spawn(function()while task.wait(1)do if _G.AutoBoss then if not Player.Character then continue end HRP=Player.Character:FindFirstChild("HumanoidRootPart")if not HRP then continue end local bosses={"Rip Indra","Dough King","Soul Reaper","DarkBeard","Order","Beautiful Pirate","Cake Prince","Leviathan"}for _,name in ipairs(bosses)do for _,obj in ipairs(Workspace:GetDescendants())do if obj.Name:find(name)and obj:FindFirstChild("HumanoidRootPart")and obj:FindFirstChild("Humanoid")and obj.Humanoid.Health>0 then teleport(obj.HumanoidRootPart.CFrame*CFrame.new(0,12,0))break end end end end end end)
task.spawn(function()while task.wait(2)do if _G.AutoRaid then fireRemote(Raids,"Start")fireRemote(DungeonNPC,"Enter")end end end)
task.spawn(function()while task.wait(1)do if _G.AutoSeaEvents then if not Player.Character then continue end HRP=Player.Character:FindFirstChild("HumanoidRootPart")if not HRP then continue end local beasts=Workspace:FindFirstChild("SeaBeasts")or Workspace:FindFirstChild("SeaMonsters")if beasts then for _,b in ipairs(beasts:GetChildren())do local hrp=b:FindFirstChild("HumanoidRootPart")if hrp then teleport(hrp.CFrame*CFrame.new(0,15,0))break end end end end end end)
task.spawn(function()while task.wait(0.5)do if _G.AutoChest then if not Player.Character then continue end HRP=Player.Character:FindFirstChild("HumanoidRootPart")if not HRP then continue end for _,obj in ipairs(Workspace:GetDescendants())do if obj:IsA("BasePart")and(obj.Name=="Chest"or obj.Name:find("Chest"))then if(HRP.Position-obj.Position).Magnitude<200 then HRP.CFrame=obj.CFrame*CFrame.new(0,3,0)task.wait(0.1)pcall(function()firetouchinterest(HRP,obj,0)firetouchinterest(HRP,obj,1)end)break end end end end end end)
task.spawn(function()while task.wait(1)do if _G.AutoCDK then fireRemote(CommF,"CDK","Start")end if _G.AutoYama then fireRemote(CommF,"Yama","Start")end if _G.AutoTushita then fireRemote(CommF,"Tushita","Start")end if _G.AutoSoulGuitar then fireRemote(CommF,"SoulGuitar","Start")end if _G.AutoGodhuman then fireRemote(CommF,"Godhuman","Start")end if _G.AutoDragonTalon then fireRemote(DragonHunter,"Start")end if _G.AutoElectricClaw then fireRemote(CommF,"ElectricClaw","Start")end if _G.AutoSharkmanKarate then fireRemote(SharkmanMaster,"Start")end if _G.AutoDeathStep then fireRemote(CommF,"DeathStep","Start")end if _G.AutoSuperhuman then fireRemote(CommF,"Superhuman","Start")end if _G.AutoRaceV4 then fireRemote(DracoTrial,"Start")end if _G.AutoHallowScythe then fireRemote(CommF,"HallowScythe","Start")end if _G.AutoFruitSniper then fireRemote(FruitCustomizer,"Start")end if _G.AutoSaber then fireRemote(CommF,"Saber","Start")end if _G.AutoRengoku then fireRemote(CommF,"Rengoku","Start")end if _G.AutoHaki then fireRemote(CommF,"Haki","Start")end if _G.AutoObservationHaki then fireRemote(CommF,"ObservationHaki","Start")end end end)
task.spawn(function()while task.wait(0.5)do local pts=Player:FindFirstChild("Data")and Player.Data:FindFirstChild("StatPoints")local sp=pts and pts.Value or 0 if sp>0 then if _G.AutoMeleeStat then fireRemote(Stats,"Melee")elseif _G.AutoDefenseStat then fireRemote(Stats,"Defense")elseif _G.AutoSwordStat then fireRemote(Stats,"Sword")elseif _G.AutoBloxFruitStat then fireRemote(Stats,"DevilFruit")end end end end)
local ws=nil
task.spawn(function()while task.wait(0.5)do if _G.WhiteScreen then if not ws then ws=Instance.new("ScreenGui")ws.Name="WS"ws.Parent=CoreGui ws.DisplayOrder=999 ws.ResetOnSpawn=false local f=Instance.new("Frame")f.Size=UDim2.new(1,0,1,0)f.BackgroundColor3=Color3.fromRGB(255,255,255)f.BorderSizePixel=0 f.Parent=ws end Lighting.GlobalShadows=false else if ws then ws:Destroy()ws=nil end Lighting.GlobalShadows=true end end end)
--// √12kientomato Hub V4 - ANIME STICKER THEME - PHẦN 3/5
local ScreenGui=Instance.new("ScreenGui")
ScreenGui.Name="√12kientomatoV4"
ScreenGui.Parent=CoreGui
ScreenGui.ResetOnSpawn=false
ScreenGui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling

--// ANIME GIRL TOGGLE BUTTON (FLOATING)
local ToggleBtn=Instance.new("ImageButton")
ToggleBtn.Size=UDim2.new(0,60,0,60)
ToggleBtn.Position=UDim2.new(0.02,0,0.45,0)
ToggleBtn.BackgroundColor3=Color3.fromRGB(255,220,230)
ToggleBtn.BorderSizePixel=0
ToggleBtn.Image="rbxassetid://14238531238"
ToggleBtn.ImageColor3=Color3.fromRGB(255,255,255)
ToggleBtn.ScaleType=Enum.ScaleType.Fit
ToggleBtn.BackgroundTransparency=0
ToggleBtn.Parent=ScreenGui
local tc=Instance.new("UICorner")tc.CornerRadius=UDim.new(1,0)tc.Parent=ToggleBtn
local tst=Instance.new("UIStroke")tst.Color=Color3.fromRGB(255,0,0)tst.Thickness=3 tst.Parent=ToggleBtn

--// MAIN FRAME
local MainFrame=Instance.new("Frame")
MainFrame.Size=UDim2.new(0,450,0,370)
MainFrame.Position=UDim2.new(0.5,-225,0.5,-185)
MainFrame.BackgroundColor3=Color3.fromRGB(15,15,15)
MainFrame.BorderSizePixel=0
MainFrame.Visible=true
MainFrame.Parent=ScreenGui
local mc=Instance.new("UICorner")mc.CornerRadius=UDim.new(0,14)mc.Parent=MainFrame
local mst=Instance.new("UIStroke")mst.Color=Color3.fromRGB(255,10,10)mst.Thickness=2.5 mst.Parent=MainFrame

--// TOP BAR
local TopBar=Instance.new("Frame")
TopBar.Size=UDim2.new(1,0,0,48)
TopBar.BackgroundColor3=Color3.fromRGB(20,20,20)
TopBar.BorderSizePixel=0
TopBar.Parent=MainFrame
local tbc=Instance.new("UICorner")tbc.CornerRadius=UDim.new(0,14)tbc.Parent=TopBar

local HubIcon=Instance.new("ImageLabel")
HubIcon.Size=UDim2.new(0,34,0,34)
HubIcon.Position=UDim2.new(0,12,0,7)
HubIcon.BackgroundTransparency=1
HubIcon.Image="rbxassetid://14238531238"
HubIcon.ImageColor3=Color3.fromRGB(255,200,210)
HubIcon.ScaleType=Enum.ScaleType.Fit
HubIcon.Parent=TopBar

local HubTitle=Instance.new("TextLabel")
HubTitle.Size=UDim2.new(1,-100,1,0)
HubTitle.Position=UDim2.new(0,55,0,0)
HubTitle.Text="√12kientomato V4"
HubTitle.TextColor3=Color3.fromRGB(255,180,200)
HubTitle.Font=Enum.Font.GothamBlack
HubTitle.TextSize=15
HubTitle.BackgroundTransparency=1
HubTitle.TextXAlignment=Enum.TextXAlignment.Left
HubTitle.Parent=TopBar

local SubTitle=Instance.new("TextLabel")
SubTitle.Size=UDim2.new(1,-100,1,0)
SubTitle.Position=UDim2.new(0,55,0,20)
SubTitle.Text="Anime Sticker Edition 💖"
SubTitle.TextColor3=Color3.fromRGB(255,120,150)
SubTitle.Font=Enum.Font.Gotham
SubTitle.TextSize=9
SubTitle.BackgroundTransparency=1
SubTitle.TextXAlignment=Enum.TextXAlignment.Left
SubTitle.Parent=TopBar

local CloseBtn=Instance.new("TextButton")
CloseBtn.Size=UDim2.new(0,28,0,28)
CloseBtn.Position=UDim2.new(1,-38,0,10)
CloseBtn.BackgroundColor3=Color3.fromRGB(255,50,50)
CloseBtn.Text="×"
CloseBtn.TextColor3=Color3.fromRGB(255,255,255)
CloseBtn.Font=Enum.Font.GothamBold
CloseBtn.TextSize=18
CloseBtn.BorderSizePixel=0
CloseBtn.AutoButtonColor=false
CloseBtn.Parent=TopBar
local cbc=Instance.new("UICorner")cbc.CornerRadius=UDim.new(0,6)cbc.Parent=CloseBtn
CloseBtn.MouseButton1Click:Connect(function()MainFrame.Visible=false end)
ToggleBtn.MouseButton1Click:Connect(function()MainFrame.Visible=not MainFrame.Visible end)

--// DRAG SYSTEM
local dragMain=false
local mainStart=nil
local mainPos=nil
TopBar.InputBegan:Connect(function(input)if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then dragMain=true mainStart=input.Position mainPos=MainFrame.Position end end)
UserInputService.InputEnded:Connect(function()dragMain=false end)
UserInputService.InputChanged:Connect(function(input)if dragMain and(input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseMovement)then local delta=input.Position-mainStart MainFrame.Position=UDim2.new(mainPos.X.Scale,math.clamp(mainPos.X.Offset+delta.X,-200,1200),mainPos.Y.Scale,math.clamp(mainPos.Y.Offset+delta.Y,-100,1500))end end)

--// SIDEBAR
local Sidebar=Instance.new("Frame")
Sidebar.Size=UDim2.new(0,115,1,-48)
Sidebar.Position=UDim2.new(0,0,0,48)
Sidebar.BackgroundColor3=Color3.fromRGB(18,18,18)
Sidebar.BorderSizePixel=0
Sidebar.Parent=MainFrame

--// CONTENT AREA
local Content=Instance.new("ScrollingFrame")
Content.Size=UDim2.new(1,-115,1,-48)
Content.Position=UDim2.new(0,115,0,48)
Content.BackgroundColor3=Color3.fromRGB(15,15,15)
Content.BorderSizePixel=0
Content.ScrollBarThickness=3
Content.ScrollBarImageColor3=Color3.fromRGB(255,50,80)
Content.CanvasSize=UDim2.new(0,0,0,600)
Content.Parent=MainFrame

--// ANIME STICKER INSIDE MAIN PANEL
local AnimeSticker=Instance.new("ImageLabel")
AnimeSticker.Size=UDim2.new(0,140,0,140)
AnimeSticker.Position=UDim2.new(1,-150,0,20)
AnimeSticker.BackgroundTransparency=1
AnimeSticker.Image="rbxassetid://14238531238"
AnimeSticker.ImageColor3=Color3.fromRGB(255,230,240)
AnimeSticker.ScaleType=Enum.ScaleType.Fit
AnimeSticker.ZIndex=10
AnimeSticker.Parent=Content
--// √12kientomato Hub V4 - ANIME STICKER THEME - PHẦN 4/5
local Tabs={"Main","Items","Fighting","Stats","Settings"}
local TabBtns={}
local ContentFrames={}
local function CreateTab(name,idx)local btn=Instance.new("TextButton")btn.Size=UDim2.new(1,-16,0,34)btn.Position=UDim2.new(0,8,0,10+(idx*40))btn.BackgroundColor3=Color3.fromRGB(30,30,30)btn.Text=name btn.TextColor3=Color3.fromRGB(200,200,200)btn.Font=Enum.Font.GothamBold btn.TextSize=12 btn.BorderSizePixel=0 btn.AutoButtonColor=false btn.Parent=Sidebar local c=Instance.new("UICorner")c.CornerRadius=UDim.new(0,8)c.Parent=btn local s=Instance.new("UIStroke")s.Color=Color3.fromRGB(255,50,80)s.Thickness=1 s.Transparency=0.5 s.Parent=btn local frame=Instance.new("Frame")frame.Size=UDim2.new(1,-16,0,0)frame.Position=UDim2.new(0,8,0,8)frame.BackgroundTransparency=1 frame.Visible=false frame.Parent=Content btn.MouseButton1Click:Connect(function()for _,b in pairs(TabBtns)do b.BackgroundColor3=Color3.fromRGB(30,30,30)b.TextColor3=Color3.fromRGB(200,200,200)end btn.BackgroundColor3=Color3.fromRGB(255,60,80)btn.TextColor3=Color3.fromRGB(255,255,255)for _,f in pairs(ContentFrames)do f.Visible=false end frame.Visible=true end)table.insert(TabBtns,btn)table.insert(ContentFrames,frame)if idx==0 then btn.BackgroundColor3=Color3.fromRGB(255,60,80)btn.TextColor3=Color3.fromRGB(255,255,255)frame.Visible=true end return frame end
for i,name in ipairs(Tabs)do CreateTab(name,i-1)end
local function CreateToggle(parent,text,y,key)local frame=Instance.new("Frame")frame.Size=UDim2.new(1,0,0,32)frame.Position=UDim2.new(0,0,0,y)frame.BackgroundTransparency=1 frame.Parent=parent local label=Instance.new("TextLabel")label.Size=UDim2.new(0.5,0,1,0)label.Text=text label.TextColor3=Color3.fromRGB(220,220,220)label.Font=Enum.Font.GothamSemibold label.TextSize=11 label.BackgroundTransparency=1 label.TextXAlignment=Enum.TextXAlignment.Left label.Parent=frame local bg=Instance.new("ImageButton")bg.Size=UDim2.new(0,42,0,22)bg.Position=UDim2.new(1,-46,0.5,-11)bg.BackgroundColor3=Color3.fromRGB(255,200,210)bg.BorderSizePixel=0 bg.Image="rbxassetid://14238531238"bg.ImageColor3=Color3.fromRGB(150,150,150)bg.BackgroundTransparency=0.6 bg.ScaleType=Enum.ScaleType.Fit bg.Parent=frame local bc=Instance.new("UICorner")bc.CornerRadius=UDim.new(1,0)bc.Parent=bg local bst=Instance.new("UIStroke")bst.Color=Color3.fromRGB(255,60,80)bst.Thickness=1.5 bst.Parent=bg local state=false local function update()if state then bg.BackgroundColor3=Color3.fromRGB(255,100,130)bg.ImageColor3=Color3.fromRGB(255,255,255)bg.BackgroundTransparency=0.2 bst.Color=Color3.fromRGB(255,255,255)else bg.BackgroundColor3=Color3.fromRGB(255,200,210)bg.ImageColor3=Color3.fromRGB(150,150,150)bg.BackgroundTransparency=0.6 bst.Color=Color3.fromRGB(255,60,80)end if key then _G[key]=state end end bg.MouseButton1Click:Connect(function()state=not state update()end)label.InputBegan:Connect(function(input)if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then state=not state update()end end)end
local function CreateButton(parent,text,y,cb)local btn=Instance.new("TextButton")btn.Size=UDim2.new(1,0,0,32)btn.Position=UDim2.new(0,0,0,y)btn.BackgroundColor3=Color3.fromRGB(30,30,30)btn.Text=text btn.TextColor3=Color3.fromRGB(255,180,200)btn.Font=Enum.Font.GothamBold btn.TextSize=11 btn.BorderSizePixel=0 btn.AutoButtonColor=false btn.Parent=parent local c=Instance.new("UICorner")c.CornerRadius=UDim.new(0,6)c.Parent=btn local s=Instance.new("UIStroke")s.Color=Color3.fromRGB(255,60,80)s.Thickness=1 s.Parent=btn btn.MouseButton1Click:Connect(function()if cb then cb()end end)end
local function CreateLabel(parent,text,y)local lbl=Instance.new("TextLabel")lbl.Size=UDim2.new(1,0,0,20)lbl.Position=UDim2.new(0,0,0,y)lbl.Text=text lbl.TextColor3=Color3.fromRGB(255,100,140)lbl.Font=Enum.Font.GothamBlack lbl.TextSize=12 lbl.BackgroundTransparency=1 lbl.TextXAlignment=Enum.TextXAlignment.Left lbl.Parent=parent end
--// √12kientomato Hub V4 - ANIME STICKER THEME - PHẦN 5/5
local mf=ContentFrames[1]
CreateLabel(mf,"⚔️ Combat",5)
CreateToggle(mf,"Fast Attack (100 Studs)",28,"FastAttack")
CreateToggle(mf,"Auto Farm (Bay Trên Đầu)",64,"AutoFarm")
CreateToggle(mf,"Auto Boss",100,"AutoBoss")
CreateToggle(mf,"Auto Raid",136,"AutoRaid")
CreateToggle(mf,"Auto Sea Events",172,"AutoSeaEvents")
CreateToggle(mf,"Auto Chest",208,"AutoChest")
CreateLabel(mf,"🔧 Options",250)
CreateToggle(mf,"Anti-Lag Mob Farm",273,"AntiLagMob")
CreateToggle(mf,"White Screen",309,"WhiteScreen")
CreateToggle(mf,"Bypass Teleport",345,"BypassTeleport")

local itf=ContentFrames[2]
CreateLabel(itf,"🗡️ Mythical Swords",5)
CreateToggle(itf,"Auto CDK",28,"AutoCDK")
CreateToggle(itf,"Auto Yama",64,"AutoYama")
CreateToggle(itf,"Auto Tushita",100,"AutoTushita")
CreateToggle(itf,"Auto Soul Guitar",136,"AutoSoulGuitar")
CreateToggle(itf,"Auto Hallow Scythe",172,"AutoHallowScythe")
CreateLabel(itf,"⚔️ Legendary Swords",214)
CreateToggle(itf,"Auto Saber",237,"AutoSaber")
CreateToggle(itf,"Auto Rengoku",273,"AutoRengoku")
CreateToggle(itf,"Auto True Triple Katana",309,"AutoTrueTripleKatana")

local ff=ContentFrames[3]
CreateLabel(ff,"👊 Fighting Styles",5)
CreateToggle(ff,"Auto Godhuman",28,"AutoGodhuman")
CreateToggle(ff,"Auto Dragon Talon",64,"AutoDragonTalon")
CreateToggle(ff,"Auto Electric Claw",100,"AutoElectricClaw")
CreateToggle(ff,"Auto Sharkman Karate",136,"AutoSharkmanKarate")
CreateLabel(ff,"🐉 Race & Haki",178)
CreateToggle(ff,"Auto Race V4",201,"AutoRaceV4")
CreateToggle(ff,"Auto Haki",237,"AutoHaki")
CreateToggle(ff,"Auto Observation Haki",273,"AutoObservationHaki")

local sf=ContentFrames[4]
CreateLabel(sf,"📊 Auto Stats",5)
CreateToggle(sf,"Auto Melee",28,"AutoMeleeStat")
CreateToggle(sf,"Auto Defense",64,"AutoDefenseStat")
CreateToggle(sf,"Auto Sword",100,"AutoSwordStat")
CreateToggle(sf,"Auto Blox Fruit",136,"AutoBloxFruitStat")

local setf=ContentFrames[5]
CreateLabel(setf,"⚙️ Settings",5)
CreateToggle(setf,"White Screen",28,"WhiteScreen")
CreateToggle(setf,"Bypass Teleport",64,"BypassTeleport")
CreateLabel(setf,"🛑 Destroy",110)
CreateButton(setf,"🗑️ Destroy GUI",133,function()ScreenGui:Destroy()end)

Player.CharacterAdded:Connect(function(newChar)Char=newChar Humanoid=newChar:WaitForChild("Humanoid")HRP=newChar:WaitForChild("HumanoidRootPart")if BodyVelocity then BodyVelocity:Destroy()BodyVelocity=nil end end)
task.spawn(function()while task.wait(30)do pcall(function()local _=ScreenGui.Name end)end end)
print("💖 √12kientomato V4 - Anime Sticker Loaded!")
print("🎀 Nút Anime Girl góc trái - Bấm để mở Menu!")
