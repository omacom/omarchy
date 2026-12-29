# Omarchy روی...

### مک‌های Apple Silicon

Omarchy برای Apple Silicon روی مک‌های M1 و M2 و M3 و MacBook Neo اجرا می‌شود و در کنار macOS نصب می‌شود. [Omarchy برای Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) را در فصل پشتیبانی از مک ببینید.

### Omarchy را روی مک امتحان کنید

[Try Omarchy](https://github.com/omacom/try-omarchy) ، Omarchy را در یک ماشین مجازی روی هر مک Apple Silicon با macOS 15 یا جدیدتر اجرا می‌کند، بدون اینکه لازم باشد چیزی را پارتیشن‌بندی کنید یا در کنار macOS نصب کنید.

### لپ‌تاپ‌های NVIDIA RTX Spark

ASUS ProArt P14 و Dell XPS 16 Creator Edition کاملاً پشتیبانی می‌شوند. با ISO مربوط به ARM نصب کنید، همان‌طور که در [شروع به کار](02-getting-started.md) آمده است. اول فریم‌ویر لپ‌تاپ را به‌روز کنید: روی فریم‌ویر پیش‌انتشار، GPU مربوط به NVIDIA نمی‌تواند راه بیفتد و دسکتاپ به‌جای آن توسط پردازنده رسم می‌شود.

### NVIDIA DGX Spark

DGX Spark دسکتاپ کامل Omarchy را اجرا می‌کند، پس می‌تواند کامپیوتر روزمره‌تان باشد و هم‌چنین جعبه‌ای برای [مدل‌های محلی](17-ai.md#local-models). با ISO مربوط به ARM نصب کنید.

### لپ‌تاپ‌های Snapdragon

با ISO مربوط به Snapdragon نصب کنید. ASUS Zenbook A14 و Zenbook A16 بهترین پشتیبانی را دارند و Lenovo Yoga Slim 7x درست پشت سر آن‌هاست. این‌ها هم کار می‌کنند: ASUS Zenbook 14 و Vivobook S 15 و S 16 و ProArt PZ13؛ Lenovo IdeaPad Slim 5x و IdeaCentre Mini؛ Microsoft Surface Laptop 7 و Surface Laptop 8 و Surface Pro 11؛ HP OmniBook X 14 و OmniBook 3؛ Acer Aspire 16 AI؛ Samsung Galaxy Book4 Edge 14؛ و Anduril BlueChip. برای اطلاعات بیشتر [Are We ARM Yet?](https://arewearmyet.com/) را ببینید.

Omarchy فریم‌ویر صدا، باتری و گرافیک مدل شما را نصب می‌کند، پس حتی روی ماشینی که هرگز Windows روی آن نبوده هم کار می‌کند.

### Raspberry Pi 4

Raspberry Pi 4 Model B ، Omarchy را از ISO مربوط به ARM اجرا می‌کند، با Bluetooth و نمایشگرهایی تا 1440p.

### VirtualBox

VirtualBox یک اجراکننده محبوب VM است. [می‌توانید Omarchy را داخل آن هم اجرا کنید](https://github.com/omacom/omarchy/discussions/176). اما عملکرد احتمالاً چندان عالی نخواهد بود.

### VMware Workstation on Windows 11

یک اجراکننده محبوب دیگر VM برای Windows. [Omarchy داخل آن هم راه‌اندازی شده است](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Steam Deck روی Arch اجرا می‌شود، یعنی می‌توانید Omarchy را روی Steam Deck خودتان اجرا کنید. Altynbek Orumbayev [یک اسکریپت کامل راه‌اندازی و توضیح نحوه انجام آن](https://github.com/aorumbayev/deckarchy) دارد. چقدر باحال است!

### NixOS

Omarchy در واقع Arch + Hyprland است، اما Henry Sipp [جوهره این راه‌اندازی را به NixOS پورت کرده است](https://github.com/henrysipp/omarchy-nix). پس اگر nix-pilled شده‌اید، این نقطه شروع خوبی است. ممکن است با آخرین تغییرات Omarchy به‌روز بماند یا نماند، اما با این حال خیلی باحال است!

### چیز دیگری!

اگر سعی دارید Omarchy را روی پیکربندی‌ای اجرا کنید که پیش‌فرض نیست، باید به کانال #omarchy-on-other در [Discord انجمن ما](https://discord.gg/tXFUdasqhY) بپیوندید.
