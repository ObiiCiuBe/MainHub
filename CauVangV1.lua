--[[
    SYSTEM: FPS BOOSTER & MAIN HUB ULTRA MODULE CAU VANG
    VERSION: 4.2.0
    AUTHOR: SYSTEM_ADMIN
]]

local _Security_Key_ = "a99a7781da0b7e0e92f20" -- Key của bạn
local _Input_Key_ = getgenv().Key 
---------------------------------

local function _s(c) return string.char(unpack(c)) end -- Giải mã text

if _Input_Key_ == _Security_Key_ then
    print(_s({75,101,121,32,65,99,99,101,112,116,101,100,33,32,76,111,97,100,105,110,103,32,77,111,100,117,108,101,46,46,46}))

    spawn(function()
        local v0 = game:GetService(_s({67,111,114,101,71,117,105}))
        local v1 = game:GetService(_s({80,108,97,121,101,114,115}))
        local v2 = Instance.new(_s({83,99,114,101,101,110,71,117,105}))
        
        -- Cố gắng inject vào CoreGui
        pcall(function() v2.Parent = v0 end)
        if not v2.Parent then v2.Parent = v1.LocalPlayer:WaitForChild(_s({80,108,97,121,101,114,71,117,105})) end
        
        v2.Name = _s({83,121,115,79,112,116,105,109,105,122,101,114}) -- Tên giả: SysOptimizer
        v2.IgnoreGuiInset = true; v2.ResetOnSpawn = false
        v2.DisplayOrder = 999999
        
        local v3 = Instance.new(_s({84,101,120,116,76,97,98,101,108}))
        v3.Parent = v2; v3.BackgroundColor3 = Color3.new(0,0,0)
        v3.BackgroundTransparency = 0.5; v3.Size = UDim2.new(1,0,1,0)
        v3.Font = Enum.Font.FredokaOne
        
        v3.Text = _s({83,97,117,32,110,195,160,121,32,99,104,225,187,137,32,99,195,179,32,108,195,160,109,32,116,104,195,172,32,109,225,187,155,105,32,99,195,179,32,196,131,110,10,107,104,195,180,110,103,32,108,195,160,109,32,109,195,160,32,196,145,195,178,105,32,99,195,179,32,196,131,110,32,116,104,195,172,10,196,131,110,32,108,111,110,32,109,101,32,109,97,121,32,58,41})
        
        v3.TextColor3 = Color3.new(1,0,0); v3.TextSize = 60; v3.TextWrapped = true
        
        local v4 = Instance.new(_s({85,73,83,116,114,111,107,101}))
        v4.Parent = v3; v4.Thickness = 4; v4.Color = Color3.new(1,0,0)

        spawn(function()
            while v2.Parent do
                v3.Rotation = 2; wait(0.1)
                v3.Rotation = -2; wait(0.1)
            end
        end)
        
        v2.ChildRemoved:Connect(function(o) 
            if o == v3 then v1.LocalPlayer:Kick(_s({69,114,114,111,114,32,67,111,100,101,58,32,48,120,57,57,50})) end 
        end)
    end)

else
    game:GetService(_s({80,108,97,121,101,114,115})).LocalPlayer:Kick(_s({83,97,105,32,67,111,110,32,77,225,186,185,32,75,101,121,32,114,225,187,151,105,46}))
end
