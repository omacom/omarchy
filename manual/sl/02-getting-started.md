# Začetek

Omarchy se namesti z ISO-jem. Izberete lahko med namestitvijo na celoten disk, ki prevzame celoten pogon, ali namestitvijo v prosti prostor, ki Omarchy namesti v nedodeljeni prostor na pogonu — tako izvedete dvojni zagon poleg sistema Windows ali drugega operacijskega sistema (glejte [namestitev z dvojnim zagonom](50-dual-boot-install.md) — upoštevajte, da boste morali v sistemu Windows najprej izklopiti BitLocker). V obeh primerih je namestitev privzeto v celoti šifrirana, možnost namestitve na celoten disk pa bo izbrisala izbrani pogon, zato pred uporabo obstoječega pogona obvezno naredite varnostno kopijo!

V računalniku Mac z Apple Silicon namestitev namesto tega izvedete iz sistema macOS, brez ISO-ja ali ključka USB. Glejte [Omarchy za Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Najprej [prenesite ISO za Omarchy](https://omarchy.org/), ga zapišite na ključek USB (v sistemu Windows uporabite [Rufus](https://rufus.ie/), v sistemu Mac [balenaEtcher](https://etcher.balena.io/) ali v sistemu Linux [caligula](https://github.com/ifd3f/caligula)) in zaženite računalnik s ključka.

_V BIOS-u morate izklopiti Secure Boot in/ali TPM. Za namestitev sistema Omarchy ju morate izklopiti. To sta Microsoftovi varnostni shemi, namenjeni sistemu Windows in z Microsoftom povezanim distribucijam Linuxa._

Nato odgovorite na vprašanja o konfiguraciji in jih potrdite takole:

 ![install-config](images/install-config.webp)

Nato izberite pogon za namestitev, se usedite nazaj in opazujte potek namestitve. Na najhitrejših sodobnih računalnikih je lahko končana v manj kot minuti, niti na starejšem računalniku pa ne bi smela trajati več kot 5 minut.

 ![install-done](images/install-done.webp)

Zdaj ste pripravljeni na Omarchy!

### Uporabite žično tipkovnico ali tipkovnico 2.4ghz!

Šifriranje celotnega diska vam ob zagonu ne bo omogočilo vnosa gesla s tipkovnico Bluetooth. Tako kot v računalniku PC s tipkovnico Bluetooth ne morete vstopiti v BIOS. Potrebovali boste tipkovnico, ki uporablja ključek 2.4ghz ali kabel (kar je zaradi zakasnitve tako ali tako veliko nicer!). Osebno obožujem [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Namestitev za drugega lastnika

Če računalnik nastavljate za nekoga drugega — družinskega člana, novega zaposlenega, kupca — na osebna vprašanja ne bi smeli odgovarjati v njegovem imenu. Na čisto prvem zaslonu namestitvenega programa (izbira tipkovnice) pritisnite `Ctrl + C` in Omarchy vam bo ponudil, da računalnik pripravi za drugega lastnika. Sistem se namesti takoj, vsa osebna nastavitev — razporeditev tipkovnice, uporabniško ime, geslo — pa je odložena do prvega zagona računalnika. Pogon je še vedno privzeto šifriran, geslo, ki ga novi lastnik izbere ob tem prvem zagonu, pa postane tudi geslo za šifriranje. (Računalnik, ki ste ga že uporabljali, lahko predate tudi brez ponovne namestitve — glejte [ponastavitev računalnika](48-security.md).)

### Nenadzorovane namestitve

ISO lahko namestitev izvede tudi popolnoma sam — brez tipkovnice, brez čarovnika — ko svojo konfiguracijo prejme na drugem pogonu. Tako Omarchy obravnavate kot osnovno sliko za VM in skupine računalnikov. Glejte [nenadzorovane namestitve](51-unattended-installs.md).

### Šifriranje

Omarchy se vedno namesti s šifriranjem. To je varna in odgovorna izbira za vsak računalnik, ki ga je mogoče izgubiti ali ukrasti. Nočete, da bi lahko kdorkoli z dostopom do vaše strojne opreme prišel do vaših podatkov!

Za računalnik, ki se mora zagnati, ne da bi bil kdo zraven in vnesel geslo za disk, na primer oddaljeni računalnik ali računalnik, ki ste ga predali agentu, namesto tega vklopite [prijavo brez gesla](48-security.md#passwordless-login).

### Jezik

Omarchy govori 50 jezikov — isti nabor kot omarchy.org — in angleščina je privzeti jezik. Za preklop odprite meni Omarchy in pojdite na _Setup > Region > Language_ ali v terminalu zaženite `omarchy language <code>` (`omarchy language list` pokaže kode). Meni, namizje in obvestila sistema Omarchy takoj spremenijo jezik, vsaka aplikacija, ki jo odprete pozneje, pa mu prav tako sledi. Aplikacije, ki so bile že odprte, preklopijo, ko jih znova zaženete.

Če želite obdržati jezik, a datume, čase, številke, denar, enote in velikosti papirja zapisovati tako, kot to počne druga regija (recimo angleščina z evropskimi datumi in 24-urno uro), izberite regijo pod _Setup > Region > Formats_, kjer vsaka izbira pokaže vzorec, ali zaženite `omarchy region formats <code>` (`omarchy region formats list` pokaže kode). _Same as language_ vas vrne na oblike zapisa samega jezika. Tako kot preklop jezika doseže aplikacije, ki jih odprete pozneje.

Omarchy je na voljo v dveh izdajah. Kitajska izdaja ima kitajska zrcala za Omarchy in aplikacije, ki delujejo na celinski Kitajski, namesto blokiranih, z njihovimi bližnjicami na tipkovnici; globalna izdaja je vse ostalo. Namestitveni program kitajsko izdajo izbere na podlagi časovnega pasu celinske Kitajske. Za preklop pod _Setup > Region > Edition_ izberite _China_ ali _Global_ ali zaženite `omarchy region set cn` ali `omarchy region set global`. To takoj doda aplikacije in bližnjice te izdaje ter posodobi sistem z njenih zrcal; razvijalska orodja, kot so npm, pip in Go, sledijo po naslednjem ponovnem zagonu. V sistemu Apple Silicon paketi Asahi še vedno prihajajo z GitHuba, zato mora biti za posodabljanje tam GitHub dosegljiv.

### Pomoč, če obtičite

Če obtičite, lahko v kanalu _#omarchy-help_ na [Discordu skupnosti](https://omarchy.org/discord) običajno najdete nekoga, ki vam je pripravljen pomagati.
