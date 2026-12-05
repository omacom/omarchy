# Monitoare

Omarchy arată cel mai bine pe un ecran de clasă retina, capabil de 2x. De asta ai nevoie ca să obții acele fonturi de programator frumoase și clare. Pentru asta sunt optimizate aproape toate laptopurile premium noi, cu ecrane de înaltă rezoluție. Asta ți-ai dori să folosești pe un ecran de 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) sau de 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).

Omarchy lasă Hyprland să aleagă o scară pentru fiecare monitor, așa că un ecran cu densitate mai mică nu este forțat la 2x. Dacă alegerea nu e pe gustul tău, să zicem pe un 4K de 27" sau 32", alege o scară fracționară din panoul de afișare din bara de sus (`Super + Ctrl + D`) sau setează valoarea implicită pentru fiecare monitor deschizând `~/.config/hypr/monitors.lua` și trecând la recomandarea pentru combinația respectivă:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

Aplicațiile GTK și X11 sunt excepția: pornesc desenate pentru un ecran 2x până când alegi o scară în panoul de afișare. Dacă folosești un ecran 1080p sau 1440p și ele ies supradimensionate, alege 1x în panou sau seteaz-o singur:

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

Modificările aduse `GDK_SCALE` se aplică aplicațiilor pornite după modificare (iar GTK acceptă doar numere întregi, așa că păstreaz-o la cel mai apropiat număr întreg de scara monitorului tău). Așa că asigură-te că închizi ferestrele supradimensionate pe care le ai după modificare (sau închide toate ferestrele cu `Ctrl + Alt + Del`!).

De asemenea, poți trece rapid prin principalele raporturi de scalare ale monitorului (1x, 1.25x, 1.6x, 2x, 3x, 4x) folosind `Super + /` pentru o valoare mai mare și `Super + Alt + /` pentru una mai mică sau poți alege una din panoul de afișare din bara de sus. Acestea modifică doar monitorul pe care ești concentrat, așa că ecranul unui laptop și un ecran extern pot avea fiecare scara lui. Panoul setează, de asemenea, pentru fiecare monitor luminozitatea, rezoluția, rata de reîmprospătare și rotația și are cursorul pentru dimensiunea textului descris mai jos. Alegerile tale sunt salvate pentru monitorul fizic respectiv în `~/.local/state/omarchy/monitors/settings`, așa că persistă după repornire și urmează monitorul la orice port sau stație de andocare la care îl conectezi data viitoare. Au prioritate față de orice regulă pentru același monitor din `~/.config/hypr/monitors.lua`, pe care Omarchy nu o editează niciodată. Dacă preferi să-ți setezi monitoarele în întregime în acel fișier, adaugă `omarchy_monitor_panel_settings = false` în el, iar modificările din panou vor dura doar până când Hyprland se reîncarcă. Cum `GDK_SCALE` este o singură valoare pentru toate ecranele, o scară aleasă o stabilește de la monitorul cu cea mai mică scară, așa că aplicațiile X11 ies puțin mici pe ecranul mai dens, în loc să fie supradimensionate pe celălalt.

### Cum mărești sau micșorezi textul

Scalarea monitorului schimbă dimensiunea tuturor elementelor. Dacă tot ce vrei este un _text_ mai mare sau mai mic, există un singur buton pentru asta:

```
omarchy display text size 14
```

Aceasta acceptă o dimensiune în pixeli între 9 și 20 și mișcă împreună shell-ul Omarchy, aplicațiile GTK și terminalul tău, așa că întregul desktop rămâne proporțional. Ruleaz-o fără argument ca să vezi unde ești și `omarchy display text size reset` ca să revii la valoarea implicită. Foot este singurul care rămâne în urmă: nu are cum să-și reîncarce configurația, așa că terminalele care rulează își păstrează dimensiunea veche până când deschizi unul nou.

### Extinderea și oglindirea ecranelor de laptop

Când conectezi un ecran extern la laptop, afișajul este extins automat. Dar poți schimba asta în oglindire, în schimb, cu _Extinde_ | _Oglindește_ în panoul de afișare din bara de sus, _Trigger > Hardware_ în meniul Omarchy sau `Super + Ctrl + Alt + Delete`. Acest lucru este deosebit de util dacă ecranul extern respectiv este un proiector și vrei să arăți ceva în timp ce lucrezi.

Când extinzi, închiderea capacului laptopului va opri automat ecranul intern. Deschiderea capacului îl va porni la loc. Poți controla asta și manual, folosind _Trigger > Hardware_ în meniul Omarchy sau `Super + Ctrl + Delete`.

Cât timp laptopul este conectat la priză, închiderea capacului nu îl pune niciodată în repaus, așa că un laptop andocat rămâne treaz chiar dacă ecranul extern se deconectează scurt. Fără niciun ecran extern atașat, închiderea capacului când este la priză doar îl blochează. Pe baterie, închiderea capacului suspendă ca de obicei.

### Aranjarea mai multor ecrane

Hyprland funcționează excelent cu mai multe ecrane. Panoul de afișare din bara de sus le desenează acolo unde stau: trage unul lipit de latura altuia ca să-l muți acolo, iar aranjamentul este salvat împreună cu celelalte setări ale fiecărui monitor. Pentru orice nu acoperă panoul, citește mai multe despre cum să le aranjezi în [documentația Hyprland despre monitoare](https://wiki.hypr.land/Configuring/Basics/Monitors/). În Omarchy, acestea se pun în `~/.config/hypr/monitors.lua` ca intrări `hl.monitor` — fișierul vine cu exemple comentate pentru a ține un monitor oprit, moduri pe care panoul nu le oferă, culoare pe 10 biți și rată de reîmprospătare variabilă.

Fiecare monitor are propriile spații de lucru de la 1 la 10, așa că `Super + 1` înseamnă întotdeauna primul spațiu de lucru al monitorului pe care te afli. În culise, Hyprland numerotează în continuare spațiile de lucru pe toate monitoarele: ecranul laptopului tău (sau primul monitor) primește 1–10, următorul monitor 11–20 și așa mai departe, iar fiecare monitor își păstrează blocul de fiecare dată când îl conectezi. Folosește aceste numere dacă scrii [reguli pentru spațiile de lucru](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) sau reguli pentru ferestre pentru un anumit monitor, deci spațiul de lucru 12 este al doilea spațiu de lucru al celui de-al doilea monitor. `~/.local/state/omarchy/monitors/workspaces` listează ce bloc are fiecare monitor.

Tastele săgeată funcționează între monitoarele care împart o latură în aranjamentul tău. Ecranele care se ating doar într-un colț sau care au un spațiu între ele nu sunt vecine, așa că folosește `Ctrl + Alt + Tab` ca să treci între ele.

| Tastă rapidă | Între monitoare |
| --- | --- |
| `Super + Arrow` | Mută focalizarea pe monitorul de pe acea parte, odată ce nu mai există nicio fereastră în direcția respectivă |
| `Super + Shift + Arrow` | Schimbă cu o fereastră de pe monitorul de pe acea parte |
| `Super + Alt + Arrow` | Mută fereastra într-un grup de pe monitorul de pe acea parte |
| `Super + Shift + Ctrl + Arrow` | Mută fereastra pe monitorul de pe acea parte, pe spațiul de lucru pe care îl arată acesta |
| `Super + Shift + Alt + Arrow` | Mută spațiul de lucru pe monitorul de pe acea parte, păstrându-i numărul dacă este liber |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Mută focalizarea pe monitorul următor sau anterior, indiferent de aranjament |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Rămân pe monitorul pe care te afli |

Poți arunca o privire și pe [Hyprmon](https://github.com/erans/hyprmon/), dacă vrei un TUI care să te ajute la poziționarea mai multor ecrane.

### Controlul luminozității

Luminozitatea monitorului este controlată de tastele funcționale dedicate pentru creșterea și scăderea luminozității. Dacă ții apăsat Shift în timp ce apeși aceste taste, vei ajunge la luminozitatea maximă sau minimă. Tastele controlează ecranul pe care ești concentrat, așa că monitoarele externe care vorbesc DDC/CI sunt reglate la fel ca ecranul laptopului.

### Ecrane Apple

Dacă folosești un ecran Apple, tastele obișnuite de luminozitate de pe tastatură vor funcționa, de asemenea, automat, dacă ești concentrat pe ecranul Apple. Acest lucru se face prin comanda `asdcontrol`.

Reține că, dacă folosești un ecran Apple 6K XDR, este posibil să vezi un ecran fantomă în listarea ta `hyprctl monitors`. Poți opri acest lucru cu ceva de genul `hl.monitor({ output = "DP-2", disabled = true })` în `~/.config/hypr/monitors.lua`.

Pe computerele Intel, ar trebui să te conectezi la ecranele Apple folosind un cablu Thunderbolt obișnuit. Pe alte mașini fără Thunderbolt, de obicei va trebui să folosești un [cablu DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) ca să funcționeze.
