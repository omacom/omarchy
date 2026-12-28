# Paggawa ng Sarili Mong Theme

Ang theme ay isang folder sa `~/.config/omarchy/themes`. Ang puso nito ay isang file ng mga kulay, ang `colors.toml`, na ginagawa ng Omarchy na katugmang mga config para sa bawat app na tinite-theme nito. Hangga't nasa loob ng folder na iyon ang theme mo, kasama ito sa menu ng pagpili ng theme.

May tatlong paraan para gumawa nito:

- **Gamit ang isang agent.** Piliin ang _Vibe Studios > Theme_ sa panel ng mga agent, buksan ang Theme Studio mula sa app launcher, o patakbuhin ang `omarchy studio theme`, at ilarawan ang isang hitsura, isang mood, o isang lugar. Iginuguhit ng Theme Studio ang theme bilang isang desktop habang ginagawa ito ng agent mo. I-click ang desktop para makita ang menu at mga panel, at i-click ulit para makita lang ang wallpaper, baguhin mo mismo ang anumang kulay o wallpaper, at pindutin ang _Apply theme_ kapag nagustuhan mo na ito. Lagyan ng tsek ang _A full theme_ para makakuha ng isang theme na may lahat ng maaaring lamanin ng isang theme: light at dark, mga sulok ng window, mga gap at border, mga animation, mga see-through na terminal, mga menu, mga cursor, at mga logo. Ipinapakita ng _In this theme_ kung ano ang mayroon ang isang theme at idinaragdag nito kung ano ang kulang nito, kaya maaaring lumago ang isang simpleng theme sa kalaunan.
- **Sa pamamagitan ng kamay.** Kopyahin ang isa sa mga umiiral nang theme bilang base (tumingin sa `/usr/share/omarchy/themes`), pagkatapos ay baguhin ayon sa gusto mo.
- **Gamit ang Aether.** Hinahayaan ka ng kasamang Aether application na gumawa ng bagong theme gamit ang isang magandang GUI para paglaruan ang mga kulay at maghanap ng mga background. Simulan ito mula sa apps grid sa `Super + Alt + Space`.

### Ano ang tinite-theme ng colors.toml

Ang pangunahing file na kailangan mong baguhin ay ang `colors.toml`. Tinutukoy nito ang set ng kulay na ginagamit para makabuo ng mga configuration para sa:

- Ang buong Omarchy shell (top bar, menu, mga notification, OSD, at lock screen) at Hyprland
- Ang terminal (Foot/Alacritty/Ghostty/Kitty) at btop
- Chrome at iba pang Chromium browser
- Neovim, Helix, VSCode, at Obsidian
- Mga Qt app, mga icon ng app, ang input method, at ang screen-share picker
- Ang backlight ng keyboard
- Ilang AI tool (Claude, Pi, Hermes, T3 Code, Herdr)

### Light mode

Kung gumagawa ka ng light mode theme, itakda ang `mode = "light"` sa itaas ng `colors.toml` mo. Pagkatapos ay awtomatiko itong ipapares sa light mode para sa lahat ng app. (Gumagana rin ang paglalagay ng walang laman na file na tinatawag na `light.mode` sa root ng theme mo.)

### Mga screen sa boot at login

Ang screen na humihingi ng password ng drive sa boot, at ang login screen, ay iginuguhit ang logo ng Omarchy sa `accent` na kulay ng theme mo sa `background` nito, na nasa `foreground` ang password field at `red` para sa maling password. Walang dagdag na kailangang isama para sa kanila, pero maaari ang isang theme: pumapalit ang isang `splash/unlock.png` sa lugar ng logo, at ang isang `splash/shutdown.png` sa icon ng shutdown screen. Iguhit ang mga ito bilang pixel art na hanggang 320 by 200 pixels at 16 na kulay. Paliitin sa ganoon ang mas malalaki. Hindi ginagamit ang isang `unlock.png` o `preview-unlock.png` sa tabi ng `colors.toml`. Sa mga Apple Silicon Mac, pinapanatili ng screen ng password ng drive ang default na hitsura ng Omarchy anuman ang theme.

### Tunog sa startup

Maaari kang salubungin ng isang theme ng isang tunog kapag nag-log in ka. Magdagdag ng isang `startup.mp3`, `startup.ogg` o `startup.wav` na humigit-kumulang dalawang segundo sa root ng theme mo; puputulin ang anumang lampas sa dalawa at kalahating segundo. Naka-off ang mga tunog sa startup hanggang i-on mo ang mga ito sa ilalim ng _Appearance > Sounds > Startup_, na tumutugtog din sa tunog ng kasalukuyang theme para marinig mo ito. Para marinig ito ulit, patakbuhin ang `omarchy theme startup sound play`.

### Mga icon, cursor, isang screensaver at mga font

Maaaring lumampas ang isang theme sa mga kulay at magdala ng sarili nitong bawat isa. Lumalabas ang mga ito habang naka-on ang theme mo, at bumabalik ang pinili mismo ng mga tao kasama ng susunod:

- Naglalaman ang `icons/` ng mga icon ng app, na inayos tulad ng [isang set ng icon](39-themes.md).
- Naglalaman ang `cursors/` ng mga cursor ng mouse, na inayos tulad ng isang set ng cursor.
- Naglalaman ang `screensaver/` ng isang `screensaver.mp4` na umuulit, o isang `screensaver.frag` shader para iguhit ng graphics card.
- Naglalaman ang `fonts/` ng mga font para sa bar, mga menu at mga notification. Ang `family`, ang pangalan ng font, at `file`, ang file nito sa folder, ang pumipili ng isa: sa ilalim ng `[font]` sa `shell.toml` para sa isang theme na may `colors.toml`, o sa ilalim ng `[shell.font]` para sa isang theme na may `theme.toml`, na naglalaman ng buong theme at pumapalit sa `colors.toml`. Pinapanatili ng terminal ang font na pinili ng mga tao.

### Pag-theme sa mga app na hindi sakop ng Omarchy

Kung gumagamit ka ng isang app na wala sa listahan sa itaas, maaari mong turuan ang Omarchy na i-theme ito mismo gamit ang isang template. Maglagay ng isang file sa `~/.config/omarchy/themed/` na pinangalanan ayon sa config na nabubuo nito plus isang `.tpl` extension, at isulat ang config gamit ang `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hanggang `{{ color15 }}`, at ang natitirang palette bilang mga placeholder. Tuwing magpapalit ka ng theme, muling nabubuo ang file gamit ang mga kulay ng theme na iyon.

May isang `alacritty.toml.tpl.sample` na may kumpletong mga komento sa folder na iyon na maaari mong kopyahin. Inililista nito ang bawat variable na magagamit mo, plus ang mga modifier na `_strip` at `_rgb` para sa mga app na gusto ang kanilang mga kulay nang walang `#` o bilang decimal RGB. Nauuna ang mga template mo kaysa sa sarili ng Omarchy, kaya magagamit mo rin ito para i-override kung paano tinite-theme ang isang built-in na app.

### Pamamahagi ng theme mo

Para ibahagi ang theme mo, ilagay ito sa isang public na git server, tulad ng GitHub. Pagkatapos ay mai-install ito ng mga tao gamit ang _Appearance > Theme > Install_ sa menu ng Omarchy (`Super + Space`) gamit ang URL na iyon.

Pangalanan ang repo na `omarchy-[themename]-theme`, at ipapakita nang tama ang theme bilang `[themename]` lang sa menu ng pagpili ng theme pagkatapos ng installation. Ang `[themename]` na iyon ang magiging pangalan ng directory ng theme, kaya may mga patakaran para dito:

- Dapat itong magsimula sa isang letra, isang digit, o isang underscore.
- Maaaring maglaman ang natitira ng mga letra, digit, `.`, `_`, `+`, at `-`.
- Gagawing lowercase ang mga capital para sa iyo.
- Ang anumang iba pa, tulad ng isang space, isang quote, o isang character na hindi English, ay tatanggihan sa oras ng pag-install.

Kaya maayos na nai-install ang `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, at `omarchy-c++-theme`.

Maaari mong idagdag ang theme mo sa [pahina ng mga extra theme](https://omarchy.org/themes/) sa pamamagitan ng pagpapadala ng isang pull request sa [repo ng omarchy-site](https://github.com/omacom-io/omarchy-site).

### Ano ang maaaring lamanin ng isang naka-install na theme

Ang pag-install ng theme ng iba ay dapat magbago kung ano ang hitsura ng desktop mo, hindi kung ano ang pinapatakbo nito. Kaya magkaiba ang pagtrato ng Omarchy sa dalawang uri ng theme:

- **Isang theme na ikaw mismo ang sumulat** sa `~/.config/omarchy/themes` ay maaaring maglaman ng anumang gusto mo. Makina mo ito at file mo, at inilalapat ng Omarchy ang lahat nito.
- **Isang theme na naka-install mula sa repo ng iba** gamit ang `omarchy theme install` ay pinapanatili ang lahat ng kulay, at nawawala ang iilang file na magpapatakbo ng code sa makina mo.

Ano ang tinatanggal mula sa isang naka-install na theme, at bakit:

| File | Bakit ito tinatanggal |
| --- | --- |
| Anumang `.lua` file | Ang `hyprland.lua` ng isang theme ay Lua na pinapatakbo ng compositor mo sa login |
| Ang mga config ng terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Pinapangalanan ng isang config ng terminal ang program na sinisimulan ng terminal mo |
| `vscode.json` | Pinapangalanan nito ang isang VSCode extension na i-install |

Maliban kung may `theme.toml` ang theme, gumagana pa rin ang lahat ng iba pa nang eksakto kung paano ito isinulat ng may-akda ng theme: pinapanatili ang `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ang mga background, ang mga preview, at anumang mga icon, cursor, screensaver at font. Ang tinanggal lang ang muling nabubuo mula sa `colors.toml` sa makina mo. Kaya kung namamahagi ka ng isang theme, huwag itong itayo sa mga file na iyon. Ilagay ang parehong mga hitsura sa isang `theme.toml` sa halip, at gagana ang mga ito para sa lahat ng mag-i-install nito.

Nakikilala ng Omarchy ang dalawang uri sa pamamagitan ng kung may sariling git repo sa loob nito ang theme, na siyang iniiwan ng `omarchy theme install` kapag nag-clone ito.

## Isang file para sa buong theme

Maaaring hawakan ng isang `theme.toml` ang lahat: ang mga kulay, kung gaano ka-see-through ang mga terminal, ang layout ng mga window, mga gap, sulok, shadow, animation, titlebar at picture frame, ang bar, menu at mga panel, ang mga cursor ng mouse, at ang logo sa About. Pagkatapos ay ang mga larawan lang ang nasa tabi nito, at binabalewala ang mga mas lumang file. Maaari rin nitong hawakan ang isang light at isang dark na bersyon ng theme:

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

Magpalit sa pagitan ng mga ito gamit ang `omarchy theme mode light` at `omarchy theme mode dark`. [Nakalista dito ang bawat setting](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
