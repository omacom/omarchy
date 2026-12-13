# Întrebări frecvente

Răspunsuri scurte la întrebările pe care le pun oamenii în primele săptămâni, cu un link către capitolul care conține povestea completă. Dacă ceva este stricat, mai degrabă decât necunoscut, vezi [Depanare](50-troubleshooting.md).

## Prima zi

### Cum deschid meniul sau pornesc o aplicație?

Apasă `Super + Space`. Asta deschide meniul Omarchy, care este și lansatorul de aplicații: începe să tastezi numele unei aplicații și apasă `Enter`. `Super + Alt + Space` afișează fiecare aplicație ca o grilă. Vezi [ferestre și spații de lucru](08-navigation.md).

### Cum închid o fereastră?

`Super + W`. Vezi [ferestre și spații de lucru](08-navigation.md) pentru mutare, redimensionare și restul.

### Cum văd toate scurtăturile de tastatură?

`Super + K` le afișează pe ecran pe toate cele principale. Vezi [scurtături de tastatură](10-hotkeys.md) pentru referința completă.

### Cum instalez o aplicație?

Alege _Instalare > Pachet_ în meniul Omarchy și tastează numele ei. Dacă nu este acolo, încearcă _Instalare > AUR_. Vezi [instalarea și eliminarea software-ului](17-other-packages.md).

### Cum scap de tot software-ul suplimentar?

Dacă nu vrei programe precum Obsidian sau LibreOffice sau oricare dintre celelalte lucruri preinstalate, le poți elimina foarte ușor:

- **Câte un pachet pe rând:** rulează _Eliminare > Pachet_ pentru a vedea fiecare pachet care este instalat. Selectează orice ai vrea să elimini cu `Tab`, apoi elimină tot ce ai selectat cu `Return`.
- **Aplicații web:** folosește _Eliminare > Aplicație web_ pentru a elimina oricare dintre aplicațiile web preinstalate pe care nu le vrei.
- **Totul dintr-o dată:** rulează _Eliminare > Preinstalări_ pentru a mătura toate extra-urile preinstalate (aplicații web, TUI-uri și aplicații opționale) dintr-o singură mișcare. Scurtăturile de tastatură care le lansau dispar odată cu ele, așa că rămâi cu o tablă curată de combinații pe care să o umpli cu ale tale sub _Configurare > Tastatură > Combinații de taste_.

### Cum anulez o actualizare care a mers prost?

Repornește din instantaneul pe care Omarchy l-a făcut înainte de actualizare. Vezi [instantanee de sistem](48-system-snapshots.md).

### Cum îmi schimb parola?

_Actualizare > Parolă_ în meniul Omarchy îți schimbă parola de autentificare și parola discului împreună. Vezi [securitate](49-security.md#changing-your-passwords).

### Cum rulez Omarchy alături de Windows?

Vezi [pornire duală cu Windows](04-dual-boot-install.md). Pentru a rula Windows în interiorul Omarchy în schimb, vezi [Windows VM](24-windows-vm.md).

## Tastatură, ceas și regiune

### Cum comut între dispunerile de tastatură?

Alege dispunerile pe care le vrei sub _Configurare > Tastatură > Intrări de tastatură_ în meniul Omarchy, apoi apasă `Super + I` pentru a le parcurge ciclic, și `Super + Shift + I` pentru a merge înapoi. Bara de sus îți arată dispunerea curentă odată ce ai mai multe, și poți face clic pe ea pentru a comuta și așa. Vezi [Tastatură, Mouse, Trackpad](35-keyboard-mouse-trackpad.md).

### Cum schimb formatul ceasului la 12 ore?

Fă clic dreapta pe ceasul din bara de sus pentru a parcurge ciclic formatele obișnuite, inclusiv cele de 12 ore. Poți seta formatul și direct:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Acest lucru va afișa Duminică 10:55 AM.

### Cum îmi schimb fusul orar?

Rulează _Configurare > Regiune > Fus orar_ în meniul Omarchy și alege din listă. Dacă fusul orar este corect, dar ceasul în sine a deviat, _Actualizare > Oră_ repornește sincronizarea orei pentru tine.

## Rețea și discuri

### Cum îmi schimb DNS, îmi partajez Wi-Fi-ul sau îmi verific viteza conexiunii?

DNS este sub _Configurare > Rețea > DNS_, _Configurare > Rețea > Cod QR_ afișează un cod pe care un telefon îl poate scana pentru a se conecta la Wi-Fi-ul tău, și _Declanșare > Test de viteză > Test de viteză rețea_ îți măsoară conexiunea. Vezi [rețea](36-networking.md).

### Cum verific cât de rapid este discul meu?

_Declanșare > Test de viteză > Test de viteză disc_ măsoară viteza live de citire și scriere pe unitatea ta, sau `omarchy disk speedtest` din terminal.

## Imprimante și afișaje

### Cum adaug o imprimantă?

Imprimarea este configurată și rulează direct din cutie, dar imprimantele din rețea nu apar singure, așa că adaugi fiecare dintre ele singur:

1. Deschide _Setări imprimare_ din grila de aplicații (`Super + Alt + Space`).
2. Alege _Adaugă_, și acordă-i un moment să caute. O imprimantă conectată prin USB, și majoritatea imprimantelor de rețea, sunt găsite pentru tine.
3. Dacă a ta nu este în listă, alege _Imprimantă de rețea > Internet Printing Protocol (ipp)_ și introdu adresa ei. Afișajul propriu al imprimantei sau pagina ei web îți vor spune ce este, de obicei ceva de genul `192.168.1.50` cu o coadă de `ipp/print`.
4. Alege _Înainte_ și alege un driver. O imprimantă modernă funcționează cel mai bine pe profilul fără driver _IPP Everywhere_, iar una mai veche vrea driverul propriu al modelului.

Fă clic dreapta pe o imprimantă și alege _Setează ca implicită_ pentru a alege pe care o folosesc aplicațiile tale prima dată, și _Proprietăți_ pentru a seta dimensiunea hârtiei, duplex și calitatea.

Imprimarea într-un fișier PDF funcționează fără nicio imprimantă deloc.

### Cum fac să funcționeze difuzoarele + webcam-ul pe Apple Studio Display-ul meu?

Ai crede că ar trebui să funcționeze totul doar conectând USB-C, dar din păcate nu este cazul. Soluția pe care am găsit-o pentru a face să funcționeze fiabil este utilizarea [cablului WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Apoi difuzoarele și webcam-ul funcționează ca un farmec.

Controlul luminozității pentru afișajele Apple (atât Studio, cât și XDR) este încorporat, pe tastele obișnuite de luminozitate de la tastatură. Vezi [monitoare](34-monitors.md#apple-displays).

## Fișiere

### Cum schimb unde sunt salvate capturile de ecran sau înregistrările de ecran?

Capturile de ecran salvate merg în `~/Pictures/Screenshots` în mod implicit. Pentru a folosi alt director, adaugă acest lucru într-un fișier sub `~/.config/uwsm/env.d/` (cum ar fi `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Poți face același lucru pentru înregistrările de ecran folosind `OMARCHY_SCREENRECORD_DIR`.

Omasnap, instrumentul pentru capturi de ecran, își creează automat directorul de capturi de ecran. Creează directorul pentru înregistrări de ecran singur, apoi repornește Omarchy pentru ca oricare dintre schimbări să intre în vigoare.
