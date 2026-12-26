# Paggawa ng Sarili Mong Tema

Ang tema ay isang folder sa `~/.config/omarchy/themes`. Ang puso nito ay isang file ng mga kulay, ang `colors.toml`, na ginagawang magkakatugmang mga config ng Omarchy para sa bawat app na binibigyang-tema nito. Hangga't nasa loob ng folder na iyon ang iyong tema, kasama ito sa menu ng pagpili ng tema.

May tatlong paraan para gumawa ng isa:

- **Gamit ang isang agent.** Piliin ang _Vibe Studios > Theme_ sa panel ng mga agent, buksan ang Theme Studio mula sa app launcher, o patakbuhin ang `omarchy studio theme`, at ilarawan ang isang hitsura, isang pakiramdam, o isang lugar. Iguguhit ng Theme Studio ang tema bilang isang desktop habang ginagawa ito ng iyong agent. I-click ang desktop para makita ang wallpaper nang walang mga window, baguhin mo mismo ang anumang kulay o wallpaper, at pindutin ang _Apply theme_ kapag nagustuhan mo na ito.
- **Gamit ang kamay.** Kopyahin ang isa sa mga umiiral nang tema bilang batayan (tingnan sa `/usr/share/omarchy/themes`), pagkatapos ay bagu-baguhin ito ayon sa gusto mo.
- **Gamit ang Aether.** Hinahayaan ka ng kasamang Aether application na gumawa ng bagong tema gamit ang isang kaaya-ayang GUI para paglaruan ang mga kulay at maghanap ng mga background. Simulan ito mula sa grid ng mga app sa `Super + Alt + Space`.

### Ano ang binibigyang-tema ng colors.toml

Ang pangunahing file na kailangan mong baguhin ay ang `colors.toml`. Tinutukoy nito ang hanay ng mga kulay na ginagamit para bumuo ng mga configuration para sa:

- Ang buong shell ng Omarchy (bar sa itaas, menu, mga notification, OSD, at lock screen) at Hyprland
- Ang terminal (Foot/Alacritty/Ghostty/Kitty) at btop
- Chrome at iba pang mga browser na Chromium
- Neovim, Helix, VSCode, at Obsidian
- Mga Qt na app, mga icon ng app, ang input method, at ang tagapili ng pagbabahagi ng screen
- Ang backlight ng keyboard
- Ilang tool na AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Maliwanag na mode

Kung gumagawa ka ng temang maliwanag na mode, itakda ang `mode = "light"` sa itaas ng iyong `colors.toml`. Pagkatapos, awtomatiko itong ipapares sa light mode para sa lahat ng app. (Gumagana rin ang paglalagay ng walang lamang file na tinatawag na `light.mode` sa root ng iyong tema.)

### Mga screen sa boot at pag-login

Ang screen na humihingi ng password ng drive sa boot, at ang screen sa pag-login, ay gumuguhit ng logo ng Omarchy sa kulay na `accent` ng iyong tema sa `background` nito, na ang field ng password ay nasa `foreground` nito at `red` para sa maling password. Wala nang karagdagang kailangang isama para sa mga ito, at hindi ginagamit ang `unlock.png` o `preview-unlock.png` ng isang tema. Sa mga Apple Silicon Mac, pinananatili ng screen ng password ng drive ang default na hitsura ng Omarchy anuman ang tema.

### Pagbibigay-tema sa mga app na hindi sakop ng Omarchy

Kung gumagamit ka ng app na wala sa listahan sa itaas, maaari mong turuan ang Omarchy na bigyang-tema ito mismo gamit ang isang template. Maglagay ng file sa `~/.config/omarchy/themed/` na ipinangalan sa config na nabubuo nito kasama ang extension na `.tpl`, at isulat ang config na may `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hanggang `{{ color15 }}`, at ang iba pa ng palette bilang mga placeholder. Tuwing magpapalit ka ng tema, muling nabubuo ang file gamit ang mga kulay ng temang iyon.

May isang `alacritty.toml.tpl.sample` na may kumpletong mga komento sa folder na iyon na maaari mong kopyahin. Inililista nito ang bawat variable na maaari mong gamitin, kasama ang mga modifier na `_strip` at `_rgb` para sa mga app na gusto ang kanilang mga kulay nang walang `#` o bilang decimal na RGB. Mas inuuna ang iyong mga template kaysa sa sariling mga template ng Omarchy, kaya maaari mo rin itong gamitin para baguhin kung paano binibigyang-tema ang isang built-in na app.

### Pagbabahagi ng iyong tema

Para ibahagi ang iyong tema, ilagay ito sa isang pampublikong git server, tulad ng GitHub. Pagkatapos, mai-install ito ng mga tao gamit ang _Appearance > Theme > Install_ sa menu ng Omarchy (`Super + Space`) gamit ang URL na iyon.

Pangalanan ang repo na `omarchy-[themename]-theme`, at ang tema ay maayos na ipapakita bilang `[themename]` lang sa menu ng pagpili ng tema pagkatapos ng pag-install. Ang `[themename]` na iyon ay nagiging pangalan ng directory ng tema, kaya may mga panuntunan para dito:

- Dapat itong magsimula sa isang titik, isang digit, o isang underscore.
- Ang natitira ay maaaring maglaman ng mga titik, mga digit, `.`, `_`, `+`, at `-`.
- Ang mga malaking titik ay ginagawang maliliit na titik para sa iyo.
- Anumang iba pa, tulad ng isang espasyo, isang panipi, o isang karakter na hindi Ingles, ay tinatanggihan sa oras ng pag-install.

Kaya maayos na nai-install ang `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, at `omarchy-c++-theme`.

Maaari mong ipadagdag ang iyong tema sa [pahina ng mga karagdagang tema](https://omarchy.org/themes/) sa pamamagitan ng pagpapadala ng pull request sa [repo ng omarchy-site](https://github.com/omacom-io/omarchy-site).

### Ano ang maaaring laman ng isang naka-install na tema

Dapat baguhin ng pag-install ng tema ng ibang tao kung ano ang hitsura ng iyong desktop, hindi kung ano ang pinapatakbo nito. Kaya magkaiba ang pagtrato ng Omarchy sa dalawang uri ng tema:

- **Isang temang ikaw mismo ang sumulat** sa `~/.config/omarchy/themes` ay maaaring maglaman ng anumang gusto mo. Makina mo ito at file mo ito, at inilalapat ng Omarchy ang lahat ng ito.
- **Isang temang naka-install mula sa repo ng ibang tao** gamit ang `omarchy theme install` ay pinananatili ang lahat ng bagay na tungkol sa kulay, at nawawala ang iilang file na magpapatakbo ng code sa iyong makina.

Ano ang tinatanggal mula sa isang naka-install na tema, at bakit:

| File | Bakit ito tinatanggal |
| --- | --- |
| Anumang `.lua` na file | Ang `hyprland.lua` ng isang tema ay Lua na pinapatakbo ng iyong compositor sa pag-login |
| Ang mga config ng terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Pinapangalanan ng isang config ng terminal ang programang sinisimulan ng iyong terminal |
| `vscode.json` | Pinapangalanan nito ang isang extension ng VSCode na i-i-install |

Lahat ng iba pa ay gumagana pa rin nang eksakto kung paano ito isinulat ng may-akda ng tema: ang `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, ang mga background at ang mga preview ay lahat pinananatili. Ang tinanggal lang ang muling nabubuo mula sa `colors.toml` sa iyong makina. Kaya kung nagbabahagi ka ng tema, huwag itong buuin sa paligid ng mga file na iyon.

Nakikilala ng Omarchy ang pagkakaiba ng dalawang uri sa kung may sarili bang git repo sa loob nito ang tema, na siyang iniiwan ng `omarchy theme install` kapag nag-clone ito.
