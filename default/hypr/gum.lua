-- Gum styling, given as ANSI palette numbers rather than theme hex values. The
-- terminal resolves a palette number against its own live palette when it draws,
-- so gum follows a theme switch in every terminal and multiplexer without the
-- environment being refreshed. No background is set except where a selection
-- needs one, so gum draws on the terminal's own background.
--
-- Omarchy's terminal templates map the palette as: 0 background, 4 blue,
-- 6 cyan, 7 foreground, 8 muted, 15 bright foreground. Only values whose gum
-- default is not already the terminal default are set here.
local gum = {
  -- Confirm
  GUM_CONFIRM_PROMPT_FOREGROUND = "4",
  GUM_CONFIRM_SELECTED_FOREGROUND = "0",
  GUM_CONFIRM_SELECTED_BACKGROUND = "4",
  GUM_CONFIRM_UNSELECTED_FOREGROUND = "7",
  GUM_CONFIRM_UNSELECTED_BACKGROUND = "0",

  -- Input
  GUM_INPUT_PROMPT_FOREGROUND = "4",
  GUM_INPUT_PLACEHOLDER_FOREGROUND = "8",
  GUM_INPUT_CURSOR_FOREGROUND = "15",
  GUM_INPUT_HEADER_FOREGROUND = "7",

  -- Choose
  GUM_CHOOSE_CURSOR_FOREGROUND = "4",
  GUM_CHOOSE_HEADER_FOREGROUND = "7",
  GUM_CHOOSE_SELECTED_FOREGROUND = "4",

  -- Filter
  GUM_FILTER_PROMPT_FOREGROUND = "4",
  GUM_FILTER_MATCH_FOREGROUND = "4",
  GUM_FILTER_INDICATOR_FOREGROUND = "4",
  GUM_FILTER_SELECTED_PREFIX_FOREGROUND = "4",
  GUM_FILTER_UNSELECTED_PREFIX_FOREGROUND = "8",
  GUM_FILTER_HEADER_FOREGROUND = "7",
  GUM_FILTER_PLACEHOLDER_FOREGROUND = "8",

  -- Table
  GUM_TABLE_BORDER_FOREGROUND = "8",
  GUM_TABLE_SELECTED_FOREGROUND = "4",

  -- Spin
  GUM_SPIN_SPINNER_FOREGROUND = "4",

  -- File
  GUM_FILE_CURSOR_FOREGROUND = "4",
  GUM_FILE_SYMLINK_FOREGROUND = "6",
  GUM_FILE_DIRECTORY_FOREGROUND = "4",
  GUM_FILE_PERMISSIONS_FOREGROUND = "8",
  GUM_FILE_SELECTED_FOREGROUND = "4",
  GUM_FILE_FILE_SIZE_FOREGROUND = "8",
  GUM_FILE_HEADER_FOREGROUND = "7",

  -- Pager
  GUM_PAGER_BORDER_FOREGROUND = "8",
  GUM_PAGER_LINE_NUMBER_FOREGROUND = "8",
  GUM_PAGER_MATCH_FOREGROUND = "4",
  GUM_PAGER_MATCH_HIGH_FOREGROUND = "0",
  GUM_PAGER_MATCH_HIGH_BACKGROUND = "4",
  GUM_PAGER_HELP_FOREGROUND = "8",

  -- Write
  GUM_WRITE_CURSOR_FOREGROUND = "15",
  GUM_WRITE_END_OF_BUFFER_FOREGROUND = "8",
  GUM_WRITE_LINE_NUMBER_FOREGROUND = "8",
  GUM_WRITE_HEADER_FOREGROUND = "7",
  GUM_WRITE_PLACEHOLDER_FOREGROUND = "8",
}

for key, value in pairs(gum) do
  hl.env(key, value)
end
