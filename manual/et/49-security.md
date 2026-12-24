# Turvalisus

Omarchy suhtub turvalisusse äärmiselt tõsiselt. See on mõeldud operatsioonisüsteemina, mida saad kasutada _päris töö_ tegemiseks _päris maailmas_, kus sülearvuti kaotamine ei saa viia turvalisuse hädaolukorrani. Karbist võttes, ilma et peaksid midagi seadistama:

- **Praegune Omarchy ISO krüpteerib sinu süsteemi ja failid.** See kasutab LUKS-i, standardset Linuxi kettakrüpteerimist. Sinu ketta parool kaitseb sinu faile, kui arvuti kaob või varastatakse. Vanemad installid võidi seadistada ilma krüpteerimiseta.
- **Tulemüür on sees.** Kogu sissetulev liiklus on blokeeritud, välja arvatud see vähesed, mida koduvõrk vajab. Vaata [tulemüüri](#the-firewall).
- **Turvaparandused jõuavad kiiresti.** Arch, distributsioon, millele Omarchy on ehitatud, on veerev distributsioon, nii et iga haavatavuse parandus on saadaval kohe, kui see on pakendatud. Käivita `omarchy update` ja see on sul olemas.
- **Sinu tarkvara pärineb lühikesest allikate loendist.** Vaata [kust sinu tarkvara pärineb](#where-your-software-comes-from).

Selle peatüki ülejäänud osa käsitleb seda, mida saad muuta: sinu paroole, millal masin neid küsib, kuidas masin edasi anda ja Secure Boot. Sõrmejälje ja FIDO2 sisselogimise kohta vaata [riistvara autentimist](38-hardware-authentication.md).

## Paroolide muutmine

Krüpteeritud installil on kaks parooli: üks avab draivi käivitamisel, teine on sisselogimiseks ja `sudo` jaoks. Seadistus teeb need samaks ja _Update > Password_ Omarchy menüüs (`Super + Space`) muudab mõlemat koos, nii et need jäävad samaks. See küsib praegust draivi parooli, siis uut, muudab draivi oma ja määrab seejärel sinu sisselogimisparooli sellega ühtima.

- Ilma draivi krüpteerimiseta masinal muudab see ainult sinu sisselogimisparooli.
- Kui muudatus katkeb, käivita _Update > Password_ uuesti. See küsib parooli, mis draivi nüüd avab, viib muudatuse lõpule ja määrab sinu sisselogimisparooli selleks.
- Teise krüpteeritud draivi parooli muutmiseks käivita terminalis `omarchy drive password`.

## Paroolita sudo

Mõnikord soovid, et `sudo` lõpetaks küsimise, kõige sagedamini siis, kui AI agent teeb sinu eest pikka süsteemitööd. _Setup > Security > Passwordless Sudo_ lülitab selle sisse ja see jääb sisse, ka pärast taaskäivitusi, kuni sa selle välja lülitad. Punane hoiatusikoon on kogu aeg ülemisel ribal teiste indikaatorite kõrval. Klõpsa sellel või käivita käsk uuesti, et paroolita sudo välja lülitada. Terminalist on see `omarchy security passwordless sudo`.

Kui käsk teatab autoriseerimis- või puhastusveast, lahenda see enne uuesti proovimist: viga ei tähenda, et paroolita sudo oleks välja lülitatud.

Vaata sellele kainelt otsa: kui see on sees, saab kõik, mis töötab sinu kasutajana, teha kõike root-ina, ilma et küsitaks. See ongi kogu mõte ja see on ka kogu risk.

## Paroolita sisselogimine

Mõned masinad peavad käivituma ilma, et keegi oleks kohal ketta parooli sisestamas: kaugmasin, koduserver või masin, mille oled agendile andnud. _Setup > Security > Passwordless Login_ paneb ketta avava võtme käivituskuvatõmmisesse, nii et masin käivitub otse sinu töölauale. Ka unest ärkamine lõpetab sinu parooli küsimise. See jääb sisse koos punase hoiatusikooniga ülemisel ribal, kuni klõpsad sellel ikoonil või käivitad selle uuesti, et see välja lülitada, mis eemaldab võtme kettalt.

Kui see on sees, ei kaitse krüpteerimine enam masinat selle vastu, kes selle ära võtab: võti liigub sellega kaasa. Lülita see sisse ainult nii kauaks, kui seda vajad. (Selliste masinate käed-vabad installide kohta vaata [järelevalveta installe](06-unattended-installs.md).)

## SSH võtmed

Igal TPM-iga arvutil, turvakiibiga, mis on enamikku sülearvutitesse alates 2016. aastast sisse ehitatud, saab olla oma SSH võti, mis on selle kiibiga seotud. Midagi salajast ei kopeerita kunagi sinu arvutite vahel ja sülearvuti kaotamine tähendab ühe võtme eemaldamist. Käivita `omarchy security ssh key`, et näha selle arvuti avalikku võtit. Esimesel korral loob see ühe.

Võti töötab ilma paroolfraasi või viibata ja selle fail on igal teisel masinal kasutu, nii et seda ei saa ära kopeerida ja mujal kasutada. Programm, mis töötab sinu kasutajana sellel arvutil, saab seda selle töötamise ajal siiski kasutada. TPM võtmed on ECDSA, mitte Ed25519, mida nii GitHub kui ka OpenSSH aktsepteerivad.

TPM-ita arvuti, näiteks Apple Silicon Mac, ei saa Omarchylt võtit. Too oma, koos paroolfraasiga.

Võtme kasutamiseks oma arvutite vahel logi sisse käsuga `gh auth login`, et SSH menüüs kuvataks Publish ja Revoke.

1. Vali igal arvutil _Setup > Security > SSH > Publish SSH Key to GitHub_ või käivita `omarchy security ssh publish`. See loob võtme, kui seda veel pole, kopeerib selle ja avab GitHubi lehe selle lisamiseks. Pane sellele pealkirjaks arvuti nimi, et saaksid neid eristada. See võimaldab sul ka SSH kaudu `git push` teha.
2. Arvutil, kuhu soovid sisse logida, vali _Setup > Security > SSH > Allow SSH Logins_ ja vali oma võtmete haaramine GitHubist.
3. Kui lisad või eemaldad arvuti, vali _Setup > Security > SSH > Sync SSH Keys from GitHub_ (või käivita `omarchy security ssh sync`) nendel, kuhu sisse logid. See lisab vahepeal avaldatud võtmed ja eemaldab need, mille oled GitHubist kustutanud. Käsitsi lisatud võtmed jäetakse rahule. Iga konto on kinnitatud oma GitHubi konto ID külge, nii et kui keegi teine kunagi sinu kasutajanime üle võtab, keeldub sünkroonimine nende võtmeid sisse laskmast. Pärast oma konto ümbernimetamist sünkrooni uus nimi.

Arvuti kasutusest eemaldamiseks või kaotatud arvuti äralõikamiseks vali _Setup > Security > SSH > Revoke SSH Key on GitHub_ (või käivita `omarchy security ssh revoke`). See avab GitHubi lehe sinu võtmetega ja näitab selle arvuti sõrmejälge, et saaksid õige kustutada, seejärel sünkrooni nagu 3. sammus. Kui kustutad oma GitHubi kontolt viimase võtme, keeldub sünkroonimine sind välja lukustamast, nii et eemalda selle `github:` rida käsitsi failist `~/.ssh/authorized_keys`.

Kui igal sünkroonitud konto võtmel on juba kohalikud SSH piirangud, salvestab sünkroonimine selle GitHubi konto ID kommentaari `# omarchy-ssh-sync` failis `~/.ssh/authorized_keys`. Eemalda see kommentaar, et sünkroonimine peatada, säilitades samal ajal oma piiratud võtmed.

GitHub eemaldab võtmed, mida pole sellega aasta jooksul kasutatud. Arvuti, mis logib kunagi sisse ainult sinu teistesse arvutitesse, langeb sel viisil välja ja järgmine sünkroonimine eemaldab selle juurdepääsu.

## SSH agent

TPM-iga arvutil käitab Omarchy karbist võttes SSH agenti: TPM agenti, mis hoiab selle arvuti võtit. Teised võtmed, mille lisad käsuga `ssh-add`, lähevad selle taga olevale OpenSSH enda agendile, nii et üks agent teenindab mõlemat ja sa sisestad võtme paroolfraasi üks kord sisselogimise kohta.

Kui seadistasid varem vanema gcr agendi, jättis Omarchy selle rahule. Vali üleminekuks _Setup > Security > SSH > Switch SSH to TPM_, seejärel logi välja ja tagasi sisse. See loob selle arvuti võtme ja kui `~/.ssh/config` saadab ssh gcr-i, suunab see selle rea TPM agendile ja säilitab vana faili nimega `~/.ssh/config.bak`. Käivita pärast iga sisselogimist `ssh-add path/to/private-key`, et avada võti, mille gcr sinu võtmehoidjast avas.

Kui kasutad SSH jaoks 1Passwordi, saadab selle `IdentityAgent` rida failis `~/.ssh/config` ssh selle arvuti võtmest mööda ja `omarchy security ssh key` ütleb seda. Eemalda see rida TPM võtme kasutamiseks või säilita mõlemad: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` näitab, kuidas lasta TPM agendil jõuda ka 1Passwordi võtmeteni.

## Tulemüür

Tulemüür on vaikimisi sees ja blokeerib kogu sissetuleva liikluse, väheste eranditega:

| Lubatud sisse | Miks |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) failide jagamine |
| Multicast DNS (port 5353) | Laseb printeritel ja teistel sinu võrgu seadmetel üksteist leida. See teatab seal ka sinu arvuti nime. |
| Ping, DHCP ja UPnP avastamine | UFW standardload, sealhulgas aadressi saamine sinu ruuterilt |
| DNS päringud Docker konteineritest | Aktsepteeritakse ainult Dockeri silla aadressil (172.17.0.1), arvuti enda lahendajal, privaatsetest aadressivahemikest, mille Docker oma konteineritele annab |

Veel kaks asja on lukus, mille puhul võiksid eeldada, et need on avatud:

- **SSH on välja lülitatud**, kuni lülitad selle sisse valikuga _Setup > Security > SSH > Allow SSH Logins_, mis autoriseerib sinu SSH võtme, lülitab välja parooliga sisselogimised ja avab alles seejärel pordi 22 (kiirus piiratud jõurünnakute vastu). _Stop SSH Logins_ samas menüüs lülitab selle uuesti välja.
- **Docker ei saa kogemata porte maailmale avada.** Omarchy kasutab [ufw-docker](https://github.com/chaifeng/ufw-docker) seadistust, et hoida sinu konteinerid eksponeerimata.

## Kust sinu tarkvara pärineb

Vaikimisi tugineb Omarchy ainult pakettidele Archi enda core/extra/multilib hoidlatest (ARM masinatel Arch Linux ARM omadest) ja oma Omarchy Package Repositoryst. Saad installida tarkvara AUR-ist, kuid baasinstall ei tee seda. Ainult mõned valikulised installid, näiteks kolmanda osapoole brauserid, tõmbavad AUR-ist.

Omarchy levitamise infrastruktuur (ISO-d, Omarchy paketid, Archi peegel) on majutatud Cloudflare'i CDN-is, selle DDoS kaitse taga, mis hoiab seda kättesaadavana. Kõik on allkirjastatud, vaata [allkirjastamisvõtmeid](#signing-keys).

## Juba kasutatud masina edasiandmine

Kui annad oma masina kellelegi teisele üle, ei pea sa seda uuesti installima. Käivita Omarchy menüüs _Remove > Factory Reset_, sisesta kinnitamiseks `reset`, sisesta küsimisel oma draivi krüpteerimisparool ja taaskäivita.

See kustutab iga kasutajakonto ja kõik kaustas `/home`, viskab ära kõik paketid ja süsteemimuudatused, mille oled pärast installimist teinud, ning kustutab masina identiteedi: võrguühendused, hosti võtmed ja kõik. Mis uuesti üles tuleb, on seadistusviisard esimesest käivitusest, valmis selleks, et uus omanik sisestaks oma nime ja parooli, mis avab ka draivi, kui see on krüpteeritud.

Kolm asja, mida enne teada:

- See töötab, taastades baas [hetktõmmise](48-system-snapshots.md), mille installija teeb, nii et see on saadaval ainult Omarchy ISO-st installitud masinatel.
- Tehase lähtestamine ei ole turvaline kustutamine. Krüpteerimata draivil kustutab see sinu failid ja krüpteeritud draivil muudab see parooli ilma seal olnut uuesti krüpteerimata. Kui andmed olid tundlikud, kasuta draivi tootja turvalise kustutamise protseduuri enne uuesti installimist ja masina üleandmist.
- Kui lülitasid Secure Boot sisse, [lülita see välja](#turn-off-secure-boot) enne lähtestamist. Masin, mis viidi Secure Boot jaoks systemd-bootile, läheb tagasi oma algsele alglaadurile, nii et selle järgmine omanik seadistab Secure Boot algusest peale.

## Allkirjastamisvõtmed

Iga Omarchy ISO ja pakett on allkirjastatud, nii et saad kontrollida, et allalaaditu on see, mille Omarchy avaldas. Kõigi ISO allkirjade ja Omarchy repo pakettide avalik võti on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kontrolli openpgp.org-s](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakett `omarchy/omarchy-keyring` sisaldab seda samuti ja selle kaudu jõuab sinu masinani iga tulevane võtmevahetus.

Iga ISO väljaande allkirja leiad, lisades selle URL-ile `.sig`, näiteks `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` või `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Hiina väljaande ISO-d algavad selle asemel `omarchy-cn`-ga, näiteks `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot paneb sinu arvuti kontrollima, et alglaadur (väike programm, mis käivitab Omarchy) ja kernel on allkirjastatud, enne kui see need käivitab, nii et midagi rikutut ei saa käivitamisel laadida. Igapäevaseks kasutamiseks sa seda ei vaja, kuid mõned mängud vajavad, näiteks [Fortnite](23-gaming.md#fortnite).

See töötab enamikul Intel ja AMD arvutitel ning UEFI ARM64 masinatel, millel on TPM 2.0, ARM SMMU ja allkirjastatud ARM64 kernel (`linux-omarchy-efi-signed`, näiteks toetatud Snapdragon sülearvutid). See pole saadaval Macidel, Raspberry Pi-l, Steam Deckil, HP ZBook Ultra G3a 16-l ega ARM masinatel, millel puudub TPM 2.0 või UEFI Secure Boot võtmehaldus. ZBook vajab uneaja lahendust, mis läheb Secure Bootiga vastuollu.

Lihtsaim viis selle seadistamiseks on _Setup > Security > Secure Boot_ Omarchy menüüs (`Super + Space`), mis juhendab sind läbi seadistuse ja avaneb pärast iga taaskäivitust uuesti. Kui seda menüüüksust seal pole, pole Secure Boot sellel installil saadaval. Allolevad sammud on sama asi käsitsi tehtuna. MSI plaatidel kontrolli ka püsivara eelseadistust [Secure Boot sisselülitamise](#turn-on-secure-boot) 4. sammus.

Mitmed sammud toimuvad sinu UEFI seadetes, püsivara seadistuskuval, mida varem nimetati BIOS-iks. `systemctl reboot --firmware-setup` taaskäivitab otse sinna.

### Enne alustamist

Tea, millest loobud:

- Talveuni ei tööta, kui Secure Boot on sees.
- Mõnda vanemat hetktõmmist ei saa taastada.

Seejärel kontrolli igaüht neist:

- **Windows koos BitLockeriga?** [Peata BitLocker](#windows-and-bitlocker) enne, kui muudad midagi oma UEFI seadetes.
- **Ajakohane?** Käivita `omarchy update` ja taaskäivita, kui see seda palub.
- **TPM 2.0 ja IOMMU sees?** Lülita oma UEFI seadetes sisse **TPM 2.0**, turvakiip sinu arvutis (sageli nimetatud Intel PTT või AMD fTPM) ja **IOMMU**, mis piirab, milleni seadmed mälus jõuavad (Intel VT-d või AMD-Vi).
- **Kas saad Secure Boot võtmed kustutada?** Sinu UEFI seaded peavad seda lubama. Mõned sülearvutid, näiteks paljud Razer Blade'id, ei luba ja ei saa Secure Booti veel kasutada.
- **Ikka Limine MBR kettaga?** Enne kui Omarchy saab Secure Boot jaoks systemd-bootile lülituda, peab ketas, mis hoiab sinu EFI süsteemipartitsiooni, kasutama GPT-d. Ümberlülitus peatub enne muudatuste tegemist, kui leiab MBR-i (`dos`).
- **Milline alglaadur?** Käivita `omarchy boot backend`. Kui see ütleb `limine`, pead kasutama menüüd allolevate sammude asemel, sest see viib sinu arvuti esmalt systemd-bootile, alglaadurile, mida Secure Boot vajab. See võtab kaks taaskäivitust ja seda ei saa tagasi võtta. Üleviimine kustutab sinu vanemad hetktõmmised ja Windows võib alglaadimismenüüst välja kukkuda, nii et veendu enne alustamist, et sinu arvuti enda alglaadimismenüü suudab Windowsi käivitada.

### Secure Boot sisselülitamine

1. Kontrolli, kas sinu arvuti on valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kui see ei prindi midagi, oled valmis. Kui see teatab probleemist, paranda see (vaata [tõrkeotsingut](#troubleshooting)) ja käivita kontroll uuesti.

2. Kui oled Omarchy Secure Boot juba seadistanud ja selle võtmed alles hoidnud või haldad oma võtmeid `sbctl`-iga, liigu 3. sammu juurde. Kui tugined teistele kohandatud Secure Boot võtmetele, peatu siin ja konsulteeri sellega, kes neid võtmeid haldab. Nende kustutamine võib takistada teise operatsioonisüsteemi käivitumist. Vastasel juhul taaskäivita oma UEFI seadetesse käsuga `systemctl reboot --firmware-setup`, kustuta kõik Secure Boot võtmed, nagu allolevas tabelis näidatud, seejärel salvesta ja välju.

3. Tagasi Omarchys registreeri Secure Boot võtmed:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 puhul taaskäivita otse UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja määra **Secure Boot** väärtuseks **Enabled** enne Omarchy käivitamist. Esimesel käivitusel vahetult pärast **Clear All Secure Boot Keys** toimingut võib HP püsivara äsja registreeritud võtmed üks kord kustutada (isegi otse UEFI-sse sisenedes); kui UEFI näitab endiselt **Platform Key: Not Enrolled**, välju salvestamata, registreeri veel kord, seejärel luba **Secure Boot** UEFI-s. Teistel mudelitel taaskäivita tavapäraselt.

4. Enamik arvuteid lülitab Secure Boot pärast seda ise sisse. Kui sinu oma seda ei tee, lülita see oma UEFI seadetes sisse. ASUS plaatidel määra ka **OS Type** väärtuseks **Windows UEFI Mode**.

   MSI plaatidel, kui sinu UEFI seadetes on valik **Secure Boot Preset**, veendu, et see on määratud väärtusele **Maximum Security**, isegi kui Secure Boot lülitus automaatselt sisse. Tee seda enne BitLockeri jätkamist, kui selle peatasid. Eelseadistus **Hardware/OS Compatibility** võib lubada alglaadimiskomponente, mis ei läbi allkirjakontrolli.

5. Kontrolli, et see töötab. Iga rida peaks ütlema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kui peatasid BitLockeri, käivita Windows ja [lülita see tagasi sisse](#windows-and-bitlocker).

### Secure Boot võtmete kustutamine

Vali valik, mis kustutab **kõik** võtmed. Ära vali **Restore Factory Keys**, **Reset All Keys** ega **Reset BIOS Defaults**. Menüünimed erinevad mudelite lõikes, nii et kontrolli oma arvuti kasutusjuhendit, kui sa seda ei leia.

| Bränd | Kust seda leida |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: luba **Custom Mode**, seejärel **Delete All Keys**. Jäta Custom Mode sisse. Mudelitel, millel on InsydeH2O _Security_ menüü (näiteks XPS 13 DX13260), määra **Secure Boot** väärtuseks **Enabled**, **Select Secure Mode** väärtuseks **Audit Mode**, seejärel luba jaotises _Expert Key Management_ **Custom Mode** ja määra **Delete all Keys** väärtuseks **YES**; aktsepteeri taaskäivitamisel kuvatav kinnituskood. Vaata [tõrkeotsingut](#troubleshooting). Kui ekraan jääb pärast seda graafikakaardiga lauaarvutil käivitamisel mustaks, ühenda monitor selle asemel emaplaadiga. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Mõnel mudelil ei kustuta **Reset to Setup Mode** neid kõiki. |
| **ASUS** | _Boot > Secure Boot_: määra **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: määra **Secure Boot Mode** väärtuseks **Custom**, lülita välja **Provision Factory Default Keys**, seejärel _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: määra **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Reset to Setup Mode_. Vasta ei, kui see pakub **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: määra **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (või OmniBookil _Boot Options_): **Clear All Secure Boot Keys**, seejärel kinnita taaskäivitamisel. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jäta **Enforce Secure Boot** sisse. |

### Windows ja BitLocker

BitLocker on Windowsi kettakrüpteerimine ja see võib nõuda oma taastevõtit, kui alglaadimise seadistus muutub. Nii et kui kasutad ka Windowsi koos BitLockeriga, peata see Secure Boot seadistamise ajaks. (Peatamisest siin piisab. Omarchy installimine Windowsi kõrvale on teistsugune: selle jaoks tuleb BitLocker [täielikult välja lülitada](04-dual-boot-install.md#bitlocker).)

Esmalt salvesta oma 48-kohaline taastevõti kuhugi mujale kui sellesse arvutisse. Seejärel ava enne UEFI seadete muutmist Windowsis administraatorina terminal ja käivita:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kui oled valmis BitLockerit tagasi sisse lülitama, käivita Windows oma arvuti enda alglaadimismenüüst ja käivita see administraatori terminalis.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot väljalülitamine

1. Kui kasutad Windowsi koos BitLockeriga, [peata see](#windows-and-bitlocker) esmalt.
2. Taaskäivita oma UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja määra **Secure Boot** väärtuseks **Disabled**.
3. Tagasi Omarchys käivita:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kui peatasid BitLockeri, käivita Windows ja [lülita see tagasi sisse](#windows-and-bitlocker).

### Tõrkeotsing

| Probleem | Parandus |
|---|---|
| Kontroll mainib DKMS mooduleid | DKMS moodulid on draiverid, mille sinu arvuti ise ehitas, ja Secure Boot ei saa neid laadida. Eemalda selle nimetatud `-dkms` pakett ja selle järelejäänud kaust kaustas `/var/lib/dkms` või asenda see Omarchy allkirjastatud versiooniga, näiteks `linux-omarchy-nvidia-open` paketi `nvidia-open-dkms` jaoks. Xboxi kontrollerite jaoks käivita `omarchy install gaming xbox-controllers`. Allkirjastatud draiverid nõuavad, et `linux-omarchy` oleks sinu ainus kernel ja et seda ei hoitaks uuendustest tagasi. |
| TPM 2.0 puudub | Lülita oma UEFI seadetes sisse **TPM 2.0** (Intel PTT või AMD fTPM). Kui on PCR panga seade, vali **SHA-256**. |
| IOMMU pole saadaval | Lülita oma UEFI seadetes sisse **Intel VT-d** või **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Käivita `sudo omarchy boot rebuild` ja taaskäivita. |
| `immutable` võtmeviga registreerimisel | Sinu püsivara võis kustutada ainult ühe võtme. Kui seadistad uute võtmetega, kasuta valikut, mis kustutab **kõik** Secure Boot võtmed. |
| Seadistus palub pidevalt võtmeid kustutada või UEFI pakub ainult **Audit Mode** | Mõjutatud Delli püsivaral kustuta kõik Secure Boot võtmed ja vali UEFI-s **Audit Mode**. XPS 13 DX13260 InsydeH2O püsivaral (vahekaart _Security_) määra **Secure Boot** väärtuseks **Enabled**, **Select Secure Mode** väärtuseks **Audit Mode**, seejärel määra jaotises _Expert Key Management_ **Custom Mode** väärtuseks **Enabled** ja **Delete all Keys** väärtuseks **YES** ning aktsepteeri taaskäivitamisel kuvatav kinnituskood. Secure Boot jõustamine jääb välja lülitatuks, kuni püsivara on Audit Mode'is. Käivita Omarchy ja ava _Setup > Security > Secure Boot_. Vali **Re-enroll Secure Boot keys**, kui seda pakutakse, seejärel kinnita **Enable Secure Boot now?** ja järgi viisardi taaskäivitamisjuhiseid. |
| `SecureBoot=0` pärast taaskäivitamist | Lülita oma UEFI seadetes sisse **Secure Boot**. ASUS plaatidel määra ka **OS Type** väärtuseks **Windows UEFI Mode**. |
| `extra signature` viga | Teine tööriist, näiteks `sbctl sign`, allkirjastas Omarchy alglaadimisfailid uuesti. Käivita `sudo omarchy boot secure status` ja kasuta `sudo sbctl remove-file <path>` iga tee jaoks, mis on loetletud real `sbctl tracking`. Kui viga nimetab kernelit, installi see uuesti käsuga `sudo pacman -S linux-omarchy`. Kui see nimetab laadurit, käivita `sudo pacman -S systemd-boot-omarchy-signed`. Seejärel käivita `sudo omarchy boot rebuild`. Ära kasuta Omarchy failidel `sbctl sign`. |
| Tehase lähtestamine või hetktõmmise taastamine keeldub töötamast | [Lülita Secure Boot välja](#turn-off-secure-boot) esmalt. |
