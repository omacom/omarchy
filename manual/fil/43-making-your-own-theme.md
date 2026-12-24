# Paggawa ng Sariling Theme Mo

Ang theme ay isang folder sa `~/.config/omarchy/themes`. Ang puso nito ay isang file ng mga kulay, ang `colors.toml`, na ginagawang magkatugmang mga config ng Omarchy para sa bawat app na kini-theme nito. Hangga't nasa loob ng folder na iyon ang theme mo, kasama ito sa menu ng pagpili ng theme.

May tatlong paraan para gumawa ng isa:

- **Gamit ang isang agent.** Piliin ang _Make something cool > Theme_ sa agents panel, buksan ang Theme Studio mula sa app launcher, o patakbuhin ang `omarchy studio theme`, at ilarawan ang isang hitsura, isang mood, o isang lugar. Iginuguhit ng Theme Studio ang theme bilang isang desktop habang ginagawa ito ng agent mo. I-click ang desktop para makita ang wallpaper nang walang mga window, baguhin ang anumang kulay o wallpaper mismo, at pindutin ang _Apply theme_ kapag nagustuhan mo na ito.
- **Manu-mano.** Kopyahin ang isa sa mga kasalukuyang theme bilang basehan (tumingin sa `/usr/share/omarchy/themes`), tapos ay baguhin hanggang sa ikalugod mo.
- **Gamit ang Aether.** Hinahayaan ka ng kasamang application na Aether na gumawa ng bagong theme gamit ang isang kaaya-ayang GUI para paglaruan ang mga kulay at maghanap ng mga background. Simulan ito mula sa apps grid sa `Super + Alt + Space`.

### Kung ano ang kini-theme ng colors.toml

Ang pangunahing file na kailangan mong baguhin ay ang `colors.toml`. Tinutukoy nito ang set ng mga kulay na ginagamit para makabuo ng mga configuration para sa:

- Ang buong Omarchy shell (top bar, menu, mga notification, OSD, at lock screen) at Hyprland
- Ang terminal (Foot/Alacritty/Ghostty/Kitty) at btop
- Chrome at iba pang Chromium browser
- Neovim, Helix, VSCode, at Obsidian
- Mga Qt app, ang mga icon ng app, ang input method, at ang screen-share picker
- Ang backlight ng keyboard
- Ilang AI tool (Claude, Pi, Hermes, T3 Code, Herdr)

### Light mode

Kung gumagawa ka ng light mode theme, itakda ang `mode = "light"` sa itaas ng iyong `colors.toml`. Pagkatapos, awtomatiko itong ipapares sa light mode para sa lahat ng app. (Gumagana rin ang paglagay ng walang lamang file na tinatawag na `light.mode` sa root ng theme mo.)

### Mga screen sa boot at login

Ang screen na humihingi ng password ng drive sa boot, at ang login screen, ay nagguguhit ng logo ng Omarchy sa kulay na `accent` ng theme mo sa `background` nito, na nasa `foreground` ang field ng password at `red` para sa maling password. Walang anumang extra na kailangang isama para sa kanila, at hindi ginagamit ang `unlock.png` o `preview-unlock.png` ng isang theme. Sa mga Apple Silicon Mac, pinananatili ng screen ng password ng drive ang default na hitsura ng Omarchy anuman ang theme.

### Pag-theme sa mga app na hindi saklaw ng Omarchy

Kung gumagamit ka ng app na wala sa listahan sa itaas, maaari mong turuan ang Omarchy na i-theme ito mismo gamit ang isang template. Maglagay ng file sa `~/.config/omarchy/themed/` na ipinangalan sa config na nabubuo nito kasama ang isang `.tpl` extension, at isulat ang config gamit ang `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hanggang `{{ color15 }}`, at ang natitira pang palette bilang mga placeholder. Tuwing magpapalit ka ng theme, muling nabubuo ang file gamit ang mga kulay ng theme na iyon.

May isang `alacritty.toml.tpl.sample` na may buong mga komento sa folder na iyon na maaari mong kopyahin. Inililista nito ang bawat variable na magagamit mo, kasama ang mga modifier na `_strip` at `_rgb` para sa mga app na gusto ang kanilang mga kulay nang walang `#` o bilang decimal RGB. Inuuna ang mga template mo kaysa sa sariling template ng Omarchy, kaya magagamit mo rin ito para mapalitan kung paano kini-theme ang isang built-in na app.

### Pamamahagi ng theme mo

Para maibahagi ang theme mo, ilagay ito sa isang pampublikong git server, tulad ng GitHub. Pagkatapos, mai-install ito ng mga tao gamit ang _Install > Style > Theme_ sa menu ng Omarchy (`Super + Space`) gamit ang URL na iyon.

Pangalanan ang repo na `omarchy-[themename]-theme`, at maayos na ipapakita ang theme bilang `[themename]` lang sa menu ng pagpili ng theme pagkatapos ng pag-install. Nagiging pangalan ng directory ng theme ang `[themename]` na iyon, kaya may mga panuntunan para dito:

- Kailangan nitong magsimula sa isang letra, isang digit, o isang underscore.
- Maaaring maglaman ang natitira ng mga letra, digit, `.`, `_`, `+`, at `-`.
- Gagawing lowercase para sa iyo ang malalaking letra.
- Anumang iba pa, tulad ng espasyo, panipi, o karakter na hindi Ingles, ay tatanggihan sa panahon ng pag-install.

Kaya maayos na mai-install ang `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, at `omarchy-c++-theme`.

Maaari mong idagdag ang theme mo sa [pahina ng mga extra theme](https://omarchy.org/themes/) sa pamamagitan ng pagpapadala ng pull request sa [repo ng omarchy-site](https://github.com/omacom-io/omarchy-site).

### Kung ano ang maaaring laman ng isang naka-install na theme

Ang pag-install ng theme ng ibang tao ay dapat magbago sa hitsura ng desktop mo, hinding-hindi sa kung ano ang pinapatakbo nito. Kaya magkaiba ang pagtrato ng Omarchy sa dalawang uri ng theme:

- **Theme na ikaw mismo ang sumulat** sa `~/.config/omarchy/themes` ay maaaring maglaman ng kahit anong gusto mo. Makina mo ito at file mo, at inilalapat ng Omarchy ang lahat ng iyon.
- **Theme na naka-install mula sa repo ng ibang tao** gamit ang `omarchy theme install` ay pinapanatili ang lahat ng tungkol sa kulay, at nawawalan ng iilang file na magpapatakbo ng code sa makina mo.

Kung ano ang tinatanggal mula sa isang naka-install na theme, at kung bakit:

| File | Bakit ito tinatanggal |
| --- | --- |
| Anumang `.lua` file | Ang `hyprland.lua` ng isang theme ay Lua na pinapatakbo ng compositor mo sa pag-login |
| Ang mga config ng terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Pinapangalanan ng config ng terminal ang program na sinisimulan ng terminal mo |
| `vscode.json` | Pinapangalanan nito ang isang VSCode extension na i-install |

Gumagana pa rin nang eksakto tulad ng isinulat ito ng may-akda ng theme ang lahat ng iba pa: pinapanatili lahat ang `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ang mga background at ang mga preview. Tanging ang tinanggal lang ang muling nabubuo mula sa `colors.toml` sa makina mo. Kaya kung namamahagi ka ng theme, huwag itong itayo sa paligid ng mga file na iyon.

Natutukoy ng Omarchy ang pagkakaiba ng dalawang uri batay sa kung may sarili itong git repo sa loob ang theme, na siyang iniiwan ng `omarchy theme install` kapag nagko-clone ito.
