# Konfigurācijas faili (dotfiles)

Gandrīz viss Omarchy ir iestatīts vienkāršos teksta failos, un sava iestatījuma maiņa nozīmē kāda no tiem rediģēšanu. Linux sistēmā tos sauc par dotfiles, jo tie atrodas slēptās mapēs, kuru nosaukumi sākas ar punktu. Ir jāzina divas vietas:

- `~/.config` glabā jūsu failus, jūsu izmaiņām. Atjauninājumi tos atstāj mierā, izņemot retu gadījumu, kad atjauninājumam ir jāatjauno konfigurācija tās oriģinālajā formā, un tad jūsu versija tiek saglabāta tai blakus kā `.bak.<timestamp>` fails.
- `/usr/share/omarchy` glabā Omarchy paša noklusējumus. Nerediģējiet tos: tie pieder Omarchy pakotnei, tāpēc jūsu izmaiņas nākamajā atjauninājumā vienkārši tiks pārrakstītas. Lai mainītu noklusējumu, tā vietā pārrakstiet tā vērtību `~/.config`.

Vienkāršākais ceļš iekšā ir Omarchy izvēlne (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ un _Setup > Config > [file]_ atver galvenās konfigurācijas jūsu redaktorā (Plain jaunās instalācijās, Neovim datoros, kas instalēti pirms 4.6; mainiet to sadaļā _Setup > Defaults > Editor_). Kad jūs šādi rediģējat failu, viss, kam nepieciešama restartēšana, tiek restartēts jūsu vietā, kad aizverat redaktoru.

### Galvenie faili

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Galvenā Hyprland konfigurācija. Ielādē Omarchy noklusējumus un tālāk norādītos jūsu pārrakstīšanas failus. [Uzziniet vairāk par Hyprland konfigurācijām](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Jūsu pašu karstie taustiņi un noklusējumu pārrakstījumi. |
| `~/.config/hypr/monitors.lua` | Monitora iestatījumi, ko monitora panelis neaptver, piemēram, pagriešana, papildu režīmi vai monitora atstāšana izslēgtu. |
| `~/.config/hypr/input.lua` | Kontrolē jūsu tastatūras izkārtojumu, peles un skārienpaliktņa iestatījumus. |
| `~/.config/hypr/looknfeel.lua` | Kontrolē atstarpes, apmales, animācijas un pārējo izskatu. |
| `~/.config/hypr/autostart.lua` | Kontrolē papildu procesus, kas tiek startēti ar sesiju. |
| `~/.config/omarchy/shell.json` | Kontrolē Omarchy čaulu: joslas pozīciju, izkārtojumu un logrīkus, kā arī ekrānsaudzētāja, bloķēšanas un dīkstāves laikus. |
| `~/.config/foot/foot.ini` | Kontrolē jūsu termināli (foot ir noklusējums). |
| `~/.XCompose` | Definē jūsu ātrās piekļuves emoji un vārda un e-pasta automātisko pabeigšanu. Pēc izmaiņu veikšanas noteikti palaidiet `omarchy restart xcompose`. |

Ja galu galā veicat daudz izmaiņu, lai pielāgotu savu iestatījumu, ir laba ideja dublēt visus šos dotfiles. [Stow ir lielisks veids, kā to darīt](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Noklusējumu atjaunošana

Ja jūs sajaucat savu konfigurāciju, ir trīs atsaukšanas līmeņi, no viegla līdz drastiskam:

| What | How | What it does |
| --- | --- | --- |
| Viena konfigurācija | _Update > Config_ Omarchy izvēlnē | Atiestata jūsu izvēlēto konfigurāciju uz Omarchy noklusējumu |
| Visas konfigurācijas | `omarchy reinstall configs` | Atiestata katru konfigurāciju uz noklusējumu |
| Konfigurācijas un pakotnes | `omarchy reinstall` | Pārinstalē visas noklusējuma Omarchy pakotnes, pārslēdz jūs uz stabilo kanālu (edge uz Apple Silicon), pazemina visas pārāk jaunās pakotnes un atiestata visus konfigurācijas failus |

Visi trīs pārraksta jūsu pašu izmaiņas konfigurācijās, ko tie atiestata, tāpēc vispirms nokopējiet visu, ko vēlaties saglabāt.

Ja problēma radās no atjauninājuma, nevis no jūsu pašu labojumiem, [tā vietā atgriezieties pie momentuzņēmuma](48-system-snapshots.md).

### Karstā taustiņa maiņa

Jūs varat mainīt gandrīz katru noklusējumu no `~/.config`, piemēram, noklusējuma karstos taustiņus. Rediģējiet `~/.config/hypr/bindings.lua`, lai, teiksim, aizstātu [Obsidian](https://obsidian.md/) ar [Joplin](https://joplinapp.org/) (instalējiet ar `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` noņem esošo saistījumu pirms tā aizstājēja pievienošanas. Tas pieņem tos pašus argumentus kā `o.bind`, tostarp palaišanas palīgus un saistījuma opcijas. Izmantojiet `o.bind`, lai pievienotu saistījumu, vai `hl.unbind`, lai noņemtu to bez aizstāšanas.

### Savu lietotņu startēšana ar sesiju

Ja vēlaties, lai kaut kas darbotos katru reizi, kad piesakāties, piemēram, sinhronizācijas dēmons, tērzēšanas lietotne vai jūsu pašu skripts, ielieciet to `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Tas startē komandu kā sesijas daļu, tāpēc tā tiek pareizi notīrīta, kad jūs atkal izrakstāties.

### Savu čaulas eksportu, funkciju un aizstājvārdu pievienošana

Omarchy nāk ar kaudzi ergonomisku aizstājvārdu un noderīgu funkciju, bet ir ļoti bieži, ka vēlaties pievienot savus. Pievienojiet aizstājvārdus, funkcijas un eksportus failā `~/.bashrc`. Šis fails atjauninājumos netiks pārrakstīts. Ja vēlaties mainīt kādu no Omarchy noklusējumiem, to varat droši darīt arī šeit.

### Vides mainīgo iestatīšana darbvirsmai

Mainīgie, kas jāredz visai darbvirsmai, tostarp grafiskajām lietotnēm, pieder failiem zem `~/.config/uwsm/env.d/`. Omarchy sesijas palīgs nolasa šos Bash failus pirms Hyprland startēšanas. Rediģēšanas laikā turiet atvērtu darbojošos termināli. Lai atspējotu pārrakstījumu, pārvietojiet to ārā no `env.d`. Skatiet [pieteikšanās atkopšanu](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), ja izmaiņa neļauj pieteikties.

### Savu izvēlnes ierakstu pievienošana

Omarchy izvēlni (`Super + Space`) var paplašināt ar savām rindām, rediģējot `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Ieraksti ir atslēgti ar punktētu id, un id ir tas, kas tos ievieto kokā, tāpēc `personal` parādās saknes izvēlnē un `personal.notes` parādās tās iekšienē:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Atkārtoti izmantojiet esošu id, un jūs pārrakstīsiet šo rindu, nevis pievienosiet jaunu. Fails nāk ar visiem pieejamajiem laukiem, kas dokumentēti kā komentāri.

### Skriptu palaišana sistēmas notikumos

Omarchy aktivizē āķus dažos brīžos, un jūs varat tiem piekārt savus skriptus. Tie atrodas `~/.config/omarchy/hooks/<event>.d/`, viena mape katram notikumam, un katrs fails tur, kas nebeidzas ar `.sample`, tiek palaists ar bash, kā jūsu lietotājs, kad notikums notiek:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | Tūlīt pēc darbvirsmas startēšanas |
| `post-update` | `omarchy update` beigu tuvumā, pēc pakotnēm, migrācijām un pakalpojumu restartēšanas, pirms mise rīki tiek atjaunināti |
| `pre-refresh-pacman` | Pēc tam, kad `omarchy refresh pacman` atkārtoti sinhronizē pakotņu konfigurāciju, pirms tā atjaunina pakotnes; kanāla maiņa to palaiž tajā pašā atsvaidzināšanas solī |
| `theme-set` | Pēc motīva maiņas (motīva nosaukums ir `$1`) |
| `font-set` | Pēc fonta maiņas (fonta nosaukums ir `$1`) |
| `battery-low` | Kad akumulators kļūst zems (procenti ir `$1`) |

Katrā no šīm mapēm jau ir `.sample` fails, kas rāda āķa formu. Noņemiet `.sample` no nosaukuma, lai to liktu lietā. Lai instalētu skriptu, ko esat uzrakstījis citur, izmantojiet `omarchy hook install post-boot ~/my-hook`, kas to iekopē un padara izpildāmu.

Divas piezīmes par pakotņu āķiem:

- `pre-refresh-pacman` ir vieta, kur pieder pielāgoti repozitoriji vai `IgnorePkg` rindas, jo tas tiek palaists pirms pakotņu transakcijas.
- Āķis, kas izmanto `sudo`, vairs neprasīs jūsu paroli: `post-update` tiek palaists, kamēr `omarchy update` sudo autorizācija vēl ir svaiga, un `pre-refresh-pacman` tiek palaists tūlīt pēc tam, kad `omarchy refresh pacman` pats ir izmantojis sudo.

### Paša Omarchy pārveidošana

Klausies, šis ir tavs dators. Tu ar to vari darīt, ko vien vēlies. Bet ja tu uzstāj mainīt iekšējos Omarchy failus, nerediģē `/usr/share/omarchy`. Tā vietā pārslēdzies uz dev kanālu caur _Update > Channel > Dev_. Tas sasaista Omarchy ar pirmkoda git izrakstu mapē `~/omarchy`, ko tu vari mainīt pēc sirds patikas. Šeit nav neviena, kas tev teiks, ko darīt!
