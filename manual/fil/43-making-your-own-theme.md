# Paggawa ng sarili mong theme

Maaari kang magdagdag ng sarili mong mga theme sa `~/.config/omarchy/themes`. Kopyahin lang ang isa sa mga umiiral bilang base (tingnan sa `/usr/share/omarchy/themes`), pagkatapos ay baguhin ayon sa gusto mo. Hangga't nasa loob ng folder na iyon ang theme mo, isasama ito sa menu ng pagpili ng theme.

Ang pangunahing file na kailangan mong baguhin ay `colors.toml`. Iyon ang tumutukoy sa set ng kulay na gagamitin pagkatapos para bumuo ng mga configuration para sa terminal (Foot/Alacritty/Ghostty/Kitty), btop, Chrome at iba pang Chromium browser, Hyprland, Neovim, Helix, VSCode, Obsidian, mga Qt app, backlight ng keyboard, input method, screen-share picker, mga icon ng app, ilang AI tool (Claude, Pi, Hermes, T3 Code, Herdr), at buong Omarchy shell (top bar, menu, mga notification, OSD, at lock screen).

Maaari mo ring gamitin ang kasamang Aether application para gumawa ng bagong theme gamit ang magandang GUI interface para paglaruan ang mga kulay at maghanap ng mga background. Simulan lang ito mula sa app grid sa `Super + Alt + Space`.

### Ano ang maaaring laman ng naka-install na theme

Ang theme na ikaw mismo ang sumulat sa `~/.config/omarchy/themes` ay maaaring maglaman ng kahit ano — makina mo ito at file mo, at inilalapat ng Omarchy ang lahat ng iyon.

Ang theme na ini-install mo mula sa repo ng iba gamit ang `omarchy theme install` ay pinapanatili ang lahat ng tungkol sa kulay, at tinatanggal ang iilang file na magpapatakbo ng code sa makina mo: anumang `.lua` file, mga terminal config (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`), at `vscode.json`. Ang `hyprland.lua` ng theme ay Lua na pinapatakbo ng compositor mo sa pag-login, ang terminal config ang nagbibigay ng pangalan ng program na sinisimulan ng terminal mo, at ang `vscode.json` ang nagbibigay ng pangalan ng VSCode extension na i-install. Ang pag-install ng theme ng iba ay dapat magbago lang ng hitsura ng desktop mo, hindi kailanman ng pinapatakbo nito.

Ang lahat ng iba pa ay gumagana pa rin nang eksakto kung paano ito isinulat ng may-akda ng theme — pinapanatili ang `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, mga background at mga preview. Ang mga tinanggal lang ang muling bubuuin mula sa `colors.toml` sa makina mo.

Natutukoy ng Omarchy ang pagkakaiba ng dalawa batay sa kung may sarili itong git repo sa loob, na siyang iniiwan ng `omarchy theme install` kapag nag-clone ito. Kaya ang theme na isinulat mo ay mananatiling sa iyo, at ang hinila mo mula sa internet ay mananatiling mga kulay lang.

### Light mode

Kung gumagawa ka ng light mode theme, itakda ang `mode = "light"` sa itaas ng `colors.toml` mo. Pagkatapos ay awtomatiko itong ipapares sa light mode para sa lahat ng app. (Gumagana pa rin ang dating paraan ng paglalagay ng walang lamang file na tinatawag na `light.mode` sa root ng theme mo.)

### Boot at login screen

Ang screen na humihingi ng password ng drive sa boot, at ang login screen, ay gumuguhit ng logo ng Omarchy sa `accent` na kulay ng theme mo sa `background` nito, na may password field sa `foreground` nito at `red` para sa maling password. Wala nang karagdagang kailangang ipadala para sa kanila: hindi na ginagamit ng Omarchy ang `unlock.png` o `preview-unlock.png` ng theme. Sa mga Apple Silicon Mac, pinapanatili ng screen ng password ng drive ang default na hitsura ng Omarchy anuman ang theme.

### Pag-theme ng mga app na hindi saklaw ng Omarchy

Kung gumagamit ka ng app na wala sa listahang iyon, maaari mong turuan ang Omarchy na i-theme ito nang sarili mo gamit ang template. Maglagay ng file sa `~/.config/omarchy/themed/` na pinangalanan ayon sa config na bubuuin nito plus `.tpl` extension, at isulat ang config na may `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` hanggang `{{ color15 }}`, at ang natitirang palette bilang mga placeholder. Sa bawat pagpapalit mo ng theme, muling bubuuin ang file gamit ang mga kulay ng theme na iyon.

May isang `alacritty.toml.tpl.sample` na may kumpletong komento sa folder na iyon na maaari mong kopyahin — inililista nito ang bawat variable na maaari mong gamitin, plus ang `_strip` at `_rgb` modifier para sa mga app na gusto ang mga kulay nila nang walang `#` o bilang decimal RGB. Mauuna ang mga template mo kaysa sa sariling template ng Omarchy, kaya maaari mo rin itong gamitin para i-override kung paano tine-theme ang isang built-in app.

### Pamamahagi ng theme mo

Kung gusto mong ipamahagi ang theme mo para magamit ng iba, kailangan mong ilagay ito sa isang public git server, tulad ng GitHub. Pagkatapos ay mai-install ito ng mga tao gamit ang _Install > Style > Theme_ sa Omarchy menu gamit ang URL na iyon. Inirerekomenda na sundin mo ang naming convention na `omarchy-[themename]-theme`, dahil lalabas nang tama ang theme bilang `[themename]` lang sa menu ng pagpili ng theme pagkatapos ng installation.

Ang natitirang `[themename]` na iyon ang nagiging pangalan ng directory ng theme, kaya kailangang isa itong ligtas na maipasa-pasa ng Omarchy: dapat itong magsimula sa letra, digit, o underscore, at ang natitira ay maaaring maglaman ng mga letra, digit, `.`, `_`, `+`, at `-`. Gagawing lowercase ang mga capital para sa iyo, pero anumang iba pa — space, quote, character na hindi English — ay tatanggihan sa oras ng installation sa halip na gawing pangalan ng directory. Kaya ang `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, at `omarchy-c++-theme` ay lahat mai-install nang maayos.

Tandaan na kapag na-install na ito mula sa isang repo, anumang `.lua`, terminal config o `vscode.json` na kasama nito ay tatanggalin, kaya huwag mong itayo ang theme sa paligid ng mga iyon.

Maaari mong idagdag ang theme mo sa [pahina ng extra themes](https://omarchy.org/themes/) sa pamamagitan ng pagpapadala ng pull request sa [omarchy-site repo](https://github.com/omacom-io/omarchy-site).
