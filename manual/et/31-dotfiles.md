# Dotfiles

Omarchy on peamiselt seadistatud läbi niinimetatud dotfailide, mis asuvad `~/.config` kaustas. Neid peetakse sinu failideks sinu muudatuste jaoks. Failid, mis asuvad `/usr/share/omarchy` kaustas, kuuluvad Omarchyle endale ja sa ei peaks nendega jamama. Kui sul on vaja midagi `/usr/share/omarchy` kaustas muuta, peaksid selle väärtuse hoopis `~/.config` kaustas üle kirjutama.

Põhiseadistusi saab muuta otse Omarchy menüüst (`Super + Space`), näiteks _Setup > Keyboard > Keybindings_, _Setup > Input_ ja _Setup > Config > [file]_. Kui teed seda sel viisil, käivitatakse kõik protsessid, mis tuleb pärast seadistuste muutmist taaskäivitada, automaatselt uuesti, kui oled redaktori sulgenud (uutel installidel Plain, enne 4.6 installitud masinatel Neovim; saad seda muuta valiku _Setup > Defaults > Editor_ kaudu).

Siin on loend `~/.config` kausta põhifailidest ja sellest, mida need juhivad:

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Hyprlandi põhiseadistus. Laadib Omarchy vaikeväärtused pluss sinu alltoodud ülekirjutusfailid. [Lisateave Hyprlandi seadistuste kohta](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Sinu enda klahviseosed ja vaikeväärtuste ülekirjutused. |
| `~/.config/hypr/monitors.lua` | Monitori seaded, mida monitori paneel ei kata, näiteks pööramine, lisarežiimid või monitori väljalülitatuna hoidmine. |
| `~/.config/hypr/input.lua` | Juhib sinu klaviatuuripaigutust, hiirt ja puuteplaadi seadeid. |
| `~/.config/hypr/looknfeel.lua` | Juhib vahesid, ääriseid, animatsioone ja ülejäänud välimust. |
| `~/.config/hypr/autostart.lua` | Juhib seansiga käivitatavaid lisaprotsesse. |
| `~/.config/omarchy/shell.json` | Juhib Omarchy shelli: riba asukohta, paigutust ja vidinaid, pluss ekraanisäästja, lukustuse ja jõudeoleku ajastusi. |
| `~/.config/foot/foot.ini` | Juhib sinu terminali (foot on vaikevalik). |
| `~/.XCompose` | Määrab sinu kiirpääsu emotikonid ning nime/e-posti automaatlõpetamise. Ära unusta pärast muudatuste tegemist käivitada `omarchy-restart-xcompose`. |

Kui teed lõpuks palju muudatusi, et oma seadistust kohandada, on hea mõte kõik need dotfailid varundada. [Stow on selleks suurepärane vahend](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Oma rakenduste käivitamine koos seansiga

Kui soovid, et midagi käivituks iga kord, kui sisse logid — sünkroonimisdeemon, vestlusrakendus, sinu enda skript — pane see faili `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

See käivitab käsu seansi osana, nii et see puhastatakse korralikult, kui uuesti välja logid.

### Skriptide käivitamine süsteemisündmustel

Omarchy käivitab konkreetsetel hetkedel hooke ja sa saad nende külge oma skripte riputada. Need asuvad `~/.config/omarchy/hooks/<event>.d/` kaustas, iga sündmuse jaoks üks kaust, ja iga sealne fail, mis ei lõpe `.sample` laiendiga, käivitatakse sündmuse toimumisel bashiga:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | Kohe pärast töölaua käivitumist |
| `post-update` | `omarchy update` lõpu lähedal, pärast pakette, migratsioone ja teenuste taaskäivitusi, enne mise tööriistade värskendamist |
| `pre-refresh-pacman` | Pärast seda, kui `omarchy refresh pacman` pakettide seadistuse uuesti sünkroonib, enne pakettide värskendamist; kanalivahetus käivitab selle sama värskendussammu ajal |
| `theme-set` | Pärast teema muutmist (teema nimi on `$1`) |
| `font-set` | Pärast fondi muutmist (fondi nimi on `$1`) |
| `battery-low` | Kui aku tase langeb madalale (protsent on `$1`) |

`pre-refresh-pacman` hook on koht, kuhu kuuluvad kohandatud repositooriumid või `IgnorePkg` read, kuna see käivitub enne pakettide tehingut. Mõlemad töötavad sinu kasutajana. `post-update` töötab ajal, mil `omarchy update` sudo autoriseerimine on veel värske, nii et hook, mis kasutab käsku `sudo`, ei küsi sinu parooli uuesti; `pre-refresh-pacman` töötab kohe pärast seda, kui `omarchy refresh pacman` on ise sudo't kasutanud.

Igas neist kaustadest on juba `.sample` fail, mis näitab hooki kuju — eemalda nimest `.sample`, et see tööle panna. Enda mujal kirjutatud skripti installimiseks kasuta käsku `omarchy hook install post-boot ~/my-hook`, mis kopeerib selle sinna ja teeb käivitatavaks.

### Oma menüükirjete lisamine

Omarchy menüüd (`Super + Space`) saab laiendada oma ridadega, muutes faili `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Kirjed on võtmestatud punktidega id abil ja id on see, mis paigutab need puusse, nii et `personal` ilmub juurmenüüsse ja `personal.notes` selle sisse:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Kasuta olemasolevat id-d uuesti ja kirjutad selle rea üle, selle asemel et uut lisada. Failiga on kaasas kõik saadaolevad väljad, mis on dokumenteeritud kommentaaridena.

### Oma shelli eksportide, funktsioonide ja aliase lisamine

Omarchyga on kaasas hulk ergonoomilisi aliaseid ja kasulikke funktsioone, kuid oma lisamine on väga tavaline soov. Nii aliasid, funktsioonid kui ka ekspordid peaksid lisama faili `~/.bashrc`. Seda faili värskendustel üle ei kirjutata. Kui soovid mõnda Omarchy vaikeväärtust muuta, võid ka need siia turvaliselt lisada.

### Keskkonnamuutujate seadmine töölaua jaoks

Töölaua seansi ekspordid kuuluvad `~/.config/uwsm/env.d/` kausta. Need failid töötavad enne töölaua käivitumist, nii et shelli viga võib su tagasi sisselogimisekraanile saata. Hoia nende muutmisel töötav terminal avatuna. Ülekirjutuse keelamiseks liiguta see `env.d` kaustast välja. Vaata [sisselogimise taastamist](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), kui muudatus takistab sisselogimist.

### Omarchy sisemiste failide muutmine

Vaata, see on sinu arvuti. Sa võid sellega teha, mida iganes tahad, aga ma soovitaksin mitte muuta faile `/usr/share/omarchy` kaustas otse. Need kuuluvad Omarchy pacmani paketti, nii et sinu muudatused kirjutatakse järgmisel värskendusel lihtsalt üle. Sul on parem kirjutada kõik vaikeväärtused, mis sulle ei meeldi, hoopis `~/.config/*` kaustas üle.

Sa saad sel viisil muuta peaaegu kõike, näiteks vaikeklahviseoseid. Muuda lihtsalt faili `~/.config/hypr/bindings.lua`, et asendada näiteks [Obsidian](https://obsidian.md/) rakendusega [Joplin](https://joplinapp.org/) (installi käsuga `omarchy-pkg-add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` eemaldab olemasoleva seose enne selle asenduse lisamist. See võtab samu argumente nagu `o.bind`, sealhulgas käivitusabilisi ja sidumisvalikuid. Kasuta `o.bind`, et seos lisada, või `hl.unbind`, et see ilma asendamata eemaldada.

Kui nõuad Omarchy sisemiste failide häkkimist, lülitu arenduskanalile valiku _Update > Channel > Dev_ kaudu. See lingib Omarchy lähtekoodi git-checkout'iga `~/omarchy` kaustas, mida võid vabalt oma südame järgi muuta. Keegi siin ei tule sulle ütlema, mida teha!

### Kõigi muudatuste lähtestamine

Kui teed seadistustes lõpuks segaduse, saad need alati Omarchy menüüs valiku _Update > Config_ kaudu vaikeväärtustele tagasi keerata. Või käivitades käsu `omarchy reinstall configs`, et kõik lähtestada.
