# Monitori

Gandrīz visu par jūsu ekrāniem iestata vienā vietā: displeja panelī augšējā joslā, ko atverat, noklikšķinot uz displeja ikonas vai nospiežot `Super + Ctrl + D`. Tajā iestata katra monitora mērogu, spilgtumu, izšķirtspēju, atsvaidzes intensitāti, pagriešanu un novietojumu, kā arī teksta izmēru visai darbvirsmai. Šajā nodaļā aprakstīts panelis, ar to saistītie karstie taustiņi un konfigurācijas fails tām nedaudzajām lietām, ko panelis neaptver.

![Displeja panelis ar teksta izmēra slīdni, mēroga pogām no 1x līdz 4x un divu monitoru izkārtojumu](images/monitors-display-panel.webp)

### Mērogošana

Mērogs nosaka, cik liels viss tiek zīmēts. Omarchy ļauj Hyprland izvēlēties mērogu katram monitoram, tāpēc zemāka blīvuma displejam netiek uzspiests 2x. Ja izvēle nav pēc jūsu gaumes, teiksim, 27" vai 32" 4K gadījumā, mainiet to:

- Izvēlieties mērogu displeja panelī (`Super + Ctrl + D`) vai
- Pārslēdzieties starp galvenajiem (1x, 1.25x, 1.5x, 2x, 3x, 4x) ar `Super + /`, lai palielinātu, un `Super + Alt + /`, lai samazinātu.

Jebkurā gadījumā izmaiņas attiecas tikai uz monitoru, uz kura esat fokusējies, tāpēc klēpjdatora ekrānam un ārējam displejam katram var būt savs mērogs.

Jūsu izvēles panelī tiek saglabātas katram fiziskajam monitoram failā `~/.local/state/omarchy/monitors/settings`, tāpēc tās saglabājas pēc pārstartēšanas un seko monitoram uz jebkuru portu vai doku, kurā to pievienosiet nākamreiz.

#### Kad dažas lietotnes iznāk pārāk lielas

GTK un X11 lietotnēm visiem ekrāniem ir viens kopīgs mērogs. Omarchy iestata `GDK_SCALE` pēc zemākā pievienotā monitora mēroga, noapaļotu līdz veselam skaitlim, vēl pirms atverat displeja paneli. Uz diviem atšķirīgiem ekrāniem šīs lietotnes uz blīvākā var izskatīties nedaudz par mazu.

Ja jūsu displejam automātiskais mērogs ir nepareizs, izvēlieties mērogu panelī un restartējiet lietotnes, kas izskatās nepareizi. Ja no palaidēja atvērtās lietotnes joprojām izmanto iepriekšējo mērogu, izrakstieties un pierakstieties atpakaļ. Varat arī iestatīt `GDK_SCALE` ar rindiņu, piemēram, `hl.env("GDK_SCALE", "1")` failā `~/.config/hypr/monitors.lua`. Panelī saglabātam mērogam pievienotam monitoram ir priekšroka.

### Teksta palielināšana vai samazināšana

Monitora mērogošana maina visa izmēru. Ja vēlaties tikai lielāku vai mazāku _tekstu_, izmantojiet teksta izmēra slīdni displeja panelī vai komandu, kas aiz tā stāv:

```
omarchy display text size 14
```

Tā pieņem pikseļu izmēru no 9 līdz 20 un vienlaikus maina Omarchy čaulu, GTK lietotnes un jūsu termināli, tāpēc visa darbvirsma saglabā proporcijas. Palaidiet to bez argumenta, lai redzētu, kāda vērtība jums pašlaik ir, un `omarchy display text size reset`, lai atgrieztos pie noklusējuma. Foot ir vienīgais atpalicējs: tam nav veida, kā pārlādēt savu konfigurāciju, tāpēc jau palaistie termināļi saglabā veco izmēru, līdz atverat jaunu.

### Spilgtuma regulēšana

Monitora spilgtumu regulē ar īpašajiem funkciju taustiņiem spilgtuma palielināšanai un samazināšanai. Turiet `Shift`, kamēr tos spiežat, lai pārietu uz maksimālo vai minimālo spilgtumu. Taustiņi regulē displeju, uz kura esat fokusējies, tāpēc ārējos monitorus regulē tāpat kā klēpjdatora ekrānu — vai nu caur kodola fona apgaismojumu, ko monitors nodrošina, vai caur DDC/CI (standartu monitora regulēšanai caur tā kabeli).

### Klēpjdatora displeju paplašināšana un spoguļošana

Kad klēpjdatoram pievienojat ārēju ekrānu, displejs tiek automātiski paplašināts. Tā vietā to varat mainīt uz spoguļošanu ar _Extend_ | _Mirror_ displeja panelī, _Trigger > Hardware_ Omarchy izvēlnē vai `Super + Ctrl + Alt + Delete`. Tas ir īpaši noderīgi, ja ārējais ekrāns ir projektors un vēlaties kaut ko parādīt, kamēr strādājat.

Kad paplašināt, klēpjdatora vāka aizvēršana automātiski izslēdz iekšējo ekrānu, un vāka atvēršana to ieslēdz atpakaļ. To varat regulēt arī manuāli, izmantojot _Trigger > Hardware_ Omarchy izvēlnē vai `Super + Ctrl + Delete`.

Tas, ko izdara vāka aizvēršana, ir atkarīgs no barošanas un ekrāniem:

| Situācija | Vāka aizvēršana |
| --- | --- |
| Pieslēgts pie strāvas, pievienots ārējais ekrāns | Klēpjdators paliek nomodā, pat ja ārējais ekrāns uz īsu brīdi atvienojas |
| Pieslēgts pie strāvas, nav ārējā ekrāna | Klēpjdators bloķējas, bet neguļ |
| Uz akumulatora | Klēpjdators kā parasti tiek apturēts |

### Vairāku ekrānu sakārtošana

Displeja panelis zīmē jūsu ekrānus tur, kur tie atrodas: velciet vienu pret otra sānu, lai pārvietotu to tur, un izkārtojums tiek saglabāts kopā ar katra monitora pārējiem iestatījumiem.

Visam, ko panelis neaptver, pievienojiet `hl.monitor` ierakstus failam `~/.config/hypr/monitors.lua`. Fails nāk ar komentētiem piemēriem monitora izslēgšanai, režīmiem, ko panelis nepiedāvā, 10 bitu krāsām un mainīgai atsvaidzes intensitātei, un [Hyprland monitoru dokumentācijā](https://wiki.hypr.land/Configuring/Basics/Monitors/) ir pārējais. Varat arī apskatīt [Hyprmon](https://github.com/erans/hyprmon/), ja vēlaties TUI, kas palīdzēs ar vairāku ekrānu novietošanu.

Omarchy nekad nerediģē `monitors.lua`, un panelī izdarītajām izvēlēm ir priekšroka pār jebkuru noteikumu tam pašam monitoram tajā. Ja drīzāk vēlaties monitorus iestatīt tikai šajā failā, pievienojiet tam `omarchy_monitor_panel_settings = false`, un paneļa izmaiņas būs spēkā tikai līdz Hyprland pārlādei.

### Pārvietošanās starp ekrāniem

Bulttaustiņi darbojas starp monitoriem, kam jūsu izkārtojumā ir kopīga mala. Ekrāni, kas saskaras tikai stūrī vai starp kuriem ir atstarpe, nav kaimiņi, tāpēc, lai tiktu starp tiem, izmantojiet `Ctrl + Alt + Tab`.

| Karstais taustiņš | Starp monitoriem |
| --- | --- |
| `Super + Arrow` | Pārvieto fokusu uz monitoru tajā pusē, kad tajā virzienā vairs nav neviena loga |
| `Super + Shift + Arrow` | Apmainās ar logu uz monitora tajā pusē |
| `Super + Alt + Arrow` | Pārvieto logu grupā uz monitora tajā pusē |
| `Super + Shift + Ctrl + Arrow` | Pārvieto logu uz monitoru tajā pusē, uz darbvietu, ko tas rāda |
| `Super + Shift + Alt + Arrow` | Pārvieto darbvietu uz monitoru tajā pusē, saglabājot tās numuru, ja tas ir brīvs |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Pārvieto fokusu uz nākamo vai iepriekšējo monitoru neatkarīgi no izkārtojuma |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Paliek uz monitora, uz kura esat |

### Darbvietas katrā monitorā

Katram monitoram ir savas darbvietas no 1 līdz 10, tāpēc `Super + 1` vienmēr nozīmē monitora, uz kura esat, pirmo darbvietu.

Pārējais jums vajadzīgs tikai tad, ja rakstāt Hyprland [darbvietu noteikumus](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) vai logu noteikumus konkrētam monitoram. Aizkulisēs Hyprland joprojām numurē darbvietas pāri visiem monitoriem: jūsu klēpjdatora ekrāns (vai pirmais monitors) iegūst 1–10, nākamais monitors 11–20 un tā tālāk, un katrs monitors saglabā savu bloku katru reizi, kad to pievienojat. Izmantojiet šos numurus savos noteikumos, tāpēc darbvieta 12 ir jūsu otrā monitora otrā darbvieta. `~/.local/state/omarchy/monitors/workspaces` uzskaita, kurš bloks ir katram monitoram.

### Apple displeji

Ja izmantojat Apple displeju, parastie tastatūras spilgtuma taustiņi arī darbojas automātiski, kad esat uz tā fokusējies. Tas tiek darīts caur kodola fona apgaismojumu, kad displejs tādu nodrošina, un caur `asdcontrol` komandu citos gadījumos.

Intel datoros pievienojieties Apple displejiem ar parastu Thunderbolt kabeli. Citos datoros bez Thunderbolt jums parasti nāksies izmantot [DP + USB-A -> USB-C kabeli](https://www.amazon.com/dp/B0BNX7MS6N), lai tas darbotos. Šis kabelis ir arī tas, kas nodrošina, ka Studio Display skaļruņi un tīmekļa kamera darbojas uzticami.

Ja izmantojat Apple 6K XDR displeju, savā `hyprctl monitors` sarakstā varat redzēt fantoma ekrānu. To varat izslēgt ar kaut ko līdzīgu `hl.monitor({ output = "DP-2", disabled = true })` failā `~/.config/hypr/monitors.lua`.

### Kuru monitoru pirkt

Omarchy vislabāk darbojas uz 2x spējīga retina klases displeja. Tas ir tas, kas vajadzīgs, lai iegūtu tos skaistos, asus programmētāju fontus, un tam ir optimizēti gandrīz visi jaunie premium klēpjdatori ar augstas izšķirtspējas ekrāniem. Uz galddatora tas nozīmē 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) vai 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
