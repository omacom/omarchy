# Mga Karaniwang Pag-aayos

Ito ang maliliit na pagbabagong pinakamadalas gawin ng mga tao sa Omarchy. Para sa kung saan nakalagay ang mga config file at kung paano gumagana ang mga ito, tingnan ang [mga configuration file](44-dotfiles.md).

Paminsan-minsan, kailangang ibalik ng isang system update ang isang config sa orihinal nitong kalagayan. Kung mangyari ito, hindi mawawala ang iyong mga pagbabago, pero ilalagay ang mga ito sa isang `.bak.<timestamp>` na file sa tabi ng orihinal.

Kung may masira ka, maaari mong ibalik ang isang indibidwal na config sa pamamagitan ng _Update > Config_ sa menu ng Omarchy (`Super + Space`). Kung _talagang_ nasira mo ang lahat, tingnan ang [pag-reset sa mga default](44-dotfiles.md#resetting-to-the-defaults).

### Ipakita ang lahat ng tray icon sa lahat ng oras

Bilang default, nakatago ang mga tray icon, tulad ng Dropbox, 1Password, o Steam, sa likod ng tray expander arrow sa top bar, na nagpapakita sa mga ito kapag itinapat mo ang pointer dito. Kung gusto mong nakalantad ang mga ito sa lahat ng oras, i-right-click ang expander arrow para buksan ang tray icon manager, pagkatapos ay i-pin ang mga icon na gusto mong manatiling nakikita. Maaari mo ring itago ang mga ayaw mong makita kailanman.

### Mga bilugan na sulok ng window

Kwadrado ang mga sulok sa default na disenyo ng Omarchy, pero kung gusto mong palambutin nang kaunti iyon, piliin ang _Appearance > Windows > Corners > Rounded_ sa menu ng Omarchy, o patakbuhin ang `omarchy hyprland corners rounded`. Bumabalik ang _Theme_ sa anumang ginagamit ng theme.

Para pumili ng sarili mong radius, manatili sa _Theme_ (`omarchy hyprland corners theme`), dahil naglo-load ang Rounded at Sharp pagkatapos ng iyong config at ino-override ito. Pagkatapos ay i-uncomment ang rounding sa `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Alisin ang mga puwang sa window

Sa mga display ng laptop, mas gusto ng ilang tao na huwag magsayang ng anumang pixel sa mga puwang sa window (o kahit sa top bar, na maaari mong i-toggle off gamit ang `Super + Shift + Space`). I-off ang lahat ng puwang at border gamit ang _Appearance > Windows > Gaps Off_ sa menu ng Omarchy, o ang `Super + Shift + Backspace`. Mananatiling naka-off ang mga ito hanggang i-on mo ulit ang mga ito.

### Gawing mas madaling makita ang mga bagay

May ilang setting ang Omarchy para sa mga panahong mahirap basahin ang screen o masyado itong magulo:

- **I-zoom ang buong screen.** Nagzo-zoom in ang `Super + Ctrl + Z` sa kinaroroonan ng pointer, at sumusunod ang view sa pointer habang gumagalaw ka. Pindutin itong muli para mag-zoom pa, at ang `Super + Ctrl + Alt + Z` para mag-zoom out pabalik nang tuluyan.
- **Mas malaking text sa lahat ng lugar.** May setting para sa laki ng text ang display panel sa top bar na nag-i-scale ng text sa sariling mga menu at panel ng Omarchy, sa mga app, at sa mga terminal, nang hindi pinapalaki ang lahat ng iba pa. Ginagawa ito ng `omarchy display text size 16` mula sa isang terminal, at bumabalik naman ang `omarchy display text size reset`.
- **Mas malaki ang lahat.** Pinapataas ng `Super + /` ang display scaling nang paunti-unti at pinapababa naman ito ng `Super + Alt + /`. Tingnan ang [mga monitor](34-monitors.md).
- **Walang galaw.** Ino-off ng _Appearance > Animations Off_ sa menu ng Omarchy ang mga animation, blur, at shadow.
- **Mga solid na window.** Pinipigilan ng _Appearance > Windows > Opacity > Opaque_ na may anumang sumilip mula sa likod ng binabasa mo.
- **Pagdidikta sa halip na pagta-type.** Pindutin nang matagal ang `Right Alt` at magsalita. Tingnan ang [pagdidikta](15-text-extraction-dictation.md).

Hindi kasama sa Omarchy ang screen reader, on-screen keyboard, o sticky keys.

### Wika at rehiyon

Nagsasalita ang Omarchy ng 50 wika, ang parehong set ng omarchy.org, at English ang default. Para lumipat, buksan ang menu ng Omarchy at pumunta sa _Setup > Region > Language_, o patakbuhin ang `omarchy language <code>` sa isang terminal (ipinapakita ng `omarchy language list` ang mga code). Agad na nagbabago ng wika ang menu, desktop, at sariling mga notification ng Omarchy, at susunod din ang bawat app na bubuksan mo pagkatapos. Lumilipat ang mga app na nakabukas na kapag ni-restart mo ang mga ito.

![Ang menu ng Omarchy na lumilipat sa pagitan ng English, Catalan, Greek, Polish, at Sinhala](images/language-menu.webp)

Para panatilihin ang wika pero isulat ang mga petsa, oras, numero, pera, unit at laki ng papel sa paraang ginagawa ng ibang rehiyon (English na may mga petsang European at 24-hour clock, halimbawa), pumili ng rehiyon sa ilalim ng _Setup > Region > Formats_, kung saan nagpapakita ng sample ang bawat pagpipilian, o patakbuhin ang `omarchy region formats <code>` (ipinapakita ng `omarchy region formats list` ang mga code). Bumabalik ang _Same as language_ sa sariling mga format ng wika. Tulad ng paglipat ng wika, umaabot ito sa mga app na bubuksan mo pagkatapos.

May dalawang edition ang Omarchy. Nasa China edition ang mga China mirror ng Omarchy (ang mga server na pinagda-downloadan ng mga update), at mga app na gumagana sa mainland China bilang kapalit ng mga naka-block, kasama ang kanilang mga hotkey. Ang global edition naman ay lahat ng iba pa. Pinipili ng installer ang China edition batay sa timezone ng mainland China.

Para lumipat, piliin ang _China_ o _Global_ sa ilalim ng _Setup > Region > Edition_, o patakbuhin ang `omarchy region set cn` o `omarchy region set global`. Idinaragdag nito ang mga app at hotkey ng edition at ina-update agad ang system mula sa mga mirror nito; sumusunod naman ang mga developer tool tulad ng npm, pip at Go pagkatapos ng susunod mong pag-restart.
