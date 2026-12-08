# سخت‌افزار پشتیبانی‌شده و ماشین‌های مجازی

روی یک PC با پردازندهٔ Intel یا AMD، Omarchy را با x86 ISO همان‌طور که در [نصب Omarchy](02-getting-started.md) توضیح داده شده است نصب می‌کنید. این فصل همه‌چیزهای دیگر را پوشش می‌دهد: ماشین‌های ARM و مک‌هایی که Omarchy پشتیبانی می‌کند، نحوهٔ امتحان کردن آن در یک ماشین مجازی، و پروژه‌های جامعه که آن را جلوتر می‌برند.

## ماشین‌های پشتیبانی‌شده

| ماشین | نحوهٔ نصب | یادداشت‌ها |
| --- | --- | --- |
| مک‌های Apple Silicon ‏(M1، M2، M3 و MacBook Neo) | از macOS، در کنار macOS | ببینید [Omarchy برای Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| مک‌های Intel | x86 ISO | جایگزین macOS می‌شود. ببینید [مک‌های Intel](05-mac-support.md#intel-macs) |
| لپ‌تاپ‌های NVIDIA RTX Spark | ARM ISO | ببینید [پایین](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | ببینید [پایین](#nvidia-dgx-spark) |
| لپ‌تاپ‌های Snapdragon | Snapdragon ISO | ببینید [پایین](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth و نمایشگرها تا 1440p |

### لپ‌تاپ‌های NVIDIA RTX Spark

ASUS ProArt P14 و Dell XPS 16 Creator Edition به‌طور کامل پشتیبانی می‌شوند. با ARM ISO نصب کنید، همان‌طور که در [نصب Omarchy](02-getting-started.md) آمده است.

اول میان‌افزار لپ‌تاپ را به‌روز کنید: روی میان‌افزار پیش‌انتشار، NVIDIA GPU نمی‌تواند شروع به کار کند و دسکتاپ به‌جای آن توسط پردازنده کشیده می‌شود.

### NVIDIA DGX Spark

DGX Spark دسکتاپ کامل Omarchy را اجرا می‌کند، پس می‌تواند کامپیوتر روزمرهٔ شما هم باشد و هم جعبه‌ای برای [مدل‌های محلی](32-ai.md#local-models). با ARM ISO نصب کنید. Suspend و hibernation روی این ماشین خاموش هستند، ببینید [power، sleep و hibernation](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### لپ‌تاپ‌های Snapdragon

با Snapdragon ISO نصب کنید. Omarchy میان‌افزار صدا، باتری و گرافیک مدل شما را نصب می‌کند، پس حتی روی ماشینی که هرگز Windows روی آن نبوده است هم کار می‌کند.

| چقدر خوب | مدل‌ها |
| --- | --- |
| بهترین پشتیبانی | ASUS Zenbook A14 و Zenbook A16 |
| درست پشت سر آن | Lenovo Yoga Slim 7x |
| این‌ها هم کار می‌کنند | ASUS Zenbook 14، Vivobook S 15 و S 16 و ProArt PZ13؛ Lenovo IdeaPad Slim 5x و IdeaCentre Mini؛ Microsoft Surface Laptop 7، Surface Laptop 8 و Surface Pro 11؛ HP OmniBook X 14 و OmniBook 3؛ Acer Aspire 16 AI؛ Samsung Galaxy Book4 Edge 14؛ Anduril BlueChip |

برای بیشتر ببینید [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B، Omarchy را از ARM ISO اجرا می‌کند، با Bluetooth و نمایشگرها تا 1440p.

## ماشین‌های مجازی

یک ماشین مجازی (VM) به شما اجازه می‌دهد Omarchy را داخل سیستم‌عاملی که همین حالا اجرا می‌کنید امتحان کنید، بدون اینکه چیزی روی دیسک‌تان نصب کنید.

| کجا | چگونه |
| --- | --- |
| مک Apple Silicon | [Omarchy را امتحان کنید](https://github.com/omacom/try-omarchy) ‏Omarchy را در یک ماشین مجازی روی هر مک Apple Silicon با macOS 15 یا جدیدتر اجرا می‌کند، بدون اینکه چیزی برای پارتیشن‌بندی یا نصب در کنار macOS باشد |
| VirtualBox | [می‌توانید Omarchy را داخل آن هم اجرا کنید](https://github.com/omacom/omarchy/discussions/176)، اما عملکرد احتمالاً چندان عالی نخواهد بود |
| VMware Workstation روی Windows 11 | [Omarchy داخل آن هم راه‌اندازی شده است](https://github.com/omacom/omarchy/discussions/572) |

می‌توانید Omarchy را روی یک PC واقعی هم بدون نصب کردنش امتحان کنید: روی صفحهٔ خوش‌آمد نصب‌کننده `Space` را فشار دهید، همان‌طور که در [نصب Omarchy](02-getting-started.md) توضیح داده شده است.

## پروژه‌های جامعه

این‌ها ساختهٔ اعضای جامعه هستند، نه خود Omarchy.

### Steam Deck

Steam Deck روی Arch اجرا می‌شود، یعنی می‌توانید Omarchy را روی Steam Deck خودتان اجرا کنید. Altynbek Orumbayev [یک اسکریپت راه‌اندازی کامل و توضیح نحوهٔ انجام آن](https://github.com/aorumbayev/deckarchy) دارد. چقدر باحال است!

### NixOS

Omarchy واقعاً Arch + Hyprland است، اما Henry Sipp [جوهرهٔ این راه‌اندازی را به NixOS پورت کرده است](https://github.com/henrysipp/omarchy-nix). پس اگر nix-pilled شده‌اید، این نقطهٔ شروع خوبی است. ممکن است با آخرین تغییرات Omarchy به‌روز بماند یا نماند، اما با این حال خیلی باحال است!

## چیز دیگری!

اگر دارید تلاش می‌کنید Omarchy را روی پیکربندی‌ای راه بیندازید که اینجا پوشش داده نشده است، به کانال #omarchy-on-other در [Discord جامعه](https://discord.gg/tXFUdasqhY) بپیوندید.
