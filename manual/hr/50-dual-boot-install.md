# Instalacija s dvostrukim pokretanjem

Omarchy možete instalirati na jednu particiju uz Windows ili druge instalacije.

Ova metoda instalacije i dalje prema zadanim postavkama dolazi s LUKS šifriranjem za particiju, pa se zapravo ni po čemu ne razlikuje od instalacije na cijeli disk i jednostavno zahtijeva da na disku bude dostupnog slobodnog prostora.

## Oslobađanje prostora u sustavu Windows

Za instalaciju uz Windows u izbornik Start upišite `disk management` i odaberite opciju **Stvaranje i formatiranje particija tvrdog diska**.

 ![dual-boot-1](images/dual-boot-1.webp)

Ako Windows koristi BitLocker, prvo ga [isključite](#bitlocker). Zatim desnom tipkom miša kliknite particiju i odaberite **Smanji volumen**.

![dual-boot-2](images/dual-boot-2.webp)

 Unesite iznos za koji želite smanjiti volumen. Imajte na umu da će to biti veličina vaše buduće instalacije sustava Omarchy, uključujući particiju za pokretanje.

 ![dual-boot-3](images/dual-boot-3.webp)

Kada završite, trebali biste vidjeti nešto slično ovome, pri čemu je odjeljak od 50GB u ovom primjeru mjesto na koje ćemo instalirati Omarchy.

 ![dual-boot-4](images/dual-boot-4.webp)

## Instalacija sustava Omarchy

Postupak instalacije sustava Omarchy zapravo je isti kao i inače. Nakon što odaberete disk, dobit ćete opciju **Instalacija na slobodan prostor**. Odaberite tu opciju kako biste spriječili brisanje cijelog diska.

 ![dual-boot-5](images/dual-boot-5.webp)

Potvrdite da sve izgleda dobro i pričekajte da instalacija završi kao i inače.
 ![dual-boot-6](images/dual-boot-6.webp)

## Odabir operacijskog sustava pri pokretanju

Pokrenite `omarchy-boot-backend` kako biste vidjeli koji izbornik za pokretanje imate:

- **`systemd-boot`:** Windows se sam pojavljuje u izborniku. Ako se izbornik ne pojavi, držite `Space` dok se računalo pokreće. Ako Windows nije na popisu, umjesto toga odaberite Windows Boot Manager u vlastitom izborniku za pokretanje računala.
- **`limine`:** Pokrenite `limine-scan` kako biste Windows dodali u izbornik. Pritisnite bilo koju tipku čim se Limine pokrene kako biste otvorili izbornik.

## BitLocker

Instalacijski program zaustavlja se ako disk i dalje koristi BitLocker. U sustavu Windows isključite BitLocker za svaki pogon na tom disku u odjeljku **Upravljačka ploča > BitLocker Drive Encryption** ili isključite **Postavke > Privatnost i sigurnost > Šifriranje uređaja**. Pričekajte da dešifriranje završi prije nego što smanjite volumen. Obustava značajke BitLocker nije dovoljna.

 ![dual-boot-7](images/dual-boot-7.webp)

Ako kasnije ponovno uključite BitLocker, [obustavite ga](48-security.md#windows-and-bitlocker) prije postavljanja značajke Secure Boot.

## Ponovna instalacija sustava Windows

Ako je ovo računalo isporučeno sa sustavom Windows, njegov ključ proizvoda pohranjen je u firmveru. Pokrenite `omarchy windows key` kako biste ga ispisali, pa ćete moći ponovno aktivirati Windows ako ga ikada ponovno instalirate na ovo računalo.
