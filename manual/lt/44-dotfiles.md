# Konfigūravimo failai (dotfiles)

Beveik viskas „Omarchy“ yra nustatoma paprastuose tekstiniuose failuose, o norint pakeisti savo sąranką, reikia redaguoti vieną iš jų. „Linux“ sistemoje jie vadinami dotfiles, nes yra paslėptuose aplankuose, kurių pavadinimai prasideda tašku. Reikia žinoti dvi vietas:

- `~/.config` yra tavo failai, skirti tavo pakeitimams. Atnaujinimai jų neliečia, išskyrus retus atvejus, kai atnaujinimas turi atkurti pradinę konfigūraciją, o tada tavo versija išsaugoma šalia kaip `.bak.<timestamp>` failas.
- `/usr/share/omarchy` yra paties „Omarchy“ numatytieji nustatymai. Neredaguok jų: jie priklauso „Omarchy“ paketui, todėl tavo pakeitimai bus tiesiog perrašyti kito atnaujinimo metu. Norėdamas pakeisti numatytąjį nustatymą, vietoj to perrašyk jo reikšmę `~/.config`.

Lengviausia patekti per „Omarchy“ meniu (`Super + Space`): _Sąranka > Klaviatūra > Klavišų susiejimai_, _Sąranka > Įvestis_ ir _Sąranka > Konfigūracija > [file]_ atidaro svarbiausius konfigūravimo failus tavo redaktoriuje (naujose įdiegtyse „Plain“, įrenginiuose, įdiegtuose iki 4.6 versijos, „Neovim“; pakeisk tai skiltyje _Sąranka > Numatytieji nustatymai > Redaktorius_). Kai redaguoji failą šiuo būdu, viskas, ką reikia paleisti iš naujo, bus paleista iš naujo tau uždarius redaktorių.

### Svarbiausi failai

| Failas                  | Paskirtis              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Pagrindinis „Hyprland“ konfigūravimo failas. Įkelia „Omarchy“ numatytuosius nustatymus ir tavo toliau nurodytus perrašymo failus. [Sužinok daugiau apie „Hyprland“ konfigūracijas](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Tavo paties spartieji klavišai ir numatytųjų perrašymai. |
| `~/.config/hypr/monitors.lua` | Monitoriaus nustatymai, kurių neapima monitoriaus skydelis, pavyzdžiui, pasukimas, papildomi režimai arba monitoriaus išjungimas. |
| `~/.config/hypr/input.lua` | Valdo klaviatūros išdėstymą, pelės ir jutiklinio kilimėlio nustatymus. |
| `~/.config/hypr/looknfeel.lua` | Valdo tarpus, rėmelius, animacijas ir likusią išvaizdos dalį. |
| `~/.config/hypr/autostart.lua` | Valdo papildomus procesus, paleidžiamus kartu su seansu. |
| `~/.config/omarchy/shell.json` | Valdo „Omarchy“ apvalkalą: juostos padėtį, išdėstymą ir valdiklius, taip pat ekrano užsklandos, užrakto ir tuščiosios eigos laiką. |
| `~/.config/foot/foot.ini` | Valdo tavo terminalą (foot yra numatytasis). |
| `~/.XCompose` | Apibrėžia tavo greitosios prieigos jaustukus ir vardo bei el. pašto automatinį užbaigimą. Atlikęs pakeitimus būtinai paleisk `omarchy restart xcompose`. |

Jei galiausiai atlieki daug pakeitimų, kad pritaikytum savo sąranką, verta pasidaryti visų šių dotfiles atsarginę kopiją. [„Stow“ yra puikus būdas tai padaryti](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Grąžinimas į numatytuosius nustatymus

Jei sugadinsi savo konfigūraciją, yra trys atšaukimo lygiai, nuo švelniausio iki drastiškiausio:

| Kas | Kaip | Ką tai daro |
| --- | --- | --- |
| Viena konfigūracija | _Atnaujinimas > Konfigūracija_ „Omarchy“ meniu | Grąžina pasirinktą konfigūraciją į „Omarchy“ numatytąją |
| Visos konfigūracijos | `omarchy reinstall configs` | Grąžina kiekvieną konfigūraciją į numatytąją |
| Konfigūracijos ir paketai | `omarchy reinstall` | Iš naujo įdiegia visus numatytuosius „Omarchy“ paketus, perkelia tave į stabilų kanalą („edge“ „Apple Silicon“ įrenginiuose), grąžina per naujus paketus į senesnes versijas ir atkuria visus konfigūravimo failus |

Visi trys perrašo tavo paties pakeitimus konfigūracijose, kurias atkuria, todėl pirmiausia nukopijuok viską, ką nori išsaugoti.

Jei problema kilo dėl atnaujinimo, o ne dėl tavo paties redagavimų, vietoj to [grįžk prie momentinės kopijos](48-system-snapshots.md).

### Spartaus klavišo keitimas

Beveik kiekvieną numatytąjį nustatymą gali pakeisti iš `~/.config`, pavyzdžiui, numatytuosius sparčiuosius klavišus. Redaguok `~/.config/hypr/bindings.lua`, kad, tarkime, pakeistum [Obsidian](https://obsidian.md/) į [Joplin](https://joplinapp.org/) (įdiek su `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` pašalina esamą susiejimą prieš pridėdamas jo pakaitalą. Jis priima tuos pačius argumentus kaip `o.bind`, įskaitant paleidimo pagalbines priemones ir susiejimo parinktis. Naudok `o.bind`, kad pridėtum susiejimą, arba `hl.unbind`, kad pašalintum jį jo nepakeisdamas.

### Savo programų paleidimas kartu su seansu

Jei nori, kad kažkas veiktų kiekvieną kartą prisijungus, pavyzdžiui, sinchronizavimo demonas, pokalbių programa ar tavo paties scenarijus, įdėk tai į `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Tai paleidžia komandą kaip seanso dalį, todėl vėl atsijungus ji yra tinkamai išvaloma.

### Savo apvalkalo eksportų, funkcijų ir slapyvardžių pridėjimas

„Omarchy“ pateikiamas su daugybe ergonomiškų slapyvardžių ir naudingų funkcijų, bet labai dažnai norisi pridėti savų. Pridėk slapyvardžius, funkcijas ir eksportus į `~/.bashrc`. Šis failas nebus perrašytas atnaujinimų metu. Jei nori pakeisti kurį nors „Omarchy“ numatytąjį nustatymą, tai taip pat gali saugiai padaryti čia.

### Aplinkos kintamųjų nustatymas darbalaukiui

Kintamieji, kuriuos turėtų matyti visas darbalaukis, įskaitant grafines programas, priklauso failams kataloge `~/.config/uwsm/env.d/`. „Omarchy“ seanso pagalbinė priemonė perskaito šiuos Bash failus prieš paleisdama „Hyprland“. Redaguodamas juos laikyk atidarytą veikiantį terminalą. Norėdamas išjungti perrašymą, perkelk jį iš `env.d`. Jei pakeitimas neleidžia prisijungti, žiūrėk [prisijungimo atkūrimą](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen).

### Savo meniu įrašų pridėjimas

„Omarchy“ meniu (`Super + Space`) galima išplėsti savo eilutėmis redaguojant `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Įrašai yra raktuojami taškiniu id, o id ir nulemia jų vietą medyje, todėl `personal` atsiranda šakniniame meniu, o `personal.notes` atsiranda jo viduje:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Pakartotinai panaudojęs esamą id, tą eilutę perrašysi, o ne pridėsi naują. Faile visi galimi laukai yra dokumentuoti kaip komentarai.

### Scenarijų paleidimas pagal sistemos įvykius

„Omarchy“ suaktyvina kabliukus keliais momentais, o prie jų gali prikabinti savo scenarijus. Jie yra `~/.config/omarchy/hooks/<event>.d/`, po vieną katalogą kiekvienam įvykiui, ir kiekvienas ten esantis failas, kuris nesibaigia `.sample`, įvykus įvykiui paleidžiamas su bash, kaip tavo naudotojas:

| Įvykis | Kada paleidžiamas |
| ----- | ------------ |
| `post-boot` | Iškart po to, kai darbalaukis paleidžiamas |
| `post-update` | Beveik `omarchy update` pabaigoje, po paketų, migracijų ir paslaugų paleidimo iš naujo, prieš atnaujinant mise įrankius |
| `pre-refresh-pacman` | Po to, kai `omarchy refresh pacman` iš naujo sinchronizuoja paketų konfigūraciją, prieš jam atnaujinant paketus; kanalo perjungimas jį paleidžia per tą patį atnaujinimo veiksmą |
| `theme-set` | Po temos pakeitimo (temos pavadinimas yra `$1`) |
| `font-set` | Po šrifto pakeitimo (šrifto pavadinimas yra `$1`) |
| `battery-low` | Kai akumuliatorius išsenka (procentinė dalis yra `$1`) |

Kiekviename iš tų katalogų jau yra `.sample` failas, rodantis kabliuko formą. Pašalink `.sample` iš pavadinimo, kad jį paleistum į darbą. Norėdamas įdiegti scenarijų, kurį parašei kitur, naudok `omarchy hook install post-boot ~/my-hook`, kuris jį nukopijuoja ir padaro vykdomąjį.

Dvi pastabos dėl paketų kabliukų:

- `pre-refresh-pacman` yra vieta, kur priklauso pasirinktinės saugyklos arba `IgnorePkg` eilutės, nes jis paleidžiamas prieš paketų operaciją.
- Kabliukas, kuris naudoja `sudo`, neprašys tavo slaptažodžio dar kartą: `post-update` paleidžiamas, kol `omarchy update` sudo autorizacija dar galioja, o `pre-refresh-pacman` paleidžiamas iškart po to, kai `omarchy refresh pacman` pats panaudojo sudo.

### „Omarchy“ vidaus tobulinimas

Klausyk, čia tavo kompiuteris. Gali su juo daryti, ką tik nori. Bet jei būtinai nori keisti vidinius „Omarchy“ failus, neredaguok `/usr/share/omarchy`. Vietoj to perjunk į dev kanalą per _Atnaujinimas > Kanalas > Dev_. Tai susieja „Omarchy“ su git išeities kodo kopija kataloge `~/omarchy`, kurią gali laisvai keisti kiek tik širdis geidžia. Čia niekas tau nenurodinės, ką daryti!
