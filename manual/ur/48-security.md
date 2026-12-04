# سیکیورٹی

Omarchy سیکیورٹی کو انتہائی سنجیدگی سے لیتا ہے۔ یہ ایک ایسا operating system بنایا گیا ہے جسے آپ _Real World_ میں _Real Work_ کرنے کے لیے استعمال کر سکیں۔ جہاں لیپ ٹاپ گم ہو جانے سے سیکیورٹی ایمرجنسی پیدا نہ ہو۔ تو ہم یہ کرتے ہیں:

1. *Full-disk encryption ہمیشہ آن رہتی ہے*: یہ آپ کے ڈیٹا کی جسمانی حفاظت کو محفوظ بنانے کا سب سے اہم قدم ہے۔ اگر آپ کا کمپیوٹر گم ہو جائے یا چوری ہو جائے تو ڈیٹا معیاری LUKS (Linux Unified Key Setup) استعمال کرتے ہوئے مکمل طور پر encrypted رہتا ہے۔
2. *Firewall بطور ڈیفالٹ فعال رہتی ہے*: تمام آنے والی ٹریفک بطور ڈیفالٹ مسدود رہتی ہے، چند مستثنیات کے ساتھ: [LocalSend](https://localsend.org/) کے لیے port 53317؛ Docker bridge address (172.17.0.1) پر کمپیوٹر کے اپنے resolver کو DNS queries، جو ان private address ranges سے قبول کی جاتی ہیں جو Docker اپنے containers کو دیتا ہے؛ اور multicast DNS (port 5353)، جو آپ کے نیٹ ورک پر printers اور دیگر devices کو ایک دوسرے کو تلاش کرنے دیتا ہے اور وہاں آپ کے کمپیوٹر کے نام کا اعلان بھی کرتا ہے۔ ان کے علاوہ، firewall ping، آپ کے router سے address حاصل کرنے (DHCP)، اور UPnP discovery کے لیے UFW کی معیاری اجازتوں کو برقرار رکھتی ہے۔ یہاں تک کہ ssh بھی اس وقت تک بند رہتا ہے جب تک آپ اسے _Setup > Security > SSHD_ کے ذریعے آن نہ کر دیں، جو آپ کی SSH key کو مجاز بناتا ہے، password logins کو بند کرتا ہے، اور صرف اس کے بعد port 22 کھولتا ہے (brute force کے خلاف rate limited)۔ ہم [ufw-docker](https://github.com/chaifeng/ufw-docker) سیٹ اپ استعمال کرتے ہوئے Docker access کو بھی محدود کر دیتے ہیں تاکہ آپ کے containers حادثاتی طور پر دنیا کے سامنے ظاہر نہ ہو جائیں۔
3. *Arch کے پاس ہمیشہ تازہ ترین updates ہوتی ہیں*: Arch، وہ بنیادی distro جس پر Omarchy بنایا گیا ہے، ایک rolling distribution ہے۔ اس کا مطلب ہے کہ کسی بھی package میں دریافت اور patch کی گئی کوئی بھی سیکیورٹی کمزوری `omarchy-update` استعمال کرتے ہوئے انسٹال کے لیے جلد دستیاب ہو جاتی ہے۔ اس طرح آپ ہمیشہ ہر چیز کے تازہ ترین، سب سے محفوظ versions چلا رہے ہوتے ہیں۔
4. *Omarchy اپنے packages اور mirror خود برقرار رکھتا ہے*: Omarchy بطور ڈیفالٹ صرف Arch کی اپنی core/extra/multilib repositories (ARM machines پر Arch Linux ARM کی) اور اپنی Omarchy Package Repository کے packages پر انحصار کرتا ہے۔ آپ براہ راست AUR سے software انسٹال کر سکتے ہیں، لیکن base install ایسا نہیں کرتا — صرف چند optional installs، جیسے third-party browsers، AUR سے حاصل کیے جاتے ہیں۔
5. *Cloudflare ہمیں DDoS سے بچاتا ہے*: Omarchy کی distribution infrastructure — ISOs، Omarchy packages، Arch mirror — Cloudflare کے مضبوط DDoS shield کے پیچھے محفوظ ہے اور ان کے CDN پر hosted ہے۔ یہ شاندار availability فراہم کرتا ہے۔

## اپنے پاس ورڈز تبدیل کرنا

ایک encrypted install پر آپ کے پاس دو پاس ورڈز ہوتے ہیں: ایک وہ جو boot کے وقت drive کو unlock کرتا ہے، اور ایک وہ جس سے آپ log in کرتے ہیں اور `sudo` استعمال کرتے ہیں۔ Setup ان دونوں کو یکساں بنا دیتا ہے۔ Omarchy menu میں _Update > Password_ دونوں کو ایک ساتھ تبدیل کرتا ہے، تاکہ وہ یکساں رہیں: یہ موجودہ drive password مانگتا ہے، پھر نیا password مانگتا ہے، drive کا password تبدیل کرتا ہے اور پھر آپ کے login password کو اس کے مطابق سیٹ کر دیتا ہے۔ drive encryption کے بغیر یہ صرف آپ کا login password تبدیل کرتا ہے۔ اگر کوئی تبدیلی درمیان میں رک جائے تو دوبارہ _Update > Password_ چلائیں: یہ وہ password مانگے گا جو اب drive کو unlock کرتا ہے، تبدیلی مکمل کرے گا، اور آپ کا login password اس کے مطابق سیٹ کر دے گا۔ کسی دوسری encrypted drive کا password تبدیل کرنے کے لیے terminal میں `omarchy-drive-password` چلائیں۔

## پہلے سے استعمال شدہ مشین کسی اور کے حوالے کرنا

اگر آپ اپنی مشین کسی اور کے حوالے کر رہے ہیں تو آپ کو اسے دوبارہ انسٹال کرنے کی ضرورت نہیں ہے۔ Omarchy menu میں _Remove > Factory Reset_ چلائیں، تصدیق کے لیے `reset` لکھیں، پوچھے جانے پر اپنا drive encryption password درج کریں، اور reboot کریں۔ یہ ہر user account اور `/home` میں موجود ہر چیز کو مٹا دیتا ہے، installation کے بعد سے آپ کے انسٹال کیے گئے تمام packages اور system changes کو ختم کر دیتا ہے، اور مشین کی شناخت صاف کر دیتا ہے — network connections، host keys، اور سب کچھ۔ جو واپس آتا ہے وہ پہلے boot کا setup wizard ہوتا ہے، جو اپنے نئے مالک کے لیے اپنا نام اور password درج کرنے کے لیے تیار ہوتا ہے، جو encrypted ہونے کی صورت میں drive کو بھی unlock کرتا ہے۔

یہ installer کے لیے گئے baseline snapshot کو restore کر کے کام کرتا ہے، اس لیے یہ صرف ان مشینوں پر دستیاب ہے جو Omarchy ISO سے انسٹال کی گئی ہوں۔ اور encryption کے بغیر انسٹال کی گئی drive پر، جیسا کہ پرانے installers میں اجازت تھی، reset محفوظ erase کے بجائے deletion ہوتا ہے، اس لیے اگر ڈیٹا حساس تھا تو اس کے بجائے fresh install کریں۔

## پاس ورڈ کے بغیر sudo

کبھی کبھی آپ چاہتے ہیں کہ `sudo` پوچھنا بند کر دے، اکثر اس وقت جب کوئی AI agent آپ کے لیے system کا طویل کام کر رہا ہو۔ _Setup > Security > Passwordless Sudo_ پوچھتا ہے کہ کتنی دیر تک access کی اجازت دی جائے: **15 minutes**، **1 Hour**، **1 Day**، یا **Permanently**۔ جب access فعال ہو تو دیگر menu bar indicators کے ساتھ ایک سرخ warning icon ظاہر ہوتا ہے۔ access بند کرنے کے لیے اس پر click کریں یا command دوبارہ چلائیں۔ آپ `omarchy-sudo-passwordless 30` کے ساتھ اپنی مرضی کے minutes (1 سے 1440 تک) بھی دے سکتے ہیں، یا `omarchy-sudo-passwordless permanent` استعمال کر سکتے ہیں۔

Timed access خود بخود ختم ہو جاتا ہے، بشمول اس کے کہ deadline گزر جانے والے suspend سے resume ہونے کے فوراً بعد بھی۔ کمپیوٹر کو restart کرنا اسے وقت سے پہلے ختم کر دیتا ہے۔ Permanent access reboots کے بعد بھی برقرار رہتا ہے اور اس وقت تک فعال رہتا ہے جب تک آپ اسے disable نہ کر دیں۔

Omarchy کے settings package کو update یا remove کرنا کسی بھی temporary grant کو اس کی expiry support تبدیل ہونے سے پہلے ختم کر دیتا ہے۔ اگر command authorization یا cleanup error رپورٹ کرے تو ایک اور grant فعال کرنے کی کوشش سے پہلے اسے حل کریں؛ error کا مطلب یہ نہیں ہے کہ passwordless access غیر فعال ہے۔

اس بارے میں واضح نظر رکھیں: جب یہ آن ہوتا ہے تو آپ کے user کے طور پر چلنے والی کوئی بھی چیز بغیر پوچھے root کے طور پر کچھ بھی کر سکتی ہے۔ یہی اس کا پورا مقصد ہے، اور یہی اس کا پورا خطرہ بھی ہے۔

## پاس ورڈ کے بغیر لاگ اِن

کچھ مشینوں کو اس حال میں شروع ہونا پڑتا ہے کہ disk password لکھنے کے لیے وہاں کوئی موجود نہ ہو: ایک remote machine، ایک home server، یا ایک مشین جو آپ نے کسی agent کے حوالے کر دی ہو۔ _Setup > Security > Passwordless Login_ disk کو unlock کرنے والی ایک key کو boot image میں ڈال دیتا ہے، تاکہ مشین **Next boot**، **Next 3 boots**، یا **Always** کے لیے سیدھا آپ کے desktop پر boot ہو جائے۔ نیند سے جاگنے پر بھی آپ سے password پوچھنا بند ہو جاتا ہے۔ اسے بند کرنے کے لیے اسے دوبارہ چلائیں، جو disk سے key کو ہٹا دیتا ہے۔

جب یہ آن ہوتا ہے تو encryption مشین کو اس شخص سے مزید محفوظ نہیں رکھتی جو اسے لے جائے: key اس کے ساتھ سفر کرتی ہے۔ اسے صرف اتنی دیر کے لیے آن کریں جتنی دیر آپ کو اس کی ضرورت ہو۔

## Secure Boot

Secure Boot آپ کے کمپیوٹر کو شروع کرنے سے پہلے یہ جانچنے پر مجبور کرتا ہے کہ bootloader اور kernel signed ہیں۔ کچھ games کو اس کی ضرورت ہوتی ہے، جیسے [Fortnite](26-gaming.md#fortnite)۔ یہ زیادہ تر Intel اور AMD PCs پر کام کرتا ہے۔ Macs، Steam Deck، اور HP ZBook Ultra G3a 16 مستثنیٰ ہیں۔ ZBook کو sleep کے لیے ایک workaround درکار ہے جو Secure Boot سے متصادم ہے۔

### شروع کرنے سے پہلے

- اگر آپ BitLocker کے ساتھ Windows بھی استعمال کرتے ہیں تو اپنی UEFI settings میں کچھ بھی تبدیل کرنے سے پہلے [BitLocker کو معطل کریں](#windows-and-bitlocker)۔
- `omarchy update` چلائیں اور اگر یہ کہے تو reboot کریں۔
- اپنی UEFI settings میں **TPM 2.0** (جسے اکثر Intel PTT یا AMD fTPM کہا جاتا ہے) اور **IOMMU** (Intel VT-d یا AMD-Vi) آن کریں۔
- `omarchy-boot-backend` چلائیں۔ اگر یہ `limine` کہے تو پہلے Omarchy menu (`Super + Space`) میں _Update > Secure Bootloader_ کے ساتھ systemd-boot پر switch کریں، اور کہے جانے پر دو بار reboot کریں۔ Switch کرنے سے آپ کے پرانے snapshots حذف ہو جاتے ہیں، اور Windows boot menu سے غائب ہو سکتا ہے (آپ اسے اب بھی اپنے کمپیوٹر کے اپنے boot menu سے شروع کر سکتے ہیں)۔ اگر وہ menu item وہاں نہیں ہے تو اس install پر Secure Boot دستیاب نہیں ہے۔
- آپ کی UEFI settings کو آپ کو Secure Boot keys صاف کرنے کی اجازت دینی چاہیے۔ کچھ laptops، جیسے کئی Razer Blades، ایسا نہیں کرتے، اور ابھی Secure Boot استعمال نہیں کر سکتے۔
- Secure Boot آن ہونے پر Hibernation کام نہیں کرتا، اور کچھ پرانے snapshots restore نہیں کیے جا سکتے۔

### Secure Boot آن کریں

1. جانچیں کہ آیا آپ کا کمپیوٹر تیار ہے۔

   ```bash
   sudo omarchy boot secure --check
   ```

   اگر یہ کچھ بھی print نہ کرے تو آپ تیار ہیں۔ اگر یہ کوئی مسئلہ رپورٹ کرے تو اسے ٹھیک کریں (دیکھیں [Troubleshooting](#troubleshooting)) اور check دوبارہ چلائیں۔

2. اگر آپ نے پہلے ہی Omarchy Secure Boot سیٹ اپ کر لیا ہے اور اس کی keys برقرار رکھی ہیں، یا آپ اپنی keys کا انتظام `sbctl` کے ساتھ کرتے ہیں تو step 3 پر جائیں۔ اگر آپ دیگر custom Secure Boot keys پر انحصار کرتے ہیں تو یہیں رک جائیں اور ان keys کا انتظام کرنے والے سے تصدیق کریں۔ انہیں صاف کرنا کسی دوسرے operating system کو booting سے روک سکتا ہے۔ بصورت دیگر، `systemctl reboot --firmware-setup` کے ساتھ اپنی UEFI settings میں reboot کریں، نیچے دی گئی table کے مطابق تمام Secure Boot keys صاف کریں، پھر save کر کے exit کریں۔

3. واپس Omarchy میں، Secure Boot آن کریں اور reboot کریں:

   ```bash
   sudo omarchy boot secure enable
   ```

4. زیادہ تر کمپیوٹرز اس کے بعد خود ہی Secure Boot آن کر دیتے ہیں۔ اگر آپ کا کمپیوٹر ایسا نہ کرے تو اسے اپنی UEFI settings میں آن کریں۔ ASUS boards پر، **OS Type** کو **Windows UEFI Mode** پر بھی سیٹ کریں۔

5. جانچیں کہ یہ کام کر رہا ہے۔ ہر line پر `PASS` لکھا ہونا چاہیے:

   ```bash
   sudo omarchy boot secure status
   ```

6. اگر آپ نے BitLocker کو معطل کیا تھا تو Windows میں boot کریں اور [اسے دوبارہ آن کریں](#windows-and-bitlocker)۔

### Secure Boot keys صاف کرنا

وہ option منتخب کریں جو **all** keys صاف کرے۔ **Restore Factory Keys**، **Reset All Keys**، یا **Reset BIOS Defaults** منتخب نہ کریں۔ Menu کے نام models کے درمیان مختلف ہوتے ہیں، اس لیے اگر آپ کو یہ نہ ملے تو اپنے کمپیوٹر کا manual دیکھیں۔

| Brand | یہ کہاں ملے گا |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** فعال کریں، پھر **Delete All Keys**۔ Custom Mode آن رہنے دیں۔ اگر اس کے بعد graphics card والے desktop پر startup پر screen سیاہ رہے تو monitor کو motherboard میں لگائیں۔ |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**۔ کچھ models پر، **Reset to Setup Mode** ان سب کو صاف نہیں کرتا۔ |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** کو **Custom** پر سیٹ کریں، پھر _Key Management > Clear Secure Boot Keys_۔ |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** کو **Custom** پر سیٹ کریں، **Provision Factory Default Keys** بند کریں، پھر _Key Management > Delete All Secure Boot Variables_۔ |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** کو **Custom** پر سیٹ کریں، پھر _Key Management > Reset to Setup Mode_۔ اگر یہ **Reset without saving** کی پیشکش کرے تو no جواب دیں۔ |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** کو **Custom** پر سیٹ کریں، پھر _Key Management > Clear Secure Boot Keys_۔ |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**، پھر reboot کرنے پر تصدیق کریں۔ |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_۔ **Enforce Secure Boot** آن رہنے دیں۔ |

### Windows اور BitLocker

اگر آپ BitLocker کے ساتھ Windows بھی استعمال کرتے ہیں تو اپنی 48-digit recovery key اس کمپیوٹر کے علاوہ کہیں اور محفوظ کریں۔ کوئی بھی UEFI settings تبدیل کرنے سے پہلے، Windows میں administrator کے طور پر terminal کھولیں اور چلائیں:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

جب آپ BitLocker کو دوبارہ آن کرنے کے لیے تیار ہوں تو Windows کو اپنے کمپیوٹر کے اپنے boot menu سے شروع کریں اور یہ ایک administrator terminal میں چلائیں۔

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot بند کریں

1. اگر آپ BitLocker کے ساتھ Windows استعمال کرتے ہیں تو پہلے [اسے معطل کریں](#windows-and-bitlocker)۔
2. `systemctl reboot --firmware-setup` کے ساتھ اپنی UEFI settings میں reboot کریں اور **Secure Boot** کو **Disabled** پر سیٹ کریں۔
3. واپس Omarchy میں، چلائیں:

   ```bash
   sudo omarchy boot secure disable
   ```

4. اگر آپ نے BitLocker کو معطل کیا تھا تو Windows میں boot کریں اور [اسے دوبارہ آن کریں](#windows-and-bitlocker)۔

### Troubleshooting

| مسئلہ | حل |
|---|---|
| check میں DKMS modules کا ذکر ہے | Secure Boot ان drivers کو load نہیں کر سکتا جو آپ کے کمپیوٹر نے خود بنائے ہوں۔ یہ جس `-dkms` package کا نام لے اسے اور `/var/lib/dkms` میں اس کے بچے ہوئے folder کو ہٹا دیں، یا اسے Omarchy کے signed version سے بدل دیں، جیسے `nvidia-open-dkms` کے لیے `linux-omarchy-nvidia-open`۔ Xbox controllers کے لیے، `omarchy install gaming xbox-controllers` چلائیں۔ Signed drivers کے لیے ضروری ہے کہ `linux-omarchy` آپ کا واحد kernel ہو، اور updates سے روکا ہوا نہ ہو۔ |
| TPM 2.0 موجود نہیں ہے | اپنی UEFI settings میں **TPM 2.0** (Intel PTT یا AMD fTPM) آن کریں۔ اگر PCR bank setting موجود ہو تو **SHA-256** منتخب کریں۔ |
| IOMMU دستیاب نہیں ہے | اپنی UEFI settings میں **Intel VT-d** یا **AMD-Vi** آن کریں۔ |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy-boot-rebuild` چلائیں اور reboot کریں۔ |
| enrollment کے دوران `immutable` key error | آپ کے firmware نے شاید صرف ایک key صاف کی ہو۔ اگر آپ نئی keys کے ساتھ سیٹ اپ کر رہے ہیں تو وہ option استعمال کریں جو **all** Secure Boot keys صاف کرے۔ |
| reboot کرنے کے بعد `SecureBoot=0` | اپنی UEFI settings میں **Secure Boot** آن کریں۔ ASUS boards پر، **OS Type** کو **Windows UEFI Mode** پر بھی سیٹ کریں۔ |
| `extra signature` error | کسی دوسرے tool نے، جیسے `sbctl sign` نے، Omarchy کی boot files کو دوبارہ sign کر دیا ہے۔ `sudo omarchy boot secure status` چلائیں اور `sbctl tracking` line پر درج ہر path کے لیے `sudo sbctl remove-file <path>` استعمال کریں۔ اگر error kernel کا نام لے تو اسے `sudo pacman -S linux-omarchy` کے ساتھ دوبارہ انسٹال کریں۔ اگر یہ loader کا نام لے تو `sudo pacman -S systemd-boot-omarchy-signed` چلائیں۔ پھر `sudo omarchy-boot-rebuild` چلائیں۔ Omarchy کی files پر `sbctl sign` استعمال نہ کریں۔ |
| Factory reset یا snapshot restore چلنے سے انکار کرتا ہے | پہلے [Secure Boot بند کریں](#turn-off-secure-boot)۔ |

## Signing Keys

تمام ISO signatures اور Omarchy repo package کے لیے public key `40DFB630FF42BCFFB047046CF0134EE680CAC571` ہے ([openpgp.org پر تصدیق کریں](https://keys.openpgp.org/search?q=pkgs%40omarchy.org))۔ `omarchy/omarchy-keyring` package میں بھی یہ موجود ہے اور اسے کسی بھی ممکنہ updates کو بغیر کسی رکاوٹ کے rollout کرنے کے لیے استعمال کیا جائے گا۔

آپ کسی بھی ISO release کے signature کو اس کے URL میں `.sig` شامل کر کے تلاش کر سکتے ہیں، جیسے `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` یا `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`۔
