# Konfigūracijos failai (Dotfiles)

Beveik viskas Omarchy sistemoje nustatoma paprastuose tekstiniuose failuose, o norint pakeisti savo sąranką, reikia redaguoti vieną iš jų. Linux sistemoje jie vadinami dotfiles, nes yra paslėptuose aplankuose, kurių pavadinimai prasideda tašku. Turite žinoti dvi vietas:

- `~/.config` saugo jūsų failus, skirtus jūsų pakeitimams. Atnaujinimai jų neliečia, išskyrus retus atvejus, kai atnaujinimas turi atkurti pradinę konfigūraciją, o tada jūsų versija išsaugoma šalia kaip `.bak.<timestamp>` failas.
- `/usr/share/omarchy` saugo pačios Omarchy numatytuosius nustatymus. Neredaguokite šių failų: jie priklauso Omarchy paketui, todėl jūsų pakeitimai per kitą atnaujinimą bus tiesiog perrašyti. Norėdami pakeisti numatytąjį nustatymą, vietoj to perrašykite jo reikšmę `~/.config`.

Lengviausias būdas patekti į vidų – Omarchy meniu (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ ir _Setup > Config > [file]_ atidaro svarbiausias konfigūracijas jūsų redaktoriuje (Plain naujuose įdiegimuose, Neovim kompiuteriuose, įdiegtuose prieš 4.6; pakeiskite tai skiltyje _Setup > Defaults > Editor_). Kai redaguojate failą šiuo būdu, viskas, ką reikia paleisti iš naujo, paleidžiama už jus, kai uždarote redaktorių.

### Svarbiausi failai

| Failas                  | Paskirtis              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Pagrindinė Hyprland konfigūracija. Įkelia Omarchy numatytuosius nustatymus ir jūsų toliau nurodytus perrašymo failus. [Sužinokite daugiau apie Hyprland konfigūracijas](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Jūsų spartieji klavišai ir numatytųjų perrašymai. |
| `~/.config/hypr/monitors.lua` | Monitoriaus nustatymai, kurių neapima monitoriaus skydelis, pavyzdžiui, pasukimas, papildomi režimai arba monitoriaus palikimas išjungto. |
| `~/.config/hypr/input.lua` | Valdo jūsų klaviatūros išdėstymo, pelės ir jutiklinio kilimėlio nustatymus. |
| `~/.config/hypr/looknfeel.lua` | Valdo tarpus, kraštines, animacijas ir likusią išvaizdą. |
| `~/.config/hypr/autostart.lua` | Valdo papildomus procesus, paleidžiamus kartu su seansu. |
| `~/.config/omarchy/shell.json` | Valdo Omarchy apvalkalą: juostos padėtį, išdėstymą ir valdiklius, taip pat ekrano užsklandos, užrakto ir neveiklumo laiką. |
| `~/.config/foot/foot.ini` | Valdo jūsų terminalą (foot yra numatytasis). |
| `~/.XCompose` | Apibrėžia jūsų greitosios prieigos emoji ir vardo / el. pašto automatinį užbaigimą. Pakeitę būtinai paleiskite `omarchy restart xcompose`. |

Jei galiausiai daug ką keisite, kad pritaikytumėte savo sąranką, verta pasidaryti visų šių dotfiles atsarginę kopiją. [Stow yra puikus būdas tai padaryti](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Numatytųjų nustatymų atkūrimas

Jei sugadinsite savo konfigūraciją, yra trys anuliavimo lygiai – nuo švelniausio iki drastiškiausio:

| Kas | Kaip | Ką tai daro |
| --- | --- | --- |
| Viena konfigūracija | _Update > Config_ Omarchy meniu | Atkuria jūsų pasirinktą konfigūraciją į Omarchy numatytąją |
| Visos konfigūracijos | `omarchy reinstall configs` | Atkuria visas konfigūracijas į numatytąsias |
| Konfigūracijos ir paketai | `omarchy reinstall` | Iš naujo įdiegia visus numatytuosius Omarchy paketus, perjungia jus į stabilų kanalą (edge Apple Silicon įrenginiuose), pažemina visus per naujus paketus ir atkuria visus konfigūracijos failus |

Visi trys perrašo jūsų pačių pakeitimus konfigūracijose, kurias atkuria, todėl prieš tai nukopijuokite viską, ką norite išsaugoti.

Jei problema kilo dėl atnaujinimo, o ne dėl jūsų pačių redagavimų, vietoj to [atstatykite sistemą iš momentinės kopijos](48-system-snapshots.md).

### Spartžiojo klavišo keitimas

Iš `~/.config` galite pakeisti beveik kiekvieną numatytąjį nustatymą, pavyzdžiui, numatytuosius sparčiuosius klavišus. Redaguokite `~/.config/hypr/bindings.lua`, kad, tarkime, [Obsidian](https://obsidian.md/) pakeistumėte į [Joplin](https://joplinapp.org/) (įdiekite su `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` pašalina esamą susiejimą prieš pridėdamas jo pakaitalą. Jis priima tuos pačius argumentus kaip `o.bind`, įskaitant paleidimo pagalbines priemones ir susiejimo parinktis. Naudokite `o.bind`, norėdami pridėti susiejimą, arba `hl.unbind`, norėdami jį pašalinti jo nepakeisdami.

### Savo programų paleidimas kartu su seansu

Jei norite, kad kažkas veiktų kiekvieną kartą prisijungus, pavyzdžiui, sinchronizavimo demonas, pokalbių programa ar jūsų pačių scenarijus, įdėkite tai į `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Tai paleidžia komandą kaip seanso dalį, todėl atsijungus ji tinkamai išvaloma.

### Savo apvalkalo eksportų, funkcijų ir slapyvardžių pridėjimas

Omarchy pateikiama su daugybe ergonomiškų slapyvardžių ir naudingų funkcijų, bet labai dažnai norisi pridėti savų. Pridėkite slapyvardžius, funkcijas ir eksportus į `~/.bashrc`. Šis failas nebus perrašytas atnaujinant. Jei norite pakeisti bet kuriuos Omarchy numatytuosius nustatymus, tai taip pat galite saugiai padaryti čia.

### Aplinkos kintamųjų nustatymas darbalaukiui

Kintamieji, kuriuos turėtų matyti visas darbalaukis, o ne tik jūsų terminalas, priklauso failams kataloge `~/.config/uwsm/env.d/` (UWSM yra seanso tvarkytuvė, kuri paleidžia darbalaukį). Šie failai vykdomi prieš paleidžiant darbalaukį, todėl apvalkalo klaida viename iš jų gali grąžinti jus į prisijungimo ekraną. Redaguodami juos laikykite atidarytą veikiantį terminalą. Norėdami išjungti perrašymą, perkelkite jį iš `env.d`. Žr. [prisijungimo atkūrimą](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), jei pakeitimas neleidžia prisijungti.

### Savo meniu įrašų pridėjimas

Omarchy meniu (`Super + Space`) galima išplėsti savo eilutėmis redaguojant `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Įrašai raktuojami pagal taškinį id, o id ir lemia jų vietą medyje, todėl `personal` atsiranda pagrindiniame meniu, o `personal.notes` – jo viduje:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Pakartotinai panaudoję esamą id, perrašysite tą eilutę, o ne pridėsite naują. Faile visi galimi laukai aprašyti kaip komentarai.

### Scenarijų vykdymas sistemos įvykių metu

Omarchy paleidžia kabliukus keliomis progomis, o prie jų galite prikabinti savo scenarijus. Jie yra `~/.config/omarchy/hooks/<event>.d/`, po vieną katalogą kiekvienam įvykiui, o kiekvienas ten esantis failas, kuris nesibaigia `.sample`, įvykio metu vykdomas su bash, kaip jūsų naudotojas:

| Įvykis | Kada vykdomas |
| ----- | ------------ |
| `post-boot` | Iškart po to, kai paleidžiamas darbalaukis |
| `post-update` | Beveik `omarchy update` pabaigoje, po paketų, migracijų ir paslaugų paleidimo iš naujo, prieš atnaujinant mise įrankius |
| `pre-refresh-pacman` | Po to, kai `omarchy refresh pacman` iš naujo sinchronizuoja paketų konfigūraciją, prieš jam atnaujinant paketus; kanalo perjungimas jį paleidžia to paties atnaujinimo veiksmo metu |
| `theme-set` | Pakeitus temą (temos pavadinimas `$1`) |
| `font-set` | Pakeitus šriftą (šrifto pavadinimas `$1`) |
| `battery-low` | Kai akumuliatorius išsenka (procentai `$1`) |

Kiekviename iš šių katalogų jau yra `.sample` failas, rodantis kabliuko formą. Nuimkite `.sample` iš pavadinimo, kad jis pradėtų veikti. Norėdami įdiegti scenarijų, kurį parašėte kitur, naudokite `omarchy hook install post-boot ~/my-hook` – tai jį nukopijuoja ir padaro vykdomąjį.

Dvi pastabos dėl paketų kabliukų:

- `pre-refresh-pacman` yra vieta, kur priklauso pasirinktines saugyklos arba `IgnorePkg` eilutės, nes jis vykdomas prieš paketų transakciją.
- Kabliukas, naudojantis `sudo`, neprašys jūsų slaptažodžio dar kartą: `post-update` vykdomas, kol `omarchy update` sudo autorizacija dar galioja, o `pre-refresh-pacman` vykdomas iškart po to, kai `omarchy refresh pacman` pats panaudojo sudo.

### Pačios Omarchy keitimas

Žiūrėkite, tai jūsų kompiuteris. Galite su juo daryti ką tik norite. Bet jei užsispyrėte keisti vidinius Omarchy failus, neredaguokite `/usr/share/omarchy`. Vietoj to perjunkite į dev kanalą per _Update > Channel > Dev_. Taip Omarchy susiejama su git išeities kodo kopija aplanke `~/omarchy`, kurią galite keisti kiek tik širdis geidžia. Niekas čia jums nenurodinės, ką daryti!
