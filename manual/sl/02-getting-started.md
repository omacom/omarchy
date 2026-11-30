# Prvi koraki

Omarchy se namesti z ISO-jem. Izbirate lahko med namestitvijo na celoten disk, ki prevzame celoten pogon, ali namestitvijo v prosti prostor, ki Omarchy namesti v nedodeljeni prostor na pogonu — tako izvedete dvojni zagon poleg sistema Windows ali drugega operacijskega sistema (glejte [namestitev z dvojnim zagonom](50-dual-boot-install.md) — upoštevajte, da boste morali v sistemu Windows najprej izklopiti BitLocker). V obeh primerih je namestitev privzeto povsem šifrirana, možnost namestitve na celoten disk pa bo izbrisala izbrani pogon, zato pred uporabo obstoječega pogona obvezno naredite varnostno kopijo!

Na Macu z Apple Silicon namestitev namesto tega izvedete iz sistema macOS, brez ISO-ja ali ključka USB. Glejte [Omarchy za Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Najprej [prenesite ISO sistema Omarchy](https://omarchy.org/), ga zapišite na ključek USB (v sistemu Windows uporabite [Rufus](https://rufus.ie/), na Macu [balenaEtcher](https://etcher.balena.io/), v Linuxu pa [caligula](https://github.com/ifd3f/caligula)) in zaženite računalnik s ključka.

_V BIOS-u morate izklopiti Secure Boot in/ali TPM. Če želite namestiti Omarchy, ju morate izklopiti. Gre za Microsoftovi varnostni shemi, namenjeni sistemu Windows in z Microsoftom povezanim distribucijam Linuxa._

Nato odgovorite na vprašanja o konfiguraciji in jih potrdite takole:

 ![install-config](images/install-config.webp)

Nato izberite pogon za namestitev, se naslonite nazaj in opazujte predstavo namestitve. Na najhitrejših sodobnih računalnikih je lahko končana v manj kot minuti, niti na starejšem računalniku pa ne bi smela trajati več kot 5 minut.

 ![install-done](images/install-done.webp)

Zdaj ste pripravljeni na Omarchy!

### Uporabite žično tipkovnico ali tipkovnico 2.4ghz!

Šifriranje celotnega diska vam ob zagonu ne bo omogočilo vnosa gesla s tipkovnico Bluetooth. Tako kot s tipkovnico Bluetooth na PC-ju ne morete vstopiti v BIOS. Potrebovali boste tipkovnico, ki uporablja sprejemnik 2.4ghz ali kabel (kar je zaradi zakasnitve tako ali tako veliko prijetneje!). Osebno obožujem [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Namestitev za drugega lastnika

Če računalnik pripravljate za nekoga drugega — družinskega člana, novega zaposlenega, kupca — na osebna vprašanja ne bi smeli odgovarjati v njegovem imenu. Na čisto prvem zaslonu namestitvenega programa (izbira tipkovnice) pritisnite `Ctrl + C` in Omarchy bo namesto tega ponudil pripravo računalnika za drugega lastnika. Sistem se namesti takoj, vsa osebna nastavitev — razporeditev tipkovnice, uporabniško ime, geslo — pa je preložena na prvi zagon računalnika. Pogon je privzeto še vedno šifriran, geslo, ki ga novi lastnik izbere ob tem prvem zagonu, pa postane tudi geslo za šifriranje. (Računalnik, ki ste ga že uporabljali, lahko predate tudi brez ponovne namestitve — glejte [ponastavitev računalnika](48-security.md).)

### Nenadzorovane namestitve

ISO se lahko namesti tudi povsem samostojno — brez tipkovnice, brez čarovnika — če mu konfiguracijo posredujete na drugem pogonu. Tako Omarchy obravnavate kot osnovno sliko za VM in računalnike v floti. Glejte [nenadzorovane namestitve](51-unattended-installs.md).

### Šifriranje

Omarchy se vedno namesti s šifriranjem. To je varna in odgovorna izbira za vsak računalnik, ki ga je mogoče izgubiti ali ukrasti. Ne želite, da bi lahko kdorkoli z dostopom do vaše strojne opreme prišel do vaših podatkov!

Za računalnik, ki se mora zagnati brez koga, ki bi vnesel geslo za disk, na primer oddaljeni računalnik ali tak, ki ste ga predali agentu, namesto tega vklopite [Prijava brez gesla](48-security.md#passwordless-login).

### Jezik

Omarchy govori 50 jezikov — isti nabor kot omarchy.org — privzeti jezik pa je angleščina. Za preklop odprite meni Omarchy in pojdite na _Nastavitev > Regija > Jezik_ ali v terminalu zaženite `omarchy language <code>` (`omarchy language list` pokaže kode). Meni, namizje in lastna obvestila sistema Omarchy takoj spremenijo jezik, vsaka aplikacija, ki jo odprete pozneje, pa jim sledi. Aplikacije, ki so že odprte, preklopijo, ko jih znova zaženete.

Če želite obdržati jezik, datume, ure, številke, denar, enote in velikosti papirja pa zapisovati tako, kot to počne druga regija (recimo angleščina z evropskimi datumi in 24-urno uro), izberite regijo pod _Nastavitev > Regija > Oblike_, kjer vsaka izbira pokaže vzorec, ali zaženite `omarchy region formats <code>` (`omarchy region formats list` pokaže kode). _Enako kot jezik_ vrne oblike samega jezika. Tako kot preklop jezika doseže aplikacije, ki jih odprete pozneje.

Omarchy je na voljo v dveh izdajah. Kitajska izdaja ima kitajska zrcala sistema Omarchy ter aplikacije, ki delujejo v celinski Kitajski, namesto blokiranih, skupaj z njihovimi bližnjicami na tipkovnici; globalna izdaja je vse ostalo. Namestitveni program kitajsko izdajo izbere na podlagi časovnega pasu celinske Kitajske. Za preklop izberite _Kitajska_ ali _Globalna_ pod _Nastavitev > Regija > Izdaja_ ali zaženite `omarchy region set cn` ali `omarchy region set global`. Izdaji doda njene aplikacije in bližnjice na tipkovnici ter sistem takoj posodobi iz njenih zrcal; razvijalska orodja, kot so npm, pip in Go, sledijo po vašem naslednjem ponovnem zagonu. Na računalnikih ARM sistemski paketi še naprej prihajajo iz globalnih zrcal, saj kitajska za zdaj vsebujejo le pakete x86.

### Pomoč, če obtičite

Če obtičite, lahko v kanalu _#omarchy-help_ na [Discordu skupnosti](https://omarchy.org/discord) običajno najdete nekoga, ki vam je pripravljen pomagati.
