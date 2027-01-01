# Dacă vii de pe Mac sau de pe Windows

Dacă ai petrecut ani întregi pe macOS sau pe Windows, degetele tale știu o sută de lucruri pe care creierul tău a uitat că le-a învățat vreodată. Acest capitol este stratul de traducere: unde se duc instinctele alea în Omarchy. Funcțiile în sine sunt tratate în profunzime în altă parte. Asta este doar harta.

### Super este centrul a tot

Toată memoria musculară pe care ți-ai construit-o în jurul lui Cmd sau al tastei Windows se transferă la o singură tastă: Super. Asta este tasta Windows de pe o tastatură de PC și este ancora pentru aproape fiecare hotkey din Omarchy.

Reflexul tău de Spotlight sau Raycast sau de meniu Start devine `Super + Space`. Asta deschide meniul Omarchy, care lansează aplicații, schimbă setări, instalează software, capturează ecranul și cam orice altceva. Începe să tastezi ca să filtrezi. `Super + Alt + Space` arată toate aplicațiile într-o singură grilă, așa cum face Launchpad. Vezi [ferestre și spații de lucru](08-navigation.md).

### Fără pictograme pe desktop, iar dockul stă deoparte

Nu există pictograme de aranjat pe desktop. Există un dock, dar se ascunde odată ce un spațiu de lucru are o fereastră, până când împingi cursorul spre marginea lui de pe ecran (cea de jos, dacă nu îl muți). Vezi [dockul](08-navigation.md#the-dock).

Aplicațiile pornesc de la un hotkey sau din meniu: `Super + Return` pentru terminal, `Super + Shift + Return` pentru browser și `Super + K` pentru o listă cu tot ce este mapat.

Singurul element persistent din interfață este [bara de sus](09-the-top-bar.md), care acoperă ce făceau înainte pentru tine bara de meniu, zona de notificări a sistemului și Notification Center. Aproape fiecare widget de pe ea face ceva la clic stânga, dreapta și pe mijloc.

### Ferestrele se așază singure

Cea mai mare schimbare de mentalitate: nu tragi ferestrele de colo-colo și nu le lipești de jumătăți de ecran. Deschizi o fereastră și ocupă tot ecranul. Deschizi a doua și își împart ecranul. Nu pescuiesti niciodată o fereastră de sub alta, pentru că ferestrele nu se suprapun.

Când ai nevoie cu adevărat de o fereastră flotantă, `Super + T` scoate fereastra activă din tiling (și o aduce înapoi). Dar mai întâi dă-i tilingului o șansă reală. Este inima întregului lucru. [Ferestre și spații de lucru](08-navigation.md) te ghidează prin asta.

Spațiile de lucru ți se vor părea familiare: sunt Spaces din macOS sau desktopuri virtuale din Windows, doar că pe astea chiar le vei folosi, pentru că `Super + 1/2/3/4` sare direct la unul, iar `Super + Shift + 1/2/3/4` trimite acolo fereastra activă. Fără întârziere de animație, doar salturi instant. Asta înseamnă că s-ar putea să nu mai ai nevoie nici de monitoare multiple, dacă cu asta erai obișnuit înainte.

### Copierea și lipirea pur și simplu funcționează

Pe Mac aveai Cmd + C peste tot. Pe Windows aveai Ctrl + C peste tot, mai puțin în terminal, unde îți omoară programul. Omarchy îți dă `Super + C`, `Super + X` și `Super + V` și funcționează peste tot, inclusiv în terminal. Fără reflex separat de învățat pentru shell.

Pentru cei de pe Windows: istoricul tău de clipboard de la Win + V trăiește pe `Super + Ctrl + V` și ține imagini, nu doar text. Vezi [clipboard](11-unified-clipboard-history.md).

### Tabelul de traducere

| După ce întinzi mâna | În Omarchy |
| ------------- | ---------- |
| Spotlight / Raycast / Start menu | `Super + Space`, meniul Omarchy |
| AirDrop | LocalSend, prin `Super + Ctrl + S`. Vezi [aplicații desktop](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` sau `Print Screen`. Vezi [capturi de ecran și înregistrare](14-screenshots-recording.md) |
| Partajezi ecranul într-un apel | Pornește-o din apel, apoi alege un ecran, o fereastră sau o regiune. Vezi [partajarea ecranului](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Printers & Scanners | _Print Settings_ în grila de aplicații (`Super + Alt + Space`). Vezi [cum adaug o imprimantă?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | Istoricul notificărilor pe `Super + Shift + Alt + ,` |
| Time Machine (pentru sistem) | [Instantanee ale sistemului](48-system-snapshots.md) automate la fiecare actualizare |
| App Store / descărcarea unui program de instalare | _Install_ în meniu sau `omarchy pkg add`. Vezi [alte pachete](17-other-packages.md) |
| System Settings / Control Panel | _Setup_ în meniu, care editează fișiere simple de configurare. Vezi [dotfiles](44-dotfiles.md) |
| Finder / File Explorer | Files, pe `Super + Shift + F`. Vezi [aplicații desktop](20-guis.md#files) |
| Safari / Edge | Google Chrome pe `Super + Shift + Return`; alege altul la _Setup > Defaults > Browser_. Vezi [browsere](18-browsers.md) |
| Preview / Photos | Omaview pentru imagini, video și muzică, Document Viewer pentru PDF-uri. Vezi [aplicații desktop](20-guis.md#omaview) |
| TextEdit / Notepad | Plain, pe `Super + Shift + N`; alege altul la _Setup > Defaults > Editor_ |

### Unele lucruri chiar sunt diferite

Multe setări trăiesc în fișiere text pe care le editezi, nu în panouri prin care dai clic. Sună primitiv până îți dai seama că înseamnă că fiecare ajustare poate fi văzută, copiată pe următoarea ta mașină și pusă sub control al versiunilor. Meniul _Setup_ te lasă direct în fișierul potrivit și repornește tot ce trebuie repornit când ai terminat.

Actualizările vin printr-o singură comandă, _Update > Omarchy_, care actualizează Omarchy însuși și fiecare pachet de pe sistem, făcând mai întâi un instantaneu. Fără programe de actualizare separate pentru fiecare aplicație care să te bată la cap la întâmplare. Vezi [actualizări](47-updates.md).

Software-ul vine dintr-un manager de pachete, nu din programe de instalare descărcate. Vezi [alte pachete](17-other-packages.md).

Iar când închizi o fereastră, aplicația chiar se închide. Nu există limbo-ul din macOS în care programul continuă să ruleze fără nicio fereastră. `Super + W` (sau `Super + Q`, dacă asta este memoria din degete cu care ai venit) înseamnă dus.

### Pe hardware Mac

Omarchy rulează bine pe Mac-uri Intel și pe Mac-uri M1, M2 și M3 cu Omarchy for Apple Silicon. Vezi [asistență pentru Mac](05-mac-support.md). Iar tastatura este prietenoasă cu tine: Omarchy nu remapă nimic, iar Linux tratează tasta Command ca Super, așa că Super stă exact unde a fost mereu Cmd. Degetul tău mare nu va observa mutarea.

### Dă-i două săptămâni

Instinctele se transferă mai repede decât ai crede. Răsfoiește o dată capitolul [hotkey-uri](10-hotkeys.md), iar ori de câte ori ai un blocaj legat de o mapare, apasă `Super + K`. Ți le arată pe toate. Ăsta este singurul hotkey pe care trebuie de fapt să-l memorezi.
