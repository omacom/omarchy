# Paggawa ng Sarili Mong Theme

Ang theme ay isang folder sa `~/.config/omarchy/themes`. Ang puso nito ay isang file ng mga kulay, ang `colors.toml`, na ginagawang magkakatugmang config ng Omarchy para sa bawat app na kini-theme nito. Hangga't nasa loob ng folder na iyon ang theme mo, kasama ito sa menu ng pagpili ng theme.

May tatlong paraan para gumawa ng isa:

- **Gamit ang isang agent.** Piliin ang _Vibe Studios > Theme_ sa panel ng mga agent, buksan ang Theme Studio mula sa app launcher, o patakbuhin ang `omarchy studio theme`, at ilarawan ang isang hitsura, isang pakiramdam, o isang lugar. Iginuguhit ng Theme Studio ang theme bilang isang desktop habang ginagawa ito ng agent mo. I-click ang desktop para makita ang menu at mga panel, at i-click ulit para ang wallpaper lang ang makita, baguhin mo mismo ang anumang kulay o wallpaper, at pindutin ang _Apply theme_ kapag nagustuhan mo na ito. Lagyan ng tsek ang _A full theme_ para makakuha ng isang theme na may lahat ng maaaring ilagay sa isang theme: light at dark, mga sulok ng window, mga puwang at border, mga animation, mga terminal na see-through, mga menu, mga cursor, at mga logo. Ipinapakita ng _In this theme_ kung ano ang mayroon ang isang theme at idinaragdag nito kung ano ang kulang nito, kaya maaaring lumago ang isang simpleng theme sa kalaunan.
- **Manual.** Kopyahin ang isa sa mga umiiral na theme bilang base (tingnan sa `/usr/share/omarchy/themes`), pagkatapos ay baguhin mo ito ayon sa gusto mo.
- **Gamit ang Aether.** Hinahayaan ka ng kasamang application na Aether na gumawa ng bagong theme gamit ang isang magandang GUI para paglaruan ang mga kulay at maghanap ng mga background. Simulan ito mula sa grid ng mga app sa `Super + Alt + Space`.

### Ano ang kini-theme ng colors.toml

Ang pangunahing file na kailangan mong baguhin ay ang `colors.toml`. Tinutukoy nito ang hanay ng mga kulay na ginagamit para gumawa ng mga configuration para sa:

- Ang buong Omarchy shell (bar sa itaas, menu, mga notification, OSD, at lock screen) at Hyprland
- Ang terminal (Foot/Alacritty/Ghostty/Kitty) at btop
- Ang Chrome at iba pang browser na Chromium
- Ang Neovim, Helix, VSCode, at Obsidian
- Mga Qt app, mga icon ng app, ang input method, at ang screen-share picker
- Ang backlight ng keyboard
- Ilang AI tool (Claude, Pi, Hermes, T3 Code, Herdr)

### Light mode

Kung gumagawa ka ng theme na light mode, itakda ang `mode = "light"` sa itaas ng `colors.toml` mo. Pagkatapos, awtomatiko itong ipapares sa light mode para sa lahat ng app. (Gumagana rin ang paglalagay ng isang file na walang laman na tinatawag na `light.mode` sa root ng theme mo.)

### Mga screen sa boot at login

Ang screen na humihingi ng password ng drive sa boot, at ang login screen, ay iginuguhit ang logo ng Omarchy sa kulay na `accent` ng theme mo sa `background` nito, na ang field ng password ay nasa `foreground` nito at `red` para sa maling password. Wala nang karagdagang kailangang isama para sa mga ito, pero maaari ang isang theme: papalitan ng `splash/unlock.png` ang logo, at ng `splash/shutdown.png` ang icon ng shutdown screen. Iguhit ang mga ito bilang pixel art na hanggang 320 por 200 pixel at 16 na kulay. Pinapaliit ang mas malalaki hanggang sa sukat na iyon. Hindi ginagamit ang `unlock.png` o `preview-unlock.png` sa tabi ng `colors.toml`. Sa mga Apple Silicon Mac, pinananatili ng screen ng password ng drive ang default na hitsura ng Omarchy anuman ang theme.

### Tunog sa startup

Maaaring bumati sa iyo ang isang theme gamit ang isang tunog kapag nag-log in ka. Magdagdag ng `startup.mp3`, `startup.ogg` o `startup.wav` na humigit-kumulang dalawang segundo sa root ng theme mo; puputulin ang anumang lampas sa dalawa at kalahating segundo. Naka-off ang mga tunog sa startup hanggang sa i-on mo ang mga ito sa ilalim ng _Appearance > Sounds > Startup_, na nagpapatugtog din ng tunog ng kasalukuyang theme para marinig mo ito. Para marinig ito ulit, patakbuhin ang `omarchy theme startup sound play`.

### Mga icon, cursor, isang screensaver at mga font

Maaaring humigit pa sa mga kulay ang isang theme at magdala ng sarili nitong bawat isa sa mga ito. Lumalabas ang mga ito habang naka-on ang theme mo, at bumabalik sa susunod na theme ang pinili mismo ng mga tao:

- Naglalaman ang `icons/` ng mga icon ng app, na nakaayos tulad ng [isang hanay ng mga icon](39-themes.md).
- Naglalaman ang `cursors/` ng mga cursor ng mouse, na nakaayos tulad ng isang hanay ng mga cursor.
- Naglalaman ang `screensaver/` ng isang `screensaver.mp4` na umuulit, o isang `screensaver.frag` shader na iguguhit ng graphics card.
- Naglalaman ang `fonts/` ng mga font para sa bar, mga menu at mga notification. Pumipili ng isa ang `family`, ang pangalan ng font, at ang `file`, ang file nito sa folder: sa ilalim ng `[font]` sa `shell.toml` para sa isang theme na may `colors.toml`, o sa ilalim ng `[shell.font]` para sa isang theme na may `theme.toml`, na naglalaman ng buong theme at pumapalit sa `colors.toml`. Pinananatili ng terminal ang font na pinili ng mga tao, maliban kung may `font` ang isang `theme.toml` sa ilalim ng `[terminal]`.

### Pag-theme sa mga app na hindi saklaw ng Omarchy

Kung gumagamit ka ng isang app na wala sa listahan sa itaas, maaari mong turuan mismo ang Omarchy na i-theme ito gamit ang isang template. Maglagay ng isang file sa `~/.config/omarchy/themed/` na ipinangalan sa config na ginagawa nito kasama ang extension na `.tpl`, at isulat ang config gamit ang `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hanggang `{{ color15 }}`, at ang natitira sa palette bilang mga placeholder. Sa tuwing magpapalit ka ng theme, muling ginagawa ang file gamit ang mga kulay ng theme na iyon.

May isang `alacritty.toml.tpl.sample` na may kumpletong mga komento sa folder na iyon na maaari mong kopyahin. Inililista nito ang bawat variable na maaari mong gamitin, kasama ang mga modifier na `_strip` at `_rgb` para sa mga app na gusto ang kanilang mga kulay nang walang `#` o bilang decimal RGB. Nauuna ang mga template mo kaysa sa sariling template ng Omarchy, kaya maaari mo rin itong gamitin para i-override kung paano kini-theme ang isang built-in na app.

### Pamamahagi ng theme mo

Para ibahagi ang theme mo, ilagay ito sa isang pampublikong git server, tulad ng GitHub. Pagkatapos, mai-install ito ng mga tao gamit ang _Appearance > Theme > Install_ sa menu ng Omarchy (`Super + Space`) gamit ang URL na iyon.

Pangalanan ang repo na `omarchy-[themename]-theme`, at maayos na lalabas ang theme bilang `[themename]` lang sa menu ng pagpili ng theme pagkatapos i-install. Magiging pangalan ng directory ng theme ang `[themename]` na iyon, kaya may mga panuntunan para dito:

- Dapat itong magsimula sa isang titik, isang digit, o isang underscore.
- Maaaring maglaman ang natitirang bahagi ng mga titik, digit, `.`, `_`, `+`, at `-`.
- Gagawing lowercase ang mga malalaking titik para sa iyo.
- Tatanggihan sa oras ng pag-install ang anumang iba pa, tulad ng isang espasyo, isang panipi, o isang karakter na hindi Ingles.

Kaya maayos na nai-install ang `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, at `omarchy-c++-theme`.

Maaari mong idagdag ang theme mo sa [pahina ng mga karagdagang theme](https://omarchy.org/themes/) sa pamamagitan ng pagpapadala ng isang pull request sa [repo ng omarchy-site](https://github.com/omacom-io/omarchy-site).

### Ano ang maaaring lamanin ng isang naka-install na theme

Dapat baguhin ng pag-install ng theme ng ibang tao kung ano ang hitsura ng desktop mo, hindi kailanman kung ano ang pinapatakbo nito. Kaya magkaiba ang pagtrato ng Omarchy sa dalawang uri ng theme:

- **Ang isang theme na ikaw mismo ang nagsulat** sa `~/.config/omarchy/themes` ay maaaring maglaman ng anumang gusto mo. Machine mo ito at file mo ito, at inilalapat ng Omarchy ang lahat nito.
- **Ang isang theme na naka-install mula sa repo ng ibang tao** gamit ang `omarchy theme install` ay pinananatili ang lahat ng kulay, at nawawala ang iilang file na magpapatakbo ng code sa machine mo.

Ano ang tinatanggal mula sa isang naka-install na theme, at bakit:

| File | Bakit ito tinatanggal |
| --- | --- |
| Anumang `.lua` file | Ang `hyprland.lua` ng isang theme ay Lua na pinapatakbo ng compositor mo sa pag-login |
| Ang mga config ng terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Pinapangalanan ng isang config ng terminal ang program na sinisimulan ng terminal mo |
| `vscode.json` | Pinapangalanan nito ang isang VSCode extension na i-install |

Maliban kung may `theme.toml` ang theme, gumagana pa rin ang lahat ng iba pa nang eksakto kung paano ito isinulat ng may-akda ng theme: pinananatili ang `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ang mga background, ang mga preview, at anumang mga icon, cursor, screensaver at font. Ang tinanggal lang ang muling ginagawa mula sa `colors.toml` sa machine mo. Kaya kung namamahagi ka ng isang theme, huwag mo itong buuin sa paligid ng mga file na iyon. Sa halip, ilagay ang parehong mga hitsura sa isang `theme.toml`, at gagana ang mga ito para sa lahat ng mag-i-install nito.

Pinagkakaiba ng Omarchy ang dalawang uri ayon sa kung may sarili itong git repo sa loob ng theme, na siyang iniiwan ng `omarchy theme install` kapag nag-clone ito.

## Isang file para sa buong theme

Maaaring lamanin ng isang `theme.toml` ang lahat: ang mga kulay, kung gaano ka-see-through ang mga terminal, ang layout ng mga window, mga puwang, mga sulok, mga anino, mga animation, mga titlebar at frame ng larawan, ang bar, menu at mga panel, ang mga cursor ng mouse, at ang logo sa About. Maaari rin nitong ayusin ang bar, ang dock at ang mga icon sa desktop, at babalik ang sa iyo kapag lumipat ka sa ibang theme. Pagkatapos, ang mga larawan lang ang katabi nito, at hindi pinapansin ang mga mas lumang file. Maaari rin nitong lamanin ang isang light at isang dark na bersyon ng theme:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Magpalipat-lipat sa pagitan ng mga ito gamit ang `omarchy theme mode light` at `omarchy theme mode dark`. [Nakalista dito ang bawat setting](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
