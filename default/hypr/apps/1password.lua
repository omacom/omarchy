-- 1Password 8.12 renamed its app id from "1Password" to the reverse-DNS form,
-- so match both to keep older installs floating too.
-- Its unlock and Quick Access popups resize themselves to fit their content,
-- so float 1Password without the shared 875x600 size.
o.window("^(1[pP]assword|com\\.onepassword\\.OnePassword)$", {
  no_screen_share = true,
  float = true,
  center = true,
})
