# Paggawa ng Sarili Mong Tema

Ang tema ay isang folder sa `~/.config/omarchy/themes`. Ang puso nito ay isang file ng mga kulay, `colors.toml`, na ginagawang magkatugmang mga config ng Omarchy para sa bawat app na tinithema nito. Hangga't nasa loob ng folder na iyon ang tema mo, kasama ito sa menu ng pagpili ng tema.

May tatlong paraan upang gumawa ng isa:

- **Gamit ang isang agent.** Piliin ang _Vibe Studios > Tema_ sa panel ng mga agent, buksan ang Theme Studio mula sa app launcher, o patakbuhin ang `omarchy studio theme`, at ilarawan ang isang hitsura, isang mood, o isang lugar. Iginuguhit ng Theme Studio ang tema bilang isang desktop habang ginagawa ito ng agent mo. I-click ang desktop upang makita ang menu at mga panel, at i-click itong muli upang makita lamang ang wallpaper, baguhin mismo ang anumang kulay o wallpaper, at pindutin ang _I-apply ang tema_ kapag nagustuhan mo na ito. Lagyan ng tsek ang _Isang buong tema_ upang makakuha ng isang temang may lahat ng maaaring lamanin ng isang tema: maliwanag at madilim, mga sulok ng window, mga puwang at border, mga animation, mga terminal na see-through, mga menu, mga cursor, at mga logo. Ipinapakita ng _Sa temang ito_ kung ano ang mayroon ang isang tema at idinaragdag kung ano ang kulang nito, kaya maaaring lumago sa ibang pagkakataon ang isang simpleng tema.
- **Manu-mano.** Kopyahin ang isa sa mga umiiral na tema bilang batayan (tingnan sa `/usr/share/omarchy/themes`), pagkatapos ay baguhin ito ayon sa gusto mo.
- **Gamit ang Aether.** Hinahayaan ka ng kasamang Aether application na gumawa ng bagong tema gamit ang isang kaaya-ayang GUI upang paglaruan ang mga kulay at maghanap ng mga background. Simulan ito mula sa grid ng mga app sa `Super + Alt + Space`.

### Ano ang tinithema ng colors.toml

Ang pangunahing file na kailangan mong baguhin ay `colors.toml`. Tinutukoy nito ang set ng mga kulay na ginagamit upang bumuo ng mga configuration para sa:

- Ang buong Omarchy shell (bar sa itaas, menu, mga notification, OSD, at lock screen) at Hyprland
- Ang terminal (Foot/Alacritty/Ghostty/Kitty) at btop
- Chrome at iba pang mga Chromium browser
- Neovim, Helix, VSCode, at Obsidian
- Mga Qt app, mga icon ng app, paraan ng pag-input, at tagapili ng pagbabahagi ng screen
- Ang backlight ng keyboard
- Ilang AI tool (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode na maliwanag

Kung gumagawa ka ng temang may mode na maliwanag, itakda ang `mode = "light"` sa itaas ng `colors.toml` mo. Pagkatapos ay awtomatiko itong ipapares sa light mode para sa lahat ng app. (Gumagana rin ang paglalagay ng walang lamang file na tinatawag na `light.mode` sa root ng tema mo.)

### Mga screen sa boot at pag-login

Iginuguhit ng screen na humihingi ng password ng drive sa boot, at ng login screen, ang logo ng Omarchy sa kulay na `accent` ng tema mo sa `background` nito, na ang field ng password ay nasa `foreground` nito at `red` para sa maling password. Wala nang dagdag na kailangang isama para sa mga ito, ngunit maaari ang isang tema: pumapalit sa logo ang isang `splash/unlock.png`, at sa icon ng shutdown screen ang isang `splash/shutdown.png`. Iguhit ang mga ito bilang pixel art na hanggang 320 por 200 pixel at 16 na kulay. Paliitin sa ganoon ang mas malalaki. Hindi ginagamit ang isang `unlock.png` o `preview-unlock.png` sa tabi ng `colors.toml`. Sa mga Apple Silicon Mac, nananatili ang default na hitsura ng Omarchy sa screen ng password ng drive anuman ang tema.

### Tunog sa pagsisimula

Maaaring salubungin ka ng isang tema ng isang tunog kapag nag-log in ka. Magdagdag ng `startup.mp3`, `startup.ogg` o `startup.wav` na mga dalawang segundo ang haba sa root ng tema mo; puputulin ang anumang lampas sa dalawa at kalahating segundo. Naka-off ang mga tunog sa pagsisimula hanggang i-on mo ang mga ito sa ilalim ng _Hitsura > Mga Tunog > Pagsisimula_, na nagpapatugtog din ng tunog ng kasalukuyang tema para marinig mo ito. Upang marinig itong muli, patakbuhin ang `omarchy theme startup sound play`.

### Mga icon, cursor, screensaver at mga font

Maaaring lumampas sa mga kulay ang isang tema at magdala ng sarili nitong bawat isa. Lumalabas ang mga ito habang naka-on ang tema mo, at bumabalik sa susunod na tema ang anumang pinili mismo ng mga tao:

- Naglalaman ang `icons/` ng mga icon ng app, na inayos tulad ng [isang set ng mga icon](39-themes.md).
- Naglalaman ang `cursors/` ng mga cursor ng mouse, na inayos tulad ng isang set ng cursor.
- Naglalaman ang `screensaver/` ng isang `screensaver.mp4` na umuulit, o isang `screensaver.frag` shader na iguguhit ng graphics card.
- Naglalaman ang `fonts/` ng mga font para sa bar, mga menu at mga notification. Pumipili ng isa ang `family`, ang pangalan ng font, at `file`, ang file nito sa folder: sa ilalim ng `[font]` sa `shell.toml` para sa isang temang may `colors.toml`, o sa ilalim ng `[shell.font]` para sa isang may `theme.toml`, na naglalaman ng buong tema at pumapalit sa `colors.toml`. Pinananatili ng terminal ang font na pinili ng mga tao.

### Pagthema sa mga app na hindi saklaw ng Omarchy

Kung gumagamit ka ng app na wala sa listahan sa itaas, maaari mong turuan mismo ang Omarchy na ithema ito gamit ang isang template. Maglagay ng file sa `~/.config/omarchy/themed/` na ipinangalan sa config na binubuo nito kasama ang extension na `.tpl`, at isulat ang config gamit ang `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hanggang `{{ color15 }}`, at ang natitirang bahagi ng palette bilang mga placeholder. Sa bawat paglipat mo ng tema, muling binubuo ang file gamit ang mga kulay ng temang iyon.

May isang `alacritty.toml.tpl.sample` na may buong mga komento sa folder na iyon na maaari mong kopyahin. Inililista nito ang bawat variable na maaari mong gamitin, kasama ang mga modifier na `_strip` at `_rgb` para sa mga app na gusto ang kanilang mga kulay nang walang `#` o bilang decimal RGB. Inuuna ang mga template mo kaysa sa sarili ng Omarchy, kaya magagamit mo rin ito upang i-override kung paano tinithema ang isang built-in na app.

### Pamamahagi ng tema mo

Upang ibahagi ang tema mo, ilagay ito sa isang pampublikong git server, tulad ng GitHub. Pagkatapos ay mai-install ito ng mga tao gamit ang _Hitsura > Tema > I-install_ sa menu ng Omarchy (`Super + Space`) gamit ang URL na iyon.

Pangalanan ang repo na `omarchy-[themename]-theme`, at lalabas nang tama ang tema bilang `[themename]` lamang sa menu ng pagpili ng tema pagkatapos ng pag-install. Nagiging pangalan ng directory ng tema ang `[themename]` na iyon, kaya may mga patakaran para dito:

- Dapat itong magsimula sa isang titik, isang digit, o isang underscore.
- Maaaring maglaman ang natitirang bahagi ng mga titik, digit, `.`, `_`, `+`, at `-`.
- Ginagawang maliliit na titik ang mga malalaking titik para sa iyo.
- Tinatanggihan sa oras ng pag-install ang anumang iba pa, tulad ng espasyo, panipi, o karakter na hindi Ingles.

Kaya maayos na nai-install ang `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, at `omarchy-c++-theme`.

Maaari mong ipadagdag ang tema mo sa [pahina ng mga karagdagang tema](https://omarchy.org/themes/) sa pamamagitan ng pagpapadala ng pull request sa [repo ng omarchy-site](https://github.com/omacom-io/omarchy-site).

### Ano ang maaaring laman ng isang naka-install na tema

Dapat baguhin ng pag-install ng tema ng ibang tao kung ano ang hitsura ng desktop mo, hindi kung ano ang pinapatakbo nito. Kaya magkaiba ang pagtrato ng Omarchy sa dalawang uri ng tema:

- **Ang temang ikaw mismo ang sumulat** sa `~/.config/omarchy/themes` ay maaaring maglaman ng anumang gusto mo. Makina mo ito at file mo ito, at inilalapat ng Omarchy ang lahat nito.
- **Ang temang na-install mula sa repo ng ibang tao** gamit ang `omarchy theme install` ay pinananatili ang lahat ng tungkol sa kulay, at nawawala ang iilang file na magpapatakbo ng code sa makina mo.

Ano ang tinatanggal mula sa isang naka-install na tema, at kung bakit:

| File | Bakit ito tinatanggal |
| --- | --- |
| Anumang `.lua` file | Ang `hyprland.lua` ng isang tema ay Lua na pinapatakbo ng compositor mo sa pag-login |
| Ang mga config ng terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Pinangalanan ng isang config ng terminal ang programang sinisimulan ng terminal mo |
| `vscode.json` | Pinangalanan nito ang isang VSCode extension na i-install |

Maliban kung may `theme.toml` ang tema, gumagana pa rin nang eksakto ang lahat ng iba pa tulad ng isinulat ito ng may-akda ng tema: pinananatili ang `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, mga background, mga preview, at anumang mga icon, cursor, screensaver at mga font. Ang tinanggal lamang ang muling binubuo mula sa `colors.toml` sa makina mo. Kaya kung namamahagi ka ng tema, huwag itong itayo sa paligid ng mga file na iyon. Ilagay sa halip ang parehong mga hitsura sa isang `theme.toml`, at gagana ang mga ito para sa lahat ng mag-i-install nito.

Nakikilala ng Omarchy ang dalawang uri sa pamamagitan ng kung may sariling git repo ang tema sa loob nito, na siyang iniiwan ng `omarchy theme install` kapag nag-clone ito.

## Isang file para sa buong tema

Maaaring lamanin ng isang `theme.toml` ang lahat: ang mga kulay, kung gaano kaaninag ang mga terminal, ang layout ng mga window, mga puwang, mga sulok, mga anino at mga animation, ang bar, menu at mga panel, mga cursor ng mouse, at ang logo sa About. Pagkatapos ay ang mga larawan na lamang ang nasa tabi nito, at binabalewala ang mas lumang mga file. Maaari rin itong maglaman ng bersyong maliwanag at madilim ng tema:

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

Magpalipat-lipat sa pagitan ng mga ito gamit ang `omarchy theme mode light` at `omarchy theme mode dark`. [Nakalista rito ang bawat setting](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
