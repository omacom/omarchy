# Dotfiles

Pangunahing kino-configure ang Omarchy sa pamamagitan ng tinatawag na mga dotfile na nasa `~/.config`. Itinuturing ang mga iyon na iyong mga file para sa iyong mga pagbabago. Ang mga file na nasa `/usr/share/omarchy` ay pag-aari mismo ng Omarchy, at hindi mo dapat pinakikialaman ang mga iyon. Kung kailangan mong baguhin ang anuman sa `/usr/share/omarchy`, dapat mo itong i-overwrite sa halip sa `~/.config`.

Maaaring i-edit ang mahahalagang config nang direkta mula sa menu ng Omarchy (`Super + Space`), tulad ng _Setup > Keyboard > Keybindings_, _Setup > Input_, at _Setup > Config > [file]_. Kapag ganito mo ito ginawa, awtomatikong magre-restart pagkatapos mong isara ang editor ang anumang process na kailangang i-restart pagkatapos ng mga pag-edit sa config (Plain sa mga bagong install, Neovim sa mga makinang na-install bago ang 4.6; baguhin ito sa pamamagitan ng _Setup > Defaults > Editor_).

Narito ang listahan ng mahahalagang file sa `~/.config` at kung ano ang kinokontrol ng mga ito:

| File                  | Layunin              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Ang pangunahing config ng Hyprland. Nilo-load nito ang mga default ng Omarchy pati ang mga override file mo sa ibaba. [Matuto pa tungkol sa mga config ng Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Ang sarili mong mga keybinding at mga override sa mga default. |
| `~/.config/hypr/monitors.lua` | Mga setting ng monitor na hindi saklaw ng monitor panel, tulad ng rotation, mga dagdag na mode, o pagpapanatiling naka-off ng isang monitor. |
| `~/.config/hypr/input.lua` | Kinokontrol nito ang layout ng keyboard mo, mouse, at mga setting ng trackpad. |
| `~/.config/hypr/looknfeel.lua` | Kinokontrol nito ang mga gap, border, animation, at ang iba pang bahagi ng hitsura. |
| `~/.config/hypr/autostart.lua` | Kinokontrol nito ang mga dagdag na process na sinisimulan kasama ng session. |
| `~/.config/omarchy/shell.json` | Kinokontrol nito ang shell ng Omarchy: posisyon ng bar, layout, at mga widget, pati ang mga timing ng screensaver, lock, at idle. |
| `~/.config/foot/foot.ini` | Kinokontrol nito ang iyong terminal (foot ang default). |
| `~/.XCompose` | Tinutukoy nito ang iyong quick-access emoji at autocomplete ng pangalan/email. Siguraduhing patakbuhin ang `omarchy-restart-xcompose` pagkatapos gumawa ng mga pagbabago. |

Kung sa huli ay marami kang babaguhin para i-tweak ang sarili mong setup, magandang ideya na i-backup ang lahat ng dotfile na ito. [Mahusay na paraan ang Stow para gawin iyan](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Pagpapatakbo ng sarili mong mga app kasama ng session

Kung gusto mong may tumakbo tuwing magla-log in ka — isang sync daemon, isang chat app, sarili mong script — ilagay ito sa `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Sinisimulan niyan ang command bilang bahagi ng session, kaya maayos itong nililinis kapag nag-log out ka ulit.

### Pagpapatakbo ng mga script sa mga event ng system

Nagpapagana ang Omarchy ng mga hook sa ilang sandali, at maaari mong ikabit ang sarili mong mga script sa mga iyon. Nasa `~/.config/omarchy/hooks/<event>.d/` ang mga ito, isang directory bawat event, at tumatakbo gamit ang bash ang bawat file doon na hindi nagtatapos sa `.sample` kapag nangyari ang event:

| Event | Kailan ito tumatakbo |
| ----- | ------------ |
| `post-boot` | Kaagad pagkatapos magsimula ang desktop |
| `post-update` | Malapit sa dulo ng `omarchy update`, pagkatapos ng mga package, migration, at pag-restart ng mga service, bago i-update ang mga tool ng mise |
| `pre-refresh-pacman` | Pagkatapos muling i-sync ng `omarchy refresh pacman` ang config ng package, bago nito i-update ang mga package; pinapatakbo ito ng paglipat ng channel sa mismong hakbang ng refresh na iyon |
| `theme-set` | Pagkatapos ng pagbabago ng theme (pangalan ng theme sa `$1`) |
| `font-set` | Pagkatapos ng pagbabago ng font (pangalan ng font sa `$1`) |
| `battery-low` | Kapag mababa na ang battery (porsyento sa `$1`) |

Sa `pre-refresh-pacman` hook nabibilang ang mga custom na repository o mga linyang `IgnorePkg`, dahil tumatakbo ito bago ang transaksyon ng package. Parehong tumatakbo ang dalawa bilang iyong user. Tumatakbo ang `post-update` habang sariwa pa ang sudo authorization ng `omarchy update`, kaya hindi na muling hihingin ng isang hook na gumagamit ng `sudo` ang iyong password; tumatakbo ang `pre-refresh-pacman` kaagad pagkatapos gumamit mismo ng sudo ang `omarchy refresh pacman`.

Mayroon nang `.sample` file ang bawat isa sa mga directory na iyon na nagpapakita ng anyo ng isang hook — alisin mo ang `.sample` sa pangalan para mapagana ito. Para mag-install ng script na isinulat mo sa ibang lugar, gamitin ang `omarchy hook install post-boot ~/my-hook`, na kokopyahin ito papasok at gagawin itong executable.

### Pagdaragdag ng sarili mong mga entry sa menu

Maaaring palawakin ang menu ng Omarchy (`Super + Space`) gamit ang sarili mong mga row sa pamamagitan ng pag-edit sa `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Naka-key ang mga entry sa pamamagitan ng dotted id, at ang id ang naglalagay sa kanila sa tree, kaya lumalabas ang `personal` sa root menu at lumalabas ang `personal.notes` sa loob nito:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Gamitin mong muli ang isang umiiral na id at mai-override mo ang row na iyon sa halip na magdagdag ng bago. Kasama sa file ang lahat ng available na field na nakadokumento bilang mga comment.

### Pagdaragdag ng sarili mong mga shell export, function, at alias

Kasama ng Omarchy ang maraming ergonomic na alias at kapaki-pakinabang na function, pero napakakaraniwan na gustuhin mong magdagdag ng sarili mo. Dapat mong idagdag ang mga alias, function, at export sa `~/.bashrc`. Hindi mai-overwrite ang file na ito sa mga update. Kung gusto mong baguhin ang alinman sa mga default ng Omarchy, ligtas mo ring maidagdag ang mga ito rito.

### Pagtatakda ng mga environment variable para sa desktop

Nabibilang sa `~/.config/uwsm/env.d/` ang mga export ng desktop session. Tumatakbo ang mga file na ito bago magsimula ang iyong desktop, kaya maaari kang ibalik ng isang shell error sa login screen. Panatilihing bukas ang isang gumaganang terminal habang ine-edit ang mga ito. Para i-disable ang isang override, ilipat ito palabas ng `env.d`. Tingnan ang [pag-recover sa login](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) kung pinipigilan ng isang pagbabago ang pag-login.

### Pagbabago sa mga internal na file ng Omarchy

Tingnan mo, computer mo ito. Magagawa mo rito ang anumang gusto mo, pero ipapayo kong huwag kang gumawa ng mga pagbabago nang direkta sa mga file sa `/usr/share/omarchy`. Pag-aari sila ng pacman package ng Omarchy, kaya mai-overwrite lang ang mga pagbabago mo sa susunod na update. Mas mabuti pang i-overwrite mo na lang sa folder na `~/.config/*` ang anumang default value na hindi mo gusto.

Halos lahat ay mababago mo sa ganoong paraan, tulad ng mga default na keybinding. I-edit lang ang `~/.config/hypr/bindings.lua` para, halimbawa, palitan ang [Obsidian](https://obsidian.md/) ng [Joplin](https://joplinapp.org/) (i-install gamit ang `omarchy-pkg-add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

Inaalis ng `o.rebind` ang umiiral na binding bago idagdag ang kapalit nito. Tumatanggap ito ng parehong mga argument gaya ng `o.bind`, kabilang ang mga launch helper at mga opsyon sa binding. Gamitin ang `o.bind` para magdagdag ng binding, o ang `hl.unbind` para mag-alis ng isa nang hindi ito pinapalitan.

Kung ipipilit mong pakialaman ang mga internal na file ng Omarchy, lumipat sa dev channel sa pamamagitan ng _Update > Channel > Dev_. Ikinakabit niyan ang Omarchy sa isang git checkout ng source code sa `~/omarchy`, na malaya mong mababago nang buong puso mo. Walang sinuman dito ang magsasabi sa iyo kung ano ang gagawin!

### Pag-reset ng anumang mga pagbabago

Kung sa huli ay magulo ang mga configuration mo, maaari mong palaging ibalik ang mga ito sa mga default sa pamamagitan ng _Update > Config_ sa menu ng Omarchy. O sa pamamagitan ng pagpapatakbo ng `omarchy reinstall configs` para i-reset ang lahat.
