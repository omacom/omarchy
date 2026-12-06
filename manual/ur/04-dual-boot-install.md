# Windows کے ساتھ Dual Boot

آپ Omarchy کو اسی drive پر Windows (یا کسی اور OS) کے ساتھ ساتھ install کر سکتے ہیں، اور computer شروع ہونے پر ان کے درمیان انتخاب کر سکتے ہیں۔ Omarchy کو صرف unallocated space درکار ہوتی ہے، جو آپ Windows کو shrink کر کے بناتے ہیں۔ Omarchy والا حصہ بالکل full-drive install کی طرح encrypted ہوتا ہے، LUKS کے ساتھ، جو Linux کی معیاری disk encryption ہے۔

پورا کام چار steps میں ہوتا ہے:

1. Windows میں [BitLocker](#bitlocker) بند کر دیں، اگر یہ on ہے۔
2. Windows partition کو shrink کر کے [جگہ بنائیں](#making-space-on-windows)۔
3. خالی جگہ میں [Omarchy install کریں](#installing-omarchy)۔
4. boot کے وقت [اپنا OS منتخب کریں](#choosing-your-os-at-boot)۔

شروع کرنے سے پہلے ہر اس چیز کا backup لے لیں جسے کھونا آپ برداشت نہیں کر سکتے۔ partitions کو resize کرنا معمول کا کام ہے، لیکن یہ پھر بھی آپ کی drive کی surgery ہے۔

## BitLocker

BitLocker، Windows کی disk encryption ہے، اور اگر disk اب بھی اسے استعمال کر رہی ہو تو Omarchy installer رک جاتا ہے۔ تو پہلے اسے بند کر دیں:

1. Windows میں، اس disk کی ہر drive کے لیے **Control Panel > BitLocker Drive Encryption** میں BitLocker بند کر دیں، یا **Settings > Privacy & security > Device encryption** بند کر دیں۔
2. volume کو shrink کرنے سے پہلے اس کے مکمل decrypt ہونے کا انتظار کریں۔

یہاں BitLocker کو suspend کرنا کافی نہیں ہے۔ (Suspend کرنا وہ کام ہے جو آپ [Secure Boot setup کرنے](49-security.md#windows-and-bitlocker) سے پہلے کرتے ہیں، جو ایک الگ کام ہے۔)

![Windows Settings جس میں Device encryption بند ہے](images/dual-boot-7.webp)

## Windows پر جگہ بنانا

1. Start menu میں `disk management` لکھیں اور **Create and format hard disk partitions** والا option منتخب کریں۔

![Windows کے start menu میں "disk management" تلاش کرنا](images/dual-boot-1.webp)

2. Windows partition پر right-click کریں اور **Shrink Volume** منتخب کریں۔

![Disk Management میں C: partition پر right-click کر کے Shrink Volume منتخب کرنا](images/dual-boot-2.webp)

3. وہ مقدار درج کریں جس قدر آپ volume کو shrink کرنا چاہتے ہیں۔ یہی آپ کی آئندہ Omarchy install کا size ہو گا، اس کے boot partition سمیت۔

![Shrink dialog جس میں shrink کرنے کی مقدار کے طور پر 51200 MB درج ہے](images/dual-boot-3.webp)

جب آپ کام مکمل کر لیں تو آپ کو کچھ اس طرح کا منظر نظر آنا چاہیے، جہاں اس مثال میں 50GB والا حصہ وہ جگہ ہے جہاں Omarchy install ہو گا۔

![Disk Management میں C: partition کے بعد 50 GB unallocated space دکھائی دے رہی ہے](images/dual-boot-4.webp)

## Omarchy install کرنا

Omarchy USB stick سے boot کریں اور [Installing Omarchy](02-getting-started.md) کی طرح installer مکمل کریں۔ واحد فرق disk منتخب کرنے کے بعد آتا ہے: آپ کو **Free space install** کا option دیا جاتا ہے۔ installer کو پوری disk مٹانے سے روکنے کے لیے اسے منتخب کریں۔

![installer جس میں "Free space install (alongside existing data)" منتخب ہے](images/dual-boot-5.webp)

تصدیق کریں کہ سب کچھ ٹھیک لگ رہا ہے اور معمول کے مطابق install مکمل ہونے کا انتظار کریں۔

![installer 50 GB خالی جگہ میں Omarchy install کرنے کی تصدیق مانگ رہا ہے](images/dual-boot-6.webp)

## boot کے وقت اپنا OS منتخب کرنا

آپ Omarchy اور Windows کے درمیان کیسے انتخاب کرتے ہیں، اس کا انحصار آپ کے bootloader پر ہے، وہ چھوٹا سا program جو operating system کو شروع کرتا ہے۔ یہ دیکھنے کے لیے کہ آپ کے پاس کون سا ہے، `omarchy boot backend` چلائیں:

| یہ print ہوتا ہے | Windows تک کیسے پہنچیں |
| --- | --- |
| `systemd-boot` | Windows boot menu میں خود ہی نظر آتا ہے۔ اگر menu نظر نہ آئے تو computer شروع ہوتے وقت `Space` دبائے رکھیں۔ اگر Windows فہرست میں نہ ہو تو اس کے بجائے اپنے computer کے اپنے boot menu سے Windows Boot Manager منتخب کریں۔ |
| `limine` | Windows کو menu میں شامل کرنے کے لیے `limine-scan` چلائیں۔ menu کھولنے کے لیے Limine شروع ہوتے ہی کوئی بھی key دبا دیں۔ |

## BitLocker دوبارہ on کرنا

اگر آپ بعد میں BitLocker دوبارہ on کریں تو Windows کو Omarchy کے menu کے بجائے اپنے computer کے اپنے boot menu سے شروع کریں۔ Omarchy کے menu سے شروع کرنے پر Windows اپنی BitLocker recovery key مانگتا ہے۔

اور اگر آپ اس کے بعد Secure Boot setup کریں تو ایسا کرنے سے پہلے [BitLocker suspend کر دیں](49-security.md#windows-and-bitlocker)۔

## Windows دوبارہ install کرنا

اگر یہ computer Windows کے ساتھ آیا تھا تو اس کی product key firmware میں محفوظ ہے۔ اسے print کرنے کے لیے `omarchy windows key` چلائیں، تاکہ اگر آپ کبھی اس machine پر Windows دوبارہ install کریں تو اسے پھر activate کر سکیں۔
