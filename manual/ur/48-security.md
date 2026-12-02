# سیکیورٹی

Omarchy سیکیورٹی کو انتہائی سنجیدگی سے لیتا ہے۔ اس کا مقصد ایک ایسا operating system ہونا ہے جسے آپ _Real World_ میں _Real Work_ کرنے کے لیے استعمال کر سکیں۔ جہاں laptop کھو جانے سے سیکیورٹی ایمرجنسی پیدا نہ ہو۔ تو ہم یہ کرتے ہیں:

1. *مکمل ڈسک انکرپشن ہمیشہ آن رہتی ہے*: یہ آپ کے ڈیٹا کے جسمانی تحفظ کو محفوظ بنانے کا سب سے اہم قدم ہے۔ اگر آپ کا کمپیوٹر گم ہو جائے یا چوری ہو جائے، تو ڈیٹا معیاری LUKS (Linux Unified Key Setup) استعمال کرکے مکمل طور پر encrypted رہتا ہے۔
2. *Firewall بائی ڈیفالٹ فعال رہتی ہے*: تمام آنے والی ٹریفک بائی ڈیفالٹ بلاک رہتی ہے، چند استثناؤں کے ساتھ: [LocalSend](https://localsend.org/) کے لیے پورٹ 53317؛ کمپیوٹر کے اپنے resolver کو Docker bridge address (172.17.0.1) پر DNS queries، جو ان private address ranges سے قبول کی جاتی ہیں جو Docker اپنے containers کو دیتا ہے؛ اور multicast DNS (پورٹ 5353)، جو printers اور آپ کے نیٹ ورک پر موجود دیگر devices کو ایک دوسرے کو تلاش کرنے دیتا ہے اور وہاں آپ کے کمپیوٹر کا نام بھی اعلان کرتا ہے۔ ان کے اوپر، firewall ping، آپ کے router سے address حاصل کرنے (DHCP)، اور UPnP discovery کے لیے UFW کی معیاری اجازتوں کو برقرار رکھتی ہے۔ یہاں تک کہ ssh بھی اس وقت تک off رہتا ہے جب تک آپ اسے _Setup > Security > SSHD_ کے ذریعے on نہ کریں، جو آپ کی SSH key کو authorize کرتا ہے، password logins بند کرتا ہے، اور تب ہی پورٹ 22 کھولتا ہے (brute force کے خلاف rate limited)۔ ہم Docker access کو بھی [ufw-docker](https://github.com/chaifeng/ufw-docker) setup استعمال کرکے lock down کرتے ہیں تاکہ آپ کے containers غلطی سے دنیا کے سامنے exposed نہ ہو جائیں۔
3. *Arch کے پاس ہمیشہ تازہ ترین updates ہوتی ہیں*: Arch، وہ underlying distro جس پر Omarchy بنا ہے، ایک rolling distribution ہے۔ اس کا مطلب ہے کہ کسی بھی package میں دریافت اور patch کی گئی کوئی بھی سیکیورٹی کمزوری `omarchy-update` استعمال کرکے install کے لیے جلد دستیاب ہو جاتی ہے۔ اس طرح آپ ہمیشہ ہر چیز کے تازہ ترین، سب سے محفوظ versions چلا رہے ہوتے ہیں۔
4. *Omarchy اپنے packages اور mirror خود برقرار رکھتا ہے*: Omarchy بائی ڈیفالٹ صرف Arch کی اپنی core/extra/multilib repositories (ARM machines پر Arch Linux ARM کی) اور اپنی Omarchy Package Repository کے packages پر انحصار کرتا ہے۔ آپ software براہ راست AUR سے install کر سکتے ہیں، لیکن base install ایسا نہیں کرتا — صرف چند optional installs، جیسے third-party browsers، AUR سے لیتے ہیں۔
5. *Cloudflare ہمیں DDoS سے بچاتا ہے*: Omarchy کی distribution infrastructure — ISOs، Omarchy packages، Arch mirror — Cloudflare کی مضبوط DDoS shield کے پیچھے محفوظ ہے اور ان کے CDN پر hosted ہے۔ یہ شاندار availability فراہم کرتا ہے۔

## اپنے passwords تبدیل کرنا

encrypted install پر آپ کے دو passwords ہوتے ہیں: ایک جو boot پر drive کو unlock کرتا ہے، اور ایک جس سے آپ log in اور `sudo` کرتے ہیں۔ Setup دونوں کو ایک جیسا بنا دیتا ہے۔ Omarchy menu میں _Update > Password_ دونوں کو ایک ساتھ تبدیل کرتا ہے، تاکہ وہ ایک جیسے رہیں: یہ موجودہ drive password مانگتا ہے، پھر نیا، drive کا password تبدیل کرتا ہے اور پھر آپ کا login password اس کے مطابق set کر دیتا ہے۔ drive encryption کے بغیر یہ صرف آپ کا login password تبدیل کرتا ہے۔ اگر تبدیلی میں رکاوٹ آ جائے، تو _Update > Password_ دوبارہ چلائیں: یہ وہ password مانگے گا جو اب drive کو unlock کرتا ہے، تبدیلی مکمل کرے گا، اور آپ کا login password اس کے مطابق set کر دے گا۔ کسی دوسری encrypted drive کا password تبدیل کرنے کے لیے، terminal میں `omarchy-drive-password` چلائیں۔

## ایسی machine آگے دینا جسے آپ پہلے ہی استعمال کر چکے ہیں

اگر آپ اپنی machine کسی اور کو دے رہے ہیں، تو آپ کو اسے reinstall کرنے کی ضرورت نہیں۔ Omarchy menu میں _Remove > Factory Reset_ چلائیں، تصدیق کے لیے `reset` type کریں، پوچھے جانے پر اپنا drive encryption password درج کریں، اور reboot کریں۔ یہ ہر user account اور `/home` میں موجود ہر چیز کو wipe کر دیتا ہے، installation کے بعد سے آپ کے شامل کردہ تمام packages اور system changes پھینک دیتا ہے، اور machine کی identity صاف کر دیتا ہے — network connections، host keys، اور سب کچھ۔ جو واپس آتا ہے وہ پہلی boot والا setup wizard ہے، جو اپنے نئے owner کے لیے اپنا نام اور password درج کرنے کے لیے تیار ہے، جو encrypted ہونے کی صورت میں drive کو بھی unlock کرتا ہے۔

یہ installer کے لیے گئے baseline snapshot کو restore کرکے کام کرتا ہے، اس لیے یہ صرف ان machines پر دستیاب ہے جو Omarchy ISO سے installed ہیں۔ اور encryption کے بغیر installed drive پر، جیسا کہ پرانے installers نے اجازت دی تھی، reset secure erase کے بجائے deletion ہے، اس لیے اگر ڈیٹا حساس تھا، تو اس کے بجائے fresh install کریں۔

## Passwordless sudo

کبھی آپ چاہتے ہیں کہ `sudo` پوچھنا بند کر دے، اکثر اس وقت جب کوئی AI agent آپ کے لیے system work کا لمبا سلسلہ کر رہا ہو۔ _Setup > Security > Passwordless Sudo_ پوچھتا ہے کہ رسائی کتنی دیر کے لیے دی جائے: **15 منٹ**، **1 گھنٹہ**، **1 دن**، یا **مستقل طور پر**۔ رسائی فعال ہونے کے دوران دیگر menu bar indicators کے ساتھ ایک سرخ warning icon ظاہر ہوتا ہے۔ رسائی بند کرنے کے لیے اس پر click کریں یا command دوبارہ چلائیں۔ آپ `omarchy-sudo-passwordless 30` کے ساتھ اپنا minutes کا عدد (1 سے 1440 تک) بھی دے سکتے ہیں، یا `omarchy-sudo-passwordless permanent` استعمال کر سکتے ہیں۔

Timed رسائی خودکار طور پر expire ہو جاتی ہے، بشمول deadline پار کرنے والے suspend سے resume ہونے کے فوراً بعد۔ کمپیوٹر restart کرنے سے یہ جلد ختم ہو جاتی ہے۔ Permanent رسائی reboots کے بعد بھی برقرار رہتی ہے اور اس وقت تک فعال رہتی ہے جب تک آپ اسے disable نہ کریں۔

Omarchy کے settings package کو update یا remove کرنا کسی بھی temporary grant کو اس کی expiry support تبدیل ہونے سے پہلے ختم کر دیتا ہے۔ اگر command authorization یا cleanup error کی اطلاع دے، تو دوسری grant فعال کرنے کی کوشش سے پہلے اسے حل کریں؛ error کا مطلب یہ نہیں کہ passwordless رسائی غیر فعال ہے۔

اس بارے میں واضح رہیں: جب یہ آن ہوتی ہے، تو آپ کے user کے طور پر چلنے والی کوئی بھی چیز بغیر پوچھے root کے طور پر کچھ بھی کر سکتی ہے۔ یہی اس کا پورا مقصد ہے، اور یہی اس کا پورا خطرہ بھی ہے۔

## Passwordless login

کچھ machines کو ایسے start ہونا پڑتا ہے کہ وہاں disk password type کرنے والا کوئی نہ ہو: کوئی remote machine، home server، یا ایسی machine جو آپ نے کسی agent کے حوالے کر دی ہو۔ _Setup > Security > Passwordless Login_ disk کو unlock کرنے والی key کو boot image میں ڈال دیتا ہے، تاکہ machine سیدھا آپ کے desktop پر boot ہو جائے، **اگلی boot** کے لیے، **اگلی 3 boots** کے لیے، یا **ہمیشہ** کے لیے۔ Sleep سے جاگنے پر بھی یہ آپ کا password مانگنا بند کر دیتا ہے۔ اسے بند کرنے کے لیے اسے دوبارہ چلائیں، جس سے key disk سے ہٹ جاتی ہے۔

جب یہ آن ہوتی ہے، تو encryption machine کو اس شخص سے مزید محفوظ نہیں رکھتی جو اسے لے جائے: key اس کے ساتھ سفر کرتی ہے۔ اسے صرف اتنی دیر کے لیے آن کریں جتنی آپ کو ضرورت ہو۔

## Secure Boot

Omarchy x86_64 پر Omarchy-signed bootloaders اور kernels کے ساتھ opt-in UEFI Secure Boot پیش کرتا ہے۔ آپ اپنی machine پر kernel signing keys generate، store، یا rotate نہیں کرتے: Omarchy bootloader اور kernel کو مرکزی طور پر sign کرتا ہے، اور `omarchy-boot-secure` Microsoft کی keys کے ساتھ Omarchy کی public Root CA enroll کرتا ہے۔

Secure Boot فعال کرنے سے پہلے، تصدیق کریں کہ آپ کی machine ان requirements کو پورا کرتی ہے:

- UEFI settings میں فعال **TPM 2.0** اور **hardware IOMMU** (Intel VT-d یا AMD-Vi) کے ساتھ **x86_64 UEFI firmware**۔ BIOS/legacy boot، Intel اور T2 Macs، Steam Deck، HP ZBook Ultra G3a 16، اور ARM (`aarch64`) آج supported نہیں ہیں۔
- **`systemd-boot` فعال:** `omarchy-boot-backend` کے ساتھ check کریں۔ اگر آپ کی machine Limine استعمال کرتی ہے، تو پہلے _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`) کے ساتھ switch کریں، جسے مکمل ہونے کے لیے دو کامیاب boots درکار ہیں، اور `omarchy-boot-switch status` کے ساتھ `Switch: active` کی تصدیق کریں۔ Switching Limine snapshots ہٹا دیتا ہے اور boot menu سے دیگر OS entries گرا سکتا ہے۔
- **کوئی فعال DKMS modules نہیں:** kernel lockdown کے تحت، مقامی طور پر بنائے گئے unsigned DKMS modules load نہیں ہو سکتے۔ کوئی بھی `*-dkms` packages اور `/var/lib/dkms` کے تحت باقی ماندہ trees ہٹا دیں، یا prebuilt Omarchy driver packages (`linux-omarchy-nvidia-open`، `linux-omarchy-nvidia-580xx`، `linux-omarchy-ipu7`، `linux-omarchy-v4l2loopback`، `linux-omarchy-openrazer`) پر switch کریں۔
- **UEFI Setup Mode (یا موجودہ `sbctl` keys):** آپ کے firmware کو آپ کو Secure Boot keys کو Setup Mode میں clear کرنے کی اجازت دینی چاہیے تاکہ `omarchy-boot-secure` Omarchy کی Root CA enroll کر سکے۔ وہ laptops جن کا firmware Secure Boot key management چھپاتا ہے (جیسے بہت سے Razer Blade models) اس وقت تک custom CAs enroll نہیں کر سکتے جب تک Omarchy Microsoft-signed shim فراہم نہیں کرتا۔
- **Hibernation کی قیمت:** kernel lockdown غیر تصدیق شدہ hibernation images کو resume کرنے سے روکتا ہے، اس لیے Secure Boot فعال ہونے کے دوران hibernation دستیاب نہیں ہوتی۔

### Secure Boot فعال کرنا

1. `omarchy update` چلائیں اور اگر نیا kernel install ہوا ہو تو reboot کریں۔

2. setup tool install کریں اور UEFI settings کو چھونے سے پہلے اپنی machine check کریں:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. اگر آپ **BitLocker** کے ساتھ Windows dual-boot کرتے ہیں، تو کوئی بھی Secure Boot keys یا settings تبدیل کرنے (بشمول User Mode key updates) سے **پہلے** elevated Windows PowerShell میں BitLocker suspend کریں، اور اپنا 48-digit BitLocker recovery key پاس رکھیں:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **UEFI Setup Mode میں داخل ہوں (ایک بار کا BIOS step)۔** اگر آپ پہلے ہی User Mode میں `sbctl` کے ساتھ keys manage کرتے ہیں یا اگر Omarchy کی Root CA پہلے ہی enrolled ہے تو اس step کو چھوڑ دیں۔ جو custom keys آپ رکھنا چاہتے ہیں ان کا backup لیں، `systemctl reboot --firmware-setup` کے ساتھ UEFI settings میں reboot کریں، اور **تمام** Secure Boot keys صاف کریں (_Restore Factory Keys_، Dell کا _Reset All Keys_، یا _Reset BIOS Defaults_ منتخب نہ کریں):

   | Firmware / Vendor | Setup Mode میں داخل ہونے کی جگہ |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (_Enforce Secure Boot_ فعال رکھیں)۔ |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_۔ _Custom Mode_ فعال چھوڑیں اور _Reset All Keys_ سے گریز کریں۔ discrete GPUs والے Dell XPS desktops (جیسے XPS 8950/8960) پر، keys delete کرنے کے بعد POST blank ہو جائے تو monitor کو integrated display output پر switch کریں۔ |
   | **ThinkPad / Lenovo** | _Security > Secure Boot_ کے تحت وہ model-specific option استعمال کریں جو **تمام** Secure Boot keys صاف کرے۔ صرف `PK` صاف کرنے سے `KEK` اور `db` immutable رہ سکتے ہیں۔ |
   | **AMI Aptio (ASUS, MSI, Gigabyte, desktops)** | _Security_ یا _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (یا _Delete all Secure Boot variables_)۔ |

5. Omarchy میں واپس boot کریں اور Secure Boot فعال کریں:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Reboot کریں۔ بہت سے boards enrollment کے بعد Secure Boot خودکار طور پر on کر دیتے ہیں؛ اگر آپ کا اسے off چھوڑ دے، تو UEFI settings کھولیں اور **Secure Boot** کو **Enabled** پر set کریں۔ Omarchy میں واپس boot کرنے کے بعد، تصدیق کریں کہ تمام 14 checks پاس ہوتے ہیں:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. اگر آپ Windows dual-boot کرتے ہیں، تو اس کے صاف طور پر start ہونے کی تصدیق کے لیے اپنے firmware boot menu کے ذریعے Windows boot کریں۔ اگر step 3 میں BitLocker suspended تھا، تو elevated PowerShell میں تصدیق کریں کہ `Confirm-SecureBootUEFI` `True` واپس کرتا ہے اور BitLocker resume کریں تاکہ یہ updated Secure Boot database کے مقابل reseal ہو جائے:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Omarchy کے kernel یا `systemd-boot` پر کبھی `sbctl sign` نہ چلائیں — دونوں Omarchy کی طرف سے pre-signed آتے ہیں، اور `omarchy-boot-secure` مقامی طور پر re-signed copies کو مسترد کر دیتا ہے۔

### Secure Boot غیر فعال کرنا

1. اگر آپ BitLocker کے ساتھ Windows dual-boot کرتے ہیں، تو UEFI Secure Boot settings تبدیل کرنے یا factory keys restore کرنے سے پہلے BitLocker suspend کریں (`Suspend-BitLocker -MountPoint C: -RebootCount 0`)۔
2. UEFI firmware settings میں reboot کریں اور **Secure Boot** کو **Disabled** پر set کریں۔
3. Omarchy میں واپس boot کریں اور چلائیں:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` اس وقت انکار کر دیتا ہے جب firmware اب بھی Secure Boot فعال ہونے کی اطلاع دے تاکہ آپ غلطی سے اپنی machine کو unbootable نہ چھوڑ دیں۔ غیر فعال ہونے کے بعد، آپ اختیاری طور پر BIOS میں factory keys restore کر سکتے ہیں اور پھر BitLocker resume کرنے کے لیے Windows boot کر سکتے ہیں۔

### Troubleshooting

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** درج کردہ `*-dkms` package اور `/var/lib/dkms` کے تحت باقی ماندہ directory ہٹا دیں، یا `linux-omarchy-nvidia-open` یا `linux-omarchy-nvidia-580xx` جیسے prebuilt signed package پر switch کریں، پھر `sudo omarchy-boot-secure --check` دوبارہ چلائیں۔
- **`File is immutable: .../KEK-...` یا `db-...`:** صرف `PK` صاف ہوا تھا۔ وہ firmware option استعمال کریں جو **تمام** Secure Boot keys صاف کرے، reboot کریں، اور `sudo omarchy-boot-secure enable` دوبارہ آزمائیں۔
- **`Stored kernel image has an extra signature` یا `Signed systemd-boot loader has an extra signature`:** `sudo sbctl remove-file <path>` کے ساتھ اطلاع دیے گئے path کو untrack کریں، `linux-omarchy` یا `systemd-boot-omarchy-signed` reinstall کریں، `sudo omarchy-boot-rebuild` چلائیں، اور دوبارہ آزمائیں۔
- **factory reset یا پرانے snapshot restore کے دوران `Omarchy Secure Boot is enabled`:** firmware میں Secure Boot off کریں اور پہلے `sudo omarchy-boot-secure disable` چلائیں۔

## Signing Keys

تمام ISO signatures اور Omarchy repo package کے لیے public key `40DFB630FF42BCFFB047046CF0134EE680CAC571` ہے ([openpgp.org پر تصدیق کریں](https://keys.openpgp.org/search?q=pkgs%40omarchy.org))۔ `omarchy/omarchy-keyring` package میں یہ بھی شامل ہے اور کسی بھی ممکنہ updates کو بغیر رکاوٹ rollout کرنے کے لیے استعمال ہوگا۔

آپ کسی بھی ISO release کے لیے اس کے URL میں `.sig` شامل کرکے signature تلاش کر سکتے ہیں، جیسے `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` یا `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`۔
