# Monitori

Gandrīz viss par jūsu ekrāniem tiek iestatīts vienuviet: displeja panelī augšējā joslā, ko atverat, noklikšķinot uz displeja ikonas vai nospiežot `Super + Ctrl + D`. Tas katram monitoram iestata mērogu, spilgtumu, izšķirtspēju, atsvaidzes intensitāti, pagriešanu un pozīciju, kā arī teksta izmēru visai darbvirsmai. Šajā nodaļā ir aprakstīts panelis, ar to saistītie karstie taustiņi un konfigurācijas fails tām nedaudzajām lietām, līdz kurām panelis netiek.

![Displeja panelis ar teksta izmēra slīdni, mēroga pogām no 1x līdz 4x un divu monitoru izkārtojumu](images/monitors-display-panel.webp)

### Mērogošana

Mērogs nosaka, cik liels viss tiek uzzīmēts. Omarchy ļauj Hyprland izvēlēties mērogu katram monitoram, tāpēc zemāka blīvuma displejs netiek spiests uz 2x. Ja izvēle nav pēc jūsu gaumes, teiksim, uz 27" vai 32" 4K, mainiet to:

- Izvēlieties mērogu displeja panelī (`Super + Ctrl + D`) vai
- Izskrieniet cauri galvenajiem (1x, 1.25x, 1.6x, 2x, 3x, 4x) ar `Super + /`, lai ietu augstāk, un `Super + Alt + /`, lai ietu zemāk.

Jebkurā gadījumā izmaiņas attiecas tikai uz monitoru, uz kura esat fokusējies, tāpēc klēpjdatora ekrānam un ārējam displejam katram var būt savs mērogs.

Jūsu izvēles panelī katram fiziskajam monitoram tiek saglabātas failā `~/.local/state/omarchy/monitors/settings`, tāpēc tās saglabājas pēc pārstartēšanas un seko monitoram uz to portu vai doku, kurā to pievienosiet nākamreiz.

#### Kad dažas lietotnes iznāk pārāk lielas

GTK un X11 lietotnes ir izņēmums mērogošanai pa monitoriem. Tām visiem ekrāniem ir viens kopīgs mērogs, ko iestata vides mainīgais ar nosaukumu `GDK_SCALE`, un tās sākumā tiek zīmētas 2x displejam, līdz displeja panelī izvēlaties mērogu. Tāpēc uz 1080p vai 1440p displeja tās var iznākt pārāk lielas.

Risinājums ir panelī šim monitoram izvēlēties 1x, pēc tam aizvērt un no jauna atvērt pārāk lielās lietotnes, jo izmaiņas sasniedz tikai pēc tam palaistās lietojumprogrammas. (Visus logus varat aizvērt uzreiz ar `Ctrl + Alt + Del`!)

Kad esat izvēlējies mērogu, `GDK_SCALE` seko monitoram ar mazāko mērogu, tāpēc ar diviem dažādiem ekrāniem šīs lietotnes uz blīvākā iznāk mazliet par mazu, nevis pārāk lielas uz otra.

### Teksta padarīšana lielāku vai mazāku

Monitora mērogošana maina visa izmēru. Ja vēlaties tikai lielāku vai mazāku _tekstu_, izmantojiet teksta izmēra slīdni displeja panelī vai komandu aiz tā:

```
omarchy display text size 14
```

Tā pieņem pikseļu izmēru no 9 līdz 20 un vienlaikus maina Omarchy čaulu, GTK lietojumprogrammas un jūsu termināli, tāpēc visa darbvirsma paliek proporcionāla. Palaidiet to bez argumenta, lai redzētu, kur atrodaties, un `omarchy display text size reset`, lai atgrieztos pie noklusējuma. Foot ir vienīgais atpalicējs: tam nav veida, kā no jauna ielādēt savu konfigurāciju, tāpēc jau palaistie termināļi saglabā veco izmēru, līdz atverat jaunu.

### Spilgtuma kontrolēšana

Monitora spilgtumu kontrolē ar tam paredzētajiem funkciju taustiņiem spilgtuma palielināšanai/samazināšanai. Turiet nospiestu `Shift`, kamēr tos spiežat, lai dotos uz maksimālo vai minimālo spilgtumu. Taustiņi kontrolē displeju, uz kura esat fokusējies, tāpēc ārējie monitori tiek regulēti tāpat kā klēpjdatora ekrāns — vai nu ar kodola fona apgaismojumu, ko monitors atklāj, vai pa DDC/CI (standarts monitora kontrolēšanai pa tā kabeli).

### Klēpjdatora displeju paplašināšana un spoguļošana

Kad klēpjdatoram pievienojat ārēju ekrānu, displejs tiek automātiski paplašināts. Displeja panelī ar _Extend_ | _Mirror_, Omarchy izvēlnē ar _Trigger > Hardware_ vai ar `Super + Ctrl + Alt + Delete` varat to tā vietā mainīt uz spoguļošanu. Tas ir īpaši noderīgi, ja šis ārējais ekrāns ir projektors un vēlaties kaut ko rādīt, kamēr strādājat.

Kad paplašināt, klēpjdatora vāka aizvēršana automātiski izslēdz iekšējo ekrānu, un vāka atvēršana to atkal ieslēdz. Varat to kontrolēt arī manuāli, izmantojot _Trigger > Hardware_ Omarchy izvēlnē vai `Super + Ctrl + Delete`.

Tas, ko izdara vāka aizvēršana, ir atkarīgs no barošanas un ekrāniem:

| Situācija | Vāka aizvēršana |
| --- | --- |
| Pievienots pie strāvas, pievienots ārējs ekrāns | Klēpjdators paliek nomodā, pat ja ārējais ekrāns uz brīdi atvienojas |
| Pievienots pie strāvas, nav ārēja ekrāna | Klēpjdators bloķējas, bet neguļ |
| Uz akumulatora | Klēpjdators kā parasti tiek aizmidzināts |

### Vairāku ekrānu sakārtošana

Displeja panelis zīmē jūsu ekrānus tur, kur tie atrodas: velciet vienu pret otra sānu, lai to pārvietotu turp, un sakārtojums tiek saglabāts kopā ar katra monitora pārējiem iestatījumiem.

Visam, ko panelis neaptver, pievienojiet `hl.monitor` ierakstus failam `~/.config/hypr/monitors.lua`. Failā ir pieejami izkomentēti piemēri monitora izslēgšanai, režīmiem, ko panelis nepiedāvā, 10 bitu krāsai un mainīgai atsvaidzes intensitātei, un [Hyprland monitoru dokumentācijā](https://wiki.hypr.land/Configuring/Basics/Monitors/) ir pārējais. Varat apskatīt arī [Hyprmon](https://github.com/erans/hyprmon/), ja vēlaties TUI, kas palīdzēs ar vairāku ekrānu pozicionēšanu.

Omarchy nekad nerediģē `monitors.lua`, un panelī izdarītajām izvēlēm ir priekšroka pār jebkuru kārtulu tam pašam monitoram šajā failā. Ja priekšroku dodat monitoru iestatīšanai pilnībā šajā failā, pievienojiet tam `omarchy_monitor_panel_settings = false`, un paneļa izmaiņas būs spēkā tikai līdz brīdim, kad Hyprland veiks pārlādēšanu.

### Pārvietošanās starp ekrāniem

Bulttaustiņi darbojas starp monitoriem, kam izkārtojumā ir kopīga mala. Ekrāni, kas saskaras tikai stūrī vai starp kuriem ir atstarpe, nav kaimiņi, tāpēc izmantojiet `Ctrl + Alt + Tab`, lai tiktu starp tiem.

| Karstais taustiņš | Starp monitoriem |
| --- | --- |
| `Super + Arrow` | Pārvieto fokusu uz monitoru tajā pusē, kad šajā virzienā vairs nav neviena loga |
| `Super + Shift + Arrow` | Samaina vietām ar logu uz monitora tajā pusē |
| `Super + Alt + Arrow` | Pārvieto logu uz grupu uz monitora tajā pusē |
| `Super + Shift + Ctrl + Arrow` | Pārvieto logu uz monitoru tajā pusē, uz darbvietu, ko tas rāda |
| `Super + Shift + Alt + Arrow` | Pārvieto darbvietu uz monitoru tajā pusē, saglabājot tās numuru, ja tas ir brīvs |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Pārvieto fokusu uz nākamo vai iepriekšējo monitoru, lai kāds būtu izkārtojums |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Paliek uz monitora, uz kura esat |

### Darbvietas uz katra monitora

Katram monitoram ir savas darbvietas no 1 līdz 10, tāpēc `Super + 1` vienmēr nozīmē monitora, uz kura esat, pirmo darbvietu.

Pārējais jums vajadzīgs tikai tad, ja konkrētam monitoram rakstāt Hyprland [darbvietu kārtulas](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) vai logu kārtulas. Aizkulisēs Hyprland joprojām numurē darbvietas pār visiem monitoriem: jūsu klēpjdatora ekrāns (vai pirmais monitors) saņem 1–10, nākamais monitors 11–20 un tā tālāk, un katrs monitors saglabā savu bloku katru reizi, kad to pievienojat. Izmantojiet šos numurus savās kārtulās, tāpēc darbvieta 12 ir jūsu otrā monitora otrā darbvieta. `~/.local/state/omarchy/monitors/workspaces` uzskaita, kurš bloks ir kuram monitoram.

### Apple displeji

Ja izmantojat Apple displeju, parastie tastatūras spilgtuma taustiņi arī darbojas automātiski, kad esat uz tā fokusējies. Tas notiek ar kodola fona apgaismojumu, kad displejs tādu atklāj, un citādi ar `asdcontrol` komandu.

Intel iekārtās pieslēdzieties Apple displejiem, izmantojot parastu Thunderbolt kabeli. Citās iekārtās bez Thunderbolt parasti nāksies izmantot [DP + USB-A -> USB-C kabeli](https://www.amazon.com/dp/B0BNX7MS6N), lai tas darbotos. Šis kabelis ir arī tas, ar ko Studio Display skaļruņi un tīmekļa kamera darbojas uzticami.

Ja izmantojat Apple 6K XDR displeju, savā `hyprctl monitors` sarakstā varat redzēt fantoma ekrānu. Varat to izslēgt ar kaut ko līdzīgu `hl.monitor({ output = "DP-2", disabled = true })` failā `~/.config/hypr/monitors.lua`.

### Kuru monitoru pirkt

Omarchy vislabākais ir uz 2x spējīga retina klases displeja. Tas ir tas, kas jums vajadzīgs, lai iegūtu tos skaistos, asus programmētāju fontus, un tas ir tas, kam ir optimizēti gandrīz visi jaunie premium klēpjdatori ar augstas izšķirtspējas ekrāniem. Darbvirsmā tas nozīmē 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) vai 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
