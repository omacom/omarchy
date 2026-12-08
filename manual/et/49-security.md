# Turvalisus

Omarchy suhtub turvalisusse äärmiselt tõsiselt. See on mõeldud operatsioonisüsteemiks, millega saad teha _päris tööd_ _päris maailmas_, kus sülearvuti kaotamine ei saa viia turvalisuse hädaolukorrani. Karbist võttes, ilma et peaksid midagi seadistama:

- **Praegune Omarchy ISO krüpteerib sinu süsteemi ja failid.** See kasutab LUKS-i, standardset Linuxi kettakrüpteerimist. Sinu kettaparool kaitseb sinu faile, kui sinu arvuti läheb kaduma või varastatakse. Vanemad installid võidi seadistada ilma krüpteerimiseta.
- **Tulemüür on sisse lülitatud.** Kogu sissetulev liiklus on blokeeritud, välja arvatud see vähesem, mida koduvõrk vajab. Vaata [tulemüüri](#the-firewall).
- **Turvaparandused jõuavad kiiresti.** Arch, distributsioon, millele Omarchy on ehitatud, on jooksva väljalaskega distributsioon, nii et iga haavatavuse parandus on saadaval kohe, kui see on pakendatud. Käivita `omarchy update` ja sul on see olemas.
- **Sinu tarkvara pärineb lühikesest allikate loendist.** Vaata [kust sinu tarkvara pärineb](#where-your-software-comes-from).

Selle peatüki ülejäänud osa räägib sellest, mida saad muuta: sinu paroolid, millal masin neid küsib, kuidas masinat edasi anda ja Secure Boot. Sõrmejälje ja FIDO2-ga sisselogimise kohta vaata [riistvaralist autentimist](38-hardware-authentication.md).

## Paroolide muutmine

Krüpteeritud installil on kaks parooli: üks avab draivi alglaadimisel, teine on sisselogimiseks ja `sudo` jaoks. Seadistus teeb need samaks ja Omarchy menüüs (`Super + Space`) valik _Update > Password_ muudab mõlemat koos, nii et need jäävad samaks. See küsib praegust draivi parooli, seejärel uut, muudab draivi oma ja seab seejärel sinu sisselogimisparooli sellega vastavaks.

- Ilma draivi krüpteerimiseta masinal muudab see ainult sinu sisselogimisparooli.
- Kui muutmine katkeb, käivita _Update > Password_ uuesti. See küsib parooli, mis draivi praegu avab, viib muudatuse lõpule ja seab sinu sisselogimisparooli selleks.
- Teise krüpteeritud draivi parooli muutmiseks käivita terminalis `omarchy drive password`.

## Paroolivaba sudo

Mõnikord tahad, et `sudo` lõpetaks küsimise, kõige sagedamini siis, kui AI agent teeb sinu eest pikka süsteemitööd. _Setup > Security > Passwordless Sudo_ küsib, kui kauaks juurdepääsu lubada: **15 minutit**, **1 tund**, **1 päev** või **püsivalt**. Punane hoiatusikoon ilmub ülaribal teiste indikaatorite kõrvale, kuni juurdepääs on aktiivne. Selle väljalülitamiseks klõpsa sellel või käivita käsk uuesti. Võid ka oma minutite arvu (1 kuni 1440) edasi anda käsuga `omarchy security passwordless sudo 30` või kasutada käsku `omarchy security passwordless sudo permanent`.

Ajastatud juurdepääs aegub automaatselt, sealhulgas kohe pärast peatatud olekust jätkamist, mis ületas tähtaja. Arvuti taaskäivitamine lõpetab selle enneaegselt. Püsiv juurdepääs säilib taaskäivituste järel ja püsib lubatuna, kuni selle keelad.

Omarchy värskendus võib ajastatud juurdepääsu enneaegselt lõpetada. Ja kui käsk teatab autoriseerimis- või puhastusveast, lahenda see enne uuesti proovimist: viga ei tähenda, et paroolivaba juurdepääs oleks välja lülitatud.

Ole selles osas selgepilguline: kuni see on sisse lülitatud, saab kõik, mis töötab sinu kasutajana, teha kõike juurkasutajana, ilma et küsitaks. See ongi kogu mõte ja see on ka kogu risk.

## Paroolivaba sisselogimine

Mõned masinad peavad käivituma nii, et keegi ei oleks kohal kettaparooli sisestamas: kaugmasin, koduserver või masin, mille oled andnud agendi kätte. _Setup > Security > Passwordless Login_ paneb alglaadimispilti võtme, mis draivi avab, nii et masin käivitub otse sinu töölauale, **järgmiseks alglaadimiseks**, **järgmiseks 3 alglaadimiseks** või **alati**. Unerežiimist ärkamine lõpetab samuti sinu parooli küsimise. Selle väljalülitamiseks käivita see uuesti, mis eemaldab võtme kettalt.

Kuni see on sisse lülitatud, ei kaitse krüpteerimine masinat enam selle eest, kes selle ära võtab: võti liigub sellega kaasa. Lülita see sisse ainult nii kauaks, kui vajad. (Selliste masinate käed-vabade installide kohta vaata [järelevalveta installid](06-unattended-installs.md).)

## SSH agent

Kui sinu SSH-võtmel on paroolifraas, küsitakse seda iga kord, kui teed `ssh` või `git push`. SSH-agent hoiab avatud võtit sinu eest, nii et sisestad paroolifraasi üks kord. Omarchy ei käivita seda karbist võttes, kuid selle sisselülitamine on üks samm:

1. Vali Omarchy menüüs _Setup > Security > SSH Agent_.
2. Logi välja ja uuesti sisse, nii et iga rakendus teaks sellest.

Esimesel korral, kui kasutad paroolifraasiga võtit, küsib dialoog seda, koos võimalusega jätta see oma võtmehoidjasse meelde, et sinult uuesti ei küsitaks.

Selle väljalülitamiseks vali _Remove > Services > SSH Agent_ ja logi välja ja uuesti sisse.

Kui kasutad oma SSH-võtmete jaoks 1Passwordi, ei vaja sa seda. 1Passwordil on oma agent.

## Tulemüür

Tulemüür on vaikimisi sisse lülitatud ja blokeerib kogu sissetuleva liikluse, mõne erandiga:

| Lubatud sissetulev | Miks |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) failide jagamine |
| Multicast DNS (port 5353) | Võimaldab printeritel ja teistel sinu võrgu seadmetel üksteist leida. See kuulutab seal välja ka sinu arvuti nime. |
| Ping, DHCP ja UPnP avastamine | UFW standardlubamised, sealhulgas ruuterilt aadressi saamine |
| Docker konteinerite DNS-päringud | Võetakse vastu ainult Docker silla-aadressil (172.17.0.1), arvuti enda lahendajal, privaatsetest aadressivahemikest, mille Docker oma konteineritele annab |

Veel kaks asja on lukus, mis võiksid sinu arvates avatud olla:

- **SSH on välja lülitatud**, kuni lülitad selle sisse valiku _Setup > Security > SSHD_ kaudu, mis autoriseerib sinu SSH-võtme, lülitab parooliga sisselogimised välja ja alles seejärel avab pordi 22 (jõurünnete vastu määrapiiranguga).
- **Docker ei saa kogemata porti maailmale avada.** Omarchy kasutab [ufw-docker](https://github.com/chaifeng/ufw-docker) seadistust, et hoida sinu konteinerid paljastamata.

## Kust sinu tarkvara pärineb

Vaikimisi tugineb Omarchy ainult pakettidele Arch enda core/extra/multilib repositooriumidest (ARM masinatel Arch Linux ARM omadest) ja omaenda Omarchy Package Repository. Võid installida tarkvara AUR-ist, kuid baasinstall seda ei tee. Ainult mõned valikulised installid, nagu kolmandate osapoolte brauserid, tõmbavad AUR-ist.

Omarchy levitaristu (ISO-d, Omarchy paketid, Arch peegel) majutatakse Cloudflare CDN-il, selle DDoS-kaitse taga, mis hoiab selle kättesaadavana. Kõik on allkirjastatud, vaata [allkirjavõtmed](#signing-keys).

## Juba kasutatud masina edasiandmine

Kui annad oma masina kellelegi teisele üle, ei pea sa seda uuesti installima. Käivita Omarchy menüüs _Remove > Factory Reset_, sisesta kinnituseks `reset`, sisesta vajadusel draivi krüpteerimisparool ja taaskäivita.

See pühib iga kasutajakonto ja kõik `/home`-is oleva, viskab ära kõik paketid ja süsteemimuudatused, mida oled pärast installimist teinud, ja kustutab masina identiteedi: võrguühendused, hostivõtmed ja kõik. Mis tagasi üles tuleb, on esimesel alglaadimisel olnud seadistusviisard, valmis selle uue omaniku jaoks sisestama oma nime ja parooli, mis avab ka draivi, kui see on krüpteeritud.

Kolm asja, mida enne teada:

- See toimib nii, et taastab baas-[hetktõmmise](48-system-snapshots.md), mille installer võtab, nii et see on saadaval ainult Omarchy ISO-lt installitud masinatel.
- Tehase lähtestamine ei ole turvaline kustutamine. Krüpteerimata draivil kustutab see sinu failid ja krüpteeritud draivil muudab parooli, ilma seal olnut uuesti krüpteerimata. Kui andmed olid tundlikud, kasuta enne uuesti installimist ja masina üleandmist draivi tootja turvalise kustutamise protseduuri.
- Kui lülitasid Secure Booti sisse, [lülita see välja](#turn-off-secure-boot) enne lähtestamist. Masin, mis viidi Secure Booti jaoks systemd-bootile, läheb tagasi oma algsele alglaadurile, nii et selle järgmine omanik seadistab Secure Booti algusest peale.

## Allkirjavõtmed

Iga Omarchy ISO ja pakett on allkirjastatud, nii et saad kontrollida, et allalaaditu on see, mida Omarchy avaldas. Kõigi ISO allkirjade ja Omarchy repo pakettide avalik võti on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kontrolli openpgp.org-s](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakett `omarchy/omarchy-keyring` sisaldab seda samuti ja on viis, kuidas iga tulevane võtmevahetus sinu masinasse jõuab.

Iga ISO väljalaske allkirja leiad, kui lisad selle URL-ile `.sig`, nagu `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` või `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Hiina väljaande ISO-d algavad selle asemel `omarchy-cn`-ga, nagu `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot paneb sinu arvuti enne nende käivitamist kontrollima, et alglaadur (väike programm, mis Omarchy käivitab) ja kernel on allkirjastatud, nii et alglaadimisel ei saaks laadida midagi muudetut. Sa ei vaja seda igapäevakasutuseks, kuid mõned mängud vajavad, nagu [Fortnite](23-gaming.md#fortnite).

See töötab enamikul Intel ja AMD arvutitel ning UEFI ARM64 masinatel, millel on TPM 2.0, ARM SMMU ja allkirjastatud ARM64 kernel (`linux-omarchy-efi-signed`, näiteks toetatud Snapdragon sülearvutid). See ei ole saadaval Macidel, Raspberry Pi-l, Steam Deckil, HP ZBook Ultra G3a 16-l ega ARM masinatel ilma TPM 2.0 või UEFI Secure Boot võtmehalduseta. ZBook vajab uneprobleemi ajutist lahendust, mis on Secure Bootiga vastuolus.

Kõige lihtsam viis selle seadistamiseks on Omarchy menüüs (`Super + Space`) _Setup > Security > Secure Boot_, mis juhatab sind läbi kõigi allolevate sammude ja avaneb pärast iga taaskäivitamist uuesti. Kui seda menüüüksust seal ei ole, ei ole Secure Boot sellel installil saadaval. Allolevad sammud on sama asi käsitsi tehtuna.

Mitu sammu toimub sinu UEFI seadetes, püsivara seadistuskuval, mida varem nimetati BIOS-iks. `systemctl reboot --firmware-setup` taaskäivitab otse sinna.

### Enne alustamist

Tea, millest loobud:

- Hibernatsioon ei tööta, kuni Secure Boot on sisse lülitatud.
- Mõnda vanemat hetktõmmist ei saa taastada.

Seejärel kontrolli igaühte neist:

- **Windows BitLockeriga?** [Peata BitLocker](#windows-and-bitlocker) enne, kui muudad midagi oma UEFI seadetes.
- **Ajakohane?** Käivita `omarchy update` ja taaskäivita, kui see palub.
- **TPM 2.0 ja IOMMU sisse lülitatud?** Lülita oma UEFI seadetes sisse **TPM 2.0**, sinu arvuti turvakiip (sageli nimetatud Intel PTT või AMD fTPM) ja **IOMMU**, mis piirab, milleni seadmed mälus jõuda saavad (Intel VT-d või AMD-Vi).
- **Kas saad Secure Boot võtmeid kustutada?** Sinu UEFI seaded peavad seda lubama. Mõned sülearvutid, nagu paljud Razer Blade'id, ei luba ja ei saa Secure Booti veel kasutada.
- **Ikka Limine'il MBR kettaga?** Enne, kui Omarchy saab Secure Booti jaoks systemd-bootile üle minna, peab ketas, mis hoiab sinu EFI süsteemipartitsiooni, kasutama GPT-d. Üleminek peatub enne muudatuste tegemist, kui leiab MBR-i (`dos`).
- **Milline alglaadur?** Käivita `omarchy boot backend`. Kui see ütleb `limine`, pead kasutama menüüd allolevate sammude asemel, sest see viib kõigepealt sinu arvuti systemd-bootile, alglaadurile, mida Secure Boot vajab. See võtab kaks taaskäivitamist ja seda ei saa tagasi võtta. Üleminek kustutab sinu vanemad hetktõmmised ja Windows võib alglaadimismenüüst ära kaduda, nii et veendu enne alustamist, et sinu arvuti enda alglaadimismenüü saab Windowsi käivitada.

### Secure Booti sisselülitamine

1. Kontrolli, kas sinu arvuti on valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kui see ei prindi midagi, oled valmis. Kui see teatab probleemist, paranda see (vaata [Veaotsing](#troubleshooting)) ja käivita kontroll uuesti.

2. Kui oled juba Omarchy Secure Booti seadistanud ja selle võtmed alles hoidnud või haldad oma võtmeid `sbctl`-ga, liigu edasi 3. sammu juurde. Kui toetud teistele kohandatud Secure Boot võtmetele, peatu siin ja kontrolli koos sellega, kes neid võtmeid haldab. Nende kustutamine võib takistada teise operatsioonisüsteemi käivitumist. Vastasel juhul taaskäivita oma UEFI seadetesse käsuga `systemctl reboot --firmware-setup`, kustuta kõik Secure Boot võtmed, nagu allolevas tabelis näidatud, seejärel salvesta ja välju.

3. Tagasi Omarchys registreeri Secure Boot võtmed:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 puhul taaskäivita otse UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja sea **Secure Boot** väärtuseks **Enabled** enne Omarchy käivitamist. Esimesel alglaadimisel kohe pärast **Clear All Secure Boot Keys** toimingut võib HP püsivara äsja registreeritud võtmed üks kord pühkida (isegi otse UEFI-sse sisenedes); kui UEFI näitab endiselt **Platform Key: Not Enrolled**, välju salvestamata, registreeri veel kord ja seejärel luba UEFI-s **Secure Boot**. Teistel mudelitel taaskäivita tavapäraselt.

4. Enamik arvuteid lülitab Secure Booti pärast seda ise sisse. Kui sinu oma seda ei tee, lülita see oma UEFI seadetes sisse. ASUS plaatidel sea ka **OS Type** väärtuseks **Windows UEFI Mode**.

5. Kontrolli, et see töötab. Iga rida peaks ütlema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kui peatasid BitLockeri, käivita Windows ja [lülita see tagasi sisse](#windows-and-bitlocker).

### Secure Boot võtmete kustutamine

Vali valik, mis kustutab **kõik** võtmed. Ära vali **Restore Factory Keys**, **Reset All Keys** ega **Reset BIOS Defaults**. Menüünimed erinevad mudelite vahel, nii et kontrolli oma arvuti juhendit, kui sa seda ei leia.

| Bränd | Kust seda leida |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: luba **Custom Mode**, seejärel **Delete All Keys**. Jäta Custom Mode sisse. Kui ekraan jääb pärast seda käivitamisel mustaks lauaarvutil graafikakaardiga, ühenda monitor selle asemel emaplaadi külge. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Mõnel mudelil **Reset to Setup Mode** ei kustuta neid kõiki. |
| **ASUS** | _Boot > Secure Boot_: sea **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sea **Secure Boot Mode** väärtuseks **Custom**, lülita välja **Provision Factory Default Keys**, seejärel _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sea **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Reset to Setup Mode_. Vasta eitavalt, kui see pakub **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sea **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (või _Boot Options_ OmniBookil): **Clear All Secure Boot Keys**, seejärel kinnita taaskäivitamisel. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jäta **Enforce Secure Boot** sisse. |

### Windows ja BitLocker

BitLocker on Windowsi kettakrüpteerimine ja see võib nõuda oma taastevõtit, kui alglaadimise seadistus muutub. Nii et kui kasutad ka Windowsi BitLockeriga, peata see Secure Booti seadistamise ajaks. (Peatamisest piisab siin. Omarchy installimine Windowsi kõrvale on erinev: selleks peab BitLocker olema [täielikult välja lülitatud](04-dual-boot-install.md#bitlocker).)

Esmalt salvesta oma 48-kohaline taastevõti kuhugi mujale kui sellesse arvutisse. Seejärel, enne UEFI seadete muutmist, ava Windowsis administraatorina terminal ja käivita:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kui oled valmis BitLockerit tagasi sisse lülitama, käivita Windows oma arvuti enda alglaadimismenüüst ja käivita see administraatori terminalis.

```powershell
manage-bde -protectors -enable C:
```

### Secure Booti väljalülitamine

1. Kui kasutad Windowsi BitLockeriga, [peata see](#windows-and-bitlocker) esmalt.
2. Taaskäivita UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja sea **Secure Boot** väärtuseks **Disabled**.
3. Tagasi Omarchys käivita:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kui peatasid BitLockeri, käivita Windows ja [lülita see tagasi sisse](#windows-and-bitlocker).

### Veaotsing

| Probleem | Lahendus |
|---|---|
| Kontroll mainib DKMS mooduleid | DKMS moodulid on draiverid, mille sinu arvuti ise ehitas, ja Secure Boot ei saa neid laadida. Eemalda `-dkms` pakett, mille see nimetab, ja selle järelejäänud kaust `/var/lib/dkms`-is või asenda see Omarchy allkirjastatud versiooniga, näiteks `linux-omarchy-nvidia-open` paketi `nvidia-open-dkms` jaoks. Xboxi kontrollerite jaoks käivita `omarchy install gaming xbox-controllers`. Allkirjastatud draiverid vajavad, et `linux-omarchy` oleks sinu ainus kernel ja et seda ei hoitaks värskendustest tagasi. |
| TPM 2.0 puudub | Lülita oma UEFI seadetes sisse **TPM 2.0** (Intel PTT või AMD fTPM). Kui on PCR panga seade, vali **SHA-256**. |
| IOMMU ei ole saadaval | Lülita UEFI seadetes sisse **Intel VT-d** või **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Käivita `sudo omarchy boot rebuild` ja taaskäivita. |
| `immutable` võtmeviga registreerimise ajal | Sinu püsivara võis kustutada ainult ühe võtme. Kui seadistad uute võtmetega, kasuta valikut, mis kustutab **kõik** Secure Boot võtmed. |
| `SecureBoot=0` pärast taaskäivitamist | Lülita UEFI seadetes sisse **Secure Boot**. ASUS plaatidel sea ka **OS Type** väärtuseks **Windows UEFI Mode**. |
| `extra signature` viga | Teine tööriist, näiteks `sbctl sign`, allkirjastas Omarchy alglaadimisfailid uuesti. Käivita `sudo omarchy boot secure status` ja kasuta `sudo sbctl remove-file <path>` iga tee jaoks, mis on loetletud `sbctl tracking` real. Kui viga nimetab kernelit, installi see uuesti käsuga `sudo pacman -S linux-omarchy`. Kui see nimetab laadurit, käivita `sudo pacman -S systemd-boot-omarchy-signed`. Seejärel käivita `sudo omarchy boot rebuild`. Ära kasuta Omarchy failidel `sbctl sign`-i. |
| Tehase lähtestamine või hetktõmmise taastamine keeldub käivitumast | [Lülita Secure Boot välja](#turn-off-secure-boot) esmalt. |
