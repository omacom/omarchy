# Monitori

Gandrīz viss par jūsu ekrāniem tiek iestatīts vienā vietā: displeja panelī augšējā joslā, ko atverat, noklikšķinot uz displeja ikonas vai nospiežot `Super + Ctrl + D`. Tas iestata katra monitora mērogu, spilgtumu, izšķirtspēju, atsvaidzes intensitāti, rotāciju un pozīciju, kā arī teksta lielumu visai darbvirsmai. Šajā nodaļā apskatīts panelis, ar to saistītie karstie taustiņi un konfigurācijas fails dažām lietām, līdz kurām panelis netiek.

![Displeja panelis ar teksta lieluma slīdni, mēroga pogām no 1x līdz 4x un divu monitoru izkārtojumu](images/monitors-display-panel.webp)

### Mērogošana

Mērogs ir tas, cik liels viss tiek zīmēts. Omarchy ļauj Hyprland izvēlēties mērogu katram monitoram, tāpēc zemāka blīvuma displejs netiek spiests uz 2x. Ja izvēle nav pēc jūsu gaumes, teiksim, 27" vai 32" 4K gadījumā, mainiet to:

- Izvēlieties mērogu displeja panelī (`Super + Ctrl + D`) vai
- Pārslēdzieties starp galvenajiem (1x, 1.25x, 1.6x, 2x, 3x, 4x) ar `Super + /`, lai ietu augstāk, un `Super + Alt + /`, lai ietu zemāk.

Jebkurā gadījumā izmaiņas attiecas tikai uz monitoru, uz kura esat fokusējies, tāpēc klēpjdatora ekrānam un ārējam displejam katram var būt savs mērogs.

Jūsu izvēles panelī tiek saglabātas katram fiziskajam monitoram failā `~/.local/state/omarchy/monitors/settings`, tāpēc tās saglabājas pēc pārstartēšanas un seko monitoram uz jebkuru portu vai doku, kurā tas nākamreiz tiek pievienots.

#### Kad dažas lietotnes iznāk pārāk lielas

GTK un X11 lietotnes ir izņēmums attiecībā uz katra monitora mērogošanu. Tām visiem ekrāniem ir viens kopīgs mērogs, ko iestata vides mainīgais ar nosaukumu `GDK_SCALE`, un tās sākumā tiek zīmētas 2x displejam, līdz jūs panelī izvēlaties mērogu. Tāpēc 1080p vai 1440p displejā tās var iznākt pārāk lielas.

Risinājums ir panelī tam monitoram izvēlēties 1x, pēc tam aizvērt un no jauna atvērt pārāk lielās lietotnes, jo izmaiņas sasniedz tikai lietotnes, kas palaistas pēc tām. (Visus logus varat aizvērt uzreiz ar `Ctrl + Alt + Del`!)

Kad esat izvēlējies mērogu, `GDK_SCALE` seko monitoram ar zemāko mērogu, tāpēc ar diviem dažādiem ekrāniem šīs lietotnes uz blīvākā ekrāna iznāk nedaudz par mazu, nevis pārāk lielas uz otra.

### Teksta padarīšana lielāku vai mazāku

Monitora mērogošana maina visa lielumu. Ja vēlaties tikai lielāku vai mazāku _tekstu_, izmantojiet teksta lieluma slīdni displeja panelī vai komandu aiz tā:

```
omarchy display text size 14
```

Tā pieņem pikseļu lielumu no 9 līdz 20 un pārvieto Omarchy apvalku, GTK lietotnes un jūsu termināli kopā, tāpēc visa darbvirsma saglabā proporcijas. Palaidiet to bez argumenta, lai redzētu, kur atrodaties, un `omarchy display text size reset`, lai atgrieztos pie noklusējuma. Foot ir vienīgais atpalicējs: tam nav veida, kā pārlādēt savu konfigurāciju, tāpēc jau darbojošies termināļi saglabā veco lielumu, līdz atverat jaunu.

### Spilgtuma kontrole

Monitora spilgtumu kontrolē ar īpašajiem funkciju taustiņiem spilgtuma palielināšanai/samazināšanai. Turiet `Shift`, tos spiežot, lai ietu uz maksimālo vai minimālo spilgtumu. Taustiņi kontrolē displeju, uz kura esat fokusējies, tāpēc ārējie monitori, kas runā DDC/CI (standarts monitora kontrolei pa tā kabeli), tiek regulēti tāpat kā klēpjdatora ekrāns.

### Klēpjdatora displeju paplašināšana un spoguļošana

Kad klēpjdatoram pievienojat ārēju ekrānu, displejs tiek automātiski paplašināts. To varat mainīt uz spoguļošanu ar _Extend_ | _Mirror_ displeja panelī, _Trigger > Hardware_ Omarchy izvēlnē vai `Super + Ctrl + Alt + Delete`. Tas ir īpaši noderīgi, ja tas ārējais ekrāns ir projektors un vēlaties kaut ko parādīt, kamēr strādājat.

Kad paplašināt, klēpjdatora vāka aizvēršana automātiski izslēdz iekšējo ekrānu, un vāka atvēršana to atkal ieslēdz. To varat kontrolēt arī manuāli, izmantojot _Trigger > Hardware_ Omarchy izvēlnē vai `Super + Ctrl + Delete`.

Ko vāka aizvēršana dara, ir atkarīgs no barošanas un ekrāniem:

| Situācija | Vāka aizvēršana |
| --- | --- |
| Pieslēgts pie barošanas, pievienots ārējais ekrāns | Klēpjdators paliek nomodā, pat ja ārējais ekrāns uz brīdi atvienojas |
| Pieslēgts pie barošanas, nav ārējā ekrāna | Klēpjdators bloķējas, bet neaizmieg |
| Uz akumulatora | Klēpjdators aizmieg kā parasti |

### Vairāku ekrānu sakārtošana

Displeja panelis zīmē jūsu ekrānus tur, kur tie atrodas: velciet vienu pret otra malu, lai to pārvietotu tur, un sakārtojums tiek saglabāts kopā ar katra monitora pārējiem iestatījumiem.

Visam, ko panelis neaptver, pievienojiet `hl.monitor` ierakstus failā `~/.config/hypr/monitors.lua`. Fails tiek piegādāts ar komentētiem piemēriem monitora izslēgšanai, režīmiem, ko panelis nepiedāvā, 10 bitu krāsai un mainīgai atsvaidzes intensitātei, un [Hyprland monitoru dokumentācijā](https://wiki.hypr.land/Configuring/Basics/Monitors/) ir pārējais. Varat arī apskatīt [Hyprmon](https://github.com/erans/hyprmon/), ja vēlaties TUI, kas palīdz jums pozicionēt vairākus ekrānus.

Omarchy nekad nerediģē `monitors.lua`, un panelī veiktajām izvēlēm ir priekšroka pār jebkuru noteikumu tam pašam monitoram tajā. Ja drīzāk vēlaties monitorus iestatīt pilnībā tajā failā, pievienojiet tam `omarchy_monitor_panel_settings = false`, un paneļa izmaiņas būs spēkā tikai līdz brīdim, kad Hyprland pārlādējas.

### Pārvietošanās starp ekrāniem

Bulttaustiņi darbojas starp monitoriem, kuriem jūsu izkārtojumā ir kopīga mala. Ekrāni, kas pieskaras tikai stūrī vai starp kuriem ir atstarpe, nav kaimiņi, tāpēc, lai tiktu starp tiem, izmantojiet `Ctrl + Alt + Tab`.

| Karstais taustiņš | Starp monitoriem |
| --- | --- |
| `Super + Arrow` | Pārvieto fokusu uz monitoru tajā pusē, kad tajā virzienā vairs nav loga |
| `Super + Shift + Arrow` | Apmainās ar logu monitorā tajā pusē |
| `Super + Alt + Arrow` | Pārvieto logu grupā monitorā tajā pusē |
| `Super + Shift + Ctrl + Arrow` | Pārvieto logu uz monitoru tajā pusē, uz darbvietu, ko tas rāda |
| `Super + Shift + Alt + Arrow` | Pārvieto darbvietu uz monitoru tajā pusē, saglabājot tās numuru, ja tas ir brīvs |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Pārvieto fokusu uz nākamo vai iepriekšējo monitoru neatkarīgi no izkārtojuma |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Paliek monitorā, kurā atrodaties |

### Darbvietas katrā monitorā

Katram monitoram ir savas darbvietas no 1 līdz 10, tāpēc `Super + 1` vienmēr nozīmē monitora, kurā atrodaties, pirmo darbvietu.

Pārējais jums vajadzīgs tikai tad, ja rakstāt Hyprland [darbvietu noteikumus](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) vai logu noteikumus konkrētam monitoram. Aizkulisēs Hyprland joprojām numurē darbvietas visos monitoros: jūsu klēpjdatora ekrāns (vai pirmais monitors) saņem 1–10, nākamais monitors 11–20 utt., un katrs monitors saglabā savu bloku katru reizi, kad to pievienojat. Izmantojiet šos numurus savos noteikumos, tāpēc darbvieta 12 ir jūsu otrā monitora otrā darbvieta. `~/.local/state/omarchy/monitors/workspaces` uzskaita, kurš bloks ir katram monitoram.

### Apple displeji

Ja izmantojat Apple displeju, parastie tastatūras spilgtuma taustiņi arī darbojas automātiski, kad esat uz tā fokusējies. Tas tiek darīts ar `asdcontrol` komandu.

Intel datoros pievienojieties Apple displejiem, izmantojot parastu Thunderbolt kabeli. Citos datoros bez Thunderbolt parasti būs jāizmanto [DP + USB-A -> USB-C kabelis](https://www.amazon.com/dp/B0BNX7MS6N), lai tas darbotos. Tas kabelis ir arī tas, kas nodrošina, ka Studio Display skaļruņi un tīmekļa kamera darbojas uzticami.

Ja izmantojat Apple 6K XDR displeju, savā `hyprctl monitors` sarakstā varat redzēt fantoma ekrānu. To varat izslēgt ar kaut ko līdzīgu `hl.monitor({ output = "DP-2", disabled = true })` failā `~/.config/hypr/monitors.lua`.

### Kuru monitoru pirkt

Omarchy vislabāk darbojas uz 2x spējīga retina klases displeja. Tas ir tas, kas jums vajadzīgs, lai iegūtu tos skaistos, asus programmētāju fontus, un tas ir tas, kam ir optimizēti gandrīz visi jaunie premium klēpjdatori ar augstas izšķirtspējas ekrāniem. Uz galddatora tas nozīmē 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) vai 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
