# Turvalisus

Omarchy suhtub turvalisusse äärmiselt tõsiselt. See on operatsioonisüsteem, mida saab kasutada _Päris Töö_ tegemiseks _Päris Maailmas_. Kus sülearvuti kaotamine ei saa viia turvahädaolukorrani. Nii et siin on, mida me teeme:

1. *Kogu ketta krüpteerimine on alati sees*: See on kõige olulisem samm sinu andmete füüsiliseks kaitsmiseks. Kui sinu arvuti kaob või varastatakse, on andmed täielikult krüpteeritud standardse LUKS-i (Linux Unified Key Setup) abil.
2. *Tulemüür on vaikimisi lubatud*: Kogu sissetulev liiklus on vaikimisi blokeeritud, mõne erandiga: port 53317 [LocalSend](https://localsend.org/) jaoks; DNS-päringud arvuti enda resolverile Docker bridge'i aadressil (172.17.0.1), mida võetakse vastu privaatsetest aadressivahemikest, mille Docker oma konteineritele annab; ja multicast DNS (port 5353), mis võimaldab printeritel ja muudel sinu võrgus olevatel seadmetel üksteist leida ning teatab seal ka sinu arvuti nime. Lisaks neile säilitab tulemüür UFW standardsed load pingile, aadressi saamisele sinu ruuterilt (DHCP) ja UPnP avastamisele. Isegi ssh on välja lülitatud, kuni lülitad selle sisse _Seadistus > Turvalisus > SSHD_ kaudu, mis autoriseerib sinu SSH-võtme, lülitab parooliga sisselogimised välja ja avab alles seejärel pordi 22 (kiirusepiiranguga jõurünnete vastu). Lukustame isegi Dockeri juurdepääsu [ufw-docker](https://github.com/chaifeng/ufw-docker) seadistusega, et sinu konteinerid ei satuks kogemata maailmale avatuks.
3. *Archil on alati uusimad värskendused*: Arch, alusdistributsioon, millele Omarchy on ehitatud, on pidevalt uuenev distributsioon. See tähendab, et iga turvanõrkus, mis avastatakse ja mis tahes paketis parandatakse, on kiiresti installimiseks saadaval käsuga `omarchy-update`. Nii kasutad alati kõige uusimaid ja turvalisemaid versioone kõigest.
4. *Omarchy haldab oma pakette ja peeglit*: Omarchy tugineb vaikimisi ainult pakettidele Archi enda core/extra/multilib repositooriumidest (ARM masinatel Arch Linux ARM omadest) ja oma Omarchy Package Repositoryst. Tarkvara saab installida otse AUR-ist, kuid baasinstall seda ei tee — ainult mõned valikulised installid, nagu kolmandate osapoolte brauserid, tõmmatakse AUR-ist.
5. *Cloudflare kaitseb meid DDoS-i eest*: Omarchy jaotusinfrastruktuur — ISO-d, Omarchy paketid, Archi peegel — on kaitstud Cloudflare'i tugeva DDoS-kilbi taga ja majutatud nende CDN-is. See tagab suurepärase kättesaadavuse.

## Paroolide muutmine

Krüpteeritud installil on sul kaks parooli: üks, mis avab ketta käivitamisel, ja üks, millega sa sisse logid ja `sudo` kasutad. Seadistus teeb need samaks. _Uuendus > Parool_ Omarchy menüüs muudab mõlemat korraga, nii et need jäävad samaks: see küsib praegust kettaparooli, seejärel uut, muudab ketta parooli ja määrab seejärel sinu sisselogimisparooli samaks. Ilma ketta krüpteerimiseta muudab see ainult sinu sisselogimisparooli. Kui muutmine katkeb, käivita _Uuendus > Parool_ uuesti: see küsib parooli, mis ketta nüüd avab, viib muudatuse lõpule ja määrab sinu sisselogimisparooli selleks. Teise krüpteeritud ketta parooli muutmiseks käivita terminalis `omarchy-drive-password`.

## Kasutatud masina edasiandmine

Kui annad oma masina kellelegi teisele üle, ei pea sa seda uuesti installima. Käivita Omarchy menüüs _Eemalda > Tehase lähtestamine_, kirjuta kinnitamiseks `reset`, sisesta küsimisel oma ketta krüpteerimisparool ja taaskäivita. See kustutab iga kasutajakonto ja kõik, mis on `/home` all, viskab ära kõik paketid ja süsteemimuudatused, mille oled pärast installimist teinud, ning kustutab masina identiteedi — võrguühendused, hostivõtmed ja kõik. Tagasi üles tuleb esimeselt käivitamiselt pärit seadistusviisard, valmis selleks, et uus omanik sisestaks oma nime ja parooli, mis avab ka ketta, kui see on krüpteeritud.

See toimib, taastades baasmomendipildi, mille installer teeb, nii et see on saadaval ainult masinatel, mis on installitud Omarchy ISO-lt. Ja ilma krüpteerimiseta installitud kettal, nagu vanemad installerid lubasid, on lähtestamine kustutamine, mitte turvaline ülekirjutamine, nii et kui andmed olid tundlikud, tee selle asemel värske install. Kui lülitasid Secure Booti sisse, [lülita see välja](#turn-off-secure-boot) enne lähtestamist. Masin, mis viidi Secure Booti jaoks systemd-bootile, läheb tagasi oma algsele alglaadurile, nii et selle järgmine omanik seadistab Secure Booti algusest peale.

## Paroolita sudo

Mõnikord tahad, et `sudo` lõpetaks küsimise, kõige sagedamini siis, kui AI agent teeb sinu eest pikka süsteemitööd. _Seadistus > Turvalisus > Paroolita Sudo_ küsib, kui kauaks juurdepääsu lubada: **15 minutit**, **1 tund**, **1 päev** või **Alaliselt**. Punane hoiatusikoon ilmub teiste menüüriba indikaatorite kõrvale, kuni juurdepääs on aktiivne. Klõpsa sellel või käivita käsk uuesti, et juurdepääs välja lülitada. Saad anda ka oma minutite arvu (1 kuni 1440) käsuga `omarchy-sudo-passwordless 30` või kasutada käsu `omarchy-sudo-passwordless permanent`.

Ajastatud juurdepääs aegub automaatselt, sealhulgas kohe pärast jätkamist unerežiimist, mis ületas tähtaja. Arvuti taaskäivitamine lõpetab selle varem. Alaline juurdepääs säilib taaskäivituste korral ja jääb lubatuks, kuni selle keelad.

Omarchy seadistuspaketi värskendamine või eemaldamine lõpetab iga ajutise loa enne, kui selle aegumistugi muutub. Kui käsk teatab autoriseerimis- või puhastusveast, lahenda see enne uue loa lubamist; viga ei tähenda, et paroolita juurdepääs on passiivne.

Ole selle osas selge pilguga: kui see on sees, saab kõik, mis töötab sinu kasutajana, teha rootina kõike ilma küsimata. See on kogu mõte ja see on ka kogu risk.

## Paroolita sisselogimine

Mõned masinad peavad käivituma ilma, et keegi oleks seal kettaparooli sisestamas: kaugmasin, koduserver või masin, mille oled agendile andnud. _Seadistus > Turvalisus > Paroolita Sisselogimine_ paneb ketta avava võtme alglaadimispilti, nii et masin käivitub otse sinu töölauale, **Järgmiseks käivituseks**, **Järgmisteks 3 käivituseks** või **Alati**. Unerežiimist ärkamine lõpetab samuti sinu parooli küsimise. Käivita see uuesti, et see välja lülitada, mis eemaldab võtme kettalt.

Kui see on sees, ei kaitse krüpteerimine masinat enam kellegi eest, kes selle ära võtab: võti reisib sellega kaasa. Lülita see sisse ainult nii kauaks, kui sul seda vaja on.

## Secure Boot

Secure Boot paneb sinu arvuti kontrollima, et alglaadur ja kernel on enne nende käivitamist allkirjastatud. Mõned mängud vajavad seda, nagu [Fortnite](26-gaming.md#fortnite). See töötab enamikul Inteli ja AMD arvutitel. See ei ole saadaval ARM masinatel (RTX Spark sülearvutid, DGX Spark, Snapdragon sülearvutid, Raspberry Pi), Macidel, Steam Deckil ega HP ZBook Ultra G3a 16-l. ZBook vajab unerežiimi lahendust, mis on Secure Bootiga vastuolus.

### Enne alustamist

- Kui kasutad ka Windowsi koos BitLockeriga, [peata BitLocker](#windows-and-bitlocker) enne, kui muudad midagi oma UEFI seadetes.
- Käivita `omarchy update` ja taaskäivita, kui see seda palub.
- Lülita oma UEFI seadetes sisse **TPM 2.0** (sageli nimetatakse Intel PTT või AMD fTPM) ja **IOMMU** (Intel VT-d või AMD-Vi).
- Sinu UEFI seaded peavad lubama sul Secure Booti võtmed kustutada. Mõned sülearvutid, nagu paljud Razer Blade'id, seda ei luba ja ei saa Secure Booti veel kasutada.
- Lihtsaim viis on _Seadistus > Turvalisus > Secure Boot_ Omarchy menüüs (`Super + Space`), mis juhatab sind läbi kõige allpool oleva ja avaneb pärast iga taaskäivitust uuesti. Kui seda menüüelementi seal ei ole, ei ole Secure Boot selles installis saadaval.
- Käivita esmalt `omarchy-boot-backend`. Kui see ütleb `limine`, pead kasutama menüüd, sest see viib sinu arvuti esmalt systemd-bootile, alglaadurile, mida Secure Boot vajab. See võtab kaks taaskäivitust ja seda ei saa tagasi võtta. Üleviimine kustutab sinu vanemad momendipildid ja Windows võib alglaadimismenüüst ära kukkuda, nii et veendu enne alustamist, et sinu arvuti enda alglaadimismenüü suudab Windowsi käivitada.
- Talveuni ei tööta, kui Secure Boot on sees, ja mõnda vanemat momendipilti ei saa taastada.

### Secure Booti sisselülitamine

1. Kontrolli, kas sinu arvuti on valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kui see ei prindi midagi, oled valmis. Kui see teatab probleemist, paranda see (vaata [Tõrkeotsing](#troubleshooting)) ja käivita kontroll uuesti.

2. Kui oled Omarchy Secure Booti juba seadistanud ja selle võtmed alles hoidnud või haldad oma võtmeid `sbctl`-iga, liigu edasi sammu 3 juurde. Kui toetud muudele kohandatud Secure Booti võtmetele, peatu siin ja kontrolli nendega, kes neid võtmeid haldavad. Nende kustutamine võib takistada teise operatsioonisüsteemi käivitumist. Vastasel juhul taaskäivita oma UEFI seadetesse käsuga `systemctl reboot --firmware-setup`, kustuta kõik Secure Booti võtmed, nagu allolevas tabelis näidatud, seejärel salvesta ja välju.

3. Tagasi Omarchys lülita Secure Boot sisse ja taaskäivita:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Enamik arvuteid lülitab Secure Booti pärast seda ise sisse. Kui sinu oma seda ei tee, lülita see oma UEFI seadetes sisse. ASUS plaatidel määra ka **OS Type** väärtuseks **Windows UEFI Mode**.

5. Kontrolli, et see töötab. Iga rida peaks ütlema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kui peatasid BitLockeri, käivita Windows ja [lülita see uuesti sisse](#windows-and-bitlocker).

### Secure Booti võtmete kustutamine

Vali valik, mis kustutab **kõik** võtmed. Ära vali **Restore Factory Keys**, **Reset All Keys** ega **Reset BIOS Defaults**. Menüünimed erinevad mudelite vahel, nii et vaata oma arvuti kasutusjuhendit, kui sa seda ei leia.

| Bränd | Kust see leida |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: luba **Custom Mode**, seejärel **Delete All Keys**. Jäta Custom Mode sisse. Kui ekraan jääb pärast seda graafikakaardiga lauaarvutil käivitamisel mustaks, ühenda monitor selle asemel emaplaadiga. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Mõnel mudelil ei kustuta **Reset to Setup Mode** neid kõiki. |
| **ASUS** | _Boot > Secure Boot_: määra **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: määra **Secure Boot Mode** väärtuseks **Custom**, lülita välja **Provision Factory Default Keys**, seejärel _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: määra **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Reset to Setup Mode_. Vasta ei, kui see pakub **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: määra **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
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
2. Taaskäivita oma UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja määra **Secure Boot** väärtuseks **Disabled**.
3. Tagasi Omarchys käivita:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kui peatasid BitLockeri, käivita Windows ja [lülita see uuesti sisse](#windows-and-bitlocker).

### Tõrkeotsing

| Probleem | Lahendus |
|---|---|
| Kontroll mainib DKMS mooduleid | Secure Boot ei saa laadida draivereid, mille sinu arvuti ise ehitas. Eemalda `-dkms` pakett, mille see nimetab, ja selle järelejäänud kaust `/var/lib/dkms` all, või asenda see Omarchy allkirjastatud versiooniga, nagu `linux-omarchy-nvidia-open` paketi `nvidia-open-dkms` asemel. Xboxi kontrollerite jaoks käivita `omarchy install gaming xbox-controllers`. Allkirjastatud draiverid vajavad, et `linux-omarchy` oleks sinu ainus kernel ja et seda ei hoitaks värskendustest tagasi. |
| TPM 2.0 puudub | Lülita oma UEFI seadetes sisse **TPM 2.0** (Intel PTT või AMD fTPM). Kui on PCR panga seade, vali **SHA-256**. |
| IOMMU ei ole saadaval | Lülita oma UEFI seadetes sisse **Intel VT-d** või **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Käivita `sudo omarchy-boot-rebuild` ja taaskäivita. |
| `immutable` võtme viga registreerimise ajal | Sinu püsivara võis kustutada ainult ühe võtme. Kui seadistad uute võtmetega, kasuta valikut, mis kustutab **kõik** Secure Booti võtmed. |
| `SecureBoot=0` pärast taaskäivitamist | Lülita oma UEFI seadetes sisse **Secure Boot**. ASUS plaatidel määra ka **OS Type** väärtuseks **Windows UEFI Mode**. |
| `extra signature` viga | Teine tööriist, nagu `sbctl sign`, allkirjastas Omarchy alglaadimisfailid uuesti. Käivita `sudo omarchy boot secure status` ja kasuta `sudo sbctl remove-file <path>` iga tee jaoks, mis on loetletud `sbctl tracking` real. Kui viga nimetab kernelit, installi see uuesti käsuga `sudo pacman -S linux-omarchy`. Kui see nimetab laadurit, käivita `sudo pacman -S systemd-boot-omarchy-signed`. Seejärel käivita `sudo omarchy-boot-rebuild`. Ära kasuta Omarchy failidel `sbctl sign`. |
| Tehase lähtestamine või momendipildi taastamine keeldub töötamast | [Lülita Secure Boot välja](#turn-off-secure-boot) esmalt. |

## Allkirjastamisvõtmed

Kõikide ISO allkirjade ja Omarchy repositooriumi paketi avalik võti on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kontrolli openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakett `omarchy/omarchy-keyring` sisaldab seda samuti ja seda kasutatakse võimalike värskenduste sujuvaks levitamiseks.

Mis tahes ISO väljalaske allkirja leiad, lisades selle URL-ile `.sig`, nagu `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` või `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Hiina väljaande ISO-d algavad selle asemel `omarchy-cn`-iga, nagu `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
