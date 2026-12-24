# Mga Karaniwang Pagbabago

Ito ang maliliit na pagbabagong pinakamadalas na ginagawa ng mga tao sa hitsura ng Omarchy. Para sa kung saan nakalagay ang mga config file at kung paano gumagana ang mga ito, tingnan ang [mga configuration file](44-dotfiles.md).

Paminsan-minsan, kailangang ibalik ng isang system update ang isang config sa orihinal nitong kalagayan. Kung mangyari ito, hindi mawawala ang mga pagbabago mo, kundi ilalagay sa isang `.bak.<timestamp>` file sa tabi ng orihinal.

Kung may nasira ka, maaari mong i-restore ang isang indibidwal na config sa pamamagitan ng _Update > Config_ sa menu ng Omarchy (`Super + Space`). Kung _talagang_ nasira mo ang lahat, tingnan ang [pag-reset sa mga default](44-dotfiles.md#resetting-to-the-defaults).

### Ipakita ang lahat ng tray icon sa lahat ng oras

Bilang default, ang mga tray icon, tulad ng Dropbox, 1Password, o Steam, ay nakatago sa likod ng tray expander arrow sa top bar, na nagpapakita sa kanila kapag tinutok mo ang pointer dito. Kung gusto mong nakalantad ang mga ito sa lahat ng oras, i-right-click ang expander arrow para buksan ang tray icon manager, pagkatapos ay i-pin ang mga icon na gusto mong manatiling nakikita. Maaari mo ring itago ang mga hindi mo gustong makita kailanman.

### Mga bilugang sulok ng window

Ang default na disenyo ng Omarchy ay may mga parisukat na sulok, ngunit kung gusto mong palambutin iyon nang kaunti, piliin ang _Appearance > Windows > Window Corners > Rounded Corners_ sa menu ng Omarchy, o patakbuhin ang `omarchy hyprland corners rounded`. Binabalik ka ng _Theme Corners_ sa anumang ginagamit ng theme.

Para pumili ng sarili mong radius, manatili sa _Theme Corners_ (`omarchy hyprland corners theme`), dahil naglo-load ang Rounded at Sharp pagkatapos ng config mo at ino-override ito. Pagkatapos ay i-uncomment ang rounding sa `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Alisin ang mga gap ng window

Sa mga display ng laptop, mas gusto ng ilang tao na hindi magsayang ng anumang pixel sa mga gap ng window (o kahit sa top bar, na maaari mong i-toggle off gamit ang `Super + Shift + Space`). I-off ang lahat ng gap at border gamit ang _Appearance > Windows > Window Gaps Off_ sa menu ng Omarchy, o `Super + Shift + Backspace`. Mananatili silang naka-off hanggang sa i-on mo ulit ang mga ito.

### Gawing mas madaling makita ang mga bagay

May ilang setting ang Omarchy para sa kapag mahirap basahin ang screen o masyadong magulo:

- **I-zoom ang buong screen.** Nagzu-zoom in ang `Super + Ctrl + Z` sa kung nasaan ang pointer, at sumusunod ang view sa pointer habang gumagalaw ka. Pindutin ito ulit para mag-zoom pa, at `Super + Ctrl + Alt + Z` para mag-zoom out pabalik nang tuluyan.
- **Mas malaking text sa lahat ng lugar.** Ang display panel sa top bar ay may setting ng laki ng text na nag-i-scale ng text sa sariling mga menu at panel ng Omarchy, sa mga app, at sa mga terminal, nang hindi pinapalaki ang lahat ng iba pa. Ginagawa ito ng `omarchy display text size 16` mula sa isang terminal, at bumabalik sa dati ang `omarchy display text size reset`.
- **Mas malaki ang lahat.** Pinaaakyat ng `Super + /` ang display scaling nang isang hakbang at ibinababa ito ng `Super + Alt + /` nang isang hakbang. Tingnan ang [mga monitor](34-monitors.md).
- **Walang galaw.** Ino-off ng _Appearance > Animations Off_ sa menu ng Omarchy ang mga animation, blur, at shadow.
- **Mga solid na window.** Pinipigilan ng _Appearance > Windows > Window Opacity > Opaque Windows_ na may anumang makita sa likod ng binabasa mo.
- **Diktasyon sa halip na pagta-type.** Hawakan ang `Right Alt` at magsalita. Tingnan ang [diktasyon](15-text-extraction-dictation.md).

Hindi kasama sa Omarchy ang isang screen reader, isang on-screen keyboard, o sticky keys.
