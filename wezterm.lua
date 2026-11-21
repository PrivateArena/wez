local wezterm = require 'wezterm'
local act = wezterm.action

-- 1. Load the Resurrect plugin
local resurrect = wezterm.plugin.require("https://github.com/MLFlexer/resurrect.wezterm")

-- =================================================================
-- ===                1. THEME SYSTEM                             ===
-- =================================================================
local current_theme = "cobalt2"  -- Change this to switch themes: "gray", "cobalt2", "dracula", "midnight", "nord", "gruvbox", "tokyo", "solarized"

local themes = {
    gray = {
        foreground = '#111111',
        background = '#d4d4d4',
        cursor_bg = '#005fd7',
        cursor_fg = '#ffffff',
        cursor_border = '#005fd7',
        selection_fg = '#111111',
        selection_bg = '#b2d7f0',
        scrollbar_thumb = '#888888',
        ansi = { '#000000', '#c00000', '#007500', '#8a7b00', '#0000d7', '#8700af', '#008080', '#555555' },
        brights = { '#666666', '#d70000', '#008700', '#af8700', '#005fd7', '#af00df', '#00afaf', '#333333' },
        quick_select_label_bg = { Color = '#af8700' },
        quick_select_label_fg = { Color = '#ffffff' },
        quick_select_match_bg = { Color = '#005fd7' },
        quick_select_match_fg = { Color = '#ffffff' },
        tab_bar = {
            background = '#0b0022',
            inactive_tab_edge = '#575757',
            active_tab = { bg_color = '#2b2042', fg_color = '#c0c0c0' },
            inactive_tab = { bg_color = '#e1e1e1', fg_color = '#000000' },
            inactive_tab_hover = { bg_color = '#e1e1e1', fg_color = '#000000', italic = true },
            new_tab = { bg_color = '#e1e1e1', fg_color = '#000000' },
            new_tab_hover = { bg_color = '#e1e1e1', fg_color = '#000000', italic = true },
        },
    },
    cobalt2 = {
        foreground = '#f8f8f2',
        background = '#132630',
        cursor_bg = '#f0cc6f',
        cursor_fg = '#122d42',
        cursor_border = '#f0cc6f',
        selection_fg = '#ffffff',
        selection_bg = '#1f3a5f',
        scrollbar_thumb = '#3c3c3c',
        ansi = { '#000000', '#ff0000', '#33ff00', '#ffff00', '#f0cc6f', '#ff00ff', '#00ffff', '#cccccc' },
        brights = { '#666666', '#ff0000', '#33ff00', '#ffff00', '#f0cc6f', '#ff00ff', '#00ffff', '#ffffff' },
        quick_select_label_bg = { Color = '#ff9d00' },
        quick_select_label_fg = { Color = '#122d42' },
        quick_select_match_bg = { Color = '#f0cc6f' },
        quick_select_match_fg = { Color = '#122d42' },
        tab_bar = {
            background = '#122d42',
            inactive_tab_edge = '#3c3c3c',
            active_tab = { bg_color = '#ff9d00', fg_color = '#122d42' },
            inactive_tab = { bg_color = '#0b2d42', fg_color = '#f8f8f2' },
            inactive_tab_hover = { bg_color = '#0b2d42', fg_color = '#ffffff', italic = true },
            new_tab = { bg_color = '#0b2d42', fg_color = '#3c3c3c' },
            new_tab_hover = { bg_color = '#0b2d42', fg_color = '#ffffff', italic = true },
        },
    },
    dracula = {
        foreground = '#f8f8f2',
        background = '#282a36',
        cursor_bg = '#f8f8f2',
        cursor_fg = '#282a36',
        cursor_border = '#f8f8f2',
        selection_fg = '#f8f8f2',
        selection_bg = '#44475a',
        scrollbar_thumb = '#6272a4',
        ansi = { '#21222c', '#ff5555', '#50fa7b', '#f1fa8c', '#bd93f9', '#ff79c6', '#8be9fd', '#bfbfbf' },
        brights = { '#6272a4', '#ff6e6e', '#69ff94', '#ffffa5', '#d6acff', '#ff92df', '#a4ffff', '#ffffff' },
        quick_select_label_bg = { Color = '#bd93f9' },
        quick_select_label_fg = { Color = '#282a36' },
        quick_select_match_bg = { Color = '#f1fa8c' },
        quick_select_match_fg = { Color = '#282a36' },
        tab_bar = {
            background = '#21222c',
            inactive_tab_edge = '#6272a4',
            active_tab = { bg_color = '#bd93f9', fg_color = '#282a36' },
            inactive_tab = { bg_color = '#44475a', fg_color = '#f8f8f2' },
            inactive_tab_hover = { bg_color = '#44475a', fg_color = '#f8f8f2', italic = true },
            new_tab = { bg_color = '#44475a', fg_color = '#f8f8f2' },
            new_tab_hover = { bg_color = '#44475a', fg_color = '#ffffff', italic = true },
        },
    },
    midnight = {
        foreground = '#cccccc',
        background = '#1a1a1a',
        cursor_bg = '#98fb98',
        cursor_fg = '#1a1a1a',
        cursor_border = '#98fb98',
        selection_fg = '#ffffff',
        selection_bg = '#444444',
        scrollbar_thumb = '#666666',
        ansi = { '#4d4d4d', '#ff6b6b', '#98fb98', '#f0e68c', '#87ceeb', '#dda0dd', '#8fbc8f', '#cccccc' },
        brights = { '#666666', '#ff6b6b', '#98fb98', '#f0e68c', '#87ceeb', '#dda0dd', '#8fbc8f', '#ffffff' },
        quick_select_label_bg = { Color = '#f0e68c' },
        quick_select_label_fg = { Color = '#1a1a1a' },
        quick_select_match_bg = { Color = '#98fb98' },
        quick_select_match_fg = { Color = '#1a1a1a' },
        tab_bar = {
            background = '#1a1a1a',
            inactive_tab_edge = '#444444',
            active_tab = { bg_color = '#98fb98', fg_color = '#1a1a1a' },
            inactive_tab = { bg_color = '#2d2d2d', fg_color = '#888888' },
            inactive_tab_hover = { bg_color = '#2d2d2d', fg_color = '#cccccc', italic = true },
            new_tab = { bg_color = '#2d2d2d', fg_color = '#888888' },
            new_tab_hover = { bg_color = '#2d2d2d', fg_color = '#cccccc', italic = true },
        },
    },
    nord = {
        foreground = '#eceff4',
        background = '#2e3440',
        cursor_bg = '#88c0d0',
        cursor_fg = '#2e3440',
        cursor_border = '#88c0d0',
        selection_fg = '#eceff4',
        selection_bg = '#4c566a',
        scrollbar_thumb = '#4c566a',
        ansi = { '#3b4252', '#bf616a', '#a3be8c', '#ebcb8b', '#81a1c1', '#b48ead', '#88c0d0', '#e5e9f0' },
        brights = { '#4c566a', '#bf616a', '#a3be8c', '#ebcb8b', '#81a1c1', '#b48ead', '#8fbcbb', '#eceff4' },
        quick_select_label_bg = { Color = '#ebcb8b' },
        quick_select_label_fg = { Color = '#2e3440' },
        quick_select_match_bg = { Color = '#88c0d0' },
        quick_select_match_fg = { Color = '#2e3440' },
        tab_bar = {
            background = '#3b4252',
            inactive_tab_edge = '#4c566a',
            active_tab = { bg_color = '#88c0d0', fg_color = '#2e3440' },
            inactive_tab = { bg_color = '#3b4252', fg_color = '#d8dee9' },
            inactive_tab_hover = { bg_color = '#3b4252', fg_color = '#eceff4', italic = true },
            new_tab = { bg_color = '#3b4252', fg_color = '#d8dee9' },
            new_tab_hover = { bg_color = '#3b4252', fg_color = '#eceff4', italic = true },
        },
    },
    gruvbox = {
        foreground = '#ebdbb2',
        background = '#282828',
        cursor_bg = '#d79921',
        cursor_fg = '#282828',
        cursor_border = '#d79921',
        selection_fg = '#ebdbb2',
        selection_bg = '#504945',
        scrollbar_thumb = '#504945',
        ansi = { '#282828', '#cc241d', '#98971a', '#d79921', '#458588', '#b16286', '#689d6a', '#a89984' },
        brights = { '#928374', '#fb4934', '#b8bb26', '#fabd2f', '#83a598', '#d3869b', '#8ec07c', '#ebdbb2' },
        quick_select_label_bg = { Color = '#d79921' },
        quick_select_label_fg = { Color = '#282828' },
        quick_select_match_bg = { Color = '#689d6a' },
        quick_select_match_fg = { Color = '#282828' },
        tab_bar = {
            background = '#282828',
            inactive_tab_edge = '#504945',
            active_tab = { bg_color = '#fabd2f', fg_color = '#282828' },
            inactive_tab = { bg_color = '#3c3836', fg_color = '#a89984' },
            inactive_tab_hover = { bg_color = '#3c3836', fg_color = '#ebdbb2', italic = true },
            new_tab = { bg_color = '#3c3836', fg_color = '#a89984' },
            new_tab_hover = { bg_color = '#3c3836', fg_color = '#ebdbb2', italic = true },
        },
    },
    tokyo = {
        foreground = '#c0caf5',
        background = '#1a1b26',
        cursor_bg = '#c0caf5',
        cursor_fg = '#1a1b26',
        cursor_border = '#c0caf5',
        selection_fg = '#c0caf5',
        selection_bg = '#292e42',
        scrollbar_thumb = '#414868',
        ansi = { '#15161e', '#f7768e', '#9ece6a', '#e0af68', '#7aa2f7', '#bb9af7', '#7dcfff', '#a9b1d6' },
        brights = { '#414868', '#f7768e', '#9ece6a', '#e0af68', '#7aa2f7', '#bb9af7', '#7dcfff', '#c0caf5' },
        quick_select_label_bg = { Color = '#e0af68' },
        quick_select_label_fg = { Color = '#1a1b26' },
        quick_select_match_bg = { Color = '#7dcfff' },
        quick_select_match_fg = { Color = '#1a1b26' },
        tab_bar = {
            background = '#16161e',
            inactive_tab_edge = '#414868',
            active_tab = { bg_color = '#7aa2f7', fg_color = '#1a1b26' },
            inactive_tab = { bg_color = '#24283b', fg_color = '#565f89' },
            inactive_tab_hover = { bg_color = '#24283b', fg_color = '#c0caf5', italic = true },
            new_tab = { bg_color = '#24283b', fg_color = '#565f89' },
            new_tab_hover = { bg_color = '#24283b', fg_color = '#c0caf5', italic = true },
        },
    },
    solarized = {
        foreground = '#839496',
        background = '#002b36',
        cursor_bg = '#93a1a1',
        cursor_fg = '#002b36',
        cursor_border = '#93a1a1',
        selection_fg = '#839496',
        selection_bg = '#073642',
        scrollbar_thumb = '#586e75',
        ansi = { '#073642', '#dc322f', '#859900', '#b58900', '#268bd2', '#d33682', '#2aa198', '#eee8d5' },
        brights = { '#002b36', '#cb4b16', '#586e75', '#657b83', '#839496', '#6c71c4', '#93a1a1', '#fdf6e3' },
        quick_select_label_bg = { Color = '#b58900' },
        quick_select_label_fg = { Color = '#002b36' },
        quick_select_match_bg = { Color = '#2aa198' },
        quick_select_match_fg = { Color = '#002b36' },
        tab_bar = {
            background = '#002b36',
            inactive_tab_edge = '#586e75',
            active_tab = { bg_color = '#b58900', fg_color = '#002b36' },
            inactive_tab = { bg_color = '#073642', fg_color = '#657b83' },
            inactive_tab_hover = { bg_color = '#073642', fg_color = '#839496', italic = true },
            new_tab = { bg_color = '#073642', fg_color = '#657b83' },
            new_tab_hover = { bg_color = '#073642', fg_color = '#839496', italic = true },
        },
    },
}

local config = wezterm.config_builder()

-- =================================================================
-- ===                1. HELPER FUNCTIONS                        ===
-- =================================================================

-- Persistent Tab Group state helper functions
local function read_tab_groups()
    local path = wezterm.config_dir .. "/.wezterm_tab_groups.json"
    local file = io.open(path, "r")
    if not file then return {} end
    local content = file:read("*all")
    file:close()
    
    local success, data = pcall(function()
        return wezterm.json_parse(content) or wezterm.json_decode(content)
    end)
    return success and data or {}
end

local function save_tab_groups(data)
    local path = wezterm.config_dir .. "/.wezterm_tab_groups.json"
    local file = io.open(path, "w")
    if not file then return end
    
    -- Clean up dead tabs so the state file doesn't grow forever
    local active_tab_ids = {}
    local success, mux_windows = pcall(wezterm.mux.all_windows)
    if success and mux_windows then
        for _, w in ipairs(mux_windows) do
            local tabs = w:tabs()
            for _, t in ipairs(tabs) do
                active_tab_ids[tostring(t:tab_id())] = true
            end
        end
        for k, _ in pairs(data) do
            if not active_tab_ids[k] then
                data[k] = nil
            end
        end
    end

    local success_encode, content = pcall(function()
        return wezterm.json_encode(data)
    end)
    if success_encode and content then
        file:write(content)
    end
    file:close()
end

-- Helper to list existing resurrect states by scanning the filesystem
local function get_resurrect_list(state_type)
    local home = os.getenv("HOME")
    local pattern = home .. "/.local/share/wezterm/plugins/*/state/" .. state_type .. "/*.json"
    local files = wezterm.glob(pattern)
    local names = {}
    for _, file in ipairs(files) do
        local name = file:match("([^/]+)%.json$")
        if name and name ~= "" then
            table.insert(names, name)
        end
    end
    return #names > 0 and table.concat(names, ", ") or "None"
end

-- REUSABLE: Save Entire Workspace
local function save_workspace_state(window, pane)
    local existing = get_resurrect_list("workspace")
    window:perform_action(act.PromptInputLine {
        description = 'Existing Workspaces: ' .. existing .. '\n\nEnter name for this entire workspace:',
        action = wezterm.action_callback(function(win, p, line)
            if line and #line > 0 then
                -- Capture the state of ALL windows and tabs
                local state = resurrect.workspace_state.get_workspace_state()
                -- Save as "workspace" type with your custom name
                resurrect.state_manager.save_state(state, "workspace", line)
                win:toast_notification('WezTerm', 'Workspace saved: ' .. line, nil, 1000)
            end
        end),
    }, pane)
end

-- FIXED: Save ONLY the current Window (Specifically for "go test" isolation)
--[[
local function save_window_state(window, pane)
    -- BUG FIX: You must explicitly pass "window" as the second argument
    -- so that it appears correctly in the Restore list.
    local state = resurrect.window_state.get_window_state(window:mux_window())
    resurrect.state_manager.save_state(state, "window") 
    window:toast_notification('WezTerm', 'Window Session Saved', nil, 500)
end
]]--
-- REUSABLE: Save the current window with a custom name
local function save_window_state(window, pane)
    local existing = get_resurrect_list("window")
    window:perform_action(act.PromptInputLine {
        description = 'Existing Windows: ' .. existing .. '\n\nEnter name for this window session:',
        action = wezterm.action_callback(function(win, p, line)
            if line then
                local state = resurrect.window_state.get_window_state(win:mux_window())
                -- Pass the line as the name. The plugin handles the directory logic.
                resurrect.state_manager.save_state(state, line)
                win:toast_notification('WezTerm', 'Saved as: ' .. line, nil, 500)
            end
        end),
    }, pane)
end

-- REUSABLE: Restore Session
local function restore_session_state(window, pane)
    resurrect.fuzzy_loader.fuzzy_load(window, pane, function(id, label)
        local type = string.match(id, "^([^/]+)")
        id = string.match(id, "([^/]+)$")
        id = string.match(id, "(.+)%..+$")
        
        local opts = {
            window = window:mux_window(),
            relative = true,
            restore_text = true,
            on_pane_restore = resurrect.tab_state.default_on_pane_restore,
        }

        if type == "workspace" then
            local state = resurrect.state_manager.load_state(id, "workspace")
            resurrect.workspace_state.restore_workspace(state, opts)
        elseif type == "window" then
            local state = resurrect.state_manager.load_state(id, "window")
            resurrect.window_state.restore_window(pane:window(), state, opts)
        elseif type == "tab" then
            local state = resurrect.state_manager.load_state(id, "tab")
            resurrect.tab_state.restore_tab(pane:tab(), state, opts)
        end
    end)
end

-- REUSABLE: Built-in Delete Session (from README)
local function delete_session_state(window, pane)
    resurrect.fuzzy_loader.fuzzy_load(window, pane, function(id)
        resurrect.state_manager.delete_state(id)
        window:toast_notification('WezTerm', 'Deleted session: ' .. id, nil, 500)
    end, {
        title = "Delete State",
        fuzzy_description = "Search State to Delete: ",
        is_fuzzy = true,
    })
end

-- =================================================================
-- ===                2. CORE CONFIGURATION                      ===
-- =================================================================
-- GLITCH FIX: Helps WezTerm calculate cell widths for prompt icons like [Gunir]
config.unicode_version = 14
-- config.font_shaper = "Allsorts" -- Uncomment this if the cursor still gets stuck

-- FONT CONFIGURATION (Global Perf Fix)
config.harfbuzz_features = { 'calt=0', 'clig=0', 'liga=0' }
config.font = wezterm.font_with_fallback({
    'JetBrains Mono',
    { family = 'Symbols Nerd Font', scale = 0.8 },
})

config.hyperlink_rules = {}

-- HARDWARE & RESOURCES
config.front_end = "WebGpu"
config.webgpu_power_preference = "LowPower"
config.animation_fps = 1
config.max_fps = 20
config.status_update_interval = 1000
config.scrollback_lines = 200000
config.swallow_mouse_click_on_pane_focus = true
config.check_for_updates = false
config.audible_bell = "Disabled"

-- Set Bash as the default shell
config.default_prog = { '/bin/bash' }
-- Set Zsh as the default shell
--config.default_prog = { '/usr/bin/zsh', '-l' }

config.show_new_tab_button_in_tab_bar = false

-- Apply selected theme colors
local theme = themes[current_theme]
config.colors = theme

-- Dynamic titlebar colors based on theme
config.window_frame = {
    font = wezterm.font { family = 'Roboto', weight = 'Bold' },
    font_size = 12.0,
    active_titlebar_bg = theme.background,
    inactive_titlebar_bg = theme.background,
}

-- Add this to your config for a much thinner, cell-aligned tab bar
config.use_fancy_tab_bar = false

-- This ensures your tabs can grow up to 1000 characters if needed 
-- (useful when combined with the stretching logic above).
config.tab_max_width = 1000
config.enable_scroll_bar = true

-- =================================================================
-- ===                3. TABS & EVENTS                           ===
-- =================================================================

-- =================================================================
-- ===              TAB GROUP COLORS                             ===
-- =================================================================
-- A named palette for tab group highlighting.
-- Keys are the labels shown in the ALT+G picker; values are { bg, fg }.
local TAB_GROUP_COLORS = {
    red     = { bg = '#7a1b1b', fg = '#ffcccc' },
    orange  = { bg = '#7a4200', fg = '#ffd9a0' },
    yellow  = { bg = '#6b5c00', fg = '#fff3a0' },
    green   = { bg = '#1b4d1b', fg = '#aaffaa' },
    teal    = { bg = '#0d4040', fg = '#a0ffee' },
    blue    = { bg = '#0d2e6b', fg = '#a0c4ff' },
    purple  = { bg = '#3b1b6b', fg = '#d4aaff' },
    pink    = { bg = '#6b1b44', fg = '#ffb3d4' },
}

local tab_stack = {}
local function update_stack(tab_id)
    for i, id in ipairs(tab_stack) do
        if id == tab_id then table.remove(tab_stack, i) break end
    end
    table.insert(tab_stack, 1, tab_id)
end

wezterm.on('format-tab-title', function(tab, tabs, panes, cfg, hover, max_width)
    if tab.is_active then update_stack(tab.tab_id) end
    local title = tab.tab_title and #tab.tab_title > 0 and tab.tab_title or tab.active_pane.title

    -- Read from persistent JSON file instead of user vars (which fail to update immediately)
    local tab_colors = read_tab_groups()
    local group_color = tab_colors[tostring(tab.tab_id)]
    if group_color and TAB_GROUP_COLORS[group_color] then
        local colors = TAB_GROUP_COLORS[group_color]
        -- Background-only colorization: the group color is the whole indicator.
        return {
            { Background = { Color = colors.bg } },
            { Foreground = { Color = colors.fg } },
            { Text = ' ' .. title .. ' ' },
        }
    end

    -- Default rendering (no group)
    local theme_colors = themes[current_theme].tab_bar
    local bg = tab.is_active and theme_colors.active_tab.bg_color or theme_colors.inactive_tab.bg_color
    local fg = tab.is_active and theme_colors.active_tab.fg_color or theme_colors.inactive_tab.fg_color
    return {
        { Background = { Color = bg } },
        { Foreground = { Color = fg } },
        { Text = ' ' .. title .. ' ' },
    }
end)

-- =================================================================
-- ===                4. KEY BINDINGS                            ===
-- =================================================================

config.keys = {
      {
        key = 'phys:F11',
        mods = '',
        action = wezterm.action.ToggleFullScreen,
    },
    -- Cycle Theme (Ctrl+Shift+T)
    {
        key = 'phys:F2',
        mods = 'CTRL|SHIFT',
        action = wezterm.action_callback(function(window, pane)
            local theme_names = {}
            for name, _ in pairs(themes) do table.insert(theme_names, name) end
            window:perform_action(act.InputSelector {
                title = "Switch Theme",
                choices = theme_names,
                action = wezterm.action_callback(function(win, p, id)
                    if id then
                        current_theme = id
                        win:toast_notification('WezTerm', 'Theme: ' .. id, nil, 1000)
                        win:reload_configuration()
                    end
                end),
            }, pane)
        end),
    },
    -- CTRL + BACKSPACE: Delete word backwards (Greedy)
    {
        key = 'Backspace',
        mods = 'CTRL',
        action = act.SendKey { key = 'w', mods = 'CTRL' },
    },

    -- CTRL + DELETE: Delete word forwards (Greedy)
    {
        key = 'Delete',
        mods = 'CTRL',
        action = act.SendKey { key = 'd', mods = 'ALT' },
    },
    
    -- (Optional) SHIFT + CTRL + BACKSPACE: Delete entire line 
    {
        key = 'Backspace',
        mods = 'SHIFT|CTRL',
        action = act.SendKey { key = 'u', mods = 'CTRL' },
    },
    {
        key = 'Enter',
        mods = 'SHIFT',
        action = act.SendKey { key = 'j', mods = 'CTRL' },
    },
    {
        key = 'Enter',
        mods = 'ALT',
        action = act.SendKey { key = 'j', mods = 'CTRL' },
    },
    { key = 'k', mods = 'CTRL|SHIFT', action = act.ResetTerminal },
    
    -- Rename Tab
    {
        key = 't', mods = 'ALT',
        action = wezterm.action.PromptInputLine {
            description = 'Enter new name for tab',
            action = wezterm.action_callback(function(window, pane, line)
                if line then window:active_tab():set_title(line) end
            end),
        },
    },

    -- Tab Group Color (ALT+G)
    {
        key = 'g', mods = 'ALT',
        action = wezterm.action_callback(function(window, pane)
            local choices = { { id = 'clear', label = '✕  Clear Group Color' } }
            for name, colors in pairs(TAB_GROUP_COLORS) do
                table.insert(choices, { id = name, label = '●  ' .. name })
            end
            table.sort(choices, function(a, b) return a.label < b.label end)

            window:perform_action(act.InputSelector {
                title = 'Set Tab Group Color',
                choices = choices,
                fuzzy = true,
                action = wezterm.action_callback(function(win, p, id)
                    local tab_id = win:active_tab():tab_id()
                    local data = read_tab_groups()
                    if id == 'clear' then
                        data[tostring(tab_id)] = nil
                    elseif id then
                        data[tostring(tab_id)] = id
                    end
                    save_tab_groups(data)
                    win:reload_configuration()
                end),
            }, pane)
        end),
    },

    -- Tab Navigation
    { key = 'LeftArrow', mods = 'ALT', action = act.ActivateTabRelative(-1) },
    { key = 'RightArrow', mods = 'ALT', action = act.ActivateTabRelative(1) },

    { key = 'UpArrow', mods = 'ALT', action = act.ActivatePaneDirection 'Up' },
    { key = 'DownArrow', mods = 'ALT', action = act.ActivatePaneDirection 'Down' },

    -- Tab Movement
    { key = 'LeftArrow', mods = 'ALT|SHIFT', action = act.MoveTabRelative(-1) },
    { key = 'RightArrow', mods = 'ALT|SHIFT', action = act.MoveTabRelative(1) },

    -- Font Size
    { key = '=', mods = 'CTRL', action = act.IncreaseFontSize },
    { key = '-', mods = 'CTRL', action = act.DecreaseFontSize },
    { key = '0', mods = 'CTRL', action = act.ResetFontSize },

    -- Zoom & Resize
    { key = 'phys:F1', mods = '', action = act.TogglePaneZoomState },
    { key = 'r', mods = 'ALT', action = act.ActivateKeyTable { name = 'resize_pane', one_shot = false } },

    -- RESURRECT / SESSION KEYS
    -- Wrapped in anonymous functions to prevent startup errors
    {
        key = "s", mods = "ALT",
        action = wezterm.action_callback(function(win, pane) save_workspace_state(win, pane) end),
    },
    {
        key = "S", mods = "ALT|SHIFT", 
        action = wezterm.action_callback(function(win, pane) save_window_state(win, pane) end),
    },
    {
        key = "r", mods = "ALT",
        action = wezterm.action_callback(function(win, pane) restore_session_state(win, pane) end),
    },

    -- Copy All
    {
        key = 'a', mods = 'CTRL',
        action = wezterm.action_callback(function(window, pane)
            local dims = pane:get_dimensions()
            local txt = pane:get_text_from_region(0, dims.scrollback_top, 0, dims.scrollback_top + dims.scrollback_rows)
            window:copy_to_clipboard(txt:match('^%s*(.-)%s*$'))
        end)
    },

    -- Recent Tabs (Ctrl + Tab)
    {
        key = 'Tab', mods = 'CTRL',
        action = wezterm.action_callback(function(window, pane)
            if #tab_stack > 1 then
                local target_id = tab_stack[2]
                for _, t in ipairs(window:mux_window():tabs()) do
                    if t:tab_id() == target_id then t:activate() return end
                end
            end
        end),
    },

    -- Visual Tab Switcher (Ctrl + Shift + Tab)
    {
        key = 'Tab', mods = 'CTRL|SHIFT',
        action = act.Multiple {
            wezterm.action_callback(function(window, pane)
                local all_tabs = window:mux_window():tabs()
                local tab_map = {}
                for _, t in ipairs(all_tabs) do tab_map[t:tab_id()] = t end

                local choices = {}
                for _, id in ipairs(tab_stack) do
                    local t = tab_map[id]
                    if t then
                        table.insert(choices, { id = tostring(id), label = t:get_title() or t:active_pane():get_title() })
                    end
                end
                if #choices > 1 then table.insert(choices, table.remove(choices, 1)) end

                window:perform_action(act.InputSelector {
                    title = "Recent Tabs",
                    choices = choices,
                    alphabet = "123456789",
                    action = wezterm.action_callback(function(win, p, id)
                        if id then
                            local tid = tonumber(id)
                            for _, t in ipairs(all_tabs) do
                                if t:tab_id() == tid then t:activate() break end
                            end
                        end
                        win:perform_action(act.PopKeyTable, p)
                    end),
                }, pane)
            end),
            act.ActivateKeyTable { name = 'tab_selector_mode', one_shot = false },
        },
    },
}

-- =================================================================
-- ===                5. MOUSE & MENU                            ===
-- =================================================================

config.mouse_bindings = {
    {
        event = { Up = { streak = 1, button = 'Left' } },
        mods = 'NONE',
        action = act.CompleteSelection 'PrimarySelection',
    },
    -- Alt + WheelUp to scroll up by 1 page
    {
        event = { Down = { streak = 1, button = { WheelUp = 1 } } },
        mods = 'ALT',
        action = act.ScrollByPage(-1),
    },
    -- Alt + WheelDown to scroll down by 1 page
    {
        event = { Down = { streak = 1, button = { WheelDown = 1 } } },
        mods = 'ALT',
        action = act.ScrollByPage(1),
    },
    {
        event = { Up = { streak = 1, button = 'Right' } },
        mods = 'NONE',
        action = wezterm.action_callback(function(window, pane)
            local has_selection = window:get_selection_text_for_pane(pane) ~= ""
            local menu_choices = {}

            -- BUILD MENU
            if has_selection then table.insert(menu_choices, { label = 'Copy Selection', id = 'copy' }) end
            table.insert(menu_choices, { label = 'Paste', id = 'paste' })
            table.insert(menu_choices, { label = 'Copy All Output', id = 'copy_all' })
            table.insert(menu_choices, { label = 'Copy All (Content Only)', id = 'copy_clean' })
            
            table.insert(menu_choices, { label = 'Split Vertically (Right)', id = 'split_right' })
            --table.insert(menu_choices, { label = 'Split Vertically (Left)', id = 'split_left' })
            table.insert(menu_choices, { label = 'Split Horizontally (Bottom)', id = 'split_down' })
            --table.insert(menu_choices, { label = 'Split Horizontally (Top)', id = 'split_up' })
            table.insert(menu_choices, { label = 'Toggle Zoom', id = 'zoom' })

            -- EXTRAS
            table.insert(menu_choices, { label = 'Save Workspace', id = 'save_workspace' })
            table.insert(menu_choices, { label = 'Save Window Only', id = 'save_window' })
            table.insert(menu_choices, { label = 'Restore Session', id = 'restore_session' })
            table.insert(menu_choices, { label = 'Delete Session', id = 'delete_session' })
            table.insert(menu_choices, { label = 'Search', id = 'search' })
            table.insert(menu_choices, { label = 'Reload Config', id = 'reload' })
            table.insert(menu_choices, { label = 'Reset Terminal Tab', id = 'reset_term' }) -- NEW
            table.insert(menu_choices, { label = 'Clear Terminal', id = 'clear' })
            table.insert(menu_choices, { label = 'Close Pane', id = 'close_pane' })

            window:perform_action(act.InputSelector {
                action = wezterm.action_callback(function(win, p, id, label)
                    if not id then return end

                    if id == 'copy' then 
                        win:perform_action(act.CopyTo 'Clipboard', p)
                        win:perform_action(act.ClearSelection, p)
                    elseif id == 'paste' then win:perform_action(act.PasteFrom 'Clipboard', p)
                    elseif id == 'clear' then p:send_text("clear\r")
                    elseif id == 'copy_all' then
                        local dims = p:get_dimensions()
                        local txt = p:get_text_from_region(0, dims.scrollback_top, 0, dims.scrollback_top + dims.scrollback_rows)
                        win:copy_to_clipboard(txt:match('^%s*(.-)%s*$'))
                        win:toast_notification('WezTerm', 'All output copied!', nil, 500)
                    elseif id == 'copy_clean' then
                        local dims = p:get_dimensions()
                        local txt = p:get_text_from_region(0, dims.scrollback_top, 0, dims.scrollback_top + dims.scrollback_rows)
                        txt = txt:gsub("^[%w]+@[%w]+:.-%$%s*", ""):gsub("[\r\n]+[%w]+@[%w]+:.-%$%s*", "\n")
                        win:copy_to_clipboard(txt:match('^%s*(.-)%s*$'))
                    
                    -- SESSION HELPERS
                    elseif id == 'save_workspace' then save_workspace_state(win, p)
                    elseif id == 'save_window' then save_window_state(win, p)
                    elseif id == 'restore_session' then 
                        -- Force close menu overlay before opening fuzzy loader
                        win:perform_action(act.InputSelector { action = wezterm.action_callback(function() end), choices = {} }, p)
                        wezterm.sleep_ms(500)
                        restore_session_state(win, p)
                    -- Inside the action_callback logic:
                    elseif id == 'delete_session' then 
                        -- 1. Close the current menu overlay
                        win:perform_action(act.InputSelector { 
                            action = wezterm.action_callback(function() end), 
                            choices = {} 
                        }, p)
                        
                        -- 2. Wait as requested to ensure UI focus reset
                        wezterm.sleep_ms(500)
                        
                        -- 3. Trigger the deletion fuzzy finder
                        delete_session_state(win, p)
                    
                    elseif id == 'split_right' then win:perform_action(act.SplitHorizontal { domain = 'CurrentPaneDomain' }, p)
                    elseif id == 'split_left' then win:perform_action(act.SplitHorizontal { domain = 'CurrentPaneDomain', direction = 'Left' }, p)
                    elseif id == 'split_down' then win:perform_action(act.SplitVertical { domain = 'CurrentPaneDomain' }, p)
                    elseif id == 'split_up' then win:perform_action(act.SplitVertical { domain = 'CurrentPaneDomain', direction = 'Up' }, p)
                    elseif id == 'zoom' then win:perform_action(act.TogglePaneZoomState, p)
                    elseif id == 'close_pane' then win:perform_action(act.CloseCurrentPane { confirm = true }, p)
                    elseif id == 'reload' then win:perform_action(act.ReloadConfiguration, p)
                    elseif id == 'reset_term' then win:perform_action(act.ResetTerminal, p) -- NEW LOGIC

                    -- SEARCH (Bulletproof)
                    elseif id == 'search' then
                        local selection = win:get_selection_text_for_pane(p)
                        win:perform_action(wezterm.action.InputSelector { action = wezterm.action_callback(function() end), choices = {} }, p)
                        if selection ~= "" then
                            win:perform_action(act.Search { CaseInSensitiveString = selection }, p)
                        else
                            win:perform_action(act.Search 'CurrentSelectionOrEmptyString', p)
                        end
                    end
                    win:perform_action(act.CopyMode 'Close', p)
                end),
                title = 'Context Menu',
                choices = menu_choices,
                alphabet = '123456789',
                fuzzy = true,
            }, pane)
        end),
    },
}

-- =================================================================
-- ===                6. STYLING & COLORS                        ===
-- =================================================================

config.key_tables = {
  resize_pane = {
    { key = 'LeftArrow', action = act.AdjustPaneSize { 'Left', 1 } },
    { key = 'h', action = act.AdjustPaneSize { 'Left', 1 } },
    { key = 'RightArrow', action = act.AdjustPaneSize { 'Right', 1 } },
    { key = 'l', action = act.AdjustPaneSize { 'Right', 1 } },
    { key = 'UpArrow', action = act.AdjustPaneSize { 'Up', 1 } },
    { key = 'k', action = act.AdjustPaneSize { 'Up', 1 } },
    { key = 'DownArrow', action = act.AdjustPaneSize { 'Down', 1 } },
    { key = 'j', action = act.AdjustPaneSize { 'Down', 1 } },
    { key = 'Escape', action = 'PopKeyTable' },
  },
}

return config