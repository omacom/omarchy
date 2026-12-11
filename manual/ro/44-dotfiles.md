# Fișiere de configurare (Dotfiles)

Aproape tot ce ține de Omarchy este setat în fișiere text simple, iar ca să-ți schimbi configurația trebuie să editezi unul dintre ele. Pe Linux acestea se numesc dotfiles, pentru că se află în foldere ascunse ale căror nume încep cu un punct. Sunt două locuri pe care trebuie să le știi:

- `~/.config` conține fișierele tale, pentru modificările tale. Actualizările le lasă în pace, cu excepția cazurilor rare în care o actualizare trebuie să restaureze o configurație la original, iar atunci versiunea ta este păstrată lângă ea ca fișier `.bak.<timestamp>`.
- `/usr/share/omarchy` conține valorile implicite proprii ale Omarchy. Nu le edita: aparțin pachetului Omarchy, așa că modificările tale sunt pur și simplu suprascrise la următoarea actualizare. Ca să schimbi o valoare implicită, suprascrie-i valoarea în `~/.config` în schimb.

Cea mai ușoară cale de acces este meniul Omarchy (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ și _Setup > Config > [file]_ deschid configurațiile esențiale în editorul tău (Plain pe instalările noi, Neovim pe mașinile instalate înainte de 4.6; îl schimbi din _Setup > Defaults > Editor_). Când editezi un fișier în felul acesta, tot ce trebuie repornit este repornit pentru tine când închizi editorul.

### Fișierele esențiale

| Fișier                  | Scop              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Configurația principală Hyprland. Încarcă valorile implicite Omarchy plus fișierele tale de suprascriere de mai jos. [Află mai multe despre configurațiile Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Tastele tale rapide proprii și suprascrierile valorilor implicite. |
| `~/.config/hypr/monitors.lua` | Setări pentru monitor pe care panoul pentru monitoare nu le acoperă, cum ar fi rotația, moduri suplimentare sau menținerea unui monitor oprit. |
| `~/.config/hypr/input.lua` | Controlează dispunerea tastaturii tale, setările pentru mouse și trackpad. |
| `~/.config/hypr/looknfeel.lua` | Controlează spațiile, marginile, animațiile și restul aspectului. |
| `~/.config/hypr/autostart.lua` | Controlează procesele suplimentare pornite odată cu sesiunea. |
| `~/.config/omarchy/shell.json` | Controlează shell-ul Omarchy: poziția barei, dispunerea și widgeturile, plus screensaver, blocarea și timpii de inactivitate. |
| `~/.config/foot/foot.ini` | Controlează terminalul tău (foot este cel implicit). |
| `~/.XCompose` | Definește emoji-urile tale cu acces rapid și completarea automată pentru nume/email. Asigură-te că rulezi `omarchy restart xcompose` după ce faci modificări. |

Dacă ajungi să faci multe modificări ca să-ți ajustezi propria configurație, e o idee bună să faci backup la toate aceste dotfiles. [Stow este o modalitate excelentă de a face asta](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Revenirea la valorile implicite

Dacă îți dai peste cap configurația, există trei niveluri de anulare, de la blând la drastic:

| Ce | Cum | Ce face |
| --- | --- | --- |
| O configurație | _Update > Config_ în meniul Omarchy | Resetează configurația pe care o alegi la valoarea implicită Omarchy |
| Toate configurațiile | `omarchy reinstall configs` | Resetează fiecare configurație la valoarea implicită |
| Configurații și pachete | `omarchy reinstall` | Reinstalează toate pachetele implicite Omarchy, te pune pe canalul stable (edge pe Apple Silicon), retrogradează orice pachete care sunt prea noi și resetează toate fișierele de configurare |

Toate trei suprascriu modificările tale din configurațiile pe care le resetează, așa că mai întâi copiază tot ce vrei să păstrezi.

Dacă problema a venit de la o actualizare, nu de la modificările tale, [revino la un snapshot](48-system-snapshots.md) în schimb.

### Schimbarea unei taste rapide

Poți schimba aproape orice valoare implicită din `~/.config`, cum ar fi tastele rapide implicite. Editează `~/.config/hypr/bindings.lua` ca, să zicem, să înlocuiești [Obsidian](https://obsidian.md/) cu [Joplin](https://joplinapp.org/) (instalează cu `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` elimină asocierea existentă înainte de a o adăuga pe cea care o înlocuiește. Acceptă aceleași argumente ca `o.bind`, inclusiv funcții ajutătoare pentru lansare și opțiuni de asociere. Folosește `o.bind` ca să adaugi o asociere sau `hl.unbind` ca să elimini una fără să o înlocuiești.

### Pornirea propriilor aplicații odată cu sesiunea

Dacă vrei ca ceva să ruleze de fiecare dată când te autentifici, cum ar fi un daemon de sincronizare, o aplicație de chat sau propriul tău script, pune-l în `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Asta pornește comanda ca parte a sesiunii, așa că este curățată corespunzător când te deconectezi din nou.

### Adăugarea propriilor exporturi, funcții și aliasuri de shell

Omarchy vine cu o mulțime de aliasuri ergonomice și funcții utile, dar este foarte obișnuit să vrei să le adaugi pe ale tale. Adaugă aliasuri, funcții și exporturi în `~/.bashrc`. Acest fișier nu va fi suprascris la actualizări. Dacă vrei să schimbi oricare dintre valorile implicite Omarchy, poți face asta în siguranță și aici.

### Setarea variabilelor de mediu pentru desktop

Variabilele pe care ar trebui să le vadă întregul desktop, nu doar terminalul tău, aparțin fișierelor de sub `~/.config/uwsm/env.d/` (UWSM este managerul de sesiune care pornește desktopul). Aceste fișiere rulează înainte ca desktopul tău să pornească, așa că o eroare de shell într-unul dintre ele te poate trimite înapoi la ecranul de autentificare. Ține un terminal funcțional deschis în timp ce le editezi. Ca să dezactivezi o suprascriere, mut-o din `env.d`. Vezi [recuperarea autentificării](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) dacă o modificare te împiedică să te autentifici.

### Adăugarea propriilor intrări în meniu

Meniul Omarchy (`Super + Space`) poate fi extins cu propriile tale rânduri editând `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Intrările sunt identificate printr-un id cu puncte, iar id-ul este cel care le plasează în arbore, așa că `personal` apare în meniul rădăcină, iar `personal.notes` apare în interiorul lui:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Refolosește un id existent și suprascrii rândul respectiv în loc să adaugi unul nou. Fișierul vine cu toate câmpurile disponibile documentate sub formă de comentarii.

### Rularea scripturilor la evenimente de sistem

Omarchy declanșează hook-uri în câteva momente, iar tu îți poți agăța propriile scripturi de ele. Ele se află în `~/.config/omarchy/hooks/<event>.d/`, câte un director pentru fiecare eveniment, iar fiecare fișier de acolo care nu se termină în `.sample` rulează cu bash, ca utilizatorul tău, când are loc evenimentul:

| Eveniment | Când rulează |
| ----- | ------------ |
| `post-boot` | Imediat după ce desktopul a pornit |
| `post-update` | Spre sfârșitul `omarchy update`, după pachete, migrări și reporniri ale serviciilor, înainte ca instrumentele mise să fie actualizate |
| `pre-refresh-pacman` | După ce `omarchy refresh pacman` resincronizează configurația pachetelor, înainte să actualizeze pachetele; o schimbare de canal îl rulează în timpul aceluiași pas de reîmprospătare |
| `theme-set` | După o schimbare de temă (numele temei în `$1`) |
| `font-set` | După o schimbare de font (numele fontului în `$1`) |
| `battery-low` | Când bateria scade (procentul în `$1`) |

Fiecare dintre acele directoare conține deja un fișier `.sample` care arată forma unui hook. Scoate `.sample` din nume ca să-l pui la treabă. Ca să instalezi un script pe care l-ai scris în altă parte, folosește `omarchy hook install post-boot ~/my-hook`, care îl copiază acolo și îl face executabil.

Două observații pentru hook-urile de pachete:

- `pre-refresh-pacman` este locul unde aparțin depozitele personalizate sau liniile `IgnorePkg`, deoarece rulează înainte de tranzacția pachetelor.
- Un hook care folosește `sudo` nu-ți va cere parola din nou: `post-update` rulează în timp ce autorizarea sudo a `omarchy update` este încă proaspătă, iar `pre-refresh-pacman` rulează imediat după ce `omarchy refresh pacman` a folosit el însuși sudo.

### Să modifici Omarchy însuși

Uite, acesta este computerul tău. Poți face ce vrei cu el. Dar dacă insiști să schimbi fișierele interne Omarchy, nu edita `/usr/share/omarchy`. Treci în schimb pe canalul dev din _Update > Channel > Dev_. Asta leagă Omarchy de un checkout git al codului sursă din `~/omarchy`, pe care ești liber să-l schimbi după pofta inimii. Nu-i nimeni aici să-ți spună ce să faci!
