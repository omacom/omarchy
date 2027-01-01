# Paggawa ng Iyong Sariling Tema

Ang tema ay isang folder sa `~/.config/omarchy/themes`. Ang puso nito ay isang file ng mga kulay, `colors.toml`, na ginagawang magkakatugmang config ng Omarchy para sa bawat app na tinetema nito. Basta nasa loob ng folder na iyon ang tema mo, kasama ito sa menu ng pagpili ng tema.

May tatlong paraan para gumawa ng isa:

- **Kasama ang isang agent.** Piliin ang _Vibe Studios > Theme_ sa panel ng mga agent, buksan ang Theme Studio mula sa app launcher, o patakbuhin ang `omarchy studio theme`, at ilarawan ang isang hitsura, isang mood, o isang lugar. Iginuguhit ng Theme Studio ang tema bilang isang desktop habang ginagawa ito ng agent mo. Ilipat-lipat ito sa pagitan ng mga window, ng menu at mga panel, at ng wallpaper lang, baguhin mo mismo ang anumang kulay o wallpaper, at pindutin ang _Apply theme_ kapag nagustuhan mo na ito. Piliin ang _Full theme_ para makakuha ng isa na may lahat ng maaaring ilaman ng isang tema: light at dark, mga sulok ng window, mga puwang at border, mga animation, mga see-through na terminal, mga menu, mga cursor, at mga logo. Nagdaragdag ang _Add to this theme_ ng kulang sa isang tema, kaya maaaring lumago ang isang simpleng tema sa ibang pagkakataon.
- **Manu-mano.** Kopyahin ang isa sa mga umiiral na tema bilang batayan (tingnan sa `/usr/share/omarchy/themes`), pagkatapos ay baguhin ayon sa ikasasaya mo.
- **Gamit ang Aether.** Hinahayaan ka ng kasamang Aether application na gumawa ng bagong tema gamit ang isang magandang GUI para paglaruan ang mga kulay at maghanap ng mga background. Simulan ito mula sa apps grid sa `Super + Alt + Space`.

### Ang tinetema ng colors.toml

Ang pangunahing file na kailangan mong baguhin ay `colors.toml`. Tinutukoy nito ang hanay ng kulay na ginagamit para bumuo ng mga configuration para sa:

- Ang buong Omarchy shell (top bar, menu, mga notification, OSD, at lock screen) at Hyprland
- Ang terminal (Foot/Alacritty/Ghostty/Kitty) at btop
- Chrome at iba pang Chromium browser
- Neovim, Helix, VSCode, at Obsidian
- Mga Qt app, mga icon ng app, ang input method, at ang screen-share picker
- Ang backlight ng keyboard
- Ilang AI tool (Claude, Pi, Hermes, T3 Code, Herdr)

### Light mode

Kung gumagawa ka ng temang light mode, itakda ang `mode = "light"` sa itaas ng `colors.toml` mo. Pagkatapos ay awtomatiko itong ipapares sa light mode para sa lahat ng app. (Gagana rin ang paglagay ng walang lamang file na tinatawag na `light.mode` sa root ng tema mo.)

### Mga screen sa boot at login

Ang screen na humihingi ng password ng drive sa boot, at ang login screen, ay iginuguhit ang logo ng Omarchy sa kulay na `accent` ng tema mo sa `background` nito, na ang field ng password ay nasa `foreground` nito at `red` para sa maling password. Wala nang karagdagang kailangang ilakip para sa kanila, pero maaari ang isang tema na: pumapalit ang isang `splash/unlock.png` sa lugar ng logo, at ang isang `splash/shutdown.png` sa icon ng shutdown screen. Ang maliliit na larawan hanggang 320 by 200 pixel ay itinuturing na pixel art at pinalalaki nang buong hakbang; ang mas malalaking larawan ay maayos na nire-render sa buong resolution (hanggang 1920 by 1200 para sa unlock at 960 by 540 para sa shutdown). Para pagalawin ang isa, idagdag ang susunod nitong mga frame sa tabi nito bilang `unlock-2.png`, `unlock-3.png` at iba pa (o `shutdown-2.png`), hanggang 16 na magkakapareho ang laki: tumatakbo ang unlock picture habang ina-unlock ang drive, at ang shutdown picture hanggang mamatay ang makina. Hindi ginagamit ang isang `unlock.png` o `preview-unlock.png` sa tabi ng `colors.toml`. Sa mga Apple Silicon Mac, nananatili ang default na hitsura ng Omarchy sa screen ng password ng drive anuman ang tema.

### Tunog sa startup

Maaaring salubungin ka ng isang tema ng isang tunog kapag nag-log in ka. Magdagdag ng `startup.mp3`, `startup.ogg` o `startup.wav` na mga dalawang segundo sa root ng tema mo; anumang lagpas sa dalawa at kalahating segundo ay pinuputol. Naka-off ang mga startup sound hanggang i-on mo ang mga ito sa ilalim ng _Appearance > Sounds > Startup_, na tumutugtog din sa tunog ng kasalukuyang tema para marinig mo ito. Para marinig itong muli, patakbuhin ang `omarchy theme startup sound play`.

### Mga icon, cursor, screensaver at font

Maaaring humigit pa sa mga kulay ang isang tema at magdala ng sarili nitong bawat isa. Lumalabas ang mga ito habang naka-on ang tema mo, at bumabalik sa susunod na tema ang pinili mismo ng mga tao:

- Naglalaman ang `icons/` ng mga icon ng app, na nakaayos tulad ng [isang hanay ng icon](39-themes.md). Para gumamit ng hanay na mayroon na ang Omarchy, pangalanan ito sa `theme.toml` sa halip: `name = "Cutout"` sa ilalim ng `[icons]`. Kapag may pareho, napapatong ang mga icon mo sa hanay na iyon.
- Naglalaman ang `cursors/` ng mga mouse cursor, na nakaayos tulad ng isang hanay ng cursor.
- Naglalaman ang `screensaver/` ng isang `screensaver.mp4` na umuulit, o isang `screensaver.frag` shader na iguguhit ng graphics card.
- Naglalaman ang `fonts/` ng mga font para sa bar, mga menu at mga notification. Pumipili ng isa ang `family`, ang pangalan ng font, at `file`, ang file nito sa folder: sa ilalim ng `[font]` sa `shell.toml` para sa isang temang may `colors.toml`, o sa ilalim ng `[shell.font]` para sa isang may `theme.toml`, na naglalaman ng buong tema at pumapalit sa `colors.toml`. Pinananatili ng terminal ang font na pinili ng mga tao, maliban kung may `font` ang isang `theme.toml` sa ilalim ng `[terminal]`.

### Pagtetema sa mga app na hindi saklaw ng Omarchy

Kung gumagamit ka ng app na wala sa listahan sa itaas, maaari mong turuan ang Omarchy na tema-in ito nang mag-isa gamit ang isang template. Maglagay ng file sa `~/.config/omarchy/themed/` na pinangalanan ayon sa config na binubuo nito kasama ang isang `.tpl` extension, at isulat ang config gamit ang `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hanggang `{{ color15 }}`, at ang natitira pang palette bilang mga placeholder. Sa bawat paglipat mo ng tema, muling binubuo ang file gamit ang mga kulay ng temang iyon.

May isang `alacritty.toml.tpl.sample` na may buong komento sa folder na iyon na maaari mong kopyahan. Inililista nito ang bawat variable na maaari mong gamitin, kasama ang mga modifier na `_strip` at `_rgb` para sa mga app na gustong makuha ang kanilang mga kulay nang walang `#` o bilang decimal na RGB. Mas inuuna ang mga template mo kaysa sa sariling template ng Omarchy, kaya maaari mo rin itong gamitin para i-override kung paano tinetema ang isang built-in na app.

### Pamamahagi ng tema mo

Para ibahagi ang tema mo, ilagay ito sa isang pampublikong git server, tulad ng GitHub. Pagkatapos ay mai-install ito ng mga tao gamit ang _Appearance > Theme > Install_ sa menu ng Omarchy (`Super + Space`) gamit ang URL na iyon.

Pangalanan ang repo na `omarchy-[themename]-theme`, at maayos na lalabas ang tema bilang `[themename]` lang sa menu ng pagpili ng tema pagkatapos ng pag-install. Nagiging pangalan ng directory ng tema ang `[themename]` na iyon, kaya may mga patakaran para dito:

- Dapat itong magsimula sa isang titik, isang digit, o isang underscore.
- Ang natitira ay maaaring maglaman ng mga titik, digit, `.`, `_`, `+`, at `-`.
- Ginagawang lowercase ang mga malalaking titik para sa iyo.
- Anumang iba pa, tulad ng espasyo, panipi, o karakter na hindi Ingles, ay tinatanggihan sa oras ng pag-install.

Kaya maayos na nai-install ang `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, at `omarchy-c++-theme`.

Maaari mong ipadagdag ang tema mo sa [pahina ng mga karagdagang tema](https://omarchy.org/themes/) sa pamamagitan ng pagpapadala ng pull request sa [repo ng omarchy-site](https://github.com/omacom-io/omarchy-site).

### Ang maaaring ilaman ng isang naka-install na tema

Ang pag-install ng tema ng iba ay dapat magbago sa hitsura ng desktop mo, hindi kailanman sa pinapatakbo nito. Kaya iba ang pagtrato ng Omarchy sa dalawang uri ng tema:

- **Ang isang temang ikaw mismo ang nagsulat** sa `~/.config/omarchy/themes` ay maaaring maglaman ng anumang gusto mo. Makina mo ito at file mo ito, at inilalapat ng Omarchy ang lahat ng iyon.
- **Ang isang temang naka-install mula sa repo ng iba** gamit ang `omarchy theme install` ay pinananatili ang lahat ng tungkol sa kulay, at nawawala ang iilang file na magpapatakbo ng code sa makina mo.

Ang mga tinatanggal mula sa isang naka-install na tema, at kung bakit:

| File | Bakit ito tinatanggal |
| --- | --- |
| Anumang `.lua` file | Ang `hyprland.lua` ng isang tema ay Lua na pinapatakbo ng compositor mo sa pag-login |
| Ang mga config ng terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Pinangalanan ng isang config ng terminal ang programang sinisimulan ng terminal mo |
| `vscode.json` | Pinangalanan nito ang isang VSCode extension na i-install |

Maliban kung may `theme.toml` ang tema, gumagana pa rin ang lahat ng iba pa nang eksakto kung paano ito isinulat ng may-akda ng tema: pinananatili ang `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ang mga background, ang mga preview, at anumang mga icon, cursor, screensaver at font. Ang mga tinanggal lang ang muling binubuo mula sa `colors.toml` sa makina mo. Kaya kung namamahagi ka ng tema, huwag mo itong itayo sa paligid ng mga file na iyon. Ilagay sa halip ang parehong hitsura sa isang `theme.toml`, at gagana ang mga ito para sa lahat ng mag-i-install nito.

Natutukoy ng Omarchy ang pagkakaiba ng dalawang uri sa pamamagitan ng kung may sariling git repo ang tema sa loob nito, na siyang iniiwan ng `omarchy theme install` kapag nag-clone ito.

## Isang file para sa buong tema

Maaaring ilaman ng isang `theme.toml` ang lahat: ang mga kulay, kung gaano ka-see-through ang mga terminal, ang layout ng mga window, mga puwang, mga sulok, mga anino, mga animation, mga titlebar at mga picture frame, ang bar, menu at mga panel, ang mga mouse cursor, at ang logo sa About. Maaari rin nitong ayusin ang bar, ang dock at ang mga icon sa desktop, at babalik ang sa iyo kapag lumipat ka sa ibang tema. Pagkatapos ay ang mga larawan lang ang katabi nito, at binabalewala ang mas lumang mga file. Maaari rin itong maglaman ng light at dark na bersyon ng tema:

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
