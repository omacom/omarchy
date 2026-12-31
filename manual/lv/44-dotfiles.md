# Konfigurācijas faili (Dotfiles)

Gandrīz viss Omarchy ir iestatīts vienkāršos teksta failos, un savas konfigurācijas maiņa nozīmē kāda no tiem rediģēšanu. Linux sistēmā tos sauc par dotfailiem, jo tie dzīvo slēptās mapēs, kuru nosaukumi sākas ar punktu. Ir divas vietas, kas jāzina:

- `~/.config` glabā tavus failus tavām izmaiņām. Atjauninājumi tos atstāj mierā, izņemot retos gadījumus, kad atjauninājumam konfigurācija jāatjauno uz oriģinālu, un tad tava versija tiek saglabāta blakus kā `.bak.<timestamp>` fails.
- `/usr/share/omarchy` glabā pašas Omarchy noklusējumus. Neredigē tos: tie pieder Omarchy pakotnei, tāpēc tavas izmaiņas nākamajā atjauninājumā vienkārši tiks pārrakstītas. Lai mainītu noklusējumu, tā vietā pārraksti tā vērtību `~/.config`.

Vienkāršākais ceļš iekšā ir Omarchy izvēlne (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Hardware > Input_ un _Setup > Config > [file]_ atver galvenās konfigurācijas tavā redaktorā (Plain jaunās instalācijās, Neovim iekārtās, kas instalētas pirms 4.6; maini to sadaļā _Setup > Defaults > Editor_). Kad redigē failu šādā veidā, viss, kam nepieciešama restartēšana, tiek restartēts tavā vietā, kad aizver redaktoru.

### Galvenie faili

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Galvenā Hyprland konfigurācija. Ielādē Omarchy noklusējumus plus tavus pārrakstīšanas failus zemāk. [Uzzini vairāk par Hyprland konfigurācijām](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Tavi karstie taustiņi un noklusējumu pārrakstīšana. |
| `~/.config/hypr/monitors.lua` | Monitora iestatījumi, ko monitora panelis neaptver, piemēram, pagriešana, papildu režīmi vai monitora izslēgta atstāšana. |
| `~/.config/hypr/input.lua` | Kontrolē tavas tastatūras izkārtojumu, peles un skārienpaliktņa iestatījumus. |
| `~/.config/hypr/looknfeel.lua` | Kontrolē atstarpes, apmales, animācijas un pārējo izskatu. |
| `~/.config/hypr/autostart.lua` | Kontrolē papildu procesus, kas tiek palaisti kopā ar sesiju. |
| `~/.config/omarchy/shell.json` | Kontrolē Omarchy apvalku: joslas novietojumu, izkārtojumu un logrīkus, plus ekrānsaudzētāja, bloķēšanas un dīkstāves laikus. |
| `~/.config/foot/foot.ini` | Kontrolē tavu termināli (foot ir noklusējums). |
| `~/.XCompose` | Definē tavu ātrās piekļuves emoji un vārda/e-pasta automātisko pabeigšanu. Pēc izmaiņu veikšanas noteikti palaid `omarchy restart xcompose`. |

Ja galu galā veic daudz izmaiņu, lai pielāgotu savu konfigurāciju, ir laba doma dublēt visus šos dotfailus. [Stow ir lielisks veids, kā to darīt](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Atiestatīšana uz noklusējumiem

Ja sajauc savu konfigurāciju, ir trīs atsaukšanas līmeņi, no saudzīga līdz drastiskam:

| What | How | What it does |
| --- | --- | --- |
| Viena konfigurācija | _Update > Config_ Omarchy izvēlnē | Atiestata tevis izvēlēto konfigurāciju uz Omarchy noklusējumu |
| Visas konfigurācijas | `omarchy reinstall configs` | Atiestata katru konfigurāciju uz noklusējumu |
| Konfigurācijas un pakotnes | `omarchy reinstall` | Pārinstalē visas noklusējuma Omarchy pakotnes, pārslēdz tevi uz stable kanālu (edge uz Apple Silicon), pazemina visas pakotnes, kas ir pārāk jaunas, un atiestata visus konfigurācijas failus |

Visi trīs pārraksta tavas izmaiņas konfigurācijās, ko tie atiestata, tāpēc vispirms nokopē visu, ko vēlies saglabāt.

Ja problēmu izraisīja atjauninājums, nevis tavas rediģēšanas, tā vietā [atgriezies pie momentuzņēmuma](48-system-snapshots.md).

### Karstā taustiņa maiņa

Tu vari mainīt gandrīz katru noklusējumu no `~/.config`, piemēram, noklusējuma karstos taustiņus. Redigē `~/.config/hypr/bindings.lua`, lai, teiksim, aizstātu [Obsidian](https://obsidian.md/) ar [Joplin](https://joplinapp.org/) (instalē ar `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` noņem esošo saistījumu, pirms pievieno tā aizstājēju. Tas saņem tos pašus argumentus kā `o.bind`, tostarp palaišanas palīgus un saistījuma opcijas. Izmanto `o.bind`, lai pievienotu saistījumu, vai `hl.unbind`, lai noņemtu kādu, to neaizstājot.

### Savu lietotņu palaišana kopā ar sesiju

Ja vēlies, lai kaut kas darbotos katru reizi, kad piesakies, piemēram, sinhronizācijas dēmons, tērzēšanas lietotne vai tavs skripts, ieliec to `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Tas palaiž komandu kā sesijas daļu, tāpēc tā tiek kārtīgi iztīrīta, kad atkal izraksties.

### Savu apvalka eksportu, funkciju un aizstājvārdu pievienošana

Omarchy nāk komplektā ar kaudzi ergonomisku aizstājvārdu un noderīgu funkciju, bet ir ļoti ierasti vēlēties pievienot savējos. Pievieno aizstājvārdus, funkcijas un eksportus `~/.bashrc`. Šis fails atjauninājumos netiks pārrakstīts. Ja vēlies mainīt kādu no Omarchy noklusējumiem, arī to vari droši darīt šeit.

### Vides mainīgo iestatīšana darbvirsmai

Mainīgie, kas jāredz visai darbvirsmai, tostarp grafiskajām lietotnēm, pieder failos zem `~/.config/uwsm/env.d/`. Omarchy sesijas palīgs nolasa šos Bash failus pirms Hyprland palaišanas. Kamēr tos redigē, turi atvērtu strādājošu termināli. Lai atspējotu pārrakstīšanu, pārvieto to ārā no `env.d`. Skati [pieteikšanās atkopšanu](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), ja izmaiņa neļauj pieteikties.

### Savu izvēlnes ierakstu pievienošana

Omarchy izvēlni (`Super + Space`) var paplašināt ar savām rindām, rediģējot `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Ieraksti ir atslēgti ar punktētu id, un tieši id tos ievieto kokā, tāpēc `personal` parādās saknes izvēlnē un `personal.notes` parādās tās iekšpusē:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Izmanto esošu id vēlreiz, un tu pārraksti to rindu, nevis pievieno jaunu. Fails nāk komplektā ar visiem pieejamajiem laukiem, kas dokumentēti kā komentāri.

### Skriptu palaišana pie sistēmas notikumiem

Omarchy izšauj āķus dažos brīžos, un tu vari tiem piekārt savus skriptus. Tie dzīvo `~/.config/omarchy/hooks/<event>.d/`, pa vienai direktorijai katram notikumam, un katrs fails tur, kas nebeidzas ar `.sample`, darbojas ar bash kā tavs lietotājs, kad notikums notiek:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | Uzreiz pēc darbvirsmas palaišanas |
| `post-update` | Tuvojoties `omarchy update` beigām, pēc pakotnēm, migrācijām un pakalpojumu restartēšanas, pirms tiek atjaunināti mise rīki |
| `pre-refresh-pacman` | Pēc tam, kad `omarchy refresh pacman` atkārtoti sinhronizē pakotņu konfigurāciju, pirms tā atjaunina pakotnes; kanāla maiņa to palaiž tajā pašā atsvaidzināšanas solī |
| `theme-set` | Pēc motīva maiņas (motīva nosaukums `$1`) |
| `font-set` | Pēc fonta maiņas (fonta nosaukums `$1`) |
| `battery-low` | Kad akumulators kļūst zems (procenti `$1`) |

Katrai no šīm direktorijām jau ir `.sample` fails, kas parāda āķa formu. Noņem `.sample` no nosaukuma, lai liktu tam strādāt. Lai instalētu skriptu, ko esi uzrakstījis citur, izmanto `omarchy hook install post-boot ~/my-hook`, kas to iekopē un padara izpildāmu.

Divas piezīmes pakotņu āķiem:

- `pre-refresh-pacman` ir vieta, kur pieder pielāgotas krātuves vai `IgnorePkg` rindas, jo tas darbojas pirms pakotņu transakcijas.
- Āķis, kas izmanto `sudo`, neprasīs tavu paroli vēlreiz: `post-update` darbojas, kamēr `omarchy update` sudo autorizācija vēl ir svaiga, un `pre-refresh-pacman` darbojas uzreiz pēc tam, kad `omarchy refresh pacman` pati ir izmantojusi sudo.

### Pašas Omarchy modificēšana

Klausies, šis ir tavs dators. Tu ar to vari darīt, ko vien vēlies. Bet ja tu uzstāj uz iekšējo Omarchy failu maiņu, neredigē `/usr/share/omarchy`. Tā vietā pārslēdzies uz dev kanālu caur _Update > Channel > Dev_. Tas saista Omarchy ar pirmkoda git izrakstu `~/omarchy`, ko vari mainīt pēc sirds patikas. Te neviens tev neteiks priekšā, ko darīt!
