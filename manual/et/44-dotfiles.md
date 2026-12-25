# Konfiguratsioonifailid (Dotfiles)

Peaaegu kõik Omarchy sätted on tavalistes tekstifailides ja oma seadistuse muutmine tähendab ühe neist redigeerimist. Linuxis nimetatakse neid dotfailideks, sest need asuvad peidetud kaustades, mille nimed algavad punktiga. Pead teadma kahte kohta:

- `~/.config` hoiab sinu faile sinu muudatuste jaoks. Uuendused jätavad need rahule, välja arvatud harvadel juhtudel, kui uuendus peab konfiguratsiooni algse oleku taastama, ja siis säilitatakse sinu versioon selle kõrval `.bak.<timestamp>` failina.
- `/usr/share/omarchy` hoiab Omarchy enda vaikeväärtusi. Ära neid redigeeri: need kuuluvad Omarchy paketti, nii et sinu muudatused kirjutatakse järgmise uuendusega lihtsalt üle. Vaikeväärtuse muutmiseks kirjuta selle väärtus hoopis `~/.config` all üle.

Lihtsaim tee on Omarchy menüü (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Hardware > Input_ ja _Setup > Config > [file]_ avavad olulised konfiguratsioonifailid sinu redaktoris (uutel paigaldustel Plain, enne versiooni 4.6 paigaldatud masinatel Neovim; seda saad muuta kohas _Setup > Defaults > Editor_). Kui redigeerid faili sel viisil, taaskäivitatakse sinu eest kõik, mis taaskäivtamist vajab, kui redaktori sulged.

### Olulised failid

| Fail | Otstarve |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Hyprlandi põhikonfiguratsioon. Laadib Omarchy vaikeväärtused pluss sinu allolevad ülekirjutusfailid. [Lisateave Hyprlandi konfiguratsioonide kohta](https://wiki.hypr.land/Configuring/). |
| `~/.config/hypr/bindings.lua` | Sinu enda kiirklahvid ja vaikeväärtuste ülekirjutused. |
| `~/.config/hypr/monitors.lua` | Monitori sätted, mida monitori paneel ei kata, nagu pööramine, lisarežiimid või monitori väljalülitatuna hoidmine. |
| `~/.config/hypr/input.lua` | Juhib sinu klaviatuuripaigutust, hiire ja puuteplaadi sätteid. |
| `~/.config/hypr/looknfeel.lua` | Juhib vahesid, ääriseid, animatsioone ja ülejäänud välimust. |
| `~/.config/hypr/autostart.lua` | Juhib seansiga käivitatavaid lisaprotsesse. |
| `~/.config/omarchy/shell.json` | Juhib Omarchy kesta: riba asukohta, paigutust ja vidinaid, pluss ekraanisäästja, lukustuse ja jõudeoleku ajastusi. |
| `~/.config/foot/foot.ini` | Juhib sinu terminali (foot on vaikeseade). |
| `~/.XCompose` | Määrab sinu kiirjuurdepääsu emotikonid ja nime/e-posti automaatse lõpetamise. Tee kindlasti pärast muudatusi `omarchy restart xcompose`. |

Kui teed lõpuks oma seadistuse kohandamiseks palju muudatusi, on hea mõte kõik need dotfailid varundada. [Stow on selleks suurepärane viis](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Vaikeväärtuste taastamine

Kui ajad oma konfiguratsiooni sassi, on kolm tagasivõtmise taset, leebest drastiliseni:

| Mis | Kuidas | Mida see teeb |
| --- | --- | --- |
| Üks konfiguratsioon | _Update > Config_ Omarchy menüüs | Lähtestab valitud konfiguratsiooni Omarchy vaikeväärtusele |
| Kõik konfiguratsioonid | `omarchy reinstall configs` | Lähtestab iga konfiguratsiooni vaikeväärtusele |
| Konfiguratsioonid ja paketid | `omarchy reinstall` | Paigaldab uuesti kõik Omarchy vaikepaketid, viib sind stabiilsele kanalile (Apple Siliconil edge), alandab kõik liiga uued paketid ja lähtestab kõik konfiguratsioonifailid |

Kõik kolm kirjutavad üle sinu enda muudatused konfiguratsioonides, mida nad lähtestavad, seega kopeeri enne kõik, mida soovid säilitada.

Kui probleem tekkis uuendusest, mitte sinu enda muudatustest, [mine hoopis tõmmise juurde tagasi](48-system-snapshots.md).

### Kiirklahvi muutmine

Saad muuta peaaegu iga vaikeväärtust `~/.config` alt, näiteks vaikimisi kiirklahve. Muuda faili `~/.config/hypr/bindings.lua`, et näiteks asendada [Obsidian](https://obsidian.md/) rakendusega [Joplin](https://joplinapp.org/) (paigalda käsuga `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` eemaldab olemasoleva sidumise enne selle asenduse lisamist. See võtab samu argumente nagu `o.bind`, sealhulgas käivitusabilisi ja sidumisvalikuid. Kasuta sidumise lisamiseks käsku `o.bind` või sidumise eemaldamiseks ilma seda asendamata käsku `hl.unbind`.

### Oma rakenduste käivitamine koos seansiga

Kui soovid, et midagi töötaks iga kord, kui sisse logid, näiteks sünkroonimisdeemon, vestlusrakendus või sinu enda skript, pane see faili `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

See käivitab käsu seansi osana, nii et see koristatakse korralikult ära, kui uuesti välja logid.

### Oma kesta eksportide, funktsioonide ja aliate lisamine

Omarchyga on kaasas hulk ergonoomilisi aliase ja kasulikke funktsioone, kuid oma lisamine on väga tavaline soov. Lisa aliased, funktsioonid ja ekspordid faili `~/.bashrc`. Seda faili uuendustel üle ei kirjutata. Kui soovid mõnda Omarchy vaikeväärtust muuta, saad seda ka siin julgelt teha.

### Töölaua keskkonnamuutujate seadmine

Muutujad, mida peaks nägema kogu töölaud, sealhulgas graafilised rakendused, kuuluvad failidesse kausta `~/.config/uwsm/env.d/` all. Omarchy seansi abiline loeb neid Bashi faile enne Hyprlandi käivitamist. Hoia nende redigeerimise ajal töötav terminal avatuna. Ülekirjutuse keelamiseks liiguta see `env.d` alt välja. Vaata [sisselogimise taastamist](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), kui muudatus takistab sisselogimist.

### Oma menüükirjete lisamine

Omarchy menüüd (`Super + Space`) saab laiendada oma ridadega, redigeerides faili `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Kirjed on võtmestatud punktidega id järgi ja id on see, mis paigutab need puusse, nii et `personal` kuvatakse juurmenüüs ja `personal.notes` kuvatakse selle sees:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Olemasoleva id taaskasutamine kirjutab selle rea uue lisamise asemel üle. Failiga on kaasas kõik saadaolevad väljad, mis on dokumenteeritud kommentaaridena.

### Skriptide käivitamine süsteemisündmustel

Omarchy käivitab konkse käputäiel hetkedel ja saad nende külge oma skriptid riputada. Need asuvad kaustas `~/.config/omarchy/hooks/<event>.d/`, iga sündmuse jaoks üks kataloog, ja iga sealne fail, mis ei lõpe laiendiga `.sample`, käivitatakse bashiga, sinu kasutajana, kui sündmus toimub:

| Sündmus | Millal see käivitub |
| ----- | ------------ |
| `post-boot` | Kohe pärast töölaua käivitumist |
| `post-update` | `omarchy update` lõpu lähedal, pärast pakette, migratsioone ja teenuste taaskäivitusi, enne mise tööriistade uuendamist |
| `pre-refresh-pacman` | Pärast seda, kui `omarchy refresh pacman` sünkroonib paketi konfiguratsiooni uuesti, enne kui see pakette uuendab; kanali vahetus käivitab selle sama värskendusetapi ajal |
| `theme-set` | Pärast teema muutmist (teema nimi on `$1`) |
| `font-set` | Pärast fondi muutmist (fondi nimi on `$1`) |
| `battery-low` | Kui aku hakkab tühjaks saama (protsent on `$1`) |

Igas neist kataloogidest on juba `.sample` fail, mis näitab konksu kuju. Selle tööle panemiseks eemalda nimest `.sample`. Mujal kirjutatud skripti paigaldamiseks kasuta käsku `omarchy hook install post-boot ~/my-hook`, mis kopeerib selle sisse ja muudab selle käivitatavaks.

Kaks märkust paketi konksude kohta:

- `pre-refresh-pacman` on koht, kuhu kuuluvad kohandatud repositooriumid või `IgnorePkg` read, sest see käivitub enne paketi tehingut.
- `sudo`t kasutav konks ei küsi sinu parooli uuesti: `post-update` käivitub, kui `omarchy update` sudo autoriseerimine on veel värske, ja `pre-refresh-pacman` käivitub kohe pärast seda, kui `omarchy refresh pacman` on ise sudot kasutanud.

### Omarchy enda häkkimine

Kuule, see on sinu arvuti. Saad sellega teha, mida iganes soovid. Aga kui nõuad Omarchy sisemiste failide muutmist, ära redigeeri kausta `/usr/share/omarchy`. Lülitu selle asemel arenduskanalile valiku _Update > Channel > Dev_ kaudu. See seob Omarchy lähtekoodi giti väljakirjutiga kaustas `~/omarchy`, mida saad südamerahuga muuta. Keegi siin ei tule sulle ütlema, mida teha!
