# Početak rada

Omarchy se instalira pomoću ISO-a. Možete birati između instalacije na cijeli disk, koja preuzima cijeli pogon, ili instalacije u slobodni prostor, koja Omarchy smješta u nedodijeljeni prostor na pogonu — tako se dvostruko pokreće uz Windows ili drugi OS (pogledajte [instalacija s dvostrukim pokretanjem](50-dual-boot-install.md) — imajte na umu da ćete najprije morati isključiti BitLocker u sustavu Windows). U svakom slučaju instalacija prema zadanim postavkama koristi potpuno šifriranje, a opcija cijelog diska obrisat će odabrani pogon, pa svakako napravite sigurnosnu kopiju prije nego što upotrijebite postojeći!

Na Macu s Apple Silicon čipom instalirate iz sustava macOS, bez ISO-a ili USB sticka. Pogledajte [Omarchy za Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Najprije [preuzmite Omarchy ISO](https://omarchy.org/), stavite ga na USB stick (upotrijebite [Rufus](https://rufus.ie/) na Windowsu, [balenaEtcher](https://etcher.balena.io/) na Macu ili [caligula](https://github.com/ifd3f/caligula) na Linuxu) i pokrenite sustav s tog sticka.

_Morate isključiti Secure Boot i/ili TPM u BIOS-u. Morate ih isključiti da biste mogli instalirati Omarchy. To su Microsoftove sigurnosne sheme namijenjene Windowsu i Linux distribucijama povezanim s Microsoftom._

Zatim odgovorite na konfiguracijska pitanja i potvrdite ih ovako:

 ![install-config](images/install-config.webp)

Zatim odaberite pogon za instalaciju, opustite se i gledajte predstavu instalacije. Na najbržim modernim računalima može biti gotova za manje od minute, ali ni na starijem računalu ne bi trebala trajati više od 5 minuta.

 ![install-done](images/install-done.webp)

Sada ste spremni za Omarchy!

### Koristite žičanu ili 2.4ghz tipkovnicu!

Potpuno šifriranje diska neće vam dopustiti da lozinku pri pokretanju unesete s Bluetooth tipkovnice. Baš kao što Bluetooth tipkovnicu ne možete koristiti za ulazak u BIOS na PC-ju. Trebat će vam tipkovnica koja koristi 2.4ghz dongle ili kabel (što je ionako puno ljepše zbog latencije!). Osobno obožavam [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalacija za drugog vlasnika

Ako postavljate računalo za nekoga drugoga — člana obitelji, novog zaposlenika, kupca — ne biste trebali odgovarati na osobna pitanja u njihovo ime. Pritisnite `Ctrl + C` na samom prvom zaslonu instalacijskog programa (odabir tipkovnice) i Omarchy će ponuditi da umjesto toga pripremi računalo za drugog vlasnika. Sustav se odmah instalira, ali sve osobno postavljanje — raspored tipkovnice, korisničko ime, lozinka — odgađa se dok se računalo prvi put ne pokrene. Pogon je i dalje prema zadanim postavkama šifriran, a lozinka koju novi vlasnik odabere pri tom prvom pokretanju postaje i lozinka za šifriranje. (Računalo koje ste već koristili može se predati i bez ponovne instalacije — pogledajte [resetiranje računala](48-security.md).)

### Instalacije bez nadzora

ISO se može instalirati i potpuno sam — bez tipkovnice, bez čarobnjaka — kada mu se konfiguracija preda na drugom pogonu. Tako Omarchy tretirate kao osnovnu sliku sustava za VM-ove i flote računala. Pogledajte [instalacije bez nadzora](51-unattended-installs.md).

### Šifriranje

Omarchy se uvijek instalira sa šifriranjem. To je siguran, odgovoran izbor za svako računalo koje se može izgubiti ili biti ukradeno. Ne želite da itko tko ima pristup vašem hardveru može doći do vaših podataka!

Za računalo koje se mora pokrenuti bez ikoga tko bi upisao lozinku diska, poput udaljenog računala ili onoga koje ste predali agentu, umjesto toga uključite [prijavu bez lozinke](48-security.md#passwordless-login).

### Jezik

Omarchy govori 50 jezika — isti skup kao omarchy.org — a engleski je zadani. Za promjenu otvorite izbornik Omarchy i idite na _Setup > Region > Language_ ili u terminalu pokrenite `omarchy language <code>` (`omarchy language list` prikazuje kodove). Izbornik, radna površina i vlastite obavijesti sustava Omarchy odmah mijenjaju jezik, a slijedi ih i svaka aplikacija koju nakon toga otvorite. Aplikacije koje su već bile otvorene mijenjaju se nakon što ih ponovno pokrenete.

Da biste zadržali jezik, ali datume, vremena, brojeve, novac, jedinice i veličine papira pisali onako kako to čini neka druga regija (recimo engleski s europskim datumima i 24-satnim satom), odaberite regiju pod _Setup > Region > Formats_, gdje svaki izbor prikazuje uzorak, ili pokrenite `omarchy region formats <code>` (`omarchy region formats list` prikazuje kodove). _Same as language_ vraća na vlastite formate jezika. Poput promjene jezika, i ovo doseže aplikacije koje nakon toga otvorite.

Omarchy dolazi u dva izdanja. Izdanje za Kinu ima Omarchyjeva kineska zrcala i aplikacije koje rade u kontinentalnoj Kini umjesto onih blokiranih, s njihovim prečacima; globalno izdanje je sve ostalo. Instalacijski program izdanje za Kinu odabire prema vremenskoj zoni kontinentalne Kine. Za promjenu odaberite _China_ ili _Global_ pod _Setup > Region > Edition_ ili pokrenite `omarchy region set cn` ili `omarchy region set global`. To odmah dodaje aplikacije i prečace izdanja te ažurira sustav s njegovih zrcala; razvojni alati kao što su npm, pip i Go slijede nakon vašeg sljedećeg ponovnog pokretanja.

### Pomoć ako zapnete

Ako zapnete, obično možete pronaći nekoga tko je voljan pomoći u kanalu _#omarchy-help_ na [Discordu zajednice](https://omarchy.org/discord).
