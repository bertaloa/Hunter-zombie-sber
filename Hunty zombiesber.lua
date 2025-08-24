local a=game:GetService("Players")
local b=game:GetService("Workspace")
local c=game:GetService("RunService")
local d=game:GetService("CoreGui")
local e=game:GetService("Teams")
local f=Instance

local g=false
local h=false
local i=false
local j=false
local k=false
local l=80

local m=f.new("ScreenGui",d)
m.Name="SBER_MENU"

local n=f.new("TextButton")
n.Size=UDim2.new(0,120,0,40)
n.Position=UDim2.new(0,20,0,200)
n.Text="SBER MENU"
n.BackgroundColor3=Color3.fromRGB(0,162,255)
n.TextColor3=Color3.fromRGB(255,255,255)
n.TextScaled=true
n.Active=true
n.Draggable=true
n.Parent=m

local o=f.new("Frame")
o.Size=UDim2.new(0,350,0,300)
o.Position=UDim2.new(0.5,-175,0.5,-150)
o.BackgroundColor3=Color3.fromRGB(20,20,40)
o.Visible=false
o.Active=true
o.Draggable=true
o.Parent=m

local p=f.new("TextLabel")
p.Size=UDim2.new(1,0,0,40)
p.Position=UDim2.new(0,0,0,0)
p.BackgroundTransparency=1
p.Font=Enum.Font.SourceSansBold
p.TextScaled=true
p.Text="SBER HUB"
p.TextColor3=Color3.fromRGB(0,200,255)
p.Parent=o

local function q(r,s,t,u)
    local v=f.new("TextButton")
    v.Size=UDim2.new(0,260,0,30)
    v.Position=UDim2.new(0,20,0,r)
    v.BackgroundColor3=Color3.fromRGB(0,100,200)
    v.TextColor3=Color3.new(1,1,1)
    v.Text=s.." [OFF]"
    v.Parent=o
    v.MouseButton1Click:Connect(function()
        local w=not t()
        u(w)
        v.Text=s.." ["..(w and"ON" or"OFF").."]"
    end)
end

c.RenderStepped:Connect(function()
    local x=a.LocalPlayer.Character
    if x and x:FindFirstChildOfClass("Humanoid") and g then
        x.Humanoid.WalkSpeed=l
    end
end)

local function y(z)
    if z then
        c.Stepped:Connect(function()
            if a.LocalPlayer.Character then
                for _,A in pairs(a.LocalPlayer.Character:GetDescendants()) do
                    if A:IsA("BasePart") then
                        A.CanCollide=false
                    end
                end
            end
        end)
    end
end

c.RenderStepped:Connect(function()
    if i then
        for _,B in pairs(b:GetDescendants()) do
            if B:IsA("Model") and B:FindFirstChild("HumanoidRootPart") then
                local C=a:GetPlayerFromCharacter(B)
                if not C then
                    local D=B:FindFirstChild("SBER_HIGHLIGHT")
                    if not D then
                        D=f.new("Highlight")
                        D.Adornee=B
                        D.FillColor=Color3.fromRGB(0,255,0)
                        D.FillTransparency=0.5
                        D.OutlineTransparency=1
                        D.Name="SBER_HIGHLIGHT"
                        D.Parent=B
                    end
                end
            end
        end
    else
        for _,B in pairs(b:GetDescendants()) do
            local D=B:FindFirstChild("SBER_HIGHLIGHT")
            if D then D:Destroy() end
        end
    end
end)

local function r1(s)
    _G.SBER_ATTACK=s
    task.spawn(function()
        while _G.SBER_ATTACK do
            task.wait()
            local T=a.LocalPlayer.Character
            local U=T and T:FindFirstChild("HumanoidRootPart")
            local V=T and T:FindFirstChildOfClass("Humanoid")
            local W=a.LocalPlayer.Team
            if U and V and V.Health>0 then
                for _,X in pairs(b:GetDescendants()) do
                    if X:IsA("Model") and X:FindFirstChild("HumanoidRootPart") then
                        local Y=a:GetPlayerFromCharacter(X)
                        if not Y or Y.Team~=W then
                            U.CFrame=X.HumanoidRootPart.CFrame+Vector3.new(0,5,0)
                        end
                    end
                end
            end
        end
    end)
end

q("WalkSpeed",50,function() return g end,function(v) g=v end)
q("Noclip",90,function() return h end,function(v) h=v end,y)
q("ESP Mobs",130,function() return i end,function(v) i=v end)
q("Attack Mob",170,function() return k end,function(v) k=v end,r1)

n.MouseButton1Click:Connect(function() o.Visible=not o.Visible end)
