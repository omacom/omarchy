# تم‌ها

یک تم رنگ‌ها و پس‌زمینهٔ کل سیستم را یکجا تعیین می‌کند. Omarchy با بیست‌وسه تم زیبا همراه است. می‌توانید از طریق _Appearance > Theme > Choose_ در منوی Omarchy ‏(`Super + Space`) بین آن‌ها یکی را انتخاب کنید یا با `Super + Ctrl + T` مستقیم به انتخاب‌کنندهٔ تم بروید.

هر تم دسکتاپ، ترمینال، Neovim،‏ Activity Monitor‏ (btop)، مرورگر شما (Chrome،‏ Chromium،‏ Edge یا Brave) و کل پوستهٔ Omarchy را سبک می‌دهد: نوار بالا، منو، اعلان‌ها، پاپ‌آپ‌های صدا و روشنایی و صفحهٔ قفل. برای Obsidian باید تم Omarchy را به‌صورت دستی از طریق _Appearance > Themes_ در داخل خود برنامه انتخاب کنید.

تم‌ها مجموعه‌ای از تصویرهای پس‌زمینه دارند که می‌توانید با `Super + Ctrl + W` بین آن‌ها انتخاب کنید. برای افزودن تصویرهای خودتان به [پس‌زمینه‌ها](40-backgrounds.md) مراجعه کنید.

تم‌های بیشتری را می‌توانید در [صفحهٔ تم‌های اضافی](https://omarchy.org/themes/) پیدا کنید یا حتی [تم خودتان را بسازید](43-making-your-own-theme.md).

### نشانگرهای ماوس

_Appearance > Cursors > Choose_ را باز کنید تا مجموعه‌ها را با رنگ‌های فعلی‌تان پیش‌نمایش ببینید. **Kite** که پیش‌فرض است، یک اشاره‌گر تاخورده و یک حلقهٔ چرخان دارد. **Arcade** لبه‌های پلکانی و یک ساعت شنی پیکسلی را با آیکون‌های Arcade همراه می‌کند. هر دو وقتی تم را عوض می‌کنید، از رنگ‌های شما پیروی می‌کنند. **Adwaita** را انتخاب کنید تا به نشانگر استاندارد برگردید.

تم‌های نشانگری که خودتان نصب می‌کنید، از یک بسته یا در `~/.local/share/icons`، در همان انتخاب‌کننده با پیش‌نمایش خودشان ظاهر می‌شوند. آن‌ها رنگ‌های خودشان را حفظ می‌کنند.

همچنین می‌توانید `omarchy cursors list`،‏ `omarchy cursors current` و `omarchy cursors set Kite` را اجرا کنید. یک مجموعه را از یک مخزن Git از طریق _Appearance > Cursors > Install_ یا با `omarchy cursors install <git-url>` نصب کنید. برای حذف یکی از آن‌ها، از _Appearance > Cursors > Remove_ یا `omarchy cursors remove <name>` استفاده کنید. حذف مجموعهٔ فعال، Kite را برمی‌گرداند.

اشاره‌گر دسکتاپ بلافاصله تغییر می‌کند. اگر پنجره‌ای هنوز اشاره‌گر قبلی را نشان می‌دهد، برنامه را ببندید و دوباره از لانچر بازش کنید. برنامه‌های Qt،‏ Electron،‏ XWayland و Flatpak ممکن است نشانگری را که موقع شروع بارگذاری کرده‌اند نگه دارند. ترمینالی که از قبل باز داشته‌اید ممکن است انتخاب قبلی را به فرزندانش منتقل کند.

### آیکون‌های برنامه‌ها

آیکون‌های لانچر برنامه‌ها و داک با رنگ‌های تم شما کشیده می‌شوند، پس همراه با آن تغییر می‌کنند. آن‌ها از یک مجموعه آیکون می‌آیند که شما آن را جدا از تم، از طریق _Appearance > Icons > Choose_ و از پیش‌نمایش هر مجموعه، به همان روشی که تم انتخاب می‌کنید، انتخاب می‌کنید:

- ‏_Papercraft_ پیش‌فرض است: هرچه نصب شده، با یک سبک واحد کشیده شده است. برنامه‌هایی که با لوگویشان شناخته می‌شوند، مثل Chrome،‏ HEY یا YouTube، شکل خودشان را حفظ می‌کنند و رنگ‌های تم را می‌گیرند.
- ‏_Arcade_ همان برنامه‌ها را به‌صورت پیکسل‌آرت ۸ بیتی می‌کشد، همان‌طور که یک کنسول بازی قدیمی می‌کشید.
- ‏_Original_ هر برنامه را با آیکونی که سازنده‌اش به آن داده است نشان می‌دهد.

#### نصب و ساخت مجموعه‌های آیکون

می‌توانید مجموعه آیکونی را که شخص دیگری ساخته است با _Appearance > Icons > Install_ (یا `omarchy icons install <git url>`) نصب کنید و دوباره از طریق _Appearance > Icons > Remove_ حذفش کنید. _Appearance > Icons > Update_ تازه‌ترین نسخهٔ مجموعه‌هایی را که نصب کرده‌اید می‌گیرد.

برای ساخت مجموعهٔ خودتان، آیکون‌هایتان را در `~/.config/omarchy/icons/<name>/` بگذارید، برای هر برنامه یک فایل، با نامی برگرفته از خط `Icon=` در فایل `.desktop` آن برنامه (ورودی لانچر آن):

- فایلی که به `.svg` ختم می‌شود، همان‌طور که هست نشان داده می‌شود.
- فایلی که به `.svg.tpl` ختم می‌شود، با رنگ‌های تم کشیده می‌شود: هر جا قرار است رنگی باشد، `{{ icon_main }}`،‏ `{{ icon_mark }}`،‏ `{{ icon_paper }}`،‏ `{{ icon_body }}`،‏ `{{ icon_edge }}`،‏ `{{ icon_ink }}`،‏ `{{ icon_shadow }}`،‏ `{{ icon_red }}` یا `{{ icon_orange }}` بنویسید.
- یک `preview.png` اضافه کنید تا مجموعه‌تان در انتخاب‌کننده نشان داده شود. بدون آن، Omarchy از روی آیکون‌هایتان یک پیش‌نمایش می‌کشد.

مجموعهٔ پیش‌فرض در `/usr/share/omarchy/icons/papercraft/` نقطهٔ شروع خوبی است. برای تغییر دادن فقط یک آیکون از مجموعهٔ پیش‌فرض، نسخهٔ خودتان را در `~/.config/omarchy/icons/papercraft/` بگذارید.

### بوت و ورود

صفحه‌ای که موقع روشن شدن کامپیوتر رمز درایو شما را می‌خواهد و صفحهٔ ورود هم از تم پیروی می‌کنند. هر بار که تم را عوض می‌کنید، آن‌ها پس‌زمینه، متن، رنگ تأکیدی و رنگ‌های قرمز آن را می‌گیرند، پس هیچ طراحی جداگانه‌ای برای باز کردن قفل نیست که انتخاب کنید. در مک‌های Apple Silicon، صفحهٔ رمز درایو هر تمی که باشد، ظاهر پیش‌فرض Omarchy را حفظ می‌کند.

![The drive password screen in three themes, each with the Omarchy logo and password field in that theme's colors](images/themes-login.webp)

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
