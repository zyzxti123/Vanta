--!strict

local Vanta = require(script.Parent.Vanta)
local Preview = {}

--#region Showcase
do
    function Preview.Home(): ()
        Vanta.Banner("Hero", {
            Text = "Welcome to <b>Vanta</b>",
            Description = "Immediate-mode UI framework",
            Emblem = true,
            Animated = true,
            Height = 92,
        })
        local speed = Vanta.State("Speed", 1.5)
        Vanta.Row("Controls", 3, function(): ()
            Vanta.Section("Toggles", { Text = "Toggles", Icon = "settings", Gap = 11 }, function(): ()
                Vanta.Toggle("Sync", { Text = "Enable Sync", Default = true, Tooltip = "Keep both windows in sync" })
                Vanta.Toggle("Hints", { Text = "Enable Hints" })
                Vanta.Toggle("Snap", { Text = "Enable Snapping" })
            end)

            Vanta.Section("Sliders", { Text = "Sliders", Icon = "sliders", Gap = 11 }, function(): ()
                Vanta.Slider("Speed", { Text = "Speed", Min = 0, Max = 3, Step = 0.1, Suffix = "x", State = speed })
                Vanta.Slider("Scale", { Text = "Scale", Min = 0, Max = 32, Default = 16 })
            end)

            Vanta.Section("Dropdowns", { Text = "Dropdown", Icon = "chevron-down" }, function(): ()
                Vanta.Spacer("Top", 4)
                Vanta.Label("Method", { Text = "Method" })
                Vanta.Dropdown("Mode", { Text = "Mode", Default = "Nearest", Items = { "Nearest", "First", "Last" } })
                Vanta.Spacer("Bottom", 12)
            end)
        end, { Weights = { 32, 36, 28 }, Gap = 14 })
        Vanta.Row("Fields", 4, function(): ()
            Vanta.Section("Buttons", { Text = "Buttons", Icon = "mouse-pointer", Gap = 7 }, function(): ()
                if Vanta.Button("Primary", { Text = "Primary", Icon = "play", Primary = true }).Clicked then
                    Vanta.Notify({ Type = "Success", Title = "Ready", Description = "Your preview is running." })
                end
                if Vanta.Button("Secondary", { Text = "Secondary" }).Clicked then
                    Vanta.State("Aux", false):Set(true)
                end
                if Vanta.Button("Reset", { Text = "Reset", Icon = "trash-2", Danger = true }).Clicked then
                    speed:Set(1.5)
                end
            end)

            Vanta.Section("Inputs", { Text = "Inputs", Icon = "type", Gap = 8 }, function(): ()
                Vanta.Input("Name", { Text = "Name", Placeholder = "Enter text..." })
                Vanta.Input("Amount", { Text = "Amount", Numeric = true, Default = 100, Min = 0 })
                Vanta.Keybind("Key", { Text = "Keybind", Default = Enum.KeyCode.F })
            end)

            Vanta.Section("Selectors", { Text = "Selectors", Icon = "circle-dot", Gap = 16 }, function(): ()
                for _, item in { "A", "B", "C" } do
                    Vanta.Radio(item, { Text = "Option " .. item, State = Vanta.State("Choice", "A"), Value = item })
                end
            end)

            Vanta.Section("Checks", { Text = "Checkboxes", Icon = "check-square", Gap = 16 }, function(): ()
                for _, item in { "A", "B", "C" } do
                    Vanta.Checkbox(item, { Text = "Option " .. item, Default = item == "B" })
                end
            end)
        end, { Weights = { 26, 29, 21, 21 }, Gap = 14 })
        Vanta.Row("Data", 4, function(): ()
            Vanta.Section("Multi", { Text = "Multi-Select", Icon = "copy", PaddingY = 6 }, function(): ()
                Vanta.Spacer("Top", 6)
                Vanta.Dropdown("Layers", {
                    Text = "Layers",
                    Multi = true,
                    Searchable = true,
                    Default = { "A", "B", "C" },
                    Items = {
                        "A",
                        "B",
                        "C",
                        "D",
                    },
                })
                Vanta.Spacer("Bottom", 7)
            end)

            Vanta.Section("List", { Text = "List Box", Icon = "list", PaddingY = 6 }, function(): ()
                Vanta.ListBox("Items", {
                    Height = 64,
                    Items = { "Option 1", "Option 2", "Option 3", "Option 4", "Option 5", "Option 6" },
                    Default = "Option 2",
                })
            end)

            Vanta.Section("Progress", { Text = "Progress", Icon = "bar-chart", PaddingY = 6 }, function(): ()
                Vanta.Spacer("Top", 10)
                Vanta.Progress("Load", { Value = math.round(speed:Get() / 3 * 100), Suffix = "%" })
                Vanta.Spacer("Bottom", 9)
            end)

            Vanta.Section("Divider", { Text = "Separator", Icon = "minus", PaddingY = 6 }, function(): ()
                Vanta.Spacer("Top", 22)
                Vanta.Separator("Line")
                Vanta.Spacer("Bottom", 21)
            end)
        end, { Weights = { 28, 24, 24, 20 }, Gap = 14 })
        Vanta.Section("Tabs", { Text = "Tab System (Preview)", Icon = "folder", PaddingY = 9 }, function(): ()
            Vanta.Segmented("Segments", {
                Text = "Segments",
                Items = { "Main", "Design", "Stats", "Settings" },
                Icons = { "home", "feather", "bar-chart", "settings" },
            })
        end)
    end

    function Preview.Components(): ()
        Vanta.Section("Shortcuts", { Text = "Shortcuts", Icon = "keyboard", Collapsible = true }, function(): ()
            local enabled = Vanta.State("PreviewHints", true)
            local key = Vanta.State("HintsKey", Enum.KeyCode.H)
            local width = math.max(34, #key:Get().Name * 8 + 16)
            Vanta.Row("Hints", 2, function(): ()
                Vanta.Toggle("Enabled", {
                    Text = "Enable Hints",
                    State = enabled,
                    Width = UDim.new(1, -width - 10),
                    Height = 28,
                })
                Vanta.Keybind("Shortcut", { State = key, Toggle = enabled, Width = width })
            end, { Gap = 10 })
            if enabled:Get() then
                Vanta.Description("Hint", "Press " .. key:Get().Name .. " to toggle hints. Click the key to change it.")
            end
        end)

        Vanta.Row("Options", 2, function(): ()
            Vanta.Section("Color", { Text = "Color Picker", Icon = "pipette" }, function(): ()
                Vanta.ColorPicker("Tint", {
                    Text = "Accent Color",
                    State = Vanta.State("Accent", Color3.fromHex("EEEEF0")),
                    Alpha = Vanta.State("Alpha", 1),
                    Default = Color3.fromHex("EEEEF0"),
                })
                Vanta.RangeSlider("Range", { Text = "Range", Default = { 18, 74 } })
            end)

            Vanta.Section("States", { Text = "Status", Icon = "activity" }, function(): ()
                Vanta.Status("Running", { Text = "Connected" })
                Vanta.Badge("Beta", { Text = "Preview Build", Icon = "layers" })
                Vanta.Spinner("Loader")
            end)
        end)

        Vanta.Section("Danger", {
            Text = "Danger Zone",
            Icon = "alert-triangle",
            Danger = true,
            Collapsible = true,
        }, function(): ()
            local unlocked = Vanta.Toggle("Unlock", { Text = "Enable Reset" })
            Vanta.Row("Actions", 2, function(): ()
                local target = Vanta.Dropdown("Target", { Items = { "Speed", "Accent Color" }, Default = "Speed" })
                local reset = Vanta.Button("Reset", {
                    Text = "Reset Selection",
                    Icon = "rotate-ccw",
                    Disabled = not unlocked.Value,
                })
                if reset.Clicked then
                    if target.Value == "Speed" then
                        Vanta.State("Speed", 1.5):Set(1.5)
                    else
                        Vanta.State("Accent", Vanta.DefaultTheme.Accent):Set(Vanta.DefaultTheme.Accent)
                    end
                    Vanta.Notify({ Title = "Reset Complete", Description = target.Value, Icon = "rotate-ccw" })
                end
            end)
        end)
    end

    function Preview.Content(): ()
        Vanta.Section("Typography", { Text = "Typography", Icon = "type", Collapsible = true }, function(): ()
            Vanta.Label("Text", {
                Text = "A label can wrap onto multiple lines and grow with its text.",
                Width = 260,
                Wrap = true,
            })
            Vanta.Label("Rich", { Text = "<b>Vanta</b>  <i>Rich Text</i>", Rich = true })
            Vanta.Description("Hint", "Resize the window or collapse this section to explore the layout.")
            Vanta.Code("Example", 'Vanta.Button("Save", { Text = "Save" })')
            Vanta.Spacer("Space", 5)
            Vanta.Row("Images", 3, function(): ()
                Vanta.Icon("Icon", { Icon = "feather", Height = 34 })
                Vanta.Image("Image", { Icon = 6031094678, Height = 34 })
                if Vanta.IconButton("Favorite", { Icon = "star", Tooltip = "Add to Favorites" }).Clicked then
                    Vanta.Notify({ Title = "Added to Favorites" })
                end
            end)
        end)

        Vanta.Row("ScrollExamples", 2, function(): ()
            Vanta.Section("List", {
                Text = "Vertical Scroll",
                Icon = "list",
                Scroll = "Vertical",
                ScrollHeight = 114,
                Collapsible = true,
            }, function(): ()
                for index = 1, 8 do
                    Vanta.Toggle(tostring(index), { Text = `Enable Option {index}` })
                end
            end)

            Vanta.Section("Gallery", {
                Text = "Horizontal Scroll",
                Icon = "gallery-horizontal",
                Scroll = "Horizontal",
                ItemWidth = 100,
                ScrollHeight = 114,
                Collapsible = true,
            }, function(): ()
                for _, icon in { "moon", "sun", "cloud", "snowflake", "wind", "star" } do
                    Vanta.Stack(icon, { Gap = 7 }, function(): ()
                        Vanta.Icon("Symbol", { Icon = icon, Height = 44 })
                        Vanta.Label("Name", { Text = icon, Align = Enum.TextXAlignment.Center })
                    end)
                end
            end)
        end)

        Vanta.Tree("Tree", { Text = "Data Table" }, function(): ()
            Vanta.Table("Values", { { "Token", "Value" }, { "Window", "#0D0D0F" }, { "Section", "#141416" } })
        end)

        Vanta.Accordion("Details", {
            {
                Text = "Notes",
                Body = function(): ()
                    Vanta.Input("Notes", { Multiline = true, Placeholder = "Write a note..." })
                end,
            },
            {
                Text = "Scrollable List",
                Body = function(): ()
                    local search = Vanta.Search("Search", { Placeholder = "Filter Items" })
                    Vanta.Scroll("Rows", { Height = 120 }, function(): ()
                        for index = 1, 20 do
                            local name = "Item " .. index
                            if string.find(name:lower(), search.Value:lower(), 1, true) then
                                Vanta.Label(name, { Text = name })
                            end
                        end
                    end)
                end,
            },
        })
    end
end
--#endregion

--#region Overlays
do
    function Preview.Menu(): ()
        if Vanta.Button("Action", { Text = "Show Message" }).Clicked then
            Vanta.Dialog({ Title = "Hello from Vanta" })
        end
        if Vanta.Button("Dismiss", { Text = "Close" }).Clicked then
            Vanta.ClosePopup()
        end
    end

    function Preview.Overlays(): ()
        Vanta.MenuBar("Menu", { { Text = "File", Body = Preview.Menu }, { Text = "View", Body = Preview.Menu } })
        Vanta.Section("Notifications", { Text = "Notifications", Icon = "bell" }, function(): ()
            Vanta.Segmented("Corner", {
                Text = "Notification Position",
                State = Vanta.State("NotificationCorner", "BottomRight"),
                Items = { "TopLeft", "TopRight", "BottomLeft", "BottomRight" },
            })
            Vanta.Row("Types", 4, function(): ()
                for _, kind in { "Success", "Warning", "Error", "Information" } do
                    if Vanta.Button(kind, { Text = kind }).Clicked then
                        Vanta.Notify({ Type = kind, Title = kind, Description = "Example notification", Duration = 5 })
                    end
                end
            end)
        end)

        Vanta.Section("Dialogs", { Text = "Popups and Modals", Icon = "panel-top" }, function(): ()
            for index, name in { "Message", "Confirmation", "Single Input", "Multiple Inputs", "Custom Modal" } do
                if Vanta.Button(name, { Text = name }).Clicked then
                    Vanta.Dialog({
                        Title = name,
                        Description = if index == 2 then "Apply the current settings?" else nil,
                        Fields = if index == 3
                            then { { Text = "Name" } }
                            elseif index == 4 then { { Text = "Name" }, { Text = "Notes" } }
                            else nil,
                        Buttons = if index == 1 then { "OK" } else { "Cancel", "Confirm" },
                        Body = if index == 5
                            then function(): ()
                                Vanta.Toggle("Extra", { Text = "Enable Details" })
                            end
                            else nil,
                        Submit = function(action: string, values: { string }): ()
                            Vanta.Notify({ Title = action, Description = table.concat(values, " · ") })
                        end,
                    })
                end
            end
            local result = Vanta.Button("Context", { Text = "Click or Right-Click for Menu", Icon = "menu" })
            Vanta.ContextMenu(result, Preview.Menu)
            if result.Clicked then
                Vanta.Popup(result.Instance, { Body = Preview.Menu })
            end
        end)
    end
end
--#endregion

--#region Extensions
do
    local Cube = Instance.new("Model")
    for x = -1, 1 do
        for y = -1, 1 do
            for z = -1, 1 do
                local part = Instance.new("Part")
                part.Size = Vector3.one * 0.9
                part.Position = Vector3.new(x, y, z)
                part.Anchored = true
                part.Material = Enum.Material.SmoothPlastic
                part.Color = if x + y + z == 1 then Color3.fromHex("8B9CF5") else Color3.fromHex("DFDFE6")
                part.Parent = Cube
            end
        end
    end

    type Context = { [string]: any }
    local function MountBars(frame: Frame, context: Context): ()
        context.Bars = {}
        for index = 1, 48 do
            local bar = Instance.new("Frame")
            bar.AnchorPoint = Vector2.new(0.5, 0.5)
            bar.Position = UDim2.fromScale((index - 0.5) / 48, 0.5)
            bar.BorderSizePixel = 0
            bar.BackgroundColor3 = Color3.fromHex("8B9CF5"):Lerp(Color3.fromHex("EEEEF0"), index / 48)
            Instance.new("UICorner", bar).CornerRadius = UDim.new(0.5, 0)
            bar.Parent = frame
            context.Bars[index] = bar
        end
    end

    local function DrawBars(_frame: Frame, context: Context, options: Context): ()
        local phase = if options.Playing then os.clock() * 3 else 0
        for index, bar in context.Bars do
            local envelope = math.sin(index * math.pi / 49)
            local pulse = math.abs(math.sin(index * 0.23 + phase) * math.cos(index * 0.43 - phase * 0.6))
            bar.Size = UDim2.new(0.013, 0, 0.04 + envelope * (0.25 + 0.7 * pulse), 0)
        end
    end

    local Items: { Vanta.TreeItem } = {
        {
            Id = "studio",
            Text = "Studio",
            Open = true,
            Children = {
                { Id = "camera", Text = "Camera", Icon = "camera", Tooltip = "Camera and field of view" } :: Vanta.TreeItem,
                {
                    Id = "scene",
                    Text = "Scene",
                    Open = true,
                    Children = {
                        { Id = "sky", Text = "Sky", Icon = "cloud" },
                        { Id = "light", Text = "Lighting", Icon = "sun" },
                    },
                },
            },
        },
        { Id = "assets", Text = "Assets", Icon = "package", Disabled = true },
    }

    function Preview.Extensions(): ()
        local playing = Vanta.State("Animate", true):Get()
        Vanta.Row("Examples", 2, function(): ()
            Vanta.Section("Model", { Text = "3D Viewport", Icon = "box" }, function(): ()
                local spin = Vanta.Toggle("Spin", { Text = "Auto Rotate", Default = true })
                Vanta.Viewport("Cube", { Model = Cube, Rotate = spin.Value, Height = 250, Zoom = 1.12 })
                Vanta.Description("Hint", "Drag to rotate the model.")
            end)
            Vanta.Section("Bars", { Text = "Custom Component", Icon = "activity" }, function(): ()
                local pulse = Vanta.Toggle("Pulse", { Text = "Animate Bars", Default = true })
                Vanta.Custom("Signal", { Mount = MountBars, Height = 250, Playing = playing and pulse.Value }, DrawBars)
                Vanta.Description("Hint", "48 native frames created once on mount.")
            end)
        end)
        Vanta.Responsive("Inspector", {}, function(): ()
            Vanta.Section("Explorer", { Text = "Tree View", Icon = "folder-tree" }, function(): ()
                Vanta.TreeView("Scene", { Items = Items, Flag = "PreviewItem", Default = "camera", Height = 188 })
            end)
            Vanta.Section("Conditions", { Text = "Conditions", Icon = "settings" }, function(): ()
                Vanta.Toggle("Edit", {
                    Text = "Enable Editing",
                    Flag = "PreviewEditing",
                    Default = true,
                    Description = "Select Camera in the tree to show its controls.",
                })
                local zoom = Vanta.Slider("Lens", {
                    Text = "Field of View",
                    Default = 70,
                    Min = 30,
                    Max = 120,
                    VisibleWhen = { PreviewItem = "camera" },
                    DisabledWhen = { PreviewEditing = false },
                    Tooltip = "The preview updates after you stop dragging the slider.",
                    Debounce = 0.25,
                })
                local applied = Vanta.State("PreviewLens", zoom.Value)
                if zoom.Changed then
                    applied:Set(zoom.Value)
                end
                Vanta.Label("Value", {
                    Text = `Last Applied FOV: {applied:Get()}°`,
                    VisibleWhen = { PreviewItem = "camera" },
                    DangerWhen = function(): boolean
                        return applied:Get() > 100
                    end,
                })
            end)
        end)
    end
end
--#endregion

--#region Diagnostics
do
    local Log = Vanta.CreateConsole(60)
    local Started, Frames, Rate, Last = 0, 0, 0, 0
    local Fail = false
    Log:Write("Diagnostics ready", "Success")
    Log:Write("Resize the window to stack the panels.")
    Vanta.OnVisibilityChanged(function(visible: boolean, id: string): ()
        Log:Write(id .. (if visible then " opened" else " hidden"))
    end)
    Vanta.OnConfigLoaded(function(name: string): ()
        Log:Write("Loaded " .. name, "Success")
    end)

    function Preview.Diagnostics(): ()
        local now = os.clock()
        if now - Last > 1 or Last == 0 then
            Started, Frames = now, 0
        end
        Last = now
        Frames += 1
        if now - Started >= 0.5 then
            Rate = Frames / (now - Started)
            Frames, Started = 0, now
        end
        Vanta.Responsive("Dashboard", { Breakpoint = 810 }, function(compact: boolean): ()
            Vanta.Section("Performance", { Icon = "activity" }, function(): ()
                Vanta.AnimatedNumber("Frames", { Value = Rate, Suffix = " FPS", Size = 30, From = 0 })
                Vanta.Graph("Timing", {
                    Text = "Frame Time",
                    Value = if Rate > 0 then 1000 / Rate else nil,
                    Suffix = " ms",
                    Decimals = 1,
                    Color = Color3.fromHex("8B9CF5"),
                    Height = if compact then 120 else 174,
                })
                if Vanta.Button("Sample", { Text = "Log Sample", Icon = "plus" }).Clicked then
                    Log:Write(string.format("%.1f FPS", Rate))
                end
            end)
            Vanta.Section("Console", { Icon = "terminal" }, function(): ()
                Vanta.Console("Log", { Log = Log, Height = if compact then 110 else 176 })
            end)
        end)
        Vanta.Section("Recovery", { Text = "Error Boundary", Icon = "shield" }, function(): ()
            Vanta.ErrorBoundary("Demo", {
                Text = "Demo stopped. The other panels are still live.",
                OnError = function(_message: string): ()
                    Log:Write("Simulated component failure", "Error")
                end,
            }, function(): ()
                if Fail then
                    Fail = false
                    error("Preview exception")
                end
                if Vanta.Button("Fail", { Text = "Simulate Error", Danger = true }).Clicked then
                    Fail = true
                end
            end)
        end)
    end
end
--#endregion

--#region Startup
do
    local Fonts: { [string]: Enum.Font } = {
        Roboto = Enum.Font.Roboto,
        Gotham = Enum.Font.Gotham,
        SourceSans = Enum.Font.SourceSans,
        Ubuntu = Enum.Font.Ubuntu,
        Code = Enum.Font.Code,
    }

    function Preview.Draw(): ()
        local accent = Vanta.State("Accent", Color3.fromHex("EEEEF0"))
        local animate = Vanta.State("Animate", true)
        local auxiliary = Vanta.State("Aux", false)
        local floating = Vanta.State("QuickControls", false)
        local watermark = Vanta.State("Watermark", true)
        local font = Vanta.State("Font", "Roboto")
        Vanta.Watermark("Preview", {
            Title = "Vanta",
            Game = "Preview",
            Visible = watermark:Get(),
            Icon = "@VantaLogo",
        })
        Vanta.SetTheme({
            Accent = accent:Get(),
            Animate = animate:Get(),
            NotificationPosition = Vanta.State("NotificationCorner", "BottomRight"):Get(),
        })
        Vanta.Window("Vanta", {
            Title = "Vanta",
            Subtitle = "v1.0",
            Font = Fonts[font:Get()],
            Logo = "@VantaLogo",
            Size = Vector2.new(1050, 760),
            MinSize = Vector2.new(360, 390),
            Responsive = true,
            SidebarWidth = 178,
            Loading = { Duration = 3, Status = "Preparing Interface" },
        }, function(): ()
            Vanta.Tab("Home", { Text = "Main", Icon = "layers" }, function(): ()
                Vanta.SubTab("General", { Text = "General", Icon = "settings" }, Preview.Home)
                Vanta.SubTab("Components", { Text = "Components", Icon = "boxes" }, Preview.Components)
                Vanta.SubTab("Layout", { Text = "Layout", Icon = "layout-grid" }, Preview.Content)
                Vanta.SubTab("Overlays", { Text = "Overlays", Icon = "panels-top-left" }, Preview.Overlays)
                Vanta.SubTab("Extensions", { Text = "Extensions", Icon = "box", Lazy = true }, Preview.Extensions)
            end)

            Vanta.Tab("Diagnostics", { Icon = "activity", Lazy = true }, Preview.Diagnostics)
            Vanta.Tab("Palette", { Text = "Palette", Icon = "palette" }, function(): ()
                Vanta.Section("Theme", { Text = "Theme Colors", Icon = "pipette" }, function(): ()
                    Vanta.ColorPicker("Accent", { Text = "Accent Color", State = accent, Default = Color3.fromHex("EEEEF0") })
                    local tokens = { "DangerAccent", "Window", "Sidebar", "Section", "Input", "Border", "Text", "Secondary" }
                    for _, token in tokens do
                        local color = Vanta.ColorPicker(token, {
                            Text = if token == "DangerAccent" then "Danger Accent" else token,
                            Default = Vanta.DefaultTheme[token],
                        })
                        Vanta.SetTheme({ [token] = color.Value })
                    end
                end)
            end)

            Vanta.Tab("Icons", { Text = "Icons", Icon = "shapes", Lazy = true }, function(): ()
                Vanta.Section("Library", { Text = "Lucide Icons", Icon = "grid" }, function(): ()
                    local query = Vanta.Search("Name", { Placeholder = "Find an icon..." })
                    local names = Vanta.IconNames(query.Value)
                    Vanta.Label("Count", { Text = tostring(#names) .. " icons" })
                    local page = Vanta.State("IconPage", 1)
                    if query.Changed then
                        page:Set(1)
                    end
                    local pages = math.max(1, math.ceil(#names / 48))
                    Vanta.Row("Pager", 3, function(): ()
                        if Vanta.Button("Back", { Text = "Previous", Disabled = page:Get() == 1 }).Clicked then
                            page:Set(page:Get() - 1)
                        end
                        Vanta.Label("Page", { Text = string.format("%d / %d", page:Get(), pages), Align = Enum.TextXAlignment.Center })
                        if Vanta.Button("Next", { Text = "Next", Disabled = page:Get() >= pages }).Clicked then
                            page:Set(page:Get() + 1)
                        end
                    end)
                    for row = 1, 6 do
                        Vanta.Row("Row" .. row, 8, function(): ()
                            for column = 1, 8 do
                                local name = names[(page:Get() - 1) * 48 + (row - 1) * 8 + column]
                                local clicked = name
                                    and Vanta.IconButton(name, { Icon = name, Tooltip = name, Height = 52 }).Clicked

                                if clicked then
                                    Vanta.Notify({ Title = name, Description = Vanta.IconAsset(name) })
                                end
                            end
                        end)
                    end
                end)
            end)

            Vanta.Tab("Motion", { Text = "Motion", Icon = "activity" }, function(): ()
                Vanta.Section("Animation", { Text = "VisualTweens", Icon = "sparkles" }, function(): ()
                    Vanta.Toggle("Motion", { Text = "Enable Animations", State = animate })
                    local glow = Vanta.Slider("Glow", { Text = "Glow", Min = 0, Max = 0.4, Step = 0.01, Default = 0.18 })
                    local hover = Vanta.Slider(
                        "Hover",
                        { Text = "Hover Duration", Min = 0.05, Max = 0.6, Step = 0.01, Default = 0.1, Suffix = " s" }
                    )
                    local blur = Vanta.Slider("Blur", { Text = "Scene Blur", Min = 0, Max = 32, Default = 0 })
                    local sweep = Vanta.Slider(
                        "Sweep",
                        { Text = "Light Sweep", Min = 0.5, Max = 6, Step = 0.1, Default = 2.8, Suffix = " s" }
                    )
                    local tabs = Vanta.Slider(
                        "TabTime",
                        { Text = "Tab Transition", Min = 0.1, Max = 0.6, Step = 0.01, Default = 0.26, Suffix = " s" }
                    )
                    local window = Vanta.Slider(
                        "Visibility",
                        { Text = "Show / Hide", Min = 0.1, Max = 0.8, Step = 0.01, Default = 0.34, Suffix = " s" }
                    )
                    Vanta.SetTheme({
                        Glow = glow.Value,
                        Hover = hover.Value,
                        Blur = blur.Value,
                        Sweep = sweep.Value,
                        Tab = tabs.Value,
                        Collapse = tabs.Value,
                        Opening = window.Value,
                        Closing = window.Value * 0.8,
                    })
                    if Vanta.Button("Test", { Text = "Test Animation", Primary = true, Icon = "play" }).Clicked then
                        Vanta.Notify({ Title = "VisualTweens", Description = "Preview notification", Type = "Success" })
                    end
                end)
                Vanta.Section("Activation", { Text = "Button Activation", Icon = "timer" }, function(): ()
                    if Vanta.Button("Double", { Text = "Double Click", DoubleClick = true }).Clicked then
                        Vanta.Notify({ Title = "Double Click", Description = "Action confirmed", Type = "Success" })
                    end
                    if Vanta.Button("Timer", { Text = "Timed Action", Timer = 3, Cooldown = 5 }).Clicked then
                        Vanta.Notify({ Title = "Timed Action", Description = "Available again in 5 seconds" })
                    end
                end)
            end)

            Vanta.Tab("Windows", { Text = "Windows", Icon = "panels-top-left" }, function(): ()
                Vanta.Section("Inspector", { Text = "Inspector", Icon = "panel-right" }, function(): ()
                    Vanta.Toggle("Window", { Text = "Enable Second Window", State = auxiliary })
                    Vanta.Toggle("Floating", { Text = "Show Floating Menu", State = floating })
                    Vanta.Slider("Speed", {
                        Text = "Shared Speed",
                        Min = 0,
                        Max = 3,
                        Step = 0.1,
                        Suffix = "x",
                        State = Vanta.State("Speed", 1.5),
                    })
                    Vanta.Description("Hint", "Press F8 to toggle the Inspector. Drag either window by its title bar.")
                end)
            end)

            Vanta.Tab("Settings", { Text = "Settings", Icon = "settings" }, function(): ()
                Vanta.ConfigSection("Profiles")
                Vanta.Section("Appearance", { Text = "Appearance", Icon = "palette" }, function(): ()
                    Vanta.Toggle("Watermark", { Text = "Enable Watermark", State = watermark })
                    Vanta.Dropdown("Font", {
                        Items = { "Roboto", "Gotham", "SourceSans", "Ubuntu", "Code" },
                        State = font,
                    })
                    Vanta.Toggle("Motion", { Text = "Enable Animations", State = animate })
                    Vanta.ColorPicker("Accent", { Text = "Accent Color", State = accent, Default = Color3.fromHex("EEEEF0") })
                    Vanta.Toggle("Window", { Text = "Enable Second Window", State = auxiliary })
                    Vanta.Style({ Accent = Color3.fromHex("65C98A") }, function(): ()
                        Vanta.Progress("Local", { Value = 72, Suffix = "%" })
                    end)
                    Vanta.Button("Locked", { Text = "Disabled", Disabled = true })
                    Vanta.Description("Shortcuts", "Right Shift toggles Vanta. Press Ctrl+K to search.")
                end)
            end)
        end)

        Vanta.FloatingMenu("Quick", {
            Title = "Quick Controls",
            Icon = "sliders-horizontal",
            Position = Vector2.new(24, 108),
            AlwaysVisible = true,
            State = floating,
        }, function(): ()
            local visible = Vanta.IsWindowVisible("Vanta")
            Vanta.Description("Visibility", if visible then "Main window open" else "Main window hidden")
            Vanta.Toggle("Motion", { Text = "Animations", State = animate })
            Vanta.Toggle("Mark", { Text = "Watermark", State = watermark })
            Vanta.Slider("Speed", { Text = "Speed", State = Vanta.State("Speed", 1.5), Min = 0, Max = 3, Step = 0.1 })
            if Vanta.Button("Hide", { Text = "Hide Panel" }).Clicked then
                floating:Set(false)
            end
        end)

        Vanta.Window("Inspector", {
            State = auxiliary,
            Sidebar = false,
            Loading = false,
            Key = Enum.KeyCode.F8,
            Position = Vector2.new(55, 65),
        }, function(): ()
            Vanta.Section("Shared", { Text = "Shared State" }, function(): ()
                Vanta.Slider("Speed", { Text = "Speed", State = Vanta.State("Speed", 1.5), Min = 0, Max = 3, Step = 0.1 })
            end)
        end)
    end

    Vanta.Start(Preview.Draw, { GameName = "Vanta Preview", Autoload = true })
    Vanta.RegisterAsset("VantaLogo", {
        Url = "https://raw.githubusercontent.com/zyzxti123/Vanta/main/Assets/Logo.png",
        Fallback = 92250694025116,
    })
end
--#endregion
