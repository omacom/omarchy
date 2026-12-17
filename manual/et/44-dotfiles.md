# Seadistusfailid (Dotfiles)

Peaaegu kõik Omarchy puhul on määratud lihtsates tekstifailides ja seadistuse muutmine tähendab ühe neist muutmist. Linuxis nimetatakse neid dotfailideks, sest need asuvad peidetud kaustades, mille nimed algavad punktiga. Teada tasub kahte kohta:

- `~/.config` hoiab sinu faile, sinu muudatuste jaoks. Värskendused jätavad need rahule, välja arvatud harvadel juhtudel, kui värskendus peab seadistuse originaali taastama, ja siis säilitatakse sinu versioon selle kõrval `.bak.<timestamp>` failina.
- `/usr/share/omarchy` hoiab Omarchy enda vaikeseadeid. Ära neid muuda: need kuuluvad Omarchy paketti, nii et sinu muudatused kirjutatakse järgmise värskendusega lihtsalt üle. Vaikeseade muutmiseks kirjuta selle väärtus hoopis `~/.config` kaustas üle.

Kõige lihtsam tee sisse on Omarchy menüü (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ ja _Setup > Config > [file]_ avavad olulisemad seadistused sinu redaktoris (uutel installidel Plain, enne versiooni 4.6 installitud masinatel Neovim; muuda seda kohas _Setup > Defaults > Editor_). Kui muudad faili sel viisil, taaskäivitatakse kõik, mis vajab taaskäivitamist, sinu eest, kui redaktori sulged.

### Olulisemad failid

| Fail                  | Eesmärk              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Hyprlandi põhiseadistus. Laadib Omarchy vaikeseaded ja sinu allpool olevad ülekirjutusfailid. [Loe Hyprlandi seadistuste kohta lähemalt](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Sinu enda kiirklahvid ja vaikeseadete ülekirjutused. |
| `~/.config/hypr/monitors.lua` | Monitori seaded, mida monitori paneel ei kata, näiteks pööramine, lisarežiimid või monitori väljalülitatuna hoidmine. |
| `~/.config/hypr/input.lua` | Juhib sinu klaviatuuripaigutust, hiire ja puuteplaadi seadeid. |
| `~/.config/hypr/looknfeel.lua` | Juhib vahesid, ääriseid, animatsioone ja ülejäänud välimust. |
| `~/.config/hypr/autostart.lua` | Juhib koos seansiga käivitatavaid lisaprotsesse. |
| `~/.config/omarchy/shell.json` | Juhib Omarchy shelli: riba asukohta, paigutust ja vidinaid ning ekraanisäästja, lukustuse ja jõudeoleku ajastusi. |
| `~/.config/foot/foot.ini` | Juhib sinu terminali (foot on vaiketerminal). |
| `~/.XCompose` | Määrab sinu kiirjuurdepääsuga emotikonid ja nime/e-posti automaatse täitmise. Käivita pärast muudatusi kindlasti `omarchy restart xcompose`. |

Kui teed oma seadistuse kohandamiseks palju muudatusi, tasub kõik need dotfailid varundada. [Stow on selleks suurepärane vahend](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Vaikeseadete taastamine

Kui ajad oma seadistuse sassi, on kolm tagasivõtmise taset, leebest drastiliseni:

| Mis | Kuidas | Mida see teeb |
| --- | --- | --- |
| Üks seadistus | _Update > Config_ Omarchy menüüs | Lähtestab sinu valitud seadistuse Omarchy vaikeseadele |
| Kõik seadistused | `omarchy reinstall configs` | Lähtestab iga seadistuse vaikeseadele |
| Seadistused ja paketid | `omarchy reinstall` | Installib uuesti kõik Omarchy vaikepaketid, viib sind stabiilsele kanalile (Apple Siliconi puhul edge-kanalile), viib liiga uued paketid vanemale versioonile ja lähtestab kõik seadistusfailid |

Kõik kolm kirjutavad üle sinu enda muudatused lähtestatavates seadistustes, nii et kopeeri enne kõik, mida tahad alles hoida.

Kui probleem tuli värskendusest, mitte sinu enda muudatustest, [mine hetktõmmise abil tagasi](48-system-snapshots.md) selle asemel.

### Kiirklahvi muutmine

Sa võid muuta `~/.config` kaudu peaaegu iga vaikeseadet, näiteks vaikekiirklahve. Muuda faili `~/.config/hypr/bindings.lua`, et asendada näiteks [Obsidian](https://obsidian.md/) rakendusega [Joplin](https://joplinapp.org/) (installi käsuga `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` eemaldab olemasoleva seose, enne kui lisab selle asenduse. See võtab samad argumendid nagu `o.bind`, sealhulgas käivitusabilised ja seose valikud. Seose lisamiseks kasuta `o.bind` või ilma asendamata eemaldamiseks `hl.unbind`.

### Oma rakenduste käivitamine koos seansiga

Kui tahad, et miski käivituks iga kord, kui sisse logid, näiteks sünkroonimisdeemon, vestlusrakendus või sinu enda skript, pane see faili `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

See käivitab käsu seansi osana, nii et see koristatakse välja logides korralikult ära.

### Oma shelli eksporditud muutujate, funktsioonide ja aliase lisamine

Omarchyga tuleb kaasa hulk ergonoomilisi aliase ja abistavaid funktsioone, kuid omaenda lisamine on väga tavaline soov. Lisa aliased, funktsioonid ja eksporditud muutujad faili `~/.bashrc`. Seda faili värskendustega üle ei kirjutata. Kui tahad muuta mõnda Omarchy vaikeseadet, võid seda siin samuti turvaliselt teha.

### Keskkonnamuutujate seadmine töölaua jaoks

Muutujad, mida peab nägema kogu töölaud, sealhulgas graafilised rakendused, kuuluvad failidesse kaustas `~/.config/uwsm/env.d/`. Omarchy seansiabiline loeb neid Bashi faile enne Hyprlandi käivitamist. Hoia nende muutmise ajal töötav terminal lahti. Ülekirjutuse keelamiseks liiguta see kaustast `env.d` välja. Vaata [sisselogimise taastamist](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), kui muudatus takistab sisselogimist.

### Oma menüükirjete lisamine

Omarchy menüüd (`Super + Space`) saab laiendada oma ridadega, muutes faili `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Kirjed on võtmestatud punktidega id järgi ja id määrab nende koha puus, nii et `personal` ilmub juurmenüüsse ja `personal.notes` selle sisse:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Kasuta olemasolevat id-d uuesti ja kirjutad selle rea uue lisamise asemel üle. Failis on kõik saadaolevad väljad kommentaaridena dokumenteeritud.

### Skriptide käivitamine süsteemisündmuste korral

Omarchy vallandab hook'id vähestel hetkedel ja saad nende külge riputada oma skriptid. Need asuvad kaustas `~/.config/omarchy/hooks/<event>.d/`, üks kaust iga sündmuse jaoks, ja iga sealne fail, mis ei lõpe laiendiga `.sample`, käivitatakse bashiga sinu kasutajana, kui sündmus toimub:

| Sündmus | Millal see käivitub |
| ----- | ------------ |
| `post-boot` | Kohe pärast töölaua käivitumist |
| `post-update` | `omarchy update` lõpu lähedal, pärast pakette, migratsioone ja teenuste taaskäivitusi, enne mise tööriistade värskendamist |
| `pre-refresh-pacman` | Pärast seda, kui `omarchy refresh pacman` pakettide seadistuse uuesti sünkroonib, enne pakettide värskendamist; kanali vahetus käivitab selle sama värskendussammu ajal |
| `theme-set` | Pärast teema vahetust (teema nimi on `$1`) |
| `font-set` | Pärast fondi vahetust (fondi nimi on `$1`) |
| `battery-low` | Kui aku hakkab tühjaks saama (protsent on `$1`) |

Igas neist kaustadest on juba `.sample` fail, mis näitab hook'i kuju. Eemalda nimest `.sample`, et see tööle panna. Mujal kirjutatud skripti installimiseks kasuta käsku `omarchy hook install post-boot ~/my-hook`, mis kopeerib selle sisse ja teeb käivitatavaks.

Kaks märkust paketi-hook'ide kohta:

- `pre-refresh-pacman` on koht, kuhu kuuluvad kohandatud repositooriumid või `IgnorePkg` read, sest see käivitub enne pakettide tehingut.
- Hook, mis kasutab `sudo` käske, ei küsi sinu parooli uuesti: `post-update` käivitub ajal, mil `omarchy update` sudo volitus on veel värske, ja `pre-refresh-pacman` käivitub kohe pärast seda, kui `omarchy refresh pacman` on ise sudo't kasutanud.

### Omarchy enda kallal nokitsemine

Kuule, see on sinu arvuti. Sa võid sellega teha, mida iganes tahad. Aga kui nõuad Omarchy sisemiste failide muutmist, ära muuda kausta `/usr/share/omarchy`. Mine selle asemel _Update > Channel > Dev_ kaudu dev-kanalile. See lingib Omarchy lähtekoodi giti väljavõttega kaustas `~/omarchy`, mida võid südamerahuga muuta nii palju, kui hing ihkab. Keegi siin ei ütle sulle, mida teha!
