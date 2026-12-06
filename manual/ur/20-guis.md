# ڈیسکٹاپ ایپس

یہ وہ گرافیکل ایپس ہیں جو Omarchy کے ساتھ آتی ہیں، ان کاموں کے لیے جو آپ terminal میں کرنے کی بجائے نہ کرنا پسند کریں۔ زیادہ تر Omarchy menu سے شروع ہوتی ہیں (`Super + Space`، پھر نام ٹائپ کریں)، اور جنہیں آپ روزانہ استعمال کریں گے ان کی اپنی hotkey ہے۔ Browsers کا [ان کا اپنا باب](18-browsers.md) ہے، جیسا کہ [ویب ایپس](19-web-apps.md) اور [ٹرمینل ایپس](29-tuis.md) کا بھی ہے۔

## فائلیں اور ڈسکیں

### Files

Files (Folio) گرافیکل فائل مینیجر ہے۔ `Super + Shift + F` اسے کھولتا ہے، اور `Super + Shift + Alt + F` اسے اس ڈائریکٹری میں کھولتا ہے جہاں آپ کا terminal موجود ہے، جس سے بہت سی کلکس کی بچت ہوتی ہے۔ `Ctrl + L` آپ کو path ٹائپ کرنے دیتا ہے، اور کسی بھی فائل پر `Space` دبانے سے وہ اسے کھولے بغیر پوری سائز میں اس کا preview دکھاتا ہے۔

![Pictures فولڈر کو کالموں میں دکھاتا ہوا Files، منتخب تصویر کے preview اور تفصیلات کے ساتھ](images/guis-folio.webp)

USB stick یا SD card لگائیں اور وہ خود بخود mount ہو جاتا ہے، تو وہ بس sidebar میں ظاہر ہو جاتا ہے۔ اس سے زیادہ پیچیدہ کسی بھی کام کے لیے — ڈرائیو کو format کرنا، SMART صحت جانچنا، partitions بنانا — Omarchy menu (`Super + Space`) سے _Disks_ چلائیں۔ SMART ڈرائیو کی اپنی صحت کی رپورٹ ہے۔

ایک encrypted ڈرائیو لگائے جانے پر اپنا password مانگتی ہے۔ کسی ایک کو خود بخود unlock کرانے کے لیے:

1. اس میں `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` کے ساتھ ایک keyfile شامل کریں۔
2. `lsblk -dno UUID /dev/sdX1` کے ساتھ encrypted partition کا UUID تلاش کریں۔
3. keyfile کو `~/.config/omarchy/drive-keys/<UUID>` پر رکھیں، جو صرف آپ کے پڑھنے کے قابل ہو (`chmod 600`)۔

اگر وہ keyfile غائب ہو یا مسترد کر دی جائے، تو آپ سے معمول کے مطابق password مانگا جاتا ہے۔

ڈبل کلک کرنا مناسب طے شدہ اصولوں پر چلتا ہے: تصاویر، ویڈیوز اور موسیقی Omaview میں کھلتی ہیں، PDFs Document Viewer میں، Markdown Omawrite میں، اور سادہ متن آپ کے editor میں، Plain میں جب تک آپ _Setup > Defaults > Editor_ کے تحت کوئی اور نہ چن لیں۔

#### دوسرے کمپیوٹر، نیٹ ورک شیئرز اور فون

آپ کے [Tailscale](36-networking.md#tailscale) نیٹ ورک پر موجود مشینیں خود بخود Files کے sidebar میں ظاہر ہو جاتی ہیں، اور SFTP کے ذریعے کھلتی ہیں۔ یہ آپ کے اپنے کمپیوٹرز تک پہنچنے کا سب سے آسان طریقہ ہے۔

Windows share یا NAS کے لیے پہلے terminal میں ایک command درکار ہوتی ہے۔ Omarchy ان کو mount کرنے کے لیے درکار ہر چیز کے ساتھ آتا ہے، لیکن Files میں اس کے لیے کوئی بٹن نہیں ہے:

```
gio mount smb://nas.local/photos
```

اگر share کو ان کی ضرورت ہو تو وہ username اور password مانگتا ہے۔ پھر share `/run/user/$UID/gvfs/` کے تحت ایک فولڈر کے طور پر ظاہر ہوتا ہے، جسے آپ `Ctrl + L` دبا کر اور وہ path ٹائپ کر کے Files میں کھول سکتے ہیں، اور `Ctrl + P` کے ساتھ pin کر سکتے ہیں تاکہ اگلی بار وہ ایک کلک پر ہو۔ NFS بھی اسی طرح `nfs://server/path` کے ساتھ کام کرتا ہے۔ `gio mount -u smb://nas.local/photos` اسے منقطع کر دیتا ہے۔

Android فون بھی USB کیبل کے ذریعے اسی طرح کام کرتا ہے۔ جب فون پوچھے کہ کیبل کس لیے ہے تو فون کو _File transfer_ پر سیٹ کریں، پھر اس کا پتہ دیکھنے کے لیے `gio mount -li` چلائیں (وہ `mtp://` سے شروع ہوتا ہے)، اسے `gio mount` کے ساتھ mount کریں، اور اس کی storage اسی فولڈر میں ظاہر ہو جاتی ہے۔

iPhones کیبل کے ذریعے سپورٹ نہیں کیے جاتے۔ اس کی بجائے [LocalSend](#localsend) استعمال کریں، جو اسی Wi-Fi پر موجود کسی بھی فون کے ساتھ کام کرتا ہے اور اسے بالکل کسی کیبل کی ضرورت نہیں ہوتی۔

#### کسی فائل کو مختلف ایپ میں کھولنا

کسی ایک فائل کو طے شدہ ایپ کے علاوہ کسی اور میں کھولنے کے لیے، Files میں اس پر right-click کریں (یا `Alt + Enter` دبائیں) اور اسے کسی دوسری ایپ کے ساتھ کھولنا منتخب کریں۔

آپ کا browser، terminal اور editor Omarchy menu میں _Setup > Defaults_ کے تحت چنے جاتے ہیں، اور ہر ایپ اسی انتخاب کی پیروی کرتی ہے۔

کسی بھی دوسری قسم کی فائل کے لیے، آپ terminal سے طے شدہ ایپ تبدیل کرتے ہیں۔ فرض کریں آپ چاہتے ہیں کہ PDFs Document Viewer کی بجائے Chrome میں کھلیں:

1. پوچھیں کہ یہ کس قسم کی فائل ہے: `xdg-mime query filetype ~/Documents/report.pdf` کا جواب `application/pdf` آتا ہے۔
2. ایپ کا نام تلاش کریں: `ls /usr/share/applications ~/.local/share/applications` ہر ایپ کو `.desktop` فائل کے طور پر فہرست کرتا ہے، اور Chrome کی فائل `google-chrome.desktop` ہے۔
3. دونوں کو ملا دیں: `xdg-mime default google-chrome.desktop application/pdf`۔

`xdg-mime query default application/pdf` دکھاتا ہے کہ اس وقت کیا سیٹ ہے۔

### Disktree

جب ڈرائیو بھر جائے اور آپ کو بالکل اندازہ نہ ہو کہ اسے کیا کھا رہا ہے، تو Omarchy menu (`Super + Space`) سے [Disktree](https://github.com/tobi/disktree) چلائیں۔ یہ آپ کی home directory کا گرافیکل treemap دکھاتا ہے۔ بڑے blocks زیادہ جگہ لیتے ہیں؛ keyboard یا mouse کے ساتھ ڈائریکٹریوں میں اندر جائیں، جو جانا چاہیے اسے نشان زد کریں، اور کچھ بھی ہٹانے سے پہلے اپنے انتخابات کا جائزہ لیں۔ پوری ڈسک کو scan کرنے کے لیے `disktree --disk` چلائیں۔

## لکھنا اور دفتر

### Plain

[Plain](https://github.com/omacom/plain) config فائلوں کے لیے Omarchy کا اپنا انتہائی سادہ text editor ہے، جس میں `Ctrl + S`، `Ctrl + Z` اور `Ctrl + F` جیسی معمول کی keys ہیں۔ یہ نئی تنصیبات پر طے شدہ editor ہے، تو یہی config اور text فائلیں کھولتا ہے جب تک آپ _Setup > Defaults > Editor_ کے تحت کوئی اور نہ چن لیں۔

![sidebar میں فائل فہرست کے ساتھ Lua config فائل کو edit کرتا ہوا Plain](images/guis-plain.webp)

آپ Plain کو `Super + Shift + N` کے ساتھ، یا Omarchy menu (`Super + Space`) کے ذریعے _Text Editor_ کے طور پر شروع کرتے ہیں۔

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) Omarchy کی اپنی انتہائی سادہ Markdown لکھنے کی ایپ ہے۔ کوئی vaults نہیں، کوئی plugins نہیں، بس آپ اور الفاظ۔

آپ Omawrite کو `Super + Shift + W` کے ساتھ شروع کرتے ہیں۔

### Obsidian

[Obsidian](https://obsidian.md/) ایک مفت اور انتہائی قابل توسیع نوٹ لینے کی ایپلیکیشن ہے جو storage کے لیے سادہ Markdown فائلیں استعمال کرتی ہے۔

Obsidian تمام مقاصد کے لیے مفت ہے، بشمول ذاتی، تجارتی اور غیر منافع بخش استعمال۔ یہ iOS اور Android پر موبائل ایپس کے ساتھ [syncing کے لیے تجارتی add-on](https://obsidian.md/sync) بھی پیش کرتا ہے ([pricing](https://obsidian.md/pricing) دیکھیں)۔

آپ Obsidian کو `Super + Shift + O` کے ساتھ شروع کرتے ہیں۔ اسے اپنی Omarchy theme کی پیروی کرانے کے لیے، ایپ کے اندر _Appearance > Themes_ کے ذریعے Omarchy theme منتخب کریں۔

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) word processor، spreadsheet، presentations، drawing application اور مزید کے ساتھ ایک مکمل office package ہے۔ یہ Microsoft Office کی فائلوں کے ساتھ مطابقت رکھتا ہے، تو یہ ان Word documents کو کھول سکنے کا ایک بہترین طریقہ ہے۔

آپ LibreOffice کو Omarchy menu (`Super + Space`) کے ذریعے شروع کرتے ہیں۔

### Hype

[Hype](https://github.com/omacom/hype) Omarchy کی اپنی presentation ایپ ہے۔ آپ کا deck ایک واحد Markdown فائل ہے جس کے ساتھ اس کی تصاویر اور ویڈیوز ہیں: ہر slide کو live preview کے نیچے لکھیں، slides کو ترتیب میں drag کریں، پھر fullscreen پیش کریں یا PDF اور PowerPoint میں export کریں۔ یہ آپ کی Omarchy theme بھی اپنا لیتا ہے۔

![ایک slide کو edit کرتا ہوا Hype، بائیں طرف slide thumbnails اور preview کے نیچے slide کا Markdown](images/guis-hype.webp)

آپ Hype کو Omarchy menu (`Super + Space`) کے ذریعے شروع کرتے ہیں۔ ہر hotkey دیکھنے کے لیے اس کے اندر `?` دبائیں۔

### Signed

[Signed](https://github.com/omacom/signed) PDFs پر دستخط کرنے اور انہیں بھرنے کا Omarchy کا اپنا طریقہ ہے۔ اپنے محفوظ شدہ دستخط، متن اور آج کی تاریخ کو کسی صفحے پر کہیں بھی رکھیں، پھر اصل کے ساتھ ایک دستخط شدہ نقل محفوظ کریں۔ کیسے کرنا ہے اس کے لیے [PDFs بھرنا](21-filling-out-pdfs.md) دیکھیں۔

![تاریخوں اور دستخط کے ساتھ بھرے گئے کرایہ نامے کے ساتھ Signed](images/guis-signed.webp)

آپ Signed کو Omarchy menu (`Super + Space`) کے ذریعے شروع کرتے ہیں، یا file manager سے اس کے ساتھ PDF کھولتے ہیں۔

## تصاویر، ویڈیو اور موسیقی

### Omaview

[Omaview](https://github.com/omacom/omaview) Omarchy کا اپنا picture viewer اور media player ہے: آپ کی تصاویر، ویڈیوز اور موسیقی کے لیے ایک window۔ ایک تصویر کھولیں اور arrow keys اس کے فولڈر کی باقی تصاویر میں آگے بڑھتی ہیں، `N` اور `P` کسی بھی چیز کے لیے یہی کرتے ہیں، اور `Ctrl + M` پورے فولڈر کو grid کے طور پر دکھاتا ہے۔ یہ HEIC، AVIF اور JPEG XL تصاویر بھی دکھاتا ہے، اور کسی بھی لمبی چیز میں وہیں سے شروع کرتا ہے جہاں آپ نے چھوڑا تھا۔

![تصاویر کے فولڈر کو thumbnails کے grid کے طور پر دکھاتا ہوا Omaview](images/guis-omaview.webp)

Fullscreen کے لیے `F` دبائیں، تصویر کو Omasnap میں edit کرنے یا ویڈیو کو Omacut میں trim کرنے کے لیے `E`، تصویر print کرنے کے لیے `Ctrl + P`، اور فائل کو Trash میں منتقل کرنے کے لیے `Delete` دبائیں (`Ctrl + Z` اسے واپس لاتا ہے)۔ ہر hotkey دیکھنے کے لیے اس کے اندر `?` دبائیں۔

آپ Omaview کو Omarchy menu (`Super + Space`) کے ذریعے _Media Viewer_ کے طور پر شروع کرتے ہیں، یا بس file manager میں کسی تصویر، ویڈیو یا گانے پر double-click کرتے ہیں۔

### Omacut

[Omacut](https://github.com/omacom-io/omacut) Omarchy کا اپنا video trimmer ہے۔ جب آپ کو صرف کسی clip کے شروع اور آخر کو کاٹنا ہو، تو یہ مکمل video editor چلانے سے بہتر ہے۔

آپ Omacut کو Omarchy menu (`Super + Space`) کے ذریعے شروع کرتے ہیں۔

### Monologue

[Monologue](https://github.com/omacom/monologue) Omarchy کا اپنا webcam recorder ہے۔ اپنا camera اور microphone ایک بار چنیں، پھر record کرنے کے لیے `Space` دبائیں، اور اسی take کو pause کرنے اور دوبارہ شروع کرنے کے لیے پھر دبائیں۔ یہ ہمیشہ آپ کے camera کی اعلیٰ ترین resolution پر record کرتا ہے، live microphone meter کے ساتھ تاکہ آپ شروع کرنے سے پہلے اپنے levels جانچ سکیں۔

Take روکیں اور وہ فوراً ایک built-in editor میں کھل جاتا ہے۔ کسی clip کو تقسیم کرنے کے لیے اس پر double-click کریں، ہر حصے کو trim کرنے کے لیے handles کو drag کریں، اور جو حصے آپ نہیں چاہتے انہیں ہٹا دیں۔ پھر اسے MP4 کے طور پر محفوظ کریں۔ آپ کی اصل recording اس وقت تک رکھی جاتی ہے جب تک آپ اسے discard نہ کر دیں، تو آپ ہمیشہ واپس آ کر اسے مختلف انداز میں کاٹ سکتے ہیں۔

آپ Monologue کو Omarchy menu (`Super + Space`) کے ذریعے شروع کرتے ہیں۔

### Pinta

[Pinta](https://www.pinta-project.com/) ایک بنیادی image editing ٹول ہے جو cropping، resizing اور دیگر بنیادی تبدیلیوں کے لیے بہترین ہے۔ بس Photoshop کے متبادل کی توقع نہ رکھیں۔ لیکن اس میں اب بھی Magic Wand اور layers ہیں!

آپ Pinta کو Omarchy menu (`Super + Space`) کے ذریعے شروع کرتے ہیں۔

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) Omarchy کے [مقامی ماڈلز](32-ai.md#local-models) کے ساتھ آپ کی اپنی مشین پر تصاویر، video clips اور گانے بناتا ہے۔ ایک تصویر بیان کریں اور اسے ظاہر ہوتے دیکھیں، پھر یہ کہہ کر اسے تبدیل کریں کہ کیا تبدیل ہونا چاہیے۔

![ایک تیار کردہ تصویر دکھاتا ہوا Fantasi، کنارے پر پہلے کے نتائج](images/guis-fantasi.webp)

آپ Fantasi کو Omarchy menu (`Super + Space`) کے ذریعے شروع کرتے ہیں۔

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) آپ کی منتخب کردہ صنف میں لامتناہی موسیقی چلاتا ہے، جو مقامی music model کے ذریعے آپ کی اپنی مشین پر بنائی جاتی ہے۔

![waveform اور playback controls کے ساتھ ایک lo-fi دھن چلاتا ہوا Flowtunes](images/guis-flowtunes.webp)

آپ Flowtunes کو Omarchy menu (`Super + Space`) کے ذریعے شروع کرتے ہیں۔

## شیئرنگ اور پیغام رسانی

### LocalSend

[LocalSend](https://localsend.org/) آپ کو اسی نیٹ ورک پر ایپ چلانے والے دوسرے آلات کو فائلیں بھیجنے دیتا ہے، جیسے Apple کا AirDrop۔ البتہ یہ cross-platform ہے، تو آپ Windows، macOS، Android، iOS اور یقیناً Linux کو اور ان سے فائلیں بھیج سکتے ہیں۔

آپ Share menu کو `Super + Ctrl + S` پر یا Omarchy menu میں _Trigger > Share_ کے تحت کھول سکتے ہیں۔ یہ آپ کو چار اختیارات دیتا ہے:

- **Clipboard** جو کچھ آپ نے copy کیا ہے اسے text فائل کے طور پر بھیجتا ہے۔ خود کو email کیے بغیر اپنے فون پر link یا snippet پہنچانے کے لیے بہترین۔
- **File** ایک file picker کھولتا ہے جہاں آپ ایک ساتھ کئی منتخب کر سکتے ہیں۔
- **Folder** ایک پوری directory بھیجتا ہے۔
- **Receive** اصل LocalSend کھولتا ہے تاکہ کوئی دوسرا آلہ آپ کو کچھ بھیج سکے۔

یہی کام terminal سے `omarchy share clipboard`، `omarchy share file [path]` اور `omarchy share folder [path]` کے ساتھ ہوتا ہے۔ path چھوڑ دیں اور آپ کو picker ملتا ہے۔

آپ سیدھا file manager سے بھی بھیج سکتے ہیں: Files میں کسی بھی انتخاب پر right-click کریں اور اسے LocalSend کے ساتھ share کریں۔

Omarchy کی firewall طے شدہ طور پر LocalSend کے port کے سوا بند ہوتی ہے، تو یہ نئی تنصیب پر شروع سے ہی کام کرتا ہے۔ [سیکیورٹی](49-security.md) دیکھیں۔

### Signal

[Signal](https://signal.org/) end-to-end encrypted messaging کا بانی ہے، اور ہر اس شخص کے لیے ایک بہترین رابطے کا اختیار ہے جو بڑے tech conglomerates میں سے کسی ایک کے ذریعے جانا پسند نہ کرے۔

آپ Signal کو `Super + Shift + G` کے ساتھ شروع کرتے ہیں۔ یہ base install کا حصہ نہیں ہے، تو پہلی بار جب آپ وہ دبائیں گے، Omarchy آپ کو اسے install کرنے کی پیشکش کرے گا (یہ Omarchy menu میں _Install > Service_ کے تحت بھی ہے)۔

## یوٹیلیٹیز اور گیمز

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) Omarchy کا اپنا calculator ہے، جو floating window میں کھلتا ہے۔

آپ Omacalc کو `Super + Shift + Q` کے ساتھ شروع کرتے ہیں (یا calculator key کے ساتھ، اگر آپ کے keyboard میں ایک ہو)۔

### Aether

[Aether](https://github.com/bjarneo/aether) ایک theming ایپلیکیشن ہے جو background image سے رنگ نکال کر انہیں مکمل، مربوط theme میں بدل سکتی ہے۔ یہ [اپنی theme خود بنانے](43-making-your-own-theme.md) کا سب سے آسان طریقہ ہے۔

آپ Aether کو Omarchy menu (`Super + Space`) کے ذریعے شروع کرتے ہیں۔

### Game Vibes

Game Vibes، Omarchy menu (`Super + Space`) میں، وہ جگہ ہے جہاں Omarchy کے چھوٹے games رہتے ہیں۔ ہر ایک ایک واحد web page ہے جو آپ کی theme کی پیروی کرتا ہے:

![Cards منتخب ہونے اور دائیں طرف مزید games کے ساتھ Game Vibes launcher](images/guis-game-vibes.webp)

- **Checkmate** کسی دوست یا built-in مخالف کے خلاف 3D شطرنج کا game ہے۔
- **Cards** Klondike solitaire ہے۔
- **Death Wish** کانٹوں اور آریوں سے بھرے دس کمروں کا pixel-precise platformer ہے۔
- **Neon Swarm** ایک arcade shooter ہے۔

Game Vibes full screen کھلتا ہے: `Super + F` اسے window بنا دیتا ہے، اور `Super + W` اسے بند کر دیتا ہے۔

| کلید | فنکشن |
| --- | --- |
| Arrows اور `Return` | کوئی game چنیں |
| کسی game کی title screen سے `Esc`، یا اس کے paused ہونے پر `Q` | فہرست میں واپس آئیں |
| فہرست میں `N` | اپنے [agent](32-ai.md) کے ساتھ نیا game شروع کریں |
| کسی game پر `V` | اسے ساتھ agent chat کے ساتھ کھولیں اور اس پر live کام جاری رکھیں |

جو games آپ agent کے ساتھ بناتے ہیں وہ یہاں بھی ظاہر ہوتے ہیں: agents panel میں _Make something cool > Game_ چنیں اور ایک بیان کریں، یا Game Vibes میں پہلے سے موجود کسی game کا نام لے کر اس پر کام جاری رکھیں۔ agent اسے `~/Games/vibes` میں copy کرتا ہے، جہاں وہ تبدیل کرنے کے لیے آپ کا ہے، اور مکمل ہونے پر اسے کھولتا ہے۔ آپ وہ copy خود `omarchy games vibes copy <game>` کے ساتھ بنا سکتے ہیں۔

کسی اور کا share کیا گیا game theme کی طرح install ہوتا ہے: _Install > Gaming > Game Vibes_ چنیں اور اس کا git address paste کریں، یا `omarchy games vibes install <git-repo-url>` چلائیں۔ _Remove > Gaming_ کسی ایک کو پھر نکال دیتا ہے، اور _Update > Game Vibes Games_ نئے versions لاتا ہے۔ Games three.js کی اس copy کو استعمال کرتے ہیں جو Omarchy کے ساتھ آتی ہے، تو وہ connection کے بغیر چلتے ہیں۔
