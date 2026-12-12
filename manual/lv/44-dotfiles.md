# Konfigurācijas faili (Dotfiles)

Gandrīz viss Omarchy ir iestatīts vienkāršos teksta failos, un savas konfigurācijas maiņa nozīmē kāda no tiem rediģēšanu. Linux sistēmā tos sauc par dotfiles, jo tie atrodas slēgtās mapēs, kuru nosaukumi sākas ar punktu. Jāzina divas vietas:

- `~/.config` glabā jūsu failus jūsu izmaiņām. Atjauninājumi tos atstāj mierā, izņemot retus gadījumus, kad atjauninājumam ir jāatjauno konfigurācija uz oriģinālu, un tad jūsu versija tiek saglabāta blakus kā `.bak.<timestamp>` fails.
- `/usr/share/omarchy` glabā paša Omarchy noklusējumus. Nerediģējiet šos: tie pieder Omarchy pakotnei, tāpēc jūsu izmaiņas nākamajā atjauninājumā vienkārši tiks pārrakstītas. Lai mainītu noklusējumu, tā vietā pārrakstiet tā vērtību `~/.config`.

Vienkāršākais ceļš ir Omarchy izvēlne (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ un _Setup > Config > [file]_ atver galvenās konfigurācijas jūsu redaktorā (Plain jaunās instalācijās, Neovim ierīcēs, kas instalētas pirms 4.6; mainiet to sadaļā _Setup > Defaults > Editor_). Kad rediģējat failu šādā veidā, viss, kas jārestartē, tiek restartēts jūsu vietā, kad aizverat redaktoru.

### Galvenie faili

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Galvenā Hyprland konfigurācija. Ielādē Omarchy noklusējumus plus jūsu turpmāk norādītos pārrakstīšanas failus. [Uzzināt vairāk par Hyprland konfigurācijām](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Jūsu pašu īsinājumtaustiņi un noklusējumu pārrakstījumi. |
| `~/.config/hypr/monitors.lua` | Monitora iestatījumi, ko monitora panelis neaptver, piemēram, pagriešana, papildu režīmi vai monitora izslēgta atstāšana. |
| `~/.config/hypr/input.lua` | Kontrolē jūsu tastatūras izkārtojumu, peles un skārienpaliktņa iestatījumus. |
| `~/.config/hypr/looknfeel.lua` | Kontrolē atstarpes, apmales, animācijas un pārējo izskatu. |
| `~/.config/hypr/autostart.lua` | Kontrolē papildu procesus, kas tiek palaisti kopā ar sesiju. |
| `~/.config/omarchy/shell.json` | Kontrolē Omarchy apvalku: joslas novietojumu, izkārtojumu un logrīkus, kā arī ekrānsaudzētāja, bloķēšanas un dīkstāves laikus. |
| `~/.config/foot/foot.ini` | Kontrolē jūsu termināli (foot ir noklusējums). |
| `~/.XCompose` | Definē jūsu ātras piekļuves emocijzīmes un vārda/e-pasta automātisko pabeigšanu. Noteikti palaidiet `omarchy restart xcompose` pēc izmaiņu veikšanas. |

Ja galu galā veicat daudz izmaiņu, lai pielāgotu savu konfigurāciju, ir vērts dublēt visus šos dotfiles. [Stow ir lielisks veids, kā to izdarīt](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Atiestatīšana uz noklusējumiem

Ja sabojājat savu konfigurāciju, ir trīs atsaukšanas līmeņi, no saudzīgākā līdz radikālākajam:

| What | How | What it does |
| --- | --- | --- |
| Viena konfigurācija | _Update > Config_ Omarchy izvēlnē | Atiestata jūsu izvēlēto konfigurāciju uz Omarchy noklusējumu |
| Visas konfigurācijas | `omarchy reinstall configs` | Atiestata katru konfigurāciju uz noklusējumu |
| Konfigurācijas un pakotnes | `omarchy reinstall` | Pārinstalē visas noklusējuma Omarchy pakotnes, pārslēdz jūs uz stable kanālu (edge Apple Silicon ierīcēs), pazemina visas pakotnes, kas ir pārāk jaunas, un atiestata visus konfigurācijas failus |

Visi trīs pārraksta jūsu pašu izmaiņas konfigurācijās, ko tie atiestata, tāpēc vispirms nokopējiet visu, ko vēlaties saglabāt.

Ja problēma radās no atjauninājuma, nevis no jūsu pašu labojumiem, tā vietā [atgriezieties pie momentuzņēmuma](48-system-snapshots.md).

### Īsinājumtaustiņa maiņa

Jūs varat mainīt gandrīz katru noklusējumu no `~/.config`, piemēram, noklusējuma īsinājumtaustiņus. Rediģējiet `~/.config/hypr/bindings.lua`, lai, piemēram, aizstātu [Obsidian](https://obsidian.md/) ar [Joplin](https://joplinapp.org/) (instalējiet ar `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` noņem esošo piesaisti pirms tās aizstājēja pievienošanas. Tam ir tādi paši argumenti kā `o.bind`, tostarp palaišanas palīgi un piesaistes opcijas. Izmantojiet `o.bind`, lai pievienotu piesaisti, vai `hl.unbind`, lai noņemtu to bez aizstāšanas.

### Savu lietotņu palaišana kopā ar sesiju

Ja vēlaties, lai kaut kas darbotos katru reizi, kad piesakāties, piemēram, sinhronizācijas dēmons, tērzēšanas lietotne vai jūsu pašu skripts, ielieciet to `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Tas palaiž komandu kā sesijas daļu, tāpēc tā tiek pareizi notīrīta, kad atkal atsakāties.

### Savu apvalka eksportu, funkciju un aizstājvārdu pievienošana

Omarchy nāk ar kaudzi ergonomisku aizstājvārdu un noderīgu funkciju, bet ir ļoti ierasti vēlēties pievienot savus. Pievienojiet aizstājvārdus, funkcijas un eksportus `~/.bashrc`. Šis fails atjauninājumos netiks pārrakstīts. Ja vēlaties mainīt kādu no Omarchy noklusējumiem, varat to droši darīt arī šeit.

### Vides mainīgo iestatīšana darbvirsmai

Mainīgie, kas jāredz visai darbvirsmai, ne tikai jūsu terminālim, pieder failiem sadaļā `~/.config/uwsm/env.d/` (UWSM ir sesiju pārvaldnieks, kas palaiž darbvirsmu). Šie faili darbojas pirms jūsu darbvirsmas palaišanas, tāpēc apvalka kļūda vienā no tiem var nosūtīt jūs atpakaļ uz pieteikšanās ekrānu. Rediģējot tos, turiet atvērtu darbojošos termināli. Lai atspējotu pārrakstījumu, pārvietojiet to ārā no `env.d`. Skatiet [pieteikšanās atkopšanu](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), ja izmaiņa neļauj pieteikties.

### Savu izvēlnes ierakstu pievienošana

Omarchy izvēlni (`Super + Space`) var paplašināt ar savām rindām, rediģējot `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Ieraksti ir atslēgti ar punktu atdalītu id, un id ir tas, kas tos ievieto kokā, tāpēc `personal` parādās saknes izvēlnē, bet `personal.notes` parādās tajā iekšā:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Izmantojiet esošu id atkārtoti, un jūs pārrakstīsiet šo rindu, nevis pievienosiet jaunu. Failā visi pieejamie lauki ir dokumentēti kā komentāri.

### Skriptu palaišana sistēmas notikumos

Omarchy iedarbina āķus dažos brīžos, un jūs varat tiem piekabināt savus skriptus. Tie dzīvo `~/.config/omarchy/hooks/<event>.d/`, viena mape katram notikumam, un katrs fails tajā, kas nebeidzas ar `.sample`, notikuma brīdī darbojas ar bash, kā jūsu lietotājs:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | Tieši pēc darbvirsmas palaišanas |
| `post-update` | `omarchy update` beigu tuvumā, pēc pakotnēm, migrācijām un pakalpojumu restartēšanas, pirms tiek atjaunināti mise rīki |
| `pre-refresh-pacman` | Pēc tam, kad `omarchy refresh pacman` atkārtoti sinhronizē pakotņu konfigurāciju, pirms tas atjaunina pakotnes; kanāla maiņa to palaiž tās pašas atsvaidzināšanas soļa laikā |
| `theme-set` | Pēc motīva maiņas (motīva nosaukums `$1`) |
| `font-set` | Pēc fonta maiņas (fonta nosaukums `$1`) |
| `battery-low` | Kad akumulators izlādējas (procenti `$1`) |

Katrā no šīm mapēm jau ir `.sample` fails, kas parāda āķa formu. Atmetiet `.sample` no nosaukuma, lai liktu to darbā. Lai instalētu skriptu, ko esat uzrakstījis citur, izmantojiet `omarchy hook install post-boot ~/my-hook`, kas to iekopē un padara izpildāmu.

Divas piezīmes par pakotņu āķiem:

- `pre-refresh-pacman` ir vieta, kur pieder pielāgotas krātuves vai `IgnorePkg` rindas, jo tas darbojas pirms pakotņu transakcijas.
- Āķis, kas izmanto `sudo`, neprasīs jūsu paroli vēlreiz: `post-update` darbojas, kamēr `omarchy update` sudo autorizācija vēl ir svaiga, un `pre-refresh-pacman` darbojas tūlīt pēc tam, kad `omarchy refresh pacman` pats ir izmantojis sudo.

### Paša Omarchy pārveidošana

Klausieties, šis ir jūsu dators. Jūs ar to varat darīt visu, ko vēlaties. Bet, ja uzstājāt uz iekšējo Omarchy failu maiņu, nerediģējiet `/usr/share/omarchy`. Tā vietā pārslēdzieties uz dev kanālu sadaļā _Update > Channel > Dev_. Tas saista Omarchy ar pirmkoda git izrakstu `~/omarchy`, ko varat brīvi mainīt, cik vien sirds kāro. Šeit nav neviena, kas jums teiktu, ko darīt!
