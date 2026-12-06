# Turvalisus

Omarchy võtab turvalisust äärmiselt tõsiselt. See peab olema operatsioonisüsteem, millega saad teha _päris tööd_ _päris maailmas_, kus sülearvuti kaotamine ei saa viia turvahädaolukorrani. Karbist võttes, ilma et peaksid ise midagi seadistama:

- **Praegune Omarchy ISO krüpteerib su süsteemi ja failid.** See kasutab LUKS-i, standardset Linuxi kettakrüpteerimist. Su kettaparool kaitseb su faile, kui su arvuti kaob või varastatakse. Vanemad paigaldused võidi seadistada ilma krüpteerimiseta.
- **Tulemüür on sees.** Kogu sissetulev liiklus on blokeeritud, välja arvatud vähesed asjad, mida koduvõrk vajab. Vaata [tulemüüri](#the-firewall).
- **Turvaparandused jõuavad kiiresti.** Arch, distributsioon, millele Omarchy on ehitatud, on jooksvalt uuenev distributsioon, nii et iga haavatavuse parandus on saadaval kohe, kui see on pakendatud. Käivita `omarchy update` ja sul on see olemas.
- **Su tarkvara tuleb lühikesest allikate loendist.** Vaata, [kust su tarkvara tuleb](#where-your-software-comes-from).

Ülejäänud selles peatükis on see, mida saad muuta: su paroolid, millal masin neid küsib, kuidas masin edasi anda ja Secure Boot. Sõrmejälje ja FIDO2-ga sisselogimise kohta vaata [riistvaralist autentimist](38-hardware-authentication.md).

## Paroolide muutmine

Krüpteeritud paigaldusel on kaks parooli: üks avab ketta alglaadimisel, teine on sisselogimiseks ja `sudo` jaoks. Seadistus teeb need samaks ja _Update > Password_ Omarchy menüüs (`Super + Space`) muudab mõlemat koos, nii et need jäävad samaks. See küsib praegust kettaparooli, seejärel uut, muudab ketta oma ja seab seejärel su sisselogimisparooli sellega ühtima.

- Ketta krüpteerimiseta masinal muudab see ainult su sisselogimisparooli.
- Kui muudatus katkeb, käivita _Update > Password_ uuesti. See küsib parooli, mis ketta praegu avab, viib muudatuse lõpule ja seab su sisselogimisparooli selleks.
- Teise krüpteeritud ketta parooli muutmiseks käivita terminalis `omarchy drive password`.

## Paroolita sudo

Mõnikord tahad, et `sudo` lõpetaks küsimise, kõige sagedamini siis, kui AI agent teeb su eest pikka süsteemitöö lõiku. _Setup > Security > Passwordless Sudo_ küsib, kui kauaks juurdepääsu lubada: **15 minutit**, **1 tund**, **1 päev** või **alaliselt**. Kuni juurdepääs on aktiivne, kuvatakse ülemisel ribal teiste näitajate kõrval punane hoiatusikoon. Klõpsa seda või käivita käsk uuesti, et juurdepääs välja lülitada. Saad ka oma minutite arvu (1 kuni 1440) edasi anda käsuga `omarchy security passwordless sudo 30` või kasutada käsku `omarchy security passwordless sudo permanent`.

Ajastatud juurdepääs aegub automaatselt, sealhulgas kohe pärast jätkamist peatamisest, mis ületas tähtaja. Arvuti taaskäivitamine lõpetab selle varem. Alaline juurdepääs jääb taaskäivituste korral alles ja püsib lubatuna, kuni selle keela.

Omarchy uuendus võib ajastatud juurdepääsu varakult lõpetada. Ja kui käsk teatab autoriseerimis- või puhastusveast, lahenda see enne uuesti proovimist: viga ei tähenda, et paroolita juurdepääs on väljas.

Ole selles osas silmad lahti: kuni see on sees, saab kõik, mis töötab su kasutajana, teha kõike root-kasutajana, ilma et küsitaks. See ongi kogu mõte ja see on ka kogu risk.

## Paroolita sisselogimine

Mõni masin peab käivituma ilma, et keegi oleks kohal kettaparooli sisestamas: kaugmasin, koduserver või masin, mille oled agentile andnud. _Setup > Security > Passwordless Login_ paneb alglaadimiskujutisse võtme, mis ketta avab, nii et masin käivitub otse su töölauale, kas **järgmiseks alglaadimiseks**, **järgmiseks 3 alglaadimiseks** või **alati**. Unerežiimist ärkamine lõpetab samuti su parooli küsimise. Käivita see uuesti, et see välja lülitada, mis eemaldab võtme kettalt.

Kuni see on sees, ei kaitse krüpteerimine enam masinat selle vastu, kes selle ära võtab: võti rändab koos sellega. Lülita see sisse ainult nii kauaks, kui sul seda vaja on. (Selliste masinate käed-vabad paigalduste kohta vaata [järelevalveta paigaldusi](06-unattended-installs.md).)

## SSH agent

Kui su SSH võtmel on paroolifraas, küsitakse seda iga kord, kui teed `ssh` või `git push`. SSH agent hoiab avatud võtit sinu eest, nii et sisestad paroolifraasi üks kord. Omarchy ei käivita karbist võttes ühtegi, kuid selle sisselülitamine on üks samm:

1. Vali Omarchy menüüs _Setup > Security > SSH Agent_.
2. Logi välja ja tagasi sisse, nii et iga rakendus teaks sellest.

Esimesel korral, kui kasutad paroolifraasiga võtit, küsib dialoog seda koos võimalusega jätta see su võtmehoidjasse meelde, nii et sinult enam ei küsita.

Selle väljalülitamiseks vali _Remove > Services > SSH Agent_ ja logi välja ja tagasi sisse.

Kui kasutad oma SSH võtmete jaoks 1Passwordi, ei ole sul seda vaja. 1Passwordil on oma agent.

## Tulemüür

Tulemüür on vaikimisi sees ja blokeerib kogu sissetuleva liikluse, mõne erandiga:

| Lubatud sisse | Miks |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) failide jagamine |
| Multicast DNS (port 5353) | Laseb printeritel ja teistel su võrgus olevatel seadmetel üksteist leida. See teatab seal ka su arvuti nime. |
| Ping, DHCP ja UPnP avastamine | UFW standardsed lubamised, sealhulgas aadressi saamine su ruuterilt |
| DNS päringud Docker konteineritelt | Aktsepteeritakse ainult Docker bridge aadressil (172.17.0.1), arvuti enda resolveril, privaatsetest aadressivahemikest, mille Docker oma konteineritele annab |

Veel kaks asja on lukus, mida võiksid avatuks oodata:

- **SSH on väljas**, kuni selle sisse lülitad valiku _Setup > Security > SSHD_ kaudu, mis autoriseerib su SSH võtme, lülitab parooliga sisselogimised välja ja alles seejärel avab pordi 22 (brute force vastu kiiruspiiranguga).
- **Docker ei saa kogemata maailmale porte avada.** Omarchy kasutab [ufw-docker](https://github.com/chaifeng/ufw-docker) seadistust, et hoida su konteinerid paljastamata.

## Kust su tarkvara tuleb

Vaikimisi tugineb Omarchy ainult pakettidele Archi enda core/extra/multilib hoidlatest (ARM masinatel Arch Linux ARM-i omadest) ja oma Omarchy Package Repository-st. Saad tarkvara paigaldada AUR-ist, kuid baaspaigaldus seda ei tee. Ainult mõned valikulised paigaldused, nagu kolmandate osapoolte brauserid, võtavad AUR-ist.

Omarchy jaotustaristu (ISO-d, Omarchy paketid, Archi peegel) on majutatud Cloudflare CDN-il, selle DDoS kaitse taga, mis hoiab selle kättesaadavana. Kõik on allkirjastatud, vaata [allkirjastamisvõtmeid](#signing-keys).

## Juba kasutatud masina edasiandmine

Kui annad oma masina kellelegi teisele üle, ei pea sa seda uuesti paigaldama. Käivita Omarchy menüüs _Remove > Factory Reset_, sisesta kinnitamiseks `reset`, sisesta küsimisel su ketta krüpteerimisparool ja taaskäivita.

See pühib iga kasutajakonto ja kõik, mis on kaustas `/home`, viskab minema kõik paketid ja süsteemimuudatused, mille oled pärast paigaldamist teinud, ja tühjendab masina identiteedi: võrguühendused, hostivõtmed ja kõik. Mis üles tuleb, on esimeselt alglaadimiselt pärit seadistusviisard, mis on valmis, et selle uus omanik sisestaks oma nime ja parooli, mis avab ka ketta, kui see on krüpteeritud.

Kolm asja, mida enne teada:

- See töötab, taastades baashetktõmmise [snapshot](48-system-snapshots.md), mille paigaldaja teeb, nii et see on saadaval ainult Omarchy ISO-lt paigaldatud masinatel.
- Tehase lähtestamine ei ole turvaline kustutamine. Krüpteerimata kettal kustutab see su failid ja krüpteeritud kettal muudab see parooli ilma seal olnut uuesti krüpteerimata. Kui andmed olid tundlikud, kasuta enne uuesti paigaldamist ja masina üleandmist ketta tootja turvalise kustutamise protseduuri.
- Kui lülitasid Secure Booti sisse, [lülita see välja](#turn-off-secure-boot) enne lähtestamist. Masin, mis viidi Secure Booti jaoks systemd-booti peale, läheb tagasi oma algse alglaaduri juurde, nii et selle järgmine omanik seadistab Secure Booti algusest peale.

## Allkirjastamisvõtmed

Iga Omarchy ISO ja pakett on allkirjastatud, nii et saad kontrollida, et allalaaditu on see, mille Omarchy avaldas. Kõigi ISO allkirjade ja Omarchy repo pakettide avalik võti on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kontrolli saidil openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakett `omarchy/omarchy-keyring` sisaldab seda samuti ja see on viis, kuidas iga tulevane võtmemuudatus su masinani jõuab.

Iga ISO väljalaske allkirja leiad, kui lisad selle URL-ile `.sig`, nagu `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` või `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Hiina väljaande ISO-d algavad selle asemel prefiksiga `omarchy-cn`, nagu `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot paneb su arvuti kontrollima, et alglaadur (väike programm, mis Omarchy käivitab) ja kernel on enne nende käivitamist allkirjastatud, nii et alglaadimisel ei saa laadida midagi rikutut. Sa ei vaja seda igapäevakasutuseks, kuid mõni mäng vajab, nagu [Fortnite](23-gaming.md#fortnite).

See töötab enamikul Intel ja AMD PC-del ning UEFI ARM64 masinatel, millel on TPM 2.0, ARM SMMU ja allkirjastatud ARM64 kernel (`linux-omarchy-efi-signed`, nagu toetatud Snapdragon sülearvutid). See ei ole saadaval Macidel, Raspberry Pi-l, Steam Deckil, HP ZBook Ultra G3a 16-l ega ARM masinatel, millel pole TPM 2.0 ega UEFI Secure Boot võtmehaldust. ZBook vajab unerežiimi lahendust, mis läheb Secure Bootiga konflikti.

Kõige lihtsam viis selle seadistamiseks on _Setup > Security > Secure Boot_ Omarchy menüüs (`Super + Space`), mis juhatab su läbi kõige allpool oleva ja avaneb pärast iga taaskäivitamist uuesti. Kui seda menüüüksust seal ei ole, ei ole Secure Boot selles paigalduses saadaval. Allolevad sammud on sama asi käsitsi tehtuna.

Mitu sammu toimub su UEFI seadetes, püsivara seadistuskuval, mida varem nimetati BIOS-iks. `systemctl reboot --firmware-setup` taaskäivitab otse sinna.

### Enne alustamist

Tea, millest loobud:

- Talveuni ei tööta, kui Secure Boot on sees.
- Mõnda vanemat hetktõmmist ei saa taastada.

Seejärel kontrolli kõiki neid:

- **Windows BitLockeriga?** [Peata BitLocker](#windows-and-bitlocker) enne, kui muudad oma UEFI seadetes midagi.
- **Ajakohane?** Käivita `omarchy update` ja taaskäivita, kui see seda palub.
- **TPM 2.0 ja IOMMU sees?** Lülita oma UEFI seadetes sisse **TPM 2.0**, su arvutis olev turvakiip (sageli nimetatud Intel PTT või AMD fTPM), ja **IOMMU**, mis piirab, milleni seadmed mälus jõuda saavad (Intel VT-d või AMD-Vi).
- **Kas saad Secure Booti võtmed tühjendada?** Su UEFI seaded peavad seda lubama. Mõni sülearvuti, nagu paljud Razer Blade'id, ei luba ja ei saa Secure Booti veel kasutada.
- **Milline alglaadur?** Käivita `omarchy boot backend`. Kui see ütleb `limine`, pead allolevate sammude asemel kasutama menüüd, sest see viib su arvuti esmalt systemd-booti peale, alglaaduri peale, mida Secure Boot vajab. See võtab kaks taaskäivitamist ja seda ei saa tagasi võtta. Üleviimine kustutab su vanemad hetktõmmised ja Windows võib alglaadimismenüüst ära kaduda, nii et veendu enne alustamist, et su arvuti enda alglaadimismenüü saab Windowsi käivitada.

### Secure Booti sisselülitamine

1. Kontrolli, kas su arvuti on valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kui see ei prindi midagi, oled valmis. Kui see teatab probleemist, paranda see (vaata [Tõrkeotsing](#troubleshooting)) ja käivita kontroll uuesti.

2. Kui oled Omarchy Secure Booti juba seadistanud ja selle võtmed alles hoidnud või haldad oma võtmeid tööriistaga `sbctl`, hüppa 3. sammu juurde. Kui toetud teistele kohandatud Secure Booti võtmetele, peatu siin ja kontrolli koos sellega, kes neid võtmeid haldab. Nende tühjendamine võib takistada teise operatsioonisüsteemi käivitumist. Vastasel juhul taaskäivita UEFI seadetesse käsuga `systemctl reboot --firmware-setup`, tühjenda kõik Secure Booti võtmed, nagu allolevas tabelis näidatud, seejärel salvesta ja välju.

3. Tagasi Omarchys registreeri Secure Booti võtmed:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 puhul taaskäivita otse UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja sea **Secure Boot** olekusse **Enabled** enne Omarchy käivitamist. Esimesel alglaadimisel kohe pärast toimingut **Clear All Secure Boot Keys** võib HP püsivara äsja registreeritud võtmed üks kord pühkida (isegi otse UEFI-sse sisenedes); kui UEFI näitab endiselt **Platform Key: Not Enrolled**, välju salvestamata, registreeri veel üks kord ja luba seejärel UEFI-s **Secure Boot**. Teistel mudelitel taaskäivita tavapäraselt.

4. Enamik arvuteid lülitab Secure Booti pärast seda ise sisse. Kui sinu oma ei tee, lülita see oma UEFI seadetes sisse. ASUS plaatidel sea ka **OS Type** olekusse **Windows UEFI Mode**.

5. Kontrolli, et see töötab. Iga rida peaks ütlema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kui peatasid BitLockeri, käivita Windows ja [lülita see tagasi sisse](#windows-and-bitlocker).

### Secure Booti võtmete tühjendamine

Vali suvand, mis tühjendab **kõik** võtmed. Ära vali **Restore Factory Keys**, **Reset All Keys** ega **Reset BIOS Defaults**. Menüünimed erinevad mudelite vahel, nii et vaata su arvuti kasutusjuhendit, kui sa seda ei leia.

| Bränd | Kust seda leida |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: luba **Custom Mode**, seejärel **Delete All Keys**. Jäta Custom Mode sisse. Kui ekraan jääb pärast seda graafikakaardiga lauaarvutil käivitamisel mustaks, ühenda monitor selle asemel emaplaadi külge. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Mõnel mudelil **Reset to Setup Mode** ei tühjenda neid kõiki. |
| **ASUS** | _Boot > Secure Boot_: sea **Secure Boot Mode** olekusse **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sea **Secure Boot Mode** olekusse **Custom**, lülita välja **Provision Factory Default Keys**, seejärel _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sea **Secure Boot Mode** olekusse **Custom**, seejärel _Key Management > Reset to Setup Mode_. Vasta ei, kui see pakub **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sea **Secure Boot Mode** olekusse **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (või OmniBookil _Boot Options_): **Clear All Secure Boot Keys**, seejärel kinnita taaskäivitamisel. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jäta **Enforce Secure Boot** sisse. |

### Windows ja BitLocker

BitLocker on Windowsi kettakrüpteerimine ja see võib nõuda oma taastevõtit, kui alglaadimise seadistus muutub. Nii et kui kasutad ka Windowsi koos BitLockeriga, peata see Secure Booti seadistamise ajaks. (Peatamisest piisab siin. Omarchy paigaldamine Windowsi kõrvale on teine asi: selleks peab BitLocker olema [täielikult välja lülitatud](04-dual-boot-install.md#bitlocker).)

Esmalt salvesta oma 48-kohaline taastevõti mujale kui sellesse arvutisse. Seejärel, enne mis tahes UEFI seadete muutmist, ava Windowsis administraatorina terminal ja käivita:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kui oled valmis BitLockerit tagasi sisse lülitama, käivita Windows oma arvuti enda alglaadimismenüüst ja käivita see administraatori terminalis.

```powershell
manage-bde -protectors -enable C:
```

### Secure Booti väljalülitamine

1. Kui kasutad Windowsi koos BitLockeriga, [peata see](#windows-and-bitlocker) esmalt.
2. Taaskäivita UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja sea **Secure Boot** olekusse **Disabled**.
3. Tagasi Omarchys käivita:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kui peatasid BitLockeri, käivita Windows ja [lülita see tagasi sisse](#windows-and-bitlocker).

### Tõrkeotsing

| Probleem | Lahendus |
|---|---|
| Kontroll mainib DKMS mooduleid | DKMS moodulid on draiverid, mille su arvuti ise ehitas, ja Secure Boot ei saa neid laadida. Eemalda `-dkms` pakett, mille see nimetab, ja selle järelejäänud kaust kaustas `/var/lib/dkms` või asenda see Omarchy allkirjastatud versiooniga, nagu `linux-omarchy-nvidia-open` paketi `nvidia-open-dkms` asemel. Xboxi kontrollerite jaoks käivita `omarchy install gaming xbox-controllers`. Allkirjastatud draiverid vajavad, et `linux-omarchy` oleks su ainus kernel ja et seda ei hoitaks uuendustest tagasi. |
| TPM 2.0 puudub | Lülita oma UEFI seadetes sisse **TPM 2.0** (Intel PTT või AMD fTPM). Kui on PCR panga seade, vali **SHA-256**. |
| IOMMU ei ole saadaval | Lülita oma UEFI seadetes sisse **Intel VT-d** või **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Käivita `sudo omarchy boot rebuild` ja taaskäivita. |
| Registreerimisel `immutable` võtme viga | Su püsivara võis tühjendada ainult ühe võtme. Kui seadistad uute võtmetega, kasuta suvandit, mis tühjendab **kõik** Secure Booti võtmed. |
| `SecureBoot=0` pärast taaskäivitamist | Lülita oma UEFI seadetes sisse **Secure Boot**. ASUS plaatidel sea ka **OS Type** olekusse **Windows UEFI Mode**. |
| `extra signature` viga | Teine tööriist, nagu `sbctl sign`, allkirjastas Omarchy alglaadimisfailid uuesti. Käivita `sudo omarchy boot secure status` ja kasuta iga `sbctl tracking` real loetletud tee jaoks käsku `sudo sbctl remove-file <path>`. Kui viga nimetab kerneli, paigalda see uuesti käsuga `sudo pacman -S linux-omarchy`. Kui see nimetab laadurit, käivita `sudo pacman -S systemd-boot-omarchy-signed`. Seejärel käivita `sudo omarchy boot rebuild`. Ära kasuta Omarchy failidel käsku `sbctl sign`. |
| Tehase lähtestamine või hetktõmmise taastamine keeldub käivitumast | [Lülita Secure Boot välja](#turn-off-secure-boot) esmalt. |
