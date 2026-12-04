# Prvi koraci

Omarchy se instalira pomoću ISO-a. Možete birati između instalacije na cijeli disk, koja preuzima cijeli pogon, ili instalacije u slobodni prostor, koja Omarchy smješta u nedodijeljeni prostor na pogonu — tako se dual boota uz Windows ili drugi OS (pogledajte [instalacija s dual bootom](50-dual-boot-install.md) — imajte na umu da ćete najprije morati isključiti BitLocker u Windowsima). U svakom slučaju, instalacija je uvijek potpuno šifrirana, a opcija cijelog diska obrisat će odabrani pogon, pa svakako napravite sigurnosnu kopiju prije korištenja postojećeg!

Na Apple Silicon Macu instalirate iz macOS-a, bez ISO-a ili USB sticka. Pogledajte [Omarchy za Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Najprije [preuzmite Omarchy ISO](https://omarchy.org/), stavite ga na USB stick (koristite [Rufus](https://rufus.ie/) na Windowsima, [balenaEtcher](https://etcher.balena.io/) na Macu ili [caligula](https://github.com/ifd3f/caligula) na Linuxu) i pokrenite sustav sa sticka.

Postoje tri ISO-a, pa odaberite onaj za svoj stroj:

- **x86** za PC-je s Intel ili AMD procesorom.
- **ARM** za NVIDIA DGX Spark, RTX Spark prijenosna računala ASUS-a i Della te Raspberry Pi 4.
- **Snapdragon** za prijenosna računala s Qualcomm Snapdragon procesorom.

U kontinentalnoj Kini umjesto toga preuzmite ISO-e kineskog izdanja s [omarchy.cn](https://omarchy.cn/).

Omarchy podržava Secure Boot, a [postavit ćete ga](48-security.md#secure-boot) nakon što Omarchy bude instaliran. Sam USB stick još se ne može pokrenuti s uključenom tom opcijom, pa isključite **Secure Boot** u UEFI postavkama prije pokretanja sticka, ali ostavite **TPM 2.0** uključen.

Niste spremni za instalaciju? Pritisnite `Space` na pozdravnom zaslonu instalacijskog programa da biste isprobali punu Omarchy radnu površinu bez dodirivanja svojih diskova. Hardver i upravljački programi vašeg stroja postavljeni su za sesiju, pa možete stvarno testirati Wi-Fi, zvuk, teme i aplikacije.

Zatim odgovorite na pitanja o konfiguraciji i potvrdite ih ovako:

 ![install-config](images/install-config.webp)

Zatim odaberite pogon za svoju instalaciju, zavalite se i gledajte predstavu instalacije. Na najbržim modernim strojevima može biti gotova za manje od minute, ali ni na starijem računalu ne bi smjela trajati dulje od 5 minuta.

 ![install-done](images/install-done.webp)

Sada ste spremni za Omarchy!

### Koristite žičanu tipkovnicu ili tipkovnicu od 2.4ghz!

Šifriranje cijelog diska neće vam dopustiti da lozinku pri pokretanju unesete s Bluetooth tipkovnice. Baš kao što ne možete koristiti Bluetooth tipkovnicu za ulazak u BIOS na PC-ju. Trebat će vam tipkovnica koja koristi 2.4ghz dongle ili kabel (što je ionako puno ugodnije zbog latencije!). Osobno obožavam [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalacija za drugog vlasnika

Ako postavljate stroj za nekoga drugoga — člana obitelji, novog zaposlenika, kupca — ne biste trebali odgovarati na osobna pitanja u njihovo ime. Pritisnite `Ctrl + C` na samom prvom zaslonu instalacijskog programa (odabir tipkovnice) i Omarchy će umjesto toga ponuditi pripremu stroja za drugog vlasnika. Sustav se odmah instalira, ali sve osobno postavljanje — raspored tipkovnice, korisničko ime, lozinka — odgađa se dok se stroj prvi put ne pokrene. Pogon je i dalje šifriran, a lozinka koju novi vlasnik odabere pri tom prvom pokretanju postaje i lozinka za šifriranje. (Stroj koji ste već koristili također se može predati bez ponovne instalacije — pogledajte [resetiranje računala](48-security.md).)

### Instalacije bez nadzora

ISO se može instalirati i potpuno samostalno — bez tipkovnice, bez čarobnjaka — kada mu se konfiguracija preda na drugom pogonu. Tako se Omarchy tretira kao osnovna slika za VM-ove i flote strojeva. Pogledajte [instalacije bez nadzora](51-unattended-installs.md).

### Šifriranje

Omarchy se uvijek instalira sa šifriranjem. To je siguran i odgovoran izbor za svako računalo koje se može izgubiti ili biti ukradeno. Ne želite da itko tko ima pristup vašem hardveru može doći do vaših podataka!

Za stroj koji se mora pokrenuti bez ikoga tko bi upisao lozinku diska, poput udaljenog stroja ili stroja koji ste predali agentu, umjesto toga uključite [prijavu bez lozinke](48-security.md#passwordless-login).

### Jezik

Omarchy govori 50 jezika — isti skup kao omarchy.org — a engleski je zadani. Za promjenu otvorite izbornik Omarchy i idite na _Postavke > Regija > Jezik_ ili pokrenite `omarchy language <code>` u terminalu (`omarchy language list` prikazuje kodove). Izbornik, radna površina i vlastite obavijesti Omarchyja odmah mijenjaju jezik, a svaka aplikacija koju nakon toga otvorite također ga slijedi. Aplikacije koje su već bile otvorene prebacuju se nakon što ih ponovno pokrenete.

Da biste zadržali jezik, ali datume, vremena, brojeve, novac, jedinice i veličine papira pisali onako kako to čini druga regija (recimo engleski s europskim datumima i 24-satnim satom), odaberite regiju u _Postavke > Regija > Formati_, gdje svaki izbor prikazuje uzorak, ili pokrenite `omarchy region formats <code>` (`omarchy region formats list` prikazuje kodove). _Isto kao jezik_ vraća vas na formate samog jezika. Kao i promjena jezika, doseže aplikacije koje nakon toga otvorite.

Omarchy dolazi u dva izdanja. Kinesko izdanje ima Omarchyjeva kineska zrcala i aplikacije koje rade u kontinentalnoj Kini umjesto blokiranih, s njihovim tipkovničkim prečacima; globalno izdanje je sve ostalo. Instalacijski program bira kinesko izdanje prema vremenskoj zoni kontinentalne Kine. Za promjenu odaberite _Kina_ ili _Globalno_ u _Postavke > Regija > Izdanje_ ili pokrenite `omarchy region set cn` ili `omarchy region set global`. Odmah dodaje aplikacije i tipkovničke prečace izdanja te ažurira sustav s njegovih zrcala; razvojni alati poput npm, pip i Go slijede nakon sljedećeg ponovnog pokretanja.

### Pomoć ako zapnete

Ako zapnete, obično možete pronaći nekoga tko je voljan pomoći u kanalu _#omarchy-help_ na [Discordu zajednice](https://omarchy.org/discord).
