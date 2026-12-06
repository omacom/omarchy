# Paggawa ng Sariling Theme Mo

Ang theme ay isang folder sa `~/.config/omarchy/themes`. Ang puso nito ay isang file ng mga kulay, ang `colors.toml`, na ginagawang magkakatugmang config ng Omarchy para sa bawat app na kini-theme nito. Hangga't nasa loob ng folder na iyon ang theme mo, kasama ito sa menu ng pagpili ng theme.

May dalawang paraan para gumawa ng isa:

- **Gamit ang kamay.** Kopyahin ang isa sa mga umiiral na theme bilang base (tingnan sa `/usr/share/omarchy/themes`), pagkatapos ay baguhin ayon sa ikasasaya mo.
- **Gamit ang Aether.** Hinahayaan ka ng kasamang application na Aether na gumawa ng bagong theme gamit ang isang kaaya-ayang GUI para paglaruan ang mga kulay at maghanap ng mga background. Simulan ito mula sa apps grid sa `Super + Alt + Space`.

### Ano ang kini-theme ng colors.toml

Ang pangunahing file na kailangan mong baguhin ay ang `colors.toml`. Tinutukoy nito ang set ng kulay na ginagamit para makabuo ng mga configuration para sa:

- Ang buong Omarchy shell (top bar, menu, mga notification, OSD, at lock screen) at Hyprland
- Ang terminal (Foot/Alacritty/Ghostty/Kitty) at btop
- Chrome at iba pang Chromium browser
- Neovim, Helix, VSCode, at Obsidian
- Mga Qt app, ang mga icon ng app, ang input method, at ang screen-share picker
- Ang backlight ng keyboard
- Ilang AI tool (Claude, Pi, Hermes, T3 Code, Herdr)

### Light mode

Kung gumagawa ka ng light mode theme, itakda ang `mode = "light"` sa itaas ng `colors.toml` mo. Pagkatapos, awtomatiko itong ipapares sa light mode para sa lahat ng app. (Gumagana rin ang paglalagay ng walang lamang file na tinatawag na `light.mode` sa root ng theme mo.)

### Mga boot at login screen

Ang screen na humihingi ng password ng drive sa boot, at ang login screen, ay gumuguhit ng logo ng Omarchy sa `accent` na kulay ng theme mo sa `background` nito, na ang field ng password ay nasa `foreground` nito at `red` para sa maling password. Walang dagdag na kailangan mong isama para sa mga ito, at hindi ginagamit ang `unlock.png` o `preview-unlock.png` ng isang theme. Sa mga Apple Silicon Mac, nananatili ang default na hitsura ng Omarchy sa screen ng password ng drive anuman ang theme.

### Pag-theme ng mga app na hindi sakop ng Omarchy

Kung gumagamit ka ng app na wala sa listahan sa itaas, maaari mong turuan ang Omarchy na i-theme ito nang mag-isa gamit ang isang template. Maglagay ng file sa `~/.config/omarchy/themed/` na pinangalanan ayon sa config na bubuuin nito plus isang `.tpl` extension, at isulat ang config na may `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hanggang `{{ color15 }}`, at ang natitirang bahagi ng palette bilang mga placeholder. Sa tuwing magpapalit ka ng theme, muling bubuuin ang file gamit ang mga kulay ng theme na iyon.

May isang `alacritty.toml.tpl.sample` na may kumpletong mga komento sa folder na iyon na maaari mong pagkopyahan. Nakalista rito ang bawat variable na magagamit mo, pati ang mga modifier na `_strip` at `_rgb` para sa mga app na gusto ang kanilang mga kulay nang walang `#` o bilang decimal RGB. Nauuna ang mga template mo kaysa sa sariling template ng Omarchy, kaya magagamit mo rin ito para mapalitan kung paano kini-theme ang isang built-in na app.

### Pagbabahagi ng theme mo

Para ibahagi ang theme mo, ilagay ito sa isang pampublikong git server, tulad ng GitHub. Pagkatapos ay mai-install ito ng mga tao gamit ang _Install > Style > Theme_ sa menu ng Omarchy (`Super + Space`) gamit ang URL na iyon.

Pangalanan ang repo na `omarchy-[themename]-theme`, at maayos na ipapakita ang theme bilang `[themename]` na lang sa menu ng pagpili ng theme pagkatapos ng pag-install. Nagiging pangalan ng directory ng theme ang `[themename]` na iyon, kaya may mga patakaran para rito:

- Dapat itong magsimula sa isang titik, isang digit, o isang underscore.
- Maaaring maglaman ang natitirang bahagi ng mga titik, digit, `.`, `_`, `+`, at `-`.
- Gagawing lowercase para sa iyo ang mga malalaking titik.
- Anumang iba pa, tulad ng space, panipi, o karakter na hindi Ingles, ay tatanggihan sa oras ng pag-install.

Kaya matagumpay na mai-install ang lahat ng `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, at `omarchy-c++-theme`.

Maaari mong idagdag ang theme mo sa [pahina ng mga extra theme](https://omarchy.org/themes/) sa pamamagitan ng pagpapadala ng pull request sa [repo ng omarchy-site](https://github.com/omacom-io/omarchy-site).

### Ano ang maaaring laman ng isang naka-install na theme

Dapat baguhin ng pag-install ng theme ng iba kung ano ang hitsura ng desktop mo, hindi kailanman kung ano ang pinapatakbo nito. Kaya magkaiba ang pagtrato ng Omarchy sa dalawang uri ng theme:

- **Isang theme na ikaw mismo ang sumulat** sa `~/.config/omarchy/themes` ay maaaring maglaman ng anumang gusto mo. Makina mo ito at file mo ito, at ilalapat ng Omarchy ang lahat nito.
- **Isang theme na naka-install mula sa repo ng iba** gamit ang `omarchy theme install` ay pinapanatili ang lahat ng tungkol sa kulay, at nawawala ang iilang file na magpapatakbo ng code sa makina mo.

Ano ang tinatanggal mula sa isang naka-install na theme, at bakit:

| File | Bakit ito tinatanggal |
| --- | --- |
| Anumang `.lua` file | Ang `hyprland.lua` ng isang theme ay Lua na pinapatakbo ng compositor mo sa pag-login |
| Ang mga config ng terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Pinangalanan ng isang config ng terminal ang program na sinisimulan ng terminal mo |
| `vscode.json` | Pinangalanan nito ang isang VSCode extension na i-install |

Gumagana pa rin ang lahat ng iba pa nang eksakto kung paano ito isinulat ng may-akda ng theme: pinapanatili ang lahat ng `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ang mga background at ang mga preview. Tanging ang mga tinanggal lang ang muling bubuuin mula sa `colors.toml` sa makina mo. Kaya kung nagbabahagi ka ng theme, huwag mo itong itayo sa paligid ng mga file na iyon.

Nakikilala ng Omarchy ang dalawang uri sa pamamagitan ng kung may sariling git repo ang theme sa loob nito, na siyang iniiwan ng `omarchy theme install` kapag nag-clone ito.
