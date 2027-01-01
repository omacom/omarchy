# سخت‌افزار پشتیبانی‌شده و ماشین‌های مجازی

روی یک رایانه با پردازنده Intel یا AMD، Omarchy را با ISO مخصوص x86 نصب می‌کنید، همان‌طور که در [نصب Omarchy](02-getting-started.md) توضیح داده شده است. این فصل همه چیزهای دیگر را پوشش می‌دهد: ماشین‌های ARM و Macهایی که Omarchy پشتیبانی می‌کند، و نحوه امتحان کردن آن در یک ماشین مجازی.

## ماشین‌های پشتیبانی‌شده

| ماشین | نحوه نصب | یادداشت‌ها |
| --- | --- | --- |
| Macهای Apple Silicon (M1، M2، M3 و MacBook Neo) | از macOS، در کنار macOS | ببینید: [Omarchy برای Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Macهای Intel | ISO مخصوص x86 | جایگزین macOS می‌شود. ببینید: [Macهای Intel](05-mac-support.md#intel-macs) |
| لپ‌تاپ‌های NVIDIA RTX Spark | ISO مخصوص ARM | ببینید: [در ادامه](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO مخصوص ARM | ببینید: [در ادامه](#nvidia-dgx-spark) |
| لپ‌تاپ‌های Snapdragon | ISO مخصوص Snapdragon | ببینید: [در ادامه](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO مخصوص ARM | Bluetooth و نمایشگرها تا 1440p |

### لپ‌تاپ‌های NVIDIA RTX Spark

ASUS ProArt P14 و Dell XPS 16 Creator Edition به‌طور کامل پشتیبانی می‌شوند. با ISO مخصوص ARM نصب کنید، همان‌طور که در [نصب Omarchy](02-getting-started.md) آمده است. ما همچنین داریم تلاش می‌کنیم ماشین‌های RTX Spark از MSI، Lenovo و HP را هم به‌زودی تأیید کنیم.

اول میان‌افزار لپ‌تاپ را به‌روزرسانی کنید: روی میان‌افزار پیش‌ازانتشار، GPU مخصوص NVIDIA نمی‌تواند راه‌اندازی شود و دسک‌تاپ به‌جای آن توسط پردازنده ترسیم می‌شود.

### NVIDIA DGX Spark

DGX Spark دسک‌تاپ کامل Omarchy را اجرا می‌کند، پس می‌تواند رایانه روزمره شما باشد و همچنین ماشینی برای [مدل‌های محلی](32-ai.md#local-models). با ISO مخصوص ARM نصب کنید. حالت تعلیق و خواب زمستانی روی این ماشین خاموش است، ببینید: [برق، خواب و خواب زمستانی](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### لپ‌تاپ‌های Snapdragon

با ISO مخصوص Snapdragon نصب کنید. Omarchy میان‌افزار صدا، باتری و گرافیک مدل شما را نصب می‌کند، پس حتی روی ماشینی که هرگز Windows روی آن نبوده است هم کار می‌کند.

انتخاب‌های شاخص **ASUS Zenbook A14** و **Zenbook A16** و **Lenovo Yoga Slim 7x** هستند. همه مدل‌های تأییدشده:

| نسل | مدل‌ها |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) و Zenbook A16; HP OmniBook Ultra 14 و OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7، Yoga Slim 7x Gen 11 (14Q8Y11) و IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" و 15") و Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA)، Zenbook 14 (UX3480QA)، Vivobook S 14، S 15 و S 16 و ProArt PZ13; Dell XPS 13 9345 (شامل Googlebook) و Inspiron 14 5441; HP OmniBook X 14 (14-fe0)، OmniBook 5 و OmniBook 3 (14-hz0 و 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9)، ThinkPad T14s Gen 6، IdeaPad Slim 5x و IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" و 15")، Surface Pro 11 و Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" و 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

برای اطلاعات بیشتر [Are We ARM Yet?](https://arewearmyet.com/) را ببینید.

### Raspberry Pi 4

Raspberry Pi 4 Model B، Omarchy را از ISO مخصوص ARM اجرا می‌کند، با Bluetooth و نمایشگرها تا 1440p.

## ماشین‌های مجازی

یک ماشین مجازی (VM) به شما اجازه می‌دهد Omarchy را درون سیستم‌عاملی که همین حالا اجرا می‌کنید امتحان کنید، بدون اینکه چیزی روی دیسک خود نصب کنید.

| کجا | چگونه |
| --- | --- |
| Mac با Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) Omarchy را در یک ماشین مجازی روی هر Mac با Apple Silicon دارای macOS 15 یا جدیدتر اجرا می‌کند، بدون اینکه لازم باشد چیزی را پارتیشن‌بندی یا در کنار macOS نصب کنید |
| VirtualBox | [می‌توانید Omarchy را درون آن هم اجرا کنید](https://github.com/omacom/omarchy/discussions/176)، اما عملکرد احتمالاً چندان عالی نخواهد بود |
| VMware Workstation روی Windows 11 | [Omarchy درون آن هم راه‌اندازی شده است](https://github.com/omacom/omarchy/discussions/572) |

همین حالا روی Omarchy هستید؟ Omamox ماشین‌های Omarchy بیشتری را درون آن اجرا می‌کند، که برای امتحان کردن چیزی یا دادن یک رایانه اختصاصی به یک agent مفید است. آن را با `omarchy pkg add omamox` نصب کنید، سپس `omarchy vm open` را اجرا کنید.

همچنین می‌توانید Omarchy را روی یک رایانه واقعی بدون نصب کردن آن امتحان کنید: روی صفحه خوش‌آمد نصب‌کننده `Space` را فشار دهید، همان‌طور که در [نصب Omarchy](02-getting-started.md) توضیح داده شده است.

## چیز دیگری!

اگر دارید تلاش می‌کنید Omarchy را روی پیکربندی‌ای اجرا کنید که اینجا پوشش داده نشده است، به کانال #omarchy-on-other در [Discord جامعه](https://discord.gg/tXFUdasqhY) بپیوندید.
