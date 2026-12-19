-- Hotkeys for the preinstalled web apps in China, on the keys the global ones
-- use for the services they stand in for (docs/regions.md).
o.bind("SUPER + SHIFT + A", "DeepSeek", { webapp = "https://chat.deepseek.com/" })
o.bind("SUPER + SHIFT + ALT + A", "Qwen", { webapp = "https://www.qianwen.com/" })
o.bind("SUPER + SHIFT + Y", "Bilibili", { webapp = "https://www.bilibili.com/" })
o.bind("SUPER + SHIFT + S", "Amap", { webapp = "https://www.amap.com/", focus = true })
o.bind("SUPER + SHIFT + X", "Weibo", { webapp = "https://weibo.com/" })
o.bind("SUPER + SHIFT + M", "NetEase Cloud Music", { webapp = "https://music.163.com/", focus = true })
-- WeChat is x86 only, so ARM gets no key that would offer an install that
-- can't succeed, as Install > Service leaves its row out there. The kernel's
-- uname -m is read as a file, so loading the config never waits on a command.
local arch_path = os.getenv("OMARCHY_ARCH_FILE")
if not arch_path or arch_path == "" then
  arch_path = "/proc/sys/kernel/arch"
end
local arch_file = io.open(arch_path, "r")
local arch = arch_file and arch_file:read("*l")
if arch_file then
  arch_file:close()
end
if not arch or arch == "x86_64" then
  o.bind("SUPER + SHIFT + G", "WeChat", { omarchy = "wechat" })
end
