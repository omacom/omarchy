# Dvostruko pokretanje s Windowsima

Omarchy možete instalirati uz Windows (ili drugi OS) na istom disku i pri pokretanju računala birati između njih. Omarchyju je potreban samo nedodijeljeni prostor, koji ćete dobiti smanjivanjem Windows particije. Strana s Omarchyjem šifrirana je točno kao kod instalacije na cijeli disk, s LUKS-om, standardnom Linuxovom enkripcijom diska.

Cijeli se postupak sastoji od četiri koraka:

1. U Windowsima isključite [BitLocker](#bitlocker), ako je uključen.
2. [Napravite prostor](#making-space-on-windows) smanjivanjem Windows particije.
3. [Instalirajte Omarchy](#installing-omarchy) u slobodni prostor.
4. [Odaberite OS](#choosing-your-os-at-boot) pri pokretanju.

Prije nego što počnete, napravite sigurnosnu kopiju svega što si ne možete priuštiti izgubiti. Promjena veličine particija rutinski je posao, ali to je i dalje operacija na vašem disku.

## BitLocker

BitLocker je Windowsova enkripcija diska, a instalacijski program Omarchya zaustavit će se ako je disk i dalje koristi. Zato je prvo isključite:

1. U Windowsima isključite BitLocker za svaki pogon na tom disku u **Control Panel > BitLocker Drive Encryption** ili isključite **Settings > Privacy & security > Device encryption**.
2. Pričekajte dok dešifriranje ne završi prije nego što smanjite volumen.

Obustava BitLockera ovdje nije dovoljna. (Obustavu radite prije [postavljanja Secure Boota](49-security.md#windows-and-bitlocker), a to je drugačiji posao.)

![Postavke Windowsa s isključenom enkripcijom uređaja](images/dual-boot-7.webp)

## Priprema prostora u Windowsima

1. U izbornik Start upišite `disk management` i odaberite opciju za **Create and format hard disk partitions**.

   ![Pretraživanje izbornika Start u Windowsima za "disk management"](images/dual-boot-1.webp)

2. Desnom tipkom miša kliknite Windows particiju i odaberite **Shrink Volume**.

   ![Klik desnom tipkom miša na particiju C: u Upravljanju diskom i odabir Shrink Volume](images/dual-boot-2.webp)

3. Unesite iznos za koji želite smanjiti volumen. To će biti veličina vaše buduće instalacije Omarchya, uključujući njezinu particiju za pokretanje.

   ![Dijaloški okvir Shrink s 51200 MB unesenima kao iznosom za smanjenje](images/dual-boot-3.webp)

Kad završite, trebali biste vidjeti nešto slično ovome, gdje je odjeljak od 50 GB u ovom primjeru prostor u koji će se instalirati Omarchy.

![Upravljanje diskom koje prikazuje 50 GB nedodijeljenog prostora iza particije C:](images/dual-boot-4.webp)

## Instalacija Omarchya

Pokrenite računalo s Omarchy USB memorije i prođite kroz instalacijski program kao u [Instalacija Omarchya](02-getting-started.md). Jedina razlika dolazi nakon što odaberete disk: nudi vam se opcija **Free space install**. Odaberite je kako instalacijski program ne bi obrisao cijeli disk.

![Instalacijski program s odabranom opcijom "Free space install (alongside existing data)"](images/dual-boot-5.webp)

Provjerite izgleda li sve dobro i pričekajte da instalacija završi kao i obično.

![Instalacijski program koji traži potvrdu za instalaciju Omarchya u 50 GB slobodnog prostora](images/dual-boot-6.webp)

## Odabir OS-a pri pokretanju

Način na koji birate između Omarchya i Windowsa ovisi o vašem bootloaderu, malom programu koji pokreće operativni sustav. Pokrenite `omarchy boot backend` da vidite koji imate:

| Ispiše | Kako doći do Windowsa |
| --- | --- |
| `systemd-boot` | Windows se sam pojavljuje u izborniku za pokretanje. Ako se izbornik ne pojavi, držite `Space` dok se računalo pokreće. Ako Windows nije na popisu, umjesto toga odaberite Windows Boot Manager iz vlastitog izbornika za pokretanje računala. |
| `limine` | Pokrenite `limine-scan` da dodate Windows u izbornik. Pritisnite bilo koju tipku čim se Limine pokrene da otvorite izbornik. |

## Ponovno uključivanje BitLockera

Ako BitLocker kasnije ponovno uključite, pokrenite Windows iz vlastitog izbornika za pokretanje računala, a ne iz Omarchyjeva. Kad se pokrene iz Omarchyjeva izbornika, Windows traži svoj ključ za oporavak BitLockera.

A ako nakon toga postavite Secure Boot, prije toga [obustavite BitLocker](49-security.md#windows-and-bitlocker).

## Ponovna instalacija Windowsa

Ako je ovo računalo isporučeno s Windowsima, njegov ključ proizvoda pohranjen je u firmveru. Pokrenite `omarchy windows key` da ga ispišete, kako biste Windows mogli ponovno aktivirati ako ga ikad ponovno instalirate na ovom stroju.
