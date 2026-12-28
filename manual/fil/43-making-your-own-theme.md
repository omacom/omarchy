# Paggawa ng Sarili Mong Theme

Ang theme ay isang folder sa `~/.config/omarchy/themes`. Ang puso nito ay isang file ng mga kulay, ang `colors.toml`, na ginagawa ng Omarchy na tumutugmang mga config para sa bawat app na tinetheme nito. Hangga't nasa loob ng folder na iyon ang theme mo, kasama ito sa menu ng pagpili ng theme.

May tatlong paraan para gumawa ng isa:

- **Gamit ang agent.** Piliin ang _Vibe Studios > Theme_ sa agents panel, buksan ang Theme Studio mula sa app launcher, o patakbuhin ang `omarchy studio theme`, at ilarawan ang isang hitsura, isang mood, o isang lugar. Iginuguhit ng Theme Studio ang theme bilang isang desktop habang ginagawa ito ng agent mo. I-click ang desktop para makita ang menu at mga panel, at i-click ulit para wallpaper lang ang makita, baguhin mo mismo ang anumang kulay o wallpaper, at pindutin ang _Apply theme_ kapag nagustuhan mo na ito. Lagyan ng tsek ang _A full theme_ para makakuha ng isa na may lahat ng maaaring lamanin ng isang theme: light at dark, mga sulok ng window, gaps at borders, animations, see-through na mga terminal, menus, cursors, at logos. Ipinapakita ng _In this theme_ kung ano ang mayroon ang isang theme at idinaragdag kung ano ang kulang nito, kaya maaaring lumago ang isang simpleng theme sa ibang pagkakataon.
- **Mano-mano.** Kopyahin ang isa sa mga umiiral na theme bilang base (tingnan sa `/usr/share/omarchy/themes`), pagkatapos ay baguhin ayon sa ikasisiya mo.
- **Gamit ang Aether.** Hinahayaan ka ng kasamang Aether application na gumawa ng bagong theme gamit ang isang kaaya-ayang GUI para paglaruan ang mga kulay at maghanap ng mga background. Simulan ito mula sa apps grid gamit ang `Super + Alt + Space`.

### Ano ang tinetheme ng colors.toml

Ang pangunahing file na kailangan mong baguhin ay `colors.toml`. Tinutukoy nito ang set ng kulay na ginagamit para bumuo ng mga configuration para sa:

- Ang buong Omarchy shell (top bar, menu, notifications, OSD, at lock screen) at Hyprland
- Ang terminal (Foot/Alacritty/Ghostty/Kitty) at btop
- Chrome at iba pang Chromium browsers
- Neovim, Helix, VSCode, at Obsidian
- Mga Qt app, mga app icon, ang input method, at ang screen-share picker
- Ang backlight ng keyboard
- Ilang AI tools (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode na light

Kung gumagawa ka ng theme na light mode, itakda ang `mode = "light"` sa itaas ng `colors.toml` mo. Pagkatapos ay awtomatiko itong ipapares sa light mode para sa lahat ng app. (Gumagana rin ang paglalagay ng walang lamang file na tinatawag na `light.mode` sa root ng theme mo.)

### Mga screen sa boot at login

Iginuguhit ng screen na humihingi ng password ng drive sa boot, at ng login screen, ang logo ng Omarchy sa `accent` na kulay ng theme mo sa `background` nito, na ang password field ay nasa `foreground` nito at `red` para sa maling password. Wala nang karagdagang kailangang isama para sa kanila, pero maaaring magkaroon ang isang theme ng: pumapalit ang isang `splash/unlock.png` sa lugar ng logo, at ang isang `splash/shutdown.png` sa icon ng shutdown screen. Iguhit ang mga ito bilang pixel art na hanggang 320 by 200 pixels at 16 na kulay. Pinaliliit ang mas malalaki sa sukat na iyon. Hindi ginagamit ang isang `unlock.png` o `preview-unlock.png` sa tabi ng `colors.toml`. Sa mga Apple Silicon Mac, nananatili ang default na hitsura ng Omarchy sa screen ng password ng drive anuman ang theme.

### Tunog sa startup

Maaaring batiin ka ng isang theme ng isang tunog kapag nag-log in ka. Magdagdag ng isang `startup.mp3`, `startup.ogg` o `startup.wav` na mga dalawang segundo sa root ng theme mo; pinuputol ang anumang lampas sa dalawa at kalahating segundo. Naka-off ang mga startup sound hanggang i-on mo ang mga ito sa ilalim ng _Appearance > Sounds > Startup_, na pinapatugtog din ang tunog ng kasalukuyang theme para marinig mo ito. Para marinig itong muli, patakbuhin ang `omarchy theme startup sound play`.

### Mga icon, cursor, screensaver at font

Maaaring lumampas ang isang theme sa mga kulay at magdala ng sarili nitong bawat isa sa mga ito. Lumalabas ang mga ito habang naka-on ang theme mo, at bumabalik ang napili mismo ng mga tao kapag dumating ang susunod na theme:

- Nasa `icons/` ang mga app icon, nakaayos tulad ng [isang icon set](39-themes.md).
- Nasa `cursors/` ang mga mouse cursor, nakaayos tulad ng isang cursor set.
- Nasa `screensaver/` ang isang `screensaver.mp4` na umuulit, o isang `screensaver.frag` shader na iguguhit ng graphics card.
- Nasa `fonts/` ang mga font para sa bar, menus at notifications. Pinipili ng `family`, ang pangalan ng font, at ng `file`, ang file nito sa folder, ang isa: sa ilalim ng `[font]` sa `shell.toml` para sa isang theme na may `colors.toml`, o sa ilalim ng `[shell.font]` para sa isang may `theme.toml`, na naglalaman ng buong theme at pumapalit sa lugar ng `colors.toml`. Pinananatili ng terminal ang font na pinili ng mga tao, maliban kung may `font` ang isang `theme.toml` sa ilalim ng `[terminal]`.

### Pag-theme sa mga app na hindi saklaw ng Omarchy

Kung gumagamit ka ng app na wala sa listahan sa itaas, maaari mong turuan ang Omarchy na i-theme ito nang sarili mo gamit ang isang template. Maglagay ng file sa `~/.config/omarchy/themed/` na ipinangalan sa config na binubuo nito kasama ang `.tpl` extension, at isulat ang config gamit ang `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hanggang `{{ color15 }}`, at ang natitira pang palette bilang mga placeholder. Sa tuwing nagpapalit ka ng theme, muling binubuo ang file gamit ang mga kulay ng theme na iyon.

May isang ganap na may komentong `alacritty.toml.tpl.sample` sa folder na iyon na maaari mong kopyahin. Inililista nito ang bawat variable na maaari mong gamitin, kasama ang mga `_strip` at `_rgb` modifier para sa mga app na gusto ang kanilang mga kulay nang walang `#` o bilang decimal RGB. Nauuna ang mga template mo kaysa sa sariling mga template ng Omarchy, kaya maaari mo ring gamitin ito para i-override kung paano tinetheme ang isang built-in na app.

### Pamamahagi ng theme mo

Para ibahagi ang theme mo, ilagay ito sa isang public git server, tulad ng GitHub. Pagkatapos ay mai-install ito ng mga tao gamit ang _Appearance > Theme > Install_ sa Omarchy menu (`Super + Space`) gamit ang URL na iyon.

Pangalanan ang repo na `omarchy-[themename]-theme`, at maayos na lalabas ang theme bilang `[themename]` lang sa menu ng pagpili ng theme pagkatapos ng installation. Nagiging pangalan ng directory ng theme ang `[themename]` na iyon, kaya may mga patakaran para dito:

- Dapat itong magsimula sa isang letra, isang digit, o isang underscore.
- Maaaring maglaman ang natitira ng mga letra, digit, `.`, `_`, `+`, at `-`.
- Ginagawang lowercase para sa iyo ang mga capital.
- Tinatanggihan sa oras ng install ang anumang iba pa, tulad ng space, quote, o karakter na hindi English.

Kaya maayos na nai-install ang `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, at `omarchy-c++-theme`.

Maaari mong idagdag ang theme mo sa [pahina ng mga karagdagang theme](https://omarchy.org/themes/) sa pamamagitan ng pagpapadala ng pull request sa [repo ng omarchy-site](https://github.com/omacom-io/omarchy-site).

### Ano ang maaaring lamanin ng isang naka-install na theme

Dapat baguhin ng pag-install ng theme ng ibang tao kung ano ang hitsura ng desktop mo, hindi kailanman kung ano ang pinapatakbo nito. Kaya magkaiba ang pagtrato ng Omarchy sa dalawang uri ng theme:

- **Ang isang theme na ikaw mismo ang sumulat** sa `~/.config/omarchy/themes` ay maaaring maglaman ng anumang gusto mo. Makina mo ito at file mo ito, at inilalapat ng Omarchy ang lahat nito.
- **Ang isang theme na naka-install mula sa repo ng ibang tao** gamit ang `omarchy theme install` ay pinananatili ang lahat ng tungkol sa kulay, at nawawala ang iilang file na magpapatakbo ng code sa makina mo.

Ano ang tinatanggal mula sa isang naka-install na theme, at bakit:

| File | Bakit ito tinatanggal |
| --- | --- |
| Anumang `.lua` file | Ang `hyprland.lua` ng isang theme ay Lua na pinapatakbo ng compositor mo sa login |
| Ang mga terminal config (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Pinangalanan ng isang terminal config ang program na sinisimulan ng terminal mo |
| `vscode.json` | Pinangalanan nito ang isang VSCode extension na i-install |

Maliban kung may `theme.toml` ang theme, gumagana pa rin ang lahat ng iba pa nang eksakto tulad ng isinulat ng may-akda ng theme: pinananatili ang `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ang mga background, ang mga preview, at anumang mga icon, cursor, screensaver at font. Ang tinanggal lang ang muling binubuo mula sa `colors.toml` sa makina mo. Kaya kung namamahagi ka ng theme, huwag mo itong itayo sa paligid ng mga file na iyon. Ilagay ang parehong hitsura sa isang `theme.toml` sa halip, at gagana ang mga ito para sa lahat ng mag-i-install nito.

Nakikilala ng Omarchy ang dalawang uri sa pamamagitan ng kung may sarili itong git repo sa loob ang theme, na siyang iniiwan ng `omarchy theme install` kapag nag-clone ito.

## Isang file para sa buong theme

Maaaring maglaman ang isang `theme.toml` ng lahat: ang mga kulay, kung gaano ka-see-through ang mga terminal, ang layout ng mga window, gaps, corners, shadows, animations, titlebars at picture frames, ang bar, menu at panels, ang mga mouse cursor, at ang logo sa About. Pagkatapos ay ang mga larawan lang ang nasa tabi nito, at hindi pinapansin ang mas lumang mga file. Maaari rin itong maglaman ng light at dark na bersyon ng theme:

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
