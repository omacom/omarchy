# اپنی خود کی Theme بنانا

Theme `~/.config/omarchy/themes` میں موجود ایک فولڈر ہوتی ہے۔ اس کا دل رنگوں کی ایک فائل، `colors.toml`، ہوتی ہے، جسے Omarchy ہر اس app کے لیے مماثل configs میں بدل دیتا ہے جسے وہ theme کرتا ہے۔ جب تک آپ کی theme اس فولڈر کے اندر ہے، وہ theme منتخب کرنے کے menu میں شامل رہتی ہے۔

اسے بنانے کے تین طریقے ہیں:

- **کسی agent کے ساتھ۔** agents panel میں _Make something cool > Theme_ منتخب کریں، app launcher سے Theme Studio کھولیں، یا `omarchy studio theme` چلائیں، اور کوئی انداز، کوئی مزاج، یا کوئی جگہ بیان کریں۔ آپ کا agent اس پر کام کرتا ہے تو Theme Studio theme کو ایک desktop کے طور پر دکھاتا ہے۔ windows کے بغیر wallpaper دیکھنے کے لیے desktop پر click کریں، کوئی بھی رنگ یا wallpaper خود بدلیں، اور جب پسند آ جائے تو _Apply theme_ دبائیں۔
- **ہاتھ سے۔** موجودہ themes میں سے کسی ایک کو بنیاد کے طور پر copy کریں ( `/usr/share/omarchy/themes` میں دیکھیں)، پھر دل خوش ہونے تک اس میں تبدیلیاں کریں۔
- **Aether کے ساتھ۔** شامل Aether application آپ کو رنگوں کے ساتھ کھیلنے اور backgrounds تلاش کرنے کے لیے ایک خوبصورت GUI کے ذریعے نئی theme بنانے دیتی ہے۔ اسے `Super + Alt + Space` پر apps grid سے شروع کریں۔

### `colors.toml` کن چیزوں کو theme کرتا ہے

اصل فائل جس میں آپ کو تبدیلی کرنی ہے وہ `colors.toml` ہے۔ یہ وہ رنگوں کا مجموعہ متعین کرتی ہے جو ان کے لیے configurations بنانے میں استعمال ہوتا ہے:

- مکمل Omarchy shell (اوپر والی bar، menu، notifications، OSD، اور lock screen) اور Hyprland
- terminal (Foot/Alacritty/Ghostty/Kitty) اور btop
- Chrome اور دوسرے Chromium browsers
- Neovim، Helix، VSCode، اور Obsidian
- Qt apps، app icons، input method، اور screen-share picker
- keyboard backlight
- کئی AI tools (Claude، Pi، Hermes، T3 Code، Herdr)

### Light mode

اگر آپ light mode theme بنا رہے ہیں تو اپنے `colors.toml` کے سب سے اوپر `mode = "light"` مقرر کریں۔ پھر یہ تمام apps کے لیے خود بخود light mode کے ساتھ جوڑ دی جائے گی۔ (اپنی theme کے root میں `light.mode` نامی خالی فائل ڈالنا بھی کام کرتا ہے۔)

### Boot اور login screens

وہ screen جو boot کے وقت drive password مانگتی ہے، اور login screen، آپ کی theme کے `background` پر اس کے `accent` رنگ میں Omarchy logo بناتی ہیں، password field اس کے `foreground` میں اور غلط password کے لیے `red` کے ساتھ۔ ان کے لیے کچھ اضافی بھیجنے کی ضرورت نہیں، اور theme کی `unlock.png` یا `preview-unlock.png` استعمال نہیں ہوتی۔ Apple Silicon Macs پر، drive password screen theme چاہے کچھ بھی ہو Omarchy کی default شکل ہی رکھتی ہے۔

### ان apps کو theme کرنا جنہیں Omarchy شامل نہیں کرتا

اگر آپ کوئی ایسی app استعمال کرتے ہیں جو اوپر والی فہرست میں نہیں ہے، تو آپ template کے ذریعے خود Omarchy کو اسے theme کرنا سکھا سکتے ہیں۔ `~/.config/omarchy/themed/` میں ایک فائل ڈالیں جس کا نام اس config کے نام پر ہو جو یہ بناتی ہے، اس کے ساتھ `.tpl` extension ہو، اور config کو `{{ background }}`، `{{ foreground }}`، `{{ accent }}`، `{{ red }}`، `{{ color0 }}` سے `{{ color15 }}` تک، اور palette کے باقی حصوں کو placeholders کے طور پر لکھ کر لکھیں۔ جب بھی آپ themes بدلتے ہیں، فائل اس theme کے رنگوں کے ساتھ دوبارہ بن جاتی ہے۔

اس فولڈر میں پوری طرح comments کے ساتھ `alacritty.toml.tpl.sample` موجود ہے جس سے copy کیا جا سکتا ہے۔ اس میں ہر وہ variable درج ہے جو آپ استعمال کر سکتے ہیں، اس کے علاوہ ان apps کے لیے `_strip` اور `_rgb` modifiers بھی ہیں جو اپنے رنگ `#` کے بغیر یا decimal RGB کے طور پر چاہتی ہیں۔ آپ کے templates کو Omarchy کے اپنے templates پر ترجیح ملتی ہے، اس لیے آپ اسے کسی built-in app کے theme ہونے کے طریقے کو override کرنے کے لیے بھی استعمال کر سکتے ہیں۔

### اپنی theme تقسیم کرنا

اپنی theme share کرنے کے لیے اسے کسی public git server، جیسے GitHub، پر رکھیں۔ پھر لوگ اس URL کے ساتھ Omarchy menu (`Super + Space`) میں _Appearance > Theme > Install_ استعمال کر کے اسے install کر سکتے ہیں۔

repo کا نام `omarchy-[themename]-theme` رکھیں، اور installation کے بعد theme انتخاب کے menu میں theme درست طور پر صرف `[themename]` کے طور پر نظر آتی ہے۔ وہ `[themename]` theme کے directory کا نام بن جاتا ہے، اس لیے اس کے لیے اصول ہیں:

- اسے کسی letter، digit، یا underscore سے شروع ہونا چاہیے۔
- باقی حصے میں letters، digits، `.`، `_`، `+`، اور `-` ہو سکتے ہیں۔
- بڑے حروف آپ کے لیے چھوٹے حروف میں بدل دیے جاتے ہیں۔
- اس کے علاوہ کچھ بھی، جیسے space، quote، یا غیر انگریزی حرف، install کے وقت مسترد کر دیا جاتا ہے۔

لہٰذا `omarchy-tokyo-night-theme`، `omarchy-flexoki_light-theme`، اور `omarchy-c++-theme` سب ٹھیک install ہو جاتے ہیں۔

آپ [omarchy-site repo](https://github.com/omacom-io/omarchy-site) کو pull request بھیج کر اپنی theme کو [اضافی themes کے صفحے](https://omarchy.org/themes/) میں شامل کروا سکتے ہیں۔

### ایک installed theme میں کیا ہو سکتا ہے

کسی کی theme install کرنے سے آپ کے desktop کی شکل بدلنی چاہیے، یہ نہیں کہ وہ کیا چلاتا ہے۔ اس لیے Omarchy دونوں طرح کی themes کے ساتھ الگ سلوک کرتا ہے:

- **وہ theme جو آپ خود لکھتے ہیں** `~/.config/omarchy/themes` میں، اس میں جو چاہیں رکھ سکتے ہیں۔ یہ آپ کی machine اور آپ کی فائل ہے، اور Omarchy اس کی سب کچھ apply کرتا ہے۔
- **وہ theme جو کسی اور کے repo سے install کی گئی ہو** `omarchy theme install` کے ساتھ، وہ سب کچھ رکھتی ہے جو رنگ ہے، اور ان چند فائلوں کو کھو دیتی ہے جو آپ کی machine پر code چلائیں گی۔

installed theme سے کیا ہٹایا جاتا ہے، اور کیوں:

| فائل | اسے کیوں ہٹایا جاتا ہے |
| --- | --- |
| کوئی بھی `.lua` فائل | theme کی `hyprland.lua` وہ Lua ہے جو آپ کا compositor login پر چلاتا ہے |
| terminal configs (`alacritty.toml`، `foot.ini`، `ghostty.conf`، `kitty.conf`) | terminal config اس program کا نام بتاتی ہے جو آپ کا terminal شروع کرتا ہے |
| `vscode.json` | یہ install کرنے کے لیے کسی VSCode extension کا نام بتاتا ہے |

باقی سب کچھ بالکل ویسا ہی کام کرتا ہے جیسا theme کے مصنف نے لکھا تھا: `btop.theme`، `chromium.theme`، `helix.toml`، `shell.toml`، backgrounds اور previews سب رکھے جاتے ہیں۔ جو کچھ ہٹایا گیا تھا صرف وہی آپ کی machine پر `colors.toml` سے دوبارہ بنتا ہے۔ اس لیے اگر آپ theme تقسیم کر رہے ہیں تو اسے ان فائلوں کے گرد نہ بنائیں۔

Omarchy دونوں طرح کی themes کو اس بات سے الگ پہچانتا ہے کہ theme کے اندر اس کا اپنا git repo ہے یا نہیں، جو وہی ہے جو `omarchy theme install` clone کرتے وقت پیچھے چھوڑتا ہے۔
