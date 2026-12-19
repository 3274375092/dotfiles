local M = {}

function M.setup()
  require("base16-colorscheme").setup({
    -- Background tones
    base00 = "#021230", -- Default Background
    base01 = "#0c1f45", -- Lighter Background (status bars)
    base02 = "#0d2659", -- Selection Background
    base03 = "#5f656f", -- Comments, Invisibles
    -- Foreground tones
    base04 = "#afb1b6", -- Dark Foreground (status bars)
    base05 = "#f2f2f3", -- Default Foreground
    base06 = "#f2f2f3", -- Light Foreground
    base07 = "#f2f2f3", -- Lightest Foreground
    -- Accent colors
    base08 = "#fd4663", -- Variables, XML Tags, Errors
    base09 = "#f8c153", -- Integers, Constants
    base0A = "#5a3cf6", -- Classes, Search Background
    base0B = "#e2f96b", -- Strings, Diff Inserted
    base0C = "#9bf96b", -- Regex, Escape Chars
    base0D = "#b73cf6", -- Functions, Methods
    base0E = "#548bf7", -- Keywords, Storage
    base0F = "#0bfdd6", -- Deprecated, Embedded Tags
  })
end
--[[
primary: #548bf7
on_primary: #181d25
primary_container: #063593
on_primary_container: #cedefd
primary_fixed: #b6cdfc
primary_fixed_dim: #85acf9
on_primary_fixed: #21242c
on_primary_fixed_variant: #2b313b

secondary: #5a3cf6
on_secondary: #d6dde8
secondary_container: #18057b
on_secondary_container: #d6cefd
secondary_fixed: #c1b6fc
secondary_fixed_dim: #9885f9
on_secondary_fixed: #22212c
on_secondary_fixed_variant: #2e2b3b

tertiary: #b73cf6
on_tertiary: #0c1118
tertiary_container: #53057b
on_tertiary_container: #edcefd
tertiary_fixed: #e4b6fc
tertiary_fixed_dim: #d285f9
on_tertiary_fixed: #28212c
on_tertiary_fixed_variant: #352b3b

error: #fd4663
on_error: #181d25
error_container: #8f0118
on_error_container: #fecdd4

surface: #03163a
on_surface: #f2f2f3
surface_variant: #081e49
on_surface_variant: #afb1b6
surface_dim: #030f26
surface_bright: #0f2e6b
surface_container_lowest: #020b1c
surface_container_low: #051a42
surface_container: #0c1f45
surface_container_high: #0d2659
surface_container_highest: #122f68

outline: #5f656f
outline_variant: #5d6572
shadow: #000000
scrim: #000000

inverse_surface: #e3e5e8
inverse_on_surface: #242628
inverse_primary: #1b4eb1

background: #03163a
on_background: #f2f2f3

hued: #f7dc54
invert: #ab7408
invert: #a5c309
invert: #48c309
--]]

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
