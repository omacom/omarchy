# Začetek

Omarchy se namesti z datoteko ISO. Izbirate lahko med namestitvijo na celoten disk, ki prevzame celoten pogon, ali namestitvijo v prosti prostor, ki Omarchy namesti v nedodeljeni prostor na pogonu — tako ga zaženete v dvojnem zagonu ob sistemu Windows ali drugem OS (glejte [namestitev z dvojnim zagonom](50-dual-boot-install.md) — upoštevajte, da boste morali v sistemu Windows najprej izklopiti BitLocker). V obeh primerih je namestitev privzeto v celoti šifrirana, možnost za celoten disk pa bo izbrisala izbrani pogon, zato pred uporabo obstoječega pogona obvezno naredite varnostno kopijo!

Na računalniku Apple Silicon Mac namestitev namesto tega izvedete iz sistema macOS, brez datoteke ISO ali ključka USB. Glejte [Omarchy za Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Najprej [prenesite datoteko Omarchy ISO](https://omarchy.org/), jo namestite na ključek USB (v sistemu Windows uporabite [Rufus](https://rufus.ie/), na Macu [balenaEtcher](https://etcher.balena.io/) ali v Linuxu [caligula](https://github.com/ifd3f/caligula)) in zaženite računalnik z njega.

_V BIOS-u morate izklopiti Secure Boot in/ali TPM. Za namestitev Omarchyja ju morate izklopiti. Gre za Microsoftova varnostna mehanizma, namenjena sistemu Windows in z Microsoftom povezanim distribucijam Linuxa._

Nato odgovorite na vprašanja o konfiguraciji in jih potrdite takole:

 ![install-config](images/install-config.webp)

Nato izberite pogon za namestitev ter se usedite in opazujte predstavo namestitve. Na najhitrejših sodobnih računalnikih je lahko končana v manj kot minuti, a tudi na starejšem računalniku ne bi smela trajati več kot 5 minut.

 ![install-done](images/install-done.webp)

Zdaj ste pripravljeni na Omarchy!

### Uporabite žično tipkovnico ali tipkovnico z 2.4ghz!

Šifriranje celotnega diska vam ob zagonu ne bo omogočilo vnosa gesla s tipkovnico Bluetooth. Tako kot na PC-ju tipkovnice Bluetooth ne morete uporabiti za vstop v BIOS. Potrebovali boste tipkovnico, ki uporablja ključek 2.4ghz ali kabel (kar je zaradi zakasnitve tako ali tako veliko prijetneje!). Osebno obožujem [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Namestitev za drugega lastnika

Če računalnik pripravljate za nekoga drugega — družinskega člana, novega zaposlenega, kupca — na osebna vprašanja ne odgovarjajte v njihovem imenu. Na čisto prvem zaslonu namestitvenega programa (izbira tipkovnice) pritisnite `Ctrl + C` in Omarchy vam bo ponudil, da računalnik pripravi za drugega lastnika. Sistem se namesti takoj, vsa osebna nastavitev — razporeditev tipkovnice, uporabniško ime, geslo — pa je odložena do prvega zagona računalnika. Pogon je še vedno privzeto šifriran, geslo, ki ga novi lastnik izbere ob tem prvem zagonu, pa postane tudi geslo za šifriranje. (Računalnik, ki ste ga že uporabljali, lahko predate tudi brez ponovne namestitve — glejte [ponastavitev računalnika](48-security.md).)

### Namestitve brez nadzora

Datoteka ISO se lahko namesti tudi popolnoma sama — brez tipkovnice, brez čarovnika — če ji konfiguracijo posredujete na drugem pogonu. Tako Omarchy obravnavate kot osnovno sliko za VM in flote računalnikov. Glejte [namestitve brez nadzora](51-unattended-installs.md).

### Šifriranje

Omarchy se vedno namesti s šifriranjem. To je varna in odgovorna izbira za vsak računalnik, ki ga je mogoče izgubiti ali ukrasti. Ne želite, da bi lahko kdorkoli z dostopom do vaše strojne opreme prišel do vaših podatkov!

Za računalnik, ki se mora zagnati, ne da bi bil kdo ob njem in vnesel geslo za disk, na primer oddaljeni računalnik ali tak, ki ste ga predali agentu, namesto tega vklopite [prijavo brez gesla](48-security.md#passwordless-login).

### Jezik

Omarchy govori 50 jezikov — enak nabor kot omarchy.org — privzeti pa je angleščina. Za preklop odprite meni Omarchy in pojdite na _Nastavitve > Regija > Jezik_ ali v terminalu zaženite `omarchy language <code>` (`omarchy language list` prikaže kode). Meni, namizje in lastna obvestila Omarchyja takoj spremenijo jezik, vsaka aplikacija, ki jo odprete pozneje, pa jim sledi. Aplikacije, ki so bile že odprte, preklopijo, ko jih znova zaženete.

Če želite obdržati jezik, a datume, čase, številke, denar, enote in velikosti papirja pisati tako, kot to počne druga regija (na primer angleščina z evropskimi datumi in 24-urno uro), izberite regijo pod _Nastavitve > Regija > Oblike zapisa_, kjer vsaka izbira prikaže vzorec, ali zaženite `omarchy region formats <code>` (`omarchy region formats list` prikaže kode). _Enako kot jezik_ vas vrne na oblike zapisa, ki pripadajo jeziku. Tako kot preklop jezika tudi ta doseže aplikacije, ki jih odprete pozneje.

Omarchy je na voljo v dveh izdajah. Kitajska izdaja ima Omarchyjeva kitajska zrcala in aplikacije, ki delujejo v celinski Kitajski namesto blokiranih, skupaj z njihovimi bližnjicami na tipkovnici; globalna izdaja je vse ostalo. Namestitveni program kitajsko izdajo izbere na podlagi časovnega pasu celinske Kitajske. Za preklop izberite _Kitajska_ ali _Globalna_ pod _Nastavitve > Regija > Izdaja_ ali zaženite `omarchy region set cn` ali `omarchy region set global`. Tako takoj doda aplikacije in bližnjice na tipkovnici iz izdaje ter posodobi sistem iz njenih zrcal; razvojna orodja, kot so npm, pip in Go, sledijo po naslednjem ponovnem zagonu.

### Pomoč, če obtičite

Če obtičite, lahko običajno najdete nekoga, ki vam je pripravljen pomagati, v kanalu _#omarchy-help_ na [Discordu skupnosti](https://omarchy.org/discord).
