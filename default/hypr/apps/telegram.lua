-- Prevent Telegram from stealing focus on new messages.
o.window("org.telegram.desktop", { focus_on_activate = false })

-- Keep the viewer out of the scrolling layout so closing it refocuses the chat.
hl.window_rule({ match = { class = "^org\\.telegram\\.desktop$", title = "^Media viewer$" }, float = true })
