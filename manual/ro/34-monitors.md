# Monitoare

Aproape tot ce ține de ecranele tale se setează într-un singur loc: panoul de afișare din bara de sus, pe care îl deschizi făcând clic pe pictograma de afișare sau apăsând `Super + Ctrl + D`. Acesta setează pentru fiecare monitor scalarea, luminozitatea, rezoluția, rata de reîmprospătare, rotația și poziția, plus dimensiunea textului pentru întregul desktop. Acest capitol prezintă panoul, combinațiile de taste asociate și fișierul de configurare pentru puținele lucruri la care panoul nu ajunge.

![Panoul de afișare cu un glisor pentru dimensiunea textului, butoane de scalare de la 1x la 4x și o dispunere cu două monitoare](images/monitors-display-panel.webp)

### Scalarea

Scalarea înseamnă cât de mare este desenat totul. Omarchy lasă Hyprland să aleagă o scalare pentru fiecare monitor, astfel că un ecran cu densitate mai mică nu este forțat la 2x. Dacă alegerea nu este pe gustul tău, să zicem pe un 4K de 27" sau 32", schimb-o astfel:

- Alege o scalare în panoul de afișare (`Super + Ctrl + D`), sau
- Parcurge scalările principale (1x, 1.25x, 1.5x, 2x, 3x, 4x) cu `Super + /` pentru o valoare mai mare și cu `Super + Alt + /` pentru o valoare mai mică.

În ambele cazuri, modificarea se aplică numai monitorului pe care ești focalizat, așa că ecranul laptopului și un ecran extern pot avea fiecare propria scalare.

Opțiunile tale din panou sunt salvate pentru fiecare monitor fizic în `~/.local/state/omarchy/monitors/settings`, astfel că persistă după o repornire și urmează monitorul la orice port sau dock la care îl conectezi data următoare.

#### Când unele aplicații apar supradimensionate

Aplicațiile GTK și X11 sunt excepția de la scalarea per monitor. Ele partajează o singură scalare pentru toate ecranele, setată de o variabilă de mediu numită `GDK_SCALE`, și pornesc desenate pentru un ecran 2x, până când alegi o scalare în panoul de afișare. Așa că pe un ecran de 1080p sau 1440p pot apărea supradimensionate.

Remediul este să alegi 1x pentru acel monitor în panou, apoi să închizi și să redeschizi aplicațiile supradimensionate, deoarece modificarea ajunge numai la aplicațiile pornite după ea. (Poți închide toate ferestrele odată cu `Ctrl + Alt + Del`!)

Odată ce ai ales o scalare, `GDK_SCALE` urmează monitorul cu cea mai mică scalare, astfel că, având două ecrane diferite, aceste aplicații apar un pic mai mici pe cel mai dens, în loc să fie supradimensionate pe celălalt.

### Mărirea sau micșorarea textului

Scalarea monitorului modifică dimensiunea a tot. Dacă vrei doar un _text_ mai mare sau mai mic, folosește glisorul pentru dimensiunea textului din panoul de afișare sau comanda din spatele lui:

```
omarchy display text size 14
```

Aceasta acceptă o dimensiune în pixeli între 9 și 20 și mișcă împreună shell-ul Omarchy, aplicațiile GTK și terminalul tău, astfel că întregul desktop rămâne proporțional. Ruleaz-o fără niciun argument ca să vezi unde ești, iar `omarchy display text size reset` ca să revii la valoarea implicită. Foot este singurul rămas în urmă: nu are nicio modalitate de a-și reîncărca configurația, așa că terminalele care rulează își păstrează dimensiunea veche până când deschizi unul nou.

### Controlul luminozității

Luminozitatea monitorului este controlată cu tastele funcționale dedicate pentru creșterea și scăderea luminozității. Ține apăsat `Shift` în timp ce le apeși ca să treci la luminozitatea maximă sau minimă. Tastele controlează ecranul pe care ești focalizat, astfel că monitoarele externe se reglează la fel ca ecranul laptopului, fie printr-o retroiluminare din kernel pe care monitorul o expune, fie prin DDC/CI (standardul pentru controlul unui monitor prin cablul său).

### Extinderea și oglindirea ecranelor laptopului

Când conectezi un ecran extern la laptop, afișajul este extins automat. Poți schimba acest lucru în oglindire, în schimb, cu _Extend_ | _Mirror_ în panoul de afișare, _Trigger > Hardware_ în meniul Omarchy sau `Super + Ctrl + Alt + Delete`. Acest lucru este deosebit de util dacă acel ecran extern este un proiector și vrei să arăți ceva în timp ce lucrezi.

Când folosești extinderea, închiderea capacului laptopului oprește automat ecranul intern, iar deschiderea capacului îl pornește la loc. Poți controla acest lucru și manual, folosind _Trigger > Hardware_ în meniul Omarchy sau `Super + Ctrl + Delete`.

Ce se întâmplă la închiderea capacului depinde de alimentare și de ecrane:

| Situație | Închiderea capacului |
| --- | --- |
| Conectat la priză, ecran extern atașat | Laptopul rămâne activ, chiar dacă ecranul extern se deconectează scurt |
| Conectat la priză, fără ecran extern | Laptopul se blochează, dar nu intră în repaus |
| Pe baterie | Laptopul intră în suspendare ca de obicei |

### Aranjarea mai multor ecrane

Panoul de afișare îți desenează ecranele acolo unde se află: trage unul lângă latura altuia ca să-l muți acolo, iar aranjamentul este salvat împreună cu celelalte setări ale fiecărui monitor.

Pentru orice nu acoperă panoul, adaugă intrări `hl.monitor` în `~/.config/hypr/monitors.lua`. Fișierul este livrat cu exemple comentate pentru a ține un monitor oprit, pentru moduri pe care panoul nu le oferă, pentru culoare pe 10 biți și pentru rata de reîmprospătare variabilă, iar [documentația Hyprland despre monitoare](https://wiki.hypr.land/Configuring/Basics/Monitors/) conține restul. Poți consulta și [Hyprmon](https://github.com/erans/hyprmon/), dacă vrei un TUI care să te ajute la poziționarea mai multor ecrane.

Omarchy nu editează niciodată `monitors.lua`, iar opțiunile făcute în panou au prioritate față de orice regulă pentru același monitor din el. Dacă preferi să-ți setezi monitoarele în întregime în acel fișier, adaugă `omarchy_monitor_panel_settings = false` în el, iar modificările din panou vor dura numai până când Hyprland se reîncarcă.

### Deplasarea între ecrane

Tastele săgeată funcționează între monitoarele care partajează o latură în dispunerea ta. Ecranele care se ating doar într-un colț sau care au un spațiu între ele nu sunt vecine, așa că folosește `Ctrl + Alt + Tab` ca să treci dintr-unul în celălalt.

| Combinație de taste | Între monitoare |
| --- | --- |
| `Super + Arrow` | Mută focalizarea pe monitorul din acea parte, odată ce nu mai rămâne nicio fereastră în direcția respectivă |
| `Super + Shift + Arrow` | Schimbă locul cu o fereastră de pe monitorul din acea parte |
| `Super + Alt + Arrow` | Mută fereastra într-un grup de pe monitorul din acea parte |
| `Super + Shift + Ctrl + Arrow` | Mută fereastra pe monitorul din acea parte, pe spațiul de lucru pe care îl afișează acesta |
| `Super + Shift + Alt + Arrow` | Mută spațiul de lucru pe monitorul din acea parte, păstrându-i numărul dacă este liber |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Mută focalizarea pe monitorul următor sau anterior, indiferent de dispunere |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Rămân pe monitorul pe care te afli |

### Spații de lucru pe fiecare monitor

Fiecare monitor are propriile spații de lucru de la 1 la 10, astfel că `Super + 1` înseamnă întotdeauna primul spațiu de lucru al monitorului pe care te afli.

Ai nevoie de restul doar dacă scrii [reguli pentru spații de lucru](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) sau reguli pentru ferestre pentru un anumit monitor în Hyprland. În culise, Hyprland numerotează în continuare spațiile de lucru pentru toate monitoarele: ecranul laptopului (sau primul monitor) primește 1–10, monitorul următor 11–20 și așa mai departe, iar fiecare monitor își păstrează blocul de fiecare dată când îl conectezi. Folosește acele numere în regulile tale, astfel că spațiul de lucru 12 este al doilea spațiu de lucru al celui de-al doilea monitor. `~/.local/state/omarchy/monitors/workspaces` listează ce bloc are fiecare monitor.

### Ecrane Apple

Dacă folosești un ecran Apple, tastele obișnuite de luminozitate de pe tastatură funcționează și ele automat atunci când ești focalizat pe el. Acest lucru se face prin retroiluminarea din kernel, atunci când ecranul expune una, și prin comanda `asdcontrol` în caz contrar.

Pe mașinile Intel, conectează-te la ecranele Apple folosind un cablu Thunderbolt obișnuit. Pe alte mașini fără Thunderbolt, de obicei va trebui să folosești un [cablu DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) ca să funcționeze. Același cablu face ca difuzoarele și camera web ale unui Studio Display să funcționeze fiabil.

Dacă folosești un ecran Apple 6K XDR, este posibil să vezi un ecran fantomă în lista din `hyprctl monitors`. Poți dezactiva acest lucru cu ceva de genul `hl.monitor({ output = "DP-2", disabled = true })` în `~/.config/hypr/monitors.lua`.

### Ce monitor să cumperi

Omarchy este la cel mai bun nivel pe un ecran de clasă retina, capabil de 2x. De asta ai nevoie ca să obții acele fonturi de programator plăcute și clare, și pentru asta sunt optimizate aproape toate laptopurile premium noi cu ecrane de înaltă rezoluție. Pe desktop, asta înseamnă un [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) de 27" 5K sau un [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) de 32" 6K.
