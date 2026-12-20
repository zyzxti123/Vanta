--!strict

local Vanta = require(script.Parent.Vanta)

--#region Lifecycle
do
    local visible = true
    local state = Vanta.State("Feature", false)
    local calls = 0
    local disconnect = state:Subscribe(function(value: boolean): ()
        assert(value == state:Get())
        calls += 1
    end)
    assert(not state:Set(false))
    assert(state:Set(true) and calls == 1)
    disconnect()
    state:Set(false)
    assert(calls == 1 and Vanta.State("Feature", true) == state)

    local function draw(): ()
        Vanta.Window("Test", { Sidebar = false, Loading = false }, function(): ()
            if visible then
                Vanta.Toggle("Feature", { Text = "Enable Feature", State = state })
            end
            Vanta.Button("Persistent", { Text = "Persistent" })
        end)
    end

    local screen = Vanta.Start(draw, { Manual = true, Name = "VantaTests" })
    assert(screen.IgnoreGuiInset)
    Vanta.Step()
    local toggle = assert(screen:FindFirstChild("Toggle:Feature", true))
    local button = assert(screen:FindFirstChild("Button:Persistent", true))
    local count = #screen:GetDescendants()
    for _ = 1, 10 do
        Vanta.Step()
    end
    assert(#screen:GetDescendants() == count)
    assert(screen:FindFirstChild("Toggle:Feature", true) == toggle)
    visible = false
    Vanta.Step()
    assert(toggle.Parent == nil and screen:FindFirstChild("Button:Persistent", true) == button)
    state:Set(true)
    visible = true
    Vanta.Step()
    local replacement = assert(screen:FindFirstChild("Toggle:Feature", true))
    assert(replacement ~= toggle and state:Get())
    Vanta.Dialog({ Title = "Test", Fields = { { Text = "Name" } } })
    Vanta.Step()
    assert(screen:FindFirstChild("Blocker", true))
    Vanta.ClosePopup()
    Vanta.Step()
    assert(not screen:FindFirstChild("Blocker", true))
    Vanta.Shutdown()
    Vanta.Shutdown()
    assert(screen.Parent == nil and button.Parent == nil)
end
--#endregion

--#region Selection
do
    local selection = Vanta.State("Selection", "Two")

    local function draw(): ()
        Vanta.Window("Selection", { Sidebar = false, Transparency = 0.1 }, function(): ()
            Vanta.ListBox("Values", { Items = { "One", "Two", "Three", "Four" }, Height = 64, State = selection })
            Vanta.Dropdown("Tags", { Multi = true, Items = { "A", "B" }, Default = { "A", "B" } })
        end)
    end

    Vanta.Style({ Animate = false, Blur = 4 }, function(): ()
        local screen = Vanta.Start(draw, { Manual = true, Name = "VantaSelectionTests" })
        Vanta.Step()
        local list = assert(screen:FindFirstChild("ListBox:Values", true))
        local first = assert(list:FindFirstChild("Option:1")) :: TextButton
        local second = assert(list:FindFirstChild("Option:2")) :: TextButton
        local text = assert(first:FindFirstChild("Value")) :: TextLabel
        assert(text.TextXAlignment == Enum.TextXAlignment.Left)
        assert(first.Size.Y.Offset == 20 and first.BackgroundColor3 ~= second.BackgroundColor3)
        assert(screen:FindFirstChild("Chip2", true))
        local selectedColor = second.BackgroundColor3
        selection:Set("One")
        Vanta.Step()
        assert(first.BackgroundColor3 == selectedColor and second.BackgroundColor3 ~= selectedColor)
        local blur = assert(assert(workspace.CurrentCamera):FindFirstChild("VantaBlur"))
        Vanta.Shutdown()
        assert(blur.Parent == nil)
    end)
end
--#endregion

--#region Motion
do
    local open = Vanta.State("WindowVisibility", true)

    local function draw(): ()
        Vanta.Window("Motion", { State = open, Effects = true }, function(): ()
            Vanta.Tab("Page", {}, function(): ()
                Vanta.Button("Action", { Text = "Action" })
            end)
        end)
    end

    local screen = Vanta.Start(draw, { Manual = true, Name = "VantaMotionTests", IgnoreGuiInset = false })
    assert(not screen.IgnoreGuiInset)
    Vanta.Style({ Animate = false }, Vanta.Step)
    local window = assert(screen:FindFirstChild("Window:Motion", true)) :: Frame
    local shell = assert(window:FindFirstChild("Shell"))
    assert(shell:IsA("Frame") and window.Visible)
    open:Set(false)
    Vanta.Style({ Animate = true, Closing = 2 }, Vanta.Step)
    assert(window.Visible and not window.Interactable)
    assert(screen:FindFirstChild("Shell", true) == shell)
    open:Set(true)
    Vanta.Style({ Animate = false }, Vanta.Step)
    assert(window.Interactable and shell.Parent == window)
    assert(not window:FindFirstChild("WindowFade"))
    open:Set(false)
    Vanta.Style({ Animate = false }, Vanta.Step)
    assert(not window.Visible and shell.Parent == nil)
    Vanta.Shutdown()
end
--#endregion

--#region Component Styles
do
    Vanta.Style({ Animate = false, NotificationPosition = "TopLeft", Accent = Color3.fromHex("00FFCC") }, function(): ()
        local danger = true

        local function draw(): ()
            Vanta.Window("Styles", {}, function(): ()
                Vanta.Section("Group", { Danger = danger, Collapsible = true }, function(): ()
                    Vanta.Label("Warning", {})
                end)
                Vanta.Label("Normal", {})
            end)
        end

        local screen = Vanta.Start(draw, { Manual = true, Name = "VantaStyleTests" })
        Vanta.Notify({ Title = "Default", Danger = true })
        Vanta.Notify({ Title = "Override", Position = "BottomRight" })
        Vanta.Step()
        local first = assert(screen:FindFirstChild("Stack1", true)) :: Frame
        local second = assert(screen:FindFirstChild("Stack2", true)) :: Frame
        assert(first.Position.X.Scale == 0 and first.Position.Y.Scale == 0)
        assert(second.Position.X.Scale == 1 and second.Position.Y.Scale == 1)
        local warning = assert(screen:FindFirstChild("Label:Warning", true))
        local normal = assert(screen:FindFirstChild("Label:Normal", true))
        local tinted = assert(warning:FindFirstChild("Text")) :: TextLabel
        local plain = assert(normal:FindFirstChild("Text")) :: TextLabel
        assert(tinted.TextColor3.R > tinted.TextColor3.G and tinted.TextColor3 ~= plain.TextColor3)
        danger = false
        Vanta.Step()
        assert(tinted.TextColor3 == plain.TextColor3)
        Vanta.Shutdown()
    end)
end
--#endregion

--#region Profiles
do
    local config = Vanta.Config
    local function draw(): ()
        Vanta.Watermark("Test", { Title = "Vanta", Position = "BottomLeft" })
        Vanta.Window("Profile", { Font = Enum.Font.Code }, function(): ()
            Vanta.Label("Sample", { Text = "Sample" })
            Vanta.Toggle("Active", { State = Vanta.State("Enabled", true), Flag = "enabled" })
            Vanta.Slider("Amount", { Default = 5, Min = 0, Max = 10, Flag = "amount" })
            Vanta.RangeSlider("Range", { Default = { 12, 35 }, Flag = "range" })
            Vanta.ColorPicker("Color", { Default = Color3.fromHex("B47085"), Alpha = Vanta.State("Alpha", 0.4) })
            Vanta.Keybind("Key", { State = Vanta.State("Binding", Enum.KeyCode.H) })
            Vanta.Dropdown("Items", { Multi = true, Items = { "A", "B" }, Default = { "B" } })
            Vanta.Input("Private", { Save = false, Default = "ExcludedText" })
            Vanta.ConfigSection("Manager")
        end)
    end

    local options = { Manual = true, MemoryOnly = true, GameName = "Vanta Tests", Autoload = true }
    local screen = Vanta.Start(draw, options)
    Vanta.Step()
    local label = assert(screen:FindFirstChild("Label:Sample", true))
    local caption = assert(label:FindFirstChild("Text")) :: TextLabel
    assert(caption.FontFace == Font.fromEnum(Enum.Font.Code))
    assert(screen:FindFirstChild("Watermark:Test", true))
    assert(not config.Persistent and not config.Save("../unsafe"))
    assert(not config.Export():find("ExcludedText", 1, true))
    assert(config.Save("Test"))
    assert(not config.Save("Test"))
    local enabled = Vanta.State("Enabled", true)
    enabled:Set(false)
    assert(config.Save("Test", true))
    enabled:Set(true)
    Vanta.State("Alpha", 1):Set(1)
    Vanta.State("Binding", Enum.KeyCode.H):Set(Enum.KeyCode.C)
    assert(config.Load("Test"))
    assert(not enabled:Get() and Vanta.State("Alpha", 1):Get() == 0.4)
    assert(Vanta.State("Binding", Enum.KeyCode.H):Get() == Enum.KeyCode.H)
    assert(not config.Import('{"Version":1,"Values":{"enabled":true,"range":[8,1]}}'))
    assert(not enabled:Get())
    assert(config.SetAutoload("Test"))
    Vanta.Start(draw, options)
    Vanta.Step()
    assert(not Vanta.State("Enabled", true):Get())
    assert(config.Delete("Test") and config.Autoload == "" and #config.Names == 0)
    Vanta.Shutdown()
end
--#endregion

--#region Window Layout
do
    local open = Vanta.State("WindowOpen", true)
    local header = true
    local logo: string | boolean = "star"
    local function draw(): ()
        Vanta.Window("Layout", {
            State = open,
            Title = "Vanta",
            Subtitle = "A Long Game Name With Several Words",
            SidebarWidth = 136,
            Header = header,
            Logo = logo,
        }, function(): ()
            Vanta.Watermark("Nested", {})
            Vanta.Section("List", { Scroll = "Vertical", ScrollHeight = 70 }, function(): ()
                Vanta.Label("Wrapped", { Text = string.rep("Example ", 20), Wrap = true, Width = 120 })
            end)
            Vanta.Section("Gallery", { Scroll = "Horizontal", Height = 66, ItemWidth = 130, Collapsible = false }, function(): ()
                for i = 1, 5 do
                    Vanta.Label(tostring(i), {})
                end
            end)
        end)
    end

    Vanta.Style({ Animate = false }, function(): ()
        local screen = Vanta.Start(draw, { Manual = true, Name = "VantaLayoutTests" })
        Vanta.Step()
        Vanta.Step()
        local title = assert(screen:FindFirstChild("Title", true))
        local subtitle = assert(title:FindFirstChild("Subtitle")) :: TextLabel
        assert(subtitle.TextFits and subtitle.AbsoluteSize.Y > 17)
        local list = assert(screen:FindFirstChild("Section:List", true))
        local gallery = assert(screen:FindFirstChild("Section:Gallery", true))
        assert(list:FindFirstChild("Reveal") and not gallery:FindFirstChild("Reveal"))
        assert(title:FindFirstChild("Divider"))
        local vertical = assert(list:FindFirstChild("ScrollBody", true)) :: ScrollingFrame
        local horizontal = assert(gallery:FindFirstChild("ScrollBody")) :: ScrollingFrame
        assert(vertical.ScrollingDirection == Enum.ScrollingDirection.Y and vertical.Size.Y.Offset == 70)
        assert(horizontal.ScrollingDirection == Enum.ScrollingDirection.X and horizontal.Size.Y.Offset == 66)
        logo = false
        Vanta.Step()
        assert(not title:FindFirstChild("Logo") and title:FindFirstChild("Name"))
        header = false
        Vanta.Step()
        assert(not title.Parent)
        local mark = assert(screen:FindFirstChild("Watermark:Nested", true))
        open:Set(false)
        Vanta.Step()
        assert(mark:IsDescendantOf(screen))
        screen.Enabled = false
        Vanta.Step()
        local hud = assert(mark:FindFirstAncestorOfClass("ScreenGui")) :: ScreenGui
        assert(hud ~= screen and hud.Enabled)
        screen.Enabled = true
        Vanta.Step()
        assert(mark:IsDescendantOf(screen) and not hud.Parent)
        Vanta.Shutdown()
        assert(not mark.Parent)
    end)
end
--#endregion

--#region Account Autoload
do
    local config = Vanta.Config
    local player = game:GetService("Players").LocalPlayer
    local options = { Manual = true, MemoryOnly = true, GameName = "Vanta Accounts", Autoload = true }
    local function expectProfile(name: string, mode: string): ()
        assert(config.Autoload == name and config.AutoloadMode == mode)
    end
    local function draw(): ()
        Vanta.Window("Accounts", { Loading = false }, function(): ()
            Vanta.Toggle("Option", { State = Vanta.State("AccountValue", false) })
        end)
    end
    Vanta.Start(draw, options)
    Vanta.Step()
    assert(config.Save("Base") and config.SetAutoload("Base"))
    expectProfile("Base", "Global")
    assert(config.Save("Shared", false, "DisplayName"))
    expectProfile("Shared", "DisplayName")
    assert(config.Save("First", false, "Username", "@" .. player.Name:upper()))
    expectProfile("First", "Username")
    assert(config.GetAutoload("Username") == "First")
    assert(config.SetAutoload("Shared", "Username", "OtherTestUser2"))
    assert(config.SetAutoload("Base", "Username", "OtherTestUser3"))
    assert(config.SetAutoload("Base", "UserId", player.UserId))
    assert(not config.Save("First", true, "UserId", "abc"))
    assert(not config.SetAutoload("Missing", "Username"))
    expectProfile("Base", "UserId")
    Vanta.State("AccountValue", false):Set(true)
    assert(config.Save("First", true, "UserId"))
    expectProfile("First", "UserId")
    assert(#config.Names == 3)
    assert(config.Save("First", true) and config.GetAutoload("UserId") == "First")
    Vanta.Start(draw, options)
    Vanta.Step()
    assert(Vanta.State("AccountValue", false):Get())
    assert(config.SetAutoload(nil, "UserId"))
    expectProfile("First", "Username")
    assert(config.Delete("First"))
    expectProfile("Shared", "DisplayName")
    assert(config.GetAutoload("Username", "OtherTestUser2") == "Shared")
    assert(config.GetAutoload("Username", "OtherTestUser3") == "Base")
    assert(config.Delete("Shared"))
    expectProfile("Base", "Global")
    assert(config.GetAutoload("Username", "OtherTestUser2") == "")
    assert(config.SetAutoload())
    expectProfile("", "")
    assert(config.GetAutoload("Username", "OtherTestUser3") == "Base")
    assert(config.Delete("Base") and #config.Names == 0)
    Vanta.Shutdown()
end
--#endregion

--#region Loading
do
    local function drawDefaults(): ()
        Vanta.Window("Default", { Subtitle = "Game Name" }, function(): () end)
        Vanta.Window("Plain", { Loading = false, Effects = false }, function(): () end)
    end

    Vanta.Style({ Animate = true }, function(): ()
        local screen = Vanta.Start(drawDefaults, { Manual = true, Name = "VantaDefaultTests" })
        Vanta.Step()
        local main = assert(screen:FindFirstChild("Window:Default", true))
        local plain = assert(screen:FindFirstChild("Window:Plain", true))
        assert(main:FindFirstChild("Loading") and main:FindFirstChild("Wave6", true))
        local intro = assert(main:FindFirstChild("Loading"))
        local greeting = intro:FindFirstChild("Welcome", true) :: TextLabel
        assert(greeting.Text == "Welcome to Vanta")
        assert(not intro:FindFirstChild("Percent", true) and not intro:FindFirstChild("Track", true))
        local bolt = assert(main:FindFirstChild("Bolt", true))
        local arc = assert(bolt:FindFirstChild("Arc5")) :: Path2D
        local count = #arc:GetControlPoints()
        assert(count >= 8 and count <= 12 and bolt:FindFirstChild("Fork2"))
        assert(not plain:FindFirstChild("Loading") and not plain:FindFirstChild("Sweep", true))
        Vanta.Shutdown()
    end)

    local loader = Vanta.CreateLoading({ TotalSteps = 5, CurrentStep = 2, WelcomeText = "Welcome back" })
    assert(loader.Progress == 0.4)
    loader:SetTotalSteps(8)
    assert(loader.Progress == 0.25)
    loader:SetCurrentStep(6)
    assert(loader.Progress == 0.75)
    loader:SetMessage("Preparing Interface")
    loader:SetDescription("Loading icons")
    loader:SetProgress(42)
    assert(loader.Progress == 0.42 and loader.Status == "Preparing Interface" and loader.Description == "Loading icons")
    loader:Finish()
    assert(loader.Progress == 1)

    Vanta.Style({ Animate = true }, function(): ()
        local screen = Vanta.Start(function(): ()
            Vanta.Window("Greeting", { Loading = loader }, function(): () end)
        end, { Manual = true })
        Vanta.Step()
        local greeting = screen:FindFirstChild("Welcome", true) :: TextLabel
        assert(greeting.Text == "Welcome back" and not screen:FindFirstChild("Percent", true))
        Vanta.Shutdown()
    end)

    local progress = 0.42
    local requested = true
    local enabled = Vanta.State("LaunchEnabled", false)
    local function draw(): ()
        Vanta.Window("Launch", {
            Visible = requested,
            Loading = { Progress = progress, Status = "Preparing Assets" },
            Effects = true,
            WaveCount = 2,
        }, function(): ()
            Vanta.Keybind("Shortcut", { Default = Enum.KeyCode.H, Toggle = enabled })
        end)
    end

    Vanta.Style({ Animate = false }, function(): ()
        local screen = Vanta.Start(draw, { Manual = true, Name = "VantaLoadingTests" })
        Vanta.Step()
        local window = assert(screen:FindFirstChild("Window:Launch", true)) :: Frame
        local card = assert(window:FindFirstChild("Loading"))
        local percent = assert(card:FindFirstChild("Percent", true)) :: TextLabel
        local shell = assert(window:FindFirstChild("Shell", true)) :: Frame
        assert(percent.Text == "42%" and not window.Interactable and not shell.Visible)
        assert(card:FindFirstChild("Track", true) and not card:FindFirstChild("Welcome", true))
        local sweep = assert(shell:FindFirstChild("Sweep", true))
        assert(sweep:FindFirstChild("Wave2") and not sweep:FindFirstChild("Wave3"))
        requested = false
        Vanta.Step()
        assert(window.Visible and card.Parent == window and window:FindFirstChild("Keybind:Shortcut", true))
        assert(Vanta.IsWindowVisible("Launch") and not window.Interactable)
        progress = 1
        Vanta.Step()
        assert(window.Interactable and shell.Visible and not card.Parent and not window:FindFirstChild("Backdrop"))
        Vanta.Step()
        assert(not window.Visible and not Vanta.IsWindowVisible("Launch"))
        requested = true
        progress = 0
        Vanta.Step()
        assert(not window:FindFirstChild("Loading"))
        Vanta.Shutdown()
    end)
end
--#endregion

--#region Embedded Components
do
    local source = Instance.new("Part")
    local visible = true
    local mounts, releases, updates = 0, 0, 0
    local revision = 0
    local function mount(frame: Frame): () -> ()
        mounts += 1
        Instance.new("Frame", frame)
        return function(): ()
            releases += 1
        end
    end

    local function draw(): ()
        Vanta.Window("Embedded", { Loading = false }, function(): ()
            if visible then
                Vanta.Custom("Panel", { Mount = mount }, function(): ()
                    updates += 1
                end)
                Vanta.Viewport("Part", { Model = source, Revision = revision })
            end
        end)
    end

    local screen = Vanta.Start(draw, { Manual = true })
    Vanta.Step()
    local view = assert(screen:FindFirstChild("Viewport:Part", true)) :: ViewportFrame
    local world = assert(view:FindFirstChild("World"))
    local clone = assert(world:FindFirstChild("Part"))
    Vanta.Step()
    assert(mounts == 1 and updates == 2 and releases == 0)
    assert(view.CurrentCamera and clone.Parent == world and clone ~= source and not source.Parent)
    revision += 1
    Vanta.Step()
    assert(not clone.Parent and #world:GetChildren() == 1)
    visible = false
    Vanta.Step()
    assert(releases == 1 and not view.Parent)
    visible = true
    Vanta.Step()
    Vanta.Shutdown()
    assert(mounts == 2 and releases == 2)
    source:Destroy()
end
--#endregion

--#region Floating Menus
do
    local open = Vanta.State("MainOpen", true)
    local shown = true
    local function draw(): ()
        Vanta.Window("Main", { State = open, Loading = false }, function(): () end)
        Vanta.FloatingMenu("Linked", {}, function(): () end)
        Vanta.FloatingMenu("Tools", { AlwaysVisible = true, Visible = shown }, function(): ()
            Vanta.Label("Text", { Text = "Quick Controls" })
        end)
    end

    local screen = Vanta.Start(draw, { Manual = true })
    Vanta.Step()
    local panel = assert(screen:FindFirstChild("Float:Tools", true))
    assert(Vanta.IsWindowVisible("Main") and screen:FindFirstChild("Float:Linked", true))
    open:Set(false)
    Vanta.Step()
    assert(not Vanta.IsWindowVisible("Main") and not screen:FindFirstChild("Float:Linked", true))
    assert(panel:IsDescendantOf(screen))
    open:Set(true)
    screen.Enabled = false
    Vanta.Step()
    local host = assert(panel:FindFirstAncestorOfClass("ScreenGui"))
    assert(host ~= screen and not Vanta.IsWindowVisible("Main"))
    screen.Enabled = true
    Vanta.Step()
    assert(panel:IsDescendantOf(screen) and not host.Parent and Vanta.IsWindowVisible("Main"))
    shown = false
    Vanta.Step()
    assert(not panel.Parent)
    Vanta.Shutdown()
    assert(not Vanta.IsWindowVisible("Main"))
end
--#endregion

--#region Scroll Restoration and Button Locks
do
    local visible = true
    local timer = 30
    local function draw(): ()
        Vanta.Window("Restore", { Visible = visible, Loading = false, Size = Vector2.new(520, 360) }, function(): ()
            Vanta.Button("Timed", { Text = "Apply", Timer = timer, DoubleClick = true })
            Vanta.Button("Locked", { Text = "Locked", Disabled = true, Timer = timer })
            Vanta.Scroll("Items", { Height = 90 }, function(): ()
                for index = 1, 16 do
                    Vanta.Label(tostring(index), { Text = "Item" })
                end
            end)
            for index = 1, 16 do
                Vanta.Label(tostring(index), { Text = "Row" })
            end
        end)
    end

    local screen = Vanta.Start(draw, { Manual = true })
    Vanta.Style({ Animate = false }, function(): ()
        Vanta.Step()
        local button = screen:FindFirstChild("Button:Timed", true) :: TextButton
        assert(not button.Interactable)
        timer = 0
        Vanta.Step()
        local locked = screen:FindFirstChild("Button:Locked", true) :: TextButton
        assert(button.Interactable and not locked.Interactable)
        local inner = screen:FindFirstChild("Scroll:Items", true) :: ScrollingFrame
        local outer = inner:FindFirstAncestorOfClass("ScrollingFrame") :: ScrollingFrame
        inner.CanvasPosition = Vector2.new(0, 60)
        outer.CanvasPosition = Vector2.new(0, 120)
        visible = false
        Vanta.Step()
        assert(not inner.Parent)
        visible = true
        Vanta.Step()
        Vanta.Step()
        local restored = screen:FindFirstChild("Scroll:Items", true) :: ScrollingFrame
        local page = restored:FindFirstAncestorOfClass("ScrollingFrame") :: ScrollingFrame
        assert(restored.CanvasPosition.Y == 60 and page.CanvasPosition.Y == 120)
    end)
    Vanta.Shutdown()
end
--#endregion

--#region Diagnostics
do
    local log = Vanta.CreateConsole(2)
    log:Write("First")
    log:Write("Second", "Warning")
    log:Write("Third", "Success")
    assert(#log.Entries == 2 and log.Entries[1].Text == "Second")
    local samples = { 4, 4, 4 }
    local width, errors, revision = 640, 0, 0
    local compact, healthy = false, false
    local value = Vanta.State("Reading", -1.25)
    local function draw(): ()
        Vanta.Window("Diagnostics", { Loading = false }, function(): ()
            Vanta.Responsive("Panels", { Width = width }, function(small: boolean): ()
                compact = small
                Vanta.Graph("Series", { Values = samples, Capacity = 2 })
                Vanta.Console("Log", { Log = log })
            end)
            healthy = Vanta.ErrorBoundary("Panel", {
                ResetKey = revision,
                OnError = function(): ()
                    errors += 1
                end,
            }, function(): ()
                Vanta.Section("Nested", {}, function(): ()
                    Vanta.Button("Partial", {})
                    if revision == 0 then
                        error("Test failure")
                    end
                end)
            end)
            Vanta.AnimatedNumber("Reading", { State = value, From = 0, Decimals = 2, Suffix = " ms" })
        end)
    end

    local screen = Vanta.Start(draw, { Manual = true })
    Vanta.Style({ Animate = false }, function(): ()
        Vanta.Step()
        Vanta.Step()
        assert(not compact and not healthy and errors == 1)
        assert(screen:FindFirstChild("Button:Retry", true) and not screen:FindFirstChild("Button:Partial", true))
        local graph = assert(screen:FindFirstChild("Graph:Series", true))
        local line = graph:FindFirstChild("Line", true) :: Path2D
        assert(#line:GetControlPoints() == 2)
        local number = assert(screen:FindFirstChild("AnimatedNumber:Reading", true))
        local label = number:FindFirstChild("Number") :: TextLabel
        local initial = label.Text
        assert(initial == "-1.25 ms")
        table.clear(samples)
        log:Clear()
        width, revision = 240, 1
        value:Set(3)
        Vanta.Step()
        Vanta.Step()
        assert(compact and healthy and errors == 1 and #log.Entries == 0)
        assert(label.Text == "3.00 ms" and not line.Parent)
        assert(not screen:FindFirstChild("Button:Retry", true) and screen:FindFirstChild("Button:Partial", true))
        samples = { 2, 8 }
        Vanta.Step()
        assert(graph:FindFirstChild("Line", true))
    end)
    Vanta.Shutdown()
end
--#endregion

--#region Subscription Timing
do
    Vanta.Start(function(): () end, { Manual = true, MemoryOnly = true })
    local value = Vanta.State("Timing", 0)
    local settled: { number } = {}
    local limited: { number } = {}
    local cancelled: { number } = {}
    value:Subscribe(function(current: number): ()
        table.insert(settled, current)
    end, { Debounce = 0.1 })
    value:Subscribe(function(current: number): ()
        table.insert(limited, current)
    end, { Throttle = 0.1 })
    local stop = value:Subscribe(function(current: number): ()
        table.insert(cancelled, current)
    end, { Debounce = 0.1 })
    value:Set(1)
    value:Set(2)
    value:Set(3)
    stop()
    task.wait(0.25)
    assert(#settled == 1 and settled[1] == 3)
    assert(#limited == 2 and limited[1] == 1 and limited[2] == 3)
    assert(#cancelled == 0)
    value:Set(4)
    Vanta.Shutdown()
    task.wait(0.2)
    assert(#settled == 1)
end
--#endregion

--#region Conditions and Lifecycle
do
    local ready, unloaded, loaded, themes = 0, 0, 0, 0
    local visibility: { boolean } = {}
    local visible = true
    local editing = Vanta.State("Editing", false)
    local selected = Vanta.State("TreeSelection", "child")
    local items = {
        { Id = "parent", Open = true, Children = { { Id = "child", Text = "Child" } } },
    }
    Vanta.OnReady(function(): ()
        ready += 1
    end)
    Vanta.OnUnload(function(): ()
        unloaded += 1
    end)
    Vanta.OnConfigLoaded(function(name: string): ()
        if name == "TreeTest" then
            loaded += 1
        end
    end)
    Vanta.OnVisibilityChanged(function(value: boolean, id: string): ()
        if id == "Hooks" then
            table.insert(visibility, value)
        end
    end)
    local disconnect = Vanta.OnThemeChanged(function(): ()
        themes += 1
    end)
    local function draw(): ()
        Vanta.Window("Hooks", { Visible = visible, Loading = false }, function(): ()
            Vanta.Toggle("Editing", { Flag = "enabled", Save = false, State = editing, Description = "Allow edits" })
            Vanta.TreeView("Items", { Items = items, State = selected, DisabledWhen = { enabled = false } })
            Vanta.Section("Details", { VisibleWhen = editing }, function(): ()
                Vanta.Button("Remove", {
                    Text = "Remove",
                    DangerWhen = function(): boolean
                        return selected:Get() == "child"
                    end,
                })
            end)
        end)
    end
    local screen = Vanta.Start(draw, { Manual = true, MemoryOnly = true, GameName = "TreeTests" })
    Vanta.Style({ Animate = false }, function(): ()
        Vanta.SetTheme({ Glow = 0.123 })
        Vanta.SetTheme({ Glow = 0.123 })
        disconnect()
        Vanta.SetTheme({ Glow = 0.124 })
        Vanta.Step()
        Vanta.Step()
        assert(themes == 1 and ready == 1 and #visibility == 0)
        local tree = screen:FindFirstChild("TreeView:Items", true) :: ScrollingFrame
        assert(not tree.Interactable and tree:FindFirstChild("Row:child"))
        assert(not screen:FindFirstChild("Section:Details", true))
        editing:Set(true)
        Vanta.Step()
        assert(tree.Interactable and screen:FindFirstChild("Button:Remove", true))
        assert(Vanta.Config.Save("TreeTest"))
        selected:Set("parent")
        assert(Vanta.Config.Load("TreeTest") and selected:Get() == "child" and loaded == 1)
        assert(not Vanta.Config.Load("Missing") and loaded == 1)
        visible = false
        Vanta.Step()
        visible = true
        Vanta.Step()
        local changes = table.clone(visibility)
        assert(#changes == 2 and changes[1] == false and changes[2] == true)
        assert(Vanta.Config.Delete("TreeTest"))
    end)
    Vanta.Shutdown()
    Vanta.Shutdown()
    assert(unloaded == 1)
end
--#endregion

return true
