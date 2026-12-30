# Mga File ng Configuration (Dotfiles)

Halos lahat tungkol sa Omarchy ay nakatakda sa mga plain text file, at ang pagbabago ng iyong setup ay nangangahulugan ng pag-edit sa isa sa mga ito. Sa Linux, tinatawag ang mga itong dotfiles, dahil nakatira sila sa mga hidden folder na nagsisimula ang mga pangalan sa isang tuldok. May dalawang lugar na dapat mong malaman:

- Ang `~/.config` ang naglalaman ng iyong mga file, para sa iyong mga pagbabago. Iniiwan sila ng mga update, maliban sa bihirang pagkakataon na kailangang ibalik ng isang update ang isang config sa orihinal nito, at pagkatapos ay itinatabi ang iyong bersyon sa tabi nito bilang isang `.bak.<timestamp>` file.
- Ang `/usr/share/omarchy` ang naglalaman ng sariling mga default ng Omarchy. Huwag i-edit ang mga ito: pag-aari sila ng Omarchy package, kaya basta na lang matatabunan ang iyong mga pagbabago sa susunod na update. Para baguhin ang isang default, i-override sa halip ang halaga nito sa `~/.config`.

Ang pinakamadaling paraan para makapasok ay ang Omarchy menu (`Super + Space`): binubuksan ng _Setup > Keyboard > Keybindings_, _Setup > Hardware > Input_, at _Setup > Config > [file]_ ang mga pangunahing config sa iyong editor (Plain sa mga bagong install, Neovim sa mga makinang na-install bago ang 4.6; baguhin ito sa ilalim ng _Setup > Defaults > Editor_). Kapag nag-edit ka ng file sa ganitong paraan, anumang kailangang i-restart ay ire-restart para sa iyo kapag isinara mo ang editor.

### Ang mga pangunahing file

| File                  | Layunin              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Ang pangunahing Hyprland config. Nilo-load nito ang mga default ng Omarchy pati ang iyong mga override file sa ibaba. [Matuto pa tungkol sa mga Hyprland config](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Ang iyong sariling mga hotkey at mga override sa mga default. |
| `~/.config/hypr/monitors.lua` | Mga setting ng monitor na hindi saklaw ng monitor panel, tulad ng rotation, mga extra mode, o pagpapanatiling nakapatay ng isang monitor. |
| `~/.config/hypr/input.lua` | Kinokontrol nito ang layout ng iyong keyboard, mouse, at mga setting ng trackpad. |
| `~/.config/hypr/looknfeel.lua` | Kinokontrol nito ang mga gap, border, animation, at ang iba pa tungkol sa hitsura. |
| `~/.config/hypr/autostart.lua` | Kinokontrol nito ang mga extra process na sinisimulan kasama ng session. |
| `~/.config/omarchy/shell.json` | Kinokontrol nito ang Omarchy shell: posisyon ng bar, layout, at mga widget, pati ang screensaver, lock, at mga idle timing. |
| `~/.config/foot/foot.ini` | Kinokontrol nito ang iyong terminal (foot ang default). |
| `~/.XCompose` | Tinutukoy nito ang iyong quick-access emoji at autocomplete para sa pangalan/email. Siguraduhing patakbuhin ang `omarchy restart xcompose` pagkatapos gumawa ng mga pagbabago. |

Kung marami ka nang pagbabagong gagawin para i-tweak ang sarili mong setup, magandang ideya na i-back up ang lahat ng dotfiles na ito. [Ang Stow ay isang mahusay na paraan para gawin iyon](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Pag-reset sa mga default

Kung guluhin mo ang iyong configuration, may tatlong antas ng pag-undo, mula banayad hanggang sa matindi:

| Ano | Paano | Ano ang ginagawa nito |
| --- | --- | --- |
| Isang config | _Update > Config_ sa Omarchy menu | Nire-reset nito ang config na pipiliin mo sa default ng Omarchy |
| Lahat ng config | `omarchy reinstall configs` | Nire-reset nito ang bawat config sa default |
| Mga config at package | `omarchy reinstall` | Muling ini-install nito ang lahat ng default na Omarchy package, inilalagay ka sa stable channel (edge sa Apple Silicon), dina-downgrade ang anumang package na masyadong bago, at nire-reset ang lahat ng configuration file |

Tumatabon ang tatlo sa sarili mong mga pagbabago sa mga config na nire-reset nila, kaya kopyahin muna ang anumang gusto mong itago.

Kung ang problema ay nanggaling sa isang update sa halip na sa sarili mong mga edit, [mag-roll back sa isang snapshot](48-system-snapshots.md) sa halip.

### Pagbabago ng isang hotkey

Mababago mo halos lahat ng default mula sa `~/.config`, tulad ng mga default na hotkey. I-edit ang `~/.config/hypr/bindings.lua` para, halimbawa, palitan ang [Obsidian](https://obsidian.md/) ng [Joplin](https://joplinapp.org/) (i-install gamit ang `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

Tinatanggal ng `o.rebind` ang umiiral na binding bago idagdag ang kapalit nito. Pareho ang mga argument na tinatanggap nito sa `o.bind`, kabilang ang mga launch helper at mga binding option. Gamitin ang `o.bind` para magdagdag ng isang binding, o ang `hl.unbind` para magtanggal ng isa nang hindi ito pinapalitan.

### Pagsisimula ng sarili mong mga app kasama ng session

Kung gusto mong may tumakbo tuwing magla-log in ka, tulad ng isang sync daemon, isang chat app, o sarili mong script, ilagay ito sa `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Sinisimulan niyan ang command bilang bahagi ng session, kaya maayos itong nililinis kapag nag-log out ka ulit.

### Pagdaragdag ng sarili mong mga shell export, function, at alias

May kasamang maraming ergonomic alias at kapaki-pakinabang na function ang Omarchy, pero napakakaraniwan na gusto mong magdagdag ng sarili mo. Magdagdag ng mga alias, function, at export sa `~/.bashrc`. Hindi matatabunan ang file na ito sa mga update. Kung gusto mong baguhin ang alinman sa mga default ng Omarchy, ligtas mo rin itong magagawa dito.

### Pagtatakda ng mga environment variable para sa desktop

Ang mga variable na dapat makita ng buong desktop, kabilang ang mga graphical app, ay nabibilang sa mga file sa ilalim ng `~/.config/uwsm/env.d/`. Binabasa ng Omarchy session helper ang mga Bash file na ito bago simulan ang Hyprland. Mag-iwan ng gumaganang terminal na bukas habang ine-edit mo sila. Para i-disable ang isang override, ilabas ito sa `env.d`. Tingnan ang [pagbawi ng login](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) kung pinipigilan ng isang pagbabago ang pag-login.

### Pagdaragdag ng sarili mong mga entry sa menu

Maaaring palawakin ang Omarchy menu (`Super + Space`) gamit ang sarili mong mga row sa pamamagitan ng pag-edit sa `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Naka-key ang mga entry sa isang dotted id, at ang id ang naglalagay sa kanila sa tree, kaya lumalabas ang `personal` sa root menu at lumalabas ang `personal.notes` sa loob nito:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Muling gamitin ang isang umiiral na id at io-override mo ang row na iyon sa halip na magdagdag ng bago. Kasama sa file ang lahat ng available na field na nakadokumento bilang mga comment.

### Pagpapatakbo ng mga script sa mga system event

Nagpapaputok ang Omarchy ng mga hook sa ilang sandali, at maaari mong ikabit ang sarili mong mga script sa mga ito. Nakatira sila sa `~/.config/omarchy/hooks/<event>.d/`, isang directory bawat event, at bawat file doon na hindi nagtatapos sa `.sample` ay tumatakbo gamit ang bash, bilang iyong user, kapag nangyari ang event:

| Event | Kailan ito tumatakbo |
| ----- | ------------ |
| `post-boot` | Kaagad pagkatapos magsimula ang desktop |
| `post-update` | Malapit sa dulo ng `omarchy update`, pagkatapos ng mga package, migration, at pag-restart ng service, bago i-update ang mga mise tool |
| `pre-refresh-pacman` | Pagkatapos muling i-sync ng `omarchy refresh pacman` ang package config, bago ito mag-update ng mga package; pinapatakbo ito ng isang channel switch sa parehong refresh step na iyon |
| `theme-set` | Pagkatapos ng isang pagbabago ng theme (pangalan ng theme sa `$1`) |
| `font-set` | Pagkatapos ng isang pagbabago ng font (pangalan ng font sa `$1`) |
| `battery-low` | Kapag mababa na ang battery (porsyento sa `$1`) |

Bawat isa sa mga directory na iyon ay mayroon nang `.sample` file na nagpapakita ng hugis ng isang hook. Alisin ang `.sample` sa pangalan para paganahin ito. Para mag-install ng isang script na isinulat mo sa ibang lugar, gamitin ang `omarchy hook install post-boot ~/my-hook`, na kumokopya nito papasok at ginagawa itong executable.

Dalawang tala para sa mga package hook:

- Ang `pre-refresh-pacman` ang lugar kung saan nabibilang ang mga custom repository o mga linya ng `IgnorePkg`, dahil tumatakbo ito bago ang package transaction.
- Hindi na hihingin ulit ng isang hook na gumagamit ng `sudo` ang iyong password: tumatakbo ang `post-update` habang sariwa pa ang sudo authorization ng `omarchy update`, at tumatakbo ang `pre-refresh-pacman` kaagad pagkatapos gumamit ang `omarchy refresh pacman` ng sudo mismo.

### Pag-hack sa mismong Omarchy

Tingnan mo, computer mo ito. Magagawa mo ang anumang gusto mo dito. Pero kung ipipilit mong baguhin ang mga internal na Omarchy file, huwag i-edit ang `/usr/share/omarchy`. Lumipat sa halip sa dev channel sa pamamagitan ng _Update > Channel > Dev_. Ini-link niyan ang Omarchy sa isang git checkout ng source code sa `~/omarchy`, na malaya mong mababago nang buong puso. Wala ritong magdidikta sa iyo kung ano ang dapat mong gawin!
