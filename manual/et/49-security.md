# Turvalisus

Omarchy suhtub turvalisusse äärmiselt tõsiselt. See on mõeldud operatsioonisüsteemina, mida saad kasutada _päris töö_ tegemiseks _päris maailmas_, kus sülearvuti kaotamine ei saa viia turvalisusalase hädaolukorrani. Karbist võttes, ilma et peaksid midagi seadistama:

- **Praegune Omarchy ISO krüpteerib sinu süsteemi ja failid.** See kasutab LUKS-i, standardset Linuxi kettakrüpteerimist. Sinu kettaparool kaitseb sinu faile, kui sinu arvuti läheb kaduma või varastatakse. Vanemad installid võidi seadistada ilma krüpteerimiseta.
- **Tulemüür on sisse lülitatud.** Kogu sissetulev liiklus on blokeeritud, välja arvatud see vähese, mida koduvõrk vajab. Vaata [tulemüüri](#the-firewall).
- **Turvaparandused jõuavad kiiresti.** Arch, distributsioon, millele Omarchy on ehitatud, on pidevalt uuenev distributsioon, nii et iga haavatavuse parandus on saadaval kohe, kui see on pakendatud. Käivita `omarchy update` ja sul on see olemas.
- **Sinu tarkvara pärineb lühikesest allikate loendist.** Vaata [kust sinu tarkvara pärineb](#where-your-software-comes-from).

Selle peatüki ülejäänud osa käsitleb seda, mida saad muuta: sinu paroole, millal masin neid küsib, kuidas masin edasi anda ja Secure Booti. Sõrmejälje ja FIDO2-ga sisselogimise kohta vaata [riistvaralist autentimist](38-hardware-authentication.md).

## Paroolide muutmine

Krüpteeritud installil on kaks parooli: üks avab ketta käivitamisel, teine on sisselogimiseks ja `sudo` jaoks. Seadistus teeb need samaks ja _Update > Password_ Omarchy menüüs (`Super + Space`) muudab mõlemat koos, nii et need jäävad samaks. See küsib praegust kettaparooli, seejärel uut, muudab ketta parooli ja seab seejärel sinu sisselogimisparooli sellega ühtima.

- Ilma kettakrüpteerimiseta masinal muudab see ainult sinu sisselogimisparooli.
- Kui muutmine katkeb, käivita _Update > Password_ uuesti. See küsib parooli, mis ketta praegu avab, viib muudatuse lõpule ja seab sinu sisselogimisparooli selleks.
- Teise krüpteeritud ketta parooli muutmiseks käivita terminalis `omarchy drive password`.

## Paroolita sudo

Mõnikord tahad, et `sudo` lõpetaks küsimise, kõige sagedamini siis, kui AI agent teeb sinu eest pikka süsteemitööd. _Setup > Security > Passwordless Sudo_ küsib, kui kauaks juurdepääsu lubada: **15 minutit**, **1 Hour**, **1 Day** või **Permanently**. Punane hoiatusikoon ilmub ülemisel ribal teiste näitajate kõrvale, kuni juurdepääs on aktiivne. Klõpsa seda või käivita käsk uuesti, et juurdepääs välja lülitada. Samuti saad anda oma minutite arvu (1 kuni 1440) käsuga `omarchy sudo passwordless 30` või kasutada käsku `omarchy sudo passwordless permanent`.

Ajastatud juurdepääs aegub automaatselt, sealhulgas kohe pärast jätkamist peatamisest, mis ületas tähtaja. Arvuti taaskäivitamine lõpetab selle enneaegselt. Püsiv juurdepääs jääb taaskäivituste korral alles ja püsib sisselülitatuna, kuni selle välja lülitad.

Omarchy värskendus võib ajastatud juurdepääsu enneaegselt lõpetada. Ja kui käsk teatab autoriseerimis- või puhastusveast, lahenda see enne uuesti proovimist: viga ei tähenda, et paroolita juurdepääs on väljas.

Ole selle koha pealt selge pilguga: kuni see on sees, saab kõik, mis töötab sinu kasutajana, teha kõike root-kasutajana ilma küsimata. See ongi kogu mõte ja see on ka kogu risk.

## Paroolita sisselogimine

Mõni masin peab käivituma nii, et keegi ei ole kohal kettaparooli sisestamas: kaugmasin, koduserver või masin, mille oled agendile andnud. _Setup > Security > Passwordless Login_ paneb ketta avava võtme käivituskuvasse, nii et masin käivitub otse sinu töölauale, **Next boot**, **Next 3 boots** või **Always** jaoks. Unest ärkamine lõpetab samuti sinu parooli küsimise. Käivita see uuesti, et see välja lülitada, mis eemaldab võtme kettalt.

Kuni see on sees, ei kaitse krüpteerimine masinat enam selle eest, kes selle ära võtab: võti rändab sellega kaasa. Lülita see sisse ainult nii kauaks, kui sul seda vaja on. (Selliste masinate käed-vaba installide kohta vaata [järelevalveta installe](06-unattended-installs.md).)

## SSH agent

Kui sinu SSH-võtmel on paroolifraas, küsitakse seda sinult iga kord, kui teed `ssh` või `git push`. SSH agent hoiab avatud võtit sinu eest, nii et sisestad paroolifraasi üks kord. Omarchy ei käivita karbist võttes ühtegi, kuid selle sisselülitamine on üks samm:

1. Vali Omarchy menüüst _Setup > Security > SSH Agent_.
2. Logi välja ja tagasi sisse, et iga rakendus sellest teaks.

Esimest korda, kui kasutad paroolifraasiga võtit, küsib dialoog seda sinult koos võimalusega jätta see oma võtmehoidjasse meelde, et sinult enam ei küsitaks.

Selle väljalülitamiseks vali _Remove > Services > SSH Agent_ ja logi välja ning tagasi sisse.

Kui kasutad oma SSH-võtmete jaoks 1Passwordi, ei ole sul seda vaja. 1Passwordil on oma agent.

## Tulemüür

Tulemüür on vaikimisi sisse lülitatud ja blokeerib kogu sissetuleva liikluse, mõne erandiga:

| Sisse lubatud | Miks |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) failide jagamine |
| Multicast DNS (port 5353) | Võimaldab printeritel ja teistel sinu võrgus olevatel seadmetel üksteist leida. See kuulutab seal välja ka sinu arvuti nime. |
| Ping, DHCP ja UPnP avastamine | UFW standardsed load, sealhulgas aadressi saamine sinu ruuterilt |
| Docker-konteinerite DNS-päringud | Aktsepteeritakse ainult Docker-silla aadressil (172.17.0.1), arvuti enda resolveril, privaatsetest aadressivahemikest, mille Docker oma konteineritele annab |

Veel kaks asja on lukustatud, mille puhul võiksid eeldada, et need on avatud:

- **SSH on välja lülitatud**, kuni lülitad selle sisse _Setup > Security > SSHD_ kaudu, mis autoriseerib sinu SSH-võtme, lülitab parooliga sisselogimised välja ja alles seejärel avab pordi 22 (jõurünnakute vastu kiiruspiiranguga).
- **Docker ei saa kogemata porti maailmale avada.** Omarchy kasutab [ufw-docker](https://github.com/chaifeng/ufw-docker) seadistust, et hoida sinu konteinerid paljastamata.

## Kust sinu tarkvara pärineb

Vaikimisi tugineb Omarchy ainult pakettidele Archi enda core/extra/multilib hoidlatest (ARM-masinate puhul Arch Linux ARM-i hoidlatest) ja oma Omarchy Package Repositoryst. Saad installida tarkvara AUR-ist, kuid baasinstall seda ei tee. Ainult mõned valikulised installid, näiteks kolmandate osapoolte brauserid, tõmbavad AUR-ist.

Omarchy jaotusinfrastruktuuri (ISO-sid, Omarchy pakette, Archi peeglit) majutatakse Cloudflare'i CDN-is selle DDoS-kaitse taga, mis hoiab selle kättesaadavana. Kõik on allkirjastatud, vaata [allkirjastamisvõtmeid](#signing-keys).

## Kasutatud masina edasiandmine

Kui annad oma masina kellelegi teisele üle, ei pea sa seda uuesti installima. Käivita Omarchy menüüs _Remove > Factory Reset_, sisesta kinnitamiseks `reset`, sisesta küsimisel oma ketta krüpteerimisparool ja taaskäivita.

See kustutab iga kasutajakonto ja kõik, mis on `/home` all, viskab ära kõik paketid ja süsteemimuudatused, mille oled alates installimisest teinud, ning puhastab masina identiteedi: võrguühendused, hostvõtmed ja kõik. Üles tuleb esimesest käivitusest pärit seadistusviisard, mis on valmis selleks, et selle uus omanik sisestaks oma nime ja parooli, mis avab ka ketta, kui see on krüpteeritud.

Kolm asja, mida enne teada:

- See töötab, taastades baas-[hetktõmmise](48-system-snapshots.md), mille installer teeb, nii et see on saadaval ainult masinatel, mis on installitud Omarchy ISO-st.
- Tehase lähtestamine ei ole turvaline kustutamine. Krüpteerimata kettal kustutab see sinu failid ja krüpteeritud kettal muudab parooli ilma seal olnut uuesti krüpteerimata. Kui andmed olid tundlikud, kasuta enne uuesti installimist ja masina üleandmist ketta tootja turvalise kustutamise protseduuri.
- Kui lülitasid Secure Booti sisse, [lülita see välja](#turn-off-secure-boot) enne lähtestamist. Masin, mis viidi Secure Booti jaoks systemd-bootile, läheb tagasi oma algsele alglaadurile, nii et selle järgmine omanik seadistab Secure Booti algusest peale.

## Allkirjastamisvõtmed

Iga Omarchy ISO ja pakett on allkirjastatud, nii et saad kontrollida, et allalaaditu on see, mille Omarchy avaldas. Kõigi ISO allkirjade ja Omarchy hoidla pakettide avalik võti on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kontrolli openpgp.org-is](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakett `omarchy/omarchy-keyring` sisaldab seda samuti ja selle kaudu jõuab iga tulevane võtmemuudatus sinu masinasse.

Iga ISO väljalaske allkirja leiad, lisades selle URL-ile `.sig`, näiteks `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` või `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Hiina väljaande ISO-d algavad selle asemel `omarchy-cn`-iga, näiteks `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot paneb sinu arvuti kontrollima, et alglaadur (väike programm, mis käivitab Omarchy) ja kernel on enne nende käivitamist allkirjastatud, nii et käivitamisel ei saa laadida midagi rikutut. Igapäevaseks kasutamiseks ei ole sul seda vaja, kuid mõnel mängul on, näiteks [Fortnite](23-gaming.md#fortnite).

See töötab enamikul Inteli ja AMD arvutitel. See ei ole saadaval ARM-masinate (RTX Spark sülearvutid, DGX Spark, Snapdragon sülearvutid, Raspberry Pi), Macide, Steam Decki ega HP ZBook Ultra G3a 16 puhul. ZBook vajab unerežiimi lahendust, mis läheb Secure Bootiga konflikti.

Kõige lihtsam viis selle seadistamiseks on _Setup > Security > Secure Boot_ Omarchy menüüs (`Super + Space`), mis juhendab sind läbi kõige allpool oleva ja avaneb pärast iga taaskäivitust uuesti. Kui seda menüüüksust seal ei ole, ei ole Secure Boot sellel installil saadaval. Allpool olevad sammud on sama asi käsitsi tehes.

Mitmed sammud toimuvad sinu UEFI seadetes, püsivara seadistusekraanil, mida varem nimetati BIOS-iks. `systemctl reboot --firmware-setup` taaskäivitab otse sinna.

### Enne alustamist

Tea, millest loobud:

- Talveuni ei tööta, kuni Secure Boot on sees.
- Mõnda vanemat hetktõmmist ei saa taastada.

Seejärel kontrolli kõiki neid:

- **Windows koos BitLockeriga?** [Peata BitLocker](#windows-and-bitlocker) enne, kui muudad midagi oma UEFI seadetes.
- **Kas kõik on ajakohane?** Käivita `omarchy update` ja taaskäivita, kui see seda palub.
- **Kas TPM 2.0 ja IOMMU on sees?** Lülita oma UEFI seadetes sisse **TPM 2.0**, sinu arvutis olev turvakiip (sageli nimetatud Intel PTT või AMD fTPM), ja **IOMMU**, mis piirab, milleni seadmed mälus jõuda saavad (Intel VT-d või AMD-Vi).
- **Kas saad Secure Booti võtmed kustutada?** Sinu UEFI seaded peavad seda lubama. Mõni sülearvuti, näiteks paljud Razer Blade'id, seda ei luba ega saa Secure Booti veel kasutada.
- **Milline alglaadur?** Käivita `omarchy boot backend`. Kui see ütleb `limine`, pead kasutama menüüd allpool olevate sammude asemel, sest see viib sinu arvuti esmalt systemd-bootile, alglaadurile, mida Secure Boot vajab. See võtab kaks taaskäivitust ja seda ei saa tagasi võtta. Üleviimine kustutab sinu vanemad hetktõmmised ja Windows võib alglaadimismenüüst ära kukkuda, nii et veendu enne alustamist, et sinu arvuti enda alglaadimismenüü suudab Windowsi käivitada.

### Secure Booti sisselülitamine

1. Kontrolli, kas sinu arvuti on valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kui see ei prindi midagi, oled valmis. Kui see teatab probleemist, paranda see (vaata [Veaotsing](#troubleshooting)) ja käivita kontroll uuesti.

2. Kui oled juba Omarchy Secure Booti seadistanud ja selle võtmed alles hoidnud või haldad oma võtmeid `sbctl`-iga, jäta vahele ja mine 3. sammu juurde. Kui tugined teistele kohandatud Secure Booti võtmetele, peatu siin ja kontrolli nendega, kes neid võtmeid haldavad. Nende kustutamine võib takistada teise operatsioonisüsteemi käivitumist. Vastasel juhul taaskäivita oma UEFI seadetesse käsuga `systemctl reboot --firmware-setup`, kustuta kõik Secure Booti võtmed, nagu on näidatud allolevas tabelis, seejärel salvesta ja välju.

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

Vali suvand, mis kustutab **kõik** võtmed. Ära vali **Restore Factory Keys**, **Reset All Keys** ega **Reset BIOS Defaults**. Menüünimed erinevad mudelite lõikes, nii et vaata oma arvuti kasutusjuhendit, kui sa seda ei leia.

| Bränd | Kust seda leida |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: luba **Custom Mode**, seejärel **Delete All Keys**. Jäta Custom Mode sisse. Kui ekraan jääb pärast seda lauaarvutil koos graafikakaardiga käivitamisel mustaks, ühenda monitor selle asemel emaplaadiga. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Mõnel mudelil **Reset to Setup Mode** ei kustuta neid kõiki. |
| **ASUS** | _Boot > Secure Boot_: sea **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sea **Secure Boot Mode** väärtuseks **Custom**, lülita välja **Provision Factory Default Keys**, seejärel _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sea **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Reset to Setup Mode_. Vasta ei, kui see pakub **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sea **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, seejärel kinnita taaskäivitamisel. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jäta **Enforce Secure Boot** sisse. |

### Windows ja BitLocker

BitLocker on Windowsi kettakrüpteerimine ja see võib nõuda oma taastevõtit, kui käivitusseadistus muutub. Nii et kui kasutad ka Windowsi koos BitLockeriga, peata see Secure Booti seadistamise ajaks. (Peatamisest piisab siin. Omarchy installimine Windowsi kõrvale on teine asi: selleks peab BitLocker olema [täielikult välja lülitatud](04-dual-boot-install.md#bitlocker).)

Esmalt salvesta oma 48-kohaline taastevõti kuhugi mujale kui sellesse arvutisse. Seejärel ava enne UEFI seadete muutmist Windowsis administraatorina terminal ja käivita:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kui oled valmis BitLockerit uuesti sisse lülitama, käivita Windows oma arvuti enda alglaadimismenüüst ja käivita see administraatori terminalis.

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

### Veaotsing

| Probleem | Lahendus |
|---|---|
| Kontroll mainib DKMS-mooduleid | DKMS-moodulid on draiverid, mille sinu arvuti ise ehitas, ja Secure Boot ei saa neid laadida. Eemalda `-dkms` pakett, mille see nimetab, ja selle järelejäänud kaust `/var/lib/dkms` all või asenda see Omarchy allkirjastatud versiooniga, näiteks `linux-omarchy-nvidia-open` paketi `nvidia-open-dkms` asemel. Xboxi kontrollerite jaoks käivita `omarchy install gaming xbox-controllers`. Allkirjastatud draiverid vajavad, et `linux-omarchy` oleks sinu ainus kernel ja et seda ei hoitaks värskendustest tagasi. |
| TPM 2.0 puudub | Lülita oma UEFI seadetes sisse **TPM 2.0** (Intel PTT või AMD fTPM). Kui seal on PCR-panga seade, vali **SHA-256**. |
| IOMMU ei ole saadaval | Lülita oma UEFI seadetes sisse **Intel VT-d** või **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Käivita `sudo omarchy boot rebuild` ja taaskäivita. |
| `immutable` võtmeviga registreerimise ajal | Sinu püsivara võis kustutada ainult ühe võtme. Kui seadistad uute võtmetega, kasuta suvandit, mis kustutab **kõik** Secure Booti võtmed. |
| `SecureBoot=0` pärast taaskäivitamist | Lülita oma UEFI seadetes sisse **Secure Boot**. ASUS plaatidel sea ka **OS Type** väärtuseks **Windows UEFI Mode**. |
| `extra signature` viga | Teine tööriist, näiteks `sbctl sign`, allkirjastas Omarchy käivitusfailid uuesti. Käivita `sudo omarchy boot secure status` ja kasuta iga `sbctl tracking` real loetletud tee jaoks käsku `sudo sbctl remove-file <path>`. Kui viga nimetab kerneli, installi see uuesti käsuga `sudo pacman -S linux-omarchy`. Kui see nimetab laaduri, käivita `sudo pacman -S systemd-boot-omarchy-signed`. Seejärel käivita `sudo omarchy boot rebuild`. Ära kasuta Omarchy failidel käsku `sbctl sign`. |
| Tehase lähtestamine või hetktõmmise taastamine keeldub töötamast | [Lülita Secure Boot välja](#turn-off-secure-boot) esmalt. |
