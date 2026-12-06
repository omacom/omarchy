# Konfiguracijske datoteke (dotfiles)

Skoraj vse v Omarchyju je nastavljeno v navadnih besedilnih datotekah, spreminjanje vaše namestitve pa pomeni urejanje ene od njih. V Linuxu se imenujejo dotfiles, ker se nahajajo v skritih mapah, katerih imena se začnejo s piko. Poznati morate dve mesti:

- `~/.config` vsebuje vaše datoteke za vaše spremembe. Posodobitve jih pustijo pri miru, razen v redkih primerih, ko mora posodobitev konfiguracijo obnoviti v izvirno stanje; takrat se vaša različica ohrani zraven kot datoteka `.bak.<timestamp>`.
- `/usr/share/omarchy` vsebuje privzete vrednosti Omarchyja. Teh ne urejajte: pripadajo paketu Omarchy, zato bodo vaše spremembe ob naslednji posodobitvi preprosto prepisane. Če želite spremeniti privzeto vrednost, namesto tega prepišite njeno vrednost v `~/.config`.

Najlažja pot je meni Omarchy (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ in _Setup > Config > [file]_ odprejo ključne konfiguracije v vašem urejevalniku (Plain pri novih namestitvah, Neovim pri napravah, nameščenih pred 4.6; spremenite ga pod _Setup > Defaults > Editor_). Ko datoteko uredite na ta način, se vse, kar je treba znova zagnati, samodejno znova zažene, ko zaprete urejevalnik.

### Ključne datoteke

| Datoteka | Namen |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Glavna konfiguracija Hyprlanda. Naloži privzete vrednosti Omarchyja in vaše spodaj navedene datoteke s prepisi. [Več o konfiguracijah Hyprlanda](https://wiki.hypr.land/Configuring/). |
| `~/.config/hypr/bindings.lua` | Vaše lastne bližnjice in prepisi privzetih vrednosti. |
| `~/.config/hypr/monitors.lua` | Nastavitve monitorja, ki jih plošča za monitor ne pokriva, na primer zasuk, dodatni načini ali ohranjanje monitorja izklopljenega. |
| `~/.config/hypr/input.lua` | Določa postavitev vaše tipkovnice ter nastavitve miške in sledilne ploščice. |
| `~/.config/hypr/looknfeel.lua` | Določa vrzeli, robove, animacije in preostali videz. |
| `~/.config/hypr/autostart.lua` | Določa dodatne procese, zagnane med sejo. |
| `~/.config/omarchy/shell.json` | Določa lupino Omarchy: položaj vrstice, postavitev in gradnike ter čase ohranjevalnika zaslona, zaklepanja in nedejavnosti. |
| `~/.config/foot/foot.ini` | Določa vaš terminal (foot je privzeti). |
| `~/.XCompose` | Opredeljuje vaše emodžije za hitri dostop ter samodokončanje imena/e-pošte. Po spremembah obvezno zaženite `omarchy restart xcompose`. |

Če na koncu naredite veliko sprememb, da prilagodite svojo namestitev, je dobro vse te datoteke dotfiles varnostno kopirati. [Stow je odličen način za to](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Ponastavitev na privzete vrednosti

Če svojo konfiguracijo spravite v nered, obstajajo tri ravni razveljavitve, od blage do drastične:

| Kaj | Kako | Kaj naredi |
| --- | --- | --- |
| Ena konfiguracija | _Update > Config_ v meniju Omarchy | Ponastavi izbrano konfiguracijo na privzeto vrednost Omarchyja |
| Vse konfiguracije | `omarchy reinstall configs` | Ponastavi vsako konfiguracijo na privzeto vrednost |
| Konfiguracije in paketi | `omarchy reinstall` | Znova namesti vse privzete pakete Omarchyja, vas preklopi na stabilni kanal (edge pri Apple Silicon), vrne vse prenove pakete na nižjo različico in ponastavi vse konfiguracijske datoteke |

Vse tri možnosti prepišejo vaše spremembe v konfiguracijah, ki jih ponastavijo, zato najprej kopirajte vse, kar želite obdržati.

Če je težava nastala zaradi posodobitve in ne zaradi vaših urejanj, se namesto tega [vrnite na posnetek stanja](48-system-snapshots.md).

### Sprememba bližnjice

Iz `~/.config` lahko spremenite skoraj vsako privzeto vrednost, na primer privzete bližnjice. Uredite `~/.config/hypr/bindings.lua`, če želite recimo zamenjati [Obsidian](https://obsidian.md/) z [Joplin](https://joplinapp.org/) (namestite z `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` odstrani obstoječo vezavo, preden doda njeno zamenjavo. Sprejme iste argumente kot `o.bind`, vključno s pomočniki za zagon in možnostmi vezave. Uporabite `o.bind`, če želite dodati vezavo, ali `hl.unbind`, če jo želite odstraniti brez zamenjave.

### Zagon lastnih aplikacij med sejo

Če želite, da se kaj zažene ob vsaki prijavi, denimo sinhronizacijski demon, aplikacija za klepet ali vaš lasten skript, to vstavite v `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

To zažene ukaz kot del seje, zato se ob ponovni odjavi pravilno počisti.

### Dodajanje lastnih izvozov lupine, funkcij in vzdevkov

Omarchy prinaša kopico ergonomskih vzdevkov in uporabnih funkcij, a zelo pogosto želite dodati svoje. Vzdevke, funkcije in izvoze dodajte v `~/.bashrc`. Ta datoteka ob posodobitvah ne bo prepisana. Če želite spremeniti katero koli privzeto vrednost Omarchyja, lahko to varno storite tudi tukaj.

### Nastavitev spremenljivk okolja za namizje

Spremenljivke, ki jih mora videti celotno namizje in ne le vaš terminal, sodijo v datoteke pod `~/.config/uwsm/env.d/` (UWSM je upravitelj sej, ki zažene namizje). Te datoteke se zaženejo pred zagonom namizja, zato vas napaka lupine v eni od njih lahko vrne nazaj na prijavni zaslon. Med njihovim urejanjem imejte odprt delujoč terminal. Če želite prepis onemogočiti, ga premaknite iz `env.d`. Oglejte si [obnovitev prijave](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), če sprememba prepreči prijavo.

### Dodajanje lastnih vnosov v meni

Meni Omarchy (`Super + Space`) lahko razširite z lastnimi vrsticami z urejanjem `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Vnosi so opredeljeni s pikčastim id-jem in ta id jih umesti v drevo, torej se `personal` prikaže v korenskem meniju, `personal.notes` pa se prikaže znotraj njega:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Če znova uporabite obstoječ id, to vrstico prepišete, namesto da bi dodali novo. Datoteka vsebuje vsa razpoložljiva polja, dokumentirana kot komentarji.

### Zagon skriptov ob sistemskih dogodkih

Omarchy ob nekaj trenutkih sproži hooke, nanje pa lahko obesite svoje skripte. Nahajajo se v `~/.config/omarchy/hooks/<event>.d/`, po ena mapa na dogodek, vsaka datoteka v njej, ki se ne konča z `.sample`, pa se ob dogodku zažene z bash kot vaš uporabnik:

| Dogodek | Kdaj se zažene |
| ----- | ------------ |
| `post-boot` | Takoj po zagonu namizja |
| `post-update` | Proti koncu `omarchy update`, po paketih, migracijah in ponovnih zagonih storitev, preden se posodobijo orodja mise |
| `pre-refresh-pacman` | Po tem, ko `omarchy refresh pacman` znova sinhronizira konfiguracijo paketov, preden posodobi pakete; preklop kanala ga zažene med istim korakom osvežitve |
| `theme-set` | Po spremembi teme (ime teme v `$1`) |
| `font-set` | Po spremembi pisave (ime pisave v `$1`) |
| `battery-low` | Ko je baterija skoraj prazna (odstotek v `$1`) |

Vsaka od teh map že vsebuje datoteko `.sample`, ki prikazuje obliko hooka. Odstranite `.sample` iz imena, da ga daste v uporabo. Če želite namestiti skript, ki ste ga napisali drugje, uporabite `omarchy hook install post-boot ~/my-hook`, ki ga kopira tja in mu nastavi izvedljivost.

Dve opombi za hooke paketov:

- `pre-refresh-pacman` je mesto, kamor sodijo repozitoriji po meri ali vrstice `IgnorePkg`, saj se zažene pred transakcijo paketov.
- Hook, ki uporablja `sudo`, vas ne bo znova vprašal za geslo: `post-update` se zažene, medtem ko je pooblastilo sudo od `omarchy update` še sveže, `pre-refresh-pacman` pa se zažene takoj po tem, ko je `omarchy refresh pacman` sam uporabil sudo.

### Poseganje v sam Omarchy

Poglejte, to je vaš računalnik. Z njim lahko počnete, kar želite. Ampak če vztrajate pri spreminjanju notranjih datotek Omarchyja, ne urejajte `/usr/share/omarchy`. Namesto tega preklopite na razvojni kanal prek _Update > Channel > Dev_. To Omarchy poveže z git checkoutom izvorne kode v `~/omarchy`, ki jo lahko spreminjate po mili volji. Tukaj vam nihče ne bo ukazoval, kaj smete početi!
