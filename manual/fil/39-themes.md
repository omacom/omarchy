# Mga Tema

Itinatakda ng isang tema ang mga kulay at background ng buong sistema nang sabay-sabay. May dalawampu't walong magagandang tema ang Omarchy. Maaari kang pumili sa mga ito sa pamamagitan ng _Appearance > Theme > Choose_ sa menu ng Omarchy (`Super + Space`) o dumiretso kaagad sa tagapili ng tema gamit ang `Super + Ctrl + T`.

Ini-istilo ng bawat tema ang desktop, terminal, Neovim, Activity Monitor (btop), ang browser mo (Chrome, Chromium, Edge o Brave), at ang buong shell ng Omarchy: bar sa itaas, menu, mga notification, mga popup para sa volume at liwanag, at ang lock screen. Para sa Obsidian, kailangan mong manu-manong piliin ang temang Omarchy sa pamamagitan ng _Appearance > Themes_ sa loob ng app.

May hanay ng mga background image ang mga tema na maaari mong pagpilian gamit ang `Super + Ctrl + W`. Tingnan ang [mga background](40-backgrounds.md) para magdagdag ng sarili mo.

May sariling card ang _Vintage Machines_ malapit sa dulo. Pindutin ang `Enter` para buksan ito at pumili mula sa _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ at _Omac OS X_, na ginagawang ibang computer ang buong desktop, kasama ang sarili nilang mga icon, pointer, titlebar, bar, screensaver at lock screen. Babalik ka sa dati gamit ang `Escape`.

Binubuksan ng huling card, ang _More themes_, ang mga temang ginawa ng komunidad sa [themes.omarchy.org](https://themes.omarchy.org). Mag-type para maghanap, at pindutin ang `Enter` para i-install ang napili mo at lumipat dito. Kinukuha ng _Appearance > Theme > Update_ ang pinakabagong mga bersyon ng mga ito. Maaari ka ring [gumawa ng sarili mong tema](43-making-your-own-theme.md).

### Mga cursor ng mouse

Buksan ang _Appearance > Cursors > Choose_ para ma-preview ang mga set sa kasalukuyan mong mga kulay. Ang **Kite**, ang default, ay may nakatuping pointer at umiikot na singsing. Ipinapares ng **Arcade** ang mga gilid na parang hagdan at isang pixel na hourglass sa mga icon ng Arcade. Si **Monolith** ang seryoso: isang kalso na walang buntot, tuwid na mga gilid at matitigas na sulok sa kabuuan, at isang singsing ng mga bloke para sa paghihintay. Sumusunod ang tatlo sa mga kulay mo kapag nagpalit ka ng tema. Piliin ang **Adwaita** para bumalik sa karaniwang cursor.

Lumalabas din sa parehong tagapili, kasama ang sarili nilang preview, ang mga tema ng cursor na ikaw mismo ang nag-install, mula sa isang package o papunta sa `~/.local/share/icons`. Pinananatili nila ang sarili nilang mga kulay.

Maaari mo ring patakbuhin ang `omarchy cursors list`, `omarchy cursors current` at `omarchy cursors set Kite`. Mag-install ng set mula sa isang Git repository sa ilalim ng _Appearance > Cursors > Install_ o gamit ang `omarchy cursors install <git-url>`. Para mag-alis ng isa, gamitin ang _Appearance > Cursors > Remove_ o `omarchy cursors remove <name>`. Ibabalik sa Kite kapag inalis mo ang aktibong set.

Agad na nagbabago ang pointer ng desktop. Kung ipinapakita pa rin ng isang window ang dating pointer, isara at buksan muli ang app mula sa launcher. Maaaring panatilihin ng mga app na Qt, Electron, XWayland at Flatpak ang cursor na ni-load nila noong startup. Maaaring ipasa ng terminal na nakabukas mo na ang dating pinili sa mga child nito.

### Mga icon ng app

Iginuguhit ang mga icon sa launcher ng app at dock gamit ang mga kulay ng tema mo, kaya nagbabago rin ang mga ito kasabay nito. Nagmumula ang mga ito sa isang icon set, na hiwalay mong pinipili mula sa tema sa ilalim ng _Appearance > Icons > Choose_, mula sa mga preview ng bawat set, sa parehong paraan ng pagpili mo ng tema:

- Ang _Papercraft_ ang default: lahat ng naka-install na, iginuhit sa iisang estilo. Pinananatili ng mga app na kilala sa logo nila, tulad ng Chrome, HEY, o YouTube, ang hugis nito at kinukuha ang mga kulay ng tema.
- Iginuguhit ng _Arcade_ ang parehong mga app bilang 8-bit pixel art, tulad ng gagawin ng isang lumang game console.
- Ipinapakita ng _Original_ ang bawat app gamit ang icon na ibinigay dito ng gumawa nito.

#### Pag-install at paggawa ng mga icon set

Maaari kang mag-install ng icon set na ginawa ng iba gamit ang _Appearance > Icons > Install_ (o `omarchy icons install <git url>`), at alisin itong muli sa ilalim ng _Appearance > Icons > Remove_. Kinukuha ng _Appearance > Icons > Update_ ang pinakabagong bersyon ng mga set na naka-install sa iyo.

Para gumawa ng sarili mo, ilagay ang mga icon mo sa `~/.config/omarchy/icons/<name>/`, isang file bawat app, na ipinangalan ayon sa linyang `Icon=` ng `.desktop` file ng app (ang entry nito sa launcher):

- Ipinapakita nang ganoon na lang ang isang file na nagtatapos sa `.svg`.
- Iginuguhit sa mga kulay ng tema ang isang file na nagtatapos sa `.svg.tpl`: isulat ang `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` o `{{ icon_orange }}` kung saan dapat ilagay ang isang kulay.
- Magdagdag ng `preview.png` para ipakita ang set mo sa tagapili. Kung wala nito, gagawa ang Omarchy ng preview mula sa mga icon mo.

Magandang pagmulan ang default na set sa `/usr/share/omarchy/icons/papercraft/`. Para baguhin ang isang icon lang ng default na set, ilagay ang bersyon mo sa `~/.config/omarchy/icons/papercraft/`.

### Boot at pag-login

Sumusunod din sa tema ang screen na humihingi ng password ng drive mo kapag nagsimula ang computer, at ang login screen. Sa bawat pagpalit mo ng tema, kinukuha nila ang background, teksto, accent, at mga pulang kulay nito, at ang sarili nitong larawan kapalit ng logo ng Omarchy kung mayroon ito, kaya wala nang hiwalay na disenyo ng pag-unlock na kailangang piliin. Maaari ring magkaroon ang isang tema ng larawan para sa shutdown screen. Sa mga Apple Silicon Mac, pinananatili ng screen para sa password ng drive ang default na hitsura ng Omarchy anuman ang tema.

![Ang screen para sa password ng drive sa tatlong tema, bawat isa ay may logo ng Omarchy at field ng password sa mga kulay ng temang iyon](images/themes-login.webp)

### Ang mga tema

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
