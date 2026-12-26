# Fișiere de configurare (Dotfiles)

Aproape tot ce ține de Omarchy e setat în fișiere text simplu, iar schimbarea configurației tale înseamnă să editezi unul dintre ele. Pe Linux acestea se numesc dotfiles, pentru că se află în foldere ascunse ale căror nume încep cu un punct. Sunt două locuri pe care trebuie să le știi:

- `~/.config` îți găzduiește fișierele, pentru modificările tale. Actualizările le lasă în pace, cu excepția cazurilor rare în care o actualizare trebuie să restaureze o configurație la forma sa originală, iar atunci versiunea ta e păstrată lângă ea ca un fișier `.bak.<timestamp>`.
- `/usr/share/omarchy` conține valorile implicite ale Omarchy. Nu le edita: aparțin pachetului Omarchy, așa că modificările tale sunt pur și simplu suprascrise la următoarea actualizare. Ca să schimbi o valoare implicită, suprascrie-i valoarea în `~/.config` în schimb.

Cea mai ușoară cale de intrare e meniul Omarchy (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Hardware > Input_ și _Setup > Config > [file]_ deschid configurațiile principale în editorul tău (Plain pe instalările noi, Neovim pe mașinile instalate înainte de 4.6; schimbă-l din _Setup > Defaults > Editor_). Când editezi un fișier în acest fel, tot ce trebuie repornit e repornit pentru tine când închizi editorul.

### Fișierele cheie

| Fișier                  | Scop              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Configurația principală Hyprland. Încarcă valorile implicite Omarchy plus fișierele tale de suprascriere de mai jos. [Află mai multe despre configurațiile Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Tastele tale rapide proprii și suprascrierile valorilor implicite. |
| `~/.config/hypr/monitors.lua` | Setări pentru monitor pe care panoul pentru monitoare nu le acoperă, cum ar fi rotația, modurile suplimentare sau menținerea unui monitor oprit. |
| `~/.config/hypr/input.lua` | Controlează aspectul tastaturii, mouse-ul și setările trackpadului. |
| `~/.config/hypr/looknfeel.lua` | Controlează spațiile, marginile, animațiile și restul aspectului. |
| `~/.config/hypr/autostart.lua` | Controlează procesele suplimentare pornite odată cu sesiunea. |
| `~/.config/omarchy/shell.json` | Controlează shell-ul Omarchy: poziția barei, aspectul și widgeturile, plus screensaverul, blocarea și timpii de inactivitate. |
| `~/.config/foot/foot.ini` | Controlează terminalul tău (foot e cel implicit). |
| `~/.XCompose` | Definește emoji-urile tale cu acces rapid și autocompletarea pentru nume/e-mail. Asigură-te că rulezi `omarchy restart xcompose` după ce faci modificări. |

Dacă ajungi să faci multe modificări ca să-ți ajustezi propria configurație, e o idee bună să faci backup tuturor acestor dotfiles. [Stow e o modalitate excelentă de a face asta](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Revenirea la valorile implicite

Dacă-ți dai configurația peste cap, ai trei niveluri la care poți reveni, de la cel mai blând la cel mai drastic:

| Ce | Cum | Ce face |
| --- | --- | --- |
| O configurație | _Update > Config_ în meniul Omarchy | Resetează configurația pe care o alegi la valoarea implicită Omarchy |
| Toate configurațiile | `omarchy reinstall configs` | Resetează fiecare configurație la valoarea implicită |
| Configurații și pachete | `omarchy reinstall` | Reinstalează toate pachetele implicite Omarchy, te trece pe canalul stable (edge pe Apple Silicon), retrogradează orice pachete care sunt prea noi și resetează toate fișierele de configurare |

Toate trei îți suprascriu propriile modificări din configurațiile pe care le resetează, așa că copiază mai întâi tot ce vrei să păstrezi.

Dacă problema a venit de la o actualizare, nu de la propriile tale editări, [revino la un snapshot](48-system-snapshots.md) în schimb.

### Schimbarea unei taste rapide

Poți schimba aproape orice valoare implicită din `~/.config`, cum ar fi tastele rapide implicite. Editează `~/.config/hypr/bindings.lua` ca să, să zicem, înlocuiești [Obsidian](https://obsidian.md/) cu [Joplin](https://joplinapp.org/) (instalează cu `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` elimină asocierea existentă înainte să-i adauge înlocuitorul. Acceptă aceleași argumente ca `o.bind`, inclusiv ajutoarele de lansare și opțiunile de asociere. Folosește `o.bind` ca să adaugi o asociere sau `hl.unbind` ca să elimini una fără s-o înlocuiești.

### Pornirea propriilor aplicații odată cu sesiunea

Dacă vrei ca ceva să ruleze de fiecare dată când te autentifici, cum ar fi un daemon de sincronizare, o aplicație de chat sau propriul tău script, pune-l în `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Asta pornește comanda ca parte a sesiunii, așa că e curățată cum trebuie când te deconectezi din nou.

### Adăugarea propriilor exporturi, funcții și aliasuri de shell

Omarchy vine cu o grămadă de aliasuri ergonomice și funcții utile, dar e foarte obișnuit să vrei să le adaugi pe ale tale. Adaugă aliasuri, funcții și exporturi în `~/.bashrc`. Acest fișier nu va fi suprascris la actualizări. Dacă vrei să schimbi oricare dintre valorile implicite Omarchy, o poți face în siguranță și aici.

### Setarea variabilelor de mediu pentru desktop

Variabilele pe care ar trebui să le vadă întregul desktop, inclusiv aplicațiile grafice, își au locul în fișiere sub `~/.config/uwsm/env.d/`. Ajutorul de sesiune Omarchy citește aceste fișiere Bash înainte să pornească Hyprland. Ține un terminal funcțional deschis în timp ce le editezi. Ca să dezactivezi o suprascriere, mut-o din `env.d`. Vezi [recuperarea autentificării](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) dacă o modificare te împiedică să te autentifici.

### Adăugarea propriilor intrări în meniu

Meniul Omarchy (`Super + Space`) poate fi extins cu propriile tale rânduri editând `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Intrările sunt identificate printr-un id cu puncte, iar id-ul e cel care le plasează în arbore, așa că `personal` apare în meniul rădăcină, iar `personal.notes` apare în interiorul lui:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Refolosește un id existent și suprascrii rândul respectiv în loc să adaugi unul nou. Fișierul vine cu toate câmpurile disponibile documentate sub formă de comentarii.

### Rularea scripturilor la evenimente de sistem

Omarchy declanșează hook-uri în câteva momente, iar tu poți agăța de ele propriile tale scripturi. Ele se află în `~/.config/omarchy/hooks/<event>.d/`, câte un director pentru fiecare eveniment, iar fiecare fișier de acolo care nu se termină în `.sample` rulează cu bash, ca utilizatorul tău, când are loc evenimentul:

| Eveniment | Când rulează |
| ----- | ------------ |
| `post-boot` | Imediat după ce desktopul a pornit |
| `post-update` | Spre sfârșitul lui `omarchy update`, după pachete, migrări și repornirile serviciilor, înainte ca instrumentele mise să fie actualizate |
| `pre-refresh-pacman` | După ce `omarchy refresh pacman` resincronizează configurația pachetelor, înainte să actualizeze pachetele; o schimbare de canal îl rulează în timpul aceluiași pas de reîmprospătare |
| `theme-set` | După o schimbare de temă (numele temei în `$1`) |
| `font-set` | După o schimbare de font (numele fontului în `$1`) |
| `battery-low` | Când bateria e aproape descărcată (procentul în `$1`) |

Fiecare dintre acele directoare conține deja un fișier `.sample` care arată forma unui hook. Scoate `.sample` din nume ca să-l pui la treabă. Ca să instalezi un script pe care l-ai scris în altă parte, folosește `omarchy hook install post-boot ~/my-hook`, care îl copiază acolo și îl face executabil.

Două observații pentru hook-urile de pachete:

- `pre-refresh-pacman` e locul potrivit pentru depozitele personalizate sau liniile `IgnorePkg`, fiindcă rulează înainte de tranzacția de pachete.
- Un hook care folosește `sudo` nu-ți va cere parola din nou: `post-update` rulează în timp ce autorizarea sudo a lui `omarchy update` e încă proaspătă, iar `pre-refresh-pacman` rulează imediat după ce `omarchy refresh pacman` a folosit el însuși sudo.

### Modificarea directă a Omarchy

Uite, acesta e computerul tău. Poți face ce vrei cu el. Dar dacă insiști să schimbi fișierele interne Omarchy, nu edita `/usr/share/omarchy`. Treci în schimb pe canalul dev prin _Update > Channel > Dev_. Asta leagă Omarchy de un checkout git al codului sursă din `~/omarchy`, pe care ești liber să-l schimbi după pofta inimii. Nu-i nimeni aici să-ți spună ce să faci!
