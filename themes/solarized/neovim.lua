-- Solarized status line: the mode in its colour, branch and position in blue
-- on base02, the middle transparent. solarized.nvim's own lualine theme writes
-- section b in base02, which vanishes once Omarchy clears that section's
-- background (lualine-transparent.lua).
local function solarized_lualine()
	local c = require("solarized.palette").solarized
	local b = { fg = c.blue, bg = c.base02, gui = "bold" }
	local function mode(color)
		return { a = { fg = c.base03, bg = color, gui = "bold" }, b = b, c = { fg = c.base1, bg = "None" } }
	end
	return {
		normal = mode(c.blue),
		insert = mode(c.green),
		visual = mode(c.magenta),
		replace = mode(c.red),
		command = mode(c.orange),
		terminal = mode(c.cyan),
		inactive = { a = { fg = c.base01, bg = c.base02 }, b = { fg = c.base01, bg = "None" }, c = { fg = c.base01, bg = "None" } },
	}
end

return {
	{
		"maxmx03/solarized.nvim",
		priority = 1000,
		-- Command line popup (noice) in blue instead of the dim separator grey;
		-- searches in yellow, Lua and help in their own accents.
		opts = {
			on_highlights = function(c)
				return {
					NoiceCmdlinePopupBorder = { fg = c.blue, bg = "NONE" },
					NoiceCmdlinePopupTitle = { fg = c.base03, bg = c.blue, bold = true },
					NoiceCmdlineIcon = { fg = c.blue, bg = "NONE" },
					NoiceCmdlinePopupBorderCmdline = { fg = c.blue },
					NoiceCmdlineIconCmdline = { fg = c.blue },
					NoiceCmdlinePopupTitleCmdline = { fg = c.base03, bg = c.blue, bold = true },
					NoiceCmdlinePopupBorderSearch = { fg = c.yellow },
					NoiceCmdlineIconSearch = { fg = c.yellow },
					NoiceCmdlinePopupTitleSearch = { fg = c.base03, bg = c.yellow, bold = true },
					NoiceCmdlinePopupBorderLua = { fg = c.cyan },
					NoiceCmdlineIconLua = { fg = c.cyan },
					NoiceCmdlinePopupBorderHelp = { fg = c.green },
					NoiceCmdlineIconHelp = { fg = c.green },
					NoiceCmdlinePopupBorderFilter = { fg = c.orange },
					NoiceCmdlineIconFilter = { fg = c.orange },
				}
			end,
		},
	},
	{
		"LazyVim/LazyVim",
		opts = {
			background = "dark",
			colorscheme = "solarized",
		},
	},
	{
		"nvim-lualine/lualine.nvim",
		opts = function(_, opts)
			opts.options = opts.options or {}
			local fallback = opts.options.theme or "auto"
			-- Checked on every rebuild, so a later switch to another theme falls back.
			opts.options.theme = function()
				if vim.g.colors_name == "solarized" then
					return solarized_lualine()
				end
				if type(fallback) == "function" then
					return fallback()
				end
				return require("lualine.utils.loader").load_theme(fallback)
			end
		end,
	},
}
