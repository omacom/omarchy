# Paggawa ng Sariling Theme Mo

Ang theme ay isang folder sa `~/.config/omarchy/themes`. Ang puso nito ay isang file ng mga kulay, ang `colors.toml`, na ginagawang magkakatugmang config ng Omarchy para sa bawat app na kini-theme nito. Hangga't nasa loob ng folder na iyon ang theme mo, kasama ito sa menu ng pagpili ng theme.

May tatlong paraan para gumawa ng isa:

- **Kasama ang isang agent.** Piliin ang _Vibe Studios > Theme_ sa panel ng mga agent, buksan ang Theme Studio mula sa app launcher, o patakbuhin ang `omarchy studio theme`, at ilarawan ang isang hitsura, isang mood, o isang lugar. Iginuguhit ng Theme Studio ang theme bilang isang desktop habang ginagawa ito ng agent mo. I-click ang desktop para makita ang menu at mga panel, at ulitin para makita lang ang wallpaper, baguhin mismo ang anumang kulay o wallpaper, at pindutin ang _Apply theme_ kapag nagustuhan mo na ito. Lagyan ng tsek ang _A full theme_ para makakuha ng isang theme na may lahat ng maaaring lamanin ng isang theme: light at dark, mga sulok ng window, mga puwang at border, mga animation, mga see-through na terminal, mga menu, mga cursor, at mga logo. Ipinapakita ng _In this theme_ kung ano ang mayroon ang isang theme at idinaragdag kung ano ang kulang nito, kaya maaaring lumago ang isang simpleng theme sa ibang pagkakataon.
- **Manu-mano.** Kopyahin ang isa sa mga umiiral nang theme bilang base (tingnan sa `/usr/share/omarchy/themes`), pagkatapos ay baguhin ayon sa ikasisiya mo.
- **Kasama ang Aether.** Hinahayaan ka ng kasamang Aether application na gumawa ng bagong theme gamit ang isang magandang GUI para paglaruan ang mga kulay at maghanap ng mga background. Simulan ito mula sa apps grid sa `Super + Alt + Space`.

### Ano ang kini-theme ng colors.toml

Ang pangunahing file na kailangan mong baguhin ay `colors.toml`. Tinutukoy nito ang set ng kulay na ginagamit para bumuo ng mga configuration para sa:

- Ang buong Omarchy shell (top bar, menu, mga notification, OSD, at lock screen) at Hyprland
- Ang terminal (Foot/Alacritty/Ghostty/Kitty) at btop
- Ang Chrome at iba pang Chromium browser
- Ang Neovim, Helix, VSCode, at Obsidian
- Mga Qt app, mga icon ng app, ang input method, at ang screen-share picker
- Ang backlight ng keyboard
- Ilang AI tool (Claude, Pi, Hermes, T3 Code, Herdr)

### Light mode

Kung gumagawa ka ng light mode theme, itakda ang `mode = "light"` sa itaas ng `colors.toml` mo. Pagkatapos ay awtomatiko itong ipapares sa light mode para sa lahat ng app. (Gumagana rin ang paglalagay ng walang lamang file na tinatawag na `light.mode` sa root ng theme mo.)

### Mga screen sa boot at login

Ang screen na humihingi ng password ng drive sa boot, at ang login screen, ay iginuguhit ang Omarchy logo sa `accent` na kulay ng theme mo sa `background` nito, kasama ang password field sa `foreground` nito at `red` para sa maling password. Walang karagdagang kailangang ipadala para sa kanila, at hindi ginagamit ang `unlock.png` o `preview-unlock.png` ng isang theme. Sa mga Apple Silicon Mac, pinapanatili ng screen ng password ng drive ang default na hitsura ng Omarchy anuman ang theme.

### Tunog sa startup

Maaaring salubungin ka ng isang theme ng isang tunog kapag nag-log in ka. Magdagdag ng `startup.mp3`, `startup.ogg` o `startup.wav` na mga dalawang segundo sa root ng theme mo; ang anumang lagpas sa dalawa at kalahating segundo ay pinuputol. Naka-off ang mga tunog sa startup hanggang i-on mo ang mga ito sa ilalim ng _Appearance > Sounds > Startup_, na pinapatugtog din ang tunog ng kasalukuyang theme para marinig mo ito. Para marinig ito ulit, patakbuhin ang `omarchy theme startup sound play`.

### Pag-theme sa mga app na hindi sakop ng Omarchy

Kung gumagamit ka ng app na wala sa listahan sa itaas, maaari mong turuan ang Omarchy na i-theme ito mismo gamit ang isang template. Maglagay ng file sa `~/.config/omarchy/themed/` na ipinangalan sa config na nabubuo nito kasama ang `.tpl` extension, at isulat ang config na may `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hanggang `{{ color15 }}`, at ang natitira pang palette bilang mga placeholder. Tuwing magpapalit ka ng theme, muling nabubuo ang file gamit ang mga kulay ng theme na iyon.

May isang `alacritty.toml.tpl.sample` na may buong komento sa folder na iyon na maaari mong kopyahan. Inililista nito ang bawat variable na maaari mong gamitin, kasama ang mga modifier na `_strip` at `_rgb` para sa mga app na gusto ang kanilang mga kulay nang walang `#` o bilang decimal RGB. Inuuna ang mga template mo kaysa sa sariling template ng Omarchy, kaya maaari mo rin itong gamitin para i-override kung paano kini-theme ang isang built-in na app.

### Pamamahagi ng theme mo

Para ibahagi ang theme mo, ilagay ito sa isang public git server, tulad ng GitHub. Pagkatapos ay mai-install ito ng mga tao gamit ang _Appearance > Theme > Install_ sa Omarchy menu (`Super + Space`) gamit ang URL na iyon.

Pangalanan ang repo na `omarchy-[themename]-theme`, at ipinapakita nang tama ang theme bilang `[themename]` lang sa menu ng pagpili ng theme pagkatapos ng pag-install. Nagiging pangalan ng directory ng theme ang `[themename]` na iyon, kaya may mga panuntunan para dito:

- Dapat itong magsimula sa isang titik, isang digit, o isang underscore.
- Maaaring maglaman ang natitira ng mga titik, digit, `.`, `_`, `+`, at `-`.
- Ginagawang lowercase para sa iyo ang mga malaking titik.
- Ang anumang iba pa, tulad ng space, quote, o character na hindi English, ay tinatanggihan sa oras ng pag-install.

Kaya maayos na nai-install ang `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, at `omarchy-c++-theme`.

Maaari mong idagdag ang theme mo sa [pahina ng mga extra theme](https://omarchy.org/themes/) sa pamamagitan ng pagpapadala ng pull request sa [omarchy-site repo](https://github.com/omacom-io/omarchy-site).

### Ano ang maaaring lamanin ng isang naka-install na theme

Ang pag-install ng theme ng ibang tao ay dapat magbago sa hitsura ng desktop mo, hindi kailanman sa kung ano ang pinapatakbo nito. Kaya magkaiba ang pagtrato ng Omarchy sa dalawang uri ng theme:

- **Isang theme na ikaw mismo ang sumulat** sa `~/.config/omarchy/themes` ay maaaring maglaman ng anumang gusto mo. Makina mo ito at file mo, at inilalapat ng Omarchy ang lahat nito.
- **Isang theme na naka-install mula sa repo ng ibang tao** gamit ang `omarchy theme install` ay pinapanatili ang lahat ng tungkol sa kulay, at nawawala ang iilang file na magpapatakbo ng code sa makina mo.

Ano ang tinatanggal mula sa isang naka-install na theme, at bakit:

| File | Bakit ito tinatanggal |
| --- | --- |
| Anumang `.lua` file | Ang `hyprland.lua` ng isang theme ay Lua na pinapatakbo ng compositor mo sa pag-login |
| Ang mga config ng terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Pinapangalanan ng isang config ng terminal ang programang sinisimulan ng terminal mo |
| `vscode.json` | Pinapangalanan nito ang isang VSCode extension na i-install |

Maliban kung may `theme.toml` ang theme, gumagana pa rin ang lahat ng iba pa nang eksakto kung paano ito isinulat ng may-akda ng theme: pinapanatili ang `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ang mga background at ang mga preview. Ang tinanggal lang ang muling nabubuo mula sa `colors.toml` sa makina mo. Kaya kung namamahagi ka ng theme, huwag itong buuin sa paligid ng mga file na iyon. Ilagay ang parehong hitsura sa isang `theme.toml` sa halip, at gagana ang mga ito para sa lahat ng mag-i-install nito.

Nakikilala ng Omarchy ang dalawang uri sa pamamagitan ng kung may sariling git repo sa loob nito ang theme, na siyang iniiwan ng `omarchy theme install` kapag nag-clone ito.

## Isang file para sa buong theme

Maaaring lamanin ng isang `theme.toml` ang lahat: ang mga kulay, kung gaano ka-see-through ang mga terminal, ang layout ng mga window, mga puwang, mga sulok, mga shadow at mga animation, ang bar, menu at mga panel, ang mga cursor ng mouse, at ang logo sa About. Pagkatapos ay ang mga larawan lang ang katabi nito, at binabalewala ang mga mas lumang file. Maaari rin itong maglaman ng light at dark na bersyon ng theme:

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
