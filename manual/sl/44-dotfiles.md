# Konfiguracijske datoteke (dotfiles)

Skoraj vse v Omarchyju je nastavljeno v datotekah z navadnim besedilom, spreminjanje vaše nastavitve pa pomeni urejanje ene od njih. V Linuxu se imenujejo dotfiles, ker živijo v skritih mapah, katerih imena se začnejo s piko. Poznati morate dve mesti:

- `~/.config` hrani vaše datoteke, za vaše spremembe. Posodobitve jih pustijo pri miru, razen v redkih primerih, ko mora posodobitev obnoviti konfiguracijo na izvirno, in takrat je vaša različica shranjena zraven nje kot datoteka `.bak.<timestamp>`.
- `/usr/share/omarchy` hrani privzete nastavitve Omarchyja. Teh ne urejajte: pripadajo paketu Omarchy, zato bodo vaše spremembe ob naslednji posodobitvi preprosto prepisane. Če želite spremeniti privzeto vrednost, namesto tega prepišite njeno vrednost v `~/.config`.

Najlažja pot noter je meni Omarchy (`Super + Space`): _Nastavitve > Tipkovnica > Bližnjice_, _Nastavitve > Strojna oprema > Vnos_ in _Nastavitve > Konfiguracija > [datoteka]_ odprejo ključne konfiguracije v vašem urejevalniku (Plain pri novih namestitvah, Neovim na napravah, nameščenih pred 4.6; spremenite ga pod _Nastavitve > Privzeto > Urejevalnik_). Ko datoteko uredite na ta način, se ob zaprtju urejevalnika vse, kar potrebuje ponovni zagon, ponovno zažene namesto vas.

### Ključne datoteke

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Glavna konfiguracija Hyprlanda. Naloži privzete nastavitve Omarchyja in vaše spodnje datoteke s prepisovanjem. [Več o konfiguracijah Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Vaše lastne bližnjice in prepisi privzetih. |
| `~/.config/hypr/monitors.lua` | Nastavitve monitorja, ki jih plošča za monitor ne pokriva, kot so vrtenje, dodatni načini ali izklopljen monitor. |
| `~/.config/hypr/input.lua` | Upravlja razporeditev tipkovnice ter nastavitve miške in sledilne ploščice. |
| `~/.config/hypr/looknfeel.lua` | Upravlja reže, obrobe, animacije in preostanek videza. |
| `~/.config/hypr/autostart.lua` | Upravlja dodatne procese, zagnane s sejo. |
| `~/.config/omarchy/shell.json` | Upravlja lupino Omarchy: položaj vrstice, postavitev in gradnike ter časovne nastavitve ohranjevalnika zaslona, zaklepanja in nedejavnosti. |
| `~/.config/foot/foot.ini` | Upravlja vaš terminal (foot je privzeti). |
| `~/.XCompose` | Določa vaše emodžije za hitri dostop in samodokončanje imena/e-pošte. Po spremembah obvezno zaženite `omarchy restart xcompose`. |

Če boste na koncu naredili veliko sprememb za prilagoditev lastne nastavitve, je dobro varnostno kopirati vse te dotfiles. [Stow je odličen način za to](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Ponastavitev na privzete nastavitve

Če zamočite svojo konfiguracijo, obstajajo tri ravni razveljavitve, od blage do drastične:

| Kaj | Kako | Kaj naredi |
| --- | --- | --- |
| Ena konfiguracija | _Posodobitev > Konfiguracija_ v meniju Omarchy | Ponastavi konfiguracijo, ki jo izberete, na privzeto nastavitev Omarchyja |
| Vse konfiguracije | `omarchy reinstall configs` | Ponastavi vsako konfiguracijo na privzeto |
| Konfiguracije in paketi | `omarchy reinstall` | Znova namesti vse privzete pakete Omarchy, vas prestavi na stabilni kanal (edge na Apple Silicon), zniža različice vseh paketov, ki so preveč novi, in ponastavi vse konfiguracijske datoteke |

Vse tri prepišejo vaše lastne spremembe konfiguracij, ki jih ponastavijo, zato najprej kopirajte vse, kar želite obdržati.

Če je težava prišla s posodobitvijo namesto z vašimi urejanji, se namesto tega [vrnite na posnetek](48-system-snapshots.md).

### Spreminjanje bližnjice

Iz `~/.config` lahko spremenite skoraj vsako privzeto nastavitev, kot so privzete bližnjice. Uredite `~/.config/hypr/bindings.lua`, da, recimo, zamenjate [Obsidian](https://obsidian.md/) z [Joplin](https://joplinapp.org/) (namestite z `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` odstrani obstoječo vezavo, preden doda njeno zamenjavo. Sprejme enake argumente kot `o.bind`, vključno s pomočniki za zagon in možnostmi vezave. Uporabite `o.bind`, da dodate vezavo, ali `hl.unbind`, da eno odstranite, ne da bi jo zamenjali.

### Zagon lastnih aplikacij s sejo

Če želite, da se nekaj zažene ob vsaki prijavi, kot je demon za sinhronizacijo, aplikacija za klepet ali vaš lastni skript, ga vstavite v `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

To zažene ukaz kot del seje, zato se ob odjavi pravilno počisti.

### Dodajanje lastnih izvozov lupine, funkcij in vzdevkov

Omarchy je opremljen s kupom ergonomskih vzdevkov in uporabnih funkcij, vendar je zelo pogosto, da želite dodati svoje. Vzdevke, funkcije in izvoze dodajte v `~/.bashrc`. Ta datoteka ob posodobitvah ne bo prepisana. Če želite spremeniti katero koli privzeto nastavitev Omarchyja, lahko to varno storite tudi tukaj.

### Nastavljanje spremenljivk okolja za namizje

Spremenljivke, ki jih mora videti celotno namizje, vključno z grafičnimi aplikacijami, spadajo v datoteke pod `~/.config/uwsm/env.d/`. Pomočnik seje Omarchy prebere te datoteke Bash, preden zažene Hyprland. Med urejanjem imejte odprt delujoč terminal. Če želite onemogočiti prepis, ga premaknite iz `env.d`. Oglejte si [obnovitev prijave](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), če sprememba prepreči prijavo.

### Dodajanje lastnih vnosov v meni

Meni Omarchy (`Super + Space`) lahko razširite z lastnimi vrsticami z urejanjem `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Vnosi so opredeljeni s pikčastim id-jem in id je tisto, kar jih umesti v drevo, tako da se `personal` pokaže v korenskem meniju, `personal.notes` pa se pokaže znotraj njega:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Če znova uporabite obstoječi id, to vrstico prepišete namesto da bi dodali novo. Datoteka je dobavljena z vsemi razpoložljivimi polji, dokumentiranimi kot komentarji.

### Zagon skriptov ob sistemskih dogodkih

Omarchy ob nekaterih trenutkih sproži hooke, nanje pa lahko obesite lastne skripte. Živijo v `~/.config/omarchy/hooks/<event>.d/`, en imenik na dogodek, in vsaka datoteka v njem, ki se ne konča s `.sample`, se ob dogodku zažene z bash, kot vaš uporabnik:

| Dogodek | Kdaj se zažene |
| ----- | ------------ |
| `post-boot` | Takoj po zagonu namizja |
| `post-update` | Blizu konca `omarchy update`, po paketih, migracijah in ponovnih zagonih storitev, preden se posodobijo orodja mise |
| `pre-refresh-pacman` | Po tem, ko `omarchy refresh pacman` znova sinhronizira konfiguracijo paketov, preden posodobi pakete; menjava kanala ga zažene med istim korakom osvežitve |
| `theme-set` | Po spremembi teme (ime teme v `$1`) |
| `font-set` | Po spremembi pisave (ime pisave v `$1`) |
| `battery-low` | Ko je baterija skoraj prazna (odstotek v `$1`) |

Vsak od teh imenikov že vsebuje datoteko `.sample`, ki prikazuje obliko hooka. Odstranite `.sample` iz imena, da ga spravite v delo. Za namestitev skripta, ki ste ga napisali drugje, uporabite `omarchy hook install post-boot ~/my-hook`, ki ga kopira noter in ga naredi izvedljivega.

Dve opombi za hooke za pakete:

- `pre-refresh-pacman` je mesto, kamor spadajo repozitoriji po meri ali vrstice `IgnorePkg`, saj se zažene pred transakcijo paketov.
- Hook, ki uporablja `sudo`, vas ne bo znova vprašal za geslo: `post-update` se zažene, medtem ko je pooblastilo sudo za `omarchy update` še sveže, `pre-refresh-pacman` pa se zažene takoj po tem, ko je `omarchy refresh pacman` sam uporabil sudo.

### Hekanje samega Omarchyja

Poglejte, to je vaš računalnik. Z njim lahko počnete, kar želite. Ampak če vztrajate pri spreminjanju notranjih datotek Omarchyja, ne urejajte `/usr/share/omarchy`. Namesto tega preklopite na razvojni kanal prek _Posodobitev > Kanal > Dev_. To poveže Omarchy z git izvodom izvorne kode v `~/omarchy`, ki ga lahko spreminjate po mili volji. Nihče vam tukaj ne bo govoril, kaj morate početi!
