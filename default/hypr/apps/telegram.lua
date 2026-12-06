-- Prevent Telegram from stealing focus on new messages.
o.window("org.telegram.desktop", { focus_on_activate = false })

-- The media viewer is its own window. Tiled in the scrolling layout it becomes a
-- new column, and closing it focuses the next column instead of Telegram.
o.window({ class = "^org\\.telegram\\.desktop$", title = "^Media viewer$" }, { float = true, fullscreen = true })
