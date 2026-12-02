# Početak rada

Omarchy se instalira pomoću ISO-a. Možete birati između instalacije na cijeli disk, koja preuzima cijeli pogon, ili instalacije u slobodan prostor, koja Omarchy smješta u nedodijeljeni prostor na pogonu — tako radite dual boot uz Windows ili drugi OS (pogledajte [instalacija s dvojnim pokretanjem](50-dual-boot-install.md) — imajte na umu da ćete najprije morati isključiti BitLocker u Windowsu). U svakom slučaju, instalacija prema zadanim postavkama uključuje potpuno šifriranje, a opcija za cijeli disk izbrisat će odabrani pogon, pa svakako napravite sigurnosnu kopiju prije nego što upotrijebite postojeći!

Na Apple Silicon Macu instalirate iz macOS-a, bez ISO-a ili USB sticka. Pogledajte [Omarchy za Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Najprije [preuzmite Omarchy ISO](https://omarchy.org/), stavite ga na USB stick (upotrijebite [Rufus](https://rufus.ie/) na Windowsu, [balenaEtcher](https://etcher.balena.io/) na Macu ili [caligula](https://github.com/ifd3f/caligula) na Linuxu) i pokrenite sustav s tog sticka.

_Morate isključiti Secure Boot i/ili TPM u BIOS-u. Morate ih isključiti da biste mogli instalirati Omarchy. To su Microsoftove sigurnosne sheme namijenjene Windowsu i Linux distribucijama povezanima s Microsoftom._

Zatim odgovorite na konfiguracijska pitanja i potvrdite ih ovako:

 ![install-config](images/install-config.webp)

Zatim odaberite pogon za svoju instalaciju, opustite se i gledajte predstavu instalacije. Na najbržim modernim strojevima može biti gotova za manje od minute, ali ni na starijem računalu ne bi smjela trajati dulje od 5 minuta.

 ![install-done](images/install-done.webp)

Sada ste spremni za Omarchy!

### Koristite žičanu tipkovnicu ili tipkovnicu od 2.4ghz!

Šifriranje cijelog diska neće vam dopustiti da lozinku pri pokretanju unesete s Bluetooth tipkovnice. Baš kao što Bluetooth tipkovnicu ne možete koristiti ni za ulazak u BIOS na PC-ju. Trebat će vam tipkovnica koja koristi 2.4ghz dongle ili kabel (što je ionako puno ljepše zbog latencije!). Osobno obožavam [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalacija za drugog vlasnika

Ako stroj postavljate za nekoga drugoga — člana obitelji, novog zaposlenika, kupca — ne biste trebali odgovarati na osobna pitanja u njihovo ime. Pritisnite `Ctrl + C` na samom prvom zaslonu instalacijskog programa (odabir tipkovnice) i Omarchy će umjesto toga ponuditi da stroj pripremi za drugog vlasnika. Sustav se odmah instalira, ali sve osobno postavljanje — raspored tipkovnice, korisničko ime, lozinka — odgađa se dok se stroj prvi put ne pokrene. Pogon je i dalje šifriran, a lozinka koju novi vlasnik odabere pri tom prvom pokretanju postaje i lozinka za šifriranje. (Stroj koji ste već koristili također se može predati bez ponovne instalacije — pogledajte [resetiranje računala](48-security.md).)

### Instalacije bez nadzora

ISO se može instalirati i potpuno sam — bez tipkovnice, bez čarobnjaka — kada mu se konfiguracija preda na drugom pogonu. To je način da Omarchy tretirate kao osnovnu sliku za VM-ove i strojeve u floti. Pogledajte [instalacije bez nadzora](51-unattended-installs.md).

### Šifriranje

Omarchy se uvijek instalira sa šifriranjem. To je siguran i odgovoran izbor za svako računalo koje se može izgubiti ili biti ukradeno. Ne želite da itko s pristupom vašem hardveru može doći do vaših podataka!

Za stroj koji se mora pokrenuti kada ondje nema nikoga tko bi upisao lozinku diska, poput udaljenog stroja ili stroja koji ste predali agentu, umjesto toga uključite [prijavu bez lozinke](48-security.md#passwordless-login).

### Jezik

Omarchy govori 50 jezika — isti skup kao omarchy.org — a engleski je zadani. Za promjenu otvorite izbornik Omarchy i idite na _Postavke > Regija > Jezik_ ili u terminalu pokrenite `omarchy language <code>` (`omarchy language list` prikazuje kodove). Izbornik, radna površina i vlastite obavijesti Omarchyja odmah mijenjaju jezik, a slijedi ih i svaka aplikacija koju nakon toga otvorite. Aplikacije koje su već bile otvorene promijenit će se nakon što ih ponovno pokrenete.

Da biste zadržali jezik, ali datume, vremena, brojeve, novac, jedinice i veličine papira ispisivali onako kako to čini druga regija (recimo engleski s europskim datumima i 24-satnim satom), odaberite regiju pod _Postavke > Regija > Formati_, gdje svaki izbor prikazuje uzorak, ili pokrenite `omarchy region formats <code>` (`omarchy region formats list` prikazuje kodove). _Isto kao jezik_ vraća na formate samog jezika. Kao i promjena jezika, doseže aplikacije koje nakon toga otvorite.

Omarchy dolazi u dva izdanja. Izdanje za Kinu ima Omarchyjeva zrcala za Kinu i aplikacije koje rade u kontinentalnoj Kini umjesto blokiranih, s njihovim prečacima; globalno izdanje je sve ostalo. Instalacijski program izdanje za Kinu odabire prema vremenskoj zoni kontinentalne Kine. Za promjenu odaberite _Kina_ ili _Globalno_ pod _Postavke > Regija > Izdanje_ ili pokrenite `omarchy region set cn` ili `omarchy region set global`. Odmah dodaje aplikacije i prečace tog izdanja te ažurira sustav s njegovih zrcala; razvojni alati kao što su npm, pip i Go slijede nakon vašeg sljedećeg ponovnog pokretanja.

### Pomoć ako zapnete

Ako zapnete, obično možete pronaći nekoga tko je voljan pomoći u kanalu _#omarchy-help_ na [Discordu zajednice](https://omarchy.org/discord).
