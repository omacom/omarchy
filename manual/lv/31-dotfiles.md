# Dotfiles

Omarchy galvenokārt tiek konfigurēts, izmantojot tā saucamos dotfailus, kas atrodas `~/.config`. Tie tiek uzskatīti par jūsu failiem jūsu izmaiņām. Faili, kas atrodas `/usr/share/omarchy`, pieder pašam Omarchy, un ar tiem jums nevajadzētu jaukties. Ja jums kaut kas jāmaina `/usr/share/omarchy`, tā vietā jums vajadzētu pārrakstīt vērtību `~/.config`.

Galvenās konfigurācijas var rediģēt tieši no Omarchy izvēlnes (`Super + Space`), piemēram, _Setup > Keyboard > Keybindings_, _Setup > Input_ un _Setup > Config > [file]_. Kad darāt to šādā veidā, jebkurš process, kas pēc konfigurācijas rediģēšanas ir jārestartē, tiks automātiski restartēts pēc redaktora aizvēršanas (Plain jaunās instalācijās, Neovim datoros, kas instalēti pirms 4.6; mainiet to, izmantojot _Setup > Defaults > Editor_).

Šeit ir saraksts ar galvenajiem failiem `~/.config` un to, ko tie kontrolē:

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Galvenā Hyprland konfigurācija. Ielādē Omarchy noklusējumus plus jūsu turpmāk norādītos pārrakstīšanas failus. [Uzziniet vairāk par Hyprland konfigurācijām](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Jūsu pašu taustiņu sasaistes un noklusējumu pārrakstījumi. |
| `~/.config/hypr/monitors.lua` | Monitora iestatījumi, ko monitora panelis neaptver, piemēram, pagriešana, papildu režīmi vai monitora izslēgta atstāšana. |
| `~/.config/hypr/input.lua` | Kontrolē jūsu tastatūras izkārtojumu, peles un skārienpaliktņa iestatījumus. |
| `~/.config/hypr/looknfeel.lua` | Kontrolē atstarpes, apmales, animācijas un pārējo izskatu. |
| `~/.config/hypr/autostart.lua` | Kontrolē papildu procesus, kas tiek startēti kopā ar sesiju. |
| `~/.config/omarchy/shell.json` | Kontrolē Omarchy čaulu: joslas novietojumu, izkārtojumu un logrīkus, kā arī ekrānsaudzētāja, bloķēšanas un dīkstāves laikus. |
| `~/.config/foot/foot.ini` | Kontrolē jūsu termināli (foot ir noklusējums). |
| `~/.XCompose` | Definē jūsu ātrās piekļuves emoji un vārda/e-pasta automātisko pabeigšanu. Pēc izmaiņu veikšanas noteikti palaidiet `omarchy-restart-xcompose`. |

Ja galu galā veicat daudz izmaiņu, lai pielāgotu savu iestatījumu, ir laba doma dublēt visus šos dotfailus. [Stow ir lielisks veids, kā to izdarīt](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Savu lietotņu startēšana kopā ar sesiju

Ja vēlaties, lai kaut kas darbotos katru reizi, kad piesakāties — sinhronizācijas dēmons, tērzēšanas lietotne, jūsu pašu skripts — ievietojiet to `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Tas startē komandu kā sesijas daļu, tāpēc tā tiek pareizi notīrīta, kad atkal atsakāties.

### Skriptu palaišana pie sistēmas notikumiem

Omarchy palaiž āķus dažos brīžos, un jūs varat tiem piekārt savus skriptus. Tie atrodas `~/.config/omarchy/hooks/<event>.d/`, viena direktorija katram notikumam, un katrs fails tur, kas nebeidzas ar `.sample`, tiek palaists ar bash, kad notikums notiek:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | Tieši pēc darbvirsmas startēšanas |
| `post-update` | Netālu no `omarchy update` beigām, pēc pakotnēm, migrācijām un pakalpojumu restartēšanas, pirms tiek atjaunināti mise rīki |
| `pre-refresh-pacman` | Pēc tam, kad `omarchy refresh pacman` atkārtoti sinhronizē pakotņu konfigurāciju, pirms tas atjaunina pakotnes; kanāla maiņa to palaiž tā paša atsvaidzināšanas soļa laikā |
| `theme-set` | Pēc motīva maiņas (motīva nosaukums `$1`) |
| `font-set` | Pēc fonta maiņas (fonta nosaukums `$1`) |
| `battery-low` | Kad akumulatora līmenis kļūst zems (procenti `$1`) |

`pre-refresh-pacman` āķis ir vieta, kur pieder pielāgotas krātuves vai `IgnorePkg` rindas, jo tas tiek palaists pirms pakotņu transakcijas. Abi tiek palaisti kā jūsu lietotājs. `post-update` tiek palaists, kamēr `omarchy update` sudo autorizācija vēl ir svaiga, tāpēc āķis, kas izmanto `sudo`, vēlreiz neprasīs jūsu paroli; `pre-refresh-pacman` tiek palaists tieši pēc tam, kad `omarchy refresh pacman` pats ir izmantojis sudo.

Katrā no šīm direktorijām jau ir `.sample` fails, kas parāda āķa formu — noņemiet `.sample` no nosaukuma, lai to liktu darbā. Lai instalētu skriptu, ko esat uzrakstījis citur, izmantojiet `omarchy hook install post-boot ~/my-hook`, kas to iekopē un padara izpildāmu.

### Savu izvēlnes ierakstu pievienošana

Omarchy izvēlni (`Super + Space`) var paplašināt ar savām rindām, rediģējot `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Ieraksti tiek atslēgti ar punktētu id, un id ir tas, kas tos ievieto kokā, tāpēc `personal` parādās saknes izvēlnē un `personal.notes` parādās tā iekšpusē:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Atkārtoti izmantojiet esošu id, un jūs pārrakstīsiet šo rindu, nevis pievienosiet jaunu. Fails tiek piegādāts ar visiem pieejamajiem laukiem, kas dokumentēti kā komentāri.

### Savu čaulas eksportu, funkciju un aizstājvārdu pievienošana

Omarchy tiek piegādāts ar virkni ergonomisku aizstājvārdu un noderīgu funkciju, bet ir ļoti bieži vēlēties pievienot savus. Gan aizstājvārdus, gan funkcijas, gan eksportus jums vajadzētu pievienot `~/.bashrc`. Šis fails atjauninājumos netiks pārrakstīts. Ja vēlaties mainīt kādu no Omarchy noklusējumiem, varat tos droši pievienot arī šeit.

### Vides mainīgo iestatīšana darbvirsmai

Darbvirsmas sesijas eksporti pieder `~/.config/uwsm/env.d/`. Šie faili tiek palaisti pirms jūsu darbvirsmas startēšanas, tāpēc čaulas kļūda var jūs nosūtīt atpakaļ uz pieteikšanās ekrānu. Rediģējot tos, turiet atvērtu strādājošu termināli. Lai atspējotu pārrakstījumu, pārvietojiet to ārpus `env.d`. Skatiet [pieteikšanās atkopšanu](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), ja izmaiņa neļauj pieteikties.

### Iekšējo Omarchy failu mainīšana

Klausieties, šis ir jūsu dators. Jūs varat ar to darīt visu, ko vēlaties, bet es ieteiktu neveikt izmaiņas tieši failos `/usr/share/omarchy`. Tie pieder Omarchy pacman pakotnei, tāpēc jūsu izmaiņas nākamajā atjauninājumā vienkārši tiks pārrakstītas. Labāk tā vietā vienkārši pārrakstiet jebkuras noklusējuma vērtības, kas jums nepatīk, mapē `~/.config/*`.

Šādā veidā jūs varat mainīt gandrīz visu, piemēram, noklusējuma taustiņu sasaistes. Vienkārši rediģējiet `~/.config/hypr/bindings.lua`, lai, teiksim, aizstātu [Obsidian](https://obsidian.md/) ar [Joplin](https://joplinapp.org/) (instalējiet ar `omarchy-pkg-add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` noņem esošo sasaisti pirms tās aizstājēja pievienošanas. Tas pieņem tos pašus argumentus kā `o.bind`, ieskaitot palaišanas palīgus un sasaistes opcijas. Izmantojiet `o.bind`, lai pievienotu sasaisti, vai `hl.unbind`, lai noņemtu kādu, to neaizstājot.

Ja uzstājat uz iekšējo Omarchy failu hakšanu, pārslēdzieties uz dev kanālu, izmantojot _Update > Channel > Dev_. Tas sasaista Omarchy ar pirmkoda git izrakstu `~/omarchy`, ko varat brīvi mainīt pēc sirds patikas. Šeit nav neviena, kas jums teiks, ko darīt!

### Jebkuru izmaiņu atiestatīšana

Ja galu galā sajaucat konfigurācijas, jūs vienmēr varat tās atgriezt pie noklusējumiem, izmantojot _Update > Config_ Omarchy izvēlnē. Vai palaižot `omarchy reinstall configs`, lai visu atiestatītu.
