# Začetek uporabe

Omarchy se namesti z datoteko ISO. Izbirate lahko med namestitvijo na celoten disk, ki prevzame celoten pogon, ali namestitvijo v prosti prostor, ki Omarchy namesti v nedodeljeni prostor na pogonu — tako izvedete dvojni zagon ob sistemu Windows ali drugem operacijskem sistemu (glejte [namestitev z dvojnim zagonom](50-dual-boot-install.md) — upoštevajte, da boste morali v sistemu Windows najprej izklopiti BitLocker). V obeh primerih je namestitev vedno v celoti šifrirana, možnost namestitve na celoten disk pa bo izbrisala izbrani pogon, zato pred uporabo obstoječega pogona obvezno naredite varnostno kopijo!

Na Macu z Apple Silicon namestitev namesto tega izvedete iz sistema macOS, brez datoteke ISO ali ključka USB. Glejte [Omarchy za Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Najprej [prenesite ISO za Omarchy](https://omarchy.org/), ga namestite na ključek USB (v sistemu Windows uporabite [Rufus](https://rufus.ie/), na Macu [balenaEtcher](https://etcher.balena.io/) ali v Linuxu [caligula](https://github.com/ifd3f/caligula)) in zaženite računalnik s ključka.

Na voljo so tri datoteke ISO, zato izberite tisto za svoj računalnik:

- **x86** za osebne računalnike s procesorjem Intel ali AMD.
- **ARM** za NVIDIA DGX Spark, prenosnike RTX Spark podjetij ASUS in Dell ter Raspberry Pi 4.
- **Snapdragon** za prenosnike s procesorjem Qualcomm Snapdragon.

V celinski Kitajski namesto tega prenesite datoteke ISO kitajske izdaje z [omarchy.cn](https://omarchy.cn/).

Omarchy podpira Secure Boot in [ga nastavite](48-security.md#secure-boot), ko je Omarchy nameščen. Sam ključek USB se z vklopljeno možnostjo še ne more zagnati, zato pred zagonom s ključka v nastavitvah UEFI izklopite **Secure Boot**, **TPM 2.0** pa pustite vklopljen.

Niste pripravljeni na namestitev? Na pozdravnem zaslonu namestitvenega programa pritisnite `Space`, da preizkusite celotno namizje Omarchy, ne da bi se dotaknili svojih diskov. Strojna oprema in gonilniki vašega računalnika so nastavljeni za sejo, zato lahko resnično preizkusite Wi-Fi, zvok, teme in aplikacije.

Nato odgovorite na vprašanja o konfiguraciji in jih potrdite takole:

 ![install-config](images/install-config.webp)

Nato izberite pogon za namestitev, se udobno namestite in opazujte predstavo namestitve. Na najhitrejših sodobnih računalnikih je lahko končana v manj kot minuti, a niti na starejšem računalniku ne bi smela trajati več kot 5 minut.

 ![install-done](images/install-done.webp)

Zdaj ste pripravljeni na Omarchy!

### Uporabite žično tipkovnico ali tipkovnico z 2.4ghz!

Šifriranje celotnega diska vam ob zagonu ne bo omogočilo vnosa gesla s tipkovnico Bluetooth. Tako kot na osebnem računalniku tipkovnice Bluetooth ne morete uporabiti za vstop v BIOS. Potrebovali boste tipkovnico, ki uporablja sprejemnik 2.4ghz ali kabel (kar je zaradi zakasnitve tako ali tako veliko lepše!). Osebno obožujem [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Namestitev za drugega lastnika

Če računalnik nastavljate za nekoga drugega — družinskega člana, novega zaposlenega, kupca — ne bi smeli na osebna vprašanja odgovarjati v njihovem imenu. Na čisto prvem zaslonu namestitvenega programa (izbira tipkovnice) pritisnite `Ctrl + C` in Omarchy vam bo ponudil, da računalnik namesto tega pripravi za drugega lastnika. Sistem se namesti takoj, vsa osebna nastavitev — razporeditev tipkovnice, uporabniško ime, geslo — pa je odložena do prvega zagona računalnika. Pogon je še vedno šifriran, geslo, ki ga novi lastnik izbere ob tem prvem zagonu, pa postane tudi geslo za šifriranje. (Računalnik, ki ste ga že uporabljali, lahko predate tudi brez ponovne namestitve — glejte [ponastavitev računalnika](48-security.md).)

### Nenadzorovane namestitve

Datoteka ISO lahko namestitev izvede tudi popolnoma sama — brez tipkovnice, brez čarovnika — kadar ji konfiguracijo podate na drugem pogonu. Tako Omarchy obravnavate kot osnovno sliko za VM in flote računalnikov. Glejte [nenadzorovane namestitve](51-unattended-installs.md).

### Šifriranje

Omarchy je vedno nameščen s šifriranjem. To je varna in odgovorna izbira za vsak računalnik, ki ga lahko izgubite ali vam ga ukradejo. Ne želite, da bi lahko kdorkoli z dostopom do vaše strojne opreme prišel do vaših podatkov!

Za računalnik, ki se mora zagnati, ne da bi bil kdo zraven za vnos gesla za disk, kot je oddaljeni računalnik ali računalnik, ki ste ga predali agentu, namesto tega vklopite [prijavo brez gesla](48-security.md#passwordless-login).

### Jezik

Omarchy govori 50 jezikov — isti nabor kot omarchy.org — angleščina pa je privzeta. Za preklop odprite meni Omarchy in pojdite v _Nastavitev > Regija > Jezik_ ali v terminalu zaženite `omarchy language <code>` (`omarchy language list` prikaže kode). Meni, namizje in lastna obvestila sistema Omarchy takoj spremenijo jezik, vsaka aplikacija, ki jo odprete pozneje, pa jim sledi. Aplikacije, ki so že odprte, preklopijo, ko jih znova zaženete.

Če želite obdržati jezik, vendar datume, ure, številke, denar, enote in velikosti papirja zapisovati tako, kot to počne druga regija (recimo angleščina z evropskimi datumi in 24-urno uro), izberite regijo pod _Nastavitev > Regija > Oblike zapisa_, kjer je ob vsaki izbiri prikazan vzorec, ali zaženite `omarchy region formats <code>` (`omarchy region formats list` prikaže kode). _Enako kot jezik_ vas vrne na oblike zapisa jezika. Tako kot preklop jezika tudi ta sprememba doseže aplikacije, ki jih odprete pozneje.

Omarchy je na voljo v dveh izdajah. Kitajska izdaja ima kitajska zrcala sistema Omarchy ter aplikacije, ki delujejo v celinski Kitajski, namesto blokiranih, skupaj z njihovimi bližnjicami na tipkovnici; globalna izdaja je vse ostalo. Namestitveni program kitajsko izdajo izbere na podlagi časovnega pasu celinske Kitajske. Za preklop izberite _Kitajska_ ali _Globalna_ pod _Nastavitev > Regija > Izdaja_ ali zaženite `omarchy region set cn` ali `omarchy region set global`. Takoj doda aplikacije in bližnjice na tipkovnici izdaje ter posodobi sistem iz njenih zrcal; razvojna orodja, kot so npm, pip in Go, sledijo po naslednjem ponovnem zagonu.

### Pomoč, če obtičite

Če obtičite, lahko v kanalu _#omarchy-help_ na [Discordu skupnosti](https://omarchy.org/discord) običajno najdete nekoga, ki vam je pripravljen pomagati.
