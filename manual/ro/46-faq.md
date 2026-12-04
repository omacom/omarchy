# FAQ

### Cum comut între aspectele de tastatură?

Alege aspectele dorite în _Configurare > Tastatură > Intrări de la tastatură_ din meniul Omarchy, apoi apasă `Super + I` pentru a trece pe rând prin ele, și `Super + Shift + I` pentru a merge înapoi. Bara îți arată aspectul curent odată ce ai mai mult de unul, și poți da clic pe el ca să comuți și așa. Vezi [Tastatură, mouse, trackpad](34-keyboard-mouse-trackpad.md) pentru mai multe detalii.

### Cum schimb formatul ceasului în format de 12 ore?

Dă clic dreapta pe ceasul din bară pentru a trece pe rând prin formatele obișnuite, inclusiv cele de 12 ore. Poți seta și formatul direct:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Aceasta va afișa Duminică 10:55 AM.

### Cum îmi schimb fusul orar?

Rulează _Configurare > Regiune > Fus orar_ în meniul Omarchy și alege din listă. Dacă fusul orar este corect, dar ceasul în sine s-a desincronizat, _Actualizare > Oră_ repornește sincronizarea orei pentru tine.

### Cum îmi schimb DNS-ul, cum îmi partajez Wi-Fi-ul sau cum îmi verific viteza conexiunii?

Toate acestea se găsesc în [rețea](35-networking.md).

### Cum verific cât de rapid este discul meu?

_Declanșator > Test de viteză > Test de viteză disc_ măsoară viteza în timp real de citire și scriere pe unitatea ta, sau `omarchy disk speedtest` din terminal.

### Cum adaug o imprimantă?

Imprimarea este configurată și funcționează din start, iar fiecare imprimantă o adaugi singur din _Setări de imprimare_ în lansatorul de aplicații (`Super + Alt + Space`).

Alege _Adaugă_ și lasă-i un moment să caute: o imprimantă conectată prin USB și majoritatea imprimantelor de rețea sunt găsite pentru tine. Dacă a ta nu este în listă, alege _Imprimantă de rețea > Internet Printing Protocol (ipp)_ și introdu adresa ei — ecranul propriu al imprimantei sau pagina ei web îți va spune care este, de obicei ceva de genul `192.168.1.50` cu o coadă `ipp/print`. _Înainte_ îți oferă apoi un driver, unde o imprimantă modernă funcționează cel mai bine cu profilul fără driver _IPP Everywhere_, iar una mai veche vrea driverul propriu al modelului.

Dă clic dreapta pe o imprimantă și alege _Setează ca implicită_ ca să alegi la care apelează prima dată aplicațiile tale, și _Proprietăți_ ca să setezi formatul hârtiei, imprimarea față-verso și calitatea.

Descoperirea automată, prin care imprimantele din rețea apar fără să fie adăugate, este dezactivată temporar cât timp este refăcută, motiv pentru care primul pas de mai sus îți aparține ție, nu este automat. Imprimarea într-un fișier PDF funcționează fără nicio imprimantă.

### Cum schimb unde se salvează capturile de ecran sau înregistrările de ecran?

Capturile de ecran salvate merg în `~/Pictures/Screenshots` în mod implicit. Ca să folosești alt director, adaugă aceasta într-un fișier din `~/.config/uwsm/env.d/` (precum `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Poți face același lucru pentru înregistrările de ecran folosind `OMARCHY_SCREENRECORD_DIR`.

Omasnap își creează automat directorul pentru capturi de ecran. Creează singur directorul pentru înregistrări de ecran, apoi repornește Omarchy pentru ca oricare dintre modificările de mediu să intre în vigoare.

### Cum fac să funcționeze difuzoarele + webcamul pe Apple Studio Display-ul meu?

Ai crede că totul ar trebui să funcționeze pur și simplu conectând USB C, dar din păcate nu este cazul. Soluția pe care am găsit-o ca să funcționeze fiabil este folosirea [cablului WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Apoi difuzoarele și webcamul funcționează de minune.

Ține minte că ai control integrat al luminozității în Omarchy pentru ecranele Apple (atât Studio, cât și XDR) folosind butoanele obișnuite de luminozitate de pe tastatură.

### Cum scap de tot software-ul suplimentar?

Dacă nu vrei programe precum Obsidian sau LibreOffice sau oricare dintre celelalte lucruri preinstalate, le poți elimina foarte ușor.

Rulează _Elimină > Pachet_ ca să vezi fiecare pachet instalat. Apoi poți selecta orice pachet vrei să-l elimini cu tab, și poți începe eliminarea a tot ce ai selectat cu return.

Și poți folosi _Elimină > Aplicație web_ din meniul Omarchy ca să elimini oricare dintre aplicațiile web preinstalate pe care nu le vrei.

Sau rulează _Elimină > Preinstalate_ ca să măturii dintr-o dată toate extraurile preinstalate — aplicații web, TUI-uri și aplicații opționale. Tastele rapide care le lansau dispar odată cu ele, așa că rămâi cu o tablă curată de combinații pe care să o umpli cu ale tale în `~/.config/hypr/bindings.lua`.

---

Pentru erori și lucruri stricate, vezi [secțiunea Depanare](45-troubleshooting.md).
