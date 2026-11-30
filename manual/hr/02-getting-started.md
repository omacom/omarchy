# Početak rada

Omarchy se instalira pomoću ISO-a. Možete birati između instalacije na cijeli disk, koja preuzima cijeli pogon, ili instalacije u slobodni prostor, koja Omarchy smješta u nedodijeljeni prostor na pogonu — tako se izvodi dual boot uz Windows ili drugi OS (pogledajte [instalacija za dual boot](50-dual-boot-install.md) — imajte na umu da ćete prvo morati isključiti BitLocker u Windowsu). U svakom slučaju instalacija prema zadanim postavkama koristi potpunu enkripciju, a opcija za cijeli disk izbrisat će odabrani pogon, pa svakako napravite sigurnosnu kopiju prije korištenja postojećeg pogona!

Na Apple Silicon Macu umjesto toga instalirate iz macOS-a, bez ISO-a ili USB sticka. Pogledajte [Omarchy za Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Prvo [preuzmite Omarchy ISO](https://omarchy.org/), stavite ga na USB stick (koristite [Rufus](https://rufus.ie/) na Windowsu, [balenaEtcher](https://etcher.balena.io/) na Macu ili [caligula](https://github.com/ifd3f/caligula) na Linuxu) i pokrenite sustav s tog sticka.

_Morate isključiti Secure Boot i/ili TPM u BIOS-u. Morate ih isključiti da biste mogli instalirati Omarchy. To su Microsoftove sigurnosne sheme namijenjene Windowsu i Linux distribucijama povezanim s Microsoftom._

Zatim odgovorite na konfiguracijska pitanja i potvrdite ih ovako:

 ![install-config](images/install-config.webp)

Zatim odaberite pogon za instalaciju i opustite se i gledajte predstavu instalacije. Na najbržim modernim strojevima može biti gotova za manje od minute, ali ni na starijem računalu ne bi trebala trajati dulje od 5 minuta.

 ![install-done](images/install-done.webp)

Sada ste spremni za Omarchy!

### Koristite žičanu ili 2.4ghz tipkovnicu!

Enkripcija cijelog diska neće vam omogućiti unos lozinke s Bluetooth tipkovnice pri pokretanju. Baš kao što Bluetooth tipkovnicu ne možete koristiti za ulazak u BIOS na PC-u. Trebat će vam tipkovnica koja koristi 2.4ghz dongle ili kabel (što je ionako puno ugodnije zbog latencije!). Ja osobno obožavam [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalacija za drugog vlasnika

Ako postavljate stroj za nekog drugog — člana obitelji, novog zaposlenika, kupca — ne biste trebali odgovarati na osobna pitanja u njihovo ime. Pritisnite `Ctrl + C` na samom prvom zaslonu instalacijskog programa (odabir tipkovnice) i Omarchy će umjesto toga ponuditi pripremu stroja za drugog vlasnika. Sustav se instalira odmah, ali sve osobno postavljanje — raspored tipkovnice, korisničko ime, lozinka — odgađa se dok se stroj prvi put ne pokrene. Pogon je i dalje prema zadanim postavkama šifriran, a lozinka koju novi vlasnik odabere pri tom prvom pokretanju postaje i lozinka za enkripciju. (Stroj koji ste već koristili također se može predati bez ponovne instalacije — pogledajte [resetiranje računala](48-security.md).)

### Instalacije bez nadzora

ISO se također može instalirati potpuno samostalno — bez tipkovnice, bez čarobnjaka — kada mu se konfiguracija preda na drugom pogonu. To je način da Omarchy tretirate kao osnovnu sliku za VM-ove i flotu strojeva. Pogledajte [instalacije bez nadzora](51-unattended-installs.md).

### Enkripcija

Omarchy se uvijek instalira s enkripcijom. To je siguran, odgovoran izbor za svako računalo koje se može izgubiti ili biti ukradeno. Ne želite da itko tko ima pristup vašem hardveru može doći do vaših podataka!

Za stroj koji se mora pokrenuti bez ikoga tko bi upisao lozinku diska, poput udaljenog stroja ili stroja koji ste predali agentu, umjesto toga uključite [prijavu bez lozinke](48-security.md#passwordless-login).

### Jezik

Omarchy govori 50 jezika — isti skup kao omarchy.org — a engleski je zadani. Za promjenu otvorite Omarchy izbornik i idite na _Postavke > Regija > Jezik_ ili pokrenite `omarchy language <code>` u terminalu (`omarchy language list` prikazuje kodove). Izbornik, radna površina i vlastite obavijesti Omarchyja odmah mijenjaju jezik, a svaka aplikacija koju nakon toga otvorite također ga slijedi. Aplikacije koje su već bile otvorene promijenit će se nakon što ih ponovno pokrenete.

Da biste zadržali jezik, ali datume, vremena, brojeve, novac, jedinice i veličine papira pisali onako kako to čini druga regija (recimo engleski s europskim datumima i 24-satnim satom), odaberite regiju pod _Postavke > Regija > Formati_, gdje svaki izbor prikazuje uzorak, ili pokrenite `omarchy region formats <code>` (`omarchy region formats list` prikazuje kodove). _Isto kao jezik_ vraća na vlastite formate jezika. Poput promjene jezika, doseže aplikacije koje nakon toga otvorite.

### Pomoć ako zapnete

Ako zapnete, obično možete pronaći nekoga tko je voljan pomoći u kanalu _#omarchy-help_ na [Discordu zajednice](https://omarchy.org/discord).
