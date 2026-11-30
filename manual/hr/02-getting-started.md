# Početak rada

Omarchy se instalira pomoću ISO-a. Možete odabrati instalaciju na cijeli disk, koja preuzima cijeli disk, ili instalaciju u slobodni prostor, koja Omarchy smješta u nedodijeljeni prostor na disku — tako radite dual boot uz Windows ili drugi OS (pogledajte [instalaciju s dvostrukim pokretanjem](50-dual-boot-install.md) — imajte na umu da ćete prvo morati isključiti BitLocker u Windowsu). U svakom slučaju instalacija prema zadanim postavkama uključuje potpuno šifriranje, a opcija cijelog diska obrisat će odabrani disk, pa svakako napravite sigurnosnu kopiju prije korištenja postojećega!

Na Apple Silicon Macu instalirate iz macOS-a, bez ISO-a ili USB sticka. Pogledajte [Omarchy za Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Prvo [preuzmite Omarchy ISO](https://omarchy.org/), stavite ga na USB stick (koristite [Rufus](https://rufus.ie/) na Windowsu, [balenaEtcher](https://etcher.balena.io/) na Macu ili [caligula](https://github.com/ifd3f/caligula) na Linuxu) i pokrenite sustav s tog sticka.

_Morate isključiti Secure Boot i/ili TPM u BIOS-u. Morate ih isključiti da biste mogli instalirati Omarchy. To su Microsoftove sigurnosne sheme namijenjene Windowsu i Linux distribucijama povezanim s Microsoftom._

Zatim odgovorite na konfiguracijska pitanja i potvrdite ih ovako:

 ![install-config](images/install-config.webp)

Zatim odaberite disk za instalaciju, zavalite se i gledajte predstavu instalacije. Na najbržim modernim računalima može biti gotova za manje od minute, ali ni na starijem računalu ne bi trebala trajati više od 5 minuta.

 ![install-done](images/install-done.webp)

Sada ste spremni za Omarchy!

### Koristite žičanu ili 2.4ghz tipkovnicu!

Potpuno šifriranje diska neće vam dopustiti da lozinku pri pokretanju unesete s Bluetooth tipkovnice. Baš kao što Bluetooth tipkovnicu ne možete koristiti za ulazak u BIOS na PC-ju. Trebat će vam tipkovnica koja koristi 2.4ghz dongle ili kabel (što je ionako puno ugodnije zbog latencije!). Osobno obožavam [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalacija za drugog vlasnika

Ako postavljate računalo za nekoga drugoga — člana obitelji, novog zaposlenika, kupca — ne biste trebali odgovarati na osobna pitanja u njihovo ime. Pritisnite `Ctrl + C` na samom prvom zaslonu instalacijskog programa (odabir tipkovnice) i Omarchy će ponuditi da računalo pripremi za drugog vlasnika. Sustav se odmah instalira, ali sva osobna podešavanja — raspored tipkovnice, korisničko ime, lozinka — odgođena su dok se računalo prvi put ne pokrene. Disk je i dalje prema zadanim postavkama šifriran, a lozinka koju novi vlasnik odabere pri tom prvom pokretanju postaje i lozinka za šifriranje. (Računalo koje ste već koristili može se predati i bez ponovne instalacije — pogledajte [resetiranje računala](48-security.md).)

### Instalacije bez nadzora

ISO može sustav instalirati i potpuno samostalno — bez tipkovnice, bez čarobnjaka — kada mu se konfiguracija preda na drugom disku. Tako Omarchy tretirate kao osnovnu sliku sustava za VM i strojeve u floti. Pogledajte [instalacije bez nadzora](51-unattended-installs.md).

### Šifriranje

Omarchy se uvijek instalira sa šifriranjem. To je siguran, odgovoran izbor za svako računalo koje se može izgubiti ili biti ukradeno. Ne želite da itko tko ima pristup vašem hardveru može doći do vaših podataka!

Za računalo koje se mora pokrenuti bez ikoga tko bi upisao lozinku diska, poput udaljenog računala ili onoga koje ste predali agentu, umjesto toga uključite [Prijavu bez lozinke](48-security.md#passwordless-login).

### Jezik

Omarchy govori 50 jezika — isti skup kao omarchy.org — a engleski je zadani. Za prebacivanje otvorite izbornik Omarchy i idite na _Postavljanje > Regija > Jezik_ ili u terminalu pokrenite `omarchy language <code>` (`omarchy language list` prikazuje kodove). Izbornik, radna površina i Omarchyjeve vlastite obavijesti odmah mijenjaju jezik, a slijedi ga i svaka aplikacija koju nakon toga otvorite. Aplikacije koje su već bile otvorene prebacuju se nakon što ih ponovno pokrenete.

Da biste zadržali jezik, ali datume, vremena, brojeve, novac, jedinice i veličine papira pisali onako kako to radi druga regija (recimo engleski s europskim datumima i 24-satnim satom), odaberite regiju pod _Postavljanje > Regija > Formati_, gdje svaki izbor prikazuje uzorak, ili pokrenite `omarchy region formats <code>` (`omarchy region formats list` prikazuje kodove). _Isto kao jezik_ vraća formate koji pripadaju jeziku. Kao i promjena jezika, i ovo dopire do aplikacija koje nakon toga otvorite.

Omarchy dolazi u dva izdanja. Kinesko izdanje ima Omarchyjeva kineska zrcala i aplikacije koje rade u kontinentalnoj Kini umjesto onih blokiranih, s njihovim tipkovničkim prečacima; globalno izdanje je sve ostalo. Instalacijski program kinesko izdanje odabire prema vremenskoj zoni kontinentalne Kine. Za prebacivanje odaberite _Kina_ ili _Globalno_ pod _Postavljanje > Regija > Izdanje_ ili pokrenite `omarchy region set cn` ili `omarchy region set global`. Odmah dodaje aplikacije i tipkovničke prečace izdanja te ažurira sustav s njegovih zrcala; razvojni alati kao što su npm, pip i Go slijede nakon sljedećeg ponovnog pokretanja. Na Apple Siliconu Asahi paketi i dalje dolaze s GitHuba, pa ažuriranje tamo zahtijeva da GitHub bude dostupan.

### Pomoć ako zapnete

Ako zapnete, pomoć obično možete pronaći kod nekoga tko je voljan pomoći u kanalu _#omarchy-help_ na [Discordu zajednice](https://omarchy.org/discord).
