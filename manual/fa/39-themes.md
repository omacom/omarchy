# تم‌ها

یک تم رنگ‌ها و پس‌زمینهٔ کل سیستم را یک‌جا تعیین می‌کند. Omarchy با بیست‌وهشت تم زیبا عرضه می‌شود. می‌توانید از طریق _ظاهر > تم > انتخاب_ در منوی Omarchy (`Super + Space`) میان آن‌ها انتخاب کنید یا با `Super + Ctrl + T` مستقیم به انتخاب‌گر تم بروید.

هر تم به دسکتاپ، ترمینال، Neovim، مانیتور فعالیت (btop)، مرورگرتان (Chrome، Chromium، Edge یا Brave) و کل پوستهٔ Omarchy ظاهر می‌دهد: نوار بالایی، منو، اعلان‌ها، پنجره‌های بازشوی صدا و روشنایی و صفحهٔ قفل. برای Obsidian، باید تم Omarchy را به‌صورت دستی از طریق _ظاهر > تم‌ها_ در داخل برنامه انتخاب کنید.

تم‌ها مجموعه‌ای از تصاویر پس‌زمینه دارند که می‌توانید با `Super + Ctrl + W` میان آن‌ها انتخاب کنید. برای افزودن تصاویر خودتان، [پس‌زمینه‌ها](40-backgrounds.md) را ببینید.

_Vintage Machines_ کارتی جداگانه نزدیک پایان است. `Enter` را فشار دهید تا باز شود و از میان _Omarchy 95_، _Omadore 64_، _Omiga Workbench_، _Omac OS 9_ و _Omac OS X_ انتخاب کنید؛ این‌ها کل دسکتاپ را به یک رایانهٔ دیگر تبدیل می‌کنند، با آیکون‌ها، نشانگرها، نوارهای عنوان، نوار و محافظ صفحهٔ مخصوص خودشان. `Escape` به عقب برمی‌گردد.

آخرین کارت، _More themes_، تم‌های ساختهٔ جامعهٔ کاربری را در [themes.omarchy.org](https://themes.omarchy.org) باز می‌کند. برای جست‌وجو تایپ کنید و `Enter` را فشار دهید تا تمی را که انتخاب کرده‌اید نصب کنید و به آن بروید. _ظاهر > تم > به‌روزرسانی_ جدیدترین نسخه‌های آن‌ها را دریافت می‌کند. همچنین می‌توانید [تم خودتان را بسازید](43-making-your-own-theme.md).

### نشانگرهای ماوس

_ظاهر > نشانگرها > انتخاب_ را باز کنید تا مجموعه‌ها را با رنگ‌های فعلی خودتان پیش‌نمایش ببینید. **Kite**، گزینهٔ پیش‌فرض، یک نشانگر تاخورده و یک حلقهٔ چرخان دارد. **Arcade** لبه‌های پلکانی و یک ساعت شنی پیکسلی را با آیکون‌های Arcade همراه می‌کند. **Monolith** گزینهٔ جدی و ساده است: یک گوهٔ بدون دم، لبه‌های صاف و گوشه‌های تیز در همه‌جا، و حلقه‌ای از بلوک‌ها برای انتظار. هر سه هنگام تغییر تم از رنگ‌های شما پیروی می‌کنند. **Adwaita** را انتخاب کنید تا به نشانگر استاندارد برگردید.

تم‌های نشانگری که خودتان نصب می‌کنید، از یک بسته یا در `~/.local/share/icons`، در همان انتخاب‌گر با پیش‌نمایش خودشان ظاهر می‌شوند. آن‌ها رنگ‌های خودشان را حفظ می‌کنند.

همچنین می‌توانید `omarchy cursors list`، `omarchy cursors current` و `omarchy cursors set Kite` را اجرا کنید. یک مجموعه را از یک مخزن Git از طریق _ظاهر > نشانگرها > نصب_ یا با `omarchy cursors install <git-url>` نصب کنید. برای حذف یکی، از _ظاهر > نشانگرها > حذف_ یا `omarchy cursors remove <name>` استفاده کنید. حذف مجموعهٔ فعال، Kite را برمی‌گرداند.

نشانگر دسکتاپ بلافاصله تغییر می‌کند. اگر پنجره‌ای هنوز نشانگر قبلی را نشان می‌دهد، برنامه را ببندید و از اجراکننده دوباره باز کنید. برنامه‌های Qt، Electron، XWayland و Flatpak می‌توانند نشانگری را که هنگام راه‌اندازی بارگذاری کرده‌اند حفظ کنند. ترمینالی که از قبل باز داشته‌اید می‌تواند انتخاب قبلی را به فرزندانش منتقل کند.

### آیکون‌های برنامه

آیکون‌ها در اجراکنندهٔ برنامه و داک با رنگ‌های تم شما کشیده می‌شوند، پس همراه با آن تغییر می‌کنند. آن‌ها از یک مجموعه‌آیکون می‌آیند که آن را جدا از تم، از طریق _ظاهر > آیکون‌ها > انتخاب_، از پیش‌نمایش هر مجموعه، همان‌طور که یک تم انتخاب می‌کنید، برمی‌گزینید:

- _Papercraft_ پیش‌فرض است: هر چیزی که نصب شده، با یک سبک کشیده شده است. برنامه‌هایی که با لوگوشان شناخته می‌شوند، مثل Chrome، HEY یا YouTube، شکلشان را حفظ می‌کنند و رنگ‌های تم را به خود می‌گیرند.
- _Arcade_ همان برنامه‌ها را به‌صورت هنر پیکسلی ۸ بیتی می‌کشد، همان‌طور که یک کنسول بازی قدیمی می‌کشید.
- _Original_ هر برنامه را با آیکونی نشان می‌دهد که سازنده‌اش به آن داده است.

#### نصب و ساخت مجموعه‌آیکون‌ها

می‌توانید مجموعه‌آیکونی را که شخص دیگری ساخته است با _ظاهر > آیکون‌ها > نصب_ (یا `omarchy icons install <git url>`) نصب کنید و دوباره از طریق _ظاهر > آیکون‌ها > حذف_ حذفش کنید. _ظاهر > آیکون‌ها > به‌روزرسانی_ جدیدترین نسخهٔ مجموعه‌هایی را که نصب کرده‌اید دریافت می‌کند.

برای ساخت مجموعهٔ خودتان، آیکون‌هایتان را در `~/.config/omarchy/icons/<name>/` بگذارید، یک فایل برای هر برنامه، با نامی برگرفته از خط `Icon=` در فایل `.desktop` برنامه (مدخل اجراکنندهٔ آن):

- فایلی که به `.svg` ختم می‌شود همان‌طور که هست نشان داده می‌شود.
- فایلی که به `.svg.tpl` ختم می‌شود با رنگ‌های تم کشیده می‌شود: هر جا که یک رنگ قرار می‌گیرد، `{{ icon_main }}`، `{{ icon_mark }}`، `{{ icon_paper }}`، `{{ icon_body }}`، `{{ icon_edge }}`، `{{ icon_ink }}`، `{{ icon_shadow }}`، `{{ icon_red }}` یا `{{ icon_orange }}` بنویسید.
- یک `preview.png` اضافه کنید تا مجموعه‌تان در انتخاب‌گر نشان داده شود. بدون آن، Omarchy از آیکون‌هایتان یک پیش‌نمایش می‌کشد.

مجموعهٔ پیش‌فرض در `/usr/share/omarchy/icons/papercraft/` جای خوبی برای شروع است. برای تغییر یک آیکون از مجموعهٔ پیش‌فرض، نسخهٔ خودتان را در `~/.config/omarchy/icons/papercraft/` بگذارید.

### بوت و ورود

صفحه‌ای که هنگام روشن شدن رایانه رمز عبور درایوتان را می‌خواهد و صفحهٔ ورود نیز از تم پیروی می‌کنند. هر بار که تم را عوض می‌کنید، آن‌ها پس‌زمینه، متن، رنگ تأکیدی و رنگ‌های قرمز آن را می‌گیرند و اگر تم تصویر خودش را داشته باشد، آن را به جای لوگوی Omarchy می‌گذارند، پس هیچ طرح جداگانه‌ای برای باز کردن قفل وجود ندارد که انتخاب کنید. یک تم همچنین می‌تواند تصویری برای صفحهٔ خاموش کردن داشته باشد. در مک‌های Apple Silicon، صفحهٔ رمز عبور درایو هر تمی که باشد ظاهر پیش‌فرض Omarchy را حفظ می‌کند.

![صفحهٔ رمز عبور درایو در سه تم، که در هرکدام لوگوی Omarchy و فیلد رمز عبور با رنگ‌های همان تم نمایش داده شده‌اند](images/themes-login.webp)

### تم‌ها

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
