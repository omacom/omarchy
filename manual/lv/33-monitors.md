# Monitori

Omarchy vislabāk darbojas uz retina klases displeja ar 2x iespēju. Tas ir tas, kas vajadzīgs, lai iegūtu tos patīkamos, asos programmētāju fontus. Tam ir optimizēti gandrīz visi jaunie premium klēpjdatori ar augstas izšķirtspējas ekrāniem. Tas ir tas, ko jūs vēlētos izmantot uz 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) vai 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).

Omarchy ļauj Hyprland izvēlēties mērogu katram monitoram, tāpēc zemāka blīvuma displejs netiek spiests uz 2x. Ja izvēle jums nepatīk, teiksim, uz 27" vai 32" 4K, izvēlieties daļēju mērogu displeja panelī augšējā joslā (`Super + Ctrl + D`) vai iestatiet noklusējumu katram monitoram, atverot `~/.config/hypr/monitors.lua` un pārslēdzoties uz ieteikumu šai kombinācijai:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

GTK un X11 lietotnes ir izņēmums: tās sākotnēji tiek zīmētas 2x displejam, līdz jūs izvēlaties mērogu displeja panelī. Ja izmantojat 1080p vai 1440p displeju un tās iznāk pārāk lielas, panelī izvēlieties 1x vai iestatiet to pats:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

Izmaiņas `GDK_SCALE` attiecas uz lietotnēm, kas palaistas pēc izmaiņas (un GTK ievēro tikai veselus skaitļus, tāpēc turiet to pie jūsu monitora mērogam tuvākā veselā skaitļa). Tāpēc pēc izmaiņas noteikti aizveriet logus, kas ir pārāk lieli (vai aizveriet visus logus ar `Ctrl + Alt + Del`!).

Varat arī ātri pārslēgties cauri galvenajām monitora mērogošanas attiecībām (1x, 1.25x, 1.6x, 2x, 3x, 4x), izmantojot `Super + /`, lai ietu augstāk, un `Super + Alt + /`, lai ietu zemāk, vai izvēlēties vienu no displeja paneļa augšējā joslā. Tās maina tikai to monitoru, uz kura esat fokusēts, tāpēc klēpjdatora ekrānam un ārējam displejam katram var būt savs mērogs. Panelis iestata arī katra monitora spilgtumu, izšķirtspēju, atsvaidzes biežumu un rotāciju, un tajā ir tālāk aprakstītais teksta izmēra slīdnis. Jūsu izvēles šim fiziskajam monitoram tiek saglabātas `~/.local/state/omarchy/monitors/settings`, tāpēc tās saglabājas pēc pārstartēšanas un seko monitoram uz jebkuru portu vai doku, kurā tas tiks pieslēgts nākamreiz. Tām ir priekšroka pār jebkuru noteikumu tam pašam monitoram `~/.config/hypr/monitors.lua`, ko Omarchy nekad nerediģē. Ja jūs drīzāk visus monitorus iestatītu pilnībā šajā failā, pievienojiet tam `omarchy_monitor_panel_settings = false`, un paneļa izmaiņas būs spēkā tikai līdz Hyprland pārlādēšanai. Tā kā `GDK_SCALE` ir viena vērtība visiem ekrāniem, izvēlētais mērogs to iestata no monitora ar zemāko mērogu, tāpēc X11 lietotnes uz blīvākā ekrāna iznāk nedaudz par mazu, nevis pārāk lielas uz otra.

### Teksta palielināšana vai samazināšana

Monitora mērogošana maina visa izmēru. Ja viss, ko vēlaties, ir lielāks vai mazāks _teksts_, tam ir viens vienīgs regulēšanas slēdzis:

```
omarchy display text size 14
```

Tas pieņem pikseļu izmēru no 9 līdz 20 un pārvieto Omarchy čaulu, GTK lietotnes un jūsu termināli kopā, tāpēc visa darbvirsma saglabā proporcijas. Palaidiet to bez argumenta, lai redzētu, kur atrodaties, un `omarchy display text size reset`, lai atgrieztos pie noklusējuma. Foot ir vienīgais atpalicējs: tam nav veida, kā pārlādēt savu konfigurāciju, tāpēc darbojošies termināļi saglabā veco izmēru, līdz atverat jaunu.

### Klēpjdatora displeju paplašināšana un spoguļošana

Kad klēpjdatoram pievienojat ārēju ekrānu, displejs tiek automātiski paplašināts. Bet tā vietā to varat mainīt uz spoguļošanu ar _Extend_ | _Mirror_ displeja panelī augšējā joslā, _Trigger > Hardware_ Omarchy izvēlnē vai `Super + Ctrl + Alt + Delete`. Tas ir īpaši noderīgi, ja šis ārējais ekrāns ir projektors un vēlaties kaut ko parādīt, kamēr strādājat.

Kad paplašināt, klēpjdatora vāka aizvēršana automātiski izslēgs iekšējo ekrānu. Vāka atvēršana to atkal ieslēgs. Varat to kontrolēt arī manuāli, izmantojot _Trigger > Hardware_ Omarchy izvēlnē vai `Super + Ctrl + Delete`.

Kamēr klēpjdators ir pieslēgts strāvai, vāka aizvēršana to nekad neiemidzina, tāpēc dokots klēpjdators paliek nomodā pat tad, ja ārējais ekrāns īslaicīgi atvienojas. Ja ārējs ekrāns nav pievienots, vāka aizvēršana pie strāvas to tikai bloķē. Uz akumulatora vāka aizvēršana kā parasti aptur darbību.

### Vairāku ekrānu izkārtošana

Hyprland lieliski darbojas ar vairākiem ekrāniem. Displeja panelis augšējā joslā tos uzzīmē tur, kur tie atrodas: velciet vienu pret otra sānu, lai to pārvietotu tur, un izkārtojums tiek saglabāts kopā ar katra monitora pārējiem iestatījumiem. Visam, ko panelis neaptver, lasiet vairāk par to, kā tos izkārtot, [Hyprland monitoru dokumentācijā](https://wiki.hypr.land/Configuring/Basics/Monitors/). Omarchy vidē tie atrodas `~/.config/hypr/monitors.lua` kā `hl.monitor` ieraksti — fails tiek piegādāts ar komentētiem piemēriem monitora izslēgšanai, režīmiem, ko panelis nepiedāvā, 10 bitu krāsai un mainīgam atsvaidzes biežumam.

Katram monitoram ir savas darbvietas no 1 līdz 10, tāpēc `Super + 1` vienmēr nozīmē tā monitora pirmo darbvietu, uz kura atrodaties. Aizkulisēs Hyprland joprojām numurē darbvietas visos monitoros: jūsu klēpjdatora ekrāns (vai pirmais monitors) iegūst 1–10, nākamais monitors 11–20 utt., un katrs monitors saglabā savu bloku katru reizi, kad to pieslēdzat. Izmantojiet šos numurus, ja rakstāt [darbvietu noteikumus](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) vai logu noteikumus konkrētam monitoram, tāpēc darbvieta 12 ir jūsu otrā monitora otrā darbvieta. `~/.local/state/omarchy/monitors/workspaces` uzskaita, kurš bloks ir katram monitoram.

Bulttaustiņi darbojas starp monitoriem, kuriem jūsu izkārtojumā ir kopīga mala. Ekrāni, kas saskaras tikai stūrī vai starp kuriem ir atstarpe, nav kaimiņi, tāpēc izmantojiet `Ctrl + Alt + Tab`, lai tiktu starp tiem.

| Karstais taustiņš | Starp monitoriem |
| --- | --- |
| `Super + Arrow` | Pārvieto fokusu uz monitoru tajā pusē, kad tajā virzienā vairs nav neviena loga |
| `Super + Shift + Arrow` | Apmainās vietām ar logu monitorā tajā pusē |
| `Super + Alt + Arrow` | Pārvieto logu grupā monitorā tajā pusē |
| `Super + Shift + Ctrl + Arrow` | Pārvieto logu uz monitoru tajā pusē, uz darbvietu, ko tas rāda |
| `Super + Shift + Alt + Arrow` | Pārvieto darbvietu uz monitoru tajā pusē, saglabājot tās numuru, ja tas ir brīvs |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Pārvieto fokusu uz nākamo vai iepriekšējo monitoru, neatkarīgi no izkārtojuma |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Paliek uz monitora, uz kura atrodaties |

Varat arī apskatīt [Hyprmon](https://github.com/erans/hyprmon/), ja vēlaties TUI, kas palīdzētu jums ar vairāku ekrānu pozicionēšanu.

### Spilgtuma regulēšana

Monitora spilgtumu kontrolē ar īpašajiem funkciju taustiņiem spilgtuma palielināšanai/samazināšanai. Ja, nospiežot tos, turat nospiestu Shift, jūs nonāksiet maksimālajā vai minimālajā spilgtumā. Taustiņi kontrolē displeju, uz kura esat fokusēts, tāpēc ārējie monitori, kas runā DDC/CI, tiek regulēti tāpat kā klēpjdatora ekrāns.

### Apple displeji

Ja izmantojat Apple displeju, parastie tastatūras spilgtuma taustiņi arī automātiski darbosies, ja esat fokusēts uz Apple displeju. Tas tiek darīts ar `asdcontrol` komandu.

Ņemiet vērā, ka, ja izmantojat Apple 6K XDR displeju, savā `hyprctl monitors` sarakstā varat redzēt fantoma ekrānu. To varat izslēgt ar kaut ko līdzīgu `hl.monitor({ output = "DP-2", disabled = true })` failā `~/.config/hypr/monitors.lua`.

Intel datoros Apple displejiem vajadzētu pieslēgties ar parastu Thunderbolt kabeli. Citos datoros bez Thunderbolt parasti nāksies izmantot [DP + USB-A -> USB-C kabeli](https://www.amazon.com/dp/B0BNX7MS6N), lai tas darbotos.
