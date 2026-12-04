# Turvalisus

Omarchy suhtub turvalisusse äärmiselt tõsiselt. See on mõeldud operatsioonisüsteemina, millega teha _Päris Tööd_ _Päris Maailmas_. Kus sülearvuti kaotamine ei saa põhjustada turvahädaolukorda. Niisiis, me toimime järgmiselt:

1. *Kogu ketta krüptimine on alati sees*: See on kõige olulisem samm sinu andmete füüsiliseks kaitsmiseks. Kui sinu arvuti kaob või varastatakse, on andmed täielikult krüptitud standardse LUKSiga (Linux Unified Key Setup).
2. *Tulemüür on vaikimisi lubatud*: Kogu sissetulev liiklus on vaikimisi blokeeritud, mõne erandiga: port 53317 [LocalSendi](https://localsend.org/) jaoks; DNS-päringud arvuti enda resolverile Dockeri silla aadressil (172.17.0.1), mida võetakse vastu privaatsetest aadressivahemikest, mille Docker oma konteineritele annab; ja multicast DNS (port 5353), mis laseb printeritel ja teistel sinu võrgus olevatel seadmetel üksteist leida ning annab seal teada ka sinu arvuti nime. Lisaks neile säilitab tulemüür UFW standardsed load pingile, ruuterilt aadressi saamisele (DHCP) ja UPnP avastamisele. Isegi ssh on välja lülitatud, kuni lülitad selle sisse valikus _Setup > Security > SSHD_, mis autoriseerib sinu SSH-võtme, lülitab parooliga sisselogimised välja ja alles seejärel avab pordi 22 (kiirusepiiranguga jõurünnete vastu). Me piirame isegi Dockeri juurdepääsu [ufw-docker](https://github.com/chaifeng/ufw-docker) seadistusega, et sinu konteinerid ei satuks kogemata maailmale avatuks.
3. *Archil on alati uusimad värskendused*: Arch, selle aluseks olev distro, millele Omarchy on ehitatud, on pidevalt uuenev distributsioon. See tähendab, et iga turvanõrkus, mis avastatakse ja mõnes paketis parandatakse, on kiiresti installimiseks saadaval käsuga `omarchy-update`. Nii kasutad sa alati kõigest uusimaid ja kõige turvalisemaid versioone.
4. *Omarchy haldab oma pakette ja peeglit*: Omarchy tugineb vaikimisi ainult Archi enda core/extra/multilib hoidlate pakettidele (ARM-masinate puhul Arch Linux ARM-i omadele) ja oma Omarchy Package Repositoryle. Sa saad tarkvara installida otse AURist, kuid põhiinstall seda ei tee — ainult mõned valikulised installid, näiteks kolmandate osapoolte brauserid, tõmmatakse AURist.
5. *Cloudflare kaitseb meid DDoSi eest*: Omarchy levitaristu — ISOd, Omarchy paketid, Archi peegel — on kaitstud Cloudflare'i tugeva DDoS-kilbi taga ja majutatud nende CDNis. See tagab suurepärase kättesaadavuse.

## Paroolide muutmine

Krüptitud installi puhul on sul kaks parooli: üks, mis avab ketta käivitamisel, ja teine, millega sa sisse logid ja `sudo`t kasutad. Seadistus teeb need samaks. Omarchy menüüs olev _Update > Password_ muudab mõlemat korraga, nii et need jäävad samaks: see küsib praegust kettaparooli, seejärel uut parooli, muudab ketta parooli ja seab seejärel sinu sisselogimisparooli sellega vastavaks. Ilma ketta krüptimiseta muudab see ainult sinu sisselogimisparooli. Kui muutmine katkeb, käivita _Update > Password_ uuesti: see küsib parooli, mis ketta praegu avab, viib muudatuse lõpule ja seab sinu sisselogimisparooli selleks. Teise krüptitud ketta parooli muutmiseks käivita terminalis `omarchy-drive-password`.

## Kasutatud masina edasiandmine

Kui annad oma masina kellelegi teisele üle, ei pea sa seda uuesti installima. Käivita Omarchy menüüs _Remove > Factory Reset_, kirjuta kinnitamiseks `reset`, sisesta küsimisel oma ketta krüptimise parool ja taaskäivita. See kustutab iga kasutajakonto ja kõik, mis asub kaustas `/home`, viskab ära kõik paketid ja süsteemimuudatused, mille sa pärast installimist tegid, ning kustutab masina identiteedi — võrguühendused, hostivõtmed ja kõik. Käivitub taas esimese käivituse seadistusviisard, mis on valmis selleks, et uus omanik sisestaks oma nime ja parooli, mis avab ka ketta, kui see on krüptitud.

See toimib, taastades algtaseme hetktõmmise, mille paigaldusprogramm teeb, seega on see saadaval ainult masinates, mis on installitud Omarchy ISOlt. Ja ilma krüptimiseta installitud ketta puhul, nagu vanemad paigaldusprogrammid lubasid, on lähtestamine kustutamine, mitte turvaline ülekirjutamine, seega kui andmed olid tundlikud, tee selle asemel uus install.

## Paroolita sudo

Mõnikord tahad, et `sudo` lõpetaks küsimise, kõige sagedamini siis, kui AI-agent teeb sinu eest pikalt süsteemitööd. _Setup > Security > Passwordless Sudo_ küsib, kui kauaks juurdepääsu lubada: **15 minutit**, **1 tund**, **1 päev** või **Püsivalt**. Punane hoiatusikoon ilmub aktiivse juurdepääsu ajal teiste menüüriba indikaatorite kõrvale. Juurdepääsu väljalülitamiseks klõpsa seda või käivita käsk uuesti. Sa saad ka oma minutite arvu (1 kuni 1440) edastada käsuga `omarchy-sudo-passwordless 30` või kasutada käsku `omarchy-sudo-passwordless permanent`.

Ajastatud juurdepääs aegub automaatselt, sealhulgas kohe pärast jätkamist peatatud olekust, mis ületas tähtaja. Arvuti taaskäivitamine lõpetab selle ennetähtaegselt. Püsiv juurdepääs säilib taaskäivituste järel ja püsib lubatuna, kuni sa selle keelad.

Omarchy seadete paketi värskendamine või eemaldamine lõpetab iga ajutise loa enne, kui selle aegumise tugi muutub. Kui käsk annab autoriseerimis- või puhastusvea, lahenda see enne, kui proovid lubada teist luba; viga ei tähenda, et paroolita juurdepääs ei ole aktiivne.

Ole selle puhul selge pilguga: kui see on sees, saab kõik, mis töötab sinu kasutajana, teha rootina kõike ilma küsimata. See ongi kogu mõte ja see on ka kogu risk.

## Paroolita sisselogimine

Mõned masinad peavad käivituma nii, et kohal pole kedagi kettaparooli sisestamas: kaugmasin, koduserver või masin, mille oled agendile üle andnud. _Setup > Security > Passwordless Login_ paneb ketta avava võtme alglaadimiskujutisse, nii et masin käivitub otse sinu töölauale, **Järgmiseks käivituseks**, **Järgmiseks 3 käivituseks** või **Alati**. Unerežiimist ärkamine lõpetab samuti sinu parooli küsimise. Selle väljalülitamiseks käivita see uuesti, mis eemaldab võtme kettalt.

Kui see on sees, ei kaitse krüptimine enam masinat selle vastu, kes selle endale võtab: võti liigub sellega kaasa. Lülita see sisse ainult nii kauaks, kui sul seda vaja on.

## Secure Boot

Secure Boot paneb sinu arvuti enne nende käivitamist kontrollima, et alglaadur ja kernel on allkirjastatud. Mõned mängud vajavad seda, näiteks [Fortnite](26-gaming.md#fortnite). See töötab enamikul Inteli ja AMD arvutitel. Macid, Steam Deck ja HP ZBook Ultra G3a 16 on välistatud. ZBook vajab uneprobleemi ajutist lahendust, mis on Secure Bootiga vastuolus.

### Enne alustamist

- Kui kasutad ka Windowsi koos BitLockeriga, [peata BitLocker](#windows-and-bitlocker) enne, kui muudad midagi oma UEFI seadetes.
- Käivita `omarchy update` ja taaskäivita, kui see seda palub.
- Lülita oma UEFI seadetes sisse **TPM 2.0** (sageli nimetusega Intel PTT või AMD fTPM) ja **IOMMU** (Intel VT-d või AMD-Vi).
- Sinu UEFI seaded peavad lubama sul Secure Booti võtmeid kustutada. Mõned sülearvutid, näiteks paljud Razer Blade'id, seda ei luba ega saa Secure Booti veel kasutada.
- Käivita `omarchy-boot-backend`. Kui see ütleb `limine`, kasuta allolevate sammude asemel Omarchy menüüs valikut _Setup > Security > Secure Boot_ (`Super + Space`). See viib sinu arvuti esmalt üle systemd-bootile, alglaadurile, mida Secure Boot vajab, mis nõuab kahte taaskäivitust ja mida ei saa tagasi võtta, ning juhendab sind seejärel Secure Booti sisselülitamisel. Üleminek kustutab sinu vanemad hetktõmmised ja Windows võib alglaadimismenüüst kaduda, seega veendu enne alustamist, et sinu arvuti enda alglaadimismenüü suudab Windowsi käivitada. Kui seda menüüüksust seal pole, ei ole Secure Boot selles installis saadaval.
- Talveuni ei tööta, kui Secure Boot on sees, ja mõnda vanemat hetktõmmist ei saa taastada.

### Secure Booti sisselülitamine

1. Kontrolli, kas sinu arvuti on valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kui see ei prindi midagi, oled valmis. Kui see teatab probleemist, paranda see (vt [Veaotsing](#troubleshooting)) ja käivita kontroll uuesti.

2. Kui oled Omarchy Secure Booti juba seadistanud ja selle võtmed alles hoidnud või haldad oma võtmeid tööriistaga `sbctl`, jätka sammuga 3. Kui sõltud teistest kohandatud Secure Booti võtmetest, peatu siin ja konsulteeri sellega, kes neid võtmeid haldab. Nende kustutamine võib takistada teise operatsioonisüsteemi käivitumist. Vastasel juhul taaskäivita UEFI seadetesse käsuga `systemctl reboot --firmware-setup`, kustuta kõik Secure Booti võtmed, nagu allolevas tabelis näidatud, seejärel salvesta ja välju.

3. Tagasi Omarchys lülita Secure Boot sisse ja taaskäivita:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Enamik arvuteid lülitab Secure Booti pärast seda ise sisse. Kui sinu arvuti seda ei tee, lülita see sisse oma UEFI seadetes. ASUSi plaatidel sea ka **OS Type** väärtuseks **Windows UEFI Mode**.

5. Kontrolli, et see töötab. Iga rida peaks ütlema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kui peatasid BitLockeri, käivita Windows ja [lülita see uuesti sisse](#windows-and-bitlocker).

### Secure Booti võtmete kustutamine

Vali suvand, mis kustutab **kõik** võtmed. Ära vali **Restore Factory Keys**, **Reset All Keys** ega **Reset BIOS Defaults**. Menüünimed erinevad mudelite lõikes, seega vaata oma arvuti kasutusjuhendit, kui sa seda ei leia.

| Bränd | Kust seda leida |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: luba **Custom Mode**, seejärel **Delete All Keys**. Jäta Custom Mode sisse. Kui ekraan jääb pärast seda graafikakaardiga lauaarvutil käivitamisel mustaks, ühenda monitor selle asemel emaplaadiga. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Mõnel mudelil **Reset to Setup Mode** ei kustuta neid kõiki. |
| **ASUS** | _Boot > Secure Boot_: sea **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sea **Secure Boot Mode** väärtuseks **Custom**, lülita välja **Provision Factory Default Keys**, seejärel _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sea **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Reset to Setup Mode_. Vasta ei, kui see pakub **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sea **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, seejärel kinnita taaskäivitamisel. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jäta **Enforce Secure Boot** sisse. |

### Windows ja BitLocker

Kui kasutad ka Windowsi koos BitLockeriga, salvesta oma 48-kohaline taastevõti kuhugi mujale kui sellesse arvutisse. Enne mis tahes UEFI seadete muutmist ava Windowsis administraatorina terminal ja käivita:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kui oled valmis BitLockerit uuesti sisse lülitama, käivita Windows oma arvuti enda alglaadimismenüüst ja käivita see administraatori terminalis.

```powershell
manage-bde -protectors -enable C:
```

### Secure Booti väljalülitamine

1. Kui kasutad Windowsi koos BitLockeriga, [peata see](#windows-and-bitlocker) esmalt.
2. Taaskäivita UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja sea **Secure Boot** väärtuseks **Disabled**.
3. Tagasi Omarchys käivita:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kui peatasid BitLockeri, käivita Windows ja [lülita see uuesti sisse](#windows-and-bitlocker).

### Veaotsing

| Probleem | Parandus |
|---|---|
| Kontroll mainib DKMS-mooduleid | Secure Boot ei saa laadida draivereid, mille sinu arvuti ise ehitas. Eemalda `-dkms` pakett, mille see nimetab, ja selle järelejäänud kaust kaustas `/var/lib/dkms`, või asenda see Omarchy allkirjastatud versiooniga, näiteks `linux-omarchy-nvidia-open` paketi `nvidia-open-dkms` asemel. Xboxi kontrollerite jaoks käivita `omarchy install gaming xbox-controllers`. Allkirjastatud draiverid vajavad, et `linux-omarchy` oleks sinu ainus kernel ja et seda ei hoitaks värskendustest tagasi. |
| TPM 2.0 puudub | Lülita oma UEFI seadetes sisse **TPM 2.0** (Intel PTT või AMD fTPM). Kui seal on PCR-panga seade, vali **SHA-256**. |
| IOMMU ei ole saadaval | Lülita oma UEFI seadetes sisse **Intel VT-d** või **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Käivita `sudo omarchy-boot-rebuild` ja taaskäivita. |
| `immutable` võtme viga registreerimisel | Sinu püsivara võis kustutada ainult ühe võtme. Kui seadistad uusi võtmeid, kasuta suvandit, mis kustutab **kõik** Secure Booti võtmed. |
| `SecureBoot=0` pärast taaskäivitamist | Lülita oma UEFI seadetes sisse **Secure Boot**. ASUSi plaatidel sea ka **OS Type** väärtuseks **Windows UEFI Mode**. |
| Viga `extra signature` | Teine tööriist, näiteks `sbctl sign`, allkirjastas Omarchy alglaadimisfailid uuesti. Käivita `sudo omarchy boot secure status` ja kasuta iga `sbctl tracking` real loetletud tee jaoks käsku `sudo sbctl remove-file <path>`. Kui viga nimetab kernelit, installi see uuesti käsuga `sudo pacman -S linux-omarchy`. Kui see nimetab alglaadurit, käivita `sudo pacman -S systemd-boot-omarchy-signed`. Seejärel käivita `sudo omarchy-boot-rebuild`. Ära kasuta Omarchy failidel käsku `sbctl sign`. |
| Tehaseseadete taastamine või hetktõmmise taastamine keeldub töötamast | [Lülita Secure Boot välja](#turn-off-secure-boot) esmalt. |

## Allkirjastamisvõtmed

Kõigi ISO allkirjade ja Omarchy repo paketi avalik võti on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kontrolli saidil openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakett `omarchy/omarchy-keyring` sisaldab seda samuti ja seda kasutatakse võimalike värskenduste sujuvaks levitamiseks.

Iga ISO väljalaske allkirja leiad, lisades selle URLile `.sig`, näiteks `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` või `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
