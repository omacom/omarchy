# Dotfiles

Omarchy se prvenstveno konfigurira prek tako imenovanih datotek dotfiles, ki so v `~/.config`. Te veljajo za tvoje datoteke za tvoje spremembe. Datoteke, ki so v `/usr/share/omarchy`, pripadajo samemu Omarchyju in se z njimi ne bi smel ukvarjati. Če moraš kaj spremeniti v `/usr/share/omarchy`, namesto tega prepiši vrednost v `~/.config`.

Ključne konfiguracije lahko urejaš neposredno iz menija Omarchy (`Super + Space`), na primer _Nastavitev > Tipkovnica > Bližnjice na tipkah_, _Nastavitev > Vhod_ in _Nastavitev > Konfiguracija > [datoteka]_. Ko to počneš na ta način, se vsak proces, ki ga je treba po urejanju konfiguracije znova zagnati, samodejno znova zažene, ko zapreš urejevalnik (Plain pri novih namestitvah, Neovim na računalnikih, nameščenih pred 4.6; spremeniš ga prek _Nastavitev > Privzeto > Urejevalnik_).

Tukaj je seznam ključnih datotek v `~/.config` in kaj nadzorujejo:

| Datoteka                  | Namen              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Glavna konfiguracija Hyprland. Naloži privzete nastavitve Omarchy in tvoje spodnje datoteke s preglasitvami. [Več o konfiguracijah Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Tvoje lastne bližnjice na tipkah in preglasitve privzetih. |
| `~/.config/hypr/monitors.lua` | Nastavitve monitorja, ki jih plošča za monitor ne pokriva, na primer vrtenje, dodatni načini ali izklopljen monitor. |
| `~/.config/hypr/input.lua` | Nadzira razporeditev tipkovnice, miško in nastavitve sledilne ploščice. |
| `~/.config/hypr/looknfeel.lua` | Nadzira vrzeli, obrobe, animacije in preostali videz. |
| `~/.config/hypr/autostart.lua` | Nadzira dodatne procese, zagnane s sejo. |
| `~/.config/omarchy/shell.json` | Nadzira lupino Omarchy: položaj vrstice, postavitev in gradnike, poleg ohranjevalnika zaslona, zaklepanja in časov nedejavnosti. |
| `~/.config/foot/foot.ini` | Nadzira tvoj terminal (foot je privzeti). |
| `~/.XCompose` | Določa tvoje emojije za hitri dostop ter samodokončanje imena/e-pošte. Po spremembah obvezno zaženi `omarchy-restart-xcompose`. |

Če na koncu narediš veliko sprememb za prilagoditev svoje nastavitve, je dobro varnostno kopirati vse te datoteke dotfiles. [Stow je odličen način za to](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Zagon lastnih aplikacij s sejo

Če želiš, da se kaj zažene ob vsaki prijavi — demon za sinhronizacijo, aplikacija za klepet, tvoj lastni skript — to vstavi v `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

To zažene ukaz kot del seje, zato se ob vnovični odjavi pravilno počisti.

### Izvajanje skriptov ob sistemskih dogodkih

Omarchy ob nekaj trenutkih sproži hooke, nanje pa lahko obesiš svoje skripte. So v `~/.config/omarchy/hooks/<event>.d/`, po ena mapa na dogodek, vsaka datoteka v njej, ki se ne konča s `.sample`, pa se ob dogodku zažene z bash:

| Dogodek | Kdaj se zažene |
| ----- | ------------ |
| `post-boot` | Takoj po zagonu namizja |
| `post-update` | Proti koncu `omarchy update`, po paketih, migracijah in ponovnih zagonih storitev, preden se posodobijo orodja mise |
| `pre-refresh-pacman` | Po tem, ko `omarchy refresh pacman` znova sinhronizira konfiguracijo paketov, preden posodobi pakete; preklop kanala ga zažene med istim korakom osvežitve |
| `theme-set` | Po spremembi teme (ime teme v `$1`) |
| `font-set` | Po spremembi pisave (ime pisave v `$1`) |
| `battery-low` | Ko je baterija skoraj prazna (odstotek v `$1`) |

Hook `pre-refresh-pacman` je mesto, kamor spadajo skladišča po meri ali vrstice `IgnorePkg`, saj se zažene pred transakcijo paketov. Oba se zaženeta kot tvoj uporabnik. `post-update` se zažene, ko je pooblastilo sudo ukaza `omarchy update` še sveže, zato hook, ki uporablja `sudo`, ne bo znova zahteval tvojega gesla; `pre-refresh-pacman` se zažene takoj po tem, ko je `omarchy refresh pacman` sam uporabil sudo.

Vsaka od teh map že vsebuje datoteko `.sample`, ki prikazuje obliko hooka — odstrani `.sample` iz imena, da ga začneš uporabljati. Če želiš namestiti skript, ki si ga napisal drugje, uporabi `omarchy hook install post-boot ~/my-hook`, ki ga kopira tja in naredi izvedljivega.

### Dodajanje lastnih vnosov v meni

Meni Omarchy (`Super + Space`) lahko razširiš z lastnimi vrsticami z urejanjem `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Vnosi so ključeni z id-jem s pikami, id pa jih umesti v drevo, tako da se `personal` pokaže v korenskem meniju, `personal.notes` pa znotraj njega:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Če znova uporabiš obstoječi id, to vrstico prepišeš, namesto da dodaš novo. V datoteki so vsa razpoložljiva polja dokumentirana kot komentarji.

### Dodajanje lastnih izvozov lupine, funkcij in vzdevkov

Omarchy prinaša kopico ergonomskih vzdevkov in uporabnih funkcij, a zelo pogosto želiš dodati svoje. Vzdevke, funkcije in izvoze dodaj v `~/.bashrc`. Ta datoteka ob posodobitvah ne bo prepisana. Če želiš spremeniti katero koli privzeto nastavitev Omarchyja, jih lahko varno dodaš tudi sem.

### Nastavljanje spremenljivk okolja za namizje

Izvozi seje namizja spadajo v `~/.config/uwsm/env.d/`. Te datoteke se zaženejo, preden se zažene tvoje namizje, zato te lahko napaka lupine pošlje nazaj na prijavni zaslon. Med njihovim urejanjem imej odprt delujoč terminal. Če želiš preglasitev onemogočiti, jo premakni iz `env.d`. Glej [obnovitev prijave](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), če sprememba prepreči prijavo.

### Spreminjanje notranjih datotek Omarchyja

Poglej, to je tvoj računalnik. Z njim lahko počneš, kar hočeš, a ti odsvetujem neposredno spreminjanje datotek v `/usr/share/omarchy`. Pripadajo paketu pacman Omarchy, zato bodo tvoje spremembe ob naslednji posodobitvi preprosto prepisane. Bolje je, da namesto tega vse privzete vrednosti, ki ti niso všeč, prepišeš v mapi `~/.config/*`.

Na ta način lahko spremeniš skoraj vse, na primer privzete bližnjice na tipkah. Samo uredi `~/.config/hypr/bindings.lua`, da recimo zamenjaš [Obsidian](https://obsidian.md/) z [Joplin](https://joplinapp.org/) (namestiš ga z `omarchy-pkg-add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` odstrani obstoječo vezavo, preden doda njeno zamenjavo. Sprejme enake argumente kot `o.bind`, vključno s pomočniki za zagon in možnostmi vezave. Uporabi `o.bind`, da dodaš vezavo, ali `hl.unbind`, da eno odstraniš brez zamenjave.

Če vztrajaš pri hekanju notranjih datotek Omarchyja, preklopi na razvojni kanal prek _Posodobitev > Kanal > Razvojni_. To poveže Omarchy z git izvodom izvorne kode v `~/omarchy`, ki ga lahko spreminjaš po mili volji. Tu ti nihče ne bo govoril, kaj moraš početi!

### Ponastavitev vseh sprememb

Če na koncu narediš zmešnjavo s konfiguracijami, jih lahko vedno povrneš na privzete prek _Posodobitev > Konfiguracija_ v meniju Omarchy. Ali z zagonom `omarchy reinstall configs`, da ponastaviš vse.
