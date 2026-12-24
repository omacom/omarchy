# Mga File ng Configuration (Dotfiles)

Halos lahat tungkol sa Omarchy ay nakatakda sa mga simpleng text file, at ang pagpapalit ng iyong setup ay nangangahulugan ng pag-edit ng isa sa mga ito. Sa Linux, tinatawag ang mga ito na dotfiles, dahil nakatira ang mga ito sa mga nakatagong folder na nagsisimula ang pangalan sa isang tuldok. May dalawang lugar na kailangan mong malaman:

- `~/.config` ang naglalaman ng iyong mga file, para sa iyong mga pagbabago. Hindi sila pinakikialaman ng mga update, maliban sa bihirang pagkakataon na kailangang ibalik ng isang update ang isang config sa orihinal nito, at sa ganoong kaso ay mananatili ang iyong bersyon sa tabi nito bilang isang `.bak.<timestamp>` na file.
- `/usr/share/omarchy` ang naglalaman ng sariling mga default ng Omarchy. Huwag i-edit ang mga ito: pag-aari ang mga ito ng Omarchy package, kaya basta na lang matatabunan ang iyong mga pagbabago sa susunod na update. Para baguhin ang isang default, i-override sa halip ang halaga nito sa `~/.config`.

Ang pinakamadaling paraan para makapasok ay ang Omarchy menu (`Super + Space`): binubuksan ng _Setup > Keyboard > Keybindings_, _Setup > Input_, at _Setup > Config > [file]_ ang mga mahalagang config sa iyong editor (Plain sa mga bagong install, Neovim sa mga makinang na-install bago ang 4.6; palitan ito sa ilalim ng _Setup > Defaults > Editor_). Kapag nag-edit ka ng isang file sa ganitong paraan, awtomatikong mare-restart para sa iyo ang anumang kailangang i-restart kapag isinara mo ang editor.

### Ang mga mahalagang file

| File                  | Layunin              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Ang pangunahing config ng Hyprland. Niloload nito ang mga default ng Omarchy kasama ang iyong mga override file sa ibaba. [Matuto pa tungkol sa mga config ng Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Ang sarili mong mga hotkey at mga override sa mga default. |
| `~/.config/hypr/monitors.lua` | Mga setting ng monitor na hindi saklaw ng monitor panel, tulad ng rotation, mga karagdagang mode, o pagpapanatiling nakapatay ng isang monitor. |
| `~/.config/hypr/input.lua` | Kinokontrol nito ang layout ng iyong keyboard, mouse, at mga setting ng trackpad. |
| `~/.config/hypr/looknfeel.lua` | Kinokontrol nito ang mga gap, border, animation, at ang iba pang bahagi ng hitsura. |
| `~/.config/hypr/autostart.lua` | Kinokontrol nito ang mga karagdagang process na sinisimulan kasabay ng session. |
| `~/.config/omarchy/shell.json` | Kinokontrol nito ang Omarchy shell: posisyon ng bar, layout, at mga widget, kasama ang mga tagal para sa screensaver, lock, at idle. |
| `~/.config/foot/foot.ini` | Kinokontrol nito ang iyong terminal (foot ang default). |
| `~/.XCompose` | Tinutukoy nito ang iyong mabilisang emoji at autocomplete para sa pangalan at email. Siguraduhing patakbuhin ang `omarchy restart xcompose` pagkatapos gumawa ng mga pagbabago. |

Kung marami ka nang gagawing pagbabago para ayusin ang sarili mong setup, magandang ideya na i-back up ang lahat ng dotfiles na ito. [Mahusay na paraan ang Stow para gawin iyan](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Pag-reset sa mga default

Kung magulo na ang ginawa mo sa iyong configuration, may tatlong antas ng pag-undo, mula sa banayad hanggang sa matindi:

| Ano | Paano | Ano ang ginagawa nito |
| --- | --- | --- |
| Isang config | _Update > Config_ sa Omarchy menu | Nire-reset ang config na pipiliin mo sa default ng Omarchy |
| Lahat ng config | `omarchy reinstall configs` | Nire-reset ang bawat config sa default |
| Mga config at package | `omarchy reinstall` | Muling ini-install ang lahat ng default na Omarchy package, inilalagay ka sa stable channel (edge sa Apple Silicon), ibinababa ang anumang package na masyadong bago, at nire-reset ang lahat ng configuration file |

Tinababunan ng lahat ng tatlo ang sarili mong mga pagbabago sa mga config na nire-reset nila, kaya kopyahin muna ang anumang gusto mong panatilihin.

Kung ang problema ay nanggaling sa isang update sa halip na sa sarili mong mga pag-edit, [bumalik sa isang snapshot](48-system-snapshots.md) sa halip.

### Pagpapalit ng isang hotkey

Mababago mo ang halos bawat default mula sa `~/.config`, tulad ng mga default na hotkey. I-edit ang `~/.config/hypr/bindings.lua` para, halimbawa, palitan ang [Obsidian](https://obsidian.md/) ng [Joplin](https://joplinapp.org/) (i-install gamit ang `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

Inaalis ng `o.rebind` ang umiiral na binding bago idagdag ang kapalit nito. Tumatanggap ito ng parehong mga argument tulad ng `o.bind`, kasama ang mga launch helper at binding option. Gamitin ang `o.bind` para magdagdag ng binding, o ang `hl.unbind` para mag-alis ng isa nang hindi ito pinapalitan.

### Pagsisimula ng sarili mong mga app kasabay ng session

Kung gusto mong may tumakbo tuwing magla-login ka, tulad ng isang sync daemon, isang chat app, o sarili mong script, ilagay ito sa `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Sinisimulan nito ang command bilang bahagi ng session, kaya maayos itong nalilinis kapag nag-log out ka ulit.

### Pagdaragdag ng sarili mong mga shell export, function, at alias

May kasamang maraming ergonomic na alias at kapaki-pakinabang na function ang Omarchy, pero napakakaraniwan na gusto mong magdagdag ng sarili mo. Magdagdag ng mga alias, function, at export sa `~/.bashrc`. Hindi matatabunan ang file na ito sa mga update. Kung gusto mong baguhin ang alinman sa mga default ng Omarchy, ligtas mo ring magagawa ito dito.

### Pagtatakda ng mga environment variable para sa desktop

Ang mga variable na dapat makita ng buong desktop, kasama ang mga graphical app, ay nabibilang sa mga file sa ilalim ng `~/.config/uwsm/env.d/`. Binabasa ng Omarchy session helper ang mga Bash file na ito bago simulan ang Hyprland. Magpanatili ng gumaganang terminal na bukas habang ine-edit ang mga ito. Para i-disable ang isang override, ilabas ito mula sa `env.d`. Tingnan ang [pag-recover sa login](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) kung pipigilan ng isang pagbabago ang pag-login.

### Pagdaragdag ng sarili mong mga entry sa menu

Maaaring palawakin ang Omarchy menu (`Super + Space`) gamit ang sarili mong mga row sa pamamagitan ng pag-edit sa `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Naka-key ang mga entry sa isang dotted id, at ang id ang naglalagay sa mga ito sa tree, kaya lumalabas ang `personal` sa root menu at lumalabas ang `personal.notes` sa loob nito:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Muling gamitin ang isang umiiral na id at io-override mo ang row na iyon sa halip na magdagdag ng bago. Kasama sa file ang lahat ng available na field na nakadokumento bilang mga comment.

### Pagpapatakbo ng mga script sa mga event ng system

Nagpapagana ang Omarchy ng mga hook sa ilang sandali, at maaari mong ikabit ang sarili mong mga script sa mga ito. Nakatira ang mga ito sa `~/.config/omarchy/hooks/<event>.d/`, isang directory bawat event, at ang bawat file doon na hindi nagtatapos sa `.sample` ay tumatakbo gamit ang bash, bilang iyong user, kapag nangyari ang event:

| Event | Kailan ito tumatakbo |
| ----- | ------------ |
| `post-boot` | Kaagad pagkatapos magsimula ang desktop |
| `post-update` | Malapit sa dulo ng `omarchy update`, pagkatapos ng mga package, migration, at pag-restart ng mga service, bago i-update ang mga mise tool |
| `pre-refresh-pacman` | Pagkatapos muling i-sync ng `omarchy refresh pacman` ang package config, bago nito i-update ang mga package; pinapatakbo ito ng pagpalit ng channel sa parehong refresh step na iyon |
| `theme-set` | Pagkatapos ng pagpalit ng theme (pangalan ng theme sa `$1`) |
| `font-set` | Pagkatapos ng pagpalit ng font (pangalan ng font sa `$1`) |
| `battery-low` | Kapag mababa na ang baterya (porsyento sa `$1`) |

Mayroon nang `.sample` na file ang bawat isa sa mga directory na iyon na nagpapakita ng hugis ng isang hook. Alisin ang `.sample` mula sa pangalan para paganahin ito. Para mag-install ng script na isinulat mo sa ibang lugar, gamitin ang `omarchy hook install post-boot ~/my-hook`, na kumokopya nito papasok at ginagawa itong executable.

Dalawang paalala para sa mga package hook:

- Ang `pre-refresh-pacman` ang lugar kung saan nabibilang ang mga custom repository o mga linyang `IgnorePkg`, dahil tumatakbo ito bago ang package transaction.
- Ang isang hook na gumagamit ng `sudo` ay hindi na muling hihingi ng iyong password: tumatakbo ang `post-update` habang sariwa pa ang sudo authorization ng `omarchy update`, at tumatakbo ang `pre-refresh-pacman` kaagad pagkatapos gumamit mismo ng sudo ang `omarchy refresh pacman`.

### Pag-hack sa Omarchy mismo

Tingnan mo, computer mo ito. Magagawa mo ang anumang gusto mo rito. Pero kung pipilitin mong baguhin ang mga panloob na file ng Omarchy, huwag i-edit ang `/usr/share/omarchy`. Lumipat sa halip sa dev channel sa pamamagitan ng _Update > Channel > Dev_. Ini-link nito ang Omarchy sa isang git checkout ng source code sa `~/omarchy`, na malaya mong mababago nang buong puso. Walang sinuman dito ang magsasabi sa iyo kung ano ang dapat mong gawin!
