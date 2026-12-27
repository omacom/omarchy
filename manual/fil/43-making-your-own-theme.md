# Paggawa ng Sarili Mong Tema

Ang isang tema ay isang folder sa `~/.config/omarchy/themes`. Ang puso nito ay isang file ng mga kulay, ang `colors.toml`, na ginagawang magkakatugmang mga config ng Omarchy para sa bawat app na tine-theme nito. Hangga't nasa loob ng folder na iyon ang tema mo, kasama ito sa menu ng pagpili ng tema.

May tatlong paraan para gumawa ng isa:

- **Gamit ang isang agent.** Piliin ang _Vibe Studios > Theme_ sa agents panel, buksan ang Theme Studio mula sa app launcher, o patakbuhin ang `omarchy studio theme`, at ilarawan ang isang hitsura, isang mood, o isang lugar. Iginuguhit ng Theme Studio ang tema bilang isang desktop habang ginagawa ito ng agent mo. I-click ang desktop para makita ang wallpaper nang walang mga window, baguhin mo mismo ang anumang kulay o wallpaper, at pindutin ang _Apply theme_ kapag nagustuhan mo na ito.
- **Manu-mano.** Kopyahin ang isa sa mga umiiral na tema bilang batayan (tingnan sa `/usr/share/omarchy/themes`), pagkatapos ay baguhin ayon sa gusto mo.
- **Gamit ang Aether.** Hinahayaan ka ng kasamang Aether application na lumikha ng bagong tema gamit ang isang magandang GUI para paglaruan ang mga kulay at maghanap ng mga background. Simulan ito mula sa apps grid sa `Super + Alt + Space`.

### Ano ang tine-theme ng colors.toml

Ang pangunahing file na kailangan mong baguhin ay ang `colors.toml`. Tinutukoy nito ang set ng kulay na ginagamit para bumuo ng mga configuration para sa:

- Ang buong Omarchy shell (top bar, menu, mga notification, OSD, at lock screen) at Hyprland
- Ang terminal (Foot/Alacritty/Ghostty/Kitty) at btop
- Chrome at iba pang Chromium browser
- Neovim, Helix, VSCode, at Obsidian
- Mga Qt app, ang mga app icon, ang input method, at ang screen-share picker
- Ang backlight ng keyboard
- Ilang AI tool (Claude, Pi, Hermes, T3 Code, Herdr)

### Light mode

Kung gumagawa ka ng light mode na tema, itakda ang `mode = "light"` sa itaas ng `colors.toml` mo. Pagkatapos ay awtomatiko itong ipapares sa light mode para sa lahat ng app. (Gumagana rin ang paglalagay ng isang walang lamang file na tinatawag na `light.mode` sa root ng tema mo.)

### Mga screen sa boot at login

Iginuguhit ng screen na humihingi ng password ng drive sa boot, at ng login screen, ang logo ng Omarchy sa `accent` na kulay ng tema mo sa `background` nito, na nasa `foreground` ang password field at `red` para sa maling password. Wala ka nang kailangang idagdag para sa kanila, at hindi ginagamit ang `unlock.png` o `preview-unlock.png` ng isang tema. Sa mga Apple Silicon Mac, nananatili ang default na hitsura ng Omarchy sa screen ng password ng drive anuman ang tema.

### Pag-theme sa mga app na hindi sakop ng Omarchy

Kung gumagamit ka ng isang app na wala sa listahan sa itaas, maaari mong turuan ang Omarchy na i-theme ito mismo gamit ang isang template. Maglagay ng isang file sa `~/.config/omarchy/themed/` na ipinangalan sa config na binubuo nito kasama ang isang `.tpl` na extension, at isulat ang config gamit ang `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hanggang `{{ color15 }}`, at ang natitira pang palette bilang mga placeholder. Sa bawat pagpapalit mo ng tema, muling binubuo ang file gamit ang mga kulay ng temang iyon.

May isang `alacritty.toml.tpl.sample` na may kumpletong mga komento sa folder na iyon na maaari mong kopyahin. Inililista nito ang bawat variable na maaari mong gamitin, kasama ang mga modifier na `_strip` at `_rgb` para sa mga app na gusto ang kanilang mga kulay nang walang `#` o bilang decimal RGB. Mas inuuna ang mga template mo kaysa sa sariling mga template ng Omarchy, kaya maaari mo rin itong gamitin para i-override kung paano tine-theme ang isang built-in na app.

### Pamamahagi ng tema mo

Para ibahagi ang tema mo, ilagay ito sa isang pampublikong git server, tulad ng GitHub. Pagkatapos ay mai-install ito ng mga tao gamit ang _Appearance > Theme > Install_ sa menu ng Omarchy (`Super + Space`) gamit ang URL na iyon.

Pangalanan ang repo na `omarchy-[themename]-theme`, at maayos na lalabas ang tema bilang `[themename]` na lang sa menu ng pagpili ng tema pagkatapos ng pag-install. Nagiging pangalan ng directory ng tema ang `[themename]` na iyon, kaya may mga panuntunan para rito:

- Dapat itong magsimula sa isang titik, isang digit, o isang underscore.
- Maaaring maglaman ang natitirang bahagi ng mga titik, mga digit, `.`, `_`, `+`, at `-`.
- Gagawing lowercase ang mga malalaking titik para sa iyo.
- Tinatanggihan sa oras ng pag-install ang anumang iba pa, tulad ng isang espasyo, isang panipi, o isang karakter na hindi Ingles.

Kaya maayos na mai-install ang `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, at `omarchy-c++-theme`.

Maaari mong idagdag ang tema mo sa [pahina ng mga karagdagang tema](https://omarchy.org/themes/) sa pamamagitan ng pagpapadala ng isang pull request sa [omarchy-site repo](https://github.com/omacom-io/omarchy-site).

### Ano ang maaaring lamanin ng isang naka-install na tema

Dapat baguhin ng pag-install ng tema ng ibang tao kung ano ang hitsura ng desktop mo, hindi kailanman kung ano ang pinapatakbo nito. Kaya magkaiba ang pagtrato ng Omarchy sa dalawang uri ng tema:

- **Isang temang ikaw mismo ang sumulat** sa `~/.config/omarchy/themes` ay maaaring maglaman ng kahit anong gusto mo. Machine mo ito at file mo ito, at inilalapat ng Omarchy ang lahat ng iyon.
- **Isang temang na-install mula sa repo ng ibang tao** gamit ang `omarchy theme install` ay pinapanatili ang lahat ng tungkol sa kulay, at nawawala ang iilang file na magpapatakbo ng code sa machine mo.

Ano ang tinatanggal mula sa isang naka-install na tema, at bakit:

| File | Bakit ito tinatanggal |
| --- | --- |
| Anumang `.lua` file | Ang `hyprland.lua` ng isang tema ay Lua na pinapatakbo ng compositor mo sa pag-login |
| Ang mga terminal config (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Pinapangalanan ng isang terminal config ang program na sinisimulan ng terminal mo |
| `vscode.json` | Pinapangalanan nito ang isang VSCode extension na i-install |

Maliban kung may `theme.toml` ang tema, gumagana pa rin ang lahat ng iba pa nang eksakto kung paano ito isinulat ng may-akda ng tema: pinapanatili ang `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ang mga background at ang mga preview. Ang tinanggal lang ang muling binubuo mula sa `colors.toml` sa machine mo. Kaya kung namamahagi ka ng isang tema, huwag mo itong itayo sa paligid ng mga file na iyon. Ilagay ang parehong mga hitsura sa isang `theme.toml` sa halip, at gagana ang mga ito para sa lahat ng mag-i-install nito.

Nakikilala ng Omarchy ang dalawang uri sa pamamagitan ng kung may sarili itong git repo sa loob ang tema, na siyang iniiwan ng `omarchy theme install` kapag nag-clone ito.

## Isang file para sa buong tema

Kayang hawakan ng isang `theme.toml` ang lahat: ang mga kulay, kung gaano ka-see-through ang mga terminal, ang layout ng mga window, mga gap, mga sulok, mga shadow at mga animation, ang bar, menu at mga panel, ang mga mouse cursor, at ang logo sa About. Pagkatapos ay ang mga larawan na lang ang nasa tabi nito, at binabalewala ang mga mas lumang file. Kaya rin nitong hawakan ang isang light at isang dark na bersyon ng tema:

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
