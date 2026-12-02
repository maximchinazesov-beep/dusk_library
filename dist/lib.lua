local a=(...)or(getgenv and getgenv())or _G local b=game:GetService(
'TweenService')local c=game:GetService('UserInputService')local d=game:
GetService('Players')local e=game:GetService('RunService')local f=game:
GetService('CoreGui')local g=d.LocalPlayer or d.PlayerAdded:Wait()local h=g:
WaitForChild('PlayerGui',10)local i=workspace.CurrentCamera local j=Font.new(
'rbxassetid://16658237174')local k=Font.new('rbxassetid://12187365104')if a.
DuskShine_Core then a.DuskShine_Core:Destroy()end local l={Flags={},
ConfigUpdaters={},Connections={},ThemeObjects={},AnonItems={Avatars={},Names={},
UIDs={}},Utils={},OnThemeChange=Instance.new('BindableEvent')}function l:Destroy
()a.DS_StopExecution=true a.AutofarmEnabled=false a.CoinFarmEnabled=false for m,
n in ipairs(self.Connections)do if typeof(n)=='RBXScriptConnection'then n:
Disconnect()end end table.clear(self.Connections)local m=h:FindFirstChild(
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
UDim.new(0,5),Parent=z})local A=tonumber(a.UIScaleSize)or 100 local B=A/100
local C=l.Utils.Make('UIScale',{Parent=y,Scale=B})l.CurrentScaleVal=B function l
:UpdateScale(D)local E=tonumber(D)or 100 self.CurrentScaleVal=E/100 a.
UIScaleSize=E local F=i and i.ViewportSize or Vector2.new(1920,1080)C.Scale=F.X<
700 and(self.CurrentScaleVal*(F.X/700))or self.CurrentScaleVal end l:
UpdateScale(A)l:Connect(i:GetPropertyChangedSignal('ViewportSize'),function()
local D=i.ViewportSize C.Scale=D.X<700 and(l.CurrentScaleVal*(D.X/700))or l.
CurrentScaleVal end)local D=l.Utils.Make('CanvasGroup',{Size=w,AnchorPoint=
Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,0),BorderSizePixel=0,
GroupTransparency=1,Visible=false,BackgroundTransparency=0.15,Parent=y},{
BackgroundColor3='Background'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(0,
14),Parent=D})l.Utils.Make('UIStroke',{Thickness=1,Transparency=0.5,Parent=D},{
Color='Stroke'})local E=l.Utils.Make('Frame',{Size=UDim2.new(0,60,1,-60),
Position=UDim2.new(0,0,0,60),BorderSizePixel=0,BackgroundTransparency=1,
ClipsDescendants=true,Parent=D})local F=l.Utils.Make('Frame',{Size=UDim2.new(1,
14,1,14),Position=UDim2.new(0,0,0,-14),BorderSizePixel=0,BackgroundTransparency=
0.4,ZIndex=0,Parent=E},{BackgroundColor3='Sidebar'})l.Utils.Make('UICorner',{
CornerRadius=UDim.new(0,14),Parent=F})l.Utils.Make('Frame',{Size=UDim2.new(0,1,1
,0),Position=UDim2.new(1,-1,0,0),BorderSizePixel=0,BackgroundTransparency=0.4,
ZIndex=2,Parent=E},{BackgroundColor3='Stroke'})local G=l.Utils.Make(
'ScrollingFrame',{Size=UDim2.new(1,0,1,-70),Position=UDim2.new(0,0,0,10),
BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,
AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(0,0,0,0),Parent=E}
)l.Utils.Make('UIListLayout',{HorizontalAlignment='Center',Padding=UDim.new(0,10
),Parent=G})local H=l.Utils.Make('ImageLabel',{Size=UDim2.new(0,36,0,36),
Position=UDim2.new(0.5,-18,1,-50),Image='rbxthumb://type=AvatarHeadShot&id='..
game:GetService('Players').LocalPlayer.UserId..'&w=100&h=100',Parent=E},{
BackgroundColor3='Section'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(1,0),
Parent=H})l.Utils.Make('UIStroke',{Thickness=1,Parent=H},{Color='Stroke'})local
I=l.Utils.Make('TextLabel',{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,
Text='?',Font=Enum.Font.GothamBold,TextSize=20,Visible=a.AnonymousMode or false,
Parent=H},{TextColor3='Accent'})if a.AnonymousMode then H.ImageTransparency=1 H.
BackgroundTransparency=0 H.BackgroundColor3=Color3.new(0,0,0)end table.insert(l.
AnonItems.Avatars,{ImageObj=H,Letter=I})local J=l.Utils.Make('Frame',{Size=UDim2
.new(1,0,0,60),Position=UDim2.new(0,0,0,0),BackgroundTransparency=1,Parent=D})l.
Utils.Make('Frame',{Size=UDim2.new(1,0,0,1),Position=UDim2.new(0,0,1,0),
BorderSizePixel=0,BackgroundTransparency=0.4,Parent=J},{BackgroundColor3=
'Stroke'})local K=l.Utils.Make('Frame',{Size=UDim2.new(0,80,0,20),AnchorPoint=
Vector2.new(0,0.5),Position=UDim2.new(0,18,0.5,0),BackgroundTransparency=1,
Parent=J})l.Utils.Make('UIListLayout',{FillDirection=Enum.FillDirection.
Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Left,VerticalAlignment=
Enum.VerticalAlignment.Center,Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.
LayoutOrder,Parent=K})local function L(M,N,O)local P=l.Utils.Make('TextButton',{
LayoutOrder=N,Text='',Size=UDim2.new(0,18,0,18),Parent=K},{BackgroundColor3=M})l
.Utils.Make('UICorner',{CornerRadius=UDim.new(1,0),Parent=P})l:Connect(P.
MouseButton1Click,O)l:Connect(P.MouseEnter,function()l.Utils.TBT(P,0.2,{
BackgroundTransparency=0.3})end)l:Connect(P.MouseLeave,function()l.Utils.TBT(P,
0.2,{BackgroundTransparency=0})end)return P end local M=l.Utils.Make('Frame',{
Size=UDim2.new(0,250,1,0),Position=UDim2.new(0,105,0,0),BackgroundTransparency=1
,Parent=J})l.Utils.Make('UIListLayout',{FillDirection=Enum.FillDirection.
Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.
SortOrder.LayoutOrder,Parent=M})l.Utils.Make('TextLabel',{LayoutOrder=1,Text=s,
AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.new(0,0,1,0),
BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=20,Parent=M},{
TextColor3='Text'})l.Utils.Make('TextLabel',{LayoutOrder=2,Text=' '..t,
AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.new(0,0,1,0),
BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=20,Parent=M},{
TextColor3='Accent'})l.Utils.Make('TextLabel',{LayoutOrder=3,Text='  '..u,
AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.new(0,0,1,0),
BackgroundTransparency=1,Font=Enum.Font.GothamMedium,TextSize=14,Parent=M},{
TextColor3='SubText'})l.Utils.Make('Frame',{LayoutOrder=4,Size=UDim2.new(0,15,0,
0),BackgroundTransparency=1,Parent=M})local N=l.Utils.Make('Frame',{LayoutOrder=
5,AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.new(0,0,0,24),Parent=M},{
BackgroundColor3='Section'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(1,0),
Parent=N})l.Utils.Make('UIStroke',{Thickness=1,Parent=N},{Color='Stroke'})l.
Utils.Make('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,Padding=UDim.new(0,6),Parent=N})
l.Utils.Make('UIPadding',{PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,12)
,Parent=N})local O=l.Utils.Make('Frame',{Size=UDim2.new(0,8,0,8),
BackgroundColor3=Color3.fromRGB(15,205,105),Parent=N})l.Utils.Make('UICorner',{
CornerRadius=UDim.new(1,0),Parent=O})local P=l.Utils.Make('TextLabel',{Text=
'Loading...',AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.new(0,0,1,0),
BackgroundTransparency=1,Font=Enum.Font.GothamMedium,TextSize=12,Parent=N},{
TextColor3='SubText'})local Q=l.Utils.Make('Frame',{Size=UDim2.new(0,175,0,32),
AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-20,0.5,0),
BackgroundTransparency=1,Parent=J})Q.Visible=x local R=l.Utils.Make('Frame',{
Size=UDim2.new(1,0,1,0),Parent=Q},{BackgroundColor3='Section'})l.Utils.Make(
'UICorner',{CornerRadius=UDim.new(1,0),Parent=R})l.Utils.Make('UIStroke',{Parent
=R},{Color='Stroke'})l.Utils.Make('ImageLabel',{Size=UDim2.new(0,16,0,16),
Position=UDim2.new(1,-24,0.5,0),AnchorPoint=Vector2.new(0,0.5),
BackgroundTransparency=1,Image='rbxassetid://3926305904',ImageRectOffset=Vector2
.new(964,324),ImageRectSize=Vector2.new(36,36),Parent=Q},{ImageColor3='SubText'}
)local S=l.Utils.Make('TextBox',{Size=UDim2.new(1,-40,1,0),Position=UDim2.new(0,
12,0,0),BackgroundTransparency=1,PlaceholderText='Search...',Text='',Font=Enum.
Font.GothamMedium,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,
ClearTextOnFocus=false,Parent=Q},{TextColor3='Text',PlaceholderColor3='SubText'}
)local T=l.Utils.Make('CanvasGroup',{Name='FloatingWidget',Size=UDim2.new(0,50,0
,50),Position=UDim2.new(0.5,0,0.1,0),AnchorPoint=Vector2.new(0.5,0.5),
GroupTransparency=1,Visible=false,ZIndex=15,Parent=y},{BackgroundColor3=
'Sidebar'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(1,0),Parent=T})l.Utils
.Make('UIStroke',{Thickness=2,Parent=T},{Color='Accent'})l.Utils.Make(
'ImageLabel',{Size=UDim2.new(0,26,0,26),Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,Image=
'rbxassetid://72958619361915',ZIndex=16,Parent=T},{ImageColor3='Text'})local U=l
.Utils.Make('TextButton',{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text=
'',ZIndex=17,Parent=T})local V=l.Utils.Make('TextButton',{Size=UDim2.new(0,140,0
,40),AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,-60),Text=
'Open Menu',Font=Enum.Font.GothamBold,TextSize=14,Visible=false,ZIndex=15,Parent
=y},{BackgroundColor3='Sidebar',TextColor3='Text'})l.Utils.Make('UICorner',{
CornerRadius=UDim.new(0,8),Parent=V})l.Utils.Make('UIStroke',{ApplyStrokeMode=
Enum.ApplyStrokeMode.Border,Thickness=2,Parent=V},{Color='Accent'})local 
function W()if D.Visible then l.Utils.TBT(D,0.3,{GroupTransparency=1,Size=UDim2.
new(0,700,0,400)},Enum.EasingStyle.Back,Enum.EasingDirection.In).Completed:Wait(
)D.Visible=false if a.CloserType=='Floating Logo'then T.Visible=true T.Size=
UDim2.new(0,0,0,0)l.Utils.TBT(T,0.4,{Size=UDim2.new(0,50,0,50),GroupTransparency
=0},Enum.EasingStyle.Back,Enum.EasingDirection.Out)else V.Visible=true V.
BackgroundTransparency=1 l.Utils.TBT(V,0.4,{Position=UDim2.new(0.5,0,0,10),
BackgroundTransparency=0},Enum.EasingStyle.Back,Enum.EasingDirection.Out)end
else if a.CloserType=='Floating Logo'then l.Utils.TBT(T,0.3,{Size=UDim2.new(0,0,
0,0),GroupTransparency=1},Enum.EasingStyle.Back,Enum.EasingDirection.In).
Completed:Wait()T.Visible=false else l.Utils.TBT(V,0.3,{Position=UDim2.new(0.5,0
,0,-50)},Enum.EasingStyle.Back,Enum.EasingDirection.In).Completed:Wait()V.
Visible=false end D.Visible=true l.Utils.TBT(D,0.4,{GroupTransparency=0,Size=w},
Enum.EasingStyle.Back,Enum.EasingDirection.Out)end end l:Connect(U.
MouseButton1Click,W)l:Connect(V.MouseButton1Click,W)L('Green',3,function()l:
ToggleTheme()end)L('Yellow',2,W)L('Red',1,function()if D:FindFirstChild(
'CloseConfirmationOverlay')then return end local X=l.Utils.Make('Frame',{Name=
'CloseConfirmationOverlay',Size=UDim2.new(1,0,1,0),BackgroundColor3=Color3.new(0
,0,0),BackgroundTransparency=1,ZIndex=100,Parent=D})l.Utils.Make('UICorner',{
CornerRadius=UDim.new(0,14),Parent=X})local Y=l.Utils.Make('Frame',{Size=UDim2.
new(0,280,0,140),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,
20),BackgroundTransparency=1,ZIndex=101,Parent=X},{BackgroundColor3='Section'})l
.Utils.Make('UICorner',{CornerRadius=UDim.new(0,12),Parent=Y})local Z=l.Utils.
Make('UIStroke',{Thickness=1,Transparency=1,Parent=Y},{Color='Stroke'})local _=l
.Utils.Make('TextLabel',{Text='Close Script?',Size=UDim2.new(1,0,0,30),Position=
UDim2.new(0,0,0,15),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=
18,TextTransparency=1,ZIndex=102,Parent=Y},{TextColor3='Text'})local aa=l.Utils.
Make('TextLabel',{Text='Are you sure you want to exit?',Size=UDim2.new(1,0,0,20)
,Position=UDim2.new(0,0,0,45),BackgroundTransparency=1,Font=Enum.Font.
GothamMedium,TextSize=13,TextTransparency=1,ZIndex=102,Parent=Y},{TextColor3=
'SubText'})local ab=l.Utils.Make('Frame',{Size=UDim2.new(1,-40,0,35),Position=
UDim2.new(0,20,1,-50),BackgroundTransparency=1,ZIndex=102,Parent=Y})l.Utils.
Make('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,
HorizontalAlignment=Enum.HorizontalAlignment.Center,Padding=UDim.new(0.06,0),
SortOrder=Enum.SortOrder.LayoutOrder,Parent=ab})local ac=l.Utils.Make(
'TextButton',{LayoutOrder=1,Text='Continue',Size=UDim2.new(0.47,0,1,0),Font=Enum
.Font.GothamMedium,TextSize=13,AutoButtonColor=false,BackgroundTransparency=1,
TextTransparency=1,ZIndex=103,Parent=ab},{BackgroundColor3='Sidebar',TextColor3=
'Text'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(0,8),Parent=ac})local ad=
l.Utils.Make('UIStroke',{Thickness=1,Transparency=1,Parent=ac},{Color='Stroke'})
local ae=l.Utils.Make('TextButton',{LayoutOrder=2,Text='Close',Size=UDim2.new(
0.47,0,1,0),Font=Enum.Font.GothamBold,TextSize=13,AutoButtonColor=false,
BackgroundTransparency=1,TextTransparency=1,ZIndex=103,Parent=ab},{
BackgroundColor3='Red',TextColor3='Text'})l.Utils.Make('UICorner',{CornerRadius=
UDim.new(0,8),Parent=ae})l.Utils.TBT(X,0.3,{BackgroundTransparency=0.4})l.Utils.
TBT(Y,0.4,{Position=UDim2.new(0.5,0,0.5,0),BackgroundTransparency=0},Enum.
EasingStyle.Back,Enum.EasingDirection.Out)l.Utils.TBT(Z,0.3,{Transparency=0})l.
Utils.TBT(_,0.3,{TextTransparency=0})l.Utils.TBT(aa,0.3,{TextTransparency=0})l.
Utils.TBT(ac,0.3,{BackgroundTransparency=0,TextTransparency=0})l.Utils.TBT(ad,
0.3,{Transparency=0})l.Utils.TBT(ae,0.3,{BackgroundTransparency=0,
TextTransparency=0})l:Connect(ac.MouseEnter,function()l.Utils.TBT(ad,0.2,{Color=
l.CurrentTheme.Accent})end)l:Connect(ac.MouseLeave,function()l.Utils.TBT(ad,0.2,
{Color=l.CurrentTheme.Stroke})end)local af=Instance.new('UIScale',ae)l:Connect(
ae.MouseEnter,function()l.Utils.TBT(af,0.2,{Scale=1.05})end)l:Connect(ae.
MouseLeave,function()l.Utils.TBT(af,0.2,{Scale=1})end)local function ag()l.Utils
.TBT(X,0.3,{BackgroundTransparency=1})local ah=l.Utils.TBT(Y,0.3,{Position=UDim2
.new(0.5,0,0.5,20),BackgroundTransparency=1},Enum.EasingStyle.Back,Enum.
EasingDirection.In)l.Utils.TBT(Z,0.2,{Transparency=1})l.Utils.TBT(_,0.2,{
TextTransparency=1})l.Utils.TBT(aa,0.2,{TextTransparency=1})l.Utils.TBT(ac,0.2,{
BackgroundTransparency=1,TextTransparency=1})l.Utils.TBT(ad,0.2,{Transparency=1}
)l.Utils.TBT(ae,0.2,{BackgroundTransparency=1,TextTransparency=1})ah.Completed:
Connect(function()X:Destroy()end)end l:Connect(ac.MouseButton1Click,function()l.
Utils.CreateRipple(ac)ag()end)l:Connect(ae.MouseButton1Click,function()l.Utils.
TBT(D,0.3,{GroupTransparency=1,Size=UDim2.new(0,700,0,400)},Enum.EasingStyle.
Back,Enum.EasingDirection.In)task.delay(0.3,function()l:Destroy()end)end)end)
local aa=Instance.new('Frame')aa.Size=UDim2.new(1,-60,1,-60)aa.Position=UDim2.
new(0,60,0,60)aa.BackgroundTransparency=1 aa.ClipsDescendants=true aa.Parent=D
local ab,ac,ad,ae J.InputBegan:Connect(function(af)if af.UserInputType==Enum.
UserInputType.MouseButton1 or af.UserInputType==Enum.UserInputType.Touch then ab
=true ad=af.Position ae=D.Position end end)J.InputChanged:Connect(function(af)if
af.UserInputType==Enum.UserInputType.MouseMovement or af.UserInputType==Enum.
UserInputType.Touch then ac=af end end)l:Connect(c.InputChanged,function(af)if
af==ac and ab then local ag=af.Position-ad D.Position=UDim2.new(ae.X.Scale,ae.X.
Offset+ag.X,ae.Y.Scale,ae.Y.Offset+ag.Y)end end)l:Connect(c.InputEnded,function(
af)if af.UserInputType==Enum.UserInputType.MouseButton1 or af.UserInputType==
Enum.UserInputType.Touch then ab=false end end)r={MainFrame=D,TabsContainer=G,
PagesContainer=aa,Tabs={},CurrentTab=nil,ToggleMenu=W}function r:SetOnlineStatus
(af)P.Text=tostring(af)l.Utils.TBT(O,0.4,{BackgroundColor3=Color3.fromRGB(255,
255,255)})task.delay(0.4,function()l.Utils.TBT(O,0.4,{BackgroundColor3=Color3.
fromRGB(15,205,105)})end)end function r:SelectTab(af)if self.CurrentTab==af.Btn
then return end if S and S.Text~=''then S.Text=''end self.CurrentTab=af.Btn for
ag,ah in ipairs(self.Tabs)do local X=(ah.Btn==af.Btn)if X then ah.Page.Visible=
true ah.Page.Position=UDim2.new(0,0,0,25)l.Utils.TBT(ah.Page,0.3,{Position=UDim2
.new(0,0,0,5)},Enum.EasingStyle.Quint)l.ThemeObjects[ah.Icon]={ImageColor3=
'Accent'}l.ThemeObjects[ah.Indicator]={BackgroundColor3='Accent'}local Y=ah.
Indicator:FindFirstChild('DuskShine_Gradient')if Y then Y:Destroy()end ah.
Indicator.BackgroundColor3=l.CurrentTheme.Accent ah.Icon.ImageColor3=l.
CurrentTheme.Accent l.Utils.TBT(ah.Icon,0.3,{Size=UDim2.new(1.15,0,1.15,0),
Rotation=-12},Enum.EasingStyle.Back)l.Utils.TBT(ah.Indicator,0.3,{
BackgroundTransparency=0})else ah.Page.Visible=false l.ThemeObjects[ah.Icon]={
ImageColor3='SubText'}l.ThemeObjects[ah.Indicator]={BackgroundColor3='SubText'}
local Y=ah.Indicator:FindFirstChild('DuskShine_Gradient')if Y then Y:Destroy()
end ah.Indicator.BackgroundColor3=l.CurrentTheme.SubText ah.Icon.ImageColor3=l.
CurrentTheme.SubText l.Utils.TBT(ah.Icon,0.2,{Size=UDim2.new(1,0,1,0),Rotation=0
})l.Utils.TBT(ah.Indicator,0.2,{BackgroundTransparency=1})end end end function r
:CreateTab(af)af=af or{}local ag=af.Name or'Unknown'local ah=af.Icon or
'18957829775'local X=Instance.new('ScrollingFrame')X.Size=UDim2.new(1,-4,1,-15)X
.Position=UDim2.new(0,0,0,5)X.BackgroundTransparency=1 X.BorderSizePixel=0 X.
ScrollBarThickness=2 X.ScrollBarImageTransparency=0.2 X.Visible=false X.Parent=
self.PagesContainer X.AutomaticCanvasSize=Enum.AutomaticSize.Y X.CanvasSize=
UDim2.new(0,0,0,0)l.ThemeObjects[X]={ScrollBarImageColor3='SubText'}X.
ScrollBarImageColor3=l.CurrentTheme.SubText local Y=Instance.new('UIListLayout',
X)Y.Padding=UDim.new(0,12)Y.SortOrder=Enum.SortOrder.LayoutOrder local Z=
Instance.new('UIPadding',X)Z.PaddingTop=UDim.new(0,10)Z.PaddingLeft=UDim.new(0,
25)Z.PaddingRight=UDim.new(0,25)Z.PaddingBottom=UDim.new(0,15)local _=Instance.
new('ImageButton',self.TabsContainer)_.Size=UDim2.new(0,32,0,32)_.
BackgroundTransparency=1 _.AutoButtonColor=false local ai=Instance.new(
'ImageLabel',_)ai.Size=UDim2.new(1,0,1,0)ai.AnchorPoint=Vector2.new(0.5,0.5)ai.
Position=UDim2.new(0.5,0,0.5,0)ai.BackgroundTransparency=1 ai.Image=
'rbxassetid://'..ah l.ThemeObjects[ai]={ImageColor3='SubText'}ai.ImageColor3=l.
CurrentTheme.SubText local aj=l.Utils.Make('Frame',{Size=UDim2.new(0,4,0.5,0),
Position=UDim2.new(0,-10,0.5,0),AnchorPoint=Vector2.new(0,0.5),
BackgroundTransparency=1,Parent=_,BackgroundColor3=l.CurrentTheme.SubText})l.
ThemeObjects[aj]={BackgroundColor3='SubText'}l.Utils.Make('UICorner',{
CornerRadius=UDim.new(1,0),Parent=aj})local ak={Name=ag,Page=X,Btn=_,Icon=ai,
Indicator=aj,SubPages={}}table.insert(self.Tabs,ak)_.MouseButton1Click:Connect(
function()if r.CurrentTab==ak.Btn then for al,am in ipairs(ak.SubPages)do if am.
Close then am.Close()end end else r:SelectTab(ak)end end)function ak:
CreateButton(al)al=al or{}local am=al.Name or'Button'local an=al.Callback or
function()end local ao=l.Utils.Make('TextButton',{Size=UDim2.new(1,0,0,45),Text=
am,FontFace=j,TextSize=14,AutoButtonColor=false,Parent=X},{BackgroundColor3=
'Section',TextColor3='Text'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(0,10
),Parent=ao})local ap=l.Utils.Make('UIStroke',{ApplyStrokeMode=Enum.
ApplyStrokeMode.Border,Thickness=1.5,Transparency=0.4,Parent=ao},{Color='Accent'
})local aq=Instance.new('UIScale',ao)l:Connect(ao.MouseEnter,function()l.Utils.
TBT(ap,0.25,{Transparency=0,Thickness=2})end)l:Connect(ao.MouseLeave,function()l
.Utils.TBT(ap,0.25,{Transparency=0.4,Thickness=1.5})end)l:Connect(ao.
MouseButton1Click,function()local ar=l.Utils.TBT(aq,0.1,{Scale=0.96},Enum.
EasingStyle.Sine)ar.Completed:Connect(function()l.Utils.TBT(aq,0.2,{Scale=1},
Enum.EasingStyle.Bounce)end)pcall(an)end)return ao end function ak:
CreateCopyLink(al)local am=al.Name or'Link'local an=al.Url or''local ao=al.
NotifyIcon or'10723426722'local ap=al.NotifyLogo or'72958619361915'local aq=l.
Utils.Make('Frame',{Size=UDim2.new(1,0,0,46),Parent=X},{BackgroundColor3=
'Section'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(0,8),Parent=aq})local
ar=l.Utils.Make('UIStroke',{Thickness=1,Parent=aq},{Color='Stroke'})local as=l.
Utils.Make('TextButton',{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text=
'',Parent=aq})l.Utils.Make('TextLabel',{Text=am,Size=UDim2.new(1,-45,0,16),
Position=UDim2.new(0,14,0,8),BackgroundTransparency=1,Font=Enum.Font.GothamBold,
TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,Parent=aq},{TextColor3=
'Text'})l.Utils.Make('TextLabel',{Text=an,Size=UDim2.new(1,-45,0,14),Position=
UDim2.new(0,14,0,26),BackgroundTransparency=1,Font=Enum.Font.GothamMedium,
TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,Parent=aq},{TextColor3=
'SubText'})local at=l.Utils.Make('ImageLabel',{Size=UDim2.new(0,18,0,18),
Position=UDim2.new(1,-30,0.5,-9),BackgroundTransparency=1,Image=
'rbxassetid://10827393433',Parent=aq},{ImageColor3='SubText'})l:Connect(as.
MouseEnter,function()l.Utils.TBT(ar,0.25,{Color=l.CurrentTheme.Accent})l.Utils.
TBT(at,0.25,{ImageColor3=l.CurrentTheme.Accent})end)l:Connect(as.MouseLeave,
function()l.Utils.TBT(ar,0.25,{Color=l.CurrentTheme.Stroke})l.Utils.TBT(at,0.25,
{ImageColor3=l.CurrentTheme.SubText})end)l:Connect(as.MouseButton1Click,function
()l.Utils.CreateRipple(aq)if setclipboard then pcall(function()setclipboard(an)
end)if l and l.Notify then l:Notify('Link Copied!','Copied '..am..
' to clipboard.',3,ao,ap)end else if l and l.Notify then l:Notify('Error',
"Your executor doesn't support clipboard copying.",4)end end end)return aq end
function ak:CreateToggle(al)al=al or{}local am=al.Name or'Toggle'local an=al.
Description or''local ao=al.Flag or am:gsub('%s+','')local ap=l.Utils.
GetConfigValue(ao,al.Default or false)local aq=al.Callback or function()end
local ar=al.Settings l.Flags[ao]=ap local as=a.TransparentUI or false local at=l
.Utils.Make('Frame',{Size=UDim2.new(1,0,0,70),BackgroundTransparency=as and 0.3
or 0,Parent=X},{BackgroundColor3='Section'})l.Utils.Make('UICorner',{
CornerRadius=UDim.new(0,10),Parent=at})if as then local au=l.Utils.Make(
'UIStroke',{Thickness=1,Parent=at},{Color='Stroke'})l:Connect(at.MouseEnter,
function()l.Utils.TBT(au,0.25,{Color=l.CurrentTheme.Accent})end)l:Connect(at.
MouseLeave,function()l.Utils.TBT(au,0.25,{Color=l.CurrentTheme.Stroke})end)end l
.Utils.Make('TextLabel',{Text=am,Size=UDim2.new(1,-70,0,20),Position=UDim2.new(0
,20,0,15),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=16,
TextXAlignment=Enum.TextXAlignment.Left,Parent=at},{TextColor3='Text'})l.Utils.
Make('TextLabel',{Text=an,Size=UDim2.new(1,-90,0,15),Position=UDim2.new(0,20,0,
38),BackgroundTransparency=1,FontFace=j,TextSize=13,TextXAlignment=Enum.
TextXAlignment.Left,Parent=at},{TextColor3='SubText'})local au=l.Utils.Make(
'TextButton',{Text='',Size=UDim2.new(0,48,0,26),AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-20,0.5,0),Parent=at},{BackgroundColor3=ap and'Accent'or
'ToggleOff'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(1,0),Parent=au})
local av=UDim2.new(1,-23,0.5,0)local aw=UDim2.new(0,3,0.5,0)local ax=l.Utils.
Make('Frame',{Size=UDim2.new(0,20,0,20),AnchorPoint=Vector2.new(0,0.5),Position=
ap and av or aw,Parent=au},{BackgroundColor3='Knob'})l.Utils.Make('UICorner',{
CornerRadius=UDim.new(1,0),Parent=ax})if ar then local ay=l.Utils.Make(
'ImageButton',{Size=UDim2.new(0,20,0,20),AnchorPoint=Vector2.new(1,0.5),Position
=UDim2.new(1,-80,0.5,0),BackgroundTransparency=1,Image='rbxassetid://7734053495'
,Parent=at})l.ThemeObjects[ay]={ImageColor3='SubText'}ay.ImageColor3=l.
CurrentTheme.SubText local az=Instance.new('UIScale',ay)l:Connect(ay.MouseEnter,
function()l.Utils.TBT(az,0.2,{Scale=1.15})l.Utils.TBT(ay,0.2,{ImageColor3=l.
CurrentTheme.Accent})end)l:Connect(ay.MouseLeave,function()l.Utils.TBT(az,0.2,{
Scale=1})l.Utils.TBT(ay,0.2,{ImageColor3=l.CurrentTheme.SubText})end)l:Connect(
ay.MouseButton1Click,function()l.Utils.CreateRipple(ay)local aA=l.Utils.TBT(az,
0.1,{Scale=0.85})aA.Completed:Connect(function()l.Utils.TBT(az,0.2,{Scale=1},
Enum.EasingStyle.Bounce)end)pcall(ar)end)end local function ay(az)if l.Flags[ao]
==az then return end l.Flags[ao]=az l.ThemeObjects[au]['BackgroundColor3']=az
and'Accent'or'ToggleOff'local aA=az and l.CurrentTheme.Accent or l.CurrentTheme.
ToggleOff l.Utils.TBT(au,0.25,{BackgroundColor3=aA})l.Utils.TBT(ax,0.25,{
Position=az and av or aw})if az then l.Utils.ApplyGradient(au,l.CurrentTheme.
Accent)else local aB=au:FindFirstChild('DuskShine_Gradient')if aB then aB:
Destroy()end end pcall(aq,az)end l.ConfigUpdaters[ao]=function(az)ay(az)end l:
Connect(au.MouseButton1Click,function()ay(not l.Flags[ao])end)task.spawn(
function()pcall(aq,l.Flags[ao])end)return{Container=at,SetState=ay,GetValue=
function()return l.Flags[ao]end}end function ak:CreateSubPage(al)al=al or{}local
am=al.Name or'Sub Page'local an=l.Utils.Make('Frame',{Name='CustomSubPage_'..am:
gsub('%s+',''),Size=UDim2.new(1,0,1,0),Position=UDim2.new(0,0,0,0),
BackgroundTransparency=1,BorderSizePixel=0,Visible=false,ZIndex=100,Parent=X})
local ao=l.Utils.Make('Frame',{Size=UDim2.new(1,0,0,40),BackgroundTransparency=1
,Parent=an})local ap=l.Utils.Make('TextButton',{Text='\u{2796}',Size=UDim2.new(0
,34,0,34),Position=UDim2.new(1,-10,0,10),AnchorPoint=Vector2.new(1,0),Font=Enum.
Font.GothamBold,TextSize=14,Parent=ao},{BackgroundColor3='Section',TextColor3=
'SubText'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(0,6),Parent=ap})l.
Utils.Make('UIStroke',{Parent=ap},{Color='Stroke'})l:Connect(ap.MouseEnter,
function()ap.BackgroundColor3=l.CurrentTheme.Stroke end)l:Connect(ap.MouseLeave,
function()ap.BackgroundColor3=l.CurrentTheme.Section end)l.Utils.Make(
'TextLabel',{Text=am,Size=UDim2.new(1,-60,0,20),Position=UDim2.new(0,15,0,17),
BackgroundTransparency=1,Font=Enum.Font.GothamBlack,TextSize=16,TextXAlignment=
Enum.TextXAlignment.Left,Parent=an},{TextColor3='Text'})local aq=l.Utils.Make(
'ScrollingFrame',{Size=UDim2.new(1,0,1,-50),Position=UDim2.new(0,0,0,50),
BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=2,
AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(0,0,0,0),Parent=an
},{ScrollBarImageColor3='SubText'})l.Utils.Make('UIListLayout',{Padding=UDim.
new(0,12),SortOrder=Enum.SortOrder.LayoutOrder,Parent=aq})l.Utils.Make(
'UIPadding',{PaddingTop=UDim.new(0,5),PaddingLeft=UDim.new(0,12),PaddingRight=
UDim.new(0,12),PaddingBottom=UDim.new(0,15),Parent=aq})local ar={}local as=
Vector2.new(0,0)local function at()if not an.Visible then return end an.Visible=
false for au,av in ipairs(ar)do if av then av.Visible=true end end ar={}X.
ScrollingEnabled=true X.CanvasPosition=as end l:Connect(ap.MouseButton1Click,at)
l:Connect(X:GetPropertyChangedSignal('Visible'),function()if not X.Visible and
an.Visible then an.Visible=false for au,av in ipairs(ar)do if av then av.Visible
=true end end ar={}X.ScrollingEnabled=true X.CanvasPosition=as end end)local 
function au()if an.Visible then return end ar={}for av,aw in ipairs(X:
GetChildren())do if aw:IsA('GuiObject')and aw.Visible and aw~=an and not aw:IsA(
'UIListLayout')and not aw:IsA('UIPadding')then table.insert(ar,aw)aw.Visible=
false end end as=X.CanvasPosition X.ScrollingEnabled=false X.CanvasPosition=
Vector2.new(0,0)an.Visible=true end local av={Container=aq,Open=au,Close=at}
table.insert(ak.SubPages,av)return av end function ak:CreateSlider(al)al=al or{}
local am=al.Name or'Slider'local an=al.Min or 0 local ao=al.Max or 100 local ap=
al.Flag or am:gsub('%s+','')local aq=l.Utils.GetConfigValue(ap,al.Default or an)
local ar=al.Callback or function()end l.Flags[ap]=aq local as=l.Utils.Make(
'Frame',{Size=UDim2.new(1,0,0,60),Parent=X},{BackgroundColor3='Section'})l.Utils
.Make('UICorner',{CornerRadius=UDim.new(0,10),Parent=as})l.Utils.Make(
'TextLabel',{Text=am,Size=UDim2.new(1,-100,0,20),Position=UDim2.new(0,15,0,10),
BackgroundTransparency=1,FontFace=j,TextSize=14,TextXAlignment=Enum.
TextXAlignment.Left,Parent=as},{TextColor3='Text'})local at=l.Utils.Make('Frame'
,{Size=UDim2.new(0,45,0,22),Position=UDim2.new(1,-60,0,9),Parent=as},{
BackgroundColor3='Sidebar'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(0,6),
Parent=at})l.Utils.Make('UIStroke',{Parent=at},{Color='Stroke'})local au=l.Utils
.Make('TextBox',{Text=tostring(aq),Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,FontFace=j,TextSize=13,ClearTextOnFocus=false,Parent=at
},{TextColor3='Text'})local av=l.Utils.Make('Frame',{Size=UDim2.new(1,-30,0,6),
Position=UDim2.new(0,15,0,40),Parent=as},{BackgroundColor3='Sidebar'})l.Utils.
Make('UICorner',{CornerRadius=UDim.new(1,0),Parent=av})local aw=math.clamp((aq-
an)/(ao-an),0,1)local ax=l.Utils.Make('Frame',{Size=UDim2.new(aw,0,1,0),Parent=
av},{BackgroundColor3='Accent'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(1
,0),Parent=ax})local ay=l.Utils.Make('TextButton',{Size=UDim2.new(1,0,1,20),
Position=UDim2.new(0,0,0.5,0),AnchorPoint=Vector2.new(0,0.5),
BackgroundTransparency=1,Text='',Parent=av})local az=false local function aA(aB)
aB=math.clamp(aB,an,ao)l.Flags[ap]=aB au.Text=tostring(aB)ax.Size=UDim2.new((aB-
an)/(ao-an),0,1,0)pcall(ar,aB)end local function aB(aC)local aD=UDim2.new(math.
clamp((aC.Position.X-av.AbsolutePosition.X)/av.AbsoluteSize.X,0,1),0,1,0)ax.Size
=aD local aE=math.floor(an+((ao-an)*aD.X.Scale))if l.Flags[ap]~=aE then l.Flags[
ap]=aE au.Text=tostring(aE)pcall(ar,aE)end end l:Connect(ay.InputBegan,function(
aC)if aC.UserInputType==Enum.UserInputType.MouseButton1 or aC.UserInputType==
Enum.UserInputType.Touch then az=true aB(aC)end end)l:Connect(c.InputEnded,
function(aC)if aC.UserInputType==Enum.UserInputType.MouseButton1 or aC.
UserInputType==Enum.UserInputType.Touch then az=false end end)l:Connect(c.
InputChanged,function(aC)if az and(aC.UserInputType==Enum.UserInputType.
MouseMovement or aC.UserInputType==Enum.UserInputType.Touch)then aB(aC)end end)
au.FocusLost:Connect(function()local aC=tonumber(au.Text:match('%d+'))if aC then
aA(aC)else au.Text=tostring(l.Flags[ap])end end)l.ConfigUpdaters[ap]=aA return{
SetValue=aA,GetValue=function()return l.Flags[ap]end}end function ak:
CreateDropdown(al)al=al or{}local am=al.Name or'Dropdown'local an=al.Options or{
}local ao=al.Flag or am:gsub('%s+','')local ap=l.Utils.GetConfigValue(ao,al.
Default or an[1]or'Select...')local aq=al.Callback or function()end l.Flags[ao]=
ap local ar=l.Utils.Make('Frame',{Size=UDim2.new(1,0,0,40),
BackgroundTransparency=1,Parent=X})l.Utils.Make('TextLabel',{Text=am,Size=UDim2.
new(0.5,0,1,0),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=13,
TextXAlignment=Enum.TextXAlignment.Left,Parent=ar},{TextColor3='Text'})local as=
l.Utils.Make('TextButton',{Text=tostring(ap),Size=UDim2.new(0.48,0,0,30),
Position=UDim2.new(0.52,0,0.5,-15),Font=Enum.Font.Gotham,TextSize=12,Parent=ar},
{BackgroundColor3='Sidebar',TextColor3='Text'})l.Utils.Make('UICorner',{
CornerRadius=UDim.new(0,6),Parent=as})l.Utils.Make('UIStroke',{Parent=as},{Color
='Stroke'})local at=l.Utils.Make('ScrollingFrame',{Size=UDim2.new(0.48,0,0,0),
Position=UDim2.new(0.52,0,0.5,18),ZIndex=15,ScrollBarThickness=2,Visible=false,
Parent=ar},{BackgroundColor3='Section'})l.Utils.Make('UICorner',{CornerRadius=
UDim.new(0,6),Parent=at})l.Utils.Make('UIStroke',{Parent=at},{Color='Stroke'})
local au=false local function av()au=false at.Visible=false at.Size=UDim2.new(
0.48,0,0,0)end local function aw(ax)an=ax or an for ay,az in ipairs(at:
GetChildren())do if az:IsA('TextButton')then az:Destroy()end end local ay=0 for
az,aA in ipairs(an)do local aB=l.Utils.Make('TextButton',{Text=tostring(aA),Size
=UDim2.new(1,0,0,25),Position=UDim2.new(0,0,0,ay),BackgroundTransparency=1,Font=
Enum.Font.Gotham,TextSize=12,ZIndex=16,Parent=at},{TextColor3='SubText'})l:
Connect(aB.MouseButton1Click,function()as.Text=tostring(aA)l.Flags[ao]=aA av()
pcall(aq,aA)end)ay=ay+25 end at.CanvasSize=UDim2.new(0,0,0,ay)if au then at.Size
=UDim2.new(0.48,0,0,math.min(ay,150))end end l:Connect(as.MouseButton1Click,
function()au=not au if au then aw()at.Visible=true at.Size=UDim2.new(0.48,0,0,
math.min(at.CanvasSize.Y.Offset,150))else av()end end)aw()local function ax(ay)
as.Text=tostring(ay)l.Flags[ao]=ay pcall(aq,ay)end l.ConfigUpdaters[ao]=ax
return{SetValue=ax,Refresh=aw,GetValue=function()return l.Flags[ao]end}end
function ak:CreateKeybind(al)al=al or{}local am=al.Name or'Keybind'local an=al.
Flag or am:gsub('%s+','')local ao=l.Utils.GetConfigValue(an,al.Default or Enum.
KeyCode.Unknown)local ap=al.Callback or function()end l.Flags[an]=ao local aq=l.
Utils.Make('Frame',{Size=UDim2.new(1,0,0,60),Parent=X},{BackgroundColor3=
'Section'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(0,10),Parent=aq})l.
Utils.Make('TextLabel',{Text=am,Size=UDim2.new(1,-100,0,20),Position=UDim2.new(0
,15,0.5,-10),BackgroundTransparency=1,FontFace=j,TextSize=14,TextXAlignment=Enum
.TextXAlignment.Left,Parent=aq},{TextColor3='Text'})local ar=l.Utils.Make(
'TextButton',{Size=UDim2.new(0,80,0,34),AnchorPoint=Vector2.new(1,0.5),Position=
UDim2.new(1,-15,0.5,0),FontFace=j,TextSize=13,AutoButtonColor=false,Text=ao.Name
or'None',Parent=aq},{BackgroundColor3='Sidebar',TextColor3='SubText'})l.Utils.
Make('UICorner',{CornerRadius=UDim.new(0,8),Parent=ar})l.Utils.Make('UIStroke',{
Thickness=1,Parent=ar},{Color='Stroke'})local as=false local at l:Connect(ar.
MouseButton1Click,function()if as then return end as=true ar.Text='...'l.Utils.
TBT(ar,0.2,{TextColor3=l.CurrentTheme.Accent})at=c.InputBegan:Connect(function(
au)local av=au.UserInputType==Enum.UserInputType.Keyboard local aw=au.
UserInputType==Enum.UserInputType.MouseButton1 or au.UserInputType==Enum.
UserInputType.MouseButton2 or au.UserInputType==Enum.UserInputType.MouseButton3
if av or aw then local ax=av and au.KeyCode or au.UserInputType if ax==Enum.
KeyCode.Escape then ax=Enum.KeyCode.Unknown end l.Flags[an]=ax ar.Text=ax.Name
as=false l.Utils.TBT(ar,0.2,{TextColor3=l.CurrentTheme.SubText})pcall(ap,ax)if
at then at:Disconnect()end end end)end)local function au(av)l.Flags[an]=av ar.
Text=av and av.Name or'None'pcall(ap,av)end l.ConfigUpdaters[an]=au return{
SetValue=au,GetValue=function()return l.Flags[an]end}end function ak:
CreateUIXPanel(al)al=al or{}local am=al.Min or 25 local an=al.Max or 175 local
ao=al.ScaleFlag or'UIScaleSize'local ap=l.Utils.GetConfigValue(ao,al.
DefaultScale or 100)local aq=al.ScaleCallback or function()end local ar=al.
ColorFlag or'ThemeAccent'local as=l.Utils.GetConfigValue(ar,al.DefaultColor or
Color3.new(1,1,1))local at=al.ColorCallback or function()end l.Flags[ao]=ap l.
Flags[ar]=as local au=a.TransparentUI or false local av=l.Utils.Make('Frame',{
Size=UDim2.new(1,0,0,95),BackgroundTransparency=au and 0.3 or 0,Parent=X},{
BackgroundColor3='Section'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(0,10)
,Parent=av})if au then local aw=l.Utils.Make('UIStroke',{Thickness=1,Parent=av},
{Color='Stroke'})l:Connect(av.MouseEnter,function()l.Utils.TBT(aw,0.25,{Color=l.
CurrentTheme.Accent})end)l:Connect(av.MouseLeave,function()l.Utils.TBT(aw,0.25,{
Color=l.CurrentTheme.Stroke})end)end l.Utils.Make('TextLabel',{Text='SCALE',Size
=UDim2.new(0,50,0,20),Position=UDim2.new(0,15,0,15),BackgroundTransparency=1,
Font=Enum.Font.GothamBlack,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,
Parent=av},{TextColor3='SubText'})local aw=l.Utils.Make('Frame',{Size=UDim2.new(
0,45,0,22),Position=UDim2.new(1,-60,0,14),Parent=av},{BackgroundColor3='Sidebar'
})l.Utils.Make('UICorner',{CornerRadius=UDim.new(0,6),Parent=aw})l.Utils.Make(
'UIStroke',{Parent=aw},{Color='Stroke'})local ax=l.Utils.Make('TextBox',{Text=
tostring(ap),Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Font=Enum.Font.
GothamBold,TextSize=12,ClearTextOnFocus=false,Parent=aw},{TextColor3='Text'})
local ay=l.Utils.Make('Frame',{Size=UDim2.new(1,-150,0,6),Position=UDim2.new(0,
75,0,22),Parent=av},{BackgroundColor3='Sidebar'})l.Utils.Make('UICorner',{
CornerRadius=UDim.new(1,0),Parent=ay})local az=math.clamp((ap-am)/(an-am),0,1)
local aA=l.Utils.Make('Frame',{Size=UDim2.new(az,0,1,0),Parent=ay},{
BackgroundColor3='Accent'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(1,0),
Parent=aA})local aB=l.Utils.Make('Frame',{Size=UDim2.new(0,14,0,14),Position=
UDim2.new(az,0,0.5,0),AnchorPoint=Vector2.new(0.5,0.5),Parent=ay},{
BackgroundColor3='Text'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(1,0),
Parent=aB})local aC=l.Utils.Make('TextButton',{Size=UDim2.new(1,0,1,24),Position
=UDim2.new(0,0,0.5,0),AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,
Text='',Parent=ay})l.Utils.Make('TextLabel',{Text='COLOR',Size=UDim2.new(0,50,0,
20),Position=UDim2.new(0,15,0,57),BackgroundTransparency=1,Font=Enum.Font.
GothamBlack,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,Parent=av},{
TextColor3='SubText'})local aD=l.Utils.Make('Frame',{Size=UDim2.new(0,45,0,20),
Position=UDim2.new(1,-60,0,57),BackgroundColor3=as,Parent=av})l.Utils.Make(
'UICorner',{CornerRadius=UDim.new(0,6),Parent=aD})l.Utils.Make('UIStroke',{Color
=Color3.new(0,0,0),Thickness=1,Parent=aD})local aE=l.Utils.Make('ImageButton',{
Size=UDim2.new(1,-150,0,12),Position=UDim2.new(0,75,0,61),BackgroundColor3=
Color3.new(1,1,1),AutoButtonColor=false,Parent=av})l.Utils.Make('UICorner',{
CornerRadius=UDim.new(0,4),Parent=aE})local aF=Instance.new('UIGradient')aF.
Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(255,0,0)),
ColorSequenceKeypoint.new(0.17,Color3.fromRGB(255,255,0)),ColorSequenceKeypoint.
new(0.33,Color3.fromRGB(0,255,0)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(0
,255,255)),ColorSequenceKeypoint.new(0.67,Color3.fromRGB(0,0,255)),
ColorSequenceKeypoint.new(0.83,Color3.fromRGB(255,0,255)),ColorSequenceKeypoint.
new(1,Color3.fromRGB(255,0,0))}aF.Parent=aE local aG,aH,aI=as:ToHSV()local aJ=l.
Utils.Make('Frame',{Size=UDim2.new(0,4,1,6),Position=UDim2.new(aG,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),BackgroundColor3=Color3.new(1,1,1),BorderColor3
=Color3.new(0,0,0),BorderSizePixel=1,Parent=aE})local aK=false local function aL
(aM)aM=math.clamp(aM,am,an)ax.Text=tostring(aM)local aN=(aM-am)/math.max(an-am,1
)l.Utils.TBT(aA,0.1,{Size=UDim2.new(aN,0,1,0)})l.Utils.TBT(aB,0.1,{Position=
UDim2.new(aN,0,0.5,0)})local aO=(l.Flags[ao]~=aM)l.Flags[ao]=aM if l.UpdateScale
then l:UpdateScale(aM)end if aO then pcall(aq,aM)end end local function aM(aN)if
ay and ay.AbsoluteSize.X>0 then local aO=math.clamp((aN.Position.X-ay.
AbsolutePosition.X)/ay.AbsoluteSize.X,0,1)local aP=math.floor(am+((an-am)*aO))
aL(aP)end end l:Connect(aC.InputBegan,function(aN)if aN.UserInputType==Enum.
UserInputType.MouseButton1 or aN.UserInputType==Enum.UserInputType.Touch then aK
=true aM(aN)end end)l:Connect(c.InputEnded,function(aN)if aN.UserInputType==Enum
.UserInputType.MouseButton1 or aN.UserInputType==Enum.UserInputType.Touch then
aK=false end end)l:Connect(c.InputChanged,function(aN)if aK and(aN.UserInputType
==Enum.UserInputType.MouseMovement or aN.UserInputType==Enum.UserInputType.Touch
)then aM(aN)end end)ax.FocusLost:Connect(function()local aN=tonumber(ax.Text:
match('%d+'))if aN then aL(aN)else ax.Text=tostring(l.Flags[ao])end end)local aN
=false local function aO(aP)if aE and aE.AbsoluteSize.X>0 then local aQ=math.
clamp((aP.Position.X-aE.AbsolutePosition.X)/aE.AbsoluteSize.X,0,1)aJ.Position=
UDim2.new(aQ,0,0.5,0)local aR=Color3.fromHSV(aQ,1,1)aD.BackgroundColor3=aR if l.
Flags[ar]~=aR then l.Flags[ar]=aR pcall(at,aR)end end end l:Connect(aE.
InputBegan,function(aP)if aP.UserInputType==Enum.UserInputType.MouseButton1 or
aP.UserInputType==Enum.UserInputType.Touch then aN=true aO(aP)end end)l:Connect(
c.InputEnded,function(aP)if aP.UserInputType==Enum.UserInputType.MouseButton1 or
aP.UserInputType==Enum.UserInputType.Touch then aN=false end end)l:Connect(c.
InputChanged,function(aP)if aN and(aP.UserInputType==Enum.UserInputType.
MouseMovement or aP.UserInputType==Enum.UserInputType.Touch)then aO(aP)end end)l
.ConfigUpdaters[ao]=aL l.ConfigUpdaters[ar]=function(aP)if typeof(aP)=='Color3'
then l.Flags[ar]=aP aD.BackgroundColor3=aP local aQ=aP:ToHSV()aJ.Position=UDim2.
new(aQ,0,0.5,0)pcall(at,aP)end end task.spawn(function()if l.Flags[ao]then aL(l.
Flags[ao])pcall(aq,l.Flags[ao])end if l.Flags[ar]and typeof(l.Flags[ar])==
'Color3'then local aP=l.Flags[ar]aD.BackgroundColor3=aP local aQ=aP:ToHSV()aJ.
Position=UDim2.new(aQ,0,0.5,0)pcall(at,aP)end end)return{Container=av,SetMin=
function(aP)am=aP aL(l.Flags[ao])end,SetMax=function(aP)an=aP aL(l.Flags[ao])end
}end function ak:CreateInput(al)al=al or{}local am=al.Name or'Input'local an=al.
Placeholder or'Type here...'local ao=al.Flag or am:gsub('%s+','')local ap=l.
Utils.GetConfigValue(ao,al.Default or'')local aq=al.ClearTextOnFocus or false
local ar=al.Callback or function()end l.Flags[ao]=ap local as=l.Utils.Make(
'Frame',{Size=UDim2.new(1,0,0,60),Parent=X},{BackgroundColor3='Section'})l.Utils
.Make('UICorner',{CornerRadius=UDim.new(0,10),Parent=as})l.Utils.Make(
'TextLabel',{Text=am,Size=UDim2.new(0.4,0,1,0),Position=UDim2.new(0,15,0,0),
BackgroundTransparency=1,FontFace=j,TextSize=14,TextXAlignment=Enum.
TextXAlignment.Left,Parent=as},{TextColor3='Text'})local at=l.Utils.Make('Frame'
,{Size=UDim2.new(0.5,0,0,34),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1
,-15,0.5,0),Parent=as},{BackgroundColor3='Sidebar'})l.Utils.Make('UICorner',{
CornerRadius=UDim.new(0,8),Parent=at})local au=l.Utils.Make('TextBox',{Size=
UDim2.new(1,-20,1,0),Position=UDim2.new(0,10,0,0),BackgroundTransparency=1,
PlaceholderText=an,Text=ap,FontFace=j,TextSize=13,ClearTextOnFocus=aq,Parent=at}
,{TextColor3='Text',PlaceholderColor3='SubText'})l:Connect(au.FocusLost,function
(av)l.Flags[ao]=au.Text pcall(ar,au.Text)end)local function av(aw)au.Text=
tostring(aw)l.Flags[ao]=au.Text pcall(ar,au.Text)end l.ConfigUpdaters[ao]=av
return{SetValue=av,GetValue=function()return l.Flags[ao]end}end function ak:
CreateSection(al)al=al or{}local am=al.Name or'Section'local an=l.Utils.Make(
'TextLabel',{Text=am,Size=UDim2.new(1,0,0,35),BackgroundTransparency=1,FontFace=
j,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,Parent=X},{TextColor3=
'SubText'})l.Utils.Make('UIPadding',{PaddingTop=UDim.new(0,15),Parent=an})return
{SetText=function(ao)an.Text=ao end}end function ak:CreateDivider(al)al=al or{}
local am=al.Text or''local an=al.Parent or X local ao=al.LayoutOrder or 0 local
ap=l.Utils.Make('Frame',{Size=UDim2.new(1,0,0,30),BackgroundTransparency=1,
LayoutOrder=ao,Parent=an})local aq=l.Utils.Make('UIListLayout',{FillDirection=
Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
HorizontalAlignment=Enum.HorizontalAlignment.Center,Padding=UDim.new(0,12),
SortOrder=Enum.SortOrder.LayoutOrder,Parent=ap})local ar=l.Utils.Make('Frame',{
LayoutOrder=1,Size=UDim2.new(0.35,0,0,1),BorderSizePixel=0,Parent=ap},{
BackgroundColor3='Stroke'})local as=Instance.new('UIGradient',ar)as.Transparency
=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(
1,0)})local at=l.Utils.Make('TextLabel',{LayoutOrder=2,Text=am,AutomaticSize=
Enum.AutomaticSize.X,Size=UDim2.new(0,0,1,0),BackgroundTransparency=1,Font=Enum.
Font.GothamMedium,TextSize=12,Parent=ap},{TextColor3='SubText'})local au=l.Utils
.Make('Frame',{LayoutOrder=3,Size=UDim2.new(0.35,0,0,1),BorderSizePixel=0,Parent
=ap},{BackgroundColor3='Stroke'})local av=Instance.new('UIGradient',au)av.
Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),
NumberSequenceKeypoint.new(1,1)})return{SetText=function(aw)at.Text=aw end}end
function ak:CreateLabel(al)al=al or{}local am=al.Text or'Label'local an=al.Icon
local ao=l.Utils.Make('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.
AutomaticSize.Y,BackgroundTransparency=1,Parent=X})l.Utils.Make('UIListLayout',{
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,Padding=UDim.new(0,12),SortOrder=Enum.SortOrder.
LayoutOrder,Parent=ao})l.Utils.Make('UIPadding',{PaddingTop=UDim.new(0,6),
PaddingBottom=UDim.new(0,6),Parent=ao})if an and an~=''then local ap=l.Utils.
Make('ImageLabel',{LayoutOrder=1,Size=UDim2.new(0,26,0,26),
BackgroundTransparency=1,Parent=ao})if an=='avatar'then ap.Image=
'rbxthumb://type=AvatarHeadShot&id='..g.UserId..'&w=150&h=150'l.Utils.Make(
'UICorner',{CornerRadius=UDim.new(1,0),Parent=ap})l.Utils.Make('UIStroke',{
Parent=ap},{Color='Stroke'})local aq=l.Utils.Make('TextLabel',{Size=UDim2.new(1,
0,1,0),BackgroundTransparency=1,Text='A',Font=Enum.Font.GothamBold,TextSize=14,
Visible=a.AnonymousMode or false,Parent=ap},{TextColor3='Accent'})if a.
AnonymousMode then ap.ImageTransparency=1 ap.BackgroundColor3=Color3.new(0,0,0)
ap.BackgroundTransparency=0 end table.insert(l.AnonItems.Avatars,{ImageObj=ap,
Letter=aq})else ap.Image=an l.ThemeObjects[ap]={ImageColor3='Accent'}ap.
ImageColor3=l.CurrentTheme.Accent end end local ap=l.Utils.Make('TextLabel',{
LayoutOrder=2,Size=UDim2.new(1,(an and an~='')and-38 or 0,0,0),AutomaticSize=
Enum.AutomaticSize.Y,BackgroundTransparency=1,FontFace=j,TextSize=14,
TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.
Center,TextWrapped=true,RichText=true,Parent=ao},{TextColor3='Text'})if an==
'avatar'then local aq=am:gsub(g.DisplayName,'%%s')table.insert(l.AnonItems.Names
,{Obj=ap,Format=aq})ap.Text=string.format(aq,a.AnonymousMode and'Hidden User'or
g.DisplayName)else ap.Text=am end return{SetText=function(aq)ap.Text=aq end}end
function ak:CreateNotice(al)al=al or{}local am=al.Text or'Notice'local an=l.
Utils.Make('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=0.5,Parent=X},{BackgroundColor3='Section'})l.Utils.Make(
'UICorner',{CornerRadius=UDim.new(0,6),Parent=an})l.Utils.Make('UIStroke',{
Thickness=1.5,Transparency=0.1,Parent=an},{Color='Red'})l.Utils.Make('UIPadding'
,{PaddingTop=UDim.new(0,10),PaddingBottom=UDim.new(0,10),PaddingLeft=UDim.new(0,
12),PaddingRight=UDim.new(0,12),Parent=an})local ao=l.Utils.Make('Frame',{Size=
UDim2.new(0,3,1,0),Position=UDim2.new(0,-12,0,0),BorderSizePixel=0,Parent=an},{
BackgroundColor3='Red'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(0,6),
Parent=ao})l.Utils.Make('ImageLabel',{Size=UDim2.new(0,16,0,16),Position=UDim2.
new(0,4,0,1),BackgroundTransparency=1,Image='rbxassetid://11877677509',Parent=an
},{ImageColor3='Red'})local ap=l.Utils.Make('TextLabel',{Text=am,Size=UDim2.new(
1,-26,0,0),Position=UDim2.new(0,26,0,0),AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,FontFace=j,TextSize=12,TextWrapped=true,TextXAlignment=
Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,RichText=true,
Parent=an},{TextColor3='Text'})return{SetText=function(aq)ap.Text=aq end}end
function ak:CreateShopGrid(al)al=al or{}local am=al.Items or{}local an=al.
Callback or function()end local ao=l.Utils.Make('Frame',{Size=UDim2.new(1,0,0,0)
,AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=X})l.Utils.
Make('UIGridLayout',{CellSize=UDim2.new(0.48,0,0,130),CellPadding=UDim2.new(0.04
,0,0,18),SortOrder=Enum.SortOrder.LayoutOrder,Parent=ao})for ap,aq in ipairs(am)
do local ar=l.Utils.Make('TextButton',{Text='',AutoButtonColor=false,
ClipsDescendants=false,Parent=ao},{BackgroundColor3='Section'})l.Utils.Make(
'UICorner',{CornerRadius=UDim.new(0,14),Parent=ar})local as=l.Utils.Make('Frame'
,{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,ClipsDescendants=true,ZIndex=
10,Parent=ar})l.Utils.Make('UICorner',{CornerRadius=UDim.new(0,14),Parent=as})
local at=l.Utils.Make('Frame',{Size=UDim2.new(0.6,0,0,3),Position=UDim2.new(0.5,
0,0,-8),AnchorPoint=Vector2.new(0.5,1),BorderSizePixel=0,ZIndex=5,Parent=ar},{
BackgroundColor3='Accent'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(1,0),
Parent=at})local au=l.Utils.Make('ImageLabel',{Size=UDim2.new(0,70,0,70),
Position=UDim2.new(0.5,0,0,15),AnchorPoint=Vector2.new(0.5,0),
BackgroundTransparency=1,ZIndex=1,ScaleType=Enum.ScaleType.Fit,Image=aq.Image or
'rbxassetid://0',ImageColor3=Color3.fromRGB(220,220,220),Parent=ar})local av=l.
Utils.Make('Frame',{Size=UDim2.new(1,0,0.7,0),Position=UDim2.new(0,0,1,0),
AnchorPoint=Vector2.new(0,1),BackgroundTransparency=1,ZIndex=2,Parent=ar})local
aw=Instance.new('UIGradient')aw.Rotation=90 aw.Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,0.1)})aw.Color=
ColorSequence.new(Color3.new(0,0,0))aw.Parent=av local ax=l.Utils.Make(
'TextLabel',{Text=aq.Name:upper(),Size=UDim2.new(1,-10,0,20),Position=UDim2.new(
0.5,0,1,-5),AnchorPoint=Vector2.new(0.5,1),BackgroundTransparency=1,TextColor3=
Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=13,TextTruncate=Enum.
TextTruncate.AtEnd,ZIndex=3,Parent=ar})l.Utils.Make('UIStroke',{Thickness=1.5,
Transparency=0.4,Parent=ax})local ay=l.Utils.Make('TextLabel',{Text=aq.Price,
Size=UDim2.new(1,-10,0,15),Position=UDim2.new(0.5,0,1,-22),AnchorPoint=Vector2.
new(0.5,1),BackgroundTransparency=1,Font=Enum.Font.GothamBlack,TextSize=12,
ZIndex=3,Parent=ar})if aq.Price=='FREE'then ay.TextColor3=Color3.fromRGB(46,204,
113)else l.ThemeObjects[ay]={TextColor3='Accent'}ay.TextColor3=l.CurrentTheme.
Accent end l.Utils.Make('UIStroke',{Thickness=1,Transparency=0.5,Parent=ay})if
aq.VipOnly then local az=l.Utils.Make('TextLabel',{Text='(Only for VIP)',Size=
UDim2.new(1,-10,0,12),Position=UDim2.new(0.5,0,1,-38),AnchorPoint=Vector2.new(
0.5,1),BackgroundTransparency=1,TextColor3=Color3.fromRGB(255,215,0),Font=Enum.
Font.GothamBold,TextSize=10,ZIndex=3,Parent=ar})l.Utils.Make('UIStroke',{
Thickness=1,Transparency=0.5,Parent=az})end local az=Instance.new('UIScale',ar)l
:Connect(ar.MouseEnter,function()l.Utils.TBT(au,0.4,{ImageColor3=Color3.new(1,1,
1),Size=UDim2.new(0,80,0,80)},Enum.EasingStyle.Quint)l.Utils.TBT(at,0.3,{Size=
UDim2.new(0.8,0,0,4)})end)l:Connect(ar.MouseLeave,function()l.Utils.TBT(au,0.4,{
ImageColor3=Color3.fromRGB(220,220,220),Size=UDim2.new(0,70,0,70)},Enum.
EasingStyle.Quint)l.Utils.TBT(at,0.3,{Size=UDim2.new(0.6,0,0,3)})end)l:Connect(
ar.MouseButton1Down,function()l.Utils.TBT(az,0.1,{Scale=0.95})end)l:Connect(ar.
MouseButton1Click,function()l.Utils.TBT(az,0.15,{Scale=1},Enum.EasingStyle.
Bounce)l.Utils.CreateRipple(as)pcall(an,aq.Value or aq.Name)end)end end function
ak:CreateModeToggle(al)al=al or{}local am=al.Name or'Mode Toggle'local an=al.
Description or''local ao=al.Flag or am:gsub('%s+','')local ap=l.Utils.
GetConfigValue(ao..'_State',al.DefaultState or false)local aq=al.Modes or{}local
ar=l.Utils.GetConfigValue(ao..'_Mode',al.DefaultMode or(aq[1]and aq[1].Name)or''
)local as=al.ToggleCallback or function()end local at=al.ModeCallback or
function()end local au=al.Settings l.Flags[ao..'_State']=ap l.Flags[ao..'_Mode']
=ar local av=l.Utils.Make('Frame',{Size=UDim2.new(1,0,0,70),
BackgroundTransparency=0.2,Parent=X},{BackgroundColor3='Section'})l.Utils.Make(
'UICorner',{CornerRadius=UDim.new(0,12),Parent=av})l.Utils.Make('UIStroke',{
Thickness=1.5,Transparency=0.6,Parent=av},{Color='Stroke'})l.Utils.Make(
'TextLabel',{Text=am,Size=UDim2.new(1,-165,0,20),Position=UDim2.new(0,20,0,15),
BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=16,TextXAlignment=
Enum.TextXAlignment.Left,Parent=av},{TextColor3='Text'})l.Utils.Make('TextLabel'
,{Text=an,Size=UDim2.new(1,-165,0,15),Position=UDim2.new(0,20,0,38),
BackgroundTransparency=1,FontFace=j,TextSize=13,TextXAlignment=Enum.
TextXAlignment.Left,Parent=av},{TextColor3='SubText'})local aw=l.Utils.Make(
'TextButton',{Text='',Size=UDim2.new(0,48,0,26),AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-20,0.5,0),Parent=av},{BackgroundColor3=ap and'Accent'or
'ToggleOff'})l.Utils.Make('UICorner',{CornerRadius=UDim.new(1,0),Parent=aw})
local ax=UDim2.new(1,-23,0.5,0)local ay=UDim2.new(0,3,0.5,0)local az=l.Utils.
Make('Frame',{Size=UDim2.new(0,20,0,20),AnchorPoint=Vector2.new(0,0.5),Position=
ap and ax or ay,Parent=aw},{BackgroundColor3='Knob'})l.Utils.Make('UICorner',{
CornerRadius=UDim.new(1,0),Parent=az})local aA=self:CreateSubPage({Name=am..
' Modes'})local aB=aA.Container for aC,aD in ipairs(aB:GetChildren())do if aD:
IsA('UIListLayout')then aD:Destroy()end end l.Utils.Make('UIGridLayout',{
CellSize=UDim2.new(0,160,0,140),CellPadding=UDim2.new(0,15,0,15),SortOrder=Enum.
SortOrder.LayoutOrder,Parent=aB})local aC={}for aD,aE in ipairs(aq)do local aF=l
.Utils.Make('TextButton',{Size=UDim2.new(1,0,1,0),BackgroundColor3=Color3.
fromRGB(255,255,255),Text='',Parent=aB})l.Utils.Make('UICorner',{CornerRadius=
UDim.new(0,16),Parent=aF})local aG=l.Utils.Make('UIStroke',{Thickness=4,Color=
Color3.fromRGB(0,0,0),Parent=aF})local aH=l.Utils.Make('Frame',{Size=UDim2.new(
0.8,0,0,4),Position=UDim2.new(0.1,0,0,12),BackgroundColor3=Color3.fromRGB(150,0,
0),BorderSizePixel=0,Parent=aF})l.Utils.Make('UICorner',{CornerRadius=UDim.new(1
,0),Parent=aH})l.Utils.Make('ImageLabel',{Size=UDim2.new(0.8,0,0.5,0),Position=
UDim2.new(0.1,0,0.25,0),BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit,
Image=aE.Image or'',Parent=aF})l.Utils.Make('TextLabel',{Size=UDim2.new(1,0,0,20
),Position=UDim2.new(0,0,1,-28),BackgroundTransparency=1,Text=string.upper(aE.
Name),Font=Enum.Font.Bangers,TextSize=22,TextColor3=Color3.fromRGB(0,0,0),Parent
=aF})aC[aE.Name]=aG local aI=Instance.new('UIScale',aF)l:Connect(aF.
MouseButton1Click,function()l.Flags[ao..'_Mode']=aE.Name l.Utils.TBT(aI,0.1,{
Scale=0.9},Enum.EasingStyle.Sine)task.delay(0.1,function()l.Utils.TBT(aI,0.15,{
Scale=1},Enum.EasingStyle.Bounce)end)for aJ,aK in pairs(aC)do aK.Color=(aJ==aE.
Name)and Color3.fromRGB(220,20,20)or Color3.fromRGB(0,0,0)end pcall(at,aE.Name)
end)end if aC[ar]then aC[ar].Color=Color3.fromRGB(220,20,20)end local aD=l.Utils
.Make('ImageButton',{Size=UDim2.new(0,20,0,20),AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-80,0.5,0),BackgroundTransparency=1,Image=
'rbxassetid://7734053495',Parent=av})l.ThemeObjects[aD]={ImageColor3='SubText'}
aD.ImageColor3=l.CurrentTheme.SubText local aE=Instance.new('UIScale',aD)l:
Connect(aD.MouseEnter,function()l.Utils.TBT(aE,0.2,{Scale=1.15})l.Utils.TBT(aD,
0.2,{ImageColor3=l.CurrentTheme.Accent})end)l:Connect(aD.MouseLeave,function()l.
Utils.TBT(aE,0.2,{Scale=1})l.Utils.TBT(aD,0.2,{ImageColor3=l.CurrentTheme.
SubText})end)l:Connect(aD.MouseButton1Click,function()l.Utils.CreateRipple(aD)aA
:Open()end)local function aF(aG)if l.Flags[ao..'_State']==aG then return end l.
Flags[ao..'_State']=aG l.ThemeObjects[aw]['BackgroundColor3']=aG and'Accent'or
'ToggleOff'l.Utils.TBT(aw,0.25,{BackgroundColor3=aG and l.CurrentTheme.Accent or
l.CurrentTheme.ToggleOff})l.Utils.TBT(az,0.25,{Position=aG and ax or ay})if aG
then l.Utils.ApplyGradient(aw,l.CurrentTheme.Accent)else local aH=aw:
FindFirstChild('DuskShine_Gradient')if aH then aH:Destroy()end end pcall(as,aG)
end l.ConfigUpdaters[ao..'_State']=function(aG)aF(aG)end l:Connect(aw.
MouseButton1Click,function()aF(not l.Flags[ao..'_State'])end)return{Container=av
,SetState=aF,GetState=function()return l.Flags[ao..'_State']end,GetMode=function
()return l.Flags[ao..'_Mode']end}end if#self.Tabs==1 then r:SelectTab(ak)end
return ak end local af=l.Utils.Make('ScrollingFrame',{Name='GlobalSearchPage',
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
Btn==r.CurrentTab then ak.Page.Visible=true break end end end end l:Connect(S:
GetPropertyChangedSignal('Text'),function()local aj=string.lower(S.Text):match(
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
.Y<=ap.Y+aq.Y then S.Text=''r:SelectTab(ao.TabRef)task.spawn(function()task.
wait(0.15)local ar=an.AbsolutePosition.Y-ao.Parent.AbsolutePosition.Y+ao.Parent.
CanvasPosition.Y l.Utils.TBT(ao.Parent,0.3,{CanvasPosition=Vector2.new(0,ar-15)}
,Enum.EasingStyle.Cubic)local as=an:FindFirstChildOfClass('UIStroke')if as then
local at=as.Color local au=as.Thickness l.Utils.TBT(as,0.2,{Color=l.CurrentTheme
.Accent,Thickness=2.5})task.wait(0.6)l.Utils.TBT(as,0.5,{Color=at,Thickness=au})
end end)break end end end end end end)function r:Build()task.spawn(function()l:
RunLoader(D,function()D.Visible=true l.Utils.TBT(D,0.5,{GroupTransparency=0})end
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
