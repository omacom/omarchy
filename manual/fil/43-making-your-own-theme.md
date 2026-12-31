# Paggawa ng Sariling Theme Mo

Ang theme ay isang folder sa `~/.config/omarchy/themes`. Ang puso nito ay isang file ng mga kulay, ang `colors.toml`, na ginagawang magkakatugmang config ng Omarchy para sa bawat app na kini-theme nito. Hangga't nasa loob ng folder na iyon ang theme mo, kasama ito sa menu ng pagpili ng theme.

Tatlong paraan ang paggawa nito:

- **Gamit ang isang agent.** Piliin ang _Vibe Studios > Theme_ sa panel ng mga agent, buksan ang Theme Studio mula sa app launcher, o patakbuhin ang `omarchy studio theme`, at ilarawan ang isang hitsura, isang mood, o isang lugar. Iginuguhit ng Theme Studio ang theme bilang isang desktop habang ginagawa ito ng agent mo. I-click ang desktop para makita ang menu at mga panel, at i-click ulit para makita lang ang wallpaper, baguhin mo mismo ang anumang kulay o wallpaper, at pindutin ang _Apply theme_ kapag nagustuhan mo na ito. Lagyan ng tsek ang _A full theme_ para makakuha ng isang theme na may lahat ng maaaring lamanin ng isang theme: light at dark, mga sulok ng window, mga gap at border, mga animation, mga see-through na terminal, mga menu, mga cursor, at mga logo. Ipinapakita ng _In this theme_ kung ano ang mayroon ang isang theme at idinaragdag nito kung ano ang kulang, kaya maaaring lumaki ang isang simpleng theme sa kalaunan.
- **Gamit ang kamay.** Kopyahin ang isa sa mga umiiral na theme bilang base (tingnan sa `/usr/share/omarchy/themes`), pagkatapos ay baguhin ito ayon sa gusto mo.
- **Gamit ang Aether.** Hinahayaan ka ng kasamang Aether application na gumawa ng bagong theme gamit ang isang magandang GUI para paglaruan ang mga kulay at maghanap ng mga background. Simulan ito mula sa grid ng mga app sa `Super + Alt + Space`.

### Ano ang kini-theme ng colors.toml

Ang pangunahing file na kailangan mong baguhin ay ang `colors.toml`. Tinutukoy nito ang set ng kulay na ginagamit para bumuo ng mga configuration para sa:

- Ang buong Omarchy shell (top bar, menu, mga notification, OSD, at lock screen) at Hyprland
- Ang terminal (Foot/Alacritty/Ghostty/Kitty) at btop
- Chrome at iba pang Chromium browser
- Neovim, Helix, VSCode, at Obsidian
- Mga Qt app, ang mga icon ng app, ang input method, at ang screen-share picker
- Ang backlight ng keyboard
- Ilang AI tool (Claude, Pi, Hermes, T3 Code, Herdr)

### Light mode

Kung gumagawa ka ng light mode theme, itakda ang `mode = "light"` sa itaas ng `colors.toml` mo. Pagkatapos ay awtomatiko itong ipapares sa light mode para sa lahat ng app. (Gumagana rin ang paglalagay ng isang walang laman na file na tinatawag na `light.mode` sa root ng theme mo.)

### Mga screen sa boot at login

Ang screen na humihingi ng password ng drive sa boot, at ang login screen, ay iginuguhit ang Omarchy logo sa `accent` na kulay ng theme mo sa `background` nito, na ang field ng password ay nasa `foreground` nito at `red` para sa maling password. Wala nang karagdagang kailangang isama para sa mga ito, pero maaari ang isang theme: ang isang `splash/unlock.png` ang pumapalit sa logo, at ang isang `splash/shutdown.png` ang pumapalit sa icon ng shutdown screen. Ang maliliit na larawan na hanggang 320 by 200 pixels ay itinuturing na pixel art at pinalalaki sa buong hakbang; ang mas malalaking larawan ay maayos na nire-render sa buong resolution (hanggang 1920 by 1200 para sa unlock at 960 by 540 para sa shutdown). Para gumalaw ang isa, idagdag ang mga susunod nitong frame sa tabi nito bilang `unlock-2.png`, `unlock-3.png` at iba pa (o `shutdown-2.png`), hanggang 16 na magkakapareho ang laki: tumutugtog ang unlock picture habang ina-unlock ang drive, at ang shutdown picture hanggang sa mamatay ang machine. Ang isang `unlock.png` o `preview-unlock.png` sa tabi ng `colors.toml` ay hindi ginagamit. Sa mga Apple Silicon Mac, pinapanatili ng screen ng password ng drive ang default na hitsura ng Omarchy anuman ang theme.

### Tunog sa startup

Maaaring salubungin ka ng isang theme ng isang tunog kapag nag-log in ka. Magdagdag ng isang `startup.mp3`, `startup.ogg` o `startup.wav` na humigit-kumulang dalawang segundo sa root ng theme mo; anumang lagpas sa dalawa at kalahating segundo ay pinuputol. Naka-off ang mga startup sound hanggang sa i-on mo ang mga ito sa ilalim ng _Appearance > Sounds > Startup_, na tumutugtog din sa tunog ng kasalukuyang theme para marinig mo ito. Para marinig ito ulit, patakbuhin ang `omarchy theme startup sound play`.

### Mga icon, cursor, isang screensaver at mga font

Maaaring lumampas ang isang theme sa mga kulay at magdala ng sarili nitong bawat isa sa mga ito. Lumalabas ang mga ito habang naka-on ang theme mo, at kung ano ang pinili ng mga tao mismo ay bumabalik sa susunod na theme:

- Nasa `icons/` ang mga icon ng app, na nakaayos tulad ng [isang icon set](39-themes.md). Para gumamit ng isang set na mayroon na ang Omarchy, pangalanan ito sa `theme.toml` sa halip: `name = "Cutout"` sa ilalim ng `[icons]`.
- Nasa `cursors/` ang mga cursor ng mouse, na nakaayos tulad ng isang cursor set.
- Nasa `screensaver/` ang isang `screensaver.mp4` na naglu-loop, o isang `screensaver.frag` shader na iguguhit ng graphics card.
- Nasa `fonts/` ang mga font para sa bar, mga menu at mga notification. Ang `family`, ang pangalan ng font, at ang `file`, ang file nito sa folder, ang pumipili ng isa: sa ilalim ng `[font]` sa `shell.toml` para sa isang theme na may `colors.toml`, o sa ilalim ng `[shell.font]` para sa isang theme na may `theme.toml`, na naglalaman ng buong theme at pumapalit sa `colors.toml`. Pinapanatili ng terminal ang font na pinili ng mga tao, maliban kung ang isang `theme.toml` ay may isang `font` sa ilalim ng `[terminal]`.

### Pag-theme sa mga app na hindi saklaw ng Omarchy

Kung gumagamit ka ng isang app na wala sa listahan sa itaas, maaari mong turuan ang Omarchy na i-theme ito mismo gamit ang isang template. Maglagay ng isang file sa `~/.config/omarchy/themed/` na pinangalanan ayon sa config na binubuo nito plus isang `.tpl` extension, at isulat ang config gamit ang `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hanggang `{{ color15 }}`, at ang natitira sa palette bilang mga placeholder. Sa tuwing nagpapalit ka ng theme, muling binubuo ang file gamit ang mga kulay ng theme na iyon.

May isang ganap na may komentong `alacritty.toml.tpl.sample` sa folder na iyon na maaari mong kopyahin. Inililista nito ang bawat variable na maaari mong gamitin, plus ang mga modifier na `_strip` at `_rgb` para sa mga app na gusto ang kanilang mga kulay nang walang `#` o bilang decimal RGB. Nauuna ang mga template mo kaysa sa sariling template ng Omarchy, kaya maaari mo ring gamitin ito para i-override kung paano kini-theme ang isang built-in na app.

### Pamamahagi ng theme mo

Para ibahagi ang theme mo, ilagay ito sa isang public git server, tulad ng GitHub. Pagkatapos ay mai-install ito ng mga tao gamit ang _Appearance > Theme > Install_ sa Omarchy menu (`Super + Space`) gamit ang URL na iyon.

Pangalanan ang repo na `omarchy-[themename]-theme`, at ang theme ay maayos na lumalabas bilang `[themename]` lang sa menu ng pagpili ng theme pagkatapos ng installation. Ang `[themename]` na iyon ang nagiging pangalan ng directory ng theme, kaya may mga patakaran para dito:

- Dapat itong magsimula sa isang letra, isang digit, o isang underscore.
- Ang natitira ay maaaring maglaman ng mga letra, digit, `.`, `_`, `+`, at `-`.
- Ang mga capital ay ginagawang lowercase para sa iyo.
- Anumang iba pa, tulad ng isang space, isang quote, o isang non-English na character, ay tinatanggihan sa oras ng install.

Kaya ang `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, at `omarchy-c++-theme` ay pawang maayos na nai-install.

Maaari mong idagdag ang theme mo sa [page ng mga extra theme](https://omarchy.org/themes/) sa pamamagitan ng pagpapadala ng isang pull request sa [omarchy-site repo](https://github.com/omacom-io/omarchy-site).

### Ano ang maaaring lamanin ng isang naka-install na theme

Dapat baguhin ng pag-install ng theme ng ibang tao kung ano ang hitsura ng desktop mo, hindi kailanman kung ano ang pinapatakbo nito. Kaya magkaiba ang pagtrato ng Omarchy sa dalawang uri ng theme:

- **Ang isang theme na ikaw mismo ang nagsulat** sa `~/.config/omarchy/themes` ay maaaring maglaman ng anumang gusto mo. Machine mo ito at file mo ito, at inilalapat ng Omarchy ang lahat nito.
- **Ang isang theme na naka-install mula sa repo ng ibang tao** gamit ang `omarchy theme install` ay pinapanatili ang lahat ng kulay, at nawawala ang iilang file na magpapatakbo ng code sa machine mo.

Ano ang tinatanggal mula sa isang naka-install na theme, at bakit:

| File | Bakit ito tinatanggal |
| --- | --- |
| Anumang `.lua` file | Ang `hyprland.lua` ng isang theme ay Lua na pinapatakbo ng compositor mo sa login |
| Ang mga config ng terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Pinapangalanan ng isang config ng terminal ang program na sinisimulan ng terminal mo |
| `vscode.json` | Pinapangalanan nito ang isang VSCode extension na i-install |

Maliban kung ang theme ay may isang `theme.toml`, lahat ng iba pa ay gumagana pa rin nang eksakto tulad ng isinulat ng author ng theme: ang `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ang mga background, ang mga preview, at anumang mga icon, cursor, screensaver at font ay pawang pinapanatili. Ang tinanggal lang ang muling binubuo mula sa `colors.toml` sa machine mo. Kaya kung namamahagi ka ng isang theme, huwag itong buuin sa paligid ng mga file na iyon. Ilagay ang parehong hitsura sa isang `theme.toml` sa halip, at gagana ang mga ito para sa lahat ng mag-i-install nito.

Natutukoy ng Omarchy ang pagkakaiba ng dalawang uri ayon sa kung ang theme ay may sarili nitong git repo sa loob nito, na siyang iniiwan ng `omarchy theme install` kapag nag-clone ito.

## Isang file para sa buong theme

Ang isang `theme.toml` ay maaaring maglaman ng lahat: ang mga kulay, kung gaano ka-see-through ang mga terminal, ang layout ng mga window, mga gap, mga sulok, mga shadow, mga animation, mga titlebar at picture frame, ang bar, menu at mga panel, ang mga cursor ng mouse, at ang logo sa About. Maaari rin nitong ayusin ang bar, ang dock at ang mga icon sa desktop, at ang sa iyo ay bumabalik kapag lumipat ka sa isa pang theme. Pagkatapos ay ang mga picture lang ang nasa tabi nito, at ang mas lumang mga file ay binabalewala. Maaari rin itong maglaman ng isang light at isang dark na bersyon ng theme:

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
