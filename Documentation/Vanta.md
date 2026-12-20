# Vanta

Vanta is a client-side immediate-mode UI for Roblox. The entire library, default theme and Lucide atlas map live in `Dependencies/Library/Vanta.lua`. No HTTP, executor, plugin or server script is needed at runtime.

## Run in Studio

Create a ModuleScript named `Vanta` and a LocalScript named `Vanta.Preview` under StarterPlayerScripts. Paste the corresponding files into them and start Play. With a sync tool, map the preview explicitly as a LocalScript. A plain .lua filename can default to ModuleScript.

Right Shift hides or restores the showcase. Ctrl+K searches the frontmost searchable window. Use Up, Down and Enter to navigate. Escape dismisses an overlay or cancels key capture. The title bar moves a window, the lower-right grip resizes it, and the minus button collapses it. Secondary opens the Inspector. F8 toggles it. Both windows share Speed.

The main showcase uses a 1050 × 760 window. General follows the reference grid. Components contains the compact color picker, range slider and status controls. Palette edits theme colors, Icons searches the Lucide catalog, Motion adjusts transitions and scene blur, and Windows controls the Inspector.

Open Diagnostics to see live frame times, filter messages and test recovery with Simulate Error and Retry. Resize the window to switch between two columns and a vertical stack.

If a Studio importer limits Source to 200,000 characters, copy a version without leading indentation from the project root using PowerShell. Keep the formatted source for editing.

```powershell
((Get-Content -Raw -Encoding UTF8 .\Dependencies\Library\Vanta.lua) -replace '(?m)^ +','') | Set-Clipboard
```

## Minimal client

```luau
--!strict

local Vanta = require(script.Parent.Vanta)
local enabled = Vanta.State("Lights", true)

Vanta.Start(function(): ()
    Vanta.Window("Example", { Title = "Lighting", Sidebar = false }, function(): ()
        Vanta.Section("Controls", { Text = "Controls", Icon = "sun" }, function(): ()
            Vanta.Toggle("Lights", { Text = "Enable Lights", State = enabled })
            if enabled:Get() then
                Vanta.Slider("Power", { Text = "Power", Min = 0, Max = 100, Default = 50 })
            end

            if Vanta.Button("Save", { Text = "Save" }).Clicked then
                Vanta.Notify({ Type = "Success", Title = "Saved" })
            end
        end)
    end)
end)
```

## Profiles, window fonts and watermark

```luau
Vanta.Start(function(): ()
    Vanta.Watermark("Status", { Title = "Vanta", Position = "TopRight" })
    Vanta.Window("Main", { Title = "Vanta", Font = Enum.Font.Ubuntu }, function(): ()
        Vanta.Tab("Settings", { Icon = "settings" }, function(): ()
            Vanta.Toggle("Hints", { Text = "Enable Hints", Flag = "Hints" })
            Vanta.ConfigSection("Profiles")
        end)
    end)
end, { GameName = "My Game", Autoload = true })
```

The configuration section asks for confirmation before loading, overwriting, deleting, importing or changing autoload. Cancel or Escape leaves settings unchanged. Creating a new profile, refreshing and exporting run immediately. Export fills the JSON field for copying. Save separately to keep imported settings. Vanta uses its own versioned JSON format.

- Use `Flag` for a stable key. The default is the shared state ID or the control path. Use the same key for controls sharing a value. Use `Save = false` on every control exposing a private or temporary value. Search fields are excluded by default.
- Profiles include toggles, checkboxes, radio selections, sliders, ranges, input values, keybinds, dropdowns, lists, segmented controls, colors and opacity. Controls on lazy pages receive loaded values when first declared. Use state subscriptions to react to programmatic changes.
- When file APIs are available, profiles live in `Z-Ware/<GameName>/Configs/Vanta/`. Global autoload still uses `autoload.txt`. Account assignments use `autoload.accounts.json` in the same folder and stay out of exported profiles. GameName defaults to the universe ID for storage. In Studio, or with `MemoryOnly = true`, profiles last for the lifetime of the loaded library. Check `Vanta.Config.Persistent` before relying on disk persistence.
- `Vanta.Config.Save(name)` creates a profile. Pass true as the second argument to overwrite an existing one. `Load(name)`, `Delete(name)`, `Refresh()`, `SetAutoload(name?)` and `Import(json)` return a success flag and optional error message. Omit the name to clear autoload. `Export()` returns JSON. Read `Names` and `Autoload` after refreshing.
- Window accepts `Font` and `BoldFont` as Enum.Font or Font values. A custom Font uses the same family for headings by default. The watermark accepts Title, Game, Icon, Font, Position, Margin and Visible. Set FPS, Ping, Session or Clock to false to hide individual fields. Use TopLeft, TopRight, BottomLeft or BottomRight for Position.

Declare a watermark directly inside the Start callback to show it from the first frame, even when a window starts closed. A watermark declared inside a window remains visible after closing or minimizing that window. Disabling the main ScreenGui moves visible watermarks to a separate ScreenGui until the main screen returns. Use Visible = false to hide a watermark.

### Account autoload

The panel defaults to **Global**. Set `Autoload = true` in Start to apply the matching profile at startup. Choose a mode and select **Set as Autoload**. Account fields start with the local player's details and accept a different account. **Reset Autoload** clears only the selected target. The heading shows the effective profile for the current player.

Vanta checks UserId, Username, DisplayName and Global in that order. UserId is the most reliable choice. Username ignores case and an optional leading @. DisplayName matches exactly after trimming spaces and can match more than one account. All accounts must share the same local storage and GameName.

On overwrite, **Profile Only** preserves all assignments. **Save & Assign** also sets the selected target to the overwritten profile. Both update settings for every account using that profile. Use separate profile names for independent settings. Deleting a profile clears all assignments to it.

```lua
local config = Vanta.Config
-- Run once after Start with existing profiles.
config.SetAutoload("Default")
config.SetAutoload("Builder", "UserId", 12345678)
config.SetAutoload("Explorer", "Username", "ExampleUser")
config.SetAutoload("Studio", "DisplayName", "Example Name")
config.Save("Builder", true, "UserId") -- Overwrite and assign to the current player.
config.SetAutoload(nil, "Username", "ExampleUser")
```

Omit the account value to target the local player. `Config.GetAutoload(mode, value?)` returns the exact assignment or an empty string. `Config.Autoload` and `Config.AutoloadMode` report the resolved profile and mode after refresh.

## Custom images

Register each graphic once outside the draw callback. After Start, the cache uses the selected game folder. Registration can yield on the first download. Use an existing local image with Path or a trusted HTTPS PNG with Url. The download limit is 8 MB.

```luau
Vanta.RegisterAsset("Brand", {
    Url = "https://raw.githubusercontent.com/zyzxti123/Vanta/main/Assets/Logo.png",
    Fallback = 92250694025116,
})
```

Use `Logo = "@Brand"` on a window or `Icon = "@Brand"` on controls and the watermark. Banner supports `BackgroundImage` and `ImageTransparency`. Downloaded images are reused by name under `Z-Ware/<GameName>/Cache/Vanta/`. Pass `Refresh = true` to replace the cached PNG. Registration returns false and a reason if local images are unavailable. The fallback can be an asset ID or a Lucide name.

## Model and lifecycle

- `Start(draw, options?) -> ScreenGui` starts a single session per required module and replaces its previous session. Defaults are IgnoreGuiInset = true, Name = "Vanta", DisplayOrder = 30 and ResetOnSpawn = false. Manual = true disables RenderStepped and requires calling `Step()` once per frame.
- An explicit Parent bypasses automatic host selection. Studio clients use PlayerGui. In an executor environment the root ScreenGui uses protectgui or syn.protect_gui when available, then mounts under gethui() with CoreGui as the fallback.
- Declare the entire tree in draw. Bodies run each frame, including hidden tabs and collapsed sections so that search can index them. Avoid yields and guard side effects with events. Omit a widget to destroy its GUI at the end of the frame. Use stable, unique IDs per scope without slashes. Use data IDs instead of row indices for reorderable lists.
- `State(id, initial)` returns the existing state for a session-global ID or creates one. `state:Get()` reads it. `state:Set(value)` returns whether the value changed. Replace tables to publish changes. `state:Subscribe(callback)` returns an unsubscribe function. `Forget(id)` drops the registry reference. Without an explicit State, input values use the widget path and Default. Use explicit State for sharing across paths.
- Interactive results expose Value, Clicked, Changed, Hovered and Instance. Clicked and Changed are edge flags consumed by the declaration. Changed reports input edits. Subscribe for programmatic changes. A shared State may already be updated before a later control is drawn.
- `Shutdown()` disconnects runtime signals, cancels transitions, destroys owned GUI and clears session registries. Unsubscribe listeners from any externally retained state. Call Shutdown outside the draw callback.
- Automatic rendering keeps the GUI mounted after a draw exception and retries on the next frame. Repeated failures slow retries to at most one per second. The UI can remain partially drawn until the failing operation succeeds. Manual `Step()` calls still propagate errors to the caller.
- `GetRenderErrors()` returns a copy of the two most recent distinct automatic render tracebacks, newest first. The next `Start()` clears them. Console warnings are limited to two distinct errors per ten seconds.

### Lifecycle callbacks

Register once outside the draw function. Each registration returns a function that disconnects it. Vanta stores callbacks in Luau tables and clears them on shutdown.

| Registration | When it runs |
|---|---|
| `Vanta.OnReady(function() ... end)` | After the first successful step, or immediately if already ready. Manual mode requires a step. |
| `Vanta.OnUnload(function() ... end)` | Once before shutdown releases the UI. |
| `Vanta.OnVisibilityChanged(function(visible, windowId) ... end)` | When an existing window opens, closes or disappears. The first draw establishes the initial state. Minimizing keeps the window visible. |
| `Vanta.OnConfigLoaded(function(name) ... end)` | After a named profile loads successfully, including autoload. Register before Start to observe autoload. Lazy controls may apply their values on a later draw. |
| `Vanta.OnThemeChanged(function(values) ... end)` | When SetTheme changes at least one value. Receives a shallow copy of the supplied options. Temporary Style overrides are excluded. |

### Change timing

`Debounce` waits for a quiet interval and delivers the latest value. `Throttle` emits immediately and delivers the latest pending value at the end of the interval. Use seconds. Both can be combined. On a widget they affect only the returned `.Changed` flag while mounted. Values and visuals always update immediately. A state subscription has its own timing that also covers programmatic changes.

```lua
local zoom = Vanta.State("Zoom", 70)
local disconnect = zoom:Subscribe(function(value: number): ()
    print(value)
end, { Debounce = 0.2 })
Vanta.OnUnload(disconnect)
```

Calling the disconnect function cancels pending delivery. Shutdown cancels pending timers. Keep subscription registration outside the render loop.

## Floating menus and visibility

Declare floating menus at the top level of the draw callback, after the windows. A hidden window skips its own body. Each menu needs a unique ID.

```luau
local open = Vanta.State("MainOpen", true)
Vanta.Start(function(): ()
    Vanta.Window("Main", { State = open }, DrawMain)
    Vanta.FloatingMenu("Tools", {
        Title = "Quick Controls",
        Icon = "sliders-horizontal",
        Position = Vector2.new(24, 108),
        Width = 240,
        AlwaysVisible = true,
    }, function(): ()
        Vanta.Toggle("Open", { Text = "Show Main Window", State = open })
    end)
end)
```

`Vanta.IsWindowVisible("Main")` reports the last drawn open state while the main ScreenGui is enabled. Minimized windows still count as open. Use the window's boolean State to control it or pass Visible = false to suppress it without changing State.

By default a menu follows the first window. Use Window to select a different owner by ID. AlwaysVisible keeps the menu interactive when the owner closes or the main ScreenGui is disabled. A menu's own Visible = false or false boolean State still hides it. Drag the title to reposition the menu or set Draggable = false. Position is the initial pixel offset. Height grows with content unless you set Scroll = "Vertical" and a pixel Height. See Preview → Windows → Show Floating Menu.

## Embedded components

Open Main → Extensions in the preview to try both components. Use stable IDs inside a window, section or row.

```luau
Vanta.Viewport("Preview", {
    Model = workspace:FindFirstChild("Showcase"),
    Height = 240,
    Rotate = 24,
    Drag = true,
    Zoom = 1.1,
})
```

The viewport clones an Archivable Model or BasePart, strips scripts and fits a camera to the copy. A missing model clears the view. Change Model or increment Revision to refresh the snapshot. Rotate accepts degrees per second or true for 24. Drag defaults to true. Pitch, Yaw and FOV use degrees. A Camera CFrame overrides orbit controls. Customize Ambient, LightColor, LightDirection and background Color. The result exposes the ViewportFrame as Instance and its WorldModel as Value.

```luau
local function mount(frame, context)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.fromHex("EEEEF0")
    label.Parent = frame
    context.Label = label
end

local function update(frame, context, options)
    context.Label.Text = options.Caption
end

-- Inside the draw callback
Vanta.Custom("Clock", { Height = 32, Mount = mount, Caption = os.date("%H:%M:%S") }, update)
```

Mount runs once per mounted frame and may return a cleanup function for external connections. The optional update callback runs on every draw with the frame, its persistent context and current options. The result exposes the frame as Instance and context as Value. Removing the component, hiding the window until its contents unmount, or calling Shutdown releases the frame and context. Use Vanta.State for values that must survive remounting.

## Windows and layout

Functions use `(id, options, body)` for scopes and `(id, options)` for leaf widgets unless specified. Body is a function that declares children.

| Function | Options and behavior |
| --- | --- |
| Window | Title, Subtitle, Logo, Size, Position, MinSize, MaxSize, Sidebar, SidebarWidth, Search, Effects, Key and boolean State for visibility. Size and position use Vector2 pixels. The initial size is 500 × 300. Give windows distinct keys for independent visibility. |
| Tab, SubTab | Text, Icon, Disabled, Order, Tooltip. Group adds a sidebar heading. Declare tabs in a window and sub-tabs inside a tab. Set Lazy = true to skip the body on inactive pages. Lazy contents only appear in search while mounted. Use either direct content or a set of pages at each level. |
| Stack, Scroll | Vertical list, optionally horizontal with Columns. Gap, Padding, Horizontal and Vertical use pixel spacing and Roblox alignment enums. Scroll uses an independent canvas with Height defaulting to 140. |
| Row(id, count, body, options?) | Equal-width columns by default. Pass { Weights = { 2, 1 }, Gap = 14 } for a two-to-one split. Provide one positive weight per column. PaddingY overrides vertical padding. Set a child's Width to a pixel count or UDim to override. Height accepts pixels or UDim. A scale needs a bounded parent. |
| Section, Tree | Text, Icon, Description, Open, State, Padding and Gap. Sections start expanded and collapsible. Set Collapsible = false for a fixed section or Open = false to start collapsed. Trees always support collapsing. |
| Accordion(id, entries) | Each entry has Text, optional Id and Body. Opens one entry at a time. |
| Banner | Text supports rich text. Description, Color, Icon, Height, Effects, Animated, Body and Columns customize art and optional actions. Emblem = true draws the built-in metallic tile. Animated = false freezes the wave and gradient. |

Sidebar titles and subtitles wrap automatically. Use `WrapHeader = false` for one line per field. The default header shows the Vanta mark and a divider. Set Logo to an asset or Lucide name, Logo = false for text only, Title = false without a subtitle for the mark alone, or Header = false to remove the whole block. HeaderDivider = false hides the divider. Window effects are enabled by default. Set `Effects = false` to disable the decorative layers. By default, six lightning bolts drift behind the sidebar controls. WaveCount accepts 1–8. Animated = false freezes the effect.

Each bolt uses 7–11 long segments and two or three branches. New angles favor separation from nearby bolts. Ends fade as neighboring bolts approach. Accent controls the color, Glow adjusts the halo and Sweep controls the pulse period.

### Optional loading screen

Windows open with an animated “Welcome to Vanta” greeting for 1.9 seconds followed by a 0.9-second reveal. No progress bar or percentage appears without explicit progress. The card expands once per mounted window. Hiding and reopening the window does not replay it. Set `Loading = false` to skip the intro.

```luau
Vanta.Window("Main", {
    Title = "Vanta",
    Loading = { WelcomeText = "Welcome back!", Duration = 2 },
}, DrawMain)
```

For real work, pass `Loading = { Progress = fraction, Status = currentTask }` on each draw. Update the fraction from 0 to 1 outside the draw callback. At completion the progress display gives way to the greeting for 1.4 seconds. Both the table and CreateLoading accept WelcomeText and Duration in seconds. Use WelcomeText = false or Duration = 0 to skip the greeting. Title customizes the progress header and Logo appears on both cards. With animations disabled, manual progress still waits for completion and the greeting is skipped.

Once loading starts, the window ignores its visibility key, minimize and close controls through the final reveal. The body keeps rendering and registers keybinds, but their actions wait until loading ends. A change to Visible or State takes effect after the reveal. Keep declaring the window during loading. Lazy tabs still initialize only when selected.

For step-based loading, create a controller once and pass it as the window's Loading option on every draw. Update it from your initialization code.

```luau
local loader = Vanta.CreateLoading({ Title = "Vanta", TotalSteps = 5 })
Vanta.Start(function(): ()
    Vanta.Window("Main", { Loading = loader }, DrawMain)
end)

loader:SetMessage("Preparing Interface")
loader:SetDescription("Loading fonts and icons")
loader:SetCurrentStep(3) -- 60%
-- Use SetProgress(82) to specify a percentage directly.
-- Call loader:Finish() when initialization completes.
```

`SetProgress` takes 0–100. The raw `Progress` option takes 0–1. `SetTotalSteps` keeps the current step and recalculates the fraction. Reaching the final step or 100% starts the reveal automatically. The loading card has no icon by default. Supply Logo to show a small icon beside the title.

### Sections

Sections grow with their content by default. To scroll the body beneath a fixed header, set `Scroll = "Vertical"` or `Scroll = "Horizontal"`. ScrollHeight sets the body height in pixels and defaults to 150. Horizontal items use ItemWidth (160 by default) unless a child declares Width. Standalone Scroll accepts `Direction = "Horizontal"` and ItemWidth.

```luau
Vanta.Section("Notes", { Scroll = "Vertical", ScrollHeight = 120, Collapsible = false }, function(): ()
    Vanta.Label("Details", { Text = description, Wrap = true })
end)
```

## Diagnostics and responsive layouts

Create the log once. Call DrawMetrics from a window or tab body. Write messages from events so each event produces one entry.

```lua
local log = Vanta.CreateConsole(100)
log:Write("Ready", "Success")

local function DrawMetrics(frameMs: number): ()
    Vanta.Responsive("Panels", { Breakpoint = 640 }, function(compact: boolean, width: number): ()
        Vanta.ErrorBoundary("Metrics", {
            OnError = function(message: string): ()
                log:Write(message, "Error")
            end,
        }, function(): ()
            Vanta.AnimatedNumber("Time", { Value = frameMs, Decimals = 1, Suffix = " ms" })
            Vanta.Graph("Frame time", { Value = frameMs, Min = 0, Interval = 0.25, Suffix = " ms" })
        end)
        Vanta.Console("Events", { Log = log, Height = if compact then 120 else 160 })
    end)
end
```

- `AnimatedNumber` accepts a numeric `Value` or `State`. Its result contains the displayed value. Set `From` for the first transition, `Duration` in seconds (default 0.35), `Prefix`, `Suffix` and `Decimals` (0–8). Either `Animated = false` or theme `Animate = false` skips interpolation.
- `Graph` samples `Value` while mounted or reads an ordered array of `Values`. The latest 60 samples are shown by default. Set `Capacity` from 2 to 128. Use `Min` and `Max` to fix either edge of the automatic range. The result holds the latest sample.
- `CreateConsole` keeps the newest 100 entries by default. Use `log:Write(text, level)` with Info (default), Success, Warning or Error. The console displays only explicit writes. Search and level filters affect the view. Clear and `log:Clear()` remove all entries.
- `Responsive` passes compact mode and available width in pixels to its body. Below `Breakpoint` (default 560) it stacks children vertically. Otherwise it uses `Columns` (default 2) with optional `Weights` and `Gap`. Set `Responsive = true` on a window to adapt its sidebar and rows too. Choose a suitable `MinSize` and override individual row thresholds with `Breakpoint`.
- `ErrorBoundary` returns true on success. A synchronous draw error replaces that subtree with `Text` and Retry, calls `OnError` once and returns false. Change `ResetKey` to retry programmatically. Asynchronous tasks and external side effects remain the caller's responsibility.

## Scroll position and effects

Window pages, nested scroll areas and lists restore their scroll offsets when reopened with the same IDs. Search navigation takes priority over saved offsets. Set `EffectFPS` on a window to control sidebar and banner updates (default 24, range 1–60). A banner can override this setting. Input and widget transitions keep their usual frame rate.

## Widget reference

Common options include Text for display or search, Disabled, Tooltip, Width, Height and Order. Use Icon on captions and buttons. Set Description for wrapped text under a control and Tooltip for hover help. Section descriptions appear inside the body.

`VisibleWhen`, `DisabledWhen` and `DangerWhen` accept a boolean, a boolean state, a predicate or a map of required flag values. All entries in a map must match. Declare source controls first or pass explicit states. A hidden input retains its value and takes no layout space. Hidden tabs and sections skip their bodies. Static Disabled and Danger options still apply.

```lua
Vanta.Toggle("Editing", { Text = "Edit", Flag = "CanEdit", Default = true })
Vanta.TreeView("Explorer", {
    Flag = "Selection",
    Default = "sky",
    Items = {
        { Id = "scene", Text = "Scene", Open = true, Children = {
            { Id = "sky", Text = "Sky", Icon = "cloud" },
        } },
    },
})
Vanta.Slider("Light", {
    Text = "Brightness",
    Description = "Adjust the selected sky.",
    Tooltip = "Range from 0 to 100",
    DisabledWhen = { CanEdit = false },
    VisibleWhen = { Selection = "sky" },
    Throttle = 0.1,
})
```

`TreeView` uses a nested array of `Vanta.TreeItem` records. Give each item a unique nonempty string Id without slashes. Optional fields are Text, Icon, Tooltip, Open, Disabled and Children. The arrow toggles expansion independently of selection. A disabled branch locks its descendants. Selection uses a string State or Default and can be saved in profiles. Expansion persists in the session. Use Height, RowHeight and Indent to size the tree. See Main → Extensions in the preview.

| Function | Values and options |
| --- | --- |
| Label | Text, Rich, Bold, Wrap, Align, Size, Font, Color. Wrap = true grows the label vertically unless Height is explicit. |
| Description(id, text), Code(id, text) | Wrapped help or monospace text |
| Separator(id), Spacer(id, height), Spinner(id) | Divider, empty pixels or loading indicator |
| Image, Icon | Icon accepts a Lucide name, numeric asset ID or Roblox content URI. Optional Color and Height. |
| Button, IconButton | Text, Icon, Primary, Selected, Color, TextColor, DoubleClick, DoubleClickTime, ConfirmText, Timer, Cooldown. Omit Text for an icon-only button. |
| Toggle, Checkbox, Radio | Boolean for Toggle and Checkbox. Set Checkmark = true to draw a tick instead of a solid selected square. Bind radio choices to the same State and supply a different Value for each. |
| Slider, RangeSlider | Min, Max, Step, Suffix. Scalar or ordered pair of numbers. Default bounds 0–100 and step 1. |
| Input, Search | Placeholder, Multiline, Live, Numeric, Min, Max, Step. Text changes live by default. Numeric values commit on focus loss. Search adds a search icon and returns the query. |
| Dropdown, ListBox, Segmented | Items is an array of strings. Multi on Dropdown and ListBox returns an array. Searchable adds a filter to Dropdown. Query filters ListBox. RowHeight defaults to 20 px. Allow 4 px of vertical padding plus the desired rows. Multi-select chips remove values on click. Segmented takes an optional Icons array corresponding to Items. |
| Keybind | Enum.KeyCode. Click to capture a replacement. Pass a boolean state as Toggle to flip it on key press, or read Value for custom shortcuts. Once registered, Toggle keeps working while the window is hidden or minimized. Removing the window from the draw callback unregisters its shortcuts. |
| ColorPicker | Color3 state. Optional Alpha is a separate numeric state from 0 to 1 for opacity. Reset restores Default or the opening color. |
| Progress | Value, Min, Max, Suffix, Color |
| Status, Badge | Text, Color and optional Icon |
| Table(id, rows) | Array of string arrays with a bold header row |

### Button activation

```lua
if Vanta.Button("Apply", { Text = "Apply", DoubleClick = true, Timer = 3, Cooldown = 5 }).Clicked then
    ApplySettings()
end
```

`Timer` locks the button for a number of seconds when its page first becomes active after mounting or when the duration changes. `DoubleClick` requires two activations within `DoubleClickTime` seconds (default 0.45). The first shows `ConfirmText` (default Click Again). `Cooldown` locks the button after success, even across hiding and reopening the window. Both locks display remaining seconds. Explicit `Disabled` still takes priority. See Motion in the preview.

## Linked controls

Use a row to place the key beside its toggle. Reserve space for the key name and the gap. The binding is active while the keybind is declared, including on inactive pages that remain mounted. Text entry, popup interaction and key capture suspend shortcuts.

```luau
local enabled = Vanta.State("HintsEnabled", true)
local key = Vanta.State("HintsKey", Enum.KeyCode.H)
local width = math.max(34, #key:Get().Name * 8 + 16)
Vanta.Row("Hints", 2, function(): ()
    Vanta.Toggle("Enabled", { Text = "Hints", State = enabled, Width = UDim.new(1, -width - 10) })
    Vanta.Keybind("Key", { State = key, Toggle = enabled, Width = width })
end, { Gap = 10 })
```

## Danger styling

Use `Vanta.Button("Reset", { Text = "Reset", Danger = true })` for one action. Set `Danger = true` on a section, row, tab or window to tint its children and their popups. For helpers such as `Separator`, `Description` and `Table`, pass the options as the last argument. Use `Vanta.Style({ Danger = true }, body)` for a group without extra layout. The style leaves the action's behavior unchanged.

The default `DangerAccent` is `#F07880`. Change it independently of Accent with `Vanta.SetTheme({ DangerAccent = Color3.fromHex("EF6672") })`. Explicit control colors take precedence where supported. The preview includes a standalone Reset button in General and a collapsible Danger Zone in Components.

## Overlays and notifications

```luau
if Vanta.Button("Edit", { Text = "Edit" }).Clicked then
    Vanta.Dialog({
        Title = "Edit Profile",
        Fields = { { Text = "Name" }, { Text = "Role" } },
        Buttons = { "Cancel", "Apply" },
        Submit = function(action: string, values: { string }): ()
            if action == "Apply" then
                Vanta.Notify({ Title = values[1], Description = values[2], Position = "TopRight" })
            end
        end,
    })
end
```

- `Dialog(options)` accepts Title, Description, Width, Fields, Body, Buttons, Dim and Submit. Omit Fields for messages or confirmations. Each field takes Text and optional Default. Submit receives the button label and ordered input values. Escape cancels without calling Submit.
- `Popup(result.Instance, options)` anchors custom content to a widget. `ContextMenu(result, body)` registers a right-click action per frame. `MenuBar(id, entries)` takes button options with Body callbacks. `ClosePopup()` dismisses the active overlay. The manager supports one overlay at a time. Opening another replaces it.
- `Notify(options)` returns a dismissal function. Type is Success, Warning, Error or Information. Set Title, Description, Icon, Indicator and Danger. Duration defaults to 4 seconds. Set 0 for manual dismissal.
- `Vanta.SetTheme({ NotificationPosition = "TopLeft" })` changes the default corner for new notifications. Use `Position` on a single notification to override it. TopLeft, TopRight, BottomLeft and BottomRight have separate stacks. The initial default is BottomRight.

## Motion and appearance

The single script adapts hover highlighting, pulse and press effects from [VisualTweens](https://github.com/text21/VisualTweens) under the MIT license. The VisualTweens region uses the existing node event handlers and cancels pulse tweens on exit or disposal. Glow controls highlight strength. Hover and Press are durations in seconds. Animate = false turns off transitions.

Use Opening and Closing for window visibility, Tab for page transitions and the sidebar marker, Collapse for sections, trees and accordions, Click for activation feedback, Toast for notifications, and Sweep for a single pass of decorative light. Durations use seconds. Lazy pages stay mounted until their exit animation finishes. The window edge and sidebar arcs are enabled by default. The Motion page in the preview adjusts Tab and Collapse together.

Keep declaring Window and set its boolean State to false to animate closing. Removing the declaration destroys it immediately. Reopening during a transition reverses from the current opacity. A closing window stays mounted and non-interactive until the transition ends. Fully opaque windows leave the temporary CanvasGroup after the fade to keep text sharp.

Font and Bold accept Enum.Font or Font values. The defaults use Roboto Regular and Medium. WindowTransparency supplies the theme default for a window's Transparency option. Blur is an optional global scene blur amount from 0 to 56. Zero is the default. Vanta removes its own camera effect when all windows are hidden or minimized, or when the session ends.

## Styling and tests

Inspect `Vanta.DefaultTheme` for all tokens. `SetTheme({ Accent = Color3.fromHex("EEEEF0"), Animate = false })` updates the global theme. `Style(overrides, body)` scopes overrides to a subtree. Animation durations use seconds. Use `IconNames(query?)` for a sorted read-only list of matching names. Use `IconAsset("settings")` for the image URI, rectangle offset and size. The embedded 48 px atlas metadata comes from [lucide-roblox](https://github.com/latte-soft/lucide-roblox). License notices are in the Lucide region. Roblox must be able to serve the image assets.

For automated checks, load Vanta.Tests as a sibling ModuleScript in an isolated client session with the preview disabled. Run `assert(require(script.Parent["Vanta.Tests"]))` from a LocalScript. The test owns the session and calls Shutdown. It checks state equality, subscription cleanup, instance identity, conditional removal and restoration, dialogs and repeated shutdown. The interactive examples are in Vanta.Preview.
