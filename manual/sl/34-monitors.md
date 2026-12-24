# Monitorji

Skoraj vse o vaših zaslonih je nastavljeno na enem mestu: na plošči za zaslone v zgornji vrstici, ki jo odprete s klikom na ikono zaslona ali s pritiskom na `Super + Ctrl + D`. Nastavi merilo, svetlost, ločljivost, hitrost osveževanja, vrtenje in položaj vsakega monitorja ter velikost besedila za celotno namizje. To poglavje pokriva ploščo, bližnjice, ki sodijo zraven, in konfiguracijsko datoteko za tistih nekaj stvari, ki jih plošča ne doseže.

![Plošča za zaslone z drsnikom za velikost besedila, gumbi za merilo od 1x do 4x in postavitvijo dveh monitorjev](images/monitors-display-panel.webp)

### Merilo

Merilo je, kako veliko je vse narisano. Omarchy pusti Hyprland, da izbere merilo za vsak monitor, tako da zaslon z nižjo gostoto ni prisiljen v 2x. Če izbira ni po vašem okusu, recimo na 27" ali 32" 4K, jo spremenite:

- Izberite merilo na plošči za zaslone (`Super + Ctrl + D`) ali
- Korakajte skozi glavna (1x, 1.25x, 1.5x, 2x, 3x, 4x) s `Super + /` za višje in `Super + Alt + /` za nižje.

Kakor koli, sprememba velja le za monitor, na katerega ste osredotočeni, tako da imata zaslon prenosnika in zunanji zaslon lahko vsak svoje merilo.

Vaše izbire na plošči se shranijo za vsak fizični monitor v `~/.local/state/omarchy/monitors/settings`, tako da ostanejo po ponovnem zagonu in sledijo monitorju, v katera koli vrata ali priklopno postajo je naslednjič priključen.

#### Ko so nekatere aplikacije prikazane prevelike

Aplikacije GTK in X11 so izjema pri merilu za posamezen monitor. Delijo si eno merilo za vse zaslone, ki ga nastavi spremenljivka okolja z imenom `GDK_SCALE`, in na začetku so narisane za zaslon 2x, dokler ne izberete merila na plošči za zaslone. Na zaslonu 1080p ali 1440p so zato lahko prikazane prevelike.

Rešitev je, da na plošči za ta monitor izberete 1x, nato zaprete in znova odprete prevelike aplikacije, saj sprememba doseže le aplikacije, zagnane po njej. (Vsa okna lahko zaprete naenkrat s `Ctrl + Alt + Del`!)

Ko izberete merilo, `GDK_SCALE` sledi monitorju z najnižjim merilom, tako da so te aplikacije pri dveh različnih zaslonih na gostejšem prikazane nekoliko premajhne, namesto da bi bile na drugem prevelike.

### Povečanje ali pomanjšanje besedila

Merilo monitorja spremeni velikost vsega. Če želite le večje ali manjše _besedilo_, uporabite drsnik za velikost besedila na plošči za zaslone ali ukaz, ki stoji za njim:

```
omarchy display text size 14
```

Ta sprejme velikost v pikslih med 9 in 20 in skupaj premakne lupino Omarchy, aplikacije GTK in vaš terminal, tako da celotno namizje ostane v razmerju. Zaženite ga brez argumenta, da vidite, kje ste, in `omarchy display text size reset`, da se vrnete na privzeto. Foot je edini zaostali: nima načina, da bi znova naložil svojo konfiguracijo, zato terminali, ki že tečejo, obdržijo staro velikost, dokler ne odprete novega.

### Nadzor svetlosti

Svetlost monitorja nadzirate z namenskima funkcijskima tipkama za povečanje/zmanjšanje svetlosti. Med pritiskanjem držite `Shift`, da greste na največjo ali najmanjšo svetlost. Tipke nadzirajo zaslon, na katerega ste osredotočeni, tako da zunanje monitorje prilagodite na enak način kot zaslon prenosnika, bodisi prek osvetlitve ozadja jedra, ki jo monitor izpostavi, bodisi prek DDC/CI (standarda za nadzor monitorja prek njegovega kabla).

### Razširitev in zrcaljenje zaslonov prenosnika

Ko na prenosnik priključite zunanji zaslon, se zaslon samodejno razširi. To lahko namesto tega spremenite v zrcaljenje z _Extend_ | _Mirror_ na plošči za zaslone, _Trigger > Hardware_ v meniju Omarchy ali `Super + Ctrl + Alt + Delete`. To je še posebej koristno, če je ta zunanji zaslon projektor in želite nekaj pokazati, medtem ko delate.

Ko razširjate, zapiranje pokrova prenosnika samodejno izklopi notranji zaslon, odpiranje pokrova pa ga znova vklopi. To lahko nadzirate tudi ročno z _Trigger > Hardware_ v meniju Omarchy ali s `Super + Ctrl + Delete`.

Kaj zapiranje pokrova naredi, je odvisno od napajanja in zaslonov:

| Situacija | Zapiranje pokrova |
| --- | --- |
| Priključen na napajanje, priključen zunanji zaslon | Prenosnik ostane buden, tudi če se zunanji zaslon za kratek čas odklopi |
| Priključen na napajanje, brez zunanjega zaslona | Prenosnik se zaklene, a ne zaspi |
| Na baterijo | Prenosnik se kot običajno preklopi v mirovanje |

### Razporejanje več zaslonov

Plošča za zaslone nariše vaše zaslone tam, kjer sedijo: povlecite enega ob stran drugega, da ga premaknete tja, in razporeditev se shrani z drugimi nastavitvami vsakega monitorja.

Za vse, česar plošča ne pokriva, dodajte vnose `hl.monitor` v `~/.config/hypr/monitors.lua`. Datoteka je dobavljena s komentiranimi primeri za ohranjanje monitorja izklopljenega, načine, ki jih plošča ne ponuja, 10-bitno barvo in spremenljivo hitrost osveževanja, [dokumentacija Hyprland o monitorjih](https://wiki.hypr.land/Configuring/Basics/Monitors/) pa ima ostalo. Ogledate si lahko tudi [Hyprmon](https://github.com/erans/hyprmon/), če želite TUI, ki vam pomaga pri postavljanju več zaslonov.

Omarchy nikoli ne ureja `monitors.lua`, izbire na plošči pa imajo prednost pred vsakim pravilom za isti monitor v njej. Če bi svoje monitorje raje v celoti nastavili v tej datoteki, vanjo dodajte `omarchy_monitor_panel_settings = false` in spremembe plošče bodo trajale le, dokler Hyprland znova ne naloži.

### Premikanje med zasloni

Puščične tipke delujejo med monitorji, ki si v vaši postavitvi delijo rob. Zasloni, ki se dotikajo le v kotu ali imajo med seboj vrzel, niso sosedje, zato za premik med njimi uporabite `Ctrl + Alt + Tab`.

| Bližnjica | Med monitorji |
| --- | --- |
| `Super + Arrow` | Premakne fokus na monitor na tisti strani, ko v tisti smeri ne ostane nobeno okno |
| `Super + Shift + Arrow` | Zamenja z oknom na monitorju na tisti strani |
| `Super + Alt + Arrow` | Premakne okno v skupino na monitorju na tisti strani |
| `Super + Shift + Ctrl + Arrow` | Premakne okno na monitor na tisti strani, na delovni prostor, ki ga prikazuje |
| `Super + Shift + Alt + Arrow` | Premakne delovni prostor na monitor na tisti strani in ohrani njegovo številko, če je prosta |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Premakne fokus na naslednji ali prejšnji monitor, ne glede na postavitev |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Ostanejo na monitorju, na katerem ste |

### Delovni prostori na vsakem monitorju

Vsak monitor ima lastne delovne prostore od 1 do 10, tako da `Super + 1` vedno pomeni prvi delovni prostor monitorja, na katerem ste.

Ostalo potrebujete le, če pišete [pravila za delovne prostore](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) za Hyprland ali pravila za okna za določen monitor. Za kulisami Hyprland še vedno številči delovne prostore med vsemi monitorji: vaš zaslon prenosnika (ali prvi monitor) dobi 1–10, naslednji monitor 11–20 in tako naprej, vsak monitor pa obdrži svoj blok vsakič, ko ga priključite. Te številke uporabite v svojih pravilih, tako da je delovni prostor 12 drugi delovni prostor vašega drugega monitorja. `~/.local/state/omarchy/monitors/workspaces` navaja, kateri blok ima vsak monitor.

### Zasloni Apple

Če uporabljate zaslon Apple, običajne tipke za svetlost na tipkovnici samodejno delujejo tudi, ko ste osredotočeni nanj. To se naredi prek osvetlitve ozadja jedra, ko zaslon eno izpostavi, in prek ukaza `asdcontrol` v nasprotnem primeru.

Na napravah Intel se na zaslone Apple povežite z običajnim kablom Thunderbolt. Na drugih napravah brez Thunderbolta boste običajno morali uporabiti [kabel DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N), da bo delovalo. Ta kabel je tudi tisti, ki zvočnikom in spletni kameri Studio Display omogoči zanesljivo delovanje.

Če uporabljate zaslon Apple 6K XDR, boste v svojem izpisu `hyprctl monitors` morda videli fantomski zaslon. To lahko izklopite z nečim, kot je `hl.monitor({ output = "DP-2", disabled = true })` v `~/.config/hypr/monitors.lua`.

### Kateri monitor kupiti

Omarchy je najboljši na zaslonu razreda retina, ki podpira 2x. To potrebujete za tiste lepe, ostre programerske pisave, in za to so optimizirani skoraj vsi novi vrhunski prenosniki z zasloni visoke ločljivosti. Na namizju to pomeni 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) ali 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
