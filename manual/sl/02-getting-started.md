# Namestitev Omarchy

Na Macu z Apple Silicon namestitev izvedete iz macOS, brez ISO ali ključka USB. Glejte [Omarchy za Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Na drugih podprtih računalnikih se Omarchy s ključka USB namesti že v nekaj sekundah na najhitrejših sodobnih računalnikih in v največ 30 sekundah celo na starejšem računalniku. Namestitev je vedno v celoti šifrirana, namestitev na celoten disk pa izbriše izbrani pogon, zato pred uporabo obstoječega obvezno naredite varnostno kopijo!

1. [Prenesite ISO sistema Omarchy](https://omarchy.org/) za svoj računalnik (glejte [kateri ISO](#which-iso) spodaj).
2. Zapišite ga na ključek USB. Uporabite [Rufus](https://rufus.ie/) v Windows, [balenaEtcher](https://etcher.balena.io/) na Macu ali [caligula](https://github.com/ifd3f/caligula) v Linuxu.
3. Izklopite **Secure Boot** v nastavitvah UEFI (zaslon vdelane programske opreme, ki mu starejši osebni računalniki pravijo BIOS), **TPM 2.0** pa pustite vklopljen. Omarchy podpira Secure Boot, vendar se ključek USB z njim še ne more zagnati, zato ga [nastavite](49-security.md#secure-boot), ko je Omarchy nameščen.
4. Zaženite se s ključka.
5. Odgovorite na vprašanja o konfiguraciji in jih potrdite takole:

   ![Pregledna tabela namestitvenega programa z vašimi odgovori ter možnostma Yes in "No, change it" spodaj](images/install-config.webp)

6. Izberite pogon za namestitev, nato se naslonite nazaj in opazujte predstavo namestitve.

   ![Namestitveni program poroča, da je bil Omarchy nameščen v 2.51 sekundah, z gumbom Reboot Now](images/install-done.webp)

Zdaj ste pripravljeni na Omarchy!

Niste pripravljeni na namestitev? Na pozdravnem zaslonu namestitvenega programa pritisnite `Space`, da preizkusite celotno namizje Omarchy, ne da bi se dotaknili svojih diskov. Strojna oprema in gonilniki vašega računalnika so nastavljeni za sejo, zato lahko zares preizkusite Wi-Fi, zvok, teme in aplikacije.

### Kateri ISO

Na voljo so trije ISO-ji, zato izberite tistega za svoj računalnik:

- **x86** za osebne računalnike s procesorjem Intel ali AMD.
- **ARM** za NVIDIA DGX Spark, prenosnike RTX Spark znamk ASUS in Dell ter Raspberry Pi 4.
- **Snapdragon** za prenosnike s procesorjem Qualcomm Snapdragon.

V celinski Kitajski namesto tega prenesite ISO-je kitajske izdaje z [omarchy.cn](https://omarchy.cn/).

### Celoten disk ali dvojni zagon

Namestitveni program ponuja dve vrsti namestitve:

- **Namestitev na celoten disk** prevzame celoten pogon in ga izbriše.
- **Namestitev v prosti prostor** namesti Omarchy v nedodeljeni prostor na pogonu. Tako lahko uporabljate dvojni zagon ob sistemu Windows ali drugem operacijskem sistemu. Najprej boste morali v sistemu Windows izklopiti BitLocker. Glejte [namestitev z dvojnim zagonom](04-dual-boot-install.md).

### Uporabite žično tipkovnico ali tipkovnico 2.4ghz!

Šifriranje celotnega diska vam ob zagonu ne bo omogočilo vnosa gesla s tipkovnico Bluetooth, enako kot tipkovnice Bluetooth ne morete uporabiti za vstop v BIOS na osebnem računalniku. Potrebovali boste tipkovnico, ki uporablja sprejemnik 2.4ghz ali kabel (kar je tako ali tako veliko prijetneje zaradi zakasnitve!). Osebno obožujem [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Namestitev za drugega lastnika

Če računalnik pripravljate za nekoga drugega (družinskega člana, novega zaposlenega, kupca), ne bi smeli odgovarjati na osebna vprašanja namesto njih. Na čisto prvem zaslonu namestitvenega programa (izbira tipkovnice) pritisnite `Ctrl + C` in Omarchy vam bo namesto tega ponudil pripravo računalnika za drugega lastnika.

Sistem se namesti takoj, vsa osebna nastavitev (razporeditev tipkovnice, uporabniško ime, geslo) pa je preložena na prvi zagon računalnika. Pogon je še vedno šifriran, geslo, ki ga novi lastnik izbere ob tem prvem zagonu, pa postane tudi geslo za šifriranje.

Računalnik, ki ste ga že uporabljali, lahko predate tudi brez ponovne namestitve. Glejte [ponastavitev računalnika](49-security.md).

### Nenadzorovane namestitve

ISO se lahko namesti tudi popolnoma sam, brez tipkovnice in brez čarovnika, ko mu konfiguracijo posredujete na drugem pogonu. Tako Omarchy obravnavate kot osnovno sliko za VM in računalnike v floti. Glejte [nenadzorovane namestitve](06-unattended-installs.md).

### Šifriranje

Brez šifriranja ni mogoče namestiti. To je varna in odgovorna izbira za vsak računalnik, ki ga je mogoče izgubiti ali ukrasti. Ne želite, da bi lahko kdorkoli z dostopom do vaše strojne opreme prišel do vaših podatkov!

Za računalnik, ki se mora zagnati, čeprav ni nikogar, ki bi vnesel geslo za disk, na primer oddaljeni računalnik ali tak, ki ste ga predali agentu, namesto tega vklopite [prijavo brez gesla](49-security.md#passwordless-login).

### Pomoč, če obtičite

Če obtičite, lahko v kanalu _#omarchy-help_ na [Discord skupnosti](https://omarchy.org/discord) običajno najdete nekoga, ki vam je pripravljen pomagati.
