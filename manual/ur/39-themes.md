# تھیمز

ایک تھیم پورے سسٹم کے رنگ اور پس منظر کو ایک ساتھ سیٹ کرتی ہے۔ Omarchy تئیس خوبصورت تھیمز کے ساتھ آتا ہے۔ آپ Omarchy مینیو (`Super + Space`) میں _Appearance > Theme > Choose_ کے ذریعے ان میں سے انتخاب کر سکتے ہیں یا `Super + Ctrl + T` استعمال کر کے براہ راست تھیم سلیکٹر پر جا سکتے ہیں۔

ہر تھیم ڈیسک ٹاپ، ٹرمینل، Neovim، Activity Monitor (btop)، آپ کے براؤزر (Chrome، Chromium، Edge یا Brave)، اور پورے Omarchy شیل کو اسٹائل کرتی ہے: ٹاپ بار، مینیو، اطلاعات، والیوم اور برائٹنیس کے پاپ اپس، اور لاک اسکرین۔ Obsidian کے لیے، آپ کو ایپ کے اندر _Appearance > Themes_ کے ذریعے Omarchy تھیم کو دستی طور پر منتخب کرنا ہوگا۔

تھیمز کے پاس پس منظر کی تصاویر کا ایک سیٹ ہوتا ہے جن میں سے آپ `Super + Ctrl + W` استعمال کر کے انتخاب کر سکتے ہیں۔ اپنی تصاویر شامل کرنے کے لیے [پس منظر](40-backgrounds.md) دیکھیں۔

آپ [اضافی تھیمز کے صفحے](https://omarchy.org/themes/) پر مزید تھیمز تلاش کر سکتے ہیں یا [اپنی تھیم خود بھی بنا سکتے ہیں](43-making-your-own-theme.md)۔

### ماؤس کرسرز

اپنے موجودہ رنگوں میں سیٹس کا پیش نظارہ دیکھنے کے لیے _Appearance > Cursors > Choose_ کھولیں۔ **Kite**، جو ڈیفالٹ ہے، میں ایک تہہ دار پوائنٹر اور ایک گھومتا ہوا حلقہ ہے۔ **Arcade** میں سیڑھی نما کنارے اور ایک پکسل ریت گھڑی Arcade آئیکنز کے ساتھ جوڑے گئے ہیں۔ **Monolith** سنجیدہ والا ہے: ایک بغیر دم کا ویج، سیدھے کنارے اور ہر طرف سخت کونے، اور انتظار کے لیے بلاکس کا ایک حلقہ۔ تینوں تھیم بدلنے پر آپ کے رنگوں کی پیروی کرتے ہیں۔ معیاری کرسر پر واپس جانے کے لیے **Adwaita** منتخب کریں۔

کرسر تھیمز جو آپ خود انسٹال کرتے ہیں، کسی پیکیج سے یا `~/.local/share/icons` میں، اسی پکر میں اپنے پیش نظارے کے ساتھ ظاہر ہوتی ہیں۔ وہ اپنے رنگ برقرار رکھتی ہیں۔

آپ `omarchy cursors list`، `omarchy cursors current` اور `omarchy cursors set Kite` بھی چلا سکتے ہیں۔ کسی Git ریپوزٹری سے کوئی سیٹ _Appearance > Cursors > Install_ کے تحت یا `omarchy cursors install <git-url>` کے ساتھ انسٹال کریں۔ کسی سیٹ کو ہٹانے کے لیے _Appearance > Cursors > Remove_ یا `omarchy cursors remove <name>` استعمال کریں۔ فعال سیٹ کو ہٹانے سے Kite واپس آ جاتا ہے۔

ڈیسک ٹاپ پوائنٹر فوراً بدل جاتا ہے۔ اگر کوئی ونڈو اب بھی پچھلا پوائنٹر دکھا رہی ہے تو لانچر سے ایپ بند کر کے دوبارہ کھولیں۔ Qt، Electron، XWayland اور Flatpak ایپس وہ کرسر برقرار رکھ سکتی ہیں جو انہوں نے شروع میں لوڈ کیا تھا۔ پہلے سے کھلا ہوا ٹرمینل پچھلا انتخاب اپنے چائلڈ پروسیسز کو منتقل کر سکتا ہے۔

### ایپ آئیکنز

ایپ لانچر اور ڈاک میں آئیکنز آپ کی تھیم کے رنگوں میں بنائے جاتے ہیں، اس لیے وہ اس کے ساتھ بدلتے ہیں۔ وہ ایک آئیکن سیٹ سے آتے ہیں، جسے آپ تھیم سے الگ _Appearance > Icons > Choose_ کے تحت منتخب کرتے ہیں، ہر سیٹ کے پیش نظاروں سے، اسی طرح جیسے آپ تھیم منتخب کرتے ہیں:

- _Papercraft_ ڈیفالٹ ہے: جو کچھ بھی انسٹال آتا ہے، سب ایک ہی انداز میں بنا ہوا۔ وہ ایپس جو اپنے لوگو سے پہچانی جاتی ہیں، جیسے Chrome، HEY، یا YouTube، اپنی شکل برقرار رکھتی ہیں اور تھیم کے رنگ اختیار کر لیتی ہیں۔
- _Arcade_ انہی ایپس کو 8-bit پکسل آرٹ کے طور پر بناتا ہے، جیسے کوئی پرانا گیم کنسول بناتا۔
- _Original_ ہر ایپ کو اس آئیکن کے ساتھ دکھاتا ہے جو اس کے بنانے والے نے اسے دیا تھا۔

#### آئیکن سیٹ انسٹال کرنا اور بنانا

آپ کسی اور کا بنایا ہوا آئیکن سیٹ _Appearance > Icons > Install_ (یا `omarchy icons install <git url>`) کے ساتھ انسٹال کر سکتے ہیں، اور اسے _Appearance > Icons > Remove_ کے تحت دوبارہ ہٹا سکتے ہیں۔ _Appearance > Icons > Update_ آپ کے انسٹال کردہ سیٹس کا تازہ ترین ورژن حاصل کرتا ہے۔

اپنا سیٹ بنانے کے لیے، اپنے آئیکنز `~/.config/omarchy/icons/<name>/` میں رکھیں، ہر ایپ کے لیے ایک فائل، جس کا نام ایپ کی `.desktop` فائل (اس کی لانچر انٹری) کی `Icon=` لائن کے مطابق رکھا گیا ہو:

- `.svg` پر ختم ہونے والی فائل جیسی ہے ویسی ہی دکھائی جاتی ہے۔
- `.svg.tpl` پر ختم ہونے والی فائل تھیم کے رنگوں میں بنائی جاتی ہے: جہاں رنگ آتا ہو وہاں `{{ icon_main }}`، `{{ icon_mark }}`، `{{ icon_paper }}`، `{{ icon_body }}`، `{{ icon_edge }}`، `{{ icon_ink }}`، `{{ icon_shadow }}`، `{{ icon_red }}` یا `{{ icon_orange }}` لکھیں۔
- اپنے سیٹ کو پکر میں دکھانے کے لیے ایک `preview.png` شامل کریں۔ اس کے بغیر، Omarchy آپ کے آئیکنز سے ایک پیش نظارہ بناتا ہے۔

`/usr/share/omarchy/icons/papercraft/` میں موجود ڈیفالٹ سیٹ شروع کرنے کے لیے اچھی جگہ ہے۔ ڈیفالٹ سیٹ کے کسی ایک آئیکن کو بدلنے کے لیے، اپنا ورژن `~/.config/omarchy/icons/papercraft/` میں رکھیں۔

### بوٹ اور لاگ ان

وہ اسکرین جو کمپیوٹر شروع ہونے پر آپ سے آپ کی ڈرائیو کا پاس ورڈ مانگتی ہے، اور لاگ ان اسکرین، بھی تھیم کی پیروی کرتی ہیں۔ ہر بار جب آپ تھیمز بدلتے ہیں، وہ اس کا پس منظر، متن، ایکسنٹ، اور سرخ رنگ اختیار کر لیتی ہیں، اس لیے منتخب کرنے کے لیے کوئی الگ ان لاک ڈیزائن نہیں ہے۔ Apple Silicon Macs پر، ڈرائیو پاس ورڈ اسکرین تھیم کچھ بھی ہو Omarchy کی ڈیفالٹ شکل برقرار رکھتی ہے۔

![تین تھیمز میں ڈرائیو پاس ورڈ اسکرین، ہر ایک میں اس تھیم کے رنگوں میں Omarchy لوگو اور پاس ورڈ فیلڈ](images/themes-login.webp)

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
