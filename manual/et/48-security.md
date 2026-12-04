# Turvalisus

Omarchy suhtub turvalisusse äärmiselt tõsiselt. See on mõeldud operatsioonisüsteemiks, mida saad kasutada _päris töö_ tegemiseks _päris maailmas_. Kus sülearvuti kaotamine ei saa viia turvahädaolukorrani. Nii et siin on, mida me teeme:

1. *Kogu ketta krüpteerimine on alati sees*: See on kõige olulisem samm sinu andmete füüsiliseks kaitsmiseks. Kui sinu arvuti läheb kaduma või varastatakse, on andmed täielikult krüpteeritud standardse LUKS-i (Linux Unified Key Setup) abil.
2. *Tulemüür on vaikimisi lubatud*: Kogu sissetulev liiklus on vaikimisi blokeeritud, mõne erandiga: port 53317 [LocalSendi](https://localsend.org/) jaoks; DNS-päringud arvuti enda resolverile Docker bridge'i aadressil (172.17.0.1), mida võetakse vastu privaatsetest aadressivahemikest, mille Docker oma konteineritele annab; ja multicast DNS (port 5353), mis võimaldab printeritel ja teistel sinu võrgus olevatel seadmetel üksteist leida ning teatab seal ka sinu arvuti nime. Nendele lisaks säilitab tulemüür UFW standardsed load pingi, ruuterilt aadressi saamise (DHCP) ja UPnP avastamise jaoks. Isegi ssh on väljas, kuni sa selle jaotises _Setup > Security > SSHD_ sisse lülitad, mis autoriseerib sinu SSH-võtme, lülitab parooliga sisselogimised välja ja avab alles siis pordi 22 (kiirus on brute force'i vastu piiratud). Me lukustame isegi Docker juurdepääsu [ufw-docker](https://github.com/chaifeng/ufw-docker) seadistusega, et vältida sinu konteinerite juhuslikku maailmale paljastamist.
3. *Archil on alati uusimad värskendused*: Arch, aluseks olev distro, millele Omarchy on ehitatud, on pidevalt uuenev distributsioon. See tähendab, et iga turvanõrkus, mis ükskõik millises paketis avastatakse ja parandatakse, on kiiresti installimiseks saadaval käsuga `omarchy-update`. Nii kasutad sa alati kõige uusimaid ja turvalisemaid versioone kõigest.
4. *Omarchy hooldab oma pakette ja peeglit*: Omarchy tugineb vaikimisi ainult pakettidele Arch enda core/extra/multilib repositooriumitest (ARM masinatel Arch Linux ARM omadest) ja oma Omarchy Package Repository'st. Saad tarkvara installida otse AUR-ist, aga baasinstall seda ei tee — ainult mõned valikulised installid, näiteks kolmandate osapoolte brauserid, tõmbavad AUR-ist.
5. *Cloudflare kaitseb meid DDoS-i eest*: Omarchy jaotusinfrastruktuur — ISO-d, Omarchy paketid, Arch peegel — on kaitstud Cloudflare'i tohutu DDoS-kilbi taga ja hostitud nende CDN-is. See pakub suurepärast kättesaadavust.

## Paroolide muutmine

Krüpteeritud installil on sul kaks parooli: üks, mis avab ketta käivitamisel, ja teine, millega sa sisse logid ja `sudo`t kasutad. Seadistus teeb need samaks. Omarchy menüüs _Update > Password_ muudab mõlemat korraga, nii et need jäävad samaks: see küsib praegust kettaparooli, seejärel uut, muudab ketta oma ja seab seejärel sinu sisselogimisparooli sellega vastavaks. Ilma ketta krüpteerimiseta muudab see ainult sinu sisselogimisparooli. Kui muudatus katkeb, käivita _Update > Password_ uuesti: see küsib parooli, mis ketta praegu avab, viib muudatuse lõpule ja seab sinu sisselogimisparooli selleks. Teise krüpteeritud ketta parooli muutmiseks käivita terminalis `omarchy-drive-password`.

## Juba kasutatud masina edasiandmine

Kui annad oma masina kellelegi teisele üle, ei pea sa seda uuesti installima. Käivita Omarchy menüüs _Remove > Factory Reset_, kirjuta kinnitamiseks `reset`, sisesta küsimisel oma ketta krüpteerimisparool ja taaskäivita. See kustutab iga kasutajakonto ja kõik, mis on kaustas `/home`, viskab ära kõik paketid ja süsteemimuudatused, mille sa pärast installimist tegid, ning puhastab masina identiteedi — võrguühendused, hostivõtmed ja kõik. Üles tuleb esimeselt käivitamiselt tuttav seadistusviisard, mis on valmis selleks, et uus omanik sisestaks oma nime ja parooli, mis avab ka ketta, kui see on krüpteeritud.

See toimib, taastades baasmomendipildi, mille installer võtab, seega on see saadaval ainult masinatel, mis on installitud Omarchy ISO-lt. Ja ilma krüpteerimiseta installitud kettal, nagu vanemad installerid võimaldasid, on lähtestamine kustutamine, mitte turvaline ülekirjutamine, seega kui andmed olid tundlikud, tee selle asemel värske install.

## Paroolita sudo

Mõnikord tahad, et `sudo` lõpetaks küsimise, kõige sagedamini siis, kui AI agent teeb sinu eest pikka süsteemitööd. _Setup > Security > Passwordless Sudo_ küsib, kui kauaks juurdepääsu lubada: **15 minutit**, **1 tund**, **1 päev** või **alaliselt**. Teiste menüüriba indikaatorite kõrvale ilmub punane hoiatusikoon, kuni juurdepääs on aktiivne. Juurdepääsu väljalülitamiseks klõpsa sellel või käivita käsk uuesti. Saad ka oma minutite arvu (1 kuni 1440) anda käsuga `omarchy-sudo-passwordless 30` või kasutada käsku `omarchy-sudo-passwordless permanent`.

Ajastatud juurdepääs aegub automaatselt, sealhulgas kohe pärast jätkamist unerežiimist, mis ületas tähtaja. Arvuti taaskäivitamine lõpetab selle varakult. Alaline juurdepääs säilib taaskäivituste korral ja jääb lubatuks, kuni sa selle keelad.

Omarchy seadete paketi värskendamine või eemaldamine lõpetab iga ajutise loa enne, kui selle aegumise tugi muutub. Kui käsk teatab autoriseerimis- või puhastusveast, lahenda see enne, kui proovid teist luba lubada; viga ei tähenda, et paroolita juurdepääs on passiivne.

Ole selle osas selge pilguga: kui see on sees, saab kõik, mis töötab sinu kasutajana, teha kõike root'ina, ilma et küsitaks. See on kogu mõte ja see on ka kogu risk.

## Paroolita sisselogimine

Mõni masin peab käivituma nii, et keegi pole kohal kettaparooli sisestamas: kaugmasin, koduserver või masin, mille oled agendile üle andnud. _Setup > Security > Passwordless Login_ paneb ketta avava võtme käivituskujutisse, nii et masin käivitub otse sinu töölauale, **järgmiseks käivituseks**, **järgmiseks 3 käivituseks** või **alati**. Unerežiimist ärkamine lõpetab ka sinu parooli küsimise. Selle väljalülitamiseks käivita see uuesti, mis eemaldab võtme kettalt.

Kui see on sees, ei kaitse krüpteerimine enam masinat selle vastu, kes selle võtab: võti rändab sellega kaasa. Lülita see sisse ainult nii kauaks, kui sul seda vaja on.

## Secure Boot

Secure Boot paneb sinu arvuti enne nende käivitamist kontrollima, et alglaadur ja kernel on allkirjastatud. Mõni mäng vajab seda, näiteks [Fortnite](26-gaming.md#fortnite). See töötab enamikul Intel ja AMD PC-del. Macid, Steam Deck ja HP ZBook Ultra G3a 16 on välistatud. ZBook vajab unerežiimi lahendust, mis läheb Secure Bootiga konflikti.

### Enne alustamist

- Kui kasutad ka Windowsi koos BitLockeriga, [peata BitLocker](#windows-and-bitlocker) enne, kui sa oma UEFI seadetes midagi muudad.
- Käivita `omarchy update` ja taaskäivita, kui see seda palub.
- Lülita oma UEFI seadetes sisse **TPM 2.0** (sageli nimetatud Intel PTT või AMD fTPM) ja **IOMMU** (Intel VT-d või AMD-Vi).
- Sinu UEFI seaded peavad võimaldama sul Secure Booti võtmed kustutada. Mõni sülearvuti, näiteks paljud Razer Blade'id, seda ei võimalda ja ei saa Secure Booti veel kasutada.
- Käivita `omarchy-boot-backend`. Kui see ütleb `limine`, kasuta allolevate sammude asemel Omarchy menüüs valikut _Setup > Security > Secure Boot_ (`Super + Space`). See viib sinu arvuti esmalt üle systemd-bootile, alglaadurile, mida Secure Boot vajab, mis nõuab kahte taaskäivitust ja mida ei saa tagasi võtta, ning juhendab sind seejärel Secure Booti sisselülitamisel. Üleviimine kustutab sinu vanemad momendipildid ja Windows võib käivitusmenüüst ära kukkuda, seega veendu enne alustamist, et sinu arvuti enda käivitusmenüü suudab Windowsi käivitada. Kui seda menüüelementi seal pole, pole Secure Boot sellel installil saadaval.
- Talveunerežiim ei tööta, kui Secure Boot on sees, ja mõnda vanemat momendipilti ei saa taastada.

### Secure Booti sisselülitamine

1. Kontrolli, kas sinu arvuti on valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kui see ei prindi midagi, oled valmis. Kui see teatab probleemist, paranda see (vt [Tõrkeotsing](#troubleshooting)) ja käivita kontroll uuesti.

2. Kui oled Omarchy Secure Booti juba seadistanud ja selle võtmed säilitanud või haldad oma võtmeid tööriistaga `sbctl`, liigu 3. sammu juurde. Kui tugined teistele kohandatud Secure Booti võtmetele, peatu siin ja kontrolli sellelt, kes neid võtmeid haldab. Nende kustutamine võib takistada teise operatsioonisüsteemi käivitumist. Vastasel juhul taaskäivita oma UEFI seadetesse käsuga `systemctl reboot --firmware-setup`, kustuta kõik Secure Booti võtmed, nagu allolevas tabelis näidatud, seejärel salvesta ja välju.

3. Tagasi Omarchys lülita Secure Boot sisse ja taaskäivita:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Enamik arvuteid lülitab Secure Booti pärast seda ise sisse. Kui sinu oma seda ei tee, lülita see oma UEFI seadetes sisse. ASUS plaatidel sea ka **OS Type** väärtuseks **Windows UEFI Mode**.

5. Kontrolli, et see töötab. Iga rida peaks ütlema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kui peatasid BitLockeri, käivita Windows ja [lülita see uuesti sisse](#windows-and-bitlocker).

### Secure Booti võtmete kustutamine

Vali valik, mis kustutab **kõik** võtmed. Ära vali **Restore Factory Keys**, **Reset All Keys** ega **Reset BIOS Defaults**. Menüünimed erinevad mudelite lõikes, seega vaata oma arvuti kasutusjuhendit, kui sa seda ei leia.

| Bränd | Kust seda leida |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: luba **Custom Mode**, seejärel **Delete All Keys**. Jäta Custom Mode sisse. Kui ekraan jääb pärast seda graafikakaardiga lauaarvutil käivitamisel mustaks, ühenda monitor selle asemel emaplaadiga. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Mõnel mudelil ei kustuta **Reset to Setup Mode** neid kõiki. |
| **ASUS** | _Boot > Secure Boot_: sea **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sea **Secure Boot Mode** väärtuseks **Custom**, lülita välja **Provision Factory Default Keys**, seejärel _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sea **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Reset to Setup Mode_. Vasta ei, kui see pakub **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sea **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, seejärel kinnita, kui taaskäivitad. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jäta **Enforce Secure Boot** sisse. |

### Windows ja BitLocker

Kui kasutad ka Windowsi koos BitLockeriga, salvesta oma 48-kohaline taastevõti kuhugi mujale kui sellesse arvutisse. Enne ühegi UEFI seade muutmist ava Windowsis terminal administraatorina ja käivita:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kui oled valmis BitLockerit uuesti sisse lülitama, käivita Windows oma arvuti enda käivitusmenüüst ja käivita see administraatori terminalis.

```powershell
manage-bde -protectors -enable C:
```

### Secure Booti väljalülitamine

1. Kui kasutad Windowsi koos BitLockeriga, [peata see](#windows-and-bitlocker) esmalt.
2. Taaskäivita oma UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja sea **Secure Boot** väärtuseks **Disabled**.
3. Tagasi Omarchys käivita:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kui peatasid BitLockeri, käivita Windows ja [lülita see uuesti sisse](#windows-and-bitlocker).

### Tõrkeotsing

| Probleem | Lahendus |
|---|---|
| Kontroll mainib DKMS mooduleid | Secure Boot ei saa laadida draivereid, mille sinu arvuti ise ehitas. Eemalda `-dkms` pakett, mille see nimetab, ja selle järelejäänud kaust kataloogis `/var/lib/dkms`, või asenda see Omarchy allkirjastatud versiooniga, näiteks `linux-omarchy-nvidia-open` paketi `nvidia-open-dkms` asemel. Xboxi kontrollerite jaoks käivita `omarchy install gaming xbox-controllers`. Allkirjastatud draiverid nõuavad, et `linux-omarchy` oleks sinu ainus kernel ja et seda ei hoitaks värskendustest tagasi. |
| TPM 2.0 puudub | Lülita oma UEFI seadetes sisse **TPM 2.0** (Intel PTT või AMD fTPM). Kui seal on PCR banki seade, vali **SHA-256**. |
| IOMMU pole saadaval | Lülita oma UEFI seadetes sisse **Intel VT-d** või **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Käivita `sudo omarchy-boot-rebuild` ja taaskäivita. |
| `immutable` võtme viga registreerimisel | Sinu püsivara võis kustutada ainult ühe võtme. Kui seadistad uute võtmetega, kasuta valikut, mis kustutab **kõik** Secure Booti võtmed. |
| `SecureBoot=0` pärast taaskäivitamist | Lülita oma UEFI seadetes sisse **Secure Boot**. ASUS plaatidel sea ka **OS Type** väärtuseks **Windows UEFI Mode**. |
| `extra signature` viga | Teine tööriist, näiteks `sbctl sign`, allkirjastas Omarchy käivitusfailid uuesti. Käivita `sudo omarchy boot secure status` ja kasuta käsku `sudo sbctl remove-file <path>` iga tee jaoks, mis on loetletud real `sbctl tracking`. Kui viga nimetab kernelit, installi see uuesti käsuga `sudo pacman -S linux-omarchy`. Kui see nimetab laadurit, käivita `sudo pacman -S systemd-boot-omarchy-signed`. Seejärel käivita `sudo omarchy-boot-rebuild`. Ära kasuta Omarchy failidel käsku `sbctl sign`. |
| Tehase lähtestamine või momendipildi taastamine keeldub töötamast | [Lülita Secure Boot välja](#turn-off-secure-boot) esmalt. |

## Allkirjastamisvõtmed

Kõigi ISO allkirjade ja Omarchy repo paketi avalik võti on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kontrolli openpgp.org-is](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakett `omarchy/omarchy-keyring` sisaldab seda samuti ja seda kasutatakse võimalike värskenduste sujuvaks levitamiseks.

Iga ISO väljalaske allkirja leiad, kui lisad selle URL-ile `.sig`, näiteks `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` või `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
