# Turvalisus

Omarchy võtab turvalisust äärmiselt tõsiselt. See on mõeldud operatsioonisüsteemina, mida saad kasutada _Päris Töö_ tegemiseks _Päris Maailmas_, kus sülearvuti kaotamine ei saa viia turvahädaolukorrani. Karbist võttes, ilma et peaksid midagi seadistama:

- **Praegune Omarchy ISO krüpteerib sinu süsteemi ja failid.** See kasutab LUKS-i, standardset Linuxi kettakrüpteerimist. Kui arvuti kaob või varastatakse, kaitseb sinu kettaparool sinu faile. Vanemad installid võidi seadistada ilma krüpteerimiseta.
- **Tulemüür on sees.** Kogu sissetulev liiklus on blokeeritud, välja arvatud vähesed asjad, mida koduvõrk vajab. Vaata [tulemüüri](#the-firewall).
- **Turvaparandused jõuavad kohale kiiresti.** Arch, distributsioon, millele Omarchy on ehitatud, on jooksva väljalaskega distributsioon, nii et iga haavatavuse parandus on saadaval kohe, kui see on pakendatud. Käivita `omarchy update` ja sul on see olemas.
- **Sinu tarkvara pärineb lühikesest allikate loendist.** Vaata, [kust sinu tarkvara pärineb](#where-your-software-comes-from).

Selle peatüki ülejäänud osa räägib sellest, mida saad muuta: sinu paroole, millal masin neid küsib, kuidas masin edasi anda, ja Secure Boot-i. Sõrmejälje ja FIDO2 sisselogimise kohta vaata [riistvaralist autentimist](38-hardware-authentication.md).

## Paroolide muutmine

Krüpteeritud installil on kaks parooli: üks avab ketta alglaadimisel, teine on sisselogimiseks ja `sudo` jaoks. Seadistus teeb need samaks ja Omarchy menüüs (`Super + Space`) olev _Update > Password_ muudab mõlemat koos, nii et need jäävad samaks. See küsib praegust kettaparooli, seejärel uut, muudab ketta oma ja määrab seejärel sinu sisselogimisparooli sellega ühtima.

- Ilma kettakrüpteerimiseta masinal muudab see ainult sinu sisselogimisparooli.
- Kui muudatus katkeb, käivita _Update > Password_ uuesti. See küsib parooli, mis avab ketta praegu, viib muudatuse lõpule ja määrab sinu sisselogimisparooli selleks.
- Teise krüpteeritud ketta parooli muutmiseks käivita terminalis `omarchy drive password`.

## Paroolita sudo

Mõnikord soovid, et `sudo` lõpetaks küsimise, kõige sagedamini siis, kui AI agent teeb sinu eest pikka süsteemitöö lõiku. _Setup > Security > Passwordless Sudo_ küsib, kui kauaks ligipääsu lubada: **15 minutit**, **1 Hour**, **1 Day** või **Permanently**. Kuni ligipääs on aktiivne, ilmub ülemisel ribal teiste indikaatorite kõrvale punane hoiatusikoon. Ligipääsu väljalülitamiseks klõpsa sellel või käivita käsk uuesti. Saad ka anda oma minutite arvu (1 kuni 1440) käsuga `omarchy sudo passwordless 30` või kasutada käsku `omarchy sudo passwordless permanent`.

Ajaline ligipääs aegub automaatselt, sealhulgas kohe pärast jätkamist peatamisest, mis ületas tähtaja. Arvuti taaskäivitamine lõpetab selle varakult. Püsiv ligipääs säilib taaskäivituste järel ja jääb sisse lülitatuks, kuni selle välja lülitad.

Omarchy värskendus võib ajalise ligipääsu varakult lõpetada. Ja kui käsk teatab autoriseerimis- või puhastusveast, lahenda see enne uuesti proovimist: viga ei tähenda, et paroolita ligipääs on välja lülitatud.

Ole selle osas selgepilguline: kuni see on sees, saab kõik, mis töötab sinu kasutajana, teha root-ina kõike, ilma et küsitaks. See ongi kogu mõte ja see on ka kogu risk.

## Paroolita sisselogimine

Mõnel masinal peab käivituma ilma, et keegi oleks kohal kettaparooli sisestamas: kaugmasin, koduserver või masin, mille oled andnud agendile. _Setup > Security > Passwordless Login_ paneb ketta avava võtme alglaadimiskujutisse, nii et masin käivitub otse sinu töölauale, kas **Järgmiseks käivituseks**, **Järgmiseks 3 käivituseks** või **Alati**. Unest ärkamine lõpetab samuti sinu parooli küsimise. Selle väljalülitamiseks käivita see uuesti, mis eemaldab võtme kettalt.

Kuni see on sees, ei kaitse krüpteerimine enam masinat selle vastu, kes selle ära võtab: võti reisib koos sellega. Lülita see sisse ainult nii kauaks, kui sul seda vaja on. (Selliste masinate käed-vabad installide kohta vaata [järelevalveta installe](06-unattended-installs.md).)

## SSH agent

Kui sinu SSH võtmel on paroolifraas, küsitakse seda iga kord, kui teed `ssh` või `git push`. SSH agent hoiab avatud võtit sinu eest, nii et sisestad paroolifraasi korra. Omarchy ei käita karbist võttes ühtegi, kuid sisselülitamine on üks samm:

1. Vali Omarchy menüüs _Setup > Security > SSH Agent_.
2. Logi välja ja tagasi sisse, et iga rakendus sellest teada saaks.

Esimesel korral, kui kasutad paroolifraasiga võtit, küsib dialoog seda koos võimalusega jätta see oma võtmehoidjasse meelde, et sinult uuesti ei küsitaks.

Selle väljalülitamiseks vali _Remove > Services > SSH Agent_ ja logi välja ning tagasi sisse.

Kui kasutad oma SSH võtmete jaoks 1Passwordi, ei ole sul seda vaja. 1Passwordil on oma agent.

## Tulemüür

Tulemüür on vaikimisi sees ja blokeerib kogu sissetuleva liikluse, väheste eranditega:

| Sisse lubatud | Miks |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) failide jagamine |
| Multicast DNS (port 5353) | Laseb printeritel ja teistel sinu võrgu seadmetel üksteist leida. See kuulutab seal välja ka sinu arvuti nime. |
| Ping, DHCP ja UPnP avastamine | UFW standardsed lubamised, sealhulgas aadressi saamine sinu ruuterilt |
| Docker konteinerite DNS päringud | Aktsepteeritakse ainult Docker silla-aadressil (172.17.0.1), arvuti enda resolveril, privaatsetest aadressivahemikest, mille Docker oma konteineritele annab |

Veel kaks asja on lukustatud, mis võiksid sinu arvates avatud olla:

- **SSH on välja lülitatud**, kuni lülitad selle sisse _Setup > Security > SSHD_ kaudu, mis autoriseerib sinu SSH võtme, lülitab parooliga sisselogimised välja ja alles seejärel avab pordi 22 (jõurünnakute vastu kiirusepiiranguga).
- **Docker ei saa kogemata maailmale porte avada.** Omarchy kasutab [ufw-docker](https://github.com/chaifeng/ufw-docker) seadistust, et hoida sinu konteinerid varjatuna.

## Kust sinu tarkvara pärineb

Vaikimisi tugineb Omarchy ainult pakettidele Archi enda core/extra/multilib hoidlatest (ARM masinatel Arch Linux ARM omadest) ja oma Omarchy Package Repository-st. Saad installida tarkvara AUR-ist, kuid baasinstall seda ei tee. Ainult mõned valikulised installid, näiteks kolmandate osapoolte brauserid, tõmbavad AUR-ist.

Omarchy levitaristu (ISO-d, Omarchy paketid, Archi peegel) on majutatud Cloudflare'i CDN-is, selle DDoS kaitse taga, mis hoiab selle kättesaadavana. Kõik on allkirjastatud, vaata [allkirjastamisvõtmeid](#signing-keys).

## Juba kasutatud masina edasiandmine

Kui annad oma masina kellelegi teisele üle, ei pea sa seda uuesti installima. Käivita Omarchy menüüs _Remove > Factory Reset_, kirjuta kinnituseks `reset`, sisesta vajadusel oma kettakrüpteerimise parool ja tee taaskäivitus.

See kustutab iga kasutajakonto ja kõik, mis on `/home`-is, viskab ära kõik paketid ja süsteemimuudatused, mille oled alates installimisest teinud, ning puhastab masina identiteedi: võrguühendused, hostivõtmed ja kõik. Tagasi tuleb esimese käivituse seadistusviisard, valmis selleks, et uus omanik sisestaks oma nime ja parooli, mis avab ka ketta, kui see on krüpteeritud.

Kolm asja, mida enne teada:

- See töötab, taastades baas-[hetktõmmise](48-system-snapshots.md), mille installer teeb, nii et see on saadaval ainult masinatel, mis on installitud Omarchy ISO-lt.
- Tehase lähtestamine ei ole turvaline kustutamine. Krüpteerimata kettal kustutab see sinu failid ja krüpteeritud kettal muudab see parooli ilma seal olnut uuesti krüpteerimata. Kui andmed olid tundlikud, kasuta enne uuesti installimist ja masina üleandmist ketta tootja turvalise kustutamise protseduuri.
- Kui lülitasid Secure Boot-i sisse, [lülita see välja](#turn-off-secure-boot) enne lähtestamist. Masin, mis viidi Secure Boot-i jaoks systemd-boot-ile, läheb tagasi oma algsele alglaadijale, nii et selle järgmine omanik seadistab Secure Boot-i algusest peale.

## Allkirjastamisvõtmed

Iga Omarchy ISO ja pakett on allkirjastatud, nii et saad kontrollida, et allalaaditu on see, mille Omarchy avaldas. Kõigi ISO allkirjade ja Omarchy hoidla pakettide avalik võti on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kontrolli openpgp.org-is](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakett `omarchy/omarchy-keyring` sisaldab seda samuti ja selle kaudu jõuab iga tulevane võtmemuudatus sinu masinasse.

Iga ISO väljalaske allkirja leiad, lisades selle URL-ile `.sig`, näiteks `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` või `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Hiina väljaande ISO-d algavad selle asemel `omarchy-cn`-ga, näiteks `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot paneb sinu arvuti enne nende käivitamist kontrollima, et alglaadija (väike programm, mis käivitab Omarchy) ja tuum on allkirjastatud, nii et alglaadimisel ei saa laadida midagi, mida on rikutud. Igapäevaseks kasutamiseks ei ole sul seda vaja, kuid mõned mängud vajavad, näiteks [Fortnite](23-gaming.md#fortnite).

See töötab enamikul Intel ja AMD arvutitel ning UEFI ARM64 masinatel, millel on TPM 2.0, ARM SMMU ja allkirjastatud ARM64 tuum (`linux-omarchy-efi-signed`, näiteks toetatud Snapdragon sülearvutid). See ei ole saadaval Macidel, Raspberry Pi-l, Steam Deckil, HP ZBook Ultra G3a 16-l ega ARM masinatel, millel puudub TPM 2.0 või UEFI Secure Boot võtmehaldus. ZBook vajab unerežiimi ajutist lahendust, mis läheb Secure Boot-iga vastuollu.

Lihtsaim viis selle seadistamiseks on Omarchy menüüs (`Super + Space`) olev _Setup > Security > Secure Boot_, mis juhatab sind läbi kõige allpool oleva ja avaneb pärast iga taaskäivitust uuesti. Kui seda menüüpunkti seal ei ole, ei ole Secure Boot sellel installil saadaval. Allolevad sammud on sama asi käsitsi tehtuna.

Mitu sammu toimub sinu UEFI seadetes, püsivara seadistuskuval, mida varem nimetati BIOS-iks. `systemctl reboot --firmware-setup` taaskäivitab otse sinna.

### Enne alustamist

Tea, millest loobud:

- Talveuni ei tööta, kuni Secure Boot on sees.
- Mõnda vanemat hetktõmmist ei saa taastada.

Seejärel kontrolli igaüht neist:

- **Windows BitLockeriga?** [Peata BitLocker](#windows-and-bitlocker) enne, kui muudad midagi oma UEFI seadetes.
- **Ajakohane?** Käivita `omarchy update` ja tee taaskäivitus, kui see seda palub.
- **TPM 2.0 ja IOMMU sees?** Lülita oma UEFI seadetes sisse **TPM 2.0**, sinu arvuti turvakiip (sageli nimega Intel PTT või AMD fTPM), ja **IOMMU**, mis piirab, milleni seadmed mälus jõuda saavad (Intel VT-d või AMD-Vi).
- **Kas saad Secure Boot võtmed tühjendada?** Sinu UEFI seaded peavad seda lubama. Mõned sülearvutid, näiteks paljud Razer Blade'id, ei luba ja ei saa veel Secure Boot-i kasutada.
- **Milline alglaadija?** Käivita `omarchy boot backend`. Kui see ütleb `limine`, pead allolevate sammude asemel kasutama menüüd, sest see viib sinu arvuti kõigepealt systemd-boot-ile, alglaadijale, mida Secure Boot vajab. See võtab kaks taaskäivitust ja seda ei saa tagasi võtta. Üleviimine kustutab sinu vanemad hetktõmmised ja Windows võib alglaadimismenüüst välja kukkuda, nii et veendu enne alustamist, et sinu arvuti enda alglaadimismenüü saab Windowsi käivitada.

### Secure Boot-i sisselülitamine

1. Kontrolli, kas sinu arvuti on valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kui see midagi ei prindi, oled valmis. Kui see teatab probleemist, paranda see (vaata [Tõrkeotsingut](#troubleshooting)) ja käivita kontroll uuesti.

2. Kui oled Omarchy Secure Boot-i juba seadistanud ja selle võtmed säilitanud või haldad oma võtmeid `sbctl`-iga, liigu edasi sammu 3 juurde. Kui toetud teistele kohandatud Secure Boot võtmetele, peatu siin ja konsulteeri sellega, kes neid võtmeid haldab. Nende tühjendamine võib takistada teise operatsioonisüsteemi käivitumist. Vastasel juhul tee `systemctl reboot --firmware-setup` abil taaskäivitus oma UEFI seadetesse, tühjenda kõik Secure Boot võtmed, nagu allolevas tabelis näidatud, seejärel salvesta ja välju.

3. Tagasi Omarchys registreeri Secure Boot võtmed:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 puhul tee `systemctl reboot --firmware-setup` abil taaskäivitus otse UEFI seadetesse ja määra **Secure Boot** olekuks **Enabled** enne Omarchy käivitamist. Esimesel käivitusel kohe pärast **Clear All Secure Boot Keys** toimingut võib HP püsivara äsja registreeritud võtmed ühe korra kustutada (isegi otse UEFI-sse sisenedes); kui UEFI näitab endiselt **Platform Key: Not Enrolled**, välju salvestamata, registreeri veel korra ja seejärel luba UEFIs **Secure Boot**. Teistel mudelitel tee tavaline taaskäivitus.

4. Enamik arvuteid lülitab Secure Boot-i pärast seda ise sisse. Kui sinu oma seda ei tee, lülita see oma UEFI seadetes sisse. ASUS plaatidel määra ka **OS Type** olekuks **Windows UEFI Mode**.

5. Kontrolli, et see töötab. Iga rida peaks ütlema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kui peatasid BitLockeri, käivita Windows ja [lülita see tagasi sisse](#windows-and-bitlocker).

### Secure Boot võtmete tühjendamine

Vali suvand, mis tühjendab **kõik** võtmed. Ära vali **Restore Factory Keys**, **Reset All Keys** ega **Reset BIOS Defaults**. Menüünimed erinevad mudelite lõikes, nii et kontrolli oma arvuti juhendit, kui sa seda ei leia.

| Bränd | Kust seda leida |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: luba **Custom Mode**, seejärel **Delete All Keys**. Jäta Custom Mode sisse. Kui ekraan jääb pärast seda graafikakaardiga lauaarvutil käivitamisel mustaks, ühenda monitor selle asemel emaplaadi külge. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Mõnel mudelil ei tühjenda **Reset to Setup Mode** neid kõiki. |
| **ASUS** | _Boot > Secure Boot_: määra **Secure Boot Mode** olekuks **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: määra **Secure Boot Mode** olekuks **Custom**, lülita välja **Provision Factory Default Keys**, seejärel _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: määra **Secure Boot Mode** olekuks **Custom**, seejärel _Key Management > Reset to Setup Mode_. Vasta eitavalt, kui see pakub **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: määra **Secure Boot Mode** olekuks **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (OmniBookil _Boot Options_): **Clear All Secure Boot Keys**, seejärel kinnita taaskäivitamisel. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jäta **Enforce Secure Boot** sisse. |

### Windows ja BitLocker

BitLocker on Windowsi kettakrüpteerimine ja see võib nõuda oma taastevõtit, kui alglaadimise seadistus muutub. Nii et kui kasutad ka Windowsi koos BitLockeriga, peata see Secure Boot-i seadistamise ajaks. (Peatamisest siin piisab. Omarchy installimine Windowsi kõrvale on teine asi: selleks peab BitLocker olema [täielikult välja lülitatud](04-dual-boot-install.md#bitlocker).)

Esmalt salvesta oma 48-kohaline taastevõti kuhugi mujale kui sellesse arvutisse. Seejärel, enne mis tahes UEFI seadete muutmist, ava Windowsis administraatorina terminal ja käivita:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kui oled valmis BitLockeri tagasi sisse lülitama, käivita Windows oma arvuti enda alglaadimismenüüst ja käivita see administraatori terminalis.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot-i väljalülitamine

1. Kui kasutad Windowsi koos BitLockeriga, [peata see](#windows-and-bitlocker) esmalt.
2. Tee `systemctl reboot --firmware-setup` abil taaskäivitus oma UEFI seadetesse ja määra **Secure Boot** olekuks **Disabled**.
3. Tagasi Omarchys käivita:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kui peatasid BitLockeri, käivita Windows ja [lülita see tagasi sisse](#windows-and-bitlocker).

### Tõrkeotsing

| Probleem | Lahendus |
|---|---|
| Kontroll mainib DKMS mooduleid | DKMS moodulid on draiverid, mille sinu arvuti ehitas ise, ja Secure Boot ei saa neid laadida. Eemalda `-dkms` pakett, mille see nimetab, ja selle allesjäänud kaust `/var/lib/dkms`-is või asenda see Omarchy allkirjastatud versiooniga, näiteks `linux-omarchy-nvidia-open` paketi `nvidia-open-dkms` asemel. Xboxi kontrollerite jaoks käivita `omarchy install gaming xbox-controllers`. Allkirjastatud draiverid vajavad, et `linux-omarchy` oleks sinu ainus tuum ega oleks värskendustest tagasi hoitud. |
| TPM 2.0 puudub | Lülita oma UEFI seadetes sisse **TPM 2.0** (Intel PTT või AMD fTPM). Kui on PCR panga seade, vali **SHA-256**. |
| IOMMU ei ole saadaval | Lülita oma UEFI seadetes sisse **Intel VT-d** või **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Käivita `sudo omarchy boot rebuild` ja tee taaskäivitus. |
| Registreerimisel `immutable` võtme viga | Sinu püsivara võis tühjendada ainult ühe võtme. Kui seadistad uute võtmetega, kasuta suvandit, mis tühjendab **kõik** Secure Boot võtmed. |
| Pärast taaskäivitust `SecureBoot=0` | Lülita oma UEFI seadetes sisse **Secure Boot**. ASUS plaatidel määra ka **OS Type** olekuks **Windows UEFI Mode**. |
| `extra signature` viga | Teine tööriist, näiteks `sbctl sign`, allkirjastas Omarchy alglaadimisfailid uuesti. Käivita `sudo omarchy boot secure status` ja kasuta iga `sbctl tracking` real loetletud tee jaoks käsku `sudo sbctl remove-file <path>`. Kui viga nimetab tuuma, installi see uuesti käsuga `sudo pacman -S linux-omarchy`. Kui see nimetab laadijat, käivita `sudo pacman -S systemd-boot-omarchy-signed`. Seejärel käivita `sudo omarchy boot rebuild`. Ära kasuta Omarchy failidel `sbctl sign`-i. |
| Tehase lähtestamine või hetktõmmise taastamine keeldub käivitumast | [Lülita Secure Boot välja](#turn-off-secure-boot) esmalt. |
