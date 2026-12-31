# Mga Tema

Itinatakda ng isang tema ang mga kulay at background ng buong sistema nang sabay-sabay. May tatlumpung magagandang tema ang Omarchy. Maaari kang pumili sa kanila sa pamamagitan ng _Hitsura > Tema > Piliin_ sa menu ng Omarchy (`Super + Space`) o direktang pumunta sa tagapili ng tema gamit ang `Super + Ctrl + T`.

Ina-istilo ng bawat tema ang desktop, terminal, Neovim, Activity Monitor (btop), ang iyong browser (Chrome, Chromium, Edge o Brave), at ang buong shell ng Omarchy: bar sa itaas, menu, mga notification, mga popup ng volume at brightness, at ang lock screen. Para sa Obsidian, kailangan mong manu-manong piliin ang tema ng Omarchy sa pamamagitan ng _Hitsura > Mga Tema_ sa loob ng app.

May hanay ng mga larawan sa background ang mga tema na maaari mong pagpilian gamit ang `Super + Ctrl + W`. Tingnan ang [mga background](40-backgrounds.md) para sa pagdaragdag ng sarili mo.

Ang _Vintage Machines_ ay isang hiwalay na card malapit sa dulo. Pindutin ang `Enter` upang buksan ito at pumili mula sa _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ at _Omac OS X_, na ginagawang ibang computer ang buong desktop, na may sarili nilang mga icon, pointer, titlebar, bar, screensaver at lock screen. Bumabalik ang `Escape`.

Ang huling card, ang _Higit pang mga tema_, ay nagbubukas ng mga temang ginawa ng komunidad sa [themes.omarchy.org](https://themes.omarchy.org). Mag-type upang maghanap, at pindutin ang `Enter` upang i-install ang napili mo at lumipat dito. Kinukuha ng _Hitsura > Tema > I-update_ ang kanilang pinakabagong mga bersyon. Maaari ka ring [gumawa ng sarili mong tema](43-making-your-own-theme.md).

### Mga cursor ng mouse

Buksan ang _Hitsura > Mga Cursor > Piliin_ upang i-preview ang mga set sa iyong kasalukuyang mga kulay. Ang **Kite**, ang default, ay may nakatiklop na pointer at umiikot na singsing. Pinapares ng **Arcade** ang mga stepped na gilid at isang pixel na hourglass sa mga icon ng Arcade. Ang **Monolith** ang matino: isang wedge na walang buntot, tuwid na mga gilid at matitigas na sulok sa kabuuan, at isang singsing ng mga block para sa paghihintay. Sumusunod ang lahat ng tatlo sa iyong mga kulay kapag nagpalit ka ng tema. Piliin ang **Adwaita** upang bumalik sa karaniwang cursor.

Ang mga temang cursor na ikaw mismo ang nag-install, mula sa isang package o sa `~/.local/share/icons`, ay lumalabas sa parehong tagapili na may sarili nilang preview. Pinapanatili nila ang sarili nilang mga kulay.

Maaari mo ring patakbuhin ang `omarchy cursors list`, `omarchy cursors current` at `omarchy cursors set Kite`. Mag-install ng set mula sa isang Git repository sa ilalim ng _Hitsura > Mga Cursor > I-install_ o gamit ang `omarchy cursors install <git-url>`. Upang alisin ang isa, gamitin ang _Hitsura > Mga Cursor > Alisin_ o `omarchy cursors remove <name>`. Ibabalik ng pag-alis sa aktibong set ang Kite.

Agad na nagbabago ang pointer sa desktop. Kung ipinapakita pa rin ng isang window ang nakaraang pointer, isara at buksang muli ang app mula sa launcher. Maaaring panatilihin ng mga app na Qt, Electron, XWayland at Flatpak ang cursor na ni-load nila sa pagsisimula. Maaaring ipasa ng isang terminal na nakabukas mo na ang nakaraang pinili sa mga child nito.

### Mga icon ng app

Ang mga icon sa launcher ng app at dock ay iginuguhit sa mga kulay ng iyong tema, kaya nagbabago ang mga ito kasama nito. Nagmumula ang mga ito sa isang icon set, na hiwalay mong pinipili mula sa tema sa ilalim ng _Hitsura > Mga Icon > Piliin_, mula sa mga preview ng bawat set, sa parehong paraan ng pagpili mo ng tema:

- Ang _Papercraft_ ang default: lahat ng naka-install, iginuhit sa isang estilo. Pinapanatili ng mga app na kilala sa kanilang logo, tulad ng Chrome, HEY, o YouTube, ang hugis nito at kinukuha ang mga kulay ng tema.
- Iginuguhit ng _Arcade_ ang parehong mga app bilang 8-bit pixel art, tulad ng gagawin ng isang lumang game console.
- Ipinapakita ng _Original_ ang bawat app gamit ang icon na ibinigay dito ng gumawa nito.

#### Pag-install at paggawa ng mga icon set

Maaari kang mag-install ng icon set na ginawa ng ibang tao gamit ang _Hitsura > Mga Icon > I-install_ (o `omarchy icons install <git url>`), at alisin itong muli sa ilalim ng _Hitsura > Mga Icon > Alisin_. Kinukuha ng _Hitsura > Mga Icon > I-update_ ang pinakabagong bersyon ng mga set na na-install mo.

Upang gumawa ng sarili mo, ilagay ang iyong mga icon sa `~/.config/omarchy/icons/<name>/`, isang file bawat app, na ipinangalan ayon sa linyang `Icon=` ng `.desktop` file ng app (ang entry nito sa launcher):

- Ipinapakita nang ganoon ang isang file na nagtatapos sa `.svg`.
- Iginuguhit sa mga kulay ng tema ang isang file na nagtatapos sa `.svg.tpl`: isulat ang `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` o `{{ icon_orange }}` kung saan ilalagay ang isang kulay.
- Magdagdag ng `preview.png` upang ipakita ang iyong set sa tagapili. Kung wala nito, iguguhit ng Omarchy ang isang preview mula sa iyong mga icon.

Ang default na set sa `/usr/share/omarchy/icons/papercraft/` ay isang magandang lugar upang magsimula. Upang baguhin ang isang icon ng default na set, ilagay ang iyong bersyon sa `~/.config/omarchy/icons/papercraft/`.

### Boot at pag-login

Sumusunod din sa tema ang screen na humihingi ng password ng iyong drive kapag nagsisimula ang computer, at ang login screen. Sa bawat pagpapalit mo ng tema, kinukuha nila ang background, teksto, accent, at pulang mga kulay nito, at ang sarili nitong larawan bilang kapalit ng logo ng Omarchy kung mayroon ito, kaya walang hiwalay na disenyo ng unlock na pipiliin. Maaari ring magkaroon ang isang tema ng larawan para sa shutdown screen. Sa mga Apple Silicon Mac, pinapanatili ng screen ng password ng drive ang default na hitsura ng Omarchy anuman ang tema.

![Ang screen ng password ng drive sa tatlong tema, bawat isa ay may logo ng Omarchy at field ng password sa mga kulay ng temang iyon](images/themes-login.webp)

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
