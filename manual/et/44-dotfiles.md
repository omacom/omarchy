# Konfiguratsioonifailid (Dotfiles)

Peaaegu kõik Omarchy juures on määratud lihttekstifailides ja oma seadistuse muutmine tähendab ühe neist redigeerimist. Linuxis nimetatakse neid dotfailideks, sest need asuvad peidetud kaustades, mille nimed algavad punktiga. Teada tuleb kahte kohta:

- `~/.config` hoiab sinu faile, sinu muudatuste jaoks. Uuendused jätavad need rahule, välja arvatud harvadel juhtudel, kui uuendus peab konfiguratsiooni algsele kujule taastama, ja siis säilitatakse sinu versioon selle kõrval `.bak.<timestamp>` failina.
- `/usr/share/omarchy` hoiab Omarchy enda vaikesätteid. Ära neid redigeeri: need kuuluvad Omarchy paketi juurde, nii et sinu muudatused kirjutatakse järgmisel uuendusel lihtsalt üle. Vaikesätte muutmiseks kirjuta selle väärtus hoopis üle asukohas `~/.config`.

Lihtsaim tee sisse on Omarchy menüü (`Super + Space`): _Seaded > Klaviatuur > Klahvikombinatsioonid_, _Seaded > Sisend_ ja _Seaded > Konfiguratsioon > [fail]_ avavad võtmekonfiguratsioonid sinu redaktoris (uutel installidel Plain, enne versiooni 4.6 installitud masinatel Neovim; muuda seda kohas _Seaded > Vaikesätted > Redaktor_). Kui redigeerid faili sel viisil, taaskäivitatakse kõik, mis taaskäivitamist vajab, sinu eest, kui redaktori sulged.

### Peamised failid

| Fail | Eesmärk |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Peamine Hyprland konfiguratsioon. Laadib Omarchy vaikesätted pluss sinu alltoodud ülekirjutusfailid. [Lisateave Hyprland konfiguratsioonide kohta](https://wiki.hypr.land/Configuring/). |
| `~/.config/hypr/bindings.lua` | Sinu enda kiirklahvid ja vaikesätete ülekirjutused. |
| `~/.config/hypr/monitors.lua` | Monitori sätted, mida monitori paneel ei kata, nagu pööramine, lisarežiimid või monitori väljalülitatuna hoidmine. |
| `~/.config/hypr/input.lua` | Juhib sinu klaviatuuripaigutust, hiire ja puuteplaadi sätteid. |
| `~/.config/hypr/looknfeel.lua` | Juhib vahesid, ääriseid, animatsioone ja ülejäänud välimust. |
| `~/.config/hypr/autostart.lua` | Juhib seansiga koos käivitatavaid lisaprotsesse. |
| `~/.config/omarchy/shell.json` | Juhib Omarchy kesta: riba asukohta, paigutust ja vidinaid, pluss ekraanisäästja, lukustuse ja jõudeoleku ajastusi. |
| `~/.config/foot/foot.ini` | Juhib sinu terminali (foot on vaikeseade). |
| `~/.XCompose` | Määrab sinu kiire juurdepääsu emotikonid ja nime/e-posti automaatlõpetamise. Pärast muudatuste tegemist käivita kindlasti `omarchy restart xcompose`. |

Kui teed lõpuks oma seadistuse kohandamiseks palju muudatusi, on hea mõte kõik need dotfailid varundada. [Stow on selleks suurepärane viis](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Vaikesätete juurde lähtestamine

Kui ajad oma konfiguratsiooni sassi, on kolm tagasivõtmise taset, leebest drastiliseni:

| Mis | Kuidas | Mida see teeb |
| --- | --- | --- |
| Üks konfiguratsioon | _Uuendamine > Konfiguratsioon_ Omarchy menüüs | Lähtestab sinu valitud konfiguratsiooni Omarchy vaikesättele |
| Kõik konfiguratsioonid | `omarchy reinstall configs` | Lähtestab iga konfiguratsiooni vaikesättele |
| Konfiguratsioonid ja paketid | `omarchy reinstall` | Installib uuesti kõik Omarchy vaikepaketid, paneb sind stabiilsele kanalile (Apple Siliconil edge), alandab kõik liiga uued paketid ja lähtestab kõik konfiguratsioonifailid |

Kõik kolm kirjutavad üle sinu enda muudatused konfiguratsioonides, mille nad lähtestavad, nii et kopeeri enne kõik, mida soovid säilitada.

Kui probleem tuli uuendusest, mitte sinu enda muudatustest, [mine hoopis tagasi hetktõmmise juurde](48-system-snapshots.md).

### Kiirklahvi muutmine

Saad asukohast `~/.config` muuta peaaegu iga vaikesätet, nagu vaikekiirklahve. Redigeeri faili `~/.config/hypr/bindings.lua`, et asendada näiteks [Obsidian](https://obsidian.md/) rakendusega [Joplin](https://joplinapp.org/) (installi käsuga `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` eemaldab olemasoleva sideme enne selle asenduse lisamist. See võtab samu argumente nagu `o.bind`, sealhulgas käivitusabilised ja sideme valikud. Kasuta sideme lisamiseks `o.bind` või ühe eemaldamiseks ilma seda asendamata `hl.unbind`.

### Oma rakenduste käivitamine koos seansiga

Kui soovid, et midagi töötaks iga kord, kui sisse logid, nagu sünkroonimisdeemon, vestlusrakendus või sinu enda skript, pane see faili `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

See käivitab käsu seansi osana, nii et väljalogimisel koristatakse see korralikult ära.

### Oma kesta ekspordide, funktsioonide ja aliasside lisamine

Omarchy tuleb koos hulga ergonoomiliste aliasside ja kasulike funktsioonidega, kuid oma lisamine on väga tavaline soov. Lisa aliased, funktsioonid ja ekspordid faili `~/.bashrc`. Seda faili uuendustel üle ei kirjutata. Kui soovid mõnda Omarchy vaikesätet muuta, saad seda ka siin julgelt teha.

### Keskkonnamuutujate määramine töölaua jaoks

Muutujad, mida peaks nägema kogu töölaud, mitte ainult sinu terminal, kuuluvad failidesse asukohas `~/.config/uwsm/env.d/` (UWSM on seansihaldur, mis käivitab töölaua). Need failid töötavad enne sinu töölaua käivitumist, nii et kesta viga ühes neist võib sind sisselogimisekraanile tagasi saata. Hoia nende redigeerimise ajal töötav terminal avatuna. Ülekirjutuse keelamiseks liiguta see kaustast `env.d` välja. Vaata [sisselogimise taastamist](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), kui muudatus takistab sisselogimist.

### Oma menüükirjete lisamine

Omarchy menüüd (`Super + Space`) saab laiendada oma ridadega, redigeerides faili `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Kirjed on võtmestatud punktidega id abil ja id on see, mis paigutab need puusse, nii et `personal` ilmub juurmenüüsse ja `personal.notes` ilmub selle sisse:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Kasuta olemasolevat id-d uuesti ja kirjutad selle rea üle, selle asemel et uut lisada. Fail tuleb koos kõigi saadaolevate väljade dokumentatsiooniga kommentaaridena.

### Skriptide käitamine süsteemisündmustel

Omarchy käivitab konksud käputäiel hetkedel ja saad nende külge riputada oma skripte. Need asuvad asukohas `~/.config/omarchy/hooks/<event>.d/`, üks kataloog sündmuse kohta, ja iga fail seal, mis ei lõpe laiendiga `.sample`, käivitub bashiga, sinu kasutajana, kui sündmus toimub:

| Sündmus | Millal see käivitub |
| ----- | ------------ |
| `post-boot` | Kohe pärast töölaua käivitumist |
| `post-update` | `omarchy update` lõpu lähedal, pärast pakette, migratsioone ja teenuste taaskäivitusi, enne kui mise tööriistu uuendatakse |
| `pre-refresh-pacman` | Pärast seda, kui `omarchy refresh pacman` paketi konfiguratsiooni uuesti sünkroonib, enne kui see pakette uuendab; kanali vahetus käivitab selle sama värskendussammu ajal |
| `theme-set` | Pärast teema muutmist (teema nimi on `$1`) |
| `font-set` | Pärast fondi muutmist (fondi nimi on `$1`) |
| `battery-low` | Kui aku tühjeneb (protsent on `$1`) |

Igas neist kataloogidest on juba `.sample` fail, mis näitab konksu kuju. Eemalda nimest `.sample`, et see tööle panna. Mujal kirjutatud skripti installimiseks kasuta käsku `omarchy hook install post-boot ~/my-hook`, mis kopeerib selle sisse ja teeb selle käivitatavaks.

Kaks märkust paketikonksude kohta:

- `pre-refresh-pacman` on koht, kuhu kuuluvad kohandatud repositooriumid või `IgnorePkg` read, kuna see käivitub enne paketi tehingut.
- Konks, mis kasutab käsku `sudo`, ei küsi sinu parooli uuesti: `post-update` käivitub, kui `omarchy update` sudo autoriseerimine on veel värske, ja `pre-refresh-pacman` käivitub kohe pärast seda, kui `omarchy refresh pacman` on ise sudo't kasutanud.

### Omarchy enda häkkimine

Vaata, see on sinu arvuti. Saad sellega teha, mida iganes soovid. Aga kui nõuad Omarchy sisemiste failide muutmist, ära redigeeri asukohta `/usr/share/omarchy`. Vali selle asemel arenduskanal _Uuendamine > Kanal > Dev_ kaudu. See seob Omarchy lähtekoodi git-väljatrükiga asukohas `~/omarchy`, mida võid vabalt oma südame järgi muuta. Siin pole kedagi, kes sulle ütleks, mida teha!
