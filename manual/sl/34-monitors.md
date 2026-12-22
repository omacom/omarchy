# Monitorji

Skoraj vse o svojih zaslonih nastavite na enem mestu: na panelu za zaslon v zgornji vrstici, ki ga odprete tako, da kliknete ikono zaslona ali pritisnete `Super + Ctrl + D`. Nastavi merilo, svetlost, ločljivost, hitrost osveževanja, vrtenje in položaj vsakega monitorja ter velikost besedila za celotno namizje. To poglavje pokriva panel, bližnjice, ki spadajo zraven, in konfiguracijsko datoteko za tistih nekaj stvari, do katerih panel ne seže.

![Panel za zaslon z drsnikom za velikost besedila, gumbi za merilo od 1x do 4x in postavitvijo dveh monitorjev](images/monitors-display-panel.webp)

### Skaliranje

Merilo določa, kako veliko je vse izrisano. Omarchy prepusti Hyprlandu, da izbere merilo za vsak monitor, tako da zaslon z nižjo gostoto ni prisiljen v 2x. Če vam izbira ni po okusu, recimo na 27" ali 32" 4K, jo spremenite:

- Na panelu za zaslon izberite merilo (`Super + Ctrl + D`) ali
- S `Super + /` za višje in `Super + Alt + /` za nižje stopnjujte skozi glavna merila (1x, 1.25x, 1.6x, 2x, 3x, 4x).

V obeh primerih sprememba velja samo za monitor, na katerega ste osredotočeni, tako da imata zaslon prenosnika in zunanji zaslon lahko vsak svoje merilo.

Vaše izbire na panelu se shranijo za vsak fizični monitor v `~/.local/state/omarchy/monitors/settings`, tako da ostanejo tudi po ponovnem zagonu in sledijo monitorju v katera koli vrata ali priklopno postajo, v katero ga boste naslednjič priključili.

#### Ko so nekatere aplikacije prikazane prevelike

Aplikacije GTK in X11 so izjema pri skaliranju na posamezni monitor. Delijo si eno merilo za vse zaslone, ki ga nastavlja okoljska spremenljivka z imenom `GDK_SCALE`, in so na začetku izrisane za zaslon 2x, dokler na panelu za zaslon ne izberete merila. Na zaslonu 1080p ali 1440p so zato lahko prikazane prevelike.

Popravek je, da na panelu za ta monitor izberete 1x, nato zaprete in znova odprete prevelike aplikacije, saj sprememba doseže samo aplikacije, zagnane po njej. (Vsa okna lahko naenkrat zaprete s `Ctrl + Alt + Del`!)

Ko izberete merilo, `GDK_SCALE` sledi monitorju z najnižjim merilom, tako da so te aplikacije pri dveh različnih zaslonih na gostejšem prikazane nekoliko premajhne, namesto da bi bile na drugem prevelike.

### Večanje ali manjšanje besedila

Skaliranje monitorja spremeni velikost vsega. Če želite samo večje ali manjše _besedilo_, uporabite drsnik za velikost besedila na panelu za zaslon ali ukaz, ki stoji za njim:

```
omarchy display text size 14
```

Ta sprejme velikost v slikovnih pikah med 9 in 20 ter skupaj premakne lupino Omarchy, aplikacije GTK in vaš terminal, tako da celotno namizje ostane v sorazmerju. Zaženite ga brez argumenta, da vidite, kje ste trenutno, in `omarchy display text size reset`, da se vrnete na privzeto. Foot je edini zaostajalec: nima načina za ponovno nalaganje svoje konfiguracije, zato že zagnani terminali ohranijo staro velikost, dokler ne odprete novega.

### Upravljanje svetlosti

Svetlost monitorja upravljate z namenskima funkcijskima tipkama za povečanje in zmanjšanje svetlosti. Med pritiskanjem držite `Shift`, da greste na največjo ali najmanjšo svetlost. Tipke upravljajo zaslon, na katerega ste osredotočeni, zato se zunanji monitorji, ki govorijo DDC/CI (standard za upravljanje monitorja prek njegovega kabla), prilagodijo na enak način kot zaslon prenosnika.

### Razširitev in zrcaljenje zaslonov prenosnika

Ko na prenosnik priključite zunanji zaslon, se zaslon samodejno razširi. To lahko namesto tega spremenite v zrcaljenje z _Razširi_ | _Zrcali_ na panelu za zaslon, _Trigger > Hardware_ v meniju Omarchy ali s `Super + Ctrl + Alt + Delete`. To je še posebej koristno, če je ta zunanji zaslon projektor in želite nekaj pokazati, medtem ko delate.

Ko razširjate, zapiranje pokrova prenosnika samodejno izklopi notranji zaslon, odpiranje pokrova pa ga znova vklopi. To lahko upravljate tudi ročno z _Trigger > Hardware_ v meniju Omarchy ali s `Super + Ctrl + Delete`.

Kaj zapiranje pokrova naredi, je odvisno od napajanja in zaslonov:

| Situacija | Zapiranje pokrova |
| --- | --- |
| Priključen na napajanje, priključen zunanji zaslon | Prenosnik ostane buden, tudi če se zunanji zaslon za kratek čas odklopi |
| Priključen na napajanje, brez zunanjega zaslona | Prenosnik se zaklene, vendar ne zaspi |
| Na baterijo | Prenosnik se kot običajno preklopi v stanje pripravljenosti |

### Razporejanje več zaslonov

Panel za zaslon nariše vaše zaslone tam, kjer sedijo: enega povlecite ob stran drugega, da ga premaknete tja, in razporeditev se shrani skupaj z drugimi nastavitvami vsakega monitorja.

Za vse, česar panel ne pokriva, dodajte vnose `hl.monitor` v `~/.config/hypr/monitors.lua`. Datoteka je dobavljena s komentiranimi primeri za ohranjanje izklopljenega monitorja, načine, ki jih panel ne ponuja, 10-bitno barvo in spremenljivo hitrost osveževanja, [dokumentacija Hyprland o monitorjih](https://wiki.hypr.land/Configuring/Basics/Monitors/) pa ima ostalo. Ogledate si lahko tudi [Hyprmon](https://github.com/erans/hyprmon/), če želite TUI, ki vam pomaga pri postavljanju več zaslonov.

Omarchy nikoli ne ureja `monitors.lua`, izbire na panelu pa imajo prednost pred vsakim pravilom za isti monitor v njej. Če raje monitorje v celoti nastavite v tej datoteki, ji dodajte `omarchy_monitor_panel_settings = false` in spremembe s panela bodo trajale samo, dokler se Hyprland ne naloži znova.

### Premikanje med zasloni

Puščične tipke delujejo čez monitorje, ki si v vaši postavitvi delijo rob. Zasloni, ki se dotikajo samo v kotu ali imajo med seboj vrzel, niso sosedje, zato za premik med njimi uporabite `Ctrl + Alt + Tab`.

| Bližnjica | Čez monitorje |
| --- | --- |
| `Super + Arrow` | Premakne fokus na monitor na tisti strani, ko v tisti smeri ne ostane nobeno okno več |
| `Super + Shift + Arrow` | Zamenja z oknom na monitorju na tisti strani |
| `Super + Alt + Arrow` | Premakne okno v skupino na monitorju na tisti strani |
| `Super + Shift + Ctrl + Arrow` | Premakne okno na monitor na tisti strani, na delovni prostor, ki ga prikazuje |
| `Super + Shift + Alt + Arrow` | Premakne delovni prostor na monitor na tisti strani in ohrani njegovo številko, če je prosta |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Premakne fokus na naslednji ali prejšnji monitor, ne glede na postavitev |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Ostanejo na monitorju, na katerem ste |

### Delovni prostori na vsakem monitorju

Vsak monitor ima svoje delovne prostore od 1 do 10, zato `Super + 1` vedno pomeni prvi delovni prostor monitorja, na katerem ste.

Ostalo potrebujete samo, če pišete [pravila za delovne prostore](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) Hyprland ali pravila za okna za določen monitor. V ozadju Hyprland še vedno številči delovne prostore čez vse monitorje: vaš zaslon prenosnika (ali prvi monitor) dobi 1–10, naslednji monitor 11–20 in tako naprej, vsak monitor pa obdrži svoj blok vsakič, ko ga priključite. Te številke uporabite v svojih pravilih, tako da je delovni prostor 12 drugi delovni prostor vašega drugega monitorja. `~/.local/state/omarchy/monitors/workspaces` navaja, kateri blok ima vsak monitor.

### Apple zasloni

Če uporabljate Apple zaslon, običajne tipke za svetlost na tipkovnici samodejno delujejo tudi, ko ste osredotočeni nanj. To se naredi z ukazom `asdcontrol`.

Na računalnikih Intel se na Apple zaslone povežite z običajnim kablom Thunderbolt. Na drugih računalnikih brez Thunderbolta boste za delovanje običajno morali uporabiti [kabel DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N). Ta kabel je tudi tisto, zaradi česar zvočniki in spletna kamera Studio Display delujejo zanesljivo.

Če uporabljate Apple 6K XDR zaslon, boste v svojem izpisu `hyprctl monitors` morda videli fantomski zaslon. To lahko izklopite z nečim, kot je `hl.monitor({ output = "DP-2", disabled = true })` v `~/.config/hypr/monitors.lua`.

### Kateri monitor kupiti

Omarchy je najboljši na zaslonu razreda retina z zmogljivostjo 2x. To potrebujete za tiste lepe, ostre programerske pisave in za to so optimizirani skoraj vsi novi vrhunski prenosniki z zasloni visoke ločljivosti. Na namizju to pomeni 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) ali 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
