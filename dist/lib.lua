--[[ DuskLib UI | github.com/afont1337 | BSD-3-Clause License ]]
local a=(...)or(getgenv and getgenv())or _G local b=game:GetService(
'TweenService')local c=game:GetService('UserInputService')local d=game:
GetService('Players')local e=game:GetService('RunService')local f=game:
GetService('CoreGui')local g=d.LocalPlayer or d.PlayerAdded:Wait()local h=g:
WaitForChild('PlayerGui',10)local i=workspace.CurrentCamera local j=Font.new(
'rbxassetid://16658237174')local k=Font.new('rbxassetid://12187365104')if a.
DuskShine_Core then a.DuskShine_Core:Destroy()end local l={Flags={},
ConfigUpdaters={},Connections={},ThemeObjects={},AnonItems={Avatars={},Names={},
UIDs={}},Utils={},OnThemeChange=Instance.new('BindableEvent')}function l:Destroy
()for m,n in ipairs(self.Connections)do if typeof(n)=='RBXScriptConnection'then
n:Disconnect()end end table.clear(self.Connections)local m=h:FindFirstChild(
'DuskShine_Mega')if m then m:Destroy()end local n=h:FindFirstChild(
'DuskShine_Eco')if n then n:Destroy()end end l.Unload=l.Destroy function l:
Connect(m,n)local o=m:Connect(n)table.insert(self.Connections,o)return o end
local m=Color3.fromRGB function l.Utils.GetConfigValue(n,o)if a.DuskConfigCache
and a.DuskConfigCache[n]~=nil then local p=a.DuskConfigCache[n]if type(p)==
'table'and p.__type=='Color3'then return Color3.new(p.R,p.G,p.B)elseif type(p)==
'table'and p.__type=='KeyCode'then return Enum.KeyCode[p.Name]end return p end
return o end function l.Utils.TBT(n,o,p,q,r)q=q or Enum.EasingStyle.Sine r=r or
Enum.EasingDirection.Out local s=b:Create(n,TweenInfo.new(o,q,r),p)s:Play()s.
Completed:Connect(function()s:Destroy()end)return s end function l.Utils.
CreateRipple(n)n.ClipsDescendants=true local o=Instance.new('Frame')o.Name=
'Ripple'o.BackgroundColor3=Color3.fromRGB(255,255,255)o.BackgroundTransparency=
0.8 o.ZIndex=10 local p=d.LocalPlayer:GetMouse()local q=n.AbsolutePosition o.
Position=UDim2.new(0,p.X-q.X,0,p.Y-q.Y)o.Size=UDim2.new(0,0,0,0)o.AnchorPoint=
Vector2.new(0.5,0.5)l.Utils.Make('UIStroke',{Color=Color3.fromRGB(255,255,255),
Transparency=0.8,Thickness=1,Parent=o})l.Utils.Make('UICorner',{CornerRadius=
UDim.new(1,0),Parent=o})o.Parent=n local r=math.max(n.AbsoluteSize.X,n.
AbsoluteSize.Y)*2.5 local s=b:Create(o,TweenInfo.new(0.6,Enum.EasingStyle.Quart,
Enum.EasingDirection.Out),{Size=UDim2.new(0,r,0,r),BackgroundTransparency=1})s:
Play()s.Completed:Connect(function()o:Destroy()end)end local n={Red=m(255,95,87)
,Yellow=m(255,189,46),Green=m(39,201,63)}local function o(p)return setmetatable(
p,{__index=n})end l.Themes={Dark=o({Background=m(15,15,20),Sidebar=m(20,20,25),
Section=m(28,28,33),Text=m(255,255,255),SubText=m(120,120,130),Accent=m(255,255,
255),Stroke=m(45,45,50),ToggleOff=m(55,55,60),ToggleOn=m(255,255,255),Knob=m(20,
20,25)}),Light=o({Background=m(245,245,250),Sidebar=m(255,255,255),Section=m(235
,235,240),Text=m(20,20,25),SubText=m(100,100,110),Accent=m(0,122,255),Stroke=m(
220,220,230),ToggleOff=m(200,200,210),ToggleOn=m(0,122,255),Knob=m(255,255,255)}
),Amethelyst=o({Background=m(20,10,15),Sidebar=m(25,15,22),Section=m(33,20,30),
Text=m(230,215,235),SubText=m(130,110,140),Accent=m(210,180,230),Stroke=m(50,35,
55),ToggleOff=m(60,45,65),ToggleOn=m(210,180,230),Knob=m(25,15,22)}),Galaxy=o({
Background=m(12,10,20),Sidebar=m(18,15,30),Section=m(25,20,42),Text=m(240,240,
255),SubText=m(150,140,190),Accent=m(110,60,255),Stroke=m(50,40,80),ToggleOff=m(
40,30,70),ToggleOn=m(110,60,255),Knob=m(20,15,35)}),Emerald=o({Background=m(15,
22,18),Sidebar=m(20,28,22),Section=m(26,36,28),Text=m(240,255,240),SubText=m(130
,160,140),Accent=m(46,204,113),Stroke=m(45,60,50),ToggleOff=m(40,55,45),ToggleOn
=m(46,204,113),Knob=m(20,28,22)}),BlueDeepWave=o({Background=m(10,15,25),Sidebar
=m(15,22,35),Section=m(22,30,48),Text=m(235,245,255),SubText=m(120,140,180),
Accent=m(0,170,255),Stroke=m(40,50,75),ToggleOff=m(35,45,65),ToggleOn=m(0,170,
255),Knob=m(15,22,35)}),Solar=o({Background=m(22,18,10),Sidebar=m(30,24,12),
Section=m(42,33,16),Text=m(255,248,230),SubText=m(180,155,105),Accent=m(255,140,
25),Stroke=m(75,58,25),ToggleOff=m(60,48,22),ToggleOn=m(255,140,25),Knob=m(25,20
,10)}),RoyalCrimson=o({Background=m(22,10,12),Sidebar=m(30,14,16),Section=m(42,
18,22),Text=m(255,240,235),SubText=m(175,130,135),Accent=m(255,200,65),Stroke=m(
75,30,35),ToggleOff=m(60,25,30),ToggleOn=m(255,200,65),Knob=m(28,12,14)}),
AmberMocha=o({Background=m(18,14,12),Sidebar=m(26,20,16),Section=m(36,28,22),
Text=m(250,242,230),SubText=m(155,135,115),Accent=m(245,195,70),Stroke=m(65,50,
38),ToggleOff=m(52,40,32),ToggleOn=m(245,195,70),Knob=m(24,18,14)})}l.
CurrentThemeName=a.DuskTheme or'Dark'l.CurrentTheme=l.Themes[l.CurrentThemeName]
local p={Dark=m(255,255,255),Light=m(0,122,255),Amethelyst=m(210,180,230),Galaxy
=m(110,60,255),Emerald=m(46,204,113),BlueDeepWave=m(0,170,255),Solar=m(255,140,
25),RoyalCrimson=m(255,200,65),AmberMocha=m(245,195,70)}function l.Utils.
ApplyGradient(q,r)local s=q:FindFirstChild('DuskShine_Gradient')local t=false if
not s then s=Instance.new('UIGradient')s.Name='DuskShine_Gradient's.Rotation=45
s.Offset=Vector2.new(-0.8,0)t=true end local u=typeof(r)=='Color3'and r or
Color3.fromRGB(255,255,255)local v,w,x=u:ToHSV()local y,z=pcall(function()return
Color3.fromHSV(v,math.clamp(w-0.3,0,1),math.clamp(x+0.4,0,1))end)local A=(y and
typeof(z)=='Color3')and z or u local B=Color3.new(u.R,u.G,u.B)local C=Color3.
new(A.R,A.G,A.B)s.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,B),
ColorSequenceKeypoint.new(0.5,C),ColorSequenceKeypoint.new(1,B)})if t then s.
Parent=q b:Create(s,TweenInfo.new(3,Enum.EasingStyle.Sine,Enum.EasingDirection.
InOut,-1,true),{Offset=Vector2.new(0.8,0)}):Play()end end function l.Utils.Make(
q,r,s)local t=Instance.new(q)for u,v in pairs(r)do t[u]=v end if s then if not l
.ThemeObjects[t]then l.ThemeObjects[t]={}end for u,v in pairs(s)do l.
ThemeObjects[t][u]=v t[u]=l.CurrentTheme[v]if v=='Accent'and not t:IsA(
'ImageLabel')then l.Utils.ApplyGradient(t,l.CurrentTheme.Accent)end t.Destroying
:Connect(function()l.ThemeObjects[t]=nil end)end end return t end function l:
SetTheme(q)if not self.Themes[q]then return end self.CurrentThemeName=q self.
CurrentTheme=self.Themes[q]a.DuskTheme=q if p[q]then self.CurrentTheme.Accent=p[
q]end self.OnThemeChange:Fire(q,self.CurrentTheme)for r,s in pairs(self.
ThemeObjects)do for t,u in pairs(s)do l.Utils.TBT(r,0.3,{[t]=self.CurrentTheme[u
]})if u=='Accent'and not r:IsA('ImageLabel')then l.Utils.ApplyGradient(r,self.
CurrentTheme.Accent)end end end end l.ThemeCycle={'Dark','Light','Amethelyst',
'Galaxy','Emerald','BlueDeepWave','Solar','RoyalCrimson','AmberMocha'}function l
:ToggleTheme()local q=table.find(self.ThemeCycle,self.CurrentThemeName)or 1
local r=q+1 if r>#self.ThemeCycle then r=1 end local s=self.ThemeCycle[r]self:
SetTheme(s)return s end function l:RunLoader(q,r,s)if q:FindFirstChild(
'LoaderOverlay')then return end local t=(a.PreLoaderGui~=nil)if a.
UpdatePreLoader then pcall(a.UpdatePreLoader,1,'Ready!',0.15)task.wait(0.15)end
q.Visible=true q.GroupTransparency=0 local u=l.Utils.Make('Frame',{Name=
'LoaderOverlay',Size=UDim2.new(1,0,1,0),ZIndex=1000,BackgroundColor3=Color3.
fromRGB(15,15,20),Parent=q,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(
0.5,0,0.5,0),ClipsDescendants=true})l.Utils.Make('UICorner',{CornerRadius=UDim.
new(0,14),Parent=u})if a.PreLoaderGui then pcall(function()a.PreLoaderGui:
Destroy()end)a.PreLoaderGui=nil a.UpdatePreLoader=nil end local v=l.Utils.Make(
'TextLabel',{Text=
'DuskLib by afont1337  \u{2022}  github.com/maximchinazesov-beep/dusk_library',
Size=UDim2.new(1,-30,0,20),AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5
,0,1,-14),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=11,
TextColor3=Color3.fromRGB(140,140,155),TextTransparency=0.25,ZIndex=1002,Parent=
u})local w=l.Utils.Make('ImageLabel',{Size=t and UDim2.new(0,86,0,86)or UDim2.
new(0,80,0,80),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,0),
BackgroundTransparency=1,Image='rbxassetid://72958619361915',ImageTransparency=t
and 0 or 1,ZIndex=1001,Parent=u})if not t then l.Utils.TBT(w,0.5,{
ImageTransparency=0},Enum.EasingStyle.Sine).Completed:Wait()l.Utils.TBT(w,0.4,{
Size=UDim2.new(0,70,0,70),ImageTransparency=0.1},Enum.EasingStyle.Sine,Enum.
EasingDirection.InOut).Completed:Wait()end l.Utils.TBT(w,0.35,{Size=UDim2.new(0,
95,0,95),ImageTransparency=0},Enum.EasingStyle.Sine,Enum.EasingDirection.InOut).
Completed:Wait()l.Utils.TBT(w,0.45,{Size=UDim2.new(0,300,0,300),
ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.In).Completed:
Wait()local x=l.Utils.Make('TextLabel',{Text=string.upper(s or'DUSK & SHINE'),
Size=UDim2.new(1,0,0,50),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5
,0,0.5,0),Font=Enum.Font.GothamBlack,TextSize=28,TextTransparency=1,TextColor3=
Color3.fromRGB(255,255,255),BackgroundTransparency=1,ZIndex=1001,Parent=u})local
y=Instance.new('UIScale',x)l.Utils.TBT(x,0.35,{TextTransparency=0.5},Enum.
EasingStyle.Sine,Enum.EasingDirection.Out).Completed:Wait()for z=1,2 do l.Utils.
TBT(x,0.45,{TextTransparency=0.1},Enum.EasingStyle.Sine,Enum.EasingDirection.
InOut)l.Utils.TBT(y,0.45,{Scale=1.02},Enum.EasingStyle.Sine,Enum.EasingDirection
.InOut).Completed:Wait()l.Utils.TBT(x,0.45,{TextTransparency=0.5},Enum.
EasingStyle.Sine,Enum.EasingDirection.InOut)l.Utils.TBT(y,0.45,{Scale=1},Enum.
EasingStyle.Sine,Enum.EasingDirection.InOut).Completed:Wait()end l.Utils.TBT(x,
0.3,{TextTransparency=1,Position=UDim2.new(0.5,0,0.45,0)},Enum.EasingStyle.Sine,
Enum.EasingDirection.In).Completed:Wait()l.Utils.TBT(u,0.5,{Size=UDim2.new(1,0,0
,0)},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut).Completed:Wait()u:
Destroy()if r then r()end end function l:CreateWindow(q)local r={}q=q or{}local
s=q.Title or'Dusk &'local t=q.AccentTitle or'Shine'local u=q.Version or''local v
=q.LoadingTitle or'DUSK & SHINE'local w=q.Size or UDim2.new(0,680,0,450)local x=
q.EnableSearch if x==nil then x=true end local y=l.Utils.Make('ScreenGui',{Name=
'DuskShine_Mega',Parent=h,ResetOnSpawn=false,IgnoreGuiInset=true,ZIndexBehavior=
'Global',DisplayOrder=100})local z=l.Utils.Make('Frame',{Name='Notifications',
Size=UDim2.new(1,-20,1,-20),Position=UDim2.new(0,10,0,10),AnchorPoint=Vector2.
new(0,0),BackgroundTransparency=1,Parent=y,ZIndex=100})l.Utils.Make(
'UIListLayout',{HorizontalAlignment='Right',VerticalAlignment='Bottom',Padding=
UDim.new(0,5),Parent=z})local A=(a.UIScaleSize or 125)/125 local B=l.Utils.Make(
'UIScale',{Parent=y,Scale=A})l.CurrentScaleVal=A function l:UpdateScale(C)self.
CurrentScaleVal=C/125 a.UIScaleSize=C local D=i.ViewportSize B.Scale=D.X<700 and
(self.CurrentScaleVal*(D.X/700))or self.CurrentScaleVal end l:Connect(i:
GetPropertyChangedSignal('ViewportSize'),function()local C=i.ViewportSize B.
Scale=C.X<700 and(l.CurrentScaleVal*(C.X/700))or l.CurrentScaleVal end)local C=l
.Utils.Make('CanvasGroup',{Size=w,AnchorPoint=Vector2.new(0.5,0.5),Position=
UDim2.new(0.5,0,0.5,0),BorderSizePixel=0,GroupTransparency=1,Visible=false,
BackgroundTransparency=0.15,Parent=y},{BackgroundColor3='Background'})l.Utils.
Make('UICorner',{CornerRadius=UDim.new(0,14),Parent=C})l.Utils.Make('UIStroke',{
Thickness=1,Transparency=0.5,Parent=C},{Color='Stroke'})local D=l.Utils.Make(
'Frame',{Size=UDim2.new(0,60,1,-60),Position=UDim2.new(0,0,0,60),BorderSizePixel
=0,BackgroundTransparency=1,ClipsDescendants=true,Parent=C})local E=l.Utils.
Make('Frame',{Size=UDim2.new(1,14,1,14),Position=UDim2.new(0,0,0,-14),
BorderSizePixel=0,BackgroundTransparency=0.4,ZIndex=0,Parent=D},{
BackgroundColor3='Sidebar'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(0,14)
,Parent=E})l.Utils.Make('Frame',{Size=UDim2.new(0,1,1,0),Position=UDim2.new(1,-1
,0,0),BorderSizePixel=0,BackgroundTransparency=0.4,ZIndex=2,Parent=D},{
BackgroundColor3='Stroke'})local F=l.Utils.Make('ScrollingFrame',{Size=UDim2.
new(1,0,1,-70),Position=UDim2.new(0,0,0,10),BackgroundTransparency=1,
BorderSizePixel=0,ScrollBarThickness=0,AutomaticCanvasSize=Enum.AutomaticSize.Y,
CanvasSize=UDim2.new(0,0,0,0),Parent=D})l.Utils.Make('UIListLayout',{
HorizontalAlignment='Center',Padding=UDim.new(0,10),Parent=F})local G=l.Utils.
Make('ImageLabel',{Size=UDim2.new(0,36,0,36),Position=UDim2.new(0.5,-18,1,-50),
Image='rbxthumb://type=AvatarHeadShot&id='..game:GetService('Players').
LocalPlayer.UserId..'&w=100&h=100',Parent=D},{BackgroundColor3='Section'})l.
Utils.Make('UICorner',{CornerRadius=UDim.new(1,0),Parent=G})l.Utils.Make(
'UIStroke',{Thickness=1,Parent=G},{Color='Stroke'})local H=l.Utils.Make(
'TextLabel',{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text='?',Font=Enum
.Font.GothamBold,TextSize=20,Visible=a.AnonymousMode or false,Parent=G},{
TextColor3='Accent'})if a.AnonymousMode then G.ImageTransparency=1 G.
BackgroundTransparency=0 G.BackgroundColor3=Color3.new(0,0,0)end table.insert(l.
AnonItems.Avatars,{ImageObj=G,Letter=H})local I=l.Utils.Make('Frame',{Size=UDim2
.new(1,0,0,60),Position=UDim2.new(0,0,0,0),BackgroundTransparency=1,Parent=C})l.
Utils.Make('Frame',{Size=UDim2.new(1,0,0,1),Position=UDim2.new(0,0,1,0),
BorderSizePixel=0,BackgroundTransparency=0.4,Parent=I},{BackgroundColor3=
'Stroke'})local J=l.Utils.Make('Frame',{Size=UDim2.new(0,80,0,20),AnchorPoint=
Vector2.new(0,0.5),Position=UDim2.new(0,18,0.5,0),BackgroundTransparency=1,
Parent=I})l.Utils.Make('UIListLayout',{FillDirection=Enum.FillDirection.
Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Left,VerticalAlignment=
Enum.VerticalAlignment.Center,Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.
LayoutOrder,Parent=J})local function K(L,M,N)local O=l.Utils.Make('TextButton',{
LayoutOrder=M,Text='',Size=UDim2.new(0,18,0,18),Parent=J},{BackgroundColor3=L})l
.Utils.Make('UICorner',{CornerRadius=UDim.new(1,0),Parent=O})l:Connect(O.
MouseButton1Click,N)l:Connect(O.MouseEnter,function()l.Utils.TBT(O,0.2,{
BackgroundTransparency=0.3})end)l:Connect(O.MouseLeave,function()l.Utils.TBT(O,
0.2,{BackgroundTransparency=0})end)return O end local L=l.Utils.Make('Frame',{
Size=UDim2.new(0,250,1,0),Position=UDim2.new(0,105,0,0),BackgroundTransparency=1
,Parent=I})l.Utils.Make('UIListLayout',{FillDirection=Enum.FillDirection.
Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.
SortOrder.LayoutOrder,Parent=L})l.Utils.Make('TextLabel',{LayoutOrder=1,Text=s,
AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.new(0,0,1,0),
BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=20,Parent=L},{
TextColor3='Text'})l.Utils.Make('TextLabel',{LayoutOrder=2,Text=' '..t,
AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.new(0,0,1,0),
BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=20,Parent=L},{
TextColor3='Accent'})l.Utils.Make('TextLabel',{LayoutOrder=3,Text='  '..u,
AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.new(0,0,1,0),
BackgroundTransparency=1,Font=Enum.Font.GothamMedium,TextSize=14,Parent=L},{
TextColor3='SubText'})l.Utils.Make('Frame',{LayoutOrder=4,Size=UDim2.new(0,15,0,
0),BackgroundTransparency=1,Parent=L})local M=l.Utils.Make('Frame',{LayoutOrder=
5,AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.new(0,0,0,24),Parent=L},{
BackgroundColor3='Section'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(1,0),
Parent=M})l.Utils.Make('UIStroke',{Thickness=1,Parent=M},{Color='Stroke'})l.
Utils.Make('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,Padding=UDim.new(0,6),Parent=M})
l.Utils.Make('UIPadding',{PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,12)
,Parent=M})local N=l.Utils.Make('Frame',{Size=UDim2.new(0,8,0,8),
BackgroundColor3=Color3.fromRGB(15,205,105),Parent=M})l.Utils.Make('UICorner',{
CornerRadius=UDim.new(1,0),Parent=N})local O=l.Utils.Make('TextLabel',{Text=
'Loading...',AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.new(0,0,1,0),
BackgroundTransparency=1,Font=Enum.Font.GothamMedium,TextSize=12,Parent=M},{
TextColor3='SubText'})local P=l.Utils.Make('Frame',{Size=UDim2.new(0,175,0,32),
AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-20,0.5,0),
BackgroundTransparency=1,Parent=I})P.Visible=x local Q=l.Utils.Make('Frame',{
Size=UDim2.new(1,0,1,0),Parent=P},{BackgroundColor3='Section'})l.Utils.Make(
'UICorner',{CornerRadius=UDim.new(1,0),Parent=Q})l.Utils.Make('UIStroke',{Parent
=Q},{Color='Stroke'})l.Utils.Make('ImageLabel',{Size=UDim2.new(0,16,0,16),
Position=UDim2.new(1,-24,0.5,0),AnchorPoint=Vector2.new(0,0.5),
BackgroundTransparency=1,Image='rbxassetid://3926305904',ImageRectOffset=Vector2
.new(964,324),ImageRectSize=Vector2.new(36,36),Parent=P},{ImageColor3='SubText'}
)local R=l.Utils.Make('TextBox',{Size=UDim2.new(1,-40,1,0),Position=UDim2.new(0,
12,0,0),BackgroundTransparency=1,PlaceholderText='Search...',Text='',Font=Enum.
Font.GothamMedium,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,
ClearTextOnFocus=false,Parent=P},{TextColor3='Text',PlaceholderColor3='SubText'}
)local S=l.Utils.Make('CanvasGroup',{Name='FloatingWidget',Size=UDim2.new(0,50,0
,50),Position=UDim2.new(0.5,0,0.1,0),AnchorPoint=Vector2.new(0.5,0.5),
GroupTransparency=1,Visible=false,ZIndex=15,Parent=y},{BackgroundColor3=
'Sidebar'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(1,0),Parent=S})l.Utils
.Make('UIStroke',{Thickness=2,Parent=S},{Color='Accent'})l.Utils.Make(
'ImageLabel',{Size=UDim2.new(0,26,0,26),Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,Image=
'rbxassetid://72958619361915',ZIndex=16,Parent=S},{ImageColor3='Text'})local T=l
.Utils.Make('TextButton',{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text=
'',ZIndex=17,Parent=S})local U=l.Utils.Make('TextButton',{Size=UDim2.new(0,140,0
,40),AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,-60),Text=
'Open Menu',Font=Enum.Font.GothamBold,TextSize=14,Visible=false,ZIndex=15,Parent
=y},{BackgroundColor3='Sidebar',TextColor3='Text'})l.Utils.Make('UICorner',{
CornerRadius=UDim.new(0,8),Parent=U})l.Utils.Make('UIStroke',{ApplyStrokeMode=
Enum.ApplyStrokeMode.Border,Thickness=2,Parent=U},{Color='Accent'})local 
function V()if C.Visible then l.Utils.TBT(C,0.3,{GroupTransparency=1,Size=UDim2.
new(0,700,0,400)},Enum.EasingStyle.Back,Enum.EasingDirection.In).Completed:Wait(
)C.Visible=false if a.CloserType=='Floating Logo'then S.Visible=true S.Size=
UDim2.new(0,0,0,0)l.Utils.TBT(S,0.4,{Size=UDim2.new(0,50,0,50),GroupTransparency
=0},Enum.EasingStyle.Back,Enum.EasingDirection.Out)else U.Visible=true U.
BackgroundTransparency=1 l.Utils.TBT(U,0.4,{Position=UDim2.new(0.5,0,0,10),
BackgroundTransparency=0},Enum.EasingStyle.Back,Enum.EasingDirection.Out)end
else if a.CloserType=='Floating Logo'then l.Utils.TBT(S,0.3,{Size=UDim2.new(0,0,
0,0),GroupTransparency=1},Enum.EasingStyle.Back,Enum.EasingDirection.In).
Completed:Wait()S.Visible=false else l.Utils.TBT(U,0.3,{Position=UDim2.new(0.5,0
,0,-50)},Enum.EasingStyle.Back,Enum.EasingDirection.In).Completed:Wait()U.
Visible=false end C.Visible=true l.Utils.TBT(C,0.4,{GroupTransparency=0,Size=w},
Enum.EasingStyle.Back,Enum.EasingDirection.Out)end end l:Connect(T.
MouseButton1Click,V)l:Connect(U.MouseButton1Click,V)K('Green',3,function()l:
ToggleTheme()end)K('Yellow',2,V)K('Red',1,function()if C:FindFirstChild(
'CloseConfirmationOverlay')then return end local W=l.Utils.Make('Frame',{Name=
'CloseConfirmationOverlay',Size=UDim2.new(1,0,1,0),BackgroundColor3=Color3.new(0
,0,0),BackgroundTransparency=1,ZIndex=100,Parent=C})l.Utils.Make('UICorner',{
CornerRadius=UDim.new(0,14),Parent=W})local X=l.Utils.Make('Frame',{Size=UDim2.
new(0,280,0,140),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,
20),BackgroundTransparency=1,ZIndex=101,Parent=W},{BackgroundColor3='Section'})l
.Utils.Make('UICorner',{CornerRadius=UDim.new(0,12),Parent=X})local Y=l.Utils.
Make('UIStroke',{Thickness=1,Transparency=1,Parent=X},{Color='Stroke'})local Z=l
.Utils.Make('TextLabel',{Text='Close Script?',Size=UDim2.new(1,0,0,30),Position=
UDim2.new(0,0,0,15),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=
18,TextTransparency=1,ZIndex=102,Parent=X},{TextColor3='Text'})local _=l.Utils.
Make('TextLabel',{Text='Are you sure you want to exit?',Size=UDim2.new(1,0,0,20)
,Position=UDim2.new(0,0,0,45),BackgroundTransparency=1,Font=Enum.Font.
GothamMedium,TextSize=13,TextTransparency=1,ZIndex=102,Parent=X},{TextColor3=
'SubText'})local aa=l.Utils.Make('Frame',{Size=UDim2.new(1,-40,0,35),Position=
UDim2.new(0,20,1,-50),BackgroundTransparency=1,ZIndex=102,Parent=X})l.Utils.
Make('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,
HorizontalAlignment=Enum.HorizontalAlignment.Center,Padding=UDim.new(0.06,0),
SortOrder=Enum.SortOrder.LayoutOrder,Parent=aa})local ab=l.Utils.Make(
'TextButton',{LayoutOrder=1,Text='Continue',Size=UDim2.new(0.47,0,1,0),Font=Enum
.Font.GothamMedium,TextSize=13,AutoButtonColor=false,BackgroundTransparency=1,
TextTransparency=1,ZIndex=103,Parent=aa},{BackgroundColor3='Sidebar',TextColor3=
'Text'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(0,8),Parent=ab})local ac=
l.Utils.Make('UIStroke',{Thickness=1,Transparency=1,Parent=ab},{Color='Stroke'})
local ad=l.Utils.Make('TextButton',{LayoutOrder=2,Text='Close',Size=UDim2.new(
0.47,0,1,0),Font=Enum.Font.GothamBold,TextSize=13,AutoButtonColor=false,
BackgroundTransparency=1,TextTransparency=1,ZIndex=103,Parent=aa},{
BackgroundColor3='Red',TextColor3='Text'})l.Utils.Make('UICorner',{CornerRadius=
UDim.new(0,8),Parent=ad})l.Utils.TBT(W,0.3,{BackgroundTransparency=0.4})l.Utils.
TBT(X,0.4,{Position=UDim2.new(0.5,0,0.5,0),BackgroundTransparency=0},Enum.
EasingStyle.Back,Enum.EasingDirection.Out)l.Utils.TBT(Y,0.3,{Transparency=0})l.
Utils.TBT(Z,0.3,{TextTransparency=0})l.Utils.TBT(_,0.3,{TextTransparency=0})l.
Utils.TBT(ab,0.3,{BackgroundTransparency=0,TextTransparency=0})l.Utils.TBT(ac,
0.3,{Transparency=0})l.Utils.TBT(ad,0.3,{BackgroundTransparency=0,
TextTransparency=0})l:Connect(ab.MouseEnter,function()l.Utils.TBT(ac,0.2,{Color=
l.CurrentTheme.Accent})end)l:Connect(ab.MouseLeave,function()l.Utils.TBT(ac,0.2,
{Color=l.CurrentTheme.Stroke})end)local ae=Instance.new('UIScale',ad)l:Connect(
ad.MouseEnter,function()l.Utils.TBT(ae,0.2,{Scale=1.05})end)l:Connect(ad.
MouseLeave,function()l.Utils.TBT(ae,0.2,{Scale=1})end)local function af()l.Utils
.TBT(W,0.3,{BackgroundTransparency=1})local ag=l.Utils.TBT(X,0.3,{Position=UDim2
.new(0.5,0,0.5,20),BackgroundTransparency=1},Enum.EasingStyle.Back,Enum.
EasingDirection.In)l.Utils.TBT(Y,0.2,{Transparency=1})l.Utils.TBT(Z,0.2,{
TextTransparency=1})l.Utils.TBT(_,0.2,{TextTransparency=1})l.Utils.TBT(ab,0.2,{
BackgroundTransparency=1,TextTransparency=1})l.Utils.TBT(ac,0.2,{Transparency=1}
)l.Utils.TBT(ad,0.2,{BackgroundTransparency=1,TextTransparency=1})ag.Completed:
Connect(function()W:Destroy()end)end l:Connect(ab.MouseButton1Click,function()l.
Utils.CreateRipple(ab)af()end)l:Connect(ad.MouseButton1Click,function()l.Utils.
TBT(C,0.3,{GroupTransparency=1,Size=UDim2.new(0,700,0,400)},Enum.EasingStyle.
Back,Enum.EasingDirection.In)task.delay(0.3,function()l:Destroy()end)end)end)
local aa=Instance.new('Frame')aa.Size=UDim2.new(1,-60,1,-60)aa.Position=UDim2.
new(0,60,0,60)aa.BackgroundTransparency=1 aa.ClipsDescendants=true aa.Parent=C
local ab,ac,ad,ae I.InputBegan:Connect(function(af)if af.UserInputType==Enum.
UserInputType.MouseButton1 or af.UserInputType==Enum.UserInputType.Touch then ab
=true ad=af.Position ae=C.Position end end)I.InputChanged:Connect(function(af)if
af.UserInputType==Enum.UserInputType.MouseMovement or af.UserInputType==Enum.
UserInputType.Touch then ac=af end end)l:Connect(c.InputChanged,function(af)if
af==ac and ab then local ag=af.Position-ad C.Position=UDim2.new(ae.X.Scale,ae.X.
Offset+ag.X,ae.Y.Scale,ae.Y.Offset+ag.Y)end end)l:Connect(c.InputEnded,function(
af)if af.UserInputType==Enum.UserInputType.MouseButton1 or af.UserInputType==
Enum.UserInputType.Touch then ab=false end end)r={MainFrame=C,TabsContainer=F,
PagesContainer=aa,Tabs={},CurrentTab=nil,ToggleMenu=V}function r:SetOnlineStatus
(af)O.Text=tostring(af)l.Utils.TBT(N,0.4,{BackgroundColor3=Color3.fromRGB(255,
255,255)})task.delay(0.4,function()l.Utils.TBT(N,0.4,{BackgroundColor3=Color3.
fromRGB(15,205,105)})end)end function r:SelectTab(af)if self.CurrentTab==af.Btn
then return end if R and R.Text~=''then R.Text=''end self.CurrentTab=af.Btn for
ag,W in ipairs(self.Tabs)do local X=(W.Btn==af.Btn)if X then W.Page.Visible=true
W.Page.Position=UDim2.new(0,0,0,25)l.Utils.TBT(W.Page,0.3,{Position=UDim2.new(0,
0,0,5)},Enum.EasingStyle.Quint)l.ThemeObjects[W.Icon]={ImageColor3='Accent'}l.
ThemeObjects[W.Indicator]={BackgroundColor3='Accent'}local Y=W.Indicator:
FindFirstChild('DuskShine_Gradient')if Y then Y:Destroy()end W.Indicator.
BackgroundColor3=l.CurrentTheme.Accent W.Icon.ImageColor3=l.CurrentTheme.Accent
l.Utils.TBT(W.Icon,0.3,{Size=UDim2.new(1.15,0,1.15,0),Rotation=-12},Enum.
EasingStyle.Back)l.Utils.TBT(W.Indicator,0.3,{BackgroundTransparency=0})else W.
Page.Visible=false l.ThemeObjects[W.Icon]={ImageColor3='SubText'}l.ThemeObjects[
W.Indicator]={BackgroundColor3='SubText'}local Y=W.Indicator:FindFirstChild(
'DuskShine_Gradient')if Y then Y:Destroy()end W.Indicator.BackgroundColor3=l.
CurrentTheme.SubText W.Icon.ImageColor3=l.CurrentTheme.SubText l.Utils.TBT(W.
Icon,0.2,{Size=UDim2.new(1,0,1,0),Rotation=0})l.Utils.TBT(W.Indicator,0.2,{
BackgroundTransparency=1})end end end function r:CreateTab(af)af=af or{}local ag
=af.Name or'Unknown'local W=af.Icon or'18957829775'local X=Instance.new(
'ScrollingFrame')X.Size=UDim2.new(1,-4,1,-15)X.Position=UDim2.new(0,0,0,5)X.
BackgroundTransparency=1 X.BorderSizePixel=0 X.ScrollBarThickness=2 X.
ScrollBarImageTransparency=0.2 X.Visible=false X.Parent=self.PagesContainer X.
AutomaticCanvasSize=Enum.AutomaticSize.Y X.CanvasSize=UDim2.new(0,0,0,0)l.
ThemeObjects[X]={ScrollBarImageColor3='SubText'}X.ScrollBarImageColor3=l.
CurrentTheme.SubText local Y=Instance.new('UIListLayout',X)Y.Padding=UDim.new(0,
12)Y.SortOrder=Enum.SortOrder.LayoutOrder local Z=Instance.new('UIPadding',X)Z.
PaddingTop=UDim.new(0,10)Z.PaddingLeft=UDim.new(0,25)Z.PaddingRight=UDim.new(0,
25)Z.PaddingBottom=UDim.new(0,15)local _=Instance.new('ImageButton',self.
TabsContainer)_.Size=UDim2.new(0,32,0,32)_.BackgroundTransparency=1 _.
AutoButtonColor=false local ah=Instance.new('ImageLabel',_)ah.Size=UDim2.new(1,0
,1,0)ah.AnchorPoint=Vector2.new(0.5,0.5)ah.Position=UDim2.new(0.5,0,0.5,0)ah.
BackgroundTransparency=1 ah.Image='rbxassetid://'..W l.ThemeObjects[ah]={
ImageColor3='SubText'}ah.ImageColor3=l.CurrentTheme.SubText local ai=l.Utils.
Make('Frame',{Size=UDim2.new(0,4,0.5,0),Position=UDim2.new(0,-10,0.5,0),
AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,Parent=_,
BackgroundColor3=l.CurrentTheme.SubText})l.ThemeObjects[ai]={BackgroundColor3=
'SubText'}l.Utils.Make('UICorner',{CornerRadius=UDim.new(1,0),Parent=ai})local
aj={Name=ag,Page=X,Btn=_,Icon=ah,Indicator=ai,SubPages={}}table.insert(self.Tabs
,aj)_.MouseButton1Click:Connect(function()if r.CurrentTab==aj.Btn then for ak,al
in ipairs(aj.SubPages)do if al.Close then al.Close()end end else r:SelectTab(aj)
end end)function aj:CreateButton(ak)ak=ak or{}local al=ak.Name or'Button'local
am=ak.Callback or function()end local an=l.Utils.Make('TextButton',{Size=UDim2.
new(1,0,0,45),Text=al,FontFace=j,TextSize=14,AutoButtonColor=false,Parent=X},{
BackgroundColor3='Section',TextColor3='Text'})l.Utils.Make('UICorner',{
CornerRadius=UDim.new(0,10),Parent=an})local ao=l.Utils.Make('UIStroke',{
ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Thickness=1.5,Transparency=0.4,
Parent=an},{Color='Accent'})local ap=Instance.new('UIScale',an)l:Connect(an.
MouseEnter,function()l.Utils.TBT(ao,0.25,{Transparency=0,Thickness=2})end)l:
Connect(an.MouseLeave,function()l.Utils.TBT(ao,0.25,{Transparency=0.4,Thickness=
1.5})end)l:Connect(an.MouseButton1Click,function()local aq=l.Utils.TBT(ap,0.1,{
Scale=0.96},Enum.EasingStyle.Sine)aq.Completed:Connect(function()l.Utils.TBT(ap,
0.2,{Scale=1},Enum.EasingStyle.Bounce)end)pcall(am)end)return an end function aj
:CreateCopyLink(ak)local al=ak.Name or'Link'local am=ak.Url or''local an=ak.
NotifyIcon or'10723426722'local ao=ak.NotifyLogo or'72958619361915'local ap=l.
Utils.Make('Frame',{Size=UDim2.new(1,0,0,46),Parent=X},{BackgroundColor3=
'Section'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(0,8),Parent=ap})local
aq=l.Utils.Make('UIStroke',{Thickness=1,Parent=ap},{Color='Stroke'})local ar=l.
Utils.Make('TextButton',{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text=
'',Parent=ap})l.Utils.Make('TextLabel',{Text=al,Size=UDim2.new(1,-45,0,16),
Position=UDim2.new(0,14,0,8),BackgroundTransparency=1,Font=Enum.Font.GothamBold,
TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,Parent=ap},{TextColor3=
'Text'})l.Utils.Make('TextLabel',{Text=am,Size=UDim2.new(1,-45,0,14),Position=
UDim2.new(0,14,0,26),BackgroundTransparency=1,Font=Enum.Font.GothamMedium,
TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,Parent=ap},{TextColor3=
'SubText'})local as=l.Utils.Make('ImageLabel',{Size=UDim2.new(0,18,0,18),
Position=UDim2.new(1,-30,0.5,-9),BackgroundTransparency=1,Image=
'rbxassetid://10827393433',Parent=ap},{ImageColor3='SubText'})l:Connect(ar.
MouseEnter,function()l.Utils.TBT(aq,0.25,{Color=l.CurrentTheme.Accent})l.Utils.
TBT(as,0.25,{ImageColor3=l.CurrentTheme.Accent})end)l:Connect(ar.MouseLeave,
function()l.Utils.TBT(aq,0.25,{Color=l.CurrentTheme.Stroke})l.Utils.TBT(as,0.25,
{ImageColor3=l.CurrentTheme.SubText})end)l:Connect(ar.MouseButton1Click,function
()l.Utils.CreateRipple(ap)if setclipboard then pcall(function()setclipboard(am)
end)if l and l.Notify then l:Notify('Link Copied!','Copied '..al..
' to clipboard.',3,an,ao)end else if l and l.Notify then l:Notify('Error',
"Your executor doesn't support clipboard copying.",4)end end end)return ap end
function aj:CreateToggle(ak)ak=ak or{}local al=ak.Name or'Toggle'local am=ak.
Description or''local an=ak.Flag or al:gsub('%s+','')local ao=l.Utils.
GetConfigValue(an,ak.Default or false)local ap=ak.Callback or function()end
local aq=ak.Settings l.Flags[an]=ao local ar=a.TransparentUI or false local as=l
.Utils.Make('Frame',{Size=UDim2.new(1,0,0,70),BackgroundTransparency=ar and 0.3
or 0,Parent=X},{BackgroundColor3='Section'})l.Utils.Make('UICorner',{
CornerRadius=UDim.new(0,10),Parent=as})if ar then local at=l.Utils.Make(
'UIStroke',{Thickness=1,Parent=as},{Color='Stroke'})l:Connect(as.MouseEnter,
function()l.Utils.TBT(at,0.25,{Color=l.CurrentTheme.Accent})end)l:Connect(as.
MouseLeave,function()l.Utils.TBT(at,0.25,{Color=l.CurrentTheme.Stroke})end)end l
.Utils.Make('TextLabel',{Text=al,Size=UDim2.new(1,-70,0,20),Position=UDim2.new(0
,20,0,15),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=16,
TextXAlignment=Enum.TextXAlignment.Left,Parent=as},{TextColor3='Text'})l.Utils.
Make('TextLabel',{Text=am,Size=UDim2.new(1,-90,0,15),Position=UDim2.new(0,20,0,
38),BackgroundTransparency=1,FontFace=j,TextSize=13,TextXAlignment=Enum.
TextXAlignment.Left,Parent=as},{TextColor3='SubText'})local at=l.Utils.Make(
'TextButton',{Text='',Size=UDim2.new(0,48,0,26),AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-20,0.5,0),Parent=as},{BackgroundColor3=ao and'Accent'or
'ToggleOff'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(1,0),Parent=at})
local au=UDim2.new(1,-23,0.5,0)local av=UDim2.new(0,3,0.5,0)local aw=l.Utils.
Make('Frame',{Size=UDim2.new(0,20,0,20),AnchorPoint=Vector2.new(0,0.5),Position=
ao and au or av,Parent=at},{BackgroundColor3='Knob'})l.Utils.Make('UICorner',{
CornerRadius=UDim.new(1,0),Parent=aw})if aq then local ax=l.Utils.Make(
'ImageButton',{Size=UDim2.new(0,20,0,20),AnchorPoint=Vector2.new(1,0.5),Position
=UDim2.new(1,-80,0.5,0),BackgroundTransparency=1,Image='rbxassetid://7734053495'
,Parent=as})l.ThemeObjects[ax]={ImageColor3='SubText'}ax.ImageColor3=l.
CurrentTheme.SubText local ay=Instance.new('UIScale',ax)l:Connect(ax.MouseEnter,
function()l.Utils.TBT(ay,0.2,{Scale=1.15})l.Utils.TBT(ax,0.2,{ImageColor3=l.
CurrentTheme.Accent})end)l:Connect(ax.MouseLeave,function()l.Utils.TBT(ay,0.2,{
Scale=1})l.Utils.TBT(ax,0.2,{ImageColor3=l.CurrentTheme.SubText})end)l:Connect(
ax.MouseButton1Click,function()l.Utils.CreateRipple(ax)local az=l.Utils.TBT(ay,
0.1,{Scale=0.85})az.Completed:Connect(function()l.Utils.TBT(ay,0.2,{Scale=1},
Enum.EasingStyle.Bounce)end)pcall(aq)end)end local function ax(ay)if l.Flags[an]
==ay then return end l.Flags[an]=ay l.ThemeObjects[at]['BackgroundColor3']=ay
and'Accent'or'ToggleOff'local az=ay and l.CurrentTheme.Accent or l.CurrentTheme.
ToggleOff l.Utils.TBT(at,0.25,{BackgroundColor3=az})l.Utils.TBT(aw,0.25,{
Position=ay and au or av})if ay then l.Utils.ApplyGradient(at,l.CurrentTheme.
Accent)else local aA=at:FindFirstChild('DuskShine_Gradient')if aA then aA:
Destroy()end end pcall(ap,ay)end l.ConfigUpdaters[an]=function(ay)ax(ay)end l:
Connect(at.MouseButton1Click,function()ax(not l.Flags[an])end)task.spawn(
function()pcall(ap,l.Flags[an])end)return{Container=as,SetState=ax,GetValue=
function()return l.Flags[an]end}end function aj:CreateSubPage(ak)ak=ak or{}local
al=ak.Name or'Sub Page'local am=l.Utils.Make('Frame',{Name='CustomSubPage_'..al:
gsub('%s+',''),Size=UDim2.new(1,0,1,0),Position=UDim2.new(0,0,0,0),
BackgroundTransparency=1,BorderSizePixel=0,Visible=false,ZIndex=100,Parent=X})
local an=l.Utils.Make('Frame',{Size=UDim2.new(1,0,0,40),BackgroundTransparency=1
,Parent=am})local ao=l.Utils.Make('TextButton',{Text='\u{2796}',Size=UDim2.new(0
,34,0,34),Position=UDim2.new(1,-10,0,10),AnchorPoint=Vector2.new(1,0),Font=Enum.
Font.GothamBold,TextSize=14,Parent=an},{BackgroundColor3='Section',TextColor3=
'SubText'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(0,6),Parent=ao})l.
Utils.Make('UIStroke',{Parent=ao},{Color='Stroke'})l:Connect(ao.MouseEnter,
function()ao.BackgroundColor3=l.CurrentTheme.Stroke end)l:Connect(ao.MouseLeave,
function()ao.BackgroundColor3=l.CurrentTheme.Section end)l.Utils.Make(
'TextLabel',{Text=al,Size=UDim2.new(1,-60,0,20),Position=UDim2.new(0,15,0,17),
BackgroundTransparency=1,Font=Enum.Font.GothamBlack,TextSize=16,TextXAlignment=
Enum.TextXAlignment.Left,Parent=am},{TextColor3='Text'})local ap=l.Utils.Make(
'ScrollingFrame',{Size=UDim2.new(1,0,1,-50),Position=UDim2.new(0,0,0,50),
BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=2,
AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(0,0,0,0),Parent=am
},{ScrollBarImageColor3='SubText'})l.Utils.Make('UIListLayout',{Padding=UDim.
new(0,12),SortOrder=Enum.SortOrder.LayoutOrder,Parent=ap})l.Utils.Make(
'UIPadding',{PaddingTop=UDim.new(0,5),PaddingLeft=UDim.new(0,12),PaddingRight=
UDim.new(0,12),PaddingBottom=UDim.new(0,15),Parent=ap})local aq={}local ar=
Vector2.new(0,0)local function as()if not am.Visible then return end am.Visible=
false for at,au in ipairs(aq)do if au then au.Visible=true end end aq={}X.
ScrollingEnabled=true X.CanvasPosition=ar end l:Connect(ao.MouseButton1Click,as)
l:Connect(X:GetPropertyChangedSignal('Visible'),function()if not X.Visible and
am.Visible then am.Visible=false for at,au in ipairs(aq)do if au then au.Visible
=true end end aq={}X.ScrollingEnabled=true X.CanvasPosition=ar end end)local 
function at()if am.Visible then return end aq={}for au,av in ipairs(X:
GetChildren())do if av:IsA('GuiObject')and av.Visible and av~=am and not av:IsA(
'UIListLayout')and not av:IsA('UIPadding')then table.insert(aq,av)av.Visible=
false end end ar=X.CanvasPosition X.ScrollingEnabled=false X.CanvasPosition=
Vector2.new(0,0)am.Visible=true end local au={Container=ap,Open=at,Close=as}
table.insert(aj.SubPages,au)return au end function aj:CreateSlider(ak)ak=ak or{}
local al=ak.Name or'Slider'local am=ak.Min or 0 local an=ak.Max or 100 local ao=
ak.Flag or al:gsub('%s+','')local ap=l.Utils.GetConfigValue(ao,ak.Default or am)
local aq=ak.Callback or function()end l.Flags[ao]=ap local ar=l.Utils.Make(
'Frame',{Size=UDim2.new(1,0,0,60),Parent=X},{BackgroundColor3='Section'})l.Utils
.Make('UICorner',{CornerRadius=UDim.new(0,10),Parent=ar})l.Utils.Make(
'TextLabel',{Text=al,Size=UDim2.new(1,-100,0,20),Position=UDim2.new(0,15,0,10),
BackgroundTransparency=1,FontFace=j,TextSize=14,TextXAlignment=Enum.
TextXAlignment.Left,Parent=ar},{TextColor3='Text'})local as=l.Utils.Make('Frame'
,{Size=UDim2.new(0,45,0,22),Position=UDim2.new(1,-60,0,9),Parent=ar},{
BackgroundColor3='Sidebar'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(0,6),
Parent=as})l.Utils.Make('UIStroke',{Parent=as},{Color='Stroke'})local at=l.Utils
.Make('TextBox',{Text=tostring(ap),Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,FontFace=j,TextSize=13,ClearTextOnFocus=false,Parent=as
},{TextColor3='Text'})local au=l.Utils.Make('Frame',{Size=UDim2.new(1,-30,0,6),
Position=UDim2.new(0,15,0,40),Parent=ar},{BackgroundColor3='Sidebar'})l.Utils.
Make('UICorner',{CornerRadius=UDim.new(1,0),Parent=au})local av=math.clamp((ap-
am)/(an-am),0,1)local aw=l.Utils.Make('Frame',{Size=UDim2.new(av,0,1,0),Parent=
au},{BackgroundColor3='Accent'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(1
,0),Parent=aw})local ax=l.Utils.Make('TextButton',{Size=UDim2.new(1,0,1,20),
Position=UDim2.new(0,0,0.5,0),AnchorPoint=Vector2.new(0,0.5),
BackgroundTransparency=1,Text='',Parent=au})local ay=false local function az(aA)
aA=math.clamp(aA,am,an)l.Flags[ao]=aA at.Text=tostring(aA)aw.Size=UDim2.new((aA-
am)/(an-am),0,1,0)pcall(aq,aA)end local function aA(aB)local aC=UDim2.new(math.
clamp((aB.Position.X-au.AbsolutePosition.X)/au.AbsoluteSize.X,0,1),0,1,0)aw.Size
=aC local aD=math.floor(am+((an-am)*aC.X.Scale))if l.Flags[ao]~=aD then l.Flags[
ao]=aD at.Text=tostring(aD)pcall(aq,aD)end end l:Connect(ax.InputBegan,function(
aB)if aB.UserInputType==Enum.UserInputType.MouseButton1 or aB.UserInputType==
Enum.UserInputType.Touch then ay=true aA(aB)end end)l:Connect(c.InputEnded,
function(aB)if aB.UserInputType==Enum.UserInputType.MouseButton1 or aB.
UserInputType==Enum.UserInputType.Touch then ay=false end end)l:Connect(c.
InputChanged,function(aB)if ay and(aB.UserInputType==Enum.UserInputType.
MouseMovement or aB.UserInputType==Enum.UserInputType.Touch)then aA(aB)end end)
at.FocusLost:Connect(function()local aB=tonumber(at.Text:match('%d+'))if aB then
az(aB)else at.Text=tostring(l.Flags[ao])end end)l.ConfigUpdaters[ao]=az return{
SetValue=az,GetValue=function()return l.Flags[ao]end}end function aj:
CreateDropdown(ak)ak=ak or{}local al=ak.Name or'Dropdown'local am=ak.Options or{
}local an=ak.Flag or al:gsub('%s+','')local ao=l.Utils.GetConfigValue(an,ak.
Default or am[1]or'Select...')local ap=ak.Callback or function()end l.Flags[an]=
ao local aq=l.Utils.Make('Frame',{Size=UDim2.new(1,0,0,40),
BackgroundTransparency=1,Parent=X})l.Utils.Make('TextLabel',{Text=al,Size=UDim2.
new(0.5,0,1,0),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=13,
TextXAlignment=Enum.TextXAlignment.Left,Parent=aq},{TextColor3='Text'})local ar=
l.Utils.Make('TextButton',{Text=tostring(ao),Size=UDim2.new(0.48,0,0,30),
Position=UDim2.new(0.52,0,0.5,-15),Font=Enum.Font.Gotham,TextSize=12,Parent=aq},
{BackgroundColor3='Sidebar',TextColor3='Text'})l.Utils.Make('UICorner',{
CornerRadius=UDim.new(0,6),Parent=ar})l.Utils.Make('UIStroke',{Parent=ar},{Color
='Stroke'})local as=l.Utils.Make('ScrollingFrame',{Size=UDim2.new(0.48,0,0,0),
Position=UDim2.new(0.52,0,0.5,18),ZIndex=15,ScrollBarThickness=2,Visible=false,
Parent=aq},{BackgroundColor3='Section'})l.Utils.Make('UICorner',{CornerRadius=
UDim.new(0,6),Parent=as})l.Utils.Make('UIStroke',{Parent=as},{Color='Stroke'})
local at=false local function au()at=false as.Visible=false as.Size=UDim2.new(
0.48,0,0,0)end local function av(aw)am=aw or am for ax,ay in ipairs(as:
GetChildren())do if ay:IsA('TextButton')then ay:Destroy()end end local ax=0 for
ay,az in ipairs(am)do local aA=l.Utils.Make('TextButton',{Text=tostring(az),Size
=UDim2.new(1,0,0,25),Position=UDim2.new(0,0,0,ax),BackgroundTransparency=1,Font=
Enum.Font.Gotham,TextSize=12,ZIndex=16,Parent=as},{TextColor3='SubText'})l:
Connect(aA.MouseButton1Click,function()ar.Text=tostring(az)l.Flags[an]=az au()
pcall(ap,az)end)ax=ax+25 end as.CanvasSize=UDim2.new(0,0,0,ax)if at then as.Size
=UDim2.new(0.48,0,0,math.min(ax,150))end end l:Connect(ar.MouseButton1Click,
function()at=not at if at then av()as.Visible=true as.Size=UDim2.new(0.48,0,0,
math.min(as.CanvasSize.Y.Offset,150))else au()end end)av()local function aw(ax)
ar.Text=tostring(ax)l.Flags[an]=ax pcall(ap,ax)end l.ConfigUpdaters[an]=aw
return{SetValue=aw,Refresh=av,GetValue=function()return l.Flags[an]end}end
function aj:CreateKeybind(ak)ak=ak or{}local al=ak.Name or'Keybind'local am=ak.
Flag or al:gsub('%s+','')local an=l.Utils.GetConfigValue(am,ak.Default or Enum.
KeyCode.Unknown)local ao=ak.Callback or function()end l.Flags[am]=an local ap=l.
Utils.Make('Frame',{Size=UDim2.new(1,0,0,60),Parent=X},{BackgroundColor3=
'Section'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(0,10),Parent=ap})l.
Utils.Make('TextLabel',{Text=al,Size=UDim2.new(1,-100,0,20),Position=UDim2.new(0
,15,0.5,-10),BackgroundTransparency=1,FontFace=j,TextSize=14,TextXAlignment=Enum
.TextXAlignment.Left,Parent=ap},{TextColor3='Text'})local aq=l.Utils.Make(
'TextButton',{Size=UDim2.new(0,80,0,34),AnchorPoint=Vector2.new(1,0.5),Position=
UDim2.new(1,-15,0.5,0),FontFace=j,TextSize=13,AutoButtonColor=false,Text=an.Name
or'None',Parent=ap},{BackgroundColor3='Sidebar',TextColor3='SubText'})l.Utils.
Make('UICorner',{CornerRadius=UDim.new(0,8),Parent=aq})l.Utils.Make('UIStroke',{
Thickness=1,Parent=aq},{Color='Stroke'})local ar=false local as l:Connect(aq.
MouseButton1Click,function()if ar then return end ar=true aq.Text='...'l.Utils.
TBT(aq,0.2,{TextColor3=l.CurrentTheme.Accent})as=c.InputBegan:Connect(function(
at)local au=at.UserInputType==Enum.UserInputType.Keyboard local av=at.
UserInputType==Enum.UserInputType.MouseButton1 or at.UserInputType==Enum.
UserInputType.MouseButton2 or at.UserInputType==Enum.UserInputType.MouseButton3
if au or av then local aw=au and at.KeyCode or at.UserInputType if aw==Enum.
KeyCode.Escape then aw=Enum.KeyCode.Unknown end l.Flags[am]=aw aq.Text=aw.Name
ar=false l.Utils.TBT(aq,0.2,{TextColor3=l.CurrentTheme.SubText})pcall(ao,aw)if
as then as:Disconnect()end end end)end)local function at(au)l.Flags[am]=au aq.
Text=au and au.Name or'None'pcall(ao,au)end l.ConfigUpdaters[am]=at return{
SetValue=at,GetValue=function()return l.Flags[am]end}end function aj:
CreateUIXPanel(ak)ak=ak or{}local al=ak.Min or 25 local am=ak.Max or 175 local
an=ak.ScaleFlag or'UIScaleSize'local ao=l.Utils.GetConfigValue(an,ak.
DefaultScale or 125)local ap=ak.ScaleCallback or function()end local aq=ak.
ColorFlag or'ThemeAccent'local ar=l.Utils.GetConfigValue(aq,ak.DefaultColor or
Color3.new(1,1,1))local as=ak.ColorCallback or function()end l.Flags[an]=ao l.
Flags[aq]=ar local at=a.TransparentUI or false local au=l.Utils.Make('Frame',{
Size=UDim2.new(1,0,0,95),BackgroundTransparency=at and 0.3 or 0,Parent=X},{
BackgroundColor3='Section'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(0,10)
,Parent=au})if at then local av=l.Utils.Make('UIStroke',{Thickness=1,Parent=au},
{Color='Stroke'})l:Connect(au.MouseEnter,function()l.Utils.TBT(av,0.25,{Color=l.
CurrentTheme.Accent})end)l:Connect(au.MouseLeave,function()l.Utils.TBT(av,0.25,{
Color=l.CurrentTheme.Stroke})end)end l.Utils.Make('TextLabel',{Text='SCALE',Size
=UDim2.new(0,50,0,20),Position=UDim2.new(0,15,0,15),BackgroundTransparency=1,
Font=Enum.Font.GothamBlack,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,
Parent=au},{TextColor3='SubText'})local av=l.Utils.Make('Frame',{Size=UDim2.new(
0,45,0,22),Position=UDim2.new(1,-60,0,14),Parent=au},{BackgroundColor3='Sidebar'
})l.Utils.Make('UICorner',{CornerRadius=UDim.new(0,6),Parent=av})l.Utils.Make(
'UIStroke',{Parent=av},{Color='Stroke'})local aw=l.Utils.Make('TextBox',{Text=
tostring(ao),Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Font=Enum.Font.
GothamBold,TextSize=12,ClearTextOnFocus=false,Parent=av},{TextColor3='Text'})
local ax=l.Utils.Make('Frame',{Size=UDim2.new(1,-150,0,6),Position=UDim2.new(0,
75,0,22),Parent=au},{BackgroundColor3='Sidebar'})l.Utils.Make('UICorner',{
CornerRadius=UDim.new(1,0),Parent=ax})local ay=math.clamp((ao-al)/(am-al),0,1)
local az=l.Utils.Make('Frame',{Size=UDim2.new(ay,0,1,0),Parent=ax},{
BackgroundColor3='Accent'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(1,0),
Parent=az})local aA=l.Utils.Make('Frame',{Size=UDim2.new(0,14,0,14),Position=
UDim2.new(ay,0,0.5,0),AnchorPoint=Vector2.new(0.5,0.5),Parent=ax},{
BackgroundColor3='Text'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(1,0),
Parent=aA})local aB=l.Utils.Make('TextButton',{Size=UDim2.new(1,0,1,24),Position
=UDim2.new(0,0,0.5,0),AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,
Text='',Parent=ax})l.Utils.Make('TextLabel',{Text='COLOR',Size=UDim2.new(0,50,0,
20),Position=UDim2.new(0,15,0,57),BackgroundTransparency=1,Font=Enum.Font.
GothamBlack,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,Parent=au},{
TextColor3='SubText'})local aC=l.Utils.Make('Frame',{Size=UDim2.new(0,45,0,20),
Position=UDim2.new(1,-60,0,57),BackgroundColor3=ar,Parent=au})l.Utils.Make(
'UICorner',{CornerRadius=UDim.new(0,6),Parent=aC})l.Utils.Make('UIStroke',{Color
=Color3.new(0,0,0),Thickness=1,Parent=aC})local aD=l.Utils.Make('ImageButton',{
Size=UDim2.new(1,-150,0,12),Position=UDim2.new(0,75,0,61),BackgroundColor3=
Color3.new(1,1,1),AutoButtonColor=false,Parent=au})l.Utils.Make('UICorner',{
CornerRadius=UDim.new(0,4),Parent=aD})local aE=Instance.new('UIGradient')aE.
Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(255,0,0)),
ColorSequenceKeypoint.new(0.17,Color3.fromRGB(255,255,0)),ColorSequenceKeypoint.
new(0.33,Color3.fromRGB(0,255,0)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(0
,255,255)),ColorSequenceKeypoint.new(0.67,Color3.fromRGB(0,0,255)),
ColorSequenceKeypoint.new(0.83,Color3.fromRGB(255,0,255)),ColorSequenceKeypoint.
new(1,Color3.fromRGB(255,0,0))}aE.Parent=aD local aF,aG,aH=ar:ToHSV()local aI=l.
Utils.Make('Frame',{Size=UDim2.new(0,4,1,6),Position=UDim2.new(aF,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),BackgroundColor3=Color3.new(1,1,1),BorderColor3
=Color3.new(0,0,0),BorderSizePixel=1,Parent=aD})local aJ=false local function aK
(aL)aL=math.clamp(aL,al,am)aw.Text=tostring(aL)local aM=(aL-al)/(am-al)l.Utils.
TBT(az,0.1,{Size=UDim2.new(aM,0,1,0)})l.Utils.TBT(aA,0.1,{Position=UDim2.new(aM,
0,0.5,0)})if l.Flags[an]~=aL then l.Flags[an]=aL if l.UpdateScale then l:
UpdateScale(aL)end pcall(ap,aL)end end local function aL(aM)if ax and ax.
AbsoluteSize.X>0 then local aN=math.clamp((aM.Position.X-ax.AbsolutePosition.X)/
ax.AbsoluteSize.X,0,1)local aO=math.floor(al+((am-al)*aN))aK(aO)end end l:
Connect(aB.InputBegan,function(aM)if aM.UserInputType==Enum.UserInputType.
MouseButton1 or aM.UserInputType==Enum.UserInputType.Touch then aJ=true aL(aM)
end end)l:Connect(c.InputEnded,function(aM)if aM.UserInputType==Enum.
UserInputType.MouseButton1 or aM.UserInputType==Enum.UserInputType.Touch then aJ
=false end end)l:Connect(c.InputChanged,function(aM)if aJ and(aM.UserInputType==
Enum.UserInputType.MouseMovement or aM.UserInputType==Enum.UserInputType.Touch)
then aL(aM)end end)aw.FocusLost:Connect(function()local aM=tonumber(aw.Text:
match('%d+'))if aM then aK(aM)else aw.Text=tostring(l.Flags[an])end end)local aM
=false local function aN(aO)if aD and aD.AbsoluteSize.X>0 then local aP=math.
clamp((aO.Position.X-aD.AbsolutePosition.X)/aD.AbsoluteSize.X,0,1)aI.Position=
UDim2.new(aP,0,0.5,0)local aQ=Color3.fromHSV(aP,1,1)aC.BackgroundColor3=aQ if l.
Flags[aq]~=aQ then l.Flags[aq]=aQ pcall(as,aQ)end end end l:Connect(aD.
InputBegan,function(aO)if aO.UserInputType==Enum.UserInputType.MouseButton1 or
aO.UserInputType==Enum.UserInputType.Touch then aM=true aN(aO)end end)l:Connect(
c.InputEnded,function(aO)if aO.UserInputType==Enum.UserInputType.MouseButton1 or
aO.UserInputType==Enum.UserInputType.Touch then aM=false end end)l:Connect(c.
InputChanged,function(aO)if aM and(aO.UserInputType==Enum.UserInputType.
MouseMovement or aO.UserInputType==Enum.UserInputType.Touch)then aN(aO)end end)l
.ConfigUpdaters[an]=aK l.ConfigUpdaters[aq]=function(aO)if typeof(aO)=='Color3'
then l.Flags[aq]=aO aC.BackgroundColor3=aO local aP=aO:ToHSV()aI.Position=UDim2.
new(aP,0,0.5,0)pcall(as,aO)end end task.spawn(function()if l.Flags[an]then aK(l.
Flags[an])pcall(ap,l.Flags[an])end if l.Flags[aq]and typeof(l.Flags[aq])==
'Color3'then local aO=l.Flags[aq]aC.BackgroundColor3=aO local aP=aO:ToHSV()aI.
Position=UDim2.new(aP,0,0.5,0)pcall(as,aO)end end)return{Container=au,SetMin=
function(aO)al=aO aK(l.Flags[an])end,SetMax=function(aO)am=aO aK(l.Flags[an])end
}end function aj:CreateInput(ak)ak=ak or{}local al=ak.Name or'Input'local am=ak.
Placeholder or'Type here...'local an=ak.Flag or al:gsub('%s+','')local ao=l.
Utils.GetConfigValue(an,ak.Default or'')local ap=ak.ClearTextOnFocus or false
local aq=ak.Callback or function()end l.Flags[an]=ao local ar=l.Utils.Make(
'Frame',{Size=UDim2.new(1,0,0,60),Parent=X},{BackgroundColor3='Section'})l.Utils
.Make('UICorner',{CornerRadius=UDim.new(0,10),Parent=ar})l.Utils.Make(
'TextLabel',{Text=al,Size=UDim2.new(0.4,0,1,0),Position=UDim2.new(0,15,0,0),
BackgroundTransparency=1,FontFace=j,TextSize=14,TextXAlignment=Enum.
TextXAlignment.Left,Parent=ar},{TextColor3='Text'})local as=l.Utils.Make('Frame'
,{Size=UDim2.new(0.5,0,0,34),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1
,-15,0.5,0),Parent=ar},{BackgroundColor3='Sidebar'})l.Utils.Make('UICorner',{
CornerRadius=UDim.new(0,8),Parent=as})local at=l.Utils.Make('TextBox',{Size=
UDim2.new(1,-20,1,0),Position=UDim2.new(0,10,0,0),BackgroundTransparency=1,
PlaceholderText=am,Text=ao,FontFace=j,TextSize=13,ClearTextOnFocus=ap,Parent=as}
,{TextColor3='Text',PlaceholderColor3='SubText'})l:Connect(at.FocusLost,function
(au)l.Flags[an]=at.Text pcall(aq,at.Text)end)local function au(av)at.Text=
tostring(av)l.Flags[an]=at.Text pcall(aq,at.Text)end l.ConfigUpdaters[an]=au
return{SetValue=au,GetValue=function()return l.Flags[an]end}end function aj:
CreateSection(ak)ak=ak or{}local al=ak.Name or'Section'local am=l.Utils.Make(
'TextLabel',{Text=al,Size=UDim2.new(1,0,0,35),BackgroundTransparency=1,FontFace=
j,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,Parent=X},{TextColor3=
'SubText'})l.Utils.Make('UIPadding',{PaddingTop=UDim.new(0,15),Parent=am})return
{SetText=function(an)am.Text=an end}end function aj:CreateDivider(ak)ak=ak or{}
local al=ak.Text or''local am=ak.Parent or X local an=ak.LayoutOrder or 0 local
ao=l.Utils.Make('Frame',{Size=UDim2.new(1,0,0,30),BackgroundTransparency=1,
LayoutOrder=an,Parent=am})local ap=l.Utils.Make('UIListLayout',{FillDirection=
Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalAlignment=Enum.HorizontalAlignment.Center,Padding=UDim.new(0,12),
SortOrder=Enum.SortOrder.LayoutOrder,Parent=ao})local aq=l.Utils.Make('Frame',{
LayoutOrder=1,Size=UDim2.new(0.35,0,0,1),BorderSizePixel=0,Parent=ao},{
BackgroundColor3='Stroke'})local ar=Instance.new('UIGradient',aq)ar.Transparency
=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(
1,0)})local as=l.Utils.Make('TextLabel',{LayoutOrder=2,Text=al,AutomaticSize=
Enum.AutomaticSize.X,Size=UDim2.new(0,0,1,0),BackgroundTransparency=1,Font=Enum.
Font.GothamMedium,TextSize=12,Parent=ao},{TextColor3='SubText'})local at=l.Utils
.Make('Frame',{LayoutOrder=3,Size=UDim2.new(0.35,0,0,1),BorderSizePixel=0,Parent
=ao},{BackgroundColor3='Stroke'})local au=Instance.new('UIGradient',at)au.
Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),
NumberSequenceKeypoint.new(1,1)})return{SetText=function(av)as.Text=av end}end
function aj:CreateLabel(ak)ak=ak or{}local al=ak.Text or'Label'local am=ak.Icon
local an=l.Utils.Make('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.
AutomaticSize.Y,BackgroundTransparency=1,Parent=X})l.Utils.Make('UIListLayout',{
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,Padding=UDim.new(0,12),SortOrder=Enum.SortOrder.
LayoutOrder,Parent=an})l.Utils.Make('UIPadding',{PaddingTop=UDim.new(0,6),
PaddingBottom=UDim.new(0,6),Parent=an})if am and am~=''then local ao=l.Utils.
Make('ImageLabel',{LayoutOrder=1,Size=UDim2.new(0,26,0,26),
BackgroundTransparency=1,Parent=an})if am=='avatar'then ao.Image=
'rbxthumb://type=AvatarHeadShot&id='..g.UserId..'&w=150&h=150'l.Utils.Make(
'UICorner',{CornerRadius=UDim.new(1,0),Parent=ao})l.Utils.Make('UIStroke',{
Parent=ao},{Color='Stroke'})local ap=l.Utils.Make('TextLabel',{Size=UDim2.new(1,
0,1,0),BackgroundTransparency=1,Text='A',Font=Enum.Font.GothamBold,TextSize=14,
Visible=a.AnonymousMode or false,Parent=ao},{TextColor3='Accent'})if a.
AnonymousMode then ao.ImageTransparency=1 ao.BackgroundColor3=Color3.new(0,0,0)
ao.BackgroundTransparency=0 end table.insert(l.AnonItems.Avatars,{ImageObj=ao,
Letter=ap})else ao.Image=am l.ThemeObjects[ao]={ImageColor3='Accent'}ao.
ImageColor3=l.CurrentTheme.Accent end end local ao=l.Utils.Make('TextLabel',{
LayoutOrder=2,Size=UDim2.new(1,(am and am~='')and-38 or 0,0,0),AutomaticSize=
Enum.AutomaticSize.Y,BackgroundTransparency=1,FontFace=j,TextSize=14,
TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.
Center,TextWrapped=true,RichText=true,Parent=an},{TextColor3='Text'})if am==
'avatar'then local ap=al:gsub(g.DisplayName,'%%s')table.insert(l.AnonItems.Names
,{Obj=ao,Format=ap})ao.Text=string.format(ap,a.AnonymousMode and'Hidden User'or
g.DisplayName)else ao.Text=al end return{SetText=function(ap)ao.Text=ap end}end
function aj:CreateNotice(ak)ak=ak or{}local al=ak.Text or'Notice'local am=l.
Utils.Make('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=0.5,Parent=X},{BackgroundColor3='Section'})l.Utils.Make(
'UICorner',{CornerRadius=UDim.new(0,6),Parent=am})l.Utils.Make('UIStroke',{
Thickness=1.5,Transparency=0.1,Parent=am},{Color='Red'})l.Utils.Make('UIPadding'
,{PaddingTop=UDim.new(0,10),PaddingBottom=UDim.new(0,10),PaddingLeft=UDim.new(0,
12),PaddingRight=UDim.new(0,12),Parent=am})local an=l.Utils.Make('Frame',{Size=
UDim2.new(0,3,1,0),Position=UDim2.new(0,-12,0,0),BorderSizePixel=0,Parent=am},{
BackgroundColor3='Red'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(0,6),
Parent=an})l.Utils.Make('ImageLabel',{Size=UDim2.new(0,16,0,16),Position=UDim2.
new(0,4,0,1),BackgroundTransparency=1,Image='rbxassetid://11877677509',Parent=am
},{ImageColor3='Red'})local ao=l.Utils.Make('TextLabel',{Text=al,Size=UDim2.new(
1,-26,0,0),Position=UDim2.new(0,26,0,0),AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,FontFace=j,TextSize=12,TextWrapped=true,TextXAlignment=
Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,RichText=true,
Parent=am},{TextColor3='Text'})return{SetText=function(ap)ao.Text=ap end}end
function aj:CreateShopGrid(ak)ak=ak or{}local al=ak.Items or{}local am=ak.
Callback or function()end local an=l.Utils.Make('Frame',{Size=UDim2.new(1,0,0,0)
,AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=X})l.Utils.
Make('UIGridLayout',{CellSize=UDim2.new(0.48,0,0,130),CellPadding=UDim2.new(0.04
,0,0,18),SortOrder=Enum.SortOrder.LayoutOrder,Parent=an})for ao,ap in ipairs(al)
do local aq=l.Utils.Make('TextButton',{Text='',AutoButtonColor=false,
ClipsDescendants=false,Parent=an},{BackgroundColor3='Section'})l.Utils.Make(
'UICorner',{CornerRadius=UDim.new(0,14),Parent=aq})local ar=l.Utils.Make('Frame'
,{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,ClipsDescendants=true,ZIndex=
10,Parent=aq})l.Utils.Make('UICorner',{CornerRadius=UDim.new(0,14),Parent=ar})
local as=l.Utils.Make('Frame',{Size=UDim2.new(0.6,0,0,3),Position=UDim2.new(0.5,
0,0,-8),AnchorPoint=Vector2.new(0.5,1),BorderSizePixel=0,ZIndex=5,Parent=aq},{
BackgroundColor3='Accent'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(1,0),
Parent=as})local at=l.Utils.Make('ImageLabel',{Size=UDim2.new(0,70,0,70),
Position=UDim2.new(0.5,0,0,15),AnchorPoint=Vector2.new(0.5,0),
BackgroundTransparency=1,ZIndex=1,ScaleType=Enum.ScaleType.Fit,Image=ap.Image or
'rbxassetid://0',ImageColor3=Color3.fromRGB(220,220,220),Parent=aq})local au=l.
Utils.Make('Frame',{Size=UDim2.new(1,0,0.7,0),Position=UDim2.new(0,0,1,0),
AnchorPoint=Vector2.new(0,1),BackgroundTransparency=1,ZIndex=2,Parent=aq})local
av=Instance.new('UIGradient')av.Rotation=90 av.Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,0.1)})av.Color=
ColorSequence.new(Color3.new(0,0,0))av.Parent=au local aw=l.Utils.Make(
'TextLabel',{Text=ap.Name:upper(),Size=UDim2.new(1,-10,0,20),Position=UDim2.new(
0.5,0,1,-5),AnchorPoint=Vector2.new(0.5,1),BackgroundTransparency=1,TextColor3=
Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=13,TextTruncate=Enum.
TextTruncate.AtEnd,ZIndex=3,Parent=aq})l.Utils.Make('UIStroke',{Thickness=1.5,
Transparency=0.4,Parent=aw})local ax=l.Utils.Make('TextLabel',{Text=ap.Price,
Size=UDim2.new(1,-10,0,15),Position=UDim2.new(0.5,0,1,-22),AnchorPoint=Vector2.
new(0.5,1),BackgroundTransparency=1,Font=Enum.Font.GothamBlack,TextSize=12,
ZIndex=3,Parent=aq})if ap.Price=='FREE'then ax.TextColor3=Color3.fromRGB(46,204,
113)else l.ThemeObjects[ax]={TextColor3='Accent'}ax.TextColor3=l.CurrentTheme.
Accent end l.Utils.Make('UIStroke',{Thickness=1,Transparency=0.5,Parent=ax})if
ap.VipOnly then local ay=l.Utils.Make('TextLabel',{Text='(Only for VIP)',Size=
UDim2.new(1,-10,0,12),Position=UDim2.new(0.5,0,1,-38),AnchorPoint=Vector2.new(
0.5,1),BackgroundTransparency=1,TextColor3=Color3.fromRGB(255,215,0),Font=Enum.
Font.GothamBold,TextSize=10,ZIndex=3,Parent=aq})l.Utils.Make('UIStroke',{
Thickness=1,Transparency=0.5,Parent=ay})end local ay=Instance.new('UIScale',aq)l
:Connect(aq.MouseEnter,function()l.Utils.TBT(at,0.4,{ImageColor3=Color3.new(1,1,
1),Size=UDim2.new(0,80,0,80)},Enum.EasingStyle.Quint)l.Utils.TBT(as,0.3,{Size=
UDim2.new(0.8,0,0,4)})end)l:Connect(aq.MouseLeave,function()l.Utils.TBT(at,0.4,{
ImageColor3=Color3.fromRGB(220,220,220),Size=UDim2.new(0,70,0,70)},Enum.
EasingStyle.Quint)l.Utils.TBT(as,0.3,{Size=UDim2.new(0.6,0,0,3)})end)l:Connect(
aq.MouseButton1Down,function()l.Utils.TBT(ay,0.1,{Scale=0.95})end)l:Connect(aq.
MouseButton1Click,function()l.Utils.TBT(ay,0.15,{Scale=1},Enum.EasingStyle.
Bounce)l.Utils.CreateRipple(ar)pcall(am,ap.Value or ap.Name)end)end end function
aj:CreateModeToggle(ak)ak=ak or{}local al=ak.Name or'Mode Toggle'local am=ak.
Description or''local an=ak.Flag or al:gsub('%s+','')local ao=l.Utils.
GetConfigValue(an..'_State',ak.DefaultState or false)local ap=ak.Modes or{}local
aq=l.Utils.GetConfigValue(an..'_Mode',ak.DefaultMode or(ap[1]and ap[1].Name)or''
)local ar=ak.ToggleCallback or function()end local as=ak.ModeCallback or
function()end local at=ak.Settings l.Flags[an..'_State']=ao l.Flags[an..'_Mode']
=aq local au=l.Utils.Make('Frame',{Size=UDim2.new(1,0,0,70),
BackgroundTransparency=0.2,Parent=X},{BackgroundColor3='Section'})l.Utils.Make(
'UICorner',{CornerRadius=UDim.new(0,12),Parent=au})l.Utils.Make('UIStroke',{
Thickness=1.5,Transparency=0.6,Parent=au},{Color='Stroke'})l.Utils.Make(
'TextLabel',{Text=al,Size=UDim2.new(1,-165,0,20),Position=UDim2.new(0,20,0,15),
BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=16,TextXAlignment=
Enum.TextXAlignment.Left,Parent=au},{TextColor3='Text'})l.Utils.Make('TextLabel'
,{Text=am,Size=UDim2.new(1,-165,0,15),Position=UDim2.new(0,20,0,38),
BackgroundTransparency=1,FontFace=j,TextSize=13,TextXAlignment=Enum.
TextXAlignment.Left,Parent=au},{TextColor3='SubText'})local av=l.Utils.Make(
'TextButton',{Text='',Size=UDim2.new(0,48,0,26),AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-20,0.5,0),Parent=au},{BackgroundColor3=ao and'Accent'or
'ToggleOff'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(1,0),Parent=av})
local aw=UDim2.new(1,-23,0.5,0)local ax=UDim2.new(0,3,0.5,0)local ay=l.Utils.
Make('Frame',{Size=UDim2.new(0,20,0,20),AnchorPoint=Vector2.new(0,0.5),Position=
ao and aw or ax,Parent=av},{BackgroundColor3='Knob'})l.Utils.Make('UICorner',{
CornerRadius=UDim.new(1,0),Parent=ay})local az=self:CreateSubPage({Name=al..
' Modes'})local aA=az.Container for aB,aC in ipairs(aA:GetChildren())do if aC:
IsA('UIListLayout')then aC:Destroy()end end l.Utils.Make('UIGridLayout',{
CellSize=UDim2.new(0,160,0,140),CellPadding=UDim2.new(0,15,0,15),SortOrder=Enum.
SortOrder.LayoutOrder,Parent=aA})local aB={}for aC,aD in ipairs(ap)do local aE=l
.Utils.Make('TextButton',{Size=UDim2.new(1,0,1,0),BackgroundColor3=Color3.
fromRGB(255,255,255),Text='',Parent=aA})l.Utils.Make('UICorner',{CornerRadius=
UDim.new(0,16),Parent=aE})local aF=l.Utils.Make('UIStroke',{Thickness=4,Color=
Color3.fromRGB(0,0,0),Parent=aE})local aG=l.Utils.Make('Frame',{Size=UDim2.new(
0.8,0,0,4),Position=UDim2.new(0.1,0,0,12),BackgroundColor3=Color3.fromRGB(150,0,
0),BorderSizePixel=0,Parent=aE})l.Utils.Make('UICorner',{CornerRadius=UDim.new(1
,0),Parent=aG})l.Utils.Make('ImageLabel',{Size=UDim2.new(0.8,0,0.5,0),Position=
UDim2.new(0.1,0,0.25,0),BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit,
Image=aD.Image or'',Parent=aE})l.Utils.Make('TextLabel',{Size=UDim2.new(1,0,0,20
),Position=UDim2.new(0,0,1,-28),BackgroundTransparency=1,Text=string.upper(aD.
Name),Font=Enum.Font.Bangers,TextSize=22,TextColor3=Color3.fromRGB(0,0,0),Parent
=aE})aB[aD.Name]=aF local aH=Instance.new('UIScale',aE)l:Connect(aE.
MouseButton1Click,function()l.Flags[an..'_Mode']=aD.Name l.Utils.TBT(aH,0.1,{
Scale=0.9},Enum.EasingStyle.Sine)task.delay(0.1,function()l.Utils.TBT(aH,0.15,{
Scale=1},Enum.EasingStyle.Bounce)end)for aI,aJ in pairs(aB)do aJ.Color=(aI==aD.
Name)and Color3.fromRGB(220,20,20)or Color3.fromRGB(0,0,0)end pcall(as,aD.Name)
end)end if aB[aq]then aB[aq].Color=Color3.fromRGB(220,20,20)end local aC=l.Utils
.Make('ImageButton',{Size=UDim2.new(0,20,0,20),AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-80,0.5,0),BackgroundTransparency=1,Image=
'rbxassetid://7734053495',Parent=au})l.ThemeObjects[aC]={ImageColor3='SubText'}
aC.ImageColor3=l.CurrentTheme.SubText local aD=Instance.new('UIScale',aC)l:
Connect(aC.MouseEnter,function()l.Utils.TBT(aD,0.2,{Scale=1.15})l.Utils.TBT(aC,
0.2,{ImageColor3=l.CurrentTheme.Accent})end)l:Connect(aC.MouseLeave,function()l.
Utils.TBT(aD,0.2,{Scale=1})l.Utils.TBT(aC,0.2,{ImageColor3=l.CurrentTheme.
SubText})end)l:Connect(aC.MouseButton1Click,function()l.Utils.CreateRipple(aC)az
:Open()end)local function aE(aF)if l.Flags[an..'_State']==aF then return end l.
Flags[an..'_State']=aF l.ThemeObjects[av]['BackgroundColor3']=aF and'Accent'or
'ToggleOff'l.Utils.TBT(av,0.25,{BackgroundColor3=aF and l.CurrentTheme.Accent or
l.CurrentTheme.ToggleOff})l.Utils.TBT(ay,0.25,{Position=aF and aw or ax})if aF
then l.Utils.ApplyGradient(av,l.CurrentTheme.Accent)else local aG=av:
FindFirstChild('DuskShine_Gradient')if aG then aG:Destroy()end end pcall(ar,aF)
end l.ConfigUpdaters[an..'_State']=function(aF)aE(aF)end l:Connect(av.
MouseButton1Click,function()aE(not l.Flags[an..'_State'])end)return{Container=au
,SetState=aE,GetState=function()return l.Flags[an..'_State']end,GetMode=function
()return l.Flags[an..'_Mode']end}end if#self.Tabs==1 then r:SelectTab(aj)end
return aj end local af=l.Utils.Make('ScrollingFrame',{Name='GlobalSearchPage',
Size=UDim2.new(1,-20,1,-10),Position=UDim2.new(0,10,0,5),BackgroundTransparency=
1,BorderSizePixel=0,ScrollBarThickness=3,Visible=false,ZIndex=50,Parent=aa},{
ScrollBarImageColor3='SubText'})local ag=l.Utils.Make('UIListLayout',{Padding=
UDim.new(0,12),SortOrder=Enum.SortOrder.LayoutOrder,Parent=af})l.Utils.Make(
'UIPadding',{PaddingTop=UDim.new(0,10),PaddingLeft=UDim.new(0,10),PaddingRight=
UDim.new(0,20),PaddingBottom=UDim.new(0,15),Parent=af})ag:
GetPropertyChangedSignal('AbsoluteContentSize'):Connect(function()af.CanvasSize=
UDim2.new(0,0,0,ag.AbsoluteContentSize.Y+20)end)local ah={}local function ai()af
.Visible=false for aj,ak in pairs(ah)do if aj and ak.Parent then aj.Parent=ak.
Parent aj.LayoutOrder=ak.OriginalOrder aj.Visible=ak.OriginalVisible end end
table.clear(ah)if r and r.CurrentTab then for aj,ak in ipairs(r.Tabs)do if ak.
Btn==r.CurrentTab then ak.Page.Visible=true break end end end end l:Connect(R:
GetPropertyChangedSignal('Text'),function()local aj=string.lower(R.Text):match(
'^%s*(.-)%s*$')or''if aj==''then ai()return end for ak,al in ipairs(r.Tabs)do al
.Page.Visible=false end af.Visible=true if not next(ah)then local ak=0 for al,am
in ipairs(r.Tabs)do ak=ak+1 local an=0 for ao,ap in ipairs(am.Page:GetChildren()
)do if ap:IsA('GuiObject')and not ap:IsA('UIListLayout')and not ap:IsA(
'UIPadding')and not string.find(ap.Name,'SubPage')then an=an+1 local aq=ap.
LayoutOrder if aq==0 then aq=an end ap.LayoutOrder=aq ah[ap]={Parent=am.Page,
OriginalOrder=aq,AbsoluteOrder=(ak*1000)+aq,TabRef=am,OriginalVisible=ap.Visible
}end end end end local ak={}for al,am in pairs(ah)do local an=false local ao=''
for ap,aq in ipairs(al:GetDescendants())do if aq:IsA('TextLabel')or aq:IsA(
'TextBox')or aq:IsA('TextButton')then ao=ao..' '..tostring(aq.Text or'')end end
local ap=string.lower(string.gsub(ao,'<[^>]+>',''))if string.find(ap,aj,1,true)
then an=true end if string.find(ap,'update log')or string.len(ap)>100 then an=
false end if an then table.insert(ak,{Element=al,Data=am})elseif al.Parent==af
then al.Parent=am.Parent al.LayoutOrder=am.OriginalOrder al.Visible=am.
OriginalVisible end end table.sort(ak,function(al,am)return(al.Data.
AbsoluteOrder or 0)<(am.Data.AbsoluteOrder or 0)end)for al,am in ipairs(ak)do am
.Element.Parent=af am.Element.LayoutOrder=al am.Element.Visible=true end task.
defer(function()af.CanvasPosition=Vector2.new(0,0)end)end)l:Connect(c.InputBegan
,function(aj)if not af.Visible then return end if aj.UserInputType==Enum.
UserInputType.MouseButton1 or aj.UserInputType==Enum.UserInputType.Touch then
local ak=aj.Position local al=af.AbsolutePosition local am=af.AbsoluteSize if ak
.X>=al.X and ak.X<=al.X+am.X and ak.Y>=al.Y and ak.Y<=al.Y+am.Y then for an,ao
in pairs(ah)do if an.Parent==af and an.Visible then local ap=an.AbsolutePosition
local aq=an.AbsoluteSize if ak.X>=ap.X and ak.X<=ap.X+aq.X and ak.Y>=ap.Y and ak
.Y<=ap.Y+aq.Y then R.Text=''r:SelectTab(ao.TabRef)task.spawn(function()task.
wait(0.15)local ar=an.AbsolutePosition.Y-ao.Parent.AbsolutePosition.Y+ao.Parent.
CanvasPosition.Y l.Utils.TBT(ao.Parent,0.3,{CanvasPosition=Vector2.new(0,ar-15)}
,Enum.EasingStyle.Cubic)local as=an:FindFirstChildOfClass('UIStroke')if as then
local at=as.Color local au=as.Thickness l.Utils.TBT(as,0.2,{Color=l.CurrentTheme
.Accent,Thickness=2.5})task.wait(0.6)l.Utils.TBT(as,0.5,{Color=at,Thickness=au})
end end)break end end end end end end)function r:Build()task.spawn(function()l:
RunLoader(C,function()C.Visible=true l.Utils.TBT(C,0.5,{GroupTransparency=0})end
,v)end)end return r end function l:Notify(aa,ab,ac,ad,ae)ac=ac or 3 local af=ad
or'rbxassetid://283952329'if tonumber(af)then af='rbxassetid://'..af end if ae
and tonumber(ae)then ae='rbxassetid://'..ae end local ag=h:FindFirstChild(
'DuskShine_Mega')if not ag then return end local ah=ag:FindFirstChild(
'Notifications')if not ah then return end local ai=l.Utils.Make('Frame',{Size=
UDim2.new(0,310,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1
,Parent=ah})local aj=l.Utils.Make('Frame',{Size=UDim2.new(1,0,1,-5),Position=
UDim2.new(1,40,0,0),BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=
true,Parent=ai},{BackgroundColor3='Section'})l.Utils.Make('UICorner',{
CornerRadius=UDim.new(0,8),Parent=aj})local ak=l.Utils.Make('UIStroke',{
Thickness=1,Transparency=1,Parent=aj},{Color='Stroke'})local al=nil if ae then
al=l.Utils.Make('ImageLabel',{Size=UDim2.new(0,160,0,160),Position=UDim2.new(1,
35,0.5,0),AnchorPoint=Vector2.new(1,0.5),BackgroundTransparency=1,Image=ae,
ImageTransparency=1,ScaleType=Enum.ScaleType.Fit,ZIndex=1,Parent=aj})end local
am=l.Utils.Make('Frame',{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,ZIndex
=2,Parent=aj})l.Utils.Make('UIPadding',{PaddingTop=UDim.new(0,12),PaddingBottom=
UDim.new(0,18),PaddingLeft=UDim.new(0,12),PaddingRight=UDim.new(0,12),Parent=am}
)local an=l.Utils.Make('ImageLabel',{Size=UDim2.new(0,32,0,32),Position=UDim2.
new(0,0,0,0),BackgroundTransparency=1,Image=af,ImageTransparency=1,ZIndex=3,
Parent=am})local ao=ae and-55 or-42 local ap=l.Utils.Make('TextLabel',{Text=aa,
Size=UDim2.new(1,ao,0,16),Position=UDim2.new(0,42,0,0),BackgroundTransparency=1,
Font=Enum.Font.GothamBold,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,
TextTransparency=1,ZIndex=3,Parent=am},{TextColor3='Text'})local aq=l.Utils.
Make('TextLabel',{Text=ab,Size=UDim2.new(1,ao,0,0),Position=UDim2.new(0,42,0,18)
,AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Font=Enum.Font.
GothamMedium,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.
Left,TextTransparency=1,ZIndex=3,Parent=am},{TextColor3='SubText'})local ar=l.
Utils.Make('Frame',{Size=UDim2.new(1,0,0,3),Position=UDim2.new(0,0,1,-3),
BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,Parent=aj})local as=l.Utils.
Make('Frame',{Size=UDim2.new(0,0,1,0),BorderSizePixel=0,BackgroundTransparency=1
,Parent=ar},{BackgroundColor3='Accent'})l.Utils.TBT(aj,0.35,{Position=UDim2.new(
0,0,0,0),BackgroundTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.
Out)l.Utils.TBT(ak,0.35,{Transparency=0.2})l.Utils.TBT(an,0.35,{
ImageTransparency=0})l.Utils.TBT(ap,0.35,{TextTransparency=0})l.Utils.TBT(aq,
0.35,{TextTransparency=0})l.Utils.TBT(as,0.35,{BackgroundTransparency=0})if al
then l.Utils.TBT(al,0.35,{ImageTransparency=0.85})end l.Utils.TBT(as,ac,{Size=
UDim2.new(1,0,1,0)},Enum.EasingStyle.Linear)local at=false task.delay(ac,
function()if at then return end at=true local au=l.Utils.TBT(aj,0.3,{Position=
UDim2.new(1,50,0,0),BackgroundTransparency=1},Enum.EasingStyle.Back,Enum.
EasingDirection.In)l.Utils.TBT(ak,0.3,{Transparency=1})l.Utils.TBT(an,0.3,{
ImageTransparency=1})l.Utils.TBT(ap,0.3,{TextTransparency=1})l.Utils.TBT(aq,0.3,
{TextTransparency=1})l.Utils.TBT(as,0.3,{BackgroundTransparency=1})if al then l.
Utils.TBT(al,0.3,{ImageTransparency=1})end au.Completed:Connect(function()ai:
Destroy()end)end)end a.DuskShine_Core=l a.Library=l return l
