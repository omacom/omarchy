# Monitoare

Aproape tot ce ține de ecranele tale se setează într-un singur loc: panoul de afișare din bara de sus, pe care îl deschizi făcând clic pe pictograma de afișare sau apăsând `Super + Ctrl + D`. Acesta setează pentru fiecare monitor scara, luminozitatea, rezoluția, rata de reîmprospătare, rotația și poziția, plus dimensiunea textului pentru întregul desktop. Acest capitol acoperă panoul, tastele rapide asociate lui și fișierul de configurare pentru puținele lucruri la care panoul nu ajunge.

![Panoul de afișare cu un cursor pentru dimensiunea textului, butoane de scară de la 1x la 4x și o dispunere a două monitoare](images/monitors-display-panel.webp)

### Scalare

Scara este cât de mare este desenat totul. Omarchy lasă Hyprland să aleagă o scară pentru fiecare monitor, astfel încât un afișaj cu densitate mai mică să nu fie forțat la 2x. Dacă alegerea nu e pe gustul tău, să zicem pe un 4K de 27" sau 32", schimb-o:

- Alege o scară în panoul de afișare (`Super + Ctrl + D`) sau
- Parcurge scările principale (1x, 1.25x, 1.5x, 2x, 3x, 4x) cu `Super + /` pentru a urca și cu `Super + Alt + /` pentru a coborî.

În orice caz, modificarea se aplică doar monitorului pe care ești focalizat, astfel încât ecranul unui laptop și un afișaj extern pot avea fiecare propria scară.

Alegerile tale din panou sunt salvate pentru fiecare monitor fizic în `~/.local/state/omarchy/monitors/settings`, așa că persistă după o repornire și urmează monitorul la orice port sau dock la care îl conectezi data viitoare.

#### Când unele aplicații ies supradimensionate

Aplicațiile GTK și X11 împart o singură scară pentru toate ecranele. Omarchy setează `GDK_SCALE` pornind de la cea mai mică scară a monitoarelor conectate, rotunjită la un număr întreg, chiar înainte să deschizi panoul de afișare. Pe două ecrane diferite, acele aplicații pot părea puțin mici pe cel mai dens.

Dacă scara automată e greșită pentru afișajul tău, alege o scară în panou și repornește aplicațiile care arată greșit. Dacă aplicațiile deschise din lansator folosesc în continuare scara anterioară, deconectează-te și conectează-te din nou. Poți seta și `GDK_SCALE` cu o linie precum `hl.env("GDK_SCALE", "1")` în `~/.config/hypr/monitors.lua`. O scară salvată în panou pentru un monitor conectat are prioritate.

### Mărirea sau micșorarea textului

Scalarea monitorului schimbă dimensiunea tuturor elementelor. Dacă tot ce vrei e un _text_ mai mare sau mai mic, folosește cursorul pentru dimensiunea textului din panoul de afișare sau comanda din spatele lui:

```
omarchy display text size 14
```

Aceasta primește o dimensiune în pixeli între 9 și 20 și mișcă împreună shell-ul Omarchy, aplicațiile GTK și terminalul tău, astfel încât întregul desktop să rămână proporțional. Ruleaz-o fără argument ca să vezi unde ești și `omarchy display text size reset` ca să revii la valoarea implicită. Foot e singurul rămas în urmă: nu are nicio modalitate de a-și reîncărca configurația, așa că terminalele care rulează își păstrează dimensiunea veche până când deschizi unul nou.

### Controlul luminozității

Luminozitatea monitorului este controlată de tastele funcționale dedicate pentru creșterea/descreșterea luminozității. Ține apăsat `Shift` în timp ce le apeși ca să treci la luminozitatea maximă sau minimă. Tastele controlează afișajul pe care ești focalizat, așa că monitoarele externe se reglează la fel ca ecranul laptopului, fie printr-o iluminare de fundal din kernel pe care monitorul o expune, fie prin DDC/CI (standardul pentru controlul unui monitor prin cablul său).

### Extinderea și oglindirea afișajelor laptopului

Când conectezi un ecran extern la laptop, afișajul este extins automat. Poți schimba acest lucru în oglindire folosind _Extend_ | _Mirror_ în panoul de afișare, _Trigger > Hardware_ în meniul Omarchy sau `Super + Ctrl + Alt + Delete`. Acest lucru e deosebit de util dacă acel ecran extern e un proiector și vrei să arăți ceva în timp ce lucrezi.

Când extinzi, închiderea capacului laptopului oprește automat ecranul intern, iar deschiderea capacului îl pornește din nou. Poți controla acest lucru și manual folosind _Trigger > Hardware_ în meniul Omarchy sau `Super + Ctrl + Delete`.

Ce se întâmplă la închiderea capacului depinde de alimentare și de ecrane:

| Situație | Închiderea capacului |
| --- | --- |
| Conectat la alimentare, ecran extern atașat | Laptopul rămâne treaz, chiar dacă ecranul extern se deconectează scurt |
| Conectat la alimentare, fără ecran extern | Laptopul se blochează, dar nu intră în repaus |
| Pe baterie | Laptopul intră în suspendare ca de obicei |

### Aranjarea mai multor ecrane

Panoul de afișare desenează ecranele tale acolo unde stau: trage unul lângă latura altuia ca să-l muți acolo, iar aranjamentul este salvat împreună cu celelalte setări ale fiecărui monitor.

Pentru orice nu acoperă panoul, adaugă intrări `hl.monitor` în `~/.config/hypr/monitors.lua`. Fișierul vine cu exemple comentate pentru a ține un monitor oprit, moduri pe care panoul nu le oferă, culoare pe 10 biți și rată de reîmprospătare variabilă, iar [documentația Hyprland despre monitoare](https://wiki.hypr.land/Configuring/Basics/Monitors/) conține restul. Poți arunca o privire și la [Hyprmon](https://github.com/erans/hyprmon/), dacă vrei un TUI care să te ajute cu poziționarea mai multor ecrane.

Omarchy nu editează niciodată `monitors.lua`, iar alegerile făcute în panou au prioritate față de orice regulă pentru același monitor din el. Dacă preferi să-ți setezi monitoarele în întregime în acel fișier, adaugă `omarchy_monitor_panel_settings = false` în el, iar modificările panoului vor dura doar până când Hyprland se reîncarcă.

### Deplasarea între ecrane

Tastele săgeată funcționează între monitoarele care împart o latură în dispunerea ta. Ecranele care se ating doar într-un colț sau care au un gol între ele nu sunt vecine, așa că folosește `Ctrl + Alt + Tab` ca să treci între ele.

| Tastă rapidă | Între monitoare |
| --- | --- |
| `Super + Arrow` | Mută focalizarea pe monitorul din acea parte, odată ce nu mai există nicio fereastră în acea direcție |
| `Super + Shift + Arrow` | Schimbă cu o fereastră de pe monitorul din acea parte |
| `Super + Alt + Arrow` | Mută fereastra într-un grup de pe monitorul din acea parte |
| `Super + Shift + Ctrl + Arrow` | Mută fereastra pe monitorul din acea parte, pe spațiul de lucru pe care îl afișează |
| `Super + Shift + Alt + Arrow` | Mută spațiul de lucru pe monitorul din acea parte, păstrându-i numărul dacă e liber |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Mută focalizarea pe monitorul următor sau anterior, indiferent de dispunere |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Rămân pe monitorul pe care ești |

### Spații de lucru pe fiecare monitor

Fiecare monitor are propriile spații de lucru de la 1 la 10, așa că `Super + 1` înseamnă întotdeauna primul spațiu de lucru al monitorului pe care ești.

Ai nevoie de restul doar dacă scrii [reguli pentru spații de lucru](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) Hyprland sau reguli pentru ferestre pentru un anumit monitor. În spate, Hyprland numerotează în continuare spațiile de lucru peste toate monitoarele: ecranul laptopului (sau primul monitor) primește 1–10, următorul monitor 11–20 și așa mai departe, iar fiecare monitor își păstrează blocul de fiecare dată când îl conectezi. Folosește acele numere în regulile tale, astfel încât spațiul de lucru 12 este al doilea spațiu de lucru al celui de-al doilea monitor. `~/.local/state/omarchy/monitors/workspaces` listează ce bloc are fiecare monitor.

### Afișaje Apple

Dacă folosești un afișaj Apple, tastele obișnuite de luminozitate de pe tastatură funcționează automat și atunci când ești focalizat pe el. Acest lucru se face prin iluminarea de fundal din kernel atunci când afișajul expune una și prin comanda `asdcontrol` în caz contrar.

Pe mașinile Intel, conectează-te la afișajele Apple folosind un cablu Thunderbolt obișnuit. Pe alte mașini fără Thunderbolt, de obicei va trebui să folosești un [cablu DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) ca să funcționeze. Acel cablu este și cel care face ca difuzoarele și camera web ale unui Studio Display să funcționeze fiabil.

Dacă folosești un afișaj Apple 6K XDR, este posibil să vezi un ecran fantomă în lista din `hyprctl monitors`. Poți opri acest lucru cu ceva de genul `hl.monitor({ output = "DP-2", disabled = true })` în `~/.config/hypr/monitors.lua`.

### Ce monitor să cumperi

Omarchy e la cel mai bun nivel pe un afișaj de clasă retina capabil de 2x. De asta ai nevoie ca să obții acele fonturi de programator frumoase și clare, și pentru asta sunt optimizate aproape toate laptopurile premium noi cu ecrane de înaltă rezoluție. Pe desktop, asta înseamnă un 5K de 27" [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) sau un 6K de 32" [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
