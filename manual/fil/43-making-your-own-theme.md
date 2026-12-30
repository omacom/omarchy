# Paggawa ng Sarili Mong Tema

Ang tema ay isang folder sa `~/.config/omarchy/themes`. Ang puso nito ay isang file ng mga kulay, ang `colors.toml`, na ginagawang magkatugmang mga config ng Omarchy para sa bawat app na tinithema nito. Hangga't nasa loob ng folder na iyon ang tema mo, kasama ito sa menu ng pagpili ng tema.

May tatlong paraan para gumawa ng isa:

- **Gamit ang isang agent.** Piliin ang _Vibe Studios > Theme_ sa panel ng mga agent, buksan ang Theme Studio mula sa app launcher, o patakbuhin ang `omarchy studio theme`, at ilarawan ang isang hitsura, isang mood, o isang lugar. Iginuguhit ng Theme Studio ang tema bilang isang desktop habang ginagawa ito ng agent mo. I-click ang desktop para makita ang menu at mga panel, at i-click ulit para makita lang ang wallpaper, baguhin mo mismo ang anumang kulay o wallpaper, at pindutin ang _Ilapat ang tema_ kapag nagustuhan mo na ito. Lagyan ng tsek ang _Isang buong tema_ para makakuha ng isang temang may lahat ng maaaring lamanin ng isang tema: light at dark, mga sulok ng window, mga gap at border, mga animation, mga see-through na terminal, mga menu, mga cursor, at mga logo. Ipinapakita ng _Sa temang ito_ kung ano ang mayroon ang isang tema at idinaragdag kung ano ang kulang nito, kaya maaaring lumaki sa ibang pagkakataon ang isang simpleng tema.
- **Mano-mano.** Kopyahin ang isa sa mga kasalukuyang tema bilang base (tumingin sa `/usr/share/omarchy/themes`), pagkatapos ay baguhin ayon sa ikasasaya mo.
- **Gamit ang Aether.** Hinahayaan ka ng kasamang application na Aether na gumawa ng bagong tema gamit ang isang kaaya-ayang GUI para paglaruan ang mga kulay at maghanap ng mga background. Simulan ito mula sa grid ng mga app sa `Super + Alt + Space`.

### Ano ang tinithema ng colors.toml

Ang pangunahing file na kailangan mong baguhin ay ang `colors.toml`. Tinutukoy nito ang set ng kulay na ginagamit para bumuo ng mga configuration para sa:

- Ang buong shell ng Omarchy (top bar, menu, mga notification, OSD, at lock screen) at Hyprland
- Ang terminal (Foot/Alacritty/Ghostty/Kitty) at btop
- Chrome at iba pang mga browser na Chromium
- Neovim, Helix, VSCode, at Obsidian
- Mga Qt app, mga icon ng app, ang input method, at ang screen-share picker
- Ang backlight ng keyboard
- Ilang AI tool (Claude, Pi, Hermes, T3 Code, Herdr)

### Light mode

Kung gumagawa ka ng temang light mode, itakda ang `mode = "light"` sa itaas ng `colors.toml` mo. Pagkatapos ay awtomatiko itong ipapares sa light mode para sa lahat ng app. (Gumagana rin ang paglalagay ng isang walang lamang file na tinatawag na `light.mode` sa root ng tema mo.)

### Mga screen sa boot at login

Ang screen na humihingi ng password ng drive sa boot, at ang login screen, ay iginuguhit ang logo ng Omarchy sa kulay na `accent` ng tema mo sa `background` nito, na ang field ng password ay nasa `foreground` nito at `red` para sa maling password. Wala nang karagdagang kailangang ipadala para sa kanila, pero maaari ang isang tema: pumapalit sa lugar ng logo ang isang `splash/unlock.png`, at pumapalit sa icon ng shutdown screen ang isang `splash/shutdown.png`. Ang maliliit na larawan na hanggang 320 por 200 pixel ay itinuturing na pixel art at pinalalaki nang buong hakbang; ang mas malalaking larawan ay nire-render nang maayos sa buong resolution (hanggang 1920 por 1200 para sa unlock at 960 por 540 para sa shutdown). Para pagalawin ang isa, idagdag ang mga susunod na frame nito sa tabi nito bilang `unlock-2.png`, `unlock-3.png` at iba pa (o `shutdown-2.png`), hanggang 16 na magkakapareho ang laki: tumutugtog ang larawan ng unlock habang ina-unlock ang drive, at ang larawan ng shutdown hanggang sa ma-off ang machine. Hindi ginagamit ang isang `unlock.png` o `preview-unlock.png` sa tabi ng `colors.toml`. Sa mga Apple Silicon Mac, pinananatili ng screen ng password ng drive ang default na hitsura ng Omarchy anuman ang tema.

### Tunog sa startup

Maaaring salubungin ka ng isang tema ng isang tunog kapag nag-log in ka. Magdagdag ng isang `startup.mp3`, `startup.ogg` o `startup.wav` na mga dalawang segundo sa root ng tema mo; anumang lagpas sa dalawa at kalahating segundo ay pinuputol. Naka-off ang mga tunog sa startup hanggang sa i-on mo sila sa ilalim ng _Hitsura > Mga Tunog > Startup_, na tumutugtog din sa tunog ng kasalukuyang tema para marinig mo ito. Para marinig ito ulit, patakbuhin ang `omarchy theme startup sound play`.

### Mga icon, cursor, screensaver at font

Maaaring lumampas sa mga kulay ang isang tema at magdala ng sarili nitong bawat isa sa mga ito. Lumalabas sila habang naka-on ang tema mo, at bumabalik ang pinili mismo ng mga tao kasama ng susunod na tema:

- Hawak ng `icons/` ang mga icon ng app, na nakaayos tulad ng [isang set ng icon](39-themes.md).
- Hawak ng `cursors/` ang mga cursor ng mouse, na nakaayos tulad ng isang set ng cursor.
- Hawak ng `screensaver/` ang isang `screensaver.mp4` na umuulit, o isang shader na `screensaver.frag` para iguhit ng graphics card.
- Hawak ng `fonts/` ang mga font para sa bar, mga menu at mga notification. Ang `family`, ang pangalan ng font, at ang `file`, ang file nito sa folder, ang pumipili ng isa: sa ilalim ng `[font]` sa `shell.toml` para sa isang temang may `colors.toml`, o sa ilalim ng `[shell.font]` para sa isang temang may `theme.toml`, na naglalaman ng buong tema at pumapalit sa lugar ng `colors.toml`. Pinananatili ng terminal ang font na pinili ng mga tao, maliban kung may `font` ang isang `theme.toml` sa ilalim ng `[terminal]`.

### Pagthema sa mga app na hindi sakop ng Omarchy

Kung gumagamit ka ng isang app na wala sa listahan sa itaas, maaari mong turuan ang Omarchy na ithema ito mismo gamit ang isang template. Maglagay ng isang file sa `~/.config/omarchy/themed/` na ipinangalan sa config na binubuo nito kasama ang isang extension na `.tpl`, at isulat ang config gamit ang `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hanggang `{{ color15 }}`, at ang natitira sa palette bilang mga placeholder. Sa bawat pagpapalit mo ng tema, muling binubuo ang file gamit ang mga kulay ng temang iyon.

May isang ganap na may komentong `alacritty.toml.tpl.sample` sa folder na iyon na maaari mong kopyahin. Inililista nito ang bawat variable na maaari mong gamitin, kasama ang mga modifier na `_strip` at `_rgb` para sa mga app na gusto ang kanilang mga kulay nang walang `#` o bilang decimal na RGB. Mas inuuna ang mga template mo kaysa sa sariling mga template ng Omarchy, kaya maaari mo rin itong gamitin para i-override kung paano tinithema ang isang built-in na app.

### Pamamahagi ng tema mo

Para ibahagi ang tema mo, ilagay ito sa isang pampublikong git server, tulad ng GitHub. Pagkatapos ay mai-install ito ng mga tao gamit ang _Hitsura > Tema > I-install_ sa menu ng Omarchy (`Super + Space`) gamit ang URL na iyon.

Pangalanan ang repo na `omarchy-[themename]-theme`, at lalabas nang tama ang tema bilang `[themename]` lang sa menu ng pagpili ng tema pagkatapos ng pag-install. Nagiging pangalan ng directory ng tema ang `[themename]` na iyon, kaya may mga patakaran para dito:

- Dapat itong magsimula sa isang letra, isang digit, o isang underscore.
- Maaaring maglaman ang natitira ng mga letra, mga digit, `.`, `_`, `+`, at `-`.
- Ginagawang lowercase para sa iyo ang mga malalaking letra.
- Tinatanggihan sa panahon ng pag-install ang anumang iba pa, tulad ng isang space, isang quote, o isang karakter na hindi Ingles.

Kaya maayos na nai-install ang `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, at `omarchy-c++-theme`.

Maaari mong idagdag ang tema mo sa [pahina ng mga karagdagang tema](https://omarchy.org/themes/) sa pamamagitan ng pagpapadala ng isang pull request sa [repo ng omarchy-site](https://github.com/omacom-io/omarchy-site).

### Ano ang maaaring lamanin ng isang naka-install na tema

Dapat baguhin ng pag-install ng tema ng ibang tao kung ano ang hitsura ng desktop mo, hindi kung ano ang pinapatakbo nito. Kaya magkaiba ang pagtrato ng Omarchy sa dalawang uri ng tema:

- **Isang temang ikaw mismo ang sumulat** sa `~/.config/omarchy/themes` ay maaaring maglaman ng anumang gusto mo. Machine mo ito at file mo ito, at inilalapat ng Omarchy ang lahat nito.
- **Isang temang naka-install mula sa repo ng ibang tao** gamit ang `omarchy theme install` ay pinananatili ang lahat ng kulay, at nawawala ang iilang file na magpapatakbo ng code sa machine mo.

Ano ang tinatanggal mula sa isang naka-install na tema, at bakit:

| File | Bakit ito tinatanggal |
| --- | --- |
| Anumang `.lua` file | Ang `hyprland.lua` ng isang tema ay Lua na pinapatakbo ng compositor mo sa login |
| Ang mga config ng terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Pinangalanan ng isang config ng terminal ang program na sinisimulan ng terminal mo |
| `vscode.json` | Pinangalanan nito ang isang extension ng VSCode na i-install |

Maliban kung may `theme.toml` ang tema, gumagana pa rin nang eksakto tulad ng isinulat ng may-akda ng tema ang lahat ng iba pa: ang `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ang mga background, ang mga preview, at anumang mga icon, cursor, screensaver at font ay pinananatiling lahat. Tanging ang tinanggal lang ang muling binubuo mula sa `colors.toml` sa machine mo. Kaya kung namamahagi ka ng isang tema, huwag itong itayo sa paligid ng mga file na iyon. Ilagay sa halip ang parehong mga hitsura sa isang `theme.toml`, at gagana sila para sa lahat ng nag-i-install nito.

Nakikilala ng Omarchy ang dalawang uri sa pamamagitan ng kung may sariling git repo ang tema sa loob nito, na siyang iniiwan ng `omarchy theme install` kapag nag-clone ito.

## Isang file para sa buong tema

Maaaring hawakan ng isang `theme.toml` ang lahat: ang mga kulay, kung gaano ka-see-through ang mga terminal, ang layout ng mga window, mga gap, mga sulok, mga shadow, mga animation, mga titlebar at mga frame ng larawan, ang bar, menu at mga panel, ang mga cursor ng mouse, at ang logo sa About. Maaari rin nitong ayusin ang bar, ang dock at ang mga icon sa desktop, at babalik ang sa iyo kapag lumipat ka sa ibang tema. Pagkatapos ay ang mga larawan lang ang nasa tabi nito, at binabalewala ang mas lumang mga file. Maaari rin itong maglaman ng isang light at isang dark na bersyon ng tema:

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

Magpalipat-lipat sa pagitan nila gamit ang `omarchy theme mode light` at `omarchy theme mode dark`. [Nakalista dito ang bawat setting](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
