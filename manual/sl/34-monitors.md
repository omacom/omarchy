# Monitorji

Skoraj vse o svojih zaslonih nastavite na enem mestu: na plošči za zaslon v zgornji vrstici, ki jo odprete s klikom na ikono zaslona ali s pritiskom na `Super + Ctrl + D`. Nastavi povečavo, svetlost, ločljivost, hitrost osveževanja, vrtenje in položaj vsakega monitorja ter velikost besedila za celotno namizje. To poglavje obravnava ploščo, bližnjice, ki spadajo zraven, in nastavitveno datoteko za tistih nekaj stvari, ki jih plošča ne doseže.

![Plošča za zaslon z drsnikom za velikost besedila, gumbi za povečavo od 1x do 4x in postavitvijo dveh monitorjev](images/monitors-display-panel.webp)

### Skaliranje

Povečava določa, kako veliko je vse izrisano. Omarchy dovoli, da Hyprland izbere povečavo za vsak monitor, tako da zaslonu z nižjo gostoto ni vsiljena vrednost 2x. Če izbira ni po vašem okusu, recimo na 27" ali 32" 4K, jo zamenjajte:

- Izberite povečavo na plošči za zaslon (`Super + Ctrl + D`) ali
- Stopajte med glavnimi (1x, 1.25x, 1.6x, 2x, 3x, 4x) s `Super + /` za višjo in s `Super + Alt + /` za nižjo.

V obeh primerih sprememba velja samo za monitor, na katerem ste osredotočeni, tako da imata zaslon prenosnika in zunanji zaslon lahko vsak svojo povečavo.

Vaše izbire na plošči se shranijo za vsak fizični monitor v `~/.local/state/omarchy/monitors/settings`, tako da ostanejo tudi po ponovnem zagonu in spremljajo monitor do katerih koli vrat ali priklopne postaje, kamor ga priključite naslednjič.

#### Kdaj so nekatere aplikacije videti prevelike

Aplikacije GTK in X11 so izjema pri skaliranju na posamezni monitor. Delijo si eno povečavo za vse zaslone, ki jo nastavi okoljska spremenljivka `GDK_SCALE`, in se na začetku izrišejo za zaslon 2x, dokler na plošči za zaslon ne izberete povečave. Na zaslonu 1080p ali 1440p so zato lahko videti prevelike.

Popravek je preprost: na plošči za ta monitor izberite 1x, nato zaprite in znova odprite prevelike aplikacije, saj sprememba doseže samo aplikacije, zagnane po njej. (Vsa okna lahko zaprete hkrati s `Ctrl + Alt + Del`!)

Ko povečavo izberete, `GDK_SCALE` sledi monitorju z najnižjo povečavo, tako da so te aplikacije pri dveh različnih zaslonih na gostejšem malo premajhne, namesto da bi bile prevelike na drugem.

### Povečanje ali pomanjšanje besedila

Skaliranje monitorja spremeni velikost vsega. Če želite samo večje ali manjše _besedilo_, uporabite drsnik za velikost besedila na plošči za zaslon ali ukaz, ki stoji za njim:

```
omarchy display text size 14
```

Ta sprejme velikost v slikovnih pikah med 9 in 20 ter skupaj premakne lupino Omarchy, aplikacije GTK in vaš terminal, tako da celotno namizje ostane v sorazmerju. Zaženite ga brez argumenta, da vidite, kje ste, in `omarchy display text size reset`, da se vrnete na privzeto vrednost. Foot je edini zaostanek: nima načina, da bi znova naložil svojo nastavitveno datoteko, tako da terminali, ki že tečejo, obdržijo staro velikost, dokler ne odprete novega.

### Nadzor svetlosti

Svetlost monitorja nadzirate z namenskima funkcijskima tipkama za povišanje/znižanje svetlosti. Med pritiskanjem ju držite `Shift`, da greste na največjo ali najmanjšo svetlost. Tipki nadzirata zaslon, na katerem ste osredotočeni, tako da zunanje monitorje prilagodite na enak način kot zaslon prenosnika, bodisi prek jedrne osvetlitve ozadja, ki jo monitor razkrije, ali prek DDC/CI (standard za nadzor monitorja prek njegovega kabla).

### Razširitev in zrcaljenje zaslonov prenosnika

Ko na prenosnik priključite zunanji zaslon, se zaslon samodejno razširi. To lahko namesto tega spremenite v zrcaljenje z _Extend_ | _Mirror_ na plošči za zaslon, z _Trigger > Hardware_ v meniju Omarchy ali s `Super + Ctrl + Alt + Delete`. To je še posebej koristno, če je ta zunanji zaslon projektor in želite med delom nekaj pokazati.

Ko razširjate, zapiranje pokrova prenosnika samodejno izklopi notranji zaslon, odpiranje pokrova pa ga znova vklopi. To lahko nadzirate tudi ročno z _Trigger > Hardware_ v meniju Omarchy ali s `Super + Ctrl + Delete`.

Kaj zapiranje pokrova naredi, je odvisno od napajanja in zaslonov:

| Razmere | Zapiranje pokrova |
| --- | --- |
| Priključen na napajanje, priključen zunanji zaslon | Prenosnik ostane buden, tudi če se zunanji zaslon na kratko prekine |
| Priključen na napajanje, brez zunanjega zaslona | Prenosnik se zaklene, a ne zaspi |
| Na bateriji | Prenosnik kot običajno preide v mirovanje |

### Razporeditev več zaslonov

Plošča za zaslon izriše vaše zaslone tam, kjer so: enega povlecite ob stran drugega, da ga premaknete tja, in razporeditev se shrani skupaj z drugimi nastavitvami vsakega monitorja.

Za vse, česar plošča ne pokrije, dodajte vnose `hl.monitor` v `~/.config/hypr/monitors.lua`. Datoteka je dobavljena s komentiranimi primeri za to, kako monitor obdržati izklopljen, za načine, ki jih plošča ne ponuja, za 10-bitno barvo in za spremenljivo hitrost osveževanja, vse ostalo pa ima [dokumentacija Hyprlanda za monitorje](https://wiki.hypr.land/Configuring/Basics/Monitors/). Ogledate si lahko tudi [Hyprmon](https://github.com/erans/hyprmon/), če želite TUI, ki vam pomaga pri postavljanju več zaslonov.

Omarchy nikoli ne ureja datoteke `monitors.lua`, izbire na plošči pa imajo prednost pred vsakim pravilom za isti monitor v njej. Če bi svoje monitorje raje v celoti nastavili v tej datoteki, ji dodajte `omarchy_monitor_panel_settings = false` in spremembe plošče bodo trajale samo, dokler se Hyprland znova ne naloži.

### Premikanje med zasloni

Puščične tipke delujejo med monitorji, ki si v vaši postavitvi delijo rob. Zasloni, ki se dotikajo samo v kotu ali imajo med seboj vrzel, niso sosedje, zato za premik med njimi uporabite `Ctrl + Alt + Tab`.

| Bližnjica | Med monitorji |
| --- | --- |
| `Super + Arrow` | Premakne fokus na monitor na tisti strani, ko v tej smeri ni več nobenega okna |
| `Super + Shift + Arrow` | Zamenja z oknom na monitorju na tisti strani |
| `Super + Alt + Arrow` | Premakne okno v skupino na monitorju na tisti strani |
| `Super + Shift + Ctrl + Arrow` | Premakne okno na monitor na tisti strani, na delovni prostor, ki ga ta prikazuje |
| `Super + Shift + Alt + Arrow` | Premakne delovni prostor na monitor na tisti strani in obdrži njegovo številko, če je prosta |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Premakne fokus na naslednji ali prejšnji monitor, ne glede na postavitev |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Ostanete na monitorju, na katerem ste |

### Delovni prostori na vsakem monitorju

Vsak monitor ima svojih delovnih prostorov od 1 do 10, tako da `Super + 1` vedno pomeni prvi delovni prostor monitorja, na katerem ste.

Ostalo potrebujete samo, če za določen monitor pišete [pravila za delovne prostore](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) za Hyprland ali pravila za okna. V ozadju Hyprland še vedno oštevilči delovne prostore prek vseh monitorjev: zaslon vašega prenosnika (ali prvi monitor) dobi 1–10, naslednji monitor 11–20 in tako naprej, vsak monitor pa obdrži svoj blok ob vsakem priklopu. Te številke uporabite v svojih pravilih, tako da je delovni prostor 12 drugi delovni prostor vašega drugega monitorja. Datoteka `~/.local/state/omarchy/monitors/workspaces` navaja, kateri blok ima vsak monitor.

### Zasloni Apple

Če uporabljate zaslon Apple, običajne tipke za svetlost na tipkovnici delujejo samodejno tudi, ko ste osredotočeni nanj. To se izvede prek jedrne osvetlitve ozadja, ko jo zaslon razkrije, sicer pa prek ukaza `asdcontrol`.

Na računalnikih Intel se na zaslone Apple povežite z običajnim kablom Thunderbolt. Na drugih računalnikih brez Thunderbolta boste običajno morali uporabiti [kabel DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N), da bo delovalo. Ta kabel je tudi tisto, kar poskrbi, da zvočniki in spletna kamera zaslona Studio Display delujejo zanesljivo.

Če uporabljate zaslon Apple 6K XDR, boste v svojem izpisu `hyprctl monitors` morda videli fantomski zaslon. To lahko izklopite z nečim, kot je `hl.monitor({ output = "DP-2", disabled = true })` v `~/.config/hypr/monitors.lua`.

### Kateri monitor kupiti

Omarchy se najbolje obnese na zaslonu razreda retina, ki zmore 2x. To potrebujete, da dobite tiste lepe, ostre programerske pisave, in zanj so optimizirani skoraj vsi novi vrhunski prenosniki z zasloni visoke ločljivosti. Na namizju to pomeni 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) ali 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
