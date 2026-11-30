# Začetek

Omarchy namestite z ISO-jem. Izbirate lahko med namestitvijo na celoten disk, ki prevzame celoten pogon, ali namestitvijo v prosti prostor, ki Omarchy namesti v nedodeljeni prostor na pogonu — tako nastavite dvojni zagon ob Windows ali drugem OS (glejte [namestitev z dvojnim zagonom](50-dual-boot-install.md) — upoštevajte, da boste morali v Windows najprej izklopiti BitLocker). V obeh primerih je namestitev privzeto povsem šifrirana, možnost za celoten disk pa bo izbrisala izbrani pogon, zato pred uporabo obstoječega pogona obvezno naredite varnostno kopijo!

Na Macu z Apple Silicon namestite iz macOS, brez ISO-ja ali ključka USB. Glejte [Omarchy za Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Najprej [prenesite ISO Omarchy](https://omarchy.org/), ga zapišite na ključek USB (uporabite [Rufus](https://rufus.ie/) v Windows, [balenaEtcher](https://etcher.balena.io/) na Macu ali [caligula](https://github.com/ifd3f/caligula) v Linuxu) in se zaženite s ključka.

_V BIOS-u morate izklopiti Secure Boot in/ali TPM. Za namestitev Omarchy ju morate izklopiti. To sta Microsoftovi varnostni shemi, namenjeni Windows in z Microsoftom povezanim distribucijam Linuxa._

Nato odgovorite na vprašanja o konfiguraciji in jih potrdite takole:

 ![install-config](images/install-config.webp)

Nato izberite pogon za namestitev in se udobno namestite ter spremljajte predstavo namestitve. Na najhitrejših sodobnih računalnikih je lahko končana v manj kot minuti, a tudi na starejšem računalniku ne bi smela trajati več kot 5 minut.

 ![install-done](images/install-done.webp)

Zdaj ste pripravljeni na Omarchy!

### Uporabite žično tipkovnico ali tipkovnico 2.4ghz!

Šifriranje celotnega diska vam ob zagonu ne bo omogočilo vnosa gesla s tipkovnico Bluetooth. Tako kot tipkovnice Bluetooth ne morete uporabiti za vstop v BIOS na PC-ju. Potrebovali boste tipkovnico, ki uporablja ključek 2.4ghz ali kabel (kar je glede zakasnitve tako ali tako veliko bolje!). Sam obožujem [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Namestitev za drugega lastnika

Če računalnik pripravljate za nekoga drugega — družinskega člana, novega zaposlenega, kupca — na osebna vprašanja ne bi smeli odgovarjati v njihovem imenu. Na čisto prvem zaslonu namestitvenega programa (izbira tipkovnice) pritisnite `Ctrl + C` in Omarchy vam bo ponudil, da računalnik namesto tega pripravi za drugega lastnika. Sistem se namesti takoj, vsa osebna nastavitev — razporeditev tipkovnice, uporabniško ime, geslo — pa je odložena do prvega zagona računalnika. Pogon je še vedno privzeto šifriran, geslo, ki ga novi lastnik izbere ob tem prvem zagonu, pa postane tudi geslo za šifriranje. (Računalnik, ki ste ga že uporabljali, lahko predate tudi brez ponovne namestitve — glejte [ponastavitev računalnika](48-security.md).)

### Nenadzorovane namestitve

ISO lahko namestitev opravi tudi povsem sam — brez tipkovnice, brez čarovnika — ko mu konfiguracijo predložite na drugem pogonu. Tako Omarchy obravnavate kot osnovno sliko za VM in flote računalnikov. Glejte [nenadzorovane namestitve](51-unattended-installs.md).

### Šifriranje

Omarchy je vedno nameščen s šifriranjem. To je varna, odgovorna izbira za vsak računalnik, ki ga lahko izgubite ali vam ga ukradejo. Nočete, da bi kdorkoli z dostopom do vaše strojne opreme lahko prišel do vaših podatkov!

Za računalnik, ki se mora zagnati, ne da bi bil kdo ob njem in vtipkal geslo za disk, na primer oddaljeni računalnik ali tak, ki ste ga predali agentu, namesto tega vklopite [prijavo brez gesla](48-security.md#passwordless-login).

### Jezik

Omarchy govori 50 jezikov — isti nabor kot omarchy.org — angleščina pa je privzeta. Za zamenjavo odprite meni Omarchy in pojdite na _Nastavitve > Regija > Jezik_ ali v terminalu zaženite `omarchy language <code>` (`omarchy language list` prikaže kode). Meni, namizje in obvestila Omarchy takoj spremenijo jezik, vsaka aplikacija, ki jo odprete pozneje, pa prav tako. Aplikacije, ki so že odprte, se preklopijo, ko jih znova zaženete.

Če želite obdržati jezik, a datume, ure, številke, denar, enote in velikosti papirja zapisovati tako, kot to počne druga regija (recimo angleščina z evropskimi datumi in 24-urno uro), izberite regijo pod _Nastavitve > Regija > Formati_, kjer vsaka izbira prikaže vzorec, ali zaženite `omarchy region formats <code>` (`omarchy region formats list` prikaže kode). _Enako kot jezik_ se vrne na formate jezika. Tako kot zamenjava jezika doseže aplikacije, ki jih odprete pozneje.

### Pomoč, če obtičite

Če obtičite, lahko običajno najdete nekoga, ki vam je pripravljen pomagati, v kanalu _#omarchy-help_ na [skupnostnem Discordu](https://omarchy.org/discord).
