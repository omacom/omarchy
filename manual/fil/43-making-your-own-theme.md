# Pagbuo ng Sariling Mong Tema

Ang tema ay isang folder sa `~/.config/omarchy/themes`. Ang puso nito ay isang file ng mga kulay, ang `colors.toml`, na ginagawang magkakatugmang config ng Omarchy para sa bawat app na tini-tema nito. Hangga't nasa loob ng folder na iyon ang tema mo, kasama ito sa menu ng pagpili ng tema.

May tatlong paraan para gumawa ng isa:

- **Kasama ang isang agent.** Piliin ang _Vibe Studios > Tema_ sa panel ng mga agent, buksan ang Theme Studio mula sa app launcher, o patakbuhin ang `omarchy studio theme`, at ilarawan ang isang hitsura, isang damdamin, o isang lugar. Iginuguhit ng Theme Studio ang tema bilang isang desktop habang ginagawa ito ng agent mo. I-click ang desktop para makita ang menu at mga panel, at i-click ulit para makita lang ang wallpaper, baguhin mo mismo ang anumang kulay o wallpaper, at pindutin ang _Ilapat ang tema_ kapag nagustuhan mo na ito. Lagyan ng tsek ang _Isang buong tema_ para makakuha ng isa na may lahat ng maaaring lamanin ng isang tema: maliwanag at madilim, mga sulok ng window, mga puwang at border, mga animation, mga see-through na terminal, mga menu, cursor, at logo. Ipinapakita ng _Sa temang ito_ kung ano ang mayroon ang isang tema at idinaragdag kung ano ang kulang nito, kaya maaaring lumago ang isang simpleng tema sa ibang pagkakataon.
- **Sa pamamagitan ng kamay.** Kopyahin ang isa sa mga umiiral na tema bilang base (tingnan sa `/usr/share/omarchy/themes`), pagkatapos ay baguhin hanggang sa ikalugod mo.
- **Kasama ang Aether.** Hinahayaan ka ng kasamang Aether application na gumawa ng bagong tema gamit ang isang magandang GUI para paglaruan ang mga kulay at maghanap ng mga background. Simulan ito mula sa apps grid sa `Super + Alt + Space`.

### Ano ang tini-tema ng colors.toml

Ang pangunahing file na kailangan mong baguhin ay ang `colors.toml`. Tinutukoy nito ang set ng mga kulay na ginagamit para bumuo ng mga configuration para sa:

- Ang buong Omarchy shell (top bar, menu, mga notification, OSD, at lock screen) at Hyprland
- Ang terminal (Foot/Alacritty/Ghostty/Kitty) at btop
- Chrome at iba pang Chromium browser
- Neovim, Helix, VSCode, at Obsidian
- Mga Qt app, mga icon ng app, ang input method, at ang tagapili ng pagbabahagi ng screen
- Ang backlight ng keyboard
- Ilang AI tool (Claude, Pi, Hermes, T3 Code, Herdr)

### Light mode

Kung gumagawa ka ng light mode na tema, itakda ang `mode = "light"` sa itaas ng `colors.toml` mo. Pagkatapos ay awtomatiko itong ipapares sa light mode para sa lahat ng app. (Gumagana rin ang paglalagay ng walang lamang file na tinatawag na `light.mode` sa root ng tema mo.)

### Mga screen sa boot at login

Ang screen na humihingi ng password ng drive sa boot, at ang login screen, ay iginuguhit ang logo ng Omarchy sa kulay na `accent` ng tema mo sa `background` nito, na ang field ng password ay nasa `foreground` nito at `red` para sa maling password. Wala nang karagdagang kailangang ipadala para sa kanila, pero maaari ang isang tema: pumapalit ang isang `splash/unlock.png` sa lugar ng logo, at ang isang `splash/shutdown.png` sa icon ng shutdown screen. Ang maliliit na larawan na hanggang 320 by 200 pixels ay itinuturing na pixel art at pinalalaki sa buong hakbang; ang mas malalaking larawan ay maayos na nire-render sa buong resolution (hanggang 1920 by 1200 para sa unlock at 960 by 540 para sa shutdown). Para pagalawin ang isa, idagdag ang mga susunod nitong frame sa tabi nito bilang `unlock-2.png`, `unlock-3.png` at iba pa (o `shutdown-2.png`), hanggang 16 na magkakapareho ang laki: tumutugtog ang unlock na larawan habang ina-unlock ang drive, at ang shutdown na larawan hanggang sa mamatay ang machine. Ang isang `unlock.png` o `preview-unlock.png` sa tabi ng `colors.toml` ay hindi ginagamit. Sa mga Apple Silicon Mac, pinananatili ng screen ng password ng drive ang default na hitsura ng Omarchy anuman ang tema.

### Tunog sa pagbukas

Maaaring salubungin ka ng isang tema ng isang tunog kapag nag-log in ka. Magdagdag ng `startup.mp3`, `startup.ogg` o `startup.wav` na mga dalawang segundo sa root ng tema mo; anumang lagpas sa dalawa at kalahating segundo ay pinuputol. Naka-off ang mga tunog sa pagbukas hanggang sa i-on mo ang mga ito sa ilalim ng _Hitsura > Mga Tunog > Startup_, na tumutugtog din sa tunog ng kasalukuyang tema para marinig mo ito. Para marinig ito ulit, patakbuhin ang `omarchy theme startup sound play`.

### Mga icon, cursor, isang screensaver at mga font

Maaaring lumampas ang isang tema sa mga kulay at magdala ng sarili nitong bawat isa. Lumalabas ang mga ito habang naka-on ang tema mo, at bumabalik ang pinili mismo ng mga tao sa susunod na tema:

- Nasa `icons/` ang mga icon ng app, nakalatag tulad ng [isang icon set](39-themes.md). Para gumamit ng set na mayroon na ang Omarchy, pangalanan ito sa `theme.toml` sa halip: `name = "Cutout"` sa ilalim ng `[icons]`. Kapag mayroon pareho, napapatong ang mga icon mo sa set na iyon.
- Nasa `cursors/` ang mga cursor ng mouse, nakalatag tulad ng isang cursor set.
- Nasa `screensaver/` ang isang `screensaver.mp4` na umuulit, o isang `screensaver.frag` shader para iguhit ng graphics card.
- Nasa `fonts/` ang mga font para sa bar, mga menu at mga notification. Ang `family`, ang pangalan ng font, at ang `file`, ang file nito sa folder, ang pumipili ng isa: sa ilalim ng `[font]` sa `shell.toml` para sa isang temang may `colors.toml`, o sa ilalim ng `[shell.font]` para sa isang temang may `theme.toml`, na naglalaman ng buong tema at pumapalit sa lugar ng `colors.toml`. Pinananatili ng terminal ang font na pinili ng mga tao, maliban kung may `font` ang isang `theme.toml` sa ilalim ng `[terminal]`.

### Pag-tema sa mga app na hindi sakop ng Omarchy

Kung gumagamit ka ng app na wala sa listahan sa itaas, maaari mong turuan ang Omarchy na i-tema ito mismo gamit ang isang template. Maglagay ng file sa `~/.config/omarchy/themed/` na ipinangalan sa config na binubuo nito kasama ang isang `.tpl` extension, at isulat ang config gamit ang `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hanggang `{{ color15 }}`, at ang natitira sa palette bilang mga placeholder. Tuwing magpapalit ka ng tema, muling binubuo ang file gamit ang mga kulay ng temang iyon.

May isang ganap na may komentong `alacritty.toml.tpl.sample` sa folder na iyon para pagkopyahan. Inililista nito ang bawat variable na maaari mong gamitin, kasama ang mga modifier na `_strip` at `_rgb` para sa mga app na gusto ang kanilang mga kulay nang wala ang `#` o bilang decimal RGB. Inuuna ang mga template mo kaysa sa sarili ng Omarchy, kaya maaari mo ring gamitin ito para i-override kung paano tini-tema ang isang built-in na app.

### Pamamahagi ng tema mo

Para ibahagi ang tema mo, ilagay ito sa isang pampublikong git server, tulad ng GitHub. Pagkatapos ay mai-install ito ng mga tao gamit ang _Hitsura > Tema > I-install_ sa menu ng Omarchy (`Super + Space`) gamit ang URL na iyon.

Pangalanan ang repo na `omarchy-[themename]-theme`, at maayos na lumalabas ang tema bilang `[themename]` lang sa menu ng pagpili ng tema pagkatapos ng pag-install. Ang `[themename]` na iyon ang nagiging pangalan ng directory ng tema, kaya may mga patakaran para dito:

- Dapat itong magsimula sa isang titik, isang digit, o isang underscore.
- Maaaring maglaman ang natitira ng mga titik, digit, `.`, `_`, `+`, at `-`.
- Ang mga malaking titik ay ginagawang maliit para sa iyo.
- Anumang iba pa, tulad ng isang space, isang quote, o isang karakter na hindi Ingles, ay tinatanggihan sa oras ng pag-install.

Kaya maayos na nai-install ang `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, at `omarchy-c++-theme`.

Maaari mong idagdag ang tema mo sa [pahina ng mga karagdagang tema](https://omarchy.org/themes/) sa pamamagitan ng pagpapadala ng pull request sa [repo ng omarchy-site](https://github.com/omacom-io/omarchy-site).

### Ano ang maaaring lamanin ng isang naka-install na tema

Dapat baguhin lang ng pag-install ng tema ng ibang tao kung ano ang hitsura ng desktop mo, hindi kung ano ang pinapatakbo nito. Kaya magkaiba ang pagtrato ng Omarchy sa dalawang uri ng tema:

- **Ang temang ikaw mismo ang sumulat** sa `~/.config/omarchy/themes` ay maaaring maglaman ng anumang gusto mo. Machine mo ito at file mo, at inilalapat ng Omarchy ang lahat nito.
- **Ang temang naka-install mula sa repo ng ibang tao** gamit ang `omarchy theme install` ay pinananatili ang lahat ng kulay, at nawawala ang iilang file na magpapatakbo ng code sa machine mo.

Ano ang tinatanggal mula sa isang naka-install na tema, at bakit:

| File | Bakit ito tinatanggal |
| --- | --- |
| Anumang `.lua` file | Ang `hyprland.lua` ng isang tema ay Lua na pinapatakbo ng compositor mo sa login |
| Ang mga config ng terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Pinangalanan ng isang config ng terminal ang program na sinisimulan ng terminal mo |
| `vscode.json` | Pinangalanan nito ang isang VSCode extension na i-install |

Maliban kung may `theme.toml` ang tema, gumagana pa rin ang lahat ng iba pa nang eksakto kung paano ito isinulat ng may-akda ng tema: ang `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ang mga background, ang mga preview, at anumang mga icon, cursor, screensaver at font ay pawang pinananatili. Ang tinanggal lang ang muling binubuo mula sa `colors.toml` sa machine mo. Kaya kung namamahagi ka ng tema, huwag mo itong buuin sa paligid ng mga file na iyon. Ilagay ang parehong mga hitsura sa isang `theme.toml` sa halip, at gagana ang mga ito para sa lahat ng mag-i-install nito.

Nakikilala ng Omarchy ang dalawang uri sa pamamagitan ng kung may sarili bang git repo ang tema sa loob nito, na siyang iniiwan ng `omarchy theme install` kapag nag-clone ito.

## Isang file para sa buong tema

Maaaring maglaman ang isang `theme.toml` ng lahat: ang mga kulay, kung gaano ka-see-through ang mga terminal, ang layout ng mga window, mga puwang, mga sulok, mga anino, mga animation, mga titlebar at picture frame, ang bar, menu at mga panel, ang mga cursor ng mouse, at ang logo sa About. Maaari rin nitong ayusin ang bar, ang dock at ang mga icon sa desktop, at bumabalik ang sa iyo kapag lumipat ka sa ibang tema. Pagkatapos ay ang mga larawan lang ang nasa tabi nito, at binabalewala ang mga mas lumang file. Maaari rin itong maglaman ng maliwanag at madilim na bersyon ng tema:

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

Magpalit sa pagitan ng mga ito gamit ang `omarchy theme mode light` at `omarchy theme mode dark`. [Nakalista rito ang bawat setting](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
