# Paggawa ng Sarili Mong Tema

Ang tema ay isang folder sa `~/.config/omarchy/themes`. Ang puso nito ay isang file ng mga kulay, ang `colors.toml`, na ginagawang magkakatugmang mga config ng Omarchy para sa bawat app na tinetema nito. Hangga't nasa loob ng folder na iyon ang tema mo, kasama ito sa menu ng pagpili ng tema.

May tatlong paraan para gumawa ng isa:

- **Gamit ang isang agent.** Piliin ang _Vibe Studios > Theme_ sa agents panel, buksan ang Theme Studio mula sa app launcher, o patakbuhin ang `omarchy studio theme`, at ilarawan ang isang hitsura, isang mood, o isang lugar. Iginuguhit ng Theme Studio ang tema bilang isang desktop habang ginagawa ito ng agent mo. I-click ang desktop para makita ang wallpaper nang walang mga window, baguhin mo mismo ang anumang kulay o wallpaper, at pindutin ang _Apply theme_ kapag nagustuhan mo na ito.
- **Manu-mano.** Kopyahin ang isa sa mga umiiral nang tema bilang base (tingnan sa `/usr/share/omarchy/themes`), pagkatapos ay baguhin ito ayon sa ikasasaya mo.
- **Gamit ang Aether.** Hinahayaan ka ng kasamang Aether application na gumawa ng bagong tema gamit ang isang magandang GUI para paglaruan ang mga kulay at maghanap ng mga background. Simulan ito mula sa apps grid sa `Super + Alt + Space`.

### Ano ang tinetema ng colors.toml

Ang pangunahing file na kailangan mong baguhin ay ang `colors.toml`. Tinutukoy nito ang set ng mga kulay na ginagamit para bumuo ng mga configuration para sa:

- Ang buong Omarchy shell (top bar, menu, mga notification, OSD, at lock screen) at Hyprland
- Ang terminal (Foot/Alacritty/Ghostty/Kitty) at btop
- Chrome at iba pang mga Chromium browser
- Neovim, Helix, VSCode, at Obsidian
- Mga Qt app, ang mga icon ng app, ang input method, at ang screen-share picker
- Ang backlight ng keyboard
- Ilang AI tools (Claude, Pi, Hermes, T3 Code, Herdr)

### Light mode

Kung gumagawa ka ng temang light mode, itakda ang `mode = "light"` sa itaas ng `colors.toml` mo. Pagkatapos ay awtomatiko itong ipapares sa light mode para sa lahat ng app. (Gumagana rin ang paglalagay ng isang walang lamang file na tinatawag na `light.mode` sa root ng tema mo.)

### Mga screen sa boot at pag-login

Iginuguhit ng screen na humihingi ng password ng drive sa boot, at ng login screen, ang logo ng Omarchy sa kulay na `accent` ng tema mo sa `background` nito, kasama ang field ng password sa `foreground` nito at `red` para sa maling password. Wala nang karagdagang kailangang ibahagi para sa mga ito, at hindi ginagamit ang `unlock.png` o `preview-unlock.png` ng isang tema. Sa mga Apple Silicon Mac, nananatili ang default na hitsura ng Omarchy sa screen ng password ng drive anuman ang tema.

### Tunog sa startup

Maaaring salubungin ka ng isang tema ng isang tunog kapag nag-log in ka. Magdagdag ng `startup.mp3`, `startup.ogg` o `startup.wav` na humigit-kumulang dalawang segundo sa root ng tema mo; puputulin ang anumang lampas sa dalawa at kalahating segundo. Naka-off ang mga tunog sa startup hanggang i-on mo ang mga ito sa ilalim ng _Appearance > Sounds > Startup_, na tumutugtog din sa tunog ng kasalukuyang tema para marinig mo ito. Para marinig itong muli, patakbuhin ang `omarchy theme startup sound play`.

### Pagtetema sa mga app na hindi saklaw ng Omarchy

Kung gumagamit ka ng app na wala sa listahan sa itaas, maaari mong turuan ang Omarchy na itema ito mismo gamit ang isang template. Maglagay ng file sa `~/.config/omarchy/themed/` na pinangalanan ayon sa config na bubuuin nito at dinagdagan ng `.tpl` extension, at isulat ang config gamit ang `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hanggang `{{ color15 }}`, at ang iba pa sa palette bilang mga placeholder. Sa bawat pagpapalit mo ng tema, muling bubuuin ang file gamit ang mga kulay ng temang iyon.

May isang `alacritty.toml.tpl.sample` na may kumpletong mga komento sa folder na iyon na maaari mong pagmulan ng kopya. Inililista nito ang bawat variable na maaari mong gamitin, pati ang mga modifier na `_strip` at `_rgb` para sa mga app na gusto ang kanilang mga kulay nang walang `#` o bilang decimal RGB. Mas inuuna ang mga template mo kaysa sa sariling mga template ng Omarchy, kaya maaari mo ring gamitin ito para i-override kung paano tinetema ang isang built-in na app.

### Pagbabahagi ng tema mo

Para ibahagi ang tema mo, ilagay ito sa isang public na git server, tulad ng GitHub. Pagkatapos ay mai-install ito ng mga tao gamit ang _Appearance > Theme > Install_ sa menu ng Omarchy (`Super + Space`) gamit ang URL na iyon.

Pangalanan ang repo na `omarchy-[themename]-theme`, at lalabas nang tama ang tema bilang `[themename]` lang sa menu ng pagpili ng tema pagkatapos ng pag-install. Ang `[themename]` na iyon ang magiging pangalan ng directory ng tema, kaya may mga panuntunan para dito:

- Dapat itong magsimula sa isang letra, isang digit, o isang underscore.
- Maaaring maglaman ang natitirang bahagi ng mga letra, digit, `.`, `_`, `+`, at `-`.
- Gagawing lowercase para sa iyo ang mga malalaking letra.
- Ang anumang iba pa, tulad ng space, quote, o karakter na hindi English, ay tatanggihan sa oras ng pag-install.

Kaya maayos na mai-install ang `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, at `omarchy-c++-theme`.

Maaari mong idagdag ang tema mo sa [pahina ng mga extra na tema](https://omarchy.org/themes/) sa pamamagitan ng pagpapadala ng pull request sa [repo ng omarchy-site](https://github.com/omacom-io/omarchy-site).

### Ano ang maaaring laman ng isang naka-install na tema

Dapat baguhin ng pag-install ng tema ng ibang tao kung ano ang hitsura ng desktop mo, hindi kung ano ang pinapatakbo nito. Kaya iba ang pagtrato ng Omarchy sa dalawang uri ng tema:

- **Isang temang ikaw mismo ang nagsulat** sa `~/.config/omarchy/themes` ay maaaring maglaman ng anumang gusto mo. Makina mo ito at file mo ito, at inilalapat ng Omarchy ang lahat nito.
- **Isang temang na-install mula sa repo ng ibang tao** gamit ang `omarchy theme install` ay pinapanatili ang lahat ng tungkol sa kulay, at nawawala ang iilang file na magpapatakbo ng code sa makina mo.

Ano ang tinatanggal mula sa isang naka-install na tema, at bakit:

| File | Bakit ito tinatanggal |
| --- | --- |
| Anumang `.lua` file | Ang `hyprland.lua` ng isang tema ay Lua na pinapatakbo ng compositor mo sa pag-login |
| Ang mga terminal config (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Sinasabi ng isang terminal config kung aling program ang sisimulan ng terminal mo |
| `vscode.json` | Pinapangalanan nito ang isang VSCode extension na i-install |

Maliban kung may `theme.toml` ang tema, gumagana pa rin nang eksakto ang lahat ng iba pa ayon sa isinulat ng may-akda ng tema: pinapanatili ang `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ang mga background at ang mga preview. Tanging ang mga tinanggal lang ang muling bubuuin mula sa `colors.toml` sa makina mo. Kaya kung nagbabahagi ka ng tema, huwag mo itong buuin sa paligid ng mga file na iyon. Ilagay sa halip ang parehong mga hitsura sa isang `theme.toml`, at gagana ang mga ito para sa lahat ng mag-i-install nito.

Nakikilala ng Omarchy ang dalawang uri batay sa kung may sarili itong git repo sa loob nito ang tema, na siyang iniiwan ng `omarchy theme install` kapag nag-clone ito.

## Isang file para sa buong tema

Maaaring lamanin ng isang `theme.toml` ang lahat: ang mga kulay, kung gaano ka-see-through ang mga terminal, ang layout ng mga window, ang mga gap, corner, shadow at animation, ang bar, menu at mga panel, ang mga mouse cursor, at ang logo sa About. Pagkatapos ay ang mga larawan lang ang katabi nito, at hindi na papansinin ang mga mas lumang file. Maaari rin nitong lamanin ang isang light at isang dark na bersyon ng tema:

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

Lumipat sa pagitan ng mga ito gamit ang `omarchy theme mode light` at `omarchy theme mode dark`. [Nakalista dito ang bawat setting](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
