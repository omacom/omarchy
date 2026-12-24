# Instaliranje Omarchy

Na Apple Silicon Macu instaliraš iz macOS-a umjesto toga, bez ISO-a ili USB sticka. Pogledaj [Omarchy za Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Na drugim podržanim računalima Omarchy se instalira s USB sticka za manje od minute na najbržim modernim računalima i za najviše 5 minuta čak i na starijem računalu. Instalacija je uvijek potpuno šifrirana, a instalacija na cijeli disk briše odabrani pogon, pa svakako napravi sigurnosnu kopiju prije nego što upotrijebiš postojeći!

1. [Preuzmi Omarchy ISO](https://omarchy.org/) za svoje računalo (u nastavku pogledaj [koji ISO](#which-iso)).
2. Stavi ga na USB stick. Koristi [Rufus](https://rufus.ie/) na Windowsu, [balenaEtcher](https://etcher.balena.io/) na Macu ili [caligula](https://github.com/ifd3f/caligula) na Linuxu.
3. Isključi **Secure Boot** u UEFI postavkama (zaslon firmvera koji starija PC računala nazivaju BIOS), ali ostavi **TPM 2.0** uključen. Omarchy podržava Secure Boot, ali se sam USB stick s njim još ne može pokrenuti, pa ga [postavi](49-security.md#secure-boot) nakon što se Omarchy instalira.
4. Pokreni računalo sa sticka.
5. Odgovori na konfiguracijska pitanja i potvrdi ih ovako:

![Tablica instalacijskog programa s pregledom tvojih odgovora, s Da i „Ne, promijeni to“ ispod](images/install-config.webp)

6. Odaberi pogon za svoju instalaciju, sjedni, opusti se i gledaj kako instalacija odrađuje svoju predstavu.

![Instalacijski program javlja da je Omarchy instaliran za 2,51 sekunde, s gumbom Reboot Now](images/install-done.webp)

Sada si spreman za Omarchy!

Nisi spreman za instalaciju? Pritisni `Space` na početnom zaslonu instalacijskog programa i isprobaj cijelu radnu površinu Omarchy bez diranja svojih diskova. Hardver i upravljački programi tvog računala postavljeni su za sesiju, pa stvarno možeš testirati Wi-Fi, zvuk, teme i aplikacije.

### Koji ISO

Postoje tri ISO-a, pa odaberi onaj za svoje računalo:

- **x86** za PC računala s Intel ili AMD procesorom.
- **ARM** za NVIDIA DGX Spark, RTX Spark prijenosna računala tvrtki ASUS i Dell te Raspberry Pi 4.
- **Snapdragon** za prijenosna računala s Qualcomm Snapdragon procesorom.

U kontinentalnoj Kini umjesto toga preuzmi ISO-e kineskog izdanja s [omarchy.cn](https://omarchy.cn/).

### Instalacija na cijeli disk ili dual boot

Instalacijski program nudi dvije vrste instalacije:

- **Instalacija na cijeli disk** preuzima cijeli pogon i briše ga.
- **Instalacija u slobodan prostor** smješta Omarchy u nedodijeljeni prostor na pogonu. Tako radiš dual boot uz Windows ili drugi OS. Prvo ćeš u Windowsu morati isključiti BitLocker. Pogledaj [instalacija s dual bootom](04-dual-boot-install.md).

### Koristi žičanu ili 2.4ghz tipkovnicu!

Šifriranje cijelog diska neće ti dopustiti da lozinku uneseš s Bluetooth tipkovnice pri pokretanju, baš kao što Bluetooth tipkovnicu ne možeš koristiti ni za ulazak u BIOS na PC-ju. Trebat će ti tipkovnica koja ili koristi 2.4ghz dongle ili kabel (što je ionako puno ljepše zbog latencije!). Osobno obožavam [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instaliranje za drugog vlasnika

Ako postavljaš računalo za nekog drugog (člana obitelji, novog zaposlenika, kupca), ne bi trebao u njegovo ime odgovarati na osobna pitanja. Pritisni `Ctrl + C` na samom prvom zaslonu instalacijskog programa (odabir tipkovnice) i Omarchy će umjesto toga ponuditi pripremu računala za drugog vlasnika.

Sustav se instalira odmah, ali sva osobna postavljanja (raspored tipkovnice, korisničko ime, lozinka) odgađaju se dok se računalo prvi put ne pokrene. Pogon je i dalje šifriran, a lozinka koju novi vlasnik odabere pri tom prvom pokretanju postaje i lozinka za šifriranje.

Računalo koje si već koristio možeš predati i bez ponovne instalacije. Pogledaj [resetiranje računala](49-security.md).

### Instalacije bez nadzora

ISO se može instalirati i potpuno samostalno, bez tipkovnice i bez čarobnjaka, kada mu se konfiguracija preda na drugom pogonu. Tako Omarchy tretiraš kao osnovnu sliku za VM i strojeve u floti. Pogledaj [instalacije bez nadzora](06-unattended-installs.md).

### Šifriranje

Nema opcije instalacije bez šifriranja. To je siguran i odgovoran izbor za svako računalo koje se ikada može izgubiti ili biti ukradeno. Ne želiš da itko tko ima pristup tvom hardveru može doći do tvojih podataka!

Za računalo koje se mora pokrenuti bez ikoga tko bi upisao lozinku diska, poput udaljenog računala ili onoga koje si predao agentu, umjesto toga uključi [prijavu bez lozinke](49-security.md#passwordless-login).

### Jezik

Omarchy govori 50 jezika, isti skup kao omarchy.org, a engleski je zadani. Za promjenu otvori izbornik Omarchy i idi na _Postavljanje > Regija > Jezik_ ili u terminalu pokreni `omarchy language <code>` (`omarchy language list` prikazuje kodove). Izbornik, radna površina i vlastite obavijesti sustava Omarchy odmah mijenjaju jezik, a svaka aplikacija koju nakon toga otvoriš slijedi ih. Aplikacije koje su već bile otvorene promijenit će jezik kada ih ponovno pokreneš.

![Izbornik Omarchy koji se prebacuje između engleskog, katalonskog, grčkog, poljskog i sinhalskog](images/language-menu.webp)

Da zadržiš jezik, ali datume, vremena, brojeve, novac, jedinice i veličine papira pišeš onako kako to radi druga regija (recimo engleski s europskim datumima i 24-satnim satom), odaberi regiju pod _Postavljanje > Regija > Formati_, gdje svaki izbor prikazuje uzorak, ili pokreni `omarchy region formats <code>` (`omarchy region formats list` prikazuje kodove). _Isto kao jezik_ vraća na formate samog jezika. Kao i promjena jezika, doseže aplikacije koje nakon toga otvoriš.

Omarchy dolazi u dva izdanja. Kinesko izdanje ima kineska zrcala sustava Omarchy (poslužitelje s kojih se preuzimaju ažuriranja) i aplikacije koje rade u kontinentalnoj Kini umjesto blokiranih, s njihovim tipkovničkim prečacima. Globalno izdanje je sve ostalo. Instalacijski program kinesko izdanje odabire prema vremenskoj zoni kontinentalne Kine.

Za promjenu odaberi _Kina_ ili _Globalno_ pod _Postavljanje > Regija > Izdanje_ ili pokreni `omarchy region set cn` ili `omarchy region set global`. Odmah dodaje aplikacije i tipkovničke prečace izdanja te ažurira sustav s njegovih zrcala; razvojni alati kao što su npm, pip i Go slijede nakon sljedećeg ponovnog pokretanja.

### Pomoć ako zapneš

Ako zapneš, obično možeš pronaći nekoga tko je voljan pomoći u kanalu _#omarchy-help_ na [Discordu zajednice](https://omarchy.org/discord).
