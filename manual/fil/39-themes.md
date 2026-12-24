# Mga Tema

Itinatakda ng isang tema ang mga kulay at background ng buong sistema nang sabay-sabay. May dalawampu't tatlong magagandang tema ang Omarchy. Maaari kang pumili sa mga ito sa pamamagitan ng _Hitsura > Tema_ sa menu ng Omarchy (`Super + Space`) o dumiretso sa tagapili ng tema gamit ang `Super + Ctrl + T`.

Binibigyang-estilo ng bawat tema ang desktop, terminal, Neovim, Activity Monitor (btop), browser mo (Chrome, Chromium, Edge o Brave), at ang buong shell ng Omarchy: top bar, menu, mga notification, mga popup ng volume at brightness, at ang lock screen. Para sa Obsidian, kailangan mong manu-manong piliin ang tema ng Omarchy sa pamamagitan ng _Hitsura > Mga Tema_ sa loob ng app.

May hanay ng mga background image ang mga tema na maaari mong pagpilian gamit ang `Super + Ctrl + W`. Tingnan ang [mga background](40-backgrounds.md) para sa pagdaragdag ng sarili mo.

Makakahanap ka ng mas marami pang tema sa [pahina ng mga karagdagang tema](https://omarchy.org/themes/) o maaari ka pang [gumawa ng sarili mong tema](43-making-your-own-theme.md).

### Mga cursor ng mouse

Buksan ang _Hitsura > Mga Cursor_ upang i-preview ang mga set sa kasalukuyan mong mga kulay. Ang **Kite**, ang default, ay may nakatiklop na pointer at umiikot na singsing. Pinapares ng **Arcade** ang mga stepped edge at isang pixel na hourglass sa mga icon ng Arcade. Parehong sumusunod ang dalawa sa mga kulay mo kapag nagpalit ka ng mga tema. Piliin ang **Adwaita** upang bumalik sa karaniwang cursor.

Lumalabas sa iisang picker na iyon, kasama ang sarili nilang preview, ang mga tema ng cursor na ikaw mismo ang nag-install, mula sa isang package o papunta sa `~/.local/share/icons`. Pinapanatili nila ang sarili nilang mga kulay.

Maaari mo ring patakbuhin ang `omarchy cursors list`, `omarchy cursors current` at `omarchy cursors set Kite`. Mag-install ng isang set mula sa isang Git repository sa ilalim ng _Install > Style > Cursors_ o gamit ang `omarchy cursors install <git-url>`. Upang alisin ang isa, gamitin ang _Remove > Cursors_ o `omarchy cursors remove <name>`. Kapag inalis ang aktibong set, babalik ang Kite.

Agad na nagbabago ang pointer sa desktop. Kung ipinapakita pa rin ng isang window ang dating pointer, isara at buksang muli ang app mula sa launcher. Maaaring panatilihin ng mga app na Qt, Electron, XWayland at Flatpak ang cursor na na-load nila sa startup. Maaaring ipasa ng isang terminal na nakabukas mo na sa mga child nito ang dating pinili.

### Mga icon ng app

Iginuguhit ang mga icon sa app launcher at dock sa mga kulay ng tema mo, kaya nagbabago ang mga ito kasama nito. Nagmumula ang mga ito sa isang icon set, na hiwalay mong pinipili mula sa tema sa ilalim ng _Hitsura > Mga Icon_, mula sa mga preview ng bawat set, sa parehong paraan ng pagpili mo ng tema:

- Ang _Papercraft_ ang default: lahat ng kasamang naka-install, iginuhit sa iisang estilo. Pinapanatili ng mga app na kilala sa logo nila, tulad ng Chrome, HEY, o YouTube, ang hugis nito at kinukuha ang mga kulay ng tema.
- Iginuguhit ng _Arcade_ ang parehong mga app bilang 8-bit pixel art, tulad ng gagawin ng isang lumang game console.
- Ipinapakita ng _Original_ ang bawat app gamit ang icon na ibinigay dito ng gumawa nito.

#### Pag-install at paggawa ng mga icon set

Maaari kang mag-install ng isang icon set na ginawa ng iba gamit ang _Install > Style > Icons_ (o `omarchy icons install <git url>`), at alisin itong muli sa ilalim ng _Remove > Icons_. Kinukuha ng _Update > Extra Icons_ ang pinakabagong bersyon ng mga set na na-install mo.

Upang gumawa ng sarili mo, ilagay ang mga icon mo sa `~/.config/omarchy/icons/<name>/`, isang file bawat app, na ipinangalan ayon sa linyang `Icon=` ng `.desktop` file ng app (ang launcher entry nito):

- Ipinapakita ang isang file na nagtatapos sa `.svg` kung ano ito.
- Iginuguhit ang isang file na nagtatapos sa `.svg.tpl` sa mga kulay ng tema: isulat ang `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` o `{{ icon_orange }}` kung saan ilalagay ang isang kulay.
- Magdagdag ng isang `preview.png` upang ipakita ang set mo sa picker. Kung wala nito, gagawa ang Omarchy ng isang preview mula sa mga icon mo.

Magandang lugar na pagmulan ang default na set sa `/usr/share/omarchy/icons/papercraft/`. Upang palitan ang iisang icon ng default na set, ilagay ang bersyon mo sa `~/.config/omarchy/icons/papercraft/`.

### Boot at login

Sinusunod din ng tema ang screen na humihingi ng password ng drive mo kapag nagsimula ang computer, at ang login screen. Tuwing magpapalit ka ng mga tema, kinukuha nila ang background, teksto, accent, at pulang mga kulay nito, kaya walang hiwalay na disenyong pang-unlock na pipiliin. Sa mga Apple Silicon Mac, pinapanatili ng screen ng password ng drive ang default na hitsura ng Omarchy anuman ang tema.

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
