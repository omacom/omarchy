# Mga Karaniwang Pag-tweak

Ito ang maliliit na pagbabagong pinakamadalas gawin ng mga tao sa hitsura ng Omarchy. Para sa kung saan nakalagay ang mga config file at kung paano gumagana ang mga ito, tingnan ang [mga configuration file](44-dotfiles.md).

Paminsan-minsan, kailangang ibalik ng isang system update ang isang config sa orihinal nitong kalagayan. Kung mangyari ito, hindi mawawala ang mga pagbabago mo, pero ilalagay ang mga ito sa isang `.bak.<timestamp>` file sa tabi ng orihinal.

Kung may masira ka, maaari mong ibalik ang isang indibidwal na config sa pamamagitan ng _Update > Config_ sa menu ng Omarchy (`Super + Space`). Kung _talagang_ nasira mo ang lahat, tingnan ang [pag-reset sa mga default](44-dotfiles.md#resetting-to-the-defaults).

### Ipakita ang lahat ng tray icon sa lahat ng oras

Bilang default, nakatago ang mga tray icon, tulad ng Dropbox, 1Password, o Steam, sa likod ng tray expander arrow sa top bar, na nagpapakita sa mga ito kapag itinapat mo ang pointer dito. Kung gusto mong nakalantad ang mga ito sa lahat ng oras, i-right-click ang expander arrow para buksan ang tray icon manager, pagkatapos ay i-pin ang mga icon na gusto mong manatiling nakikita. Maaari mo ring itago ang mga ayaw mong makita kailanman.

### Bilugan na mga sulok ng window

Square na mga sulok ang default na disenyo ng Omarchy, pero kung gusto mong palambutin nang kaunti iyon, piliin ang _Appearance > Windows > Corners > Rounded_ sa menu ng Omarchy, o patakbuhin ang `omarchy hyprland corners rounded`. Ibabalik ka ng _Theme_ sa anumang ginagamit ng theme.

Para pumili ng sarili mong radius, manatili sa _Theme_ (`omarchy hyprland corners theme`), dahil naglo-load ang Rounded at Sharp pagkatapos ng config mo at ino-override ito. Pagkatapos ay i-uncomment ang rounding sa `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Alisin ang mga puwang sa window

Sa mga display ng laptop, mas gusto ng ilang tao na huwag magsayang ng anumang pixel sa mga puwang sa window (o kahit sa top bar, na maaari mong i-toggle off gamit ang `Super + Shift + Space`). I-off ang lahat ng puwang at border gamit ang _Appearance > Windows > Gaps Off_ sa menu ng Omarchy, o `Super + Shift + Backspace`. Mananatiling naka-off ang mga ito hanggang i-on mo ulit ang mga ito.

### Gawing mas madaling makita ang mga bagay

May ilang setting ang Omarchy para sa mga panahong mahirap basahin ang screen o masyadong magulo ito:

- **I-zoom ang buong screen.** Izu-zoom ng `Super + Ctrl + Z` ang kinaroroonan ng pointer, at susunod ang view sa pointer habang gumagalaw ka. Pindutin ito ulit para mag-zoom pa, at `Super + Ctrl + Alt + Z` para mag-zoom out pabalik nang tuluyan.
- **Mas malaking teksto kahit saan.** May setting para sa laki ng teksto ang display panel sa top bar na nag-i-scale ng teksto sa sariling mga menu at panel ng Omarchy, sa mga app, at sa mga terminal, nang hindi pinapalaki ang lahat ng iba pa. Ginagawa ito ng `omarchy display text size 16` mula sa isang terminal, at bumabalik sa dati ang `omarchy display text size reset`.
- **Mas malaki ang lahat.** Iniaakyat ng `Super + /` ang display scaling nang paisa-isang hakbang at ibinababa ito ng `Super + Alt + /` nang paisa-isang hakbang. Tingnan ang [mga monitor](34-monitors.md).
- **Walang galaw.** Ino-off ng _Appearance > Animations Off_ sa menu ng Omarchy ang mga animation, blur, at shadow.
- **Solid na mga window.** Pinipigilan ng _Appearance > Windows > Opacity > Opaque_ ang anumang makita sa likod ng binabasa mo.
- **Diktasyon sa halip na pagta-type.** Pindutin nang matagal ang `Right Alt` at magsalita. Tingnan ang [diktasyon](15-text-extraction-dictation.md).

Hindi kasama sa Omarchy ang screen reader, on-screen keyboard, o sticky keys.
