# FAQ

Răspunsuri scurte la întrebările pe care le pun oamenii în primele săptămâni, cu un link către capitolul care conține întreaga poveste. Dacă ceva e stricat, nu necunoscut, vezi [Depanare](50-troubleshooting.md).

## Prima zi

### Cum deschid meniul sau pornesc o aplicație?

Apasă `Super + Space`. Asta deschide meniul Omarchy, care e și lansatorul de aplicații: începe să tastezi numele unei aplicații și apasă `Enter`. `Super + Alt + Space` arată fiecare aplicație sub formă de grilă. Vezi [ferestre și spații de lucru](08-navigation.md).

### Cum închid o fereastră?

`Super + W`. Vezi [ferestre și spații de lucru](08-navigation.md) pentru mutare, redimensionare și restul.

### Cum văd toate tastele rapide?

`Super + K` le arată pe cele principale pe ecran. Vezi [taste rapide](10-hotkeys.md) pentru referința completă.

### Cum instalez o aplicație?

Alege _Install > Package_ în meniul Omarchy și tastează-i numele. Dacă nu e acolo, încearcă _Install > AUR_. Vezi [instalarea și eliminarea software-ului](17-other-packages.md).

### Cum scap de tot software-ul suplimentar?

Dacă nu vrei programe ca Obsidian sau LibreOffice sau oricare dintre celelalte lucruri preinstalate, le poți elimina foarte ușor:

- **Câte un pachet pe rând:** rulează _Remove > Package_ ca să vezi fiecare pachet instalat. Selectează cu `Tab` orice pachet pe care vrei să-l elimini, apoi elimină tot ce ai selectat cu `Return`.
- **Aplicații web:** folosește _Remove > Web App_ ca să elimini orice aplicație web preinstalată pe care n-o vrei.
- **Totul dintr-o dată:** rulează _Remove > Preinstalls_ ca să elimini dintr-o mișcare toate extra-urile preinstalate (aplicații web, TUI-uri și aplicații opționale). Tastele rapide care le lansau dispar odată cu ele, așa că rămâi cu o tablă curată de combinații pe care să le umpli cu ale tale sub _Setup > Keyboard > Keybindings_.

### Cum anulez o actualizare care n-a mers bine?

Pornește înapoi în snapshot-ul pe care Omarchy l-a făcut înainte de actualizare. Vezi [snapshot-uri de sistem](48-system-snapshots.md).

### Cum îmi schimb parola?

_Update > Password_ în meniul Omarchy îți schimbă împreună parola de autentificare și parola de disc. Vezi [securitate](49-security.md#changing-your-passwords).

### Cum rulez Omarchy alături de Windows?

Vezi [dual boot cu Windows](04-dual-boot-install.md). Ca să rulezi Windows în interiorul Omarchy în schimb, vezi [Windows VM](24-windows-vm.md).

## Tastatură, ceas și regiune

### Cum comut între configurațiile de tastatură?

Alege configurațiile pe care le vrei sub _Setup > Keyboard > Layouts_ în meniul Omarchy, apoi apasă `Super + I` ca să treci ciclic prin ele și `Super + Shift + I` ca să mergi înapoi. Bara de sus îți arată configurația curentă odată ce ai mai multe, și poți da clic pe ea ca să schimbi și de acolo. Vezi [Tastatură, mouse, trackpad](35-keyboard-mouse-trackpad.md).

### Cum schimb formatul ceasului la 12 ore?

Dă clic dreapta pe ceasul din bara de sus ca să treci ciclic prin formatele comune, inclusiv cele de 12 ore. Poți seta formatul și direct:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Asta va afișa Duminică 10:55 AM.

### Cum îmi schimb fusul orar?

Rulează _Setup > Region > Timezone_ în meniul Omarchy și alege din listă. Dacă fusul orar e corect, dar ceasul în sine a deviat, _Update > Time_ repornește sincronizarea timpului pentru tine.

## Rețea și discuri

### Cum îmi schimb DNS-ul, cum partajez Wi-Fi-ul sau cum verific viteza conexiunii?

DNS-ul e sub _Setup > Network > DNS_, _Setup > Network > QR Code_ arată un cod pe care un telefon îl poate scana ca să se conecteze la Wi-Fi-ul tău, iar _Trigger > Speed Test > Network_ îți măsoară conexiunea. Vezi [rețea](36-networking.md).

### Cum verific cât de rapid e discul meu?

_Trigger > Speed Test > Disk_ măsoară în timp real viteza de citire și de scriere pe unitatea ta, sau `omarchy disk speedtest` din terminal.

## Imprimante și ecrane

### Cum adaug o imprimantă?

Imprimarea e configurată și rulează direct din cutie, dar imprimantele din rețea nu apar singure, așa că le adaugi pe fiecare tu însuți:

1. Deschide _Print Settings_ din grila de aplicații (`Super + Alt + Space`).
2. Alege _Add_ și lasă-i un moment să caute. O imprimantă conectată prin USB și majoritatea imprimantelor de rețea sunt găsite pentru tine.
3. Dacă a ta nu e în listă, alege _Network Printer > Internet Printing Protocol (ipp)_ și introdu-i adresa. Ecranul imprimantei sau pagina ei web îți va spune care e, de obicei ceva de genul `192.168.1.50` cu o coadă de `ipp/print`.
4. Alege _Forward_ și alege un driver. O imprimantă modernă funcționează cel mai bine pe profilul fără driver _IPP Everywhere_, iar una mai veche vrea driverul propriu al modelului.

Dă clic dreapta pe o imprimantă și alege _Set as Default_ ca să alegi la care apelează aplicațiile tale prima dată și _Properties_ ca să setezi dimensiunea hârtiei, duplexul și calitatea.

Imprimarea într-un fișier PDF funcționează fără nicio imprimantă.

### Cum fac să funcționeze difuzoarele + camera web pe Apple Studio Display-ul meu?

Ai crede că ar trebui să funcționeze totul doar conectând USB-C, dar din păcate nu e cazul. Soluția pe care am găsit-o ca să funcționeze fiabil este folosirea [cablului WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Apoi difuzoarele și camera web funcționează ca prin farmec.

Controlul luminozității pentru ecranele Apple (atât Studio, cât și XDR) e integrat, pe tastele obișnuite de luminozitate de pe tastatură. Vezi [monitoare](34-monitors.md#apple-displays).

## Fișiere

### Cum schimb unde se salvează capturile de ecran sau înregistrările de ecran?

Capturile de ecran salvate merg în `~/Pictures/Screenshots` implicit. Ca să folosești alt director, adaugă asta într-un fișier de sub `~/.config/uwsm/env.d/` (cum ar fi `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Poți face același lucru pentru înregistrările de ecran folosind `OMARCHY_SCREENRECORD_DIR`.

Omasnap, instrumentul pentru capturi de ecran, își creează automat directorul pentru capturi de ecran. Creează tu însuți directorul pentru înregistrări de ecran, apoi repornește Omarchy ca oricare dintre schimbări să intre în vigoare.
