# Instalacija s dvojnim pokretanjem

Omarchy možete instalirati na jednu particiju uz Windows ili druge instalacije.

Ova metoda instalacije i dalje prema zadanim postavkama uključuje LUKS enkripciju za particiju, pa se zapravo ne razlikuje od instalacije na cijeli disk i jednostavno zahtijeva da na disku bude dostupan slobodan prostor.

## Oslobađanje prostora u Windowsima

Za instalaciju uz Windows upišite `disk management` u izbornik Start i odaberite opciju **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

Pronađite odgovarajuću particiju, kliknite je desnom tipkom miša i odaberite **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Unesite iznos za koji želite smanjiti volumen. Imajte na umu da će to biti veličina vaše buduće instalacije sustava Omarchy, uključujući particiju za pokretanje.

 ![dual-boot-3](images/dual-boot-3.webp)

Kada završite, trebali biste vidjeti nešto poput ovoga, gdje je odjeljak od 50 GB mjesto na koje ćemo u ovom primjeru instalirati Omarchy.

 ![dual-boot-4](images/dual-boot-4.webp)

## Instalacija sustava Omarchy

Postupak instalacije sustava Omarchy zapravo je isti kao i obično. Nakon što odaberete disk, dobit ćete opciju **Free space install**. Odaberite tu opciju kako biste spriječili brisanje cijelog diska.

 ![dual-boot-5](images/dual-boot-5.webp)

Potvrdite da sve izgleda dobro i pričekajte da instalacija završi kao i obično.
 ![dual-boot-6](images/dual-boot-6.webp)

## Dodavanje drugih instalacija u bootloader

Kada završite instalaciju sustava Omarchy, primijetit ćete da je Limine bootloader sada zadani. Pomoću njega u Limine možete dodati i opcije za vaše druge instalacije, kao što je Windows.

Za dodavanje drugih operativnih sustava pokrenite `limine-scan` i slijedite upute za dodavanje željenih stavki u svoju Limine konfiguraciju. Izbornik za pokretanje prema zadanim postavkama ostaje skriven i pokreće Omarchy nakon jedne sekunde. Za odabir sustava Windows ili druge stavke pritisnite bilo koju tipku čim se Limine pokrene; kada se izbornik pojavi, tipkama sa strelicama odaberite stavku i pritisnite Enter. Ako se Omarchy pokrene prije nego što pritisnete tipku, ponovno pokrenite računalo i pokušajte ponovno.

## Bitlocker

Važno je napomenuti da ova metoda instalacije nije kompatibilna s Bitlockerom jer on šifrira cijeli disk, a ne samo particiju. Ako naiđete na pogrešku koja navodi da je Bitlocker omogućen, pokrenite Windows, idite na **Settings -> Privacy & Security -> Device encryption** i isključite Bitlocker. Dešifriranje diska može potrajati neko vrijeme.

 ![dual-boot-7](images/dual-boot-7.webp)

## Ponovna instalacija sustava Windows

Ako je ovo računalo isporučeno sa sustavom Windows, njegov ključ proizvoda pohranjen je u firmveru. Pokrenite `omarchy windows key` da biste ga ispisali, kako biste mogli ponovno aktivirati Windows ako ga ikada ponovno instalirate na ovo računalo.
