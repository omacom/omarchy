# Mga File ng Configuration (Dotfiles)

Halos lahat tungkol sa Omarchy ay nakatakda sa mga plain text file, at ang pagbabago sa iyong setup ay nangangahulugang pag-edit sa isa sa mga ito. Sa Linux, tinatawag ang mga ito na dotfile, dahil nasa mga nakatagong folder ang mga ito na nagsisimula ang pangalan sa tuldok. May dalawang lugar na dapat mong malaman:

- `~/.config` ang naglalaman ng iyong mga file, para sa iyong mga pagbabago. Hindi ito pinakikialaman ng mga update, maliban sa bihirang pagkakataon na kailangang ibalik ng isang update ang isang config sa orihinal nito, at sa ganoong kaso ay mananatili ang iyong bersyon sa tabi nito bilang isang `.bak.<timestamp>` file.
- `/usr/share/omarchy` ang naglalaman ng sariling mga default ng Omarchy. Huwag mong i-edit ang mga ito: pag-aari ang mga ito ng Omarchy package, kaya basta na lang mapapatungan ang iyong mga pagbabago sa susunod na update. Para baguhin ang isang default, i-override na lang ang halaga nito sa `~/.config`.

Pinakamadaling makapasok sa pamamagitan ng Omarchy menu (`Super + Space`): binubuksan ng _Setup > Keyboard > Keybindings_, _Setup > Input_, at _Setup > Config > [file]_ ang mahahalagang config sa iyong editor (Plain sa mga bagong install, Neovim sa mga makinang na-install bago ang 4.6; baguhin ito sa _Setup > Defaults > Editor_). Kapag nag-edit ka ng isang file sa ganitong paraan, anumang kailangang i-restart ay ire-restart para sa iyo kapag isinara mo ang editor.

### Ang mahahalagang file

| File                  | Layunin              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Ang pangunahing config ng Hyprland. Nilo-load nito ang mga default ng Omarchy kasama ang iyong mga override file sa ibaba. [Matuto pa tungkol sa mga config ng Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Ang sarili mong mga hotkey at mga override sa mga default. |
| `~/.config/hypr/monitors.lua` | Mga setting ng monitor na hindi sakop ng monitor panel, tulad ng rotation, mga extra mode, o pagpapanatiling nakapatay sa isang monitor. |
| `~/.config/hypr/input.lua` | Kontrolado nito ang layout ng iyong keyboard, mouse, at mga setting ng trackpad. |
| `~/.config/hypr/looknfeel.lua` | Kontrolado nito ang mga gap, border, animation, at ang iba pang bahagi ng hitsura. |
| `~/.config/hypr/autostart.lua` | Kontrolado nito ang mga extra na prosesong sinisimulan kasama ng session. |
| `~/.config/omarchy/shell.json` | Kontrolado nito ang shell ng Omarchy: posisyon ng bar, layout, at mga widget, pati na rin ang mga timing ng screensaver, lock, at idle. |
| `~/.config/foot/foot.ini` | Kontrolado nito ang iyong terminal (foot ang default). |
| `~/.XCompose` | Tinutukoy nito ang iyong quick-access na emoji at autocomplete para sa pangalan/email. Siguraduhing patakbuhin ang `omarchy restart xcompose` pagkatapos gumawa ng mga pagbabago. |

Kung marami ka nang pagbabagong gagawin para ayusin ang sarili mong setup, magandang ideya na i-back up ang lahat ng dotfile na ito. [Magandang paraan ang Stow para gawin iyon](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Pag-reset sa mga default

Kung nagkagulo ang iyong configuration, may tatlong antas ng pag-undo, mula sa banayad hanggang sa matindi:

| Ano | Paano | Ano ang ginagawa nito |
| --- | --- | --- |
| Isang config | _Update > Config_ sa Omarchy menu | Nire-reset nito ang config na pipiliin mo sa default ng Omarchy |
| Lahat ng config | `omarchy reinstall configs` | Nire-reset nito ang bawat config sa default |
| Mga config at package | `omarchy reinstall` | Nire-reinstall nito ang lahat ng default na Omarchy package, inilalagay ka sa stable channel (edge sa Apple Silicon), dina-downgrade ang anumang package na masyadong bago, at nire-reset ang lahat ng configuration file |

Pinapatungan ng lahat ng tatlo ang sarili mong mga pagbabago sa mga config na nire-reset ng mga ito, kaya kopyahin mo muna ang anumang gusto mong panatilihin.

Kung galing ang problema sa isang update at hindi sa sarili mong mga pag-edit, [bumalik sa isang snapshot](48-system-snapshots.md) na lang.

### Pagbabago ng isang hotkey

Mababago mo ang halos bawat default mula sa `~/.config`, tulad ng mga default na hotkey. I-edit ang `~/.config/hypr/bindings.lua` para, halimbawa, palitan ang [Obsidian](https://obsidian.md/) ng [Joplin](https://joplinapp.org/) (i-install gamit ang `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

Tinatanggal ng `o.rebind` ang umiiral na binding bago idagdag ang kapalit nito. Tumatanggap ito ng parehong mga argument gaya ng `o.bind`, kabilang ang mga launch helper at binding option. Gamitin ang `o.bind` para magdagdag ng binding, o ang `hl.unbind` para magtanggal ng isa nang hindi ito pinapalitan.

### Pagsisimula ng sarili mong mga app kasama ng session

Kung gusto mong may tumakbo tuwing magla-log in ka, tulad ng isang sync daemon, isang chat app, o sarili mong script, ilagay ito sa `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Sinisimulan niyon ang command bilang bahagi ng session, kaya maayos itong nililinis kapag nag-log out ka ulit.

### Pagdaragdag ng sarili mong mga shell export, function, at alias

May kasamang maraming ergonomic na alias at kapaki-pakinabang na function ang Omarchy, pero napakakaraniwan na gustuhin mong magdagdag ng sarili mo. Magdagdag ng mga alias, function, at export sa `~/.bashrc`. Hindi mapapatungan ang file na ito sa mga update. Kung gusto mong baguhin ang anumang default ng Omarchy, ligtas mo rin itong magagawa rito.

### Pagtatakda ng mga environment variable para sa desktop

Ang mga variable na dapat makita ng buong desktop, hindi lang ng iyong terminal, ay nabibilang sa mga file sa ilalim ng `~/.config/uwsm/env.d/` (UWSM ang session manager na nagsisimula sa desktop). Tumatakbo ang mga file na ito bago magsimula ang iyong desktop, kaya maaaring ibalik ka ng isang shell error sa isa sa mga ito sa login screen. Panatilihing nakabukas ang isang gumaganang terminal habang ine-edit mo ang mga ito. Para i-disable ang isang override, ilipat ito palabas ng `env.d`. Tingnan ang [pag-recover sa login](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) kung pinipigilan ng isang pagbabago ang pag-login.

### Pagdaragdag ng sarili mong mga menu entry

Maaaring palawakin ang Omarchy menu (`Super + Space`) gamit ang sarili mong mga row sa pamamagitan ng pag-edit sa `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Naka-key ang mga entry sa isang dotted id, at ang id ang naglalagay sa mga ito sa tree, kaya lumalabas ang `personal` sa root menu at lumalabas ang `personal.notes` sa loob nito:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Gumamit ulit ng isang umiiral na id at io-override mo ang row na iyon sa halip na magdagdag ng bago. Kasama sa file ang lahat ng available na field na nakadokumento bilang mga comment.

### Pagpapatakbo ng mga script sa mga system event

Nagfa-fire ang Omarchy ng mga hook sa ilang piling sandali, at maaari mong ikabit ang sarili mong mga script sa mga ito. Nasa `~/.config/omarchy/hooks/<event>.d/` ang mga ito, isang directory bawat event, at ang bawat file roon na hindi nagtatapos sa `.sample` ay tumatakbo gamit ang bash, bilang iyong user, kapag nangyari ang event:

| Event | Kailan ito tumatakbo |
| ----- | ------------ |
| `post-boot` | Kaagad pagkatapos magsimula ang desktop |
| `post-update` | Malapit sa dulo ng `omarchy update`, pagkatapos ng mga package, migration, at pag-restart ng mga service, bago i-update ang mga mise tool |
| `pre-refresh-pacman` | Pagkatapos muling i-sync ng `omarchy refresh pacman` ang package config, bago nito i-update ang mga package; pinapatakbo ito ng isang channel switch sa mismong parehong refresh step na iyon |
| `theme-set` | Pagkatapos ng pagbabago ng theme (pangalan ng theme sa `$1`) |
| `font-set` | Pagkatapos ng pagbabago ng font (pangalan ng font sa `$1`) |
| `battery-low` | Kapag mababa na ang battery (porsyento sa `$1`) |

May hawak nang `.sample` file ang bawat isa sa mga directory na iyon na nagpapakita ng hugis ng isang hook. Tanggalin ang `.sample` sa pangalan para paganahin ito. Para mag-install ng isang script na isinulat mo sa ibang lugar, gamitin ang `omarchy hook install post-boot ~/my-hook`, na kumokopya rito at ginagawa itong executable.

Dalawang paalala para sa mga package hook:

- Ang `pre-refresh-pacman` ang lugar kung saan nabibilang ang mga custom repository o mga linyang `IgnorePkg`, dahil tumatakbo ito bago ang package transaction.
- Hindi na hihingin ulit ng isang hook na gumagamit ng `sudo` ang iyong password: tumatakbo ang `post-update` habang sariwa pa ang sudo authorization ng `omarchy update`, at tumatakbo ang `pre-refresh-pacman` kaagad pagkatapos gumamit ng sudo ang `omarchy refresh pacman` mismo.

### Pag-hack sa Omarchy mismo

Tingnan mo, computer mo ito. Maaari mong gawin ang kahit ano rito. Pero kung ipipilit mong baguhin ang mga internal na file ng Omarchy, huwag mong i-edit ang `/usr/share/omarchy`. Lumipat ka na lang sa dev channel sa pamamagitan ng _Update > Channel > Dev_. Ini-link niyon ang Omarchy sa isang git checkout ng source code sa `~/omarchy`, na malaya mong baguhin hangga't gusto mo. Walang sinuman dito ang magsasabi sa iyo kung ano ang dapat mong gawin!
