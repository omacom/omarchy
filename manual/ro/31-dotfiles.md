# Dotfiles

Omarchy se configurează în principal prin așa-numitele dotfiles care se află în `~/.config`. Acestea sunt considerate fișierele tale, pentru modificările tale. Fișierele care se află în `/usr/share/omarchy` aparțin chiar lui Omarchy și nu ar trebui să umbli la ele. Dacă trebuie să schimbi ceva în `/usr/share/omarchy`, ar trebui în schimb să suprascrii valoarea în `~/.config`.

Configurațiile cheie pot fi editate direct din meniul Omarchy (`Super + Space`), cum ar fi _Setup > Keyboard > Keybindings_, _Setup > Input_ și _Setup > Config > [file]_. Când faci asta în felul acesta, orice proces care trebuie repornit după editarea configurațiilor va fi repornit automat după ce închizi editorul (Plain pe instalările noi, Neovim pe mașinile instalate înainte de 4.6; îl schimbi prin _Setup > Defaults > Editor_).

Aici ai o listă cu fișierele cheie din `~/.config` și ce controlează fiecare:

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Configurația principală Hyprland. Încarcă valorile implicite Omarchy plus fișierele tale de suprascriere de mai jos. [Află mai multe despre configurațiile Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Combinațiile tale de taste și suprascrierile valorilor implicite. |
| `~/.config/hypr/monitors.lua` | Setări pentru monitor pe care panoul pentru monitoare nu le acoperă, cum ar fi rotirea, moduri suplimentare sau menținerea unui monitor oprit. |
| `~/.config/hypr/input.lua` | Controlează aspectul tastaturii, mouse-ul și setările trackpad-ului. |
| `~/.config/hypr/looknfeel.lua` | Controlează spațiile, marginile, animațiile și restul aspectului. |
| `~/.config/hypr/autostart.lua` | Controlează procesele suplimentare pornite odată cu sesiunea. |
| `~/.config/omarchy/shell.json` | Controlează shell-ul Omarchy: poziția barei, aspectul și widget-urile, plus screensaver-ul, blocarea și timpii de inactivitate. |
| `~/.config/foot/foot.ini` | Controlează terminalul (foot este cel implicit). |
| `~/.XCompose` | Definește emoji-urile tale cu acces rapid și completarea automată pentru nume/e-mail. Asigură-te că rulezi `omarchy-restart-xcompose` după ce faci modificări. |

Dacă ajungi să faci multe modificări ca să-ți ajustezi propria configurație, e o idee bună să faci backup la toate aceste dotfiles. [Stow este o modalitate excelentă de a face asta](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Pornirea propriilor aplicații odată cu sesiunea

Dacă vrei ca ceva să ruleze de fiecare dată când te autentifici — un daemon de sincronizare, o aplicație de chat, propriul tău script — pune-l în `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Asta pornește comanda ca parte a sesiunii, așa că este curățată cum trebuie când te deconectezi din nou.

### Rularea scripturilor la evenimente de sistem

Omarchy declanșează hook-uri la câteva momente, iar tu îți poți agăța propriile scripturi de ele. Ele se află în `~/.config/omarchy/hooks/<event>.d/`, câte un director per eveniment, iar fiecare fișier de acolo care nu se termină în `.sample` rulează cu bash când are loc evenimentul:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | Imediat după ce a pornit desktopul |
| `post-update` | Spre sfârșitul `omarchy update`, după pachete, migrări și repornirea serviciilor, înainte ca instrumentele mise să fie actualizate |
| `pre-refresh-pacman` | După ce `omarchy refresh pacman` resincronizează configurația pachetelor, înainte să actualizeze pachetele; o schimbare de canal îl rulează în timpul aceluiași pas de reîmprospătare |
| `theme-set` | După o schimbare de temă (numele temei în `$1`) |
| `font-set` | După o schimbare de font (numele fontului în `$1`) |
| `battery-low` | Când bateria este aproape descărcată (procentul în `$1`) |

Hook-ul `pre-refresh-pacman` este locul unde își au locul depozitele personalizate sau liniile `IgnorePkg`, deoarece rulează înainte de tranzacția pachetelor. Ambele rulează ca utilizatorul tău. `post-update` rulează cât timp autorizația sudo a `omarchy update` este încă proaspătă, așa că un hook care folosește `sudo` nu îți va cere din nou parola; `pre-refresh-pacman` rulează imediat după ce `omarchy refresh pacman` a folosit el însuși sudo.

Fiecare dintre aceste directoare conține deja un fișier `.sample` care arată forma unui hook — scoate `.sample` din nume ca să-l pui la treabă. Ca să instalezi un script pe care l-ai scris în altă parte, folosește `omarchy hook install post-boot ~/my-hook`, care îl copiază acolo și îl face executabil.

### Adăugarea propriilor intrări în meniu

Meniul Omarchy (`Super + Space`) poate fi extins cu propriile tale rânduri editând `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Intrările sunt identificate printr-un id cu puncte, iar id-ul este cel care le plasează în arbore, așa că `personal` apare în meniul rădăcină, iar `personal.notes` apare în interiorul lui:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Refolosește un id existent și vei suprascrie acel rând în loc să adaugi unul nou. Fișierul vine cu toate câmpurile disponibile documentate sub formă de comentarii.

### Adăugarea propriilor exporturi, funcții și aliasuri de shell

Omarchy vine cu o mulțime de aliasuri ergonomice și funcții utile, dar este foarte frecvent să vrei să le adaugi pe ale tale. Ar trebui să adaugi deopotrivă aliasuri, funcții și exporturi în `~/.bashrc`. Acest fișier nu va fi suprascris la actualizări. Dacă vrei să schimbi oricare dintre valorile implicite Omarchy, le poți adăuga în siguranță și aici.

### Setarea variabilelor de mediu pentru desktop

Exporturile sesiunii desktop își au locul în `~/.config/uwsm/env.d/`. Aceste fișiere rulează înainte să pornească desktopul, așa că o eroare de shell te poate trimite înapoi la ecranul de autentificare. Ține deschis un terminal funcțional cât timp le editezi. Ca să dezactivezi o suprascriere, mut-o afară din `env.d`. Vezi [recuperarea autentificării](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) dacă o modificare te împiedică să te autentifici.

### Modificarea fișierelor interne Omarchy

Uite, acesta este computerul tău. Poți face ce vrei cu el, dar te-aș sfătui să nu faci modificări direct în fișierele din `/usr/share/omarchy`. Ele aparțin pachetului pacman Omarchy, așa că modificările tale vor fi pur și simplu suprascrise la următoarea actualizare. E mai bine să suprascrii în schimb, în folderul `~/.config/*`, orice valori implicite care nu îți plac.

Poți schimba aproape totul în felul acesta, cum ar fi combinațiile implicite de taste. Pur și simplu editează `~/.config/hypr/bindings.lua` ca să, să zicem, înlocuiești [Obsidian](https://obsidian.md/) cu [Joplin](https://joplinapp.org/) (instalează cu `omarchy-pkg-add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` elimină combinația existentă înainte să o adauge pe cea de înlocuire. Acceptă aceleași argumente ca `o.bind`, inclusiv helperi de lansare și opțiuni pentru combinații. Folosește `o.bind` ca să adaugi o combinație sau `hl.unbind` ca să elimini una fără să o înlocuiești.

Dacă insiști să umbli la fișierele interne Omarchy, treci pe canalul dev prin _Update > Channel > Dev_. Asta leagă Omarchy de un checkout git al codului sursă în `~/omarchy`, pe care ești liber să îl schimbi după pofta inimii. Nu e nimeni aici să-ți spună ce să faci!

### Resetarea oricăror modificări

Dacă ajungi să faci harababură în configurații, le poți readuce oricând la valorile implicite prin _Update > Config_ în meniul Omarchy. Sau rulând `omarchy reinstall configs` ca să resetezi totul.
