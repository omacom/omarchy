# Začetek uporabe

Omarchy se namesti z datoteko ISO. Izberete lahko med namestitvijo na celoten disk, ki prevzame celoten pogon, ali namestitvijo v prosti prostor, ki Omarchy namesti v nedodeljeni prostor na pogonu — tako izvedete dvojni zagon ob Windows ali drugem OS (glejte [namestitev za dvojni zagon](50-dual-boot-install.md) — upoštevajte, da boste morali v Windows najprej izklopiti BitLocker). V obeh primerih je namestitev privzeto v celoti šifrirana, možnost namestitve na celoten disk pa bo izbrisala izbrani pogon, zato pred uporabo obstoječega pogona obvezno naredite varnostno kopijo!

Na Macu z Apple Silicon namestitev izvedete iz macOS, brez datoteke ISO ali ključka USB. Glejte [Omarchy za Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Najprej [prenesite datoteko Omarchy ISO](https://omarchy.org/), jo zapišite na ključek USB (uporabite [Rufus](https://rufus.ie/) v Windows, [balenaEtcher](https://etcher.balena.io/) na Macu ali [caligula](https://github.com/ifd3f/caligula) v Linuxu) in se zaženite s ključka.

Pred zagonom s ključka USB v nastavitvah UEFI izklopite **Secure Boot**, **TPM 2.0** pa pustite vklopljen. [Secure Boot lahko nastavite](48-security.md#secure-boot), ko je Omarchy nameščen.

Nato odgovorite na vprašanja o konfiguraciji in jih potrdite takole:

 ![install-config](images/install-config.webp)

Nato izberite pogon za namestitev, se usedite nazaj in uživajte v predstavi ob namestitvi. Na najhitrejših sodobnih računalnikih je lahko končana v manj kot minuti, vendar tudi na starejšem računalniku ne bi smela trajati več kot 5 minut.

 ![install-done](images/install-done.webp)

Zdaj ste pripravljeni na Omarchy!

### Uporabite žično tipkovnico ali tipkovnico 2.4ghz!

Šifriranje celotnega diska vam ob zagonu ne bo omogočalo vnosa gesla s tipkovnico Bluetooth. Tako kot tipkovnice Bluetooth ne morete uporabiti za vstop v BIOS na PC-ju. Potrebovali boste tipkovnico, ki uporablja ključek 2.4ghz ali kabel (kar je tako ali tako veliko lepše zaradi zakasnitve!). Osebno obožujem [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Namestitev za drugega lastnika

Če računalnik pripravljate za nekoga drugega — družinskega člana, novega zaposlenega, kupca — ne bi smeli na osebna vprašanja odgovarjati v njihovem imenu. Na prvem zaslonu namestitvenega programa (izbira tipkovnice) pritisnite `Ctrl + C` in Omarchy vam bo ponudil, da računalnik raje pripravi za drugega lastnika. Sistem se namesti takoj, vsa osebna nastavitev — razporeditev tipkovnice, uporabniško ime, geslo — pa je odložena, dokler se računalnik prvič ne zažene. Pogon je še vedno šifriran, geslo, ki ga novi lastnik izbere ob tem prvem zagonu, pa postane tudi geslo za šifriranje. (Računalnik, ki ste ga že uporabljali, lahko predate tudi brez ponovne namestitve — glejte [ponastavitev računalnika](48-security.md).)

### Nenadzorovane namestitve

Datoteka ISO lahko namestitev izvede tudi popolnoma samostojno — brez tipkovnice, brez čarovnika — kadar ji konfiguracijo podate na drugem pogonu. Tako Omarchy obravnavate kot osnovno sliko za VM in flote računalnikov. Glejte [nenadzorovane namestitve](51-unattended-installs.md).

### Šifriranje

Omarchy je vedno nameščen s šifriranjem. To je varna in odgovorna izbira za vsak računalnik, ki ga je mogoče izgubiti ali ukrasti. Ne želite, da bi lahko kdorkoli z dostopom do vaše strojne opreme prišel do vaših podatkov!

Za računalnik, ki se mora zagnati, ne da bi bil kdo zraven in vtipkal geslo za disk, kot je oddaljeni računalnik ali tak, ki ste ga predali agentu, raje vklopite [prijavo brez gesla](48-security.md#passwordless-login).

### Jezik

Omarchy govori 50 jezikov — isti nabor kot omarchy.org — in angleščina je privzeta. Za preklop odprite meni Omarchy in pojdite v _Nastavitve > Regija > Jezik_ ali v terminalu zaženite `omarchy language <code>` (`omarchy language list` pokaže kode). Meni, namizje in lastna obvestila sistema Omarchy takoj spremenijo jezik, vsaka aplikacija, ki jo odprete pozneje, pa jim sledi. Aplikacije, ki so že odprte, se preklopijo, ko jih znova zaženete.

Če želite obdržati jezik, vendar datume, čase, številke, denar, enote in velikosti papirja zapisovati tako, kot to počne druga regija (na primer angleščina z evropskimi datumi in 24-urno uro), izberite regijo v _Nastavitve > Regija > Oblike_, kjer vsaka izbira pokaže vzorec, ali zaženite `omarchy region formats <code>` (`omarchy region formats list` pokaže kode). _Enako kot jezik_ vas vrne na oblike samega jezika. Tako kot preklop jezika tudi to doseže aplikacije, ki jih odprete pozneje.

Omarchy je na voljo v dveh izdajah. Kitajska izdaja ima kitajska zrcala sistema Omarchy in aplikacije, ki delujejo v celinski Kitajski, namesto blokiranih, s svojimi bližnjicami na tipkovnici; globalna izdaja je vse ostalo. Namestitveni program kitajsko izdajo izbere na podlagi časovnega pasu celinske Kitajske. Za preklop izberite _Kitajska_ ali _Globalna_ v _Nastavitve > Regija > Izdaja_ ali zaženite `omarchy region set cn` ali `omarchy region set global`. Takoj doda aplikacije in bližnjice na tipkovnici izdaje ter posodobi sistem iz njenih zrcal; razvojna orodja, kot so npm, pip in Go, sledijo po naslednjem ponovnem zagonu.

### Pomoč, če obtičite

Če obtičite, lahko običajno najdete nekoga, ki vam je pripravljen pomagati, v kanalu _#omarchy-help_ na [Discordu skupnosti](https://omarchy.org/discord).
