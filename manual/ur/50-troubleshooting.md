# خرابیوں کا ازالہ

یہ باب اس وقت کے لیے ہے جب کچھ ٹوٹ گیا ہو۔ نیچے اپنی علامت تلاش کریں۔ "میں کیسے کروں..." والے سوالات کے لیے [عمومی سوالات](51-faq.md) دیکھیں۔

اگر آپ کا مسئلہ یہاں نہیں ہے تو ٹرمینل میں `omarchy debug` چلائیں۔ _Upload log_ منتخب کریں اور [Discord](https://omarchy.org/discord) پر #omarchy-help میں لنک شیئر کریں۔ اگر آپ آف لائن ہیں تو _Save in current directory_ منتخب کریں اور جب آپ دوبارہ آن لائن ہوں تو لاگ شیئر کریں۔

## انسٹال کرنا اور شروع ہونا

### USB اسٹک بوٹ نہیں ہوتی

اسٹک بوٹ کرنے سے پہلے اپنی UEFI settings (firmware setup screen، جسے BIOS بھی کہتے ہیں) میں **Secure Boot** بند کر دیں، لیکن **TPM 2.0** آن رکھیں۔ Secure Boot آن ہونے پر installer شروع نہیں ہو سکتا۔ Omarchy انسٹال ہو جانے کے بعد آپ دوبارہ [Secure Boot ترتیب دے سکتے ہیں](49-security.md#secure-boot)۔ [Omarchy انسٹال کرنا](02-getting-started.md) دیکھیں۔

### میں شروع ہونے پر disk password نہیں لکھ سکتا

آپ غالباً Bluetooth keyboard پر ہیں۔ شروع ہونے پر اس سے disk password درج نہیں کیا جا سکتا، بالکل اسی طرح جیسے PC پر BIOS میں داخل ہونے کے لیے Bluetooth keyboard استعمال نہیں کیا جا سکتا۔ کیبل والا keyboard یا 2.4GHz dongle والا keyboard استعمال کریں۔ [Omarchy انسٹال کرنا](02-getting-started.md) دیکھیں۔

### Windows boot menu سے غائب ہے

یہ دیکھنے کے لیے کہ آپ کے پاس کون سا bootloader ہے، `omarchy boot backend` چلائیں۔ `systemd-boot` کے ساتھ، کمپیوٹر شروع ہوتے وقت `Space` دبائے رکھیں تاکہ مینو ظاہر ہو، اور اگر Windows فہرست میں نہیں ہے تو اس کے بجائے اپنے کمپیوٹر کے اپنے boot menu سے Windows Boot Manager منتخب کریں۔ `limine` کے ساتھ، Windows شامل کرنے کے لیے `limine-scan` چلائیں۔ [دوہرا بوٹ](04-dual-boot-install.md#choosing-your-os-at-boot) دیکھیں۔

### Windows BitLocker recovery key مانگتا ہے

یہ اس وقت ہوتا ہے جب BitLocker والا Windows Omarchy کے boot menu سے شروع کیا جائے۔ اس کے بجائے اسے اپنے کمپیوٹر کے اپنے boot menu سے شروع کریں۔ [دوہرا بوٹ](04-dual-boot-install.md#turning-bitlocker-back-on) دیکھیں۔

### Secure Boot کی ترتیب ناکام ہوتی ہے یا خرابی بتاتی ہے

[Secure Boot کی خرابیوں کے ازالے کی جدول](49-security.md#troubleshooting) دیکھیں۔

## اپڈیٹس

### ایک اپڈیٹ نے میرا سسٹم توڑ دیا

اپڈیٹ سے فوراً پہلے لیے گئے snapshot پر واپس جائیں: [سسٹم snapshots](48-system-snapshots.md) دیکھیں۔ اگر اس سے مسئلہ حل نہ ہو تو `omarchy debug` چلائیں، _Upload log_ منتخب کریں، اور [Discord](https://omarchy.org/discord) پر #omarchy-help میں لنک شیئر کریں۔ آخری حربے کے طور پر، `omarchy reinstall` ہر default package اور config واپس رکھ دیتا ہے، اور آپ کی اپنی config تبدیلیوں کو اوپر لکھ دیتا ہے۔ [defaults پر واپس جانا](44-dotfiles.md#resetting-to-the-defaults) دیکھیں۔

## لاگ ان ہونا

### لاگ ان یا sudo پر میرا پاس ورڈ مسترد ہو جاتا ہے

آپ نے غالباً اسے دس بار غلط درج کیا اور لاک آؤٹ ہو گئے۔ لاک آؤٹ دو منٹ بعد خود بخود ختم ہو جاتا ہے۔

اگر آپ کے پاس ایک اور administrator account ہے تو `Ctrl + Alt + F2` دبائیں تاکہ text console پر اس میں سائن ان ہوں اور `sudo faillock --reset --user <your-username>` چلائیں۔ ورنہ، دوبارہ کوشش کرنے سے پہلے لاک آؤٹ ختم ہونے کا انتظار کریں۔

### میرا پاس ورڈ قبول ہو جاتا ہے، لیکن میں واپس login screen پر آ جاتا ہوں

خراب session environment file desktop کو شروع ہونے سے روک سکتی ہے، چاہے آپ کا پاس ورڈ درست ہی کیوں نہ ہو۔ `~/.config/uwsm/env.d/` میں ترمیم کے بعد یہ خاص طور پر جانچنے کے قابل ہے۔

`Ctrl + Alt + F2` دبائیں، اپنے عام username اور پاس ورڈ سے لاگ ان ہوں، اور موجودہ boot کا user journal دیکھیں:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

ایسی خرابی تلاش کریں جو آپ کی environment files میں سے کسی ایک کا نام لے اور لاگ ان کی دوبارہ کوشش کرنے سے پہلے اس file کو `env.d` سے باہر منتقل کر دیں۔ مثال کے طور پر، اگر خرابی `99-custom` کا نام لے:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

کسی override کے چلتے وقت مہلک خرابی desktop کو شروع ہونے سے روک سکتی ہے۔ system snapshot rollback ان files کو `/home` میں جوں کا توں چھوڑ دیتا ہے۔

جب آپ لاگ ان کر سکیں تو محفوظ شدہ نقل کو واپس منتقل کرنے سے پہلے اسے درست کریں۔ `bash -n` file کو چلائے بغیر syntax کی خرابیاں پکڑ لیتا ہے۔ تبدیلیاں جانچتے وقت ایک چلتا ہوا terminal کھلا رکھیں۔

### desktop شروع نہیں ہوتا، یا مشین میں اس کے لیے بہت کم memory ہے

Tiny وہ Omarchy ہے جس میں window manager کے سوا سب کچھ ہٹا دیا گیا ہے۔ آپ کو Hyprland ملتا ہے، اپنی hotkeys اور اصلی windows کے ساتھ، ایک چھوٹا status bar جس میں workspaces، clock، اور battery ہوتے ہیں، اور `Super + Space` پر ایک چھوٹا launcher جو apps کھولتا ہے اور reboot یا shutdown کرتا ہے۔ top bar، panels، notifications، اور animations بند رہتے ہیں۔

آپ اسے دو صورتوں میں چاہیں گے: واپس اندر آنے کے راستے کے طور پر جب full desktop نہ آئے، یا بہت کم memory والی مشین (2 GB laptop، Raspberry Pi) چلانے کے لیے، یا ایسی مشین کے لیے جسے اپنی تمام memory ایک ہی کام کو دینی چاہیے، جیسے local model۔

ایک boot کے لیے اندر آنے کے لیے، جب desktop ٹوٹا ہوا ہو:

1. کمپیوٹر شروع ہوتے ہی boot menu لائیں۔ systemd-boot پر `Space` دبائے رکھیں۔ Limine پر، جیسے ہی وہ ظاہر ہو کوئی بھی key دبائیں۔ (`omarchy boot backend` نے آپ کو بتایا تھا کہ آپ کے پاس کون سا ہے، تب جب سب ٹھیک چل رہا تھا؛ اگر آپ نہیں جانتے تو دونوں آزمائیں۔)
2. systemd-boot پر _Tiny Omarchy_ منتخب کریں۔ Limine پر، Omarchy entry پر `e` دبائیں اور kernel command line کے آخر میں `omarchy.tiny` شامل کریں۔
3. لاگ ان ہوں، terminal کھولیں، اور جو ٹوٹا ہے اسے درست کریں۔ اگلا boot پھر سے full desktop ہوگا۔

جب تک آپ خود نہ کہیں Tiny میں رہنے کے لیے:

1. System menu (`Super + Escape`) کھولیں، `Ctrl` دبائے رکھیں، اور _Reboot_ بدل کر _Reboot into Tiny_ ہو جاتا ہے۔ یا `omarchy system tiny on` چلائیں۔
2. واپس آنے کے لیے `omarchy system tiny off` چلائیں، جو full desktop میں reboot کرتا ہے۔

`omarchy system tiny status` آپ کو بتاتا ہے کہ آپ کس میں ہیں اور اگلا boot کس میں ہوگا۔

Tiny میں چند چیزیں مختلف طریقے سے کام کرتی ہیں، کیونکہ جو حصے عام طور پر انہیں کرتے ہیں وہ چل نہیں رہے ہوتے:

- `Super + Ctrl + L` سے lock کرنا، ڈھکن بند کرنا، یا suspend کرنا آپ کو سائن آؤٹ کر کے login screen پر لے جاتا ہے۔ مشین بیکار بیٹھی ہو تو کچھ بھی lock نہیں ہوتا، لیکن laptop پر typing یا pointer حرکت دیے بغیر دس منٹ بعد screen بند ہو جاتی ہے (صرف scroll کرنا، click کرنا یا چھونا شمار نہیں ہوتا)، اور کوئی بھی key اسے واپس آن کر دیتی ہے۔ Videos اور games اسے آن رکھتی ہیں۔
- کوئی notifications نہیں ہوتیں۔
- Wi-Fi اور Bluetooth terminal سے ترتیب دیے جاتے ہیں: Wi-Fi کے لیے `nmtui`، اور `omarchy bluetooth` استعمال کرنے سے پہلے Bluetooth آن کرنے کے لیے `omarchy bluetooth start`۔
- جس چیز پر بھی password prompt ظاہر ہوتا، اس کے لیے اس کے بجائے terminal میں `sudo` درکار ہوتا ہے۔
- Themes `omarchy theme set` سے بدلے جاتے ہیں۔

## Keyboard اور display

### میری تمام Super hotkeys نے کام کرنا بند کر دیا

کچھ ASUS ROG اور TUF laptops پر، `Fn + Super` ایک آسانی سے نظر انداز ہو جانے والا chord ہے جو firmware Windows-key lock کو toggle کرتا ہے (gaming کے لیے بنایا گیا تاکہ آپ غلطی سے game سے باہر نہ نکلیں)۔ screen پر کچھ بھی آپ کو نہیں بتاتا کہ یہ ہو گیا ہے۔ جب lock آن ہو تو Super بالکل کچھ بھی نہیں بھیجتا، اس لیے Super استعمال کرنے والی ہر Omarchy hotkey بس رک جاتی ہے، اور لگتا ہے جیسے Hyprland ٹوٹ گیا ہو۔

`~/.config/hypr/` میں کھودنے سے پہلے ایک بار `Fn + Super` دبائیں، اور اگر اس سے Super واپس نہ آئے تو اسے دوبارہ دبائیں تاکہ آپ lock آن نہ چھوڑ دیں۔ یہ Fn-lock نہیں ہے، جو صرف یہ بدلتا ہے کہ F-key row کیا کرتی ہے۔

### کچھ apps میرے display پر بہت بڑی یا بہت چھوٹی ہیں

GTK اور X11 apps تمام displays میں ایک ہی scale شیئر کرتی ہیں۔ کئی screens منسلک ہونے پر، apps زیادہ گھنی والی screen پر چھوٹی لگ سکتی ہیں۔ اگر apps بہت بڑی لگ رہی ہوں تو `~/.config/hypr/monitors.lua` میں `GDK_SCALE` override جانچیں۔ display panel (`Super + Ctrl + D`) میں اپنے display کے لیے ایک scale منتخب کریں اور متاثرہ apps دوبارہ شروع کریں۔ [monitors](34-monitors.md#when-some-apps-come-out-oversized) دیکھیں۔

Spotify کے لیے، آپ UI چھوٹا کرنے کے لیے `Ctrl + Minus` استعمال کر سکتے ہیں (اور اسے بڑا کرنے کے لیے `Ctrl + Plus`)۔

## Hardware

### کیا میرا تمام hardware کام کر رہا ہے؟

ٹرمینل میں `omarchy rollcall` چلائیں۔ یہ ان چیزوں کو جانچتا ہے جو نئے یا غیر معمولی hardware پر غائب ہونے کا رجحان رکھتی ہیں، اور ہر ایک کے لیے pass، fail، یا skip کہتا ہے، وجہ کے ساتھ:

| جانچ | کب پاس ہوتی ہے |
| --- | --- |
| `wifi` | Wi-Fi adapter کے پاس driver ہے اور NetworkManager اسے استعمال کر سکتا ہے |
| `bluetooth` | Bluetooth controller کے پاس driver ہے اور وہ powered ہے |
| `audio-output` | Speakers یا headphones sound system تک پہنچتے ہیں |
| `audio-input` | built-in microphone بھی پہنچتا ہے (laptops) |
| `panel` | built-in screen منسلک ہے (laptops) |
| `backlight` | built-in screen کی brightness ترتیب دی جا سکتی ہے (laptops) |
| `touchpad` | built-in touchpad کا پتہ چل گیا ہے (laptops) |
| `graphics` | desktop CPU کے بجائے GPU سے بنایا جاتا ہے |
| `battery` | Battery charge اور health پڑھی جا سکتی ہے |
| `services` | کوئی system service ناکام نہیں ہوئی |

جو hardware آپ کی مشین میں ہے ہی نہیں وہ skip ہو جاتا ہے، اور وہ radio بھی جسے آپ نے خود بند کیا ہو۔ جو hardware موجود ہو مگر اس کا کام کرتا driver نہ ہو، وہ ناکامی ہے۔

صرف کچھ جانچیں چلانے کے لیے ان کے نام دیں، جیسے `omarchy rollcall wifi bluetooth`۔ یہ کچھ بھی نہیں بدلتا اور اسے کسی پاس ورڈ کی ضرورت نہیں ہوتی۔

رپورٹ ذاتی ہر چیز چھوڑ دیتی ہے، جیسے network names، serial numbers، اور آپ کا username، اس لیے آپ اسے سیدھا [GitHub issue](https://github.com/omacom/omarchy/issues) میں یا Discord پر #omarchy-help میں paste کر سکتے ہیں۔

### Wi-Fi، Bluetooth، audio، یا trackpad نے ابھی کام کرنا بند کر دیا

Reboot کرنے سے پہلے، خراب حصے کو اپنے طور پر دوبارہ شروع کرنے کی کوشش کریں۔ Omarchy menu (`Super + Space`) میں _Update > Hardware_ کے پاس Wi-Fi، Bluetooth، Audio، اور Trackpad ہیں، اور ان میں سے کسی ایک کو reload کرنا "پانچ منٹ پہلے تو کام کر رہا تھا" والی زیادہ تر صورتوں کو صاف کر دیتا ہے: Bluetooth headset جو دوبارہ منسلک نہ ہو، trackpad جو suspend کے بعد مر گیا ہو، آواز جو monitor ان پلگ کرنے پر غائب ہو گئی ہو۔

### میرے external speakers نہیں چل رہے

غالباً اس لیے کہ وہ primary output کے طور پر ترتیب نہیں دیے گئے۔ top bar کے دائیں طرف speaker icon پر click کریں، اور یہ volume panel کھول دیتا ہے جہاں آپ output device منتخب کر سکتے ہیں (اور per-app volumes بھی ملا سکتے ہیں)۔

### میرے laptop speakers کی آواز ٹھیک نہیں لگتی

کچھ laptops پر، Omarchy خود بخود ایک speaker tuning لاگو کرتا ہے جو built-in speakers کی frequency response درست کرتی ہے۔ `omarchy audio tuning status` آپ کو بتاتا ہے کہ آیا آپ کی مشین پر کوئی فعال ہے، اور `omarchy audio tuning off` اسے بند کر دیتا ہے اگر آپ speakers کو ان کی اصل حالت میں سننا پسند کریں۔

### Suspend یا hibernation قابل اعتماد طریقے سے کام نہیں کرتا

تمام hardware اچھی طرح نہیں سوتا۔ آپ `omarchy toggle suspend` سے suspend چھپا سکتے ہیں اور `omarchy hibernation remove` سے hibernation ہٹا سکتے ہیں۔ [طاقت، نیند اور hibernation](37-system-sleep.md) دیکھیں۔

### میرے Intel Mac کا camera ظاہر نہیں ہوتا

اس کا firmware اس وقت download ہوتا ہے جب Mac ایک بار online ہو چکا ہو۔ [FaceTime HD camera](05-mac-support.md#the-facetime-hd-camera) دیکھیں۔

## Apps

### SSH agent یا CLI کے لیے 1Password کے authorization prompts ظاہر نہیں ہوتے

دو ممکنہ وجوہات ہیں:

1. Hardware acceleration بند ہے۔ rich approval prompt ظاہر ہونے کے لیے، 1Password میں _Settings > Advanced > Use Hardware Acceleration_ آن ہونا چاہیے۔ اسے کام شروع کرنے کے لیے reboot درکار ہوتا ہے۔
2. آپ نے boot ہونے کے بعد سے 1Password launch نہیں کیا۔ اسے شروع کریں، اور prompts ظاہر ہو جائیں گے۔

![1Password کی Advanced settings جس میں Use Hardware Acceleration پر نشان لگا ہے](images/troubleshooting-1password.webp)
