# تھیمز

ایک تھیم پورے سسٹم کے رنگ اور پس منظر ایک ساتھ سیٹ کرتی ہے۔ Omarchy تیئیس خوبصورت تھیمز کے ساتھ آتا ہے۔ آپ Omarchy مینو (`Super + Space`) میں _Appearance > Theme > Choose_ کے ذریعے ان میں سے منتخب کر سکتے ہیں یا `Super + Ctrl + T` استعمال کر کے براہ راست تھیم سلیکٹر پر جا سکتے ہیں۔

ہر تھیم ڈیسک ٹاپ، ٹرمینل، Neovim، Activity Monitor (btop)، آپ کے براؤزر (Chrome، Chromium، Edge یا Brave)، اور پورے Omarchy شیل کو اسٹائل کرتی ہے: اوپر والی بار، مینو، اطلاعات، والیوم اور چمک کے پاپ اپس، اور لاک اسکرین۔ Obsidian کے لیے، آپ کو ایپ کے اندر _Appearance > Themes_ کے ذریعے Omarchy تھیم خود منتخب کرنا ہوگا۔

تھیمز کے پاس پس منظر کی تصاویر کا ایک سیٹ ہوتا ہے جن میں سے آپ `Super + Ctrl + W` استعمال کر کے منتخب کر سکتے ہیں۔ اپنی تصاویر شامل کرنے کے لیے [پس منظر](40-backgrounds.md) دیکھیں۔

آپ [اضافی تھیمز والے صفحے](https://omarchy.org/themes/) پر مزید تھیمز بھی تلاش کر سکتے ہیں یا [اپنی تھیم خود بھی بنا سکتے ہیں](43-making-your-own-theme.md)۔

### ماؤس کرسرز

اپنے موجودہ رنگوں میں سیٹس کا پیش نظارہ دیکھنے کے لیے _Appearance > Cursors > Choose_ کھولیں۔ **Kite**، جو ڈیفالٹ ہے، میں ایک مڑا ہوا پوائنٹر اور ایک گھومتا ہوا حلقہ ہے۔ **Arcade** میں سیڑھی نما کنارے اور ایک پکسل ریت گھڑی Arcade آئیکنز کے ساتھ ملتے ہیں۔ جب آپ تھیمز بدلتے ہیں تو دونوں آپ کے رنگوں کے مطابق ہو جاتے ہیں۔ معیاری کرسر پر واپس جانے کے لیے **Adwaita** منتخب کریں۔

کرسر تھیمز جو آپ خود انسٹال کرتے ہیں، کسی پیکج سے یا `~/.local/share/icons` میں، اسی پکر میں اپنے پیش نظارے کے ساتھ ظاہر ہوتی ہیں۔ وہ اپنے رنگ برقرار رکھتی ہیں۔

آپ `omarchy cursors list`، `omarchy cursors current` اور `omarchy cursors set Kite` بھی چلا سکتے ہیں۔ کسی Git ریپوزٹری سے کوئی سیٹ _Appearance > Cursors > Install_ کے تحت یا `omarchy cursors install <git-url>` کے ساتھ انسٹال کریں۔ کسی سیٹ کو ہٹانے کے لیے _Appearance > Cursors > Remove_ یا `omarchy cursors remove <name>` استعمال کریں۔ فعال سیٹ کو ہٹانے سے Kite واپس آ جاتا ہے۔

ڈیسک ٹاپ پوائنٹر فوراً بدل جاتا ہے۔ اگر کوئی ونڈو اب بھی پچھلا پوائنٹر دکھا رہی ہے تو ایپ کو بند کر کے لانچر سے دوبارہ کھولیں۔ Qt، Electron، XWayland اور Flatpak ایپس وہ کرسر برقرار رکھ سکتی ہیں جو انہوں نے آغاز پر لوڈ کیا تھا۔ جو ٹرمینل آپ کے پاس پہلے سے کھلا تھا وہ پچھلا انتخاب اپنے ذیلی پروسیسز کو منتقل کر سکتا ہے۔

### ایپ آئیکنز

ایپ لانچر اور ڈاک میں آئیکنز آپ کی تھیم کے رنگوں میں بنائے جاتے ہیں، اس لیے وہ اس کے ساتھ بدل جاتے ہیں۔ وہ ایک آئیکن سیٹ سے آتے ہیں، جسے آپ _Appearance > Icons > Choose_ کے تحت تھیم سے الگ منتخب کرتے ہیں، ہر سیٹ کے پیش نظاروں سے، بالکل اسی طرح جیسے آپ کوئی تھیم منتخب کرتے ہیں:

- _Papercraft_ ڈیفالٹ ہے: جو کچھ بھی انسٹال ہو کر آتا ہے، سب ایک ہی انداز میں بنایا گیا ہے۔ جن ایپس کو ان کے لوگو سے پہچانا جاتا ہے، جیسے Chrome، HEY، یا YouTube، وہ اپنی شکل برقرار رکھتی ہیں اور تھیم کے رنگ اختیار کر لیتی ہیں۔
- _Arcade_ انہی ایپس کو 8-bit پکسل آرٹ کے طور پر بناتا ہے، جیسے کوئی پرانا گیم کنسول بناتا۔
- _Original_ ہر ایپ کو اس آئیکن کے ساتھ دکھاتا ہے جو اس کے بنانے والے نے اسے دیا تھا۔

#### آئیکن سیٹ انسٹال کرنا اور بنانا

آپ کسی اور کا بنایا ہوا آئیکن سیٹ _Appearance > Icons > Install_ کے ساتھ (یا `omarchy icons install <git url>`) انسٹال کر سکتے ہیں، اور اسے _Appearance > Icons > Remove_ کے تحت دوبارہ ہٹا سکتے ہیں۔ _Appearance > Icons > Update_ ان سیٹس کا تازہ ترین ورژن حاصل کرتا ہے جو آپ نے انسٹال کیے ہیں۔

اپنا سیٹ بنانے کے لیے، اپنے آئیکنز `~/.config/omarchy/icons/<name>/` میں رکھیں، ہر ایپ کے لیے ایک فائل، جس کا نام ایپ کی `.desktop` فائل (اس کے لانچر اندراج) کی `Icon=` لائن کے مطابق رکھا گیا ہو:

- `.svg` پر ختم ہونے والی فائل جیسی ہے ویسی ہی دکھائی جاتی ہے۔
- `.svg.tpl` پر ختم ہونے والی فائل تھیم کے رنگوں میں بنائی جاتی ہے: جہاں کوئی رنگ آتا ہو وہاں `{{ icon_main }}`، `{{ icon_mark }}`، `{{ icon_paper }}`، `{{ icon_body }}`، `{{ icon_edge }}`، `{{ icon_ink }}`، `{{ icon_shadow }}`، `{{ icon_red }}` یا `{{ icon_orange }}` لکھیں۔
- اپنے سیٹ کو پکر میں دکھانے کے لیے ایک `preview.png` شامل کریں۔ اس کے بغیر، Omarchy آپ کے آئیکنز سے ایک پیش نظارہ بنا دیتا ہے۔

`/usr/share/omarchy/icons/papercraft/` میں موجود ڈیفالٹ سیٹ آغاز کرنے کے لیے ایک اچھی جگہ ہے۔ ڈیفالٹ سیٹ کا کوئی ایک آئیکن بدلنے کے لیے، اپنا ورژن `~/.config/omarchy/icons/papercraft/` میں رکھیں۔

### بوٹ اور لاگ ان

وہ اسکرین جو کمپیوٹر شروع ہونے پر آپ کی ڈرائیو کا پاس ورڈ مانگتی ہے، اور لاگ ان اسکرین، بھی تھیم کے مطابق ہوتی ہیں۔ ہر بار جب آپ تھیمز بدلتے ہیں، وہ اس کا پس منظر، متن، ایکسنٹ، اور سرخ رنگ اختیار کر لیتی ہیں، اس لیے منتخب کرنے کے لیے کوئی الگ ان لاک ڈیزائن نہیں ہے۔ Apple Silicon Macs پر، ڈرائیو پاس ورڈ اسکرین تھیم چاہے کوئی بھی ہو Omarchy کی ڈیفالٹ شکل برقرار رکھتی ہے۔

![ڈرائیو پاس ورڈ اسکرین تین تھیمز میں، ہر ایک میں Omarchy لوگو اور پاس ورڈ فیلڈ اس تھیم کے رنگوں میں](images/themes-login.webp)

### تھیمز

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_
