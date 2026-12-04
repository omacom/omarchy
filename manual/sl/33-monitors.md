# Monitorji

Omarchy je najboljši na zaslonu razreda retina, ki zmore 2x. To potrebujete za tiste lepe, ostre programerske pisave. Za to so optimizirani skoraj vsi novi vrhunski prenosniki z zasloni visoke ločljivosti. To bi želeli uporabljati na 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) ali 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).

Omarchy Hyprlandu prepusti, da za vsak monitor izbere faktor skaliranja, tako da zaslon z nižjo gostoto ni prisiljen v 2x. Če vam izbira ni všeč, recimo na 27" ali 32" 4K, izberite ulomljeni faktor skaliranja na plošči za zaslone v zgornji vrstici (`Super + Ctrl + D`) ali nastavite privzeto vrednost za vsak monitor tako, da odprete `~/.config/hypr/monitors.lua` in preklopite na priporočilo za to kombinacijo:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

Aplikacije GTK in X11 so izjema: sprva se narišejo za zaslon 2x, dokler na plošči za zaslone ne izberete faktorja skaliranja. Če uporabljate zaslon 1080p ali 1440p in so prevelike, na plošči izberite 1x ali to nastavite sami:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

Spremembe `GDK_SCALE` veljajo za aplikacije, zagnane po spremembi (GTK pa upošteva samo cela števila, zato naj ostane na najbližjem celem številu vašega faktorja skaliranja monitorja). Zato po spremembi zaprite okna, ki so prevelika (ali zaprite vsa okna z `Ctrl + Alt + Del`!).

Glavne faktorje skaliranja monitorja (1x, 1.25x, 1.6x, 2x, 3x, 4x) lahko hitro preklapljate tudi z `Super + /` za višje in `Super + Alt + /` za nižje ali enega izberete na plošči za zaslone v zgornji vrstici. Ti spremenijo samo monitor, na katerem ste osredotočeni, tako da imata zaslon prenosnika in zunanji zaslon lahko vsak svoj faktor skaliranja. Plošča nastavi tudi svetlost, ločljivost, hitrost osveževanja in vrtenje vsakega monitorja ter ima drsnik za velikost besedila, opisan spodaj. Vaše izbire se za tisti fizični monitor shranijo v `~/.local/state/omarchy/monitors/settings`, tako da ostanejo po ponovnem zagonu in spremljajo monitor na katera koli vrata ali priklopno postajo, na katero ga priklopite naslednjič. Imajo prednost pred vsakim pravilom za isti monitor v `~/.config/hypr/monitors.lua`, ki ga Omarchy nikoli ne ureja. Če raje monitorje v celoti nastavljate v tej datoteki, vanjo dodajte `omarchy_monitor_panel_settings = false` in spremembe s plošče bodo trajale le, dokler Hyprland znova ne naloži nastavitev. Ker je `GDK_SCALE` ena vrednost za vse zaslone, jo izbrani faktor skaliranja nastavi po monitorju z najnižjim faktorjem skaliranja, tako da so aplikacije X11 na gostejšem zaslonu nekoliko premajhne, namesto da bi bile na drugem prevelike.

### Povečanje ali pomanjšanje besedila

Skaliranje monitorja spremeni velikost vsega. Če želite večje ali manjše samo _besedilo_, je za to en sam gumb:

```
omarchy display text size 14
```

Ta sprejme velikost v slikovnih pikah med 9 in 20 ter skupaj premakne lupino Omarchy, aplikacije GTK in vaš terminal, tako da celotno namizje ostane v sorazmerju. Zaženite ga brez argumenta, da vidite, kje ste trenutno, in `omarchy display text size reset`, da se vrnete na privzeto. Foot je edini, ki zaostaja: nima načina za ponovno nalaganje svoje konfiguracije, zato terminali, ki že tečejo, ohranijo staro velikost, dokler ne odprete novega.

### Razširitev in zrcaljenje zaslonov prenosnika

Ko na prenosnik priklopite zunanji zaslon, se zaslon samodejno razširi. Lahko pa to spremenite v zrcaljenje z _Razširi_ | _Zrcali_ na plošči za zaslone v zgornji vrstici, _Trigger > Hardware_ v meniju Omarchy ali `Super + Ctrl + Alt + Delete`. To je še posebej koristno, če je ta zunanji zaslon projektor in želite nekaj pokazati, medtem ko delate.

Ko razširjate, bo zaprtje pokrova prenosnika samodejno izklopilo notranji zaslon. Odpiranje pokrova ga bo znova vklopilo. To lahko nadzorujete tudi ročno z _Trigger > Hardware_ v meniju Omarchy ali `Super + Ctrl + Delete`.

Medtem ko je prenosnik priklopljen, zaprtje pokrova nikoli ne povzroči, da bi zaspal, tako da priklopljen prenosnik ostane buden, tudi če se zunanji zaslon za kratek čas odklopi. Brez priklopljenega zunanjega zaslona zaprtje pokrova na napajanju povzroči le, da se zaklene. Na bateriji zaprtje pokrova kot običajno povzroči preklop v mirovanje.

### Razporejanje več zaslonov

Hyprland odlično deluje z več zasloni. Plošča za zaslone v zgornji vrstici jih nariše tam, kjer so: povlecite enega ob stran drugega, da ga premaknete tja, in razporeditev se shrani z drugimi nastavitvami vsakega monitorja. Za vse, česar plošča ne pokriva, preberite več o tem, kako jih razporediti, v [dokumentaciji Hyprlanda o monitorjih](https://wiki.hypr.land/Configuring/Basics/Monitors/). V Omarchyju gredo ti v `~/.config/hypr/monitors.lua` kot vnosi `hl.monitor` — datoteka je opremljena s komentiranimi primeri za ohranjanje izklopljenega monitorja, načine, ki jih plošča ne ponuja, 10-bitno barvo in spremenljivo hitrost osveževanja.

Vsak monitor ima svojih delovnih prostorov od 1 do 10, tako da `Super + 1` vedno pomeni prvi delovni prostor monitorja, na katerem ste. V ozadju Hyprland še vedno številči delovne prostore čez vse monitorje: zaslon vašega prenosnika (ali prvi monitor) dobi 1–10, naslednji monitor 11–20 in tako naprej, vsak monitor pa obdrži svoj blok vsakič, ko ga priklopite. Te številke uporabite, če pišete [pravila za delovne prostore](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) ali pravila za okna za določen monitor, tako da je delovni prostor 12 drugi delovni prostor vašega drugega monitorja. `~/.local/state/omarchy/monitors/workspaces` navaja, kateri blok ima vsak monitor.

Puščične tipke delujejo čez monitorje, ki si v vaši postavitvi delijo rob. Zasloni, ki se dotikajo samo v kotu ali imajo med seboj vrzel, niso sosedje, zato za premik med njimi uporabite `Ctrl + Alt + Tab`.

| Bližnjica | Med monitorji |
| --- | --- |
| `Super + Arrow` | Premakne fokus na monitor na tisti strani, ko v tisti smeri ni več nobenega okna |
| `Super + Shift + Arrow` | Zamenja z oknom na monitorju na tisti strani |
| `Super + Alt + Arrow` | Premakne okno v skupino na monitorju na tisti strani |
| `Super + Shift + Ctrl + Arrow` | Premakne okno na monitor na tisti strani, na delovni prostor, ki ga prikazuje |
| `Super + Shift + Alt + Arrow` | Premakne delovni prostor na monitor na tisti strani in ohrani njegovo številko, če je prosta |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Premakne fokus na naslednji ali prejšnji monitor, ne glede na postavitev |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Ostane na monitorju, na katerem ste |

Oglejte si lahko tudi [Hyprmon](https://github.com/erans/hyprmon/), če želite TUI, ki vam pomaga pri postavljanju več zaslonov.

### Nadzor svetlosti

Svetlost monitorja nadzirate z namenskimi funkcijskimi tipkami za povečanje/zmanjšanje svetlosti. Če med pritiskanjem teh tipk držite Shift, boste šli na največjo ali najmanjšo svetlost. Tipke nadzirajo zaslon, na katerem ste osredotočeni, tako da se zunanji monitorji, ki govorijo DDC/CI, prilagodijo na enak način kot zaslon prenosnika.

### Zasloni Apple

Če uporabljate zaslon Apple, bodo običajne tipke za svetlost na tipkovnici samodejno delovale tudi, če ste osredotočeni na zaslon Apple. To se izvede z ukazom `asdcontrol`.

Upoštevajte, da če uporabljate zaslon Apple 6K XDR, boste v izpisu `hyprctl monitors` morda videli fantomski zaslon. To lahko izklopite z nečim, kot je `hl.monitor({ output = "DP-2", disabled = true })` v `~/.config/hypr/monitors.lua`.

Na napravah Intel se na zaslone Apple povežite z običajnim kablom Thunderbolt. Na drugih napravah brez Thunderbolta boste običajno morali uporabiti [kabel DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N), da bo delovalo.
