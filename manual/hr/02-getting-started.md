# Instaliranje Omarchyja

Na Apple Silicon Macu instalirate iz sustava macOS, bez ISO-a ili USB sticka. Pogledajte [Omarchy za Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Na drugim podržanim računalima Omarchy se instalira s USB sticka za samo nekoliko sekundi na najbržim modernim računalima i za najviše 30 sekundi čak i na starijem računalu. Instalacija je uvijek potpuno šifrirana, a instalacija na cijeli disk briše odabrani pogon, pa svakako napravite sigurnosnu kopiju prije nego što upotrijebite postojeći!

1. [Preuzmite ISO sustava Omarchy](https://omarchy.org/) za svoje računalo (u nastavku pogledajte [koji ISO](#which-iso)).
2. Stavite ga na USB stick. Upotrijebite [Rufus](https://rufus.ie/) na Windowsima, [balenaEtcher](https://etcher.balena.io/) na Macu ili [caligula](https://github.com/ifd3f/caligula) na Linuxu.
3. Isključite **Secure Boot** u postavkama UEFI-ja (zaslon firmvera koji starija PC računala nazivaju BIOS), ali ostavite **TPM 2.0** uključen. Omarchy podržava Secure Boot, ali sam USB stick još se ne može pokrenuti dok je on uključen, pa ga [postavite](49-security.md#secure-boot) nakon što instalirate Omarchy.
4. Pokrenite sustav sa sticka.
5. Odgovorite na pitanja za konfiguraciju i potvrdite ih ovako:

   ![Tablica instalacijskog programa s pregledom vaših odgovora, s opcijama Da i „Ne, promijeni” ispod](images/install-config.webp)

6. Odaberite pogon za instalaciju, opustite se i gledajte predstavu instalacije.

   ![Instalacijski program javlja da je Omarchy instaliran za 2,51 sekunde, s gumbom Ponovno pokreni sada](images/install-done.webp)

Sada ste spremni za Omarchy!

Niste spremni za instalaciju? Pritisnite `Space` na početnom zaslonu instalacijskog programa i isprobajte cijelu radnu površinu Omarchyja bez diranja diskova. Hardver i upravljački programi vašeg računala postavljeni su za tu sesiju, pa možete stvarno testirati Wi-Fi, zvuk, teme i aplikacije.

### Koji ISO

Postoje tri ISO-a, pa odaberite onaj za svoje računalo:

- **x86** za PC računala s Intelovim ili AMD-ovim procesorom.
- **ARM** za NVIDIA DGX Spark, prijenosna računala RTX Spark tvrtki ASUS i Dell te Raspberry Pi 4.
- **Snapdragon** za prijenosna računala s procesorom Qualcomm Snapdragon.

U kontinentalnoj Kini umjesto toga preuzmite ISO-e kineskog izdanja s [omarchy.cn](https://omarchy.cn/).

### Cijeli disk ili dual boot

Instalacijski program nudi dvije vrste instalacije:

- **Instalacija na cijeli disk** preuzima cijeli pogon i briše ga.
- **Instalacija u slobodan prostor** smješta Omarchy u nedodijeljeni prostor na pogonu. Tako možete koristiti dual boot uz Windows ili drugi OS. Najprije ćete u Windowsima morati isključiti BitLocker. Pogledajte [instalacija s dual bootom](04-dual-boot-install.md).

### Upotrijebite žičanu tipkovnicu ili tipkovnicu od 2.4ghz!

Šifriranje cijelog diska neće vam dopustiti da pri pokretanju unesete lozinku s Bluetooth tipkovnice, baš kao što Bluetooth tipkovnicu ne možete upotrijebiti ni za ulazak u BIOS na PC računalu. Trebat će vam tipkovnica koja koristi 2.4ghz dongle ili kabel (što je ionako puno ugodnije zbog latencije!). Osobno obožavam [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instaliranje za drugog vlasnika

Ako postavljate računalo za nekoga drugoga (člana obitelji, novog zaposlenika, kupca), ne biste trebali odgovarati na osobna pitanja u njihovo ime. Pritisnite `Ctrl + C` na samom prvom zaslonu instalacijskog programa (odabir tipkovnice) i Omarchy će umjesto toga ponuditi pripremu računala za drugog vlasnika.

Sustav se odmah instalira, ali sva osobna postavka (raspored tipkovnice, korisničko ime, lozinka) odgađa se dok se računalo prvi put ne pokrene. Pogon je i dalje šifriran, a lozinka koju novi vlasnik odabere pri tom prvom pokretanju postaje i lozinka za šifriranje.

Računalo koje ste već koristili također možete predati bez ponovne instalacije. Pogledajte [resetiranje računala](49-security.md).

### Instalacije bez nadzora

ISO se može i potpuno samostalno instalirati, bez tipkovnice i bez čarobnjaka, kada mu se konfiguracija preda na drugom pogonu. Tako Omarchy možete tretirati kao osnovnu sliku za VM-ove i flote računala. Pogledajte [instalacije bez nadzora](06-unattended-installs.md).

### Šifriranje

Ne postoji mogućnost instalacije bez šifriranja. To je siguran i odgovoran izbor za svako računalo koje se može izgubiti ili biti ukradeno. Ne želite da bilo tko tko ima pristup vašem hardveru može doći do vaših podataka!

Za računalo koje se mora pokrenuti kada ondje nema nikoga tko bi upisao lozinku diska, poput udaljenog računala ili računala koje ste predali agentu, umjesto toga uključite [Prijavu bez lozinke](49-security.md#passwordless-login).

### Pomoć ako zapnete

Ako zapnete, obično možete pronaći nekoga tko je voljan pomoći u kanalu _#omarchy-help_ na [Discordu zajednice](https://omarchy.org/discord).
