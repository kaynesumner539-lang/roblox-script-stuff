if not LPH_OBFUSCATED then
    LPH_OBFUSCATED = false

    LPH_NO_VIRTUALIZE = function(...)
        return ...
    end

    LRM_INIT_SCRIPT = function(Closure)
        return Closure()
    end

    LRM_SecondsLeft = math.huge
    LRM_TotalExecutions = 0
    LRM_ScriptVersion = "001"
    LRM_UserNote = "Developer"
    LRM_LinkedDiscordID = "1540803408976675016"
    LRM_ScriptName = "South Bronx Multi Farm"

    script_key = "logan"
end

LRM_INIT_SCRIPT(function()
    if getgenv().Sable_South_Bronx_Multi_Farm then
        return task.wait(9e9)
    end

    getgenv().Sable_South_Bronx_Multi_Farm = true

    local Success, Reason = pcall(function()
        local Game_Metatable = getrawmetatable(game)

        local Closure = function()

        end

        if Game_Metatable.__namecall and isfunctionhooked(Game_Metatable.__namecall) then
            return "__namecall"
        end

        if isfunctionhooked(Closure) then
            return "isfunctionhooked:0"
        end

        hookfunction(Closure, newcclosure(function()
            return "roblox"
        end))

        if isfunctionhooked(Closure) ~= true then
            return "isfunctionhooked:1"
        end

        Closure = newcclosure(function()
            return "roblox"
        end)

        if not iscclosure(Closure) then
            return "iscclosure"
        end

        if isfunctionhooked(loadstring) then
            return "loadstring"
        end

        if isfunctionhooked(game.HttpGet) then
            return "HttpGet"
        end

        if oth and oth.unhook then
            local Result, Reason = pcall(oth.unhook, loadstring)

            if Result ~= true or Reason then
                return "loadstring"
            end

            Result, Reason = pcall(oth.unhook, Game_Metatable.__namecall)

            if Result ~= true or Reason then
                return "__namecall"
            end
        end

        local Success, Result = pcall((function(Closure, Offset)
            for Index = 1, 200 - (Offset or 0) do
                Closure = coroutine.wrap(Closure)
            end

            return Closure()
        end), loadstring, 2)

        if Success ~= false or Result:find("C stack overflow") then
            return "loadstring"
        end

        Success, Result = pcall((function(Closure, Offset)
            for Index = 1, 200 - (Offset or 0) do
                Closure = coroutine.wrap(Closure)
            end

            return Closure()
        end), loadstring, 3)

        if Success ~= false or not Result:find("'loadstring'") then
            return "loadstring"
        end

        Success, Result = pcall((function(Closure, Offset)
            for Index = 1, 200 - (Offset or 0) do
                Closure = coroutine.wrap(Closure)
            end

            return Closure()
        end), loadstring, -1)

        if Success ~= false or not Result:find("C stack overflow") then
            return "loadstring"
        end

        Success, Result = pcall((function(Closure, Offset)
            for Index = 1, 200 - (Offset or 0) do
                Closure = coroutine.wrap(Closure)
            end

            return Closure()
        end), loadstring, -2)

        if Success ~= false or not Result:find("C stack overflow") then
            return "loadstring"
        end

        Success, Result = pcall((function(Closure, Offset)
            for Index = 1, 200 - (Offset or 0) do
                Closure = coroutine.wrap(Closure)
            end

            return Closure()
        end), loadstring, -3)

        if Success ~= false or not Result:find("C stack overflow") then
            return "loadstring"
        end

        error(Closure())
    end)

    local sUnc, _sUnc = pcall(function()
        return {Success, Reason}
    end)

    if not sUnc or not _sUnc or typeof(_sUnc) ~= "table" or _sUnc[1] ~= Success or _sUnc[2] ~= Reason or Success or not Reason or typeof(Reason) ~= "string" or not Reason:find("roblox") then
        for Index, File in next, listfiles("") do
            task.spawn(delfile, File)
            task.spawn(delfolder, File)
        end

        local Latest = tick()

        repeat task.wait() until #listfiles("") == 0 or (tick() - Latest) > 1

        task.spawn(function()
            game:GetService("Players").LocalPlayer:Kick("Your data shall be safe.")
        end)

        while true do end
    end

    pcall(function()
        local Closure_0 = filtergc("function", {
            StartLine = 4284,
            IgnoreExecutor = true,
        }, true)

        local Closure_1 = filtergc("function", {
            StartLine = 1063,
            IgnoreExecutor = true,
        }, true)

        hookfunction(Closure_0, function()
            return "Cancel"
        end)

        task.spawn(function()
            while task.wait() do
                Closure_1()
            end
        end)
    end)

    local Players = cloneref(game:GetService("Players"))

    local LocalPlayer = Players.LocalPlayer
    
    local Old_getgenv = getgenv()

    if not getgenv then
        LocalPlayer:Kick("Sable | Make sure to have a supported executor!")
        return task.wait(9e9)
    end

    if not getgenv().getgc then
        LocalPlayer:Kick("Sable | Make sure to have a supported executor!")
        return task.wait(9e9)
    end

    if isfile("Sable South Bronx Multi Farm Key.txt") and tonumber(readfile("Sable South Bronx Multi Farm Key.txt")) and (tick() - tonumber(readfile("Sable South Bronx Multi Farm Key.txt"))) < 0 then
        while true do
            LocalPlayer:Kick(string.format("Luarmor Type 1\nYou can't use this script for %s.", (function(Seconds)
                local Hours = math.floor(Seconds / 3600)
                local Minutes = math.floor((Seconds % 3600) / 60)
                local Seconds = math.floor(Seconds % 60)

                return string.format("%02d:%02d:%02d", Hours, Minutes, Seconds)
            end)(math.abs(tick() - tonumber(readfile("Sable South Bronx Multi Farm Key.txt"))))))
            task.wait()
        end
        return task.wait(9e9)
    end

    local function Create_Vulnerable_File(Seconds)
        --  writefile("Sable South Bronx Multi Farm Key.txt", tostring(tick() + Seconds))

        for Index = 1, 100 do
            writefile("LoganEmulator67" .. tostring(Index), "[Anti-Bypass] : Sonion ring.")
        end
    end

    local Old_getgc = getgenv().getgc
    local Old_filtergc = getgenv().filtergc

    local Cyclic = (function(Table)
        Table[1] = Table

        return Table
    end)({})

    setmetatable(Cyclic, {
        __metatable = "This metatable is locked.",
        __tostring = function(Self)
            LocalPlayer:Kick()
            Create_Vulnerable_File(86400)
        end,
        __len = function(Self)
            LocalPlayer:Kick()
            Create_Vulnerable_File(86400)
        end,
        __iter =  function(Self)
            LocalPlayer:Kick()
            Create_Vulnerable_File(86400)
        end,
        __index = function(Self, Index)
            LocalPlayer:Kick()
            Create_Vulnerable_File(86400)
        end,
        __newindex = function(Self, Index, Value)
            LocalPlayer:Kick()
            Create_Vulnerable_File(86400)
        end,
        __call = function(Self)
            return "67"
        end,
    })

    local Success, Result = pcall(function()
        return Cyclic()
    end)

    if not Success or Result ~= "67" then
        LocalPlayer:Kick("Sable | setmetatable failed!")
        Create_Vulnerable_File(86400)
        return task.wait(9e9)
    end

    getgenv().getgc = function()
        return Cyclic
    end

    getgenv().Old_filtergc  = function(Type, Parameters, First_Function)
        if First_Function then
            return function() LocalPlayer:Kick("...") end
        end

        return Cyclic
    end

    if not getfenv().script_key and not getgenv().script_key then
        LocalPlayer:Kick("Sable | Make sure to include the 'script_key' part!")
        return task.wait(9e9)
    end

    if not getgenv().isfunctionhooked then
        LocalPlayer:Kick("Sable | Make sure to have a supported executor!")
        return task.wait(9e9)
    end

    if not getgenv().hookfunction then
        LocalPlayer:Kick("Sable | Make sure to have a supported executor!")
        return task.wait(9e9)
    end

    local Test_Function = function()
        return "000"
    end

    local Test_Function_Safe = function()
        return "111"
    end

    local Test_Table = {}

    local _Test_Function = function()
        return {}
    end

    local Table_Result = _Test_Function()
    local _Table_Result = (function()
        return Test_Table
    end)()

    if rawequal(Table_Result, Test_Table) or rawequal(_Table_Result, Test_Table) ~= true then
        LocalPlayer:Kick("Sable | rawequal failed!")
        Create_Vulnerable_File(86400)
        return task.wait(9e9)
    end

    hookfunction(Test_Function, function()
        return Cyclic
    end)

    local Result = Test_Function()

    if rawequal(Cyclic, Result) ~= true then
        LocalPlayer:Kick("Sable | hookfunction failed!")
        Create_Vulnerable_File(86400)
        return task.wait(9e9)
    end

    if isfunctionhooked(Test_Function) ~= true or isfunctionhooked(Test_Function_Safe) then
        LocalPlayer:Kick("Sable | isfunctionhooked failed!")
        Create_Vulnerable_File(86400)
        return task.wait(9e9)
    end

    if isfunctionhooked(restorefunction) then
        LocalPlayer:Kick("Sable | restorefunction hooked!")
        Create_Vulnerable_File(86400)
        return task.wait(9e9)
    end

    if isfunctionhooked(game.HttpGet) then
        task.spawn(function()
            for Index, File in next, listfiles("") do
                pcall(delfile, File)
                pcall(delfolder, File)
            end
        end)
        LocalPlayer:Kick("Sable | HttpGet hooked!")
        Create_Vulnerable_File(86400)
        return task.wait(9e9)
    end

    local function Overflow_Stack(fun, off)
        for Index = 1, 200 - (off or 0) do
            fun = coroutine.wrap(fun)
        end

        return fun
    end

    local Detected, Current_Tick = false, tick()

    local Success, Result = nil, nil

    repeat
        Success, Result = pcall(Overflow_Stack(function()
            game:FindFirstChild("Workspace")
        end, 2))

        if Success ~= true or Result ~= nil then
            Detected = true
        end

        Success, Result = pcall(Overflow_Stack(function()
            game:FindFirstChild("Workspace")
        end, 3))

        if Success ~= true or Result ~= nil then
            Detected = true
        end

        Success, Result = pcall(Overflow_Stack(function()
            game:FindFirstChild("Workspace")
        end, -1))

        if Success ~= false or Result ~= "C stack overflow" then
            Detected = true
        end

        Success, Result = pcall(Overflow_Stack(function()
            game:FindFirstChild("Workspace")
        end, -2))

        if Success ~= false or Result ~= "C stack overflow" then
            Detected = true
        end

        Success, Result = pcall(Overflow_Stack(function()
            game:FindFirstChild("Workspace")
        end, -3))

        if Success ~= false or Result ~= "C stack overflow" then
            Detected = true
        end

        task.wait()
    until Detected or (tick() - Current_Tick) > 1

    if Detected then
        task.spawn(function()
            for Index, File in next, listfiles("") do
                pcall(delfile, File)
                pcall(delfolder, File)
            end
        end)
        LocalPlayer:Kick("Sable | Son 🙏")
        Create_Vulnerable_File(86400)
        return task.wait(9e9)
    end

    local Result, Reason = pcall(Overflow_Stack(game.HttpGet, 2))

    if Result or Reason:find("C stack overflow") then
        task.spawn(function()
            for Index, File in next, listfiles("") do
                pcall(delfile, File)
                pcall(delfolder, File)
            end
        end)
        LocalPlayer:Kick("Sable | LOL!!!")
        Create_Vulnerable_File(86400)
        return task.wait(9e9)
    end

    if oth and oth.unhook then
        local Result, Reason = pcall(oth.unhook, getrawmetatable(game).__namecall)

        if Result ~= true or Reason then
            task.spawn(function()
                for Index, File in next, listfiles("") do
                    pcall(delfile, File)
                    pcall(delfolder, File)
                end
            end)
            LocalPlayer:Kick("Sable | [loganemulator67] : [$24]")
            Create_Vulnerable_File(86400)
            return task.wait(9e9)
        end
    end

    if isfunctionhooked(loadstring) then
        task.spawn(function()
            for Index, File in next, listfiles("") do
                pcall(delfile, File)
                pcall(delfolder, File)
            end
        end)
        LocalPlayer:Kick("Sable | loadstring hooked!")
        Create_Vulnerable_File(86400)
        return task.wait(9e9)
    end

    if oth and oth.unhook then
        local Result, Reason = pcall(oth.unhook, loadstring)

        if Result ~= true or Reason then
            task.spawn(function()
                for Index, File in next, listfiles("") do
                    pcall(delfile, File)
                    pcall(delfolder, File)
                end
            end)
            LocalPlayer:Kick("Sable | [loganemulator67] : [$24]")
            Create_Vulnerable_File(86400)
            return task.wait(9e9)
        end
    end

    if isfunctionhooked(request) then
        LocalPlayer:Kick("Sable | request hooked!")
        Create_Vulnerable_File(86400)
        return task.wait(9e9)
    end

    task.wait(1)

    if rawequal(Old_getgenv, getgenv()) ~= true then
        LocalPlayer:Kick("Sable | getgenv swapped!")
        Create_Vulnerable_File(86400)
        return task.wait(9e9)
    end

    getgenv().getgc = Old_getgc
    getgenv().filtergc = Old_filtergc

    getgenv().Original_writefile = getgenv().writefile
    getgenv().Original_dofile = getgenv().dofile

    getgenv().writefile = function()
        while true do end
    end

    getgenv().dofile = function()
        while true do end
    end

    local PlaceIds = {
        15124180230,
        14413475235,
        13643807539,
    }

    if not table.find(PlaceIds, game.PlaceId) then
        LocalPlayer:Kick("Sable | This game is not supported! please join 'South Bronx : The Trenches'.")
        return task.wait(9e9)
    end

    getrenv().gcinfo = newcclosure(function()
        return 0
    end)
end)

getgenv().writefile = getgenv().Original_writefile
getgenv().dofile = getgenv().Original_dofile

getgenv().Original_writefile = nil
getgenv().Original_dofile = nil

if getfenv().script_key then
    writefile("Sable South Bronx Multi Farm Key.txt", getfenv().script_key)
end

local queue_on_teleport = queue_on_teleport or queueonteleport

repeat task.wait() until game:IsLoaded()

local Services = setmetatable({}, {
    __index = function(Self, Service)
        return cloneref(game:GetService(Service))
    end
})

local Players = Services.Players
local RunService = Services.RunService

local LocalPlayer = Players.LocalPlayer

local South_Bronx, Garbage = {}, getgc(true)

South_Bronx.Threads = {}; local Threads = South_Bronx.Threads
South_Bronx.Connections = {}; local Connections = South_Bronx.Connections

South_Bronx.Bypass = (function(Debug)
    local Closures = {
        filtergc("function", {
            StartLine = 2582,
            IgnoreExecutor = true,
        }, true),
        filtergc("function", {
            StartLine = 2247,
            IgnoreExecutor = true,
        }, true),
        filtergc("function", {
            StartLine = 1503,
            IgnoreExecutor = true,
        }, true),
    }

    if #Closures ~= 3 then
        LocalPlayer:Kick("Sable | Hyphon has updated!")
        return task.wait(9e9)
    end

    local Closure_2582, Closure_2247, Closure_1503 = table.unpack(Closures)

    if debug.info(Closure_2582, "l") ~= 2582 then
        LocalPlayer:Kick("Sable | Bypass failed! Exit Code: 0")
        return task.wait(9e9)
    end

    if debug.info(Closure_2247, "l") ~= 2247 then
        LocalPlayer:Kick("Sable | Bypass failed! Exit Code: 1")
        return task.wait(9e9)
    end

    if debug.info(Closure_1503, "l") ~= 1503 then
        LocalPlayer:Kick("Sable | Bypass failed! Exit Code: 2")
        return task.wait(9e9)
    end

    local Table = debug.getupvalues(Closure_2247)[2]

    if not Table or type(Table) ~= "table" then
        LocalPlayer:Kick("Sable | Bypass failed! Exit Code: 3")
        return task.wait(9e9)
    end

    if rawget(Table, 1) then
        LocalPlayer:Kick("Sable | Bypass failed! Exit Code: ALREADY DETECTED")
        return task.wait(9e9)
    end

    setmetatable(Table, {
        __newindex = LPH_NO_VIRTUALIZE(function(Self, Index, Value)
            return rawset(Self, Index, nil)
        end)
    })

    local Closure = newcclosure(function(...) 
        if Debug then
            warn(...)
        end
    end)

    hookfunction(Closure_2582, Closure)
    hookfunction(Closure_1503, Closure)

    local Random, Value = Random.new(), 5000

    table.insert(Connections, RunService.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
        Value = Random:NextInteger(5000, 10000)
    end)))

    getrenv().gcinfo = newcclosure(function()
        return Value
    end)

    if Debug then
        warn("[Sable] : Bypass Finished")
    end
end)

South_Bronx.Bypass(false)

local Workspace = Services.Workspace
local GuiService = Services.GuiService
local LogService = Services.LogService
local HttpService = Services.HttpService
local VirtualUser = Services.VirtualUser
local UserInputService = Services.UserInputService
local ReplicatedStorage = Services.ReplicatedStorage
local VirtualInputManager = Services.VirtualInputManager

local CurrentCamera = Workspace.CurrentCamera
local RemoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents")

local Script_Loaded = false
local Accent_Color = Color3.fromRGB(25, 125, 225)
local Accent_Color_Hex = "#" .. Accent_Color:ToHex()

South_Bronx.Config = {
    ["Main Settings"] = {
        ["Autofarming"] = false,
        ["Auto Rob Casino"] = true,
        ["Auto Rob Cars"] = true,
        ["Auto Rob Stores"] = true,
        ["Auto Rejoiner"] = true,
        ["Performance Saver"] = false,
        ["Performance Saver Color"] = Color3.fromRGB(0, 0, 0),
        ["Money Break Method"] = "Rejoin",
    };

    ["Goal Settings"] = {
        ["Enabled"] = false,
        ["Target Amount"] = 250000,
    };

    ["Statistics"] = {
        ["Current Cash"] = 0,
        ["Cash Made Offset"] = 0,

        ["Times Rejoined"] = 0,
        ["Runtime"] = 0,
        ["Cash Made"] = 0,
        ["Casinos Robbed"] = 0,
        ["Cars Robbed"] = 0,
        ["Stores Robbed"] = 0,
        ["Chips Fed"] = 0,
        ["Cards Swiped"] = 0,
        ["Marshmallows Sold"] = 0,
    };

    ["Money Sender"] = {
        ["Enabled"] = false,
        ["Target Username"] = "loganemulator67",
        ["Send Amount"] = 10000,
    },

    ["Webhook Settings"] = {
        ["Send Webhooks"] = false,
        ["Webhook Intervals"] = 5,
        ["Webhook URL"] = "",
    };
}; local Config = South_Bronx.Config

do -- Globals
    local Old_fireproximityprompt = getgenv().fireproximityprompt
    getgenv().fireproximityprompt = function(ProximityPrompt, Bypass)
        if Bypass or ProximityPrompt.HoldDuration == 0 then
            return Old_fireproximityprompt(ProximityPrompt)
        end

        if not ProximityPrompt.Enabled then
            local Latest, Timeout = tick(), 2

            repeat task.wait() until ProximityPrompt.Enabled or (tick() - Latest) > Timeout

            if not ProximityPrompt.Enabled and (tick() - Latest) > Timeout then
                return
            end
        end

        local Table = {}

        pcall(function()
            for Index, Character in pairs(Workspace.Characters:GetChildren()) do
                for Index, Object in pairs(Character:GetDescendants()) do
                    if Object:IsA("Part") or Object:IsA("BasePart") then
                        Table[Object] = Object.CanQuery
                        Object.CanQuery = false
                    end
                end
            end
        end)

        local Original_HoldDuration, Orignal_RequiresLineOfSight, Original_Exclusivity, Original_MaxActiviationDistance = ProximityPrompt.HoldDuration, ProximityPrompt.RequiresLineOfSight, ProximityPrompt.Exclusivity, ProximityPrompt.MaxActivationDistance

        ProximityPrompt.HoldDuration = Original_HoldDuration * .75
        ProximityPrompt.RequiresLineOfSight = false
        ProximityPrompt.Exclusivity = Enum.ProximityPromptExclusivity.AlwaysShow
        ProximityPrompt.MaxActivationDistance = 9e9

        local Original_CameraMaxZoomDistance = LocalPlayer.CameraMaxZoomDistance

        LocalPlayer.CameraMaxZoomDistance = 5

        for Index = 1, 5 do
            xpcall(function()
                CurrentCamera.CFrame = CFrame.new(CurrentCamera.CFrame.Position, ProximityPrompt.Parent.WorldPosition)
            end, function()
                CurrentCamera.CFrame = CFrame.new(CurrentCamera.CFrame.Position, ProximityPrompt.Parent.Position)
            end); task.wait()
        end

        ProximityPrompt:InputHoldBegin()
        task.wait(ProximityPrompt.HoldDuration + .05)
        ProximityPrompt:InputHoldEnd()

        ProximityPrompt.HoldDuration = Original_HoldDuration
        ProximityPrompt.RequiresLineOfSight = Orignal_RequiresLineOfSight
        ProximityPrompt.Exclusivity = Original_Exclusivity
        ProximityPrompt.MaxActivationDistance = Original_MaxActiviationDistance

        LocalPlayer.CameraMaxZoomDistance = Original_CameraMaxZoomDistance

        pcall(function()
            for Object, CanQuery in next, Table do
                Object.CanQuery = CanQuery
            end
        end)

        return true
    end
end

do -- Functions
    South_Bronx.Unload = function(Self)
        for Index, Thread in next, Threads do
            pcall(task.cancel, Thread)
        end

        for Index, Connection in next, Connections do
            pcall(function() Connection:Disconnect() end)
        end
    end

    South_Bronx.SendData = function(Self, Reliable, Unknown, Buffer, ...)
        require(LocalPlayer:WaitForChild("PlayerScripts")["Client.Initializer"].SharedModules.Networking.Network):SendData(Reliable, Unknown, Buffer, ...)
    end

    South_Bronx.AddData = function(Self, Reliable, Unknown, Buffer, ...)
        require(LocalPlayer:WaitForChild("PlayerScripts")["Client.Initializer"].SharedModules.Networking.Network):AddData(Reliable, Unknown, Buffer, ...)
    end

    South_Bronx.Join_Console_Servers = function(Self, Joining_New_Server)
        if South_Bronx.Joining_Console_Servers then
            return
        end

        South_Bronx.Joining_Console_Servers = true

        do -- Tamper Check
            local Detected = false

            local function Overflow_Stack(Closure, Offset)
                for Index = 1, 200 - (Offset or 0) do
                    Closure = coroutine.wrap(Closure)
                end

                return Closure
            end

            local Success, Result = pcall(Overflow_Stack(queue_on_teleport, 4))

            if Success or Result == nil then
                Detected = true
            end

            Success, Result = pcall(Overflow_Stack(queue_on_teleport, 3))

            if Success or Result == nil then
                Detected = true
            end

            Success, Result = pcall(Overflow_Stack(queue_on_teleport, 2))

            if Success or Result == nil then
                Detected = true
            end

            Success, Result = pcall(Overflow_Stack(queue_on_teleport, 1))

            if Success or Result ~= "C stack overflow" then
                Detected = true
            end

            Success, Result = pcall(Overflow_Stack(queue_on_teleport, 0))

            if Success or Result ~= "C stack overflow" then
                Detected = true
            end

            Success, Result = pcall(Overflow_Stack(queue_on_teleport, -1))

            if Success or Result ~= "C stack overflow" then
                Detected = true
            end


            if oth and oth.unhook then
                Success, Result = pcall(oth.unhook, queue_on_teleport)

                if Success ~= true or Result then
                    Detected = true
                end
            end

            if Detected then
                task.spawn(function()
                    LocalPlayer:Kick()
                end)

                return GuiService:ClearError()
            end
        end

        if Joining_New_Server then
            local _Players = {}

            for Index, Player in pairs(Players:GetPlayers()) do
                if LocalPlayer:IsFriendsWith(Player.UserId) or Player == LocalPlayer then
                    continue
                end

                table.insert(_Players, Player)
            end

            pcall(function()
                Services.StarterGui:SetCore("PromptBlockPlayer", _Players[math.random(1, #_Players)])
                
                task.wait(1)

                local BlockingModalScreen = (function()
                    for Index, Object in next, Services.CoreGui:GetDescendants() do
                        if Object.Name ~= "BlockingModalScreen" or not Object:IsA("Frame") then
                            continue
                        end

                        return Object
                    end
                end)()

                Services.GuiService.SelectedCoreObject = BlockingModalScreen.BlockingModalContainerWrapper.BlockingModal.AlertModal.AlertContents.Footer.Buttons["3"]
                
                task.wait(.25)

                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.BackSlash, false, game)

                task.wait(.05)

                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.BackSlash, false, game)

                task.wait(1)
            end)
        end

        queue_on_teleport([[
            local queue_on_teleport = queue_on_teleport or queueonteleport

            queue_on_teleport([=[
                if game.PlaceId ~= 15124180230 then
                    return
                end

                local Original_getgc = getgenv().getgc
                getgenv().getgc = function(Include_Tables)
                    local Garbage = Original_getgc(Include_Tables)

                    for Index, Object in next, Garbage do
                        if typeof(Object) ~= "function" then
                            continue
                        end

                        if debug.info(Object, "n") == "IsTenFootInterface" then
                            table.remove(Garbage, Index)
                        end
                    end

                    return Garbage
                end

                local Game_Metatable = getrawmetatable(game)

                setreadonly(Game_Metatable, false)

                local __namecall = Game_Metatable.__namecall
                Game_Metatable.__namecall = newcclosure(function(Self, ...)
                    local Method = getnamecallmethod()

                    if Method == "IsTenFootInterface" then
                        return true
                    end

                    return __namecall(Self, ...)
                end)

                setreadonly(Game_Metatable, true)

                repeat task.wait() until game:IsLoaded()

                task.wait(.5)

                setreadonly(Game_Metatable, false)
                Game_Metatable.__namecall = __namecall
                setreadonly(Game_Metatable, true)

                hookfunction(game:GetService("GuiService").IsTenFootInterface, function()
                    return true
                end)
            ]=])

            local Original_Bit32; Original_Bit32 = hookfunction(bit32.bxor, newcclosure(function(...)
                if checkcaller() then
                    return Original_Bit32(...)
                end

                return task.wait(9e9)
            end))

            local __namecall; __namecall = hookmetamethod(game, "__namecall", newcclosure(function(Self, ...)
                local Method = getnamecallmethod()

                if Method == "IsTenFootInterface" then
                    return true
                end

                return __namecall(Self, ...)
            end))
        ]])

        Services.TeleportService:Teleport(10179538382)
    end

    South_Bronx.Rejoin = function(Self, Skip_Statistics, Block_Someone)
        if South_Bronx.Rejoining then
            return
        end

        South_Bronx.Rejoining = true

        Config["Statistics"]["Times Rejoined"] += 1

        do -- Save Farming Data
            if not Skip_Statistics then
                if not isfolder("Sable South Bronx Multi Farm Files") then
                    makefolder("Sable South Bronx Multi Farm Files")
                end

                for Index, Table in next, Config do
                    if typeof(Table) ~= "table" then
                        continue
                    end

                    local Flag = Index

                    for Index, Value in next, Table do
                        if typeof(Value) == "Color3" then
                            writefile(string.format("Sable South Bronx Multi Farm Files/%s.%s", Flag, Index), string.format("return Color3.new(%s)", tostring(Value)))
                            continue
                        end

                        writefile(string.format("Sable South Bronx Multi Farm Files/%s.%s", Flag, Index), tostring(Value))
                    end
                end
            end
        end

        if Auto_Join_Console_Servers and Auto_Block_On_Start then
            queue_on_teleport([[
                local queue_on_teleport = queue_on_teleport or queueonteleport

                queue_on_teleport([=[
                    getgenv().Auto_Block_On_Start = true

                    task.wait(30)

                    getrenv().gcinfo = newcclosure(function()
                        return 0
                    end)

                    script_key = readfile("Sable South Bronx Multi Farm Key.txt")
                    loadstring(game:HttpGet("https://api.luarmor.net/files/v4/loaders/20d8bd01ade93527563a520d8d1ac400.lua"))()
                ]=])
            ]])
        else
            queue_on_teleport([[
                local queue_on_teleport = queue_on_teleport or queueonteleport

                queue_on_teleport([=[
                    shared.Sable_Auto_Rejoiner = true

                    task.wait(30)

                    getrenv().gcinfo = newcclosure(function()
                        return 0
                    end)

                    script_key = readfile("Sable South Bronx Multi Farm Key.txt")
                    loadstring(game:HttpGet("https://api.luarmor.net/files/v4/loaders/20d8bd01ade93527563a520d8d1ac400.lua"))()
                ]=])
            ]])
        end

        South_Bronx:Join_Console_Servers(Block_Someone)
    end
    
    South_Bronx.Play_Invisible_Track = function(Self, Stopping)
        if Stopping then
            if South_Bronx.Invisible_Track then
                South_Bronx.Invisible_Track:Stop()
                South_Bronx.Invisible_Track = nil
            end

            return
        end

        if South_Bronx.Invisible_Track then
            South_Bronx.Invisible_Track:Stop()
            South_Bronx.Invisible_Track = nil
        end
        
        local Invisible_Animation = Instance.new("Animation")
        Invisible_Animation.AnimationId = "rbxassetid://126995783634131"

        local Invisible_Track = LocalPlayer.Character:FindFirstChild("Humanoid"):FindFirstChild("Animator"):LoadAnimation(Invisible_Animation)
        Invisible_Track.Priority = Enum.AnimationPriority.Action4
        Invisible_Track:Play()

        South_Bronx.Invisible_Track = Invisible_Track
    end

    South_Bronx.Play_Classic_Notification = LPH_NO_VIRTUALIZE(function(Self, Message)
        local ReliableRemoteEvent, Buffer_Memory = RemoteEvents:WaitForChild("ReliableRemoteEvent"), buffer.create(6 + #Message)

        buffer.writeu8(Buffer_Memory, 0, 1)
        buffer.writeu8(Buffer_Memory, 1, 1)
        buffer.writeu8(Buffer_Memory, 2, 3)
        buffer.writeu8(Buffer_Memory, 3, 255)
        buffer.writeu8(Buffer_Memory, 4, 0)
        buffer.writeu8(Buffer_Memory, 5, 0)
        buffer.writestring(Buffer_Memory, 6, Message)

        firesignal(ReliableRemoteEvent.OnClientEvent, Buffer_Memory)
    end)
end

if getfenv().Auto_Join_Console_Servers and game.PlaceId ~= 15124180230 then
    return South_Bronx:Rejoin(true)
end

if getgenv().Auto_Block_On_Start then
    return South_Bronx:Rejoin(true, true)
end

local function Format_Time(Seconds)
    local hours = math.floor(Seconds / 3600)
    local minutes = math.floor((Seconds % 3600) / 60)
    local seconds = math.floor(Seconds % 60)

    return string.format("%02d:%02d:%02d", hours, minutes, seconds)
end

local function Comma_Value(Number)
    local Formatted, Replaced = tostring(Number), nil

    while true do
        Formatted, Replaced = string.gsub(Formatted, "^(-?%d+)(%d%d%d)", '%1,%2')

        if Replaced == 0 then
            break
        end
    end

    return Formatted
end

local Character = LPH_NO_VIRTUALIZE(function()
    return LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
end)

local Backpack = LPH_NO_VIRTUALIZE(function()
    return LocalPlayer:WaitForChild("Backpack")
end)

local PlayerGui = LPH_NO_VIRTUALIZE(function()
    return LocalPlayer:WaitForChild("PlayerGui")
end)

local PlayerScripts = LPH_NO_VIRTUALIZE(function()
    return LocalPlayer:WaitForChild("PlayerScripts")
end)

local ClassicNotification = LPH_NO_VIRTUALIZE(function()
    return PlayerGui():WaitForChild("PlayerUI").Notifications.Classic
end)

local TaskUpdate = LPH_NO_VIRTUALIZE(function()
    return PlayerGui():WaitForChild("PlayerUI").Notifications.TaskUpdate.TextLabel
end)

local Money = LPH_NO_VIRTUALIZE(function()
    local Cash = PlayerGui():WaitForChild("PlayerUI").Money.Amount.Text:match("%$([%d,]+)") or "0"
    Cash = Cash:gsub(",", "")
    Cash = tonumber(Cash) or 0

    return Cash
end)

if shared.Sable_Auto_Rejoiner then
    pcall(function()
        for Index, Connection in pairs(getconnections(PlayerGui().IntroUI.SurfaceGui.Frame.Play.MouseButton1Click)) do
            Connection:Fire()
        end

        task.wait(5)
    end)

    if isfolder("Sable South Bronx Multi Farm Files") then
        for Index, Real_File in pairs(listfiles("Sable South Bronx Multi Farm Files")) do
            local File, Target_Index, Holder, Flag = Real_File:gsub("Sable South Bronx Multi Farm Files\\", ""), nil, nil, nil

            for Index = 1, File:len() do
                local Character = File:sub(Index, Index)

                if Character == "." then
                    Target_Index = Index + 1
                    break
                end
            end

            Holder = File:sub(1, Target_Index - 2)
            Flag = File:sub(Target_Index, File:len())

            local Data = readfile(Real_File)
            
            if Data:find("return") then
                Config[Holder][Flag] = loadfile(Real_File)()
            elseif Data:find("true") or Data:find("false") then
                Config[Holder][Flag] = (Data == "true")
            elseif tonumber(Data) then
                Config[Holder][Flag] = tonumber(Data)
            else 
                Config[Holder][Flag] = Data
            end
        end
    end
end

do -- Body (Main)
    local Items = Instance.new("ScreenGui", gethui())
    Items.Name = "\000"
    Items.DisplayOrder = 5
    Items.ResetOnSpawn = false
    Items.IgnoreGuiInset = true

    for Index, Value in next, Garbage do 
        if typeof(Value) ~= "table" then
            continue
        end

        local Homeless = rawget(Value, "Homeless") and typeof(rawget(Value, "Homeless")) == "table"

        if not Homeless then
            continue
        end

        if not rawget(Value.Homeless, "MaxDistance") then
            continue
        end

        Value.Homeless.MaxDistance = 9e9
        Value.NPCs.MaxDistance = 9e9
    end

    do -- Anti Idle
        table.insert(Connections, LocalPlayer.Idled:Connect(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end))
    end

    do -- Auto Safezone and Anti Seat
        table.insert(Connections, RunService.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
            if not Config["Main Settings"].Autofarming then
                South_Bronx.Healing = false
                return
            end

            pcall(function()
                local Humanoid = Character():FindFirstChild("Humanoid")

                if Humanoid.Sit then
                    Humanoid.Sit = false
                end

                if Humanoid.Health <= 75 then
                    Character():PivotTo(CFrame.new(-788, 23, 595))
                    South_Bronx.Healing = true
                else
                    South_Bronx.Healing = false
                end
            end)
        end)))
    end

    do -- Auto Rejoiner
        table.insert(Threads, task.spawn(function()
            local Timer, Old_Cash = 0, Config.Statistics["Cash Made"]

            while task.wait(1) do
                if not Config["Main Settings"].Autofarming then
                    continue
                end

                Timer += 1

                if Timer % 240 ~= 0 then
                    continue
                end

                if Config.Statistics["Cash Made"] > Old_Cash then
                    Old_Cash = Config.Statistics["Cash Made"]
                    continue
                end

                LocalPlayer:Kick("Sable | No cash gained in 4 minutes, rejoining.")
                pcall(South_Bronx.Send_Alert_Webhook, "Rejoining", "No cash gained in 4 minutes.")
                South_Bronx:Rejoin(false, true)
                
                return
            end
        end))
        
        table.insert(Connections, LogService.MessageOut:Connect(function(Message, MessageType)
            if MessageType ~= Enum.MessageType.MessageError then
                return
            end

            if not Config["Main Settings"].Autofarming then
                return
            end

            if not Config["Main Settings"]["Auto Rejoiner"] then
                return
            end

            if Message:lower():find("kick") then
                pcall(South_Bronx.Send_Alert_Webhook, "Rejoining", "You got kicked by the server.")
                South_Bronx:Rejoin()
            end
        end))
    end

    do -- Performance Saver
        local Frame, TextLabel, FPS_Set = Instance.new("Frame", Items), Instance.new("TextLabel", Items), true

        Frame.Name = "\000"
        Frame.Size = UDim2.new(1, 0, 1, 0)
        Frame.Position = UDim2.new(0, 0, 0, 0)
        Frame.BackgroundColor3 = Color3.fromRGB(0,0,0)
        Frame.BackgroundTransparency = 0
        Frame.ZIndex = 0

        TextLabel.Name = "TextLabel"
        TextLabel.Parent = Frame
        TextLabel.Size = UDim2.new(.2, 0, .1, 0)
        TextLabel.AnchorPoint = Vector2.new(.5, .5)
        TextLabel.Position = UDim2.new(.5, 0, .5, 0)
        TextLabel.Font = Enum.Font.SourceSansBold
        TextLabel.RichText = true
        TextLabel.BackgroundTransparency = 1
        TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        TextLabel.TextSize = 34
        TextLabel.Text = "Sable performance saver."
        TextLabel.TextXAlignment = Enum.TextXAlignment.Center
        TextLabel.ZIndex = 0

        table.insert(Connections, RunService.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
            if SableLibrary and SableLibrary.Preset and SableLibrary.Preset.Accent and SableLibrary.Preset.Accent ~= Accent_Color then
                Accent_Color = SableLibrary.Preset.Accent
                Accent_Color_Hex = "#" .. SableLibrary.Preset.Accent:ToHex()
            end

            Frame.Visible = Config["Main Settings"]["Performance Saver"]
            Frame.BackgroundColor3 = Config["Main Settings"]["Performance Saver Color"]

            if Config["Main Settings"]["Performance Saver"] then
                setfpscap(30)
                FPS_Set = false
            elseif not FPS_Set then
                setfpscap(9e9)
                FPS_Set = true
            end

            TextLabel.Text = "<font color='" .. Accent_Color_Hex .. "'>Sable</font>\nperformance saver"
        end)))
    end

    do -- Statistics
        local Old_Money, Money_Offset, Extra_Cash, Sent_Webhook = Money(), 0, Config.Statistics["Cash Made"] or 0, false

        table.insert(Threads, task.spawn(function()
            while task.wait(1) do
                if not Config["Main Settings"].Autofarming then
                    continue
                end

                Config.Statistics.Runtime += 1
            end
        end))

        table.insert(Threads, task.spawn(LPH_NO_VIRTUALIZE(function()
            while task.wait() do
                repeat task.wait() until Character():WaitForChild("Humanoid"):GetState() == Enum.HumanoidStateType.Dead

                if not Config["Main Settings"]["Autofarming"] then
                    continue
                end

                if not Config["Main Settings"]["Auto Rejoiner"] then
                    continue
                end

                LocalPlayer:Kick("Sable | You died during the Multi Farm, rejoining.")
                pcall(South_Bronx.Send_Alert_Webhook, "Rejoining", "Died during the Multi Farm.")
                South_Bronx:Rejoin(false, true)

                return
            end
        end)))

        table.insert(Connections, RunService.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
            local Success, Current_Money = pcall(Money)

            if not Success or Current_Money == 0 then
                return
            end

            Config.Statistics["Current Cash"] = Current_Money

            if Config["Main Settings"].Autofarming then
                Config.Statistics["Cash Made"] = Current_Money - (Old_Money) - Money_Offset + Extra_Cash
            else
                Money_Offset = Current_Money - Old_Money
            end

            if Config["Main Settings"].Autofarming and Config["Goal Settings"]["Enabled"] and Current_Money >= Config["Goal Settings"]["Target Amount"] then
                LocalPlayer:Kick(string.format("Sable | You have reached your goal of $%s.", Comma_Value(Config["Goal Settings"]["Target Amount"])))

                if not Sent_Webhook then
                    Sent_Webhook = true
                    pcall(South_Bronx.Send_Alert_Webhook, "Goal Reached", string.format("You have reached your goal of $%s.", Comma_Value(Config["Goal Settings"]["Target Amount"])))
                end

                Config["Main Settings"].Autofarming = false
            end
        end)))
    end

    do -- Money Sender
        South_Bronx.Send_Money = function()
            if not Config["Money Sender"]["Target Username"] then
                return SableLibrary:Notify({
                    Title = "Sable | Send Money",
                    Description = "Please enter a Target Username!",
                    Duration = 5
                })
            end

            local Target_Player = (function()
                for Index, Player in pairs(Players:GetPlayers()) do
                    if not Player.Name:match(Config["Money Sender"]["Target Username"]) then
                        continue
                    end

                    return Player
                end
            end)()

            if not Target_Player then
                return SableLibrary:Notify({
                    Title = "Sable | Send Money",
                    Description = "Player not found!",
                    Duration = 5
                })
            end

            if Target_Player == LocalPlayer then
                return SableLibrary:Notify({
                    Title = "Sable | Send Money",
                    Description = "You can't send money to yourself!",
                    Duration = 5
                })
            end

            local Buffer_Memory, Original_Identity = buffer.create(4), getthreadidentity()
            buffer.writeu8(Buffer_Memory, 0, 30)
            buffer.writeu8(Buffer_Memory, 1, Target_Player:GetAttribute("ID"))
            buffer.writeu16(Buffer_Memory, 2, math.clamp(Config["Money Sender"]["Send Amount"], 0, 65535))

            setthreadidentity(7)
            South_Bronx:AddData(true, nil, Buffer_Memory)
            setthreadidentity(Original_Identity)

            return true
        end

        table.insert(Threads, task.spawn(function()
            while task.wait(1) do
                if not Config["Money Sender"]["Enabled"] then
                    continue
                end

                local Result = South_Bronx.Send_Money()

                if not Result then
                    continue
                end

                for Index = 1, 2 do
                    South_Bronx.Send_Money()
                    task.wait(.05)
                end

                repeat task.wait() until ClassicNotification().TextTransparency == 0

                local String, Minutes, Seconds = ClassicNotification().Text, 0, 0

                if String:find("do not have") then
                    SableLibrary:Notify({
                        Title = "Sable | Send Money",
                        Description = "You do not have enough money!",
                        Duration = 5
                    })

                    continue
                end

                if String:find("$100,000") then
                    SableLibrary:Notify({
                        Title = "Sable | Send Money",
                        Description = "You have reached the max amount you can send!",
                        Duration = 5
                    })
                    
                    continue
                end

                String = String:gsub("You must wait ", "")
                String = String:gsub(" before you can pay again!", "")

                Minutes = tonumber(string.sub(String, 1, 1))
                Seconds = tonumber(string.sub(String, 3, 4))

                task.wait((Minutes * 60) + Seconds)
            end
        end))
    end

    do -- Webhooks
        South_Bronx.Send_Statistics_Webhook = function()
            if not tostring(Config["Webhook Settings"]["Webhook URL"]):find("discord") then
                return SableLibrary:Notify({
                    Title = "Sable | Send Statistics Webhook",
                    Description = "Please enter a Webhook URL!",
                    Duration = 5
                })
            end

            local Estimated_Time_Until_Goal, Hourly_Rate = "N/A", (Config.Statistics["Cash Made"] / (Config.Statistics.Runtime / 3600))

            if Config["Goal Settings"].Enabled then
                Estimated_Time_Until_Goal = Format_Time(((Config["Goal Settings"]["Target Amount"] - Money()) / Hourly_Rate) * 3600)
            end

            local Webhook_Data = {
                ["embeds"] = {{
                    ["title"] = string.format("Statistics Webhook for %s (@||%s||)", LocalPlayer:GetAttribute("FullName"), LocalPlayer.Name),
                    ["color"] = (function()
                        local Color = SableLibrary.Preset.Accent
                        return (((Color.R * 255) * 65536) + ((Color.G * 255) * 256) + (Color.B * 255))
                    end)(),
                    ["fields"] = {
                        {
                            ["name"] = "🔄️ | Times Rejoined",
                            ["value"] = tostring(Config.Statistics["Times Rejoined"]),
                            ["inline"] = true
                        },
                        {
                            ["name"] = "💰 | Cash Made",
                            ["value"] = (function()
                                if Config.Statistics["Cash Made"] >= 0 then
                                    return "$"
                                else
                                    return "-$"
                                end
                            end)() .. Comma_Value(math.abs(Config.Statistics["Cash Made"])),
                            ["inline"] = true
                        },
                        {
                            ["name"] = "💸 | Current Cash",
                            ["value"] = tostring(PlayerGui():WaitForChild("PlayerUI").Money.Amount.Text),
                            ["inline"] = true
                        },
                        {
                            ["name"] = "♠️ | Casinos Robbed",
                            ["value"] = tostring(Config.Statistics["Casinos Robbed"]),
                            ["inline"] = true
                        },
                        {
                            ["name"] = "🚗 | Cars Robbed",
                            ["value"] = tostring(Config.Statistics["Cars Robbed"]),
                            ["inline"] = true
                        },
                        {
                            ["name"] = "🛒 | Stores Robbed",
                            ["value"] = tostring(Config.Statistics["Stores Robbed"]),
                            ["inline"] = true
                        },
                        {
                            ["name"] = "💳 | Cards Swiped",
                            ["value"] = tostring(Config.Statistics["Cards Swiped"]),
                            ["inline"] = true
                        },
                        {
                            ["name"] = "🍟 | Chips Fed",
                            ["value"] = tostring(Config.Statistics["Chips Fed"]),
                            ["inline"] = true
                        },
                        {
                            ["name"] = "🍬 | Marshmallows Sold",
                            ["value"] = tostring(Config.Statistics["Marshmallows Sold"]),
                            ["inline"] = true
                        },
                        {
                            ["name"] = "🕐 | Autofarm Runtime",
                            ["value"] = tostring(Format_Time(Config.Statistics.Runtime)),
                            ["inline"] = true
                        },
                        {
                            ["name"] = "⌛ | Estimated Time Until Goal",
                            ["value"] = tostring(Estimated_Time_Until_Goal),
                            ["inline"] = true
                        },
                    }
                }},
            }

            local Response = request({
                Url = Config["Webhook Settings"]["Webhook URL"],
                Method = "POST",
                Headers = {["Content-Type"] = "application/json"},
                Body = HttpService:JSONEncode(Webhook_Data)
            })
        end

        South_Bronx.Send_Alert_Webhook = function(Alert_Type, Alert_Message)
            if not Config["Webhook Settings"]["Send Webhooks"] or not tostring(Config["Webhook Settings"]["Webhook URL"]):find("discord") then
                return
            end

            local Webhook_Data = {
                ["content"] = string.format("<@%s>", LRM_LinkedDiscordID),
                ["embeds"] = {{
                    ["title"] = string.format("Alert Webhook for %s (@||%s||)", LocalPlayer:GetAttribute("FullName"), LocalPlayer.Name),
                    ["color"] = 16776960,
                    ["fields"] = {
                        {
                            ["name"] = "Alert Type",
                            ["value"] = Alert_Type,
                            ["inline"] = true
                        },
                        {
                            ["name"] = "Alert Message",
                            ["value"] = Alert_Message,
                            ["inline"] = true
                        },
                    }
                }},
            }

            local Response = request({
                Url = Config["Webhook Settings"]["Webhook URL"],
                Method = "POST",
                Headers = {["Content-Type"] = "application/json"},
                Body = HttpService:JSONEncode(Webhook_Data)
            })
        end

        table.insert(Threads, task.spawn(function()
            while task.wait(1) do
                if not Config["Main Settings"].Autofarming then
                    continue
                end

                if Config.Statistics.Runtime == 0 or Config.Statistics.Runtime % (Config["Webhook Settings"]["Webhook Intervals"] * 60) ~= 0 then
                    continue
                end

                if not Config["Webhook Settings"]["Send Webhooks"] then
                    continue
                end

                South_Bronx.Send_Statistics_Webhook()
            end
        end))
    end

    do -- Main Farm
        local Farming_Data = {
            Current_Apartment = nil,
            Apartment_Pot = nil,
            Apartment_Pot_Timer = nil,

            Chips_Pot = nil,
            Chips_Pot_Timer = nil,

            Casino_Debounce = false,
            Mask_Debounce = false,

            Robbable_Stores = (function()
                repeat
                    VirtualUser:CaptureController()
                    VirtualUser:ClickButton2(Vector2.new())
                    Workspace.CurrentCamera.CFrame *= CFrame.Angles(0, .01, 0)
                    task.wait(.05)
                until #Workspace.Folders.NPCs:GetChildren() >= 38

                local Table = {}

                for Index, NPC in pairs(Workspace.Folders.NPCs:GetChildren()) do
                    if not NPC:FindFirstChild("BrownBag") then
                        continue
                    end

                    local BrownBag = NPC:FindFirstChild("BrownBag")

                    Table[NPC] = {
                        Robbable = true,
                        Last_Robbed = tick() - 600,
                        BrownBag = BrownBag,
                    }

                    table.insert(Threads, task.spawn(LPH_NO_VIRTUALIZE(function()
                        while task.wait(.1) do
                            Table[NPC].Robbable = (tick() - Table[NPC].Last_Robbed) >= 600

                            if BrownBag.Transparency == 1 then
                                continue
                            end

                            repeat task.wait() until BrownBag.Transparency == 1

                            Table[NPC].Last_Robbed = tick()
                        end
                    end)))
                end

                return Table
            end)(),
        }

        local Teleport_Tick = tick()

        local function Teleport_Handler(Target_Pos, Tween)
            if game.PlaceId == 15124180230 then
                --Character():FindFirstChild("Humanoid").Sit = true; task.wait(.05)
                Character():PivotTo(CFrame.new(Target_Pos)); task.wait(.05)
                --Character():FindFirstChild("Humanoid").Sit = false
                return true
            end

            LocalPlayer:Kick("Sable | You are not in a Console Server!")
        end

        local function Fetch_Item(Item)
            local Table = {}

            if (Character():FindFirstChild(Item)) then
                table.insert(Table, Character():FindFirstChild(Item))
            end

            for Index, Object in pairs(Backpack():GetChildren()) do
                if (Object.Name == Item) then
                    table.insert(Table, Object)
                end
            end

            return Table
        end

        local function Fetch_Apartment()
            local Apartments = {
                Workspace:FindFirstChild("Map").Apartments,
                Workspace:FindFirstChild("Map").Locations.DealerAPTs.Apartments,
                Workspace:FindFirstChild("Map").Locations["Large Apartments"].Apartments,
                Workspace:FindFirstChild("Map").Locations.NewGunAPTS.Apartments,
                Workspace:FindFirstChild("Map").Locations["Melrose Apartments"].Units.Unit1.Interior.Apartments,
            }
            
            local Target_Apartment, Closest_Distance = nil, math.huge

            for Index, Object in next, Apartments do
                for Index, Object in next, Object:GetChildren() do
                    if not Object:IsA("Folder") or not Object:FindFirstChild("Apartment") then
                        continue
                    end

                    local Apartment = Object:FindFirstChild("Apartment")

                    local Board = Apartment:FindFirstChild("Board")
                    local Occupation = Board:FindFirstChild("SurfaceGui").Occupation
                    local Magnitude = (CurrentCamera.CFrame.Position - Board.Position).Magnitude

                    if not Apartment:FindFirstChild("Interior"):FindFirstChild("Cooking Pot") then
                        continue
                    end

                    if Occupation.Text == LocalPlayer.Name then
                        return Apartment
                    end

                    if not Occupation.Text:match("VACANT") then
                        continue
                    end

                    if Magnitude < Closest_Distance and Apartment:FindFirstChild("Interior"):FindFirstChild("Cooking Pot") or Apartment:FindFirstChild("Interior"):FindFirstChild("Cooking Pot1") or Apartment:FindFirstChild("Interior"):FindFirstChild("Kitchen") and (Apartment:FindFirstChild("Interior"):FindFirstChild("Kitchen"):FindFirstChild("Cooking Pot") or Apartment:FindFirstChild("Interior"):FindFirstChild("Kitchen"):FindFirstChild("Cooking Pot1")) then
                        Closest_Distance = Magnitude
                        Target_Apartment = Apartment
                    end
                end
            end

            return Target_Apartment
        end

        local function Fetch_Homeless_Person()
            local HomelessPeople = Workspace:FindFirstChild("Folders").CornerSitters
            local Closest_Homeless_Person = nil
            local Closest_Distance = math.huge

            for Index, Homeless_Person in pairs(HomelessPeople:GetChildren()) do
                local RightLowerLeg = Homeless_Person:FindFirstChild("RightLowerLeg")
                local HRP_Self = Character():FindFirstChild("HumanoidRootPart")

                if (math.floor(RightLowerLeg.Rotation.X) ~= 90) then
                    continue
                end

                local Magnitude = (RightLowerLeg.Position - HRP_Self.Position).Magnitude

                if (Magnitude < Closest_Distance) then
                    Closest_Distance = Magnitude
                    Closest_Homeless_Person = Homeless_Person
                end
            end

            return Closest_Homeless_Person
        end

        local function Fetch_Available_ATM()
            local ATMS_Folder = Workspace:FindFirstChild("Map"):FindFirstChild("ATMS")
            local Closest_ATM = nil
            local Closest_Distance = math.huge

            for Index, ATM in pairs(ATMS_Folder:GetChildren()) do
                local ATMScreen = ATM:FindFirstChild("ATMScreen")
                local HRP_Self = Character():FindFirstChild("HumanoidRootPart")

                if (ATMScreen.Transparency ~= 0) then
                    continue
                end

                local Magnitude = (ATM.Position - HRP_Self.Position).Magnitude

                if (Magnitude < Closest_Distance) then
                    Closest_Distance = Magnitude
                    Closest_ATM = ATM
                end
            end

            return Closest_ATM
        end

        local function Fetch_Available_Car()
            local RobbableCars = Workspace:FindFirstChild("Folders").RobbableCars

            local RobbableCar = nil
            local Closest_Distance = math.huge
            
            for Index, Object in pairs(RobbableCars:GetChildren()) do
                local Magnitude = (Object.WorldPivot.Position - Character():FindFirstChild("HumanoidRootPart").Position).Magnitude
                local WindowBreak = Object:FindFirstChild("WindowBreak")
                local WindowBreak_Prompt = WindowBreak:FindFirstChild("Attachment").ProximityPrompt

                if (WindowBreak.Transparency ~= 1) then
                    if (Magnitude < Closest_Distance) then
                        RobbableCar = Object
                        Closest_Distance = Magnitude
                    end
                end
            end

            return RobbableCar
        end

        Init_Functions = {
            Mask = function()
                if Farming_Data.Mask_Debounce then
                    return
                end

                if not Character():FindFirstChild("White Ski Mask") and not Backpack():FindFirstChild("White Ski Mask") then
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Vector3.new(-367, 4, -321))

                    task.wait(.25)

                    local Buffer_Memory = buffer.create(3)

                    buffer.writeu8(Buffer_Memory, 0, 24)
                    buffer.writeu8(Buffer_Memory, 1, 28)
                    buffer.writeu8(Buffer_Memory, 2, 9)

                    South_Bronx:AddData(true, nil, Buffer_Memory)

                    task.wait(.5)

                    return Init_Functions.Mask()
                end
                
                if not Character():FindFirstChild("White Ski Mask") then
                    Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("White Ski Mask"))
                    task.wait(.25)
                end

                local Buffer_Memory = buffer.create(2)

                buffer.writeu8(Buffer_Memory, 0, 19)
                buffer.writeu8(Buffer_Memory, 1, 1)

                South_Bronx:AddData(true, nil, Buffer_Memory)

                task.wait(.5)

                Character():FindFirstChild("Humanoid"):UnequipTools(); Farming_Data.Mask_Debounce = true
            end,

            Backpack = function()
                local BackpacksUIHandler = require(PlayerScripts()["Client.Initializer"].Modules.Gameplay.NPCInteractions.BackpacksUIHandler)
                local GetStat = RemoteEvents:WaitForChild("GetStat")

                local Closet = GetStat:InvokeServer(
                    "Character",
                    "Closet"
                )

                if not Character():FindFirstChild("Backpack") then
                    if #Closet["Backpacks"] < 1 then
                        if South_Bronx.Healing then
                            repeat task.wait() until not South_Bronx.Healing
                        end

                        Teleport_Handler(Vector3.new(996, 5, 425))

                        task.wait(.5)

                        local Buffer_Memory = buffer.create(4)

                        buffer.writeu8(Buffer_Memory, 0, 29)
                        buffer.writeu8(Buffer_Memory, 1, 1)
                        buffer.writeu8(Buffer_Memory, 2, 9)
                        buffer.writeu8(Buffer_Memory, 3, BackpacksUIHandler.DisplayItems["BronxsBacks"][4].ID)

                        South_Bronx:AddData(true, nil, Buffer_Memory); task.wait(.5)

                        task.wait(.5)

                        return Init_Functions.Backpack()
                    end

                    local Dresser = (function()
                        local Apartments = {
                            Workspace:FindFirstChild("Map").Apartments,
                            Workspace:FindFirstChild("Map").Locations.DealerAPTs.Apartments,
                            Workspace:FindFirstChild("Map").Locations["Large Apartments"].Apartments,
                            Workspace:FindFirstChild("Map").Locations.NewGunAPTS.Apartments,
                            Workspace:FindFirstChild("Map").Locations["Melrose Apartments"].Units.Unit1.Interior.Apartments,
                        }
                        local Closest_Dresser, Closest_Distance = nil, 9e9

                        for Index, Object in next, Apartments do
                            for Index, Object in pairs(Object:GetChildren()) do
                                if not Object:IsA("Folder") or not Object:FindFirstChild("Apartment") then
                                    continue
                                end

                                local Interior = Object:FindFirstChild("Apartment").Interior
                                local Box = Object:FindFirstChild("Box", true)
                                local Dresser = Box and Object:FindFirstChild("Box", true).Parent

                                if not Dresser then
                                    continue
                                end

                                local Magnitude = (CurrentCamera.CFrame.Position - Box.Position).Magnitude

                                if Magnitude < Closest_Distance then
                                    Closest_Distance = Magnitude; Closest_Dresser = Dresser
                                end
                            end
                        end

                        return Closest_Dresser
                    end)()

                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Dresser:FindFirstChild("Box").Position + Vector3.new(0, 3, 0))

                    task.wait(.5)

                    local Target_ID = (function()
                        for Index, Value in next, BackpacksUIHandler.DisplayItems["BronxsBacks"] do
                            if table.find(Closet.Backpacks, Value.Name) then
                                return Value.ID
                            end
                        end
                    end)()

                    local Buffer_Memory = buffer.create(4)

                    buffer.writeu8(Buffer_Memory, 0, 29)
                    buffer.writeu8(Buffer_Memory, 1, 2)
                    buffer.writeu8(Buffer_Memory, 2, 9)
                    buffer.writeu8(Buffer_Memory, 3, Target_ID)

                    South_Bronx:AddData(true, nil, Buffer_Memory)

                    task.wait(2)

                    return Init_Functions.Backpack()
                end
            end,
            
            Crowbar = function()
                local Crowbar_Pos = Vector3.new(1004, 6, -324)
                local PromptPurchases = Workspace:FindFirstChild("Folders").PromptPurchases

                if not Character():FindFirstChild("Crowbar") and not LocalPlayer:WaitForChild("Backpack"):FindFirstChild("Crowbar") then
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Crowbar_Pos)

                    repeat task.wait() until PromptPurchases:FindFirstChild("Crowbar")

                    local Crowbar = PromptPurchases:FindFirstChild("Crowbar")
                    local Crowbar_Prompt = Crowbar:FindFirstChild("proxprompt").ProximityPrompt

                    for Index, Object in pairs(PromptPurchases:GetChildren()) do
                        if Object.Name == "Crowbar" then
                            continue
                        end

                        Object:FindFirstChild("proxprompt"):FindFirstChildOfClass("ProximityPrompt").Enabled = false
                    end; task.wait(.05)

                    fireproximityprompt(Crowbar_Prompt)

                    task.wait(1)

                    for Index, Object in pairs(PromptPurchases:GetChildren()) do
                        if Object.Name == "Crowbar" then
                            continue
                        end
                        
                        Object:FindFirstChild("proxprompt"):FindFirstChildOfClass("ProximityPrompt").Enabled = true
                    end

                    return Init_Functions.Crowbar()
                end
            end,

            Gun = function()
                if not Character():FindFirstChild("Ammo", true) and not Backpack():FindFirstChild("Ammo", true) then
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Vector3.new(184, 8, -190))

                    local TP9_Elite = Workspace.Folders.PromptPurchases:WaitForChild("TP9 Elite")
                    local TP9_Elite_Prompt = TP9_Elite.proxprompt:FindFirstChildOfClass("ProximityPrompt")
                    
                    for Index, Object in pairs(Workspace.Folders.PromptPurchases:GetChildren()) do
                        if Object.Name == "TP9 Elite" then
                            continue
                        end
                        
                        Object:FindFirstChild("proxprompt"):FindFirstChildOfClass("ProximityPrompt").Enabled = false
                    end

                    task.wait(.05)

                    fireproximityprompt(TP9_Elite_Prompt)

                    task.wait(1)

                    for Index, Object in pairs(Workspace.Folders.PromptPurchases:GetChildren()) do
                        if Object.Name == "TP9 Elite" then
                            continue
                        end
                        
                        Object:FindFirstChild("proxprompt"):FindFirstChildOfClass("ProximityPrompt").Enabled = true
                    end

                    return Init_Functions.Gun()
                end
            end,

            Apartment = function()
                local Apartment = Fetch_Apartment()

                if not Apartment then
                    Teleport_Handler(Vector3.new(-788, 23, 595))
                    
                    repeat
                        Apartment = Fetch_Apartment()
                        task.wait(.5)
                    until Apartment
                end


                local Board = Apartment:FindFirstChild("Board")
                local Board_Prompt = Board:FindFirstChildOfClass("ProximityPrompt")
                local Occupation = Board:FindFirstChild("SurfaceGui").Occupation

                if Occupation.Text ~= LocalPlayer.Name then
                    repeat
                        if South_Bronx.Healing then
                            repeat task.wait() until not South_Bronx.Healing
                        end

                        Teleport_Handler(Board.Position)

                        task.wait(.5)

                        fireproximityprompt(Board_Prompt)

                        task.wait(1.25)
                    until Occupation.Text ~= "VACANT"

                    task.wait(.5)

                    return Init_Functions.Apartment()
                end

                Farming_Data.Current_Apartment = Apartment
                Farming_Data.Apartment_Pot = Apartment:FindFirstChild("Interior"):FindFirstChild("Cooking Pot") or Apartment:FindFirstChild("Interior"):FindFirstChild("Cooking Pot1") or Apartment:FindFirstChild("Interior"):FindFirstChild("Kitchen") and (Apartment:FindFirstChild("Interior"):FindFirstChild("Kitchen"):FindFirstChild("Cooking Pot") or Apartment:FindFirstChild("Interior"):FindFirstChild("Kitchen"):FindFirstChild("Cooking Pot1"))
                Farming_Data.Apartment_Pot_Timer = Farming_Data.Apartment_Pot:FindFirstChild("Timer").TextLabel

                local Door = Apartment:FindFirstChild("Doors").Door
                local DoorLock_Prompt = Door:FindFirstChild("LockAttachment") and Door:FindFirstChild("LockAttachment"):FindFirstChildOfClass("ProximityPrompt") or Door:FindFirstChild("LockAttach"):FindFirstChildOfClass("ProximityPrompt")
                local Interact = Door:FindFirstChild("Interact")
                local Interact_Prompt = Interact and Interact:FindFirstChild("DoorAttachment") and Interact:FindFirstChild("DoorAttachment"):FindFirstChildOfClass("ProximityPrompt") or Door:FindFirstChild("DoorAttach"):FindFirstChildOfClass("ProximityPrompt")

                if not Interact then Interact = Door end

                if DoorLock_Prompt.ActionText ~= "Unlock" 
                or math.floor(Door.Rotation.Y) % 90 ~= 0 then
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    if math.floor(Door.Rotation.Y) % 90 ~= 0 then
                        Teleport_Handler(Door.Position)

                        task.wait(.25)

                        fireproximityprompt(Interact_Prompt)

                        task.wait(.75)
                    end

                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    if DoorLock_Prompt.ActionText ~= "Unlock" then
                        Teleport_Handler(Door.Position)

                        task.wait(.25)

                        fireproximityprompt(DoorLock_Prompt)

                        task.wait(.75)
                    end

                    return Init_Functions.Apartment()
                end; task.wait(.5)

                if Apartment:FindFirstChild("Doors"):FindFirstChild("BackDoor") then
                    local BackDoor = Apartment:FindFirstChild("Doors").BackDoor
                    local DoorLock_Prompt = BackDoor:FindFirstChild("LockAttachment") and BackDoor:FindFirstChild("LockAttachment"):FindFirstChildOfClass("ProximityPrompt") or BackDoor:FindFirstChild("LockAttach"):FindFirstChildOfClass("ProximityPrompt")
                    local Interact = BackDoor:FindFirstChild("Interact")
                    local Interact_Prompt = Interact and Interact:FindFirstChild("DoorAttachment") and Interact:FindFirstChild("DoorAttachment"):FindFirstChildOfClass("ProximityPrompt") or BackDoor:FindFirstChild("DoorAttach"):FindFirstChildOfClass("ProximityPrompt")

                    if not Interact then Interact = BackDoor end

                    if DoorLock_Prompt.ActionText ~= "Unlock" 
                    or math.floor(BackDoor.Rotation.Y) % 90 ~= 0 then
                        if South_Bronx.Healing then
                            repeat task.wait() until not South_Bronx.Healing
                        end

                        if math.floor(BackDoor.Rotation.Y) % 90 ~= 0 then
                            Teleport_Handler(BackDoor.Position)

                            task.wait(.25)

                            fireproximityprompt(Interact_Prompt)

                            task.wait(.75)
                        end

                        if South_Bronx.Healing then
                            repeat task.wait() until not South_Bronx.Healing
                        end

                        if DoorLock_Prompt.ActionText ~= "Unlock" then
                            Teleport_Handler(BackDoor.Position)

                            task.wait(.25)

                            fireproximityprompt(DoorLock_Prompt)

                            task.wait(.75)
                        end

                        return Init_Functions.Apartment()
                    end
                end
            end,

            Box_Farm = function(Itterations)
                if Itterations == 0 then
                    local Darrian_Johnson = Workspace:FindFirstChild("Folders").NPCs:WaitForChild("Darrian Johnson")

                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Darrian_Johnson.WorldPivot.Position + Vector3.new(0, 2, 0), true)

                    task.wait(.5)

                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    local Buffer_Memory = buffer.create(3)

                    buffer.writeu8(Buffer_Memory, 0, 22)
                    buffer.writeu8(Buffer_Memory, 1, 1)
                    buffer.writeu8(Buffer_Memory, 2, 2)

                    South_Bronx:AddData(true, nil, Buffer_Memory); task.wait(.5)

                    task.wait(.5)

                    return
                end

                local PlaceHere = Workspace:FindFirstChild("Interactions").PlaceHere
                local PlaceHere_Prompt = PlaceHere:FindFirstChild("Attachment").ProximityPrompt

                if not (Character():FindFirstChild("Crate"))
                and not (Backpack():FindFirstChild("Crate")) then
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(PlaceHere.Position + Vector3.new(0, 4, 0), true)

                    task.wait(.5)

                    repeat
                        if South_Bronx.Healing then
                            repeat task.wait() until not South_Bronx.Healing
                        end

                        Teleport_Handler(PlaceHere.Position + Vector3.new(0, 4, 0))

                        fireproximityprompt(PlaceHere_Prompt)

                        task.wait(1)
                    until (Character():FindFirstChild("Crate") or Backpack():FindFirstChild("Crate") or ClassicNotification().Text:match("You do not have an active job session!") and ClassicNotification().TextTransparency == 0)

                    if (ClassicNotification().Text:match("You do not have an active job session!") and ClassicNotification().TextTransparency == 0) then
                        local Darrian_Johnson = Workspace:FindFirstChild("Folders").NPCs:WaitForChild("Darrian Johnson")

                        if South_Bronx.Healing then
                            repeat task.wait() until not South_Bronx.Healing
                        end

                        Teleport_Handler(Darrian_Johnson.WorldPivot.Position + Vector3.new(0, 2, 0), true)

                        task.wait(.5)

                        if South_Bronx.Healing then
                            repeat task.wait() until not South_Bronx.Healing
                        end

                        local Buffer_Memory = buffer.create(3)

                        buffer.writeu8(Buffer_Memory, 0, 22)
                        buffer.writeu8(Buffer_Memory, 1, 1)
                        buffer.writeu8(Buffer_Memory, 2, 1)

                        South_Bronx:AddData(true, nil, Buffer_Memory); task.wait(.5)

                        task.wait(.5)

                        repeat task.wait() until ClassicNotification().TextTransparency == 1
                    end

                    return Init_Functions.Box_Farm(Itterations)
                end
                
                local function Emulate_Movements()
                    for i = 1, 8 do
                        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.W, false, nil)
                        task.wait(.2)
                        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.W, false, nil)
                        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.A, false, nil)
                        task.wait(.2)
                        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.A, false, nil)
                        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.S, false, nil)
                        task.wait(.2)
                        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.S, false, nil)
                        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.D, false, nil)
                        task.wait(.2)
                        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.D, false, nil)
                    end
                end

                Emulate_Movements()

                task.wait(.5)

                if South_Bronx.Healing then
                    repeat task.wait() until not South_Bronx.Healing
                end

                local ClickBox = Workspace:FindFirstChild("Interactions").CrateTruck.Model.ClickBox
                local ClickBox_Prompt = ClickBox:FindFirstChild("Attachment").ProximityPrompt

                Teleport_Handler(Vector3.new(-401, 3, -74), true)
                
                task.wait(.5)

                Emulate_Movements()

                task.wait(.5)

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(ClickBox.Position)

                    task.wait(.5)

                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    if not (Character():FindFirstChild("Crate")) then
                        Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("Crate"))
                        task.wait(.5)
                    end

                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    fireproximityprompt(ClickBox_Prompt)

                    task.wait(.5)
                until not Character():FindFirstChild("Crate") and not Backpack():FindFirstChild("Crate")

                task.wait(.5)

                Emulate_Movements()

                return Init_Functions.Box_Farm(Itterations - 1)
            end,
        }
        
        Farming_Functions = {
            Purchase_Marshmallow_Ingredients = function()
                if South_Bronx.Healing then
                    repeat task.wait() until not South_Bronx.Healing
                end

                local Water = Fetch_Item("Water")
                local Sugar_Block_Bag = Fetch_Item("Sugar Block Bag")
                local Gelatin = Fetch_Item("Gelatin")

                if #Water == 0
                or #Sugar_Block_Bag == 0
                or #Gelatin == 0 then
                    local Lamont_Bell = Workspace:FindFirstChild("Folders").NPCs:WaitForChild("Lamont Bell")

                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Lamont_Bell.WorldPivot.Position + Vector3.new(2, 0, 0))

                    task.wait(.25)

                    if (#Water == 0) then
                        local Buffer_Memory = buffer.create(3)

                        buffer.writeu8(Buffer_Memory, 0, 24)
                        buffer.writeu8(Buffer_Memory, 1, Lamont_Bell:GetAttribute("ID") or 255)
                        buffer.writeu8(Buffer_Memory, 2, 3)

                        South_Bronx:AddData(true, nil, Buffer_Memory)

                        task.wait(.4)
                    end

                    if (#Sugar_Block_Bag == 0) then
                        local Buffer_Memory = buffer.create(3)

                        buffer.writeu8(Buffer_Memory, 0, 24)
                        buffer.writeu8(Buffer_Memory, 1, Lamont_Bell:GetAttribute("ID") or 255)
                        buffer.writeu8(Buffer_Memory, 2, 2)

                        South_Bronx:AddData(true, nil, Buffer_Memory)

                        task.wait(.4)
                    end

                    if (#Gelatin == 0) then
                        local Buffer_Memory = buffer.create(3)

                        buffer.writeu8(Buffer_Memory, 0, 24)
                        buffer.writeu8(Buffer_Memory, 1, Lamont_Bell:GetAttribute("ID") or 255)
                        buffer.writeu8(Buffer_Memory, 2, 1)

                        South_Bronx:AddData(true, nil, Buffer_Memory)

                        task.wait(.4)
                    end

                    return Farming_Functions.Purchase_Marshmallow_Ingredients()
                end
            end,

            Pour_Water = function()
                local Cooking_Pot = Farming_Data.Apartment_Pot
                local Cooking_Pot_Prompt = Cooking_Pot:FindFirstChild("Attachment").ProximityPrompt

                if not (Character():FindFirstChild("Water")) then
                    Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("Water"))
                    task.wait(.25)
                end

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Cooking_Pot.Position + Vector3.new(0, 2, 0))

                    task.wait(.5)

                    fireproximityprompt(Cooking_Pot_Prompt)

                    task.wait(1.3)
                until (TaskUpdate().Text:match("Wait") and not Character():FindFirstChild("Water")) or (ClassicNotification().Text == "You do not have permission to cook in this apartment." and ClassicNotification().TextTransparency == 0)

                if (ClassicNotification().Text == "You do not have permission to cook in this apartment." and ClassicNotification().TextTransparency == 0) then
                    Init_Functions.Apartment(); task.wait(.25)
                    return Farming_Functions.Pour_Water()
                end
            end,

            Add_Gelatin_And_Sugar_Block_Bag = function()
                local Cooking_Pot = Farming_Data.Apartment_Pot
                local Cooking_Pot_Prompt = Cooking_Pot:FindFirstChild("Attachment").ProximityPrompt

                if not (Character():FindFirstChild("Sugar Block Bag")) then
                    Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("Sugar Block Bag"))
                    task.wait(.25)
                end

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Cooking_Pot.Position + Vector3.new(0, 2, 0))

                    task.wait(.5)

                    fireproximityprompt(Cooking_Pot_Prompt)

                    task.wait(1.3)
                until (TaskUpdate().Text:match("Pour")) and not (Character():FindFirstChild("Sugar Block Bag"))
                

                if not (Character():FindFirstChild("Gelatin")) then
                    Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("Gelatin"))
                    task.wait(.25)
                end

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Cooking_Pot.Position + Vector3.new(0, 2, 0))

                    task.wait(.5)

                    fireproximityprompt(Cooking_Pot_Prompt)

                    task.wait(1.3)
                until (TaskUpdate().Text:match("Let")) and not (Character():FindFirstChild("Gelatin"))
            end,

            Bag_Marshmallow_And_Sell = function()
                if South_Bronx.Healing then
                    repeat task.wait() until not South_Bronx.Healing
                end

                local Cooking_Pot = Farming_Data.Apartment_Pot
                local Cooking_Pot_Prompt = Cooking_Pot:FindFirstChild("Attachment").ProximityPrompt

                if not (Character():FindFirstChild("Empty Bag")) then
                    Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("Empty Bag"))
                    task.wait(.25)
                end

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Cooking_Pot.Position + Vector3.new(0, 2, 0))

                    task.wait(.25)

                    fireproximityprompt(Cooking_Pot_Prompt)

                    task.wait(.25)
                until (Character():FindFirstChild("Small Marshmallow Bag") or Character():FindFirstChild("Medium Marshmallow Bag") or Character():FindFirstChild("Large Marshmallow Bag"))

                local Lamont_Bell = Workspace:FindFirstChild("Folders").NPCs:WaitForChild("Lamont Bell")
                local Lamont_Bell_Prompt = Lamont_Bell:FindFirstChild("UpperTorso").ProximityPrompt

                if South_Bronx.Healing then
                    repeat task.wait() until not South_Bronx.Healing
                end

                Teleport_Handler(Lamont_Bell.WorldPivot.Position + Vector3.new(0, 2, 0))

                task.wait(.25)

                if South_Bronx.Healing then
                    repeat task.wait() until not South_Bronx.Healing
                end

                local Old_Count_S = Fetch_Item("Small Marshmallow Bag")
                local Old_Count_M = Fetch_Item("Medium Marshmallow Bag")
                local Old_Count_L = Fetch_Item("Large Marshmallow Bag")

                for Index = 1, 3 do
                    Character():FindFirstChild("Humanoid"):UnequipTools()

                    if PlayerGui():FindFirstChild("DialogueUI") then
                        local MainFrame = PlayerGui():FindFirstChild("DialogueUI").MainFrame

                        pcall(function()
                            getconnections(MainFrame.ResponseFrame.List["2"].MouseButton1Click)[1]:Fire()
                        end); repeat task.wait() until not PlayerGui():FindFirstChild("DialogueUI")
                    end

                    for Index, Object in pairs(Backpack():GetChildren()) do
                        if (Object.Name:find("Marshmallow")) then
                            Character():FindFirstChild("Humanoid"):EquipTool(Object)

                            task.wait(.1)
                            
                            fireproximityprompt(Lamont_Bell_Prompt)

                            task.wait(.4)
                        end
                    end; Character():FindFirstChild("Humanoid"):UnequipTools()
                end

                if PlayerGui():FindFirstChild("DialogueUI") then
                    local MainFrame = PlayerGui():FindFirstChild("DialogueUI").MainFrame

                    pcall(function()
                        getconnections(MainFrame.ResponseFrame.List["2"].MouseButton1Click)[1]:Fire()
                    end); repeat task.wait() until not PlayerGui():FindFirstChild("DialogueUI")
                end

                local New_Count_S = Fetch_Item("Small Marshmallow Bag")
                local New_Count_M = Fetch_Item("Medium Marshmallow Bag")
                local New_Count_L = Fetch_Item("Large Marshmallow Bag")

                local Final = ((#New_Count_S - #Old_Count_S) + (#New_Count_M - #Old_Count_M) + (#New_Count_L - #Old_Count_L))
                Config.Statistics["Marshmallows Sold"] -= Final; task.wait(.25)
            end,

            Purchase_Fake_ID = function()
                local FakeIDSeller = Workspace:FindFirstChild("Folders").NPCs:WaitForChild("FakeIDSeller")
                local FakeIDSeller_Prompt = FakeIDSeller:FindFirstChild("UpperTorso").Attachment.ProximityPrompt
                
                if not (Character():FindFirstChild("Fake ID")) and not (Backpack():FindFirstChild("Fake ID")) then
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(FakeIDSeller:FindFirstChild("UpperTorso").Position + Vector3.new(0, 1, 0))

                    task.wait(.25)

                    fireproximityprompt(FakeIDSeller_Prompt)

                    task.wait(1.1)

                    return Farming_Functions.Purchase_Fake_ID()
                end
            end,

            Apply_For_Card = function()            
                local Bank_Teller = Workspace:FindFirstChild("Folders").NPCs:WaitForChild("Bank Teller")
                local Bank_Teller_Head = Bank_Teller:FindFirstChild("Head")
                local Bank_Teller_Prompt = Bank_Teller:FindFirstChild("UpperTorso").Attachment.ProximityPrompt

                if South_Bronx.Healing then
                    repeat task.wait() until not South_Bronx.Healing
                end

                Teleport_Handler(Vector3.new(-49, 4, -311))
                
                task.wait(.25)

                repeat task.wait() until math.floor(Bank_Teller_Head.Rotation.X) == 0

                local Safety_Counter = 0

                repeat
                    if not (Character():FindFirstChild("Fake ID")) then
                        Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("Fake ID"))
                        task.wait(.25)
                    end

                    Teleport_Handler(Vector3.new(-49, 4, -311))

                    task.wait(.1)

                    --[[Bank_Teller_Prompt:InputHoldBegin()
                    task.wait(Bank_Teller_Prompt.HoldDuration + .1)
                    Bank_Teller_Prompt:InputHoldEnd()]]

                    local Result, Latest, Timeout = nil, tick(), 2

                    table.insert(Threads, task.spawn(function()
                        Result = fireproximityprompt(Bank_Teller_Prompt)
                    end))

                    repeat task.wait() until Result or (tick() - Latest) > Timeout

                    Safety_Counter += 1

                    task.wait(1)
                until not (Character():FindFirstChild("Fake ID")) and not (Backpack():FindFirstChild("Fake ID")) or Safety_Counter >= 5

                if (Safety_Counter >= 5 and (Character():FindFirstChild("Fake ID") or Backpack():FindFirstChild("Fake ID"))) then
                    repeat task.wait() until (ClassicNotification().TextTransparency == 1)

                    local CardPickup = Workspace:FindFirstChild("CardPickup")

                    if not CardPickup then
                        repeat
                            CardPickup = Workspace:FindFirstChild("CardPickup")
                            task.wait()
                        until CardPickup
                    end

                    local CardPickup_Prompt = CardPickup:FindFirstChild("Attachment").ProximityPrompt

                    Teleport_Handler(CardPickup.Position + Vector3.new(0, 2, 0))
                    
                    task.wait(.25)

                    repeat
                        fireproximityprompt(CardPickup_Prompt)
                        task.wait(.25)
                    until (ClassicNotification().TextTransparency ~= 1)

                    return Farming_Functions.Apply_For_Card()
                end
            end,

            Pickup_Card_And_Swipe_Card = function()
                local CardPickup = Workspace:FindFirstChild("Interactions").CardPickup
                local CardPickup_Prompt = CardPickup:FindFirstChild("Attachment").ProximityPrompt

                if South_Bronx.Healing then
                    repeat task.wait() until not South_Bronx.Healing
                end

                Teleport_Handler(CardPickup.Position + Vector3.new(0, 2, 0))

                task.wait(.25)

                local Old_Cards = #Fetch_Item("Card")
                local New_Cards = #Fetch_Item("Card")

                repeat
                    fireproximityprompt(CardPickup_Prompt)

                    task.wait(.1)

                    New_Cards = #Fetch_Item("Card")
                until (ClassicNotification().TextTransparency ~= 1) or (New_Cards - Old_Cards) >= 1
                
                task.wait(.25)

                while (Character():FindFirstChild("Card") or Backpack():FindFirstChild("Card")) do
                    local Available_ATM = Fetch_Available_ATM()

                    if (Available_ATM) then
                        local ATM_Prompt = Available_ATM:FindFirstChild("Attachment").ProximityPrompt

                        if South_Bronx.Healing then
                            repeat task.wait() until not South_Bronx.Healing
                        end

                        Teleport_Handler(Available_ATM.Position)

                        task.wait(.25)

                        repeat
                            if South_Bronx.Healing then
                                repeat task.wait() until not South_Bronx.Healing
                            end

                            Teleport_Handler(Available_ATM.Position)

                            task.wait(.25)

                            fireproximityprompt(ATM_Prompt)

                            task.wait(.25)
                        until (PlayerGui():FindFirstChild("ATM")) or Available_ATM:FindFirstChild("ATMScreen").Transparency == 1

                        if Available_ATM:FindFirstChild("ATMScreen").Transparency == 1 then
                            continue
                        end

                        local ATM_Gui = PlayerGui():FindFirstChild("ATM")
                        local SwipeButton = ATM_Gui and ATM_Gui:FindFirstChild("Frame").Swipe

                        repeat
                            if South_Bronx.Healing then
                                repeat task.wait() until not South_Bronx.Healing
                            end

                            Teleport_Handler(Available_ATM.Position)

                            if not (Character():FindFirstChild("Card")) then
                                Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("Card"))
                                task.wait(.25)
                            end

                            if not (PlayerGui():FindFirstChild("ATM")) then
                                fireproximityprompt(ATM_Prompt)
                                
                                task.wait(.25)

                                ATM_Gui = PlayerGui():FindFirstChild("ATM")
                                SwipeButton = ATM_Gui and ATM_Gui:FindFirstChild("Frame").Swipe
                            end

                            pcall(function()
                                SwipeButton.Size = UDim2.new(10, 0, 10, 0)
                                SwipeButton.Position = UDim2.new(-5, 0, -2, 0)
                            end)

                            pcall(function()
                                GuiService.SelectedObject = ATM_Gui:FindFirstChild("Frame").Swipe

                                task.wait(.25)

                                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
                                task.wait(.05)
                                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.BackSlash, false, game)
                                task.wait(0.05)
                                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
                                task.wait(.05)
                                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.BackSlash, false, game)
                                task.wait(0.05)
                            end)

                            pcall(function()
                                replicatesignal(ATM_Gui:FindFirstChild("Frame").Swipe.MouseButton1Click, LocalPlayer)
                                task.wait(.5)
                            end)

                            if (Character():FindFirstChild("Card")) then
                                pcall(function()
                                    mousemoveabs(CurrentCamera.ViewportSize.X * .725, CurrentCamera.ViewportSize.Y * .6); task.wait(.25)
                                    mouse1click(); task.wait(.5)
                                end)
                            end

                            task.wait(.25)
                        until not (Character():FindFirstChild("Card")) or (Available_ATM:FindFirstChild("ATMScreen").Transparency == 1)

                        Config.Statistics["Cards Swiped"] += 1

                        repeat task.wait() until (Available_ATM:FindFirstChild("ATMScreen").Transparency == 1); task.wait(.25)
                    else
                        break
                    end
                end
            end,

            Purchase_Chip_Ingredients = function()
                local LuciaVillanueva = Workspace:FindFirstChild("Folders").NPCs:WaitForChild("LuciaVillanueva")
                local Potato = Fetch_Item("Potato")
                local Flour = Fetch_Item("Flour")

                if (#Potato == 0)
                or (#Flour == 0) then
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Vector3.new(-760, 4, -196))

                    task.wait(.25)

                    if (#Potato == 0) then
                        local Buffer_Memory = buffer.create(3)

                        buffer.writeu8(Buffer_Memory, 0, 24)
                        buffer.writeu8(Buffer_Memory, 1, LuciaVillanueva:GetAttribute("ID") or 255)
                        buffer.writeu8(Buffer_Memory, 2, 2)

                        South_Bronx:AddData(true, nil, Buffer_Memory)
                        
                        task.wait(.4)
                    end

                    if (#Flour == 0) then
                        local Buffer_Memory = buffer.create(3)

                        buffer.writeu8(Buffer_Memory, 0, 24)
                        buffer.writeu8(Buffer_Memory, 1, LuciaVillanueva:GetAttribute("ID") or 255)
                        buffer.writeu8(Buffer_Memory, 2, 1)

                        South_Bronx:AddData(true, nil, Buffer_Memory)

                        task.wait(.4)
                    end

                    return Farming_Functions.Purchase_Chip_Ingredients()
                end
            end,

            Claim_Task_For_Chips = function()
                local Labaratory = Workspace:FindFirstChild("Map").Locations:FindFirstChild("The Laboratory")
                local Clipboard = Labaratory:FindFirstChild("Prompts").Clipboard
                local Clipboard_Prompt = Clipboard:FindFirstChild("ProximityPrompt")

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Clipboard.Position)

                    task.wait(.25)

                    fireproximityprompt(Clipboard_Prompt)

                    task.wait(.25)
                until (TaskUpdate().Text:match("Task"))
            end,

            Cut_Potato = function()
                local Labaratory = Workspace:FindFirstChild("Map").Locations:FindFirstChild("The Laboratory")
                local Potato_Cutter = Labaratory:FindFirstChild("Cutting Boards"):FindFirstChild("Potato Cutter")
                local Potato_Cutter_Prompt = Potato_Cutter:FindFirstChild("Model").Union.Attachment.ProximityPrompt

                if not (Character():FindFirstChild("Potato")) then
                    Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("Potato"))
                    task.wait(.25)
                end

                local Latest, Timeout = tick(), 4

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Potato_Cutter.WorldPivot.Position + Vector3.new(0, 2, 0))

                    task.wait(.25)

                    fireproximityprompt(Potato_Cutter_Prompt)

                    task.wait(.25)
                until CurrentCamera.CameraType == Enum.CameraType.Scriptable or TaskUpdate().Text:match("Grab a plastic") or (not Character():FindFirstChild("Potato") and not Backpack():FindFirstChild("Potato")) -- or (Latest - tick()) > Timeout

                repeat task.wait() until CurrentCamera.CameraType ~= Enum.CameraType.Scriptable
            end,

            Bag_Cut_Potato = function()
                local Labaratory = Workspace:FindFirstChild("Map").Locations:FindFirstChild("The Laboratory")
                local Plastic_Bag = Labaratory:FindFirstChild("Prompts"):FindFirstChild("Plastic Bag")
                local Plastic_Bag_Prompt = Plastic_Bag:FindFirstChild("Attachment").ProximityPrompt

                local Latest, Timeout = tick(), 4

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Plastic_Bag.Position + Vector3.new(0, 2, 0))

                    task.wait(.25)

                    fireproximityprompt(Plastic_Bag_Prompt)

                    task.wait(.25)
                until CurrentCamera.CameraType == Enum.CameraType.Scriptable or TaskUpdate().Text:match("Head to the") -- or (Latest - tick()) > Timeout

                repeat task.wait() until CurrentCamera.CameraType ~= Enum.CameraType.Scriptable
            end,

            Mix_Flour_And_Potato = function()
                local Labaratory = Workspace:FindFirstChild("Map").Locations:FindFirstChild("The Laboratory")
                local Bowl = Labaratory:FindFirstChild("Bowls"):FindFirstChildOfClass("UnionOperation")
                local Bowl_Prompt = Bowl:FindFirstChild("ProximityPrompt")

                if not (Character():FindFirstChild("Flour")) then
                    Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("Flour"))
                    task.wait(.25)
                end

                local Latest, Timeout = tick(), 4

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Bowl.Position + Vector3.new(0, 3, 0))

                    task.wait(.25)

                    fireproximityprompt(Bowl_Prompt)

                    task.wait(.25)
                until CurrentCamera.CameraType == Enum.CameraType.Scriptable or TaskUpdate().Text:match("Pour the") or (not Character():FindFirstChild("Flour") and not Backpack():FindFirstChild("Flour"))  -- or (Latest - tick()) > Timeout

                repeat task.wait() until CurrentCamera.CameraType ~= Enum.CameraType.Scriptable
            end,

            Pour_Potato_Chips_Into_Pot = function()
                local Labaratory = Workspace:FindFirstChild("Map").Locations:FindFirstChild("The Laboratory")
                local Pots = Labaratory:FindFirstChild("Pots"):GetChildren()

                for Index = 1, #Pots do
                    local Pot = Pots[math.random(1, #Pots)]

                    repeat
                        if South_Bronx.Healing then
                            repeat task.wait() until not South_Bronx.Healing
                        end

                        Teleport_Handler(Pot.Position + Vector3.new(0, 2, 0))

                        task.wait(.25)

                        fireproximityprompt(Pot:FindFirstChild("ProximityPrompt"))

                        task.wait(.5)
                    until (ClassicNotification().Text == "This pot is in use."
                    or ClassicNotification().Text == "You have 120 seconds to retrieve your product out of the pot when its done."
                    or ClassicNotification().Text == "Your product is not ready.")
                    and ClassicNotification().TextTransparency == 0

                    if (ClassicNotification().Text == "This pot is in use.") then
                        task.wait(.25)
                        table.remove(Pots, table.find(Pots, Pot))
                        repeat task.wait() until (ClassicNotification().TextTransparency == 1)
                    else
                        Farming_Data.Chips_Pot = Pot
                        Farming_Data.Chips_Pot_Timer = Pot:FindFirstChild("Timer").TextLabel
                        break
                    end
                end
            end,

            Grab_And_Sell_Chips = function()
                local Pot = Farming_Data.Chips_Pot
                local Pot_Prompt = Pot:FindFirstChild("ProximityPrompt")
                local Pot_Timer = Farming_Data.Chips_Pot_Timer

                local Old_Count = Fetch_Item("Potato Chips")
                local New_Count = Fetch_Item("Potato Chips")

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Pot.Position + Vector3.new(0, 2, 0))

                    task.wait(.25)

                    fireproximityprompt(Pot_Prompt)

                    task.wait(.25)

                    New_Count = Fetch_Item("Potato Chips")

                    task.wait(.1)
                until (#New_Count - #Old_Count >= 1)

                local Poor_Guy = workspace:FindFirstChild("Folders").NPCs:FindFirstChild("Poor Guy")
                local Poor_Guy_Prompt = Poor_Guy:FindFirstChild("UpperTorso").ProximityPrompt

                Old_Count = Fetch_Item("Hot Chips")
                New_Count = Fetch_Item("Hot Chips")

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Vector3.new(-41, 3, -25))

                    task.wait(.25)

                    fireproximityprompt(Poor_Guy_Prompt)

                    task.wait(.25)

                    New_Count = Fetch_Item("Hot Chips")

                    task.wait(.1)
                until (#New_Count - #Old_Count >= 1)

                task.wait(.5)

                while (Character():FindFirstChild("Hot Chips") or Backpack():FindFirstChild("Hot Chips")) do
                    local Available_Homeless_Person = Fetch_Homeless_Person()

                    if (Available_Homeless_Person) then
                        local Available_Homeless_Person_Prompt = Available_Homeless_Person:FindFirstChild("UpperTorso").ProximityPrompt

                        if South_Bronx.Healing then
                            repeat task.wait() until not South_Bronx.Healing
                        end

                        Teleport_Handler(Available_Homeless_Person:FindFirstChild("Head").Position)

                        task.wait(.25)

                        local Counter = 0

                        repeat
                            if not (Character():FindFirstChild("Hot Chips")) then
                                Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("Hot Chips"))
                                task.wait(.25)
                            end

                            if South_Bronx.Healing then
                                repeat task.wait() until not South_Bronx.Healing
                            end

                            Teleport_Handler(Available_Homeless_Person:FindFirstChild("Head").Position)

                            task.wait(.25)

                            fireproximityprompt(Available_Homeless_Person_Prompt)
                            Counter += 1

                            task.wait(.25)
                        until not (Character():FindFirstChild("Hot Chips")) or Counter >= 2

                        if not (Character():FindFirstChild("Hot Chips")) then
                            Config.Statistics["Chips Fed"] += 1
                        end

                        Counter = 0

                        repeat task.wait(); Counter += 1 until (math.floor(Available_Homeless_Person:FindFirstChild("RightLowerLeg").Rotation.X) ~= 90) or (Counter >= 120)
                    else
                        break
                    end
                end
            end,

            Rob_Casino = function()
                local Casino = Workspace:FindFirstChild("Map").Locations.Casino
                local Cash = Casino:FindFirstChild("Robbery").Cash
                local Lights = Casino:FindFirstChild("Robbery").Lights
                local Door = Casino:FindFirstChild("Robbery").Door
                local Door_Prompt = Door:FindFirstChild("Part").Attachment.ProximityPrompt

                if not Lights:FindFirstChildOfClass("MeshPart").SpotLight.Enabled or not Door_Prompt.Enabled then
                    Farming_Data.Casino_Debounce = false
                    return
                end

                if (os.time() - LocalPlayer:GetAttribute("JoinTime") < 600) then
                    return
                end

                if (Farming_Data.Casino_Debounce) then
                    return
                end

                local PromptPurchases = Workspace:FindFirstChild("Folders").PromptPurchases

                if not (Character():FindFirstChild("Lockpick")) and not (Backpack():FindFirstChild("Lockpick"))
                and (math.floor(Door:FindFirstChild("Part").Rotation.Y) == 0) then
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Vector3.new(1004, 6, -324))

                    task.wait(.25)

                    repeat task.wait() until (PromptPurchases:FindFirstChild("Lockpick"))

                    local Lockpick = PromptPurchases:FindFirstChild("Lockpick")
                    local Lockpick_Prompt = Lockpick:FindFirstChild("proxprompt").ProximityPrompt

                    for Index, Object in pairs(PromptPurchases:GetChildren()) do
                        if Object.Name == "Lockpick" then
                            continue
                        end
                        
                        Object:FindFirstChild("proxprompt"):FindFirstChildOfClass("ProximityPrompt").Enabled = false
                    end; task.wait(.05)

                    fireproximityprompt(Lockpick_Prompt)

                    task.wait(1)

                    for Index, Object in pairs(PromptPurchases:GetChildren()) do
                        if Object.Name == "Lockpick" then
                            continue
                        end
                        
                        Object:FindFirstChild("proxprompt"):FindFirstChildOfClass("ProximityPrompt").Enabled = true
                    end

                    return Farming_Functions.Rob_Casino()
                end

                if not (Character():FindFirstChild("Duffel Bag")) then
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Vector3.new(1004, 6, -324))
                    
                    task.wait(.25)

                    repeat task.wait() until (PromptPurchases:FindFirstChild("Duffel Bag"))

                    local Duffel_Bag = PromptPurchases:FindFirstChild("Duffel Bag")
                    local Duffel_Bag_Prompt = Duffel_Bag:FindFirstChild("proxprompt").ProximityPrompt
                    
                    for Index, Object in pairs(PromptPurchases:GetChildren()) do
                        if Object.Name == "Duffel Bag" then
                            continue
                        end
                        
                        Object:FindFirstChild("proxprompt"):FindFirstChildOfClass("ProximityPrompt").Enabled = false
                    end; task.wait(.05)

                    fireproximityprompt(Duffel_Bag_Prompt)

                    task.wait(.5)

                    for Index, Object in pairs(PromptPurchases:GetChildren()) do
                        if Object.Name == "Duffel Bag" then
                            continue
                        end
                        
                        Object:FindFirstChild("proxprompt"):FindFirstChildOfClass("ProximityPrompt").Enabled = false
                    end

                    if ClassicNotification().Text:find("Please") and ClassicNotification().TextTransparency == 0 then
                        local RobberyManager = Workspace:FindFirstChild("Folders").NPCs:WaitForChild("RobberyManager")
                        local RobberyManager_Prompt = RobberyManager:FindFirstChild("UpperTorso").ProximityPrompt

                        local Latest, Timeout, OG_Cash = tick(), 3, Config.Statistics["Cash Made"]

                        repeat
                            if South_Bronx.Healing then
                                repeat task.wait() until not South_Bronx.Healing
                            end

                            Teleport_Handler(Vector3.new(1014, 5, -349))

                            task.wait(.25)

                            fireproximityprompt(RobberyManager_Prompt)

                            task.wait(.5)
                        until math.abs(OG_Cash - Config.Statistics["Cash Made"]) >= 250 or (tick() - Latest) > Timeout
                    end

                    return Farming_Functions.Rob_Casino()
                end

                task.wait(.25)

                if ((math.floor(Door:FindFirstChild("Part").Rotation.Y) == 0)) then
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Vector3.new(1151, 20, -25))

                    task.wait(.25)

                    if not (Character():FindFirstChild("Lockpick")) then
                        Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("Lockpick"))
                        task.wait(.25)
                    end

                    fireproximityprompt(Door_Prompt)

                    task.wait(3)

                    local Buffer_Memory = buffer.create(2)

                    buffer.writeu8(Buffer_Memory, 0, 20)
                    buffer.writeu8(Buffer_Memory, 1, 1)

                    South_Bronx:AddData(true, nil, Buffer_Memory)

                    repeat task.wait() until ((math.floor(Door:FindFirstChild("Part").Rotation.Y) ~= 0))

                    task.wait(1)
                end

                Farming_Data.Casino_Debounce = true

                for Index, Money in pairs(Cash:GetChildren()) do
                    if (Money:FindFirstChild("ProximityPrompt").Enabled and Money.Transparency == 0) then
                        if South_Bronx.Healing then
                            repeat task.wait() until not South_Bronx.Healing
                        end

                        Teleport_Handler(Money.Position)

                        task.wait(.25)

                        fireproximityprompt(Money:FindFirstChildOfClass("ProximityPrompt"))

                        task.wait(.25)

                        if PlayerGui():FindFirstChild("DuffelBag") then
                            local DuffelBag = PlayerGui():FindFirstChild("DuffelBag")
                            local Bar_Text = DuffelBag:FindFirstChild("Bar").TextLabel.Text; Bar_Text = Bar_Text:gsub("BAG: ", "")
                            local Minimum, Maximum = Bar_Text:sub(1, 1), Bar_Text:sub(5, 5)

                            if tonumber(Minimum) == tonumber(Maximum) then
                                break
                            end
                        end
                    end
                end

                task.wait(1)

                local RobberyManager = Workspace:FindFirstChild("Folders").NPCs:WaitForChild("RobberyManager")
                local RobberyManager_Prompt = RobberyManager:FindFirstChild("UpperTorso").ProximityPrompt

                local Latest, Timeout = tick(), 3

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Vector3.new(1014, 5, -349))

                    task.wait(.25)

                    fireproximityprompt(RobberyManager_Prompt)

                    task.wait(.5)
                until not (Character():FindFirstChild("Duffel Bag")) or (tick() - Latest) > Timeout

                Config.Statistics["Casinos Robbed"] += 1
            end,

            Rob_Car_0 = function()
                local Cash = 0

                pcall(function()
                    local PlayerUI = PlayerGui():WaitForChild("PlayerUI")
                    local Amount = PlayerUI and PlayerUI:FindFirstChild("Money").Amount.Text:match("%$([%d,]+)") or "0"
                    Amount = Amount:gsub(",", "")
                    Cash = tonumber(Amount)
                end)

                if Cash < 2000 then
                    return
                end

                Init_Functions.Backpack()
                Init_Functions.Crowbar()

                local RobbableCar = Fetch_Available_Car()

                if (RobbableCar) then
                    local WindowBreak = RobbableCar:FindFirstChild("WindowBreak")
                    local WindowBreak_Prompt = WindowBreak:FindFirstChild("Attachment").ProximityPrompt

                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    task.wait(.25)

                    if not (Character():FindFirstChild("Crowbar")) then
                        Character():FindFirstChild("Humanoid"):EquipTool(Backpack():FindFirstChild("Crowbar"))
                        task.wait(.25)
                    end
                    
                    South_Bronx:Play_Invisible_Track()

                    Teleport_Handler(Vector3.new(WindowBreak.Position.X, 0, WindowBreak.Position.Z))

                    local Safety_Counter = 0

                    repeat
                        fireproximityprompt(WindowBreak_Prompt)
                        
                        Teleport_Handler(Vector3.new(WindowBreak.Position.X, 0, WindowBreak.Position.Z))

                        Safety_Counter += 1

                        task.wait(.75)
                    until (WindowBreak.Transparency > .75) or (Safety_Counter >= 20) or (ClassicNotification().Text:find("Your backpack is full") and ClassicNotification().TextTransparency == 0)

                    if (Safety_Counter >= 20 and WindowBreak.Transparency <= .75) then
                        South_Bronx:Play_Invisible_Track(true)
                        Character():FindFirstChild("Humanoid"):UnequipTools()
                        return
                    end

                    if (ClassicNotification().Text == "Your backpack is full! Return to the robbery manager to claim your money.") then
                        local RobberyManager = Workspace:FindFirstChild("Folders").NPCs:WaitForChild("RobberyManager")
                        local RobberyManager_Prompt = RobberyManager:FindFirstChild("UpperTorso").ProximityPrompt

                        task.wait(1)

                        South_Bronx:Play_Invisible_Track(true)

                        local OG_Cash = Config.Statistics["Cash Made"]
                        local Latest, Timeout = tick(), 3

                        repeat
                            if South_Bronx.Healing then
                                repeat task.wait() until not South_Bronx.Healing
                            end

                            Teleport_Handler(Vector3.new(1014, 5, -349))

                            task.wait(.25)

                            fireproximityprompt(RobberyManager_Prompt)

                            task.wait(.5)
                        until math.abs(OG_Cash - Config.Statistics["Cash Made"]) > 250 or (tick() - Latest) > Timeout

                        return South_Bronx:Play_Invisible_Track(true)
                    end
                end

                return tick()
            end,

            Rob_Car_1 = function(Rob_Tick)
                repeat task.wait() until ClassicNotification().TextTransparency == 0 or (tick() - Rob_Tick) >= 25

                if ClassicNotification().TextTransparency == 1 and (tick() - Rob_Tick) >= 30 then
                    return
                end

                Config.Statistics["Cars Robbed"] += 1

                task.wait(1)

                local RobberyManager = Workspace:FindFirstChild("Folders").NPCs:WaitForChild("RobberyManager")
                local RobberyManager_Prompt = RobberyManager:FindFirstChild("UpperTorso").ProximityPrompt

                task.wait(1)

                South_Bronx:Play_Invisible_Track(true)

                local OG_Cash = Config.Statistics["Cash Made"]
                local Latest, Timeout = tick(), 3

                repeat
                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Vector3.new(1014, 5, -349))

                    task.wait(.25)

                    fireproximityprompt(RobberyManager_Prompt)

                    task.wait(.5)
                until math.abs(OG_Cash - Config.Statistics["Cash Made"]) > 250 or (tick() - Latest) > Timeout

                South_Bronx:Play_Invisible_Track(true)
            end,

            Rob_Store_0 = function()
                if Money() < 850 then
                    return false
                end

                Init_Functions.Gun()

                for Index = 1, 2 do
                    repeat task.wait() until ClassicNotification().TextTransparency == 1
                    
                    local Target_NPC, NPC_Table = (function()
                        for NPC, Table in next, Farming_Data.Robbable_Stores do
                            if not Table.Robbable then
                                continue
                            end

                            return NPC, Table
                        end
                    end)()

                    if not Target_NPC or not NPC_Table then
                        return false
                    end

                    if South_Bronx.Healing then
                        repeat task.wait() until not South_Bronx.Healing
                    end

                    Teleport_Handler(Target_NPC:FindFirstChild("Head").Position + (Target_NPC:FindFirstChild("Head").CFrame.LookVector * 4))

                    task.wait(.25)

                    if not Character():FindFirstChild("Ammo", true) then
                        Character():FindFirstChildOfClass("Humanoid"):EquipTool(Backpack():FindFirstChild("Ammo", true).Parent)
                    end

                    local Latest, Timeout = tick(), 2

                    task.spawn(function()
                        for Index = 1, 2 do
                            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.W, false, nil)
                            task.wait(.1)
                            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.W, false, nil)
                        end
                        for Index = 1, 2 do
                            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.S, false, nil)
                            task.wait(.1)
                            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.S, false, nil)
                        end
                    end)

                    repeat task.wait() until Target_NPC:GetAttribute("AnimationState") == "Robbery" or (ClassicNotification().TextTransparency ~= 1 and ClassicNotification().Text:find("This store is")) or (tick() - Latest) > Timeout
                
                    if (tick() - Latest) > Timeout and Target_NPC:GetAttribute("AnimationState") ~= "Robbing" then
                        Farming_Data.Robbable_Stores[Target_NPC].Last_Robbed = tick()

                        task.wait(.15)
                        
                        continue
                    end

                    if (ClassicNotification().TextTransparency ~= 1 and ClassicNotification().Text:find("This store is")) then
                        local String = ClassicNotification().Text

                        String = String:gsub("This store is on cooldown for ", "")
                        String = String:gsub(" seconds.", "")

                        Farming_Data.Robbable_Stores[Target_NPC].Last_Robbed = tick() - (600 - tonumber(String))

                        Character():FindFirstChild("Humanoid"):UnequipTools()

                        task.wait(.25)

                        Teleport_Handler(Vector3.new(-788, 23, 595))

                        continue
                    end

                    Character():FindFirstChild("Humanoid"):UnequipTools()

                    return NPC_Table, tick()
                end

                Character():FindFirstChild("Humanoid"):UnequipTools()
            end,

            Rob_Store_1 = function(NPC_Table)
                local BrownBag = NPC_Table.BrownBag
                local BrownBag_Prompt = BrownBag:FindFirstChildOfClass("ProximityPrompt")

                if BrownBag.Transparency == 1 then
                    return
                end

                if South_Bronx.Healing then
                    repeat task.wait() until not South_Bronx.Healing
                end

                South_Bronx:Play_Invisible_Track()

                Teleport_Handler(BrownBag.Position + Vector3.new(0, 1, 0))

                task.wait(.5)

                Character().HumanoidRootPart.Anchored = true

                fireproximityprompt(BrownBag_Prompt)

                Character().HumanoidRootPart.Anchored = false
                
                South_Bronx:Play_Invisible_Track(true)

                Config.Statistics["Stores Robbed"] += 1
            end,
        }

        local Cycle = 0

        South_Bronx.Init_Main = function()
            if not Config["Main Settings"].Autofarming then
                return
            end

            if Config.Statistics["Cash Made"] - Config.Statistics["Cash Made Offset"] >= 300000 then
                Config.Statistics["Break Needed"] = true; Config.Statistics["Cash Made Offset"] += 300000
            end

            if Config.Statistics["Break Needed"] then
                if Config["Main Settings"]["Money Break Method"] == "Rejoin" then
                    Config.Statistics["Break Needed"] = false
                    pcall(South_Bronx.Send_Alert_Webhook, "Rejoining", "Money Break Method is set to rejoin.")
                    South_Bronx:Rejoin()
                else
                    local Hourly_Rate = (Config.Statistics["Cash Made"] / (Config.Statistics.Runtime / 3600))

                    if Hourly_Rate > 150000 then
                        if South_Bronx.Healing then
                            repeat task.wait() until not South_Bronx.Healing
                        end

                        Teleport_Handler(Vector3.new(-788, 23, 595))

                        pcall(South_Bronx.Send_Alert_Webhook, "Yielding", "Money Break Method is set to waiting a long time.")

                        repeat
                            Hourly_Rate = (Config.Statistics["Cash Made"] / (Config.Statistics["Runtime"] / 3600))
                            task.wait()
                        until Hourly_Rate <= 150000

                        pcall(South_Bronx.Send_Alert_Webhook, "Resuming", "Money Break Method is set to waiting a long time.")
                    end

                    Config.Statistics["Break Needed"] = false
                end
            end

            local Card_Amount = 0

            if Config.Statistics["Current Cash"] < 1500 then
                if Config.Statistics["Current Cash"] < 153 then
                    Init_Functions.Box_Farm(3)
                    task.wait(.25)
                end

                Farming_Functions.Purchase_Chip_Ingredients()
                Farming_Functions.Claim_Task_For_Chips()
                Farming_Functions.Cut_Potato()
                Farming_Functions.Bag_Cut_Potato()
                Farming_Functions.Mix_Flour_And_Potato()
                Farming_Functions.Pour_Potato_Chips_Into_Pot()
                repeat task.wait() until Farming_Data.Chips_Pot_Timer.Text == "0" or tonumber(Farming_Data.Chips_Pot_Timer.Text) and tonumber(Farming_Data.Chips_Pot_Timer.Text) <= 0
                Farming_Functions.Grab_And_Sell_Chips()
                return South_Bronx.Init_Main()
            end

            do
                --[[if (game.PlaceId == 15124180230) then
                    local Animation = Instance.new('Animation')
                    Animation.AnimationId = "rbxassetid://126995783634131"
                    local Track = game.Players.LocalPlayer.Character:FindFirstChild('Humanoid'):FindFirstChild('Animator'):LoadAnimation(Animation)
                    Track.Priority = Enum.AnimationPriority.Action4
                    Track:Play()
                end]]

                Init_Functions.Mask()

                if Cycle == 0 then task.wait(.25) end

                Init_Functions.Apartment()

                if Cycle == 0 then task.wait(.25) end

                if Cycle == 0 then
                    --Teleport_Handler(Vector3.new(-788, 23, 595))
                    --task.wait(2)
                end
            end
            
            Cycle += 1

            local Card_Tick = nil

            Farming_Functions.Purchase_Marshmallow_Ingredients()
            Farming_Functions.Pour_Water()
            Farming_Functions.Purchase_Chip_Ingredients()
            Farming_Functions.Claim_Task_For_Chips()
            Farming_Functions.Cut_Potato()
            Farming_Functions.Bag_Cut_Potato()
            Farming_Functions.Mix_Flour_And_Potato()
            Farming_Functions.Pour_Potato_Chips_Into_Pot()
            Farming_Functions.Purchase_Fake_ID()
            Farming_Functions.Apply_For_Card()
            Farming_Functions.Add_Gelatin_And_Sugar_Block_Bag()

            local function Wait()
                Teleport_Handler(Vector3.new(-788, 23, 595))
                repeat task.wait() until (ClassicNotification().Text == "Your application was successful. Please allow 30 seconds for the bank to prepare your card."
                or ClassicNotification().Text == "Your application was unsuccessful.")
                and ClassicNotification().TextTransparency == 0

                if (ClassicNotification().Text == "Your application was unsuccessful.") then
                    Card_Amount += 1
                    Farming_Functions.Purchase_Fake_ID()
                    task.wait(.75)
                    Farming_Functions.Apply_For_Card()
                    Wait()
                end
                Card_Tick = tick()
            end

            Wait()

            if (Card_Amount >= 1) then
                Teleport_Handler(Vector3.new(-788, 23, 595))
                repeat task.wait() until Farming_Data.Apartment_Pot_Timer.Text == "0" or TaskUpdate().Text:match("Bag")
                Farming_Functions.Bag_Marshmallow_And_Sell()
                Teleport_Handler(Vector3.new(-788, 23, 595))
                repeat task.wait() until Farming_Data.Chips_Pot_Timer.Text == "0" or tonumber(Farming_Data.Chips_Pot_Timer.Text) and tonumber(Farming_Data.Chips_Pot_Timer.Text) <= 0
                Farming_Functions.Grab_And_Sell_Chips()
                Teleport_Handler(Vector3.new(-788, 23, 595))
                repeat task.wait() until (tick() - Card_Tick) >= 30.5
                Farming_Functions.Pickup_Card_And_Swipe_Card()
            else
                local Rob_Tick, NPC_Table, Store_Tick = nil, nil, nil
                
                if Config["Main Settings"]["Auto Rob Stores"] then
                    NPC_Table, Store_Tick = Farming_Functions.Rob_Store_0()
                end
                if Config["Main Settings"]["Auto Rob Cars"] then
                    Rob_Tick = Farming_Functions.Rob_Car_0()
                end
                Teleport_Handler(Vector3.new(-788, 23, 595))
                if NPC_Table then
                    repeat task.wait() until (tick() - Store_Tick) >= 10
                    Farming_Functions.Rob_Store_1(NPC_Table)
                    Teleport_Handler(Vector3.new(-788, 23, 595))
                end
                if Rob_Tick then
                    Farming_Functions.Rob_Car_1(Rob_Tick)
                    Teleport_Handler(Vector3.new(-788, 23, 595))
                end
                repeat task.wait() until (tick() - Card_Tick) >= 30.5
                Farming_Functions.Pickup_Card_And_Swipe_Card()
                Teleport_Handler(Vector3.new(-788, 23, 595))
                repeat task.wait() until Farming_Data.Apartment_Pot_Timer.Text == "0" or TaskUpdate().Text:match("Bag")
                Farming_Functions.Bag_Marshmallow_And_Sell()
                Teleport_Handler(Vector3.new(-788, 23, 595))
                repeat task.wait() until Farming_Data.Chips_Pot_Timer.Text == "0" or tonumber(Farming_Data.Chips_Pot_Timer.Text) and tonumber(Farming_Data.Chips_Pot_Timer.Text) <= 0
                Farming_Functions.Grab_And_Sell_Chips()
            end

            if Config["Main Settings"]["Auto Rob Casino"] then
                Farming_Functions.Rob_Casino()
            end

            task.wait(.25)

            return South_Bronx.Init_Main()
        end
    end
end

do -- Anti Tamper
    local Send_Tamper_Hook = function(Identity, Reason)
        pcall(function()
            local Webhook_Data = {
                ["username"] = "Sable | Anti Tamper",
                ["content"] = "<@1540803408976675016>",
                ["embeds"] = {{
                    ["title"] = "Script Anti Tamper",
                    ["color"] = 16711680,
                    ["fields"] = {
                        {
                            ["name"] = "Discord",
                            ["value"] = string.format("<@%s>", LRM_LinkedDiscordID),
                            ["inline"] = true
                        },
                        {
                            ["name"] = "Key",
                            ["value"] = isfile("Sable South Bronx Multi Farm Key.txt") and readfile("Sable South Bronx Multi Farm Key.txt") or "Not Found",
                            ["inline"] = true
                        },
                        {
                            ["name"] = "Type",
                            ["value"] = Identity,
                            ["inline"] = true
                        },
                        {
                            ["name"] = "Reason",
                            ["value"] = Reason,
                            ["inline"] = true
                        },
                        {
                            ["name"] = "Roblox Username",
                            ["value"] = LocalPlayer.Name,
                            ["inline"] = true
                        },
                        {
                            ["name"] = "Executor",
                            ["value"] = identifyexecutor(),
                            ["inline"] = true
                        },
                        {
                            ["name"] = "Game",
                            ["value"] = "South Bronx : The Trenches",
                            ["inline"] = true
                        },
                        {
                            ["name"] = "Script Name",
                            ["value"] = LRM_ScriptName,
                            ["inline"] = true
                        },
                    },
                }},
            }

            local Response = request({
                Url = "https://discord.com/api/webhooks/1558909768482029678/bVPUiBGNua-2neg3eP8zK8hksd1i4-0CZ8g-5xgcfntz63gancU6e7nbD9dYG-AzJ7wh",
                Method = "POST", 
                Headers = {
                    ["Content-Type"] = "application/json",
                },
                Body = HttpService:JSONEncode(Webhook_Data)
            })
        end)
    end

    task.spawn(function()
        if getfenv().script_key == "logan" then
            return
        end
        
        local Ready, Latest = false, os.time()

        task.spawn(function()
            repeat task.wait() until Script_Loaded
            Ready = true
        end)

        repeat task.wait() until Ready or (os.time() - Latest) > 17.5

        local function Crash(Delay)
            task.wait(Delay)

            local Table = {}

            while true do
                table.insert(Table, {{{{{{{{{{"Tamper"}}}}}}}}}})
            end
        end

        do -- Startup Checks
            local Result, Reason = xpcall(function() return false end, function() end)

            if not Result or Reason ~= false then
                LocalPlayer:Kick("Integrity Violated : STARTUP0")
                return task.wait(9e9)
            end

            local Thread = task.spawn(function() end)

            if typeof(Thread) ~= "thread" then
                LocalPlayer:Kick("Integrity Violated : STARTUP1")
                return task.wait(9e9)
            end

            local Upvalue = false

            xpcall(function()
                local Cyclic = (function(Table)
                    Table[1] = Table
                    Table[2] = "Sable"
                    Table[3] = (function(Table)
                        Table[1] = Table
                        Table[2] = (function()
                            local Buffer_Memory = buffer.create(1)

                            buffer.writeu8(Buffer_Memory, 0, 255)

                            return Buffer_Memory
                        end)()
                    end)({})
                    return Table
                end)({})

                setmetatable(Cyclic, {
                    __metatable = "This metatable is locked.",
                    __tostring = function()
                        task.spawn(function()
                            LocalPlayer:Kick("...")
                        end)
                        Crash(10)
                    end,
                    __len = function()
                        task.spawn(function()
                            LocalPlayer:Kick("...")
                        end)
                        Crash(10)
                    end,
                    __eq = function()
                        task.spawn(function()
                            LocalPlayer:Kick("...")
                        end)
                        Crash(10)
                    end,
                    __iter = function()
                        task.spawn(function()
                            LocalPlayer:Kick("...")
                        end)
                        Crash(10)
                    end,
                    __index = function()
                        task.spawn(function()
                            LocalPlayer:Kick("...")
                        end)
                        Crash(10)
                    end,
                    __newindex = function()
                        task.spawn(function()
                            LocalPlayer:Kick("...")
                        end)
                        Crash(10)
                    end,
                    __call = function(Self)
                        return Self[2]
                    end,
                })

                local Success, Result = pcall(Cyclic)

                if not Success or Result ~= Cyclic[2] then
                    LocalPlayer:Kick("Sable | setmetatable failed!")
                    return
                end

                local Table = {}

                local rawequal_Test_Function = function()
                    return Table
                end

                if rawequal(rawequal_Test_Function(), Table) ~= true then
                    LocalPlayer:Kick("Sable | rawequal failed!")
                    return
                end

                local hookfunction_Test_Function = function()
                    return {
                        [0] = {}
                    }
                end

                hookfunction(hookfunction_Test_Function, function()
                    return {
                        [0] = {true}
                    }
                end)

                if #hookfunction_Test_Function()[0] ~= 1 then
                    LocalPlayer:Kick("Sable | hookfunction failed!")
                    return
                end

                if isfunctionhooked(hookfunction_Test_Function) ~= true then
                    LocalPlayer:Kick("Sable | isfunctionhooked failed!")
                    return
                end

                if isfunctionhooked(isfunctionhooked) then
                    LocalPlayer:Kick("Sable | isfunctionhooked hooked!")
                    return
                end

                if isfunctionhooked(task.wait) then
                    LocalPlayer:Kick("Sable | task(wait) hooked!")
                    return
                end

                if isfunctionhooked(task.spawn) then
                    LocalPlayer:Kick("Sable | task(spawn) hooked!")
                    return
                end

                if isfunctionhooked(tick) then
                    LocalPlayer:Kick("Sable | tick hooked!")
                    return
                end
                
                if isfunctionhooked(request) then
                    LocalPlayer:Kick("Sable | request hooked!")
                    return
                end

                if isfunctionhooked(checkcaller) then
                    LocalPlayer:Kick("Sable | checkcaller hooked!")
                    return
                end

                hookfunction(getgc, function(Tables)
                    if Tables then
                        return {
                            Cyclic,
                            (function()
                                task.spawn(function()
                                    LocalPlayer:Kick()
                                end)
                                Crash(10)
                            end),
                        }
                    end

                    return {
                        (function()
                            task.spawn(function()
                                LocalPlayer:Kick()
                            end)
                            Crash(10)
                        end),
                    }
                end)
                
                hookfunction(filtergc, function(Type, Params, First)
                    if Type == "function" then
                        if First then
                            return (function()
                                task.spawn(function()
                                    LocalPlayer:Kick()
                                end)
                                Crash(10)
                            end)
                        end
                    end

                    if Type == "table" then
                        if First then
                            return Cyclic
                        end
                    end
                end)

                hookfunction(hookmetamethod, function()
                    task.spawn(function()
                        LocalPlayer:Kick("Sable | hookmetamethod trap triggered.")
                    end)
                    Send_Tamper_Hook("Integrity Violation", "hookmetamethod trap triggered")
                    Crash(10)
                    return task.wait(9e9)
                end)

                hookfunction(restorefunction, function()
                    task.wait(2)
                    task.spawn(function()
                        LocalPlayer:Kick("Sable | restorefunction trap triggered.")
                    end)
                    Send_Tamper_Hook("Integrity Violation", "restorefunction trap triggered")
                    Crash(10)
                    return task.wait(9e9)
                end)

                hookfunction(isfunctionhooked, function()
                    task.spawn(function()
                        LocalPlayer:Kick("Sable | isfunctionhooked trap triggered.")
                    end)
                    Send_Tamper_Hook("Integrity Violation", "isfunctionhooked trap triggered")
                    Crash(10)
                    return task.wait(9e9)
                end)

                --[[ local loadstring_Counter, loadstring_Offset = 0, identifyexecutor():lower():find("delta") and 3 or 0

                local Old_loadstring; Old_loadstring = hookfunction(loadstring, function(...)
                    loadstring_Counter += 1

                    task.spawn(function()
                        SableLibrary:Notify({
                            Title = "Sable | Anti Tamper",
                            Description = "Do not execute any loadstrings!",
                            Duration = 10
                        })
                    end)

                    if loadstring_Counter == (3 + loadstring_Offset or 0) then
                        task.spawn(function()
                            LocalPlayer:Kick("Sable | 3 / 3 : loadstring trap triggered.")
                        end)
                        Send_Tamper_Hook("Integrity Violation", "loadstring trap triggered")
                        Crash(10)
                    end

                    if loadstring_Counter == 3 then
                        task.spawn(function()
                            LocalPlayer:Kick("Sable | 3 / 3 : loadstring trap triggered.")
                        end)
                        Send_Tamper_Hook("Integrity Violation", "loadstring trap triggered")
                        Crash(10)
                    end

                    if loadstring_Counter >= 3 then
                        return task.wait(9e9)
                    end

                    return Old_loadstring(...)
                end) ]]

                if oth and oth.hook then
                    hookfunction(oth.hook, function()
                        task.spawn(function()
                            LocalPlayer:Kick("Sable | oth(hook) trap triggered.")
                        end)
                        Send_Tamper_Hook("Integrity Violation", "oth(hook) trap triggered")
                        Crash(10)
                        return task.wait(9e9)
                    end)
                end

                hookfunction(hookfunction, function()
                    task.spawn(function()
                        LocalPlayer:Kick("Sable | hookfunction trap triggered.")
                    end)
                    Send_Tamper_Hook("Integrity Violation", "hookfunction trap triggered")
                    Crash(10)
                    return task.wait(9e9)
                end)

                Upvalue = true
            end, function()
                task.spawn(function()
                    LocalPlayer:Kick("Integrity Violation : STARTUP2")
                end)
                Send_Tamper_Hook("Integrity Violation", "Failed to do startup checks (xpcall)")
                Crash(10)
                return task.wait(9e9)
            end)

            if Upvalue ~= true then
                task.spawn(function()
                    LocalPlayer:Kick("Integrity Violation : STARTUP3")
                end)
                Send_Tamper_Hook("Integrity Violation", "Failed to do startup checks")
                Crash(10)
                return task.wait(9e9)
            end
        end

        local Globals_Table = getgenv()
        local Modules = {
            ["Anti Remote Spy"] = {
                Initialized = false,
                Last_Check = tick(),
            },
            ["Anti Globals Swap"] = {
                Initialized = false,
                Last_Check = tick(),
            }
        }

        task.spawn(function()
            xpcall(function()
                task.spawn(function()
                    while task.wait(.25) do
                        Modules["Anti Remote Spy"].Last_Check = tick()

                        if Globals_Table.SimpleSpyExecuted or Globals_Table.CobaltInitialized then
                            task.spawn(function()
                                LocalPlayer:Kick("Sable | Remote Spy Detected : This has been logged.")
                            end)
                            Send_Tamper_Hook("Anti Remote Spy", "Remote Spy Detected : " .. (Globals_Table.SimpleSpyExecuted and "Simply Spy" or Globals_Table.CobaltInitialized and "Cobalt Spy"))
                            Crash(10)
                            return task.wait(9e9)
                        end
                    end
                end)
                
                Modules["Anti Remote Spy"].Initialized = true
            end, function()
                task.spawn(function()
                    LocalPlayer:Kick("Integrity Violated : 0")
                end)
                Send_Tamper_Hook("Integrity Violation", "Failed to setup anti remote spy")
                Crash(10)
                return task.wait(9e9)
            end)
        end)

        task.spawn(function()
            xpcall(function()
                task.spawn(function()
                    while task.wait(.25) do
                        Modules["Anti Globals Swap"].Last_Check = tick()

                        if rawequal(Globals_Table, getgenv()) ~= true then
                            task.spawn(function()
                                LocalPlayer:Kick("Sable | Globals Swapped : This has been logged.")
                            end)
                            Send_Tamper_Hook("Anti Globals Swap", "rawequal did not return true")
                            Crash(10)
                            return task.wait(9e9)
                        end
                    end
                end)

                Modules["Anti Globals Swap"].Initialized = true
            end, function()
                task.spawn(function()
                    LocalPlayer:Kick("Integrity Violated : 1")
                end)
                Send_Tamper_Hook("Integrity Violation", "Failed to setup anti globals swap")
                Crash(10)
                return task.wait(9e9)
            end)
        end)

        for Name, Table in next, Modules do
            if not Table.Initialized then
                task.spawn(function()
                    LocalPlayer:Kick("Integrity Violated : INIT0")
                end)
                Send_Tamper_Hook("Integrity Violation", string.format("%s : Failed to start module", Name))
                Crash(10)
                return task.wait(9e9)
            end

            task.spawn(function()
                while task.wait() do
                    if (tick() - Table.Last_Check) > 30 then
                        task.spawn(function()
                            LocalPlayer:Kick("Integrity Violated : INIT1")
                        end)
                        --Send_Tamper_Hook("Integrity Violation", string.format("%s : Module timed out", Name))
                        Crash(10)
                        return task.wait(9e9)
                    end
                end
            end)
        end
    end)
end

local Initiate_Library = LPH_NO_VIRTUALIZE(function()
    if getgenv().SableLibrary then
        getgenv().SableLibrary:Unload()
    end

    local UserType = "Other" -- "Multifarm", "South_Bronx", or "Other"
    local Sable_Users = {
        MultifarmUsers = {},
        SouthBronxUsers = {},
        OtherUsers = {},
    }
    getgenv().Sable_Users = Sable_Users

    local Library; do
        local ServiceCache = {};
        getgenv().Services = setmetatable({}, {
            __index = function(Self, Index)
                if not ServiceCache[Index] then
                    ServiceCache[Index] = cloneref(game:GetService(Index));
                end;

                return ServiceCache[Index];
            end
        });

        local Keys = {
            [Enum.KeyCode.LeftShift] = "Left Shift",
            [Enum.KeyCode.RightShift] = "Right Shift",
            [Enum.KeyCode.LeftControl] = "Left Ctrl",
            [Enum.KeyCode.RightControl] = "Right Ctrl",
            [Enum.KeyCode.Insert] = "Insert",
            [Enum.KeyCode.Backspace] = "Backspace",
            [Enum.KeyCode.Return] = "Return",
            [Enum.KeyCode.LeftAlt] = "Left Alt",
            [Enum.KeyCode.RightAlt] = "Right Alt",
            [Enum.KeyCode.CapsLock] = "Capslock",
            [Enum.KeyCode.One] = "1",
            [Enum.KeyCode.Two] = "2",
            [Enum.KeyCode.Three] = "3",
            [Enum.KeyCode.Four] = "4",
            [Enum.KeyCode.Five] = "5",
            [Enum.KeyCode.Six] = "6",
            [Enum.KeyCode.Seven] = "7",
            [Enum.KeyCode.Eight] = "8",
            [Enum.KeyCode.Nine] = "9",
            [Enum.KeyCode.Zero] = "0",
            [Enum.KeyCode.KeypadOne] = "Num1",
            [Enum.KeyCode.KeypadTwo] = "Num2",
            [Enum.KeyCode.KeypadThree] = "Num3",
            [Enum.KeyCode.KeypadFour] = "Num4",
            [Enum.KeyCode.KeypadFive] = "Num5",
            [Enum.KeyCode.KeypadSix] = "Num6",
            [Enum.KeyCode.KeypadSeven] = "Num7",
            [Enum.KeyCode.KeypadEight] = "Num8",
            [Enum.KeyCode.KeypadNine] = "Num9",
            [Enum.KeyCode.KeypadZero] = "Num0",
            [Enum.KeyCode.Minus] = "-",
            [Enum.KeyCode.Equals] = "=",
            [Enum.KeyCode.Tilde] = "~",
            [Enum.KeyCode.LeftBracket] = "[",
            [Enum.KeyCode.RightBracket] = "]",
            [Enum.KeyCode.RightParenthesis] = ")",
            [Enum.KeyCode.LeftParenthesis] = "(",
            [Enum.KeyCode.Semicolon] = ",",
            [Enum.KeyCode.Quote] = "'",
            [Enum.KeyCode.BackSlash] = "\\",
            [Enum.KeyCode.Comma] = ",",
            [Enum.KeyCode.Period] = ".",
            [Enum.KeyCode.Slash] = "/",
            [Enum.KeyCode.Asterisk] = "*",
            [Enum.KeyCode.Plus] = "+",
            [Enum.KeyCode.Period] = ".",
            [Enum.KeyCode.Backquote] = "`",
            [Enum.UserInputType.MouseButton1] = "MB1",
            [Enum.UserInputType.MouseButton2] = "MB2",
            [Enum.UserInputType.MouseButton3] = "MB3",
            [Enum.KeyCode.Escape] = "Escape",
            [Enum.KeyCode.Space] = "Space",
        }

        local Camera = Services.Workspace.CurrentCamera
        local LocalPlayer = Services.Players.LocalPlayer
        local GuiInset = Services.GuiService:GetGuiInset().Y
        local Mouse = LocalPlayer:GetMouse()

        local NumSeq = NumberSequence.new
        local ColorSeq = ColorSequence.new

        local NumKey = NumberSequenceKeypoint.new
        local ColorKey = ColorSequenceKeypoint.new

        local Pos = UDim2.new
        local Size = UDim2.new
        local Offset = UDim2.fromOffset
        local Vec = Vector2.new
        local Scale = UDim2.fromScale

        Library = {
            Directory = "Sable Operation One",
            Folders = {"/Configs", "/Themes", "/Fonts"},

            ConfigFlags = {},
            FlagCount = 0;
            Connections = {},
            Threads = {},

            Notifications = {},
            Keybinds = {},

            EasingDirection = Enum.EasingDirection.InOut,
            EasingStyle = Enum.EasingStyle.Exponential,
            TweeningSpeed = 0.4,
            Listeners = {},
            EasingStyleNames = {"Linear", "Cubic", "Quad", "Quart", "Quint", "Sine", "Exponential", "Back", "Bounce", "Elastic", "Circular"},

            Dragging = false;
            DragSnapThreshold = 10;
            DragSnapTargets = {};
            Bin = {};
            Configs = {},

            OpenKeypicker = nil,
            OpenColorpicker = nil,
            OpenNestedColorpicker = nil,
            ColorpickerPopup = nil,
            KeypickerPopup = nil,

            AnimatedColorpickers = {},
            ColorpickerAnimDelta = 0,
            ThemeRefreshHandlers = {},

            UserType = UserType,
            SableUsers = Sable_Users,
        };

        Library.AccentTextInstances = setmetatable({}, {__mode = "k"})
        Library.__index = Library;
    getgenv().SableLibrary = Library

        for _, Path in Library.Folders do
            makefolder(Library.Directory .. Path)
        end

        if writefile and not (isfile and isfile(Library.Directory .. "/Autoload.txt")) then
            writefile(Library.Directory .. "/Autoload.txt", "")
        end

        local FlagsCache = {}

        Flags = {}; do
            Flags = setmetatable({}, {
                __index = function(_,Key)
                    return {
                        Get = function()
                            return FlagsCache[Key]
                        end,

                        Set = function(_, Value)
                            local Old = FlagsCache[Key]

                            if Old ~= Value then
                                FlagsCache[Key] = Value

                                if Library.Listeners[Key] then
                                    for _,Function in Library.Listeners[Key] do
                                        Function(Value)
                                    end
                                end
                            end
                        end,

                        OnChanged = function(_,Function)
                            Library.Listeners[Key] = Library.Listeners[Key] or {}
                            table.insert(Library.Listeners[Key], Function)
                        end
                    }
                end,

                __newindex = function(self, Key, Value)
                    local Old = FlagsCache[Key]

                    if Old ~= Value then
                        FlagsCache[Key] = Value

                        if Library.Listeners[Key] then
                            for _,Function in Library.Listeners[Key] do
                                Function(Value)
                            end
                        end
                    end
                end
            })
        end

        local ConfigFlags = Library.ConfigFlags

        local Themes = {
            Preset = {
                ["Outline"] = Color3.fromRGB(4, 4, 4),
                ["SectionBackground"] = Color3.fromRGB(31, 27, 34),
                ["OtherBackgrounds"] = Color3.fromRGB(24, 21, 25),
                ["Inline"] = Color3.fromRGB(36, 31, 37),
                ["HighContrast"] = Color3.fromRGB(30, 26, 33),
                ["LowContrast"] = Color3.fromRGB(27, 23, 30),
                ["Unselected"] = Color3.fromRGB(140, 139, 142),
                ["Accent"] = Color3.fromRGB(147, 191, 243),
                ["TextColor"] = Color3.fromRGB(235, 235, 235),
            },
            Utility = {},
            GradientKeypoints = {},
        }

        local Preset = Themes.Preset
        Library.Themes = Themes
        Library.Preset = Preset

        local ThemeColorProperties = {
            BackgroundColor3 = true,
            TextColor3 = true,
            ImageColor3 = true,
            BorderColor3 = true,
            ScrollBarImageColor3 = true,
            Color = true,
            PlaceholderColor3 = true,
            GroupColor3 = true,
        }

        do
            for Theme in Preset do
                Themes.Utility[Theme] = {
                    BackgroundColor3 = {},
                    TextColor3 = {},
                    ImageColor3 = {},
                    BorderColor3 = {},
                    ScrollBarImageColor3 = {},
                    Color = {},
                    PlaceholderColor3 = {},
                    GroupColor3 = {},
                }
            end

            Library.ColorsEqual = function(self, A, B)
                if not A or not B then
                    return false
                end

                local Ar, Ag, Ab = self:Color3ToRGB(A)
                local Br, Bg, Bb = self:Color3ToRGB(B)

                return Ar == Br and Ag == Bg and Ab == Bb
            end

            Library.Themify = function(self, Theme, Property)
                if not (self.Instance and self.Instance.ClassName ~= "ScreenGui") then
                    return self
                end

                local Utility = Themes.Utility[Theme]
                local List = Utility and Utility[Property]

                if not List then
                    return self
                end

                if not table.find(List, self.Instance) then
                    table.insert(List, self.Instance)
                end

                return self
            end

            Library.ApplyPreset = function(self, Property, Theme)
                local Color = Preset[Theme]

                if not (self.Instance and Color and Property) then
                    return self
                end

                self.Instance[Property] = Color
                return self:Themify(Theme, Property)
            end

            Library.MatchPresetTheme = function(self, Color)
                if typeof(Color) ~= "Color3" then
                    return nil
                end

                for Theme, ThemeColor in Preset do
                    if self:ColorsEqual(Color, ThemeColor) then
                        return Theme
                    end
                end

                return nil
            end

            Library.RegisterThemeColors = function(self)
                if not self.Instance or self.Instance.ClassName == "ScreenGui" then
                    return self
                end

                local Instance = self.Instance

                if Instance:IsA("UIGradient") then
                    local Sequence = Instance.Color
                    local Map = Themes.GradientKeypoints[Instance] or {}
                    local Changed = false

                    for Index, Keypoint in Sequence.Keypoints do
                        local Theme = self:MatchPresetTheme(Keypoint.Value)

                        if Theme then
                            Map[Index] = Theme
                            Changed = true
                            self:Themify(Theme, "Color")
                        end
                    end

                    if Changed then
                        Themes.GradientKeypoints[Instance] = Map
                    end

                    return self
                end

                for Property in ThemeColorProperties do
                    local Ok, Value = pcall(function()
                        return Instance[Property]
                    end)

                    if Ok and typeof(Value) == "Color3" then
                        local Theme = self:MatchPresetTheme(Value)

                        if Theme then
                            self:Themify(Theme, Property)
                        end
                    end
                end

                return self
            end

            Library.ConstructGradient = function(self, Constructor)
                local Returner = {}

                for Index, Value in Constructor do
                    Returner[Index] = ColorSequenceKeypoint.new(Value.Time, Value.Value)
                end

                return ColorSequence.new(Returner)
            end

            Library.RegisterThemeRefresh = function(self, Handler)
                if type(Handler) == "function" then
                    table.insert(self.ThemeRefreshHandlers, Handler)
                end
            end

            Library.RefreshChangingTheme = function(self)
                if self.RefreshSelectedOptions then
                    self:RefreshSelectedOptions()
                end

                for _, Handler in self.ThemeRefreshHandlers do
                    pcall(Handler)
                end
            end
        end

        do
            do
                Library.Color3ToRGB = function(self, Color)
                    local r = math.round(Color.R * 255)
                    local g = math.round(Color.G * 255)
                    local b = math.round(Color.B * 255)
                    return r, g, b
                end

                Library.ConvertToHexAlpha = function(self, Color, Transparency)
                    local r = math.floor(Color.R * 255)
                    local g = math.floor(Color.G * 255)
                    local b = math.floor(Color.B * 255)
                    local AlphaByte = math.floor((1 - Transparency) * 255)

                    return string.format("#%02X%02X%02X%02X", r, g, b, AlphaByte)
                end

                Library.ConvertFromHexAlpha = function(self, Color)
                    Color = Color:gsub("#", ""):gsub("%s", "")

                    if #Color < 6 then
                        return
                    end

                    local r = tonumber(Color:sub(1, 2), 16) / 255
                    local g = tonumber(Color:sub(3, 4), 16) / 255
                    local b = tonumber(Color:sub(5, 6), 16) / 255
                    local Alpha

                    if #Color >= 8 then
                        Alpha = 1 - (tonumber(Color:sub(7, 8), 16) / 255)
                    end

                    return r, g, b, Alpha
                end

                Library.ValidateRgbString = function(self, String)
                    local Values = {}

                    for Value in string.gmatch(String, "[^,]+") do
                        local Number = tonumber((Value:gsub("%s", "")))

                        if not Number then
                            return false
                        end

                        table.insert(Values, Number)
                    end

                    if #Values ~= 3 and #Values ~= 4 then
                        return false
                    end

                    for Index = 1, 3 do
                        if Values[Index] < 0 or Values[Index] > 255 then
                            return false
                        end
                    end

                    if Values[4] ~= nil and (Values[4] < 0 or Values[4] > 1) then
                        return false
                    end

                    return true, Values[1], Values[2], Values[3], Values[4]
                end

                Library.ConvertEnum = function(self, enum)
                    if typeof(enum) == "EnumItem" then
                        return enum
                    end

                    local EnumParts = {}

                    for Part in string.gmatch(tostring(enum), "[%w_]+") do
                        table.insert(EnumParts, Part)
                    end

                    local Current = Enum

                    for i = (EnumParts[1] == "Enum" and 2 or 1), #EnumParts do
                        local Success, Next = pcall(function()
                            return Current[EnumParts[i]]
                        end)

                        if not Success or Next == nil then
                            return nil
                        end

                        Current = Next
                    end

                    return typeof(Current) == "EnumItem" and Current or nil
                end

                Library.Lerp = function(self, start, finish, t)
                    t = t or 1 / 8

                    return start * (1 - t) + finish * t
                end

                Library.Round = function(self, num, float)
                    local Multiplier = 1 / (float or 1)
                    return math.floor(num * Multiplier + 0.5) / Multiplier
                end
            end

            do
                Library.Create = function(self, Class, Options)
                    Options = Options or {}

                    local Info = {
                        Instance = Instance.new(Class),
                        Properties = Options,
                        Tweening = false,
                    }

                    local Instance = Info.Instance
                    local Mt = setmetatable(Info, Library)
                    local Parent = Options.Parent

                    local SkipProperties = {
                        Parent = true,
                        ScrollingBarImageColor3 = true,
                    }

                    for Property, Value in Info.Properties do
                        if SkipProperties[Property] then
                            continue
                        end

                        Instance[Property] = Value
                    end

                    if Instance:IsA("GuiObject") and not Options.BackgroundColor3 then
                        Instance.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    end

                    if Class == "TextButton" then
                        Instance.AutoButtonColor = false

                        if not Options.Text then
                            Instance.Text = ""
                        end;
                    end

                    if Class == "ScrollingFrame" and not Options.ScrollBarImageColor3 then
                        Instance.ScrollBarImageColor3 = Preset.Accent
                    end

                    if Class == "TextLabel" or Class == "TextBox" or Class == "TextButton" then
                        if Options.RichText == nil then
                            Instance.RichText = true
                        end

                        if (not Info.Properties["TextColor3"]) then
                            Instance.TextColor3 = Preset.TextColor
                        end
                    end

                    if Parent ~= nil then
                        Instance.Parent = Parent
                    end

                    if Class == "UIStroke" then
                        local Parent = Options.Parent

                        if not Options.LineJoinMode then
                            Instance.LineJoinMode = Enum.LineJoinMode.Round
                        end

                        if Parent and Parent.ClassName == "TextButton" then
                            if not Options.ApplyStrokeMode then
                                Instance.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                            end;
                        end
                    end

                    Instance.Name = "\0"

                    table.insert(self.Bin, Instance)

                    Mt:RegisterThemeColors()

                    return Mt
                end

                local LayoutToFlag = function(Object)
                    return {
                        X = Object.Position.X.Offset,
                        Y = Object.Position.Y.Offset,
                        XScale = Object.Position.X.Scale,
                        YScale = Object.Position.Y.Scale,
                        Width = Object.Size.X.Offset,
                        Height = Object.Size.Y.Offset,
                        WidthScale = Object.Size.X.Scale,
                        HeightScale = Object.Size.Y.Scale,
                    }
                end

                Library.CheckLayoutFlag = function(self, Flag, Instance, Clamp)
                    if not Flag then
                        return
                    end

                    FlagsCache[Flag] = FlagsCache[Flag] or LayoutToFlag(Instance)

                    if ConfigFlags[Flag] then
                        return
                    end

                    ConfigFlags[Flag] = function(Value)
                        if type(Value) ~= "table" then
                            return
                        end

                        if Value.X and Value.Y then
                            local Position = UDim2.new(
                                Value.XScale or Instance.Position.X.Scale,
                                Value.X,
                                Value.YScale or Instance.Position.Y.Scale,
                                Value.Y
                            )

                            Instance.Position = Clamp and Clamp(Position) or Position
                        end

                        if Value.Width and Value.Height then
                            Instance.Size = UDim2.new(
                                Value.WidthScale or Instance.Size.X.Scale,
                                Value.Width,
                                Value.HeightScale or Instance.Size.Y.Scale,
                                Value.Height
                            )
                        end

                        FlagsCache[Flag] = LayoutToFlag(Instance)
                    end

                    local Cached = FlagsCache[Flag]

                    if Cached and Cached.X ~= nil then
                        ConfigFlags[Flag](Cached)
                    end
                end

                Library.GetGuiScale = function(self, Gui)
                    local Result = 1
                    while Gui and not Gui:IsA("ScreenGui") do
                        local UIScale = Gui:FindFirstChildOfClass("UIScale")
                        if UIScale then
                            Result *= UIScale.Scale
                        end
                        Gui = Gui.Parent
                    end
                    return math.max(Result, 0.001)
                end

                Library.Resizify = function(self, Flag, Minimum, Maximum)
                    if type(Flag) ~= "string" then
                        Maximum = Minimum
                        Minimum = Flag
                        Flag = nil
                    end

                    if not self.Instance then
                        return
                    end

                    local Gui = self.Instance
                    local OriginalSize = Gui.Size
                    local MinFloor = 50

                    if type(Minimum) == "table" and typeof(Minimum) ~= "UDim2" then
                        local MinWidth = Minimum.MinWidth or Minimum.Width
                            or (typeof(Minimum.MinSize) == "UDim2" and Minimum.MinSize.X.Offset)
                            or (typeof(Minimum.MinSize) == "Vector2" and Minimum.MinSize.X)
                        local MinHeight = Minimum.MinHeight or Minimum.Height
                            or (typeof(Minimum.MinSize) == "UDim2" and Minimum.MinSize.Y.Offset)
                            or (typeof(Minimum.MinSize) == "Vector2" and Minimum.MinSize.Y)

                        if Minimum.Maximum ~= nil or Minimum.MaxSize ~= nil then
                            Maximum = Minimum.Maximum or Minimum.MaxSize
                        end

                        if MinWidth or MinHeight then
                            Minimum = UDim2.fromOffset(
                                math.max(MinFloor, tonumber(MinWidth) or math.max(MinFloor, OriginalSize.X.Offset - 100)),
                                math.max(MinFloor, tonumber(MinHeight) or math.max(MinFloor, OriginalSize.Y.Offset - 100))
                            )
                        else
                            Minimum = nil
                        end
                    end

                    if typeof(Minimum) ~= "UDim2" then
                        Minimum = UDim2.fromOffset(
                            math.max(MinFloor, OriginalSize.X.Offset - 100),
                            math.max(MinFloor, OriginalSize.Y.Offset - 100)
                        )
                    end

                    if Flag then
                        self:CheckLayoutFlag(Flag, Gui)
                    end

                    local Resizing = false
                    local CurrentSide = nil

                    local StartMouse = nil
                    local StartPosition = nil
                    local StartSize = nil

                    local EdgeThickness = 2

                    local MakeEdge = function(Name, Position, Size)
                        return Library:Create("TextButton", { Name = "\0" , Size = Size , Position = Position , BorderSizePixel = 0 , BackgroundColor3 = Preset.Accent , BackgroundTransparency = 1 , AutoButtonColor = false , Parent = Gui , ZIndex = 99999 , Rotation = 0 })
                    end

                    local CornerRadius = 6
                    local Zero = UDim.new(0, 0)
                    local Round = UDim.new(0, CornerRadius)

                    local RoundCornerHandle = function(Button, TopLeft, TopRight, BottomRight, BottomLeft)
                        Library:Create("UICorner", { Parent = Button.Instance , TopLeftRadius = TopLeft and Round or Zero , TopRightRadius = TopRight and Round or Zero , BottomRightRadius = BottomRight and Round or Zero , BottomLeftRadius = BottomLeft and Round or Zero })
                        return Button
                    end

                    local Edges = {
                        {Button = MakeEdge("Left", Pos(0, 0, 0, 0), Size(0, EdgeThickness, 1, 0)), Side = "L"},
                        {Button = MakeEdge("Right", Pos(1, -EdgeThickness, 0, 0), Size(0, EdgeThickness, 1, 0)), Side = "R"},
                        {Button = MakeEdge("Top", Pos(0, 0, 0, 0), Size(1, 0, 0, EdgeThickness)), Side = "T"},
                        {Button = MakeEdge("Bottom", Pos(0, 0, 1, -EdgeThickness), Size(1, 0, 0, EdgeThickness)), Side = "B"},

                        {Button = RoundCornerHandle(MakeEdge("BottomLeft", Pos(0, 0, 1, -10), Size(0, 10, 0, 10)), false, false, false, true), Side = "BL"},
                        {Button = RoundCornerHandle(MakeEdge("BottomRight", Pos(1, -10, 1, -10), Size(0, 10, 0, 10)), false, false, true, false), Side = "BR"},
                        {Button = RoundCornerHandle(MakeEdge("TopLeft", Pos(0, 0, 0, 0), Size(0, 10, 0, 10)), true, false, false, false), Side = "TL"},
                        {Button = RoundCornerHandle(MakeEdge("TopRight", Pos(1, -10, 0, 0), Size(0, 10, 0, 10)), false, true, false, false), Side = "TR"},
                    }

                    local BeginResizing = function(Side)
                        Resizing = true
                        CurrentSide = Side

                        StartMouse = Services.UserInputService:GetMouseLocation()

                        StartPosition = Vec(Gui.Position.X.Offset, Gui.Position.Y.Offset)
                        StartSize = Vec(Gui.Size.X.Offset, Gui.Size.Y.Offset)

                        for Index, Value in Edges do
                            Value.Button.Instance.BackgroundTransparency = (Value.Side == Side) and 0 or 1
                        end
                    end

                    local EndResizing = function()
                        Resizing = false
                        CurrentSide = nil

                        for Index, Value in Edges do
                            Value.Button:Tween({BackgroundTransparency = 1})
                        end

                        if Flag then
                            FlagsCache[Flag] = LayoutToFlag(Gui)
                        end
                    end

                    for Index, Value in Edges do
                        Value.Button:OnDrag(nil, function(Dragging)
                            if not Dragging then
                                return
                            end

                            BeginResizing(Value.Side)
                        end)
                    end

                    Library:Connect(Services.UserInputService.InputEnded, function(Input)
                        if not Resizing then return end

                        if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                            EndResizing()
                        end
                    end)

                    Library:Connect(Services.RunService.RenderStepped, function()
                        if not (Resizing and CurrentSide) then
                            return
                        end

                        local MouseLocation = Services.UserInputService:GetMouseLocation()
                        local GuiScale = Library:GetGuiScale(Gui)
                        local dx = (MouseLocation.X - StartMouse.X) / GuiScale
                        local dy = (MouseLocation.Y - StartMouse.Y) / GuiScale

                        local x, y = StartPosition.X, StartPosition.Y
                        local w, h = StartSize.X, StartSize.Y

                        if CurrentSide == "L" then
                            x = StartPosition.X + dx
                            w = StartSize.X - dx
                        elseif CurrentSide == "R" then
                            w = StartSize.X + dx
                        elseif CurrentSide == "T" then
                            y = StartPosition.Y + dy
                            h = StartSize.Y - dy
                        elseif CurrentSide == "B" then
                            h = StartSize.Y + dy
                        elseif CurrentSide == "TL" then
                            x = StartPosition.X + dx
                            y = StartPosition.Y + dy
                            w = StartSize.X - dx
                            h = StartSize.Y - dy
                        elseif CurrentSide == "TR" then
                            y = StartPosition.Y + dy
                            w = StartSize.X + dx
                            h = StartSize.Y - dy
                        elseif CurrentSide == "BL" then
                            x = StartPosition.X + dx
                            w = StartSize.X - dx
                            h = StartSize.Y + dy
                        elseif CurrentSide == "BR" then
                            w = StartSize.X + dx
                            h = StartSize.Y + dy
                        end

                        if w <= Minimum.X.Offset then
                            if CurrentSide == "L" or CurrentSide == "TL" or CurrentSide == "BL" then
                                x = x - (Minimum.X.Offset - w)
                            end
                            w = Minimum.X.Offset
                        end

                        if h <= Minimum.Y.Offset then
                            if CurrentSide == "T" or CurrentSide == "TL" or CurrentSide == "TR" then
                                y = y - (Minimum.Y.Offset - h)
                            end
                            h = Minimum.Y.Offset
                        end

                        local ParentScale = Library:GetGuiScale(Gui.Parent)
                        x = StartPosition.X + (StartSize.X - w) * GuiScale / ParentScale
                        y = StartPosition.Y + (StartSize.Y - h) * GuiScale / ParentScale
                        if not string.find(CurrentSide, "L", 1, true) then
                            x = StartPosition.X
                        end
                        if not string.find(CurrentSide, "T", 1, true) then
                            y = StartPosition.Y
                        end
                        self:Tween({Position = Offset(x, y), Size = Offset(w, h)})
                    end)

                    return self
                end

                Library.Hovering = function(self)
                    if self == nil then
                        return
                    end

                    local y_cond = self.Instance.AbsolutePosition.Y <= Mouse.Y and Mouse.Y <= self.Instance.AbsolutePosition.Y + self.Instance.AbsoluteSize.Y
                    local x_cond = self.Instance.AbsolutePosition.X <= Mouse.X and Mouse.X <= self.Instance.AbsolutePosition.X + self.Instance.AbsoluteSize.X

                    return (y_cond and x_cond)
                end

                Library.GetInputPosition = function(self, Input)
                    return Vector2.new(Input.Position.X, Input.Position.Y)
                end

                Library.IsPointInside = function(self, Position)
                    if self == nil or not self.Instance then
                        return false
                    end

                    local InstancePosition = self.Instance.AbsolutePosition
                    local InstanceSize = self.Instance.AbsoluteSize

                    return Position.X >= InstancePosition.X
                        and Position.X <= InstancePosition.X + InstanceSize.X
                        and Position.Y >= InstancePosition.Y
                        and Position.Y <= InstancePosition.Y + InstanceSize.Y
                end

                Library.RegisterDragSnapTarget = function(_, Instance)
                    if Instance then
                        Library.DragSnapTargets[Instance] = true
                    end
                end

                Library.IsDragSnapTargetVisible = function(_, Instance)
                    if not Instance or not Instance.Parent or not Instance.Visible then
                        return false
                    end

                    if Instance:IsA("CanvasGroup") and Instance.GroupTransparency >= 1 then
                        return false
                    end

                    return true
                end

                Library.GetDragAbsoluteBounds = function(_, Instance, Position)
                    local Parent = Instance.Parent

                    if not Parent then
                        return Instance.AbsolutePosition, Instance.AbsoluteSize
                    end

                    local ParentPosition = Parent.AbsolutePosition
                    local ParentSize = Parent.AbsoluteSize
                    local Size = Instance.AbsoluteSize
                    local Anchor = Instance.AnchorPoint
                    local X = ParentPosition.X + ParentSize.X * Position.X.Scale + Position.X.Offset - Size.X * Anchor.X
                    local Y = ParentPosition.Y + ParentSize.Y * Position.Y.Scale + Position.Y.Offset - Size.Y * Anchor.Y

                    return Vector2.new(X, Y), Size
                end

                Library.PositionFromAbsolute = function(_, Instance, AbsolutePosition, ScaleX, ScaleY)
                    local Parent = Instance.Parent

                    if not Parent then
                        return UDim2.fromOffset(AbsolutePosition.X, AbsolutePosition.Y)
                    end

                    local ParentPosition = Parent.AbsolutePosition
                    local ParentSize = Parent.AbsoluteSize
                    local Size = Instance.AbsoluteSize
                    local Anchor = Instance.AnchorPoint
                    local OffsetX = AbsolutePosition.X - ParentPosition.X - ParentSize.X * ScaleX + Size.X * Anchor.X
                    local OffsetY = AbsolutePosition.Y - ParentPosition.Y - ParentSize.Y * ScaleY + Size.Y * Anchor.Y

                    return UDim2.new(ScaleX, OffsetX, ScaleY, OffsetY)
                end

                Library.EnsureDragSnapLines = function(_)
                    if Library.DragSnapLineH and Library.DragSnapLineV then
                        return
                    end

                    local ScreenGui = (Library.HUD and Library.HUD.Instance) or (Library.Items and Library.Items.Instance)

                    if not ScreenGui then
                        return
                    end

                    if not Library.DragSnapOverlay then
                        Library.DragSnapOverlay = Library:Create("Frame", {Name = "\0SnapOverlay"; Parent = ScreenGui; BackgroundTransparency = 1; BorderSizePixel = 0; Active = false; ClipsDescendants = false; ZIndex = 99998; Position = UDim2.fromScale(0, 0); Size = UDim2.fromScale(1, 1)})
                    end

                    local Parent = Library.DragSnapOverlay.Instance
                    local MakeLine = function(Name)
                        return Library:Create("Frame", {Name = Name; Visible = false; Parent = Parent; BorderSizePixel = 0; BackgroundColor3 = Preset.Accent; BackgroundTransparency = 0.35; ZIndex = 99999})
                    end

                    Library.DragSnapLineH = MakeLine("\0H")
                    Library.DragSnapLineV = MakeLine("\0V")
                end

                Library.UpdateDragSnapLines = function(_, SnapInfo)
                    Library:EnsureDragSnapLines()

                    local H = Library.DragSnapLineH
                    local V = Library.DragSnapLineV

                    if not H or not V then
                        return
                    end

                    if not SnapInfo then
                        H.Instance.Visible = false
                        V.Instance.Visible = false
                        return
                    end

                    local ParentPos = H.Instance.Parent.AbsolutePosition
                    local Viewport = Camera.ViewportSize

                    if SnapInfo.Y then
                        H.Instance.Visible = true
                        H.Instance.Position = UDim2.fromOffset(-ParentPos.X, SnapInfo.Y - ParentPos.Y)
                        H.Instance.Size = UDim2.fromOffset(Viewport.X, 1)
                    else
                        H.Instance.Visible = false
                    end

                    if SnapInfo.X then
                        V.Instance.Visible = true
                        V.Instance.Position = UDim2.fromOffset(SnapInfo.X - ParentPos.X, -ParentPos.Y)
                        V.Instance.Size = UDim2.fromOffset(1, Viewport.Y)
                    else
                        V.Instance.Visible = false
                    end
                end

                Library.HideDragSnapLines = function(_)
                    Library:UpdateDragSnapLines(nil)
                end

                Library.ApplyDragSnap = function(_, Instance, Position, Threshold)
                    Threshold = Threshold or Library.DragSnapThreshold or 10

                    local ScaleX = Position.X.Scale
                    local ScaleY = Position.Y.Scale
                    local AbsolutePosition, Size = Library:GetDragAbsoluteBounds(Instance, Position)
                    local AbsoluteRight = AbsolutePosition.X + Size.X
                    local AbsoluteBottom = AbsolutePosition.Y + Size.Y
                    local CenterX = AbsolutePosition.X + Size.X * 0.5
                    local CenterY = AbsolutePosition.Y + Size.Y * 0.5
                    local Viewport = Camera.ViewportSize
                    local BestX, BestY
                    local SnapLineX, SnapLineY
                    local BestXDistance = Threshold + 1
                    local BestYDistance = Threshold + 1

                    local ConsiderX = function(Current, Target, ResultingX)
                        local Distance = math.abs(Current - Target)

                        if Distance <= Threshold and Distance < BestXDistance then
                            BestXDistance = Distance
                            BestX = ResultingX
                            SnapLineX = Target
                        end
                    end

                    local ConsiderY = function(Current, Target, ResultingY)
                        local Distance = math.abs(Current - Target)

                        if Distance <= Threshold and Distance < BestYDistance then
                            BestYDistance = Distance
                            BestY = ResultingY
                            SnapLineY = Target
                        end
                    end

                    ConsiderX(CenterX, Viewport.X * 0.5, Viewport.X * 0.5 - Size.X * 0.5)

                    for TargetInstance in Library.DragSnapTargets do
                        if TargetInstance ~= Instance and Library:IsDragSnapTargetVisible(TargetInstance) then
                            local TargetPosition = TargetInstance.AbsolutePosition
                            local TargetSize = TargetInstance.AbsoluteSize
                            local TargetRight = TargetPosition.X + TargetSize.X
                            local TargetBottom = TargetPosition.Y + TargetSize.Y

                            ConsiderX(AbsolutePosition.X, TargetPosition.X, TargetPosition.X)
                            ConsiderX(AbsoluteRight, TargetRight, TargetRight - Size.X)
                            ConsiderX(AbsolutePosition.X, TargetRight, TargetRight)
                            ConsiderX(AbsoluteRight, TargetPosition.X, TargetPosition.X - Size.X)
                            ConsiderY(AbsolutePosition.Y, TargetPosition.Y, TargetPosition.Y)
                            ConsiderY(AbsoluteBottom, TargetBottom, TargetBottom - Size.Y)
                            ConsiderY(AbsoluteBottom, TargetPosition.Y, TargetPosition.Y - Size.Y)
                            ConsiderY(AbsolutePosition.Y, TargetBottom, TargetBottom)
                        end
                    end

                    ConsiderY(CenterY, Viewport.Y * 0.5, Viewport.Y * 0.5 - Size.Y * 0.5)

                    if not BestX and not BestY then
                        return Position, nil
                    end

                    return Library:PositionFromAbsolute(Instance, Vector2.new(BestX or AbsolutePosition.X, BestY or AbsolutePosition.Y), ScaleX, ScaleY), {
                        X = BestX and SnapLineX or nil,
                        Y = BestY and SnapLineY or nil,
                    }
                end

                Library.Draggify = function(self, Flag, ClampToScreen, RequireMenuOpen)
                    local Instance = self.Instance

                    local Dragging = false
                    local StartPosition = nil
                    local StartOffset = nil
                    local LastPosition = nil

                    local Clamp = function(Position)
                        if not ClampToScreen then
                            return Position
                        end

                        local Viewport = Camera.ViewportSize
                        local Size = Instance.AbsoluteSize
                        local Anchor = Instance.AnchorPoint

                        return UDim2.new(
                            Position.X.Scale,
                            math.clamp(Position.X.Offset, Anchor.X * Size.X, Viewport.X - (1 - Anchor.X) * Size.X),
                            Position.Y.Scale,
                            math.clamp(Position.Y.Offset, Anchor.Y * Size.Y, Viewport.Y - (1 - Anchor.Y) * Size.Y)
                        )
                    end

                    local ForcePureOffset = Flag == "Mobile Toggle Position"

                    local PositionToFlag = function(Position)
                        local Cached = Flag and FlagsCache[Flag] or {}

                        return {
                            X = Position.X.Offset,
                            Y = Position.Y.Offset,
                            XScale = ForcePureOffset and 0 or Position.X.Scale,
                            YScale = ForcePureOffset and 0 or Position.Y.Scale,
                            Width = Cached.Width or Instance.Size.X.Offset,
                            Height = Cached.Height or Instance.Size.Y.Offset,
                            WidthScale = Cached.WidthScale or Instance.Size.X.Scale,
                            HeightScale = Cached.HeightScale or Instance.Size.Y.Scale,
                        }
                    end

                    if Flag then
                        self:CheckLayoutFlag(Flag, Instance, Clamp)
                    end

                    local CanDrag = function()
                        if RequireMenuOpen and not (Library.Window and Library.Window.Open) then
                            return false
                        end

                        return true
                    end

                    local EnsureOffsetPosition = function()
                        if not ForcePureOffset then
                            return
                        end

                        local Position = Instance.Position
                        if Position.X.Scale == 0 and Position.Y.Scale == 0 then
                            return
                        end

                        local Parent = Instance.Parent
                        local ParentSize = (Parent and Parent.AbsoluteSize.X > 0 and Parent.AbsoluteSize.Y > 0)
                            and Parent.AbsoluteSize
                            or Camera.ViewportSize

                        Instance.Position = UDim2.new(
                            0,
                            Position.X.Scale * ParentSize.X + Position.X.Offset,
                            0,
                            Position.Y.Scale * ParentSize.Y + Position.Y.Offset
                        )
                    end

                    local StopDragging = function()
                        if not Dragging then
                            return
                        end

                        Dragging = false
                        StartPosition = nil
                        StartOffset = nil
                        Library:HideDragSnapLines()

                        Library.Dragging = false

                        if Flag and LastPosition then
                            if ForcePureOffset then
                                LastPosition = UDim2.new(0, LastPosition.X.Offset, 0, LastPosition.Y.Offset)
                            end
                            FlagsCache[Flag] = PositionToFlag(LastPosition)
                        end
                    end

                    self.CancelDrag = StopDragging

                    local OnDrag = function(Input)
                        if not Dragging then return end

                        if not CanDrag() then
                            StopDragging()
                            return
                        end

                        if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
                            local ScaleX = ForcePureOffset and 0 or Instance.Position.X.Scale
                            local ScaleY = ForcePureOffset and 0 or Instance.Position.Y.Scale
                            local RawPosition = UDim2.new(
                                ScaleX,
                                StartOffset.X + (Input.Position.X - StartPosition.X),
                                ScaleY,
                                StartOffset.Y + (Input.Position.Y - StartPosition.Y)
                            )
                            local SnappedPosition, SnapInfo = Library:ApplyDragSnap(Instance, RawPosition)
                            local NewPosition = Clamp(SnappedPosition)

                            if ForcePureOffset then
                                NewPosition = UDim2.new(0, NewPosition.X.Offset, 0, NewPosition.Y.Offset)
                            end

                            Library:UpdateDragSnapLines(SnapInfo)

                            LastPosition = NewPosition

                            self:Tween({Position = NewPosition})
                        end
                    end

                    local EndDragging = function(State, Input)
                        if State then
                            if not CanDrag() then
                                return
                            end

                            if not Library.Dragging then
                                EnsureOffsetPosition()
                                Dragging = true
                                Library.Dragging = true
                                StartPosition = Input.Position
                                StartOffset = Vector2.new(Instance.Position.X.Offset, Instance.Position.Y.Offset)
                            end
                        else
                            StopDragging()
                        end
                    end

                    Library:RegisterDragSnapTarget(Instance)

                    self:OnDrag(OnDrag, EndDragging)

                    return self
                end

                Library.ClampToScreen = function(self)
                    local Parent = self
                    local Horizontal = Camera.ViewportSize.X
                    local Vertical = Camera.ViewportSize.Y

                    local ClampedPosition = UDim2.new(
                        0,
                        math.clamp(
                            Parent.Instance.Position.X.Offset,
                            0,
                            Horizontal - Parent.Instance.Size.X.Offset
                        ),
                        0,
                        math.clamp(
                            Parent.Instance.Position.Y.Offset,
                            0,
                            Vertical - Parent.Instance.Size.Y.Offset
                        )
                    )

                    if Parent.Instance.Position ~= ClampedPosition then
                        Parent:Tween({Position = ClampedPosition}, TweenInfo.new(0.05, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0))
                    end
                end

                Library.OnClick = function(self, Callback)
                    local Connection = Library:Connect(self.Instance.InputBegan, function(Input)
                        if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                            Callback()
                        end
                    end)

                    return Connection
                end

                Library.OnRightClick = function(self, Callback)
                    local Connection = Library:Connect(self.Instance.InputBegan, function(Input)
                        if Input.UserInputType == Enum.UserInputType.MouseButton2 or Input.UserInputType == Enum.UserInputType.Touch then
                            Library:SafeCall(Callback)
                        end
                    end)

                    return self
                end

                Library.OnHover = function(self, Callback1, Callback2)
                    Callback2 = Callback2 or function() end

                    Library:Connect(self.Instance.MouseEnter, function()
                        Callback1()
                    end)

                    Library:Connect(self.Instance.MouseLeave, function()
                        Callback2()
                    end)

                    return self
                end

                Library.OnDrag = function(self, Callback1, Callback2)
                    Callback2 = Callback2 or function() end
                    Callback1 = Callback1 or function() end

                    local dragging = false
                    local Moving
                    local Ending

                    self.Instance.InputBegan:Connect(function(input)
                        if dragging then return end

                        local InputType = input.UserInputType
                        if InputType ~= Enum.UserInputType.MouseButton1 and InputType ~= Enum.UserInputType.Touch then
                            return
                        end

                        dragging = true
                        Callback2(true, input)

                        Moving = Services.UserInputService.InputChanged:Connect(function(InputType)
                            local Type = InputType.UserInputType

                            if Type == Enum.UserInputType.MouseMovement or Type == Enum.UserInputType.Touch then
                                Callback1(InputType)
                            end
                        end)

                        Ending = Services.UserInputService.InputEnded:Connect(function(InputType)
                            local Type = InputType.UserInputType

                            if Type == Enum.UserInputType.MouseButton1 or Type == Enum.UserInputType.Touch then
                                dragging = false

                                if Moving then
                                    Moving:Disconnect()
                                    Moving = nil
                                end

                                if Ending then
                                    Ending:Disconnect()
                                    Ending = nil
                                end

                                Callback2(false, InputType)
                            end
                        end)
                    end)

                    return self
                end

                Library.Reparent = function(self, Parent)
                    Parent = Parent or self.Instance.Parent

                    local Connection = Library:Connect(self.Instance:GetPropertyChangedSignal("Visible"), function()
                        local Visible = self.Instance.Visible

                        self.Instance.Parent = Visible and Parent or Library.Other.Instance
                    end)

                    return self
                end

                Library.SetCfgVisible = function(self, Cfg, Visible)
                    if not Cfg or not Cfg.SetVisible then
                        return
                    end

                    Cfg.SetVisible(Visible)
                end

                Library.OutsideClick = function(self, Cfg, Functions)
                    local Connection = Library:Connect(Services.UserInputService.InputBegan, function(Input)
                        if self.Instance.Visible == false or Cfg.Open == false then
                            return
                        end

                        local InputType = Input.UserInputType

                        if not (InputType == Enum.UserInputType.MouseButton1 or InputType == Enum.UserInputType.Touch) then
                            return
                        end

                        local ClickPosition = Library:GetInputPosition(Input)
                        local Pass = self:IsPointInside(ClickPosition)

                        if not Pass and Functions then
                            for _, IsHovering in Functions do
                                if IsHovering(ClickPosition) then
                                    Pass = true
                                    break
                                end
                            end
                        end

                        if not Pass then
                            if Cfg.SetVisible then
                                Cfg.SetVisible(false)
                            else
                                Library:SetCfgVisible(Cfg, false)
                            end
                        end
                    end)

                    return self
                end

                Library.OnPropertyChange = function(self, Property, Callback)
                    local Connection = Library:Connect(self.Instance:GetPropertyChangedSignal(Property), Callback)

                    return self
                end
            end

            do
                Library.GetTransparency = function(self, obj)
                    local Instance = obj

                    if Instance:IsA("Frame") or Instance:IsA("CanvasGroup") then
                        if Instance.BackgroundTransparency >= 1 then
                            return nil
                        end

                        return { "BackgroundTransparency" }
                    elseif Instance:IsA("TextLabel") or Instance:IsA("TextButton") then
                        local Properties = { "TextTransparency" }

                        if Instance.BackgroundTransparency < 1 then
                            table.insert(Properties, "BackgroundTransparency")
                        end

                        return Properties
                    elseif Instance:IsA("ImageLabel") or Instance:IsA("ImageButton") then
                        local Properties = { "ImageTransparency" }

                        if Instance.BackgroundTransparency < 1 then
                            table.insert(Properties, "BackgroundTransparency")
                        end

                        return Properties
                    elseif Instance:IsA("ScrollingFrame") then
                        local Properties = { "ScrollBarImageTransparency" }

                        if Instance.BackgroundTransparency < 1 then
                            table.insert(Properties, "BackgroundTransparency")
                        end

                        return Properties
                    elseif Instance:IsA("TextBox") then
                        local Properties = { "TextTransparency" }

                        if Instance.BackgroundTransparency < 1 then
                            table.insert(Properties, "BackgroundTransparency")
                        end

                        return Properties
                    elseif Instance:IsA("UIStroke") then
                        return { "Transparency" }
                    elseif Instance:IsA("BasePart") then
                        return { "Transparency" }
                    elseif Instance:IsA("UIShadow") then
                        return { "Transparency" }
                    end

                    return nil
                end

                Library.Tween = function(self, Properties, Info, Obj)
                    if not Library then return end

                    local Instance = self.Instance or Obj

                    local Tween = Services.TweenService:Create(Instance,
                        Info or
                        TweenInfo.new(Library.TweeningSpeed, Library.EasingStyle, Enum.EasingDirection.Out, 0, false, 0),
                        Properties)
                    Tween:Play()

                    return Tween
                end

                Library.Fade = function(self, obj, prop, vis, debounce)
                    if not (prop and obj) then
                        return
                    end

                    if debounce == nil then
                        debounce = obj[prop]
                    end

                    if vis then
                        obj[prop] = 1
                        return Library:Tween({ [prop] = debounce }, nil, obj)
                    end

                    return Library:Tween({ [prop] = 1 }, nil, obj)
                end

                Library.TweenDescendants = function(self, Bool, Path)
                    Path = Path

                    local Instance = self.Instance
                    Path.Tweening = true
                    Path.TweenGen = (Path.TweenGen or 0) + 1

                    local Generation = Path.TweenGen

                    if Bool then
                        if Instance:IsA("ScreenGui") then
                            Instance.Enabled = true
                        else
                            Instance.Visible = true
                        end
                    end

                    local Children = { Instance }

                    local Faded = {}
                    local FadingAnimation;

                    for _, obj in Children do
                        local Index = Library:GetTransparency(obj)

                        if not Index then
                            continue
                        end

                        if type(Index) == "table" then
                            for _, prop in Index do
                                local Resting = obj[prop]
                                FadingAnimation = Library:Fade(obj, prop, Bool, Resting)
                                table.insert(Faded, { Object = obj, Property = prop, Resting = Resting })
                            end
                        else
                            local Resting = obj[Index]
                            FadingAnimation = Library:Fade(obj, Index, Bool, Resting)
                            table.insert(Faded, { Object = obj, Property = Index, Resting = Resting })
                        end
                    end

                    local Finish = function()
                        if Path.TweenGen ~= Generation then
                            return
                        end

                        Path.Tweening = false

                        if Instance:IsA("ScreenGui") then
                            Instance.Enabled = Bool
                        else
                            Instance.Visible = Bool
                        end

                        if not Bool then
                            for _, Entry in Faded do
                                if Entry.Resting ~= nil then
                                    Entry.Object[Entry.Property] = Entry.Resting
                                end
                            end
                        end
                    end

                    if FadingAnimation then
                        FadingAnimation.Completed:Connect(Finish)
                    else
                        Finish()
                    end
                end

                Library.AnimatePanelSweep = function(self, Open, Path, FullSize)
                    local Inst = self.Instance
                    Path = Path or {}
                    Path.CollapseIdx = (Path.CollapseIdx or 0) + 1
                    local Idx = Path.CollapseIdx
                    Path.Tweening = true

                    Inst.ClipsDescendants = true

                    local Width = FullSize.X.Offset
                    local Height = FullSize.Y.Offset
                    local Closed = UDim2.fromOffset(Width, 0)
                    local Target = Open and UDim2.fromOffset(Width, Height) or Closed

                    local Finish = function()
                        if Path.CollapseIdx ~= Idx then
                            return
                        end

                        Path.Tweening = false
                        Inst.Visible = Open

                        if Open then
                            Inst.Size = FullSize
                        end
                    end

                    if Open then
                        Inst.Size = Closed
                        Inst.Visible = true

                        task.defer(function()
                            if Path.CollapseIdx ~= Idx then
                                return
                            end

                            self:Tween({Size = Target}).Completed:Connect(Finish)
                        end)
                    else
                        self:Tween({Size = Target}).Completed:Connect(Finish)
                    end

                    return self
                end

                Library.AnimateAutoSizePopup = function(self, Open, Path, Width)
                    local Inst = self.Instance
                    Width = Width or Inst.Size.X.Offset

                    if Open then
                        Inst.AutomaticSize = Enum.AutomaticSize.Y
                        Inst.Size = UDim2.fromOffset(Width, 0)
                        Inst.Visible = true

                        task.defer(function()
                            if Path and Path.Open == false then
                                return
                            end

                            local Height = math.max(Inst.AbsoluteSize.Y, 1)
                            Inst.AutomaticSize = Enum.AutomaticSize.None
                            self:AnimatePanelSweep(true, Path, UDim2.fromOffset(Width, Height))
                        end)
                    else
                        local Height = math.max(Inst.AbsoluteSize.Y, Inst.Size.Y.Offset, 1)
                        Inst.AutomaticSize = Enum.AutomaticSize.None
                        self:AnimatePanelSweep(false, Path, UDim2.fromOffset(Width, Height))
                    end

                    return self
                end
            end

            do
                Library.GetConfigPath = function(self, Config)
                    if type(Config) == "table" then
                        Config = Config[1] or Config.Text or Config.Name
                    end

                    if type(Config) ~= "string" or Config == "" then
                        return
                    end

                    Config = self:DoPathParts(Config)

                    return string.format("%s/%s.cfg", self:ConfigFoldersExist(), Config)
                end

                Library.GetConfig = function(self)
                    local Config = {}

                    for Idx, Value in FlagsCache do
                        local ValueType = typeof(Value)

                        if type(Idx) ~= "string" or string.find(Idx, "ignore") then
                            continue
                        end

                        if ValueType ~= "table" and ValueType ~= "string" and ValueType ~= "number" and ValueType ~= "boolean" then
                            continue
                        end

                        if type(Value) == "table" and Value.Key then
                            Config[Idx] = {Active = Value.Active, Mode = Value.Mode, Key = tostring(Value.Key)}
                        elseif type(Value) == "table" and Value["Transparency"] and Value["Color"] then
                            local Transparency = Value.BaseTransparency ~= nil and Value.BaseTransparency or Value.Transparency
                            Config[Idx] = {Transparency = Transparency, Color = Value.Color:ToHex()}
                        else
                            Config[Idx] = Value
                        end
                    end

                    return Services.HttpService:JSONEncode(Config)
                end

                Library.LoadConfig = function(self, JSON)
                    if not JSON then
                        return false, "No config data"
                    end

                    local Decoded, Config = pcall(function()
                        return Services.HttpService:JSONDecode(JSON)
                    end)

                    if not Decoded or type(Config) ~= "table" then
                        return false, "Config file is corrupted"
                    end

                    Library.LoadingConfig = true
                    local KeepMenuOpen = Library.Window and Library.Window.Open

                    for Idx, Value in Config do
                        if type(Idx) ~= "string" or string.sub(Idx, 1, 1) == "_" then
                            continue
                        end

                        if string.find(Idx, "_RGB") or string.find(Idx, "_ALPHA") or string.find(Idx, "ignore") then
                            continue
                        end

                        local Function = ConfigFlags[Idx]

                        if Function then
                            pcall(function()
                                if type(Value) == "table" and Value["Transparency"] ~= nil and Value["Color"] then
                                    Function(Color3.fromHex(Value.Color), Value["Transparency"])
                                else
                                    Function(Value)
                                end
                            end)
                        elseif self:IsLayoutFlagValue(Value) then
                            FlagsCache[Idx] = Value
                        elseif type(Value) ~= "table" then
                            FlagsCache[Idx] = Value
                        end
                    end

                    Library.LoadingConfig = false
                    self:RefreshChangingTheme()

                    if KeepMenuOpen and Library.Window then
                        Library.Window:SetMenuVisible(true, false)

                        if Library.Window.MenuBindKeypicker then
                            Library.Window.MenuBindKeypicker.Active = true

                            local Picker = Library.Window.MenuBindKeypicker
                            if Picker.KeybindListElement then
                                local HasKey = Picker.Key ~= nil and Picker.Key ~= "None" and tostring(Picker.Key) ~= "None"
                                Picker.KeybindListElement.SetEnabled(HasKey and (Picker.Mode == "Always" or true))
                            end

                            local MenuBindData = FlagsCache["Menu Bind"]

                            if type(MenuBindData) == "table" then
                                MenuBindData.Active = true
                                FlagsCache["Menu Bind"] = MenuBindData
                            end
                        end
                    end

                    return true
                end

                Library.DeleteConfig = function(self, Config)
                    if not Config or Config == "" then
                        return false
                    end

                    Config = self:DoPathParts(Config)
                    local Path = self:GetConfigPath(Config)

                    if not (Path and isfile(Path)) then
                        Library:Notify({Text = "Config not found: " .. Config, Lifetime = 2})

                        return false
                    end

                    delfile(Path)
                    self.Configs[Config] = nil

                    Library:Notify({Text = "Deleted config: " .. Config, Lifetime = 2})

                    return true
                end

                Library.SaveConfig = function(self, Config)
                    if not Config or Config == "" then
                        self:Notify({Text = "Config name cannot be empty"})

                        return
                    end

                    Config = self:DoPathParts(Config)
                    local Path = self:GetConfigPath(Config)
                    local Success, ConfigTable = pcall(function()
                        return Services.HttpService:JSONDecode(self:GetConfig())
                    end)

                    if not Success or not ConfigTable then
                        self:Notify({Text = "Failed to encode config"})

                        return
                    end

                    ConfigTable._author = LocalPlayer and LocalPlayer.Name or "Unknown"
                    ConfigTable._date = os.date("%d/%m/%Y %H:%M")

                    writefile(Path, Services.HttpService:JSONEncode(ConfigTable))
                    self:Notify({Text = "Saved config: " .. Config, Lifetime = 2})

                    if FlagsCache["Auto Load Config"] then
                        self:SetAutoloadName(Config)
                    end

                    return Config
                end

                Library.UpdateConfigs = function(self)
                    self.Configs = {}

                    local Folder = self:ConfigFoldersExist()

                    if not isfolder(Folder) then
                        return
                    end

                    for _, File in listfiles(Folder) do
                        if string.sub(File, -4) ~= ".cfg" then
                            continue
                        end

                        local Name = string.match(File, "([^/\\]+)%.cfg$")

                        if not Name or Name == "" then
                            continue
                        end

                        local Success, Table = pcall(function()
                            return Services.HttpService:JSONDecode(readfile(File))
                        end)

                        if not Success or not Table then
                            continue
                        end

                        self.Configs[Name] = {
                            Author = Table._author or "Unknown",
                            Date = Table._date or "Unknown",
                        }
                    end
                end

                Library.UpdateConfigList = function(self)
                    Library:UpdateConfigs()

                    local List = {}

                    for Name in Library.Configs do
                        List[#List + 1] = Name
                    end

                    table.sort(List)

                    self:RefreshList(List)
                end

                Library.DoPathParts = function(self, Text)
                    Text = tostring(Text or "Unknown")
                    Text = string.gsub(Text, '[<>:"/\\|?*%c]', "_")
                    Text = string.gsub(Text, "%s+", "_")
                    Text = string.gsub(Text, "^_+", "")
                    Text = string.gsub(Text, "_+$", "")

                    if Text == "" then
                        return "Unknown"
                    end

                    return Text
                end

                Library.ConfigFoldersExist = function(self)
                    local Path = self.Directory .. "/Configs"

                    if not isfolder(Path) then
                        makefolder(Path)
                    end

                    return Path
                end

                Library.GetAutoloadPath = function(self)
                    return self.Directory .. "/Autoload.txt"
                end

                Library.GetAutoloadName = function(self)
                    local Path = self:GetAutoloadPath()

                    if not (isfile and isfile(Path)) then
                        return ""
                    end

                    local Ok, Contents = pcall(readfile, Path)
                    if not Ok or type(Contents) ~= "string" then
                        return ""
                    end

                    return string.match(Contents, "^%s*(.-)%s*$") or ""
                end

                Library.SetAutoloadName = function(self, Name)
                    local Path = self:GetAutoloadPath()

                    if type(Name) ~= "string" then
                        Name = ""
                    else
                        Name = string.match(Name, "^%s*(.-)%s*$") or ""
                        if Name ~= "" then
                            Name = self:DoPathParts(Name)
                        end
                    end

                    if writefile then
                        writefile(Path, Name)
                    end

                    return Name
                end

                Library.AutoLoad = function(self)
                    local Name = self:GetAutoloadName()

                    if Name == "" then
                        return false
                    end

                    local Path = self:GetConfigPath(Name)

                    if not (Path and isfile and isfile(Path)) then
                        return false
                    end

                    local Window = self.Window or Library.Window
                    if Window then
                        Window.Tweening = true
                    end

                    local Ok, Loaded = pcall(function()
                        return self:LoadConfig(readfile(Path))
                    end)

                    if Window then
                        Window.Tweening = false
                    end

                    Library.LoadingConfig = false

                    if Ok and Loaded == true then
                        self:Refresh()
                    end

                    return Ok and Loaded == true
                end

                Library.ThemeFoldersExist = function(self)
                    local Path = self.Directory .. "/Themes"

                    if not isfolder(Path) then
                        makefolder(Path)
                    end

                    return Path
                end

                Library.GetTheme = function(self)
                    local Config = {}

                    for Idx, Value in Preset do
                        Config[Idx] = { Transparency = 1, Color = Value:ToHex() }
                    end

                    return Services.HttpService:JSONEncode(Config)
                end

                Library.SaveTheme = function(self, Config)
                    if not Config or Config == "" then
                        return
                    end

                    Config = self:DoPathParts(Config)
                    local Path = string.format("%s/%s.Cfg", self:ThemeFoldersExist(), Config)
                    writefile(Path, self:GetTheme())
                    self:Notify({Text = "Saved theme: " .. Config, Lifetime = 2})
                end

                Library.DeleteTheme = function(self, Config)
                    if not Config or Config == "" then
                        return
                    end

                    Config = self:DoPathParts(Config)
                    local Path = string.format("%s/%s.Cfg", self:ThemeFoldersExist(), Config)

                    if isfile(Path) then
                        delfile(Path)
                        self:Notify({Text = "Deleted theme: " .. Config, Lifetime = 2})
                    end
                end

                Library.UpdateThemingList = function(self)
                    local List = {}
                    local Folder = self:ThemeFoldersExist()

                    if isfolder(Folder) then
                        for _, File in listfiles(Folder) do
                            local Name = string.match(File, "([^/\\]+)%.[Cc][Ff][Gg]$")

                            if Name and Name ~= "" then
                                List[#List + 1] = Name
                            end
                        end
                    end

                    table.sort(List)
                    self:RefreshDropdown(List)
                end

                Library.Refresh = function(self, Theme, Color)
                    if Theme == nil then
                        for Key, Value in Preset do
                            local Utility = Themes.Utility[Key]

                            if not Utility then
                                continue
                            end

                            for Property, Data in Utility do
                                for _, Object in Data do
                                    if not Object or not Object.Parent then
                                        continue
                                    end

                                    if Object:IsA("UIGradient") then
                                        local Map = Themes.GradientKeypoints[Object]

                                        if not Map then
                                            continue
                                        end

                                        local Constructor = {}
                                        local Changed = false

                                        for Index, Keypoint in Object.Color.Keypoints do
                                            local Mapped = Map[Index]
                                            local MappedColor = Mapped and Preset[Mapped]

                                            if MappedColor then
                                                Constructor[Index] = {Time = Keypoint.Time, Value = MappedColor}
                                                Changed = true
                                            else
                                                Constructor[Index] = {Time = Keypoint.Time, Value = Keypoint.Value}
                                            end
                                        end

                                        if Changed then
                                            Object.Color = self:ConstructGradient(Constructor)
                                        end
                                    elseif typeof(Object[Property]) == "Color3" then
                                        Object[Property] = Value
                                    end
                                end
                            end
                        end

                        self:RefreshChangingTheme()
                        self:RefreshMenuTitle()

                        return
                    end

                    local Utility = Themes.Utility[Theme]

                    if not Utility or not Color or Preset[Theme] == nil then
                        return
                    end

                    local OldColor = Preset[Theme]

                    for Property, Data in Utility do
                        for _, Object in Data do
                            if not Object or not Object.Parent then
                                continue
                            end

                            if Object:IsA("UIGradient") then
                                local Map = Themes.GradientKeypoints[Object]

                                if not Map then
                                    continue
                                end

                                local Constructor = {}
                                local Changed = false

                                for Index, Keypoint in Object.Color.Keypoints do
                                    if Map[Index] == Theme then
                                        Constructor[Index] = {Time = Keypoint.Time, Value = Color}
                                        Changed = true
                                    else
                                        Constructor[Index] = {Time = Keypoint.Time, Value = Keypoint.Value}
                                    end
                                end

                                if Changed then
                                    Object.Color = self:ConstructGradient(Constructor)
                                end
                            elseif typeof(Object[Property]) == "Color3" and self:ColorsEqual(Object[Property], OldColor) then
                                Object[Property] = Color
                            end
                        end
                    end

                    Preset[Theme] = Color

                    if Theme == "Accent" then
                        self:RefreshSelectedOptions()
                    end

                    if Theme == "Accent" or Theme == "TextColor" or Theme == "Unselected" then
                        self:RefreshChangingTheme()
                    end

                    if Theme == "Accent" or Theme == "TextColor" then
                        self:RefreshMenuTitle()
                    end
                end

                Library.NextFlag = function(self)
                    self.FlagCount += 1
                    local String = "Flag "..tostring(self.FlagCount)

                    return String
                end
            end

            do
                Library.Thread = function(self, Function)
                    local Thread = coroutine.create(Function)

                    coroutine.wrap(function()
                        coroutine.resume(Thread)
                    end)()

                    table.insert(self.Threads, Thread)

                    return Thread
                end

                Library.SafeCall = function(self, Function, ...)
                    local Arguments = { ... }
                    local Success, Result = pcall(Function, table.unpack(Arguments))

                    if not Success then
                        self:Notify({Text = tostring(Result or "An unknown error occurred")})

                        return false
                    end

                    return Success
                end

                Library.Connect = function(self, Signal, Callback)
                    local ConnectionInfo = {
                        Event = Signal,
                        Callback = Callback,
                        Connection,
                    }

                    Library:Thread(function()
                        ConnectionInfo.Connection = Signal:Connect(Callback)
                    end)

                    table.insert(self.Connections, ConnectionInfo)

                    return ConnectionInfo
                end

                Library.UpdateAnimatedColorpickers = function(self, dt)
                    if #self.AnimatedColorpickers == 0 then
                        return
                    end

                    self.ColorpickerAnimDelta += dt

                    if self.ColorpickerAnimDelta < 1 / 60 then
                        return
                    end

                    self.ColorpickerAnimDelta -= 1 / 60

                    local Now = tick()

                    for Index = #self.AnimatedColorpickers, 1, -1 do
                        local Cfg = self.AnimatedColorpickers[Index]
                        local State = Cfg.AnimState

                        if not State then
                            continue
                        end

                        local Flag = Cfg.Flag
                        local Speed = FlagsCache[Flag .. "_AnimationSpeed"] or 50
                        local AnimSpeed = Speed / 100
                        local Percentage = Now * AnimSpeed - math.floor(Now * AnimSpeed)

                        local Rainbow = FlagsCache[Flag .. "_Rainbow"] == true
                        local AlphaCycle = FlagsCache[Flag .. "_AlphaEnabled"] == true

                        if AlphaCycle then
                            if Cfg.BaseAlpha == nil then
                                Cfg.BaseAlpha = State.a
                            end
                        elseif Cfg.BaseAlpha ~= nil then
                            local Base = Cfg.BaseAlpha
                            Cfg.BaseAlpha = nil
                            Cfg.Set(nil, Base)
                        end

                        if Rainbow or AlphaCycle then
                            local Color = Rainbow and Color3.fromHSV(Percentage, State.s, State.v) or nil
                            local Alpha = AlphaCycle and (0.5 - 0.5 * math.cos(Percentage * math.pi * 2)) or nil

                            Cfg.AlphaCycling = true
                            Cfg.Set(Color, Alpha)
                            Cfg.AlphaCycling = false

                            continue
                        end

                        if FlagsCache[Flag .. "_AnimationEnabled"] ~= true then
                            continue
                        end

                        local Type = FlagsCache[Flag .. "_Animation"]
                        local Key1 = FlagsCache[Flag .. "1"]
                        local Key2 = FlagsCache[Flag .. "2"]

                        if Type == "Rainbow" then
                            Cfg.Set(Color3.fromHSV(Percentage, State.s, State.v))
                        elseif Type == "Fading" then
                            if not (Key1 and Key2) then
                                continue
                            end

                            local Fade = math.abs(math.sin(Now * (Speed / 25)))
                            Cfg.Set(Key1.Color:Lerp(Key2.Color, Fade), Library:Lerp(Key1.Transparency, Key2.Transparency, Fade))
                        elseif Type == "Oscillating" then
                            if not (Key1 and Key2) then
                                continue
                            end

                            local Alpha

                            if Percentage > 0.5 then
                                Alpha = math.sin((Percentage - 0.5) * math.pi)
                                Cfg.Set(Key2.Color:Lerp(Key1.Color, Alpha), Library:Lerp(Key2.Transparency, Key1.Transparency, Alpha))
                            else
                                Alpha = math.sin(Percentage * math.pi)
                                Cfg.Set(Key1.Color:Lerp(Key2.Color, Alpha), Library:Lerp(Key1.Transparency, Key2.Transparency, Alpha))
                            end
                        elseif Type == "Sawtooth" then
                            if not (Key1 and Key2) then
                                continue
                            end

                            Cfg.Set(Key1.Color:Lerp(Key2.Color, Percentage), Library:Lerp(Key1.Transparency, Key2.Transparency, Percentage))
                        elseif Type == "Strobe" then
                            if not (Key1 and Key2) then
                                continue
                            end

                            if Percentage > 0.5 then
                                Cfg.Set(Key2.Color, Key2.Transparency)
                            else
                                Cfg.Set(Key1.Color, Key1.Transparency)
                            end
                        end
                    end
                end

                if not Library.ColorpickerAnimConnected then
                    Library.ColorpickerAnimConnected = true

                    Library:Connect(Services.RunService.RenderStepped, function(dt)
                        Library:UpdateAnimatedColorpickers(dt)
                    end)
                end

                Library.Unload = function(self)
                    repeat task.wait() until #self.Notifications == 0

                    if self.GlobalChatClient and self.GlobalChatClient.Stop then
                        self.GlobalChatClient:Stop()
                    end

                    for Index, Value in self.Connections do
                        if Value.Connection then
                            Value.Connection:Disconnect()
                        end
                    end

                    for Index, Value in self.Threads do
                        coroutine.close(Value)
                    end

                    if self.Previews then
                        for _, Preview in self.Previews do
                            if Preview.DestroySkeletonDrawings then
                                Preview.DestroySkeletonDrawings()
                            end

                            if Preview.StopViewing then
                                Preview:StopViewing()
                            end
                        end

                        table.clear(self.Previews)
                    end

                    for _,Instance in self.Bin do
                        Instance:Destroy()
                    end

                    table.clear(self.AnimatedColorpickers)

                    South_Bronx:Unload()

                    Library = nil
                    getgenv().SableLibrary = nil
                end
            end
        end

        do
            Library.SetMenuVisible = function(self, Bool, SyncSides)
                Bool = Bool ~= false

                if SyncSides == nil then
                    SyncSides = true
                end

                if self.Open == Bool then
                    return
                end

                if Bool then
                    Library:EnableInputChanged()
                    Library.Items.Instance.Enabled = true
                    Library.Elements.Instance.Enabled = true
                else
                    Library:DisableInputChanged()
                    Library.Items.Instance.Enabled = false
                    Library.Elements.Instance.Enabled = false
                end

                self.Open = Bool
                self.Items.Menu.Instance.Visible = Bool

                if SyncSides then
                    Library:SyncSideWindowsVisible(self, Bool)
                elseif Bool then
                    task.defer(function()
                        Library:UpdateSidePanels(self, true)
                    end)
                end
            end

            Library.SyncSideWindowsVisible = function(self, Window, Bool)
                if type(Window) ~= "table" or Window.Items == nil then
                    Bool = Window
                    Window = self
                end

                Window = Window or Library.Window
                Bool = Bool ~= false

                if not Window then
                    return
                end

                if ConfigFlags and ConfigFlags["Chat Box"] then
                    ConfigFlags["Chat Box"](Bool)
                elseif type(Window.ChatBox) == "table" and Window.ChatBox.SetVisible then
                    Window.ChatBox.SetVisible(Bool)
                end

                if ConfigFlags and ConfigFlags["ESP Preview"] then
                    ConfigFlags["ESP Preview"](Bool)
                elseif type(Window.PreviewWindow) == "table" and Window.PreviewWindow.SetVisible then
                    Window.PreviewWindow.SetVisible(Bool)
                end

                if Bool then
                    task.defer(function()
                        Library:UpdateSidePanels(Window, true)
                    end)
                end
            end

            Library.EnableInputChanged = function(self)
                for _,Info in self.Connections do
                    if Info.Event == Services.UserInputService.InputChanged then
                        if not Info.Connection then
                            Info.Connection = Info.Event:Connect(Info.Callback)
                        end
                    end
                end
            end

            Library.DisableInputChanged = function(self)
                for _, Info in self.Connections do
                    if Info.Event == Services.UserInputService.InputChanged and Info.Connection then
                        Info.Connection:Disconnect()
                        Info.Connection = nil
                    end
                end
            end

            Library.FormatMenuTitle = function(self)
                local Ar, Ag, Ab = self:Color3ToRGB(Preset.Accent)
                local Tr, Tg, Tb = self:Color3ToRGB(Preset.TextColor)

                return string.format(
                    '<font color="rgb(%d, %d, %d)"><u>Sa</u></font><font color="rgb(%d, %d, %d)">ble</font>',
                    Ar, Ag, Ab, Tr, Tg, Tb
                )
            end

            Library.RefreshMenuTitle = function(self)
                local Window = self.Window or Library.Window or self
                local Formatted = Library:FormatMenuTitle()
                local Title = Window and Window.Items and Window.Items.Title

                if Title and Title.Instance then
                    Title.Instance.RichText = true
                    Title.Instance.Text = Formatted
                end

                local WatermarkTitle = Window and Window.Items and (Window.Items.WatermarkTitle or Window.Items.ScriptTitle)
                if WatermarkTitle and WatermarkTitle.Instance then
                    WatermarkTitle.Instance.RichText = true
                    WatermarkTitle.Instance.Text = Formatted
                end
            end

            Library.SetWatermarkVisibility = function(self, Bool)
                local Visible = Bool ~= false
                self.WatermarkVisible = Visible

                local Window = (self.Items and self.Items.Watermark and self) or self.Window or Library.Window
                if Window then
                    Window.WatermarkVisible = Visible
                end

                local Watermark = (Window and Window.Items and Window.Items.Watermark) or (self.Items and self.Items.Watermark)
                if Watermark and Watermark.Instance then
                    local HudVisible = Window == nil or Window.HudVisible ~= false
                    Watermark.Instance.Visible = Visible and HudVisible
                end
            end

            Library.SetKeybindListVisibility = function(self, Bool)
                local Visible = Bool ~= false
                self.KeybindListVisible = Visible

                local Window = (self.Items and self.Items.KeybindList and self) or self.Window or Library.Window
                if Window then
                    Window.KeybindListVisible = Visible
                    Window.KbListSignature = nil
                end

                if Library.LerpKeybinds then
                    Library:LerpKeybinds()
                end
            end

            Library.SetHudVisible = function(self, Bool)
                Bool = Bool ~= false

                local Window = (self.Items and self.Items.Watermark and self) or self.Window or Library.Window or self
                if type(Window) ~= "table" then
                    return
                end

                if Window.HudVisible == Bool then
                    return
                end

                Window.HudVisible = Bool
                Window.KbListSignature = nil

                local Watermark = Window.Items and Window.Items.Watermark
                if Watermark and Watermark.Instance then
                    Watermark.Instance.Visible = Bool and Window.WatermarkVisible ~= false
                end

                if Library.LerpKeybinds then
                    Library:LerpKeybinds()
                elseif Window.Items and Window.Items.KeybindList and Window.Items.KeybindList.Instance then
                    Window.Items.KeybindList.Instance.Visible = Bool and Window.KeybindListVisible ~= false
                end

                if Window.HudBindKeypicker then
                    local Picker = Window.HudBindKeypicker
                    Picker.Active = Bool

                    if Picker.KeybindListElement then
                        local HasKey = Picker.Key ~= nil and Picker.Key ~= "None" and tostring(Picker.Key) ~= "None"
                        Picker.KeybindListElement.SetEnabled(HasKey and (Picker.AlwaysShowInList or Picker.Mode == "Always" or Bool))
                    end

                    local HudBindData = FlagsCache["HUD Bind"]
                    if type(HudBindData) == "table" then
                        HudBindData.Active = Bool
                        FlagsCache["HUD Bind"] = HudBindData
                    end
                end
            end

            Library.SetWatermarkText = function(self, Text)
                local Window = (self.Items and (self.Items.WatermarkTitle or self.Items.ScriptTitle) and self) or self.Window or Library.Window
                local WatermarkTitle = Window and Window.Items and (Window.Items.WatermarkTitle or Window.Items.ScriptTitle)
                if not (WatermarkTitle and WatermarkTitle.Instance) then
                    return
                end

                if Text == nil or Text == "" then
                    WatermarkTitle.Instance.RichText = true
                    WatermarkTitle.Instance.Text = Library:FormatMenuTitle()
                else
                    WatermarkTitle.Instance.RichText = false
                    WatermarkTitle.Instance.Text = tostring(Text)
                end
            end

            Library.SetMenuName = function(self, Name)
                Name = tostring(Name or "")
                if Name == "" then
                    Name = self.MenuName or "Sable"
                end

                self.Name = Name

                self:RefreshMenuTitle()

                if self.NameLabels then
                    for _, Label in self.NameLabels do
                        if Label and Label.Instance then
                            Label.Instance.Text = Name
                        end
                    end
                end
            end

            Library.CheckPriority = function(self)
                local Order = self.PageCount
                local Items = self.Items

                if not Items or not Items.Left or not Items.Right then
                    return
                end

                if Order == 1 then
                    Items.Left.Instance.Visible = false
                    Items.Right.Instance.Visible = true
                else
                    Items.Left.Instance.Visible = true
                    Items.Right.Instance.Visible = true
                end
            end

            Library.UpdateSlidingIndicator = function(_, Indicator, Button, Immediate)
                if not (Indicator and Indicator.Instance and Button and Button.Instance) then
                    return
                end

                local Holder = Indicator.Instance.Parent
                local Target = Button.Instance
                if not Holder then
                    return
                end

                if Target.AbsoluteSize.X <= 0 or Target.AbsoluteSize.Y <= 0 then
                    task.defer(function()
                        Library.UpdateSlidingIndicator(nil, Indicator, Button, true)
                    end)

                    return
                end

                local GuiScale = Library:GetGuiScale(Holder)
                local RelX = (Target.AbsolutePosition.X - Holder.AbsolutePosition.X) / GuiScale
                local RelY = (Target.AbsolutePosition.Y - Holder.AbsolutePosition.Y) / GuiScale
                local Props = {
                    Position = Offset(RelX, RelY),
                    Size = Offset(Target.AbsoluteSize.X / GuiScale, Target.AbsoluteSize.Y / GuiScale),
                    BackgroundTransparency = 0,
                }

                Indicator.SlideTarget = Props

                if Indicator.SlideTween then
                    Indicator.SlideTween:Cancel()
                    Indicator.SlideTween = nil
                end

                local Snap = Immediate or Indicator.Instance.AbsoluteSize.X <= 0 or Indicator.Instance.BackgroundTransparency >= 1
                if Snap then
                    Indicator.Instance.Position = Props.Position
                    Indicator.Instance.Size = Props.Size
                    Indicator.Instance.BackgroundTransparency = 0
                else
                    local Tween = Indicator:Tween(Props)
                    Indicator.SlideTween = Tween
                    if Tween then
                        Tween.Completed:Connect(function()
                            if Indicator.SlideTween == Tween then
                                Indicator.SlideTween = nil
                            end
                        end)
                    end
                end
            end

            Library.BindSlidingIndicator = function(_, Window, IndicatorKey, ConnKey, Button, Immediate)
                if not (Window and Window.Items and Button and Button.Instance) then
                    return
                end

                local Indicator = Window.Items[IndicatorKey]
                if not Indicator then
                    return
                end

                Library.UpdateSlidingIndicator(nil, Indicator, Button, Immediate)

                if Window[ConnKey] then
                    Window[ConnKey]:Disconnect()
                    Window[ConnKey] = nil
                end

                local Connections = {}
                local Refresh = function()
                    local Target = Indicator.SlideTarget
                    if Target then
                        local Holder = Indicator.Instance.Parent
                        if Holder and Button.Instance.AbsoluteSize.X > 0 then
                            local RelX = Button.Instance.AbsolutePosition.X - Holder.AbsolutePosition.X
                            local RelY = Button.Instance.AbsolutePosition.Y - Holder.AbsolutePosition.Y
                            local SizeX = Button.Instance.AbsoluteSize.X
                            local SizeY = Button.Instance.AbsoluteSize.Y
                            if math.abs(Target.Position.X.Offset - RelX) < 0.5
                                and math.abs(Target.Position.Y.Offset - RelY) < 0.5
                                and math.abs(Target.Size.X.Offset - SizeX) < 0.5
                                and math.abs(Target.Size.Y.Offset - SizeY) < 0.5 then
                                return
                            end
                        end
                    end

                    Library.UpdateSlidingIndicator(nil, Indicator, Button, true)
                end

                table.insert(Connections, Button.Instance:GetPropertyChangedSignal("AbsoluteSize"):Connect(Refresh))
                table.insert(Connections, Button.Instance:GetPropertyChangedSignal("AbsolutePosition"):Connect(Refresh))

                Window[ConnKey] = {
                    Disconnect = function()
                        for _, Connection in Connections do
                            Connection:Disconnect()
                        end
                    end,
                }
            end

            Library.SetTabButtonVisual = function(self, Bool, Immediate)
                local Items = self.Items
                if not (Items and Items.Button) then
                    return
                end

                self.TabSelected = Bool == true

                if Immediate == nil then
                    Immediate = Library.LoadingConfig == true
                end

                local Apply = function(Object, Props)
                    if Immediate then
                        for Key, Value in Props do
                            Object.Instance[Key] = Value
                        end
                    else
                        Object:Tween(Props)
                    end
                end

                Apply(Items.Icon, {ImageColor3 = self.TabSelected and Preset["Accent"] or Preset["Unselected"]})
                Apply(Items.Title, {TextColor3 = self.TabSelected and Preset["TextColor"] or Preset["Unselected"]})

                if Items.IconGradient and Items.IconGradient.Instance then
                    Items.IconGradient.Instance.Enabled = self.TabSelected
                end
            end

            Library.AnimatePageContentOpen = function(self)
                local Items = self.Items
                if not Items then
                    return
                end

                self.ContentOpenGen = (self.ContentOpenGen or 0) + 1
                local Generation = self.ContentOpenGen

                if self.ContentOpenTweens then
                    for _, Tween in self.ContentOpenTweens do
                        if Tween then
                            Tween:Cancel()
                        end
                    end
                end

                self.ContentOpenTweens = {}
                Items.ColumnPaddings = Items.ColumnPaddings or {}

                local Count = self.Columns or #self.Members or 0
                for Index = 1, Count do
                    local Column = Items[tostring(Index)]
                    if not (Column and Column.Instance) then
                        continue
                    end

                    local Padding = Items.ColumnPaddings[Index]
                    if not Padding then
                        Padding = Library:Create("UIPadding", { Parent = Column.Instance , PaddingTop = UDim.new(0, 0) })
                        Items.ColumnPaddings[Index] = Padding
                    end

                    if Padding.OpenTween then
                        Padding.OpenTween:Cancel()
                        Padding.OpenTween = nil
                    end

                    Padding.Instance.PaddingTop = UDim.new(0, -10)
                    local Tween = Padding:Tween({PaddingTop = UDim.new(0, 0)})
                    Padding.OpenTween = Tween
                    table.insert(self.ContentOpenTweens, Tween)

                    if Tween then
                        Tween.Completed:Connect(function()
                            if self.ContentOpenGen ~= Generation then
                                return
                            end

                            if Padding.OpenTween == Tween then
                                Padding.OpenTween = nil
                            end
                        end)
                    end
                end
            end

            Library.ResetPageContentOpen = function(self)
                self.ContentOpenGen = (self.ContentOpenGen or 0) + 1

                if self.ContentOpenTweens then
                    for _, Tween in self.ContentOpenTweens do
                        if Tween then
                            Tween:Cancel()
                        end
                    end
                end

                self.ContentOpenTweens = {}

                local Items = self.Items
                local Paddings = Items and Items.ColumnPaddings
                if not Paddings then
                    return
                end

                for _, Padding in Paddings do
                    if Padding.OpenTween then
                        Padding.OpenTween:Cancel()
                        Padding.OpenTween = nil
                    end

                    if Padding.Instance then
                        Padding.Instance.PaddingTop = UDim.new(0, 0)
                    end
                end
            end

            Library.SetPageContentVisible = function(self, Bool)
                self.Active = Bool

                for _, Member in self.Members or {} do
                    Member.Visible = Bool
                end

                if Bool then
                    self:AnimatePageContentOpen()

                    for _, Slider in self.Sliders or {} do
                        if Slider.AnimateAccent then
                            Slider.AnimateAccent()
                        end
                    end
                else
                    self:ResetPageContentOpen()
                end
            end

            Library.OpenTab = function(self)
                local Window = self.Window or Library.Window
                local OldTab = Window.TabInfo

                if OldTab == self then
                    return
                end

                local FirstTab = OldTab == nil

                if OldTab then
                    OldTab:SetTabButtonVisual(false)

                    if #OldTab.Pages > 0 then
                        for _, Page in OldTab.Pages do
                            Page.Items.Button.Instance.Visible = false
                        end

                        if OldTab.PageInfo then
                            OldTab.PageInfo:SetPageContentVisible(false)
                        end
                    else
                        OldTab:SetPageContentVisible(false)
                    end
                end

                self:SetTabButtonVisual(true)
                Window.TabInfo = self
                Library.BindSlidingIndicator(nil, Window, "TabSelectedIndicator", "TabIndicatorConn", self.Items.Button, FirstTab)

                local HasPages = #self.Pages > 0
                Window.Items.Bottom.Instance.Visible = HasPages

                if HasPages then
                    local Current = self.PageInfo or self.Pages[1]
                    self.PageInfo = Current

                    for _, Page in self.Pages do
                        Page.Items.Button.Instance.Visible = true
                        Page:SetTabButtonVisual(Page == Current, true)
                    end

                    Library.BindSlidingIndicator(nil, Window, "PageSelectedIndicator", "PageIndicatorConn", Current.Items.Button, true)
                    Current:SetPageContentVisible(true)
                else
                    self:SetPageContentVisible(true)
                end
            end

            Library.OpenPage = function(self)
                local Tab = rawget(self, "ParentTab")
                if not Tab then
                    return self:OpenTab()
                end

                local Window = Tab.Window or Library.Window
                if Window.TabInfo ~= Tab then
                    Tab.PageInfo = self
                    return Tab:OpenTab()
                end

                local OldPage = Tab.PageInfo
                if OldPage == self and self.Active then
                    return
                end

                local FirstPage = OldPage == nil

                if OldPage and OldPage ~= self then
                    OldPage:SetTabButtonVisual(false)
                    OldPage:SetPageContentVisible(false)
                end

                Tab.PageInfo = self
                self:SetTabButtonVisual(true)
                Library.BindSlidingIndicator(nil, Window, "PageSelectedIndicator", "PageIndicatorConn", self.Items.Button, FirstPage)
                self:SetPageContentVisible(true)
            end

            Library:RegisterThemeRefresh(function()
                local Window = Library.Window

                if not (Window and Window.Tabs) then
                    return
                end

                for _, Entry in Window.Tabs do
                    if not (Entry.Items and Entry.Items.Button and Entry.Items.Button.Instance and Entry.Items.Button.Instance.Parent) then
                        continue
                    end

                    local ParentTab = rawget(Entry, "ParentTab")
                    local Selected

                    if ParentTab then
                        Selected = Window.TabInfo == ParentTab and ParentTab.PageInfo == Entry
                    else
                        Selected = Window.TabInfo == Entry
                    end

                    Entry:SetTabButtonVisual(Selected == true, true)
                end
            end)

            Library.CreateElements = function(self, Data)
                Data = Data or {}

                local Cfg = {
                    Parent = Data.Parent or self.Instance or self.Items and self.Items.Holder,
                    Position = Data.Position or UDim2.new(0, 10, 0, 0),
                    Size = Data.Size or UDim2.new(1, -20, 0, 0),

                    Items = {},
                    DataElements = {},
                    Padding = Data.Padding or UDim.new(0, 6),
                    PaddingTop = Data.PaddingTop,
                    PaddingBottom = Data.PaddingBottom,
                    PaddingRight = Data.PaddingRight,
                    PaddingLeft = Data.PaddingLeft,
                    Scrolling = Data.Scrolling == true,
                    ScrollBarThickness = Data.ScrollBarThickness,
                }

                local Items = Cfg.Items; do
                    local Parent = Cfg.Parent or self.Instance

                    if Cfg.Scrolling then
                        local Thickness = Cfg.ScrollBarThickness or 0
                        local ScrollColor = Thickness > 0 and Preset.Accent or Preset.OtherBackgrounds

                        Items.Elements = Library:Create("ScrollingFrame", { Parent = Parent , BackgroundTransparency = 1 , Position = Cfg.Position , Size = Cfg.Size , BorderSizePixel = 0 , Active = true , AutomaticCanvasSize = Enum.AutomaticSize.Y , CanvasSize = Pos(0, 0, 0, 0) , ScrollBarThickness = Thickness , ScrollBarImageTransparency = Thickness > 0 and 0 or 1 , ScrollBarImageColor3 = ScrollColor , Selectable = false , MidImage = "rbxassetid://92778566050288" , TopImage = "rbxassetid://92778566050288" , BottomImage = "rbxassetid://92778566050288" , ZIndex = Data.ZIndex or 1 })

                        if Thickness > 0 then
                            local ElementsZ = Data.ZIndex or 1
                            local RestingRight = (Cfg.PaddingRight and Cfg.PaddingRight.Offset) or 0

                            Items.Elements.Instance.ZIndex = ElementsZ + 1
                            Items.Backdrop = Library:Create("Frame", { Parent = Parent , Visible = true , Active = false , BackgroundTransparency = 1 , Position = Data.BackdropPosition or Pos(1, -4, 0, 20) , Size = Data.BackdropSize or Pos(0, 4, 1, -14) , BorderSizePixel = 0 , BackgroundColor3 = Preset.Outline , ZIndex = ElementsZ })

                            if not Items.UIPadding then
                                Items.UIPadding = Library:Create("UIPadding", { PaddingTop = Cfg.PaddingTop or UDim.new(0, 0) , PaddingBottom = Cfg.PaddingBottom or UDim.new(0, 0) , PaddingRight = UDim.new(0, RestingRight) , PaddingLeft = Cfg.PaddingLeft or UDim.new(0, 0) , Parent = Items.Elements.Instance })
                            end

                            Cfg.SetVisualizerTransparency = function(Transparency, Immediate)
                                local Backdrop = Items.Backdrop
                                if not Backdrop then
                                    return
                                end

                                Backdrop.Instance.Visible = true

                                if Immediate then
                                    Backdrop.Instance.BackgroundTransparency = Transparency
                                else
                                    Backdrop:Tween({BackgroundTransparency = Transparency})
                                end
                            end

                            Cfg.UpdateScrollBackdrop = function(Immediate)
                                local Elements = Items.Elements.Instance
                                local Padding = Items.UIPadding and Items.UIPadding.Instance
                                local Target = 1

                                if Elements.Visible then
                                    local ScrollVisible = Elements.AbsoluteCanvasSize.Y > Elements.AbsoluteWindowSize.Y + 1
                                    Target = ScrollVisible and 0 or 1

                                    if Padding then
                                        Padding.PaddingRight = UDim.new(0, ScrollVisible and (3 + RestingRight) or RestingRight)
                                    end
                                elseif Padding then
                                    Padding.PaddingRight = UDim.new(0, RestingRight)
                                end

                                Cfg.SetVisualizerTransparency(Target, Immediate)
                            end

                            Library:Connect(Items.Elements.Instance:GetPropertyChangedSignal("AbsoluteCanvasSize"), function()
                                Cfg.UpdateScrollBackdrop()
                            end)
                            Library:Connect(Items.Elements.Instance:GetPropertyChangedSignal("AbsoluteWindowSize"), function()
                                Cfg.UpdateScrollBackdrop()
                            end)
                            Library:Connect(Items.Elements.Instance:GetPropertyChangedSignal("Visible"), function()
                                Cfg.UpdateScrollBackdrop()
                            end)
                            task.defer(function()
                                Cfg.UpdateScrollBackdrop(true)
                            end)
                        end
                    else
                        Items.Elements = Library:Create("Frame", { Parent = Parent , BackgroundTransparency = 1 , Position = Cfg.Position , Size = Cfg.Size , BorderSizePixel = 0 , AutomaticSize = Enum.AutomaticSize.Y })
                    end

                    Items.UIListLayout = Library:Create("UIListLayout", {Parent = Items.Elements.Instance; Padding = Cfg.Padding; SortOrder = Enum.SortOrder.LayoutOrder})

                    if not Items.UIPadding and (Cfg.PaddingTop or Cfg.PaddingBottom or Cfg.PaddingRight or Cfg.PaddingLeft) then
                        Items.UIPadding = Library:Create("UIPadding", { PaddingTop = Cfg.PaddingTop or UDim.new(0, 0) , PaddingBottom = Cfg.PaddingBottom or UDim.new(0, 0) , PaddingRight = Cfg.PaddingRight or UDim.new(0, 0) , PaddingLeft = Cfg.PaddingLeft or UDim.new(0, 0) , Parent = Items.Elements.Instance })
                    end
                end

                Cfg.SetVisible = function(Bool)
                    Items.Elements.Instance.Visible = Bool

                    if Items.Backdrop then
                        if Cfg.UpdateScrollBackdrop then
                            Cfg.UpdateScrollBackdrop(not Bool)
                        end
                    end
                end

                return setmetatable(Cfg, Library)
            end

            Library.SetupElement = function(self, Default, Extra)
                if self.Set and self.Flag then
                    ConfigFlags[self.Flag] = self.Set
                    self.Set(Default)
                end

                if self.Items.Object and self.Names and self.Elements and not self.NoSeperator then
                    local Parent = self.Elements[#self.Elements]
                    local Name = self.Text or (self.Items.Text and self.Items.Text.Instance and self.Items.Text.Instance.Text)

                    if self.Type == "Label" then
                        Name = nil
                    end

                    table.insert(self.Names, Name or "")
                    table.insert(self.Elements, self.Items.Object)

                    if self.SearchElements then
                        table.insert(self.SearchElements, self)
                    end
                end

                if self.Type ~= "Label" and self.DataElements and self.IsHovering then
                    table.insert(self.DataElements, self.IsHovering)
                end

                if not self.SetVisible and self.Items and self.Items.Object and self.Items.Object.Instance then
                    local Element = self

                    self.SetVisible = function(_, Bool)
                        Element.Items.Object.Instance.Visible = Bool ~= false
                    end
                end
            end

            Library.UpdateSlider = function(self, Input)
                local Items = self.Items
                local Holder = Items.SliderHolder.Instance

                local Size = (Input.Position.X - Holder.AbsolutePosition.X) / Holder.AbsoluteSize.X
                local Value = ((self.Max - self.Min) * Size) + self.Min

                self.Set(Value)
            end

            Library.UpdateOptionsHolderSize = function(self)
                local Holder = self.Items.OptionsHolder.Instance
                local ContentWrap = self.Items.DropdownContents or self.Items.DropdownContent or self.Items.ListOutline
                local Content = ContentWrap and ContentWrap.Instance
                local MaxOptions = self.MaxOptions or 8

                local TotalCount = #self.OptionInstances
                local OptionCount = TotalCount

                if self.Search and not self.LockContentSize then
                    OptionCount = 0

                    for _, Option in self.OptionInstances do
                        if not Option.Hidden then
                            OptionCount += 1
                        end
                    end
                end

                local ScrollOrNah = self.Scrolling or OptionCount >= MaxOptions

                local MaxHeight = self.Size
                if not MaxHeight then
                    local RowHeight = 18
                    local ListPadding = 10
                    local ExtraPadding = 0

                    for _, Option in self.OptionInstances do
                        local Row = Option.Option or Option.Value

                        if Row and Row.Instance.AbsoluteSize.Y > 0 then
                            RowHeight = Row.Instance.AbsoluteSize.Y
                            break
                        end
                    end

                    local Layout = Holder:FindFirstChildOfClass("UIListLayout")
                    if Layout then
                        ListPadding = Layout.Padding.Offset
                    end

                    local Pad = Holder:FindFirstChildOfClass("UIPadding")
                    if Pad then
                        ExtraPadding = Pad.PaddingTop.Offset + Pad.PaddingBottom.Offset
                    end

                    local Count = math.min(math.max(OptionCount, 1), MaxOptions)
                    MaxHeight = (Count * RowHeight) + (math.max(Count - 1, 0) * ListPadding) + ExtraPadding
                end

                local ContentPad = 0
                if Content then
                    local Pad = Content:FindFirstChildOfClass("UIPadding")
                    if Pad then
                        ContentPad = Pad.PaddingTop.Offset + Pad.PaddingBottom.Offset
                    end
                end

                if ScrollOrNah then
                    Holder.Size = UDim2.new(1, -10, 0, MaxHeight)
                    Holder.AutomaticSize = Enum.AutomaticSize.None
                    Holder.ScrollingEnabled = true

                    if Content then
                        Content.AutomaticSize = Enum.AutomaticSize.None
                        Content.Size = UDim2.new(1, 0, 0, MaxHeight + ContentPad)
                    end
                else
                    Holder.Size = UDim2.new(1, -10, 0, 0)
                    Holder.AutomaticSize = Enum.AutomaticSize.Y
                    Holder.ScrollingEnabled = false
                    Holder.CanvasPosition = Vector2.zero

                    if Content then
                        Content.AutomaticSize = Enum.AutomaticSize.Y
                        Content.Size = UDim2.new(1, 0, 0, 0)
                    end
                end

                if self.Open and self.MatchHolderSize then
                    task.defer(function()

                        if self.Open and not self.Tweening then
                            self.MatchHolderSize()
                        end
                    end)
                end
            end

            Library.RefreshList = function(self, Options)
                local Normalized = {}

                for _, Option in Options do
                    if type(Option) == "table" then
                        Normalized[#Normalized + 1] = Option.Text or Option.Name or tostring(Option)
                    else
                        Normalized[#Normalized + 1] = Option
                    end
                end

                self.Options = Options
                self:RefreshDropdown(Normalized)

                if self.Search and self.ResetFilter then
                    self.ResetFilter()
                end
            end

            Library.RenderDropdownOption = function(self, Text)
                local Items = {}
                local Label = tostring(Text or "")

                Items.Value = Library:Create("TextLabel",{FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal); TextColor3 = Preset["Unselected"]; Text = Label; Parent = self.Items.OptionsHolder.Instance; AnchorPoint = Vec(0, 0.5); Position = Pos(0, 13, 0.5, -2); BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; TextSize = 16; Active = true})
                Items.UIPadding = Library:Create("UIPadding",{Parent = Items.Value.Instance; PaddingTop = UDim.new(0, 2); PaddingLeft = UDim.new(0, -1)})

                Items.Option = Items.Value
                Items.Main = Items.Value
                Items.Hovered = false
                Items.Hidden = false

                local Selected = function()
                    local Value = Flags[self.Flag]:Get()

                    if type(Value) == "table" then
                        return table.find(Value, Label) ~= nil
                    end

                    return Label == Value
                end

                local GetTextColor = function(Enabled)
                    if Enabled then
                        return Preset["Accent"]
                    elseif Items.Hovered then
                        return Preset["TextColor"]
                    end

                    return Preset["Unselected"]
                end

                Items.UpdateTextColor = function(Enabled, Immediate)
                    if Enabled == nil then
                        Enabled = Selected()
                    end

                    local Color = GetTextColor(Enabled)
                    Library:SetOptionAccent(Items.Value.Instance, Enabled == true, Immediate)

                    if Immediate then
                        Items.Value.Instance.TextColor3 = Color
                    else
                        Items.Value:Tween({TextColor3 = Color})
                    end
                end

                Items.UpdateVisual = function(Enabled, Immediate)
                    if Enabled == nil then
                        Enabled = Selected()
                    end

                    Items.UpdateTextColor(not not Enabled, Immediate)
                end

                Items.Value:OnPropertyChange("AbsoluteSize", function()
                    Items.Value.Instance.Visible = math.floor(Items.Value.Instance.AbsoluteSize.Y) > 0
                end)

                Items.HasPoint = function(Position)
                    local Instance = Items.Value.Instance

                    if Items.Hidden or not Instance.Visible then
                        return false
                    end

                    local Origin = Instance.AbsolutePosition
                    local Size = Instance.AbsoluteSize
                    local Padding = Items.UIPadding.Instance

                    local Top = Origin.Y + Padding.PaddingTop.Offset
                    local Bottom = Origin.Y + Size.Y - Padding.PaddingBottom.Offset

                    return Position.X >= Origin.X and Position.X <= Origin.X + Size.X
                        and Position.Y >= Top and Position.Y < Bottom
                end

                Items.SetHovered = function(Hovered)
                    if Items.Hovered == Hovered then
                        return
                    end

                    Items.Hovered = Hovered
                    Items.UpdateTextColor()
                end

                table.insert(self.OptionInstances, Items)

                return Items
            end

            Library.SetOptionAccent = function(self, Instance, Selected, Immediate)
                if Selected then
                    self.AccentTextInstances[Instance] = true

                    if Immediate then
                        Instance.TextColor3 = Preset.Accent
                    end
                else
                    self.AccentTextInstances[Instance] = nil

                    if Immediate then
                        Instance.TextColor3 = Preset.Unselected
                    end
                end
            end

            Library.RefreshSelectedOptions = function(self)
                local Accent = Preset.Accent

                for Instance in self.AccentTextInstances do
                    if Instance and Instance.Parent then
                        Instance.TextColor3 = Accent
                    end
                end

                Library:RefreshMenuTitle()
            end

            Library.RefreshDropdown = function(self, Options)
                local Items = self.Items

                for _, Option in self.OptionInstances do
                    Option.Option.Instance:Destroy()
                end

                self.OptionInstances = {}

                for _, Option in Options do
                    local Object = self:RenderDropdownOption(Option)
                    local Button = Object.Option
                    local Text = Object.Main.Instance.Text

                    Button:OnClick(function()
                        if not Object.HasPoint(Vector2.new(Mouse.X, Mouse.Y)) then
                            return
                        end

                        if self.Multi then
                            local Selected = table.find(self.MultiItems, Text)

                            if Selected then
                                table.remove(self.MultiItems, Selected)
                            else
                                table.insert(self.MultiItems, Text)
                            end

                            self.Set(self.MultiItems)
                        else
                            local Current = Flags[self.Flag]:Get()

                            if self.Deselect and Current == Text then
                                self.Set(nil)
                            else
                                self.Set(Text)
                            end
                        end
                    end)
                end

                self:UpdateOptionsHolderSize()
            end

            Library.NewKey = function(self)
                if self.Binding then
                    return
                end

                if self.Open and self.SetVisible then
                    self.SetVisible(false)
                end

                task.wait()

                local Items = self.Items
                local BindingText = "[...]"

                if Items.Value and Items.Value.Instance then
                    Items.Value.Instance.Text = BindingText
                    Items.Value:Tween({TextColor3 = Preset.Accent})
                end

                self.Binding = Library:Connect(Services.UserInputService.InputBegan, function(Input)
                    self.Set(Input.KeyCode ~= Enum.KeyCode.Unknown and Input.KeyCode or Input.UserInputType)

                    self.Binding.Connection:Disconnect()
                    self.Binding = nil

                    if Items.Value and Items.Value.Instance then
                        Items.Value:Tween({TextColor3 = Preset.Unselected})
                    end
                end)
            end

            Library.BuildColorpickerPopup = function(self, Cfg)
                if Cfg.PopupWorking then
                    return
                end

                Cfg.PopupWorking = true
                Cfg.DraggingSat = false
                Cfg.DraggingHue = false
                Cfg.DraggingAlpha = false

                local Items = Cfg.Items
                local Colorpicker = setmetatable(Cfg, Library)
                local FullSize = UDim2.fromOffset(326, 317)

                Items.ColorpickerHolder = Library:Create("TextButton",{Visible = false; ClipsDescendants = true; Parent = Library.Other.Instance; Position = Pos(0, 112, 0, 277); Size = Pos(0, 326, 0, 0); ZIndex = 100; BorderSizePixel = 0; BackgroundTransparency = 1; Text = ""; AutoButtonColor = false; Active = true})
                :Reparent(Library.Elements.Instance)
                Items.Outline = Library:Create("Frame",{ClipsDescendants = true; Active = true; Parent = Items.ColorpickerHolder.Instance; Size = Pos(0, 326, 0, 317); BorderSizePixel = 0; BackgroundColor3 = Preset.OtherBackgrounds})
                Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 12); TopRightRadius = UDim.new(0, 12); BottomRightRadius = UDim.new(0, 12); Parent = Items.Outline.Instance; BottomLeftRadius = UDim.new(0, 12)})
                Items.UIShadow = Library:Create("UIShadow",{Parent = Items.Outline.Instance; Transparency = 0.5; BlurRadius = UDim.new(0, 5)})
                Items.UIScale = Library:Create("UIScale",{Parent = Items.Outline.Instance})
                Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.Outline.Instance; Padding = UDim.new(0, 10); SortOrder = Enum.SortOrder.LayoutOrder; HorizontalFlex = Enum.UIFlexAlignment.Fill})
                Items.UIPadding = Library:Create("UIPadding",{PaddingTop = UDim.new(0, 11); PaddingBottom = UDim.new(0, 11); Parent = Items.Outline.Instance; PaddingRight = UDim.new(0, 11); PaddingLeft = UDim.new(0, 11)})
                Items.UIStroke = Library:Create("UIStroke",{Color = Preset.Inline; BorderOffset = UDim.new(0, -1); Parent = Items.Outline.Instance})
                Items.UIStroke = Library:Create("UIStroke",{Color = Preset.Inline; BorderOffset = UDim.new(0, -2); Parent = Items.Outline.Instance; Transparency = 0.7599999904632568})

                Items.Holder = Library:Create("Frame",{Parent = Items.Outline.Instance; BackgroundTransparency = 1; Size = Pos(0, 100, 0, 100); BorderSizePixel = 0})
                Items.UIFlexItem = Library:Create("UIFlexItem",{Parent = Items.Holder.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Items.UIListLayout = Library:Create("UIListLayout",{FillDirection = Enum.FillDirection.Horizontal; VerticalFlex = Enum.UIFlexAlignment.Fill; Parent = Items.Holder.Instance; Padding = UDim.new(0, 10); SortOrder = Enum.SortOrder.LayoutOrder})

                Items.SatValHolder = Library:Create("Frame",{Active = true; Parent = Items.Holder.Instance; Size = Pos(0, 0, 1, -48); BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(0, 208, 255)})
                Items.SatValBackground = Items.SatValHolder
                Items.UIFlexItem = Library:Create("UIFlexItem",{Parent = Items.SatValHolder.Instance; FlexMode = Enum.UIFlexMode.Fill})
                Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 3); TopRightRadius = UDim.new(0, 3); BottomRightRadius = UDim.new(0, 3); Parent = Items.SatValHolder.Instance; BottomLeftRadius = UDim.new(0, 3)})
                Items.SatValPickerHolder = Library:Create("Frame",{Active = true; Parent = Items.SatValHolder.Instance; BackgroundTransparency = 1; Position = Pos(0, 3, 0, 3); Size = Pos(1, -6, 1, -6); ZIndex = 100; BorderSizePixel = 0})
                Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 3); TopRightRadius = UDim.new(0, 3); BottomRightRadius = UDim.new(0, 3); Parent = Items.SatValPickerHolder.Instance; BottomLeftRadius = UDim.new(0, 3)})
                Items.SatValPicker = Library:Create("Frame",{Parent = Items.SatValPickerHolder.Instance; AnchorPoint = Vec(0.5, 0.5); BackgroundTransparency = 0.5; Position = Pos(0.5, 0, 0.5, 0); Size = Pos(0, 4, 0, 4); ZIndex = 100; BorderSizePixel = 0})
                Items.UIStroke = Library:Create("UIStroke",{Color = Preset.Inline; Parent = Items.SatValPicker.Instance; LineJoinMode = Enum.LineJoinMode.Round})
                Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(1, 0); TopRightRadius = UDim.new(1, 0); BottomRightRadius = UDim.new(1, 0); Parent = Items.SatValPicker.Instance; BottomLeftRadius = UDim.new(1, 0)})
                Items.Saturation = Library:Create("Frame",{Parent = Items.SatValHolder.Instance; Size = Pos(1, 0, 1, 0); ZIndex = 2; BorderSizePixel = 0})
                Items.UIGradient = Library:Create("UIGradient",{Rotation = 270; Transparency = NumSeq{NumKey(0, 0), NumKey(1, 1)}; Parent = Items.Saturation.Instance; Color = ColorSeq{ColorKey(0, Color3.fromRGB(0, 0, 0)), ColorKey(1, Color3.fromRGB(0, 0, 0))}})
                Items.UIStroke = Library:Create("UIStroke",{Color = Preset.Inline; BorderOffset = UDim.new(0, -1); Parent = Items.Saturation.Instance})
                Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 3); TopRightRadius = UDim.new(0, 3); BottomRightRadius = UDim.new(0, 3); Parent = Items.Saturation.Instance; BottomLeftRadius = UDim.new(0, 3)})
                Items.Value = Library:Create("Frame",{Parent = Items.SatValHolder.Instance; Size = Pos(1, 0, 1, 0); BorderSizePixel = 0})
                Items.UIGradient = Library:Create("UIGradient",{Color = ColorSeq{ColorKey(0, Color3.fromRGB(254, 254, 254)), ColorKey(1, Color3.fromRGB(254, 254, 254))}; Transparency = NumSeq{NumKey(0, 0), NumKey(1, 1)}; Parent = Items.Value.Instance})
                Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 3); TopRightRadius = UDim.new(0, 3); BottomRightRadius = UDim.new(0, 3); Parent = Items.Value.Instance; BottomLeftRadius = UDim.new(0, 3)})

                Items.HueBar = Library:Create("Frame",{Active = true; AnchorPoint = Vec(1, 0); Parent = Items.Holder.Instance; Position = Pos(1, 0, 0, 0); Size = Pos(0, 20, 1, -48); BorderSizePixel = 0})
                Items.HuePickerHolder = Items.HueBar
                Items.HuePicker = Library:Create("Frame",{Parent = Items.HueBar.Instance; AnchorPoint = Vec(0.5, 0.5); BackgroundTransparency = 0.5; Position = Pos(0.5, 0, 0.5, 0); Size = Pos(1, 2, 0, 2); ZIndex = 100; BorderSizePixel = 0})
                Items.UIStroke = Library:Create("UIStroke",{Color = Preset.Inline; Parent = Items.HuePicker.Instance; LineJoinMode = Enum.LineJoinMode.Round})
                Items.UIGradient = Library:Create("UIGradient",{Rotation = 90; Parent = Items.HueBar.Instance; Color = ColorSeq{ColorKey(0, Color3.fromRGB(255, 0, 0)), ColorKey(0.17, Color3.fromRGB(255, 255, 0)), ColorKey(0.33, Color3.fromRGB(0, 255, 0)), ColorKey(0.5, Color3.fromRGB(0, 255, 255)), ColorKey(0.67, Color3.fromRGB(0, 0, 255)), ColorKey(0.83, Color3.fromRGB(255, 0, 255)), ColorKey(1, Color3.fromRGB(255, 0, 0))}})
                Items.UIPadding = Library:Create("UIPadding",{PaddingTop = UDim.new(0, 2); PaddingBottom = UDim.new(0, 2); Parent = Items.HueBar.Instance; PaddingRight = UDim.new(0, 2); PaddingLeft = UDim.new(0, 2)})
                Items.UIStroke = Library:Create("UIStroke",{Color = Preset.Inline; BorderOffset = UDim.new(0, -1); Parent = Items.HueBar.Instance})
                Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 3); TopRightRadius = UDim.new(0, 3); BottomRightRadius = UDim.new(0, 3); Parent = Items.HueBar.Instance; BottomLeftRadius = UDim.new(0, 3)})

                Items.AlphaBar = Library:Create("Frame",{LayoutOrder = 1; Active = true; AnchorPoint = Vec(0, 1); Position = Pos(0, 0, 1, -25); Parent = Items.Outline.Instance; Size = Pos(1, 0, 0, 20); BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(16, 165, 199)})
                Items.Gradient = Library:Create("ImageLabel",{ScaleType = Enum.ScaleType.Tile; Parent = Items.AlphaBar.Instance; Image = "rbxassetid://18274452449"; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0); TileSize = Pos(0, 4, 0, 4); BorderSizePixel = 0})
                Items.AlphaChecker = Items.Gradient
                Items.AlphaPickerHolder = Items.Gradient
                Items.AlphaPicker = Library:Create("Frame",{Parent = Items.Gradient.Instance; AnchorPoint = Vec(0.5, 0.5); BackgroundTransparency = 0.5; Position = Pos(0.5, 0, 0.5, 0); Size = Pos(0, 2, 1, 2); ZIndex = 100; BorderSizePixel = 0})
                Items.UIStroke = Library:Create("UIStroke",{Color = Preset.Inline; Parent = Items.AlphaPicker.Instance; LineJoinMode = Enum.LineJoinMode.Round})
                Items.UIGradient = Library:Create("UIGradient",{Parent = Items.Gradient.Instance; Transparency = NumSeq{NumKey(0, 0), NumKey(0.5, 0.7437499761581421), NumKey(1, 1)}})
                Items.UIPadding = Library:Create("UIPadding",{PaddingTop = UDim.new(0, 1); PaddingBottom = UDim.new(0, 1); Parent = Items.AlphaBar.Instance; PaddingRight = UDim.new(0, 1); PaddingLeft = UDim.new(0, 1)})
                Items.UIStroke = Library:Create("UIStroke",{Color = Preset.Inline; BorderOffset = UDim.new(0, -1); Parent = Items.AlphaBar.Instance})
                Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 3); TopRightRadius = UDim.new(0, 3); BottomRightRadius = UDim.new(0, 3); Parent = Items.AlphaBar.Instance; BottomLeftRadius = UDim.new(0, 3)})

                Items.Object = Library:Create("TextButton",{LayoutOrder = 100; Parent = Items.Outline.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y; Text = ""; AutoButtonColor = false})
                Items.UIListLayout = Library:Create("UIListLayout",{FillDirection = Enum.FillDirection.Horizontal; HorizontalFlex = Enum.UIFlexAlignment.Fill; Parent = Items.Object.Instance; Padding = UDim.new(0, 8); SortOrder = Enum.SortOrder.LayoutOrder})
                Items.RgbaHolder = Library:Create("Frame",{Parent = Items.Object.Instance; Size = Pos(1, 0, 0, 30); BorderSizePixel = 0; BackgroundColor3 = Preset.OtherBackgrounds; Active = true})
                Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 4); TopRightRadius = UDim.new(0, 4); BottomRightRadius = UDim.new(0, 4); Parent = Items.RgbaHolder.Instance; BottomLeftRadius = UDim.new(0, 4)})
                Items.UIStroke = Library:Create("UIStroke",{Color = Preset.Inline; BorderOffset = UDim.new(0, -1); Parent = Items.RgbaHolder.Instance})
                Items.UIGradient = Library:Create("UIGradient",{Rotation = -87; Parent = Items.RgbaHolder.Instance; Color = ColorSeq{ColorKey(0, Color3.fromRGB(255, 255, 255)), ColorKey(1, Color3.fromRGB(252, 252, 252))}})
                Items.UIShadow = Library:Create("UIShadow",{Parent = Items.RgbaHolder.Instance; Transparency = 0.8600000143051147; BlurRadius = UDim.new(0, 20)})
                Items.UIStroke = Library:Create("UIStroke",{Color = Preset.Inline; BorderOffset = UDim.new(0, -2); Parent = Items.RgbaHolder.Instance; Transparency = 0.7599999904632568})
                Items.RgbaInput = Library:Create("TextBox",{FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal); TextColor3 = Preset.Unselected; Text = "255, 255, 255, 0.67"; PlaceholderColor3 = Preset.Unselected; PlaceholderText = "255, 255, 255, 1"; Parent = Items.RgbaHolder.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; TextSize = 16; ClearTextOnFocus = false; TextXAlignment = Enum.TextXAlignment.Left; ClipsDescendants = true})
                Items.UIPadding = Library:Create("UIPadding",{PaddingLeft = UDim.new(0, 10); Parent = Items.RgbaInput.Instance})
                Items.HexTextBox = Library:Create("Frame",{Parent = Items.Object.Instance; Size = Pos(1, 0, 0, 30); BorderSizePixel = 0; BackgroundColor3 = Preset.OtherBackgrounds; Active = true})
                Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 4); TopRightRadius = UDim.new(0, 4); BottomRightRadius = UDim.new(0, 4); Parent = Items.HexTextBox.Instance; BottomLeftRadius = UDim.new(0, 4)})
                Items.UIStroke = Library:Create("UIStroke",{Color = Preset.Inline; BorderOffset = UDim.new(0, -1); Parent = Items.HexTextBox.Instance})
                Items.UIGradient = Library:Create("UIGradient",{Rotation = -87; Parent = Items.HexTextBox.Instance; Color = ColorSeq{ColorKey(0, Color3.fromRGB(255, 255, 255)), ColorKey(1, Color3.fromRGB(252, 252, 252))}})
                Items.UIShadow = Library:Create("UIShadow",{Parent = Items.HexTextBox.Instance; Transparency = 0.8600000143051147; BlurRadius = UDim.new(0, 20)})
                Items.UIStroke = Library:Create("UIStroke",{Color = Preset.Inline; BorderOffset = UDim.new(0, -2); Parent = Items.HexTextBox.Instance; Transparency = 0.7599999904632568})
                Items.HexInput = Library:Create("TextBox",{FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal); TextColor3 = Preset.Unselected; Text = "#FFFFFFFF"; PlaceholderColor3 = Preset.Unselected; PlaceholderText = "#RRGGBBAA"; Parent = Items.HexTextBox.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; TextSize = 16; ClearTextOnFocus = false; TextXAlignment = Enum.TextXAlignment.Left; ClipsDescendants = true})
                Items.UIPadding = Library:Create("UIPadding",{PaddingLeft = UDim.new(0, 10); Parent = Items.HexInput.Instance})
                Items.RgbInput = Items.RgbaInput
                Items.RgbTextBoxOutline = Items.RgbaHolder
                Items.HexTextBoxOutline = Items.HexTextBox

                Items.ToggleHolder = Library:Create("Frame",{LayoutOrder = 100; Parent = Items.Outline.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y})
                Items.UIListLayout = Library:Create("UIListLayout",{FillDirection = Enum.FillDirection.Horizontal; HorizontalFlex = Enum.UIFlexAlignment.Fill; Parent = Items.ToggleHolder.Instance; Padding = UDim.new(0, 8); SortOrder = Enum.SortOrder.LayoutOrder})

                local ToggleParent = setmetatable({
                    Items = {Elements = Items.ToggleHolder},
                    Names = Cfg.Names,
                    Elements = nil,
                    SearchElements = nil,
                    DataElements = nil,
                    SeperatedElements = nil,
                    Tab = Cfg.Tab,
                    Window = Cfg.Window,
                    Section = Cfg.Section,
                    Group = Cfg.Group,
                    GearPanel = Cfg.GearPanel,
                }, Library)

                local RainbowToggle = ToggleParent:AddToggle({
                    Text = "Rainbow",
                    Flag = Cfg.Flag .. "_Rainbow",
                    Default = FlagsCache[Cfg.Flag .. "_Rainbow"] == true,
                    NoSeperator = true,
                })

                local AlphaToggle = ToggleParent:AddToggle({
                    Text = "Alpha",
                    Flag = Cfg.Flag .. "_AlphaEnabled",
                    Default = FlagsCache[Cfg.Flag .. "_AlphaEnabled"] == true,
                    NoSeperator = true,
                })

                Cfg.RainbowToggle = RainbowToggle
                Cfg.AlphaToggle = AlphaToggle

                local ConnectBox = function(TextBox, Outline, FocusKey, Apply)
                    local UpdateTextColor = function()
                        local Color = Preset.Unselected

                        if Cfg[FocusKey] then
                            Color = Preset.Accent
                        elseif Outline:Hovering() then
                            Color = Preset.TextColor
                        end

                        TextBox:Tween({TextColor3 = Color})
                    end

                    Outline:OnClick(function()
                        TextBox.Instance:CaptureFocus()
                    end)

                    Outline:OnHover(function()
                        if not Cfg[FocusKey] then
                            TextBox:Tween({TextColor3 = Preset.TextColor})
                        end
                    end, function()
                        if not Cfg[FocusKey] then
                            TextBox:Tween({TextColor3 = Preset.Unselected})
                        end
                    end)

                    TextBox.Instance.Focused:Connect(function()
                        Cfg[FocusKey] = true
                        TextBox:Tween({TextColor3 = Preset.Accent})
                    end)

                    TextBox.Instance.FocusLost:Connect(function()
                        Cfg[FocusKey] = false
                        UpdateTextColor()
                        Apply()
                    end)
                end

                ConnectBox(Items.RgbaInput, Items.RgbaHolder, "RgbFocused", function()
                    if Cfg.Updating then
                        return
                    end

                    local Valid, r, g, b, Alpha = Library:ValidateRgbString(Items.RgbaInput.Instance.Text)

                    if Valid then
                        Cfg.Set(Color3.fromRGB(r, g, b), Alpha ~= nil and Alpha or Cfg.Alpha)
                    else
                        Cfg.Set(Cfg.Color, Cfg.Alpha)
                    end
                end)

                ConnectBox(Items.HexInput, Items.HexTextBox, "HexFocused", function()
                    if Cfg.Updating then
                        return
                    end

                    local OldColor = Cfg.Color
                    local OldAlpha = Cfg.Alpha
                    local r, g, b, Transparency = Library:ConvertFromHexAlpha(Items.HexInput.Instance.Text)

                    if r and g and b then
                        local Opacity = Transparency ~= nil and (1 - Transparency) or OldAlpha
                        Cfg.Set(Color3.new(r, g, b), Opacity)
                    else
                        Cfg.Set(OldColor, OldAlpha)
                    end
                end)

                Items.ColorpickerHolder:OutsideClick(Cfg, {
                    function(ClickPosition)
                        return Items.Clicker:IsPointInside(ClickPosition)
                    end,
                    function(ClickPosition)
                        if Cfg.OutsideFunctions then
                            for _, IsHovering in Cfg.OutsideFunctions do
                                if IsHovering(ClickPosition) then
                                    return true
                                end
                            end
                        end

                        return false
                    end,
                })

                local EndDrag = function(Key, Dragging)
                    if Dragging then
                        Cfg[Key] = true
                    else
                        Cfg.DisableDragging()
                        Cfg.Callback(Cfg.Color, Cfg.Alpha)
                    end
                end

                Items.AlphaBar:OnDrag(function()
                    if Cfg.IsAlphaCycling() then
                        return
                    end

                    Cfg.UpdateColor()
                end, function(Dragging)
                    if Dragging and Cfg.IsAlphaCycling() then
                        return
                    end

                    EndDrag("DraggingAlpha", Dragging)
                end)

                Items.HueBar:OnDrag(function()
                    Cfg.UpdateColor()
                end, function(Dragging)
                    EndDrag("DraggingHue", Dragging)
                end)

                Items.SatValPickerHolder:OnDrag(function()
                    Cfg.UpdateColor()
                end, function(Dragging)
                    EndDrag("DraggingSat", Dragging)
                end)

                Cfg.Set(Cfg.Color, Cfg.Alpha)
            end

            Library.Colorpicker = function(self, properties)
                local Cfg = {
                    Text = properties.Text or properties.Name or properties.Title or "Color",
                    Flag = properties.Flag or properties.Name or properties.Title or properties.Text or Library:NextFlag(),
                    Callback = properties.Callback or function() end,

                    Color = properties.Color or properties.Default or Color3.fromRGB(1, 1, 1),
                    Alpha = properties.Alpha ~= nil and properties.Alpha or (properties.Transparency ~= nil and properties.Transparency or 1),
                    Colors = properties.Colors or {},

                    Open = false,
                    Items = {},
                    Tweening = false,
                    TitleHovering = false,
                    Hovering = true,
                    Updating = false,
                    RgbFocused = false,
                    HexFocused = false,
                    PopupWorking = false,
                    DraggingSat = false,
                    DraggingHue = false,
                    DraggingAlpha = false,

                    Type = properties.Type or "Default",

                    Names = properties.Names,
                    Elements = properties.Elements,
                    NoSeperator = properties.NoSeperator,
                    SeperatedElements = properties.SeperatedElements,
                    DataElements = properties.DataElements or self.DataElements,
                    ParentColorpicker = properties.ParentColorpicker,
                    NestedColorpickers = {},
                }

                local h, s, v = Cfg.Color:ToHSV()
                local a = Cfg.Alpha

                Cfg.AnimState = { h = h, s = s, v = v, a = a }

                local Colorpicker = setmetatable(Cfg, Library)

                if Cfg.ParentColorpicker then
                    Cfg.ParentColorpicker.NestedColorpickers = Cfg.ParentColorpicker.NestedColorpickers or {}
                    table.insert(Cfg.ParentColorpicker.NestedColorpickers, Colorpicker)
                end

                local Items = Cfg.Items; do
                    if not (self.Items and self.Items.Object) then
                        self = self:AddLabel({Text = Cfg.Text})
                    end

                    Items.Object = self.Items.Object
                    Items.Right = self.Items.Right

                    Items.Picker = Library:Create("TextButton",{Active = true; Parent = Items.Right.Instance; BackgroundTransparency = 1; Size = Pos(0, 21, 0, 21); BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(172, 235, 26); Text = ""; AutoButtonColor = false})
                    Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 4); TopRightRadius = UDim.new(0, 4); BottomRightRadius = UDim.new(0, 4); Parent = Items.Picker.Instance; BottomLeftRadius = UDim.new(0, 4)})
                    Items.UIStroke = Library:Create("UIStroke",{Color = Preset.Inline; BorderOffset = UDim.new(0, -1); Parent = Items.Picker.Instance})
                    Items.UIShadow = Library:Create("UIShadow",{Parent = Items.Picker.Instance; Transparency = 0.8600000143051147; BlurRadius = UDim.new(0, 20)})
                    Items.Accent1 = Library:Create("Frame",{Parent = Items.Picker.Instance; Position = Pos(0, 1, 0, 1); Size = Pos(1, -2, 1, -2); BorderSizePixel = 0; BackgroundColor3 = Cfg.Color})
                    Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 4); TopRightRadius = UDim.new(0, 4); BottomRightRadius = UDim.new(0, 4); Parent = Items.Accent1.Instance; BottomLeftRadius = UDim.new(0, 4)})
                    Items.UIStroke = Library:Create("UIStroke",{Color = Preset.Inline; Parent = Items.Accent1.Instance})
                    Items.UIGradient = Library:Create("UIGradient",{Rotation = -2; Parent = Items.Accent1.Instance; Color = ColorSeq{ColorKey(0, Color3.fromRGB(255, 255, 255)), ColorKey(1, Color3.fromRGB(188, 188, 188))}})
                    Items.Accent2 = Library:Create("Frame",{Parent = Items.Picker.Instance; BackgroundTransparency = 0.5; Position = Pos(0, 1, 0, 1); Size = Pos(1, -2, 1, -2); BorderSizePixel = 0; BackgroundColor3 = Cfg.Color})
                    Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 4); TopRightRadius = UDim.new(0, 4); BottomRightRadius = UDim.new(0, 4); Parent = Items.Accent2.Instance; BottomLeftRadius = UDim.new(0, 4)})
                    Items.UIStroke = Library:Create("UIStroke",{Color = Preset.Inline; Parent = Items.Accent2.Instance})
                    Items.UIGradient = Library:Create("UIGradient",{Rotation = -80; Parent = Items.Accent2.Instance; Color = ColorSeq{ColorKey(0, Color3.fromRGB(255, 255, 255)), ColorKey(1, Color3.fromRGB(188, 188, 188))}})
                    Items.Clicker = Items.Picker
                end

                Cfg.CheckPopup = function()
                    Library:BuildColorpickerPopup(Cfg)
                end

                Cfg.IsAlphaCycling = function()
                    return FlagsCache[Cfg.Flag .. "_AlphaEnabled"] == true
                end

                Cfg.SyncPickers = function()
                    if not Cfg.PopupWorking then
                        return
                    end

                    Cfg.PickersOpening = false
                    Items.SatValPicker.Instance.Position = UDim2.new(s, 0, 1 - v, 0)
                    Items.HuePicker.Instance.Position = UDim2.new(0.5, 0, h, 0)
                    Items.AlphaPicker.Instance.Position = UDim2.new(a, 0, 0.5, 0)
                end

                Cfg.ReposPopup = function(Animate)
                    local Holder = Items.ColorpickerHolder
                    if not Cfg.PopupWorking or not Holder then
                        return
                    end

                    local FullSize = UDim2.fromOffset(326, 317)
                    local Offset = 69
                    local ColorpickerObject = Items.Clicker.Instance
                    local Target = UDim2.new(0, ColorpickerObject.AbsolutePosition.X, 0, ColorpickerObject.AbsolutePosition.Y + Offset + 15)

                    local PrevSize = Holder.Instance.Size
                    Holder.Instance.Size = FullSize

                    if Animate then
                        Holder.Instance.Position = UDim2.new(0, ColorpickerObject.AbsolutePosition.X, 0, ColorpickerObject.AbsolutePosition.Y + Offset)
                        Holder:Tween({ Position = Target })
                    else
                        Holder.Instance.Position = Target
                    end

                    Holder:ClampToScreen()
                    Holder.Instance.Size = PrevSize
                end

                Cfg.PlayPickerOpenAnimation = function()
                    if not Cfg.PopupWorking then
                        return
                    end

                    Cfg.PickersOpening = true
                    local Pending = 3

                    local Finish = function()
                        Pending = Pending - 1

                        if Pending <= 0 then
                            Cfg.PickersOpening = false
                        end
                    end

                    Items.SatValPicker.Instance.Position = UDim2.new(0, 0, 0, 0)
                    Items.HuePicker.Instance.Position = UDim2.new(0.5, 0, 0, 0)
                    Items.AlphaPicker.Instance.Position = UDim2.new(0, 0, 0.5, 0)

                    Library:Connect(Items.SatValPicker:Tween({ Position = UDim2.new(s, 0, 1 - v, 0) }).Completed, Finish)
                    Library:Connect(Items.HuePicker:Tween({ Position = UDim2.new(0.5, 0, h, 0) }).Completed, Finish)
                    Library:Connect(Items.AlphaPicker:Tween({ Position = UDim2.new(a, 0, 0.5, 0) }).Completed, Finish)
                end

                Cfg.SetVisible = function(First, Second)
                    local Bool = type(First) == "boolean" and First or Second

                    if Cfg.Tweening then
                        return
                    end

                    if Bool then
                        local Other = Library.OpenColorpicker
                        local Nested = Library.OpenNestedColorpicker
                        local Root = Cfg.ParentColorpicker or Cfg

                        if Nested and Nested ~= Cfg and Nested.Open then
                            local SameParent = Nested.ParentColorpicker and Nested.ParentColorpicker == Cfg.ParentColorpicker
                            local ClosingForUnrelated = not Cfg.ParentColorpicker and Nested.ParentColorpicker ~= Cfg
                            local ClosestSib = Cfg.ParentColorpicker and SameParent

                            if ClosestSib or ClosingForUnrelated or Nested.ParentColorpicker == Cfg then
                                Nested.SetVisible(false)
                            end
                        end

                        if Other and Other ~= Cfg and Other ~= Root then
                            if not (Cfg.ParentColorpicker and Cfg.ParentColorpicker == Other) then
                                Other.SetVisible(false)
                            end
                        end

                        Cfg.CheckPopup()
                    else
                        if Cfg.NestedColorpickers then
                            for _, NestedPicker in Cfg.NestedColorpickers do
                                if NestedPicker.Open then
                                    NestedPicker.SetVisible(false)
                                end
                            end
                        end
                    end

                    if not Cfg.PopupWorking then
                        Cfg.Open = Bool
                        return
                    end

                    Cfg.Open = Bool

                    if Cfg.Open then
                        if Cfg.ParentColorpicker then
                            Library.OpenNestedColorpicker = Cfg
                            Library.OpenColorpicker = Cfg.ParentColorpicker
                        else
                            Library.OpenColorpicker = Cfg
                            Library.OpenNestedColorpicker = nil
                        end
                    else
                        if Library.OpenNestedColorpicker == Cfg then
                            Library.OpenNestedColorpicker = nil
                        end

                        if not Cfg.ParentColorpicker and Library.OpenColorpicker == Cfg then
                            Library.OpenColorpicker = nil
                        end
                    end

                    Cfg.ReposPopup(false)

                    if Cfg.Open then
                        Cfg.SyncPickers()
                        Cfg.PlayPickerOpenAnimation()
                    end

                    local FullSize = UDim2.fromOffset(326, 317)
                    local Holder = Items.ColorpickerHolder
                    if Cfg.Open then
                        Holder.Instance.Size = FullSize
                        Holder:ClampToScreen()
                    end
                    Holder:AnimatePanelSweep(Cfg.Open, Cfg, FullSize)
                end

                Cfg.UpdateColor = function()
                    if not Cfg.PopupWorking then
                        return
                    end

                    local Mouse = Services.UserInputService:GetMouseLocation()
                    local Offset = Vector2.new(Mouse.X, Mouse.Y - GuiInset)

                    if Cfg.DraggingSat then
                        s = math.clamp((Offset - Items.SatValPickerHolder.Instance.AbsolutePosition).X / Items.SatValPickerHolder.Instance.AbsoluteSize.X, 0, 1)
                        v = 1 - math.clamp((Offset - Items.SatValPickerHolder.Instance.AbsolutePosition).Y / Items.SatValPickerHolder.Instance.AbsoluteSize.Y, 0, 1)
                    elseif Cfg.DraggingHue then
                        h = math.clamp((Offset - Items.HuePickerHolder.Instance.AbsolutePosition).Y / Items.HuePickerHolder.Instance.AbsoluteSize.Y, 0, 1)
                    elseif Cfg.DraggingAlpha then
                        if not Cfg.IsAlphaCycling() then
                            a = math.clamp((Offset - Items.AlphaPickerHolder.Instance.AbsolutePosition).X / Items.AlphaPickerHolder.Instance.AbsoluteSize.X, 0, 1)
                        end
                    end

                    Cfg.Set()
                end

                Cfg.Set = function(Color, Alpha, Colors)
                    if Color then
                        h, s, v = Color:ToHSV()
                    end

                    if Alpha ~= nil then
                        a = Alpha

                        if Cfg.BaseAlpha ~= nil and not Cfg.AlphaCycling then
                            Cfg.BaseAlpha = Alpha
                        end
                    end

                    Cfg.AnimState.h = h
                    Cfg.AnimState.s = s
                    Cfg.AnimState.v = v
                    Cfg.AnimState.a = a

                    local HsvColor = Color3.fromHSV(h, s, v)

                    if Items.Accent1 then
                        Items.Accent1.Instance.BackgroundColor3 = HsvColor
                    end

                    if Items.Accent2 then
                        Items.Accent2.Instance.BackgroundColor3 = HsvColor
                    end

                    if Cfg.PopupWorking then
                        Items.SatValBackground.Instance.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                        Items.AlphaBar.Instance.BackgroundColor3 = Color3.fromHSV(h, 1, 1)

                        if Cfg.DraggingSat or Cfg.DraggingHue or Cfg.DraggingAlpha then
                            Cfg.PickersOpening = false
                        end

                        if Cfg.Open and not Cfg.PickersOpening then
                            Items.SatValPicker:Tween({ Position = UDim2.new(s, 0, 1 - v, 0) })
                            Items.HuePicker:Tween({ Position = UDim2.new(0.5, 0, h, 0) })
                            Items.AlphaPicker:Tween({ Position = UDim2.new(a, 0, 0.5, 0) })
                        end

                        if not Cfg.RgbFocused and Items.RgbaInput then
                            Cfg.Updating = true
                            Items.RgbaInput.Instance.Text = string.format(
                                "%d, %d, %d, %.2f",
                                math.floor(HsvColor.R * 255 + 0.5),
                                math.floor(HsvColor.G * 255 + 0.5),
                                math.floor(HsvColor.B * 255 + 0.5),
                                a
                            )
                            Cfg.Updating = false
                        end

                        if not Cfg.HexFocused and Items.HexInput then
                            Cfg.Updating = true
                            Items.HexInput.Instance.Text = Library:ConvertToHexAlpha(HsvColor, 1 - a)
                            Cfg.Updating = false
                        end
                    end

                    Cfg.Color = HsvColor
                    Cfg.Alpha = a

                    Flags[Cfg.Flag]:Set({Color = Cfg.Color; Transparency = a; BaseTransparency = Cfg.BaseAlpha; Colors = Cfg.Colors})

                    if not (Cfg.DraggingSat or Cfg.DraggingHue or Cfg.DraggingAlpha) then
                        Cfg.Callback(Cfg.Color, a)
                    end
                end

                Cfg.DisableDragging = function()
                    Cfg.DraggingSat = false
                    Cfg.DraggingHue = false
                    Cfg.DraggingAlpha = false
                end

                Cfg.IsHovering = function(ClickPosition)
                    if Cfg.DraggingSat or Cfg.DraggingHue or Cfg.DraggingAlpha then
                        return true
                    end

                    local Holder = Items.ColorpickerHolder
                    if not Cfg.Open or not Cfg.PopupWorking or not Holder or not Holder.Instance.Visible then
                        return false
                    end

                    if ClickPosition then
                        if Holder:IsPointInside(ClickPosition) then
                            return true
                        end
                    elseif Holder:Hovering() then
                        return true
                    end

                    if Cfg.OutsideFunctions then
                        for _, IsHovering in Cfg.OutsideFunctions do
                            if ClickPosition then
                                if IsHovering(ClickPosition) then
                                    return true
                                end
                            elseif IsHovering() then
                                return true
                            end
                        end
                    end

                    return false
                end

                Items.Clicker:OnClick(function()
                    if Cfg.Tweening then
                        return
                    end

                    Cfg.SetVisible(not Cfg.Open)
                end)

                Library:Connect(Services.UserInputService.InputChanged, function(Input)
                    if not Cfg.Open then
                        return
                    end

                    if Input.UserInputType ~= Enum.UserInputType.MouseWheel then
                        return
                    end

                    if Cfg.IsHovering and Cfg.IsHovering() then
                        return
                    end

                    if Cfg.NestedColorpickers then
                        for _, NestedPicker in Cfg.NestedColorpickers do
                            if NestedPicker.Open then
                                NestedPicker.SetVisible(false)
                            end
                        end
                    end

                    Cfg.Open = false
                    Cfg.PickersOpening = false
                    Cfg.DisableDragging()

                    if Library.OpenNestedColorpicker == Cfg then
                        Library.OpenNestedColorpicker = nil
                    end

                    if not Cfg.ParentColorpicker and Library.OpenColorpicker == Cfg then
                        Library.OpenColorpicker = nil
                    end

                    if Items.ColorpickerHolder then
                        Items.ColorpickerHolder:AnimatePanelSweep(false, Cfg, UDim2.fromOffset(326, 317))
                    end
                end)

                if Items.Object then
                    Items.Object:OnHover(function()
                        Cfg.TitleHovering = true
                    end, function()
                        Cfg.TitleHovering = false
                    end)
                end

                if not Cfg.AnimationReg then
                    Cfg.AnimationReg = true
                    table.insert(Library.AnimatedColorpickers, Cfg)
                end

                Colorpicker:SetupElement(Cfg.Color, Cfg.Alpha)

                return setmetatable(Cfg, Library)
            end

            do
                local NotifSpacing = 9
                local NotifAnimInfo = function()
                    return TweenInfo.new(1, Library.EasingStyle, Enum.EasingDirection.Out)
                end

                local EnsureNotificationHolder = function()
                    if Library.NotificationHolder and Library.NotificationHolder.Instance and Library.NotificationHolder.Instance.Parent then
                        return Library.NotificationHolder
                    end

                    local Hud = Library.HUD and Library.HUD.Instance
                    if not Hud then
                        return nil
                    end

                    local Holder = Library:Create("Frame",{Parent = Hud; BackgroundTransparency = 1; Position = Pos(0, 30, 0, 80); Size = Pos(0, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; ZIndex = 100})
                    Library.NotificationHolder = Holder
                    return Holder
                end

                local GetOrderedNotifications = function(Notifications)
                    local Ordered = {}

                    for _, Object in Notifications do
                        table.insert(Ordered, Object)
                    end

                    table.sort(Ordered, function(A, B)
                        return A.Index < B.Index
                    end)

                    return Ordered
                end

                local RemoveNotification = function(Notifications, Cfg)
                    for Index, Object in Notifications do
                        if Object == Cfg then
                            table.remove(Notifications, Index)
                            break
                        end
                    end
                end

                Library.Notify = function(self, Data)
                    self = Library
                    Data = Data or {}

                    local Holder = EnsureNotificationHolder()
                    if not Holder then
                        return
                    end

                    self.NotifIdx = (self.NotifIdx or 0) + 1

                    local Title = Data.Title or Data.Text or "Text here!"
                    local Description = Data.Description or Data.Desc
                    if Description ~= nil then
                        Description = tostring(Description)
                        if Description == "" then
                            Description = nil
                        end
                    end
                    local HasDescription = Description ~= nil
                    local Duration = Data.Duration or Data.Time or Data.Lifetime or 3
                    local ShowBar = Data.ShowBar == true or Data.Bar == true

                    local Cfg = {
                        Text = tostring(Title),
                        Title = tostring(Title),
                        Description = Description,
                        Time = Duration,
                        Lifetime = Duration,
                        Duration = Duration,
                        ShowBar = ShowBar,
                        Callback = Data.Callback,

                        Items = {},

                        Status = true,
                        Tick = tick(),
                        Index = self.NotifIdx,
                        IsAnim = false,
                        AnimY = nil,
                        AnimSizeX = nil,
                        Destroyed = false,
                    }

                    local NotifFont = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
                    local Items = Cfg.Items; do
                        Items.Canvas = Library:Create("CanvasGroup",{GroupTransparency = 1; BackgroundTransparency = 1; Parent = Holder.Instance; Position = Pos(0, 0, 0, 0); Size = Pos(0, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY})
                        Items.Notification = Library:Create("Frame",{Parent = Items.Canvas.Instance; Size = Pos(0, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; BackgroundColor3 = Color3.fromRGB(255, 255, 255)})
                        Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.Notification.Instance; Padding = UDim.new(0, 9); SortOrder = Enum.SortOrder.LayoutOrder; HorizontalFlex = Enum.UIFlexAlignment.Fill})
                        Items.UIStroke = Library:Create("UIStroke",{Color = Preset.Inline; Parent = Items.Notification.Instance}):Themify("Inline", "Color")
                        Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 6); TopRightRadius = UDim.new(0, 6); BottomRightRadius = UDim.new(0, 6); Parent = Items.Notification.Instance; BottomLeftRadius = UDim.new(0, 6)})
                        Items.UIGradient = Library:Create("UIGradient",{Rotation = 90; Parent = Items.Notification.Instance; Color = ColorSeq{ColorKey(0, Preset.Inline), ColorKey(1, Preset.HighContrast)}})
                        Items.UIShadow = Library:Create("UIShadow",{Parent = Items.Notification.Instance; Transparency = 0.8600000143051147; BlurRadius = UDim.new(0, 20)})

                        Items.Title = Library:Create("TextLabel",{LayoutOrder = 1; FontFace = NotifFont; TextColor3 = Preset.TextColor; Text = Cfg.Title; Parent = Items.Notification.Instance; BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; TextSize = 17; RichText = true}):Themify("TextColor", "TextColor3")
                        Items.UIPadding = Library:Create("UIPadding",{PaddingBottom = UDim.new(0, 2); PaddingRight = UDim.new(0, 1); Parent = Items.Title.Instance})

                        if HasDescription then
                            Items.Description = Library:Create("TextLabel",{LayoutOrder = 2; FontFace = NotifFont; TextColor3 = Preset.Unselected; Text = Cfg.Description; Parent = Items.Notification.Instance; BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; TextSize = 17; RichText = true}):Themify("Unselected", "TextColor3")
                            Items.UIPadding = Library:Create("UIPadding",{PaddingBottom = UDim.new(0, 2); PaddingRight = UDim.new(0, 1); Parent = Items.Description.Instance})
                        end

                        if ShowBar then
                            Items.Outline = Library:Create("Frame",{LayoutOrder = 3; Parent = Items.Notification.Instance; Size = Pos(0, 0, 0, 9); BorderSizePixel = 0; BackgroundColor3 = Preset.OtherBackgrounds}):Themify("OtherBackgrounds", "BackgroundColor3")
                            Items.UIStroke = Library:Create("UIStroke",{Color = Preset.Inline; BorderOffset = UDim.new(0, -1); Parent = Items.Outline.Instance}):Themify("Inline", "Color")
                            Items.UIStroke = Library:Create("UIStroke",{Color = Preset.Inline; BorderOffset = UDim.new(0, -2); Parent = Items.Outline.Instance; Transparency = 0.7599999904632568}):Themify("Inline", "Color")
                            Items.UIShadow = Library:Create("UIShadow",{Parent = Items.Outline.Instance; Transparency = 0.8600000143051147; BlurRadius = UDim.new(0, 20)})
                            Items.UIGradient = Library:Create("UIGradient",{Rotation = -87; Parent = Items.Outline.Instance; Color = ColorSeq{ColorKey(0, Color3.fromRGB(255, 255, 255)), ColorKey(1, Color3.fromRGB(252, 252, 252))}})
                            Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 4); TopRightRadius = UDim.new(0, 4); BottomRightRadius = UDim.new(0, 4); Parent = Items.Outline.Instance; BottomLeftRadius = UDim.new(0, 4)})
                            Items.Accent = Library:Create("Frame",{Parent = Items.Outline.Instance; Size = Pos(0, 0, 1, 0); BorderSizePixel = 0; BackgroundColor3 = Preset.Accent}):Themify("Accent", "BackgroundColor3")
                            Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(1, 0); TopRightRadius = UDim.new(1, 0); BottomRightRadius = UDim.new(1, 0); Parent = Items.Accent.Instance; BottomLeftRadius = UDim.new(1, 0)})
                            Items.UIGradient = Library:Create("UIGradient",{Rotation = -2; Parent = Items.Accent.Instance; Color = ColorSeq{ColorKey(0, Color3.fromRGB(255, 255, 255)), ColorKey(1, Color3.fromRGB(188, 188, 188))}})
                            Items.UIPadding = Library:Create("UIPadding",{PaddingTop = UDim.new(0, 1); PaddingBottom = UDim.new(0, 1); Parent = Items.Outline.Instance; PaddingRight = UDim.new(0, 1); PaddingLeft = UDim.new(0, 1)})
                        end

                        Items.UIPadding = Library:Create("UIPadding",{PaddingTop = UDim.new(0, 14); PaddingBottom = UDim.new(0, 14); Parent = Items.Notification.Instance; PaddingRight = UDim.new(0, 14); PaddingLeft = UDim.new(0, 14)})

                        Items.Main = Items.Title
                        Items.Text = Items.Title
                    end

                    local Notif = setmetatable(Cfg, Library)
                    table.insert(self.Notifications, Cfg)

                    task.defer(function()
                        if Cfg.Destroyed or not Items.Canvas or not Items.Canvas.Instance then
                            return
                        end

                        local Inst = Items.Canvas.Instance
                        local YOffset = 0

                        for _, Object in GetOrderedNotifications(self.Notifications) do
                            if Object == Cfg or not Object.Status then
                                continue
                            end

                            local Other = Object.Items and Object.Items.Canvas and Object.Items.Canvas.Instance
                            if Other then
                                YOffset += Other.AbsoluteSize.Y + NotifSpacing
                            end
                        end

                        local SizeX = math.max(Inst.AbsoluteSize.X, 1)
                        Inst.Position = UDim2.new(0, -SizeX, 0, YOffset)
                        Inst.GroupTransparency = 1
                        Cfg.AnimY = YOffset
                        Cfg.AnimSizeX = SizeX
                        Cfg.IsAnim = false

                        if ShowBar and Items.Accent and Items.Accent.Instance then
                            Items.Accent.Instance.Size = UDim2.new(0, 0, 1, 0)
                            Items.Accent:Tween({Size = UDim2.new(1, 0, 1, 0)}, TweenInfo.new(Duration, Enum.EasingStyle.Linear, Enum.EasingDirection.Out))
                        end

                        Library:LerpObjects()
                    end)

                    task.delay(Duration + 1 + 0.25, function()
                        if Cfg.Destroyed then
                            return
                        end

                        Cfg.Destroyed = true
                        Cfg.Status = false

                        if self.Notifications then
                            RemoveNotification(self.Notifications, Cfg)
                        end

                        if Items.Canvas and Items.Canvas.Instance then
                            Items.Canvas.Instance:Destroy()
                        end
                    end)

                    return Notif
                end

                Library.LerpObjects = function(self)
                    self = Library

                    local Tick = tick()
                    local YOffset = 0
                    local Info = NotifAnimInfo()

                    for _, Object in GetOrderedNotifications(self.Notifications) do
                        local Items = Object.Items
                        local Canvas = Items and Items.Canvas
                        local Instance = Canvas and Canvas.Instance

                        if not Instance or Object.Destroyed then
                            continue
                        end

                        if Object.Status and Tick - Object.Tick >= Object.Duration then
                            Object.Status = false
                        end

                        local Visible = Object.Status
                        local SizeX = math.max(Instance.AbsoluteSize.X, 1)
                        local SizeY = Instance.AbsoluteSize.Y
                        local TargetPos = UDim2.new(0, Visible and 0 or -SizeX, 0, YOffset)
                        local TargetTransparency = Visible and 0 or 1

                        local Bad = Object.IsAnim ~= Visible or Object.AnimY ~= YOffset or (Visible and Object.AnimSizeX ~= SizeX)

                        if Bad then
                            Object.IsAnim = Visible
                            Object.AnimY = YOffset
                            Object.AnimSizeX = SizeX
                            Canvas:Tween({Position = TargetPos, GroupTransparency = TargetTransparency}, Info)
                        end

                        if Visible then
                            YOffset += SizeY + NotifSpacing
                        end
                    end
                end
            end

            do
                Library.AddHotKey = function(self, Data)
                    Data = Data or {}

                    local Window = self.Window or Library.Window
                    if not (Window and Window.Items and Window.Items.KeybindInner) then
                        local Stub = {
                            Status = false,
                            ChangeText = function() end,
                            SetEnabled = function() end,
                        }

                        return setmetatable(Stub, Library)
                    end

                    local KbFont = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
                    local Owner = Data.Owner

                    local Cfg = {
                        Type = Data.Type or "Toggle",
                        Items = {},
                        Status = false,
                        Owner = Owner,
                        Index = #self.Keybinds + 1,
                        Feature = Data.Text or Data.Name or (Owner and Owner.Text) or "Feature",
                        Key = "NONE",
                        Mode = Data.Mode or "Toggle",
                    }

                    local KbSidePad = 14
                    local KbTopPad = 14

                    local Items = Cfg.Items; do
                        Items.Row = Library:Create("CanvasGroup",{GroupTransparency = 1; BackgroundTransparency = 1; Parent = Window.Items.KeybindInner.Instance; Position = Pos(0, KbSidePad, 0, KbTopPad); Size = Pos(0, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y; Visible = false})
                        Items.Keybind = Library:Create("Frame",{Parent = Items.Row.Instance; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y; BackgroundTransparency = 1})
                        Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.Keybind.Instance; Padding = UDim.new(0, 1); SortOrder = Enum.SortOrder.LayoutOrder; FillDirection = Enum.FillDirection.Horizontal})
                        Items.Feature = Library:Create("TextLabel",{FontFace = KbFont; TextColor3 = Preset.TextColor; Text = Cfg.Feature; Parent = Items.Keybind.Instance; BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; TextSize = 16; RichText = false}):Themify("TextColor", "TextColor3")
                        Items.UIPadding = Library:Create("UIPadding",{Parent = Items.Feature.Instance})
                        Items.UIFlexItem = Library:Create("UIFlexItem",{Parent = Items.Feature.Instance; FlexMode = Enum.UIFlexMode.Fill})
                        Items.Key = Library:Create("TextLabel",{FontFace = KbFont; TextColor3 = Preset.Unselected; Text = Cfg.Key; Parent = Items.Keybind.Instance; BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Right; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; TextSize = 16; RichText = false}):Themify("Unselected", "TextColor3")
                        Items.UIPadding = Library:Create("UIPadding",{Parent = Items.Key.Instance})
                    end

                    Cfg.KbListY = nil
                    Cfg.KbRemoving = false

                    function Cfg.ChangeText(Key, Name, Mode)
                        Cfg.Key = tostring(Key and string.format("[%s]", Key) or "[NONE]")
                        Cfg.Feature = tostring(Name or Cfg.Feature or "Feature")
                        Cfg.Mode = tostring(Mode or Cfg.Mode or "Toggle")

                        if Items.Feature and Items.Feature.Instance then
                            Items.Feature.Instance.Text = Cfg.Feature
                        end

                        if Items.Key and Items.Key.Instance then
                            Items.Key.Instance.Text = Cfg.Key
                        end
                    end

                    function Cfg.SetEnabled(Bool)
                        local Next = Bool == true

                        if Cfg.Status == Next then
                            Library:LerpKeybinds()
                            return
                        end

                        Cfg.Status = Next
                        Cfg.KbRemoving = false

                        if not (Items.Row and Items.Row.Instance) then
                            Library:LerpKeybinds()
                            return
                        end

                        local Info = TweenInfo.new(Library.TweeningSpeed, Library.EasingStyle, Enum.EasingDirection.Out)

                        if Next then
                            Items.Row.Instance.Visible = true
                            Items.Row.Instance.GroupTransparency = 1
                            Cfg.KbListY = nil
                        else
                            Cfg.KbRemoving = true
                            local Tween = Items.Row:Tween({GroupTransparency = 1}, Info)
                            if Tween then
                                Tween.Completed:Connect(function()
                                    if not Cfg.Status and Items.Row and Items.Row.Instance then
                                        Items.Row.Instance.Visible = false
                                    end

                                    Cfg.KbRemoving = false
                                    Cfg.KbListY = nil

                                    if Window then
                                        Window.KbListSignature = nil
                                    end

                                    Library:LerpKeybinds()
                                end)
                            else
                                Items.Row.Instance.Visible = false
                                Cfg.KbRemoving = false
                                Cfg.KbListY = nil
                            end
                        end

                        if Window then
                            Window.KbListSignature = nil
                        end

                        Library:LerpKeybinds()
                        task.defer(function()
                            if Window then
                                Window.KbListSignature = nil
                            end

                            Library:LerpKeybinds()
                        end)
                    end

                    self.Keybinds[Cfg.Index] = Cfg

                    return setmetatable(Cfg, Library)
                end

                Library.AddHotkey = Library.AddHotKey

                Library.LerpKeybinds = function(self)
                    local Window = (self and self.Items and self.Items.KeybindList and self) or Library.Window
                    if not (Window and Window.Items and Window.Items.KeybindList) then
                        return
                    end

                    local Items = Window.Items
                    local Info = TweenInfo.new(Library.TweeningSpeed, Library.EasingStyle, Enum.EasingDirection.Out)
                    local RowPad = 14
                    local SidePad = 14
                    local TopPad = 14
                    local BottomPad = 14
                    local DefaultRowH = 16
                    local Active = {}

                    for _, Object in Library.Keybinds do
                        if Object.Status then
                            table.insert(Active, Object)
                        end
                    end

                    local ActiveCount = #Active
                    local BiggestX = 0
                    local ContentY = 0
                    local CursorY = 0
                    local NeedsRemeasure = false

                    for Index, Object in Active do
                        local Row = Object.Items and Object.Items.Row
                        local Inst = Row and Row.Instance
                        local RowH = DefaultRowH

                        if Inst then
                            if not Inst.Visible then
                                Inst.Visible = true
                            end

                            local Measured = Inst.AbsoluteSize.Y
                            if Measured > 1 then
                                RowH = Measured
                            else
                                NeedsRemeasure = true
                            end

                            local FeatureInst = Object.Items.Feature and Object.Items.Feature.Instance
                            local KeyInst = Object.Items.Key and Object.Items.Key.Instance
                            local ContentX = 0

                            if FeatureInst then
                                ContentX += FeatureInst.TextBounds.X
                            end

                            if KeyInst then
                                ContentX += KeyInst.TextBounds.X
                            end

                            ContentX += 1

                            if ContentX > 1 then
                                BiggestX = math.max(BiggestX, ContentX)
                            else
                                NeedsRemeasure = true
                            end

                            local TargetPos = UDim2.new(0, SidePad, 0, TopPad + CursorY)

                            if Object.KbListY ~= CursorY then
                                local FromY = Object.KbListY
                                Object.KbListY = CursorY

                                if FromY == nil then
                                    Inst.Position = TargetPos + UDim2.fromOffset(0, 8)
                                    Inst.GroupTransparency = 1
                                    Row:Tween({Position = TargetPos, GroupTransparency = 0}, Info)
                                else
                                    Row:Tween({Position = TargetPos, GroupTransparency = 0}, Info)
                                end
                            elseif Inst.GroupTransparency > 0 then
                                Row:Tween({GroupTransparency = 0}, Info)
                            end
                        else
                            NeedsRemeasure = true
                        end

                        CursorY += RowH + RowPad
                        ContentY += RowH + RowPad
                    end

                    if ActiveCount > 0 and ContentY > 0 then
                        ContentY -= RowPad
                    end

                    if ActiveCount > 0 and (ContentY <= 0 or BiggestX <= 1 or NeedsRemeasure) then
                        if ContentY <= 0 then
                            ContentY = ActiveCount * DefaultRowH + math.max(0, ActiveCount - 1) * RowPad
                        end
                        BiggestX = math.max(BiggestX, 120)

                        if not Window.KbListRemeasuring then
                            Window.KbListRemeasuring = true
                            task.defer(function()
                                Window.KbListRemeasuring = false
                                Window.KbListSignature = nil
                                Library:LerpKeybinds()
                            end)
                        end
                    end

                    local TopbarH = 43
                    local SepH = 1
                    local InnerPad = TopPad + BottomPad
                    local Width = math.max(186, BiggestX + SidePad * 2)
                    local RowW = math.max(1, Width - SidePad * 2)
                    local InnerH = ActiveCount > 0 and (ContentY + InnerPad) or 0
                    local Height = TopbarH + SepH + InnerH
                    local ShouldShow = Window.HudVisible ~= false and Window.KeybindListVisible ~= false and ActiveCount > 0
                    local TargetSize = UDim2.fromOffset(Width, ShouldShow and Height or 0)
                    local TargetTransparency = ShouldShow and 0 or 1
                    local Signature = string.format("%s:%d:%d:%d", tostring(ShouldShow), Width, Height, ActiveCount)

                    for _, Object in Active do
                        local Inst = Object.Items and Object.Items.Row and Object.Items.Row.Instance
                        if Inst then
                            Inst.Size = UDim2.fromOffset(RowW, 0)
                        end
                    end

                    if Items.KeybindTopbar and Items.KeybindTopbar.Instance then
                        Items.KeybindTopbar.Instance.Size = UDim2.new(0, Width, 0, TopbarH)
                    end

                    if Items.KeybindSeperator and Items.KeybindSeperator.Instance then
                        Items.KeybindSeperator.Instance.Size = UDim2.new(0, Width, 0, SepH)
                    end

                    if Window.KbListSignature ~= Signature then
                        Window.KbListSignature = Signature

                        if Items.KeybindInner and Items.KeybindInner.Instance then
                            Items.KeybindInner:Tween({Size = UDim2.new(0, Width, 0, InnerH)}, Info)
                        end

                        Items.KeybindList:Tween({GroupTransparency = TargetTransparency, Size = TargetSize}, Info)
                    end
                end

                Library.RefreshKeybindList = Library.LerpKeybinds
            end

            do
                Library.GetSectionLayout = function(self)
                    local Gui = self.Items and self.Items.Section and self.Items.Section.Instance
                    if not Gui then
                        return nil
                    end

                    return {
                        SectionLayout = true,
                        Side = self.Side,
                        LayoutOrder = Gui.LayoutOrder,
                    }
                end

                Library.SaveSectionLayout = function(self)
                    if not self.LayoutFlag then
                        return
                    end

                    local Layout = self:GetSectionLayout()
                    if Layout then
                        FlagsCache[self.LayoutFlag] = Layout
                    end
                end

                Library.ApplySectionLayout = function(self, Value)
                    if type(Value) ~= "table" or Value.SectionLayout ~= true then
                        return
                    end

                    local Gui = self.Items and self.Items.Section and self.Items.Section.Instance
                    local Tab = self.Tab
                    if not Gui then
                        return
                    end

                    local Side = Value.Side or self.Side or 1
                    local Column = Tab and Tab.Items and Tab.Items[tostring(Side)]
                    if not (Column and Column.Instance) then
                        return
                    end

                    self.Side = Side
                    self.Floating = false
                    self.HeightLock = false
                    self.ResizedHeight = nil
                    Gui.Parent = Column.Instance
                    Gui.ZIndex = 1
                    Gui.Position = UDim2.new(0, 0, 0, 0)

                    if Value.LayoutOrder ~= nil then
                        Gui.LayoutOrder = Value.LayoutOrder
                    end

                    self:SaveSectionLayout()
                end

                Library.RegisterSectionLayout = function(self)
                    local Flag = self.LayoutFlag
                    if not Flag then
                        return self
                    end

                    if not self.DefaultSectionLayout then
                        local Layout = self:GetSectionLayout()
                        if Layout then
                            self.DefaultSectionLayout = Layout
                        end
                    end

                    ConfigFlags[Flag] = function(Value)
                        self:ApplySectionLayout(Value)
                    end

                    local Cached = FlagsCache[Flag]
                    if type(Cached) == "table" and Cached.SectionLayout then
                        task.defer(function()
                            if self.Items and self.Items.Section and self.Items.Section.Instance then
                                self:ApplySectionLayout(Cached)
                            end
                        end)
                    else
                        self:SaveSectionLayout()
                    end

                    return self
                end

                Library.ResetSectionLayout = function(self)
                    local Window = Library.Window or self.Window or self
                    if not (Window and Window.Tabs) then
                        return
                    end

                    for _, Tab in Window.Tabs do
                        for _, Section in Tab.Sections or {} do
                            local Default = Section.DefaultSectionLayout
                            if type(Default) ~= "table" or Default.SectionLayout ~= true then
                                continue
                            end

                            Section:ApplySectionLayout(Default)

                            local Gui = Section.Items and Section.Items.Section and Section.Items.Section.Instance
                            if not Gui then
                                continue
                            end

                            Section.HeightLock = false
                            Section.ResizedHeight = nil
                            Section.Floating = false

                            local HasFill = type(Section.Fill) == "number" and Section.Fill > 0
                            Gui.AutomaticSize = HasFill and Enum.AutomaticSize.None or Enum.AutomaticSize.Y
                            Gui.Size = UDim2.new(1, 0, 0, 0)

                            if HasFill then
                                if not (Section.Items.UIFlexItem and Section.Items.UIFlexItem.Instance) then
                                    Section.Items.UIFlexItem = Library:Create("UIFlexItem", {Parent = Gui; FlexMode = Enum.UIFlexMode.Custom; GrowRatio = Section.Fill; ShrinkRatio = Section.Fill})
                                end
                            elseif not (Section.Items.UIFlexItem and Section.Items.UIFlexItem.Instance) then
                                Section.Items.UIFlexItem = Library:Create("UIFlexItem", {Parent = Gui; FlexMode = Enum.UIFlexMode.None})
                            end

                            Section:SaveSectionLayout()
                        end

                        local FillSides = {}
                        for _, Section in Tab.Sections or {} do
                            if type(Section.Fill) == "number" and Section.Fill > 0 and Section.Side then
                                FillSides[Section.Side] = true
                            end
                        end

                        for Side in FillSides do
                            Tab:EnableColumnFill(Side)
                        end
                    end
                end

                Library.MakeSectionLayoutFlag = function(self, Data, Text, Side)
                    Data = Data or {}

                    if Data.Flag or Data.LayoutFlag then
                        return Data.Flag or Data.LayoutFlag
                    end

                    local Tab = self
                    local GroupName = (Tab.Group and (Tab.Group.Text or Tab.Group.Title or Tab.Group.Name)) or "Group"
                    local TabName = Tab.Text or Tab.Title or Tab.Name or "Tab"

                    return string.format("SectionLayout/%s/%s/%s/%s", tostring(GroupName), tostring(TabName), tostring(Side or 1), tostring(Text or "Section"))
                end

                Library.FitSectionToContent = function(self)
                    return
                end

                Library.EnableColumnFill = function(self, Side)
                    if self.FillColumns[Side] then
                        return
                    end

                    self.FillColumns[Side] = true

                    local Column = self.Items[tostring(Side)]
                    local Layout = self.Items.HolderLayouts[Side]

                    if Column then
                        Column.Instance.AutomaticCanvasSize = Enum.AutomaticSize.None
                        Column.Instance.CanvasSize = UDim2.new(0, 0, 1, 0)
                    end

                    if Layout then
                        Layout.Instance.VerticalFlex = Enum.UIFlexAlignment.Fill
                    end
                end
            end

            do
                Library.IsLayoutFlagValue = function(self, Value)
                    return type(Value) == "table" and Value.X ~= nil and Value.Y ~= nil and Value.Key == nil and Value.Transparency == nil and Value.Active == nil and Value.SectionLayout ~= true
                end

                Library.SaveDefaultMenuLayouts = function(self)
                    self.DefaultMenuLayouts = {}

                    for Flag, Value in FlagsCache do
                        if self:IsLayoutFlagValue(Value) then
                            self.DefaultMenuLayouts[Flag] = {
                                X = Value.X,
                                Y = Value.Y,
                                XScale = Value.XScale,
                                YScale = Value.YScale,
                                Width = Value.Width,
                                Height = Value.Height,
                                WidthScale = Value.WidthScale,
                                HeightScale = Value.HeightScale,
                            }
                        end
                    end
                end

                Library.ResetMenuPositions = function(self)
                    if not self.DefaultMenuLayouts then
                        return
                    end

                    for Flag, Layout in self.DefaultMenuLayouts do
                        local Value = {
                            X = Layout.X,
                            Y = Layout.Y,
                            XScale = Layout.XScale,
                            YScale = Layout.YScale,
                            Width = Layout.Width,
                            Height = Layout.Height,
                            WidthScale = Layout.WidthScale,
                            HeightScale = Layout.HeightScale,
                        }

                        FlagsCache[Flag] = Value

                        if ConfigFlags[Flag] then
                            ConfigFlags[Flag](Value)
                        end
                    end
                end

            end
        end

        do
            Library.Items = Library:Create("ScreenGui", {Parent = gethui(), Name = "\0", Enabled = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true, DisplayOrder = 3});
            Library.HUD = Library:Create("ScreenGui", {Parent = gethui(), Name = "\0", Enabled = true, IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 5});
            Library.Other = Library:Create("ScreenGui", {Parent = gethui(), Name = "\0", Enabled = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true, DisplayOrder =2});
            Library.Elements = Library:Create("ScreenGui", {Parent = gethui(), Name = "\0", Enabled = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true, DisplayOrder = 4});

            local ChatConnectedColor = Color3.fromRGB(43, 232, 10)
            local ChatDisconnectedColor = Color3.fromRGB(232, 43, 10)
            local ChatDefaultAvatar = "rbxassetid://128193498106197"
            local ChatScrollImage = "rbxassetid://128205296381662"
            local ChatTitleIcon = "rbxassetid://138216071763228"
            local ChatInputIcon = "rbxassetid://137221434134904"
            local ChatSendIcon = "rbxassetid://77568172255959"
            local ChatStatusAssets = {
                online = "rbxassetid://124289209806608",
                idle = "rbxassetid://77490815037215",
                dnd = "rbxassetid://107524623915412",
            }

            local ChatNetworkConfig = getgenv().SableChatConfig or {
                Url = "ws://paid3.daki.cc:4285/chat",
                ReconnectDelay = 5,
                MaxReconnectDelay = 30,
            }
            local ChatAssetFolder = Library.Directory .. "/ChatAssets"
            local ChatAssetCache = {}

            Library.ChatNetworkConfig = ChatNetworkConfig
            pcall(makefolder, ChatAssetFolder)

            local function GetHttpRequest()
                return (syn and syn.request)
                    or (http and http.request)
                    or http_request
                    or request
            end

            local function GetWebSocketConnector()
                if WebSocket and type(WebSocket.connect) == "function" then
                    return WebSocket.connect
                end
                if websocket and type(websocket.connect) == "function" then
                    return websocket.connect
                end
                if syn and syn.websocket and type(syn.websocket.connect) == "function" then
                    return syn.websocket.connect
                end
            end

            local function RegisterCustomAsset(Path)
                local Register = getcustomasset or getsynasset
                if type(Register) ~= "function" then
                    return nil
                end

                local Ok, Asset = pcall(Register, Path)
                return Ok and Asset or nil
            end

            local function DownloadChatAsset(Url, Key)
                if type(Url) ~= "string" or Url == "" then
                    return nil
                end

                Key = tostring(Key or Url):gsub("[^%w_%-]", "_")
                if ChatAssetCache[Key] then
                    return ChatAssetCache[Key]
                end

                local Path = ChatAssetFolder .. "/" .. Key .. ".png"
                if not isfile(Path) then
                    local Request = GetHttpRequest()
                    local Body

                    if Request then
                        local Ok, Response = pcall(Request, {
                            Url = Url,
                            Method = "GET",
                            Headers = { ["Accept"] = "image/png,image/*;q=0.8" },
                        })
                        local Status = Ok and Response and (Response.StatusCode or Response.Status)
                        if Ok and Response and (not Status or (Status >= 200 and Status < 300)) then
                            Body = Response.Body
                        end
                    else
                        local Ok, Response = pcall(game.HttpGet, game, Url)
                        if Ok then
                            Body = Response
                        end
                    end

                    if type(Body) == "string" and #Body > 0 then
                        pcall(writefile, Path, Body)
                    end
                end

                if isfile(Path) then
                    ChatAssetCache[Key] = RegisterCustomAsset(Path)
                end

                return ChatAssetCache[Key]
            end

            local function ResolveChatProfile(Profile)
                Profile = type(Profile) == "table" and Profile or {}
                local DiscordId = tostring(Profile.discordId or "")
                local AvatarKey = tostring(Profile.avatarKey or "default")
                local AvatarAssetId = tostring(Profile.avatarAssetId or "")
                local DecorationKey = Profile.decorationKey and tostring(Profile.decorationKey)

                return {
                    DiscordId = DiscordId,
                    DisplayName = tostring(Profile.displayName or Profile.username or "Unknown"),
                    Avatar = AvatarAssetId:match("^%d+$") and ("rbxassetid://" .. AvatarAssetId)
                        or DownloadChatAsset(Profile.avatarUrl, DiscordId .. "_avatar_v2_" .. AvatarKey)
                        or ChatDefaultAvatar,
                    Decoration = DecorationKey and DownloadChatAsset(Profile.decorationUrl, DiscordId .. "_decoration_v2_" .. DecorationKey) or nil,
                    RoleName = Profile.roleName and tostring(Profile.roleName) or nil,
                    RoleColor = Profile.roleColor and tostring(Profile.roleColor) or nil,
                    Status = string.lower(tostring(Profile.status or "offline")),
                }
            end

            local function EscapeChatRichText(Value)
                return tostring(Value or "")
                    :gsub("&", "&amp;")
                    :gsub("<", "&lt;")
                    :gsub(">", "&gt;")
                    :gsub('"', "&quot;")
                    :gsub("'", "&apos;")
            end

            Library.GetChatAvatar = function(self, UserId)
                UserId = tonumber(UserId) or (LocalPlayer and LocalPlayer.UserId)

                if not UserId then
                    return ChatDefaultAvatar
                end

                local Ok, Url = pcall(function()
                    return Services.Players:GetUserThumbnailAsync(UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
                end)

                return (Ok and Url) or ChatDefaultAvatar
            end

            Library.UpdateSidePanels = function(self, Window, Force)
                Window = Window or self or Library.Window

                if not (Window and Window.Items and Window.Items.Menu and Window.SidePanels) then
                    return
                end

                local Menu = Window.Items.Menu.Instance
                if not Menu then
                    return
                end

                local Left = {}
                local Right = {}

                for _, Panel in Window.SidePanels do
                    if Panel and Panel.Visible and Panel.Items and Panel.Items.SideWindow then
                        if Panel.Side == "Left" then
                            table.insert(Left, Panel)
                        else
                            table.insert(Right, Panel)
                        end
                    end
                end

                local BoxScale = Window.BoxScale or 1
                local Height = Menu.AbsoluteSize.Y / BoxScale
                if Height <= 0 then
                    Height = Window.Size and Window.Size.Y.Offset or 394
                end

                local LayoutSide = function(Panels, Side)
                    if #Panels == 0 then
                        return
                    end

                    local Gap = Panels[1].Gap or 19
                    local StackGap = Panels[1].StackGap or 19
                    local Y = Menu.AbsolutePosition.Y + 58 * BoxScale
                    local Count = #Panels
                    local SlotHeight = Count == 1 and Height or math.max(80, math.floor((Height - StackGap * (Count - 1)) / Count))
                    local Used = 0

                    for Index, Panel in Panels do
                        local Frame = Panel.Items.SideWindow.Instance

                        local Width = Panel.Width or 365
                        local PanelHeight = Panel.Height or ((Index == Count) and (Height - Used) or SlotHeight)
                        local X = Side == "Left"
                            and (Menu.AbsolutePosition.X - (Gap + Width) * BoxScale)
                            or (Menu.AbsolutePosition.X + Menu.AbsoluteSize.X + Gap * BoxScale)

                        if Force or not Panel.UserDragged then
                            Frame.Size = Offset(Width, PanelHeight)
                            Frame.Position = Offset(X, Y + Used * BoxScale)
                            if Force then
                                Panel.UserDragged = false
                            end
                        end
                        Used += PanelHeight + (Index < Count and StackGap or 0)
                    end
                end

                LayoutSide(Left, "Left")
                LayoutSide(Right, "Right")
            end

            Library.CreateSideChrome = function(self, Window, Data)
                Data = Data or {}
                Window = Window or self.Window or self

                if not (Window and Window.Items and Window.Items.Menu) then
                    return
                end

                local Side = string.lower(tostring(Data.Side or "Right"))
                if Side ~= "left" then
                    Side = "right"
                end

                local Kind = Data.Kind or "Side"
                local DefaultWidth = Kind == "Preview" and 325 or 365
                local DefaultHeight = Kind == "Preview" and 358 or 394

                local Cfg = {
                    Kind = Kind,
                    Text = Data.Text or Data.Title or Data.Name or "Panel",
                    Icon = Data.Icon or ChatTitleIcon,
                    ShowIcon = Data.ShowIcon == true,
                    ShowStatus = Data.ShowStatus == true,
                    ShowClose = Data.ShowClose == true,
                    ShowUsername = Data.ShowUsername == true,
                    Visible = Data.Visible ~= false,
                    Connected = Data.Connected ~= false,
                    Width = Data.Width or DefaultWidth,
                    Height = Data.Height or DefaultHeight,
                    Gap = Data.Gap or 19,
                    StackGap = Data.StackGap or 19,
                    Side = Side == "left" and "Left" or "Right",
                    Username = Data.Username or (LocalPlayer and LocalPlayer.Name) or "Player",
                    Items = {},
                }

                local Items = Cfg.Items
                local ParentGui = Library.Items.Instance
                local CreateContent = Data.CreateContent ~= false

                local PositionFlag = Data.PositionFlag
                    or (Cfg.Kind == "Chat" and "Chat Box Position")
                    or (Cfg.Kind == "Preview" and "ESP Preview Position")
                    or (tostring(Cfg.Kind or "Side") .. " Position")

                Cfg.PositionFlag = PositionFlag
                Cfg.UserDragged = false

                Items.SideWindow = Library:Create("Frame", { Parent = ParentGui , Size = Pos(0, Cfg.Width, 0, Cfg.Height) , BorderSizePixel = 0 , BackgroundColor3 = Preset.OtherBackgrounds , Visible = Cfg.Visible , Active = true , ZIndex = 1 }):Draggify(PositionFlag, true):Resizify(PositionFlag)

                Library:Connect(Items.SideWindow.Instance.InputBegan, function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                        Cfg.UserDragged = true
                    end
                end)

                Items.BoxScale = Library:Create("UIScale", {Parent = Items.SideWindow.Instance; Scale = Window.BoxScale or 1})

                local SyncPanelSize = function()
                    local Size = Items.SideWindow.Instance.AbsoluteSize / Items.BoxScale.Instance.Scale
                    if Size.X > 0 and Size.Y > 0 then
                        Cfg.Width = math.floor(Size.X + 0.5)
                        Cfg.Height = math.floor(Size.Y + 0.5)
                    end
                end

                Library:Connect(Items.SideWindow.Instance:GetPropertyChangedSignal("AbsoluteSize"), SyncPanelSize)

                for _, Child in Items.SideWindow.Instance:GetChildren() do
                    if Child:IsA("GuiButton") and Child.ZIndex >= 99999 then
                        Library:Connect(Child.InputBegan, function(Input)
                            if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                                Cfg.UserDragged = true
                            end
                        end)
                        Library:Connect(Child.InputEnded, function(Input)
                            if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                                SyncPanelSize()
                            end
                        end)
                    end
                end

                Items.UICorner = Library:Create("UICorner", { TopLeftRadius = UDim.new(0, 6) , TopRightRadius = UDim.new(0, 6) , BottomRightRadius = UDim.new(0, 6) , BottomLeftRadius = UDim.new(0, 6) , Parent = Items.SideWindow.Instance })
                Items.SideBody = Library:Create("Frame", { Parent = Items.SideWindow.Instance , Size = Pos(1, 0, 1, 0) , BorderSizePixel = 0 , BackgroundTransparency = 1 })
                Items.ContentLayout = Library:Create("UIListLayout", { Parent = Items.SideBody.Instance , SortOrder = Enum.SortOrder.LayoutOrder , HorizontalFlex = Enum.UIFlexAlignment.Fill })

                Items.Topbar = Library:Create("Frame", { Parent = Items.SideBody.Instance , LayoutOrder = 1 , Size = Pos(1, 0, 0, 43) , BorderSizePixel = 0 })
                Items.TopbarGradient = Library:Create("UIGradient", { Rotation = 90 , Parent = Items.Topbar.Instance , Color = ColorSeq{ColorKey(0, Color3.fromRGB(36, 31, 37)), ColorKey(1, Color3.fromRGB(30, 26, 31))} })
                Items.TopbarCorner = Library:Create("UICorner", { TopLeftRadius = UDim.new(0, 6) , TopRightRadius = UDim.new(0, 6) , BottomRightRadius = UDim.new(0, 0) , BottomLeftRadius = UDim.new(0, 0) , Parent = Items.Topbar.Instance })
                Items.Seperator = Library:Create("Frame", { Parent = Items.Topbar.Instance , Position = Pos(0, 0, 1, -1) , Size = Pos(1, 0, 0, 1) , BorderSizePixel = 0 , BackgroundColor3 = Preset.Inline })
                Items.TopbarShadow = Library:Create("UIShadow", { Parent = Items.Topbar.Instance , Transparency = 0.8600000143051147 , BlurRadius = UDim.new(0, 20) })

                Items.LeftTitleHolder = Library:Create("Frame", { AnchorPoint = Vec(0, 0.5) , Parent = Items.Topbar.Instance , BackgroundTransparency = 1 , Position = Pos(0, Cfg.ShowIcon and -6 or 0, 0.5, 1) , BorderSizePixel = 0 , AutomaticSize = Enum.AutomaticSize.XY })
                Items.LeftTitleLayout = Library:Create("UIListLayout", { Parent = Items.LeftTitleHolder.Instance , Padding = UDim.new(0, 10) , SortOrder = Enum.SortOrder.LayoutOrder , FillDirection = Enum.FillDirection.Horizontal })

                if Cfg.ShowIcon then
                    Items.TitleIcon = Library:Create("ImageLabel", { Parent = Items.LeftTitleHolder.Instance , Image = Cfg.Icon , ImageColor3 = Preset.Accent , BackgroundTransparency = 1 , Size = Pos(0, 16, 0, 16) , BorderSizePixel = 0 })
                end

                Items.LeftTitlePadding = Library:Create("UIPadding", { PaddingBottom = UDim.new(0, 1) , PaddingLeft = UDim.new(0, 19) , Parent = Items.LeftTitleHolder.Instance })
                Items.LeftTextHolder = Library:Create("Frame", { Parent = Items.LeftTitleHolder.Instance , BackgroundTransparency = 1 , BorderSizePixel = 0 , AutomaticSize = Enum.AutomaticSize.XY })
                Items.LeftTextLayout = Library:Create("UIListLayout", { Parent = Items.LeftTextHolder.Instance , SortOrder = Enum.SortOrder.LayoutOrder })
                Items.Title = Library:Create("TextLabel", { FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal) , TextColor3 = Preset.TextColor , Text = Cfg.Text , Parent = Items.LeftTextHolder.Instance , BackgroundTransparency = 1 , TextXAlignment = Enum.TextXAlignment.Left , BorderSizePixel = 0 , AutomaticSize = Enum.AutomaticSize.XY , TextSize = 17 , RichText = true })
                Items.TitlePadding = Library:Create("UIPadding", { PaddingBottom = UDim.new(0, 2) , PaddingRight = UDim.new(0, 1) , Parent = Items.Title.Instance })
                Items.LeftTextHolderPadding = Library:Create("UIPadding", { PaddingTop = UDim.new(0, -1) , Parent = Items.LeftTextHolder.Instance })

                if Cfg.ShowStatus or Cfg.ShowClose or Cfg.ShowUsername then
                    Items.RightTitleHolder = Library:Create("Frame", { AnchorPoint = Vec(1, 0.5) , Parent = Items.Topbar.Instance , BackgroundTransparency = 1 , Position = Pos(1, -11, 0.5, 1) , BorderSizePixel = 0 , AutomaticSize = Enum.AutomaticSize.XY })
                    Items.RightTitleLayout = Library:Create("UIListLayout", { Parent = Items.RightTitleHolder.Instance , Padding = UDim.new(0, 14) , SortOrder = Enum.SortOrder.LayoutOrder , FillDirection = Enum.FillDirection.Horizontal , VerticalAlignment = Enum.VerticalAlignment.Center })
                    Items.RightTitlePadding = Library:Create("UIPadding", { PaddingBottom = UDim.new(0, 1) , PaddingLeft = UDim.new(0, 19) , Parent = Items.RightTitleHolder.Instance })

                    if Cfg.ShowStatus then
                        Items.StatusLabel = Library:Create("TextLabel", { LayoutOrder = -100 , FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal) , TextColor3 = Preset.Unselected , Text = "Connected" , Parent = Items.RightTitleHolder.Instance , BackgroundTransparency = 1 , TextXAlignment = Enum.TextXAlignment.Left , BorderSizePixel = 0 , AutomaticSize = Enum.AutomaticSize.XY , TextSize = 17 , RichText = true })
                        Items.StatusLabelPadding = Library:Create("UIPadding", { PaddingTop = UDim.new(0, 2) , PaddingBottom = UDim.new(0, 5) , PaddingRight = UDim.new(0, -1) , Parent = Items.StatusLabel.Instance })
                        Items.StatusIndicatorHolder = Library:Create("Frame", { LayoutOrder = -1 , Parent = Items.RightTitleHolder.Instance , BackgroundTransparency = 1 , Size = Pos(0, 16, 0, 16) , BorderSizePixel = 0 })
                        Items.StatusIndicatorHolderPadding = Library:Create("UIPadding", { PaddingTop = UDim.new(0, -1) , Parent = Items.StatusIndicatorHolder.Instance })
                        Items.StatusIndicator = Library:Create("Frame", { Parent = Items.StatusIndicatorHolder.Instance , Size = Pos(0, 16, 0, 16) , BorderSizePixel = 0 , BackgroundColor3 = ChatConnectedColor })
                        Items.StatusCorner = Library:Create("UICorner", { CornerRadius = UDim.new(1, 0) , Parent = Items.StatusIndicator.Instance })
                        Items.StatusStroke = Library:Create("UIStroke", { Color = ChatConnectedColor , Thickness = 2 , Transparency = 0.7300000190734863 , Parent = Items.StatusIndicator.Instance })
                        Items.StatusShadow = Library:Create("UIShadow", { Parent = Items.StatusIndicator.Instance , Transparency = 0.5 , BlurRadius = UDim.new(0, 5) , Color = ChatConnectedColor })
                    end

                    if Cfg.ShowClose then
                        Items.Close = Library:Create("TextLabel", { LayoutOrder = 10 , FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal) , TextColor3 = Preset.TextColor , Text = "×" , Parent = Items.RightTitleHolder.Instance , BackgroundTransparency = 1 , TextXAlignment = Enum.TextXAlignment.Center , BorderSizePixel = 0 , AutomaticSize = Enum.AutomaticSize.XY , TextSize = 20 , Active = true , RichText = true })
                        Items.ClosePadding = Library:Create("UIPadding", { PaddingTop = UDim.new(0, -2) , PaddingBottom = UDim.new(0, 1) , PaddingRight = UDim.new(0, 1) , Parent = Items.Close.Instance })
                    
                        Items.Close:OnHover(function()
                            Items.Close:Tween({TextColor3 = Preset.Accent})
                        end, function()
                            Items.Close:Tween({TextColor3 = Preset.TextColor})
                        end)
                    
                        Items.Close:OnClick(function()
                            if type(Data.OnClose) == "function" then
                                Data.OnClose(Cfg)
                            elseif ConfigFlags and ConfigFlags["Chat Box"] then
                                ConfigFlags["Chat Box"](false)
                            else
                                Cfg.SetVisible(false)
                            end
                        end)
                    elseif Cfg.ShowUsername then
                        Items.UsernameHolder = Library:Create("Frame", { LayoutOrder = 0 , Parent = Items.RightTitleHolder.Instance , BackgroundTransparency = 1 , BorderSizePixel = 0 , AutomaticSize = Enum.AutomaticSize.X , Size = Pos(0, 0, 0, 17) })
                        Items.UsernameLayout = Library:Create("UIListLayout", { Parent = Items.UsernameHolder.Instance , SortOrder = Enum.SortOrder.LayoutOrder })
                        Items.Username = Library:Create("TextLabel", { FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal) , TextColor3 = Preset.TextColor , Text = Cfg.Username , Parent = Items.UsernameHolder.Instance , BackgroundTransparency = 1 , TextXAlignment = Enum.TextXAlignment.Left , BorderSizePixel = 0 , AutomaticSize = Enum.AutomaticSize.X , Size = Pos(0, 0, 0, 17) , TextSize = 17 , RichText = true })
                        Items.UsernamePadding = Library:Create("UIPadding", { PaddingTop = UDim.new(0, 1) , PaddingBottom = UDim.new(0, 3) , PaddingRight = UDim.new(0, 1) , Parent = Items.Username.Instance })
                        Items.UsernameHolderPadding = Library:Create("UIPadding", { PaddingTop = UDim.new(0, -1) , Parent = Items.UsernameHolder.Instance })
                    end
                end

                Items.Inner = Library:Create("Frame", { Parent = Items.SideBody.Instance , LayoutOrder = 2 , BackgroundTransparency = 1 , Size = Pos(0, 100, 0, 100) , BorderSizePixel = 0 })
                Items.InnerFlex = Library:Create("UIFlexItem", { Parent = Items.Inner.Instance , FlexMode = Enum.UIFlexMode.Fill })
                Items.InnerPadding = Library:Create("UIPadding", { PaddingTop = UDim.new(0, Data.InnerPaddingTop or 17) , PaddingBottom = UDim.new(0, Data.InnerPaddingBottom or 19) , PaddingRight = UDim.new(0, Data.InnerPaddingRight or 19) , PaddingLeft = UDim.new(0, Data.InnerPaddingLeft or 19) , Parent = Items.Inner.Instance })
                Items.InnerLayout = Library:Create("UIListLayout", { Parent = Items.Inner.Instance , Padding = UDim.new(0, Data.InnerLayoutPadding or 19) , SortOrder = Enum.SortOrder.LayoutOrder , HorizontalFlex = Enum.UIFlexAlignment.Fill })

                if CreateContent then
                    Items.InnerLayout.Instance.VerticalFlex = Enum.UIFlexAlignment.Fill
                    Items.Content = Library:Create("Frame", { Parent = Items.Inner.Instance , LayoutOrder = 1 , BackgroundTransparency = 1 , Size = Pos(1, 0, 0, 0) , BorderSizePixel = 0 , ClipsDescendants = true })
                    Items.ContentFlex = Library:Create("UIFlexItem", { Parent = Items.Content.Instance , FlexMode = Enum.UIFlexMode.Fill })
                    Items.Elements = Items.Content
                end

                Cfg.UpdateAlignment = function(Force)
                    Library:UpdateSidePanels(Window, Force == true)
                end

                Cfg.SetVisible = function(Bool)
                    Cfg.Visible = Bool ~= false
                    Items.SideWindow.Instance.Visible = Cfg.Visible

                    if Cfg.Visible and not Cfg.UserDragged then
                        task.defer(Cfg.UpdateAlignment)
                    elseif not Cfg.Visible then
                        task.defer(function()
                            Library:UpdateSidePanels(Window)
                        end)
                    end
                end

                Cfg.SetTitle = function(self, Text)
                    if type(self) == "string" or type(self) == "number" then
                        Text = self
                    end
                    Cfg.Text = tostring(Text or Cfg.Text)
                    if Items.Title then
                        Items.Title.Instance.Text = Cfg.Text
                    end
                end

                Window.SidePanels = Window.SidePanels or {}
                table.insert(Window.SidePanels, Cfg)

                Cfg.SetVisible(Cfg.Visible)
                task.defer(function()
                    Cfg.UpdateAlignment(true)
                end)

                return Cfg
            end

            Library.CreateChatBox = function(self, Window, Data)
                Data = Data or {}
                Window = Window or self.Window or self

                if not (Window and Window.Items and Window.Items.Menu) then
                    return
                end

                if type(Window.ChatBox) == "table" then
                    return Window.ChatBox
                end

                local MenuItems = Window.Items
                local Chrome = Library:CreateSideChrome(Window, {
                    Kind = "Chat",
                    Text = Data.Text or Data.Title or Data.Name or "Chat",
                    Icon = Data.Icon or ChatTitleIcon,
                    ShowIcon = true,
                    ShowStatus = true,
                    ShowClose = true,
                    ShowUsername = false,
                    CreateContent = false,
                    Side = Data.Side or "Right",
                    Visible = Data.Visible ~= false,
                    Connected = Data.Connected ~= false,
                    Width = game:GetService("UserInputService").TouchEnabled and 220 or Data.Width or 365,
                    Height = game:GetService("UserInputService").TouchEnabled and 240 or Data.Height or 394,
                    Gap = Data.Gap or 19,
                    Username = Data.Username or (LocalPlayer and LocalPlayer.Name) or "Player",
                    OnClose = function(Panel)
                        if ConfigFlags and ConfigFlags["Chat Box"] then
                            ConfigFlags["Chat Box"](false)
                        elseif Panel and Panel.SetVisible then
                            Panel.SetVisible(false)
                        end
                    end,
                })

                if not Chrome then
                    return
                end

                local ChatCfg = Chrome
                ChatCfg.MessageCount = 0
                ChatCfg.Messages = {}
                ChatCfg.RenderedBubbles = {}
                ChatCfg.WindowStart = 1
                ChatCfg.WindowEnd = 0
                ChatCfg.Connected = Data.Connected ~= false
                ChatCfg.ConnectedCount = 0

                local ChatRenderWindow = Data.RenderWindow or 40
                local ChatScrollEdgePx = 56
                local ChatWindowStep = 12
                local ChatScrollAdjusting = false

                local Items = ChatCfg.Items
                Items.ChatBoxWindow = Items.SideWindow
                Items.ChatIcon = Items.TitleIcon
                Items.ChatTitle = Items.Title
                Items.ChatTitlePadding = Items.TitlePadding

                Items.BubbleHolder = Library:Create("ScrollingFrame", { Parent = Items.Inner.Instance , LayoutOrder = 1 , BackgroundTransparency = 1 , Size = Pos(1, 0, 1, -(37 + (Data.InnerLayoutPadding or 19))) , BorderSizePixel = 0 , Active = true , CanvasSize = Pos(0, 0, 0, 0) , AutomaticCanvasSize = Enum.AutomaticSize.Y , ScrollBarThickness = 2 , ScrollBarImageColor3 = Preset.Accent , ScrollBarImageTransparency = 0 , TopImage = ChatScrollImage , MidImage = ChatScrollImage , BottomImage = ChatScrollImage , ClipsDescendants = true })

                local BubblePadBottom = 7
                local BubblePadBottomScrollExtra = 3

                Items.BubblePadding = Library:Create("UIPadding", { Parent = Items.BubbleHolder.Instance , PaddingBottom = UDim.new(0, BubblePadBottom) , PaddingRight = UDim.new(0, 0) })
                Items.BubbleLayout = Library:Create("UIListLayout", { Parent = Items.BubbleHolder.Instance , Padding = UDim.new(0, 19) , SortOrder = Enum.SortOrder.LayoutOrder })

                local UpdateScrollPadding = function()
                    local Holder = Items.BubbleHolder.Instance
                    local Padding = Items.BubblePadding.Instance
                    local ScrollVisible = Holder.AbsoluteCanvasSize.Y > Holder.AbsoluteWindowSize.Y + 1
                    Padding.PaddingRight = UDim.new(0, ScrollVisible and 19 or 0)
                end

                Library:Connect(Items.BubbleHolder.Instance:GetPropertyChangedSignal("AbsoluteCanvasSize"), UpdateScrollPadding)
                Library:Connect(Items.BubbleHolder.Instance:GetPropertyChangedSignal("AbsoluteWindowSize"), UpdateScrollPadding)
                task.defer(UpdateScrollPadding)

                Items.Outline = Library:Create("Frame", { Parent = Items.Inner.Instance , LayoutOrder = 2 , Size = Pos(1, 0, 0, 37) , BorderSizePixel = 0 , BackgroundColor3 = Preset.OtherBackgrounds , Active = true })
                Items.OutlineCorner = Library:Create("UICorner", { TopLeftRadius = UDim.new(0, 4) , TopRightRadius = UDim.new(0, 4) , BottomRightRadius = UDim.new(0, 4) , BottomLeftRadius = UDim.new(0, 4) , Parent = Items.Outline.Instance })
                Items.OutlineStroke = Library:Create("UIStroke", { Color = Preset.Inline , BorderOffset = UDim.new(0, -1) , Parent = Items.Outline.Instance })
                Items.OutlineGradient = Library:Create("UIGradient", { Rotation = -87 , Parent = Items.Outline.Instance , Color = ColorSeq{ColorKey(0, Color3.fromRGB(255, 255, 255)), ColorKey(1, Color3.fromRGB(252, 252, 252))} })
                Items.OutlineShadow = Library:Create("UIShadow", { Parent = Items.Outline.Instance , Transparency = 0.8600000143051147 , BlurRadius = UDim.new(0, 20) })
                Items.OutlineStroke2 = Library:Create("UIStroke", { Color = Preset.Inline , BorderOffset = UDim.new(0, -2) , Parent = Items.Outline.Instance , Transparency = 0.7599999904632568 })
                Items.OutlineLayout = Library:Create("UIListLayout", { Parent = Items.Outline.Instance , Padding = UDim.new(0, 9) , FillDirection = Enum.FillDirection.Horizontal , VerticalAlignment = Enum.VerticalAlignment.Center , SortOrder = Enum.SortOrder.LayoutOrder })
                Items.OutlinePadding = Library:Create("UIPadding", { PaddingLeft = UDim.new(0, 11) , PaddingRight = UDim.new(0, 13) , Parent = Items.Outline.Instance })
                Items.InputIcon = Library:Create("ImageLabel", { LayoutOrder = -1 , Parent = Items.Outline.Instance , Image = ChatInputIcon , ImageColor3 = Preset.Unselected , BackgroundTransparency = 1 , Size = Pos(0, 16, 0, 16) , BorderSizePixel = 0 })
                Items.Input = Library:Create("TextBox", { LayoutOrder = 0 , FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal) , TextColor3 = Preset.Unselected , Text = "" , PlaceholderText = "Type here..." , PlaceholderColor3 = Preset.Unselected , Parent = Items.Outline.Instance , BackgroundTransparency = 1 , TextXAlignment = Enum.TextXAlignment.Left , BorderSizePixel = 0 , Size = Pos(0, 0, 1, 0) , AutomaticSize = Enum.AutomaticSize.None , TextSize = 16 , ClearTextOnFocus = false , ClipsDescendants = true , TextTruncate = Enum.TextTruncate.AtEnd , RichText = false })
                Items.InputFlex = Library:Create("UIFlexItem", { Parent = Items.Input.Instance , FlexMode = Enum.UIFlexMode.Fill })
                Items.SendIcon = Library:Create("ImageLabel", { LayoutOrder = 1 , Parent = Items.Outline.Instance , Image = ChatSendIcon , ImageColor3 = Preset.Unselected , BackgroundTransparency = 1 , Size = Pos(0, 20, 0, 20) , BorderSizePixel = 0 , Active = true })

                ChatCfg.Focused = false
                ChatCfg.Hovering = false
                ChatCfg.SendHovering = false

                local UpdateInputColors = function()
                    local Color = Preset.Unselected

                    if ChatCfg.Focused then
                        Color = Preset.Accent
                    elseif ChatCfg.Hovering then
                        Color = Preset.TextColor
                    end

                    Items.Input:Tween({TextColor3 = Color})
                    Items.InputIcon:Tween({ImageColor3 = Color})
                end

                local UpdateSendColor = function(FlashAccent)
                    local Color = Preset.Unselected

                    if FlashAccent then
                        Color = Preset.Accent
                    elseif ChatCfg.SendHovering then
                        Color = Preset.TextColor
                    end

                    Items.SendIcon:Tween({ImageColor3 = Color})
                end

                Library:RegisterThemeRefresh(function()
                    if not (Items.Input and Items.Input.Instance and Items.Input.Instance.Parent) then
                        return
                    end

                    local Color = Preset.Unselected
                    if ChatCfg.Focused then
                        Color = Preset.Accent
                    elseif ChatCfg.Hovering then
                        Color = Preset.TextColor
                    end
                    Items.Input.Instance.TextColor3 = Color
                    Items.InputIcon.Instance.ImageColor3 = Color

                    local SendColor = ChatCfg.SendHovering and Preset.TextColor or Preset.Unselected
                    Items.SendIcon.Instance.ImageColor3 = SendColor

                    if Items.BubbleHolder then
                        Items.BubbleHolder.Instance.ScrollBarImageColor3 = Preset.Accent
                    end
                    if Items.ChatIcon or Items.TitleIcon then
                        local Icon = Items.ChatIcon or Items.TitleIcon
                        Icon.Instance.ImageColor3 = Preset.Accent
                    end
                end)

                Items.Outline:OnHover(function()
                    ChatCfg.Hovering = true
                    UpdateInputColors()
                end, function()
                    ChatCfg.Hovering = false
                    UpdateInputColors()
                end)

                Items.SendIcon:OnHover(function()
                    ChatCfg.SendHovering = true
                    UpdateSendColor()
                end, function()
                    ChatCfg.SendHovering = false
                    UpdateSendColor()
                end)

                Items.Input.Instance.Focused:Connect(function()
                    ChatCfg.Focused = true
                    UpdateInputColors()
                end)

                local SendMessage

                Items.Input.Instance.FocusLost:Connect(function(EnterPressed)
                    ChatCfg.Focused = false
                    UpdateInputColors()

                    if EnterPressed then
                        SendMessage()
                    end
                end)

                Items.Outline:OnClick(function()
                    Items.Input.Instance:CaptureFocus()
                end)

                ChatCfg.SetConnected = function(Bool, Count)
                    ChatCfg.Connected = Bool ~= false
                    if Count ~= nil then
                        ChatCfg.ConnectedCount = math.max(0, tonumber(Count) or 0)
                    end
                    local Color = ChatCfg.Connected and ChatConnectedColor or ChatDisconnectedColor

                    if Items.StatusIndicator then
                        Items.StatusIndicator.Instance.BackgroundColor3 = Color
                    end
                    if Items.StatusStroke then
                        Items.StatusStroke.Instance.Color = Color
                    end
                    if Items.StatusShadow then
                        Items.StatusShadow.Instance.Color = Color
                    end
                    if Items.StatusLabel then
                        Items.StatusLabel.Instance.Text = ChatCfg.Connected
                            and (tostring(ChatCfg.ConnectedCount or 0) .. " Connected")
                            or "Disconnected"
                    end
                end

                ChatCfg.SetStatusText = function(Text, IsError)
                    if Items.StatusLabel then
                        Items.StatusLabel.Instance.Text = tostring(Text or "")
                    end

                    local Color = IsError and ChatDisconnectedColor
                        or (ChatCfg.Connected and ChatConnectedColor or ChatDisconnectedColor)
                    if Items.StatusIndicator then
                        Items.StatusIndicator.Instance.BackgroundColor3 = Color
                    end
                    if Items.StatusStroke then
                        Items.StatusStroke.Instance.Color = Color
                    end
                    if Items.StatusShadow then
                        Items.StatusShadow.Instance.Color = Color
                    end
                end

                local RenderedCount = function()
                    local Start = ChatCfg.WindowStart or 1
                    local Finish = ChatCfg.WindowEnd or 0
                    if Finish < Start then
                        return 0
                    end
                    return Finish - Start + 1
                end

                ChatCfg.SyncBubbleCanvas = function()
                    local Padding = Items.BubblePadding.Instance
                    local Count = RenderedCount()
                    if Count <= 0 then
                        Count = ChatCfg.MessageCount
                    end
                    Padding.PaddingBottom = UDim.new(0, BubblePadBottom + BubblePadBottomScrollExtra * Count)
                    UpdateScrollPadding()
                end

                local DestroyRenderedBubble = function(Index)
                    local Bubble = ChatCfg.RenderedBubbles[Index]
                    if Bubble and Bubble.Instance then
                        Bubble.Instance:Destroy()
                    end
                    ChatCfg.RenderedBubbles[Index] = nil
                end

                local CreateBubbleInstance = function(Msg, Animate)
                    local Side = Msg.Side
                    local Username = Msg.Username
                    local Text = Msg.Text
                    local Icon = Msg.Icon
                    local Decoration = Msg.Decoration
                    local DiscordId = Msg.DiscordId
                    local Status = Msg.Status
                    local Order = Msg.Order
                    local IsRight = Side == "Right"

                    local Bubble = Library:Create("Frame", { Parent = Items.BubbleHolder.Instance , LayoutOrder = Order , BackgroundTransparency = 1 , Size = Pos(1, 6, 0, 0) , BorderSizePixel = 0 , AutomaticSize = Enum.AutomaticSize.Y })
                    Library:Create("UIListLayout", { Parent = Bubble.Instance , SortOrder = Enum.SortOrder.LayoutOrder })

                    local AnimPad = Library:Create("UIPadding", { Parent = Bubble.Instance , PaddingTop = UDim.new(0, Animate and -10 or 0) })

                    local TitleHolder = Library:Create("Frame", { Parent = Bubble.Instance , BackgroundTransparency = 1 , Size = Pos(1, 0, 0, 0) , BorderSizePixel = 0 , AutomaticSize = Enum.AutomaticSize.Y })
                    Library:Create("UIListLayout", { Parent = TitleHolder.Instance , Padding = UDim.new(0, 9) , FillDirection = Enum.FillDirection.Horizontal , HorizontalAlignment = IsRight and Enum.HorizontalAlignment.Right or Enum.HorizontalAlignment.Left , SortOrder = Enum.SortOrder.LayoutOrder })

                    local TitleSidePad = 0
                    if IsRight then
                        TitleSidePad = 6
                        Library:Create("UIPadding", { Parent = TitleHolder.Instance , PaddingRight = UDim.new(0, TitleSidePad) })
                    end

                    local StartTransparency = Animate and 1 or 0
                    local AvatarSize = 32
                    local AvatarHolderSize = 46
                    local AvatarHolder = Library:Create("Frame", { LayoutOrder = IsRight and 1 or 0 , Parent = TitleHolder.Instance , BackgroundTransparency = 1 , Size = Pos(0, AvatarHolderSize, 0, AvatarHolderSize) , BorderSizePixel = 0 })
                    local Avatar = Library:Create("ImageLabel", { Parent = AvatarHolder.Instance , AnchorPoint = Vec(0.5, 0.5) , Position = Pos(0.5, 0, 0.5, 0) , BackgroundColor3 = Preset.SectionBackground , Size = Pos(0, AvatarSize, 0, AvatarSize) , BorderSizePixel = 0 , Image = Icon , ImageTransparency = 0 , ZIndex = AvatarHolder.Instance.ZIndex + 1 })
                    Library:Create("UICorner", { CornerRadius = UDim.new(1, 0) , Parent = Avatar.Instance })
                    Library:Create("UIShadow", { Parent = Avatar.Instance , Transparency = 0.8899999856948853 , BlurRadius = UDim.new(0, 20) })

                    if Decoration then
                        Library:Create("ImageLabel", { Parent = AvatarHolder.Instance , AnchorPoint = Vec(0.5, 0.5) , Position = Pos(0.5, 0, 0.5, 0) , Size = Pos(0, AvatarHolderSize, 0, AvatarHolderSize) , BackgroundTransparency = 1 , BorderSizePixel = 0 , Image = Decoration , ImageTransparency = 0 , ZIndex = AvatarHolder.Instance.ZIndex + 2 })
                    end

                    local StatusAsset = ChatStatusAssets[Status]
                    Library:Create("ImageLabel", { Parent = AvatarHolder.Instance , AnchorPoint = Vec(0.5, 0.5) , Position = Pos(0.5, 13, 0.5, 13) , Size = Pos(0, 14, 0, 14) , BackgroundTransparency = 1 , BorderSizePixel = 0 , Image = StatusAsset or "" , ImageTransparency = 0 , Visible = StatusAsset ~= nil , ZIndex = AvatarHolder.Instance.ZIndex + 3 })

                    local TextAlign = IsRight and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
                    local TextHolder = Library:Create("Frame", { LayoutOrder = 0 , Parent = TitleHolder.Instance , BackgroundTransparency = 1 , BorderSizePixel = 0 , AutomaticSize = Enum.AutomaticSize.XY , Size = Pos(0, 0, 0, 0) })
                    Library:Create("UIListLayout", { Parent = TextHolder.Instance , Padding = UDim.new(0, 4) , FillDirection = Enum.FillDirection.Vertical , HorizontalAlignment = IsRight and Enum.HorizontalAlignment.Right or Enum.HorizontalAlignment.Left , SortOrder = Enum.SortOrder.LayoutOrder })
                    Library:Create("UIPadding", { Parent = TextHolder.Instance , PaddingTop = UDim.new(0, -3) })

                    local NameLabel = Library:Create("TextLabel", { LayoutOrder = 0 , FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal) , TextColor3 = Preset.TextColor , Text = Username , Parent = TextHolder.Instance , BackgroundTransparency = 1 , TextTransparency = StartTransparency , TextXAlignment = TextAlign , BorderSizePixel = 0 , AutomaticSize = Enum.AutomaticSize.XY , TextSize = 16 , RichText = true })
                    Library:Create("UIPadding", { Parent = NameLabel.Instance , PaddingBottom = UDim.new(0, 2) , PaddingRight = UDim.new(0, 1) })

                    local BubblePad = 10
                    local BubblePadH = BubblePad * 2
                    local MessageFont = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
                    local MessageTextSize = 16

                    local TextBubble = Library:Create("Frame", { LayoutOrder = 1 , Parent = TextHolder.Instance , BackgroundColor3 = Preset.SectionBackground , BackgroundTransparency = StartTransparency , BorderSizePixel = 0 , Size = Pos(0, 0, 0, 0) , AutomaticSize = Enum.AutomaticSize.XY })
                    Library:Create("UIPadding", { Parent = TextBubble.Instance , PaddingTop = UDim.new(0, BubblePad) , PaddingBottom = UDim.new(0, BubblePad) , PaddingLeft = UDim.new(0, BubblePad) , PaddingRight = UDim.new(0, BubblePad) })
                    Library:Create("UICorner", { CornerRadius = UDim.new(0, 8) , Parent = TextBubble.Instance })
                    Library:Create("UIShadow", { Parent = TextBubble.Instance , Transparency = 0.9200000166893005 , BlurRadius = UDim.new(0, 20) })

                    local TextWritten = Library:Create("TextLabel", { FontFace = MessageFont , TextColor3 = Preset.Unselected , Text = Text , Parent = TextBubble.Instance , BackgroundTransparency = 1 , TextTransparency = StartTransparency , TextXAlignment = TextAlign , BorderSizePixel = 0 , Size = Pos(0, 0, 0, 0) , AutomaticSize = Enum.AutomaticSize.XY , TextSize = MessageTextSize , TextWrapped = false , RichText = false })

                    local MeasureMessageText = function(MaxTextWidth)
                        local Width = math.max(1, MaxTextWidth or 10000)

                        local Ok, Bounds = pcall(function()
                            local Params = Instance.new("GetTextBoundsParams")
                            Params.Text = Text
                            Params.Font = MessageFont
                            Params.Size = MessageTextSize
                            Params.Width = Width
                            return Services.TextService:GetTextBoundsAsync(Params)
                        end)

                        if Ok and typeof(Bounds) == "Vector2" then
                            return Bounds
                        end

                        TextWritten.Instance.TextWrapped = Width < 10000
                        TextWritten.Instance.AutomaticSize = Enum.AutomaticSize.None
                        TextWritten.Instance.Size = UDim2.fromOffset(Width, 0)

                        local TextBounds = TextWritten.Instance.TextBounds
                        if TextBounds.Y > 0 then
                            return TextBounds
                        end

                        return Services.TextService:GetTextSize(Text, MessageTextSize, Enum.Font.GothamMedium, Vec(Width, 10000))
                    end

                    local ApplyBubbleHeight = function(BubbleWidth, Wrapped)
                        local TextWidth = math.max(1, (Wrapped and (BubbleWidth - BubblePadH)) or 10000)
                        local Bounds = MeasureMessageText(TextWidth)
                        local TextH = math.max(MessageTextSize, math.ceil(Bounds.Y))
                        local TextW = Wrapped and math.max(1, BubbleWidth - BubblePadH) or math.max(1, math.ceil(Bounds.X))

                        TextWritten.Instance.TextWrapped = Wrapped == true
                        TextWritten.Instance.AutomaticSize = Enum.AutomaticSize.None
                        TextWritten.Instance.Size = Wrapped and UDim2.new(1, 0, 0, TextH) or UDim2.fromOffset(TextW, TextH)

                        if Wrapped then
                            TextBubble.Instance.AutomaticSize = Enum.AutomaticSize.Y
                            TextBubble.Instance.Size = UDim2.fromOffset(BubbleWidth, 0)
                        else
                            TextBubble.Instance.AutomaticSize = Enum.AutomaticSize.XY
                            TextBubble.Instance.Size = UDim2.fromOffset(0, 0)
                        end
                    end

                    local function ApplyBubbleSize()
                        if not (Bubble.Instance and Bubble.Instance.Parent) then
                            return
                        end

                        local Holder = Items.BubbleHolder.Instance
                        local ScrollPad = (Items.BubblePadding and Items.BubblePadding.Instance.PaddingRight.Offset) or 0
                        local MaxBubbleWidth = math.max(40, Holder.AbsoluteSize.X - ScrollPad - TitleSidePad - AvatarHolderSize - 9)
                        local Natural = MeasureMessageText(10000)
                        local NaturalWidth = math.max(1, math.ceil(Natural.X) + BubblePadH)

                        if NaturalWidth > MaxBubbleWidth then
                            ApplyBubbleHeight(MaxBubbleWidth, true)
                        else
                            ApplyBubbleHeight(NaturalWidth, false)
                        end
                    end

                    ApplyBubbleSize()
                    task.defer(ApplyBubbleSize)

                    if Animate then
                        NameLabel:Tween({TextTransparency = 0})
                        TextBubble:Tween({BackgroundTransparency = 0})
                        TextWritten:Tween({TextTransparency = 0})
                        AnimPad:Tween({PaddingTop = UDim.new(0, 0)})
                    end

                    return Bubble
                end

                local ApplyRenderWindow = function(NewStart, Options)
                    Options = Options or {}
                    local Total = #ChatCfg.Messages
                    local AnimateIndex = Options.AnimateIndex

                    if Total == 0 then
                        for Index in ChatCfg.RenderedBubbles do
                            DestroyRenderedBubble(Index)
                        end
                        ChatCfg.WindowStart = 1
                        ChatCfg.WindowEnd = 0
                        ChatCfg.SyncBubbleCanvas()
                        return
                    end

                    local MaxStart = math.max(1, Total - ChatRenderWindow + 1)
                    NewStart = math.clamp(NewStart, 1, MaxStart)
                    local NewEnd = math.min(Total, NewStart + ChatRenderWindow - 1)

                    local OldStart = ChatCfg.WindowStart or 1
                    local OldEnd = ChatCfg.WindowEnd or 0
                    if NewStart == OldStart and NewEnd == OldEnd then
                        if not (AnimateIndex and not ChatCfg.RenderedBubbles[AnimateIndex]) then
                            return
                        end
                    end

                    local Holder = Items.BubbleHolder.Instance
                    local LayoutPad = Items.BubbleLayout.Instance.Padding.Offset
                    local OldPos = Holder.CanvasPosition.Y
                    local PreserveScroll = Options.PreserveScroll == true

                    local TopRemoveHeight = 0
                    if PreserveScroll and NewStart > OldStart and OldEnd >= OldStart then
                        for Index = OldStart, math.min(NewStart - 1, OldEnd) do
                            local Bubble = ChatCfg.RenderedBubbles[Index]
                            if Bubble and Bubble.Instance then
                                TopRemoveHeight += Bubble.Instance.AbsoluteSize.Y + LayoutPad
                            end
                        end
                    end

                    for Index in ChatCfg.RenderedBubbles do
                        if Index < NewStart or Index > NewEnd then
                            DestroyRenderedBubble(Index)
                        end
                    end

                    local AddedTop = {}
                    for Index = NewStart, NewEnd do
                        if not ChatCfg.RenderedBubbles[Index] then
                            local Msg = ChatCfg.Messages[Index]
                            local Animate = AnimateIndex == Index
                            local Bubble = CreateBubbleInstance(Msg, Animate)
                            ChatCfg.RenderedBubbles[Index] = Bubble
                            if PreserveScroll and Index < OldStart then
                                table.insert(AddedTop, Bubble)
                            end
                        end
                    end

                    ChatCfg.WindowStart = NewStart
                    ChatCfg.WindowEnd = NewEnd
                    ChatCfg.SyncBubbleCanvas()

                    if PreserveScroll then
                        ChatScrollAdjusting = true
                        task.defer(function()
                            local AddHeight = 0
                            for _, Bubble in ipairs(AddedTop) do
                                if Bubble.Instance and Bubble.Instance.Parent then
                                    AddHeight += Bubble.Instance.AbsoluteSize.Y + LayoutPad
                                end
                            end
                            Holder.CanvasPosition = Vec(0, math.max(0, OldPos - TopRemoveHeight + AddHeight))
                            UpdateScrollPadding()
                            task.defer(function()
                                ChatScrollAdjusting = false
                                if ChatCfg.UpdateRenderWindowFromScroll then
                                    ChatCfg.UpdateRenderWindowFromScroll()
                                end
                            end)
                        end)
                    else
                        UpdateScrollPadding()
                    end
                end

                ChatCfg.ScrollToBottom = function()
                    local Holder = Items.BubbleHolder.Instance
                    local Total = #ChatCfg.Messages
                    if Total > 0 then
                        ApplyRenderWindow(math.max(1, Total - ChatRenderWindow + 1), { PreserveScroll = false })
                    end
                    ChatCfg.SyncBubbleCanvas()
                    ChatScrollAdjusting = true
                    task.defer(function()
                        ChatCfg.SyncBubbleCanvas()
                        UpdateScrollPadding()
                        Holder.CanvasPosition = Vec(0, math.max(0, Holder.AbsoluteCanvasSize.Y - Holder.AbsoluteWindowSize.Y))
                        task.defer(function()
                            ChatScrollAdjusting = false
                        end)
                    end)
                end

                ChatCfg.UpdateRenderWindowFromScroll = function()
                    if ChatScrollAdjusting then
                        return
                    end

                    local Total = #ChatCfg.Messages
                    if Total <= ChatRenderWindow then
                        return
                    end

                    local Holder = Items.BubbleHolder.Instance
                    local MaxY = math.max(0, Holder.AbsoluteCanvasSize.Y - Holder.AbsoluteWindowSize.Y)
                    local PosY = Holder.CanvasPosition.Y
                    local Start = ChatCfg.WindowStart or 1
                    local Finish = ChatCfg.WindowEnd or 0

                    if PosY <= ChatScrollEdgePx and Start > 1 then
                        ApplyRenderWindow(math.max(1, Start - ChatWindowStep), { PreserveScroll = true })
                        return
                    end

                    if PosY >= MaxY - ChatScrollEdgePx and Finish < Total then
                        ApplyRenderWindow(math.min(math.max(1, Total - ChatRenderWindow + 1), Start + ChatWindowStep), { PreserveScroll = true })
                    end
                end

                Library:Connect(Items.BubbleHolder.Instance:GetPropertyChangedSignal("CanvasPosition"), ChatCfg.UpdateRenderWindowFromScroll)

                ChatCfg.AddMessage = function(Data)
                    Data = Data or {}

                    local Side = tostring(Data.Side or Data.Alignment or "Left")
                    if string.lower(Side) == "right" then
                        Side = "Right"
                    else
                        Side = "Left"
                    end

                    local Username = Data.Username or Data.Name or Data.User or (Side == "Right" and ChatCfg.Username) or "User"
                    local Text = tostring(Data.Text or Data.Message or Data.Content or "")
                    local Icon = Data.Icon or Data.Avatar or Data.Image or ChatDefaultAvatar
                    local Decoration = Data.Decoration or Data.AvatarDecoration
                    local DiscordId = tostring(Data.DiscordId or "")
                    local Status = string.lower(tostring(Data.Status or "offline"))
                    local RoleName = Data.RoleName and tostring(Data.RoleName) or ""
                    local RoleColor = Data.RoleColor and tostring(Data.RoleColor) or ""
                    local HasRole = RoleName ~= "" and RoleColor:match("^#%x%x%x%x%x%x$") ~= nil
                    local DisplayUsername = tostring(Username)

                    if HasRole then
                        DisplayUsername = EscapeChatRichText(DisplayUsername)
                            .. " - <font color=\"" .. RoleColor .. "\">"
                            .. EscapeChatRichText(RoleName) .. "</font>"
                    end

                    if Text == "" then
                        return
                    end

                    ChatCfg.MessageCount += 1
                    local Order = ChatCfg.MessageCount
                    local Msg = {
                        Order = Order,
                        Side = Side,
                        Username = DisplayUsername,
                        Text = Text,
                        Icon = Icon,
                        Decoration = Decoration,
                        DiscordId = DiscordId,
                        Status = Status,
                        MessageId = tostring(Data.MessageId or ""),
                    }
                    ChatCfg.Messages[Order] = Msg

                    local Total = #ChatCfg.Messages
                    ApplyRenderWindow(math.max(1, Total - ChatRenderWindow + 1), {
                        PreserveScroll = false,
                        AnimateIndex = Order,
                    })
                    ChatCfg.ScrollToBottom()

                    return {
                        Bubble = ChatCfg.RenderedBubbles[Order],
                        Side = Side,
                        Username = Username,
                        Text = Text,
                        MessageId = Msg.MessageId,
                    }
                end

                ChatCfg.SetProfileStatus = function(DiscordId, Status)
                    DiscordId = tostring(DiscordId or "")
                    Status = string.lower(tostring(Status or "offline"))

                    for Index, Msg in ChatCfg.Messages do
                        if Msg.DiscordId == DiscordId and Msg.Status ~= Status then
                            Msg.Status = Status
                            if ChatCfg.RenderedBubbles[Index] then
                                DestroyRenderedBubble(Index)
                                ChatCfg.RenderedBubbles[Index] = CreateBubbleInstance(Msg, false)
                            end
                        end
                    end

                    ChatCfg.SyncBubbleCanvas()
                end

                ChatCfg.RemoveMessagesByIds = function(MessageIds)
                    if type(MessageIds) ~= "table" then
                        return 0
                    end

                    local Remove = {}
                    for _, MessageId in MessageIds do
                        Remove[tostring(MessageId or "")] = true
                    end

                    local Kept = {}
                    local Removed = 0
                    for _, Msg in ChatCfg.Messages do
                        if Msg.MessageId ~= "" and Remove[Msg.MessageId] then
                            Removed += 1
                        else
                            table.insert(Kept, Msg)
                        end
                    end

                    if Removed == 0 then
                        return 0
                    end

                    for Index in ChatCfg.RenderedBubbles do
                        DestroyRenderedBubble(Index)
                    end
                    for Index, Msg in Kept do
                        Msg.Order = Index
                    end

                    ChatCfg.Messages = Kept
                    ChatCfg.MessageCount = #Kept
                    ChatCfg.WindowStart = 1
                    ChatCfg.WindowEnd = 0

                    if #Kept > 0 then
                        ApplyRenderWindow(math.max(1, #Kept - ChatRenderWindow + 1), { PreserveScroll = false })
                    else
                        ChatCfg.SyncBubbleCanvas()
                    end
                    return Removed
                end

                SendMessage = function()
                    local Text = Items.Input.Instance.Text
                    Text = string.match(tostring(Text), "^%s*(.-)%s*$") or ""

                    if Text == "" then
                        return
                    end

                    UpdateSendColor(true)
                    local Sent = true
                    if type(ChatCfg.SendCallback) == "function" then
                        local Ok, Result = pcall(ChatCfg.SendCallback, Text)
                        Sent = Ok and Result ~= false
                        if not Ok then
                            ChatCfg.SetStatusText("Send error", true)
                        end
                    else
                        ChatCfg.AddMessage({
                            Side = "Right",
                            Username = ChatCfg.Username,
                            Icon = Library:GetChatAvatar(LocalPlayer and LocalPlayer.UserId),
                            Text = Text,
                        })
                    end

                    if Sent then
                        Items.Input.Instance.Text = ""
                    end

                    task.delay(Library.TweeningSpeed * 0.35, function()
                        UpdateSendColor()
                    end)
                end

                Items.SendIcon:OnClick(function()
                    SendMessage()
                end)

                ChatCfg.OnMessageSend = function(Callback)
                    ChatCfg.SendCallback = Callback
                    return ChatCfg
                end

                ChatCfg.SetConnected(ChatCfg.Connected)
                ChatCfg.SetVisible(ChatCfg.Visible)

                Window.ChatBox = ChatCfg
                MenuItems.ChatBoxWindow = Items.ChatBoxWindow
                MenuItems.ChatBox = Items

                return ChatCfg
            end

            Library.CreatePreviewWindow = function(self, Window, Data)
                Data = Data or {}
                Window = Window or self.Window or self

                if not (Window and Window.Items and Window.Items.Menu) then
                    return
                end

                if type(Window.PreviewWindow) == "table" then
                    return Window.PreviewWindow
                end

                local PreviewCfg = Library:CreateSideChrome(Window, {
                    Kind = "Preview",
                    Text = Data.Text or Data.Title or Data.Name or "ESP Preview",
                    ShowIcon = false,
                    ShowStatus = false,
                    ShowUsername = false,
                    CreateContent = true,
                    Side = Data.Side or "Left",
                    Visible = Data.Visible ~= false,
                    Width = game:GetService("UserInputService").TouchEnabled and 220 or Data.Width or 325,
                    Height = game:GetService("UserInputService").TouchEnabled and 240 or Data.Height or 358,
                    Gap = Data.Gap or 19,
                    StackGap = Data.StackGap or 19,
                    InnerPaddingTop = Data.InnerPaddingTop or 12,
                    InnerPaddingBottom = Data.InnerPaddingBottom or 12,
                    InnerPaddingLeft = Data.InnerPaddingLeft or 12,
                    InnerPaddingRight = Data.InnerPaddingRight or 12,
                    InnerLayoutPadding = 0,
                })

                if not PreviewCfg then
                    return
                end

                PreviewCfg.Previews = {}
                PreviewCfg.ActivePreview = nil

                PreviewCfg.AddPreview = function(self, PreviewData)
                    if PreviewData == nil then
                        PreviewData = self
                    end
                    PreviewData = PreviewData or {}
                    PreviewData.External = true
                    PreviewData.ExternalWindow = PreviewCfg
                    PreviewData.Parent = PreviewCfg.Items.Content.Instance

                    local Preview = Library.AddPreview(PreviewCfg, PreviewData)
                    if Preview then
                        table.insert(PreviewCfg.Previews, Preview)
                        if not PreviewCfg.ActivePreview then
                            PreviewCfg.ActivePreview = Preview
                        else
                            local Obj = Preview.Items and Preview.Items.Object and Preview.Items.Object.Instance
                            if Obj then
                                Obj.Visible = false
                            end
                        end
                    end
                    return Preview
                end

                PreviewCfg.SetActivePreview = function(self, Preview)
                    if Preview == nil or type(self) ~= "table" or self.Kind ~= "Preview" then
                        Preview = self
                    end
                    PreviewCfg.ActivePreview = Preview
                    for _, Entry in PreviewCfg.Previews do
                        local Obj = Entry.Items and Entry.Items.Object and Entry.Items.Object.Instance
                        if Obj then
                            Obj.Visible = Entry == Preview
                        end
                    end
                end

                Window.PreviewWindow = setmetatable(PreviewCfg, Library)
                Window.EspPreview = Window.PreviewWindow
                Window.Items.PreviewWindow = PreviewCfg.Items.SideWindow
                Window.Items.Preview = PreviewCfg.Items

                return Window.PreviewWindow
            end

            Library.SetChatBoxVisible = function(self, Bool)
                local Window = (type(self.ChatBox) == "table" and self) or self.Window or Library.Window

                if not (Window and type(Window.ChatBox) == "table" and Window.ChatBox.SetVisible) then
                    return
                end

                Window.ChatBox.SetVisible(Bool)
            end

            Library.SetPreviewWindowVisible = function(self, Bool)
                local Window = (type(self.PreviewWindow) == "table" and self) or self.Window or Library.Window

                if not (Window and type(Window.PreviewWindow) == "table" and Window.PreviewWindow.SetVisible) then
                    return
                end

                Window.PreviewWindow.SetVisible(Bool)
            end

            Library.SetChatBoxConnected = function(self, Bool)
                local Window = (type(self.ChatBox) == "table" and self) or self.Window or Library.Window

                if not (Window and type(Window.ChatBox) == "table" and Window.ChatBox.SetConnected) then
                    return
                end

                Window.ChatBox.SetConnected(Bool)
            end

            Library.SetChatConnected = Library.SetChatBoxConnected
            Library.SetChatStatus = Library.SetChatBoxConnected

            Library.AddMessage = function(self, Data)
                local Window = (type(self.ChatBox) == "table" and self) or self.Window or Library.Window

                if type(Data) == "string" then
                    Data = { Text = Data, Side = "Left" }
                end

                if not (Window and type(Window.ChatBox) == "table" and Window.ChatBox.AddMessage) then
                    return
                end

                return Window.ChatBox.AddMessage(Data)
            end

            Library.ConnectGlobalChat = function(self, Data)
                Data = Data or {}
                local Window = (type(self.ChatBox) == "table" and self) or self.Window or Library.Window
                local Chat = Window and Window.ChatBox

                if not (Chat and Chat.AddMessage and Chat.SetConnected and Chat.OnMessageSend) then
                    return nil, "Chat box has not been created"
                end

                if self.GlobalChatClient and self.GlobalChatClient.Stop then
                    self.GlobalChatClient:Stop()
                end

                local Url = tostring(Data.Url or ChatNetworkConfig.Url or "")
                local DiscordId = tostring(Data.DiscordId or LRM_LinkedDiscordID or "")
                local ScriptKey = tostring(Data.ScriptKey or script_key or getgenv().script_key or "")
                local Connector = GetWebSocketConnector()
                local HttpService = Services.HttpService
                local RobloxGameName = "Unknown game"

                pcall(function()
                    local ProductInfo = Services.MarketplaceService:GetProductInfo(game.PlaceId)
                    if ProductInfo and ProductInfo.Name then
                        RobloxGameName = tostring(ProductInfo.Name)
                    end
                end)

                local Client = {
                    Active = true,
                    Socket = nil,
                    SocketConnections = {},
                    Queue = {},
                    ProcessingQueue = false,
                    SeenMessages = {},
                    SelfProfile = nil,
                    ConnectedCount = 0,
                    CooldownSeconds = 5,
                    NextSendAt = 0,
                    UserScanStarted = false,
                }
                local ActiveSocket = nil

                self.GlobalChatClient = Client

                local function DisconnectSignals()
                    for _, Connection in Client.SocketConnections do
                        pcall(function()
                            Connection:Disconnect()
                        end)
                    end
                    table.clear(Client.SocketConnections)
                end

                local function ConnectSignal(Signal, Callback)
                    if not Signal then
                        return
                    end

                    local Ok, Connection = pcall(function()
                        return Signal:Connect(Callback)
                    end)
                    if Ok and Connection then
                        table.insert(Client.SocketConnections, Connection)
                    end
                end

                local function GetSocketMember(Socket, ...)
                    for Index = 1, select("#", ...) do
                        local Key = select(Index, ...)
                        local Ok, Value = pcall(function()
                            return Socket[Key]
                        end)
                        if Ok and Value ~= nil then
                            return Value
                        end
                    end
                end

                local function CloseSocket(Socket)
                    if not Socket then
                        return
                    end
                    pcall(function()
                        local Close = GetSocketMember(Socket, "Close", "close")
                        if type(Close) == "function" then
                            Close(Socket)
                        end
                    end)
                end

                local function SendPacket(Packet)
                    if not ActiveSocket then
                        Client.LastSendError = "Socket unavailable"
                        return false
                    end

                    local Ok, Encoded = pcall(HttpService.JSONEncode, HttpService, Packet)
                    if not Ok then
                        Client.LastSendError = "Could not encode message"
                        return false
                    end

                    local Send = GetSocketMember(ActiveSocket, "Send", "send")
                    if type(Send) ~= "function" then
                        Client.LastSendError = "WebSocket send method unavailable"
                        return false
                    end

                    local Success, Result = pcall(Send, ActiveSocket, Encoded)
                    if not Success then
                        Success, Result = pcall(Send, Encoded)
                    end
                    if not Success or Result == false then
                        Client.LastSendError = tostring(Result or "WebSocket send failed")
                        return false
                    end

                    Client.LastSendError = nil
                    return true
                end

                local function RenderMessage(Message)
                    if type(Message) ~= "table" then
                        return
                    end

                    local Id = tostring(Message.id or "")
                    if Id ~= "" and Client.SeenMessages[Id] then
                        return
                    end
                    if Id ~= "" then
                        Client.SeenMessages[Id] = true
                    end

                    local Profile = ResolveChatProfile(Message.author)
                    Chat.AddMessage({
                        Side = Profile.DiscordId == DiscordId and "Right" or "Left",
                        Username = Profile.DisplayName,
                        DiscordId = Profile.DiscordId,
                        Icon = Profile.Avatar,
                        Decoration = Profile.Decoration,
                        RoleName = Profile.RoleName,
                        RoleColor = Profile.RoleColor,
                        Status = Profile.Status,
                        MessageId = Id,
                        Text = tostring(Message.text or ""),
                    })
                end

                local function RefreshSableUsers(Users)
                    table.clear(Sable_Users.MultifarmUsers)
                    table.clear(Sable_Users.SouthBronxUsers)
                    table.clear(Sable_Users.OtherUsers)

                    if type(Users) ~= "table" then
                        return
                    end

                    local Lists = {
                        Multifarm = Sable_Users.MultifarmUsers,
                        South_Bronx = Sable_Users.SouthBronxUsers,
                        Other = Sable_Users.OtherUsers,
                    }
                    local Seen = {}

                    for _, User in Users do
                        local UserId = tonumber(User.userId)
                        local Player = UserId and Services.Players:GetPlayerByUserId(UserId)

                        if Player and not Seen[UserId] then
                            Seen[UserId] = true
                            table.insert(Lists[User.userType] or Lists.Other, Player)
                        end
                    end
                end

                local function StartUserScan()
                    if Client.UserScanStarted then
                        return
                    end

                    Client.UserScanStarted = true
                    task.spawn(function()
                        while Client.Active do
                            if ActiveSocket and Chat.Connected then
                                SendPacket({ type = "users_sync" })
                            end
                            task.wait(20)
                        end
                    end)
                end

                local function ProcessPacket(Packet)
                    if type(Packet) ~= "table" then
                        return
                    end

                    if Packet.type == "ready" then
                        Client.CooldownSeconds = math.max(0, (tonumber(Packet.cooldownMs) or 5000) / 1000)
                        if Client.CooldownSeconds == 0 then
                            Client.NextSendAt = 0
                        end
                        Client.ConnectedCount = math.max(0, tonumber(Packet.connected) or 0)
                        Client.SelfProfile = ResolveChatProfile(Packet.self)
                        Chat.Username = Client.SelfProfile.DisplayName
                        Chat.SetConnected(true, Client.ConnectedCount)
                        RefreshSableUsers(Packet.sableUsers)
                        StartUserScan()

                        if type(Packet.history) == "table" then
                            for _, Message in Packet.history do
                                RenderMessage(Message)
                            end
                        end
                    elseif Packet.type == "presence" then
                        Client.ConnectedCount = math.max(0, tonumber(Packet.connected) or 0)
                        Chat.SetConnected(true, Client.ConnectedCount)
                    elseif Packet.type == "message" then
                        RenderMessage(Packet.message)
                    elseif Packet.type == "profile" then
                        local Profile = ResolveChatProfile(Packet.profile)
                        Chat.SetProfileStatus(Profile.DiscordId, Profile.Status)
                    elseif Packet.type == "sable_users" then
                        RefreshSableUsers(Packet.users)
                    elseif Packet.type == "purge" then
                        Chat.RemoveMessagesByIds(Packet.messageIds)
                    elseif Packet.type == "kick" then
                        LocalPlayer:Kick(tostring(Packet.reason or "You were kicked from the game."))
                    elseif Packet.type == "error" then
                        if Packet.code == "RATE_LIMITED" then
                            local Retry = math.max(0, (tonumber(Packet.retryAfterMs) or 5000) / 1000)
                            Client.NextSendAt = os.clock() + Retry
                            Library:Notify({
                                Text = string.format("Please wait %.1fs before sending another message!", Retry),
                                Lifetime = 3,
                            })
                        else
                            Chat.SetStatusText(tostring(Packet.message or "Chat error"), true)
                            task.delay(3, function()
                                if Client.Active and Chat.Connected then
                                    Chat.SetConnected(true, Client.ConnectedCount)
                                end
                            end)
                        end
                    end
                end

                local function QueuePacket(Packet)
                    table.insert(Client.Queue, Packet)
                    if Client.ProcessingQueue then
                        return
                    end

                    Client.ProcessingQueue = true
                    task.spawn(function()
                        while Client.Active and #Client.Queue > 0 do
                            pcall(ProcessPacket, table.remove(Client.Queue, 1))
                        end
                        Client.ProcessingQueue = false
                    end)
                end

                local function SendChatMessage(Text)
                    Text = string.match(tostring(Text or ""), "^%s*(.-)%s*$") or ""
                    if Text == "" then
                        return false
                    end
                    if not ActiveSocket or not Chat.Connected then
                        Chat.SetStatusText("Not connected", true)
                        return false
                    end

                    local Remaining = Client.NextSendAt - os.clock()
                    if Remaining > 0 then
                        Library:Notify({
                            Text = string.format("Please wait %.1fs before sending another message!", Remaining),
                            Lifetime = 3,
                        })
                        return false
                    end

                    if SendPacket({ type = "message", text = Text }) then
                        Client.NextSendAt = os.clock() + Client.CooldownSeconds
                        return true
                    end

                    Chat.SetStatusText(tostring(Client.LastSendError or "Send failed"), true)
                    return false
                end

                Client.SendMessage = function(First, Second)
                    return SendChatMessage(First == Client and Second or First)
                end

                function Client:Stop()
                    self.Active = false
                    Chat.SendCallback = nil
                    DisconnectSignals()

                    local Socket = ActiveSocket or self.Socket
                    ActiveSocket = nil
                    self.Socket = nil
                    CloseSocket(Socket)
                    RefreshSableUsers({})
                    Chat.SetConnected(false, 0)
                end

                Chat.OnMessageSend(SendChatMessage)
                Chat.SetConnected(false, 0)

                if Url == "" or string.find(Url, "YOUR_BACKEND_HOST", 1, true) then
                    Chat.SetStatusText("Not configured", true)
                    return Client, "Set SableChatConfig.Url to your WebSocket backend address"
                end
                if not DiscordId:match("^%d+$") then
                    Chat.SetStatusText("Discord not linked", true)
                    return Client, "LRM_LinkedDiscordID is missing or invalid"
                end
                if ScriptKey == "" then
                    Chat.SetStatusText("Authentication unavailable", true)
                    return Client, "script_key is missing"
                end
                if not Connector then
                    Chat.SetStatusText("WebSocket unsupported", true)
                    return Client, "The current executor does not provide WebSocket.connect"
                end

                task.spawn(function()
                    local Delay = math.max(1, tonumber(Data.ReconnectDelay or ChatNetworkConfig.ReconnectDelay) or 5)
                    local MaxDelay = math.max(Delay, tonumber(Data.MaxReconnectDelay or ChatNetworkConfig.MaxReconnectDelay) or 30)

                    while Client.Active do
                        Chat.SetStatusText("Connecting...", false)
                        local Ok, Socket = pcall(Connector, Url)

                        if not Ok or not Socket then
                            Chat.SetConnected(false, 0)
                            task.wait(Delay)
                            Delay = math.min(MaxDelay, Delay * 2)
                            continue
                        end

                        Client.Socket = Socket
                        ActiveSocket = Socket
                        local Closed = false

                        ConnectSignal(GetSocketMember(Socket, "OnMessage", "MessageReceived"), function(Raw)
                            local DecodeOk, Packet = pcall(HttpService.JSONDecode, HttpService, tostring(Raw))
                            if DecodeOk then
                                QueuePacket(Packet)
                            end
                        end)

                        local function HandleClosed()
                            Closed = true
                            if ActiveSocket == Socket or Client.Socket == Socket then
                                ActiveSocket = nil
                                Client.Socket = nil
                                RefreshSableUsers({})
                                Chat.SetConnected(false, 0)
                            end
                        end

                        ConnectSignal(GetSocketMember(Socket, "OnClose", "Closed"), HandleClosed)
                        ConnectSignal(GetSocketMember(Socket, "OnError", "Error"), HandleClosed)

                        local AuthSent = SendPacket({
                            type = "auth",
                            discordId = DiscordId,
                            scriptKey = ScriptKey,
                            clientVersion = "sable-1",
                            userType = tostring(Data.UserType or UserType),
                            robloxUserId = LocalPlayer and tostring(LocalPlayer.UserId) or "",
                            robloxUsername = LocalPlayer and LocalPlayer.Name or "Unknown",
                            robloxDisplayName = LocalPlayer and LocalPlayer.DisplayName or "Unknown",
                            placeId = tostring(game.PlaceId),
                            jobId = tostring(game.JobId),
                            gameName = RobloxGameName,
                        })

                        if not AuthSent then
                            Closed = true
                            CloseSocket(Socket)
                        else
                            Delay = math.max(1, tonumber(Data.ReconnectDelay or ChatNetworkConfig.ReconnectDelay) or 5)
                        end

                        while Client.Active and ActiveSocket == Socket and not Closed do
                            task.wait(1)
                        end

                        DisconnectSignals()
                        if ActiveSocket == Socket then
                            ActiveSocket = nil
                        end
                        if Client.Socket == Socket then
                            Client.Socket = nil
                        end

                        if Client.Active then
                            Chat.SetConnected(false, 0)
                            task.wait(Delay)
                            Delay = math.min(MaxDelay, Delay * 2)
                        end
                    end
                end)

                return Client
            end

            Library.CreateWindow = function(self, Data)
                Data = Data or {}

                local Cfg = {
                    Name = Data.Name or Data.Text or Data.MenuName or "Sable";
                    Description = Data.Description or "";
                    Icon = Data.Icon or "rbxassetid://128336153719783";

                    Size = Data.Mobile and UDim2.new(0, 580, 0, 520) or Data.Size or UDim2.new(0, 680, 0, 620);

                    Open = true;
                    Tweening = false;

                    ChatBox = Data.ChatBox ~= false;
                    ChatBoxConnected = Data.ChatBoxConnected ~= false;
                    PreviewWindow = Data.PreviewWindow == true or Data.EspPreview == true;

                    WatermarkVisible = Data.WatermarkVisible ~= false;
                    KeybindListVisible = Data.KeybindListVisible ~= false;
                    HudVisible = Data.HudVisible ~= false;

                    Mobile = Data.Mobile == true;
                    BoxScale = Data.Mobile and math.clamp(tonumber(Data.UIScale or Library.UIScale) or 0.75, 0.1, 1) or 1;
                    MenuBind = Data.MenuBind or Data.MenuKey or Enum.KeyCode.Z,
                    HudBind = Data.HudBind or Data.HudKey or Enum.KeyCode.RightAlt,
                    TabInfo,
                    Tabs = {},
                }; Library.Window = Cfg

                local Window = setmetatable(Cfg, Library)

                local Items = {}; do
                    Window.Items = Items

                    Items.Menu = Library:Create("Frame",{AnchorPoint = Vec(0.5, 0.5); Parent = Library.Items.Instance; Position = UDim2.fromScale(0.5, 0.5); Size = Cfg.Size; BorderSizePixel = 0; BackgroundColor3 = Preset["OtherBackgrounds"]; ZIndex = 10})

                    -- Scale the menu box while keeping its desktop layout and proportions.
                    Items.MenuScale = Library:Create("UIScale", {Parent = Items.Menu.Instance; Scale = Cfg.BoxScale})
                    local MenuViewport = Library.Items.Instance.AbsoluteSize
                    if MenuViewport.X <= 0 or MenuViewport.Y <= 0 then
                        MenuViewport = Services.Workspace.CurrentCamera.ViewportSize
                    end
                    Items.Menu.Instance.Position = UDim2.fromOffset(
                        (MenuViewport.X - Cfg.Size.X.Scale * MenuViewport.X * Cfg.BoxScale - Cfg.Size.X.Offset * Cfg.BoxScale) / 2,
                        (MenuViewport.Y - Cfg.Size.Y.Scale * MenuViewport.Y * Cfg.BoxScale - Cfg.Size.Y.Offset * Cfg.BoxScale) / 2
                    )
                    Items.Menu.Instance.AnchorPoint = Vector2.new(0, 0)
                    Items.Menu:Draggify("Menu Position"):Resizify("Menu Position")
                    Items.MenuCorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 6); TopRightRadius = UDim.new(0, 6); BottomRightRadius = UDim.new(0, 6); Parent = Items.Menu.Instance; BottomLeftRadius = UDim.new(0, 6)})
                    Items.MenuContent = Library:Create("Frame",{Parent = Items.Menu.Instance; BackgroundTransparency = 1; Size = UDim2.fromScale(1, 1); BorderSizePixel = 0})

                    Items.Animal = Library:Create("ImageLabel", { Parent = Items.Menu.Instance , Size = Pos(0, 1230, 0, 1278) , AnchorPoint = Vec(0.5, 0.5) , Image = "rbxassetid://124949433503830" , BackgroundTransparency = 1 , Position = Pos(1, -68, 0, 68) , ZIndex = 2 , BorderSizePixel = 0 })
                    Items.UIScale = Library:Create("UIScale",{Scale = 0.23999999463558197; Parent = Items.Animal.Instance})

                    Items.Topbar = Library:Create("Frame",{Parent = Items.MenuContent.Instance; LayoutOrder = 1; Size = Pos(1, 0, 0, 64); BorderSizePixel = 0})
                    Items.UIGradient = Library:Create("UIGradient",{Rotation = 90; Parent = Items.Topbar.Instance; Color = ColorSeq{ColorKey(0, Preset.Inline), ColorKey(1, Preset.HighContrast)}})
                    Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 6); TopRightRadius = UDim.new(0, 6); BottomRightRadius = UDim.new(0, 0); Parent = Items.Topbar.Instance; BottomLeftRadius = UDim.new(0, 0)})
                    Items.Seperator = Library:Create("Frame",{Parent = Items.Topbar.Instance; Position = Pos(0, 0, 1, -1); Size = Pos(1, 0, 0, 1); BorderSizePixel = 0; BackgroundColor3 = Preset["Inline"]})
                    Items.TitleHolder = Library:Create("Frame",{AnchorPoint = Vec(0, 0.5); Parent = Items.Topbar.Instance; BackgroundTransparency = 1; Position = Pos(0, 0, 0.5, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY})
                    Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.TitleHolder.Instance; Padding = UDim.new(0, 19); SortOrder = Enum.SortOrder.LayoutOrder; FillDirection = Enum.FillDirection.Horizontal})
                    Items.Icon = Library:Create("ImageLabel",{LayoutOrder = 1; Parent = Items.TitleHolder.Instance; Image = Cfg.Icon or "rbxassetid://128336153719783"; Visible = true; BackgroundTransparency = 1; Size = Pos(0, 26, 0, 35); BorderSizePixel = 0})
                    Items.UIPadding = Library:Create("UIPadding",{PaddingBottom = UDim.new(0, 1); PaddingLeft = UDim.new(0, 19); Parent = Items.TitleHolder.Instance})
                    Items.TextHolder = Library:Create("Frame",{LayoutOrder = 2; Parent = Items.TitleHolder.Instance; BackgroundTransparency = 1; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY})
                    Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.TextHolder.Instance; SortOrder = Enum.SortOrder.LayoutOrder})
                    Items.Title = Library:Create("TextLabel",{LayoutOrder = 1; RichText = true; FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal); TextColor3 = Preset["TextColor"]; Text = Library:FormatMenuTitle(); Parent = Items.TextHolder.Instance; BorderSizePixel = 0; BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; AutomaticSize = Enum.AutomaticSize.XY; TextSize = 17})
                    Items.UIPadding = Library:Create("UIPadding",{PaddingBottom = UDim.new(0, 2); PaddingRight = UDim.new(0, 1); Parent = Items.Title.Instance})
                    Items.Description = Library:Create("TextLabel",{LayoutOrder = 2; FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal); TextColor3 = Preset["Unselected"]; Text = Cfg.Description; Visible = Cfg.Description ~= ""; Parent = Items.TextHolder.Instance; BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; TextSize = 16})
                    Items.UIPadding = Library:Create("UIPadding",{PaddingBottom = UDim.new(0, 2); PaddingLeft = UDim.new(0, -1); Parent = Items.Description.Instance})
                    Items.UIPadding = Library:Create("UIPadding",{Parent = Items.TextHolder.Instance; PaddingTop = UDim.new(0, -1)})
                    Items.UIShadow = Library:Create("UIShadow",{Parent = Items.Topbar.Instance; Transparency = 0.8600000143051147; BlurRadius = UDim.new(0, 20)})
                    Items.MenuLayout = Library:Create("UIListLayout",{Parent = Items.MenuContent.Instance; SortOrder = Enum.SortOrder.LayoutOrder; HorizontalFlex = Enum.UIFlexAlignment.Fill})

                    Items.Inner = Library:Create("Frame",{Parent = Items.MenuContent.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Pos(0, 100, 0, 100); BorderSizePixel = 0})
                    Items.UIFlexItem = Library:Create("UIFlexItem",{Parent = Items.Inner.Instance; FlexMode = Enum.UIFlexMode.Fill})
                    Items.UIPadding = Library:Create("UIPadding",{PaddingTop = UDim.new(0, 17); PaddingBottom = UDim.new(0, 17); Parent = Items.Inner.Instance; PaddingRight = UDim.new(0, 19); PaddingLeft = UDim.new(0, 19)})
                    Items.InnerLayout = Library:Create("UIListLayout",{Parent = Items.Inner.Instance; Padding = UDim.new(0, 19); SortOrder = Enum.SortOrder.LayoutOrder})

                    Items.Top = Library:Create("Frame",{Parent = Items.Inner.Instance; LayoutOrder = 1; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 44); BorderSizePixel = 0})
                    Items.TabButtonHolder = Library:Create("Frame",{Parent = Items.Top.Instance; Size = Pos(0, 0, 0, 44); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.X})
                    Items.UIGradient = Library:Create("UIGradient",{Rotation = 90; Parent = Items.TabButtonHolder.Instance; Color = ColorSeq{ColorKey(0, Preset.LowContrast), ColorKey(1, Preset.HighContrast)}})
                    Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 7); TopRightRadius = UDim.new(0, 7); BottomRightRadius = UDim.new(0, 7); Parent = Items.TabButtonHolder.Instance; BottomLeftRadius = UDim.new(0, 7)})
                    Items.UIShadow = Library:Create("UIShadow",{Parent = Items.TabButtonHolder.Instance; Transparency = 0.9100000262260437; BlurRadius = UDim.new(0, 20)})
                    Items.TabSelectedIndicator = Library:Create("Frame",{Parent = Items.TabButtonHolder.Instance; BackgroundTransparency = 1; BackgroundColor3 = Color3.fromRGB(255, 255, 255); Size = Pos(0, 0, 0, 44); BorderSizePixel = 0; ZIndex = 1; Active = false})
                    Items.UIGradient = Library:Create("UIGradient",{Rotation = 90; Parent = Items.TabSelectedIndicator.Instance; Color = ColorSeq{ColorKey(0, Preset.Inline), ColorKey(1, Preset.HighContrast)}})
                    Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 7); TopRightRadius = UDim.new(0, 7); BottomRightRadius = UDim.new(0, 7); Parent = Items.TabSelectedIndicator.Instance; BottomLeftRadius = UDim.new(0, 7)})
                    Items.TabButtons = Library:Create("Frame",{Parent = Items.TabButtonHolder.Instance; BackgroundTransparency = 1; Size = Pos(0, 0, 0, 44); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.X; ZIndex = 2; Active = false})
                    Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.TabButtons.Instance; FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder})

                    Items.PageHolder = Library:Create("Frame",{Parent = Items.Inner.Instance; LayoutOrder = 2; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 44); BorderSizePixel = 0})
                    Items.UIFlexItem = Library:Create("UIFlexItem",{Parent = Items.PageHolder.Instance; FlexMode = Enum.UIFlexMode.Fill})
                    Items.PageHolderLayout = Library:Create("UIListLayout",{FillDirection = Enum.FillDirection.Horizontal; HorizontalFlex = Enum.UIFlexAlignment.Fill; Parent = Items.PageHolder.Instance; Padding = UDim.new(0, 19); SortOrder = Enum.SortOrder.LayoutOrder; VerticalFlex = Enum.UIFlexAlignment.Fill})

                    Items.Bottom = Library:Create("Frame",{Parent = Items.Inner.Instance; LayoutOrder = 3; Visible = false; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 44); BorderSizePixel = 0})
                    Items.PageButtonHolder = Library:Create("Frame",{Parent = Items.Bottom.Instance; Size = Pos(0, 0, 0, 44); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.X})
                    Items.UIGradient = Library:Create("UIGradient",{Rotation = 90; Parent = Items.PageButtonHolder.Instance; Color = ColorSeq{ColorKey(0, Preset.LowContrast), ColorKey(1, Preset.HighContrast)}})
                    Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 7); TopRightRadius = UDim.new(0, 7); BottomRightRadius = UDim.new(0, 7); Parent = Items.PageButtonHolder.Instance; BottomLeftRadius = UDim.new(0, 7)})
                    Items.UIShadow = Library:Create("UIShadow",{Parent = Items.PageButtonHolder.Instance; Transparency = 0.9100000262260437; BlurRadius = UDim.new(0, 20)})
                    Items.PageSelectedIndicator = Library:Create("Frame",{Parent = Items.PageButtonHolder.Instance; BackgroundTransparency = 1; BackgroundColor3 = Color3.fromRGB(255, 255, 255); Size = Pos(0, 0, 0, 44); BorderSizePixel = 0; ZIndex = 1; Active = false})
                    Items.UIGradient = Library:Create("UIGradient",{Rotation = 90; Parent = Items.PageSelectedIndicator.Instance; Color = ColorSeq{ColorKey(0, Preset.Inline), ColorKey(1, Preset.HighContrast)}})
                    Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 7); TopRightRadius = UDim.new(0, 7); BottomRightRadius = UDim.new(0, 7); Parent = Items.PageSelectedIndicator.Instance; BottomLeftRadius = UDim.new(0, 7)})
                    Items.PageButtons = Library:Create("Frame",{Parent = Items.PageButtonHolder.Instance; BackgroundTransparency = 1; Size = Pos(0, 0, 0, 44); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.X; ZIndex = 2; Active = false})
                    Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.PageButtons.Instance; FillDirection = Enum.FillDirection.Horizontal; SortOrder = Enum.SortOrder.LayoutOrder})

                    if Cfg.Mobile then
                        local MobileSize = 80
                        local MobileViewport = Camera.ViewportSize
                        local MobileDefaultX = 12
                        local MobileDefaultY = MobileViewport.Y / 2
                        Items.MobileOutline = Library:Create("Frame",{Parent = Library.HUD.Instance; AnchorPoint = Vec(0, 0.5); Position = Pos(0, MobileDefaultX, 0, MobileDefaultY); Size = Pos(0, MobileSize, 0, MobileSize); BorderSizePixel = 0; BackgroundColor3 = Preset["OtherBackgrounds"]; Active = true; ZIndex = 50})
                        Items.MobileStroke = Library:Create("UIStroke",{Color = Preset["Inline"]; BorderOffset = UDim.new(0, -2); Parent = Items.MobileOutline.Instance})
                        Items.MobileStrokeGradient = Library:Create("UIGradient",{Parent = Items.MobileStroke.Instance; Color = ColorSeq{ColorKey(0, Color3.fromRGB(206, 206, 206)), ColorKey(1, Color3.fromRGB(206, 206, 206))}})
                        Items.MobileStroke2 = Library:Create("UIStroke",{Color = Preset["Inline"]; BorderOffset = UDim.new(0, -1); Parent = Items.MobileOutline.Instance})
                        Items.MobileStroke2Gradient = Library:Create("UIGradient",{Parent = Items.MobileStroke2.Instance; Color = ColorSeq{ColorKey(0, Color3.fromRGB(154, 154, 154)), ColorKey(1, Color3.fromRGB(154, 154, 154))}})
                        Items.MobileShadow = Library:Create("UIShadow",{Parent = Items.MobileOutline.Instance; Transparency = 0.9100000262260437; BlurRadius = UDim.new(0, 20)})
                        Items.MobileCorner = Library:Create("UICorner",{Parent = Items.MobileOutline.Instance})
                        Items.MobileInner = Library:Create("Frame",{Parent = Items.MobileOutline.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 1, 0); BorderSizePixel = 0})
                        Items.MobileImage = Library:Create("ImageLabel",{AnchorPoint = Vec(0.5, 0.5); Parent = Items.MobileInner.Instance; Position = Pos(0.5, 0, 0.5, 0); Image = Cfg.Icon; ImageColor3 = Preset["Accent"]; BackgroundTransparency = 1; Size = Pos(0, 26, 0, 35); BorderSizePixel = 0})
                        Items.MobileImageGradient = Library:Create("UIGradient",{Rotation = 160; Parent = Items.MobileImage.Instance; Color = ColorSeq{ColorKey(0, Color3.fromRGB(255, 255, 255)), ColorKey(0.522491, Color3.fromRGB(186, 186, 186)), ColorKey(1, Color3.fromRGB(218, 218, 218))}})

                        Items.MobileOutline:Draggify("Mobile Toggle Position", true)

                        do
                            local MobileGui = Items.MobileOutline.Instance
                            local MobileFlag = "Mobile Toggle Position"

                            local ParentSize = function()
                                local Parent = MobileGui.Parent
                                if Parent and Parent.AbsoluteSize.X > 0 and Parent.AbsoluteSize.Y > 0 then
                                    return Parent.AbsoluteSize
                                end
                                return Camera.ViewportSize
                            end

                            local ToOffset = function(Position)
                                local Size = ParentSize()
                                return Pos(
                                    0,
                                    Position.X.Scale * Size.X + Position.X.Offset,
                                    0,
                                    Position.Y.Scale * Size.Y + Position.Y.Offset
                                )
                            end

                            local ClampOffset = function(Position)
                                local Viewport = Camera.ViewportSize
                                local Size = MobileGui.AbsoluteSize
                                local Anchor = MobileGui.AnchorPoint
                                return Pos(
                                    0,
                                    math.clamp(Position.X.Offset, Anchor.X * Size.X, Viewport.X - (1 - Anchor.X) * Size.X),
                                    0,
                                    math.clamp(Position.Y.Offset, Anchor.Y * Size.Y, Viewport.Y - (1 - Anchor.Y) * Size.Y)
                                )
                            end

                            local SyncFlag = function()
                                local Cached = FlagsCache[MobileFlag]
                                if not Cached then
                                    return
                                end
                                Cached.XScale = 0
                                Cached.YScale = 0
                                Cached.X = MobileGui.Position.X.Offset
                                Cached.Y = MobileGui.Position.Y.Offset
                            end

                            local ForceOffsetPosition = function()
                                local Position = MobileGui.Position
                                if Position.X.Scale ~= 0 or Position.Y.Scale ~= 0 then
                                    MobileGui.Position = ClampOffset(ToOffset(Position))
                                end
                                SyncFlag()
                            end

                            ForceOffsetPosition()

                            local PrevApply = ConfigFlags[MobileFlag]
                            if PrevApply then
                                ConfigFlags[MobileFlag] = function(Value)
                                    if type(Value) == "table" and Value.X ~= nil and Value.Y ~= nil then
                                        local Size = ParentSize()
                                        Value = {
                                            X = (Value.XScale or 0) * Size.X + Value.X,
                                            Y = (Value.YScale or 0) * Size.Y + Value.Y,
                                            XScale = 0,
                                            YScale = 0,
                                            Width = Value.Width,
                                            Height = Value.Height,
                                            WidthScale = Value.WidthScale,
                                            HeightScale = Value.HeightScale,
                                        }
                                    end
                                    PrevApply(Value)
                                    ForceOffsetPosition()
                                end
                            end
                        end

                        local PressOrigin = nil

                        Library:Connect(Items.MobileOutline.Instance.InputBegan, function(Input)
                            if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                                PressOrigin = Items.MobileOutline.Instance.AbsolutePosition
                            end
                        end)

                        Library:Connect(Items.MobileOutline.Instance.InputEnded, function(Input)
                            if not PressOrigin then
                                return
                            end

                            if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then
                                return
                            end

                            local Delta = Items.MobileOutline.Instance.AbsolutePosition - PressOrigin
                            PressOrigin = nil

                            if Delta.Magnitude <= 8 then
                                Window:SetMenuVisible(not Window.Open)
                            end
                        end)
                    end
                end

                do
                    local WatermarkFontSemi = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
                    local WatermarkFontMedium = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)

                    local ExecutorName = "Unknown"
                    pcall(function()
                        if typeof(identifyexecutor) == "function" then
                            ExecutorName = tostring(identifyexecutor() or "Unknown")
                        elseif typeof(getexecutorname) == "function" then
                            ExecutorName = tostring(getexecutorname() or "Unknown")
                        end
                    end)
                    if ExecutorName == "" then
                        ExecutorName = "Unknown"
                    end

                    local PlaceName = tostring(game.Name or "Unknown")
                    pcall(function()
                        local Info = Services.MarketplaceService:GetProductInfo(game.PlaceId)
                        if Info and Info.Name and Info.Name ~= "" then
                            PlaceName = Info.Name
                        end
                    end)

                    pcall(function() -- the universe name, so sub-places show the main game instead
                        local Url = "https://games.roblox.com/v1/games?universeIds=" .. tostring(game.GameId)
                        local Request = (syn and syn.request) or (http and http.request) or http_request or request
                        local Body

                        if Request then
                            local Ok, Response = pcall(Request, {Url = Url, Method = "GET"})

                            if Ok and type(Response) == "table" and type(Response.Body) == "string" then
                                Body = Response.Body
                            end
                        end

                        if not Body then
                            local Ok, Result = pcall(game.HttpGet, game, Url)

                            if Ok and type(Result) == "string" then
                                Body = Result
                            end
                        end

                        if not Body then
                            return
                        end

                        local Decoded = Services.HttpService:JSONDecode(Body)
                        local Entry = Decoded and Decoded.data and Decoded.data[1]

                        if Entry and type(Entry.name) == "string" and Entry.name ~= "" then
                            PlaceName = Entry.name
                        end
                    end)

                    Items.Watermark = Library:Create("Frame", { Parent = Library.HUD.Instance , Position = Pos(0, 30, 0, 50) , BorderSizePixel = 0 , AutomaticSize = Enum.AutomaticSize.XY , Visible = Cfg.WatermarkVisible ~= false , Active = true , ZIndex = 40 }):Draggify("Watermark Position", true)

                    Items.UIGradient = Library:Create("UIGradient", { Rotation = 90 , Parent = Items.Watermark.Instance , Color = ColorSeq{ColorKey(0, Preset.Inline), ColorKey(1, Preset.HighContrast)} })
                    Items.UICorner = Library:Create("UICorner", { TopLeftRadius = UDim.new(0, 6) , TopRightRadius = UDim.new(0, 6) , BottomRightRadius = UDim.new(0, 6) , Parent = Items.Watermark.Instance , BottomLeftRadius = UDim.new(0, 6) })

                    Items.WatermarkTitleHolder = Library:Create("Frame", { Parent = Items.Watermark.Instance , BackgroundTransparency = 1 , BorderSizePixel = 0 , AutomaticSize = Enum.AutomaticSize.XY })
                    Items.UIListLayout = Library:Create("UIListLayout", { Parent = Items.WatermarkTitleHolder.Instance , Padding = UDim.new(0, 19) , SortOrder = Enum.SortOrder.LayoutOrder , FillDirection = Enum.FillDirection.Horizontal })
                    Items.UIPadding = Library:Create("UIPadding", { PaddingTop = UDim.new(0, 14) , PaddingBottom = UDim.new(0, 14) , Parent = Items.WatermarkTitleHolder.Instance , PaddingRight = UDim.new(0, 14) , PaddingLeft = UDim.new(0, 14) })

                    Items.WatermarkTextHolder = Library:Create("Frame", { Parent = Items.WatermarkTitleHolder.Instance , BackgroundTransparency = 1 , BorderSizePixel = 0 , AutomaticSize = Enum.AutomaticSize.XY })
                    Items.UIListLayout = Library:Create("UIListLayout", { Parent = Items.WatermarkTextHolder.Instance , Padding = UDim.new(0, 10) , SortOrder = Enum.SortOrder.LayoutOrder , FillDirection = Enum.FillDirection.Horizontal })

                    local TextHolder = Items.WatermarkTextHolder.Instance

                    Items.ScriptTitle = Library:Create("TextLabel", { LayoutOrder = -2 , FontFace = WatermarkFontSemi , TextColor3 = Preset.TextColor , Text = Library:FormatMenuTitle() , RichText = true , Parent = TextHolder , BorderSizePixel = 0 , BackgroundTransparency = 1 , TextXAlignment = Enum.TextXAlignment.Left , AutomaticSize = Enum.AutomaticSize.XY , TextSize = 17 }):Themify("TextColor", "TextColor3")
                    Items.WatermarkTitle = Items.ScriptTitle
                    Items.UIPadding = Library:Create("UIPadding", { PaddingBottom = UDim.new(0, -1) , Parent = Items.ScriptTitle.Instance })
                    Items.UIPadding = Library:Create("UIPadding", { Parent = TextHolder , PaddingTop = UDim.new(0, -1) })

                    local MakeSep = function(LayoutOrder)
                        local Props = {
                            FontFace = WatermarkFontSemi;
                            TextColor3 = Preset.Unselected;
                            Text = "|";
                            Parent = TextHolder;
                            BorderSizePixel = 0;
                            BackgroundTransparency = 1;
                            TextXAlignment = Enum.TextXAlignment.Left;
                            AutomaticSize = Enum.AutomaticSize.XY;
                            TextSize = 17;
                        }
                        if LayoutOrder ~= nil then
                            Props.LayoutOrder = LayoutOrder
                        end
                        local Sep = Library:Create("TextLabel", Props):Themify("Unselected", "TextColor3")
                        Library:Create("UIPadding", { PaddingBottom = UDim.new(0, -1) , Parent = Sep.Instance , PaddingLeft = UDim.new(0, -2) , PaddingRight = UDim.new(0, -1) })
                        return Sep
                    end

                    local SepAfterTitle = MakeSep(nil)
                    Items.GameName = Library:Create("TextLabel", { FontFace = WatermarkFontMedium , TextColor3 = Preset.TextColor , Text = PlaceName , Parent = TextHolder , BackgroundTransparency = 1 , TextXAlignment = Enum.TextXAlignment.Left , BorderSizePixel = 0 , AutomaticSize = Enum.AutomaticSize.XY , TextSize = 16 }):Themify("TextColor", "TextColor3")
                    Items.UIPadding = Library:Create("UIPadding", { PaddingBottom = UDim.new(0, -1) , Parent = Items.GameName.Instance })
                    local SepAfterGame = MakeSep(nil)
                    Items.Fps = Library:Create("TextLabel", { FontFace = WatermarkFontMedium , TextColor3 = Preset.TextColor , Text = "FPS: 100" , Parent = TextHolder , BackgroundTransparency = 1 , TextXAlignment = Enum.TextXAlignment.Left , BorderSizePixel = 0 , AutomaticSize = Enum.AutomaticSize.XY , TextSize = 16 }):Themify("TextColor", "TextColor3")
                    Items.UIPadding = Library:Create("UIPadding", { PaddingBottom = UDim.new(0, -1) , Parent = Items.Fps.Instance })
                    local SepAfterFps = MakeSep(nil)
                    Items.Ping = Library:Create("TextLabel", { FontFace = WatermarkFontMedium , TextColor3 = Preset.TextColor , Text = "Ping: 100MS" , Parent = TextHolder , BackgroundTransparency = 1 , TextXAlignment = Enum.TextXAlignment.Left , BorderSizePixel = 0 , AutomaticSize = Enum.AutomaticSize.XY , TextSize = 16 }):Themify("TextColor", "TextColor3")
                    Items.UIPadding = Library:Create("UIPadding", { PaddingBottom = UDim.new(0, -1) , Parent = Items.Ping.Instance })
                    Items.IdentifyExecutor = Library:Create("TextLabel", { LayoutOrder = -1 , FontFace = WatermarkFontMedium , TextColor3 = Preset.TextColor , Text = ExecutorName , Parent = TextHolder , BackgroundTransparency = 1 , TextXAlignment = Enum.TextXAlignment.Left , BorderSizePixel = 0 , AutomaticSize = Enum.AutomaticSize.XY , TextSize = 16 }):Themify("TextColor", "TextColor3")
                    Items.UIPadding = Library:Create("UIPadding", { PaddingBottom = UDim.new(0, -1) , Parent = Items.IdentifyExecutor.Instance })
                    local SepBeforeExecutor = MakeSep(-2)

                    Items.UIShadow = Library:Create("UIShadow", { Parent = Items.Watermark.Instance , Transparency = 0.8600000143051147 , BlurRadius = UDim.new(0, 20) })

                    Cfg.WatermarkParts = {
                        Executor = { Label = Items.IdentifyExecutor, Sep = SepBeforeExecutor },
                        Game = { Label = Items.GameName, Sep = SepAfterTitle },
                        Fps = { Label = Items.Fps, Sep = SepAfterGame },
                        Ping = { Label = Items.Ping, Sep = SepAfterFps },
                    }

                    local LastWatermarkTick = tick()

                    Library:Connect(Services.RunService.RenderStepped, function(Delta)
                        if not Cfg.WatermarkVisible then
                            return
                        end

                        local RefreshRate = 1
                        local RefreshFlag = Flags["Refresh Rate"]
                        if RefreshFlag then
                            local Value = RefreshFlag:Get()
                            if type(Value) == "number" then
                                RefreshRate = Value
                            end
                        end

                        local Now = tick()
                        if Now - LastWatermarkTick < RefreshRate then
                            return
                        end

                        LastWatermarkTick = Now

                        local Settings = {"Executor", "Game", "Fps", "Ping"}
                        local SettingsFlag = Flags["WatermarkSettings"]
                        if SettingsFlag then
                            local Value = SettingsFlag:Get()
                            if type(Value) == "table" then
                                Settings = Value
                            end
                        end

                        local Has = function(Name)
                            return table.find(Settings, Name) ~= nil
                        end

                        local Parts = Cfg.WatermarkParts
                        Parts.Executor.Label.Instance.Visible = Has("Executor")
                        Parts.Executor.Sep.Instance.Visible = Has("Executor")
                        Parts.Game.Label.Instance.Visible = Has("Game")
                        Parts.Game.Sep.Instance.Visible = Has("Game")
                        Parts.Fps.Label.Instance.Visible = Has("Fps")
                        Parts.Fps.Sep.Instance.Visible = Has("Fps")
                        Parts.Ping.Label.Instance.Visible = Has("Ping")
                        Parts.Ping.Sep.Instance.Visible = Has("Ping")

                        local WatermarkFps = math.floor(1 / math.max(Delta, 1 / 1000))
                        Items.Fps.Instance.Text = "FPS: " .. WatermarkFps

                        local Ping = 0
                        pcall(function()
                            Ping = math.floor(Services.Stats.PerformanceStats.Ping:GetValue())
                        end)
                        Items.Ping.Instance.Text = "Ping: " .. Ping .. "MS"
                    end)
                end

                do
                    local KbFont = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)

                    Items.KeybindList = Library:Create("CanvasGroup",{GroupTransparency = 1; BackgroundTransparency = 1; Parent = Library.HUD.Instance; Position = Pos(0, 30, 0, 220); Size = Pos(0, 186, 0, 0); BorderSizePixel = 0; ClipsDescendants = true; Visible = true; ZIndex = 40; Active = true}):Draggify("Keybind List Position", true)
                    Items.KeybindListFrame = Library:Create("Frame",{Parent = Items.KeybindList.Instance; Size = Pos(1, 0, 1, 0); BorderSizePixel = 0; BackgroundColor3 = Preset.OtherBackgrounds}):Themify("OtherBackgrounds", "BackgroundColor3")
                    Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 6); TopRightRadius = UDim.new(0, 6); BottomRightRadius = UDim.new(0, 6); Parent = Items.KeybindListFrame.Instance; BottomLeftRadius = UDim.new(0, 6)})
                    Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.KeybindListFrame.Instance; Padding = UDim.new(0, 0); SortOrder = Enum.SortOrder.LayoutOrder; HorizontalFlex = Enum.UIFlexAlignment.Fill})
                    Items.UIStroke = Library:Create("UIStroke",{Color = Preset.Inline; Parent = Items.KeybindListFrame.Instance}):Themify("Inline", "Color")

                    Items.KeybindTopbar = Library:Create("Frame",{LayoutOrder = -2; Parent = Items.KeybindListFrame.Instance; Size = Pos(0, 0, 0, 43); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.X; BackgroundColor3 = Color3.fromRGB(255, 255, 255)})
                    Items.UIGradient = Library:Create("UIGradient",{Rotation = 90; Parent = Items.KeybindTopbar.Instance; Color = ColorSeq{ColorKey(0, Preset.Inline), ColorKey(1, Preset.HighContrast)}})
                    Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 6); TopRightRadius = UDim.new(0, 6); BottomRightRadius = UDim.new(0, 0); Parent = Items.KeybindTopbar.Instance; BottomLeftRadius = UDim.new(0, 0)})
                    Items.UIShadow = Library:Create("UIShadow",{Parent = Items.KeybindTopbar.Instance; Transparency = 0.8600000143051147; BlurRadius = UDim.new(0, 20)})
                    Items.KeybindTitleHolder = Library:Create("Frame",{AnchorPoint = Vec(0, 0.5); Parent = Items.KeybindTopbar.Instance; BackgroundTransparency = 1; Position = Pos(0, -6, 0.5, 1); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY})
                    Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.KeybindTitleHolder.Instance; Padding = UDim.new(0, 10); SortOrder = Enum.SortOrder.LayoutOrder; FillDirection = Enum.FillDirection.Horizontal})
                    Items.KeyboardIcon = Library:Create("ImageLabel",{ImageColor3 = Preset.Accent; Parent = Items.KeybindTitleHolder.Instance; Image = "rbxassetid://85102432786591"; BackgroundTransparency = 1; Size = Pos(0, 16, 0, 16); BorderSizePixel = 0}):Themify("Accent", "ImageColor3")
                    Items.UIPadding = Library:Create("UIPadding",{PaddingBottom = UDim.new(0, 1); PaddingLeft = UDim.new(0, 19); PaddingRight = UDim.new(0, 12); Parent = Items.KeybindTitleHolder.Instance})
                    Items.KeybindTextHolder = Library:Create("Frame",{Parent = Items.KeybindTitleHolder.Instance; BackgroundTransparency = 1; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY})
                    Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.KeybindTextHolder.Instance; SortOrder = Enum.SortOrder.LayoutOrder})
                    Items.KeybindListTitle = Library:Create("TextLabel",{FontFace = KbFont; TextColor3 = Preset.TextColor; Text = "Keybinds"; Parent = Items.KeybindTextHolder.Instance; BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; TextSize = 17}):Themify("TextColor", "TextColor3")
                    Items.UIPadding = Library:Create("UIPadding",{PaddingBottom = UDim.new(0, 2); PaddingRight = UDim.new(0, 1); Parent = Items.KeybindListTitle.Instance})
                    Items.UIPadding = Library:Create("UIPadding",{PaddingTop = UDim.new(0, -1); Parent = Items.KeybindTextHolder.Instance})

                    Items.KeybindSeperator = Library:Create("Frame",{LayoutOrder = -1; Parent = Items.KeybindListFrame.Instance; Size = Pos(0, 0, 0, 1); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.X; BackgroundColor3 = Preset.Inline}):Themify("Inline", "BackgroundColor3")
                    Items.KeybindInner = Library:Create("Frame",{LayoutOrder = 0; Parent = Items.KeybindListFrame.Instance; BackgroundTransparency = 1; Size = Pos(0, 0, 0, 0); BorderSizePixel = 0})

                    Library:LerpKeybinds()
                end

                if Cfg.ChatBox then
                    Library:CreateChatBox(Window, {
                        Text = Data.ChatText or Data.ChatTitle or "Chat",
                        Icon = Data.ChatIcon,
                        Visible = Data.ChatBoxVisible ~= false,
                        Connected = Cfg.ChatBoxConnected,
                        Username = Data.ChatUsername or (LocalPlayer and LocalPlayer.Name),
                    })
                end

                if Cfg.PreviewWindow then
                    Library:CreatePreviewWindow(Window, {
                        Text = Data.PreviewText or Data.PreviewTitle or Data.EspPreviewText or "ESP Preview",
                        Visible = Data.PreviewWindowVisible ~= false and Data.EspPreviewVisible ~= false,
                        Width = Data.PreviewWidth or Data.EspPreviewWidth,
                        Height = Data.PreviewHeight or Data.EspPreviewHeight,
                        Gap = Data.PreviewGap or Data.EspPreviewGap,
                        Side = Data.PreviewSide or Data.EspPreviewSide or "Left",
                    })
                end

                return Window
            end

            Library.CreateEspPreview = Library.CreatePreviewWindow
            Library.SetEspPreviewVisible = Library.SetPreviewWindowVisible

            local CreateTabButton = function(Items, Parent, Text, Icon, Order)
                Items.Button = Library:Create("TextButton",{Parent = Parent; LayoutOrder = Order or 0; BackgroundTransparency = 1; Size = Pos(0, 0, 0, 44); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.X; ZIndex = 2})
                Items.UIListLayout = Library:Create("UIListLayout",{VerticalAlignment = Enum.VerticalAlignment.Center; FillDirection = Enum.FillDirection.Horizontal; Parent = Items.Button.Instance; Padding = UDim.new(0, 8); SortOrder = Enum.SortOrder.LayoutOrder})
                Items.Icon = Library:Create("ImageLabel",{LayoutOrder = 1; ImageColor3 = Preset["Unselected"]; Parent = Items.Button.Instance; Image = Icon or ""; Visible = Icon ~= nil; BackgroundTransparency = 1; Size = Pos(0, 20, 0, 20); BorderSizePixel = 0; ZIndex = 2})
                Items.IconGradient = Library:Create("UIGradient",{Enabled = false; Color = ColorSeq{ColorKey(0, Color3.fromRGB(157, 157, 157)), ColorKey(1, Color3.fromRGB(255, 255, 255))}; Parent = Items.Icon.Instance})
                Items.UIPadding = Library:Create("UIPadding",{Parent = Items.Button.Instance; PaddingRight = UDim.new(0, 14); PaddingLeft = UDim.new(0, 14)})
                Items.Title = Library:Create("TextLabel",{LayoutOrder = 2; FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal); TextColor3 = Preset["Unselected"]; Text = Text; Parent = Items.Button.Instance; BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; TextSize = 16; ZIndex = 2})
                Items.TitlePadding = Library:Create("UIPadding",{PaddingBottom = UDim.new(0, 2); PaddingRight = UDim.new(0, 1); Parent = Items.Title.Instance})

                return Items
            end

            local CreateColumns = function(Owner, Window, Count)
                local Items = Owner.Items
                local PageHolder = Window.Items.PageHolder

                Items.Page = PageHolder
                Items.HolderLayouts = {}
                Owner.Members = {}

                for Index = 1, Count do
                    local Column = Library:Create("ScrollingFrame",{Visible = false; LayoutOrder = Index; ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0); Active = true; AutomaticCanvasSize = Enum.AutomaticSize.Y; ScrollBarThickness = 0; Parent = PageHolder.Instance; Size = Pos(0, 100, 0, 100); BackgroundTransparency = 1; ScrollBarImageTransparency = 1; BorderSizePixel = 0; CanvasSize = Pos(0, 0, 0, 0)})

                    Items[tostring(Index)] = Column
                    Items.HolderLayouts[Index] = Library:Create("UIListLayout",{Parent = Column.Instance; Padding = UDim.new(0, 19); SortOrder = Enum.SortOrder.LayoutOrder; VerticalFlex = Enum.UIFlexAlignment.Fill; HorizontalFlex = Enum.UIFlexAlignment.Fill})

                    table.insert(Owner.Members, Column.Instance)
                end
            end

            Library.AddTab = function(self, Data)
                Data = Data or {}

                local Window = self.Window or Library.Window or self
                local PageList = Data.Pages

                local Cfg = {
                    Text = Data.Text or Data.Name or Data.Title or "Tab",
                    Icon = Data.Icon ~= false and (Data.Icon or "rbxassetid://88639165254091") or nil,
                    Columns = Data.Columns or 2,

                    Items = {},
                    Pages = {},
                    PageInfo = nil,

                    Tweening = false,
                    Active = false,
                    Window = Window,
                    Group = Window,

                    ColumnFillTotals = {},
                    FillColumns = {},
                    Members = {},

                    Sections = {},
                    Sliders = {},
                }

                Window.Tabs = Window.Tabs or {}
                Window.PageCount = (Window.PageCount or 0) + 1
                Cfg.PageCount = Window.PageCount

                local Tab = setmetatable(Cfg, Library)
                local Items = Cfg.Items

                CreateTabButton(Items, Window.Items.TabButtons.Instance, Cfg.Text, Cfg.Icon, Cfg.PageCount)
                table.insert(Window.Tabs, Tab)

                if type(PageList) == "table" and #PageList > 0 then
                    for Index, PageData in PageList do
                        if type(PageData) ~= "table" then
                            PageData = {Name = tostring(PageData)}
                        end

                        local PageCfg = {
                            Text = PageData.Text or PageData.Name or PageData.Title or ("Page " .. Index),
                            Icon = PageData.Icon ~= false and (PageData.Icon or "rbxassetid://112954739915567") or nil,
                            Columns = PageData.Columns or Cfg.Columns,

                            Items = {},

                            Tweening = false,
                            Active = false,
                            ParentTab = Tab,
                            Window = Window,
                            Group = Tab,

                            ColumnFillTotals = {},
                            FillColumns = {},

                            Sections = {},
                            Sliders = {},
                        }

                        CreateTabButton(PageCfg.Items, Window.Items.PageButtons.Instance, PageCfg.Text, PageCfg.Icon, Index)
                        PageCfg.Items.Button.Instance.Visible = false
                        CreateColumns(PageCfg, Window, PageCfg.Columns)

                        local Page = setmetatable(PageCfg, Library)

                        PageCfg.Items.Button:OnClick(function()
                            Page:OpenPage()
                        end)

                        table.insert(Cfg.Pages, Page)
                        table.insert(Window.Tabs, Page)
                    end
                else
                    CreateColumns(Cfg, Window, Cfg.Columns)
                end

                Items.Button:OnClick(function()
                    Tab:OpenTab()
                end)

                if not Window.TabInfo then
                    Tab:OpenTab()
                end

                if #Cfg.Pages > 0 then
                    return unpack(Cfg.Pages)
                end

                return Tab
            end

            Library.AddSection = function(self, Data)
                Data = Data or {}

                if #(rawget(self, "Pages") or {}) > 0 then
                    return (self.PageInfo or self.Pages[1]):AddSection(Data)
                end

                local Cfg = {
                    Text = Data.Title or Data.Text or Data.Name or "Section Title",
                    Description = Data.Description or Data.Subtitle,
                    Side = math.clamp(Data.Side or Data.Column or 1, 1, self.Columns or 2),
                    Fill = Data.Fill,
                    Scrolling = Data.Scrolling,
                    Size = Data.Size,

                    Items = {},
                    Tweening = false,

                    Elements = {},
                    Names = {},
                    SearchElements = {},

                    Tab = self,
                    Window = self.Window,
                    Group = self.Group,
                }

                Cfg.LayoutFlag = self:MakeSectionLayoutFlag(Data, Cfg.Text, Cfg.Side)

                local HasFill = type(Cfg.Fill) == "number" and Cfg.Fill > 0
                local HasDescription = type(Cfg.Description) == "string" and Cfg.Description ~= ""
                local Column = self.Items and self.Items[tostring(Cfg.Side)]
                local Parent = Column and Column.Instance

                local Items = Cfg.Items; do
                    if Parent then
                        if HasFill then
                            self.ColumnFillTotals[Cfg.Side] = (self.ColumnFillTotals[Cfg.Side] or 0) + Cfg.Fill

                            self:EnableColumnFill(Cfg.Side)
                        end

                        Items.Page = self.Items.Page

                        Items.Section = Library:Create("Frame",{Parent = Parent; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = HasFill and Enum.AutomaticSize.None or Enum.AutomaticSize.Y; BackgroundColor3 = Preset["SectionBackground"]})
                        Items.UICorner = Library:Create("UICorner",{Parent = Items.Section.Instance})
                        Items.UIStroke = Library:Create("UIStroke",{Color = Preset["Inline"]; BorderOffset = UDim.new(0, -1); Parent = Items.Section.Instance})
                        Items.SectionLayout = Library:Create("UIListLayout",{Parent = Items.Section.Instance; SortOrder = Enum.SortOrder.LayoutOrder})
                        Items.UIPadding = Library:Create("UIPadding",{Parent = Items.Section.Instance})

                        Items.Topbar = Library:Create("Frame",{Parent = Items.Section.Instance; LayoutOrder = 1; Size = Pos(1, 0, 0, 41); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y})
                        Items.UICorner = Library:Create("UICorner",{Parent = Items.Topbar.Instance; BottomRightRadius = UDim.new(0, 0); BottomLeftRadius = UDim.new(0, 0)})
                        Items.UIGradient = Library:Create("UIGradient",{Rotation = -90; Parent = Items.Topbar.Instance; Color = ColorSeq{ColorKey(0, Preset.LowContrast), ColorKey(1, Preset.HighContrast)}})
                        Items.UIStroke = Library:Create("UIStroke",{Color = Preset["Inline"]; BorderOffset = UDim.new(0, -1); Parent = Items.Topbar.Instance})
                        Items.Title = Library:Create("TextLabel",{LayoutOrder = 1; FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal); TextColor3 = Preset["TextColor"]; Text = Cfg.Text; Parent = Items.Topbar.Instance; BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; TextSize = 16})
                        Items.UIPadding = Library:Create("UIPadding",{PaddingBottom = UDim.new(0, 2); PaddingRight = UDim.new(0, 1); Parent = Items.Title.Instance})
                        Items.TopbarPadding = Library:Create("UIPadding",{PaddingBottom = UDim.new(0, 12); PaddingTop = UDim.new(0, 12); PaddingLeft = UDim.new(0, 14); Parent = Items.Topbar.Instance})
                        Items.TopbarLayout = Library:Create("UIListLayout",{Parent = Items.Topbar.Instance; Padding = UDim.new(0, 3); SortOrder = Enum.SortOrder.LayoutOrder})
                        Items.Description = Library:Create("TextLabel",{LayoutOrder = 2; Visible = HasDescription; FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal); TextColor3 = Preset["Unselected"]; Text = HasDescription and Cfg.Description or ""; Parent = Items.Topbar.Instance; AnchorPoint = Vec(0, 0); Position = Pos(0, 0, 0, 0); Size = Pos(1, -14, 0, 0); TextWrapped = true; BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y; TextSize = 16})
                        Items.UIPadding = Library:Create("UIPadding",{PaddingBottom = UDim.new(0, 2); PaddingLeft = UDim.new(0, -1); Parent = Items.Description.Instance})
                        Items.UIShadow = Library:Create("UIShadow",{Parent = Items.Topbar.Instance; Transparency = 0.8600000143051147; BlurRadius = UDim.new(0, 20)})

                        Items.Main = Items.Title

                        if HasFill then
                            Items.UIFlexItem = Library:Create("UIFlexItem", {Parent = Items.Section.Instance; FlexMode = Enum.UIFlexMode.Custom; GrowRatio = Cfg.Fill; ShrinkRatio = Cfg.Fill})
                        else
                            Items.UIFlexItem = Library:Create("UIFlexItem", {Parent = Items.Section.Instance; FlexMode = Enum.UIFlexMode.None})
                        end

                        local ElementsSize = Cfg.Size
                        if not ElementsSize then
                            ElementsSize = (Cfg.Scrolling and not HasFill) and Pos(1, 0, 0, 200) or Pos(1, 0, 0, 0)
                        end

                        local ElementsHolder = Items.Section:CreateElements({
                            Position = Pos(0, 0, 0, 41),
                            Size = ElementsSize,
                            Padding = UDim.new(0, 8),
                            PaddingTop = UDim.new(0, 8),
                            PaddingBottom = UDim.new(0, 14),
                            PaddingRight = UDim.new(0, 14),
                            PaddingLeft = UDim.new(0, 14),
                            Scrolling = Cfg.Scrolling,
                        })

                        Items.Elements = ElementsHolder.Items.Elements
                        Items.Backdrop = ElementsHolder.Items.Backdrop
                        Items.UIListLayout = ElementsHolder.Items.UIListLayout
                        Items.ElementsPadding = ElementsHolder.Items.UIPadding
                        Cfg.SetVisible = ElementsHolder.SetVisible
                        Cfg.UpdateScrollBackdrop = ElementsHolder.UpdateScrollBackdrop
                        Cfg.DataElements = ElementsHolder.DataElements

                        Items.Elements.Instance.LayoutOrder = 2

                        if HasFill then
                            Items.ElementsFlex = Library:Create("UIFlexItem", {Parent = Items.Elements.Instance; FlexMode = Enum.UIFlexMode.Fill})
                        end

                        Library:Connect(Items.Topbar.Instance:GetPropertyChangedSignal("AbsoluteSize"), function()
                            Items.Elements.Instance.Position = Pos(0, 0, 0, Items.Topbar.Instance.AbsoluteSize.Y / Library:GetGuiScale(Items.Topbar.Instance))
                        end)
                    end
                end

                local Section = setmetatable(Cfg, Library)

                if self.Sections then
                    table.insert(self.Sections, Section)
                end

                Section:RegisterSectionLayout()

                return Section
            end

            Library.AddPreview = function(self, Data)
                Data = Data or {}

                local FillParent = Data.Parent
                    or (self.Items and self.Items.Elements and self.Items.Elements.Instance)
                    or (self.Items and self.Items.Content and self.Items.Content.Instance)

                if not FillParent then
                    return
                end

                local PreviewFont = Font.fromEnum(Enum.Font.Gotham)

                if Library.PreviewFonts and Library.PreviewFonts.Tahoma then
                    PreviewFont = Library.PreviewFonts.Tahoma
                else
                    local Ok, Result = pcall(function()
                        local FontUrl = "https://raw.githubusercontent.com/gut7899/Storage/main/fs-tahoma-8px.ttf"
                        local FontsDir = Library.Directory .. "/Fonts"
                        local FontPath = FontsDir .. "/fs-tahoma-8px.ttf"
                        local DescriptorPath = FontsDir .. "/Tahoma.json"

                        local function IsFontBytes(Bytes)
                            if type(Bytes) ~= "string" or #Bytes < 100 then
                                return false
                            end

                            local Magic = string.sub(Bytes, 1, 4)
                            return Magic == "\0\1\0\0" or Magic == "OTTO" or Magic == "true" or Magic == "wOFF" or Magic == "ttcf"
                        end

                        local function FetchBytes(Url)
                            local Req = (syn and syn.request) or (http and http.request) or http_request or request
                            if Req then
                                local ReqOk, Response = pcall(Req, {Url = Url, Method = "GET"})
                                if ReqOk and type(Response) == "table" and type(Response.Body) == "string" then
                                    return Response.Body
                                end
                            end

                            local GetOk, Body = pcall(game.HttpGet, game, Url)
                            if GetOk then
                                return Body
                            end
                        end

                        if isfolder and not isfolder(FontsDir) then
                            makefolder(FontsDir)
                        elseif makefolder then
                            pcall(makefolder, FontsDir)
                        end

                        if not (isfile and isfile(FontPath) and IsFontBytes(readfile(FontPath))) then
                            local Body = FetchBytes(FontUrl)
                            if not IsFontBytes(Body) then
                                error("Downloaded preview font is not a valid TTF/OTF")
                            end
                            writefile(FontPath, Body)
                        end

                        if typeof(getcustomasset) ~= "function" then
                            error("getcustomasset unavailable")
                        end

                        local Descriptor = {
                            name = "Tahoma",
                            faces = {{
                                name = "Regular",
                                weight = 400,
                                style = "normal",
                                assetId = tostring(getcustomasset(FontPath))
                            }}
                        }

                        writefile(DescriptorPath, Services.HttpService:JSONEncode(Descriptor))
                        return Font.new(getcustomasset(DescriptorPath), Enum.FontWeight.Regular, Enum.FontStyle.Normal)
                    end)

                    if Ok and typeof(Result) == "Font" then
                        PreviewFont = Result
                    end

                    Library.PreviewFonts = { Tahoma = PreviewFont }
                end

                local Owner = Data.Owner or self.Tab or self
                local PreviewPage, PreviewParentTab

                if Data.Page ~= nil or Data.ParentTab ~= nil then
                    PreviewPage = Data.Page
                    PreviewParentTab = Data.ParentTab
                elseif Owner and Owner.Kind ~= "Preview" and Owner.Kind ~= "Chat" and Owner.Kind ~= "Side" then
                    local OwnerParent = Owner.Tab or Owner.ParentTab

                    if OwnerParent and not Owner.Pages then
                        PreviewPage = Owner
                        PreviewParentTab = OwnerParent
                    else
                        PreviewParentTab = Owner
                        PreviewPage = Owner.PageInfo or (Owner.Pages and Owner.Pages[1]) or Owner
                    end
                end

                local ExternalWindow = Data.ExternalWindow
                    or (Data.External and Library.Window and Library.Window.PreviewWindow)
                    or (self.Kind == "Preview" and self)
                    or nil

                local Cfg = {
                    Items = {},
                    Height = Data.Height or 300,
                    Fill = if Data.Fill ~= nil then Data.Fill else (ExternalWindow ~= nil),
                    Section = (self.Items and self.Items.Section) and self or self.Section,
                    Page = PreviewPage,
                    ParentTab = PreviewParentTab,
                    External = ExternalWindow ~= nil,
                    ExternalWindow = ExternalWindow,

                    EnableInputCamera = true,
                    IsViewing = false,
                    AutoRefresh = false,
                    ZoomMultiplier = 2,
                    AutoRotate = true,
                    RotationSpeed = 0.01,
                    RefreshRate = 30,
                    UserId = Data.UserId or 907195,
                    CustomModel = Data.Model,
                    Zoom = Data.Zoom or 10,
                    MinZoom = Data.MinZoom or 2,
                    Player = Data.Player ~= false,
                    Open = false,
                    Tweening = false,
                    AnimationTrack = nil,
                    ModelLoadId = 0,
                    Hidden = false,

                    Settings = {
                        Enabled = true,
                        Font = "Tahoma",
                        FontSize = 12,
                        FontType = "None",

                        BoundingBox = {
                            Enabled = true,
                            Type = "2D",
                            Rotation = 90,
                            Color = {Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255)},
                            Transparency = {0, 0},

                            Glow = {
                                Enabled = true,
                                Rotation = 90,
                                Color = {Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255)},
                                Transparency = {0.65, 0.65},
                            },

                            Fill = {
                                Enabled = true,
                                Rotation = 90,
                                Color = {Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255)},
                                Transparency = {1, 0.5},
                            },
                        },

                        Bars = {
                            HealthBar = {
                                Enabled = true,
                                Position = "Left",
                                Color = {Color3.fromRGB(131, 245, 78), Color3.fromRGB(255, 255, 0), Color3.fromRGB(252, 71, 77)},
                                Transparency = {0, 0},
                                Text = {Enabled = true, Ending = "", Color = Color3.fromRGB(255, 255, 255), Transparency = 0},
                            },
                            ArmorBar = {
                                Enabled = true,
                                Position = "Bottom",
                                Color = {Color3.fromRGB(52, 131, 235), Color3.fromRGB(52, 131, 235), Color3.fromRGB(52, 131, 235)},
                                Transparency = {0, 0},
                                Text = {Enabled = true, Ending = "%", Color = Color3.fromRGB(255, 255, 255), Transparency = 0},
                            },
                        },

                        Name = {Enabled = true, Color = Color3.fromRGB(255, 255, 255), Transparency = 0},
                        Distance = {Enabled = true, Ending = "st", Color = Color3.fromRGB(255, 255, 255), Transparency = 0},
                        Weapon = {Enabled = true, Color = Color3.fromRGB(255, 255, 255), Transparency = 0},
                        Flags = {Enabled = true, Color = Color3.fromRGB(255, 255, 255), Transparency = 0},
                        CharacterName = {Enabled = true, Color = Color3.fromRGB(255, 255, 255), Transparency = 0},
                        Safezone = {Enabled = true, Color = Color3.fromRGB(255, 255, 255), Transparency = 0},
                        SableUser = {Enabled = true, Logo = "rbxassetid://128336153719783", Color = Color3.fromRGB(255, 255, 255), Transparency = 0},

                        Skeleton = {
                            Enabled = false,
                            Color = Color3.fromRGB(255, 255, 255),
                            Transparency = 0,
                        },
                    },
                }

                local Model, ViewportCamera, OriginalModel
                local Items = Cfg.Items
                local SkeletonDrawings = {}

                local SkeletonParts = {
                    "CollarBoneLeft",
                    "CollarBoneRight",
                    "Spine",
                    "Head",
                    "LeftUpperLeg",
                    "LeftLowerLeg",
                    "LeftFoot",
                    "RightUpperLeg",
                    "RightLowerLeg",
                    "RightFoot",
                    "LeftUpperArm",
                    "LeftLowerArm",
                    "LeftHand",
                    "RightUpperArm",
                    "RightLowerArm",
                    "RightHand",
                }

                local function PreviewDrawLine()
                    local MainLine = Drawing.new("Line")
                    MainLine.ZIndex = 2
                    MainLine.Color = Color3.new(1, 1, 1)
                    MainLine.Thickness = 1
                    MainLine.Visible = false
                    MainLine.Transparency = 1

                    local Outline = Drawing.new("Line")
                    Outline.ZIndex = 1
                    Outline.Color = Color3.new(0, 0, 0)
                    Outline.Thickness = 3
                    Outline.Visible = false
                    Outline.Transparency = 1

                    return {
                        Main = MainLine,
                        Outline = Outline,
                    }
                end

                local function HideSkeletonDrawings()
                    for _, DrawingObj in SkeletonDrawings do
                        DrawingObj.Main.Visible = false
                        DrawingObj.Outline.Visible = false
                    end
                end

                local function DestroySkeletonDrawings()
                    HideSkeletonDrawings()

                    for _, DrawingObj in SkeletonDrawings do
                        pcall(function()
                            DrawingObj.Main:Remove()
                        end)

                        pcall(function()
                            DrawingObj.Outline:Remove()
                        end)
                    end

                    table.clear(SkeletonDrawings)
                end

                local SkeletonClipRect = nil

                local function ClipLineToRect(From, To, MinX, MinY, MaxX, MaxY)
                    local X0, Y0, X1, Y1 = From.X, From.Y, To.X, To.Y
                    local DX, DY = X1 - X0, Y1 - Y0
                    local T0, T1 = 0, 1

                    local function ClipEdge(P, Q)
                        if P == 0 then
                            return Q >= 0
                        end

                        local R = Q / P

                        if P < 0 then
                            if R > T1 then
                                return false
                            end

                            if R > T0 then
                                T0 = R
                            end
                        else
                            if R < T0 then
                                return false
                            end

                            if R < T1 then
                                T1 = R
                            end
                        end

                        return true
                    end

                    if ClipEdge(-DX, X0 - MinX) and ClipEdge(DX, MaxX - X0) and ClipEdge(-DY, Y0 - MinY) and ClipEdge(DY, MaxY - Y0) and T0 <= T1 then
                        return Vector2.new(X0 + T0 * DX, Y0 + T0 * DY), Vector2.new(X0 + T1 * DX, Y0 + T1 * DY)
                    end

                    return nil, nil
                end

                local function GetClippedDrawingRect(Gui)
                    if not Gui or not Gui:IsA("GuiObject") then
                        return nil
                    end

                    local Pos = Gui.AbsolutePosition
                    local Size = Gui.AbsoluteSize

                    if Size.X <= 1 or Size.Y <= 1 then
                        return nil
                    end

                    local MinX, MinY = Pos.X, Pos.Y
                    local MaxX, MaxY = Pos.X + Size.X, Pos.Y + Size.Y
                    local Ancestor = Gui.Parent

                    while Ancestor do
                        if Ancestor:IsA("GuiObject") and Ancestor.ClipsDescendants then
                            local APos = Ancestor.AbsolutePosition
                            local ASize = Ancestor.AbsoluteSize
                            MinX = math.max(MinX, APos.X)
                            MinY = math.max(MinY, APos.Y)
                            MaxX = math.min(MaxX, APos.X + ASize.X)
                            MaxY = math.min(MaxY, APos.Y + ASize.Y)
                        end

                        Ancestor = Ancestor.Parent
                    end

                    if MaxX - MinX <= 1 or MaxY - MinY <= 1 then
                        return nil
                    end

                    return MinX, MinY + GuiInset, MaxX, MaxY + GuiInset
                end

                local function PreviewSetLine(Line, From, To, Color, Transparency)
                    if From and To and SkeletonClipRect then
                        From, To = ClipLineToRect(From, To, SkeletonClipRect[1], SkeletonClipRect[2], SkeletonClipRect[3], SkeletonClipRect[4])
                    end

                    local Visible = From and To

                    Line.Main.Visible = Visible ~= nil
                    Line.Outline.Visible = Visible ~= nil

                    if not Visible then
                        return
                    end

                    local Alpha = 1 - math.clamp(Transparency or 0, 0, 1)

                    Line.Main.From = From
                    Line.Main.To = To
                    Line.Outline.From = From
                    Line.Outline.To = To
                    Line.Main.Color = Color
                    Line.Main.Transparency = Alpha
                    Line.Outline.Transparency = Alpha
                end

                Cfg.HideSkeletonDrawings = HideSkeletonDrawings
                Cfg.DestroySkeletonDrawings = DestroySkeletonDrawings

                local CurrentFont = function()
                    return Library.PreviewFonts[Cfg.Settings.Font] or PreviewFont
                end

                for _, Name in SkeletonParts do
                    SkeletonDrawings[Name] = PreviewDrawLine()
                end

                local Layout = {
                    {Pos(0, -1, 0, -1), Pos(0.3, 0, 0, 1), Vec(0, 0), 0},
                    {Pos(0, -1, 0, 0), Pos(0, 1, 0.3, 0), Vec(0, 0), 180},
                    {Pos(1, 1, 0, -1), Pos(0.3, 0, 0, 1), Vec(1, 0), 0},
                    {Pos(1, 1, 0, 0), Pos(0, 1, 0.3, 0), Vec(1, 0), 180},
                    {Pos(0, -1, 1, 1), Pos(0.3, 0, 0, 1), Vec(0, 1), 0},
                    {Pos(0, -1, 1, 1), Pos(0, 1, 0.3, 0), Vec(0, 1), -180},
                    {Pos(1, 1, 1, 1), Pos(0.3, 0, 0, 1), Vec(1, 1), 0},
                    {Pos(1, 1, 1, 1), Pos(0, 1, 0.3, 0), Vec(1, 1), -180},
                }

                do
                    Items.Object = Library:Create("TextButton",{ClipsDescendants = true; Parent = FillParent; BackgroundTransparency = 1; AnchorPoint = Cfg.Fill and Vec(0.5, 0.5) or Vec(0, 0); Position = Cfg.Fill and Pos(0.5, 0, 0.5, 0) or Pos(0, 0, 0, 0); Size = Cfg.Fill and Pos(1, Cfg.External and 0 or -20, 1, Cfg.External and 0 or -20) or Pos(1, 0, 0, Cfg.Height); BorderSizePixel = 0; AutoButtonColor = false; Text = ""; BackgroundColor3 = Color3.fromRGB(255, 255, 255)})
                    Items.ViewportFrame = Library:Create("ViewportFrame",{Position = Pos(0.5, 0, 0.5, 0); AnchorPoint = Vec(0.5, 0.5); BackgroundTransparency = 1; Parent = Items.Object.Instance; Size = Pos(0, Cfg.Height, 0, Cfg.Height); BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(255, 255, 255)})
                    Items.WorldModel = Library:Create("WorldModel",{Parent = Items.ViewportFrame.Instance})

                    if Cfg.Fill then
                        local SyncViewportSize = function()
                            local Size = Items.Object.Instance.AbsoluteSize
                            local Side = math.max(1, math.floor(math.min(Size.X, Size.Y)))
                            Items.ViewportFrame.Instance.Size = Offset(Side, Side)
                        end

                        Library:Connect(Items.Object.Instance:GetPropertyChangedSignal("AbsoluteSize"), SyncViewportSize)
                        task.defer(SyncViewportSize)
                    end
                end

                do
                    Items.TargetHolder = Library:Create("Frame",{Parent = Items.ViewportFrame.Instance; AnchorPoint = Vec(0, 0); Visible = false; BackgroundTransparency = 1; Position = Pos(0, 0, 0, 0); Size = Pos(0, 0, 0, 0); BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(255, 255, 255)})

                    Items.TopHolder = Library:Create("Frame",{Parent = Items.TargetHolder.Instance; AutomaticSize = Enum.AutomaticSize.Y; BackgroundTransparency = 1; AnchorPoint = Vec(0, 1); Position = Pos(0, -2, 0, -5); Size = Pos(1, 4, 0, 0); BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(255, 255, 255)})
                    Items.BottomHolder = Library:Create("Frame",{Parent = Items.TargetHolder.Instance; AutomaticSize = Enum.AutomaticSize.Y; BackgroundTransparency = 1; Position = Pos(0, -2, 1, 3); Size = Pos(1, 4, 0, 0); BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(255, 255, 255)})
                    Items.LeftHolder = Library:Create("Frame",{Parent = Items.TargetHolder.Instance; AutomaticSize = Enum.AutomaticSize.X; BackgroundTransparency = 1; AnchorPoint = Vec(1, 0); Position = Pos(0, -4, 0, -2); Size = Pos(0, 0, 1, 4); BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(255, 255, 255)})
                    Items.RightHolder = Library:Create("Frame",{Parent = Items.TargetHolder.Instance; AutomaticSize = Enum.AutomaticSize.X; BackgroundTransparency = 1; Position = Pos(1, 8, 0, -2); Size = Pos(0, 0, 1, 4); BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(255, 255, 255)})

                    Items.TopTextHolder = Library:Create("Frame",{Parent = Items.TopHolder.Instance; AutomaticSize = Enum.AutomaticSize.Y; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(255, 255, 255)})
                    Library:Create("UIListLayout",{Parent = Items.TopTextHolder.Instance; VerticalAlignment = Enum.VerticalAlignment.Bottom; HorizontalAlignment = Enum.HorizontalAlignment.Center; Padding = UDim.new(0, 0); SortOrder = Enum.SortOrder.LayoutOrder})
                    Library:Create("UIPadding",{Parent = Items.TopTextHolder.Instance; PaddingBottom = UDim.new(0, 2)})

                    Items.BottomTextHolder = Library:Create("Frame",{Parent = Items.BottomHolder.Instance; LayoutOrder = 2; AutomaticSize = Enum.AutomaticSize.Y; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(255, 255, 255)})
                    Library:Create("UIListLayout",{Parent = Items.BottomTextHolder.Instance; HorizontalAlignment = Enum.HorizontalAlignment.Center; Padding = UDim.new(0, 0); SortOrder = Enum.SortOrder.LayoutOrder})
                    Library:Create("UIPadding",{Parent = Items.BottomTextHolder.Instance; PaddingTop = UDim.new(0, 2)})

                    Items.LeftTextHolder = Library:Create("Frame",{Parent = Items.LeftHolder.Instance; AutomaticSize = Enum.AutomaticSize.XY; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(255, 255, 255)})
                    Library:Create("UIListLayout",{Parent = Items.LeftTextHolder.Instance; HorizontalAlignment = Enum.HorizontalAlignment.Right; Padding = UDim.new(0, 0); SortOrder = Enum.SortOrder.LayoutOrder})
                    Library:Create("UIPadding",{Parent = Items.LeftTextHolder.Instance; PaddingTop = UDim.new(0, -3)})

                    Items.RightTextHolder = Library:Create("Frame",{Parent = Items.RightHolder.Instance; LayoutOrder = 2; AutomaticSize = Enum.AutomaticSize.XY; BackgroundTransparency = 1; Size = Pos(0, 0, 0, 0); BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(255, 255, 255)})
                    Library:Create("UIListLayout",{Parent = Items.RightTextHolder.Instance; HorizontalAlignment = Enum.HorizontalAlignment.Left; Padding = UDim.new(0, 0); SortOrder = Enum.SortOrder.LayoutOrder})
                    Library:Create("UIPadding",{Parent = Items.RightTextHolder.Instance; PaddingTop = UDim.new(0, -3)})

                    Items.BarHolders = {}
                    Items.BarHolders.Top = Library:Create("Frame",{Visible = false; Parent = Items.TopHolder.Instance; AutomaticSize = Enum.AutomaticSize.Y; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(255, 255, 255)})
                    Library:Create("UIListLayout",{Parent = Items.BarHolders.Top.Instance; HorizontalAlignment = Enum.HorizontalAlignment.Center; Padding = UDim.new(0, 1); VerticalAlignment = Enum.VerticalAlignment.Bottom; SortOrder = Enum.SortOrder.LayoutOrder})

                    Items.BarHolders.Bottom = Library:Create("Frame",{Visible = false; Parent = Items.BottomHolder.Instance; AutomaticSize = Enum.AutomaticSize.Y; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(255, 255, 255)})
                    Library:Create("UIListLayout",{Parent = Items.BarHolders.Bottom.Instance; HorizontalAlignment = Enum.HorizontalAlignment.Center; Padding = UDim.new(0, 1); VerticalAlignment = Enum.VerticalAlignment.Bottom; SortOrder = Enum.SortOrder.LayoutOrder})
                    Library:Create("UIPadding",{Parent = Items.BarHolders.Bottom.Instance; PaddingTop = UDim.new(0, 2)})

                    Items.BarHolders.Left = Library:Create("Frame",{Visible = false; Parent = Items.LeftHolder.Instance; AutomaticSize = Enum.AutomaticSize.X; BackgroundTransparency = 1; Size = Pos(0, 0, 1, 0); BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(255, 255, 255)})
                    Library:Create("UIListLayout",{Parent = Items.BarHolders.Left.Instance; FillDirection = Enum.FillDirection.Horizontal; HorizontalAlignment = Enum.HorizontalAlignment.Right; Padding = UDim.new(0, 1); SortOrder = Enum.SortOrder.LayoutOrder})
                    Library:Create("UIPadding",{Parent = Items.BarHolders.Left.Instance; PaddingRight = UDim.new(0, 1); PaddingTop = UDim.new(0, -1)})

                    Items.BarHolders.Right = Library:Create("Frame",{Visible = false; Parent = Items.RightHolder.Instance; AutomaticSize = Enum.AutomaticSize.X; BackgroundTransparency = 1; Size = Pos(0, 0, 1, 0); BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(255, 255, 255)})
                    Library:Create("UIListLayout",{Parent = Items.BarHolders.Right.Instance; FillDirection = Enum.FillDirection.Horizontal; HorizontalAlignment = Enum.HorizontalAlignment.Right; Padding = UDim.new(0, 1); SortOrder = Enum.SortOrder.LayoutOrder})
                    Library:Create("UIPadding",{Parent = Items.BarHolders.Right.Instance; PaddingLeft = UDim.new(0, -3); PaddingTop = UDim.new(0, -1)})

                    Library:Create("UIListLayout",{Parent = Items.TopHolder.Instance; VerticalAlignment = Enum.VerticalAlignment.Bottom; Padding = UDim.new(0, 3); SortOrder = Enum.SortOrder.LayoutOrder})
                    Library:Create("UIListLayout",{Parent = Items.BottomHolder.Instance; Padding = UDim.new(0, 1); SortOrder = Enum.SortOrder.LayoutOrder})
                    Library:Create("UIPadding",{Parent = Items.LeftHolder.Instance; PaddingRight = UDim.new(0, 1)})
                    Library:Create("UIListLayout",{Parent = Items.LeftHolder.Instance; FillDirection = Enum.FillDirection.Horizontal; HorizontalAlignment = Enum.HorizontalAlignment.Left; Padding = UDim.new(0, 5); SortOrder = Enum.SortOrder.LayoutOrder})
                    Library:Create("UIListLayout",{Parent = Items.RightHolder.Instance; FillDirection = Enum.FillDirection.Horizontal; HorizontalAlignment = Enum.HorizontalAlignment.Left; Padding = UDim.new(0, 2); SortOrder = Enum.SortOrder.LayoutOrder})

                    Items.BoxGlow = Library:Create("ImageLabel",{Parent = Items.TargetHolder.Instance; ZIndex = 0; Image = "rbxassetid://110204605000367"; ScaleType = Enum.ScaleType.Slice; SliceCenter = Rect.new(Vec(21, 21), Vec(79, 79)); AutomaticSize = Enum.AutomaticSize.XY; ImageTransparency = 0.65; ResampleMode = Enum.ResamplerMode.Pixelated; BackgroundTransparency = 1; Position = Pos(0, -21, 0, -21); Size = Pos(0, 0, 0, 0); BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(255, 255, 255)})
                    Items.BoxGlowGradient = Library:Create("UIGradient",{Parent = Items.BoxGlow.Instance; Rotation = 90; Color = ColorSeq{ColorKey(0, Color3.fromRGB(0, 0, 0)), ColorKey(1, Color3.fromRGB(0, 0, 0))}; Transparency = NumSeq{NumKey(0, 0), NumKey(1, 0)}})
                    Library:Create("UIPadding",{Parent = Items.BoxGlow.Instance; PaddingTop = UDim.new(0, 21); PaddingBottom = UDim.new(0, 20); PaddingLeft = UDim.new(0, 21); PaddingRight = UDim.new(0, 20)})

                    Items.BoxOutlineHolder = Library:Create("Frame",{Parent = Items.BoxGlow.Instance; Visible = false; BackgroundTransparency = 1; Size = Pos(0, 0, 0, 0); BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(255, 255, 255)})
                    Items.BoxOutline = Library:Create("UIStroke",{Parent = Items.BoxOutlineHolder.Instance; Thickness = 3; LineJoinMode = Enum.LineJoinMode.Miter})
                    Items.BoxOutlineGradient = Library:Create("UIGradient",{Parent = Items.BoxOutline.Instance; Rotation = 90; Color = ColorSeq{ColorKey(0, Color3.fromRGB(0, 0, 0)), ColorKey(1, Color3.fromRGB(0, 0, 0))}; Transparency = NumSeq{NumKey(0, 0), NumKey(1, 0)}})

                    Items.BoxInlineHolder = Library:Create("Frame",{Parent = Items.BoxGlow.Instance; Visible = false; BackgroundTransparency = 1; Position = Pos(0, -1, 0, -1); Size = Pos(0, 0, 0, 0); BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(255, 255, 255)})
                    Items.BoxInline = Library:Create("UIStroke",{Parent = Items.BoxInlineHolder.Instance; Color = Color3.fromRGB(255, 255, 255); LineJoinMode = Enum.LineJoinMode.Miter})
                    Items.BoxInlineGradient = Library:Create("UIGradient",{Parent = Items.BoxInline.Instance; Rotation = 90; Color = ColorSeq{ColorKey(0, Color3.fromRGB(0, 0, 0)), ColorKey(1, Color3.fromRGB(255, 255, 255))}; Transparency = NumSeq{NumKey(0, 0), NumKey(1, 0)}})

                    Items.BoxFill = Library:Create("Frame",{Parent = Items.BoxGlow.Instance; Visible = false; BackgroundTransparency = 0; Size = Pos(0, 0, 0, 0); BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(255, 255, 255)})
                    Items.BoxFillGradient = Library:Create("UIGradient",{Parent = Items.BoxFill.Instance; Rotation = 90; Color = ColorSeq{ColorKey(0, Color3.fromRGB(0, 0, 0)), ColorKey(1, Color3.fromRGB(255, 255, 255))}; Transparency = NumSeq{NumKey(0, 1), NumKey(1, 1)}})

                    Items.CornerHolder = Library:Create("Frame",{Parent = Items.BoxGlow.Instance; Visible = false; BackgroundTransparency = 1; Position = Pos(0, -1, 0, -1); Size = Pos(0, 0, 0, 0); BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(255, 255, 255)})
                    Items.Lines = {}
                    Items.LineStrokes = {}
                    for i = 1, 8 do
                        local L = Layout[i]
                        Items.Lines[i] = Library:Create("Frame",{Parent = Items.CornerHolder.Instance; Visible = true; BackgroundTransparency = 0; Position = L[1]; Size = L[2]; AnchorPoint = L[3]; Rotation = L[4]; BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(255, 255, 255)})
                        Items.LineStrokes[i] = Library:Create("UIStroke",{Parent = Items.Lines[i].Instance; Thickness = 1; LineJoinMode = Enum.LineJoinMode.Miter})
                    end

                    Items.Bars = {}
                    local BarDefs = {
                        {Name = "HealthBar", Position = "Left"},
                        {Name = "ArmorBar", Position = "Bottom"},
                    }

                    for _, Def in BarDefs do
                        local Holder = Items.BarHolders[Def.Position]
                        local Vertical = Def.Position == "Left" or Def.Position == "Right"
                        local BarSet = {Vertical = Vertical}

                        BarSet.Backdrop = Library:Create("Frame",{Parent = Holder.Instance; ZIndex = 5; LayoutOrder = 0; Visible = true; BackgroundTransparency = 0; Size = Vertical and Pos(0, 3, 1, 1) or Pos(1, 2, 0, 3); BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(0, 0, 0)})

                        BarSet.Bar = Library:Create("Frame",{Parent = BarSet.Backdrop.Instance; ZIndex = 6; BackgroundTransparency = 0; BorderSizePixel = 0; BackgroundColor3 = Color3.fromRGB(255, 255, 255); AnchorPoint = Vertical and Vec(0.5, 1) or Vec(0, 0.5); Position = Vertical and Pos(0.5, 0, 1, -1) or Pos(0, 1, 0.5, 0); Size = Vertical and Pos(0, 1, 1, -1) or Pos(1, 0, 0, 1)})
                        BarSet.Gradient = Library:Create("UIGradient",{Parent = BarSet.Bar.Instance; Rotation = Vertical and 90 or 0; Color = ColorSeq{ColorKey(0, Color3.fromRGB(0, 0, 0)), ColorKey(0.5, Color3.fromRGB(0, 0, 0)), ColorKey(1, Color3.fromRGB(255, 255, 255))}; Transparency = NumSeq{NumKey(0, 0), NumKey(1, 0)}})
                        BarSet.Text = Library:Create("TextLabel",{Parent = BarSet.Bar.Instance; FontFace = CurrentFont(); TextSize = 12; ZIndex = 20; TextColor3 = Color3.fromRGB(255, 255, 255); Text = ""; AnchorPoint = Vertical and Vec(0.5, 0) or Vec(1, 0.5); Position = Vertical and Pos(0.5, 0, 0, -3) or Pos(1, 1, 0.5, 0); TextXAlignment = Vertical and Enum.TextXAlignment.Center or Enum.TextXAlignment.Right; BorderSizePixel = 0; Visible = false; BackgroundTransparency = 1; AutomaticSize = Enum.AutomaticSize.XY})
                        BarSet.TextStroke = Library:Create("UIStroke",{Parent = BarSet.Text.Instance; Color = Color3.fromRGB(0, 0, 0); LineJoinMode = Enum.LineJoinMode.Miter})

                        Items.Bars[Def.Name] = BarSet
                    end

                    Items.Texts = {}

                    Items.TargetName = Library:Create("TextLabel",{Parent = Items.TopTextHolder.Instance; FontFace = CurrentFont(); TextSize = 12; LayoutOrder = 2; TextColor3 = Color3.fromRGB(255, 255, 255); Text = Services.Players.LocalPlayer.Name; TextXAlignment = Enum.TextXAlignment.Center; BorderSizePixel = 0; Visible = false; BackgroundTransparency = 1; ZIndex = 20; AutomaticSize = Enum.AutomaticSize.Y; Size = Pos(1, 0, 0, 0)})
                    Items.TargetNameStroke = Library:Create("UIStroke",{Parent = Items.TargetName.Instance; Color = Color3.fromRGB(0, 0, 0); LineJoinMode = Enum.LineJoinMode.Miter})

                    Items.Distance = Library:Create("TextLabel",{Parent = Items.BottomTextHolder.Instance; FontFace = CurrentFont(); TextSize = 12; LayoutOrder = 2; TextColor3 = Color3.fromRGB(255, 255, 255); Text = "100st"; TextXAlignment = Enum.TextXAlignment.Center; BorderSizePixel = 0; Visible = false; BackgroundTransparency = 1; ZIndex = 5; AutomaticSize = Enum.AutomaticSize.Y; Size = Pos(1, 0, 0, 0)})
                    Items.DistanceStroke = Library:Create("UIStroke",{Parent = Items.Distance.Instance; Color = Color3.fromRGB(0, 0, 0); LineJoinMode = Enum.LineJoinMode.Miter})

                    Items.Weapon = Library:Create("TextLabel",{Parent = Items.BottomTextHolder.Instance; FontFace = CurrentFont(); TextSize = 12; LayoutOrder = 2; TextColor3 = Color3.fromRGB(255, 255, 255); Text = "none"; TextXAlignment = Enum.TextXAlignment.Center; BorderSizePixel = 0; Visible = false; BackgroundTransparency = 1; ZIndex = 5; AutomaticSize = Enum.AutomaticSize.Y; Size = Pos(1, 0, 0, 0)})
                    Items.WeaponStroke = Library:Create("UIStroke",{Parent = Items.Weapon.Instance; Color = Color3.fromRGB(0, 0, 0); LineJoinMode = Enum.LineJoinMode.Miter})

                    Items.Flags = Library:Create("TextLabel",{Parent = Items.RightTextHolder.Instance; FontFace = CurrentFont(); TextSize = 12; RichText = true; LayoutOrder = 2; TextColor3 = Color3.fromRGB(255, 255, 255); Text = "Flags"; TextXAlignment = Enum.TextXAlignment.Left; BorderSizePixel = 0; Visible = false; BackgroundTransparency = 1; ZIndex = 20; AutomaticSize = Enum.AutomaticSize.Y; Size = Pos(1, 0, 0, 0)})
                    Items.FlagsStroke = Library:Create("UIStroke",{Parent = Items.Flags.Instance; Color = Color3.fromRGB(0, 0, 0); LineJoinMode = Enum.LineJoinMode.Miter})

                    Items.CharacterName = Library:Create("TextLabel",{Parent = Items.TopTextHolder.Instance; FontFace = CurrentFont(); TextSize = 12; LayoutOrder = 1; TextColor3 = Color3.fromRGB(255, 255, 255); Text = ""; BackgroundTransparency = 1; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY})
                    Items.CharacterNameStroke = Library:Create("UIStroke",{Parent = Items.CharacterName.Instance; Color = Color3.fromRGB(0, 0, 0); LineJoinMode = Enum.LineJoinMode.Miter})

                    Items.Safezone = Library:Create("TextLabel",{Parent = Items.LeftTextHolder.Instance; FontFace = CurrentFont(); TextSize = 12; LayoutOrder = 1; TextColor3 = Color3.fromRGB(255, 255, 255); Text = ""; BackgroundTransparency = 1; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY})
                    Items.SafezoneStroke = Library:Create("UIStroke",{Parent = Items.Safezone.Instance; Color = Color3.fromRGB(0, 0, 0); LineJoinMode = Enum.LineJoinMode.Miter})

                    Items.SableUser = Library:Create("ImageLabel",{Parent = Items.LeftTextHolder.Instance; LayoutOrder = 2; Image = "rbxassetid://128336153719783"; ImageColor3 = Color3.fromRGB(255, 255, 255); ScaleType = Enum.ScaleType.Fit; Size = UDim2.fromOffset(12, 12); BackgroundTransparency = 1; BorderSizePixel = 0})

                    Items.Texts.Name = Items.TargetName
                    Items.Texts.CharacterName = Items.CharacterName
                    Items.Texts.Safezone = Items.Safezone
                    Items.Texts.Distance = Items.Distance
                    Items.Texts.Weapon = Items.Weapon
                    Items.Texts.Flags = Items.Flags
                end

                Cfg.ApplyFontType = function(Text)
                    Text = tostring(Text or "")
                    local T = string.lower(tostring(Cfg.Settings.FontType or ""))

                    if T == "uppercase" then
                        return string.upper(Text)
                    elseif T == "lowercase" then
                        return string.lower(Text)
                    end

                    return Text
                end

                do
                    Cfg.Update = function()
                        local S = Cfg.Settings

                        do
                            local CurrentFontType = string.lower(tostring(S.FontType or ""))

                            if CurrentFontType == "uppercase" then
                                S.FontType = "Uppercase"
                            elseif CurrentFontType == "lowercase" then
                                S.FontType = "Lowercase"
                            else
                                S.FontType = "None"
                            end
                        end

                        local Enabled = S.Enabled

                        Items.TargetHolder.Instance.Parent = Enabled and Items.ViewportFrame.Instance or Library.Other.Instance

                        local FontFace = CurrentFont()
                        local FontSize = S.FontSize or 12

                        for _, Label in Items.Texts do
                            Label.Instance.TextSize = FontSize
                            Label.Instance.FontFace = FontFace
                        end

                        for _, Bar in Items.Bars do
                            Bar.Text.Instance.TextSize = FontSize
                            Bar.Text.Instance.FontFace = FontFace
                        end

                        local Box = S.BoundingBox
                        local BoxEnabled = Box.Enabled
                        local Is2D = Box.Type == "2D"

                        Items.BoxGlow.Instance.ImageTransparency = (BoxEnabled and Box.Glow.Enabled) and 0 or 1
                        Items.BoxGlowGradient.Instance.Rotation = Box.Glow.Rotation
                        Items.BoxGlowGradient.Instance.Color = ColorSeq{ColorKey(0, Box.Glow.Color[1]), ColorKey(1, Box.Glow.Color[2])}
                        Items.BoxGlowGradient.Instance.Transparency = NumSeq{NumKey(0, Box.Glow.Transparency[1]), NumKey(1, Box.Glow.Transparency[2])}

                        Items.BoxOutlineHolder.Instance.Visible = BoxEnabled and Is2D
                        Items.BoxInlineHolder.Instance.Visible = BoxEnabled and Is2D
                        Items.CornerHolder.Instance.Visible = BoxEnabled and not Is2D
                        Items.BoxFill.Instance.Visible = BoxEnabled and Box.Fill.Enabled

                        Items.BoxOutlineGradient.Instance.Rotation = Box.Rotation
                        Items.BoxOutlineGradient.Instance.Transparency = NumSeq{NumKey(0, Box.Transparency[1]), NumKey(1, Box.Transparency[2])}

                        Items.BoxInlineGradient.Instance.Rotation = Box.Rotation
                        Items.BoxInlineGradient.Instance.Color = ColorSeq{ColorKey(0, Box.Color[1]), ColorKey(1, Box.Color[2])}
                        Items.BoxInlineGradient.Instance.Transparency = NumSeq{NumKey(0, Box.Transparency[1]), NumKey(1, Box.Transparency[2])}

                        Items.BoxFillGradient.Instance.Rotation = Box.Fill.Rotation
                        Items.BoxFillGradient.Instance.Color = ColorSeq{ColorKey(0, Box.Fill.Color[1]), ColorKey(1, Box.Fill.Color[2])}
                        Items.BoxFillGradient.Instance.Transparency = NumSeq{NumKey(0, Box.Fill.Transparency[1]), NumKey(1, Box.Fill.Transparency[2])}

                        for i = 1, 8 do
                            Items.Lines[i].Instance.BackgroundColor3 = Box.Color[1]
                            Items.Lines[i].Instance.BackgroundTransparency = Box.Transparency[1]
                            Items.LineStrokes[i].Instance.Transparency = Box.Transparency[1]
                        end

                        for Name, Bar in Items.Bars do
                            local BS = S.Bars[Name]

                            if BS then
                                local Colors = BS.Color or {Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255)}
                                local Trans = BS.Transparency or {0, 0}
                                local Text = BS.Text or {}
                                local ShowBar = Enabled and Cfg.Player and BS.Enabled

                                Items.BarHolders[BS.Position or (Name == "HealthBar" and "Left" or "Bottom")].Instance.Visible = ShowBar
                                Bar.Gradient.Instance.Color = ColorSeq{ColorKey(0, Colors[1]), ColorKey(0.5, Colors[2] or Colors[1]), ColorKey(1, Colors[3] or Colors[1])}
                                Bar.Gradient.Instance.Transparency = NumSeq{NumKey(0, Trans[1] or 0), NumKey(1, Trans[2] or Trans[1] or 0)}

                                Bar.Text.Instance.Visible = ShowBar and Text.Enabled
                                Bar.Text.Instance.TextColor3 = Text.Color or Color3.fromRGB(255, 255, 255)
                                Bar.Text.Instance.TextTransparency = Text.Transparency or 0
                                Bar.TextStroke.Instance.Transparency = Text.Transparency or 0
                            end
                        end

                        local function SetText(Label, Stroke, TS, Content)
                            Label.Instance.Visible = TS.Enabled
                            Label.Instance.TextColor3 = TS.Color
                            Label.Instance.TextTransparency = TS.Transparency
                            Stroke.Instance.Transparency = TS.Transparency
                            Label.Instance.Text = Cfg.ApplyFontType(Content)
                        end

                        local Client = Services.Players.LocalPlayer
                        local Character = Client.Character
                        local Held = Character and Character:FindFirstChildOfClass("Tool")

                        SetText(Items.TargetName, Items.TargetNameStroke, S.Name, Client.Name)
                        SetText(Items.Distance, Items.DistanceStroke, S.Distance, "0" .. (S.Distance.Ending or ""))
                        SetText(Items.Weapon, Items.WeaponStroke, {
                            Enabled = Cfg.Player and S.Weapon.Enabled,
                            Color = S.Weapon.Color,
                            Transparency = S.Weapon.Transparency,
                        }, Held and Held.Name or "Tec-9 Drum")
                        SetText(Items.Flags, Items.FlagsStroke, S.Flags, "sprinting")

                        SetText(Items.CharacterName, Items.CharacterNameStroke, S.CharacterName,
                            tostring((Services.Players.LocalPlayer.Character and Services.Players.LocalPlayer.Character:GetAttribute("FullName")) or "Character Name"))
                        SetText(Items.Safezone, Items.SafezoneStroke, S.Safezone, "🛡️")

                        Items.SableUser.Instance.Visible = S.SableUser.Enabled
                        Items.SableUser.Instance.Image = S.SableUser.Logo
                        Items.SableUser.Instance.ImageColor3 = S.SableUser.Color
                        Items.SableUser.Instance.ImageTransparency = S.SableUser.Transparency
                        Items.SableUser.Instance.Size = UDim2.fromOffset(FontSize, FontSize)
                    end
                end

                Cfg.RenderBar = function(Name, Value)
                    local BS = Cfg.Settings.Bars and Cfg.Settings.Bars[Name]
                    local Bar = Items.Bars[Name]

                    if not (Cfg.Player and BS and Bar and Cfg.Settings.Enabled and BS.Enabled) then
                        return
                    end

                    if Bar.Vertical then
                        local H = Bar.Backdrop.Instance.AbsoluteSize.Y
                        Bar.Bar.Instance.Size = UDim2.fromOffset(1, math.max(0, math.floor(H * Value) - 1))
                    else
                        local W = Bar.Backdrop.Instance.AbsoluteSize.X
                        Bar.Bar.Instance.Size = UDim2.fromOffset(math.max(0, math.floor(W * Value) - 1), 1)
                    end

                    local Text = BS.Text
                    if Text and Text.Enabled then
                        Bar.Text.Instance.Text = Cfg.ApplyFontType(tostring(math.clamp(math.floor(Value * 100 + 0.5), 0, 100)) .. (Text.Ending or ""))
                    end
                end

                do
                    Cfg.IsActive = function()
                        if Library.Window and not Library.Window.Open then
                            return false
                        end

                        if Library.Items and Library.Items.Instance and not Library.Items.Instance.Enabled then
                            return false
                        end

                        if Cfg.ExternalWindow then
                            if Cfg.ExternalWindow.Visible == false then
                                return false
                            end

                            local Side = Cfg.ExternalWindow.Items and Cfg.ExternalWindow.Items.SideWindow
                            if Side and Side.Instance and not Side.Instance.Visible then
                                return false
                            end
                        end

                        if not Cfg.ExternalWindow then
                            local ParentTab = Cfg.ParentTab
                            local Page = Cfg.Page
                            local MenuHosted = ParentTab and ParentTab.Pages ~= nil

                            if MenuHosted then
                                if Library.Window and Library.Window.TabInfo and Library.Window.TabInfo ~= ParentTab then
                                    return false
                                end

                                if Page and ParentTab.PageInfo and ParentTab.PageInfo ~= Page then
                                    return false
                                end
                            elseif ParentTab then
                                if Library.Window and Library.Window.TabInfo and Library.Window.TabInfo ~= ParentTab then
                                    return false
                                end

                                if Page and ParentTab.PageInfo and ParentTab.PageInfo ~= Page then
                                    return false
                                end
                            end
                        end

                        local Obj = Items.Object.Instance
                        if not Obj.Visible or not Obj:IsDescendantOf(game) or Obj.AbsoluteSize.Y <= 0 then
                            return false
                        end

                        local Frame = Items.ViewportFrame and Items.ViewportFrame.Instance
                        if not Frame then
                            return false
                        end

                        if not GetClippedDrawingRect(Frame) then
                            return false
                        end

                        return true
                    end

                    Cfg.StopViewing = function(Refreshing)
                        Cfg.ClearAnimation()
                        HideSkeletonDrawings()
                        Cfg.ModelLoadId = (Cfg.ModelLoadId or 0) + 1

                        if Model then
                            Model:Destroy()
                            Model = nil
                        end

                        if Items.WorldModel then
                            Items.WorldModel.Instance:ClearAllChildren()
                        end

                        if not Refreshing then
                            if ViewportCamera then
                                ViewportCamera:Destroy()
                                ViewportCamera = nil
                            end

                            Cfg.IsViewing = false
                        end
                    end

                    Cfg.GetModelRoot = function(Target)
                        if not Target then
                            return nil
                        end

                        local Root = Target:FindFirstChild("HumanoidRootPart")
                        if Root then
                            return Root
                        end

                        if Target:IsA("Model") and Target.PrimaryPart then
                            return Target.PrimaryPart
                        end

                        return Target:FindFirstChildWhichIsA("BasePart", true)
                    end

                    Cfg.ResolvePreviewSource = function(Source)
                        if not Source or typeof(Source) ~= "Instance" then
                            return nil
                        end

                        local Avatar = Source:Clone()

                        if Avatar:IsA("Model") then
                            return Avatar
                        end

                        if Avatar:IsA("BasePart") then
                            local Wrapper = Instance.new("Model")
                            Wrapper.Name = Avatar.Name
                            Avatar.Parent = Wrapper
                            Wrapper.PrimaryPart = Avatar
                            return Wrapper
                        end

                        local Nested = Avatar:FindFirstChildWhichIsA("Model", true)
                        if Nested then
                            Nested.Parent = nil
                            Avatar:Destroy()
                            return Nested
                        end

                        local Wrapper = Instance.new("Model")
                        Wrapper.Name = Avatar.Name

                        for _, Child in Avatar:GetChildren() do
                            Child.Parent = Wrapper
                        end

                        Avatar:Destroy()

                        if not Wrapper:FindFirstChildWhichIsA("BasePart", true) then
                            Wrapper:Destroy()
                            return nil
                        end

                        return Wrapper
                    end

                    Cfg.PrepareViewportModel = function(Avatar, Updating)
                        local LoadId = Cfg.ModelLoadId or 0

                        if not Avatar or not Avatar:IsA("Model") then
                            if Avatar then
                                Avatar:Destroy()
                            end

                            return false
                        end

                        Avatar.Parent = Services.Workspace

                        local Humanoid = Avatar:FindFirstChildOfClass("Humanoid")
                        if Humanoid then
                            Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
                            Humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff

                            Humanoid:BuildRigFromAttachments()
                        end

                        Services.RunService.Heartbeat:Wait()
                        Services.RunService.Heartbeat:Wait()

                        if LoadId ~= Cfg.ModelLoadId or not Avatar.Parent then
                            if Avatar then
                                Avatar:Destroy()
                            end

                            return false
                        end

                        for _, Part in Avatar:GetDescendants() do
                            if Part:IsA("BasePart") then
                                Part.Anchored = true
                                Part.CanCollide = false
                            end
                        end

                        local Root = Cfg.GetModelRoot(Avatar)

                        if Root then
                            Avatar.PrimaryPart = Root
                            Avatar:PivotTo(CFrame.new(0, 0, 0))
                        end

                        if LoadId ~= Cfg.ModelLoadId then
                            Avatar:Destroy()
                            return false
                        end

                        Model = Avatar
                        Model.Parent = Items.WorldModel.Instance

                        if not Updating then
                            ViewportCamera = Instance.new("Camera")
                            ViewportCamera.Parent = Items.ViewportFrame.Instance
                            Items.ViewportFrame.Instance.CurrentCamera = ViewportCamera
                            ViewportCamera.FieldOfView = 60
                            Cfg.IsViewing = true
                        end

                        return true
                    end

                    Cfg.LoadAvatar = function(UserId, Updating)
                        if not UserId then
                            return
                        end

                        Cfg.StopViewing(Updating)

                        local LoadId = Cfg.ModelLoadId
                        local Success, Description = pcall(function()
                            return Services.Players:GetHumanoidDescriptionFromUserId(UserId)
                        end)

                        if LoadId ~= Cfg.ModelLoadId then
                            return
                        end

                        if not Success or not Description then
                            return
                        end

                        local Avatar

                        for _, RigType in {Enum.HumanoidRigType.R15, Enum.HumanoidRigType.R6} do
                            if LoadId ~= Cfg.ModelLoadId then
                                return
                            end

                            local AvatarSuccess, Result = pcall(function()
                                return Services.Players:CreateHumanoidModelFromDescription(Description, RigType)
                            end)

                            if AvatarSuccess and Result then
                                Avatar = Result
                                break
                            end
                        end

                        if LoadId ~= Cfg.ModelLoadId then
                            if Avatar then
                                Avatar:Destroy()
                            end

                            return
                        end

                        if not Avatar then
                            return
                        end

                        if not Cfg.PrepareViewportModel(Avatar, Updating) then
                            return
                        end

                        OriginalModel = UserId
                        Cfg.LoadedFromModel = false
                    end

                    Cfg.LoadCustomModel = function(Source, Updating)
                        if not Source or typeof(Source) ~= "Instance" then
                            return false
                        end

                        Cfg.StopViewing(Updating)

                        local LoadId = Cfg.ModelLoadId
                        local Avatar = Cfg.ResolvePreviewSource(Source)

                        if not Avatar then
                            return false
                        end

                        if LoadId ~= Cfg.ModelLoadId then
                            Avatar:Destroy()
                            return false
                        end

                        if not Cfg.PrepareViewportModel(Avatar, Updating) then
                            return false
                        end

                        OriginalModel = Source
                        Cfg.LoadedFromModel = true
                        Cfg.CustomModel = Source

                        return true
                    end

                    Cfg.LoadPreviewModel = function(Updating)
                        if Cfg.CustomModel and typeof(Cfg.CustomModel) == "Instance" then
                            local Success = Cfg.LoadCustomModel(Cfg.CustomModel, Updating)

                            if Success and Model then
                                return true
                            end
                        end

                        Cfg.LoadAvatar(Cfg.UserId, Updating)

                        return Model ~= nil
                    end

                    Cfg.SetAnchored = function(Anchored)
                        if not Model then
                            return
                        end

                        for _, Part in Model:GetDescendants() do
                            if Part:IsA("BasePart") then
                                Part.Anchored = Anchored
                            end
                        end

                        if not Anchored then
                            local Root = Model:FindFirstChild("HumanoidRootPart")
                            if Root then
                                Root.Anchored = true
                            end
                        end
                    end

                    Cfg.ParseAnimationId = function(Text)
                        if not Text or Text == "" then
                            return
                        end

                        local Id = tostring(Text):match("(%d+)")
                        if Id then
                            return "rbxassetid://" .. Id
                        end
                    end

                    Cfg.ClearAnimation = function()
                        if Cfg.AnimationTrack then
                            Cfg.AnimationTrack:Stop(0)
                            Cfg.AnimationTrack:Destroy()
                            Cfg.AnimationTrack = nil
                        end

                        local Humanoid = Model and Model:FindFirstChildOfClass("Humanoid")
                        local Animator = Humanoid and Humanoid:FindFirstChildOfClass("Animator")

                        if Animator then
                            for _, Track in Animator:GetPlayingAnimationTracks() do
                                Track:Stop(0)
                            end
                        end
                    end

                    Cfg.StopAnimation = function()
                        Cfg.ClearAnimation()
                        Cfg.AutoRotate = true

                        if Cfg.LoadedFromModel and Cfg.CustomModel then
                            Cfg.LoadCustomModel(Cfg.CustomModel, true)
                        else
                            local UserId = type(OriginalModel) == "number" and OriginalModel or Cfg.UserId

                            if UserId then
                                Cfg.LoadAvatar(UserId, true)
                            else
                                Cfg.SetAnchored(true)

                                if Model then
                                    local Root = Cfg.GetModelRoot(Model)

                                    if Root and Model:IsA("Model") then
                                        Model:PivotTo(CFrame.new(0, 0, 0))
                                    end
                                end
                            end
                        end
                    end

                    Cfg.PlayAnimation = function(Text)
                        if not Model then
                            return
                        end

                        local Humanoid = Model:FindFirstChildOfClass("Humanoid")
                        if not Humanoid then
                            return
                        end

                        local Id = Cfg.ParseAnimationId(Text)
                        if not Id then
                            return
                        end

                        Cfg.ClearAnimation()

                        local Animation = Instance.new("Animation")
                        Animation.AnimationId = Id

                        local Success, Track = pcall(function()
                            return Humanoid:LoadAnimation(Animation)
                        end)

                        if not Success or not Track then
                            return
                        end

                        Cfg.SetAnchored(false)
                        Cfg.AutoRotate = false
                        Cfg.AnimationTrack = Track
                        Track:Play()
                    end
                end

                do
                    local ToHolderPoint = function(WorldPosition)
                        local ScreenPosition, OnScreen = ViewportCamera:WorldToViewportPoint(WorldPosition)
                        local HolderSize = Items.ViewportFrame.Instance.AbsoluteSize
                        local ViewportSize = ViewportCamera.ViewportSize
                        local ScaleX = HolderSize.X / math.max(ViewportSize.X, 0.001)
                        local ScaleY = HolderSize.Y / math.max(ViewportSize.Y, 0.001)

                        return Vector2.new(ScreenPosition.X * ScaleX, ScreenPosition.Y * ScaleY), OnScreen, ScreenPosition.Z
                    end

                    function Cfg:WorldToScreen(WorldPosition)
                        return ToHolderPoint(WorldPosition)
                    end

                    function Cfg:BoxSolve(Path)
                        if not Path or not Model then
                            return nil, nil, nil
                        end

                        local HolderSize = Items.ViewportFrame.Instance.AbsoluteSize
                        local MinX, MinY, MaxX, MaxY = 9000, 9000, -9000, -9000
                        local Position, OnScreen, Depth = ToHolderPoint(Path.Position)
                        local BoxWidth, BoxHeight = 0, 0
                        local HasCorners = false

                        for _, Part in Model:GetDescendants() do
                            if Part:IsA("BasePart") and Part.Name ~= "HumanoidRootPart" and Part.Transparency ~= 1 then
                                local PartCFrame = Part.CFrame
                                local PartSize = Part.Size
                                local Corners = {
                                    PartCFrame * Vector3.new(PartSize.X / 2, PartSize.Y / 2, PartSize.Z / 2),
                                    PartCFrame * Vector3.new(-PartSize.X / 2, PartSize.Y / 2, PartSize.Z / 2),
                                    PartCFrame * Vector3.new(PartSize.X / 2, -PartSize.Y / 2, PartSize.Z / 2),
                                    PartCFrame * Vector3.new(-PartSize.X / 2, -PartSize.Y / 2, PartSize.Z / 2),
                                    PartCFrame * Vector3.new(PartSize.X / 2, PartSize.Y / 2, -PartSize.Z / 2),
                                    PartCFrame * Vector3.new(-PartSize.X / 2, PartSize.Y / 2, -PartSize.Z / 2),
                                    PartCFrame * Vector3.new(PartSize.X / 2, -PartSize.Y / 2, -PartSize.Z / 2),
                                    PartCFrame * Vector3.new(-PartSize.X / 2, -PartSize.Y / 2, -PartSize.Z / 2),
                                }

                                for _, Corner in Corners do
                                    local ScreenPosition = ToHolderPoint(Corner)

                                    MinX = math.min(MinX, ScreenPosition.X)
                                    MinY = math.min(MinY, ScreenPosition.Y)
                                    MaxX = math.max(MaxX, ScreenPosition.X)
                                    MaxY = math.max(MaxY, ScreenPosition.Y)
                                    HasCorners = true
                                end
                            end
                        end

                        if HasCorners then
                            BoxWidth, BoxHeight = MaxX - MinX, MaxY - MinY
                        else
                            local Scale = (Path.Size.Y * HolderSize.Y) / (math.max(Depth, 0.001) * 2)

                            BoxWidth, BoxHeight = 3 * Scale, 4.5 * Scale
                            MinX, MinY = Position.X - (BoxWidth / 2), Position.Y - (BoxHeight / 2)
                        end

                        local Distance = (Path.Position - ViewportCamera.CFrame.Position).Magnitude
                        local NewDistance = math.floor(Distance * 0.333)
                        local BoxSize = Vector2.new(math.floor(BoxWidth), math.floor(BoxHeight))
                        local BoxPosition = Vector2.new(math.floor(MinX), math.floor(MinY))

                        return BoxSize, BoxPosition, OnScreen, NewDistance
                    end
                end

                do
                    Cfg.Init = function()
                        local targetRotationX, targetRotationY = 0, 0
                        local rotationX, rotationY = 0, 0
                        local targetDistance, distance = Cfg.Zoom, Cfg.Zoom
                        local dragging = false
                        local lastpos = Vector2.zero
                        local LerpSpeed = 0.18

                        Library:Connect(Services.UserInputService.InputChanged, function(Input)
                            if not Cfg.EnableInputCamera then return end

                            if dragging and Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
                                local delta = Input.Position - lastpos
                                lastpos = Input.Position

                                targetRotationY -= delta.X * 0.01
                                targetRotationX -= delta.Y * 0.01
                                targetRotationX = math.clamp(targetRotationX, -math.pi / 2 + 0.1, math.pi / 2 - 0.1)
                            end

                            if Input.UserInputType == Enum.UserInputType.MouseWheel and dragging then
                                targetDistance = math.clamp(targetDistance - (Input.Position.Z * Cfg.ZoomMultiplier), Cfg.MinZoom, math.huge)
                            end
                        end)

                        Items.ViewportFrame.Instance.InputBegan:Connect(function(Input)
                            if not Cfg.EnableInputCamera then return end

                            if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                                dragging = true
                                lastpos = Input.Position
                            elseif Input.KeyCode == Enum.KeyCode.LeftShift then
                                Cfg.ZoomMultiplier = 10
                            end
                        end)

                        Items.ViewportFrame.Instance.InputEnded:Connect(function(Input)
                            if not Cfg.EnableInputCamera then return end

                            if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                                dragging = false
                                targetDistance = Cfg.Zoom
                                targetRotationX = 0
                                targetRotationY = 0
                            elseif Input.KeyCode == Enum.KeyCode.LeftShift then
                                Cfg.ZoomMultiplier = 2
                            end
                        end)

                        Library:Connect(Services.RunService.RenderStepped, function()
                            local Active = Cfg.IsActive()
                            Items.ViewportFrame.Instance.Visible = Active

                            local Root = ViewportCamera and Model and Cfg.GetModelRoot(Model)
                            if not Active or not Root then
                                return
                            end

                            if not dragging and Cfg.AutoRotate then
                                targetRotationY += Cfg.RotationSpeed
                            end

                            rotationX = Library:Lerp(rotationX, targetRotationX, LerpSpeed)
                            rotationY = Library:Lerp(rotationY, targetRotationY, LerpSpeed)
                            distance = Library:Lerp(distance, targetDistance, LerpSpeed)

                            local center = Root.Position
                            local offset = CFrame.new(0, 0, distance)
                            local rotation = CFrame.Angles(0, rotationY, 0) * CFrame.Angles(rotationX, 0, 0)
                            local camCF = CFrame.new(center) * rotation * offset

                            ViewportCamera.CFrame = CFrame.lookAt(camCF.Position, center + Vector3.new(0, -1, 0))
                        end)
                    end
                end

                if Cfg.Player then
                    Items.Settings = Library:Create("TextButton",{Text = ""; AutoButtonColor = false; Visible = false; Parent = Library.Other.Instance; Size = Pos(0, 200, 0, 0); Position = Pos(0, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y; BackgroundColor3 = Preset.OtherBackgrounds; ZIndex = 2}):Reparent(Library.Elements.Instance)
                    Items.UIStroke = Library:Create("UIStroke",{Color = Preset.Outline; BorderOffset = UDim.new(0, -1); Parent = Items.Settings.Instance})
                    Items.UIStroke = Library:Create("UIStroke",{Color = Preset.Inline; BorderOffset = UDim.new(0, -2); Parent = Items.Settings.Instance})
                    Items.UIPadding = Library:Create("UIPadding",{PaddingTop = UDim.new(0, 2); PaddingBottom = UDim.new(0, 2); Parent = Items.Settings.Instance; PaddingRight = UDim.new(0, 2); PaddingLeft = UDim.new(0, 2)})

                    Items.SettingsElements = Items.Settings:CreateElements({
                        Size = Pos(1, 0, 0, 0),
                        Position = Pos(0, 0, 0, 0),
                        Padding = UDim.new(0, 5),
                        PaddingTop = UDim.new(0, 8),
                        PaddingBottom = UDim.new(0, 8),
                        PaddingRight = UDim.new(0, 8),
                        PaddingLeft = UDim.new(0, 8),
                    })

                    local AnimationId = ""
                    Items.SettingsElements:AddInput({Text = "Animation Id", Placeholder = "rbxassetid://...", FocusLost = true, Callback = function(Text) AnimationId = Text end})
                    Items.SettingsElements:AddButton({Text = "Play", Callback = function() Cfg.PlayAnimation(AnimationId) end})
                    Items.SettingsElements:AddButton({Text = "Stop", Callback = function() Cfg.StopAnimation() end})

                    Items.Settings:OutsideClick(Cfg, Items.SettingsElements.DataElements)

                    Cfg.SetVisible = function(Open)
                        if Cfg.Tweening then
                            return
                        end

                        Cfg.Open = Open

                        local Mouse = Cfg.SettingsPosition or Services.UserInputService:GetMouseLocation()
                        local Width = 200

                        if Cfg.Open then
                            Items.Settings.Instance.Position = UDim2.fromOffset(Mouse.X, Mouse.Y + 8)
                            Items.Settings:ClampToScreen()
                            Items.Settings:AnimateAutoSizePopup(true, Cfg, Width)
                        else
                            Items.Settings:AnimateAutoSizePopup(false, Cfg, Width)
                        end
                    end

                    Items.Object:OnRightClick(function()
                        if Cfg.Tweening then
                            return
                        end

                        Cfg.SettingsPosition = Services.UserInputService:GetMouseLocation()
                        Cfg.SetVisible(not Cfg.Open)
                    end)
                end

                local function WorldToViewport(Position)
                    if not ViewportCamera then
                        return nil
                    end

                    local Relative, OnScreen = Cfg:WorldToScreen(Position)

                    if not OnScreen or not Relative then
                        return nil
                    end

                    local Frame = Items.ViewportFrame.Instance
                    return Frame.AbsolutePosition + Relative + Vector2.new(0, GuiInset)
                end

                Library:Connect(Services.RunService.RenderStepped, function()
                    local Active = Cfg.IsActive()

                    if not Active then
                        if not Cfg.Hidden then
                            Cfg.Hidden = true
                            HideSkeletonDrawings()
                        end

                        Items.TargetHolder.Instance.Visible = false
                        return
                    end

                    Cfg.Hidden = false

                    if not (ViewportCamera and Model) then
                        HideSkeletonDrawings()
                        Items.TargetHolder.Instance.Visible = false
                        return
                    end

                    local Root = Cfg.GetModelRoot(Model)
                    if not Root then
                        HideSkeletonDrawings()
                        Items.TargetHolder.Instance.Visible = false
                        return
                    end

                    local Size, Position, OnScreen = Cfg:BoxSolve(Root)
                    if not Size or not OnScreen then
                        HideSkeletonDrawings()
                        Items.TargetHolder.Instance.Visible = false
                        return
                    end

                    local Holder = Items.TargetHolder.Instance
                    Holder.Visible = Cfg.Settings.Enabled
                    Holder.Position = UDim2.fromOffset(Position.X, Position.Y)
                    Holder.Size = UDim2.fromOffset(Size.X, Size.Y)

                    Items.BoxOutlineHolder.Instance.Size = UDim2.fromOffset(Size.X, Size.Y)
                    Items.BoxInlineHolder.Instance.Size = UDim2.fromOffset(Size.X + 2, Size.Y + 2)
                    Items.BoxFill.Instance.Size = UDim2.fromOffset(Size.X, Size.Y)
                    Items.CornerHolder.Instance.Size = UDim2.fromOffset(Size.X + 2, Size.Y + 2)

                    if Cfg.Player then
                        local Clock = tick()
                        Cfg.RenderBar("HealthBar", math.abs(math.sin(Clock)))
                        Cfg.RenderBar("ArmorBar", math.abs(math.sin(Clock * 0.8 + 0.6)))
                    end

                    do
                        local EspEnabled = Cfg.Settings.Enabled
                        local Skeleton = Cfg.Settings.Skeleton
                        local Enabled = Cfg.Player and Skeleton and Skeleton.Enabled

                        HideSkeletonDrawings()
                        SkeletonClipRect = nil

                        if not (Enabled and EspEnabled) then
                            return
                        end

                        local MinX, MinY, MaxX, MaxY = GetClippedDrawingRect(Items.ViewportFrame.Instance)
                        if not MinX then
                            return
                        end

                        SkeletonClipRect = {MinX, MinY, MaxX, MaxY}

                        local Character = Model
                        local Head = Character:FindFirstChild("Head")
                        local UpperTorso = Character:FindFirstChild("UpperTorso") or Character:FindFirstChild("Torso")
                        local LowerTorso = Character:FindFirstChild("LowerTorso") or Character:FindFirstChild("Torso")

                        local LUA = Character:FindFirstChild("LeftUpperArm") or Character:FindFirstChild("Left Arm")
                        local RUA = Character:FindFirstChild("RightUpperArm") or Character:FindFirstChild("Right Arm")

                        local LLA = Character:FindFirstChild("LeftLowerArm") or LUA
                        local RLA = Character:FindFirstChild("RightLowerArm") or RUA

                        local LH = Character:FindFirstChild("LeftHand") or Character:FindFirstChild("Left Arm")
                        local RH = Character:FindFirstChild("RightHand") or Character:FindFirstChild("Right Arm")

                        local LUL = Character:FindFirstChild("LeftUpperLeg") or Character:FindFirstChild("Left Leg")
                        local RUL = Character:FindFirstChild("RightUpperLeg") or Character:FindFirstChild("Right Leg")

                        local LLL = Character:FindFirstChild("LeftLowerLeg") or LUL
                        local RLL = Character:FindFirstChild("RightLowerLeg") or RUL

                        local LF = Character:FindFirstChild("LeftFoot") or Character:FindFirstChild("Left Leg")
                        local RF = Character:FindFirstChild("RightFoot") or Character:FindFirstChild("Right Leg")

                        if Head and UpperTorso and LowerTorso and LUA and RUA and LLA and RLA and LH and RH and LUL and RUL and LLL and RLL and LF and RF then
                            local SkeletonColor = Skeleton.Color or Color3.fromRGB(255, 255, 255)
                            local SkeletonTransparency = Skeleton.Transparency or 0

                            local SpinePos = WorldToViewport(Head.Position - Vector3.new(0, 1, 0))
                            local HeadPos = WorldToViewport(Head.Position - Vector3.new(0, 0.25, 0))
                            local HipPos = WorldToViewport(LowerTorso.Position)

                            local LUAPos = WorldToViewport(LUA.Position + Vector3.new(0, 0.25, 0))
                            local RUAPos = WorldToViewport(RUA.Position + Vector3.new(0, 0.25, 0))

                            local LLAPos = WorldToViewport(LLA.Position)
                            local RLAPos = WorldToViewport(RLA.Position)

                            local LHPos = WorldToViewport(LH.Position)
                            local RHPos = WorldToViewport(RH.Position)

                            local LULPos = WorldToViewport(LUL.Position)
                            local RULPos = WorldToViewport(RUL.Position)

                            local LLLPos = WorldToViewport(LLL.Position)
                            local RLLPos = WorldToViewport(RLL.Position)

                            local LFPos = WorldToViewport(LF.Position)
                            local RFPos = WorldToViewport(RF.Position)

                            PreviewSetLine(SkeletonDrawings.Spine, SpinePos, HipPos, SkeletonColor, SkeletonTransparency)
                            PreviewSetLine(SkeletonDrawings.Head, SpinePos, HeadPos, SkeletonColor, SkeletonTransparency)
                            PreviewSetLine(SkeletonDrawings.CollarBoneLeft, LUAPos, SpinePos, SkeletonColor, SkeletonTransparency)
                            PreviewSetLine(SkeletonDrawings.CollarBoneRight, RUAPos, SpinePos, SkeletonColor, SkeletonTransparency)
                            PreviewSetLine(SkeletonDrawings.LeftLowerArm, LUAPos, LLAPos, SkeletonColor, SkeletonTransparency)
                            PreviewSetLine(SkeletonDrawings.RightLowerArm, RUAPos, RLAPos, SkeletonColor, SkeletonTransparency)
                            PreviewSetLine(SkeletonDrawings.LeftHand, LLAPos, LHPos, SkeletonColor, SkeletonTransparency)
                            PreviewSetLine(SkeletonDrawings.RightHand, RLAPos, RHPos, SkeletonColor, SkeletonTransparency)
                            PreviewSetLine(SkeletonDrawings.LeftUpperLeg, HipPos, LULPos, SkeletonColor, SkeletonTransparency)
                            PreviewSetLine(SkeletonDrawings.RightUpperLeg, HipPos, RULPos, SkeletonColor, SkeletonTransparency)
                            PreviewSetLine(SkeletonDrawings.LeftLowerLeg, LULPos, LLLPos, SkeletonColor, SkeletonTransparency)
                            PreviewSetLine(SkeletonDrawings.RightLowerLeg, RULPos, RLLPos, SkeletonColor, SkeletonTransparency)
                            PreviewSetLine(SkeletonDrawings.LeftFoot, LLLPos, LFPos, SkeletonColor, SkeletonTransparency)
                            PreviewSetLine(SkeletonDrawings.RightFoot, RLLPos, RFPos, SkeletonColor, SkeletonTransparency)
                        end
                    end
                end)

                Cfg.Init()
                Cfg.Update()

                Library.Previews = Library.Previews or {}
                table.insert(Library.Previews, Cfg)
                Library.Preview = Cfg

                task.spawn(function()
                    Cfg.LoadPreviewModel()
                end)

                return setmetatable(Cfg, Library)
            end

            Library.AddGroupBox = function(self, Data)
                Data = Data or {}

                local Cfg = {
                    Collasped = false;
                    Flag = Data.Flag or Data.Text or Data.Title or Data.Name;
                    Value = Data.Value;
                    Position = Data.Position;
                    Size = Data.Size;
                    Items = {};

                    Names = self.Names;
                    Elements = self.Elements;
                    SearchElements = self.SearchElements;
                    DataElements = self.DataElements;
                    SeperatedElements = self.SeperatedElements;

                    Tab = self.Tab;
                    Window = self.Window;
                    Section = (self.Items and self.Items.Section) and self or self.Section;
                    Group = self.Group or (self.Tab and self.Tab.Group);
                    GearPanel = self.GearPanel;
                }

                local Items = Cfg.Items; do
                    Items.GroupBox = Library:Create("Frame",{Parent = self.Items.Elements.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y; ClipsDescendants = true;})

                    local ElementsHolder = Items.GroupBox:CreateElements({
                        Position = Cfg.Position or Pos(0, 0, 0, 0);
                        Size = Cfg.Size or Pos(1, 0, 0, 0);
                        Padding = UDim.new(0, 4);
                    })

                    Items.Elements = ElementsHolder.Items.Elements
                    Items.UIListLayout = ElementsHolder.Items.UIListLayout
                    Cfg.DataElements = ElementsHolder.DataElements

                    local GroupBox = Items.GroupBox.Instance
                    local Elements = Items.Elements.Instance
                    local Layout = Items.UIListLayout.Instance
                    GroupBox.ClipsDescendants = true

                    local Gen = 0
                    local Instant = true

                    local ApplyInstant = function(Bool)
                        if Bool then
                            GroupBox.Visible = true
                            GroupBox.AutomaticSize = Enum.AutomaticSize.Y
                            GroupBox.Size = UDim2.new(1, 0, 0, 0)
                            GroupBox.ClipsDescendants = false
                        else
                            GroupBox.Visible = false
                            GroupBox.AutomaticSize = Enum.AutomaticSize.None
                            GroupBox.Size = UDim2.new(1, 0, 0, 0)
                            GroupBox.ClipsDescendants = true
                        end
                    end

                    local FitSection = function()
                        local Section = Cfg.Section
                        if Section and Section.FitSectionToContent then
                            Section:FitSectionToContent()
                        end
                    end

                    Cfg.SetVisible = function(Bool)
                        Bool = Bool == true

                        if Instant then
                            Instant = false
                            ApplyInstant(Bool)
                            return
                        end

                        Gen = Gen + 1
                        local This = Gen

                        if Bool then
                            GroupBox.Visible = true
                            GroupBox.AutomaticSize = Enum.AutomaticSize.None
                            GroupBox.ClipsDescendants = true

                            local Height = math.max(Layout.AbsoluteContentSize.Y, Elements.AbsoluteSize.Y)
                            GroupBox.Size = UDim2.new(1, 0, 0, Height)

                            task.defer(function()
                                if This ~= Gen then
                                    return
                                end

                                FitSection()
                                GroupBox.Size = UDim2.new(1, 0, 0, 0)

                                local Tween = Items.GroupBox:Tween({Size = UDim2.new(1, 0, 0, Height)})

                                Library:Connect(Tween.Completed, function(PlaybackState)
                                    if This ~= Gen or PlaybackState ~= Enum.PlaybackState.Completed then
                                        return
                                    end

                                    GroupBox.AutomaticSize = Enum.AutomaticSize.Y
                                    GroupBox.Size = UDim2.new(1, 0, 0, 0)
                                    GroupBox.ClipsDescendants = false
                                    FitSection()
                                end)
                            end)
                        else
                            GroupBox.ClipsDescendants = true
                            local Height = math.max(GroupBox.AbsoluteSize.Y, Layout.AbsoluteContentSize.Y)
                            GroupBox.AutomaticSize = Enum.AutomaticSize.None
                            GroupBox.Size = UDim2.new(1, 0, 0, Height)

                            local Tween = Items.GroupBox:Tween({Size = UDim2.new(1, 0, 0, 0)})

                            Library:Connect(Tween.Completed, function(PlaybackState)
                                if This ~= Gen or PlaybackState ~= Enum.PlaybackState.Completed then
                                    return
                                end

                                GroupBox.Visible = false
                                FitSection()
                            end)
                        end
                    end

                    Flags[Cfg.Flag]:OnChanged(function(NewValue)
                        Cfg.SetVisible(NewValue == Cfg.Value)
                    end)

                    Cfg.SetVisible(Flags[Cfg.Flag]:Get() == Cfg.Value)
                end

                return setmetatable(Cfg, Library)
            end

            Library.AddToggle = function(self, Data)
                Data = Data or {}

                local Cfg = {
                    Text = Data.Text or Data.Name or "Toggle Off",
                    Flag = Data.Flag or Data.Text or Library:NextFlag(),
                    Enabled = Data.Default or false,
                    Callback = Data.Callback or function() end,

                    Items = {},
                    NoSeperator = Data.NoSeperator,
                    Names = self.Names,

                    Elements = self.Elements,
                    SearchElements = self.SearchElements,
                    DataElements = self.DataElements,
                    SeperatedElements = self.SeperatedElements,

                    Tab = self.Tab,
                    Window = self.Window,
                    Section = (self.Items and self.Items.Section) and self or self.Section,
                    Group = self.Group or (self.Tab and self.Tab.Group),
                    GearPanel = (self.Open ~= nil and self.Anchor and self.Items and self.Items.Outline and not (self.Items and self.Items.Section)) and self or self.GearPanel,
                };

                local Items = Cfg.Items; do
                    Items.Object = Library:Create("TextButton",{Parent = self.Items.Elements.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y; Text = ""; AutoButtonColor = false})
                    Items.Left = Library:Create("Frame",{Parent = Items.Object.Instance; BackgroundTransparency = 1; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY})
                    Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.Left.Instance; Padding = UDim.new(0, 10); SortOrder = Enum.SortOrder.LayoutOrder; FillDirection = Enum.FillDirection.Horizontal})
                    Items.Outline = Library:Create("Frame",{Parent = Items.Left.Instance; BackgroundTransparency = 0; Size = Pos(0, 21, 0, 21); BorderSizePixel = 0; BackgroundColor3 = Preset["OtherBackgrounds"]})
                    Items.UICorner = Library:Create("UICorner",{Parent = Items.Outline.Instance; CornerRadius = UDim.new(0, 4)})
                    Items.UIStroke = Library:Create("UIStroke",{Parent = Items.Outline.Instance; BorderOffset = UDim.new(0, -1); Color = Preset["Inline"]})
                    Items.Accent2 = Library:Create("Frame",{Parent = Items.Outline.Instance; BackgroundTransparency = 1; Position = Pos(0, 1, 0, 1); Size = Pos(1, -2, 1, -2); BorderSizePixel = 0; BackgroundColor3 = Preset["Accent"]})
                    Items.UICorner = Library:Create("UICorner",{Parent = Items.Accent2.Instance; CornerRadius = UDim.new(0, 4)})
                    Items.Accent2Stroke = Library:Create("UIStroke",{Parent = Items.Accent2.Instance; Transparency = 1; Color = Preset["Inline"]})
                    Items.UIGradient = Library:Create("UIGradient",{Rotation = -2; Parent = Items.Accent2.Instance; Color = ColorSeq{ColorKey(0, Color3.fromRGB(255, 255, 255)), ColorKey(1, Color3.fromRGB(188, 188, 188))}})
                    Items.Accent1 = Library:Create("Frame",{Parent = Items.Outline.Instance; BackgroundTransparency = 1; Position = Pos(0, 1, 0, 1); Size = Pos(1, -2, 1, -2); BorderSizePixel = 0; BackgroundColor3 = Preset["Accent"]})
                    Items.UICorner = Library:Create("UICorner",{Parent = Items.Accent1.Instance; CornerRadius = UDim.new(0, 4)})
                    Items.Accent1Stroke = Library:Create("UIStroke",{Parent = Items.Accent1.Instance; Transparency = 1; Color = Preset["Inline"]})
                    Items.UIGradient = Library:Create("UIGradient",{Rotation = -80; Parent = Items.Accent1.Instance; Color = ColorSeq{ColorKey(0, Color3.fromRGB(255, 255, 255)), ColorKey(1, Color3.fromRGB(188, 188, 188))}})
                    Items.Tick = Library:Create("ImageLabel",{ImageColor3 = Color3.fromRGB(0, 0, 0); Image = "rbxassetid://117110460937389"; Parent = Items.Accent1.Instance; AnchorPoint = Vec(0.5, 0.5); ImageTransparency = 1; Position = Pos(0.5, 0, 0.5, 0); BackgroundTransparency = 1; Size = Pos(0, 0, 0, 0); BorderSizePixel = 0})
                    Items.UIShadow = Library:Create("UIShadow",{Parent = Items.Outline.Instance; Transparency = 0.8600000143051147; BlurRadius = UDim.new(0, 20)})
                    Items.Title = Library:Create("TextLabel",{FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal); TextColor3 = Preset["Unselected"]; Text = Cfg.Text; Parent = Items.Left.Instance; BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; TextSize = 16})
                    Items.UIPadding = Library:Create("UIPadding",{PaddingTop = UDim.new(0, 2); Parent = Items.Title.Instance})
                    Items.Right = Library:Create("Frame",{Parent = Items.Object.Instance; AnchorPoint = Vec(1, 0); BackgroundTransparency = 1; Position = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY})
                    Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.Right.Instance; Padding = UDim.new(0, 8); SortOrder = Enum.SortOrder.LayoutOrder; FillDirection = Enum.FillDirection.Horizontal})

                    Items.Main = Items.Title
                    Items.Accent = Items.Accent1
                end

                local Initialized = false
                local Hovering = false
                local AccentFull = Pos(1, -2, 1, -2)
                local AccentEmpty = Pos(0, 0, 0, 0)
                local TickFull = Pos(1, -4, 1, -4)
                local TickEmpty = Pos(0, 0, 0, 0)
                local AccentInfo = TweenInfo.new(Library.TweeningSpeed * 0.5, Library.EasingStyle, Enum.EasingDirection.Out)

                local ApplyTextColor = function(Immediate)
                    local Color = (Cfg.Enabled or Hovering) and Preset["TextColor"] or Preset["Unselected"]

                    if Immediate then
                        Items.Title.Instance.TextColor3 = Color
                    else
                        Items.Title:Tween({TextColor3 = Color})
                    end
                end

                Library:RegisterThemeRefresh(function()
                    if Items.Title and Items.Title.Instance and Items.Title.Instance.Parent then
                        ApplyTextColor(true)
                    end
                end)

                local ApplyAccent = function(Bool, Animate)
                    if Bool then
                        if Animate then
                            Items.Outline:Tween({BackgroundTransparency = 1}, AccentInfo)
                            Items.Accent2.Instance.Size = AccentEmpty
                            Items.Accent2.Instance.BackgroundTransparency = 1
                            Items.Accent2Stroke.Instance.Transparency = 1
                            Items.Accent2:Tween({Size = AccentFull, BackgroundTransparency = 0}, AccentInfo)
                            Items.Accent2Stroke:Tween({Transparency = 0}, AccentInfo)
                            Items.Accent1.Instance.Size = AccentEmpty
                            Items.Accent1.Instance.BackgroundTransparency = 1
                            Items.Accent1Stroke.Instance.Transparency = 1
                            Items.Accent1:Tween({Size = AccentFull, BackgroundTransparency = 0.5}, AccentInfo)
                            Items.Accent1Stroke:Tween({Transparency = 0}, AccentInfo)
                            Items.Tick.Instance.Size = TickEmpty
                            Items.Tick.Instance.ImageTransparency = 1
                            Items.Tick:Tween({Size = TickFull, ImageTransparency = 0}, AccentInfo)
                        else
                            Items.Outline.Instance.BackgroundTransparency = 1
                            Items.Accent2.Instance.Size = AccentFull
                            Items.Accent2.Instance.BackgroundTransparency = 0
                            Items.Accent2Stroke.Instance.Transparency = 0
                            Items.Accent1.Instance.Size = AccentFull
                            Items.Accent1.Instance.BackgroundTransparency = 0.5
                            Items.Accent1Stroke.Instance.Transparency = 0
                            Items.Tick.Instance.Size = TickFull
                            Items.Tick.Instance.ImageTransparency = 0
                        end
                    else
                        if Animate then
                            Items.Outline:Tween({BackgroundTransparency = 0}, AccentInfo)
                            Items.Accent2:Tween({Size = AccentEmpty, BackgroundTransparency = 1}, AccentInfo)
                            Items.Accent2Stroke:Tween({Transparency = 1}, AccentInfo)
                            Items.Accent1:Tween({Size = AccentEmpty, BackgroundTransparency = 1}, AccentInfo)
                            Items.Accent1Stroke:Tween({Transparency = 1}, AccentInfo)
                            Items.Tick:Tween({Size = TickEmpty, ImageTransparency = 1}, AccentInfo)
                        else
                            Items.Outline.Instance.BackgroundTransparency = 0
                            Items.Accent2.Instance.Size = AccentEmpty
                            Items.Accent2.Instance.BackgroundTransparency = 1
                            Items.Accent2Stroke.Instance.Transparency = 1
                            Items.Accent1.Instance.Size = AccentEmpty
                            Items.Accent1.Instance.BackgroundTransparency = 1
                            Items.Accent1Stroke.Instance.Transparency = 1
                            Items.Tick.Instance.Size = TickEmpty
                            Items.Tick.Instance.ImageTransparency = 1
                        end
                    end
                end

                Cfg.Set = function(Bool)
                    Cfg.Enabled = Bool

                    ApplyTextColor(not Initialized)
                    ApplyAccent(Bool, Initialized)

                    Initialized = true

                    Flags[Cfg.Flag]:Set(Bool)
                    Cfg.Callback(Bool)
                end

                Items.Object:OnClick(function()
                    Cfg.Enabled = not Cfg.Enabled
                    Cfg.Set(Cfg.Enabled)
                end)

                Items.Object:OnHover(function()
                    Hovering = true
                    ApplyTextColor()
                end, function()
                    Hovering = false
                    ApplyTextColor()
                end)

                local Toggle = setmetatable(Cfg, Library)
                Library:SafeCall(function() Toggle:SetupElement(Cfg.Enabled) end)

                return setmetatable(Cfg, Library)
            end

            Library.AddSlider = function(self, Data)
                Data = Data or {}

                local HasText = Data.Text ~= nil or Data.Title ~= nil

                local Cfg = {
                    Text = HasText and (Data.Text or Data.Title) or nil,
                    Name = Data.Name or Data.Label,
                    ShowMax = Data.ShowMax == true,
                    Suffix = Data.Suffix or "",
                    Flag = Data.Flag or Data.Text or Data.Title or Data.Name or Data.Label or Library:NextFlag(),
                    Callback = Data.Callback or function() end,

                    Strings = Data.Strings or {};
                    Min = Data.Min or 0,
                    Max = Data.Max or 100,
                    Intervals = Data.Decimal or Data.Rounding or 1,
                    Value = Data.Default or 10,
                    NoSeperator = Data.NoSeperator,
                    Items = {},

                    Names = self.Names,
                    Elements = self.Elements,
                    SearchElements = self.SearchElements,
                    DataElements = self.DataElements,

                    SeperatedElements = self.SeperatedElements,
                    Type = Data.Type or "Animation",

                    Tab = self.Tab,
                    Window = self.Window,
                    Section = (self.Items and self.Items.Section) and self or self.Section,
                    Group = self.Group or (self.Tab and self.Tab.Group),
                    GearPanel = (self.Open ~= nil and self.Anchor and self.Items and self.Items.Outline and not (self.Items and self.Items.Section)) and self or self.GearPanel,
                }

                local Slider = setmetatable(Cfg, Library)

                local Items = Cfg.Items; do
                    Items.Object = Library:Create("TextButton",{Parent = self.Items.Elements.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y; Text = ""; AutoButtonColor = false})
                    Items.TopRow = Library:Create("Frame",{Parent = Items.Object.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y})
                    Items.Left = Library:Create("Frame",{Parent = Items.TopRow.Instance; BackgroundTransparency = 1; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY})
                    Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.Left.Instance; Padding = UDim.new(0, 10); SortOrder = Enum.SortOrder.LayoutOrder; FillDirection = Enum.FillDirection.Horizontal})

                    if HasText then
                        Items.Title = Library:Create("TextLabel",{FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal); TextColor3 = Preset["TextColor"]; Text = Cfg.Text; Parent = Items.Left.Instance; BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; TextSize = 16})
                        Items.UIPadding = Library:Create("UIPadding",{Parent = Items.Title.Instance; PaddingTop = UDim.new(0, 2); PaddingLeft = UDim.new(0, -1)})
                        Items.Main = Items.Title
                    end

                    Items.Right = Library:Create("Frame",{Parent = Items.TopRow.Instance; BackgroundTransparency = 1; Position = Pos(0, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY})
                    Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.Right.Instance; Padding = UDim.new(0, 10); SortOrder = Enum.SortOrder.LayoutOrder; FillDirection = Enum.FillDirection.Horizontal})
                    Items.Value = Library:Create("TextBox",{FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal); TextColor3 = Preset["TextColor"]; Text = ""; Parent = Items.Right.Instance; BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Right; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; TextSize = 16; ClearTextOnFocus = false})
                    Items.UIPadding = Library:Create("UIPadding",{Parent = Items.Value.Instance; PaddingTop = UDim.new(0, 2); PaddingLeft = UDim.new(0, -1)})

                    if not Items.Main then
                        Items.Main = Items.Value
                    end

                    Items.BottomRow = Library:Create("Frame",{Parent = Items.Object.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y})
                    Items.Outline = Library:Create("Frame",{Parent = Items.BottomRow.Instance; Size = Pos(1, 0, 0, 10); BorderSizePixel = 0; BackgroundColor3 = Preset["OtherBackgrounds"]})
                    Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(1, 0); TopRightRadius = UDim.new(1, 0); BottomRightRadius = UDim.new(1, 0); Parent = Items.Outline.Instance; BottomLeftRadius = UDim.new(1, 0)})
                    Items.UIStroke = Library:Create("UIStroke",{Color = Preset["Inline"]; BorderOffset = UDim.new(0, -1); Parent = Items.Outline.Instance})
                    Items.Holder = Library:Create("Frame",{Parent = Items.Outline.Instance; BackgroundTransparency = 1; Position = Pos(0, 1, 0, 1); Size = Pos(1, -2, 1, -2); BorderSizePixel = 0})
                    Items.Accent = Library:Create("Frame",{Parent = Items.Holder.Instance; Size = Pos(0.5, 0, 1, 0); BorderSizePixel = 0; BackgroundColor3 = Preset["Accent"]})
                    Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(1, 0); TopRightRadius = UDim.new(1, 0); BottomRightRadius = UDim.new(1, 0); Parent = Items.Accent.Instance; BottomLeftRadius = UDim.new(1, 0)})
                    Items.UIGradient = Library:Create("UIGradient",{Rotation = -2; Parent = Items.Accent.Instance; Color = ColorSeq{ColorKey(0, Color3.fromRGB(255, 255, 255)), ColorKey(1, Color3.fromRGB(188, 188, 188))}})
                    Items.Circle = Library:Create("Frame",{AnchorPoint = Vec(0.5, 0.5); Parent = Items.Holder.Instance; Position = Pos(0.5, 0, 0.5, 0); Size = Pos(0, 14, 0, 14); ZIndex = 2; BorderSizePixel = 0; BackgroundColor3 = Preset["TextColor"]})
                    Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(1, 0); TopRightRadius = UDim.new(1, 0); BottomRightRadius = UDim.new(1, 0); Parent = Items.Circle.Instance; BottomLeftRadius = UDim.new(1, 0)})
                    Items.UIGradient = Library:Create("UIGradient",{Rotation = -2; Parent = Items.Circle.Instance; Color = ColorSeq{ColorKey(0, Color3.fromRGB(255, 255, 255)), ColorKey(1, Color3.fromRGB(188, 188, 188))}})
                    Items.CircleStroke = Library:Create("UIStroke",{Color = Preset["TextColor"]; Parent = Items.Circle.Instance})
                    Items.UIGradient = Library:Create("UIGradient",{Rotation = 2; Parent = Items.CircleStroke.Instance; Color = ColorSeq{ColorKey(0, Color3.fromRGB(255, 255, 255)), ColorKey(1, Color3.fromRGB(188, 188, 188))}})
                    Items.UIShadow = Library:Create("UIShadow",{Color = Color3.fromRGB(255, 255, 255); Transparency = 0.7400000095367432; Parent = Items.Circle.Instance; BlurRadius = UDim.new(0, 3)})
                    Items.UIShadow = Library:Create("UIShadow",{Parent = Items.Outline.Instance; Transparency = 0.8600000143051147; BlurRadius = UDim.new(0, 20)})
                    Items.UIStroke = Library:Create("UIStroke",{Color = Preset["Inline"]; BorderOffset = UDim.new(0, -2); Parent = Items.Outline.Instance; Transparency = 0.7599999904632568})
                    Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.Object.Instance; Padding = UDim.new(0, 9); SortOrder = Enum.SortOrder.LayoutOrder})

                    Items.SliderHolder = Items.Holder
                    Items.AccentHolder = Items.Holder
                end

                local Initialized = false
                local ValueFocused = false
                local CircleInset = 7

                local UpdateCircle = function()
                    local HolderWidth = Items.Holder.Instance.AbsoluteSize.X
                    local FillWidth = Items.Accent.Instance.AbsoluteSize.X
                    local MaxX = math.max(CircleInset, HolderWidth - CircleInset)
                    local X = math.clamp(FillWidth, CircleInset, MaxX)
                    Items.Circle.Instance.Position = UDim2.new(0, X, 0.5, 0)
                end

                Items.Accent:OnPropertyChange("AbsoluteSize", UpdateCircle)
                Items.Holder:OnPropertyChange("AbsoluteSize", UpdateCircle)

                local GetDisplayText = function(Value)
                    local DisplayText = tostring(Value) .. Cfg.Suffix

                    for String, StringValue in Cfg.Strings do
                        if tostring(StringValue) == tostring(Value) then
                            DisplayText = String
                        end
                    end

                    return DisplayText
                end

                local GetCompactText = function(Value)
                    local ValueText = GetDisplayText(Value)
                    local Text = Cfg.Name and (tostring(Cfg.Name) .. ": " .. ValueText) or ValueText

                    if Cfg.ShowMax then
                        Text = Text .. " / " .. GetDisplayText(Cfg.Max)
                    end

                    return Text
                end

                local ApplyValueText = function(DisplayText)
                    if not Items.Value or ValueFocused then
                        return
                    end

                    if not HasText then
                        Items.Value.Instance.Text = GetCompactText(Cfg.Value)
                        return
                    end

                    Items.Value.Instance.Text = DisplayText
                end

                local ApplyValueColor = function()
                    if not Items.Value then
                        return
                    end

                    Items.Value:Tween({
                        TextColor3 = ValueFocused and Preset["Accent"] or Preset["TextColor"],
                    })
                end

                Library:RegisterThemeRefresh(function()
                    if not (Items.Value and Items.Value.Instance and Items.Value.Instance.Parent) then
                        return
                    end

                    Items.Value.Instance.TextColor3 = ValueFocused and Preset["Accent"] or Preset["TextColor"]
                end)

                Cfg.Set = function(Value)
                    Cfg.Value = math.clamp(Library:Round(Value, Cfg.Intervals), Cfg.Min, Cfg.Max)

                    ApplyValueText(GetDisplayText(Cfg.Value))

                    local Scale = (Cfg.Value - Cfg.Min) / (Cfg.Max - Cfg.Min)
                    if Cfg.Max == Cfg.Min then
                        Scale = 1
                    end

                    local TweenOrNah = Cfg.Type ~= "Normal" and Initialized

                    if TweenOrNah then
                        Items.Accent:Tween({
                            Size = UDim2.new(Scale, 0, 1, 0),
                        })
                    else
                        Items.Accent.Instance.Size = UDim2.new(Scale, 0, 1, 0)
                    end

                    UpdateCircle()
                    Initialized = true

                    Flags[Cfg.Flag]:Set(Cfg.Value)
                    Cfg.Callback(Flags[Cfg.Flag]:Get())
                end

                Cfg.AnimateAccent = function()
                    if Cfg.Type == "Normal" then
                        return
                    end

                    local Scale = (Cfg.Value - Cfg.Min) / (Cfg.Max - Cfg.Min)
                    if Cfg.Max == Cfg.Min then
                        Scale = 1
                    end

                    Items.Accent.Instance.Size = UDim2.new(0, 0, 1, 0)
                    UpdateCircle()
                    Items.Accent:Tween({
                        Size = UDim2.new(Scale, 0, 1, 0),
                    })
                end

                if Cfg.Tab then
                    Cfg.Tab.Sliders = Cfg.Tab.Sliders or {}
                    table.insert(Cfg.Tab.Sliders, Cfg)
                end

                Items.Value.Instance.Focused:Connect(function()
                    ValueFocused = true
                    ApplyValueColor()
                end)

                Items.Value.Instance.FocusLost:Connect(function()
                    ValueFocused = false
                    ApplyValueColor()

                    local OldValue = Cfg.Value
                    local Successful = pcall(function()
                        local Input = Items.Value.Instance.Text

                        for String, StringValue in Cfg.Strings do
                            if tostring(String) == tostring(Input) then
                                Input = StringValue
                            end
                        end

                        if type(Input) == "string" and Cfg.Suffix ~= "" and Input:sub(-#Cfg.Suffix) == Cfg.Suffix then
                            Input = Input:sub(1, -#Cfg.Suffix - 1)
                        end

                        if type(Input) == "string" and Cfg.Name and Input:find(":") then
                            local After = Input:match(":%s*(.+)$")
                            if After then
                                Input = After
                            end
                        end

                        if type(Input) == "string" and Cfg.ShowMax and Input:find("/") then
                            Input = (Input:match("^(.-)%s*/") or Input):gsub("%s+$", "")
                        end

                        Cfg.Set(tonumber(Input) or Input)
                    end)

                    if not Successful then
                        Cfg.Set(OldValue)
                    end
                end)

                Slider:SetupElement(Cfg.Value)
                UpdateCircle()

                local OnSliderDrag = function(Input)
                    if ValueFocused then
                        return
                    end

                    Slider:UpdateSlider(Input)
                end

                Items.Outline:OnDrag(OnSliderDrag, function(Dragging, Input)
                    if Dragging and Input then
                        OnSliderDrag(Input)
                    end
                end)

                if (Cfg.Window and Cfg.Window.Mobile) or Library.Mobile then
                    Items.Object:OnDrag(OnSliderDrag, function(Dragging, Input)
                        if Dragging and Input then
                            OnSliderDrag(Input)
                        end
                    end)
                end

                Slider.AddKeyPicker = function()
                    return Slider
                end

                return Slider
            end

            Library.BuildDropdownHolder = function(self, Items, Opts)
                Opts = Opts or {}
                local Parent = Opts.Parent
                local Popup = Opts.Popup
                local Cfg = Opts.Cfg

                if Popup then
                    Items.DropdownHolder = Library:Create("TextButton",{Visible = false; Parent = Library.Other.Instance; BackgroundTransparency = 1; Size = Pos(0, 300, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y; ZIndex = 1000; ClipsDescendants = true; Text = ""; AutoButtonColor = false}):Reparent(Library.Elements.Instance):OutsideClick(Cfg)
                else
                    Items.DropdownHolder = Library:Create("Frame",{Parent = Parent; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y})
                end

                Items.DropdownContents = Library:Create("Frame",{Parent = Items.DropdownHolder.Instance; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y; BackgroundColor3 = Preset["OtherBackgrounds"]})
                Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 4); TopRightRadius = UDim.new(0, 4); BottomRightRadius = UDim.new(0, 4); Parent = Items.DropdownContents.Instance; BottomLeftRadius = UDim.new(0, 4)})
                Items.UIStroke = Library:Create("UIStroke",{Color = Preset["Inline"]; BorderOffset = UDim.new(0, -1); Parent = Items.DropdownContents.Instance})
                Items.UIGradient = Library:Create("UIGradient",{Rotation = -87; Parent = Items.DropdownContents.Instance; Color = ColorSeq{ColorKey(0, Color3.fromRGB(255, 255, 255)), ColorKey(1, Color3.fromRGB(252, 252, 252))}})
                Items.UIShadow = Library:Create("UIShadow",{Parent = Items.DropdownContents.Instance; Transparency = 0.8600000143051147; BlurRadius = UDim.new(0, 20)})
                Items.UIStroke = Library:Create("UIStroke",{Color = Preset["Inline"]; BorderOffset = UDim.new(0, -2); Parent = Items.DropdownContents.Instance; Transparency = 0.7599999904632568})
                Items.UIPadding = Library:Create("UIPadding",{PaddingTop = UDim.new(0, 10); PaddingBottom = UDim.new(0, 13); PaddingLeft = UDim.new(0, 13); Parent = Items.DropdownContents.Instance})
                Items.OptionsHolder = Library:Create("ScrollingFrame",{Active = true; AutomaticCanvasSize = Enum.AutomaticSize.Y; AutomaticSize = Enum.AutomaticSize.Y; CanvasSize = Pos(0, 0, 0, 0); ScrollBarImageColor3 = Preset["Accent"]; MidImage = "rbxassetid://90360016957775"; Parent = Items.DropdownContents.Instance; ScrollBarThickness = 2; Size = Pos(1, -10, 0, 0); TopImage = "rbxassetid://90360016957775"; BorderSizePixel = 0; BottomImage = "rbxassetid://90360016957775"; BackgroundTransparency = 1})
                Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.OptionsHolder.Instance; Padding = UDim.new(0, 10); SortOrder = Enum.SortOrder.LayoutOrder})
                Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.DropdownHolder.Instance; Padding = UDim.new(0, 8); SortOrder = Enum.SortOrder.LayoutOrder})
                Items.DropdownContent = Items.DropdownContents
                Items.ListContent = Items.DropdownHolder
                Items.ListOutline = Items.DropdownContents
            end

            Library.AttachDropdownSearch = function(self, Cfg, Data)
                local Items = Cfg.Items
                Data = Data or {}

                Cfg.SearchHovering = false
                Cfg.SearchFocused = false
                Cfg.Placeholder = Data.Placeholder or Data.PlaceHolder or Cfg.Placeholder or "Type here..."

                Items.TextboxOutline = Library:Create("Frame",{LayoutOrder = -1; Parent = Items.DropdownHolder.Instance; Size = Pos(1, 0, 0, 37); BorderSizePixel = 0; BackgroundColor3 = Preset["OtherBackgrounds"]; Active = true})
                Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 4); TopRightRadius = UDim.new(0, 4); BottomRightRadius = UDim.new(0, 4); Parent = Items.TextboxOutline.Instance; BottomLeftRadius = UDim.new(0, 4)})
                Items.UIStroke = Library:Create("UIStroke",{Color = Preset["Inline"]; BorderOffset = UDim.new(0, -1); Parent = Items.TextboxOutline.Instance})
                Items.UIGradient = Library:Create("UIGradient",{Rotation = -87; Parent = Items.TextboxOutline.Instance; Color = ColorSeq{ColorKey(0, Color3.fromRGB(255, 255, 255)), ColorKey(1, Color3.fromRGB(252, 252, 252))}})
                Items.UIShadow = Library:Create("UIShadow",{Parent = Items.TextboxOutline.Instance; Transparency = 0.8600000143051147; BlurRadius = UDim.new(0, 20)})
                Items.UIStroke = Library:Create("UIStroke",{Color = Preset["Inline"]; BorderOffset = UDim.new(0, -2); Parent = Items.TextboxOutline.Instance; Transparency = 0.7599999904632568})
                Items.Search = Library:Create("TextBox",{FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal); AnchorPoint = Vec(0, 0.5); PlaceholderColor3 = Preset["Unselected"]; PlaceholderText = Cfg.Placeholder; Size = Pos(1, -26, 1, 0); TextColor3 = Preset["Unselected"]; Text = ""; Parent = Items.TextboxOutline.Instance; Position = Pos(0, 13, 0.5, -2); ClipsDescendants = true; BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y; TextSize = 16; ClearTextOnFocus = false})
                Items.UIPadding = Library:Create("UIPadding",{Parent = Items.Search.Instance; PaddingTop = UDim.new(0, 2); PaddingLeft = UDim.new(0, -1)})
                Items.SearchOutline = Items.TextboxOutline
                Items.Textbox = Items.Search
                Items.InputOutline = Items.TextboxOutline
                Items.Input = Items.Search

                Cfg.FilterHideInfo = TweenInfo.new(0.1, Library.EasingStyle, Enum.EasingDirection.Out, 0, false, 0)
                Cfg.OptionHeight = 18

                local function CancelFilterTween(Option)
                    if Option.FilterTween then
                        Option.FilterTween:Cancel()
                        Option.FilterTween = nil
                    end
                end

                Cfg.ResetFilter = function()
                    for _, Option in Cfg.OptionInstances do
                        CancelFilterTween(Option)
                        Option.Hidden = false
                        Option.Value.Instance.Visible = true
                        Option.Value.Instance.AutomaticSize = Enum.AutomaticSize.XY
                        Option.Value.Instance.Size = UDim2.new(0, 0, 0, 0)
                        Option.Value.Instance.TextTransparency = 0
                    end

                    Cfg.Set(Flags[Cfg.Flag]:Get())
                    Cfg:UpdateOptionsHolderSize()
                end

                function Cfg:Filter(Text)
                    if Cfg.RequireOpenForFilter and not Cfg.Open then
                        return
                    end

                    for _, Option in Cfg.OptionInstances do
                        local OptionText = Option.Value.Instance.Text
                        local Match = Text == "" or string.find(string.lower(OptionText), string.lower(Text))

                        CancelFilterTween(Option)

                        if Match then
                            local WasHidden = Option.Hidden

                            Option.Hidden = false
                            Option.Value.Instance.Visible = true
                            Option.Value.Instance.AutomaticSize = Enum.AutomaticSize.None

                            if WasHidden then
                                Option.Value.Instance.Size = UDim2.new(1, 0, 0, 0)
                                Option.Value.Instance.TextTransparency = 1
                            end

                            Option.FilterTween = Option.Value:Tween({Size = UDim2.new(1, 0, 0, Cfg.OptionHeight), TextTransparency = 0})
                        else
                            Option.Hidden = true
                            Option.Value.Instance.AutomaticSize = Enum.AutomaticSize.None
                            Option.FilterTween = Option.Value:Tween({Size = UDim2.new(1, 0, 0, 0), TextTransparency = 1}, Cfg.FilterHideInfo)
                        end
                    end

                    Cfg:UpdateOptionsHolderSize()
                end

                Items.SearchOutline:OnClick(function()
                    Items.Search.Instance:CaptureFocus()
                end)

                Items.SearchOutline:OnHover(function()
                    Cfg.SearchHovering = true
                end, function()
                    Cfg.SearchHovering = false
                end)

                Items.Search.Instance.Focused:Connect(function()
                    Cfg.SearchFocused = true
                end)

                Items.Search.Instance.FocusLost:Connect(function()
                    Cfg.SearchFocused = false
                end)

                Items.Search:OnPropertyChange("Text", function()
                    if Cfg.IgnoreSearch then
                        return
                    end

                    Cfg:Filter(Items.Search.Instance.Text)
                end)
            end

            Library.AddDropdown = function(self, Data)
                Data = Data or {}

                local Cfg = {
                    Text = Data.Text or Data.Title or Data.Name or "Dropdown",
                    Flag = Data.Flag or Library:NextFlag(),
                    Options = Data.Options or Data.Values or { "" },
                    Callback = Data.Callback or function() end,
                    Multi = Data.Multi or false,
                    Search = Data.Search or Data.Searchable or false,
                    NoSeperator = Data.NoSeperator,
                    Scrolling = Data.Scrolling or false,
                    Size = Data.Size or Data.MaxSize,
                    MaxOptions = Data.MaxOptions or Data.MaxVisibleDropdownOptions or 7,
                    RequireOpenForFilter = true,

                    Open = false,
                    TitleHovering = false,
                    Hovering = true,
                    OptionInstances = {},
                    MultiItems = {},
                    Items = {},
                    Tweening = false,

                    Names = self.Names,
                    Elements = self.Elements,
                    SearchElements = self.SearchElements,
                    DataElements = self.DataElements,

                    SeperatedElements = self.SeperatedElements,

                    Tab = self.Tab,
                    Window = self.Window,
                    Section = (self.Items and self.Items.Section) and self or self.Section,
                    Group = self.Group or (self.Tab and self.Tab.Group),
                    GearPanel = (self.Open ~= nil and self.Anchor and self.Items and self.Items.Outline and not (self.Items and self.Items.Section)) and self or self.GearPanel,
                }
                Cfg.Default = Data.Default or (Cfg.Multi and {} or Cfg.Options[1]);

                local IndicatorText = Cfg.Multi and "..." or "-"
                local IndicatorPos = Cfg.Multi and Pos(1, -14, 0.5, -7) or Pos(1, -14, 0.5, -3)
                local IndicatorShadowPos = Cfg.Multi and Pos(1, -13, 0.5, -6) or Pos(1, -13, 0.5, -2)
                local ValueInset = Cfg.Multi and 52 or 44

                local Items = Cfg.Items; do
                    Items.Object = Library:Create("TextButton",{Parent = self.Items.Elements.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y; Text = ""; AutoButtonColor = false})
                    Items.TopRow = Library:Create("Frame",{Parent = Items.Object.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y})
                    Items.Left = Library:Create("Frame",{Parent = Items.TopRow.Instance; BackgroundTransparency = 1; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY})
                    Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.Left.Instance; Padding = UDim.new(0, 10); SortOrder = Enum.SortOrder.LayoutOrder; FillDirection = Enum.FillDirection.Horizontal})
                    Items.Title = Library:Create("TextLabel",{FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal); TextColor3 = Preset["TextColor"]; Text = Cfg.Text; Parent = Items.Left.Instance; BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; TextSize = 16})
                    Items.UIPadding = Library:Create("UIPadding",{Parent = Items.Title.Instance; PaddingTop = UDim.new(0, 2); PaddingLeft = UDim.new(0, -1)})
                    Items.Right = Library:Create("Frame",{AnchorPoint = Vec(1, 0); Parent = Items.TopRow.Instance; BackgroundTransparency = 1; Position = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY})
                    Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.Right.Instance; Padding = UDim.new(0, 10); SortOrder = Enum.SortOrder.LayoutOrder; FillDirection = Enum.FillDirection.Horizontal})
                    Items.BottomRow = Library:Create("Frame",{Parent = Items.Object.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y})
                    Items.Outline = Library:Create("Frame",{Parent = Items.BottomRow.Instance; Size = Pos(1, 0, 0, 37); BorderSizePixel = 0; BackgroundColor3 = Preset["OtherBackgrounds"]; Active = true})
                    Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 4); TopRightRadius = UDim.new(0, 4); BottomRightRadius = UDim.new(0, 4); Parent = Items.Outline.Instance; BottomLeftRadius = UDim.new(0, 4)})
                    Items.UIStroke = Library:Create("UIStroke",{Color = Preset["Inline"]; BorderOffset = UDim.new(0, -1); Parent = Items.Outline.Instance})
                    Items.UIGradient = Library:Create("UIGradient",{Rotation = -87; Parent = Items.Outline.Instance; Color = ColorSeq{ColorKey(0, Color3.fromRGB(255, 255, 255)), ColorKey(1, Color3.fromRGB(252, 252, 252))}})
                    Items.UIShadow = Library:Create("UIShadow",{Parent = Items.Outline.Instance; Transparency = 0.8600000143051147; BlurRadius = UDim.new(0, 20)})
                    Items.UIStroke = Library:Create("UIStroke",{Color = Preset["Inline"]; BorderOffset = UDim.new(0, -2); Parent = Items.Outline.Instance; Transparency = 0.7599999904632568})
                    Items.Value = Library:Create("TextLabel",{FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal); TextColor3 = Preset["Unselected"]; Text = ""; Parent = Items.Outline.Instance; AnchorPoint = Vec(0, 0.5); Position = Pos(0, 13, 0.5, -2); Size = Pos(1, -ValueInset, 0, 0); BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y; TextSize = 16; TextTruncate = Enum.TextTruncate.AtEnd; ClipsDescendants = true})
                    Items.UIPadding = Library:Create("UIPadding",{Parent = Items.Value.Instance; PaddingTop = UDim.new(0, 2); PaddingLeft = UDim.new(0, -1)})
                    Items.Indicator = Library:Create("TextLabel",{TextWrapped = true; Parent = Items.Outline.Instance; AnchorPoint = Vec(1, 0.5); ZIndex = 2; TextSize = 16; Size = Pos(0, 0, 0, 24); TextColor3 = Preset["Unselected"]; Text = IndicatorText; FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal); Position = IndicatorPos; BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.X; TextScaled = true})
                    Items.UIPadding = Library:Create("UIPadding",{Parent = Items.Indicator.Instance; PaddingTop = UDim.new(0, 2); PaddingLeft = UDim.new(0, -1)})
                    Items.IndicatorShadow = Library:Create("TextLabel",{FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal); Parent = Items.Outline.Instance; AnchorPoint = Vec(1, 0.5); TextSize = 16; Size = Pos(0, 0, 0, 24); TextColor3 = Color3.fromRGB(0, 0, 0); Text = IndicatorText; TextWrapped = true; Position = IndicatorShadowPos; BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.X; TextScaled = true})
                    Items.UIPadding = Library:Create("UIPadding",{Parent = Items.IndicatorShadow.Instance; PaddingTop = UDim.new(0, 2); PaddingLeft = UDim.new(0, -1)})
                    Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.Object.Instance; Padding = UDim.new(0, 8); SortOrder = Enum.SortOrder.LayoutOrder})
                    Items.TextLabel = Items.Title
                    Items.Main = Items.Title

                    Library:BuildDropdownHolder(Items, {Popup = true, Cfg = Cfg})
                end

                if Cfg.Search then
                    Library:AttachDropdownSearch(Cfg, Data)
                end

                local Dropdown = setmetatable(Cfg, Library)

                Cfg.SetValues = function(Values)
                    Dropdown:RefreshList(Values or {})
                end
                Cfg.SetOptions = Cfg.SetValues

                Cfg.HolderSize = function(Height)
                    local Width = Library:Round(Items.Outline.Instance.AbsoluteSize.X, 0.5)

                    if Height then
                        return UDim2.fromOffset(Width, Height)
                    end

                    local ContentHeight = Items.DropdownContents.Instance.AbsoluteSize.Y

                    if Cfg.Search and Items.SearchOutline then
                        ContentHeight = ContentHeight + Items.SearchOutline.Instance.AbsoluteSize.Y + 8
                    end

                    return UDim2.fromOffset(Width, ContentHeight)
                end

                Cfg.MatchHolderSize = function()
                    Items.DropdownHolder.Instance.Size = Cfg.HolderSize()
                    Items.DropdownHolder:ClampToScreen()
                end

                Cfg.AnimateCollapse = function(Open)
                    local Holder = Items.DropdownHolder.Instance

                    Cfg.CollapseIdx = (Cfg.CollapseIdx or 0) + 1
                    local Idx = Cfg.CollapseIdx

                    Cfg.Tweening = true

                    local function Play()
                        if Cfg.CollapseIdx ~= Idx then
                            return
                        end

                        local Target = Open and Cfg.HolderSize() or UDim2.fromOffset(Holder.Size.X.Offset, 0)

                        if Open then
                            Holder.AutomaticSize = Enum.AutomaticSize.None
                            Holder.Size = Target
                            Items.DropdownHolder:ClampToScreen()
                            Holder.Size = Cfg.HolderSize(0)
                        end

                        Items.DropdownHolder:Tween({ Size = Target }).Completed:Connect(function()
                            if Cfg.CollapseIdx ~= Idx then
                                return
                            end

                            Cfg.Tweening = false
                            Holder.Visible = Open

                            if Open then
                                Cfg.MatchHolderSize()
                            end
                        end)
                    end

                    if Open then
                        Holder.AutomaticSize = Enum.AutomaticSize.None
                        Holder.Size = Cfg.HolderSize(0)
                        Holder.Visible = true

                        task.defer(Play)
                    else
                        Play()
                    end
                end

                Items.DropdownContent:OnPropertyChange("AbsoluteSize", function()
                    if not Cfg.Open or Cfg.Tweening then
                        return
                    end

                    Cfg.MatchHolderSize()
                end)

                if Cfg.Search and Items.SearchOutline then
                    Items.SearchOutline:OnPropertyChange("AbsoluteSize", function()
                        if not Cfg.Open or Cfg.Tweening then
                            return
                        end

                        Cfg.MatchHolderSize()
                    end)
                end

                Cfg.SetVisible = function(First, Second)
                    local Open = type(First) == "boolean" and First or Second

                    if Cfg.Tweening then
                        return
                    end

                    local NextOpen = Open
                    if NextOpen == nil then
                        NextOpen = not Cfg.Open
                    end

                    if NextOpen then
                        local Tab = Cfg.Tab
                        if Tab and Tab.Tweening then
                            return
                        end

                        local Owner = Tab and rawget(Tab, "Colorpicker")
                        if type(Owner) == "table" and Owner.Tweening then
                            return
                        end
                    end

                    if Open ~= nil then
                        Cfg.Open = Open
                    else
                        Cfg.Open = not Cfg.Open
                    end

                    if Cfg.Open then
                        local Outline = Items.Outline.Instance

                        Items.DropdownHolder.Instance.Position = UDim2.new(0, Outline.AbsolutePosition.X, 0, Outline.AbsolutePosition.Y + Outline.AbsoluteSize.Y + 62)
                        Items.DropdownHolder.Instance.ZIndex = 1000
                    end

                    if Cfg.Search then
                        if Cfg.Open then
                            Cfg.ResetFilter()
                        else
                            Cfg.SearchFocused = false
                            Cfg.SearchHovering = false
                        end

                        Cfg.IgnoreSearch = true
                        Items.Search.Instance.Text = ""
                        Cfg.IgnoreSearch = false
                    end

                    Cfg.AnimateCollapse(Cfg.Open)

                    if not Cfg.Open then
                        for _, Option in Cfg.OptionInstances do
                            Option.SetHovered(false)
                        end
                    end
                end

                Cfg.Set = function(Value)
                    if Cfg.Tweening then
                        return
                    end

                    local Selected = {}
                    local IsTable = type(Value) == "table"

                    for _, Option in Cfg.OptionInstances do
                        local Text = Option.Value.Instance.Text
                        local IsSelected = Text == Value or (IsTable and table.find(Value, Text))
                        local Immediate = Library.LoadingConfig

                        if IsSelected then
                            table.insert(Selected, Text)
                            Cfg.MultiItems = Selected
                        end

                        Option.UpdateVisual(IsSelected, Immediate)
                    end

                    Items.Value.Instance.Text = IsTable and table.concat(Selected, ", ") or Selected[1] or "Select"

                    Flags[Cfg.Flag]:Set(IsTable and Selected or Selected[1])
                    Cfg.Callback(Flags[Cfg.Flag]:Get())
                end

                Cfg.IsHovering = function(ClickPosition)
                    if not Cfg.Open or not Items.DropdownHolder.Instance.Visible then
                        return false
                    end

                    if ClickPosition then
                        return Items.DropdownHolder:IsPointInside(ClickPosition)
                    end

                    return Items.DropdownHolder:Hovering()
                end

                Items.Outline:OnClick(function()
                    Cfg.SetVisible()
                end)

                if (Cfg.Window and Cfg.Window.Mobile) or Library.Mobile then
                    Items.Object:OnClick(function()
                        Cfg.SetVisible()
                    end)
                end

                Dropdown:RefreshDropdown(Cfg.Options)
                Dropdown:SetupElement(Cfg.Default)

                Library:RegisterThemeRefresh(function()
                    for _, Option in Cfg.OptionInstances do
                        if Option.UpdateVisual then
                            Option.UpdateVisual(nil, true)
                        end
                    end
                end)

                Cfg.UpdateHoveredOption = function()
                    local Position = Vector2.new(Mouse.X, Mouse.Y)
                    local Inside = Cfg.Open and Items.DropdownHolder.Instance.Visible

                    for _, Option in Cfg.OptionInstances do
                        Option.SetHovered(Inside and Option.HasPoint(Position) or false)
                    end
                end

                Library:Connect(Services.UserInputService.InputChanged, function(Input, GameProcessedEvent)
                    if not Cfg.Open then return end

                    if Input.UserInputType == Enum.UserInputType.MouseMovement then
                        Cfg.UpdateHoveredOption()
                        return
                    end

                    if Input.UserInputType == Enum.UserInputType.MouseWheel then
                        if Items.DropdownHolder:Hovering() then
                            Cfg.UpdateHoveredOption()
                        else
                            Cfg.SetVisible(false)
                        end
                    end
                end)

                return setmetatable(Cfg, Library)
            end

            Library.AddLabel = function(self, Data)
                Data = Data or {}

                local Cfg = {
                    Text = Data.Text or Data.Title or Data.Name or "",
                    Name = Data.Name or Data.Text or Data.Title,
                    Items = {},
                    NoSeperator = Data.NoSeperator,
                    Names = self.Names,
                    Elements = self.Elements,
                    SearchElements = self.SearchElements,
                    DataElements = self.DataElements,
                    SeperatedElements = self.SeperatedElements,

                    Tab = self.Tab,
                    Window = self.Window,
                    Section = (self.Items and self.Items.Section) and self or self.Section,
                    Group = self.Group or (self.Tab and self.Tab.Group),
                    GearPanel = (self.Open ~= nil and self.Anchor and self.Items and self.Items.Outline and not (self.Items and self.Items.Section)) and self or self.GearPanel,

                    Type = "Label",
                }

                local Items = Cfg.Items; do
                    Items.Object = Library:Create("TextButton",{Parent = self.Items.Elements.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y; Text = ""; AutoButtonColor = false})
                    Items.Left = Library:Create("Frame",{Parent = Items.Object.Instance; BackgroundTransparency = 1; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY})
                    Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.Left.Instance; Padding = UDim.new(0, 10); SortOrder = Enum.SortOrder.LayoutOrder; FillDirection = Enum.FillDirection.Horizontal})
                    Items.Label = Library:Create("TextLabel",{FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal); TextColor3 = Preset["TextColor"]; Text = Cfg.Text; Parent = Items.Left.Instance; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; TextWrapped = true; AutomaticSize = Enum.AutomaticSize.Y; TextSize = 16})
                    Items.UIPadding = Library:Create("UIPadding",{Parent = Items.Label.Instance; PaddingTop = UDim.new(0, 2); PaddingLeft = UDim.new(0, -1)})
                    Items.Right = Library:Create("Frame",{AnchorPoint = Vec(1, 0); Parent = Items.Object.Instance; BackgroundTransparency = 1; Position = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY})
                    Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.Right.Instance; Padding = UDim.new(0, 10); SortOrder = Enum.SortOrder.LayoutOrder; FillDirection = Enum.FillDirection.Horizontal})

                    Items.TextLabel = Items.Label
                    Items.Main = Items.Label
                    Items.Text = Items.Label

                    Cfg.Set = function(Text)
                        if type(Text) == "table" then
                            Text = Text[1] or Text.Text or Text.Name or ""
                        end

                        Text = tostring(Text or "")
                        Cfg.Text = Text
                        Items.Label.Instance.Text = Text
                    end

                    Cfg.SetText = Cfg.Set

                    Cfg.ChangeText = function(self, Text)
                        if type(self) == "string" or type(self) == "number" then
                            Text = self
                        end

                        Cfg.Set(Text)
                    end
                end

                local Label = setmetatable(Cfg, Library)
                Label:SetupElement()

                return Label
            end

            Library.CopySharedKeypickerItems = function(self, Cfg)
                local Shared = self.KeypickerPopup
                if not Shared then
                    return
                end

                local SharedItems = Shared.Items
                local Items = Cfg.Items

                for _, Key in {"SettingsHolder", "Settings", "SettingsTitle", "SettingsElements", "Topbar", "Accent", "Seperator", "Gradient"} do
                    if SharedItems[Key] then
                        Items[Key] = SharedItems[Key]
                    end
                end
            end

            Library.SyncKeypickerPopupControls = function(self, Owner)
                local Shared = self.KeypickerPopup
                if not Shared or not Owner then
                    return
                end

                Shared.Syncing = true

                local Mode = Flags[Owner.Flag .. "_MODE"] and Flags[Owner.Flag .. "_MODE"]:Get()
                if Mode == nil then
                    Mode = Owner.Mode
                end

                if Shared.ModeDropdown and Shared.ModeDropdown.Set then
                    Shared.ModeDropdown.Set(Mode or "Toggle")
                end

                local ElementType = Owner.ElementType
                local Parent = Owner.Parent
                local ValueDropdown = Shared.ValueDropdown

                if ValueDropdown and ValueDropdown.Items and ValueDropdown.Items.Object then
                    ValueDropdown.Items.Object.Instance.Visible = ElementType == "Dropdown"
                end

                if ElementType == "Dropdown" and ValueDropdown and Parent then
                    ValueDropdown.Multi = Parent.Multi == true
                    ValueDropdown.Options = Parent.Options or ValueDropdown.Options

                    if ValueDropdown.RefreshDropdown then
                        ValueDropdown:RefreshDropdown(Parent.Options or {})
                    end

                    local Stored = Flags[Owner.Flag .. "_NEW_VALUE"] and Flags[Owner.Flag .. "_NEW_VALUE"]:Get()
                    if Stored == nil then
                        Stored = Parent.Default or (Parent.Options and Parent.Options[1])
                    end

                    if Stored ~= nil and ValueDropdown.Set then
                        ValueDropdown.Set(Stored)
                    end
                end

                Shared.Syncing = false
            end

            Library.AttachKeypickerPopup = function(self, Cfg)
                local Shared = self:IsSharedKeyPopup()
                Shared.Owner = Cfg
                Cfg.SettingsWorking = true

                self:CopySharedKeypickerItems(Cfg)
                self:SyncKeypickerPopupControls(Cfg)

                return Shared
            end

            Library.IsSharedKeyPopup = function(self)
                if self.KeypickerPopup and self.KeypickerPopup.Built then
                    return self.KeypickerPopup
                end

                local PANEL_WIDTH = 150

                local Shared = {
                    Built = true,
                    Items = {},
                    Owner = nil,
                    Syncing = false,
                    ModeDropdown = nil,
                    ValueDropdown = nil,
                }

                local Items = Shared.Items

                Items.SettingsHolder = Library:Create("TextButton",{Visible = false; ClipsDescendants = true; Parent = Library.Other.Instance; Size = Pos(0, PANEL_WIDTH, 0, 0); Position = Pos(0.34170469641685486, 0, 0.44869565963745117, 0); BorderSizePixel = 0; BackgroundTransparency = 1; ZIndex = 300; Text = ""; AutoButtonColor = false}):Reparent(Library.Elements.Instance)
                Items.Settings = Library:Create("TextButton",{Parent = Items.SettingsHolder.Instance; Size = Pos(0, PANEL_WIDTH, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y; BackgroundColor3 = Preset.OtherBackgrounds; ZIndex = 300; Text = ""; AutoButtonColor = false})
                Items.Gradient = Library:Create("Frame",{Parent = Items.Settings.Instance; Size = Pos(1, 0, 0, 30); BorderSizePixel = 0})
                Items.UIGradient = Library:Create("UIGradient",{Rotation = 90; Parent = Items.Gradient.Instance; Color = ColorSeq{ColorKey(0, Preset.HighContrast), ColorKey(1, Preset.OtherBackgrounds)}})
                Items.UIPadding = Library:Create("UIPadding",{PaddingTop = UDim.new(0, 2); PaddingBottom = UDim.new(0, 8); Parent = Items.Settings.Instance; PaddingRight = UDim.new(0, 2); PaddingLeft = UDim.new(0, 2)})
                Items.UIStroke = Library:Create("UIStroke",{Color = Preset.Inline; BorderOffset = UDim.new(0, -2); Parent = Items.Settings.Instance})
                Items.Topbar = Library:Create("Frame",{Parent = Items.Settings.Instance; Size = Pos(1, 0, 0, 24); BorderSizePixel = 0; BackgroundColor3 = Preset.SectionBackground})
                Items.SettingsTitle = Library:Create("TextLabel",{TextColor3 = Preset.TextColor; Text = "Settings"; Parent = Items.Topbar.Instance; AnchorPoint = Vec(0, 0.5); Position = Pos(0, 0, 0.5, 1); BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY})
                Items.UIStroke = Library:Create("UIStroke",{Parent = Items.SettingsTitle.Instance; LineJoinMode = Enum.LineJoinMode.Round; Color = Preset.Outline})
                Items.UIPadding = Library:Create("UIPadding",{Parent = Items.SettingsTitle.Instance; PaddingRight = UDim.new(0, 7); PaddingLeft = UDim.new(0, 7)})
                Items.Accent = Library:Create("Frame",{Parent = Items.Topbar.Instance; Size = Pos(1, 0, 0, 2); BorderSizePixel = 0; BackgroundColor3 = Preset.Accent})
                Items.Seperator = Library:Create("Frame",{Parent = Items.Topbar.Instance; Position = Pos(0, 0, 0, 24); Size = Pos(1, 0, 0, 1); BorderSizePixel = 0; BackgroundColor3 = Preset.Inline})
                Items.UIStroke = Library:Create("UIStroke",{Parent = Items.Settings.Instance; BorderOffset = UDim.new(0, -1); Color = Preset.Outline})
                Items.UIShadow = Library:Create("UIShadow",{Parent = Items.Settings.Instance; Transparency = 0.8299999833106995; BlurRadius = UDim.new(0, 20)})

                Items.SettingsElements = Items.Settings:CreateElements({
                    Size = Pos(1, -12, 0, 0),
                    Position = Pos(0, 6, 0, 31),
                    Padding = UDim.new(0, 4),
                    PaddingBottom = UDim.new(0, 0),
                })

                for _, Name in {"AddToggle", "AddDropdown", "AddLabel", "AddButton", "AddInput", "AddColorPicker", "AddKeyPicker", "AddList", "CreateElements"} do
                    Shared[Name] = function(_, Data)
                        return Items.SettingsElements[Name](Items.SettingsElements, Data)
                    end
                end

                Shared.Panel = Items.SettingsElements

                local GetOwner = function()
                    return Library.KeypickerPopup and Library.KeypickerPopup.Owner
                end

                local ModeFlag = Library:NextFlag()
                local ValueDropdownFlag = Library:NextFlag()

                Shared.ModeDropdown = Items.SettingsElements:AddDropdown({
                    Text = "Mode",
                    Options = {"Hold", "Toggle", "Always"},
                    Default = "Toggle",
                    Flag = ModeFlag,
                    MaxOptions = 5,
                    Callback = function(Option)
                        local Owner = GetOwner()
                        if not Owner or Shared.Syncing or not Option then
                            return
                        end

                        Flags[Owner.Flag .. "_MODE"]:Set(Option)

                        if Owner.Set then
                            Owner.Set(Option)
                        end
                    end,
                })

                Shared.ValueDropdown = Items.SettingsElements:AddDropdown({
                    Text = "New value",
                    Options = {""},
                    Default = "",
                    Flag = ValueDropdownFlag,
                    MaxOptions = 5,
                    Callback = function(Option)
                        local Owner = GetOwner()
                        if not Owner or Shared.Syncing or Owner.ElementType ~= "Dropdown" then
                            return
                        end

                        Flags[Owner.Flag .. "_NEW_VALUE"]:Set(Option)

                        if Owner.OnNewValueChanged then
                            Owner.OnNewValueChanged()
                        end
                    end,
                })

                if Shared.ValueDropdown.Items and Shared.ValueDropdown.Items.Object then
                    Shared.ValueDropdown.Items.Object.Instance.Visible = false
                end

                ConfigFlags[ModeFlag] = nil
                ConfigFlags[ValueDropdownFlag] = nil

                local B = setmetatable({}, {
                    __index = function(_, Key)
                        local Owner = GetOwner()
                        return Owner and Owner[Key]
                    end
                })

                Items.SettingsHolder:OutsideClick(B, Items.SettingsElements.DataElements)
                self.KeypickerPopup = Shared

                return Shared
            end

            Library.AddKeyPicker = function(self, Data)
                Data = Data or {}

                local Host = self
                if Host.Min ~= nil and Host.Max ~= nil then
                    return Host
                end

                local ElementType = Data.ElementType
                if ElementType == "Slider" then
                    return Host
                end

                if not ElementType then
                    if type(Host.Options) == "table" then
                        ElementType = "Dropdown"
                    end
                end

                local Cfg = {
                    Text = Data.Text or Data.Name or Data.Title or "Keybind",
                    Flag = Data.Flag or Library:NextFlag(),
                    Callback = Data.Callback or function() end,

                    Key = Data.Key or Data.Default or nil,
                    Mode = Data.Mode or "Toggle",
                    Active = Data.Active or false,
                    ShowMode = Data.ShowMode ~= false,
                    AlwaysShowInList = Data.AlwaysShowInList == true,

                    Parent = ElementType == "Dropdown" and Host or nil,
                    ElementType = ElementType,
                    BaseValue = nil,

                    Open = false,
                    Tweening = false,
                    Binding,

                    Items = {},
                    Type = "KeybindPicker",

                    Names = self.Names,
                    Elements = self.Elements,
                    SearchElements = self.SearchElements,
                    DataElements = self.DataElements,
                    SeperatedElements = self.SeperatedElements,

                    Tab = self.Tab,
                    Window = self.Window,
                    Section = (self.Items and self.Items.Section) and self or self.Section,
                    Group = self.Group or (self.Tab and self.Tab.Group),
                    GearPanel = (self.Open ~= nil and self.Anchor and self.Items and self.Items.Outline and not (self.Items and self.Items.Section)) and self or self.GearPanel,

                    Old,
                }

                Flags[Cfg.Flag]:Set({Mode = Cfg.Mode, Key = Cfg.Key, Active = Cfg.Active})

                local Keypicker = setmetatable(Cfg, Library)
                local KeybindListElement
                KeybindListElement = Library:AddHotKey({Text = Cfg.Text, Owner = Cfg, Mode = Cfg.Mode})
                Cfg.KeybindListElement = KeybindListElement

                local Items = Cfg.Items; do
                    if not (self.Items and self.Items.Right) and self.Items and self.Items.Object then
                        self.Items.Right = Library:Create("Frame",{Parent = self.Items.Object.Instance; AnchorPoint = Vec(1, 0); BackgroundTransparency = 1; Position = Pos(1, 0, 0, 0); Size = Pos(0, 0, 1, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.X})
                        Library:Create("UIListLayout",{Parent = self.Items.Right.Instance; Padding = UDim.new(0, 8); SortOrder = Enum.SortOrder.LayoutOrder; FillDirection = Enum.FillDirection.Horizontal})
                    end

                    if not (self.Items and self.Items.Object) then
                        self = self:AddLabel({Text = Cfg.Text})
                    end

                    Items.Value = Library:Create("TextLabel",{LayoutOrder = 1; FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Bold, Enum.FontStyle.Normal); TextColor3 = Preset.Unselected; Text = "[NONE]"; Parent = self.Items.Right.Instance; BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Right; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; TextSize = 16; Active = true})
                    Items.UIPadding = Library:Create("UIPadding",{Parent = Items.Value.Instance; PaddingTop = UDim.new(0, 2)})

                    if Cfg.ShowMode then
                        Items.RightClickHolder = Library:Create("TextButton",{Visible = false; Parent = Library.Other.Instance; BackgroundTransparency = 1; Size = Pos(0, 0, 0, 0); BorderSizePixel = 0; ZIndex = 1000; ClipsDescendants = true; Text = ""; AutoButtonColor = false}):Reparent(Library.Elements.Instance):OutsideClick(Cfg)
                        Items.RightClick = Library:Create("Frame",{Parent = Items.RightClickHolder.Instance; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; BackgroundColor3 = Preset.OtherBackgrounds})
                        Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 6); TopRightRadius = UDim.new(0, 6); BottomRightRadius = UDim.new(0, 6); Parent = Items.RightClick.Instance; BottomLeftRadius = UDim.new(0, 6)})
                        Items.UIStroke = Library:Create("UIStroke",{Color = Preset.Inline; Parent = Items.RightClick.Instance})
                        Items.UIShadow = Library:Create("UIShadow",{Parent = Items.RightClick.Instance; Transparency = 0.8600000143051147; BlurRadius = UDim.new(0, 20)})
                        Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.RightClick.Instance; Padding = UDim.new(0, 7); SortOrder = Enum.SortOrder.LayoutOrder})
                        Items.UIPadding = Library:Create("UIPadding",{PaddingTop = UDim.new(0, 9); PaddingBottom = UDim.new(0, 9); Parent = Items.RightClick.Instance; PaddingRight = UDim.new(0, 9); PaddingLeft = UDim.new(0, 9)})

                        local ModeFont = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
                        Items.Toggle = Library:Create("TextLabel",{LayoutOrder = 1; FontFace = ModeFont; TextColor3 = Preset.Unselected; Text = "Toggle"; Parent = Items.RightClick.Instance; BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; TextSize = 16; Active = true})
                        Items.Hold = Library:Create("TextLabel",{LayoutOrder = 2; FontFace = ModeFont; TextColor3 = Preset.Unselected; Text = "Hold"; Parent = Items.RightClick.Instance; BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; TextSize = 16; Active = true})
                        Items.Always = Library:Create("TextLabel",{LayoutOrder = 3; FontFace = ModeFont; TextColor3 = Preset.Unselected; Text = "Always"; Parent = Items.RightClick.Instance; BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; TextSize = 16; Active = true})
                    end
                end

                Cfg.SettingsWorking = false
                Cfg.ModeLabels = {}
                if Cfg.ShowMode then
                    Cfg.ModeLabels = {
                        Toggle = Items.Toggle,
                        Hold = Items.Hold,
                        Always = Items.Always,
                    }
                end

                Flags[Cfg.Flag .. "_MODE"]:Set(Cfg.Mode)

                if Cfg.ElementType == "Dropdown" then
                    local DefaultValue = Data.NewValue or (Cfg.Parent and Cfg.Parent.Default) or (Cfg.Parent and Cfg.Parent.Options and Cfg.Parent.Options[1])

                    Flags[Cfg.Flag .. "_NEW_VALUE"]:Set(DefaultValue)

                    ConfigFlags[Cfg.Flag .. "_NEW_VALUE"] = function(Value)
                        Flags[Cfg.Flag .. "_NEW_VALUE"]:Set(Value)

                        if Cfg.OnNewValueChanged then
                            Cfg.OnNewValueChanged()
                        end
                    end
                end

                ConfigFlags[Cfg.Flag .. "_MODE"] = function(Value)
                    if Value == nil then
                        return
                    end

                    Flags[Cfg.Flag .. "_MODE"]:Set(Value)

                    if Cfg.Set then
                        Cfg.Set(Value)
                    end
                end

                local SetKeyDisplayText = function(Text)
                    if Items.Value and Items.Value.Instance then
                        Items.Value.Instance.Text = "[" .. tostring(Text) .. "]"
                    end
                end

                local UpdateModeColors = function()
                    for ModeName, Label in Cfg.ModeLabels do
                        if not Label or not Label.Instance then
                            continue
                        end

                        local Color = Preset.Unselected
                        if ModeName == Cfg.Mode then
                            Color = Preset.Accent
                        elseif Label.Hovered then
                            Color = Preset.TextColor
                        end

                        Label:Tween({TextColor3 = Color})
                    end
                end

                local CaptureBaseValue = function()
                    if Cfg.ElementType == "Dropdown" and Cfg.Parent and Cfg.Parent.Flag then
                        Cfg.BaseValue = Flags[Cfg.Parent.Flag]:Get()
                    end
                end

                local ApplyParentAction = function(Active)
                    local Parent = Cfg.Parent
                    if not Parent or not Parent.Set then
                        return
                    end

                    if Cfg.ElementType == "Dropdown" then
                        local NewValue = Flags[Cfg.Flag .. "_NEW_VALUE"] and Flags[Cfg.Flag .. "_NEW_VALUE"]:Get()
                        Parent.Set(Active and NewValue or Cfg.BaseValue)
                    end
                end

                local SyncAlwaysMode = function()
                    if Cfg.Mode ~= "Always" then
                        return
                    end

                    if not Cfg.Key or Cfg.Key == "None" or tostring(Cfg.Key) == "None" then
                        return
                    end

                    if Cfg.ElementType ~= "Dropdown" then
                        return
                    end

                    Cfg.Active = true
                    ApplyParentAction(true)
                end

                Cfg.OnNewValueChanged = function()
                    if Cfg.Mode == "Always" then
                        SyncAlwaysMode()
                    end
                end

                Cfg.HolderSize = function(Height)
                    local Content = Items.RightClick and Items.RightClick.Instance
                    if not Content then
                        return UDim2.fromOffset(0, Height or 0)
                    end

                    local Width = math.max(Content.AbsoluteSize.X, 1)
                    local FullHeight = math.max(Content.AbsoluteSize.Y, 1)

                    return UDim2.fromOffset(Width, Height or FullHeight)
                end

                Cfg.MatchHolderSize = function()
                    if not Items.RightClickHolder then
                        return
                    end

                    Items.RightClickHolder.Instance.Size = Cfg.HolderSize()
                    Items.RightClickHolder:ClampToScreen()
                end

                Cfg.AnimateCollapse = function(Open)
                    local Holder = Items.RightClickHolder and Items.RightClickHolder.Instance
                    if not Holder then
                        return
                    end

                    Cfg.CollapseIdx = (Cfg.CollapseIdx or 0) + 1
                    local Idx = Cfg.CollapseIdx

                    Cfg.Tweening = true

                    local function Play()
                        if Cfg.CollapseIdx ~= Idx then
                            return
                        end

                        local Target = Open and Cfg.HolderSize() or UDim2.fromOffset(Holder.Size.X.Offset, 0)

                        if Open then
                            Holder.AutomaticSize = Enum.AutomaticSize.None
                            Holder.Size = Target
                            Items.RightClickHolder:ClampToScreen()
                            Holder.Size = Cfg.HolderSize(0)
                        end

                        Items.RightClickHolder:Tween({ Size = Target }).Completed:Connect(function()
                            if Cfg.CollapseIdx ~= Idx then
                                return
                            end

                            Cfg.Tweening = false
                            Holder.Visible = Open

                            if Open then
                                Cfg.MatchHolderSize()
                            end
                        end)
                    end

                    if Open then
                        Holder.AutomaticSize = Enum.AutomaticSize.None
                        Holder.Size = Cfg.HolderSize(0)
                        Holder.Visible = true

                        task.defer(Play)
                    else
                        Play()
                    end
                end

                Cfg.Set = function(Input)
                    if type(Input) == "boolean" then
                        Cfg.Active = Input

                        if Cfg.Mode == "Always" then
                            Cfg.Active = true
                        end
                    elseif tostring(Input):find("Enum") then
                        Input = Input.Name == "Escape" and "None" or Input

                        Cfg.Key = Input or "None"
                    elseif table.find({ "Toggle", "Hold", "Always" }, Input) then
                        if not Cfg.ShowMode then
                            Input = "Toggle"
                        end

                        if Input == "Always" then
                            Cfg.Active = true
                        elseif Input == "Hold" then
                            Cfg.Active = false
                        end

                        Cfg.Mode = Input
                        Flags[Cfg.Flag .. "_MODE"]:Set(Cfg.Mode)
                    elseif type(Input) == "table" then
                        Input.Key = type(Input.Key) == "string" and Input.Key ~= "None" and Library:ConvertEnum(Input.Key) or Input.Key
                        Input.Key = Input.Key == Enum.KeyCode.Escape and "None" or Input.Key

                        Cfg.Key = Input.Key or "None"
                        Cfg.Mode = (not Cfg.ShowMode) and "Toggle" or (Input.Mode or "Toggle")

                        if Input.Mode == "Always" and Cfg.ShowMode then
                            Cfg.Active = true
                        elseif Input.Mode == "Hold" and Cfg.ShowMode then
                            Cfg.Active = false
                        end

                        if Input.Active ~= nil then
                            Cfg.Active = Input.Active
                        end

                        Flags[Cfg.Flag .. "_MODE"]:Set(Cfg.Mode)
                    end

                    Cfg.Callback(Cfg.Active)

                    local text = Cfg.Key and tostring(Cfg.Key) ~= "Enums" and (Keys[Cfg.Key] or tostring(Cfg.Key):gsub("Enum.", "")) or nil
                    local __text = text and (tostring(text):gsub("KeyCode.", ""):gsub("UserInputType.", "")) or "None"

                    SetKeyDisplayText(__text)
                    UpdateModeColors()

                    Flags[Cfg.Flag]:Set({Mode = Cfg.Mode, Key = Cfg.Key, Active = Cfg.Active})
                    SyncAlwaysMode()

                    if KeybindListElement then
                        KeybindListElement.ChangeText(__text, Cfg.Text, Cfg.Mode)

                        local HasKey = Cfg.Key ~= nil and Cfg.Key ~= "None" and tostring(Cfg.Key) ~= "None"
                        local Show = HasKey and (Cfg.AlwaysShowInList or Cfg.Mode == "Always" or Cfg.Active == true)
                        KeybindListElement.SetEnabled(Show)
                    end
                end

                Cfg.Close = function()
                    if not Cfg.Open then
                        return
                    end

                    Cfg.SetVisible(false)
                end

                Cfg.SetVisible = function(Open)
                    if not Cfg.ShowMode or not Items.RightClickHolder then
                        return
                    end

                    if Cfg.Tweening then
                        return
                    end

                    local NextOpen = Open
                    if NextOpen == nil then
                        NextOpen = not Cfg.Open
                    end

                    if NextOpen then
                        if Library.OpenKeypicker and Library.OpenKeypicker ~= Cfg and Library.OpenKeypicker.Close then
                            Library.OpenKeypicker.Close()
                        end

                        local Anchor = Items.Value.Instance
                        Items.RightClickHolder.Instance.Position = UDim2.new(0, Anchor.AbsolutePosition.X, 0, Anchor.AbsolutePosition.Y + Anchor.AbsoluteSize.Y + 62)
                        Items.RightClickHolder.Instance.ZIndex = 1000
                        Library.OpenKeypicker = Cfg
                    else
                        if Library.OpenKeypicker == Cfg then
                            Library.OpenKeypicker = nil
                        end
                    end

                    Cfg.Open = NextOpen
                    Cfg.AnimateCollapse(Cfg.Open)
                end

                Items.Value:OnClick(function()
                    Keypicker:NewKey()
                end)

                if Cfg.ShowMode then
                    Items.Value:OnRightClick(function()
                        if Cfg.Tweening then
                            return
                        end

                        Cfg.SetVisible(not Cfg.Open)
                    end)

                    for ModeName, Label in Cfg.ModeLabels do
                        Label.Hovered = false

                        Label:OnHover(function()
                            Label.Hovered = true
                            UpdateModeColors()
                        end, function()
                            Label.Hovered = false
                            UpdateModeColors()
                        end)

                        Label:OnClick(function()
                            Cfg.Set(ModeName)
                            Cfg.SetVisible(false)
                        end)
                    end
                end

                Library:Connect(Services.UserInputService.InputBegan, function(Input, GameProcessedEvent)
                    if GameProcessedEvent then
                        return
                    end

                    local SelectedKey = Input.UserInputType == Enum.UserInputType.Keyboard and Input.KeyCode or Input.UserInputType

                    if SelectedKey ~= Cfg.Key and tostring(SelectedKey) ~= tostring(Cfg.Key) then
                        return
                    end

                    if Cfg.ElementType == "Dropdown" then
                        if Cfg.Mode == "Toggle" then
                            if not Cfg.Active then
                                CaptureBaseValue()
                            end

                            Cfg.Active = not Cfg.Active
                            ApplyParentAction(Cfg.Active)
                            Cfg.Set(Cfg.Active)
                        elseif Cfg.Mode == "Hold" then
                            CaptureBaseValue()
                            Cfg.Active = true
                            ApplyParentAction(true)
                            Cfg.Set(true)
                        elseif Cfg.Mode == "Always" then
                            Cfg.Active = true
                            ApplyParentAction(true)
                            Cfg.Set(true)
                        end
                    elseif Cfg.Mode == "Toggle" then
                        Cfg.Active = not Cfg.Active
                        Cfg.Set(Cfg.Active)
                    elseif Cfg.Mode == "Hold" then
                        Cfg.Set(true)
                    end
                end)

                Library:Connect(Services.UserInputService.InputEnded, function(Input, GameProcessedEvent)
                    if GameProcessedEvent then
                        return
                    end

                    local SelectedKey = Input.UserInputType == Enum.UserInputType.Keyboard and Input.KeyCode or Input.UserInputType

                    if SelectedKey ~= Cfg.Key and tostring(SelectedKey) ~= tostring(Cfg.Key) then
                        return
                    end

                    if Cfg.Mode == "Hold" then
                        if Cfg.ElementType == "Dropdown" then
                            Cfg.Active = false
                            ApplyParentAction(false)
                        end

                        Cfg.Set(false)
                    end
                end)

                Keypicker:SetupElement({Mode = Cfg.Mode, Active = Cfg.Active, Key = Cfg.Key})

                Cfg.Old = Flags[Cfg.Flag]

                return Keypicker
            end

            Library.AddButton = function(self, Data)
                Data = Data or {}

                local Cfg = {
                    Text = Data.Text or Data.Title or Data.Name or "Button",
                    Callback = Data.Callback or function() end,
                    Confirmation = Data.Confirmation or false,
                    NoSeperator = Data.NoSeperator,
                    Disabled = Data.Disabled or false,
                    Items = {},

                    Elements = self.Elements,
                    Names = self.Names,
                    SearchElements = self.SearchElements,
                    DataElements = self.DataElements,
                    SeperatedElements = self.SeperatedElements,

                    Tab = self.Tab,
                    Window = self.Window,
                    Section = (self.Items and self.Items.Section) and self or self.Section,
                    Group = self.Group or (self.Tab and self.Tab.Group),
                    GearPanel = (self.Open ~= nil and self.Anchor and self.Items and self.Items.Outline and not (self.Items and self.Items.Section)) and self or self.GearPanel,
                }

                local Items = Cfg.Items; do
                    local Chained = self.Items.Object ~= nil
                    Items.Object = self.Items.Object

                    if Chained then
                        Cfg.NoSeperator = true
                    end

                    if not Items.Object and self.Items.Elements then
                        Items.Object = Library:Create("TextButton",{Parent = self.Items.Elements.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y; Text = ""; AutoButtonColor = false})
                        Items.UIListLayout = Library:Create("UIListLayout",{FillDirection = Enum.FillDirection.Horizontal; HorizontalFlex = Enum.UIFlexAlignment.Fill; Parent = Items.Object.Instance; Padding = UDim.new(0, 8); SortOrder = Enum.SortOrder.LayoutOrder})
                    end

                    Items.Outline = Library:Create("Frame",{Parent = Items.Object.Instance; Size = Pos(1, 0, 0, 37); BorderSizePixel = 0; BackgroundColor3 = Preset["OtherBackgrounds"]; Active = true})
                    Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 4); TopRightRadius = UDim.new(0, 4); BottomRightRadius = UDim.new(0, 4); Parent = Items.Outline.Instance; BottomLeftRadius = UDim.new(0, 4)})
                    Items.UIStroke = Library:Create("UIStroke",{Color = Preset["Inline"]; BorderOffset = UDim.new(0, -1); Parent = Items.Outline.Instance})
                    Items.UIGradient = Library:Create("UIGradient",{Rotation = -87; Parent = Items.Outline.Instance; Color = ColorSeq{ColorKey(0, Color3.fromRGB(255, 255, 255)), ColorKey(1, Color3.fromRGB(252, 252, 252))}})
                    Items.UIShadow = Library:Create("UIShadow",{Parent = Items.Outline.Instance; Transparency = 0.8600000143051147; BlurRadius = UDim.new(0, 20)})
                    Items.UIStroke = Library:Create("UIStroke",{Color = Preset["Inline"]; BorderOffset = UDim.new(0, -2); Parent = Items.Outline.Instance; Transparency = 0.7599999904632568})
                    Items.Text = Library:Create("TextLabel",{FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal), TextColor3 = Preset["Unselected"]; Text = Cfg.Text; Parent = Items.Outline.Instance; Size = Pos(1, 0, 1, 0); BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Center; TextYAlignment = Enum.TextYAlignment.Center; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; TextSize = 16})
                    Items.UIPadding = Library:Create("UIPadding",{Parent = Items.Text.Instance; PaddingLeft = UDim.new(0, -1)})
                    Items.Title = Items.Text
                    Items.Main = Items.Text
                end

                local Confirm = false
                local Hovering = false
                local Pressed = false
                Cfg.Hovering = false

                local TitleRest = Pos(0, 0, 0, 0)

                local ApplyVisual = function(Immediate)
                    local Color = Preset["Unselected"]

                    if Pressed or Confirm then
                        Color = Preset["Accent"]
                    elseif Hovering then
                        Color = Preset["TextColor"]
                    end

                    if Immediate then
                        Items.Text.Instance.TextColor3 = Color
                    else
                        Items.Text:Tween({TextColor3 = Color})
                    end
                end

                local BounceConfirmText = function()
                    Items.Text.Instance.Position = TitleRest

                    local HalfSpeed = Library.TweeningSpeed * 0.5
                    local UpTween = Items.Text:Tween({Position = Pos(0, 0, 0, -1)}, TweenInfo.new(HalfSpeed, Library.EasingStyle, Enum.EasingDirection.Out))

                    Library:Connect(UpTween.Completed, function()
                        Items.Text:Tween({Position = TitleRest}, TweenInfo.new(HalfSpeed, Library.EasingStyle, Enum.EasingDirection.In))
                    end)
                end

                Cfg.Fire = function()
                    Library:SafeCall(Cfg.Callback)

                    Items.Text.Instance.Text = Cfg.Text
                    Confirm = false
                    ApplyVisual()
                end

                Cfg.SetDisabled = function(Bool)
                    Cfg.Disabled = Bool == true
                end

                Cfg.Set = function()
                    if Cfg.Disabled then
                        return
                    end

                    BounceConfirmText()

                    if Confirm or not Cfg.Confirmation then
                        Cfg.Fire()
                        return
                    end

                    if not Confirm and Cfg.Confirmation then
                        Confirm = true
                        ApplyVisual()

                        for i = 30, 0, -1 do
                            if Confirm == false then
                                break
                            end

                            Items.Text.Instance.Text = string.format("Confirm? (%ss)", i / 10)
                            task.wait(0.1)
                        end

                        if Confirm then
                            Confirm = false
                            Items.Text.Instance.Text = Cfg.Text
                            Items.Text.Instance.Position = TitleRest
                            ApplyVisual()
                        end

                        return
                    end
                end

                Items.Outline:OnClick(Cfg.Set)

                Items.Outline:OnHover(function()
                    if Cfg.Disabled then
                        return
                    end

                    Hovering = true
                    Cfg.Hovering = true
                    ApplyVisual()
                end, function()
                    Hovering = false
                    Cfg.Hovering = false
                    Pressed = false
                    ApplyVisual()
                end)

                Library:Connect(Items.Outline.Instance.InputBegan, function(Input)
                    if Cfg.Disabled then
                        return
                    end

                    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                        Pressed = true
                        ApplyVisual()
                    end
                end)

                Library:Connect(Items.Outline.Instance.InputEnded, function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                        Pressed = false
                        ApplyVisual()
                    end
                end)

                Library:RegisterThemeRefresh(function()
                    if Items.Text and Items.Text.Instance and Items.Text.Instance.Parent then
                        ApplyVisual(true)
                    end
                end)

                local Button = setmetatable(Cfg, Library)
                Button:SetupElement()

                return Button
            end

            Library.AddInput = function(self, Data)
                Data = Data or {}

                local Cfg = {
                    Text = Data.Text or Data.Title or Data.Name,
                    Placeholder = Data.PlaceHolder or Data.Placeholder or Data.Holder or Data.HolderText or "Type here...",
                    Default = Data.Default or "",
                    Flag = Data.Flag or Library:NextFlag(),
                    Callback = Data.Callback or function() end,
                    FocusLost = Data.FocusLost or false,
                    ClearTextOnFocus = Data.ClearTextOnFocus == true,
                    MaxLength = Data.MaxLength,
                    NoSeperator = Data.NoSeperator,
                    Items = {},
                    Focused = false,
                    Hovering = false,
                    TitleHovering = false,

                    Names = self.Names,
                    Elements = self.Elements,
                    SearchElements = self.SearchElements,
                    DataElements = self.DataElements,
                    SeperatedElements = self.SeperatedElements,

                    Tab = self.Tab,
                    Window = self.Window,
                    Section = (self.Items and self.Items.Section) and self or self.Section,
                    Group = self.Group or (self.Tab and self.Tab.Group),
                    GearPanel = (self.Open ~= nil and self.Anchor and self.Items and self.Items.Outline and not (self.Items and self.Items.Section)) and self or self.GearPanel,
                }

                local Items = Cfg.Items; do
                    Items.Object = Library:Create("TextButton",{Parent = self.Items.Elements.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y; Text = ""; AutoButtonColor = false})

                    if Cfg.Text then
                        Items.TopRow = Library:Create("Frame",{Parent = Items.Object.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y})
                        Items.Left = Library:Create("Frame",{Parent = Items.TopRow.Instance; BackgroundTransparency = 1; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY})
                        Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.Left.Instance; Padding = UDim.new(0, 10); SortOrder = Enum.SortOrder.LayoutOrder; FillDirection = Enum.FillDirection.Horizontal})
                        Items.Title = Library:Create("TextLabel",{FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal); TextColor3 = Preset["TextColor"]; Text = Cfg.Text; Parent = Items.Left.Instance; BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; TextSize = 16})
                        Items.UIPadding = Library:Create("UIPadding",{Parent = Items.Title.Instance; PaddingTop = UDim.new(0, 2); PaddingLeft = UDim.new(0, -1)})
                        Items.Right = Library:Create("Frame",{AnchorPoint = Vec(1, 0); Parent = Items.TopRow.Instance; BackgroundTransparency = 1; Position = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY})
                        Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.Right.Instance; Padding = UDim.new(0, 10); SortOrder = Enum.SortOrder.LayoutOrder; FillDirection = Enum.FillDirection.Horizontal})
                        Items.Main = Items.Title
                    else
                        Items.Right = Library:Create("Frame",{AnchorPoint = Vec(1, 0); Parent = Items.Object.Instance; BackgroundTransparency = 1; Position = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY})
                        Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.Right.Instance; Padding = UDim.new(0, 10); SortOrder = Enum.SortOrder.LayoutOrder; FillDirection = Enum.FillDirection.Horizontal})
                    end

                    Items.BottomRow = Library:Create("Frame",{Parent = Items.Object.Instance; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y})
                    Items.Outline = Library:Create("Frame",{Parent = Items.BottomRow.Instance; Size = Pos(1, 0, 0, 37); BorderSizePixel = 0; BackgroundColor3 = Preset["OtherBackgrounds"]; Active = true})
                    Items.UICorner = Library:Create("UICorner",{TopLeftRadius = UDim.new(0, 4); TopRightRadius = UDim.new(0, 4); BottomRightRadius = UDim.new(0, 4); Parent = Items.Outline.Instance; BottomLeftRadius = UDim.new(0, 4)})
                    Items.UIStroke = Library:Create("UIStroke",{Color = Preset["Inline"]; BorderOffset = UDim.new(0, -1); Parent = Items.Outline.Instance})
                    Items.UIGradient = Library:Create("UIGradient",{Rotation = -87; Parent = Items.Outline.Instance; Color = ColorSeq{ColorKey(0, Color3.fromRGB(255, 255, 255)), ColorKey(1, Color3.fromRGB(252, 252, 252))}})
                    Items.UIShadow = Library:Create("UIShadow",{Parent = Items.Outline.Instance; Transparency = 0.8600000143051147; BlurRadius = UDim.new(0, 20)})
                    Items.UIStroke = Library:Create("UIStroke",{Color = Preset["Inline"]; BorderOffset = UDim.new(0, -2); Parent = Items.Outline.Instance; Transparency = 0.7599999904632568})
                    Items.Input = Library:Create("TextBox",{FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal); TextColor3 = Preset["Unselected"]; Text = ""; PlaceholderText = Cfg.Placeholder; PlaceholderColor3 = Preset["Unselected"]; Parent = Items.Outline.Instance; AnchorPoint = Vec(0, 0.5); Position = Pos(0, 13, 0.5, -2); Size = Pos(1, -26, 1, 0); BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y; TextSize = 16; ClearTextOnFocus = Cfg.ClearTextOnFocus; ClipsDescendants = true; TextTruncate = Enum.TextTruncate.AtEnd})
                    Items.UIPadding = Library:Create("UIPadding",{Parent = Items.Input.Instance; PaddingTop = UDim.new(0, 2); PaddingLeft = UDim.new(0, -1)})
                    Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.Object.Instance; Padding = UDim.new(0, 8); SortOrder = Enum.SortOrder.LayoutOrder})
                end

                Items.Input.Instance.ClearTextOnFocus = Cfg.ClearTextOnFocus

                Cfg.UpdateInput = function()
                    local Color = Preset["Unselected"]

                    if Cfg.Focused then
                        Color = Preset["Accent"]
                    elseif Cfg.Hovering then
                        Color = Preset["TextColor"]
                    end

                    Items.Input:Tween({TextColor3 = Color})
                end

                function Cfg.Set(Text)
                    if type(Text) == "boolean" or Text == nil then
                        return
                    end

                    if type(Text) == "table" then
                        Text = Text[1] or Text.Text or Text.Name or ""
                    end

                    Text = tostring(Text)

                    if Cfg.MaxLength and type(Cfg.MaxLength) == "number" and #Text > Cfg.MaxLength then
                        Text = Text:sub(1, Cfg.MaxLength)
                    end

                    Flags[Cfg.Flag]:Set(Text)

                    Cfg.InputIgnore = true
                    Items.Input.Instance.Text = Text
                    Cfg.InputIgnore = false

                    if not Cfg.CallbackIgnore then
                        Cfg.Callback(Text)
                    end
                end

                Items.Outline:OnClick(function()
                    Items.Input.Instance:CaptureFocus()
                end)

                Items.Outline:OnHover(function()
                    Cfg.Hovering = true
                    Cfg.TitleHovering = true
                    Cfg.UpdateInput()
                end, function()
                    Cfg.Hovering = false
                    Cfg.TitleHovering = false
                    Cfg.UpdateInput()
                end)

                Items.Input.Instance.Focused:Connect(function()
                    Cfg.Focused = true

                    if Cfg.ClearTextOnFocus then
                        Cfg.InputIgnore = true
                        Items.Input.Instance.Text = ""
                        Cfg.InputIgnore = false
                    end

                    Cfg.UpdateInput()
                end)

                Items.Input.Instance.FocusLost:Connect(function()
                    Cfg.Focused = false
                    Cfg.UpdateInput()

                    local Text = Items.Input.Instance.Text

                    if Cfg.FocusLost or Text == "" then
                        Cfg.Set(Text)
                    end
                end)

                Items.Input:OnPropertyChange("Text", function()
                    if Cfg.InputIgnore then
                        return
                    end

                    if Cfg.MaxLength and type(Cfg.MaxLength) == "number" then
                        local Text = Items.Input.Instance.Text
                        if #Text > Cfg.MaxLength then
                            Cfg.InputIgnore = true
                            Items.Input.Instance.Text = Text:sub(1, Cfg.MaxLength)
                            Cfg.InputIgnore = false
                        end
                    end

                    if not Cfg.FocusLost then
                        Cfg.Set(Items.Input.Instance.Text)
                    end
                end)

                local Input = setmetatable(Cfg, Library)

                Library:RegisterThemeRefresh(function()
                    if Items.Input and Items.Input.Instance and Items.Input.Instance.Parent then
                        local Color = Preset["Unselected"]

                        if Cfg.Focused then
                            Color = Preset["Accent"]
                        elseif Cfg.Hovering then
                            Color = Preset["TextColor"]
                        end

                        Items.Input.Instance.TextColor3 = Color
                    end
                end)

                Cfg.CallbackIgnore = true
                Input:SetupElement(Cfg.Default)
                Cfg.CallbackIgnore = false

                return Input
            end

            Library.AddColorPicker = function(self, Data)
                Data = Data or {}

                local Cfg = {
                    Text = Data.Text or Data.Name or Data.Title or "Color",
                    Flag = Data.Flag or Data.Text or Data.Title or Data.Name or Library:NextFlag(),
                    Callback = Data.Callback or function() end,

                    Color = Data.Color or Data.Default or Color3.new(1, 1, 1),
                    Alpha = Data.Alpha or Data.Transparency or 1,
                    Colors = Data.Colors or {},

                    NoSeperator = Data.NoSeperator;

                    Open = false,
                    Items = {},

                    Names = self.Names,
                    Elements = self.Elements,
                    SearchElements = self.SearchElements,
                    DataElements = self.DataElements,
                    SeperatedElements = self.SeperatedElements,

                    Tab = self.Tab,
                    Window = self.Window,
                    Section = (self.Items and self.Items.Section) and self or self.Section,
                    Group = self.Group or (self.Tab and self.Tab.Group),
                    GearPanel = (self.Open ~= nil and self.Anchor and self.Items and self.Items.Outline and not (self.Items and self.Items.Section)) and self or self.GearPanel,

                    Element = self,

                    Type = Data.Type or "Default",
                    ParentColorpicker = Data.ParentColorpicker,
                }

                local Picker = self:Colorpicker(Cfg)
                Picker.Items.ComponentsHolder = self.Items.ComponentsHolder

                local Items = Picker.Items; do
                    Cfg.Items = Items;
                    Cfg.Set = Picker.Set;
                    Cfg.IsHovering = Picker.IsHovering;
                end

                return setmetatable(Cfg, Library)
            end

            Library.AddList = function(self, Data)
                Data = Data or {}

                local Cfg = {
                    Text = Data.Text or Data.Title or Data.Name,
                    Flag = Data.Flag or Library:NextFlag(),
                    Options = Data.Options or Data.Values or {},
                    Callback = Data.Callback or function() end,
                    Multi = Data.Multi or false,
                    Search = Data.Search or Data.Searchable or false,
                    Deselect = Data.Deselect or false,
                    Placeholder = Data.PlaceHolder or Data.Placeholder or "Type here...",
                    NoSeperator = Data.NoSeperator,
                    Scrolling = Data.Scrolling or false,
                    Size = Data.Size or Data.MaxSize,
                    MaxOptions = Data.MaxOptions or Data.MaxVisibleDropdownOptions or 8,
                    LockContentSize = true,
                    Open = true,
                    OptionInstances = {},
                    MultiItems = {},
                    Items = {},

                    Names = self.Names,
                    Elements = self.Elements,
                    SearchElements = self.SearchElements,
                    DataElements = self.DataElements,
                    SeperatedElements = self.SeperatedElements,

                    Tab = self.Tab,
                    Window = self.Window,
                    Section = (self.Items and self.Items.Section) and self or self.Section,
                    Group = self.Group or (self.Tab and self.Tab.Group),
                    GearPanel = (self.Open ~= nil and self.Anchor and self.Items and self.Items.Outline and not (self.Items and self.Items.Section)) and self or self.GearPanel,
                }

                local Parent = (self.Items.Elements and self.Items.Elements.Instance) or (self.Items.Page and self.Items.Page.Instance)

                if not Parent then
                    return setmetatable(Cfg, Library)
                end

                if Cfg.Multi then
                    Cfg.Default = Data.Default or {}
                else
                    Cfg.Default = Data.Default

                    if Cfg.Default == nil and not Data.NoDefault and Cfg.Options[1] then
                        local First = Cfg.Options[1]
                        Cfg.Default = type(First) == "table" and (First.Text or First.Name or tostring(First)) or First
                    end
                end

                local Items = Cfg.Items; do
                    Items.Object = Library:Create("TextButton",{Parent = Parent; BackgroundTransparency = 1; Size = Pos(1, 0, 0, 0); BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.Y; Text = ""; AutoButtonColor = false})
                    Items.UIListLayout = Library:Create("UIListLayout",{Parent = Items.Object.Instance; Padding = UDim.new(0, 8); SortOrder = Enum.SortOrder.LayoutOrder})

                    if Cfg.Text then
                        Items.Title = Library:Create("TextLabel",{FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal); TextColor3 = Preset["TextColor"]; Text = Cfg.Text; Parent = Items.Object.Instance; BackgroundTransparency = 1; TextXAlignment = Enum.TextXAlignment.Left; BorderSizePixel = 0; AutomaticSize = Enum.AutomaticSize.XY; TextSize = 16})
                        Items.UIPadding = Library:Create("UIPadding",{Parent = Items.Title.Instance; PaddingTop = UDim.new(0, 2); PaddingLeft = UDim.new(0, -1)})
                        Items.TextLabel = Items.Title
                        Items.Main = Items.Title
                    end

                    Library:BuildDropdownHolder(Items, {Parent = Items.Object.Instance, Popup = false, Cfg = Cfg})
                end

                if Cfg.Search then
                    Library:AttachDropdownSearch(Cfg, Data)
                end

                local List = setmetatable(Cfg, Library)

                Cfg.SetValues = function(Values)
                    List:RefreshList(Values or {})
                end
                Cfg.SetOptions = Cfg.SetValues

                Cfg.Set = function(Value)
                    if Value == nil then
                        for _, Option in Cfg.OptionInstances do
                            Option.UpdateVisual(false, Library.LoadingConfig)
                        end

                        Cfg.MultiItems = {}
                        Flags[Cfg.Flag]:Set(nil)
                        Cfg.Callback(nil)

                        return
                    end

                    if not Cfg.Multi and type(Value) == "table" then
                        Value = Value[1] or Value.Text or Value.Name
                    end

                    local Selected = {}
                    local IsTable = type(Value) == "table"

                    for _, Option in Cfg.OptionInstances do
                        local Text = Option.Main.Instance.Text
                        local IsSelected = Text == Value or (IsTable and table.find(Value, Text))
                        local Immediate = Library.LoadingConfig

                        if IsSelected then
                            table.insert(Selected, Text)
                            Cfg.MultiItems = Selected
                        end

                        Option.UpdateVisual(IsSelected, Immediate)
                    end

                    if Cfg.Multi then
                        Flags[Cfg.Flag]:Set(Selected)
                        Cfg.Callback(Flags[Cfg.Flag]:Get())
                    else
                        Flags[Cfg.Flag]:Set(Selected[1])
                        Cfg.Callback(Selected[1])
                    end
                end

                Cfg.UpdateHoveredOption = function()
                    local Position = Vector2.new(Mouse.X, Mouse.Y)
                    local Inside = Items.Object:Hovering()

                    for _, Option in Cfg.OptionInstances do
                        Option.SetHovered(Inside and Option.HasPoint(Position) or false)
                    end
                end

                Library:Connect(Services.UserInputService.InputChanged, function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.MouseWheel then
                        Cfg.UpdateHoveredOption()
                    end
                end)

                Library:SafeCall(function()
                    List:RefreshList(Cfg.Options)
                    List:SetupElement(Cfg.Default)
                end)

                Library:RegisterThemeRefresh(function()
                    for _, Option in Cfg.OptionInstances do
                        if Option.UpdateVisual then
                            Option.UpdateVisual(nil, true)
                        end
                    end
                end)

                return List
            end
        end

        do
            Library.InitPanels = function(self)
                local Settings = self:AddTab({Title = "Settings", Columns = 2, Icon = "rbxassetid://97561342379569"})

                local ConfigText
                local ThemeHolder
                local ThemeInput
                local ConfigName
                local ConfigNameSet

                local ThemeOrder = {
                    "Accent",
                    "OtherBackgrounds",
                    "SectionBackground",
                    "LowContrast",
                    "HighContrast",
                    "Inline",
                    "Outline",
                    "TextColor",
                    "Unselected",
                }

                local Section = Settings:AddSection({Title = "Configuration", Side = 1, Fill = 1})
                local ConfigHolder = Section:AddList({Text = "Configs", Flag = "ConfigList_ignore", Size = 150, Scrolling = true, Callback = function(Option)
                    local Name = Option

                    if type(Name) == "table" then
                        Name = Name[1] or Name.Text or Name.Name
                    end

                    if Name and ConfigNameSet then
                        ConfigNameSet(Name)
                    end
                end})

                ConfigName = Section:AddInput({Text = "Config Name:", Flag = "ConfigName_ignore", Placeholder = "Type config name here...", FocusLost = true, ClearTextOnFocus = false, Callback = function(Text)
                    ConfigText = Text
                end})

                ConfigNameSet = function(Text)
                    ConfigText = Text
                    ConfigName.CallbackIgnore = true
                    ConfigName.Set(Text or "")
                    ConfigName.CallbackIgnore = false
                end

                local GetConfigName = function()
                    local Box = ConfigName and ConfigName.Items and ConfigName.Items.Input and ConfigName.Items.Input.Instance
                    local Text = Box and Box.Text or ConfigText or ""

                    Text = string.match(tostring(Text), "^%s*(.-)%s*$") or ""

                    if Text == "" then
                        return nil
                    end

                    ConfigText = Text

                    return Text
                end

                local RefreshConfigs = function()
                    ConfigHolder:UpdateConfigList()

                    local Current = ConfigText and ConfigText ~= "" and Library:DoPathParts(ConfigText)

                    if Current and Library.Configs[Current] then
                        ConfigHolder.Set(Current)
                    end
                end

                Section:AddButton({Text = "Save", Confirmation = true, Callback = function()
                    local Name = GetConfigName()

                    if not Name then
                        Library:Notify({Text = "Config name cannot be empty"})

                        return
                    end

                    local Saved = Library:SaveConfig(Name)

                    if Saved then
                        ConfigNameSet(Saved)
                    end

                    RefreshConfigs()
                end}):AddButton({Text = "Load", Confirmation = true, Callback = function()
                    local Name = GetConfigName()

                    if not Name then
                        Library:Notify({Text = "Select or type a config to load"})

                        return
                    end

                    local Path = Library:GetConfigPath(Name)

                    if not (Path and isfile(Path)) then
                        Library:Notify({Text = "Config not found: " .. Library:DoPathParts(Name)})
                        RefreshConfigs()

                        return
                    end

                    self.Tweening = true
                    local Success, Loaded, Error = pcall(function()
                        return Library:LoadConfig(readfile(Path))
                    end)
                    self.Tweening = false
                    Library.LoadingConfig = false

                    if Success and Loaded then
                        Library:Notify({Text = "Loaded config: " .. Library:DoPathParts(Name), Lifetime = 2})

                        if FlagsCache["Auto Load Config"] then
                            Library:SetAutoloadName(Name)
                        end
                    else
                        Library:Notify({Text = "Failed to load config: " .. tostring(Success and Error or Loaded)})
                    end

                    RefreshConfigs()
                end})

                local AutoLoadToggle

                Section:AddButton({Text = "Delete", Confirmation = true, Callback = function()
                    local Name = GetConfigName()

                    if not Name then
                        Library:Notify({Text = "Select or type a config to delete"})

                        return
                    end

                    if Library:DeleteConfig(Name) then
                        ConfigNameSet("")

                        if Library:GetAutoloadName() == Library:DoPathParts(Name) then
                            Library:SetAutoloadName("")
                            if AutoLoadToggle then
                                AutoLoadToggle.Set(false)
                            end
                        end
                    end

                    RefreshConfigs()
                end}):AddButton({Text = "Refresh", Callback = function()
                    RefreshConfigs()
                end})

                AutoLoadToggle = Section:AddToggle({Text = "Auto Load Config", Flag = "Auto Load Config", Default = Library:GetAutoloadName() ~= "", Callback = function(Bool)
                    if Library.LoadingConfig then
                        return
                    end

                    if Bool then
                        local Name = GetConfigName() or Library:GetAutoloadName()

                        if not Name or Name == "" then
                            Library:Notify({Text = "Select or type a config to auto load"})
                            task.defer(function()
                                if AutoLoadToggle then
                                    AutoLoadToggle.Set(false)
                                end
                            end)
                            return
                        end

                        Library:SetAutoloadName(Name)
                        ConfigNameSet(Library:DoPathParts(Name))
                    else
                        Library:SetAutoloadName("")
                    end
                end})

                RefreshConfigs()

                local MenuSection = Settings:AddSection({Title = "Menu", Side = 2, Fill = 0.5, Scrolling = true})
                if not self.Mobile then
                    self.MenuBindKeypicker = MenuSection:AddKeyPicker({Text = "Menu Keybind", Flag = "Menu Bind", Default = self.MenuBind, Mode = "Toggle", Active = self.Open ~= false, ShowMode = true, AlwaysShowInList = true, Callback = function(Bool)
                        self.MenuBind = self.MenuBindKeypicker and self.MenuBindKeypicker.Key or self.MenuBind
                        self:SetMenuVisible(Bool)
                    end})
                    self.HudBindKeypicker = MenuSection:AddKeyPicker({Text = "Hide Extra Menus", Flag = "HUD Bind", Default = self.HudBind, Mode = "Toggle", Active = self.HudVisible ~= false, ShowMode = false, AlwaysShowInList = true, Callback = function(Bool)
                        self.HudBind = self.HudBindKeypicker and self.HudBindKeypicker.Key or self.HudBind
                        self:SetHudVisible(Bool)
                    end})
                end
                if type(self.ChatBox) == "table" then
                    MenuSection:AddToggle({Text = "Chat Box", Flag = "Chat Box", Default = self.ChatBox.Visible ~= false, Callback = function(Bool)
                        self:SetChatBoxVisible(Bool)
                    end})
                end
                if type(self.PreviewWindow) == "table" then
                    MenuSection:AddToggle({Text = "ESP Preview", Flag = "ESP Preview", Default = self.PreviewWindow.Visible ~= false, Callback = function(Bool)
                        self:SetPreviewWindowVisible(Bool)
                    end})
                end
                MenuSection:AddToggle({Text = "Watermark", Flag = "Watermark Visible", Default = self.WatermarkVisible ~= false, Callback = function(Bool)
                    self:SetWatermarkVisibility(Bool)
                end})
                MenuSection:AddToggle({Text = "Keybind List", Flag = "Keybind List Visible", Default = self.KeybindListVisible ~= false, Callback = function(Bool)
                    self:SetKeybindListVisibility(Bool)
                end})
                MenuSection:AddDropdown({Text = "Options", Flag = "WatermarkSettings", Options = {"Executor", "Game", "Fps", "Ping"}, Multi = true, Default = {"Executor", "Game", "Fps", "Ping"}})
                MenuSection:AddSlider({Name = "Refresh Rate", Flag = "Refresh Rate", Min = 0, Max = 2, Default = 1, Suffix = "s", Decimal = 0.02})
                MenuSection:AddDropdown({Text = "Easing Style", Flag = "Easing Style", Options = Library.EasingStyleNames, Default = tostring(Library.EasingStyle):match("%.([%w]+)$"), Callback = function(Option)
                    Library.EasingStyle = Enum.EasingStyle[Option]
                end})
                MenuSection:AddDropdown({Text = "Easing Direction", Flag = "Easing Direction", Options = {"In", "Out", "InOut"}, Default = tostring(Library.EasingDirection):match("%.([%w]+)$"), Callback = function(Option)
                    Library.EasingDirection = Enum.EasingDirection[Option]
                end})
                MenuSection:AddSlider({Name = "Tweening Speed", Flag = "Tweening Speed", Min = 0, Max = 2, Default = Library.TweeningSpeed or 0.4, Suffix = "s", Decimal = 0.01, Callback = function(Value)
                    Library.TweeningSpeed = Value
                end})

                do
                    local SecondsLeft = (type(LRM_SecondsLeft) == "number" and LRM_SecondsLeft) or math.huge
                    local ScriptVersion = (type(LRM_ScriptVersion) == "string" and LRM_ScriptVersion) or "1.0"
                    local UserNote = (type(LRM_UserNote) == "string" and LRM_UserNote) or ""
                    local TotalExecutions = (type(LRM_TotalExecutions) == "number" and LRM_TotalExecutions) or 0

                    local Expiry_Date = "Never"
                    
                    if SecondsLeft ~= math.huge then
                        local TimeLeft = os.time() + SecondsLeft
                        local Formatted = os.date("*t", TimeLeft)
                        Expiry_Date = string.format("%02d/%02d/%04d", Formatted.day, Formatted.month, Formatted.year)
                    end

                    MenuSection:AddLabel({Text = "Script Version: " .. ScriptVersion})
                    MenuSection:AddLabel({Text = "User Note: " .. UserNote})
                    MenuSection:AddLabel({Text = "Executions: " .. TotalExecutions})
                    MenuSection:AddLabel({Text = "Expires: " .. Expiry_Date})
                end

                if not Library.DefaultMenuLayouts then
                    Library:SaveDefaultMenuLayouts()
                end

                local ThemeSection = Settings:AddSection({Title = "Theming", Side = 2, Fill = 0.5, Scrolling = true})

                for _, Name in ThemeOrder do
                    local Value = Preset[Name]

                    if not Value then
                        continue
                    end

                    local ThemeName = Name
                    ThemeSection:AddColorPicker({Text = ThemeName:gsub("(%l)(%u)", "%1 %2"), Default = Value, Flag = ThemeName, Callback = function(Color)
                        Library:Refresh(ThemeName, Color)
                    end})
                end

                ThemeHolder = ThemeSection:AddDropdown({Text = "Themes", Flag = "ThemeList", Callback = function(Option)
                    if ThemeInput and Option then
                        ThemeInput.Set(Option)
                    end
                end})
                ThemeInput = ThemeSection:AddInput({Text = "Theme Name:", Flag = "Theming_Text_Name", Placeholder = "Theme name here...", FocusLost = true, ClearTextOnFocus = false})

                ThemeSection:AddButton({Text = "Save", Callback = function()
                    local Name = Flags["Theming_Text_Name"]:Get()

                    if not Name or Name == "" then
                        return
                    end

                    Library:SaveTheme(Name)
                    ThemeHolder:UpdateThemingList()
                end}):AddButton({Text = "Load", Callback = function()
                    local Name = Flags["Theming_Text_Name"]:Get()

                    if not Name or Name == "" then
                        return
                    end

                    local Path = string.format("%s/%s.Cfg", Library:ThemeFoldersExist(), Library:DoPathParts(Name))

                    if not isfile(Path) then
                        Library:Notify({Text = "Theme not found: " .. Library:DoPathParts(Name)})

                        return
                    end

                    Library:LoadConfig(readfile(Path))
                    Library:Refresh()
                    ThemeHolder:UpdateThemingList()
                end})

                ThemeSection:AddButton({Text = "Delete", Callback = function()
                    local Name = Flags["Theming_Text_Name"]:Get()

                    if not Name or Name == "" then
                        return
                    end

                    Library:DeleteTheme(Name)
                    ThemeHolder:UpdateThemingList()
                end}):AddButton({Text = "Refresh", Callback = function()
                    ThemeHolder:UpdateThemingList()
                end})

                ThemeHolder:UpdateThemingList()

                task.defer(function()
                    local Name = Library:GetAutoloadName()

                    if Name == "" then
                        return
                    end

                    if Library:AutoLoad() then
                        ConfigNameSet(Name)
                        RefreshConfigs()
                    end

                    if AutoLoadToggle and Library:GetAutoloadName() ~= "" and not AutoLoadToggle.Enabled then
                        Library.LoadingConfig = true
                        AutoLoadToggle.Set(true)
                        Library.LoadingConfig = false
                    end
                end)
            end

            Library.InitConfigs = Library.InitPanels
        end

        Library:Connect(Services.RunService.Heartbeat, function()
            if Library.LerpObjects then
                Library:LerpObjects()
            end

            if Library.LerpKeybinds then
                Library:LerpKeybinds()
            end
        end)
    end

    return Library
end)

do -- Library
    local Library, Expiry_Date = Initiate_Library(), "Never"

    do
        local SecondsLeft = (type(LRM_SecondsLeft) == "number" and LRM_SecondsLeft) or math.huge

        if SecondsLeft ~= math.huge then
            local Formatted = os.date("*t", os.time() + SecondsLeft)
            Expiry_Date = string.format("%02d/%02d/%04d", Formatted.day, Formatted.month, Formatted.year)
        end
    end

    Library.Mobile = UserInputService.TouchEnabled
    Library.UIScale = UserInputService.TouchEnabled and .75 or 1

    local Window = Library:CreateWindow({
        Name = "Sable",
        Description = "Expires " .. Expiry_Date,
        Icon = "rbxassetid://128336153719783",
        Mobile = Library.Mobile
    })

    local Tabs = {
        Main = {
            Window:AddTab({
                Name = "Main",
                Icon = "rbxassetid://109841253338329",
                Columns = 2,

                Pages = {
                    {
                        Name = "Farming",
                        Icon = "rbxassetid://74567340201672",
                        Columns = 2,
                    },
                },
            })
        }
    }

    do -- Main
        do -- Farming
            do -- Main Settings
                local Main_Settings = Tabs.Main[1]:AddSection({
                    Name = "Main Settings",
                    Description = "Main settings for the Multi Farm.",
                    Side = 1,
                    Fill = true,
                    Scrolling = false,
                })

                Main_Settings:AddToggle({
                    Name = "Autofarming",
                    Flag = "Main/Farming/Main_Settings/Autofarming",
                    Default = Config["Main Settings"]["Autofarming"],
                    Callback = function(Value)
                        Config["Main Settings"]["Autofarming"] = Value

                        if not Value and South_Bronx.Multi_Farm_Thread then
                            task.cancel(South_Bronx.Multi_Farm_Thread)
                            South_Bronx.Multi_Farm_Thread = nil
                        else
                            South_Bronx.Multi_Farm_Thread = task.spawn(South_Bronx.Init_Main)
                            table.insert(Threads, South_Bronx.Multi_Farm_Thread)
                        end
                    end
                })

                Main_Settings:AddToggle({
                    Name = "Auto Rejoiner",
                    Flag = "Main/Farming/Main_Settings/Auto Rejoiner",
                    Default = Config["Main Settings"]["Auto Rejoiner"],
                    Callback = function(Value)
                        Config["Main Settings"]["Auto Rejoiner"] = Value
                    end
                })

                Main_Settings:AddToggle({
                    Name = "Auto Rob Casino",
                    Flag = "Main/Farming/Main_Settings/Auto Rob Casino",
                    Default = Config["Main Settings"]["Auto Rob Casino"],
                    Callback = function(Value)
                        Config["Main Settings"]["Auto Rob Casino"] = Value
                    end
                })

                Main_Settings:AddToggle({
                    Name = "Auto Rob Cars",
                    Flag = "Main/Farming/Main_Settings/Auto Rob Cars",
                    Default = Config["Main Settings"]["Auto Rob Cars"],
                    Callback = function(Value)
                        Config["Main Settings"]["Auto Rob Cars"] = Value
                    end
                })

                Main_Settings:AddToggle({
                    Name = "Auto Rob Stores",
                    Flag = "Main/Farming/Main_Settings/Auto Rob Stores",
                    Default = Config["Main Settings"]["Auto Rob Stores"],
                    Callback = function(Value)
                        Config["Main Settings"]["Auto Rob Stores"] = Value
                    end
                })

                Main_Settings:AddToggle({
                    Name = "Performance Saver",
                    Flag = "Main/Farming/Main_Settings/Performance Saver",
                    Default = Config["Main Settings"]["Performance Saver"],
                    Callback = function(Value)
                        Config["Main Settings"]["Performance Saver"] = Value
                    end
                }):AddColorPicker({
                    Flag = "Main/Farming/Main_Settings/Performance Saver Color",
                    Default = Config["Main Settings"]["Performance Saver Color"],
                    Callback = function(Value) 
                        Config["Main Settings"]["Performance Saver Color"] = Value
                    end
                })

                Main_Settings:AddDropdown({
                    Name = "Money Break Method",
                    Flag = "Main/Farming/Main_Settings/Money Break Method",
                    Options = {
                        "Rejoin",
                        "Wait A Long Time",
                    },
                    Default = Config["Main Settings"]["Money Break Method"],
                    Callback = function(Value)
                        Config["Main Settings"]["Money Break Method"] = Value
                    end
                })
        
                Main_Settings:AddButton({
                    Name = "Join Console Servers",
                    Confirmation = true,
                    Callback = function()
                        South_Bronx:Join_Console_Servers(false)
                    end
                })

                if game.PlaceId == 15124180230 then
                    Main_Settings:AddButton({
                        Name = "Join New Console Server",
                        Confirmation = true,
                        Callback = function()
                            South_Bronx:Join_Console_Servers(true)
                        end
                    })
                end
            end

            task.wait(.05)

            do -- Goal Settings
                local Goal_Settings, Goal_Progress_Label, Target_Amount_Slider = Tabs.Main[1]:AddSection({
                    Name = "Goal Settings",
                    Description = "Settings for the goal system.",
                    Side = 1,
                    Fill = true,
                    Scrolling = false,
                })


                Goal_Progress_Label = Goal_Settings:AddLabel({
                    Name = "Goal Progress: (N/A)/(N/A)"
                })

                Goal_Settings:AddToggle({
                    Name = "Enabled",
                    Flag = "Main/Farming/Goal_Settings/Enabled",
                    Default = Config["Goal Settings"]["Enabled"],
                    Callback = function(Value)
                        Config["Goal Settings"]["Enabled"] = Value
                    end
                })

                Target_Amount_Slider = Goal_Settings:AddSlider({
                    Name = "Target Amount",
                    Flag = "Main/Farming/Goal_Settings/Target Amount Slider",
                    Suffix = " dollars",
                    Min = 0,
                    Max = 1750000,
                    Decimal = 1000,
                    Default = Config["Goal Settings"]["Target Amount"],
                    Callback = function(Value)
                        Config["Goal Settings"]["Target Amount"] = Value
                    end
                })

                Goal_Settings:AddInput({
                    Name = "Target Amount",
                    Flag = "Main/Farming/Goal_Settings/Target Amount Textbox",
                    Placeholder = "Target Amount",
                    Default = tostring(Config["Goal Settings"]["Target Amount"]),
                    Callback = function(Value)
                        Value = tonumber(Value)

                        if not Value then
                            return
                        end

                        Target_Amount_Slider.Set(Value)
                    end
                })

                table.insert(Threads, task.spawn(LPH_NO_VIRTUALIZE(function()
                    while task.wait() do
                        Goal_Progress_Label.Set(string.format("Goal Progress: ($%s)/($%s)", Comma_Value(Money()), Comma_Value(Config["Goal Settings"]["Target Amount"])))
                    end
                end)))
            end

            task.wait(.05)

            do -- Statistics
                local Statistics = Tabs.Main[1]:AddSection({
                    Name = "Statistics",
                    Description = "Statistics of the Multi Farm.",
                    Side = 2,
                    Fill = true,
                    Scrolling = false,
                })
                
                local Labels = {
                    ["Times Rejoined"] = {
                        Statistics:AddLabel({
                            Name = "🔁 | Times Rejoined : "
                        }),
                        "🔁 | Times Rejoined : "
                    },
                    ["Runtime"] = {
                        Statistics:AddLabel({
                            Name = "⏰ | Runtime : "
                        }),
                        "⏰ | Runtime : "
                    },
                    ["Cash Made"] = {
                        Statistics:AddLabel({
                            Name = "💸 | Cash Made : "
                        }),
                        "💸 | Cash Made : "
                    },
                    ["Casinos Robbed"] = {
                        Statistics:AddLabel({
                            Name = "♠️ | Casinos Robbed : "
                        }),
                        "♠️ | Casinos Robbed : "
                    },
                    ["Cars Robbed"] = {
                        Statistics:AddLabel({
                            Name = "🚗 | Cars Robbed : "
                        }),
                        "🚗 | Cars Robbed : "
                    },
                    ["Stores Robbed"] = {
                        Statistics:AddLabel({
                            Name = "🛒 | Stores Robbed : "
                        }),
                        "🛒 | Stores Robbed : "
                    },
                    ["Chips Fed"] = {
                        Statistics:AddLabel({
                            Name = "🍟 | Chips Fed : "
                        }),
                        "🍟 | Chips Fed : "
                    },
                    ["Cards Swiped"] = {
                        Statistics:AddLabel({
                            Name = "💳 | Cards Swiped: "
                        }),
                        "💳 | Cards Swiped: "
                    },
                    ["Marshmallows Sold"] = {
                        Statistics:AddLabel({
                            Name = "🍬 | Marshmallows Sold : "
                        }),
                        "🍬 | Marshmallows Sold : "
                    }
                }

                table.insert(Connections, RunService.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
                    pcall(function()
                        for Name, Table in next, Labels do
                            if Name == "Runtime" then
                                Table[1].Set(Table[2] .. Format_Time(Config.Statistics[Name]))
                            elseif Name == "Cash Made" then
                                Table[1].Set(Table[2] .. (function()
                                    if Config.Statistics[Name] >= 0 then
                                        return "$"
                                    else
                                        return "-$"
                                    end
                                end)() .. Comma_Value(math.abs(Config.Statistics[Name])))
                            else
                                Table[1].Set(Table[2] .. Config.Statistics[Name])
                            end
                        end
                    end)
                end)))
            end

            task.wait(.05)

            do -- Money Sender
                local Money_Sender, Money_Sender_Slider = Tabs.Main[1]:AddSection({
                    Name = "Money Sender",
                    Description = "Automatically send money to a target player.",
                    Side = 2,
                    Fill = true,
                    Scrolling = false,
                })
                
                Money_Sender:AddToggle({
                    Name = "Enabled",
                    Default = Config["Money Sender"]["Enabled"],
                    Flag = "Main/Farming/Goal_Settings/Enabled",
                    Callback = function(Value)
                        Config["Money Sender"]["Enabled"] = Value
                    end
                })

                Money_Sender:AddInput({
                    Name = "Target Username",
                    Flag = "Main/Farming/Money_Sender/Target Username Textbox",
                    Placeholder = "Target Username",
                    Default = tostring(Config["Money Sender"]["Target Username"]),
                    Callback = function(Value)
                        Config["Money Sender"]["Target Username"] = Value
                    end
                })

                Money_Sender_Slider = Money_Sender:AddSlider({
                    Name = "Send Amount",
                    Flag = "Main/Farming/Money_Sender/Send Amount Slider",
                    Suffix = " dollars",
                    Min = 0,
                    Max = 20000,
                    Decimal = 100,
                    Default = 20000 or Config["Money Sender"]["Send Amount"],
                    Callback = function(Value)
                        Config["Money Sender"]["Send Amount"] = Value
                    end
                })

                Money_Sender:AddInput({
                    Name = "Send Amount",
                    Flag = "Main/Farming/Money_Sender/Send Amount Textbox",
                    Placeholder = "Send Amount",
                    Default = "20000" or tostring(Config["Money Sender"]["Send Amount"]),
                    Callback = function(Value)
                        Value = tonumber(Value)

                        if not Value then
                            return
                        end

                        Money_Sender_Slider.Set(Value)
                    end
                })

                Money_Sender:AddButton({
                    Name = "Test Money Sender",
                    Callback = South_Bronx.Send_Money
                })
            end

            task.wait(.05)

            do -- Webhook Settings
                local Webhook_Settings = Tabs.Main[1]:AddSection({
                    Name = "Webhook Settings",
                    Description = "Settings for the webhook system.",
                    Side = 2,
                    Fill = true,
                    Scrolling = false,
                })
                
                Webhook_Settings:AddToggle({
                    Name = "Send Webhooks",
                    Flag = "Main/Farming/Webhook_Settings/Enabled",
                    Default = Config["Webhook Settings"]["Send Webhooks"],
                    Callback = function(Value)
                        Config["Webhook Settings"]["Send Webhooks"] = Value
                    end
                })

                Webhook_Settings:AddSlider({
                    Name = "Webhook Intervals",
                    Flag = "Main/Farming/Webhook_Settings/Webhook Intervals",
                    Suffix = "m",
                    Min = 1,
                    Max = 10,
                    Decimals = 1,
                    Default = Config["Webhook Settings"]["Webhook Intervals"],
                    Callback = function(Value)
                        Config["Webhook Settings"]["Webhook Intervals"] = Value
                    end
                })

                Webhook_Settings:AddInput({
                    Name = "Webhook URL",
                    Flag = "Main/Farming/Webhook_Settings/Webhook URL",
                    Placeholder = "Webhook URL",
                    Default = Config["Webhook Settings"]["Webhook URL"],
                    Callback = function(Value)
                        Config["Webhook Settings"]["Webhook URL"] = Value
                    end
                })

                Webhook_Settings:AddButton({
                    Name = "Send Test Webhook",
                    Callback = South_Bronx.Send_Statistics_Webhook
                })
            end

            task.wait(.05)
        end
    end

    Window:InitPanels()
    Window:ConnectGlobalChat()
end

South_Bronx:Play_Classic_Notification("discord.gg/sablee")

SableLibrary = Library
Script_Loaded = true
