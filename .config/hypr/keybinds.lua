--    _     ___         _ _
--  _| |___|  _|___ _ _| | |_    ___ ___ ___ ___
-- | . | -_|  _| .'| | | |  _|  | .'| . | . |_ -|
-- |___|___|_| |__,|___|_|_|    |__,|  _|  _|___|
--                                  |_| |_|
local terminal    = "ghostty"
local fileManager = "thunar"
local menu        = "rofi"
local browser     = "chromium"

local screenshotDir = "~/Pictures/Screenshots"
local timestamp = "$(date +%Y-%m-%d_%H-%M-%S)"

local function hasWindowClass(class)
    for _, window in ipairs(hl.get_windows()) do
        if window.class == class or window.initial_class == class then
            return true
        end
    end

    return false
end

local function toggleAppSpecialWorkspace(workspace, class, command)
    if not hasWindowClass(class) then
        hl.exec_cmd(command, { workspace = "special:" .. workspace .. " silent" })
    end

    hl.dispatch(hl.dsp.workspace.toggle_special(workspace))
end

local function scrollingLayoutAction(message)
    hl.dispatch(hl.dsp.layout(message))

    if update_scrolling_column_width then
        update_scrolling_column_width()
    end
end

---------------------
---- KEYBINDINGS ----
---------------------
local mainMod = "SUPER" -- Sets "Windows" key as main modifier

hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
local closeWindowBind = hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("rofi -show combi -combi-modes 'drun,run' -show-icons"))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + P", function() hl.dispatch(hl.dsp.window.tag({ tag = "private"})) end)
hl.bind(mainMod .. " + F11", hl.dsp.window.fullscreen({toggle}))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + SHIFT + left",  function() scrollingLayoutAction("consume_or_expel prev") end)
hl.bind(mainMod .. " + SHIFT + right", function() scrollingLayoutAction("consume_or_expel next") end)
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.move({ direction = "down" }))

hl.bind(mainMod .. " + CTRL + left",  function() scrollingLayoutAction("swapcol l") end)
hl.bind(mainMod .. " + CTRL + right", function() scrollingLayoutAction("swapcol r") end)
hl.bind(mainMod .. " + CTRL + up",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + CTRL + down",  hl.dsp.window.move({ direction = "down" }))

hl.bind(mainMod .. " + CTRL + SHIFT + up",    function() scrollingLayoutAction("expel") end)
hl.bind(mainMod .. " + CTRL + SHIFT + down",  function() scrollingLayoutAction("consume") end)

-- Switch workspaces with mainMod + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + D", function()
    toggleAppSpecialWorkspace("discord", "discord", "discord")
end)

hl.bind(mainMod .. " + M", function()
    toggleAppSpecialWorkspace("music", "com.github.neithern.g4music", "g4music")
end)

-------------------
----screenshots----
-------------------
-- Region screenshot: save + copy to clipboard
hl.bind(mainMod .. " + SHIFT + S", function()
    hl.exec_cmd('grim -g "$(slurp)" - | tee ' .. screenshotDir .. '/' .. timestamp .. '.png | wl-copy')
end)

-- Focused monitor screenshot: save only
hl.bind(mainMod .. " + Print", function()
    hl.exec_cmd('grim -o $(hyprctl monitors -j | jq -r \'.[] | select(.focused==true).name\') ' .. screenshotDir .. '/' .. timestamp .. '.png')
end)

-- Active window screenshot: save + copy to clipboard
hl.bind(mainMod .. " + CTRL + SHIFT + S", function()
    hl.exec_cmd('grim -g "$(hyprctl activewindow -j | jq -r \'"\\(.at[0]),\\(.at[1]) \\(.size[0])x\\(.size[1])"\')" - | tee ' .. screenshotDir .. '/' .. timestamp .. '.png | wl-copy')
end)

------------------
----misc binds----
------------------
-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })
