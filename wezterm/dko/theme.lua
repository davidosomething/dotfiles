local notifier = require("dko/notifier")

--- Theme

local xdg_state_home = os.getenv("XDG_STATE_HOME")
  or os.getenv("HOME") .. "/.local/state"

---Other applications, such as neovim, may READ and watch for changes to this
---file
local colorscheme_file = ("%s/wezterm-colorscheme.txt"):format(xdg_state_home)

local themes = {
  dark = {
    scheme = "Twilight (base16)",
    -- Goldenrod: the default thumb (#222222) is invisible against
    -- Twilight's base00 background (#1e1e1e). WezTerm draws no
    -- scrollbar track, only the thumb.
    scrollbar_thumb = "#DAA520",
  },
  light = {
    scheme = "Solarized (light) (terminal.sexy)",
    -- Darkgoldenrod: visible against the light background
    scrollbar_thumb = "#B8860B",
  },
}

local M = {}

---Sync the config with contents of the colorscheme_file
---@return table -- one of themes.dark or themes.light
M.read = function()
  local file_handle, err, err_code = io.open(colorscheme_file, "r")
  if file_handle then
    local key = file_handle:read()
    file_handle:close()
    if key and themes[key] then
      return themes[key]
    end
  end

  --- "No such file or directory" is okay
  if err_code ~= 2 then
    notifier.os(("Error reading %s: %s"):format(colorscheme_file, err))
  end

  -- fallback
  return themes.dark
end

---@param next_mode string
M.write = function(next_mode)
  local file_handle, err = io.open(colorscheme_file, "w")
  if file_handle then
    file_handle:write(next_mode)
    file_handle:close()
    return
  end
  local reason = err or "Reason unknown"
  notifier.os(
    ("Could not update %s to %s: %s"):format(
      colorscheme_file,
      next_mode,
      reason
    )
  )
end

---@param win table
M.toggle = function(win)
  local ecfg = win:effective_config()
  local next_mode = ecfg.color_scheme == themes.light.scheme and "dark" or "light"
  local next_theme = themes[next_mode]
  local overrides = win:get_config_overrides() or {}
  overrides.color_scheme = next_theme.scheme
  overrides.colors = overrides.colors or {}
  overrides.colors.scrollbar_thumb = next_theme.scrollbar_thumb
  win:set_config_overrides(overrides)
  M.write(next_mode)
end

M.setup = function(config)
  local theme = M.read()
  config.color_scheme = theme.scheme
  local colors = config.colors or {}
  colors.scrollbar_thumb = theme.scrollbar_thumb
  config.colors = colors
end

return M
