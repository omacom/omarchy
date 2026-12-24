# Mga Tema

Ang tema ang nagtatakda ng mga kulay at background ng buong sistema nang sabay-sabay. May dalawampu't tatlong magagandang tema ang Omarchy. Maaari kang pumili sa pagitan ng mga ito sa pamamagitan ng _Appearance > Theme_ sa Omarchy menu (`Super + Space`) o dumiretso sa tagapili ng tema gamit ang `Super + Ctrl + T`.

Binibigyang-estilo ng bawat tema ang desktop, terminal, Neovim, Activity Monitor (btop), ang iyong browser (Chrome, Chromium, Edge o Brave), at ang buong Omarchy shell: top bar, menu, mga notification, mga popup ng volume at brightness, at ang lock screen. Para sa Obsidian, kailangan mong manu-manong piliin ang Omarchy theme sa pamamagitan ng _Appearance > Themes_ sa loob ng app.

May hanay ng mga background image ang mga tema na maaari mong pagpilian gamit ang `Super + Ctrl + W`. Tingnan ang [mga background](40-backgrounds.md) para sa pagdaragdag ng sarili mo.

Makakahanap ka pa ng mas maraming tema sa [pahina ng mga extra na tema](https://omarchy.org/themes/) o kahit [gumawa ng sarili mong tema](43-making-your-own-theme.md).

### Mga icon ng app

Iginuhit ang mga icon sa app launcher at dock sa mga kulay ng iyong tema, kaya nagbabago rin ang mga ito kasama nito. Nagmumula ang mga ito sa isang icon set, na hiwalay mong pinipili mula sa tema sa ilalim ng _Appearance > Icons_, mula sa mga preview ng bawat set, sa parehong paraan ng pagpili mo ng tema:

- _Papercraft_ ang default: lahat ng naka-install, iginuhit sa iisang estilo. Nananatili ang hugis ng mga app na kilala sa kanilang logo, tulad ng Chrome, HEY, o YouTube, at ginagamit ng mga ito ang mga kulay ng tema.
- Iginuguhit ng _Arcade_ ang parehong mga app bilang 8-bit pixel art, tulad ng gagawin ng isang lumang game console.
- Ipinapakita ng _Original_ ang bawat app gamit ang icon na ibinigay ng gumawa nito.

#### Pag-install at paggawa ng mga icon set

Maaari kang mag-install ng icon set na ginawa ng iba gamit ang _Install > Style > Icons_ (o `omarchy icons install <git url>`), at alisin itong muli sa ilalim ng _Remove > Icons_. Kinukuha ng _Update > Extra Icons_ ang pinakabagong bersyon ng mga set na na-install mo.

Para gumawa ng sarili mo, ilagay ang iyong mga icon sa `~/.config/omarchy/icons/<name>/`, isang file bawat app, na ipinangalan ayon sa linyang `Icon=` ng `.desktop` file ng app (ang launcher entry nito):

- Ipinapakita kung ano ito ang isang file na nagtatapos sa `.svg`.
- Iginuguhit sa mga kulay ng tema ang isang file na nagtatapos sa `.svg.tpl`: isulat ang `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` o `{{ icon_orange }}` kung saan ilalagay ang isang kulay.
- Magdagdag ng `preview.png` para ipakita ang iyong set sa tagapili. Kung wala nito, gagawa ang Omarchy ng preview mula sa iyong mga icon.

Ang default na set sa `/usr/share/omarchy/icons/papercraft/` ay isang magandang lugar para magsimula. Para baguhin ang isang icon lang ng default na set, ilagay ang iyong bersyon sa `~/.config/omarchy/icons/papercraft/`.

### Boot at login

Sumusunod din sa tema ang screen na humihingi ng password ng iyong drive kapag nagsisimula ang computer, at ang login screen. Sa tuwing nagpapalit ka ng tema, nakukuha ng mga ito ang background, teksto, accent, at pulang mga kulay nito, kaya walang hiwalay na disenyo ng unlock na kailangang piliin. Sa mga Apple Silicon Mac, nananatili ang default na hitsura ng Omarchy sa screen ng password ng drive anuman ang tema.

![Ang screen ng password ng drive sa tatlong tema, bawat isa ay may Omarchy logo at field ng password sa mga kulay ng temang iyon](images/themes-login.webp)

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
