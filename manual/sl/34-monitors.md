# Monitorji

Skoraj vse o vaših zaslonih je nastavljeno na enem mestu: na zaslonski plošči v zgornji vrstici, ki jo odprete s klikom ikone zaslona ali s pritiskom `Super + Ctrl + D`. Nastavi merilo, svetlost, ločljivost, hitrost osveževanja, vrtenje in položaj vsakega monitorja ter velikost besedila za celotno namizje. To poglavje pokriva ploščo, bližnjice, ki sodijo zraven, in konfiguracijsko datoteko za tistih nekaj stvari, ki jih plošča ne doseže.

![Zaslonska plošča z drsnikom za velikost besedila, gumbi za merilo od 1x do 4x in postavitvijo dveh monitorjev](images/monitors-display-panel.webp)

### Skaliranje

Merilo določa, kako veliko je vse izrisano. Omarchy prepusti Hyprlandu, da izbere merilo za vsak monitor, tako da zaslonu z nižjo gostoto ni vsiljenih 2x. Če vam izbira ni po godu, recimo na 27" ali 32" 4K, jo spremenite:

- Izberite merilo na zaslonski plošči (`Super + Ctrl + D`) ali
- Preklapljajte med glavnimi (1x, 1.25x, 1.5x, 2x, 3x, 4x) s `Super + /` za višje in `Super + Alt + /` za nižje.

V obeh primerih velja sprememba samo za monitor, na katerem ste osredotočeni, tako da imata zaslon prenosnika in zunanji zaslon lahko vsak svoje merilo.

Vaše izbire na plošči se shranijo za vsak fizični monitor v `~/.local/state/omarchy/monitors/settings`, tako da ostanejo tudi po ponovnem zagonu in spremljajo monitor do katerega koli priključka ali priklopne postaje, kamor ga priključite naslednjič.

#### Ko so nekatere aplikacije prikazane prevelike

Aplikacije GTK in X11 si delijo eno merilo za vse zaslone. Omarchy nastavi `GDK_SCALE` iz najnižjega merila priključenega monitorja, zaokroženega na celo število, še preden odprete zaslonsko ploščo. Na dveh različnih zaslonih so lahko te aplikacije na gostejšem videti nekoliko majhne.

Če je samodejno merilo za vaš zaslon napačno, izberite merilo na plošči in znova zaženite aplikacije, ki so videti napačne. Če aplikacije, odprte iz zaganjalnika, še vedno uporabljajo prejšnje merilo, se odjavite in znova prijavite. `GDK_SCALE` lahko nastavite tudi z vrstico, kot je `hl.env("GDK_SCALE", "1")`, v `~/.config/hypr/monitors.lua`. Merilo, shranjeno na plošči za priključen monitor, ima prednost.

### Povečanje ali pomanjšanje besedila

Skaliranje monitorja spremeni velikost vsega. Če želite samo večje ali manjše _besedilo_, uporabite drsnik za velikost besedila na zaslonski plošči ali ukaz za njim:

```
omarchy display text size 14
```

Ta sprejme velikost v pikslih med 9 in 20 ter skupaj premakne lupino Omarchy, aplikacije GTK in vaš terminal, tako da celotno namizje ostane v sorazmerju. Zaženite ga brez argumenta, da vidite, kje ste, in `omarchy display text size reset`, da se vrnete na privzeto. Foot je edini zaostalec: svoje konfiguracije ne more znova naložiti, zato terminali, ki se izvajajo, ohranijo staro velikost, dokler ne odprete novega.

### Nadzor svetlosti

Svetlost monitorja nadzirate z namenskima funkcijskima tipkama za povečanje in zmanjšanje svetlosti. Med pritiskanjem držite `Shift`, da greste na največjo ali najmanjšo svetlost. Tipke nadzirajo zaslon, na katerem ste osredotočeni, tako da se zunanji monitorji prilagodijo na enak način kot zaslon prenosnika, bodisi prek osvetlitve ozadja jedra, ki jo monitor razkrije, bodisi prek DDC/CI (standard za nadzor monitorja prek njegovega kabla).

### Razširitev in zrcaljenje zaslonov prenosnika

Ko na prenosnik priključite zunanji zaslon, se zaslon samodejno razširi. To lahko namesto tega spremenite v zrcaljenje z _Extend_ | _Mirror_ na zaslonski plošči, _Trigger > Hardware_ v meniju Omarchy ali `Super + Ctrl + Alt + Delete`. To je še posebej koristno, če je ta zunanji zaslon projektor in želite med delom nekaj pokazati.

Ko razširjate, zapiranje pokrova prenosnika samodejno izklopi notranji zaslon, odpiranje pokrova pa ga znova vklopi. To lahko nadzirate tudi ročno z _Trigger > Hardware_ v meniju Omarchy ali `Super + Ctrl + Delete`.

Kaj zapiranje pokrova naredi, je odvisno od napajanja in zaslonov:

| Situacija | Zapiranje pokrova |
| --- | --- |
| Priključen na napajanje, priključen zunanji zaslon | Prenosnik ostane buden, tudi če se zunanji zaslon za kratek čas odklopi |
| Priključen na napajanje, brez zunanjega zaslona | Prenosnik se zaklene, a ne zaspi |
| Na baterijo | Prenosnik se kot običajno preklopi v stanje pripravljenosti |

### Razporejanje več zaslonov

Zaslonska plošča izriše vaše zaslone tam, kjer sedijo: enega povlecite ob stran drugega, da ga premaknete tja, in postavitev se shrani skupaj z drugimi nastavitvami vsakega monitorja.

Za vse, česar plošča ne pokriva, dodajte vnose `hl.monitor` v `~/.config/hypr/monitors.lua`. Datoteka je dobavljena s komentiranimi primeri za to, da monitor ostane izklopljen, za načine, ki jih plošča ne ponuja, za 10-bitno barvo in za spremenljivo hitrost osveževanja, ostalo pa ima [dokumentacija o monitorjih za Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/). Oglejte si lahko tudi [Hyprmon](https://github.com/erans/hyprmon/), če želite TUI, ki vam pomaga pri postavljanju več zaslonov.

Omarchy nikoli ne ureja `monitors.lua` in izbire na plošči imajo prednost pred vsakim pravilom za isti monitor v njej. Če bi raje monitorje v celoti nastavili v tej datoteki, vanjo dodajte `omarchy_monitor_panel_settings = false` in spremembe na plošči bodo trajale samo do ponovnega nalaganja Hyprlanda.

### Premikanje med zasloni

Smerne tipke delujejo med monitorji, ki si v vaši postavitvi delijo rob. Zasloni, ki se dotikajo samo v kotu ali imajo med seboj vrzel, niso sosedje, zato za premik med njimi uporabite `Ctrl + Alt + Tab`.

| Bližnjica | Med monitorji |
| --- | --- |
| `Super + Arrow` | Premakne fokus na monitor na tisti strani, ko v tisti smeri ni več nobenega okna |
| `Super + Shift + Arrow` | Zamenja z oknom na monitorju na tisti strani |
| `Super + Alt + Arrow` | Premakne okno v skupino na monitorju na tisti strani |
| `Super + Shift + Ctrl + Arrow` | Premakne okno na monitor na tisti strani, na delovni prostor, ki ga prikazuje |
| `Super + Shift + Alt + Arrow` | Premakne delovni prostor na monitor na tisti strani in obdrži njegovo številko, če je prosta |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Premakne fokus na naslednji ali prejšnji monitor, ne glede na postavitev |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Ostanejo na monitorju, na katerem ste |

### Delovni prostori na vsakem monitorju

Vsak monitor ima svojih delovnih prostorov od 1 do 10, tako da `Super + 1` vedno pomeni prvi delovni prostor monitorja, na katerem ste.

Preostanek tega potrebujete samo, če pišete [pravila za delovne prostore](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) za Hyprland ali pravila za okna za določen monitor. Hyprland v ozadju še vedno številči delovne prostore med vsemi monitorji: zaslon vašega prenosnika (ali prvi monitor) dobi 1–10, naslednji monitor 11–20 in tako naprej, vsak monitor pa ob vsakem priklopu obdrži svoj blok. Te številke uporabite v svojih pravilih, tako da je delovni prostor 12 drugi delovni prostor vašega drugega monitorja. `~/.local/state/omarchy/monitors/workspaces` navaja, kateri blok ima vsak monitor.

### Zasłoni Apple

Če uporabljate zaslon Apple, običajne tipke za svetlost na tipkovnici samodejno delujejo tudi, ko ste osredotočeni nanj. To se naredi prek osvetlitve ozadja jedra, kadar zaslon eno razkrije, sicer pa prek ukaza `asdcontrol`.

Na napravah Intel se na zaslone Apple povežite z običajnim kablom Thunderbolt. Na drugih napravah brez Thunderbolta boste za delovanje običajno morali uporabiti [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N). Ta kabel poskrbi tudi za to, da zvočniki in spletna kamera zaslona Studio Display delujejo zanesljivo.

Če uporabljate zaslon Apple 6K XDR, boste v izpisu `hyprctl monitors` morda videli navidezni zaslon. To lahko izklopite z nečim, kot je `hl.monitor({ output = "DP-2", disabled = true })`, v `~/.config/hypr/monitors.lua`.

### Kateri monitor kupiti

Omarchy je najboljši na zaslonu razreda retina, ki podpira 2x. To potrebujete za tiste lepe, ostre programerske pisave in za to so optimizirani skoraj vsi novi vrhunski prenosniki z zasloni visoke ločljivosti. Na namizju to pomeni 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) ali 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
