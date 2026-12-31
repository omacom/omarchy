# سخت‌افزارهای پشتیبانی‌شده و ماشین‌های مجازی

روی یک PC با پردازنده‌ی Intel یا AMD، Omarchy را با ISO مخصوص x86 نصب می‌کنید، همان‌طور که در [نصب Omarchy](02-getting-started.md) توضیح داده شده است. این فصل بقیه‌ی موارد را پوشش می‌دهد: ماشین‌های ARM و Macهایی که Omarchy پشتیبانی می‌کند، نحوه‌ی امتحان کردن آن در یک ماشین مجازی، و پروژه‌های جامعه‌ی کاربری که آن را فراتر می‌برند.

## ماشین‌های پشتیبانی‌شده

| ماشین | نحوه‌ی نصب | یادداشت‌ها |
| --- | --- | --- |
| Macهای Apple Silicon (M1، M2، M3 و MacBook Neo) | از داخل macOS، در کنار macOS | ببینید: [Omarchy برای Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Macهای Intel | ISO مخصوص x86 | جایگزین macOS می‌شود. ببینید: [Macهای Intel](05-mac-support.md#intel-macs) |
| لپ‌تاپ‌های NVIDIA RTX Spark | ISO مخصوص ARM | [پایین‌تر](#nvidia-rtx-spark-laptops) را ببینید |
| NVIDIA DGX Spark | ISO مخصوص ARM | [پایین‌تر](#nvidia-dgx-spark) را ببینید |
| لپ‌تاپ‌های Snapdragon | ISO مخصوص Snapdragon | [پایین‌تر](#snapdragon-laptops) را ببینید |
| Raspberry Pi 4 Model B | ISO مخصوص ARM | Bluetooth و نمایشگرهایی تا 1440p |

### لپ‌تاپ‌های NVIDIA RTX Spark

مدل‌های ASUS ProArt P14 و Dell XPS 16 Creator Edition به‌طور کامل پشتیبانی می‌شوند. با ISO مخصوص ARM نصب کنید، همان‌طور که در [نصب Omarchy](02-getting-started.md) آمده است.

اول firmware لپ‌تاپ را به‌روز کنید: روی firmware پیش‌انتشار، GPU مخصوص NVIDIA نمی‌تواند شروع به کار کند و دسکتاپ به‌جای آن توسط پردازنده ترسیم می‌شود.

### NVIDIA DGX Spark

DGX Spark دسکتاپ کامل Omarchy را اجرا می‌کند، پس می‌تواند کامپیوتر روزمره‌ی شما باشد و هم‌زمان ماشینی برای [مدل‌های محلی](32-ai.md#local-models). با ISO مخصوص ARM نصب کنید. Suspend و hibernation روی این ماشین خاموش هستند؛ ببینید: [برق، خواب و hibernation](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### لپ‌تاپ‌های Snapdragon

با ISO مخصوص Snapdragon نصب کنید. Omarchy firmware صدا، باتری و گرافیک مدل شما را نصب می‌کند، پس حتی روی ماشینی که هرگز Windows روی آن نبوده هم کار می‌کند.

انتخاب‌های پرچم‌دار **ASUS Zenbook A14** و **Zenbook A16** هستند و **Lenovo Yoga Slim 7x** درست پشت سر آن‌ها قرار دارد. همه‌ی مدل‌های تأییدشده:

| نسل | مدل‌ها |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI؛ Anduril BlueChip؛ ASUS Zenbook A14 (UX3407NA) و Zenbook A16؛ HP OmniBook Ultra 14 و OmniBook X 14 (14-kr1)؛ Lenovo ThinkPad T14s Gen 7، Yoga Slim 7x Gen 11 (14Q8Y11) و IdeaPad Slim 5 (15Q8Y11)؛ Microsoft Surface Laptop 8 (13.8" و 15") و Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI؛ ASUS Zenbook A14 (UX3407QA/RA)، Zenbook 14 (UX3480QA)، Vivobook S 14، S 15 و S 16، و ProArt PZ13؛ Dell XPS 13 9345 (از جمله Googlebook) و Inspiron 14 5441؛ HP OmniBook X 14 (14-fe0)، OmniBook 5 و OmniBook 3 (14-hz0 و 16-bz0)؛ Lenovo Yoga Slim 7x (Gen 9, 14Q8X9)، ThinkPad T14s Gen 6، IdeaPad Slim 5x و IdeaCentre Mini؛ Microsoft Surface Laptop 7 (13.8" و 15")، Surface Pro 11 و Surface Pro 12-inch؛ Samsung Galaxy Book4 Edge 14" و 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

برای اطلاعات بیشتر [Are We ARM Yet?](https://arewearmyet.com/) را ببینید.

### Raspberry Pi 4

Raspberry Pi 4 Model B، Omarchy را از ISO مخصوص ARM اجرا می‌کند، با Bluetooth و نمایشگرهایی تا 1440p.

## ماشین‌های مجازی

یک ماشین مجازی (VM) به شما اجازه می‌دهد Omarchy را داخل سیستم‌عاملی که همین حالا اجرا می‌کنید امتحان کنید، بدون اینکه چیزی روی دیسک‌تان نصب کنید.

| کجا | چگونه |
| --- | --- |
| Mac مجهز به Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) Omarchy را در یک ماشین مجازی روی هر Mac مجهز به Apple Silicon با macOS 15 یا جدیدتر اجرا می‌کند، بدون اینکه لازم باشد چیزی را پارتیشن‌بندی کنید یا در کنار macOS نصب کنید |
| VirtualBox | [می‌توانید Omarchy را داخل آن هم اجرا کنید](https://github.com/omacom/omarchy/discussions/176)، اما عملکرد احتمالاً چندان عالی نخواهد بود |
| VMware Workstation روی Windows 11 | [Omarchy داخل آن هم راه‌اندازی شده است](https://github.com/omacom/omarchy/discussions/572) |

همچنین می‌توانید Omarchy را روی یک PC واقعی بدون نصب کردن امتحان کنید: در صفحه‌ی خوش‌آمدگویی نصب‌کننده `Space` را فشار دهید، همان‌طور که در [نصب Omarchy](02-getting-started.md) توضیح داده شده است.

## پروژه‌های جامعه‌ی کاربری

این‌ها ساخته‌ی اعضای جامعه‌ی کاربری هستند، نه خود Omarchy.

### Steam Deck

Steam Deck روی Arch اجرا می‌شود، یعنی می‌توانید Omarchy را روی Steam Deck خودتان اجرا کنید. Altynbek Orumbayev [یک اسکریپت کامل راه‌اندازی و توضیح نحوه‌ی انجام آن](https://github.com/aorumbayev/deckarchy) دارد. چقدر باحال است!

### NixOS

Omarchy در اصل Arch + Hyprland است، اما Henry Sipp [جوهره‌ی این راه‌اندازی را به NixOS منتقل کرده است](https://github.com/henrysipp/omarchy-nix). پس اگر nix-pilled شده‌اید، این نقطه‌ی شروع خوبی است. ممکن است با آخرین تغییرات Omarchy به‌روز بماند یا نماند، اما با این حال خیلی باحال است!

## چیز دیگری!

اگر دارید تلاش می‌کنید Omarchy را روی پیکربندی‌ای اجرا کنید که اینجا پوشش داده نشده است، به کانال #omarchy-on-other در [Discord جامعه‌ی کاربری](https://discord.gg/tXFUdasqhY) بپیوندید.
