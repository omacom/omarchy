# تم‌ها

یک تم رنگ‌ها و پس‌زمینه‌ی کل سیستم را یک‌جا تنظیم می‌کند. Omarchy با بیست‌وسه تم زیبا همراه است. می‌توانید از طریق _ظاهر > تم > انتخاب_ در منوی Omarchy (`Super + Space`) بین آن‌ها انتخاب کنید یا با `Super + Ctrl + T` مستقیم به انتخاب‌گر تم بروید.

هر تم به دسکتاپ، ترمینال، Neovim، Activity Monitor (btop)، مرورگر شما (Chrome، Chromium، Edge یا Brave) و کل پوسته‌ی Omarchy سبک می‌دهد: نوار بالا، منو، اعلان‌ها، پنجره‌های بازشوی صدا و روشنایی و صفحه‌ی قفل. برای Obsidian، باید تم Omarchy را به‌صورت دستی از طریق _ظاهر > تم‌ها_ در داخل برنامه انتخاب کنید.

تم‌ها مجموعه‌ای از تصاویر پس‌زمینه دارند که می‌توانید با `Super + Ctrl + W` بین آن‌ها انتخاب کنید. برای افزودن تصاویر خودتان، [پس‌زمینه‌ها](40-backgrounds.md) را ببینید.

می‌توانید تم‌های بیشتری را در [صفحه‌ی تم‌های بیشتر](https://omarchy.org/themes/) پیدا کنید یا حتی [تم خودتان را بسازید](43-making-your-own-theme.md).

### نشانگرهای ماوس

_ظاهر > نشانگرها > انتخاب_ را باز کنید تا مجموعه‌ها را با رنگ‌های فعلی‌تان پیش‌نمایش ببینید. **Kite**، گزینه‌ی پیش‌فرض، یک اشاره‌گر تاخورده و یک حلقه‌ی چرخان دارد. **Arcade** لبه‌های پلکانی و یک ساعت شنی پیکسلی را با آیکون‌های Arcade همراه می‌کند. **Monolith** گزینه‌ی جدی و ساده است: یک گوه‌ی بدون دم، لبه‌های صاف و گوشه‌های تیز در همه‌جا، و حلقه‌ای از بلوک‌ها برای حالت انتظار. هر سه هنگام تغییر تم، از رنگ‌های شما پیروی می‌کنند. **Adwaita** را انتخاب کنید تا به نشانگر استاندارد برگردید.

تم‌های نشانگری که خودتان نصب می‌کنید، از یک بسته یا در `~/.local/share/icons`، در همان انتخاب‌گر با پیش‌نمایش خودشان ظاهر می‌شوند. آن‌ها رنگ‌های خودشان را حفظ می‌کنند.

همچنین می‌توانید `omarchy cursors list`، `omarchy cursors current` و `omarchy cursors set Kite` را اجرا کنید. یک مجموعه را از یک مخزن Git از طریق _ظاهر > نشانگرها > نصب_ یا با `omarchy cursors install <git-url>` نصب کنید. برای حذف یکی، از _ظاهر > نشانگرها > حذف_ یا `omarchy cursors remove <name>` استفاده کنید. حذف مجموعه‌ی فعال، Kite را برمی‌گرداند.

اشاره‌گر دسکتاپ بلافاصله تغییر می‌کند. اگر پنجره‌ای هنوز اشاره‌گر قبلی را نشان می‌دهد، برنامه را ببندید و از لانچر دوباره باز کنید. برنامه‌های Qt، Electron، XWayland و Flatpak می‌توانند نشانگری را که هنگام راه‌اندازی بارگذاری کرده‌اند حفظ کنند. ترمینالی که از قبل باز داشته‌اید می‌تواند انتخاب قبلی را به فرزندانش منتقل کند.

### آیکون‌های برنامه

آیکون‌های لانچر برنامه و داک با رنگ‌های تم شما کشیده می‌شوند، پس همراه با آن تغییر می‌کنند. آن‌ها از یک مجموعه آیکون می‌آیند که جدا از تم، از طریق _ظاهر > آیکون‌ها > انتخاب_، از پیش‌نمایش هر مجموعه و به همان شیوه‌ای که تم انتخاب می‌کنید، انتخابش می‌کنید:

- _Papercraft_ پیش‌فرض است: هر چیزی که نصب شده، با یک سبک کشیده شده است. برنامه‌هایی که با لوگوشان شناخته می‌شوند، مثل Chrome، HEY یا YouTube، شکلشان را حفظ می‌کنند و رنگ‌های تم را به خود می‌گیرند.
- _Arcade_ همان برنامه‌ها را به‌صورت هنر پیکسلی 8-bit می‌کشد، همان‌طور که یک کنسول بازی قدیمی می‌کشید.
- _Original_ هر برنامه را با آیکونی که سازنده‌اش به آن داده نشان می‌دهد.

#### نصب و ساخت مجموعه‌های آیکون

می‌توانید مجموعه آیکونی را که شخص دیگری ساخته با _ظاهر > آیکون‌ها > نصب_ (یا `omarchy icons install <git url>`) نصب کنید و دوباره از طریق _ظاهر > آیکون‌ها > حذف_ حذفش کنید. _ظاهر > آیکون‌ها > به‌روزرسانی_ تازه‌ترین نسخه‌ی مجموعه‌هایی را که نصب کرده‌اید می‌آورد.

برای ساخت مجموعه‌ی خودتان، آیکون‌هایتان را در `~/.config/omarchy/icons/<name>/` بگذارید، برای هر برنامه یک فایل، با نامی برگرفته از خط `Icon=` در فایل `.desktop` آن برنامه (مدخل لانچر آن):

- فایلی که به `.svg` ختم می‌شود همان‌طور که هست نشان داده می‌شود.
- فایلی که به `.svg.tpl` ختم می‌شود با رنگ‌های تم کشیده می‌شود: هرجا رنگی قرار می‌گیرد، `{{ icon_main }}`، `{{ icon_mark }}`، `{{ icon_paper }}`، `{{ icon_body }}`، `{{ icon_edge }}`، `{{ icon_ink }}`، `{{ icon_shadow }}`، `{{ icon_red }}` یا `{{ icon_orange }}` بنویسید.
- یک `preview.png` اضافه کنید تا مجموعه‌تان در انتخاب‌گر نشان داده شود. بدون آن، Omarchy پیش‌نمایشی از آیکون‌های شما می‌کشد.

مجموعه‌ی پیش‌فرض در `/usr/share/omarchy/icons/papercraft/` نقطه‌ی شروع خوبی است. برای تغییر یک آیکون از مجموعه‌ی پیش‌فرض، نسخه‌ی خودتان را در `~/.config/omarchy/icons/papercraft/` بگذارید.

### بوت و ورود

صفحه‌ای که هنگام روشن شدن رایانه رمز عبور درایو شما را می‌خواهد و صفحه‌ی ورود هم از تم پیروی می‌کنند. هر بار که تم را عوض می‌کنید، آن‌ها پس‌زمینه، متن، رنگ تأکیدی و رنگ‌های قرمز آن را می‌گیرند و اگر تم تصویر خودش را داشته باشد، همان را به‌جای لوگوی Omarchy می‌گذارند، پس هیچ طرح جداگانه‌ای برای باز کردن قفل وجود ندارد که انتخاب کنید. یک تم می‌تواند برای صفحه‌ی خاموش شدن هم تصویری داشته باشد. در مک‌های Apple Silicon، صفحه‌ی رمز عبور درایو هر تمی که باشد، ظاهر پیش‌فرض Omarchy را حفظ می‌کند.

![صفحه‌ی رمز عبور درایو در سه تم، که هرکدام لوگوی Omarchy و فیلد رمز عبور را با رنگ‌های آن تم دارند](images/themes-login.webp)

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
