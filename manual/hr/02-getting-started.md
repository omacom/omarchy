# Prvi koraci

Omarchy se instalira pomoću ISO-a. Možete birati između instalacije na cijeli disk, koja preuzima cijeli pogon, ili instalacije u slobodni prostor, koja smješta Omarchy u nedodijeljeni prostor na pogonu — tako se dual boota uz Windows ili drugi OS (pogledajte [instalacija za dual boot](50-dual-boot-install.md) — imajte na umu da ćete najprije morati isključiti BitLocker u Windowsima). U svakom slučaju, instalacija prema zadanim postavkama uključuje potpunu enkripciju, a opcija cijelog diska izbrisat će odabrani pogon, pa svakako napravite sigurnosnu kopiju prije nego što upotrijebite postojeći!

Na Apple Silicon Macu instalirate iz macOS-a, bez ISO-a ili USB sticka. Pogledajte [Omarchy za Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Najprije [preuzmite Omarchy ISO](https://omarchy.org/), stavite ga na USB stick (upotrijebite [Rufus](https://rufus.ie/) na Windowsima, [balenaEtcher](https://etcher.balena.io/) na Macu ili [caligula](https://github.com/ifd3f/caligula) na Linuxu) i pokrenite sustav s tog sticka.

Isključite **Secure Boot** u postavkama UEFI-ja prije pokretanja s USB sticka, ali ostavite **TPM 2.0** uključen. [Secure Boot možete postaviti](48-security.md#secure-boot) nakon što se Omarchy instalira.

Zatim odgovorite na konfiguracijska pitanja i potvrdite ih ovako:

 ![install-config](images/install-config.webp)

Zatim odaberite pogon za instalaciju, opustite se i gledajte predstavu instalacije. Na najbržim modernim računalima može biti gotova za manje od minute, ali ni na starijem računalu ne bi smjela trajati dulje od 5 minuta.

 ![install-done](images/install-done.webp)

Sada ste spremni za Omarchy!

### Koristite žičanu tipkovnicu ili tipkovnicu od 2.4ghz!

Enkripcija cijelog diska neće vam dopustiti da pri pokretanju unesete lozinku s Bluetooth tipkovnice. Baš kao što Bluetooth tipkovnicu ne možete koristiti ni za ulazak u BIOS na PC-u. Trebat će vam tipkovnica koja koristi 2.4ghz dongle ili kabel (što je ionako puno ljepše zbog latencije!). Osobno obožavam [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalacija za drugog vlasnika

Ako postavljate računalo za nekoga drugoga — člana obitelji, novog zaposlenika, kupca — ne biste trebali odgovarati na osobna pitanja u njihovo ime. Pritisnite `Ctrl + C` na samom prvom zaslonu instalacijskog programa (odabir tipkovnice) i Omarchy će umjesto toga ponuditi pripremu računala za drugog vlasnika. Sustav se instalira odmah, ali sva osobna postavljanja — raspored tipkovnice, korisničko ime, lozinka — odgađaju se dok se računalo prvi put ne pokrene. Pogon je i dalje šifriran, a lozinka koju novi vlasnik odabere pri tom prvom pokretanju postaje i lozinka za enkripciju. (Računalo koje ste već koristili također se može predati bez ponovne instalacije — pogledajte [resetiranje računala](48-security.md).)

### Instalacije bez nadzora

ISO se može i potpuno samostalno instalirati — bez tipkovnice, bez čarobnjaka — kada mu se konfiguracija preda na drugom pogonu. To je način da Omarchy tretirate kao osnovnu sliku za VM i računala u floti. Pogledajte [instalacije bez nadzora](51-unattended-installs.md).

### Enkripcija

Omarchy se uvijek instalira s enkripcijom. To je siguran i odgovoran izbor za svako računalo koje se može izgubiti ili biti ukradeno. Ne želite da itko tko ima pristup vašem hardveru može doći do vaših podataka!

Za računalo koje se mora pokrenuti bez ikoga tko bi upisao lozinku diska, poput udaljenog računala ili onoga koje ste predali agentu, umjesto toga uključite [prijavu bez lozinke](48-security.md#passwordless-login).

### Jezik

Omarchy govori 50 jezika — isti skup kao i omarchy.org — a engleski je zadani. Za promjenu otvorite izbornik Omarchy i idite na _Postavke > Regija > Jezik_ ili u terminalu pokrenite `omarchy language <code>` (`omarchy language list` prikazuje kodove). Izbornik, radna površina i vlastite obavijesti Omarchyja odmah mijenjaju jezik, a slijedi ih i svaka aplikacija koju nakon toga otvorite. Aplikacije koje su već bile otvorene promijenit će jezik nakon što ih ponovno pokrenete.

Da biste zadržali jezik, ali datume, vremena, brojeve, novac, jedinice i veličine papira pisali onako kako to čini druga regija (recimo engleski s europskim datumima i 24-satnim satom), odaberite regiju pod _Postavke > Regija > Formati_, gdje svaki izbor prikazuje uzorak, ili pokrenite `omarchy region formats <code>` (`omarchy region formats list` prikazuje kodove). _Isto kao jezik_ vraća vas na formate samog jezika. Poput promjene jezika, primjenjuje se na aplikacije koje nakon toga otvorite.

Omarchy dolazi u dva izdanja. Kinesko izdanje ima Omarchyjeva kineska zrcala i aplikacije koje rade u kontinentalnoj Kini umjesto onih blokiranih, s njihovim prečacima; globalno izdanje je sve ostalo. Instalacijski program bira kinesko izdanje na temelju vremenske zone kontinentalne Kine. Za promjenu odaberite _Kina_ ili _Globalno_ pod _Postavke > Regija > Izdanje_ ili pokrenite `omarchy region set cn` ili `omarchy region set global`. Odmah dodaje aplikacije i prečace tog izdanja te ažurira sustav s njegovih zrcala; razvojni alati kao što su npm, pip i Go slijede nakon sljedećeg ponovnog pokretanja.

### Pomoć ako zapnete

Ako zapnete, obično možete pronaći nekoga tko je voljan pomoći u kanalu _#omarchy-help_ na [Discordu zajednice](https://omarchy.org/discord).
