# Dotfiles

Omarchy daugiausia konfigūruojama per vadinamuosius dotfiles, esančius `~/.config`. Jie laikomi jūsų failais, skirtais jūsų pakeitimams. Failai, esantys `/usr/share/omarchy`, priklauso pačiai Omarchy, ir jų liesti nereikėtų. Jei reikia ką nors pakeisti `/usr/share/omarchy`, vietoj to turėtumėte perrašyti reikšmę `~/.config`.

Pagrindines konfigūracijas galima redaguoti tiesiai iš Omarchy meniu (`Super + Space`), pvz., _Setup > Keyboard > Keybindings_, _Setup > Input_ ir _Setup > Config > [file]_. Kai tai darote šiuo būdu, bet kuris procesas, kurį reikia paleisti iš naujo po konfigūracijos redagavimo, bus automatiškai paleistas iš naujo, kai uždarysite redaktorių (Plain naujuose įdiegimuose, Neovim įrenginiuose, įdiegtuose prieš 4.6; pakeiskite tai per _Setup > Defaults > Editor_).

Štai pagrindinių failų `~/.config` sąrašas ir tai, ką jie valdo:

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Pagrindinė Hyprland konfigūracija. Įkelia Omarchy numatytuosius nustatymus ir jūsų toliau nurodytus perrašymo failus. [Sužinokite daugiau apie Hyprland konfigūracijas](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Jūsų klavišų susiejimai ir numatytųjų perrašymai. |
| `~/.config/hypr/monitors.lua` | Monitoriaus nustatymai, kurių neapima monitoriaus skydelis, pvz., pasukimas, papildomi režimai arba monitoriaus palikimas išjungto. |
| `~/.config/hypr/input.lua` | Valdo jūsų klaviatūros išdėstymą, pelės ir jutiklinio kilimėlio nustatymus. |
| `~/.config/hypr/looknfeel.lua` | Valdo tarpus, rėmelius, animacijas ir likusią išvaizdą. |
| `~/.config/hypr/autostart.lua` | Valdo papildomus procesus, paleidžiamus kartu su sesija. |
| `~/.config/omarchy/shell.json` | Valdo Omarchy apvalkalą: juostos padėtį, išdėstymą ir valdiklius, taip pat ekrano užsklandos, užrakto ir tuščiosios eigos laikus. |
| `~/.config/foot/foot.ini` | Valdo jūsų terminalą (foot yra numatytasis). |
| `~/.XCompose` | Apibrėžia jūsų greitosios prieigos jaustukus ir vardo / el. pašto automatinį užbaigimą. Po pakeitimų būtinai paleiskite `omarchy-restart-xcompose`. |

Jei galiausiai, norėdami pritaikyti savo sąranką, padarysite daug pakeitimų, verta pasidaryti visų šių dotfiles atsarginę kopiją. [Stow yra puikus būdas tai padaryti](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Savo programų paleidimas kartu su sesija

Jei norite, kad kas nors būtų paleidžiama kiekvieną kartą prisijungus — sinchronizavimo demonas, pokalbių programa, jūsų pačių scenarijus — įdėkite tai į `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Tai paleidžia komandą kaip sesijos dalį, todėl, kai vėl atsijungsite, ji bus tinkamai išvalyta.

### Scenarijų vykdymas sistemos įvykių metu

Omarchy keliais momentais paleidžia kabliukus, o jūs galite prie jų prikabinti savo scenarijus. Jie yra `~/.config/omarchy/hooks/<event>.d/`, po vieną katalogą kiekvienam įvykiui, ir kiekvienas ten esantis failas, kuris nesibaigia `.sample`, įvykio metu paleidžiamas su bash:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | Iškart po to, kai paleidžiama darbalaukio aplinka |
| `post-update` | Netoli `omarchy update` pabaigos, po paketų, migracijų ir paslaugų paleidimo iš naujo, prieš atnaujinant mise įrankius |
| `pre-refresh-pacman` | Po to, kai `omarchy refresh pacman` iš naujo sinchronizuoja paketų konfigūraciją, prieš atnaujindama paketus; kanalo perjungimas ją paleidžia per tą patį atnaujinimo veiksmą |
| `theme-set` | Po temos pakeitimo (temos pavadinimas yra `$1`) |
| `font-set` | Po šrifto pakeitimo (šrifto pavadinimas yra `$1`) |
| `battery-low` | Kai baterija išsenka (procentai yra `$1`) |

`pre-refresh-pacman` kabliukas yra ta vieta, kuriai priklauso pasirinktinės saugyklos arba `IgnorePkg` eilutės, nes jis paleidžiamas prieš paketų transakciją. Abu paleidžiami kaip jūsų naudotojas. `post-update` paleidžiamas, kol `omarchy update` sudo autorizacija dar galioja, todėl kabliukas, naudojantis `sudo`, neprašys jūsų slaptažodžio dar kartą; `pre-refresh-pacman` paleidžiamas iškart po to, kai `omarchy refresh pacman` pati panaudojo sudo.

Kiekviename iš šių katalogų jau yra `.sample` failas, rodantis kabliuko formą — pašalinkite `.sample` iš pavadinimo, kad jis pradėtų veikti. Norėdami įdiegti scenarijų, kurį parašėte kitur, naudokite `omarchy hook install post-boot ~/my-hook` — tai nukopijuos jį ir padarys vykdomąjį.

### Savo meniu įrašų pridėjimas

Omarchy meniu (`Super + Space`) galima išplėsti savo eilutėmis redaguojant `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Įrašai yra raktuojami taškiniu id, ir būtent id nustato jų vietą medyje, todėl `personal` rodomas pagrindiniame meniu, o `personal.notes` — jo viduje:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Pakartotinai panaudoję esamą id, tą eilutę perrašysite, o ne pridėsite naują. Faile visi galimi laukai pateikiami dokumentuoti kaip komentarai.

### Savo apvalkalo eksportų, funkcijų ir slapyvardžių pridėjimas

Omarchy pateikiama su daugybe ergonomiškų slapyvardžių ir naudingų funkcijų, bet labai įprasta norėti pridėti savų. Tiek slapyvardžius, tiek funkcijas, tiek eksportus turėtumėte dėti į `~/.bashrc`. Šis failas atnaujinimų metu nebus perrašytas. Jei norite pakeisti bet kuriuos Omarchy numatytuosius nustatymus, juos taip pat galite saugiai pridėti čia.

### Aplinkos kintamųjų nustatymas darbalaukiui

Darbalaukio sesijos eksportai priklauso `~/.config/uwsm/env.d/`. Šie failai paleidžiami prieš paleidžiant darbalaukį, todėl apvalkalo klaida gali grąžinti jus į prisijungimo ekraną. Redaguodami juos laikykite atidarytą veikiantį terminalą. Norėdami išjungti perrašymą, iškelkite jį iš `env.d`. Jei pakeitimas neleidžia prisijungti, žr. [prisijungimo atkūrimą](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen).

### Vidinių Omarchy failų keitimas

Klausykite, tai jūsų kompiuteris. Galite su juo daryti ką tik norite, bet patarčiau tiesiogiai nekeisti failų `/usr/share/omarchy`. Jie priklauso Omarchy pacman paketui, todėl jūsų pakeitimai per kitą atnaujinimą bus tiesiog perrašyti. Verčiau tiesiog perrašykite visas numatytąsias reikšmes, kurios jums nepatinka, `~/.config/*` aplanke.

Tokiu būdu galite pakeisti beveik viską, pvz., numatytuosius klavišų susiejimus. Tiesiog redaguokite `~/.config/hypr/bindings.lua`, kad, tarkime, [Obsidian](https://obsidian.md/) pakeistumėte [Joplin](https://joplinapp.org/) (įdiekite su `omarchy-pkg-add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` pašalina esamą susiejimą prieš pridėdama jo pakaitalą. Ji priima tuos pačius argumentus kaip `o.bind`, įskaitant paleidimo pagalbines priemones ir susiejimo parinktis. Naudokite `o.bind`, norėdami pridėti susiejimą, arba `hl.unbind`, norėdami jį pašalinti nepakeisdami.

Jei primygtinai norite knaisiotis vidiniuose Omarchy failuose, perjunkite į dev kanalą per _Update > Channel > Dev_. Taip Omarchy susiejama su git išeities kodo kopija `~/omarchy`, kurią galite keisti kiek tik širdis geidžia. Niekas čia jums nenurodinės, ką daryti!

### Visų pakeitimų atstatymas

Jei galiausiai konfigūracijose pridarysite netvarkos, visada galite jas grąžinti į numatytąsias per _Update > Config_ Omarchy meniu. Arba paleisdami `omarchy reinstall configs`, kad viską atstatytumėte.
