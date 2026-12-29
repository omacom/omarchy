# Monitori

Gandrīz viss, kas attiecas uz jūsu ekrāniem, tiek iestatīts vienuviet: displeja panelī augšējā joslā, ko atverat, noklikšķinot uz displeja ikonas vai nospiežot `Super + Ctrl + D`. Tas iestata katra monitora mērogu, spilgtumu, izšķirtspēju, atsvaidzes ātrumu, pagriešanu un pozīciju, kā arī teksta lielumu visai darbvirsmai. Šajā nodaļā aprakstīts panelis, tam atbilstošie karstie taustiņi un konfigurācijas fails tām nedaudzajām lietām, kuras panelis nesasniedz.

![Displeja panelis ar teksta lieluma slīdni, mēroga pogām no 1x līdz 4x un divu monitoru izkārtojumu](images/monitors-display-panel.webp)

### Mērogošana

Mērogs nosaka, cik liels viss tiek uzzīmēts. Omarchy ļauj Hyprland izvēlēties mērogu katram monitoram, tāpēc displejs ar zemāku blīvumu netiek piespiests uz 2x. Ja izvēle nav pēc jūsu gaumes, teiksim, 27" vai 32" 4K monitorā, mainiet to:

- Izvēlieties mērogu displeja panelī (`Super + Ctrl + D`) vai
- Pārslēdzieties starp galvenajiem mērogiem (1x, 1.25x, 1.5x, 2x, 3x, 4x) ar `Super + /`, lai palielinātu, un `Super + Alt + /`, lai samazinātu.

Jebkurā gadījumā izmaiņas attiecas tikai uz monitoru, uz kura esat fokusējies, tāpēc klēpjdatora ekrānam un ārējam displejam katram var būt savs mērogs.

Jūsu izvēles panelī tiek saglabātas katram fiziskajam monitoram failā `~/.local/state/omarchy/monitors/settings`, tāpēc tās saglabājas pēc pārstartēšanas un seko monitoram uz jebkuru portu vai doku, kuram tas nākamreiz tiks pievienots.

#### Kad dažas lietotnes iznāk pārāk lielas

GTK un X11 lietotnes ir izņēmums attiecībā uz mērogošanu katram monitoram. Tām visiem ekrāniem ir kopīgs viens mērogs, ko nosaka vides mainīgais ar nosaukumu `GDK_SCALE`, un tās sākumā tiek zīmētas 2x displejam, līdz jūs displeja panelī izvēlaties mērogu. Tāpēc 1080p vai 1440p displejā tās var iznākt pārāk lielas.

Risinājums ir panelī šim monitoram izvēlēties 1x, pēc tam aizvērt un no jauna atvērt pārāk lielās lietotnes, jo izmaiņas sasniedz tikai pēc tam palaistās lietotnes. (Visus logus varat aizvērt uzreiz ar `Ctrl + Alt + Del`!)

Kad esat izvēlējies mērogu, `GDK_SCALE` seko monitoram ar mazāko mērogu, tāpēc ar diviem dažādiem ekrāniem šīs lietotnes uz blīvākā ekrāna iznāks mazliet par mazu, nevis pārāk lielas uz otra.

### Teksta palielināšana vai samazināšana

Monitora mērogošana maina visa lielumu. Ja vēlaties tikai lielāku vai mazāku _tekstu_, izmantojiet teksta lieluma slīdni displeja panelī vai komandu, kas aiz tā stāv:

```
omarchy display text size 14
```

Tā pieņem pikseļu lielumu no 9 līdz 20 un kopā maina Omarchy čaulu, GTK lietotnes un jūsu termināli, tāpēc visa darbvirsma saglabā proporcijas. Palaidiet to bez argumenta, lai redzētu pašreizējo vērtību, un `omarchy display text size reset`, lai atgrieztos pie noklusējuma. Foot ir vienīgais atpalicējs: tam nav veida, kā pārlādēt savu konfigurāciju, tāpēc jau palaistie termināļi saglabā veco lielumu, līdz atverat jaunu.

### Spilgtuma regulēšana

Monitora spilgtumu regulē ar tam paredzētajiem funkciju taustiņiem spilgtuma palielināšanai/samazināšanai. Turiet nospiestu `Shift`, kamēr tos spiežat, lai pārietu uz maksimālo vai minimālo spilgtumu. Taustiņi vada displeju, uz kura esat fokusējies, tāpēc ārējie monitori tiek regulēti tāpat kā klēpjdatora ekrāns — vai nu ar kodola aizmugurējo apgaismojumu, ko monitors nodrošina, vai ar DDC/CI (standarts monitora vadībai pa tā kabeli).

### Klēpjdatora displeju paplašināšana un spoguļošana

Kad klēpjdatoram pievienojat ārēju ekrānu, displejs tiek automātiski paplašināts. To varat mainīt uz spoguļošanu ar _Paplašināt_ | _Spoguļot_ displeja panelī, _Trigeris > Aparatūra_ Omarchy izvēlnē vai `Super + Ctrl + Alt + Delete`. Tas ir īpaši noderīgi, ja ārējais ekrāns ir projektors un vēlaties kaut ko parādīt, kamēr strādājat.

Kad paplašināt, klēpjdatora vāka aizvēršana automātiski izslēdz iekšējo ekrānu, un vāka atvēršana to atkal ieslēdz. To varat vadīt arī manuāli, izmantojot _Trigeris > Aparatūra_ Omarchy izvēlnē vai `Super + Ctrl + Delete`.

Tas, ko izdara vāka aizvēršana, ir atkarīgs no barošanas un ekrāniem:

| Situācija | Vāka aizvēršana |
| --- | --- |
| Pievienots barošanai, pievienots ārējais ekrāns | Klēpjdators paliek nomodā, pat ja ārējais ekrāns īslaicīgi atvienojas |
| Pievienots barošanai, nav ārējā ekrāna | Klēpjdators tiek bloķēts, bet neiemieg |
| Uz akumulatora | Klēpjdators kā parasti pāriet miega režīmā |

### Vairāku ekrānu izkārtošana

Displeja panelis zīmē jūsu ekrānus tur, kur tie atrodas: velciet vienu pie otra sāniem, lai to tur pārvietotu, un izkārtojums tiek saglabāts kopā ar katra monitora pārējiem iestatījumiem.

Visam, ko panelis neaptver, pievienojiet `hl.monitor` ierakstus failam `~/.config/hypr/monitors.lua`. Failā ir iekļauti komentēti piemēri monitora izslēgšanai, režīmiem, ko panelis nepiedāvā, 10 bitu krāsām un mainīgai atsvaidzes intensitātei, un [Hyprland monitoru dokumentācijā](https://wiki.hypr.land/Configuring/Basics/Monitors/) ir pārējais. Varat arī apskatīt [Hyprmon](https://github.com/erans/hyprmon/), ja vēlaties TUI, kas palīdz pozicionēt vairākus ekrānus.

Omarchy nekad nerediģē `monitors.lua`, un panelī izdarītajām izvēlēm ir priekšroka pār jebkuru noteikumu par to pašu monitoru šajā failā. Ja dodat priekšroku monitorus pilnībā iestatīt šajā failā, pievienojiet tam `omarchy_monitor_panel_settings = false`, un paneļa izmaiņas saglabāsies tikai līdz brīdim, kad Hyprland pārlādējas.

### Pārvietošanās starp ekrāniem

Bulttaustiņi darbojas starp monitoriem, kuriem jūsu izkārtojumā ir kopīga mala. Ekrāni, kas saskaras tikai stūrī vai starp kuriem ir atstarpe, nav kaimiņi, tāpēc, lai starp tiem pārvietotos, izmantojiet `Ctrl + Alt + Tab`.

| Karstais taustiņš | Starp monitoriem |
| --- | --- |
| `Super + Arrow` | Pārvieto fokusu uz monitoru tajā pusē, kad šajā virzienā vairs nav neviena loga |
| `Super + Shift + Arrow` | Apmainās vietām ar logu uz monitora tajā pusē |
| `Super + Alt + Arrow` | Pārvieto logu grupā uz monitora tajā pusē |
| `Super + Shift + Ctrl + Arrow` | Pārvieto logu uz monitoru tajā pusē, uz darbvietu, ko tas rāda |
| `Super + Shift + Alt + Arrow` | Pārvieto darbvietu uz monitoru tajā pusē, saglabājot tās numuru, ja tas ir brīvs |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Pārvieto fokusu uz nākamo vai iepriekšējo monitoru neatkarīgi no izkārtojuma |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Paliek uz monitora, uz kura atrodaties |

### Darbvietas katrā monitorā

Katram monitoram ir savas darbvietas no 1 līdz 10, tāpēc `Super + 1` vienmēr nozīmē monitora, uz kura atrodaties, pirmo darbvietu.

Pārējais šajā sadaļā jums vajadzīgs tikai tad, ja rakstāt Hyprland [darbvietu noteikumus](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) vai logu noteikumus konkrētam monitoram. Aizkulisēs Hyprland joprojām numurē darbvietas visos monitoros: jūsu klēpjdatora ekrāns (vai pirmais monitors) saņem 1–10, nākamais monitors 11–20 un tā tālāk, un katrs monitors saglabā savu bloku katru reizi, kad to pievienojat. Izmantojiet šos numurus savos noteikumos, tāpēc 12. darbvieta ir jūsu otrā monitora otrā darbvieta. `~/.local/state/omarchy/monitors/workspaces` uzskaita, kurš bloks ir katram monitoram.

### Apple displeji

Ja izmantojat Apple displeju, parastie tastatūras spilgtuma taustiņi arī darbojas automātiski, kad esat uz tā fokusējies. Tas notiek ar kodola aizmugurējo apgaismojumu, kad displejs tādu nodrošina, un citādi ar `asdcontrol` komandu.

Intel datoros Apple displejiem pievienojieties ar parastu Thunderbolt kabeli. Citos datoros bez Thunderbolt parasti nāksies izmantot [DP + USB-A -> USB-C kabeli](https://www.amazon.com/dp/B0BNX7MS6N), lai tas darbotos. Šis kabelis arī nodrošina, ka Studio Display skaļruņi un tīmekļa kamera darbojas uzticami.

Ja izmantojat Apple 6K XDR displeju, savā `hyprctl monitors` sarakstā varat redzēt fantoma ekrānu. To varat izslēgt ar kaut ko līdzīgu `hl.monitor({ output = "DP-2", disabled = true })` failā `~/.config/hypr/monitors.lua`.

### Kuru monitoru pirkt

Omarchy vislabāk darbojas retina klases displejā ar 2x atbalstu. Tas ir tas, kas jums vajadzīgs, lai iegūtu tos jaukos, asus programmētāju fontus, un tieši tam ir optimizēti gandrīz visi jaunie premium klases klēpjdatori ar augstas izšķirtspējas ekrāniem. Darbvirsmā tas nozīmē 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) vai 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
