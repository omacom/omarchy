# Monitoare

Aproape tot ce ține de ecranele tale se setează într-un singur loc: panoul de afișare din bara de sus, pe care îl deschizi făcând clic pe pictograma de afișare sau apăsând `Super + Ctrl + D`. Acesta setează pentru fiecare monitor scala, luminozitatea, rezoluția, rata de reîmprospătare, rotația și poziția, plus dimensiunea textului pentru întregul desktop. Acest capitol tratează panoul, tastele rapide asociate lui și fișierul de configurare pentru puținele lucruri la care panoul nu ajunge.

![Panoul de afișare cu un glisor pentru dimensiunea textului, butoane de scalare de la 1x la 4x și o dispunere a două monitoare](images/monitors-display-panel.webp)

### Scalare

Scala este cât de mare este desenat totul. Omarchy lasă Hyprland să aleagă o scală pentru fiecare monitor, astfel încât un ecran cu densitate mai mică să nu fie forțat la 2x. Dacă alegerea nu e pe gustul tău, să zicem pe un 4K de 27" sau 32", schimb-o:

- Alege o scală în panoul de afișare (`Super + Ctrl + D`) sau
- Treci pe rând prin cele importante (1x, 1.25x, 1.6x, 2x, 3x, 4x) cu `Super + /` ca să urci și `Super + Alt + /` ca să cobori.

Oricum ai face-o, schimbarea se aplică numai monitorului pe care ești concentrat, așa încât ecranul laptopului și un ecran extern pot avea fiecare scala lui.

Alegerile tale din panou sunt salvate pentru fiecare monitor fizic în `~/.local/state/omarchy/monitors/settings`, așa că rămân după o repornire și urmează monitorul la orice port sau dock îl conectezi data viitoare.

#### Când unele aplicații ies supradimensionate

Aplicațiile GTK și X11 sunt excepția de la scalarea pe fiecare monitor. Ele împart o singură scală pentru toate ecranele, setată de o variabilă de mediu numită `GDK_SCALE`, și pornesc desenate pentru un ecran 2x până când alegi o scală în panoul de afișare. Așa că pe un ecran de 1080p sau 1440p pot ieși supradimensionate.

Remediul este să alegi 1x pentru monitorul acela în panou, apoi să închizi și să redeschizi aplicațiile supradimensionate, pentru că schimbarea ajunge doar la aplicațiile pornite după ea. (Poți închide toate ferestrele deodată cu `Ctrl + Alt + Del`!)

După ce ai ales o scală, `GDK_SCALE` urmează monitorul cu cea mai mică scală, așa încât, cu două ecrane diferite, aceste aplicații ies puțin cam mici pe cel mai dens, în loc să iasă supradimensionate pe celălalt.

### Mărirea sau micșorarea textului

Scalarea monitorului schimbă dimensiunea tuturor lucrurilor. Dacă tot ce vrei este un _text_ mai mare sau mai mic, folosește glisorul pentru dimensiunea textului din panoul de afișare sau comanda din spatele lui:

```
omarchy display text size 14
```

Aceasta primește o dimensiune în pixeli între 9 și 20 și mișcă împreună shell-ul Omarchy, aplicațiile GTK și terminalul tău, așa încât întregul desktop rămâne proporțional. Ruleaz-o fără argument ca să vezi unde ești și `omarchy display text size reset` ca să revii la valoarea implicită. Foot este singurul rămas în urmă: nu are nicio cale de a-și reîncărca configurația, așa că terminalele care rulează își păstrează dimensiunea veche până când deschizi unul nou.

### Controlul luminozității

Luminozitatea monitorului este controlată de tastele funcționale dedicate pentru luminozitate mai mare/mai mică. Ține apăsat `Shift` în timp ce le apeși ca să mergi la luminozitate maximă sau minimă. Tastele controlează ecranul pe care ești concentrat, așa încât monitoarele externe sunt reglate la fel ca ecranul laptopului, fie printr-o iluminare de fundal din kernel pe care monitorul o expune, fie prin DDC/CI (standardul pentru controlul unui monitor prin cablul lui).

### Extinderea și oglindirea ecranelor de laptop

Când conectezi un ecran extern la laptop, afișajul este extins automat. Poți schimba asta în oglindire, în schimb, cu _Extindere_ | _Oglindire_ în panoul de afișare, _Declanșator > Hardware_ în meniul Omarchy sau `Super + Ctrl + Alt + Delete`. Asta ajută mai ales dacă ecranul extern acela este un proiector și vrei să arăți ceva în timp ce lucrezi.

Când extinzi, închiderea capacului laptopului oprește automat ecranul intern, iar deschiderea capacului îl pornește din nou. Poți controla asta și manual, folosind _Declanșator > Hardware_ în meniul Omarchy sau `Super + Ctrl + Delete`.

Ce face închiderea capacului depinde de alimentare și de ecrane:

| Situație | Închiderea capacului |
| --- | --- |
| Conectat la priză, ecran extern atașat | Laptopul rămâne treaz, chiar dacă ecranul extern se deconectează scurt |
| Conectat la priză, fără ecran extern | Laptopul se blochează, dar nu intră în repaus |
| Pe baterie | Laptopul se suspendă ca de obicei |

### Aranjarea mai multor ecrane

Panoul de afișare desenează ecranele tale acolo unde stau: trage unul lângă partea laterală a altuia ca să-l muți acolo, iar aranjamentul este salvat odată cu celelalte setări ale fiecărui monitor.

Pentru orice nu acoperă panoul, adaugă intrări `hl.monitor` în `~/.config/hypr/monitors.lua`. Fișierul vine cu exemple comentate pentru a ține un monitor oprit, moduri pe care panoul nu le oferă, culoare pe 10 biți și rată de reîmprospătare variabilă, iar [documentația Hyprland despre monitoare](https://wiki.hypr.land/Configuring/Basics/Monitors/) are restul. Poți arunca o privire și la [Hyprmon](https://github.com/erans/hyprmon/), dacă ai vrea un TUI care să te ajute cu poziționarea mai multor ecrane.

Omarchy nu editează niciodată `monitors.lua`, iar alegerile făcute în panou au prioritate față de orice regulă pentru același monitor din el. Dacă preferi să-ți setezi monitoarele în întregime în fișierul acela, adaugă `omarchy_monitor_panel_settings = false` în el, iar schimbările din panou vor dura numai până când Hyprland se reîncarcă.

### Deplasarea între ecrane

Tastele săgeată funcționează între monitoare care împart o margine în dispunerea ta. Ecranele care se ating doar într-un colț sau care au un spațiu între ele nu sunt vecine, așa că folosește `Ctrl + Alt + Tab` ca să ajungi între ele.

| Tastă rapidă | Între monitoare |
| --- | --- |
| `Super + Arrow` | Mută focalizarea pe monitorul din partea aceea după ce nu mai rămâne nicio fereastră în direcția aceea |
| `Super + Shift + Arrow` | Schimbă cu o fereastră de pe monitorul din partea aceea |
| `Super + Alt + Arrow` | Mută fereastra într-un grup de pe monitorul din partea aceea |
| `Super + Shift + Ctrl + Arrow` | Mută fereastra pe monitorul din partea aceea, pe spațiul de lucru pe care îl afișează |
| `Super + Shift + Alt + Arrow` | Mută spațiul de lucru pe monitorul din partea aceea, păstrându-i numărul dacă este liber |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Mută focalizarea pe monitorul următor sau anterior, indiferent de dispunere |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Rămân pe monitorul pe care ești |

### Spații de lucru pe fiecare monitor

Fiecare monitor are propriile spații de lucru de la 1 la 10, așa că `Super + 1` înseamnă întotdeauna primul spațiu de lucru al monitorului pe care ești.

Ai nevoie de restul doar dacă scrii [reguli pentru spații de lucru](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) în Hyprland sau reguli pentru ferestre pentru un anumit monitor. În spate, Hyprland numerotează în continuare spațiile de lucru peste toate monitoarele: ecranul laptopului tău (sau primul monitor) primește 1–10, următorul monitor 11–20 și așa mai departe, iar fiecare monitor își păstrează blocul de fiecare dată când îl conectezi. Folosește numerele acelea în regulile tale, așa încât spațiul de lucru 12 este al doilea spațiu de lucru al celui de-al doilea monitor. `~/.local/state/omarchy/monitors/workspaces` listează ce bloc are fiecare monitor.

### Ecrane Apple

Dacă folosești un ecran Apple, tastele obișnuite de luminozitate de pe tastatură funcționează și ele automat când ești concentrat pe el. Asta se face prin iluminarea de fundal din kernel când ecranul expune una și prin comanda `asdcontrol`, în caz contrar.

Pe mașinile Intel, conectează-te la ecranele Apple folosind un cablu Thunderbolt obișnuit. Pe alte mașini fără Thunderbolt, de obicei va trebui să folosești un [cablu DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) ca să faci lucrurile să meargă. Cablul acela este și cel care face ca difuzoarele și camera web ale unui Studio Display să funcționeze în mod fiabil.

Dacă folosești un ecran Apple 6K XDR, s-ar putea să vezi un ecran fantomă în lista ta din `hyprctl monitors`. Poți opri asta cu ceva de genul `hl.monitor({ output = "DP-2", disabled = true })` în `~/.config/hypr/monitors.lua`.

### Ce monitor să cumperi

Omarchy este la cel mai bun nivel al său pe un ecran de clasă retina, capabil de 2x. De asta ai nevoie ca să obții acele fonturi de programator frumoase și clare și pentru asta sunt optimizate aproape toate laptopurile premium noi cu ecrane de înaltă rezoluție. Pe desktop, asta înseamnă un [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) de 27" 5K sau un [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/) de 32" 6K.
