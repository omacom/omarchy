# معاون ہارڈویئر اور ورچوئل مشینیں

Intel یا AMD پروسیسر والے PC پر، آپ Omarchy کو x86 ISO کے ساتھ انسٹال کرتے ہیں، جیسا کہ [Omarchy انسٹال کرنا](02-getting-started.md) میں بیان کیا گیا ہے۔ اس باب میں باقی سب کچھ شامل ہے: وہ ARM مشینیں اور Macs جنہیں Omarchy سپورٹ کرتا ہے، اسے ورچوئل مشین میں آزمانے کا طریقہ، اور وہ کمیونٹی پروجیکٹس جو اسے مزید آگے لے جاتے ہیں۔

## معاون مشینیں

| مشین | انسٹال کرنے کا طریقہ | نوٹس |
| --- | --- | --- |
| Apple Silicon Macs (M1، M2، M3، اور MacBook Neo) | macOS سے، macOS کے ساتھ ساتھ | دیکھیں [Apple Silicon کے لیے Omarchy](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macs | x86 ISO | macOS کی جگہ لے لیتا ہے۔ دیکھیں [Intel Macs](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark لیپ ٹاپس | ARM ISO | دیکھیں [نیچے](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | دیکھیں [نیچے](#nvidia-dgx-spark) |
| Snapdragon لیپ ٹاپس | Snapdragon ISO | دیکھیں [نیچے](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth اور 1440p تک کے ڈسپلے |

### NVIDIA RTX Spark لیپ ٹاپس

ASUS ProArt P14 اور Dell XPS 16 Creator Edition مکمل طور پر معاون ہیں۔ ARM ISO کے ساتھ انسٹال کریں، جیسا کہ [Omarchy انسٹال کرنا](02-getting-started.md) میں ہے۔

پہلے لیپ ٹاپ کا فرم ویئر اپ ڈیٹ کریں: پری ریلیز فرم ویئر پر NVIDIA GPU شروع نہیں ہو سکتا، اور اس کے بجائے ڈیسک ٹاپ پروسیسر کے ذریعے بنایا جاتا ہے۔

### NVIDIA DGX Spark

DGX Spark مکمل Omarchy ڈیسک ٹاپ چلاتا ہے، لہٰذا یہ آپ کا روزمرہ کا کمپیوٹر بھی ہو سکتا ہے اور [مقامی ماڈلز](32-ai.md#local-models) کے لیے ایک باکس بھی۔ ARM ISO کے ساتھ انسٹال کریں۔ اس مشین پر سسپینڈ اور ہائبرنیشن بند ہیں، دیکھیں [بجلی، نیند اور ہائبرنیشن](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines)۔

### Snapdragon لیپ ٹاپس

Snapdragon ISO کے ساتھ انسٹال کریں۔ Omarchy آپ کے ماڈل کے لیے ساؤنڈ، بیٹری اور گرافکس فرم ویئر انسٹال کرتا ہے، لہٰذا یہ اس مشین پر بھی کام کرتا ہے جس پر کبھی Windows نہیں تھا۔

| کتنی اچھی سپورٹ | ماڈلز |
| --- | --- |
| سب سے بہترین معاون | ASUS Zenbook A14 اور Zenbook A16 |
| اس کے بالکل پیچھے | Lenovo Yoga Slim 7x |
| یہ بھی کام کرتے ہیں | ASUS Zenbook 14، Vivobook S 15 اور S 16، اور ProArt PZ13؛ Lenovo IdeaPad Slim 5x اور IdeaCentre Mini؛ Microsoft Surface Laptop 7، Surface Laptop 8، اور Surface Pro 11؛ HP OmniBook X 14 اور OmniBook 3؛ Acer Aspire 16 AI؛ Samsung Galaxy Book4 Edge 14؛ Anduril BlueChip |

مزید کے لیے دیکھیں [Are We ARM Yet?](https://arewearmyet.com/)۔

### Raspberry Pi 4

Raspberry Pi 4 Model B ARM ISO سے Omarchy چلاتا ہے، Bluetooth اور 1440p تک کے ڈسپلے کے ساتھ۔

## ورچوئل مشینیں

ورچوئل مشین (VM) آپ کو Omarchy کو اس آپریٹنگ سسٹم کے اندر آزمانے دیتی ہے جو آپ پہلے سے چلا رہے ہیں، اپنی ڈسک پر کچھ بھی انسٹال کیے بغیر۔

| کہاں | کیسے |
| --- | --- |
| Apple Silicon Mac | [Omarchy آزمائیں](https://github.com/omacom/try-omarchy) macOS 15 یا اس سے نئے والے کسی بھی Apple Silicon Mac پر ورچوئل مشین میں Omarchy چلاتا ہے، macOS کے ساتھ ساتھ کچھ بھی پارٹیشن یا انسٹال کیے بغیر |
| VirtualBox | [آپ اس کے اندر بھی Omarchy چلا سکتے ہیں](https://github.com/omacom/omarchy/discussions/176)، لیکن کارکردگی شاید بہت اچھی نہیں ہوگی |
| Windows 11 پر VMware Workstation | [Omarchy اس کے اندر بھی سیٹ اپ کیا گیا ہے](https://github.com/omacom/omarchy/discussions/572) |

آپ Omarchy کو اصلی PC پر انسٹال کیے بغیر بھی آزما سکتے ہیں: انسٹالر کی ویلکم اسکرین پر `Space` دبائیں، جیسا کہ [Omarchy انسٹال کرنا](02-getting-started.md) میں بیان کیا گیا ہے۔

## کمیونٹی پروجیکٹس

یہ کمیونٹی کے اراکین نے بنائے ہیں، خود Omarchy نے نہیں۔

### Steam Deck

Steam Deck Arch پر چلتا ہے، جس کا مطلب ہے کہ آپ اپنے Steam Deck پر Omarchy چلا سکتے ہیں۔ Altynbek Orumbayev کے پاس [ایک مکمل سیٹ اپ اسکرپٹ اور اسے کرنے کے طریقے کی وضاحت](https://github.com/aorumbayev/deckarchy) ہے۔ یہ کتنا زبردست ہے!

### NixOS

Omarchy اصل میں Arch + Hyprland ہے، لیکن Henry Sipp نے [سیٹ اپ کے خلاصے کو NixOS پر پورٹ کیا ہے](https://github.com/henrysipp/omarchy-nix)۔ لہٰذا اگر آپ nix-pilled ہو چکے ہیں، تو یہ ایک اچھی شروعات ہے۔ یہ تازہ ترین Omarchy تبدیلیوں کے ساتھ اپ ٹو ڈیٹ رہ بھی سکتا ہے اور نہیں بھی، لیکن پھر بھی یہ کافی زبردست ہے!

## کچھ اور!

اگر آپ Omarchy کو ایسی کنفیگریشن پر چلانے کی کوشش کر رہے ہیں جو یہاں شامل نہیں ہے، تو [کمیونٹی Discord](https://discord.gg/tXFUdasqhY) پر #omarchy-on-other چینل میں شامل ہوں۔
