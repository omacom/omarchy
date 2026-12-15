# Namestitev sistema Omarchy

Na računalniku Apple Silicon Mac namestite iz sistema macOS, brez slike ISO ali ključka USB. Glejte [Omarchy za Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Na drugih podprtih napravah se Omarchy namesti s ključka USB v manj kot minuti na najhitrejših sodobnih napravah in v največ 5 minutah tudi na starejšem računalniku. Namestitev je vedno v celoti šifrirana, namestitev na celoten disk pa izbriše izbrani pogon, zato pred uporabo obstoječega pogona obvezno naredite varnostno kopijo!

1. [Prenesite sliko ISO sistema Omarchy](https://omarchy.org/) za svojo napravo (glejte [katero sliko ISO](#which-iso) spodaj).
2. Zapišite jo na ključek USB. V sistemu Windows uporabite [Rufus](https://rufus.ie/), na računalniku Mac [balenaEtcher](https://etcher.balena.io/), v sistemu Linux pa [caligula](https://github.com/ifd3f/caligula).
3. Izklopite **Secure Boot** v nastavitvah UEFI (zaslon vdelane programske opreme, ki ga starejši osebni računalniki imenujejo BIOS), vendar pustite **TPM 2.0** vklopljen. Omarchy podpira Secure Boot, vendar se ključek USB z vklopljeno možnostjo še ne more zagnati, zato ga [nastavite](49-security.md#secure-boot), ko je Omarchy nameščen.
4. Zaženite se s ključka.
5. Odgovorite na vprašanja o konfiguraciji in jih potrdite takole:

![Pregledna tabela namestitvenega programa z vašimi odgovori ter možnostma Da in »Ne, spremeni« spodaj](images/install-config.webp)

6. Izberite pogon za namestitev, se usedite nazaj in uživajte v predstavi namestitve.

![Namestitveni program sporoča, da je bil Omarchy nameščen v 2,51 sekunde, z gumbom Ponovno zaženi zdaj](images/install-done.webp)

Zdaj ste pripravljeni na Omarchy!

Niste pripravljeni na namestitev? Na pozdravnem zaslonu namestitvenega programa pritisnite `Space`, da preizkusite celotno namizje Omarchy, ne da bi se dotaknili svojih diskov. Strojna oprema in gonilniki vaše naprave so nastavljeni za sejo, zato lahko zares preizkusite Wi-Fi, zvok, teme in aplikacije.

### Katero sliko ISO

Na voljo so tri slike ISO, zato izberite tisto za svojo napravo:

- **x86** za osebne računalnike s procesorjem Intel ali AMD.
- **ARM** za NVIDIA DGX Spark, prenosnike RTX Spark podjetij ASUS in Dell ter Raspberry Pi 4.
- **Snapdragon** za prenosnike s procesorjem Qualcomm Snapdragon.

V celinski Kitajski namesto tega prenesite slike ISO kitajske izdaje z [omarchy.cn](https://omarchy.cn/).

### Namestitev na celoten disk ali dvojni zagon

Namestitveni program ponuja dve vrsti namestitve:

- **Namestitev na celoten disk** prevzame celoten pogon in ga izbriše.
- **Namestitev v prosti prostor** namesti Omarchy v nedodeljeni prostor na pogonu. Tako lahko uporabljate dvojni zagon poleg sistema Windows ali drugega operacijskega sistema. Najprej boste morali v sistemu Windows izklopiti BitLocker. Glejte [namestitev z dvojnim zagonom](04-dual-boot-install.md).

### Uporabite žično tipkovnico ali tipkovnico 2.4ghz!

Šifriranje celotnega diska vam ob zagonu ne bo omogočilo vnosa gesla s tipkovnico Bluetooth, tako kot tipkovnice Bluetooth ne morete uporabiti za vstop v BIOS na osebnem računalniku. Potrebovali boste tipkovnico, ki uporablja ključek 2.4ghz ali kabel (kar je tako ali tako veliko lepše zaradi zakasnitve!). Osebno obožujem [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Namestitev za drugega lastnika

Če napravo nastavljate za nekoga drugega (družinskega člana, novega zaposlenega, kupca), ne bi smeli namesto njega odgovarjati na osebna vprašanja. Na čisto prvem zaslonu namestitvenega programa (izbira tipkovnice) pritisnite `Ctrl + C` in Omarchy bo namesto tega ponudil pripravo naprave za drugega lastnika.

Sistem se namesti takoj, vendar se vsa osebna nastavitev (razporeditev tipkovnice, uporabniško ime, geslo) odloži do prvega zagona naprave. Pogon je še vedno šifriran, geslo, ki ga novi lastnik izbere ob tem prvem zagonu, pa postane tudi geslo za šifriranje.

Napravo, ki ste jo že uporabljali, lahko predate tudi brez ponovne namestitve. Glejte [ponastavitev računalnika](49-security.md).

### Nenadzorovane namestitve

Slika ISO se lahko namesti tudi popolnoma samostojno, brez tipkovnice in brez čarovnika, ko dobi svojo konfiguracijo na drugem pogonu. Tako lahko Omarchy obravnavate kot osnovno sliko za VM in skupine naprav. Glejte [nenadzorovane namestitve](06-unattended-installs.md).

### Šifriranje

Namestitve brez šifriranja ni mogoče izbrati. To je varna in odgovorna izbira za vsak računalnik, ki ga je mogoče izgubiti ali ukrasti. Ne želite, da bi lahko kdorkoli z dostopom do vaše strojne opreme prišel do vaših podatkov!

Za napravo, ki se mora zagnati, ne da bi bil kdo zraven in vtipkal geslo za disk, na primer oddaljena naprava ali naprava, ki ste jo predali agentu, namesto tega vklopite [Prijava brez gesla](49-security.md#passwordless-login).

### Jezik

Omarchy govori 50 jezikov, enak nabor kot omarchy.org, privzeti jezik pa je angleščina. Za preklop odprite meni Omarchy in pojdite na _Nastavitve > Regija > Jezik_ ali v terminalu zaženite `omarchy language <code>` (`omarchy language list` prikaže kode). Meni, namizje in lastna obvestila sistema Omarchy takoj spremenijo jezik, vsaka aplikacija, ki jo odprete pozneje, pa jim sledi. Aplikacije, ki so že odprte, se preklopijo, ko jih znova zaženete.

![Meni Omarchy preklaplja med angleščino, katalonščino, grščino, poljščino in singalščino](images/language-menu.webp)

Če želite obdržati jezik, vendar datume, čase, številke, denar, enote in velikosti papirja zapisovati tako, kot to počne druga regija (na primer angleščina z evropskimi datumi in 24-urno uro), izberite regijo pod _Nastavitve > Regija > Oblike_, kjer vsaka izbira prikaže vzorec, ali zaženite `omarchy region formats <code>` (`omarchy region formats list` prikaže kode). _Enako kot jezik_ se vrne na oblike samega jezika. Tako kot preklop jezika tudi ta sprememba doseže aplikacije, ki jih odprete pozneje.

Omarchy je na voljo v dveh izdajah. Kitajska izdaja ima kitajska zrcala sistema Omarchy (strežnike, s katerih se prenašajo posodobitve) in aplikacije, ki delujejo v celinski Kitajski, namesto blokiranih, skupaj z njihovimi bližnjicami na tipkovnici. Globalna izdaja je vse ostalo. Namestitveni program izbere kitajsko izdajo na podlagi časovnega pasu celinske Kitajske.

Za preklop izberite _Kitajska_ ali _Globalna_ pod _Nastavitve > Regija > Izdaja_ ali zaženite `omarchy region set cn` ali `omarchy region set global`. Takoj doda aplikacije in bližnjice na tipkovnici izdaje ter posodobi sistem z njenih zrcal; razvojna orodja, kot so npm, pip in Go, sledijo po naslednjem ponovnem zagonu.

### Pomoč, če obtičite

Če obtičite, lahko običajno najdete nekoga, ki vam je pripravljen pomagati, v kanalu _#omarchy-help_ na [skupnostnem Discordu](https://omarchy.org/discord).
