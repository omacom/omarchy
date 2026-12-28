# اپنی تھیم خود بنانا

تھیم `~/.config/omarchy/themes` میں ایک فولڈر ہوتا ہے۔ اس کا دل رنگوں کی ایک فائل، `colors.toml`، ہے، جسے Omarchy ہر اس ایپ کے لیے مماثل configs میں بدل دیتا ہے جسے وہ تھیم دیتا ہے۔ جب تک آپ کی تھیم اس فولڈر کے اندر ہے، یہ تھیم منتخب کرنے کے menu میں شامل رہتی ہے۔

اسے بنانے کے تین طریقے ہیں:

- **کسی agent کے ساتھ۔** agents panel میں _Vibe Studios > Theme_ منتخب کریں، app launcher سے Theme Studio کھولیں، یا `omarchy studio theme` چلائیں، اور کوئی انداز، کوئی مزاج، یا کوئی جگہ بیان کریں۔ Theme Studio تھیم کو ایک desktop کے طور پر دکھاتا ہے جبکہ آپ کا agent اس پر کام کرتا ہے۔ menu اور panels دیکھنے کے لیے desktop پر click کریں، اور صرف wallpaper دیکھنے کے لیے دوبارہ click کریں، کوئی بھی رنگ یا wallpaper خود بدلیں، اور جب پسند آ جائے تو _Apply theme_ دبائیں۔ ایسی تھیم حاصل کرنے کے لیے _A full theme_ پر نشان لگائیں جس میں وہ سب کچھ ہو جو کسی تھیم میں ہو سکتا ہے: light اور dark، window کے کونے، gaps اور borders، animations، شفاف terminals، menus، cursors، اور logos۔ _In this theme_ دکھاتا ہے کہ کسی تھیم میں کیا ہے اور جو کمی ہے وہ شامل کر دیتا ہے، تاکہ ایک سادہ تھیم بعد میں بڑھ سکے۔
- **اپنے ہاتھ سے۔** موجودہ تھیمز میں سے کسی ایک کو بنیاد کے طور پر copy کریں (`/usr/share/omarchy/themes` میں دیکھیں)، پھر دل خوش ہونے تک اس میں تبدیلیاں کریں۔
- **Aether کے ساتھ۔** شامل Aether application آپ کو ایک خوبصورت GUI استعمال کر کے نئی تھیم بنانے دیتی ہے، جس میں رنگوں کے ساتھ کھیلا اور backgrounds تلاش کیے جا سکتے ہیں۔ اسے `Super + Alt + Space` پر apps grid سے شروع کریں۔

### colors.toml کن چیزوں کو تھیم دیتا ہے

جس اہم فائل میں آپ کو تبدیلی کرنی ہے وہ `colors.toml` ہے۔ یہ رنگوں کا وہ مجموعہ متعین کرتی ہے جو ان کے لیے configurations بنانے میں استعمال ہوتا ہے:

- پورا Omarchy shell (اوپری bar، menu، notifications، OSD، اور lock screen) اور Hyprland
- terminal (Foot/Alacritty/Ghostty/Kitty) اور btop
- Chrome اور دیگر Chromium browsers
- Neovim، Helix، VSCode، اور Obsidian
- Qt apps، app icons، input method، اور screen-share picker
- keyboard کی backlight
- کئی AI tools (Claude، Pi، Hermes، T3 Code، Herdr)

### لائٹ موڈ

اگر آپ light mode تھیم بنا رہے ہیں تو اپنے `colors.toml` کے اوپر `mode = "light"` لگائیں۔ پھر یہ تمام apps کے لیے خودکار طور پر light mode کے ساتھ جوڑ دی جائے گی۔ (اپنی تھیم کی جڑ میں `light.mode` نامی خالی فائل رکھ دینا بھی کام کرتا ہے۔)

### بوٹ اور login screens

بوٹ کے وقت drive کا password مانگنے والی screen، اور login screen، Omarchy logo کو آپ کی تھیم کے `accent` رنگ میں اس کے `background` پر بناتی ہیں، جس میں password field اس کے `foreground` میں ہوتا ہے اور غلط password کے لیے `red` ہوتا ہے۔ ان کے لیے کچھ اضافی بھیجنے کی ضرورت نہیں، لیکن ایک تھیم یہ کر سکتی ہے: `splash/unlock.png` logo کی جگہ لے لیتا ہے، اور `splash/shutdown.png` shutdown screen کے icon کی جگہ لے لیتا ہے۔ انہیں زیادہ سے زیادہ 320 ضرب 200 pixels اور 16 رنگوں کی pixel art کے طور پر بنائیں۔ اس سے بڑی تصاویر کو سکڑ کر اس سائز کا کر دیا جاتا ہے۔ `colors.toml` کے ساتھ پڑا `unlock.png` یا `preview-unlock.png` استعمال نہیں ہوتا۔ Apple Silicon Macs پر، drive password screen تھیم چاہے کوئی بھی ہو، Omarchy کی default شکل ہی رکھتی ہے۔

### آغاز کی آواز

ایک تھیم login کے وقت آواز کے ساتھ آپ کا استقبال کر سکتی ہے۔ اپنی تھیم کی جڑ میں تقریباً دو سیکنڈ کی `startup.mp3`، `startup.ogg` یا `startup.wav` شامل کریں؛ ڈھائی سیکنڈ سے آگے کی ہر چیز کاٹ دی جاتی ہے۔ Startup sounds اس وقت تک off رہتی ہیں جب تک آپ انہیں _Appearance > Sounds > Startup_ کے تحت on نہ کریں، جو موجودہ تھیم کی آواز بھی چلاتا ہے تاکہ آپ اسے سن سکیں۔ اسے دوبارہ سننے کے لیے `omarchy theme startup sound play` چلائیں۔

### Icons، cursors، ایک screensaver اور fonts

ایک تھیم رنگوں سے آگے بڑھ کر ان میں سے ہر ایک کی اپنی چیزیں بھی لا سکتی ہے۔ یہ اس وقت تک دکھائی دیتی ہیں جب تک آپ کی تھیم on ہے، اور جو کچھ لوگوں نے خود منتخب کیا تھا وہ اگلی تھیم کے ساتھ واپس آ جاتا ہے:

- `icons/` میں app icons ہوتے ہیں، جو [ایک icon set](39-themes.md) کی طرح ترتیب دیے جاتے ہیں۔
- `cursors/` میں mouse cursors ہوتے ہیں، جو ایک cursor set کی طرح ترتیب دیے جاتے ہیں۔
- `screensaver/` میں ایک `screensaver.mp4` ہوتا ہے جو loop ہوتا ہے، یا ایک `screensaver.frag` shader ہوتا ہے جسے graphics card بناتا ہے۔
- `fonts/` میں bar، menus اور notifications کے لیے fonts ہوتے ہیں۔ `family`، font کا نام، اور `file`، فولڈر میں اس کی فائل، ایک کو منتخب کرتے ہیں: `colors.toml` والی تھیم کے لیے `shell.toml` میں `[font]` کے تحت، یا `theme.toml` والی تھیم کے لیے `[shell.font]` کے تحت، جو پورے تھیم کو رکھتا ہے اور `colors.toml` کی جگہ لے لیتا ہے۔ terminal وہی font رکھتا ہے جو لوگوں نے منتخب کیا ہو، الا یہ کہ کسی `theme.toml` میں `[terminal]` کے تحت کوئی `font` ہو۔

### ان apps کو تھیم دینا جنہیں Omarchy شامل نہیں کرتا

اگر آپ کوئی ایسی app استعمال کرتے ہیں جو اوپر والی فہرست میں نہیں ہے تو آپ Omarchy کو خود سکھا سکتے ہیں کہ اسے template کے ساتھ کیسے تھیم دے۔ `~/.config/omarchy/themed/` میں ایک فائل رکھیں جس کا نام اس config کے نام پر ہو جو یہ بناتی ہے، اس کے ساتھ `.tpl` extension ہو، اور config کو `{{ background }}`، `{{ foreground }}`، `{{ accent }}`، `{{ red }}`، `{{ color0 }}` سے لے کر `{{ color15 }}` تک، اور palette کے باقی حصے کو placeholders کے طور پر لکھ کر لکھیں۔ ہر بار جب آپ تھیمز بدلتے ہیں، فائل اس تھیم کے رنگوں کے ساتھ دوبارہ بن جاتی ہے۔

اس فولڈر میں copy کرنے کے لیے مکمل تبصروں والی `alacritty.toml.tpl.sample` موجود ہے۔ یہ ہر وہ variable درج کرتی ہے جسے آپ استعمال کر سکتے ہیں، اس کے علاوہ ان apps کے لیے `_strip` اور `_rgb` modifiers بھی جو اپنے رنگ بغیر `#` کے یا decimal RGB کے طور پر چاہتی ہیں۔ آپ کے templates کو Omarchy کے اپنے templates پر ترجیح حاصل ہے، اس لیے آپ اسے یہ override کرنے کے لیے بھی استعمال کر سکتے ہیں کہ کوئی built-in app کیسے تھیم پاتی ہے۔

### اپنی تھیم تقسیم کرنا

اپنی تھیم share کرنے کے لیے اسے کسی public git server، جیسے GitHub، پر رکھیں۔ پھر لوگ اس URL کے ساتھ Omarchy menu (`Super + Space`) میں _Appearance > Theme > Install_ استعمال کر کے اسے install کر سکتے ہیں۔

repo کا نام `omarchy-[themename]-theme` رکھیں، اور installation کے بعد تھیم theme selection menu میں درست طور پر صرف `[themename]` کے طور پر دکھائی دے گی۔ وہ `[themename]` تھیم کی directory کا نام بن جاتا ہے، اس لیے اس کے لیے اصول ہیں:

- اس کا آغاز کسی حرف، کسی ہندسے، یا underscore سے ہونا چاہیے۔
- باقی حصے میں حروف، ہندسے، `.`، `_`، `+`، اور `-` ہو سکتے ہیں۔
- بڑے حروف آپ کے لیے چھوٹے حروف میں بدل دیے جاتے ہیں۔
- اس کے علاوہ کوئی بھی چیز، جیسے space، quote، یا غیر انگریزی حرف، install کے وقت مسترد کر دی جاتی ہے۔

چنانچہ `omarchy-tokyo-night-theme`، `omarchy-flexoki_light-theme`، اور `omarchy-c++-theme` سب ٹھیک install ہو جاتے ہیں۔

آپ [omarchy-site repo](https://github.com/omacom-io/omarchy-site) کو pull request بھیج کر اپنی تھیم کو [اضافی تھیمز کے صفحے](https://omarchy.org/themes/) میں شامل کروا سکتے ہیں۔

### install کی گئی تھیم میں کیا ہو سکتا ہے

کسی کی تھیم install کرنے سے آپ کے desktop کی شکل بدلنی چاہیے، یہ نہیں کہ وہ کیا چلاتا ہے۔ اس لیے Omarchy دونوں قسم کی تھیمز کے ساتھ مختلف سلوک کرتا ہے:

- **ایک تھیم جو آپ خود لکھتے ہیں** `~/.config/omarchy/themes` میں، اس میں جو چاہیں رکھ سکتے ہیں۔ یہ آپ کی machine اور آپ کی فائل ہے، اور Omarchy اس سب کو لاگو کرتا ہے۔
- **کسی اور کی repo سے install کی گئی تھیم** `omarchy theme install` کے ساتھ، ہر وہ چیز رکھتی ہے جو رنگ ہے، اور وہ چند فائلیں کھو دیتی ہے جو آپ کی machine پر code چلاتیں۔

install کی گئی تھیم سے کیا ہٹایا جاتا ہے، اور کیوں:

| فائل | اسے کیوں ہٹایا جاتا ہے |
| --- | --- |
| کوئی بھی `.lua` فائل | کسی تھیم کی `hyprland.lua` وہ Lua ہے جسے آپ کا compositor login کے وقت چلاتا ہے |
| terminal configs (`alacritty.toml`، `foot.ini`، `ghostty.conf`، `kitty.conf`) | ایک terminal config اس program کا نام بتاتی ہے جسے آپ کا terminal شروع کرتا ہے |
| `vscode.json` | یہ install کرنے کے لیے ایک VSCode extension کا نام بتاتا ہے |

الا یہ کہ تھیم میں `theme.toml` ہو، باقی سب کچھ بالکل اسی طرح کام کرتا ہے جیسے تھیم کے مصنف نے لکھا تھا: `btop.theme`، `chromium.theme`، `helix.toml`، `shell.toml`، backgrounds، previews، اور کوئی بھی icons، cursors، screensaver اور fonts، سب برقرار رہتے ہیں۔ صرف جو ہٹایا گیا تھا وہی آپ کی machine پر `colors.toml` سے دوبارہ بنایا جاتا ہے۔ اس لیے اگر آپ تھیم تقسیم کر رہے ہیں تو اسے ان فائلوں کے گرد نہ بنائیں۔ اس کے بجائے وہی شکلیں `theme.toml` میں رکھیں، اور وہ ہر اس شخص کے لیے کام کریں گی جو اسے install کرے گا۔

Omarchy دونوں قسموں میں اس بات سے فرق کرتا ہے کہ آیا تھیم کے اندر اس کی اپنی git repo ہے، جو وہی ہے جو `omarchy theme install` clone کرتے وقت پیچھے چھوڑ جاتا ہے۔

## پورے تھیم کے لیے ایک فائل

ایک `theme.toml` سب کچھ رکھ سکتا ہے: رنگ، terminals کتنے شفاف ہیں، windows کی ترتیب، gaps، کونے، shadows، animations، titlebars اور picture frames، bar، menu اور panels، mouse cursors، اور About میں logo۔ پھر اس کے ساتھ صرف تصاویر رہتی ہیں، اور پرانی فائلیں نظر انداز کر دی جاتی ہیں۔ یہ تھیم کے light اور dark version بھی رکھ سکتا ہے:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

ان کے درمیان `omarchy theme mode light` اور `omarchy theme mode dark` کے ساتھ بدلیں۔ [ہر setting یہاں درج ہے](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml)۔
