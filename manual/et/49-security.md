# Turvalisus

Omarchy suhtub turvalisusse äärmiselt tõsiselt. See on mõeldud operatsioonisüsteemina, millega saad teha _päris tööd_ _päris maailmas_, kus sülearvuti kaotamine ei saa viia turvahädaolukorrani. Kohe karbist võttes, ilma et peaksid midagi seadistama:

- **Praegune Omarchy ISO krüpteerib sinu süsteemi ja failid.** See kasutab LUKS-i, standardset Linuxi kettakrüpteeringut. Sinu kettaparool kaitseb sinu faile, kui arvuti läheb kaduma või varastatakse. Vanemad paigaldused võidi seadistada ilma krüpteeringuta.
- **Tulemüür on sisse lülitatud.** Kogu sissetulev liiklus on blokeeritud, välja arvatud see vähese, mida koduvõrk vajab. Vaata [tulemüüri](#the-firewall).
- **Turvaparandused jõuavad kohale kiiresti.** Arch, distributsioon, millele Omarchy on ehitatud, on jooksvalt uuenev distributsioon, nii et iga haavatavuse parandus on saadaval kohe, kui see on pakendatud. Käivita `omarchy update` ja see on sul olemas.
- **Sinu tarkvara pärineb lühikesest allikate loendist.** Vaata [kust sinu tarkvara pärineb](#where-your-software-comes-from).

Selle peatüki ülejäänud osa käsitleb seda, mida saad muuta: sinu paroole, seda, millal masin neid küsib, kuidas masin edasi anda, ja Secure Boot-i. Sõrmejälje ja FIDO2 sisselogimise kohta vaata [riistvaralist autentimist](38-hardware-authentication.md).

## Paroolide muutmine

Krüpteeritud paigaldusel on kaks parooli: üks avab ketta käivitamisel, teine on sisselogimiseks ja `sudo` jaoks. Seadistus teeb need samaks ja Omarchy menüüs (`Super + Space`) olev _Update > Password_ muudab mõlemat koos, nii et need jäävad samaks. See küsib praegust kettaparooli, seejärel uut, muudab ketta parooli ja seab seejärel sinu sisselogimisparooli sellega vastavaks.

- Ilma kettakrüpteeringuta masinal muudab see ainult sinu sisselogimisparooli.
- Kui muudatus katkeb, käivita _Update > Password_ uuesti. See küsib parooli, mis ketta praegu avab, viib muudatuse lõpule ja seab sinu sisselogimisparooli selleks.
- Teise krüpteeritud ketta parooli muutmiseks käivita terminalis `omarchy drive password`.

## Paroolita sudo

Mõnikord tahad, et `sudo` lõpetaks küsimise, kõige sagedamini siis, kui AI agent teeb sinu eest pikka süsteemitöö juppi. _Setup > Security > Passwordless Sudo_ lülitab selle sisse ja see jääb sisse, ka pärast taaskäivitusi, kuni sa selle välja lülitad. Kogu selle aja istub ülemisel ribal teiste indikaatorite kõrval punane hoiatusikoon. Paroolita sudo väljalülitamiseks klõpsa sellel või käivita käsk uuesti. Terminalist on selleks `omarchy security passwordless sudo`.

Kui käsk teatab autoriseerimis- või puhastusveast, lahenda see enne uuesti proovimist: viga ei tähenda, et paroolita sudo oleks välja lülitatud.

Ole selle puhul selge pilguga: kuni see on sees, saab kõik, mis töötab sinu kasutajana, teha root'ina kõike ilma küsimata. See ongi kogu mõte ja see on ka kogu risk.

## Ketta lukustus

TPM 2.0 turvakiibiga arvutil seob _Setup > Security > Disk Lock_ sinu krüpteeritud ketta selle arvutiga. Sisestad käivitamisel endiselt sama kettaparooli, kuid see töötab ainult koos kiibiga, nii et keegi, kes ketta välja võtab või selle kopeerib, ei saa seda ainult parooliga avada. Uus paigaldus lülitab selle tavaliselt ise sisse, kui arvuti seda toetab, kuid jätab selle välja lülitatuks krüpteeritud kettal, mille valmistasid ise ette.

Selle sisselülitamine annab sulle taastevõtme, kui kettal seda juba pole. Salvesta see oma paroolihaldurisse: see avab ketta, kui kiip kunagi lähtestatakse või asendatakse. Selle väljalülitamiseks vali Disk Lock uuesti, mida peaksid tegema enne ketta teise arvutisse viimist või emaplaadi asendamist. Terminalis teeb sama `omarchy security tpm`.

## Paroolita sisselogimine

Mõned masinad peavad käivituma nii, et pole kedagi kettaparooli sisestamas: kaugmasin, koduserver või masin, mille oled agendile üle andnud. _Setup > Security > Passwordless Login_ paneb ketta avava võtme käivituskujutisse, nii et masin käivitub otse sinu töölauale. Ka unerežiimist ärkamine lõpetab sinu parooli küsimise. See jääb sisse, koos punase hoiatusikooniga ülemisel ribal, kuni klõpsad sellel ikoonil või käivitad selle väljalülitamiseks uuesti, mis eemaldab võtme kettalt.

Kuni see on sees, ei kaitse krüpteering masinat enam selle eest, kes selle ära võtab: võti rändab sellega kaasa. Lülita see sisse ainult nii kauaks, kui sul seda vaja on. (Selliste masinate käed-vabad paigalduste kohta vaata [järelevalveta paigaldusi](06-unattended-installs.md).)

## SSH võtmed

Igal TPM-iga arvutil, turvakiibiga, mis on enamikku sülearvuteid sisse ehitatud alates 2016. aastast, saab olla oma SSH võti, mis on seotud selle kiibiga. Midagi salajast ei kopeerita kunagi sinu arvutite vahel ja sülearvuti kaotamine tähendab ühe võtme eemaldamist. Selle arvuti avaliku võtme nägemiseks käivita `omarchy security ssh key`. Esimesel korral loob see võtme.

Võti töötab ilma paroolifraasi või küsimiseta ja selle fail on igas teises masinas kasutu, nii et seda ei saa ära kopeerida ja mujal kasutada. Programm, mis töötab selles arvutis sinuna, saab seda selle töötamise ajal endiselt kasutada. TPM võtmed on ECDSA, mitte Ed25519, mida nii GitHub kui ka OpenSSH aktsepteerivad.

Ilma TPM-ita arvuti, näiteks Apple Silicon Mac, ei saa Omarchylt võtit. Too oma, koos paroolifraasiga.

Võtme kasutamiseks oma arvutite vahel logi sisse käsuga `gh auth login`, et SSH menüüs kuvataks Publish ja Revoke.

1. Vali igas arvutis _Setup > Security > SSH > Publish SSH Key to GitHub_ või käivita `omarchy security ssh publish`. See loob võtme, kui seda veel pole, kopeerib selle ja avab GitHubi lehe selle lisamiseks. Pane sellele pealkirjaks arvuti nimi, et saaksid neid eristada. See võimaldab sul ka SSH kaudu `git push` teha.
2. Arvutil, kuhu tahad sisse logida, vali _Setup > Security > SSH > Allow SSH Logins_ ja vali oma võtmete haaramine GitHubist.
3. Kui lisad või eemaldad arvuti, vali arvutitel, kuhu sisse logid, _Setup > Security > SSH > Sync SSH Keys from GitHub_ (või käivita `omarchy security ssh sync`). See lisab vahepeal avaldatud võtmed ja eemaldab need, mille oled GitHubist kustutanud. Käsitsi lisatud võtmed jäetakse rahule. Iga konto on kinnitatud oma GitHubi konto ID külge, nii et kui keegi teine kunagi sinu kasutajanime üle võtab, keeldub sünkroonimine nende võtmeid sisse laskmast. Pärast oma konto ümbernimetamist sünkrooni uus nimi.

Arvuti kasutuselt kõrvaldamiseks või kaotatud arvuti äralõikamiseks vali _Setup > Security > SSH > Revoke SSH Key on GitHub_ (või käivita `omarchy security ssh revoke`). See avab GitHubi lehe sinu võtmetega ja näitab selle arvuti sõrmejälge, et saaksid õige kustutada, seejärel sünkrooni nagu 3. sammus. Kui kustutad oma GitHubi kontolt viimase võtme, keeldub sünkroonimine sind välja lukustamast, nii et eemalda selle `github:` rida failist `~/.ssh/authorized_keys` käsitsi.

Kui igal sünkroonitud konto võtmel on juba kohalikud SSH piirangud, salvestab sünkroonimine selle GitHubi konto ID faili `~/.ssh/authorized_keys` kommentaari `# omarchy-ssh-sync`. Sünkroonimise peatamiseks, säilitades samal ajal piiratud võtmed, eemalda see kommentaar.

GitHub eemaldab võtmed, mida pole sellega aasta aega kasutatud. Arvuti, mis logib ainult kunagi sinu teistesse arvutitesse sisse, kukub sel viisil välja ja järgmine sünkroonimine eemaldab selle juurdepääsu.

## SSH agent

TPM-iga arvutil käitab Omarchy kohe karbist võttes SSH agenti: TPM agenti, mis hoiab selle arvuti võtit. Teised võtmed, mille lisad käsuga `ssh-add`, lähevad edasi selle taga olevasse OpenSSH enda agenti, nii et üks agent teenindab mõlemat ja sa sisestad võtme paroolifraasi üks kord sisselogimise kohta.

Kui seadistasid varem vanema gcr agendi, jättis Omarchy selle rahule. Üleminekuks vali _Setup > Security > SSH > Switch SSH to TPM_, seejärel logi välja ja tagasi sisse. See loob selle arvuti võtme ja kui `~/.ssh/config` saadab ssh gcr-i, suunab see selle rea TPM agendile ja säilitab vana faili nimega `~/.ssh/config.bak`. Käivita pärast iga sisselogimist `ssh-add path/to/private-key`, et avada võti, mille gcr varem sinu võtmehoidjast avas.

Kui kasutad SSH jaoks 1Passwordi, saadab selle rida `IdentityAgent` failis `~/.ssh/config` ssh selle arvuti võtmest mööda ja `omarchy security ssh key` ütleb seda. TPM võtme kasutamiseks eemalda see rida või säilita mõlemad: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` näitab, kuidas lasta TPM agendil jõuda ka 1Passwordi võtmeteni.

## Tulemüür

Tulemüür on vaikimisi sisse lülitatud ja blokeerib kogu sissetuleva liikluse, mõne erandiga:

| Sisse lubatud | Miks |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) failide jagamine |
| Multicast DNS (port 5353) | Võimaldab printeritel ja teistel sinu võrgus olevatel seadmetel üksteist leida. See teatab seal ka sinu arvuti nime. |
| Ping, DHCP ja UPnP avastamine | UFW standardsed load, sealhulgas aadressi saamine sinu ruuterilt |
| DNS päringud Docker konteineritelt | Aktsepteeritakse ainult Docker silla aadressil (172.17.0.1), arvuti enda lahendajal, privaatsetest aadressivahemikest, mille Docker oma konteineritele annab |

Veel kaks asja on lukus, mille puhul võiksid eeldada, et need on avatud:

- **SSH on välja lülitatud**, kuni lülitad selle sisse valikuga _Setup > Security > SSH > Allow SSH Logins_, mis autoriseerib sinu SSH võtme, lülitab parooliga sisselogimised välja ja avab alles seejärel pordi 22 (kiirus piiratud toore jõu vastu). _Stop SSH Logins_ samas menüüs lülitab selle uuesti välja.
- **Docker ei saa kogemata porte maailmale avada.** Omarchy kasutab [ufw-docker](https://github.com/chaifeng/ufw-docker) seadistust, et hoida sinu konteinerid paljastamata.

## Kust sinu tarkvara pärineb

Vaikimisi tugineb Omarchy ainult Arch enda core/extra/multilib hoidlate pakettidele (ARM masinatel Arch Linux ARM omadele) ja oma Omarchy Package Repository'le. Saad paigaldada tarkvara AUR-ist, kuid põhpaigaldus seda ei tee. Ainult mõned valikulised paigaldused, näiteks kolmandate osapoolte brauserid, tõmbavad AUR-ist.

Omarchy levitamise infrastruktuur (ISO-d, Omarchy paketid, Arch peegel) on majutatud Cloudflare'i CDN-is, selle DDoS kaitse taga, mis hoiab selle saadaval. Kõik on allkirjastatud, vaata [allkirjastamisvõtmeid](#signing-keys).

## Juba kasutatud masina edasiandmine

Kui annad oma masina kellelegi teisele üle, ei pea sa seda uuesti paigaldama. Käivita Omarchy menüüs _Remove > Factory Reset_, sisesta kinnitamiseks `reset`, sisesta küsimisel oma ketta krüpteeringu parool ja taaskäivita.

See kustutab iga kasutajakonto ja kõik kaustas `/home`, viskab ära kõik paketid ja süsteemimuudatused, mille oled alates paigaldamisest teinud, ja kustutab masina identiteedi: võrguühendused, hosti võtmed ja kõik. Üles tuleb esimese käivituse seadistusviisard, valmis selleks, et uus omanik sisestaks oma nime ja parooli, mis avab ka ketta, kui see on krüpteeritud.

Kolm asja, mida enne teada:

- See töötab paigaldaja tehtud algse [hetktõmmise](48-system-snapshots.md) taastamisega, nii et see on saadaval ainult Omarchy ISO-st paigaldatud masinatel.
- Tehase lähtestamine ei ole turvaline kustutamine. Krüpteerimata kettal kustutab see sinu failid ja krüpteeritud kettal muudab see parooli ilma seal olnut uuesti krüpteerimata. Kui andmed olid tundlikud, kasuta enne uuesti paigaldamist ja masina üleandmist ketta tootja turvalise kustutamise protseduuri.
- Kui lülitasid Secure Boot sisse, [lülita see välja](#turn-off-secure-boot) enne lähtestamist. Masin, mis viidi Secure Boot jaoks systemd-boot'ile, läheb tagasi oma algsele alglaadurile, nii et selle järgmine omanik seadistab Secure Boot algusest peale.

## Allkirjastamisvõtmed

Iga Omarchy ISO ja pakett on allkirjastatud, nii et saad kontrollida, et allalaaditu on see, mille Omarchy avaldas. Kõigi ISO allkirjade ja Omarchy repo pakettide avalik võti on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kontrolli openpgp.org-is](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakett `omarchy/omarchy-keyring` sisaldab seda samuti ja selle kaudu jõuab iga tulevane võtmemuudatus sinu masinani.

Iga ISO väljalaske allkirja leiad, kui lisad selle URL-ile `.sig`, näiteks `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` või `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Hiina väljaande ISO-d algavad selle asemel prefiksiga `omarchy-cn`, näiteks `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot paneb sinu arvuti kontrollima, et alglaadur (väike programm, mis käivitab Omarchy) ja kernel on enne nende käivitamist allkirjastatud, nii et midagi rikutut ei saa käivitamisel laadida. Igapäevaseks kasutamiseks pole sul seda vaja, kuid mõned mängud vajavad, näiteks [Fortnite](23-gaming.md#fortnite).

See töötab enamikul Intel ja AMD arvutitel ning UEFI ARM64 masinatel, millel on TPM 2.0, ARM SMMU ja allkirjastatud ARM64 kernel (`linux-omarchy-efi-signed`, näiteks toetatud Snapdragon sülearvutid). See pole saadaval Macidel, Raspberry Pi-l, Steam Deckil, HP ZBook Ultra G3a 16-l ega ARM masinatel, millel pole TPM 2.0 või UEFI Secure Boot võtmehaldust. ZBook vajab unerežiimi ajutist lahendust, mis läheb Secure Bootiga vastuollu.

Lihtsaim viis selle seadistamiseks on Omarchy menüüs (`Super + Space`) _Setup > Security > Secure Boot_, mis juhatab sind läbi seadistuse ja avaneb pärast iga taaskäivitust uuesti. Kui seda menüüpunkti pole, pole Secure Boot sellel paigaldusel saadaval. Allolevad sammud on sama asi käsitsi tehtuna. MSI plaatidel kontrolli ka püsivara eelseadistust [Secure Boot sisselülitamise](#turn-on-secure-boot) 4. sammus.

Mitmed sammud toimuvad sinu UEFI seadetes, püsivara seadistuskuval, mida varem nimetati BIOS-iks. `systemctl reboot --firmware-setup` taaskäivitab otse sinna.

### Enne alustamist

Tea, millest loobud:

- Talveuni ei tööta, kuni Secure Boot on sees.
- Mõnda vanemat hetktõmmist ei saa taastada.

Seejärel kontrolli igaüht neist:

- **Windows koos BitLockeriga?** [Peata BitLocker](#windows-and-bitlocker) enne, kui muudad midagi oma UEFI seadetes.
- **Ajakohane?** Käivita `omarchy update` ja taaskäivita, kui see seda palub.
- **TPM 2.0 ja IOMMU sees?** Lülita oma UEFI seadetes sisse **TPM 2.0**, sinu arvutis olev turvakiip (sageli nimetatud Intel PTT või AMD fTPM), ja **IOMMU**, mis piirab, milleni seadmed mälus jõuda saavad (Intel VT-d või AMD-Vi).
- **Kas saad Secure Boot võtmed kustutada?** Sinu UEFI seaded peavad seda lubama. Mõned sülearvutid, näiteks paljud Razer Blade'id, ei luba ja ei saa Secure Boot veel kasutada.
- **Ikka Limine MBR kettaga?** Enne, kui Omarchy saab Secure Boot jaoks systemd-boot'ile üle minna, peab ketas, millel on sinu EFI süsteemipartitsioon, kasutama GPT-d. Üleminek peatub enne muudatuste tegemist, kui see leiab MBR-i (`dos`).
- **Milline alglaadur?** Käivita `omarchy boot backend`. Kui see ütleb `limine`, pead allolevate sammude asemel kasutama menüüd, sest see viib sinu arvuti esmalt systemd-boot'ile, alglaadurile, mida Secure Boot vajab. See võtab kaks taaskäivitust ja seda ei saa tagasi võtta. Üleviimine kustutab sinu vanemad hetktõmmised ja Windows võib käivitusmenüüst välja kukkuda, nii et veendu enne alustamist, et sinu arvuti enda käivitusmenüü suudab Windowsi käivitada.

### Secure Boot sisselülitamine

1. Kontrolli, kas sinu arvuti on valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kui see ei prindi midagi, oled valmis. Kui see teatab probleemist, paranda see (vaata [tõrkeotsingut](#troubleshooting)) ja käivita kontroll uuesti.

2. Kui oled Omarchy Secure Boot juba seadistanud ja selle võtmed alles hoidnud või haldad oma võtmeid tööriistaga `sbctl`, liigu edasi 3. sammu juurde. Kui tugined teistele kohandatud Secure Boot võtmetele, peatu siin ja kontrolli sellelt, kes neid võtmeid haldab. Nende kustutamine võib takistada teise operatsioonisüsteemi käivitumist. Vastasel juhul taaskäivita oma UEFI seadetesse käsuga `systemctl reboot --firmware-setup`, kustuta kõik Secure Boot võtmed, nagu allolevas tabelis näidatud, seejärel salvesta ja välju.

3. Tagasi Omarchys registreeri Secure Boot võtmed:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 puhul taaskäivita otse UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja sea **Secure Boot** enne Omarchy käivitamist valikule **Enabled**. Esimesel käivitamisel vahetult pärast valikut **Clear All Secure Boot Keys** võib HP püsivara äsja registreeritud võtmed ühe korra kustutada (isegi otse UEFI-sse sisenemisel); kui UEFI näitab endiselt **Platform Key: Not Enrolled**, välju salvestamata, registreeri veel kord ja seejärel luba UEFI-s **Secure Boot**. Teistel mudelitel taaskäivita tavapäraselt.

4. Enamik arvuteid lülitab Secure Boot pärast seda ise sisse. Kui sinu oma seda ei tee, lülita see oma UEFI seadetes sisse. ASUS plaatidel sea ka **OS Type** valikule **Windows UEFI Mode**.

   MSI plaatidel, kui sinu UEFI seadetes on valik **Secure Boot Preset**, veendu, et see on seatud valikule **Maximum Security**, isegi kui Secure Boot lülitus automaatselt sisse. Tee seda enne BitLockeri jätkamist, kui selle peatasid. Eelseadistus **Hardware/OS Compatibility** võib lubada käivituskomponente, mis ei läbi allkirjakontrolli.

5. Kontrolli, et see töötab. Iga rida peaks ütlema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kui peatasid BitLockeri, käivita Windows ja [lülita see tagasi sisse](#windows-and-bitlocker).

### Secure Boot võtmete kustutamine

Vali valik, mis kustutab **kõik** võtmed. Ära vali **Restore Factory Keys**, **Reset All Keys** ega **Reset BIOS Defaults**. Menüüde nimed erinevad mudelite lõikes, nii et kontrolli oma arvuti kasutusjuhendit, kui sa seda ei leia.

| Bränd | Kust seda leida |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: luba **Custom Mode**, seejärel **Delete All Keys**. Jäta Custom Mode sisse. Mudelitel, millel on InsydeH2O _Security_ menüü (näiteks XPS 13 DX13260), sea **Secure Boot** valikule **Enabled**, **Select Secure Mode** valikule **Audit Mode**, seejärel luba jaotises _Expert Key Management_ **Custom Mode** ja sea **Delete all Keys** valikule **YES**; aktsepteeri taaskäivitamisel näidatud kinnituskoodi. Vaata [tõrkeotsingut](#troubleshooting). Kui ekraan jääb pärast seda graafikakaardiga lauaarvutil käivitamisel mustaks, ühenda monitor selle asemel emaplaadiga. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Mõnel mudelil ei kustuta **Reset to Setup Mode** neid kõiki. |
| **ASUS** | _Boot > Secure Boot_: sea **Secure Boot Mode** valikule **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sea **Secure Boot Mode** valikule **Custom**, lülita välja **Provision Factory Default Keys**, seejärel _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sea **Secure Boot Mode** valikule **Custom**, seejärel _Key Management > Reset to Setup Mode_. Vasta ei, kui see pakub **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sea **Secure Boot Mode** valikule **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (või OmniBookil _Boot Options_): **Clear All Secure Boot Keys**, seejärel kinnita taaskäivitamisel. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jäta **Enforce Secure Boot** sisse. |

### Windows ja BitLocker

BitLocker on Windowsi kettakrüpteering ja see võib nõuda oma taastevõtit, kui käivitusseadistus muutub. Nii et kui kasutad ka Windowsi koos BitLockeriga, peata see Secure Boot seadistamise ajaks. (Peatamisest siin piisab. Omarchy paigaldamine Windowsi kõrvale on teine asi: selleks peab BitLocker olema [täielikult välja lülitatud](04-dual-boot-install.md#bitlocker).)

Esmalt salvesta oma 48-kohaline taastevõti kuhugi mujale kui sellesse arvutisse. Seejärel ava enne UEFI seadete muutmist Windowsis terminal administraatorina ja käivita:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kui oled valmis BitLockeri tagasi sisse lülitama, käivita Windows oma arvuti enda käivitusmenüüst ja käivita see administraatori terminalis.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot väljalülitamine

1. Kui kasutad Windowsi koos BitLockeriga, [peata see](#windows-and-bitlocker) esmalt.
2. Taaskäivita oma UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja sea **Secure Boot** valikule **Disabled**.
3. Tagasi Omarchys käivita:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kui peatasid BitLockeri, käivita Windows ja [lülita see tagasi sisse](#windows-and-bitlocker).

### Tõrkeotsing

| Probleem | Parandus |
|---|---|
| Kontroll mainib DKMS mooduleid | DKMS moodulid on draiverid, mille sinu arvuti ise ehitas, ja Secure Boot ei saa neid laadida. Eemalda selle nimetatud `-dkms` pakett ja selle järelejäänud kaust kaustas `/var/lib/dkms` või asenda see Omarchy allkirjastatud versiooniga, näiteks `linux-omarchy-nvidia-open` paketi `nvidia-open-dkms` asemel. Xbox kontrollerite puhul käivita `omarchy install gaming xbox-controllers`. Allkirjastatud draiverid vajavad, et `linux-omarchy` oleks sinu ainus kernel ja et seda ei hoitaks uuendustest tagasi. |
| TPM 2.0 puudub | Lülita oma UEFI seadetes sisse **TPM 2.0** (Intel PTT või AMD fTPM). Kui on PCR panga seade, vali **SHA-256**. |
| IOMMU pole saadaval | Lülita oma UEFI seadetes sisse **Intel VT-d** või **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Käivita `sudo omarchy boot rebuild` ja taaskäivita. |
| `immutable` võtmeviga registreerimisel | Sinu püsivara võis kustutada ainult ühe võtme. Kui seadistad uute võtmetega, kasuta valikut, mis kustutab **kõik** Secure Boot võtmed. |
| Seadistus palub sul jätkuvalt võtmed kustutada või UEFI pakub ainult valikut **Audit Mode** | Mõjutatud Dell püsivara puhul kustuta kõik Secure Boot võtmed ja vali UEFI-s **Audit Mode**. XPS 13 DX13260 InsydeH2O püsivara puhul (vahekaart _Security_) sea **Secure Boot** valikule **Enabled**, **Select Secure Mode** valikule **Audit Mode**, seejärel sea jaotises _Expert Key Management_ **Custom Mode** valikule **Enabled** ja **Delete all Keys** valikule **YES** ning aktsepteeri taaskäivitamisel näidatud kinnituskoodi. Secure Boot jõustamine jääb välja lülitatuks, kuni püsivara on Audit Mode'is. Käivita Omarchy ja ava _Setup > Security > Secure Boot_. Vali **Re-enroll Secure Boot keys**, kui seda pakutakse, seejärel kinnita **Enable Secure Boot now?** ja järgi viisardi taaskäivitamise juhiseid. |
| `SecureBoot=0` pärast taaskäivitamist | Lülita oma UEFI seadetes sisse **Secure Boot**. ASUS plaatidel sea ka **OS Type** valikule **Windows UEFI Mode**. |
| `extra signature` viga | Teine tööriist, näiteks `sbctl sign`, allkirjastas Omarchy käivitusfailid uuesti. Käivita `sudo omarchy boot secure status` ja kasuta iga `sbctl tracking` real loetletud tee puhul käsku `sudo sbctl remove-file <path>`. Kui viga nimetab kernelit, paigalda see uuesti käsuga `sudo pacman -S linux-omarchy`. Kui see nimetab laadurit, käivita `sudo pacman -S systemd-boot-omarchy-signed`. Seejärel käivita `sudo omarchy boot rebuild`. Ära kasuta Omarchy failidel käsku `sbctl sign`. |
| Tehase lähtestamine või hetktõmmise taastamine keeldub töötamast | [Lülita Secure Boot välja](#turn-off-secure-boot) esmalt. |
