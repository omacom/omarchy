# Prvi koraki

Omarchy se namesti z ISO-jem. Izberete lahko med namestitvijo na celoten disk, ki prevzame celoten pogon, ali namestitvijo v prosti prostor, ki Omarchy namesti v nedodeljeni prostor na pogonu — tako izvedete dvojni zagon poleg Windows ali drugega OS (glejte [namestitev z dvojnim zagonom](50-dual-boot-install.md) — upoštevajte, da boste morali v Windows najprej izklopiti BitLocker). V obeh primerih je namestitev privzeto nastavljena na polno šifriranje, možnost za celoten disk pa bo izbrisala izbrani pogon, zato pred uporabo obstoječega pogona obvezno naredite varnostno kopijo!

Na Macu z Apple Silicon namestitev namesto tega izvedete iz macOS, brez ISO-ja ali USB ključka. Glejte [Omarchy za Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Najprej [prenesite ISO Omarchy](https://omarchy.org/), ga namestite na USB ključek (v Windows uporabite [Rufus](https://rufus.ie/), na Macu [balenaEtcher](https://etcher.balena.io/), v Linuxu pa [caligula](https://github.com/ifd3f/caligula)) in zaženite računalnik s ključka.

_V BIOS-u morate izklopiti Secure Boot in/ali TPM. Za namestitev Omarchy ju morate izklopiti. Gre za Microsoftova varnostna mehanizma, namenjena Windows in z Microsoftom povezanim distribucijam Linuxa._

Nato odgovorite na vprašanja o konfiguraciji in jih potrdite takole:

 ![install-config](images/install-config.webp)

Nato izberite pogon za namestitev ter se usedite in opazujte predstavo namestitve. Na najhitrejših sodobnih računalnikih je lahko končana v manj kot minuti, a tudi na starejšem računalniku ne bi smela trajati več kot 5 minut.

 ![install-done](images/install-done.webp)

Zdaj ste pripravljeni na Omarchy!

### Uporabite žično tipkovnico ali tipkovnico 2.4ghz!

Šifriranje celotnega diska vam ob zagonu ne bo omogočilo vnosa gesla s tipkovnico Bluetooth. Tako kot tipkovnice Bluetooth ne morete uporabiti za vstop v BIOS na PC-ju. Potrebovali boste tipkovnico, ki uporablja sprejemnik 2.4ghz ali kabel (kar je zaradi zakasnitve tako ali tako veliko bolj prijetno!). Osebno obožujem [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Namestitev za drugega lastnika

Če računalnik nastavljate za nekoga drugega — družinskega člana, novega zaposlenega, kupca — na osebna vprašanja ne bi smeli odgovarjati v njihovem imenu. Na čisto prvem zaslonu namestitvenega programa (izbira tipkovnice) pritisnite `Ctrl + C` in Omarchy vam bo namesto tega ponudil, da računalnik pripravite za drugega lastnika. Sistem se namesti takoj, vsa osebna nastavitev — razporeditev tipkovnice, uporabniško ime, geslo — pa je odložena do prvega zagona računalnika. Pogon je še vedno šifriran, geslo, ki ga novi lastnik izbere ob tem prvem zagonu, pa postane tudi geslo za šifriranje. (Računalnik, ki ste ga že uporabljali, lahko predate tudi brez ponovne namestitve — glejte [ponastavitev računalnika](48-security.md).)

### Nenadzorovane namestitve

ISO lahko namestitev izvede tudi povsem sam — brez tipkovnice, brez čarovnika — ko mu konfiguracijo predate na drugem pogonu. Tako Omarchy obravnavate kot osnovno sliko za VM in flote računalnikov. Glejte [nenadzorovane namestitve](51-unattended-installs.md).

### Šifriranje

Omarchy je vedno nameščen s šifriranjem. To je varna in odgovorna izbira za vsak računalnik, ki ga je mogoče izgubiti ali ukrasti. Ne želite, da bi kdorkoli z dostopom do vaše strojne opreme lahko prišel do vaših podatkov!

Za računalnik, ki se mora zagnati, ne da bi bil kdo tam in vtipkal geslo za disk, kot je oddaljeni računalnik ali računalnik, ki ste ga predali agentu, namesto tega vklopite [prijava brez gesla](48-security.md#passwordless-login).

### Jezik

Omarchy govori 50 jezikov — isti nabor kot omarchy.org — in angleščina je privzeti jezik. Za preklop odprite meni Omarchy in pojdite na _Nastavitev > Regija > Jezik_ ali v terminalu zaženite `omarchy language <code>` (`omarchy language list` pokaže kode). Meni, namizje in obvestila Omarchy takoj spremenijo jezik, vsaka aplikacija, ki jo odprete pozneje, pa prav tako. Aplikacije, ki so že odprte, preklopijo, ko jih znova zaženete.

Če želite obdržati jezik, a datume, čase, številke, denar, enote in velikosti papirja pisati tako, kot to počne druga regija (recimo angleščina z evropskimi datumi in 24-urno uro), izberite regijo pod _Nastavitev > Regija > Oblike_, kjer vsaka izbira pokaže vzorec, ali zaženite `omarchy region formats <code>` (`omarchy region formats list` pokaže kode). _Enako kot jezik_ vas vrne na oblike samega jezika. Tako kot preklop jezika tudi to doseže aplikacije, ki jih odprete pozneje.

Omarchy je na voljo v dveh izdajah. Kitajska izdaja ima kitajska zrcala Omarchy ter aplikacije, ki delujejo na celinski Kitajski, namesto blokiranih, skupaj z njihovimi bližnjicami; globalna izdaja je vse ostalo. Namestitveni program kitajsko izdajo izbere na podlagi časovnega pasu celinske Kitajske. Za preklop izberite _Kitajska_ ali _Globalna_ pod _Nastavitev > Regija > Izdaja_ ali zaženite `omarchy region set cn` ali `omarchy region set global`. Takoj doda aplikacije in bližnjice izdaje ter posodobi sistem iz njenih zrcal; razvojna orodja, kot so npm, pip in Go, sledijo po naslednjem ponovnem zagonu.

### Pomoč, če obtičite

Če obtičite, lahko v kanalu _#omarchy-help_ na [Discordu skupnosti](https://omarchy.org/discord) običajno najdete nekoga, ki vam je pripravljen pomagati.
