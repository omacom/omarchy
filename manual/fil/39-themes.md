# Mga Tema

Ang isang tema ang nagtatakda ng mga kulay at background ng buong sistema nang sabay-sabay. May dalawampu't siyam na magagandang tema ang Omarchy. Maaari kang pumili sa mga ito sa pamamagitan ng _Hitsura > Tema > Piliin_ sa menu ng Omarchy (`Super + Space`) o dumiretso sa tagapili ng tema gamit ang `Super + Ctrl + T`.

Bawat tema ang nag-iistilo sa desktop, terminal, Neovim, Activity Monitor (btop), browser mo (Chrome, Chromium, Edge o Brave), at sa buong Omarchy shell: top bar, menu, mga notification, mga popup ng volume at brightness, at lock screen. Para sa Obsidian, kailangan mong manu-manong piliin ang temang Omarchy sa pamamagitan ng _Hitsura > Mga Tema_ sa loob ng app.

May set ng mga background image ang mga tema na maaari mong pagpilian gamit ang `Super + Ctrl + W`. Tingnan ang [mga background](40-backgrounds.md) para sa pagdaragdag ng sarili mo.

Ang _Vintage Machines_ ay sarili nitong card malapit sa dulo. Pindutin ang `Enter` para buksan ito at pumili mula sa _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ at _Omac OS X_, na ginagawang ibang computer ang buong desktop, kasama ang sarili nilang mga icon, pointer, titlebar, bar, screensaver at lock screen. Bumabalik ang `Escape`.

Ang huling card, ang _More themes_, ay nagbubukas ng mga temang ginawa ng komunidad sa [themes.omarchy.org](https://themes.omarchy.org). Mag-type para maghanap, at pindutin ang `Enter` para i-install ang napili mo at lumipat dito. Kinukuha ng _Hitsura > Tema > I-update_ ang pinakabagong mga bersyon ng mga ito. Maaari ka ring [gumawa ng sarili mong tema](43-making-your-own-theme.md).

### Mga cursor ng mouse

Buksan ang _Hitsura > Mga Cursor > Piliin_ para i-preview ang mga set sa kasalukuyan mong mga kulay. Ang **Kite**, ang default, ay may nakatiklop na pointer at umiikot na singsing. Pinapares ng **Arcade** ang mga hakbang-hakbang na gilid at isang pixel na hourglass sa mga icon ng Arcade. Ang **Monolith** ang seryoso: isang wedge na walang buntot, tuwid na mga gilid at matitigas na sulok sa buong kabuuan, at isang singsing ng mga block para sa paghihintay. Sumusunod ang lahat ng tatlo sa mga kulay mo kapag nagpapalit ka ng mga tema. Piliin ang **Adwaita** para bumalik sa karaniwang cursor.

Ang mga tema ng cursor na ikaw mismo ang nag-i-install, mula sa isang package o papunta sa `~/.local/share/icons`, ay lalabas sa parehong picker kasama ang sarili nilang preview. Pinapanatili nila ang sarili nilang mga kulay.

Maaari mo ring patakbuhin ang `omarchy cursors list`, `omarchy cursors current` at `omarchy cursors set Kite`. Mag-install ng set mula sa isang Git repository sa ilalim ng _Hitsura > Mga Cursor > I-install_ o gamit ang `omarchy cursors install <git-url>`. Para mag-alis ng isa, gamitin ang _Hitsura > Mga Cursor > Alisin_ o `omarchy cursors remove <name>`. Ibabalik ng pag-aalis sa aktibong set ang Kite.

Agad nagbabago ang pointer ng desktop. Kung lumang pointer pa rin ang ipinapakita ng isang window, isara at buksang muli ang app mula sa launcher. Maaaring panatilihin ng mga Qt, Electron, XWayland at Flatpak app ang cursor na ni-load nila sa startup. Maaaring ipasa ng isang terminal na nakabukas mo na ang nakaraang pinili sa mga child nito.

### Mga icon ng app

Ang mga icon sa app launcher at dock ay iginuguhit sa mga kulay ng tema mo, kaya nagbabago sila kasama nito. Nagmumula sila sa isang set ng icon, na hiwalay mong pinipili mula sa tema sa ilalim ng _Hitsura > Mga Icon > Piliin_, mula sa mga preview ng bawat set, sa parehong paraan ng pagpili mo ng tema:

- Ang _Papercraft_ ang default: lahat ng naka-install, iginuhit sa isang estilo. Ang mga app na kilala sa logo nila, tulad ng Chrome, HEY, o YouTube, ay pinapanatili ang hugis nito at kinukuha ang mga kulay ng tema.
- Iginuguhit ng _Arcade_ ang parehong mga app bilang 8-bit pixel art, tulad ng gagawin ng isang lumang game console.
- Ipinapakita ng _Original_ ang bawat app gamit ang icon na ibinigay dito ng gumawa nito.

#### Pag-i-install at paggawa ng mga set ng icon

Maaari kang mag-install ng set ng icon na ginawa ng iba gamit ang _Hitsura > Mga Icon > I-install_ (o `omarchy icons install <git url>`), at alisin itong muli sa ilalim ng _Hitsura > Mga Icon > Alisin_. Kinukuha ng _Hitsura > Mga Icon > I-update_ ang pinakabagong bersyon ng mga set na na-install mo.

Para gumawa ng sarili mo, ilagay ang mga icon mo sa `~/.config/omarchy/icons/<name>/`, isang file bawat app, na ipinangalan ayon sa linyang `Icon=` ng `.desktop` file ng app (ang launcher entry nito):

- Ang isang file na nagtatapos sa `.svg` ay ipinapakita kung ano ito.
- Ang isang file na nagtatapos sa `.svg.tpl` ay iginuguhit sa mga kulay ng tema: isulat ang `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` o `{{ icon_orange }}` kung saan ilalagay ang isang kulay.
- Magdagdag ng `preview.png` para ipakita ang set mo sa picker. Kung wala nito, gagawa ang Omarchy ng preview mula sa mga icon mo.

Ang default na set sa `/usr/share/omarchy/icons/papercraft/` ay isang magandang lugar para magsimula. Para baguhin ang isang icon ng default na set, ilagay ang bersyon mo sa `~/.config/omarchy/icons/papercraft/`.

### Boot at pag-login

Ang screen na humihingi ng password ng drive mo kapag nagsisimula ang computer, at ang login screen, ay sumusunod din sa tema. Sa tuwing nagpapalit ka ng mga tema, kinukuha nila ang background, teksto, accent, at pulang mga kulay nito, at ang sarili nitong larawan bilang kapalit ng logo ng Omarchy kung mayroon ito, kaya walang hiwalay na disenyong pang-unlock na pipiliin. Maaari ring magkaroon ang isang tema ng larawan para sa shutdown screen. Sa mga Apple Silicon Mac, pinapanatili ng screen ng password ng drive ang default na hitsura ng Omarchy anuman ang tema.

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
