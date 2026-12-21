# Preglednici

Omarchy dolazi s [Google Chrome](https://www.google.com/chrome/) kao zadanim preglednikom. `Super + Shift + Return` (ili `Super + Shift + B`) ga otvara, a `Super + Shift + Alt + B` otvara privatni prozor. Tematski je usklađen s ostatkom vašeg sustava i u njemu se pokreće svaka [web aplikacija](19-web-apps.md).

![Google Chrome u temi Omarchy koji prikazuje omarchy.org](images/browsers-chrome.webp)

Chrome se otvara izravno u prozor preglednika: nema zaslona dobrodošlice ni upita za prijavu, statistika korištenja i izvješća o rušenju ne šalju se Googleu, a upiti za privatnost oglasa isključeni su. I dalje se možete prijaviti u svoj Google račun putem gumba profila kad god želite sinkronizaciju.

Ako Chrome nije po vašem ukusu, niste zapeli s njim. Pod _Install > Browser_ u izborniku Omarchyja pronaći ćete [Chromium](https://www.chromium.org/) (običnu verziju otvorenog koda od koje je Chrome napravljen), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) i [Ladybird](https://ladybird.org/) (Edge samo na x86 računalima). Odaberite jedan i Omarchy će ga instalirati, postaviti ga s razumnim zadanim postavkama i primijeniti na njega vašu trenutnu temu.

## Postavljanje jednog kao zadanog

Instaliranje preglednika ne promiče ga. Za promjenu idite na _Setup > Defaults > Browser_ i odaberite jedan. Trenutni zadani označen je kvačicom, a odabir preglednika koji još nemate prvo ga instalira.

Iz terminala to ide ovako:

```bash
omarchy default browser firefox
```

Pokrenite ga bez argumenta i reći će vam trenutni zadani. Time se postavlja zadani za cijeli sustav, pa se ne prilagođavaju samo Omarchyjevi prečaci. Sve što otvara poveznicu, od aplikacije za razgovor do naredbe u terminalu, ide u preglednik koji ste odabrali.

## Copy URL i Download Video

Preglednici iz obitelji Chromium (sam Chromium, Chrome, Edge, Brave i Brave Origin) dolaze s tri Omarchyjeva proširenja: dva koja sežu izvan preglednika u ostatak vašeg sustava i jednim koje uređuje WhatsApp.

**Copy URL** stavlja adresu trenutne kartice u vaš međuspremnik pomoću `Alt + Shift + L`. To je brže od klikanja u adresnu traku i kopiranja, a budući da ide kroz međuspremnik sustava, a ne preglednikov, dobivate Omarchyjevu obavijest koja to potvrđuje i URL je odmah dostupan u [povijesti međuspremnika](11-unified-clipboard-history.md) i svakoj drugoj aplikaciji. Postoji i gumb na alatnoj traci, ako radije klikate.

**Download Video** preuzima video koji se reproducira na stranici koju gledate pomoću `Alt + Shift + D`. URL predaje [yt-dlp](https://github.com/yt-dlp/yt-dlp), pa radi na puno više od YouTubea, a preuzimanje završava u `~/Videos`. Napredak se prikazuje u istom prikazu na zaslonu koji koriste glasnoća i svjetlina, ažurirajući se na mjestu umjesto da gomila obavijesti. Postavite `OMARCHY_YTDLP_DIR` ako želite da datoteke idu negdje drugdje. Pogledajte [FAQ](51-faq.md) za to gdje se stavljaju varijable okruženja.

Oba proširenja komuniciraju s Omarchyjem putem malog pomoćnika koji se instalira za vas zajedno s preglednikom. To je dio koji omogućuje da video s web stranice završi u vašem početnom direktoriju i da URL završi u vašoj povijesti međuspremnika, što obično proširenje samo ne može napraviti.

**WhatsApp Slim** čini da WhatsApp Web slijedi temu vašeg sustava i sažima svoj popis razgovora kada je prozor uzak.

Ovo vrijedi samo za obitelj Chromium. Firefox i Zen ih ne dobivaju.

## Firefox i Zen

Firefox i Zen druga su obitelj, pa dobivaju drugačiji tretman: Omarchy ih postavlja s razumnim zadanim postavkama i prebacuje ih u izvorni Wayland način rada (Wayland je sustav prikaza na kojem Omarchy radi), što želite za frakcijsko skaliranje i glatko pomicanje na dodirnoj plohi.

Ne dobivaju gornja Chromium proširenja i Omarchy ih ne tematizira, pa su ti dijelovi iskustva na vama da ih postavite.

## Ladybird

Ladybird je preglednik napisan od nule, s vlastitim pogonom, a ne Chromiumovim ili Firefoxovim. Još je u alfi, pa očekujte stranice koje još ne rade, a Omarchy ga instalira kakav jest: bez proširenja, bez teme, bez pravila. Nema ni privatni prozor, pa ga `Super + Shift + Alt + B` otvara s privremenim profilom koji se briše kada ga zatvorite. [Web aplikacije](19-web-apps.md) i dalje se pokreću u Chromeu ili Chromiumu.

## Ponovno uklanjanje jednog

Bilo koji od ovih preglednika, uključujući Chrome, može se ponovno ukloniti pod _Remove > Browser_. Poveznice tada idu u Chrome ili Chromium ako je drugi još instaliran.
