# سسٹم اسنیپ شاٹس

اسنیپ شاٹ آپ کے سسٹم کی ایک محفوظ شدہ کاپی ہے جس میں آپ اس وقت واپس بوٹ کر سکتے ہیں جب کچھ خراب ہو جائے۔ Omarchy ہر update سے پہلے خودکار طور پر ایک اسنیپ شاٹ لیتا ہے، اس لیے خراب update کو ختم کرنا کبھی بھی ایک restart سے زیادہ دور نہیں ہوتا۔ آپ کسی بھی وقت `omarchy snapshot create` کے ساتھ اپنا اسنیپ شاٹ خود بھی لے سکتے ہیں۔

اسنیپ شاٹ سسٹم کا احاطہ کرتا ہے، آپ کی اپنی فائلوں کا نہیں۔ یہ root filesystem کو واپس لاتا ہے، جہاں operating system اور اس کے packages رہتے ہیں، لیکن `/home` کو نہیں۔ اس لیے یہ خراب سسٹم update کا حل ہے، اور گم شدہ ذاتی فائلوں کو بازیاب کرنے کا طریقہ نہیں ہے۔ ان کے لیے آپ کو اپنا backup درکار ہے: دیکھیں [اسنیپ شاٹس backups نہیں ہیں](#snapshots-are-not-backups)۔

## آپ کے پاس کون سا bootloader ہے؟

bootloader وہ چھوٹا پروگرام ہے جو مشین آن ہونے پر Omarchy کو شروع کرتا ہے، اور یہی وہ جگہ ہے جہاں boot کے وقت اسنیپ شاٹس درج ہوتے ہیں۔ Omarchy ان دو میں سے ایک استعمال کرتا ہے، اور اقدامات مختلف ہیں۔ یہ دیکھنے کے لیے کہ آپ کے پاس کون سا ہے، `omarchy boot backend` چلائیں:

| یہ print کرتا ہے | آپ کے پاس ہے | ان پر پایا جاتا ہے |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | نئی UEFI installs |
| `limine` | Limine | پرانی installs، BIOS مشینیں، اور Intel Macs |

## systemd-boot کے ساتھ

1. **اسنیپ شاٹ کو بوٹ کریں۔** Omarchy مینیو (`Super + Space`) میں _System > Snapshots_ منتخب کریں اور وہ اسنیپ شاٹ منتخب کریں جس میں آپ بوٹ کرنا چاہتے ہیں۔ مشین ایک بار اس میں restart ہو جاتی ہے۔ اگر سسٹم اتنا شروع ہی نہیں ہوتا کہ یہ ممکن ہو، تو مشین شروع ہوتے وقت `Space` کو دبائے رکھیں تاکہ boot menu نظر آئے، جہاں ہر اسنیپ شاٹ سب سے نئے سے شروع کر کے اس کی Omarchy version اور تاریخ کے ساتھ درج ہوتا ہے۔
2. **اسے آزمائیں۔** اسنیپ شاٹ اوپر ایک عارضی layer کے ساتھ بوٹ ہوتا ہے، اس لیے آپ اسے معمول کے مطابق استعمال کر سکتے ہیں، لیکن آپ جو بھی تبدیلی کریں گے وہ اگلے reboot پر ختم ہو جائے گی۔
3. **اسے اپنا سسٹم بنائیں۔** لاگ ان ہونے پر ظاہر ہونے والی notification پر کلک کریں، _System > Snapshots > Restore This Snapshot_ منتخب کریں، یا `omarchy snapshot restore` چلائیں۔ restore اس وقت ہوتا ہے جب مشین restart ہوتی ہے۔

restore سے پہلے سسٹم جیسا تھا، وہ boot menu میں _Before restore_ کے طور پر باقی رہتا ہے، اور `omarchy snapshot restore backup` اسے واپس لے آتا ہے۔

terminal سے:

| Command | یہ کیا کرتا ہے |
| --- | --- |
| `omarchy snapshot list` | ان اسنیپ شاٹس کی فہرست دیتا ہے جن میں آپ بوٹ کر سکتے ہیں |
| `omarchy snapshot boot 12` | ایک بار اسنیپ شاٹ 12 میں restart کرتا ہے |
| `omarchy snapshot restore 12` | اگلے restart پر اسنیپ شاٹ 12 کو سسٹم بنا دیتا ہے |
| `omarchy snapshot restore --cancel` | اس restart سے پہلے ارادہ بدل دیتا ہے |

## Limine کے ساتھ

1. **boot menu کھولیں۔** یہ بطور default چھپا رہتا ہے، اس لیے اسے ظاہر کرنے کے لیے Limine شروع ہوتے ہی کوئی بھی key دبائیں۔
2. **اسنیپ شاٹ کو بوٹ کریں۔** تاریخ اور version کی بنیاد پر وہ اسنیپ شاٹ منتخب کریں جس میں آپ بوٹ کرنا چاہتے ہیں۔ اسنیپ شاٹ کے وقت کی Omarchy version نیچے بائیں کونے میں دکھائی جاتی ہے۔

   ![Limine boot menu جس میں Omarchy کے تحت تاریخ والے اسنیپ شاٹس کی فہرست ہے](images/snapshots-bootloader.webp)

3. **اسے اپنا سسٹم بنائیں۔** لاگ ان ہونے کے بعد، ایک notification ظاہر ہوتی ہے جو آپ کو بتاتی ہے کہ آپ ایک bootable اسنیپ شاٹ میں ہیں۔ restore شروع کرنے کے لیے اس پر کلک کریں، یا `omarchy snapshot restore` چلائیں۔

   ![ایک notification جو کہتی ہے کہ آپ ایک اسنیپ شاٹ میں ہیں اور reboot کرنے سے پہلے اسے restore کرنا چاہیے](images/snapshots-restore.webp)

جب آپ _Setup > Security > Secure Boot_ چلاتے ہیں تو Limine install systemd-boot پر منتقل ہو جاتا ہے (دیکھیں [Secure Boot](49-security.md#secure-boot))۔ اس منتقلی کو واپس نہیں کیا جا سکتا اور اس سے پہلے لیے گئے اسنیپ شاٹس حذف ہو جاتے ہیں، اس لیے پہلے یقینی بنائیں کہ آپ کو ان میں سے کسی کی ضرورت نہیں ہے۔

## restore کن چیزوں کو نہیں چھوتا

چونکہ `/home` کو واپس نہیں لایا جاتا، اس لیے restore کے بعد دو چیزیں آپ کو حیران کر سکتی ہیں:

- **آپ کی `~/.config` directory جیسی ہے ویسی ہی رہتی ہے۔** اگر آپ کسی library یا application کے پرانے version پر واپس جا رہے ہیں جو اپنی configuration files کو نئے format میں محفوظ کرتا ہے، تو آپ کو اسے خود ہی ٹھیک کرنا ہوگا۔
- **کون سی migrations چل چکی ہیں، اس کا Omarchy کا record بھی برقرار رہتا ہے۔** یہ آپ کی home directory میں رہتا ہے، اس لیے اسنیپ شاٹ لیے جانے کے بعد چلنے والی migrations بدستور مکمل کے طور پر نشان زد رہتی ہیں، حالانکہ root filesystem میں ان کی کی گئی تبدیلیاں واپس لائی جا چکی ہوتی ہیں، اور اگلا `omarchy update` انہیں دوبارہ نہیں چلائے گا۔ اس لیے اگر آپ restore کے بعد دوبارہ update کریں اور کوئی چیز جو پہلے update نے ترتیب دی تھی اب بھی غائب ہو، تو غالباً یہی وجہ ہے۔

## اسنیپ شاٹس backups نہیں ہیں

اسنیپ شاٹس سسٹم کی حفاظت کرتے ہیں، آپ کے کام کی نہیں۔ ان میں آپ کی home directory شامل نہیں ہوتی، اور وہ ہر چیز کے ساتھ اسی drive پر رہتے ہیں، اس لیے وہ آپ کی حذف کی گئی فائل واپس نہیں لا سکتے، اور اگر drive خراب ہو جائے یا laptop چوری ہو جائے تو وہ بھی ختم ہو جاتے ہیں۔ Omarchy آپ کی فائلوں کا backup آپ کے لیے نہیں کرتا۔ آپ کو خود ایک طریقہ منتخب کر کے اسے ترتیب دینا ہوگا۔

رکھنے کے قابل تمام چیزیں آپ کی home directory میں ہیں: آپ کی documents، pictures، اور projects، `~/.config` میں آپ کی settings، اور `~/.ssh` میں آپ کی keys۔ دوسری کاپی رکھنے کے تین آسان طریقے:

- **cloud سے sync کریں۔** _Install > Service > Dropbox_ کے ساتھ Dropbox install کریں اور اپنی documents کو اس کے folder میں رکھیں۔ دیکھیں [commercial apps اور services](22-commercial-apps-services.md)۔
- **کسی external drive پر کاپی کریں۔** اسے لگائیں اور دیکھیں کہ یہ Files میں کہاں ظاہر ہوتی ہے۔ اگر یہ `/run/media/$USER/Backup` پر mount ہوتی ہے، تو `rsync -a ~/ "/run/media/$USER/Backup/home/"` چلائیں۔ بعد کی runs تبدیل شدہ فائلیں کاپی کرتی ہیں اور وہ فائلیں برقرار رکھتی ہیں جو آپ نے laptop سے حذف کر دی ہیں۔ اگر آپ SSH keys جیسی حساس فائلیں کاپی کر رہے ہیں تو encrypted drive استعمال کریں۔
- **کسی دوسری مشین پر کاپی کریں۔** یہی `rsync` SSH پر بھی کام کرتا ہے: `rsync -a ~/Work/ nas:Work/`۔ ایسے folder کے لیے جسے آپ کام کرتے ہوئے مسلسل mirrored رکھنا چاہتے ہیں، [shell functions](28-shell-functions.md) میں `rsw` دیکھیں۔

Code کو git remote پر push کرنا سب سے محفوظ ہے۔ کون سی settings files آپ کو رکھنی ہیں، اس کے لیے [dotfiles](44-dotfiles.md) دیکھیں۔

آپ جو بھی منتخب کریں، ایک backup جو laptop کے ساتھ اسی bag میں پڑا ہو، وہ صرف آدھی ممکنہ خرابیوں کا احاطہ کرتا ہے۔
