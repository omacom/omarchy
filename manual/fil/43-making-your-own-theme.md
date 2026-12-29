# Paggawa ng Sariling Theme mo

Ang theme ay isang folder sa `~/.config/omarchy/themes`. Ang puso nito ay isang file ng mga kulay, `colors.toml`, na ginagawang magkakatugmang config ng Omarchy para sa bawat app na kini-theme nito. Hangga't nasa loob ng folder na iyon ang theme mo, kasama ito sa menu ng pagpili ng theme.

May tatlong paraan para gumawa ng isa:

- **Kasama ang isang agent.** Piliin ang _Vibe Studios > Theme_ sa panel ng mga agent, buksan ang Theme Studio mula sa app launcher, o patakbuhin ang `omarchy studio theme`, at ilarawan ang isang hitsura, isang mood, o isang lugar. Iginuguhit ng Theme Studio ang theme bilang isang desktop habang ginagawa ito ng agent mo. I-click ang desktop para makita ang menu at mga panel, at i-click ulit para makita lang ang wallpaper, baguhin ang anumang kulay o wallpaper mismo, at pindutin ang _Apply theme_ kapag nagustuhan mo na ito. Lagyan ng tsek ang _A full theme_ para makakuha ng isa na may lahat ng maaaring taglayin ng isang theme: light at dark, mga sulok ng window, mga gap at border, mga animation, mga see-through na terminal, mga menu, mga cursor, at mga logo. Ipinapakita ng _In this theme_ kung ano ang mayroon ang isang theme at idinaragdag nito kung ano ang kulang, kaya maaaring lumago ang isang simple sa kalaunan.
- **Manu-mano.** Kopyahin ang isa sa mga umiiral nang theme bilang base (tumingin sa `/usr/share/omarchy/themes`), pagkatapos ay baguhin ito ayon sa ikasasaya mo.
- **Kasama ang Aether.** Hinahayaan ka ng kasamang Aether application na gumawa ng bagong theme gamit ang isang kaaya-ayang GUI para paglaruan ang mga kulay at maghanap ng mga background. Simulan ito mula sa grid ng mga app sa `Super + Alt + Space`.

### Ano ang kini-theme ng colors.toml

Ang pangunahing file na kailangan mong baguhin ay `colors.toml`. Tinutukoy nito ang set ng kulay na ginagamit para bumuo ng mga configuration para sa:

- Ang buong shell ng Omarchy (top bar, menu, mga notification, OSD, at lock screen) at Hyprland
- Ang terminal (Foot/Alacritty/Ghostty/Kitty) at btop
- Chrome at iba pang Chromium browser
- Neovim, Helix, VSCode, at Obsidian
- Mga Qt app, mga icon ng app, ang input method, at ang screen-share picker
- Ang backlight ng keyboard
- Ilang AI tool (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode na light

Kung gumagawa ka ng theme na light mode, itakda ang `mode = "light"` sa itaas ng `colors.toml` mo. Pagkatapos ay awtomatiko itong ipapares sa light mode para sa lahat ng app. (Gumagana rin ang paglalagay ng isang walang lamang file na tinatawag na `light.mode` sa root ng theme mo.)

### Mga screen sa pag-boot at pag-login

Ang screen na humihingi ng password ng drive sa pag-boot, at ang login screen, ay iginuguhit ang logo ng Omarchy sa kulay na `accent` ng theme mo sa `background` nito, na ang field ng password ay nasa `foreground` nito at `red` para sa maling password. Wala nang dagdag na kailangang isama para sa mga ito, pero maaari ang isang theme: pumapalit ang isang `splash/unlock.png` sa logo, at isang `splash/shutdown.png` sa icon ng shutdown screen. Ang maliliit na larawan hanggang 320 by 200 pixels ay itinuturing na pixel art at pinalalaki nang buong hakbang; ang mas malalaking larawan ay maayos na nire-render sa buong resolution (hanggang 1920 by 1200 para sa unlock at 960 by 540 para sa shutdown). Hindi ginagamit ang isang `unlock.png` o `preview-unlock.png` sa tabi ng `colors.toml`. Sa mga Apple Silicon Mac, nananatili ang default na hitsura ng Omarchy sa screen ng password ng drive anuman ang theme.

### Tunog sa pagsisimula

Maaaring salubungin ka ng isang theme ng isang tunog kapag nag-login ka. Magdagdag ng isang `startup.mp3`, `startup.ogg` o `startup.wav` na mga dalawang segundo sa root ng theme mo; ang anumang lagpas sa dalawa't kalahating segundo ay pinuputol. Naka-off ang mga tunog sa pagsisimula hanggang i-on mo ang mga ito sa ilalim ng _Appearance > Sounds > Startup_, na tumutugtog din ng tunog ng kasalukuyang theme para marinig mo ito. Para marinig ito ulit, patakbuhin ang `omarchy theme startup sound play`.

### Mga icon, cursor, screensaver at font

Maaaring lumampas sa mga kulay ang isang theme at magdala ng sarili nito sa bawat isa. Lumalabas ang mga ito habang naka-on ang theme mo, at bumabalik ang pinili mismo ng mga tao kasama ng susunod:

- Naglalaman ang `icons/` ng mga icon ng app, na nakaayos tulad ng [isang set ng icon](39-themes.md).
- Naglalaman ang `cursors/` ng mga cursor ng mouse, na nakaayos tulad ng isang set ng cursor.
- Naglalaman ang `screensaver/` ng isang `screensaver.mp4` na naglu-loop, o isang `screensaver.frag` shader na iguguhit ng graphics card.
- Naglalaman ang `fonts/` ng mga font para sa bar, mga menu at mga notification. Pinipili ng `family`, ang pangalan ng font, at `file`, ang file nito sa folder, ang isa: sa ilalim ng `[font]` sa `shell.toml` para sa isang theme na may `colors.toml`, o sa ilalim ng `[shell.font]` para sa isa na may `theme.toml`, na naglalaman ng buong theme at pumapalit sa `colors.toml`. Pinananatili ng terminal ang font na pinili ng mga tao, maliban kung may `font` sa ilalim ng `[terminal]` ang isang `theme.toml`.

### Pag-theme sa mga app na hindi sakop ng Omarchy

Kung gumagamit ka ng isang app na wala sa listahan sa itaas, maaari mong turuan ang Omarchy na i-theme ito mismo gamit ang isang template. Maglagay ng isang file sa `~/.config/omarchy/themed/` na pinangalanan ayon sa config na binubuo nito kasama ang isang `.tpl` extension, at isulat ang config gamit ang `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hanggang `{{ color15 }}`, at ang natitira sa palette bilang mga placeholder. Tuwing magpapalit ka ng theme, muling binubuo ang file gamit ang mga kulay ng theme na iyon.

May isang ganap na may komentong `alacritty.toml.tpl.sample` sa folder na iyon na maaari mong kopyahin. Inililista nito ang bawat variable na maaari mong gamitin, kasama ang mga modifier na `_strip` at `_rgb` para sa mga app na gusto ang kanilang mga kulay nang walang `#` o bilang decimal RGB. Mas nauuna ang mga template mo kaysa sa sarili ng Omarchy, kaya maaari mo rin itong gamitin para i-override kung paano kini-theme ang isang built-in na app.

### Pamamahagi ng theme mo

Para ibahagi ang theme mo, ilagay ito sa isang pampublikong git server, tulad ng GitHub. Pagkatapos ay mai-install ito ng mga tao gamit ang _Appearance > Theme > Install_ sa menu ng Omarchy (`Super + Space`) gamit ang URL na iyon.

Pangalanan ang repo na `omarchy-[themename]-theme`, at maayos na lalabas ang theme bilang `[themename]` lang sa menu ng pagpili ng theme pagkatapos ng pag-install. Nagiging pangalan ng directory ng theme ang `[themename]` na iyon, kaya may mga patakaran para dito:

- Dapat itong magsimula sa isang letra, isang digit, o isang underscore.
- Maaaring maglaman ang natitira ng mga letra, digit, `.`, `_`, `+`, at `-`.
- Ginagawang lowercase para sa iyo ang mga capital.
- Ang anumang iba pa, tulad ng isang space, isang quote, o isang character na hindi Ingles, ay tinatanggihan sa oras ng pag-install.

Kaya maayos na nai-install ang `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, at `omarchy-c++-theme`.

Maaari mong idagdag ang theme mo sa [pahina ng mga extra na theme](https://omarchy.org/themes/) sa pamamagitan ng pagpapadala ng pull request sa [repo ng omarchy-site](https://github.com/omacom-io/omarchy-site).

### Ano ang maaaring laman ng isang naka-install na theme

Dapat baguhin ng pag-install ng theme ng iba kung ano ang hitsura ng desktop mo, hindi kailanman kung ano ang pinapatakbo nito. Kaya magkaiba ang pagtrato ng Omarchy sa dalawang uri ng theme:

- **Ang isang theme na ikaw mismo ang nagsulat** sa `~/.config/omarchy/themes` ay maaaring maglaman ng anumang gusto mo. Machine mo ito at file mo, at inilalapat ng Omarchy ang lahat nito.
- **Ang isang theme na naka-install mula sa repo ng iba** gamit ang `omarchy theme install` ay pinananatili ang lahat ng kulay, at nawawala ang iilang file na magpapatakbo ng code sa machine mo.

Ano ang tinatanggal mula sa isang naka-install na theme, at bakit:

| File | Bakit ito tinatanggal |
| --- | --- |
| Anumang `.lua` file | Ang `hyprland.lua` ng isang theme ay Lua na pinapatakbo ng compositor mo sa pag-login |
| Ang mga config ng terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Pinangalanan ng isang config ng terminal ang program na sinisimulan ng terminal mo |
| `vscode.json` | Pinangalanan nito ang isang extension ng VSCode na i-install |

Maliban kung may `theme.toml` ang theme, gumagana pa rin ang lahat ng iba pa nang eksakto kung paano ito isinulat ng author ng theme: pinananatili lahat ang `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ang mga background, ang mga preview, at anumang mga icon, cursor, screensaver at font. Ang tinanggal lang ang muling binubuo mula sa `colors.toml` sa machine mo. Kaya kung namamahagi ka ng isang theme, huwag mo itong itayo sa paligid ng mga file na iyon. Ilagay sa halip ang parehong mga hitsura sa isang `theme.toml`, at gagana ang mga ito para sa lahat ng nag-i-install nito.

Nakikilala ng Omarchy ang dalawang uri sa pamamagitan ng kung may sarili itong git repo sa loob ang theme, na siyang iniiwan ng `omarchy theme install` kapag nag-clone ito.

## Isang file para sa buong theme

Maaaring taglayin ng isang `theme.toml` ang lahat: ang mga kulay, kung gaano ka-see-through ang mga terminal, ang layout ng mga window, mga gap, mga sulok, mga shadow, mga animation, mga titlebar at picture frame, ang bar, menu at mga panel, ang mga cursor ng mouse, at ang logo sa About. Maaari rin nitong ayusin ang bar, ang dock at ang mga icon sa desktop, at bumabalik ang sa iyo kapag lumipat ka sa ibang theme. Pagkatapos ay ang mga larawan lang ang nasa tabi nito, at binabalewala ang mas lumang mga file. Maaari rin itong maglaman ng isang light at isang dark na bersyon ng theme:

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
