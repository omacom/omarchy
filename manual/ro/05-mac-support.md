# Suport pentru Mac

Omarchy rulează pe ambele tipuri de Mac, dar cele două instalări au puține lucruri în comun:

- **[Mac-uri cu Apple Silicon](#omarchy-for-apple-silicon)** (M1, M2, M3 și MacBook Neo) se instalează din macOS, iar Omarchy trăiește alături de macOS.
- **[Mac-uri Intel](#intel-macs)** se instalează de pe un stick USB ca un PC, iar Omarchy înlocuiește macOS.

Ai primit o notificare despre Omarchy Mac? Mergi la [Vii de la Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy pentru Apple Silicon

Omarchy pentru Apple Silicon este o soluție oficială Omacom. Se instalează alături de macOS, iar tu alegi între cele două când pornește Mac-ul tău.

Rulează pe aceste Mac-uri:

| Mac | Cipuri |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Mac-urile M4 și cele mai noi nu sunt încă acceptate. Suportul pentru M4 este în testare pe canalul edge și urmează. Programul de instalare îți verifică Mac-ul înainte să schimbe ceva.

Pe orice Mac cu Apple Silicon, inclusiv M4 și cele mai noi, poți rula Omarchy într-o mașină virtuală cu [Try Omarchy](https://github.com/omacom/try-omarchy).

### De ce ai nevoie

- macOS 15 Sequoia sau o versiune ulterioară și un cont de administrator
- Spațiu liber pe disc pentru Omarchy. Programul de instalare sugerează o dimensiune și te lasă să o schimbi.
- O copie de rezervă a Mac-ului tău, alimentare și o conexiune la internet. Instalarea descarcă mai mulți gigaocteți.

### Instalare

Instalezi din macOS. macOS rămâne pe disc și nu ai nevoie de o unitate USB.

1. Obține programul de instalare Omarchy. Fie îl instalezi cu [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Sau îl descarci de la [omarchy.org](https://omarchy.org/#install) și îl deschizi.

2. Rulează programul de instalare. Îți verifică Mac-ul, îți arată planul și face loc pentru Omarchy micșorând partiția macOS.
3. Când prima etapă s-a terminat, încheie configurarea în macOS Recovery, așa cum te ghidează programul de instalare: oprește Mac-ul, ține apăsat butonul de pornire până apare "Loading startup options", alege Omarchy și urmează pașii.
4. La prima pornire, alege parola care criptează discul Omarchy. Nu există cheie de recuperare: dacă uiți parola, fișierele tale din Omarchy nu pot fi recuperate.

### Comutarea între Omarchy și macOS

Oprește Mac-ul, apoi ține apăsat butonul de pornire până apar opțiunile de pornire și alege una.

### Bine de știut

- Pe MacBook-urile M1 și M2, trezește Mac-ul din repaus deschizând capacul sau apăsând butonul de pornire.
- Instalările noi încep pe [canalul](47-updates.md#four-channels) edge. Există un canal stabil ca pe orice altă mașină Omarchy: comută din _Update > Channel_ în meniul Omarchy.
- Hibernarea și Secure Boot nu sunt disponibile pe Mac-urile cu Apple Silicon.
- Întrebări sau probleme: întreabă pe [Discord](https://discord.gg/tXFUdasqhY).

[README-ul programului de instalare](https://github.com/omacom/omarchy-mac-installer#readme) acoperă canalele de lansare, actualizarea programului de instalare și eliminarea Omarchy.

## Mac-uri Intel

Într-un test simplu, un MacBook Pro din 2019 a câștigat 36% performanță doar instalând Omarchy.

![Aceeași suită de teste terminând în 396 de secunde pe macOS și 253 de secunde pe Omarchy](images/macbook-omarchy.webp)

Pe un Mac Intel, Omarchy trebuie să fie **singurul** sistem de operare instalat. În timpul instalării, unitatea este ștearsă, iar macOS nu va mai putea fi pornit. Poți totuși restaura macOS mai târziu prin Internet Recovery, dacă vrei.

### Instalarea pe un Mac Intel

Citește mai întâi [Instalarea Omarchy](02-getting-started.md) și pregătește-ți stickul USB cu ISO-ul x86. Apoi sunt două părți specifice Mac-ului: să permiți Mac-ului să pornească de pe USB și pornirea de pe stick.

#### 1. Dezactivează Secure Boot

Secure Boot de la Apple trebuie să fie oprit pentru a porni atât stickul USB, cât și Omarchy în sine:

1. Oprește-ți Mac-ul.
2. Pornește-l și apasă și ține apăsat _imediat_ `Cmd + R` până vezi că apare ecranul de încărcare.
3. Selectează-ți utilizatorul și introdu parola dacă ți se cere.
4. Odată ajuns în ecranul de recuperare, alege _Utilities > Startup Security Utility_ din bara de meniu.
5. Introdu parola când ți se cere să te autentifici.
6. Alege **No Security** dintre opțiunile Secure Boot.
7. Alege **Allow booting from external or removable media** dintre opțiunile External Boot.

#### 2. Pornește instalarea

1. Introdu stickul USB.
2. Repornește-ți Mac-ul și apasă și ține apăsat _imediat_ `Option` până vezi un ecran cu dispozitive de pornire.
3. Selectează dispozitivul portocaliu EFI Boot.
4. Continuă cu [instalarea ca de obicei](02-getting-started.md).

Programul de instalare detectează hardware-ul Mac și aplică automat corecțiile necesare:

- Drivere și firmware Broadcom Wi-Fi.
- Driverul pentru camera FaceTime HD pe mașinile cu Broadcom 1570. Firmware-ul său este descărcat de la Apple odată ce Mac-ul este online, deoarece programul de instalare funcționează offline.
- Driverul pentru tastatura SPI pe modelele MacBook care au nevoie de el și o corecție pentru suspendarea NVMe pentru aceleași modele.

### Ce Mac-uri Intel funcționează și cât de bine

Ce funcționează depinde mai ales de cipul de securitate Apple pe care îl are Mac-ul.

| Mac | Model | Cip | La ce să te aștepți |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2011) | A1278 (MacBookPro8,1) | None | Configurat automat |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Touch Bar și sunetul nu funcționează |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Touch Bar și sunetul nu funcționează |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Touch Bar și sunetul nu funcționează |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | None | Vezi [mai jos](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Configurat automat |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | Configurat automat |
| MacBook Pro 15-inch (2018) | A1990 | T2 | Configurat automat |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | Configurat automat |
| Mac mini (2018) | A1998 | T2 | Configurat automat |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | Configurat automat |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | Configurat automat |
| MacBook Pro 15-inch (2019) | A1990 | T2 | Configurat automat |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Configurat automat |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | Configurat automat |
| MacBook Pro 15-inch (2020) | A1990 | T2 | Configurat automat |

Cipul T1 a fost folosit doar în modelele MacBook Pro de primă generație cu Touch Bar, de la sfârșitul lui 2016. Cipul T2 a urmat în 2017 și a durat până la trecerea la Apple Silicon în 2020.

Pe modelele T2, programul de instalare configurează automat kernelul `linux-t2` corectat, configurația audio T2, firmware-ul Broadcom Wi-Fi/Bluetooth de la Apple și controlul ventilatoarelor prin `t2fanrd`. Touch Bar rulează pe suportul de tip Boot Camp integrat în kernel.

Comunitatea lucrează constant la lacunele rămase, așa că, dacă una dintre ele este o problemă pentru tine, alătură-te #omarchy-on-other pe [Discord](https://discord.gg/tXFUdasqhY) și vezi dacă există o corecție actualizată.

#### iMac Retina 5K (2017)

IMac-ul de 27 de inchi din 2017 nu are cip T2, așa că programul de instalare îl configurează ca pe celelalte Mac-uri Intel. Are aceste probleme cunoscute:

- Ecranul nu rulează la rezoluția sa nativă 5120×2880: panoul este format din două plăci, iar driverul standard aprinde doar una.
- Sunetul nu funcționează.
- Controlul luminozității nu are niciun efect.
- Repausul blochează mașina și doar o repornire de la alimentare o recuperează.

Un program de corectare al comunității pentru acest model repară ecranul, sunetul și luminozitatea: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### Camera FaceTime HD

Două lucruri pe care trebuie să le știi despre camera integrată pe Mac-urile Intel:

**Funcționează doar după ce Mac-ul a fost online.** Firmware-ul camerei este descărcat de la Apple. Descărcarea începe la pornire și este reîncercată la fiecare 15 minute cât timp rețeaua este problema; dacă fișierul de la Apple s-a schimbat, se oprește și așteaptă o actualizare Omarchy. Dacă nu apare camera:

| Comandă | Ce face |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Spune de ce a eșuat descărcarea |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Încearcă din nou descărcarea |

Dacă descărcarea s-a terminat, dar camera tot nu este acolo, repornește pentru a încărca driverul.

**Închide aplicațiile care folosesc camera înainte să hibernezi.** Driverul camerei blochează mașina dacă este încărcat când Mac-ul hibernează, așa că Omarchy îl descarcă mai întâi, iar el nu poate fi descărcat cât timp o aplicație ține camera deschisă. În acel caz, hibernarea este anulată cu o notificare care numește aplicația: închide-o și hibernează din nou. Asta include hibernarea automată la baterie critică și suspend-then-hibernate, care este refuzată înainte să suspende. Suspendarea obișnuită este refuzată chiar de driver cât timp camera este deschisă, fără notificare.

## Vii de la Omarchy Mac

Omarchy Mac, vechiul Omarchy pentru Mac-uri cu Apple Silicon, face acum parte din Omarchy pentru Apple Silicon, iar fiecare Mac care l-a rulat este acceptat. Instalarea ta actuală continuă să ruleze, iar pachetele sale de sistem se actualizează în continuare, dar nu mai primește actualizări Omarchy.

Nu există termen limită și nici actualizare pe loc: faci copie de rezervă, elimini vechea instalare, instalezi de la zero și restaurezi. Pașii de la 2 la 5 au loc în macOS, așa că deschide această pagină pe telefon înainte să repornești.

1. **Fă copie de rezervă din Omarchy, în afara Mac-ului.** Eliminarea vechii instalări o șterge, iar macOS nu poate citi discul Omarchy. Copiază-ți folderul personal pe o unitate externă sau pe alt computer, inclusiv cheile SSH și GPG, profilurile de browser și munca neîmpinsă. Salvează-ți lista de pachete cu `pacman -Qqe > ~/packages.txt`. Fă copie de rezervă și pentru macOS, deoarece atât eliminarea, cât și instalarea îi redimensionează discul.
2. **Pornește-ți Mac-ul în macOS.** Oprește-l, ține apăsat butonul de pornire până apar opțiunile de pornire și alege macOS.
3. **Instalează programul de instalare Omarchy** așa cum se arată în [Instalare](#installing).
4. **Elimină vechea instalare.** Deschide programul de instalare Omarchy și alege _Installation > Remove Omarchy_. Îți arată ce va șterge și returnează spațiul către macOS. Dacă nu îți recunoaște instalarea, se oprește fără să schimbe discul. Cere ajutor pe [Discord](https://discord.gg/tXFUdasqhY) în loc să ștergi partițiile manual, ceea ce poate șterge macOS.
5. **Instalează Omarchy pentru Apple Silicon** cu programul de instalare.
6. **Restaurează-ți fișierele.** Readu-ți setările bucată cu bucată în loc să copiezi tot `~/.config` peste noile valori implicite, deoarece setările vechi le pot suprascrie.
