# Instalacija s dvostrukim pokretanjem

Omarchy možete instalirati na jednu particiju uz Windows ili druge instalacije.

Ovaj način instalacije i dalje šifrira particiju pomoću LUKS-a, pa se zapravo ne razlikuje od instalacije na cijeli disk i jednostavno zahtijeva da na disku bude dostupan slobodan prostor.

## Oslobađanje prostora u Windowsu

Da biste instalirali uz Windows, upišite `disk management` u izbornik Start i odaberite opciju **Stvaranje i formatiranje particija tvrdog diska**.

 ![dual-boot-1](images/dual-boot-1.webp)

Ako Windows koristi BitLocker, prvo ga [isključite](#bitlocker). Zatim desnom tipkom miša kliknite particiju i odaberite **Smanji volumen**.

![dual-boot-2](images/dual-boot-2.webp)

 Unesite količinu za koju želite smanjiti volumen. Imajte na umu da će to biti veličina vaše buduće instalacije Omarchyja, uključujući particiju za pokretanje.

 ![dual-boot-3](images/dual-boot-3.webp)

Kada završite, trebali biste vidjeti nešto poput ovoga, pri čemu je odjeljak od 50 GB mjesto na koje ćemo u ovom primjeru instalirati Omarchy.

 ![dual-boot-4](images/dual-boot-4.webp)

## Instalacija Omarchyja

Postupak instalacije Omarchyja zapravo je isti kao i obično. Nakon što odaberete disk, dobit ćete opciju **Instalacija na slobodan prostor**. Odaberite tu opciju kako biste spriječili brisanje cijelog diska.

 ![dual-boot-5](images/dual-boot-5.webp)

Potvrdite da sve izgleda dobro i pričekajte da instalacija završi kao i obično.
 ![dual-boot-6](images/dual-boot-6.webp)

## Odabir operativnog sustava pri pokretanju

Pokrenite `omarchy-boot-backend` da biste vidjeli koji izbornik za pokretanje imate:

- **`systemd-boot`:** Windows se sam pojavljuje u izborniku. Ako se izbornik ne pojavi, držite `Space` dok se računalo pokreće. Ako Windows nije na popisu, umjesto toga odaberite Windows Boot Manager iz vlastitog izbornika za pokretanje vašeg računala.
- **`limine`:** Pokrenite `limine-scan` da biste dodali Windows u izbornik. Pritisnite bilo koju tipku čim se Limine pokrene da biste otvorili izbornik.

## BitLocker

Instalacijski program zaustavlja se ako disk i dalje koristi BitLocker. U Windowsu isključite BitLocker za svaki pogon na tom disku u **Upravljačka ploča > BitLocker šifriranje pogona** ili isključite **Postavke > Privatnost i sigurnost > Šifriranje uređaja**. Pričekajte dok dešifriranje ne završi prije nego što smanjite volumen. Obustavljanje BitLockera nije dovoljno.

 ![dual-boot-7](images/dual-boot-7.webp)

Ako kasnije ponovno uključite BitLocker, pokrenite Windows iz vlastitog izbornika za pokretanje vašeg računala, a ne iz Omarchyjeva. Kada se pokrene iz Omarchyjeva izbornika, Windows traži svoj ključ za oporavak BitLockera. I [obustavite BitLocker](48-security.md#windows-and-bitlocker) prije postavljanja Secure Boota.

## Ponovna instalacija Windowsa

Ako je ovo računalo isporučeno s Windowsom, njegov ključ proizvoda pohranjen je u firmveru. Pokrenite `omarchy windows key` da biste ga ispisali, kako biste mogli ponovno aktivirati Windows ako ga ikada ponovno instalirate na ovo računalo.
