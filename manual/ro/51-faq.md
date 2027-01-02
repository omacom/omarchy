# Întrebări frecvente

Răspunsuri scurte la întrebările pe care le pun oamenii în primele săptămâni, cu un link către capitolul care spune toată povestea. Dacă ceva e stricat, nu doar necunoscut, vezi [Depanare](50-troubleshooting.md).

## Prima zi

### Cum deschid meniul sau pornesc o aplicație?

Apasă `Super + Space`. Asta deschide meniul Omarchy, care e și lansatorul de aplicații: începe să tastezi numele unei aplicații și apasă `Enter`. `Super + Alt + Space` arată fiecare aplicație sub formă de grilă. Vezi [ferestre și spații de lucru](08-navigation.md).

### Cum închid o fereastră?

`Super + W`. Vezi [ferestre și spații de lucru](08-navigation.md) pentru mutare, redimensionare și restul.

### Cum văd toate tastele rapide?

`Super + K` le arată pe cele principale pe ecran. Vezi [taste rapide](10-hotkeys.md) pentru referința completă.

### Cum instalez o aplicație?

Alege _Install > Package_ în meniul Omarchy și tastează numele ei. Dacă nu e acolo, încearcă _Install > AUR_. Vezi [instalarea și eliminarea software-ului](17-other-packages.md).

### Cum scap de tot software-ul în plus?

Dacă nu vrei programe ca Obsidian sau LibreOffice sau orice altceva preinstalat, îl poți elimina foarte ușor:

- **Un pachet pe rând:** rulează _Remove > Package_ ca să vezi fiecare pachet care e instalat. Selectează orice vrei să elimini cu `Tab`, apoi elimină tot ce ai selectat cu `Return`.
- **Aplicații web:** folosește _Remove > Web App_ ca să elimini orice aplicație web preinstalată pe care n-o vrei.
- **Totul dintr-odată:** rulează _Remove > Preinstalls_ ca să maturi toate extraurile preinstalate (aplicații web, TUI-uri și aplicații opționale) dintr-o singură mișcare. Tastele rapide care le lansau dispar odată cu ele, așa că rămâi cu o tablă curată de combinații pe care s-o umpli cu ale tale sub _Setup > Keyboard > Keybindings_.

### Cum anulez o actualizare care a mers prost?

Pornește înapoi în instantaneul pe care Omarchy l-a făcut înainte de actualizare. Vezi [instantanee de sistem](48-system-snapshots.md).

### Cum îmi schimb parola?

_Update > Password_ în meniul Omarchy îți schimbă parola de autentificare și parola discului împreună. Vezi [securitate](49-security.md#changing-your-passwords).

### Cum rulez Omarchy alături de Windows?

Vezi [dual boot cu Windows](04-dual-boot-install.md). Ca să rulezi Windows în interiorul Omarchy, în schimb, vezi [Windows VM](24-windows-vm.md).

## Tastatură, ceas și regiune

### Cum comut între aranjamentele de tastatură?

Alege aranjamentele pe care le vrei sub _Setup > Keyboard > Layouts_ în meniul Omarchy, apoi apasă `Super + I` ca să treci pe rând prin ele și `Super + Shift + I` ca să te întorci. Bara de sus îți arată aranjamentul curent odată ce ai mai multe, și poți da clic pe el ca să schimbi și așa. Vezi [Tastatură, Mouse, Trackpad](35-keyboard-mouse-trackpad.md).

### Cum schimb formatul ceasului la 12 ore?

Dă clic dreapta pe ceasul din bara de sus ca să treci pe rând prin formatele obișnuite, inclusiv cele de 12 ore. Poți seta formatul și direct:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Asta va afișa Duminică 10:55 AM.

### Cum îmi schimb fusul orar?

Rulează _Setup > Region > Timezone_ în meniul Omarchy și alege din listă. Când călătorești, Omarchy observă că ora locală e diferită și îți propune să schimbe. Dacă fusul orar e corect, dar ceasul în sine s-a decalat, _Update > Time_ repornește sincronizarea timpului pentru tine.

## Rețea și discuri

### Cum îmi schimb DNS-ul, îmi partajez Wi-Fi-ul sau îmi verific viteza conexiunii?

DNS-ul e sub _Setup > Network > DNS_, _Setup > Network > QR Code_ arată un cod pe care un telefon îl poate scana ca să se conecteze la Wi-Fi-ul tău, iar _Trigger > Speed Test > Network_ îți măsoară conexiunea. Vezi [rețea](36-networking.md).

### Cum verific cât de rapid e discul meu?

_Trigger > Speed Test > Disk_ măsoară viteza de citire și scriere în timp real pe unitatea ta, sau `omarchy disk speedtest` din terminal.

## Imprimante și ecrane

### Cum adaug o imprimantă?

Imprimarea e configurată și funcționează din prima, dar imprimantele din rețea nu apar singure, așa că adaugi fiecare dintre ele manual:

1. Deschide _Print Settings_ din grila de aplicații (`Super + Alt + Space`).
2. Alege _Add_ și lasă-i un moment să caute. O imprimantă conectată prin USB și majoritatea imprimantelor de rețea sunt găsite pentru tine.
3. Dacă a ta nu e în listă, alege _Network Printer > Internet Printing Protocol (ipp)_ și introdu adresa ei. Ecranul propriu al imprimantei sau pagina ei web îți va spune care e, de obicei ceva de genul `192.168.1.50` cu o coadă `ipp/print`.
4. Alege _Forward_ și alege un driver. O imprimantă modernă merge cel mai bine pe profilul fără driver _IPP Everywhere_, iar una mai veche vrea driverul propriu al modelului.

Dă clic dreapta pe o imprimantă și alege _Set as Default_ ca să alegi la care apelează aplicațiile tale prima dată, și _Properties_ ca să setezi dimensiunea hârtiei, duplex și calitatea.

Imprimarea într-un fișier PDF funcționează fără nicio imprimantă.

### Cum fac să meargă difuzoarele + camera web pe Apple Studio Display-ul meu?

Te-ai gândi că totul ar trebui să meargă doar conectând USB-C, dar din păcate nu e cazul. Soluția pe care am găsit-o ca să meargă fiabil e folosirea [cablului WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Apoi difuzoarele și camera web merg ca unse.

Controlul luminozității pentru ecranele Apple (atât Studio, cât și XDR) e integrat, pe tastele obișnuite de luminozitate de pe tastatură. Vezi [monitoare](34-monitors.md#apple-displays).

## Fișiere

### Cum schimb unde se salvează capturile de ecran sau înregistrările de ecran?

Capturile de ecran salvate merg în `~/Pictures/Screenshots` în mod implicit. Ca să folosești alt director, adaugă asta într-un fișier sub `~/.config/uwsm/env.d/` (cum ar fi `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Poți face același lucru pentru înregistrările de ecran folosind `OMARCHY_SCREENRECORD_DIR`.

Omasnap, instrumentul de capturi de ecran, își creează automat directorul de capturi de ecran. Creează tu directorul de înregistrări de ecran, apoi repornește Omarchy ca oricare dintre schimbări să intre în vigoare.
