# Konfigūracijos failai (Dotfiles)

Beveik viskas Omarchy nustatoma paprastuose tekstiniuose failuose, o norint pakeisti savo sąranką tenka redaguoti vieną iš jų. Linux sistemoje jie vadinami dotfiles, nes jie yra paslėptuose aplankuose, kurių pavadinimai prasideda tašku. Turite žinoti dvi vietas:

- `~/.config` saugo jūsų failus, skirtus jūsų pakeitimams. Atnaujinimai jų neliečia, išskyrus retus atvejus, kai atnaujinimas turi atkurti pradinę konfigūraciją, ir tada jūsų versija išsaugoma šalia kaip `.bak.<timestamp>` failas.
- `/usr/share/omarchy` saugo pačios Omarchy numatytuosius nustatymus. Neredaguokite jų: jie priklauso Omarchy paketui, todėl jūsų pakeitimai tiesiog bus perrašyti kito atnaujinimo metu. Jei norite pakeisti numatytąją reikšmę, vietoj to perrašykite jos reikšmę `~/.config`.

Lengviausia patekti per Omarchy meniu (`Super + Space`): _Sąranka > Klaviatūra > Klavišų susiejimai_, _Sąranka > Aparatūra > Įvestis_ ir _Sąranka > Konfigūracija > [file]_ atidaro svarbiausias konfigūracijas jūsų redaktoriuje (Plain naujuose diegimuose, Neovim kompiuteriuose, įdiegtuose prieš 4.6; pakeiskite jį skiltyje _Sąranka > Numatytieji > Redaktorius_). Kai redaguojate failą šiuo būdu, viskas, ką reikia paleisti iš naujo, paleidžiama iš naujo uždarius redaktorių.

### Svarbiausi failai

| Failas                  | Paskirtis              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Pagrindinis Hyprland konfigūracijos failas. Įkelia Omarchy numatytuosius nustatymus ir jūsų toliau nurodytus perrašymo failus. [Sužinokite daugiau apie Hyprland konfigūracijas](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Jūsų spartieji klavišai ir numatytųjų nustatymų perrašymai. |
| `~/.config/hypr/monitors.lua` | Monitoriaus nustatymai, kurių neapima monitoriaus skydelis, pvz., pasukimas, papildomi režimai arba monitoriaus palikimas išjungto. |
| `~/.config/hypr/input.lua` | Valdo jūsų klaviatūros išdėstymą, pelės ir jutiklinio kilimėlio nustatymus. |
| `~/.config/hypr/looknfeel.lua` | Valdo tarpus, kraštines, animacijas ir likusią išvaizdą. |
| `~/.config/hypr/autostart.lua` | Valdo papildomus procesus, paleidžiamus kartu su sesija. |
| `~/.config/omarchy/shell.json` | Valdo Omarchy apvalkalą: juostos padėtį, išdėstymą ir valdiklius, taip pat ekrano užsklandos, užrakinimo ir neveikimo laikus. |
| `~/.config/foot/foot.ini` | Valdo jūsų terminalą (foot yra numatytasis). |
| `~/.XCompose` | Apibrėžia jūsų greitosios prieigos jaustukus ir vardo / el. pašto automatinį užbaigimą. Pakeitę būtinai paleiskite `omarchy restart xcompose`. |

Jei galiausiai daug ką pakeisite, kad pritaikytumėte savo sąranką, verta pasidaryti visų šių dotfiles atsarginę kopiją. [Stow yra puikus būdas tai padaryti](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Numatytųjų nustatymų atkūrimas

Jei sugadinsite savo konfigūraciją, yra trys anuliavimo lygiai – nuo švelnaus iki drastiško:

| Kas | Kaip | Ką tai daro |
| --- | --- | --- |
| Viena konfigūracija | _Atnaujinimas > Konfigūracija_ Omarchy meniu | Atkuria jūsų pasirinktą konfigūraciją į Omarchy numatytąją |
| Visos konfigūracijos | `omarchy reinstall configs` | Atkuria kiekvieną konfigūraciją į numatytąją |
| Konfigūracijos ir paketai | `omarchy reinstall` | Iš naujo įdiegia visus numatytuosius Omarchy paketus, perjungia jus į stabilų kanalą (edge Apple Silicon įrenginiuose), pažemina visus per naujus paketus ir atkuria visus konfigūracijos failus |

Visi trys perrašo jūsų pačių pakeitimus atkuriamose konfigūracijose, todėl pirmiausia nukopijuokite viską, ką norite išsaugoti.

Jei problema kilo dėl atnaujinimo, o ne dėl jūsų pačių redagavimo, vietoj to [grįžkite prie momentinės kopijos](48-system-snapshots.md).

### Spartčiojo klavišo keitimas

Iš `~/.config` galite pakeisti beveik visus numatytuosius nustatymus, pvz., numatytuosius sparčiuosius klavišus. Redaguokite `~/.config/hypr/bindings.lua`, kad, tarkime, pakeistumėte [Obsidian](https://obsidian.md/) į [Joplin](https://joplinapp.org/) (įdiekite su `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` pašalina esamą susiejimą prieš pridėdama jo pakaitalą. Ji priima tuos pačius argumentus kaip `o.bind`, įskaitant paleidimo pagalbines funkcijas ir susiejimo parinktis. Naudokite `o.bind`, jei norite pridėti susiejimą, arba `hl.unbind`, jei norite jį pašalinti nepakeisdami kitu.

### Savo programų paleidimas kartu su sesija

Jei norite, kad kas nors būtų paleidžiama kiekvieną kartą prisijungus, pvz., sinchronizavimo demonas, pokalbių programa ar jūsų pačių scenarijus, įdėkite tai į `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Taip komanda paleidžiama kaip sesijos dalis, todėl atsijungus ji tinkamai išvaloma.

### Savo apvalkalo eksportų, funkcijų ir aliasų pridėjimas

Omarchy pateikiama su krūva ergonomiškų aliasų ir naudingų funkcijų, bet labai dažnai norisi pridėti savų. Aliasus, funkcijas ir eksportus pridėkite `~/.bashrc`. Šis failas atnaujinimų metu nebus perrašytas. Jei norite pakeisti bet kuriuos Omarchy numatytuosius nustatymus, tai taip pat galite saugiai padaryti čia.

### Aplinkos kintamųjų nustatymas darbalaukiui

Kintamieji, kuriuos turėtų matyti visas darbalaukis, įskaitant grafines programas, priklauso failams kataloge `~/.config/uwsm/env.d/`. Omarchy sesijos pagalbininkas perskaito šiuos Bash failus prieš paleisdamas Hyprland. Redaguodami juos laikykite atidarytą veikiantį terminalą. Jei norite išjungti perrašymą, iškelkite jį iš `env.d`. Žr. [prisijungimo atkūrimą](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), jei pakeitimas neleidžia prisijungti.

### Savo meniu įrašų pridėjimas

Omarchy meniu (`Super + Space`) galima praplėsti savo eilutėmis redaguojant `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Įrašai yra raktuojami taškiniu id, ir būtent id juos išdėsto medyje, todėl `personal` rodomas šakniniame meniu, o `personal.notes` rodomas jo viduje:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Pakartotinai panaudoję esamą id, tą eilutę perrašysite, o ne pridėsite naują. Faile visi galimi laukai aprašyti kaip komentarai.

### Scenarijų vykdymas sistemos įvykių metu

Omarchy suaktyvina hook'us keliais momentais, o jūs galite prie jų prikabinti savo scenarijus. Jie yra `~/.config/omarchy/hooks/<event>.d/`, po vieną katalogą kiekvienam įvykiui, ir kiekvienas ten esantis failas, kurio pavadinimas nesibaigia `.sample`, įvykus įvykiui paleidžiamas su bash, jūsų naudotojo teisėmis:

| Įvykis | Kada jis paleidžiamas |
| ----- | ------------ |
| `post-boot` | Iš karto paleidus darbalaukį |
| `post-update` | Arti `omarchy update` pabaigos, po paketų, migracijų ir paslaugų perkrovimų, prieš atnaujinant mise įrankius |
| `pre-refresh-pacman` | Po to, kai `omarchy refresh pacman` iš naujo sinchronizuoja paketų konfigūraciją, prieš jam atnaujinant paketus; perjungiant kanalą jis paleidžiamas to paties atnaujinimo žingsnio metu |
| `theme-set` | Pakeitus temą (temos pavadinimas `$1`) |
| `font-set` | Pakeitus šriftą (šrifto pavadinimas `$1`) |
| `battery-low` | Kai akumuliatoriaus įkrova tampa maža (procentinė dalis `$1`) |

Kiekviename iš tų katalogų jau yra `.sample` failas, rodantis hook'o formą. Pašalinkite `.sample` iš pavadinimo, kad jis pradėtų veikti. Norėdami įdiegti scenarijų, kurį parašėte kitur, naudokite `omarchy hook install post-boot ~/my-hook` – ji jį nukopijuos ir padarys vykdomąjį.

Dvi pastabos dėl paketų hook'ų:

- `pre-refresh-pacman` yra vieta, kur priklauso pasirinktinės saugyklos arba `IgnorePkg` eilutės, nes jis paleidžiamas prieš paketų operaciją.
- Hook'as, naudojantis `sudo`, neprašys jūsų slaptažodžio dar kartą: `post-update` paleidžiamas, kol `omarchy update` sudo autorizacija dar galioja, o `pre-refresh-pacman` paleidžiamas iš karto po to, kai `omarchy refresh pacman` pats panaudoja sudo.

### Pačios Omarchy modifikavimas

Klausykite, tai jūsų kompiuteris. Galite su juo daryti ką tik norite. Bet jei būtinai norite keisti vidinius Omarchy failus, neredaguokite `/usr/share/omarchy`. Vietoj to perjunkite į dev kanalą per _Atnaujinimas > Kanalas > Dev_. Taip Omarchy susiejama su git šaltinio kodo kopija `~/omarchy`, kurią galite keisti kiek tik širdis geidžia. Niekas čia jums nenurodinės, ką daryti!
