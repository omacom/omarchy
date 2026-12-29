# سیکیورٹی

Omarchy سیکیورٹی کو انتہائی سنجیدگی سے لیتا ہے۔ یہ ایک ایسا آپریٹنگ سسٹم بنایا گیا ہے جسے آپ _حقیقی دنیا_ میں _حقیقی کام_ کرنے کے لیے استعمال کر سکیں۔ جہاں لیپ ٹاپ کھو جانا سیکیورٹی ایمرجنسی کا سبب نہ بن سکے۔ تو ہم یہ کرتے ہیں:

1. *فل ڈسک انکرپشن ہمیشہ آن رہتی ہے*: یہ آپ کے ڈیٹا کے جسمانی تحفظ کو محفوظ بنانے کا سب سے اہم قدم ہے۔ اگر آپ کا کمپیوٹر کھو جائے یا چوری ہو جائے، تو ڈیٹا معیاری LUKS (Linux Unified Key Setup) استعمال کرتے ہوئے مکمل طور پر انکرپٹ ہوتا ہے۔
2. *فائر وال بطور ڈیفالٹ فعال رہتی ہے*: تمام آنے والی ٹریفک بطور ڈیفالٹ بلاک ہوتی ہے، چند استثناؤں کے ساتھ: [LocalSend](https://localsend.org/) کے لیے پورٹ 53317؛ کمپیوٹر کے اپنے resolver کو Docker bridge ایڈریس (172.17.0.1) پر بھیجی گئی DNS queries، جو ان private ایڈریس رینجز سے قبول کی جاتی ہیں جو Docker اپنے containers کو دیتا ہے؛ اور multicast DNS (پورٹ 5353)، جو آپ کے نیٹ ورک پر printers اور دیگر devices کو ایک دوسرے کو تلاش کرنے دیتا ہے اور وہاں آپ کے کمپیوٹر کے نام کا اعلان بھی کرتا ہے۔ ان کے اوپر، فائر وال ping، آپ کے router سے ایڈریس حاصل کرنے (DHCP)، اور UPnP دریافت کے لیے UFW کی معیاری اجازتوں کو برقرار رکھتی ہے۔ یہاں تک کہ ssh بھی اس وقت تک آف رہتا ہے جب تک آپ اسے _Setup > Security > SSHD_ کے ذریعے آن نہ کر دیں، جو آپ کی SSH key کو مجاز بناتا ہے، پاس ورڈ لاگ ان بند کر دیتا ہے، اور صرف اس کے بعد پورٹ 22 کھولتا ہے (brute force کے خلاف rate limited)۔ ہم [ufw-docker](https://github.com/chaifeng/ufw-docker) سیٹ اپ استعمال کرتے ہوئے Docker تک رسائی کو بھی بند کر دیتے ہیں تاکہ آپ کے containers غلطی سے دنیا کے سامنے ظاہر نہ ہو جائیں۔
3. *Arch کے پاس ہمیشہ تازہ ترین updates ہوتی ہیں*: Arch، وہ بنیادی distro جس پر Omarchy بنایا گیا ہے، ایک rolling distribution ہے۔ اس کا مطلب ہے کہ کسی بھی package میں دریافت اور patch کی گئی کوئی بھی سیکیورٹی کمزوری `omarchy-update` استعمال کرتے ہوئے انسٹال کے لیے جلد دستیاب ہو جاتی ہے۔ اس طرح آپ ہمیشہ ہر چیز کے تازہ ترین، سب سے محفوظ ورژن چلا رہے ہوتے ہیں۔
4. *Omarchy اپنے packages اور mirror خود برقرار رکھتا ہے*: Omarchy بطور ڈیفالٹ صرف Arch کے اپنے core/extra/multilib repositories (ARM مشینوں پر Arch Linux ARM کے) اور اپنے Omarchy Package Repository کے packages پر انحصار کرتا ہے۔ آپ AUR سے براہ راست سافٹ ویئر انسٹال کر سکتے ہیں، لیکن base install ایسا نہیں کرتا — صرف چند اختیاری installs، جیسے third-party browsers، AUR سے لیتے ہیں۔
5. *Cloudflare ہمیں DDoS سے بچاتا ہے*: Omarchy کی distribution infrastructure — ISOs، Omarchy packages، Arch mirror — Cloudflare کے مضبوط DDoS شیلڈ کے پیچھے محفوظ ہے اور ان کے CDN پر hosted ہے۔ یہ شاندار دستیابی فراہم کرتا ہے۔

## اپنے پاس ورڈز تبدیل کرنا

آپ کے پاس ایک انکرپٹڈ انسٹال پر دو پاس ورڈ ہوتے ہیں: ایک وہ جو boot کے وقت ڈرائیو کو unlock کرتا ہے، اور ایک وہ جس سے آپ لاگ ان اور `sudo` کرتے ہیں۔ Setup دونوں کو یکساں بنا دیتا ہے۔ Omarchy مینو میں _Update > Password_ ایک ساتھ دونوں کو تبدیل کرتا ہے، تاکہ وہ یکساں رہیں: یہ موجودہ ڈرائیو پاس ورڈ مانگتا ہے، پھر نیا پاس ورڈ، ڈرائیو کا پاس ورڈ تبدیل کرتا ہے اور پھر آپ کا لاگ ان پاس ورڈ اس کے مطابق سیٹ کر دیتا ہے۔ ڈرائیو انکرپشن کے بغیر یہ صرف آپ کا لاگ ان پاس ورڈ تبدیل کرتا ہے۔ اگر تبدیلی میں رکاوٹ آ جائے، تو دوبارہ _Update > Password_ چلائیں: یہ وہ پاس ورڈ مانگے گا جو اب ڈرائیو کو unlock کرتا ہے، تبدیلی مکمل کرے گا، اور آپ کا لاگ ان پاس ورڈ اسی پر سیٹ کر دے گا۔ کسی دوسری انکرپٹڈ ڈرائیو کا پاس ورڈ تبدیل کرنے کے لیے، ٹرمینل میں `omarchy-drive-password` چلائیں۔

## استعمال شدہ مشین کسی اور کو دینا

اگر آپ اپنی مشین کسی اور کے حوالے کر رہے ہیں، تو آپ کو اسے دوبارہ انسٹال کرنے کی ضرورت نہیں۔ Omarchy مینو میں _Remove > Factory Reset_ چلائیں، تصدیق کے لیے `reset` لکھیں، پوچھے جانے پر اپنا ڈرائیو انکرپشن پاس ورڈ درج کریں، اور reboot کریں۔ یہ ہر user account اور `/home` میں موجود ہر چیز کو ختم کر دیتا ہے، انسٹالیشن کے بعد سے آپ کے کیے گئے تمام packages اور system changes کو پھینک دیتا ہے، اور مشین کی شناخت صاف کر دیتا ہے — network connections، host keys، اور سب کچھ۔ جو چیز واپس آتی ہے وہ پہلے boot والا setup wizard ہے، جو اپنے نئے مالک کے لیے اپنا نام اور پاس ورڈ درج کرنے کے لیے تیار ہوتا ہے، جو اگر ڈرائیو انکرپٹڈ ہے تو اسے unlock بھی کرتا ہے۔

یہ installer کی لی گئی baseline snapshot کو بحال کر کے کام کرتا ہے، اس لیے یہ صرف ان مشینوں پر دستیاب ہے جو Omarchy ISO سے انسٹال کی گئی تھیں۔ اور انکرپشن کے بغیر انسٹال کی گئی ڈرائیو پر، جیسا کہ پرانے installers اجازت دیتے تھے، reset محفوظ erase کے بجائے حذف کرنا ہوتا ہے، اس لیے اگر ڈیٹا حساس تھا، تو اس کے بجائے fresh install کریں۔ اگر آپ نے Secure Boot آن کیا تھا، تو reset سے پہلے [اسے آف کر دیں](#turn-off-secure-boot)۔ ایک مشین جو Secure Boot کے لیے systemd-boot پر منتقل کی گئی تھی وہ اپنے اصل boot loader پر واپس چلی جاتی ہے، اس لیے اس کا اگلا مالک Secure Boot شروع سے سیٹ اپ کرتا ہے۔

## پاس ورڈ کے بغیر sudo

کبھی کبھی آپ چاہتے ہیں کہ `sudo` پوچھنا بند کر دے، اکثر اس وقت جب کوئی AI agent آپ کے لیے system کا طویل کام کر رہا ہو۔ _Setup > Security > Passwordless Sudo_ پوچھتا ہے کہ رسائی کتنی دیر کے لیے دی جائے: **15 منٹ**، **1 گھنٹہ**، **1 دن**، یا **مستقل طور پر**۔ ایک سرخ انتباہی آئیکن رسائی فعال ہونے کے دوران دیگر مینو بار اشاروں کے ساتھ ظاہر ہوتا ہے۔ اس پر کلک کریں یا رسائی بند کرنے کے لیے کمانڈ دوبارہ چلائیں۔ آپ `omarchy-sudo-passwordless 30` کے ساتھ اپنے منٹوں کی تعداد (1 سے 1440 تک) بھی دے سکتے ہیں، یا `omarchy-sudo-passwordless permanent` استعمال کر سکتے ہیں۔

وقت مقررہ رسائی خودکار طور پر ختم ہو جاتی ہے، بشمول ڈیڈ لائن پار کرنے والے suspend سے resume ہونے کے فوراً بعد۔ کمپیوٹر کو restart کرنا اسے جلد ختم کر دیتا ہے۔ مستقل رسائی reboots کے بعد بھی برقرار رہتی ہے اور اس وقت تک فعال رہتی ہے جب تک آپ اسے غیر فعال نہ کر دیں۔

Omarchy کے settings package کو update یا remove کرنا کسی بھی عارضی grant کو اس کی expiry support تبدیل ہونے سے پہلے ختم کر دیتا ہے۔ اگر کمانڈ authorization یا cleanup کی خرابی رپورٹ کرے، تو دوسری grant فعال کرنے کی کوشش سے پہلے اسے حل کریں؛ خرابی کا مطلب یہ نہیں کہ passwordless رسائی غیر فعال ہے۔

اس بارے میں آنکھیں کھلی رکھیں: جب یہ آن ہوتا ہے، تو آپ کے user کے طور پر چلنے والی کوئی بھی چیز بغیر پوچھے root کے طور پر کچھ بھی کر سکتی ہے۔ یہی اس کا پورا مقصد ہے، اور یہی اس کا پورا خطرہ بھی ہے۔

## پاس ورڈ کے بغیر لاگ ان

کچھ مشینوں کو اس حال میں شروع ہونا پڑتا ہے کہ ڈسک پاس ورڈ لکھنے کے لیے وہاں کوئی موجود نہ ہو: ایک remote مشین، ایک home server، یا ایک مشین جو آپ نے کسی agent کے حوالے کر دی ہو۔ _Setup > Security > Passwordless Login_ ایک key رکھتا ہے جو ڈسک کو boot image میں unlock کرتی ہے، تاکہ مشین **اگلے boot**، **اگلے 3 boots**، یا **ہمیشہ** کے لیے سیدھا آپ کے desktop پر boot ہو جائے۔ نیند سے جاگنے پر بھی یہ آپ کا پاس ورڈ پوچھنا بند کر دیتا ہے۔ اسے بند کرنے کے لیے اسے دوبارہ چلائیں، جو ڈسک سے key کو ہٹا دیتا ہے۔

جب یہ آن ہوتا ہے، تو انکرپشن مشین کو اس شخص سے مزید نہیں بچاتی جو اسے لے جائے: key اس کے ساتھ سفر کرتی ہے۔ اسے صرف اتنے عرصے کے لیے آن کریں جتنا آپ کو ضرورت ہے۔

## Secure Boot

Secure Boot آپ کے کمپیوٹر کو bootloader اور kernel کو شروع کرنے سے پہلے یہ جانچنے پر مجبور کرتا ہے کہ وہ signed ہیں۔ کچھ گیمز کو اس کی ضرورت ہوتی ہے، جیسے [Fortnite](26-gaming.md#fortnite)۔ یہ زیادہ تر Intel اور AMD PCs پر کام کرتا ہے۔ یہ ARM مشینوں (RTX Spark لیپ ٹاپس، DGX Spark، Snapdragon لیپ ٹاپس، Raspberry Pi)، Macs، Steam Deck، یا HP ZBook Ultra G3a 16 پر دستیاب نہیں ہے۔ ZBook کو نیند کے لیے ایک workaround کی ضرورت ہے جو Secure Boot سے متصادم ہے۔

### شروع کرنے سے پہلے

- اگر آپ BitLocker کے ساتھ Windows بھی استعمال کرتے ہیں، تو اپنی UEFI سیٹنگز میں کچھ بھی تبدیل کرنے سے پہلے [BitLocker معطل کریں](#windows-and-bitlocker)۔
- `omarchy update` چلائیں اور اگر یہ کہے تو reboot کریں۔
- اپنی UEFI سیٹنگز میں، **TPM 2.0** (اکثر Intel PTT یا AMD fTPM کہلاتا ہے) اور **IOMMU** (Intel VT-d یا AMD-Vi) آن کریں۔
- آپ کی UEFI سیٹنگز آپ کو Secure Boot کیز صاف کرنے دیں۔ کچھ لیپ ٹاپس، جیسے بہت سے Razer Blades، ایسا نہیں کرتے، اور ابھی Secure Boot استعمال نہیں کر سکتے۔
- سب سے آسان طریقہ Omarchy مینو (`Super + Space`) میں _Setup > Security > Secure Boot_ ہے، جو آپ کو نیچے دی گئی ہر چیز سے گزارتا ہے اور ہر reboot کے بعد دوبارہ کھلتا ہے۔ اگر وہ مینو آئٹم وہاں نہیں ہے، تو Secure Boot اس انسٹال پر دستیاب نہیں ہے۔
- پہلے `omarchy-boot-backend` چلائیں۔ اگر یہ `limine` کہے، تو آپ کو مینو استعمال کرنا ہوگا، کیونکہ یہ پہلے آپ کے کمپیوٹر کو systemd-boot پر منتقل کرتا ہے، وہ boot loader جس کی Secure Boot کو ضرورت ہے۔ اس میں دو reboots لگتے ہیں اور یہ واپس نہیں کیا جا سکتا۔ یہ منتقلی آپ کے پرانے snapshots کو حذف کر دیتی ہے، اور Windows boot مینو سے غائب ہو سکتا ہے، اس لیے شروع کرنے سے پہلے یقینی بنائیں کہ آپ کے کمپیوٹر کا اپنا boot مینو Windows شروع کر سکتا ہے۔
- Hibernation اس وقت کام نہیں کرتا جب Secure Boot آن ہو، اور کچھ پرانے snapshots بحال نہیں کیے جا سکتے۔

### Secure Boot آن کرنا

1. جانچیں کہ آیا آپ کا کمپیوٹر تیار ہے۔

   ```bash
   sudo omarchy boot secure --check
   ```

   اگر یہ کچھ پرنٹ نہیں کرتا، تو آپ تیار ہیں۔ اگر یہ کوئی مسئلہ رپورٹ کرتا ہے، تو اسے ٹھیک کریں (دیکھیں [خرابیوں کا حل](#troubleshooting)) اور جانچ دوبارہ چلائیں۔

2. اگر آپ نے پہلے ہی Omarchy Secure Boot سیٹ اپ کر لیا ہے اور اس کی کیز رکھی ہیں، یا آپ اپنی کیز `sbctl` سے manage کرتے ہیں، تو قدم 3 پر جائیں۔ اگر آپ دیگر custom Secure Boot کیز پر انحصار کرتے ہیں، تو یہیں رک جائیں اور ان کیز کو manage کرنے والے سے رابطہ کریں۔ انہیں صاف کرنا دوسرے آپریٹنگ سسٹم کو boot ہونے سے روک سکتا ہے۔ بصورت دیگر، `systemctl reboot --firmware-setup` کے ساتھ اپنی UEFI سیٹنگز میں reboot کریں، نیچے دی گئی جدول کے مطابق تمام Secure Boot کیز صاف کریں، پھر save کر کے باہر نکلیں۔

3. Omarchy میں واپس آ کر، Secure Boot آن کریں اور reboot کریں:

   ```bash
   sudo omarchy boot secure enable
   ```

4. زیادہ تر کمپیوٹر اس کے بعد خود ہی Secure Boot آن کر لیتے ہیں۔ اگر آپ کا نہیں کرتا، تو اسے اپنی UEFI سیٹنگز میں آن کریں۔ ASUS بورڈز پر، **OS Type** کو **Windows UEFI Mode** پر بھی سیٹ کریں۔

5. جانچیں کہ یہ کام کر رہا ہے۔ ہر لائن کو `PASS` کہنا چاہیے:

   ```bash
   sudo omarchy boot secure status
   ```

6. اگر آپ نے BitLocker معطل کیا تھا، تو Windows میں boot کریں اور [اسے دوبارہ آن کریں](#windows-and-bitlocker)۔

### Secure Boot کیز صاف کرنا

وہ آپشن منتخب کریں جو **تمام** کیز صاف کرے۔ **Restore Factory Keys**، **Reset All Keys**، یا **Reset BIOS Defaults** منتخب نہ کریں۔ مینو کے نام ماڈلز کے درمیان مختلف ہوتے ہیں، اس لیے اگر آپ کو یہ نہ ملے تو اپنے کمپیوٹر کا manual دیکھیں۔

| برانڈ | یہ کہاں ملے گا |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** فعال کریں، پھر **Delete All Keys**۔ Custom Mode آن چھوڑ دیں۔ اگر اس کے بعد graphics card والے desktop پر اسکرین startup پر سیاہ رہتی ہے، تو مانیٹر کو اس کے بجائے motherboard میں لگائیں۔ |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**۔ کچھ ماڈلز پر، **Reset to Setup Mode** ان سب کو صاف نہیں کرتا۔ |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** کو **Custom** پر سیٹ کریں، پھر _Key Management > Clear Secure Boot Keys_۔ |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** کو **Custom** پر سیٹ کریں، **Provision Factory Default Keys** آف کریں، پھر _Key Management > Delete All Secure Boot Variables_۔ |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** کو **Custom** پر سیٹ کریں، پھر _Key Management > Reset to Setup Mode_۔ اگر یہ **Reset without saving** کی پیشکش کرے تو انکار کر دیں۔ |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** کو **Custom** پر سیٹ کریں، پھر _Key Management > Clear Secure Boot Keys_۔ |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**، پھر reboot کرنے پر تصدیق کریں۔ |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_۔ **Enforce Secure Boot** آن چھوڑ دیں۔ |

### Windows اور BitLocker

اگر آپ BitLocker کے ساتھ Windows بھی استعمال کرتے ہیں، تو اپنی 48 ہندسوں والی recovery key اس کمپیوٹر کے علاوہ کہیں محفوظ کریں۔ کوئی بھی UEFI سیٹنگ تبدیل کرنے سے پہلے، Windows میں administrator کے طور پر ٹرمینل کھولیں اور چلائیں:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

جب آپ BitLocker دوبارہ آن کرنے کے لیے تیار ہوں، تو Windows کو اپنے کمپیوٹر کے اپنے boot مینو سے شروع کریں اور یہ administrator ٹرمینل میں چلائیں۔

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot آف کرنا

1. اگر آپ BitLocker کے ساتھ Windows استعمال کرتے ہیں، تو پہلے [اسے معطل کریں](#windows-and-bitlocker)۔
2. `systemctl reboot --firmware-setup` کے ساتھ اپنی UEFI سیٹنگز میں reboot کریں اور **Secure Boot** کو **Disabled** پر سیٹ کریں۔
3. Omarchy میں واپس آ کر، چلائیں:

   ```bash
   sudo omarchy boot secure disable
   ```

4. اگر آپ نے BitLocker معطل کیا تھا، تو Windows میں boot کریں اور [اسے دوبارہ آن کریں](#windows-and-bitlocker)۔

### خرابیوں کا حل

| مسئلہ | حل |
|---|---|
| جانچ DKMS modules کا ذکر کرتی ہے | Secure Boot وہ drivers لوڈ نہیں کر سکتا جو آپ کے کمپیوٹر نے خود بنائے ہوں۔ اس کے نام کردہ `-dkms` package اور `/var/lib/dkms` میں اس کے بچے ہوئے فولڈر کو ہٹا دیں، یا اسے Omarchy کے signed ورژن سے بدل دیں، جیسے `nvidia-open-dkms` کے لیے `linux-omarchy-nvidia-open`۔ Xbox controllers کے لیے، `omarchy install gaming xbox-controllers` چلائیں۔ Signed drivers کو `linux-omarchy` آپ کی واحد kernel ہونے کی ضرورت ہے، اور updates سے روکا ہوا نہ ہو۔ |
| TPM 2.0 غائب ہے | اپنی UEFI سیٹنگز میں **TPM 2.0** (Intel PTT یا AMD fTPM) آن کریں۔ اگر PCR bank سیٹنگ ہے، تو **SHA-256** منتخب کریں۔ |
| IOMMU دستیاب نہیں ہے | اپنی UEFI سیٹنگز میں **Intel VT-d** یا **AMD-Vi** آن کریں۔ |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy-boot-rebuild` چلائیں اور reboot کریں۔ |
| enrollment کے دوران `immutable` key کی خرابی | آپ کے firmware نے شاید صرف ایک key صاف کی ہو۔ اگر آپ نئی کیز کے ساتھ سیٹ اپ کر رہے ہیں، تو وہ آپشن استعمال کریں جو **تمام** Secure Boot کیز صاف کرتا ہے۔ |
| reboot کے بعد `SecureBoot=0` | اپنی UEFI سیٹنگز میں **Secure Boot** آن کریں۔ ASUS بورڈز پر، **OS Type** کو **Windows UEFI Mode** پر بھی سیٹ کریں۔ |
| `extra signature` کی خرابی | کسی دوسرے ٹول، جیسے `sbctl sign`، نے Omarchy کی boot فائلوں کو دوبارہ sign کر دیا ہے۔ `sudo omarchy boot secure status` چلائیں اور `sbctl tracking` لائن پر درج ہر path کے لیے `sudo sbctl remove-file <path>` استعمال کریں۔ اگر خرابی kernel کا نام لیتی ہے، تو اسے `sudo pacman -S linux-omarchy` کے ساتھ دوبارہ انسٹال کریں۔ اگر یہ loader کا نام لیتی ہے، تو `sudo pacman -S systemd-boot-omarchy-signed` چلائیں۔ پھر `sudo omarchy-boot-rebuild` چلائیں۔ Omarchy کی فائلوں پر `sbctl sign` استعمال نہ کریں۔ |
| Factory reset یا snapshot restore چلنے سے انکار کرتا ہے | پہلے [Secure Boot آف کریں](#turn-off-secure-boot)۔ |

## دستخطی کیز

تمام ISO signatures اور Omarchy repo package کے لیے public key `40DFB630FF42BCFFB047046CF0134EE680CAC571` ہے ([openpgp.org پر تصدیق کریں](https://keys.openpgp.org/search?q=pkgs%40omarchy.org))۔ `omarchy/omarchy-keyring` package میں یہ بھی شامل ہے اور کسی بھی ممکنہ updates کو بغیر کسی رکاوٹ کے rollout کرنے کے لیے استعمال کیا جائے گا۔

آپ کسی بھی ISO release کے لیے signature اس کے URL میں `.sig` شامل کر کے تلاش کر سکتے ہیں، جیسے `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`، `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`، یا `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`۔ China ایڈیشن کے ISOs اس کے بجائے `omarchy-cn` سے شروع ہوتے ہیں، جیسے `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`۔
