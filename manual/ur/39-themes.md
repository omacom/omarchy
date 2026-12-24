# تھیمز

ایک تھیم پورے سسٹم کے رنگ اور پس منظر ایک ساتھ طے کرتی ہے۔ Omarchy میں تئیس خوبصورت تھیمز شامل ہیں۔ آپ Omarchy مینو (`Super + Space`) میں _Appearance > Theme_ کے ذریعے ان میں سے انتخاب کر سکتے ہیں، یا `Super + Ctrl + T` استعمال کر کے براہ راست تھیم منتخب کرنے والے حصے تک پہنچ سکتے ہیں۔

ہر تھیم ڈیسک ٹاپ، ٹرمینل، Neovim، Activity Monitor (btop)، آپ کے براؤزر (Chrome، Chromium، Edge یا Brave)، اور پورے Omarchy شیل کو اسٹائل دیتی ہے: ٹاپ بار، مینو، نوٹیفکیشنز، والیوم اور چمک کے پاپ اپس، اور لاک اسکرین۔ Obsidian کے لیے، آپ کو ایپ کے اندر _Appearance > Themes_ کے ذریعے دستی طور پر Omarchy تھیم منتخب کرنی ہوگی۔

تھیمز میں پس منظر کی تصاویر کا ایک مجموعہ ہوتا ہے جن میں سے آپ `Super + Ctrl + W` استعمال کر کے انتخاب کر سکتے ہیں۔ اپنی تصاویر شامل کرنے کے لیے [پس منظر](40-backgrounds.md) دیکھیں۔

آپ [اضافی تھیمز کے صفحے](https://omarchy.org/themes/) پر مزید تھیمز بھی تلاش کر سکتے ہیں، یا یہاں تک کہ [اپنی تھیم خود بھی بنا سکتے ہیں](43-making-your-own-theme.md)۔

### ماؤس کرسرز

اپنے موجودہ رنگوں میں سیٹس کا پیش نظارہ دیکھنے کے لیے _Appearance > Cursors_ کھولیں۔ **Kite**، جو پہلے سے طے شدہ ہے، میں ایک مڑا ہوا پوائنٹر اور ایک گھومتا ہوا حلقہ ہے۔ **Arcade** زینہ نما کناروں اور ایک پکسل ریت گھڑی کو Arcade آئیکنز کے ساتھ جوڑتا ہے۔ جب آپ تھیمز بدلتے ہیں تو دونوں آپ کے رنگوں کے مطابق ہو جاتے ہیں۔ معیاری کرسر پر واپس جانے کے لیے **Adwaita** منتخب کریں۔

جو کرسر تھیمز آپ خود انسٹال کرتے ہیں، کسی پیکج سے یا `~/.local/share/icons` میں، وہ اسی انتخابی فہرست میں اپنے پیش نظارے کے ساتھ ظاہر ہوتے ہیں۔ وہ اپنے رنگ برقرار رکھتے ہیں۔

آپ `omarchy cursors list`، `omarchy cursors current` اور `omarchy cursors set Kite` بھی چلا سکتے ہیں۔ Git ریپوزٹری سے کوئی سیٹ _Install > Style > Cursors_ کے تحت یا `omarchy cursors install <git-url>` کے ساتھ انسٹال کریں۔ کسی سیٹ کو ہٹانے کے لیے _Remove > Cursors_ یا `omarchy cursors remove <name>` استعمال کریں۔ فعال سیٹ کو ہٹانے سے Kite واپس آ جاتا ہے۔

ڈیسک ٹاپ پوائنٹر فوراً بدل جاتا ہے۔ اگر کوئی ونڈو اب بھی پچھلا پوائنٹر دکھائے تو ایپ کو بند کر کے اسے لانچر سے دوبارہ کھولیں۔ Qt، Electron، XWayland اور Flatpak ایپس وہ کرسر برقرار رکھ سکتی ہیں جو انہوں نے آغاز پر لوڈ کیا تھا۔ پہلے سے کھلا ہوا ٹرمینل پچھلا انتخاب اپنے ماتحت عملوں کو منتقل کر سکتا ہے۔

### ایپ آئیکنز

ایپ لانچر اور ڈاک میں آئیکنز آپ کی تھیم کے رنگوں میں بنے ہوتے ہیں، اس لیے وہ اس کے ساتھ بدل جاتے ہیں۔ وہ ایک آئیکن سیٹ سے آتے ہیں، جسے آپ _Appearance > Icons_ کے تحت تھیم سے الگ منتخب کرتے ہیں، ہر سیٹ کے پیش نظاروں میں سے، بالکل اسی طرح جیسے آپ تھیم منتخب کرتے ہیں:

- _Papercraft_ پہلے سے طے شدہ ہے: جو کچھ بھی انسٹال شدہ آتا ہے، ایک ہی انداز میں بنایا گیا ہے۔ جن ایپس کو ان کے لوگو سے پہچانا جاتا ہے، جیسے Chrome، HEY، یا YouTube، وہ اپنی شکل برقرار رکھتی ہیں اور تھیم کے رنگ اختیار کر لیتی ہیں۔
- _Arcade_ انہی ایپس کو 8-bit پکسل آرٹ کے طور پر بناتا ہے، جیسے کوئی پرانا گیم کنسول بناتا۔
- _Original_ ہر ایپ کو وہ آئیکن دکھاتا ہے جو اس کے بنانے والے نے اسے دیا تھا۔

#### آئیکن سیٹس انسٹال کرنا اور بنانا

آپ کسی اور کا بنایا ہوا آئیکن سیٹ _Install > Style > Icons_ کے ساتھ (یا `omarchy icons install <git url>` کے ساتھ) انسٹال کر سکتے ہیں، اور اسے _Remove > Icons_ کے تحت دوبارہ ہٹا سکتے ہیں۔ _Update > Extra Icons_ آپ کے انسٹال کردہ سیٹس کا تازہ ترین ورژن حاصل کرتا ہے۔

اپنا سیٹ بنانے کے لیے، اپنے آئیکنز کو `~/.config/omarchy/icons/<name>/` میں رکھیں، ہر ایپ کے لیے ایک فائل، جس کا نام ایپ کی `.desktop` فائل (اس کے لانچر اندراج) کی `Icon=` لائن کے مطابق رکھا گیا ہو:

- `.svg` پر ختم ہونے والی فائل جیسی ہے ویسی ہی دکھائی جاتی ہے۔
- `.svg.tpl` پر ختم ہونے والی فائل تھیم کے رنگوں میں بنائی جاتی ہے: جہاں رنگ آتا ہو وہاں `{{ icon_main }}`، `{{ icon_mark }}`، `{{ icon_paper }}`، `{{ icon_body }}`، `{{ icon_edge }}`، `{{ icon_ink }}`، `{{ icon_shadow }}`، `{{ icon_red }}` یا `{{ icon_orange }}` لکھیں۔
- اپنے سیٹ کو انتخابی فہرست میں دکھانے کے لیے ایک `preview.png` شامل کریں۔ اس کے بغیر، Omarchy آپ کے آئیکنز سے ایک پیش نظارہ بناتا ہے۔

`/usr/share/omarchy/icons/papercraft/` میں پہلے سے طے شدہ سیٹ شروع کرنے کے لیے ایک اچھی جگہ ہے۔ پہلے سے طے شدہ سیٹ کے کسی ایک آئیکن کو بدلنے کے لیے، اپنا ورژن `~/.config/omarchy/icons/papercraft/` میں رکھیں۔

### بوٹ اور لاگ ان

وہ اسکرین جو کمپیوٹر شروع ہونے پر آپ سے ڈرائیو کا پاس ورڈ مانگتی ہے، اور لاگ ان اسکرین، بھی تھیم کی پیروی کرتی ہیں۔ جب بھی آپ تھیمز بدلتے ہیں، وہ اس کا پس منظر، متن، نمایاں رنگ، اور سرخ رنگ اختیار کر لیتی ہیں، اس لیے منتخب کرنے کے لیے کوئی الگ ان لاک ڈیزائن نہیں ہے۔ Apple Silicon Macs پر، ڈرائیو پاس ورڈ اسکرین تھیم کچھ بھی ہو Omarchy کی پہلے سے طے شدہ شکل برقرار رکھتی ہے۔

![تین تھیمز میں ڈرائیو پاس ورڈ اسکرین، ہر ایک میں اس تھیم کے رنگوں میں Omarchy لوگو اور پاس ورڈ کا خانہ](images/themes-login.webp)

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
