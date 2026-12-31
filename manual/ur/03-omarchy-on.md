# تعاون یافتہ Hardware اور Virtual Machines

Intel یا AMD پروسیسر والے PC پر، آپ x86 ISO کے ساتھ Omarchy انسٹال کرتے ہیں جیسا کہ [Omarchy انسٹال کرنا](02-getting-started.md) میں بیان کیا گیا ہے۔ اس باب میں باقی سب کچھ شامل ہے: وہ ARM مشینیں اور Macs جن کی Omarchy حمایت کرتا ہے، اسے virtual machine میں آزمانے کا طریقہ، اور وہ community projects جو اسے مزید آگے لے جاتے ہیں۔

## تعاون یافتہ مشینیں

| مشین | انسٹال کرنے کا طریقہ | نوٹس |
| --- | --- | --- |
| Apple Silicon Macs (M1، M2، M3، اور MacBook Neo) | macOS سے، macOS کے ساتھ ساتھ | دیکھیں [Apple Silicon کے لیے Omarchy](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macs | x86 ISO | macOS کی جگہ لے لیتا ہے۔ دیکھیں [Intel Macs](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark لیپ ٹاپس | ARM ISO | دیکھیں [نیچے](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | دیکھیں [نیچے](#nvidia-dgx-spark) |
| Snapdragon لیپ ٹاپس | Snapdragon ISO | دیکھیں [نیچے](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth اور 1440p تک کے displays |

### NVIDIA RTX Spark لیپ ٹاپس

ASUS ProArt P14 اور Dell XPS 16 Creator Edition مکمل طور پر تعاون یافتہ ہیں۔ ARM ISO کے ساتھ انسٹال کریں، جیسا کہ [Omarchy انسٹال کرنا](02-getting-started.md) میں ہے۔

سب سے پہلے لیپ ٹاپ کا firmware اپ ڈیٹ کریں: pre-release firmware پر NVIDIA GPU شروع نہیں ہو سکتا، اور اس کے بجائے desktop پروسیسر کے ذریعے بنایا جاتا ہے۔

### NVIDIA DGX Spark

DGX Spark مکمل Omarchy desktop چلاتا ہے، اس لیے یہ [local models](32-ai.md#local-models) کے لیے ایک box ہونے کے ساتھ ساتھ آپ کا روزمرہ کا کمپیوٹر بھی ہو سکتا ہے۔ ARM ISO کے ساتھ انسٹال کریں۔ اس مشین پر suspend اور hibernation بند ہیں، دیکھیں [power، sleep اور hibernation](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines)۔

### Snapdragon لیپ ٹاپس

Snapdragon ISO کے ساتھ انسٹال کریں۔ Omarchy آپ کے ماڈل کے لیے sound، battery، اور graphics firmware انسٹال کرتا ہے، اس لیے یہ اس مشین پر بھی کام کرتا ہے جس پر کبھی Windows نہیں رہا۔

نمایاں انتخاب **ASUS Zenbook A14** اور **Zenbook A16** ہیں، اور **Lenovo Yoga Slim 7x** ان کے بالکل پیچھے ہے۔ تمام تصدیق شدہ ماڈلز:

| نسل | ماڈلز |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) اور Zenbook A16; HP OmniBook Ultra 14 اور OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7، Yoga Slim 7x Gen 11 (14Q8Y11)، اور IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" اور 15") اور Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA)، Zenbook 14 (UX3480QA)، Vivobook S 14، S 15، اور S 16، اور ProArt PZ13; Dell XPS 13 9345 (بشمول Googlebook) اور Inspiron 14 5441; HP OmniBook X 14 (14-fe0)، OmniBook 5، اور OmniBook 3 (14-hz0 اور 16-bz0); Lenovo Yoga Slim 7x (Gen 9، 14Q8X9)، ThinkPad T14s Gen 6، IdeaPad Slim 5x، اور IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" اور 15")، Surface Pro 11، اور Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" اور 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

مزید کے لیے [Are We ARM Yet?](https://arewearmyet.com/) دیکھیں۔

### Raspberry Pi 4

Raspberry Pi 4 Model B، ARM ISO سے Omarchy چلاتا ہے، Bluetooth اور 1440p تک کے displays کے ساتھ۔

## Virtual machines

ایک virtual machine (VM) آپ کو اپنے disk پر کچھ انسٹال کیے بغیر، اس operating system کے اندر Omarchy آزمانے دیتی ہے جو آپ پہلے سے چلا رہے ہیں۔

| کہاں | کیسے |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) کسی بھی Apple Silicon Mac پر macOS 15 یا اس سے نئے کے ساتھ virtual machine میں Omarchy چلاتا ہے، macOS کے ساتھ ساتھ کچھ partition یا انسٹال کرنے کی ضرورت کے بغیر |
| VirtualBox | [آپ اس کے اندر بھی Omarchy چلا سکتے ہیں](https://github.com/omacom/omarchy/discussions/176)، لیکن کارکردگی شاید زیادہ اچھی نہیں ہوگی |
| Windows 11 پر VMware Workstation | [Omarchy اس کے اندر بھی سیٹ اپ کیا گیا ہے](https://github.com/omacom/omarchy/discussions/572) |

آپ Omarchy کو کسی حقیقی PC پر انسٹال کیے بغیر بھی آزما سکتے ہیں: installer کی welcome screen پر `Space` دبائیں، جیسا کہ [Omarchy انسٹال کرنا](02-getting-started.md) میں بیان کیا گیا ہے۔

## Community projects

یہ community کے اراکین نے بنائے ہیں، خود Omarchy نے نہیں۔

### Steam Deck

Steam Deck، Arch پر چلتا ہے، جس کا مطلب ہے کہ آپ اپنے Steam Deck پر Omarchy چلا سکتے ہیں۔ Altynbek Orumbayev کے پاس [ایک مکمل setup script اور اسے کرنے کے طریقے کی وضاحت](https://github.com/aorumbayev/deckarchy) ہے۔ کتنا زبردست ہے یہ!

### NixOS

Omarchy درحقیقت Arch + Hyprland ہے، لیکن Henry Sipp نے [اس setup کے جوہر کو NixOS پر port کیا](https://github.com/henrysipp/omarchy-nix) ہے۔ تو اگر آپ nix-pilled ہو چکے ہیں، تو یہ شروع کرنے کے لیے ایک اچھی جگہ ہے۔ یہ تازہ ترین Omarchy تبدیلیوں کے ساتھ up-to-date رہ بھی سکتا ہے اور نہیں بھی، لیکن اس کے باوجود یہ کافی زبردست ہے!

## کچھ اور!

اگر آپ Omarchy کو کسی ایسی configuration پر چلانے کی کوشش کر رہے ہیں جس کا یہاں احاطہ نہیں کیا گیا، تو [community Discord](https://discord.gg/tXFUdasqhY) پر #omarchy-on-other channel میں شامل ہو جائیں۔
