# تعاون یافتہ ہارڈویئر اور ورچوئل مشینیں

Intel یا AMD پروسیسر والے PC پر، آپ Omarchy کو x86 ISO کے ساتھ نصب کرتے ہیں جیسا کہ [Omarchy نصب کرنا](02-getting-started.md) میں بیان کیا گیا ہے۔ یہ باب باقی سب کچھ احاطہ کرتا ہے: وہ ARM مشینیں اور Macs جن کی Omarchy حمایت کرتا ہے، اور اسے ورچوئل مشین میں کیسے آزمایا جائے۔

## تعاون یافتہ مشینیں

| مشین | نصب کرنے کا طریقہ | نوٹس |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3, اور MacBook Neo) | macOS سے، macOS کے ساتھ ساتھ | [Apple Silicon کے لیے Omarchy](05-mac-support.md#omarchy-for-apple-silicon) دیکھیں |
| Intel Macs | x86 ISO | یہ macOS کی جگہ لے لیتا ہے۔ [Intel Macs](05-mac-support.md#intel-macs) دیکھیں |
| NVIDIA RTX Spark laptops | ARM ISO | [نیچے](#nvidia-rtx-spark-laptops) دیکھیں |
| NVIDIA DGX Spark | ARM ISO | [نیچے](#nvidia-dgx-spark) دیکھیں |
| Snapdragon laptops | Snapdragon ISO | [نیچے](#snapdragon-laptops) دیکھیں |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth اور 1440p تک کے ڈسپلے |

### NVIDIA RTX Spark laptops

ASUS ProArt P14 اور Dell XPS 16 Creator Edition مکمل طور پر تعاون یافتہ ہیں۔ ARM ISO کے ساتھ نصب کریں، جیسا کہ [Omarchy نصب کرنا](02-getting-started.md) میں ہے۔ ہم MSI، Lenovo، اور HP کی RTX Spark مشینوں کو بھی جلد تصدیق شدہ کرانے پر کام کر رہے ہیں۔

پہلے لیپ ٹاپ کا firmware اپ ڈیٹ کریں: pre-release firmware پر NVIDIA GPU شروع نہیں ہو سکتا، اور اس کی بجائے ڈیسک ٹاپ پروسیسر کے ذریعے بنایا جاتا ہے۔

### NVIDIA DGX Spark

DGX Spark مکمل Omarchy ڈیسک ٹاپ چلاتا ہے، اس لیے یہ آپ کا روزمرہ کا کمپیوٹر بھی ہو سکتا ہے اور [مقامی ماڈلز](32-ai.md#local-models) کے لیے ایک باکس بھی۔ ARM ISO کے ساتھ نصب کریں۔ اس مشین پر Suspend اور hibernation بند ہیں، [بجلی، نیند اور hibernation](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines) دیکھیں۔

### Snapdragon laptops

Snapdragon ISO کے ساتھ نصب کریں۔ Omarchy آپ کے ماڈل کے لیے آواز، بیٹری، اور گرافکس firmware نصب کرتا ہے، اس لیے یہ اس مشین پر بھی کام کرتا ہے جس پر کبھی Windows نہیں رہا۔

نمایاں انتخاب **ASUS Zenbook A14** اور **Zenbook A16**، اور **Lenovo Yoga Slim 7x** ہیں۔ تمام تصدیق شدہ ماڈلز:

| نسل | ماڈلز |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) اور Zenbook A16; HP OmniBook Ultra 14 اور OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), اور IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" اور 15") اور Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, اور S 16, اور ProArt PZ13; Dell XPS 13 9345 (بشمول Googlebook) اور Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, اور OmniBook 3 (14-hz0 اور 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, اور IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" اور 15"), Surface Pro 11, اور Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" اور 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

مزید کے لیے [Are We ARM Yet?](https://arewearmyet.com/) دیکھیں۔

### Raspberry Pi 4

Raspberry Pi 4 Model B ARM ISO سے Omarchy چلاتا ہے، Bluetooth اور 1440p تک کے ڈسپلے کے ساتھ۔

## ورچوئل مشینیں

ورچوئل مشین (VM) آپ کو Omarchy کو اس آپریٹنگ سسٹم کے اندر آزمانے دیتی ہے جو آپ پہلے سے چلاتے ہیں، اپنی ڈسک پر کچھ نصب کیے بغیر۔

| کہاں | کیسے |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) macOS 15 یا اس سے نئے والے کسی بھی Apple Silicon Mac پر ورچوئل مشین میں Omarchy چلاتا ہے، macOS کے ساتھ ساتھ partition کرنے یا کچھ نصب کرنے کی ضرورت کے بغیر |
| VirtualBox | [آپ اس کے اندر بھی Omarchy چلا سکتے ہیں](https://github.com/omacom/omarchy/discussions/176)، لیکن کارکردگی شاید بہت اچھی نہیں ہوگی |
| VMware Workstation on Windows 11 | [Omarchy کو اس کے اندر بھی ترتیب دیا گیا ہے](https://github.com/omacom/omarchy/discussions/572) |

پہلے سے Omarchy پر ہیں؟ Omamox اس کے اندر مزید Omarchy مشینیں چلاتا ہے، جو کچھ آزمانے یا کسی agent کو اس کا اپنا کمپیوٹر دینے کے لیے آسان ہے۔ اسے `omarchy pkg add omamox` کے ساتھ نصب کریں، پھر `omarchy vm open` چلائیں۔

آپ Omarchy کو کسی حقیقی PC پر نصب کیے بغیر بھی آزما سکتے ہیں: installer کی welcome screen پر `Space` دبائیں، جیسا کہ [Omarchy نصب کرنا](02-getting-started.md) میں بیان کیا گیا ہے۔

## کوئی اور چیز!

اگر آپ Omarchy کو ایسی ترتیب پر چلانے کی کوشش کر رہے ہیں جو یہاں شامل نہیں ہے، تو [کمیونٹی Discord](https://discord.gg/tXFUdasqhY) پر #omarchy-on-other چینل میں شامل ہوں۔
