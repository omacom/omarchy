# Dvostruko pokretanje uz Windows

Omarchy možete instalirati uz Windows (ili drugi OS) na isti disk i pri pokretanju računala birati između njih. Omarchyju treba samo nedodijeljeni prostor, koji ćete dobiti smanjivanjem Windowsa. Omarchy strana šifrirana je točno kao kod instalacije na cijeli disk, pomoću LUKS-a, standardnog Linux šifriranja diska.

Cijeli postupak ima četiri koraka:

1. Isključite [BitLocker](#bitlocker) u Windowsu, ako je uključen.
2. [Oslobodite prostor](#making-space-on-windows) smanjivanjem Windows particije.
3. [Instalirajte Omarchy](#installing-omarchy) u slobodni prostor.
4. [Odaberite svoj OS](#choosing-your-os-at-boot) pri pokretanju.

Prije nego što počnete, napravite sigurnosnu kopiju svega što si ne možete priuštiti izgubiti. Promjena veličine particija rutinska je operacija, ali to je i dalje operacija na vašem disku.

## BitLocker

BitLocker je Windows šifriranje diska, a instalacijski program Omarchya zaustavit će se ako ga disk i dalje koristi. Zato ga prvo isključite:

1. U Windowsu isključite BitLocker za svaki pogon na tom disku u **Control Panel > BitLocker Drive Encryption** ili isključite **Settings > Privacy & security > Device encryption**.
2. Pričekajte da dešifriranje završi prije nego što smanjite volumen.

Obustava BitLockera ovdje nije dovoljna. (Obustava je ono što radite prije [postavljanja Secure Boota](49-security.md#windows-and-bitlocker), što je drugi posao.)

![Postavke Windowsa s isključenim šifriranjem uređaja](images/dual-boot-7.webp)

## Oslobađanje prostora u Windowsu

1. U izbornik Start upišite `disk management` i odaberite opciju **Create and format hard disk partitions**.

![Pretraživanje izbornika Start u Windowsu za "disk management"](images/dual-boot-1.webp)

2. Desnom tipkom miša kliknite Windows particiju i odaberite **Shrink Volume**.

![Desni klik na particiju C: u Upravljanju diskom i odabir Shrink Volume](images/dual-boot-2.webp)

3. Unesite iznos za koji želite smanjiti volumen. To će biti veličina vaše buduće instalacije Omarchya, uključujući njezinu particiju za pokretanje.

![Dijaloški okvir za smanjivanje s unesenih 51200 MB kao iznosom smanjenja](images/dual-boot-3.webp)

Kad završite, trebali biste vidjeti nešto ovako, gdje je odjeljak od 50GB mjesto na koje će se Omarchy instalirati u ovom primjeru.

![Upravljanje diskom prikazuje 50 GB nedodijeljenog prostora nakon particije C:](images/dual-boot-4.webp)

## Instalacija Omarchya

Pokrenite sustav s Omarchy USB sticka i prođite kroz instalacijski program kao u [Instalacija Omarchya](02-getting-started.md). Jedina razlika dolazi nakon što odaberete disk: nudi vam se opcija **Free space install**. Odaberite je kako instalacijski program ne bi izbrisao cijeli disk.

![Instalacijski program s odabranom opcijom "Free space install (alongside existing data)"](images/dual-boot-5.webp)

Potvrdite da sve izgleda dobro i pričekajte da instalacija završi kao i obično.

![Instalacijski program koji traži potvrdu za instalaciju Omarchya u 50 GB slobodnog prostora](images/dual-boot-6.webp)

## Odabir operativnog sustava pri pokretanju

Kako ćete birati između Omarchya i Windowsa ovisi o vašem bootloaderu, malom programu koji pokreće operativni sustav. Pokrenite `omarchy boot backend` da biste vidjeli koji imate:

| Što ispisuje | Kako doći do Windowsa |
| --- | --- |
| `systemd-boot` | Windows se sam pojavljuje u izborniku za pokretanje. Ako se izbornik ne pojavi, držite `Space` dok se računalo pokreće. Ako Windows nije na popisu, umjesto toga odaberite Windows Boot Manager iz vlastitog izbornika za pokretanje vašeg računala. |
| `limine` | Pokrenite `limine-scan` da biste dodali Windows u izbornik. Pritisnite bilo koju tipku čim se Limine pokrene da biste otvorili izbornik. |

## Ponovno uključivanje BitLockera

Ako kasnije ponovno uključite BitLocker, Windows pokrenite iz vlastitog izbornika za pokretanje vašeg računala, a ne iz Omarchyeva. Kad se pokrene iz Omarchyeva izbornika, Windows traži svoj ključ za oporavak BitLockera.

A ako nakon toga postavite Secure Boot, prije toga [obustavite BitLocker](49-security.md#windows-and-bitlocker).

## Ponovna instalacija Windowsa

Ako je ovo računalo isporučeno s Windowsom, njegov ključ proizvoda pohranjen je u firmwareu. Pokrenite `omarchy windows key` da biste ga ispisali, tako da možete ponovno aktivirati Windows ako ga ikada ponovno instalirate na ovom stroju.
