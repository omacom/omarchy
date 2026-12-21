# Turvalisus

Omarchy võtab turvalisust äärmiselt tõsiselt. See on mõeldud operatsioonisüsteemina, mida saad kasutada _päris töö_ tegemiseks _päris maailmas_, kus sülearvuti kaotamine ei saa viia turvahädaolukorrani. Karbist võttes, ilma et peaksid midagi seadistama:

- **Praegune Omarchy ISO krüpteerib sinu süsteemi ja failid.** See kasutab LUKS-i, standardset Linuxi ketta krüpteerimist. Sinu kettaparool kaitseb sinu faile, kui arvuti läheb kaduma või varastatakse. Vanemad installid võidi seadistada ilma krüpteerimiseta.
- **Tulemüür on sees.** Kogu sissetulev liiklus on blokeeritud, välja arvatud see vähese, mida koduvõrk vajab. Vaata [tulemüüri](#the-firewall).
- **Turvaparandused jõuavad kiiresti kohale.** Arch, distributsioon millele Omarchy on ehitatud, on jooksva väljalaskega distributsioon, nii et iga haavatavuse parandus on saadaval kohe, kui see on pakendatud. Käivita `omarchy update` ja see on sul olemas.
- **Sinu tarkvara pärineb lühikesest allikate loendist.** Vaata [kust sinu tarkvara pärineb](#where-your-software-comes-from).

Ülejäänud selles peatükis on see, mida saad muuta: sinu paroolid, millal masin neid küsib, kuidas masin edasi anda ja Secure Boot. Sõrmejälje ja FIDO2 sisselogimise kohta vaata [riistvaralist autentimist](38-hardware-authentication.md).

## Paroolide muutmine

Krüpteeritud installil on kaks parooli: üks avab draivi käivitamisel, teine on sisselogimiseks ja `sudo` jaoks. Seadistus teeb need samaks ja _Update > Password_ Omarchy menüüs (`Super + Space`) muudab mõlemat koos, nii et need jäävad samaks. See küsib praegust draivi parooli, seejärel uut, muudab draivi oma ja seab seejärel sinu sisselogimisparooli sellega vastavusse.

- Ilma draivi krüpteerimiseta masinal muudab see ainult sinu sisselogimisparooli.
- Kui muudatus katkeb, käivita _Update > Password_ uuesti. See küsib parooli, mis draivi nüüd avab, viib muudatuse lõpule ja seab sinu sisselogimisparooli selleks.
- Teise krüpteeritud draivi parooli muutmiseks käivita terminalis `omarchy drive password`.

## Paroolita sudo

Mõnikord tahad, et `sudo` lõpetaks küsimise, kõige sagedamini siis, kui AI agent teeb sinu eest pikka süsteemitööd. _Setup > Security > Passwordless Sudo_ küsib, kui kauaks juurdepääsu lubada: **15 minutit**, **1 Hour**, **1 Day** või **Permanently**. Punane hoiatusikoon ilmub ülemisel ribal teiste indikaatorite kõrvale, kuni juurdepääs on aktiivne. Klõpsa sellel või käivita käsk uuesti, et juurdepääs välja lülitada. Saad ka oma minutite arvu (1 kuni 1440) anda käsuga `omarchy security passwordless sudo 30` või kasutada käsku `omarchy security passwordless sudo permanent`.

Ajastatud juurdepääs aegub automaatselt, sealhulgas kohe pärast jätkamist peatamisest, mis ületas tähtaja. Arvuti taaskäivitamine lõpetab selle enneaegselt. Püsiv juurdepääs säilib taaskäivituste järel ja jääb lubatuks, kuni selle keelad.

Omarchy värskendus võib ajastatud juurdepääsu enneaegselt lõpetada. Ja kui käsk teatab autoriseerimis- või puhastusveast, lahenda see enne uuesti proovimist: viga ei tähenda, et paroolita juurdepääs on välja lülitatud.

Ole selle osas selge pilguga: kui see on sees, saab kõik, mis töötab sinu kasutajana, teha kõike root'ina, ilma et küsitaks. See on kogu mõte ja see on ka kogu risk.

## Paroolita sisselogimine

Mõni masin peab käivituma ilma, et keegi oleks kohal kettaparooli sisestamas: kaugmasin, koduserver või masin, mille oled andnud agendile. _Setup > Security > Passwordless Login_ paneb käivituskuvasse võtme, mis draivi avab, nii et masin käivitub otse sinu töölauale, **Next boot**, **Next 3 boots** või **Always** jaoks. Unerežiimist ärkamine lõpetab samuti sinu parooli küsimise. Käivita see uuesti, et see välja lülitada, mis eemaldab võtme kettalt.

Kui see on sees, ei kaitse krüpteerimine masinat enam selle eest, kes selle võtab: võti reisib sellega kaasa. Lülita see sisse ainult nii kauaks, kui seda vajad. (Selliste masinate järelevalveta installide kohta vaata [järelevalveta installid](06-unattended-installs.md).)

## SSH võtmed

Igal arvutil, millel on TPM, enamikku sülearvutitesse alates 2016. aastast sisseehitatud turvakiip, võib olla oma SSH võti, mis on seotud selle kiibiga. Midagi salajast ei kopeerita kunagi sinu arvutite vahel ja sülearvuti kaotamine tähendab ühe võtme eemaldamist. Käivita `omarchy security ssh key`, et näha selle arvuti avalikku võtit. Esimesel korral loob see ühe.

Võti töötab ilma paroolifraasi või viibata ja selle fail on igas teises masinas kasutu, nii et seda ei saa ära kopeerida ja mujal kasutada. Programm, mis töötab sinuna selles arvutis, saab seda selle töötamise ajal siiski kasutada. TPM võtmed on ECDSA, mitte Ed25519, mida nii GitHub kui ka OpenSSH aktsepteerivad.

TPM-ita arvuti, näiteks Apple Silicon Mac, ei saa Omarchy'lt võtit. Too oma, koos paroolifraasiga.

Võtme kasutamiseks sinu arvutite vahel logi sisse käsuga `gh auth login`, et SSH menüüs kuvataks Publish ja Revoke.

1. Vali igas arvutis _Setup > Security > SSH > Publish SSH Key to GitHub_ või käivita `omarchy security ssh publish`. See loob võtme, kui seda veel pole, kopeerib selle ja avab GitHubi lehe selle lisamiseks. Pane sellele pealkirjaks arvuti nimi, et saaksid neid eristada. See võimaldab sul ka SSH kaudu `git push` teha.
2. Arvutis, kuhu tahad sisse logida, vali _Setup > Security > SSH > Allow SSH Logins_ ja vali oma võtmete haaramine GitHubist.
3. Kui lisad või eemaldad arvuti, vali nendes, kuhu sisse logid, _Setup > Security > SSH > Sync SSH Keys from GitHub_ (või käivita `omarchy security ssh sync`). See lisab vahepeal avaldatud võtmed ja eemaldab need, mille oled GitHubist kustutanud. Käsitsi lisatud võtmeid ei puututa. Iga konto on kinnitatud selle GitHubi konto ID külge, nii et kui keegi teine peaks kunagi sinu kasutajanime üle võtma, keeldub sync, selle asemel et nende võtmeid sisse lasta. Pärast oma konto ümbernimetamist sünkrooni uus nimi.

Arvuti kasutusest eemaldamiseks või kaotatud arvuti juurdepääsu katkestamiseks vali _Setup > Security > SSH > Revoke SSH Key on GitHub_ (või käivita `omarchy security ssh revoke`). See avab GitHubi lehe sinu võtmetega ja näitab selle arvuti sõrmejälge, et saaksid õige kustutada, seejärel sünkrooni nagu 3. sammus. Kui kustutad oma GitHubi kontol viimase võtme, keeldub sync, selle asemel et sind välja lukustada, nii et eemalda selle `github:` rida käsitsi failist `~/.ssh/authorized_keys`.

Kui igal sünkroonitud konto võtmel on juba kohalikud SSH piirangud, salvestab sync selle GitHubi konto ID `# omarchy-ssh-sync` kommentaari failis `~/.ssh/authorized_keys`. Eemalda see kommentaar, et sünkroonimine lõpetada, säilitades samal ajal piiratud võtmed.

GitHub eemaldab võtmed, mida pole sellega aasta jooksul kasutatud. Arvuti, mis logib kunagi sisse ainult sinu teistesse arvutitesse, langeb sel viisil välja ja järgmine sünkroonimine eemaldab selle juurdepääsu.

## SSH agent

TPM-iga arvutis käitab Omarchy karbist võttes SSH agenti: TPM agenti, mis hoiab selle arvuti võtit. Teised võtmed, mille lisad käsuga `ssh-add`, lähevad edasi OpenSSH enda agenti selle taga, nii et üks agent teenindab mõlemat ja sa sisestad võtme paroolifraasi üks kord sisselogimise kohta.

Kui seadistasid varem vanema gcr agendi, jättis Omarchy selle rahule. Vali _Setup > Security > SSH > Switch SSH to TPM_, et üle minna, seejärel logi välja ja tagasi sisse. See loob selle arvuti võtme ja kui `~/.ssh/config` saadab ssh gcr-i, suunab see selle rea TPM agendile ja säilitab vana faili nimega `~/.ssh/config.bak`. Käivita `ssh-add path/to/private-key` pärast iga sisselogimist, et avada võti, mille gcr varem sinu võtmehoidjast avas.

Kui kasutad SSH jaoks 1Passwordi, saadab selle `IdentityAgent` rida failis `~/.ssh/config` ssh sellest arvuti võtmest mööda ja `omarchy security ssh key` ütleb seda. Eemalda see rida, et kasutada TPM võtit, või säilita mõlemad: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` näitab, kuidas lasta TPM agendil jõuda ka 1Passwordi võtmeteni.

## Tulemüür

Tulemüür on vaikimisi sees ja blokeerib kogu sissetuleva liikluse, mõne erandiga:

| Lubatud sisse | Miks |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) failide jagamine |
| Multicast DNS (port 5353) | Võimaldab printeritel ja teistel sinu võrgus olevatel seadmetel üksteist leida. See teatab seal ka sinu arvuti nime. |
| Ping, DHCP ja UPnP avastamine | UFW standardsed lubamised, sealhulgas aadressi saamine sinu ruuterilt |
| DNS päringud Docker konteineritelt | Aktsepteeritakse ainult Docker silla aadressil (172.17.0.1), arvuti enda resolveril, privaatsetest aadressivahemikest, mille Docker oma konteineritele annab |

Veel kaks asja on lukustatud, mis sinu ootuste kohaselt võiksid avatud olla:

- **SSH on välja lülitatud**, kuni selle lülitad sisse _Setup > Security > SSH > Allow SSH Logins_ kaudu, mis autoriseerib sinu SSH võtme, lülitab parooliga sisselogimised välja ja alles seejärel avab pordi 22 (kiirus on brute force vastu piiratud). _Stop SSH Logins_ samas menüüs lülitab selle uuesti välja.
- **Docker ei saa kogemata porti maailmale avada.** Omarchy kasutab [ufw-docker](https://github.com/chaifeng/ufw-docker) seadistust, et hoida sinu konteinerid eksponeerimata.

## Kust sinu tarkvara pärineb

Vaikimisi tugineb Omarchy ainult pakettidele Archi enda core/extra/multilib repositooriumidest (ARM masinatel Arch Linux ARM omadest) ja oma Omarchy Package Repository'st. Saad installida tarkvara AUR-ist, kuid baasinstall seda ei tee. Ainult mõni valikuline install, näiteks kolmanda osapoole brauserid, tõmbab AUR-ist.

Omarchy distributsiooni infrastruktuur (ISO-d, Omarchy paketid, Archi peegel) on majutatud Cloudflare'i CDN-is, selle DDoS kaitse taga, mis hoiab selle saadaval. Kõik on allkirjastatud, vaata [allkirjastamisvõtmeid](#signing-keys).

## Kasutatud masina edasiandmine

Kui annad oma masina kellelegi teisele üle, ei pea sa seda uuesti installima. Käivita Omarchy menüüs _Remove > Factory Reset_, sisesta kinnituseks `reset`, sisesta vajadusel draivi krüpteerimisparool ja taaskäivita.

See kustutab iga kasutajakonto ja kõik `/home`-s, viskab ära kõik paketid ja süsteemimuudatused, mille oled alates installimisest teinud, ja kustutab masina identiteedi: võrguühendused, hosti võtmed ja kõik. Mis tagasi üles tuleb, on esimesest käivitusest pärit seadistusviisard, mis on valmis selle uue omaniku jaoks oma nime ja parooli sisestamiseks, mis avab ka draivi, kui see on krüpteeritud.

Kolm asja, mida enne teada:

- See töötab, taastades baas [hetktõmmi](48-system-snapshots.md), mille installer teeb, nii et see on saadaval ainult Omarchy ISO-st installitud masinatel.
- Tehase lähtestamine ei ole turvaline kustutamine. Krüpteerimata draivil kustutab see sinu failid ja krüpteeritud draivil muudab see parooli ilma seal olnut uuesti krüpteerimata. Kui andmed olid tundlikud, kasuta enne uuesti installimist ja masina üleandmist draivi tootja turvalise kustutamise protseduuri.
- Kui lülitasid Secure Boot sisse, [lülita see välja](#turn-off-secure-boot) enne lähtestamist. Masin, mis viidi Secure Boot jaoks systemd-bootile, läheb tagasi oma algsele bootloaderile, nii et selle järgmine omanik seadistab Secure Boot algusest peale.

## Allkirjastamisvõtmed

Iga Omarchy ISO ja pakett on allkirjastatud, nii et saad kontrollida, et see, mille alla laadisid, on see, mille Omarchy avaldas. Kõigi ISO allkirjade ja Omarchy repo pakettide avalik võti on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kontrolli openpgp.org-s](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakett `omarchy/omarchy-keyring` sisaldab seda samuti ja selle kaudu jõuab iga tulevane võtmemuudatus sinu masinani.

Mistahes ISO väljalaske allkirja leiad, lisades selle URL-ile `.sig`, näiteks `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` või `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Hiina väljaande ISO-d algavad selle asemel `omarchy-cn`-ga, näiteks `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot paneb sinu arvuti kontrollima, et bootloader (väike programm, mis käivitab Omarchy) ja kernel on allkirjastatud, enne kui ta need käivitab, nii et ükski rikutud asi ei saa käivitamisel laadida. Igapäevaseks kasutamiseks sa seda ei vaja, kuid mõni mäng vajab, näiteks [Fortnite](23-gaming.md#fortnite).

See töötab enamikul Intel ja AMD PC-del ja UEFI ARM64 masinatel, millel on TPM 2.0, ARM SMMU ja allkirjastatud ARM64 kernel (`linux-omarchy-efi-signed`, näiteks toetatud Snapdragon sülearvutid). See pole saadaval Macidel, Raspberry Pi-l, Steam Deckil, HP ZBook Ultra G3a 16-l või ARM masinatel, millel pole TPM 2.0 või UEFI Secure Boot võtmehaldust. ZBook vajab unerežiimi ümbersõitu, mis on Secure Bootiga vastuolus.

Lihtsaim viis selle seadistamiseks on _Setup > Security > Secure Boot_ Omarchy menüüs (`Super + Space`), mis juhendab sind läbi seadistuse ja avaneb pärast iga taaskäivitust uuesti. Kui seda menüüüksust seal pole, pole Secure Boot sellel installil saadaval. Allolevad sammud on sama asi käsitsi tehtuna. MSI plaatidel kontrolli ka püsivara eelseadistust sammus 4 jaotises [Secure Boot sisselülitamine](#turn-on-secure-boot).

Mitmed sammud toimuvad sinu UEFI seadetes, püsivara seadistusekraanil, mida varem nimetati BIOS-iks. `systemctl reboot --firmware-setup` taaskäivitab otse sinna.

### Enne alustamist

Tea, millest loobud:

- Talveuni ei tööta, kui Secure Boot on sees.
- Mõnda vanemat hetktõmmi ei saa taastada.

Seejärel kontrolli igaühte neist:

- **Windows koos BitLockeriga?** [Peata BitLocker](#windows-and-bitlocker) enne, kui muudad midagi oma UEFI seadetes.
- **Ajakohane?** Käivita `omarchy update` ja taaskäivita, kui see palub.
- **TPM 2.0 ja IOMMU sees?** Lülita oma UEFI seadetes sisse **TPM 2.0**, sinu arvutis olev turvakiip (sageli nimetatud Intel PTT või AMD fTPM), ja **IOMMU**, mis piirab, milleni seadmed mälus jõuda saavad (Intel VT-d või AMD-Vi).
- **Kas saad Secure Boot võtmed tühjendada?** Sinu UEFI seaded peavad seda lubama. Mõni sülearvuti, näiteks paljud Razer Blade'id, ei luba ja ei saa Secure Booti veel kasutada.
- **Ikka Limine'il koos MBR kettaga?** Enne, kui Omarchy saab Secure Boot jaoks systemd-bootile üle minna, peab ketas, millel on sinu EFI süsteemipartitsioon, kasutama GPT-d. Üleminek peatub enne muudatuste tegemist, kui see leiab MBR-i (`dos`).
- **Milline bootloader?** Käivita `omarchy boot backend`. Kui see ütleb `limine`, pead kasutama menüüd allolevate sammude asemel, sest see viib sinu arvuti esmalt systemd-bootile, bootloaderile, mida Secure Boot vajab. See võtab kaks taaskäivitust ja seda ei saa tagasi pöörata. Üleminek kustutab sinu vanemad hetktõmmid ja Windows võib käivitusmenüüst ära kukkuda, nii et veendu, et sinu arvuti enda käivitusmenüü saab Windowsi käivitada, enne kui alustad.

### Secure Boot sisselülitamine

1. Kontrolli, kas sinu arvuti on valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kui see ei prindi midagi, oled valmis. Kui see teatab probleemist, paranda see (vaata [Veaotsing](#troubleshooting)) ja käivita kontroll uuesti.

2. Kui oled juba Omarchy Secure Boot seadistanud ja selle võtmed säilitanud või haldad oma võtmeid `sbctl`-iga, liigu 3. sammu juurde. Kui tugined teistele kohandatud Secure Boot võtmetele, peatu siin ja kontrolli nendega, kes neid võtmeid haldavad. Nende tühjendamine võib takistada teise operatsioonisüsteemi käivitumist. Vastasel korral taaskäivita oma UEFI seadetesse käsuga `systemctl reboot --firmware-setup`, tühjenda kõik Secure Boot võtmed, nagu allolevas tabelis näidatud, seejärel salvesta ja välju.

3. Tagasi Omarchy's registreeri Secure Boot võtmed:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 puhul taaskäivita otse UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja sea **Secure Boot** enne Omarchy käivitamist **Enabled** peale. Esimesel käivitamisel kohe pärast **Clear All Secure Boot Keys** toimingut võib HP püsivara äsja registreeritud võtmed ühe korra kustutada (isegi otse UEFI-sse sisenemisel); kui UEFI näitab endiselt **Platform Key: Not Enrolled**, välju salvestamata, registreeri veel üks kord ja seejärel luba UEFI-s **Secure Boot**. Teistel mudelitel taaskäivita tavapäraselt.

4. Enamik arvuteid lülitab Secure Boot pärast seda ise sisse. Kui sinu oma ei tee seda, lülita see oma UEFI seadetes sisse. ASUS plaatidel sea ka **OS Type** väärtuseks **Windows UEFI Mode**.

   MSI plaatidel, kui sinu UEFI seadetes on valik **Secure Boot Preset**, veendu, et see oleks seatud väärtusele **Maximum Security**, isegi kui Secure Boot lülitus automaatselt sisse. Tee seda enne BitLockeri jätkamist, kui selle peatasid. Eelseadistus **Hardware/OS Compatibility** võib lubada käivituskomponente, mis allkirjakontrollis läbi ei lähe.

5. Kontrolli, et see töötab. Iga rida peaks ütlema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kui peatasid BitLockeri, käivita Windows ja [lülita see tagasi sisse](#windows-and-bitlocker).

### Secure Boot võtmete tühjendamine

Vali valik, mis tühjendab **kõik** võtmed. Ära vali **Restore Factory Keys**, **Reset All Keys** või **Reset BIOS Defaults**. Menüüde nimed erinevad mudelite vahel, nii et kontrolli oma arvuti juhendit, kui seda ei leia.

| Bränd | Kust seda leida |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: luba **Custom Mode**, seejärel **Delete All Keys**. Jäta Custom Mode sisse. InsydeH2O _Security_ menüüga mudelitel (näiteks XPS 13 DX13260) sea **Secure Boot** väärtuseks **Enabled**, **Select Secure Mode** väärtuseks **Audit Mode**, seejärel jaotises _Expert Key Management_ luba **Custom Mode** ja sea **Delete all Keys** väärtuseks **YES**; aktsepteeri taaskäivitamisel näidatud kinnituskood. Vaata [Veaotsing](#troubleshooting). Kui ekraan jääb pärast seda käivitamisel mustaks graafikakaardiga lauaarvutil, ühenda monitor selle asemel emaplaadiga. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Mõnel mudelil ei tühjenda **Reset to Setup Mode** neid kõiki. |
| **ASUS** | _Boot > Secure Boot_: sea **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sea **Secure Boot Mode** väärtuseks **Custom**, lülita välja **Provision Factory Default Keys**, seejärel _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sea **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Reset to Setup Mode_. Vasta eitavalt, kui see pakub **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sea **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (või OmniBookil _Boot Options_): **Clear All Secure Boot Keys**, seejärel kinnita taaskäivitamisel. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jäta **Enforce Secure Boot** sisse. |

### Windows ja BitLocker

BitLocker on Windowsi ketta krüpteerimine ja see võib nõuda oma taastevõtit, kui käivitusseadistus muutub. Nii et kui kasutad ka Windowsi koos BitLockeriga, peata see Secure Booti seadistamise ajal. (Peatamisest piisab siin. Omarchy installimine Windowsi kõrvale on erinev: selleks peab BitLocker olema [täielikult välja lülitatud](04-dual-boot-install.md#bitlocker).)

Esmalt salvesta oma 48-kohaline taastevõti kuhugi mujale kui sellesse arvutisse. Seejärel, enne UEFI seadete muutmist, ava Windowsis administraatorina terminal ja käivita:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kui oled valmis BitLockerit tagasi sisse lülitama, käivita Windows oma arvuti enda käivitusmenüüst ja käivita see administraatori terminalis.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot väljalülitamine

1. Kui kasutad Windowsi koos BitLockeriga, [peata see](#windows-and-bitlocker) esmalt.
2. Taaskäivita oma UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja sea **Secure Boot** väärtuseks **Disabled**.
3. Tagasi Omarchy's käivita:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kui peatasid BitLockeri, käivita Windows ja [lülita see tagasi sisse](#windows-and-bitlocker).

### Veaotsing

| Probleem | Lahendus |
|---|---|
| Kontroll mainib DKMS mooduleid | DKMS moodulid on draiverid, mille sinu arvuti ise ehitas, ja Secure Boot ei saa neid laadida. Eemalda `-dkms` pakett, mille see nimetab, ja selle järelejäänud kaust kataloogis `/var/lib/dkms` või asenda see Omarchy allkirjastatud versiooniga, näiteks `linux-omarchy-nvidia-open` paketi `nvidia-open-dkms` asemel. Xboxi kontrollerite jaoks käivita `omarchy install gaming xbox-controllers`. Allkirjastatud draiverid vajavad, et `linux-omarchy` oleks sinu ainus kernel ja et seda ei hoitaks värskendustest tagasi. |
| TPM 2.0 puudub | Lülita oma UEFI seadetes sisse **TPM 2.0** (Intel PTT või AMD fTPM). Kui on PCR panga seade, vali **SHA-256**. |
| IOMMU pole saadaval | Lülita oma UEFI seadetes sisse **Intel VT-d** või **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Käivita `sudo omarchy boot rebuild` ja taaskäivita. |
| `immutable` võtme viga registreerimisel | Sinu püsivara võis tühjendada ainult ühe võtme. Kui seadistad uute võtmetega, kasuta valikut, mis tühjendab **kõik** Secure Boot võtmed. |
| Seadistus palub pidevalt võtmed tühjendada või UEFI pakub ainult **Audit Mode** | Mõjutatud Delli püsivaral tühjenda kõik Secure Boot võtmed ja vali UEFI-s **Audit Mode**. XPS 13 DX13260 InsydeH2O püsivaral (_Security_ vahekaart) sea **Secure Boot** väärtuseks **Enabled**, **Select Secure Mode** väärtuseks **Audit Mode**, seejärel jaotises _Expert Key Management_ sea **Custom Mode** väärtuseks **Enabled** ja **Delete all Keys** väärtuseks **YES** ning aktsepteeri taaskäivitamisel näidatud kinnituskood. Secure Boot jõustamine jääb välja, kuni püsivara on Audit Mode'is. Käivita Omarchy ja ava _Setup > Security > Secure Boot_. Vali **Re-enroll Secure Boot keys**, kui seda pakutakse, seejärel kinnita **Enable Secure Boot now?** ja järgi viisardi taaskäivitamisjuhiseid. |
| `SecureBoot=0` pärast taaskäivitamist | Lülita oma UEFI seadetes sisse **Secure Boot**. ASUS plaatidel sea ka **OS Type** väärtuseks **Windows UEFI Mode**. |
| `extra signature` viga | Teine tööriist, näiteks `sbctl sign`, allkirjastas Omarchy käivitusfailid uuesti. Käivita `sudo omarchy boot secure status` ja kasuta `sudo sbctl remove-file <path>` iga tee jaoks, mis on loetletud `sbctl tracking` real. Kui viga nimetab kernelit, installi see uuesti käsuga `sudo pacman -S linux-omarchy`. Kui see nimetab loaderit, käivita `sudo pacman -S systemd-boot-omarchy-signed`. Seejärel käivita `sudo omarchy boot rebuild`. Ära kasuta Omarchy failidel `sbctl sign` käsku. |
| Tehase lähtestamine või hetktõmmi taastamine keeldub töötamast | [Lülita Secure Boot välja](#turn-off-secure-boot) esmalt. |
