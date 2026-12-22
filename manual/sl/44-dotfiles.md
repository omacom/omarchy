# Konfiguracijske datoteke (Dotfiles)

Skoraj vse o Omarchy je nastavljeno v navadnih besedilnih datotekah, spreminjanje vaše nastavitve pa pomeni urejanje ene od njih. V Linuxu se imenujejo dotfiles, ker živijo v skritih mapah, katerih imena se začnejo s piko. Poznati morate dve mesti:

- `~/.config` vsebuje vaše datoteke, za vaše spremembe. Posodobitve jih pustijo pri miru, razen v redkih primerih, ko mora posodobitev obnoviti konfiguracijo na izvirno, in takrat je vaša različica shranjena zraven nje kot datoteka `.bak.<timestamp>`.
- `/usr/share/omarchy` vsebuje Omarchyjeve lastne privzete nastavitve. Teh ne urejajte: pripadajo paketu Omarchy, zato bodo vaše spremembe ob naslednji posodobitvi preprosto prepisane. Če želite spremeniti privzeto nastavitev, namesto tega prepišite njeno vrednost v `~/.config`.

Najlažji vstop je meni Omarchy (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ in _Setup > Config > [file]_ odprejo ključne konfiguracije v vašem urejevalniku (Plain na novih namestitvah, Neovim na napravah, nameščenih pred 4.6; spremenite ga pod _Setup > Defaults > Editor_). Ko datoteko uredite na ta način, se vse, kar potrebuje ponovni zagon, samodejno znova zažene, ko zaprete urejevalnik.

### Ključne datoteke

| Datoteka                  | Namen              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Glavna konfiguracija Hyprland. Naloži privzete nastavitve Omarchy in vaše datoteke za prepis spodaj. [Več o konfiguracijah Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Vaše lastne bližnjice in prepisi privzetih nastavitev. |
| `~/.config/hypr/monitors.lua` | Nastavitve monitorja, ki jih plošča za monitor ne pokriva, kot so rotacija, dodatni načini ali ohranjanje monitorja izklopljenega. |
| `~/.config/hypr/input.lua` | Nadzira postavitev tipkovnice, miške in nastavitve sledilne ploščice. |
| `~/.config/hypr/looknfeel.lua` | Nadzira vrzeli, obrobe, animacije in preostali videz. |
| `~/.config/hypr/autostart.lua` | Nadzira dodatne procese, ki se zaženejo s sejo. |
| `~/.config/omarchy/shell.json` | Nadzira lupino Omarchy: položaj vrstice, postavitev in gradnike, poleg ohranjevalnika zaslona, zaklepanja in časov nedejavnosti. |
| `~/.config/foot/foot.ini` | Nadzira vaš terminal (foot je privzeti). |
| `~/.XCompose` | Določa vaše emojije za hitri dostop in samodejno dokončanje imena in e-pošte. Po spremembah ne pozabite zagnati `omarchy restart xcompose`. |

Če boste na koncu naredili veliko sprememb za prilagoditev svoje nastavitve, je dobro, da varnostno kopirate vse te datoteke dotfiles. [Stow je odličen način za to](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Ponastavitev na privzete nastavitve

Če boste svojo konfiguracijo spravili v zmedo, obstajajo tri ravni razveljavitve, od blage do drastične:

| Kaj | Kako | Kaj naredi |
| --- | --- | --- |
| Ena konfiguracija | _Update > Config_ v meniju Omarchy | Ponastavi izbrano konfiguracijo na privzeto nastavitev Omarchy |
| Vse konfiguracije | `omarchy reinstall configs` | Ponastavi vsako konfiguracijo na privzeto |
| Konfiguracije in paketi | `omarchy reinstall` | Znova namesti vse privzete pakete Omarchy, vas preklopi na stabilni kanal (edge na Apple Silicon), zniža različico vseh paketov, ki so preveč novi, in ponastavi vse konfiguracijske datoteke |

Vse tri prepišejo vaše lastne spremembe konfiguracij, ki jih ponastavijo, zato najprej kopirajte vse, kar želite obdržati.

Če je težava nastala zaradi posodobitve in ne zaradi vaših urejanj, namesto tega [vrnite se na posnetek](48-system-snapshots.md).

### Sprememba bližnjice

Iz `~/.config` lahko spremenite skoraj vsako privzeto nastavitev, na primer privzete bližnjice. Uredite `~/.config/hypr/bindings.lua`, da na primer zamenjate [Obsidian](https://obsidian.md/) z [Joplin](https://joplinapp.org/) (namestite z `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` odstrani obstoječo vezavo, preden doda njeno zamenjavo. Sprejme enake argumente kot `o.bind`, vključno s pomočniki za zagon in možnostmi vezave. Uporabite `o.bind`, da dodate vezavo, ali `hl.unbind`, da eno odstranite, ne da bi jo zamenjali.

### Zagon vaših lastnih aplikacij s sejo

Če želite, da se ob vsaki prijavi zažene nekaj, na primer sinhronizacijski demon, aplikacija za klepet ali vaš lastni skript, to postavite v `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

To zažene ukaz kot del seje, zato se ob odjavi pravilno počisti.

### Dodajanje lastnih izvozov lupine, funkcij in aliasov

Omarchy vključuje kup ergonomskih aliasov in koristnih funkcij, vendar je zelo pogosto, da želite dodati svoje. Aliase, funkcije in izvoze dodajte v `~/.bashrc`. Ta datoteka ob posodobitvah ne bo prepisana. Če želite spremeniti katero koli privzeto nastavitev Omarchy, lahko to varno storite tudi tukaj.

### Nastavitev okoljskih spremenljivk za namizje

Spremenljivke, ki naj jih vidi celotno namizje, vključno z grafičnimi aplikacijami, sodijo v datoteke pod `~/.config/uwsm/env.d/`. Pomočnik za sejo Omarchy te datoteke Bash prebere, preden zažene Hyprland. Med njihovim urejanjem imejte odprt delujoč terminal. Če želite onemogočiti prepis, ga premaknite iz `env.d`. Glejte [obnovitev prijave](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), če sprememba prepreči prijavo.

### Dodajanje lastnih vnosov v meni

Meni Omarchy (`Super + Space`) lahko razširite z lastnimi vrsticami z urejanjem `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Vnosi so ključeni z id s piko, in id je tisti, ki jih postavi v drevo, zato se `personal` pokaže v korenskem meniju in `personal.notes` se pokaže znotraj njega:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Če znova uporabite obstoječi id, boste prepisali to vrstico, namesto da bi dodali novo. Datoteka je dobavljena z vsemi razpoložljivimi polji, dokumentiranimi kot komentarji.

### Zagon skript ob sistemskih dogodkih

Omarchy sproži hooke ob nekaj trenutkih, nanje pa lahko obesite svoje skripte. Živijo v `~/.config/omarchy/hooks/<event>.d/`, en imenik na dogodek, in vsaka datoteka tam, ki se ne konča s `.sample`, se ob dogodku zažene z bash, kot vaš uporabnik:

| Dogodek | Kdaj se zažene |
| ----- | ------------ |
| `post-boot` | Takoj po zagonu namizja |
| `post-update` | Blizu konca `omarchy update`, po paketih, migracijah in ponovnih zagonih storitev, preden se posodobijo orodja mise |
| `pre-refresh-pacman` | Potem ko `omarchy refresh pacman` znova sinhronizira konfiguracijo paketov, preden posodobi pakete; preklop kanala ga zažene med istim korakom osvežitve |
| `theme-set` | Po spremembi teme (ime teme v `$1`) |
| `font-set` | Po spremembi pisave (ime pisave v `$1`) |
| `battery-low` | Ko je baterija skoraj prazna (odstotek v `$1`) |

Vsak od teh imenikov že vsebuje datoteko `.sample`, ki pokaže obliko hooka. Odstranite `.sample` iz imena, da ga spravite v delo. Za namestitev skripta, ki ste ga napisali drugje, uporabite `omarchy hook install post-boot ~/my-hook`, ki ga kopira noter in ga naredi izvedljivega.

Dve opombi za hooke paketov:

- `pre-refresh-pacman` je mesto, kamor sodijo skladišča po meri ali vrstice `IgnorePkg`, ker se zažene pred transakcijo paketov.
- Hook, ki uporablja `sudo`, ne bo znova zahteval vašega gesla: `post-update` se zažene, ko je pooblastilo sudo od `omarchy update` še sveže, in `pre-refresh-pacman` se zažene takoj potem, ko je `omarchy refresh pacman` sam uporabil sudo.

### Hekanje samega Omarchy

Poglejte, to je vaš računalnik. Z njim lahko počnete, kar želite. Ampak če vztrajate pri spreminjanju notranjih datotek Omarchy, ne urejajte `/usr/share/omarchy`. Namesto tega prek _Update > Channel > Dev_ preklopite na dev kanal. To poveže Omarchy s klonom git izvorne kode v `~/omarchy`, ki ga lahko spreminjate po mili volji. Tukaj vam nihče ne bo govoril, kaj morate početi!
