# Turvalisus

Omarchy suhtub turvalisusse äärmiselt tõsiselt. See on mõeldud operatsioonisüsteemiks, millega saad teha _päris tööd_ _päris maailmas_, kus sülearvuti kaotamine ei saa viia turvahädaolukorrani. Kohe karbist võttes, ilma et peaksid midagi seadistama:

- **Praegune Omarchy ISO krüpteerib sinu süsteemi ja failid.** See kasutab LUKS-i, standardset Linuxi kettakrüpteerimist. Sinu kettaparool kaitseb sinu faile, kui arvuti kaob või varastatakse. Vanemad installid võidi seadistada ilma krüpteerimiseta.
- **Tulemüür on sisse lülitatud.** Kogu sissetulev liiklus on blokeeritud, välja arvatud vähesed asjad, mida koduvõrk vajab. Vt [tulemüür](#the-firewall).
- **Turvaparandused jõuavad kiiresti kohale.** Arch, distributsioon, millele Omarchy on ehitatud, on pidevalt uuenev distributsioon, nii et iga haavatavuse parandus on saadaval kohe, kui see on pakendatud. Käivita `omarchy update` ja see on sul olemas.
- **Sinu tarkvara pärineb lühikesest allikate loendist.** Vt [kust sinu tarkvara pärineb](#where-your-software-comes-from).

Selle peatüki ülejäänud osa käsitleb seda, mida saad muuta: sinu paroole, millal masin neid küsib, kuidas masin edasi anda ja Secure Boot-i. Sõrmejälje ja FIDO2 sisselogimise kohta vt [riistvaraline autentimine](38-hardware-authentication.md).

## Paroolide muutmine

Krüpteeritud installil on kaks parooli: üks avab ketta alglaadimisel, teine on sisselogimiseks ja `sudo` jaoks. Seadistus teeb need samaks ja Omarchy menüüs (`Super + Space`) olev _Update > Password_ muudab mõlemat koos, nii et need jäävad samaks. See küsib praegust kettaparooli, seejärel uut, muudab ketta oma ja määrab seejärel sinu sisselogimisparooli samaks.

- Ilma kettakrüpteerimiseta masinal muudab see ainult sinu sisselogimisparooli.
- Kui muudatus katkeb, käivita _Update > Password_ uuesti. See küsib parooli, mis ketta praegu avab, viib muudatuse lõpule ja määrab sinu sisselogimisparooli selleks.
- Teise krüpteeritud ketta parooli muutmiseks käivita terminalis `omarchy drive password`.

## Paroolita sudo

Mõnikord soovid, et `sudo` lõpetaks küsimise, kõige sagedamini siis, kui AI agent teeb sinu eest pikka süsteemitööd. _Setup > Security > Passwordless Sudo_ lülitab selle sisse ja see jääb sisse, ka pärast taaskäivitusi, kuni selle välja lülitad. Punane hoiatusikoon asub kogu aeg ülaribal teiste indikaatorite kõrval. Klõpsa seda või käivita käsk uuesti, et paroolita sudo välja lülitada. Terminalist on see `omarchy security passwordless sudo`.

Kui käsk teatab autoriseerimis- või puhastusveast, lahenda see enne uuesti proovimist: viga ei tähenda, et paroolita sudo oleks välja lülitatud.

Ole selle osas selgepilguline: kuni see on sisse lülitatud, saab kõik, mis töötab sinu kasutajana, teha kõike root-kasutajana, ilma et küsitaks. See ongi kogu mõte ja see on ka kogu risk.

## Ketta lukk

TPM 2.0 turvakiibiga arvutil seob _Setup > Security > Disk Lock_ sinu krüpteeritud ketta selle arvutiga. Sisestad käivitamisel ikka sama kettaparooli, kuid see töötab ainult koos kiibiga, nii et keegi, kes ketta välja võtab või selle kopeerib, ei saa seda ainult parooliga avada. Uus install lülitab selle tavaliselt ise sisse, kui arvuti seda toetab, kuid jätab selle välja lülitatuks sinu enda ettevalmistatud krüpteeritud ketta puhul.

Selle sisselülitamine annab sulle taastevõtme, välja arvatud juhul, kui kettal juba on üks. Salvesta see oma paroolihaldurisse: see avab ketta, kui kiip kunagi lähtestatakse või asendatakse. Vali Disk Lock uuesti, et see välja lülitada, mida peaksid tegema enne ketta teise arvutisse viimist või emaplaadi asendamist. Terminalis teeb sama `omarchy security tpm`.

## Paroolita sisselogimine

Mõned masinad peavad käivituma nii, et keegi pole kohal kettaparooli sisestamas: kaugmasin, koduserver või masin, mille oled agendile üle andnud. _Setup > Security > Passwordless Login_ paneb alglaadimiskujutisse võtme, mis ketta avab, nii et masin käivitub otse sinu töölauale. Unerežiimist ärkamine lõpetab samuti parooli küsimise. See jääb sisse, punase hoiatusikooniga ülaribal, kuni klõpsad seda ikooni või käivitad selle uuesti välja lülitamiseks, mis eemaldab võtme kettalt.

Kuni see on sisse lülitatud, ei kaitse krüpteerimine enam masinat kellegi eest, kes selle kaasa võtab: võti liigub sellega kaasa. Lülita see sisse ainult nii kauaks, kui vajad. (Selliste masinate käed-vabad installide kohta vt [järelevalveta installid](06-unattended-installs.md).)

## SSH võtmed

Igal TPM-iga arvutil, turvakiibiga, mis on enamikku sülearvutitesse sisse ehitatud alates 2016. aastast, võib olla oma SSH võti, mis on selle kiibiga seotud. Mitte midagi salajast ei kopeerita kunagi sinu arvutite vahel ja sülearvuti kaotamine tähendab ühe võtme eemaldamist. Käivita `omarchy security ssh key`, et näha selle arvuti avalikku võtit. Esimesel korral loob see ühe.

Võti töötab ilma paroolifraasi või küsimiseta ja selle fail on igal teisel masinal kasutu, nii et seda ei saa ära kopeerida ja mujal kasutada. Programm, mis töötab sinu kasutajana selles arvutis, saab seda töötamise ajal siiski kasutada. TPM võtmed on ECDSA, mitte Ed25519, mida nii GitHub kui ka OpenSSH aktsepteerivad.

TPM-ita arvuti, näiteks Apple Silicon Mac, ei saa Omarchylt võtit. Too oma, koos paroolifraasiga.

Võtme kasutamiseks sinu arvutite vahel logi sisse käsuga `gh auth login`, et SSH menüüs kuvataks Publish ja Revoke.

1. Vali igal arvutil _Setup > Security > SSH > Publish Key to GitHub_ või käivita `omarchy security ssh publish`. See loob võtme, kui seda veel pole, kopeerib selle ja avab GitHubi lehe selle lisamiseks. Pane sellele pealkirjaks arvuti nimi, et saaksid neid eristada. See võimaldab sul ka SSH kaudu `git push` teha.
2. Arvutil, kuhu soovid sisse logida, vali _Setup > Security > SSH > Allow Logins_ ja vali oma võtmete toomine GitHubist.
3. Kui lisad või eemaldad arvuti, vali nendel, kuhu sisse logid, _Setup > Security > SSH > Sync Keys from GitHub_ (või käivita `omarchy security ssh sync`). See lisab vahepeal avaldatud võtmed ja eemaldab need, mille oled GitHubist kustutanud. Käsitsi lisatud võtmeid ei puututa. Iga konto on seotud selle GitHubi konto ID-ga, nii et kui keegi teine kunagi sinu kasutajanime üle võtab, keeldub sünkroonimine nende võtmeid sisse laskmast. Pärast oma konto ümbernimetamist sünkrooni uus nimi.

Arvuti kasutuselt kõrvaldamiseks või kaotatud arvuti ligipääsu katkestamiseks vali _Setup > Security > SSH > Revoke Key on GitHub_ (või käivita `omarchy security ssh revoke`). See avab GitHubi lehe sinu võtmetega ja näitab selle arvuti sõrmejälge, et saaksid õige kustutada, seejärel sünkrooni nagu 3. sammus. Kui kustutad oma GitHubi konto viimase võtme, keeldub sünkroonimine sind välja lukustamast, nii et eemalda selle `github:` rida failist `~/.ssh/authorized_keys` käsitsi.

Kui igal sünkroonitud konto võtmel on juba kohalikud SSH piirangud, salvestab sünkroonimine selle GitHubi konto ID faili `~/.ssh/authorized_keys` kommentaari `# omarchy-ssh-sync`. Eemalda see kommentaar, et sünkroonimine peatada, säilitades samal ajal piiratud võtmed.

GitHub eemaldab võtmed, mida pole sellega aasta jooksul kasutatud. Arvuti, mis logib kunagi sisse ainult sinu teistesse arvutitesse, langeb sel viisil välja ja järgmine sünkroonimine eemaldab selle ligipääsu.

## SSH agent

TPM-iga arvutil käitab Omarchy kohe SSH agenti: TPM agenti, mis hoiab selle arvuti võtit. Teised võtmed, mille lisad käsuga `ssh-add`, lähevad selle taga OpenSSH enda agenti, nii et üks agent teenindab mõlemat ja sisestad võtme paroolifraasi üks kord sisselogimise kohta.

Kui seadistasid varem vanema gcr agendi, jättis Omarchy selle rahule. Vali _Setup > Security > SSH > Switch to TPM_, et üle kolida, seejärel logi välja ja tagasi sisse. See loob selle arvuti võtme ja kui `~/.ssh/config` saadab ssh gcr-i, suunab see selle rea TPM agendile ja säilitab vana faili nimega `~/.ssh/config.bak`. Käivita `ssh-add path/to/private-key` pärast iga sisselogimist, et avada võti, mille gcr varem sinu võtmehoidlast avas.

Kui kasutad SSH jaoks 1Passwordi, saadab selle `IdentityAgent` rida failis `~/.ssh/config` ssh selle arvuti võtmest mööda ja `omarchy security ssh key` ütleb seda. Eemalda see rida, et kasutada TPM võtit, või säilita mõlemad: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` näitab, kuidas lasta TPM agendil jõuda ka 1Passwordi võtmeteni.

## Tulemüür

Tulemüür on vaikimisi sisse lülitatud ja blokeerib kogu sissetuleva liikluse, mõne erandiga:

| Sisse lubatud | Miks |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) failide jagamine |
| Multicast DNS (port 5353) | Võimaldab printeritel ja teistel sinu võrgu seadmetel üksteist leida. See teatab seal ka sinu arvuti nime. |
| Ping, DHCP ja UPnP avastamine | UFW standardsed load, sealhulgas aadressi saamine sinu ruuterilt |
| DNS päringud Docker konteineritelt | Aktsepteeritakse ainult Docker silla aadressil (172.17.0.1), arvuti enda resolveril, Docker poolt konteineritele antavatest privaatsetest aadressivahemikest |

Veel kaks asja on lukus, mille puhul võiksid eeldada, et need on avatud:

- **SSH on välja lülitatud**, kuni lülitad selle sisse valiku _Setup > Security > SSH > Allow Logins_ kaudu, mis autoriseerib sinu SSH võtme, lülitab parooliga sisselogimised välja ja alles seejärel avab pordi 22 (kiiruspiiranguga jõurünnete vastu). _Stop Logins_ samas menüüs lülitab selle uuesti välja.
- **Docker ei saa kogemata porte maailmale avada.** Omarchy kasutab [ufw-docker](https://github.com/chaifeng/ufw-docker) seadistust, et hoida sinu konteinerid avalikuks muutumast.

## Kust sinu tarkvara pärineb

Vaikimisi tugineb Omarchy ainult pakettidele Arch enda core/extra/multilib repositooriumidest (ARM masinatel Arch Linux ARM omadest) ja oma Omarchy Package Repository-st. Saad installida tarkvara AUR-ist, kuid baasinstall ei tee seda. Ainult mõned valikulised installid, nagu kolmandate osapoolte brauserid, tõmbavad AUR-ist.

Omarchy levitaristu (ISO-d, Omarchy paketid, Arch peegel) on majutatud Cloudflare CDN-is, selle DDoS kaitse taga, mis hoiab selle kättesaadavana. Kõik on allkirjastatud, vt [allkirjavõtmed](#signing-keys).

## Kasutatud masina edasiandmine

Kui annad oma masina kellelegi teisele üle, ei pea sa seda uuesti installima. Käivita Omarchy menüüs _Remove > Factory Reset_, sisesta kinnituseks `reset`, sisesta küsimisel oma kettakrüpteerimise parool ja taaskäivita.

See kustutab iga kasutajakonto ja kõik kaustas `/home`, viskab ära kõik paketid ja süsteemimuudatused, mille oled pärast installimist teinud, ja kustutab masina identiteedi: võrguühendused, hostivõtmed ja kõik. Tagasi käivitub esimese käivituse seadistusviisard, mis on valmis uue omaniku jaoks oma nime ja parooli sisestamiseks, mis avab ka ketta, kui see on krüpteeritud.

Kolm asja, mida enne teada:

- See töötab, taastades baas [hetktõmmise](48-system-snapshots.md), mille installer teeb, nii et see on saadaval ainult Omarchy ISO-st installitud masinatel.
- Tehase lähtestamine ei ole turvaline kustutamine. Krüpteerimata kettal kustutab see sinu failid ja krüpteeritud kettal muudab see parooli, ilma seal olnut uuesti krüpteerimata. Kui andmed olid tundlikud, kasuta enne uuesti installimist ja masina üleandmist ketta tootja turvalise kustutamise protseduuri.
- Kui lülitasid Secure Boot sisse, [lülita see välja](#turn-off-secure-boot) enne lähtestamist. Masin, mis viidi Secure Boot jaoks systemd-boot juurde, läheb tagasi oma algse alglaaduri juurde, nii et selle järgmine omanik seadistab Secure Boot algusest peale.

## Allkirjavõtmed

Iga Omarchy ISO ja pakett on allkirjastatud, nii et saad kontrollida, et allalaaditu on see, mille Omarchy avaldas. Kõigi ISO allkirjade ja Omarchy repo pakettide avalik võti on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kontrolli saidil openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakett `omarchy/omarchy-keyring` sisaldab seda samuti ja selle kaudu jõuab sinu masinasse iga tulevane võtmevahetus.

Iga ISO väljalaske allkirja leiad, lisades selle URL-ile `.sig`, näiteks `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` või `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Hiina väljaande ISO-d algavad selle asemel `omarchy-cn`-ga, näiteks `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot paneb sinu arvuti kontrollima, et alglaadur (väike programm, mis Omarchy käivitab) ja kernel on enne nende käivitamist allkirjastatud, nii et alglaadimisel ei saa laadida midagi muudetut. Sa ei vaja seda igapäevaseks kasutamiseks, kuid mõned mängud vajavad, näiteks [Fortnite](23-gaming.md#fortnite).

See töötab enamikul Intel ja AMD PC-del ning UEFI ARM64 masinatel, millel on TPM 2.0, ARM SMMU ja allkirjastatud ARM64 kernel (`linux-omarchy-efi-signed`, näiteks toetatud Snapdragon sülearvutid). See pole saadaval Macidel, Raspberry Pi-l, Steam Deckil ega ARM masinatel, millel puudub TPM 2.0 või UEFI Secure Boot võtmehaldus.

Lihtsaim viis selle seadistamiseks on Omarchy menüüs (`Super + Space`) olev _Setup > Security > Secure Boot_, mis juhendab sind seadistuse läbi ja avaneb pärast iga taaskäivitust uuesti. Kui seda menüüpunkti pole, pole Secure Boot sellel installil saadaval. Allolevad sammud on sama asi käsitsi tehtuna. MSI plaatidel kontrolli ka püsivara eelseadistust sammu 4 juures jaotises [Secure Boot sisselülitamine](#turn-on-secure-boot).

Mitmed sammud toimuvad sinu UEFI seadetes, püsivara seadistuskuval, mida varem nimetati BIOS-iks. `systemctl reboot --firmware-setup` taaskäivitab otse sinna.

### Enne alustamist

Tea, millest loobud:

- Hibernatsioon ei tööta, kui Secure Boot on sisse lülitatud.
- Mõnda vanemat hetktõmmist ei saa taastada.

Seejärel kontrolli igaüht neist:

- **Windows koos BitLockeriga?** [Peata BitLocker](#windows-and-bitlocker) enne, kui muudad midagi oma UEFI seadetes.
- **Ajakohane?** Käivita `omarchy update` ja taaskäivita, kui see palub.
- **TPM 2.0 ja IOMMU sisse lülitatud?** Lülita oma UEFI seadetes sisse **TPM 2.0**, sinu arvuti turvakiip (sageli nimetatud Intel PTT või AMD fTPM), ja **IOMMU**, mis piirab, milleni seadmed mälus jõuavad (Intel VT-d või AMD-Vi).
- **Kas saad Secure Boot võtmed kustutada?** Sinu UEFI seaded peavad seda lubama. Mõned sülearvutid, nagu paljud Razer Blade'id, ei luba ja ei saa veel Secure Boot kasutada.
- **Ikka Limine MBR kettaga?** Enne kui Omarchy saab Secure Boot jaoks systemd-boot juurde lülituda, peab ketas, millel on sinu EFI süsteemipartitsioon, kasutama GPT-d. Lülitus peatub enne muudatuste tegemist, kui leiab MBR-i (`dos`).
- **Milline alglaadur?** Käivita `omarchy boot backend`. Kui see ütleb `limine`, pead kasutama menüüd, mitte allolevaid samme, sest see viib sinu arvuti esmalt systemd-boot juurde, alglaaduri juurde, mida Secure Boot vajab. See võtab kaks taaskäivitust ja seda ei saa tagasi pöörata. Üleviimine kustutab sinu vanemad hetktõmmised ja Windows võib alglaadimismenüüst ära kaduda, nii et veendu enne alustamist, et sinu arvuti enda alglaadimismenüü saab Windowsi käivitada.

### Secure Boot sisselülitamine

1. Kontrolli, kas sinu arvuti on valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kui see ei prindi midagi, oled valmis. Kui see teatab probleemist, paranda see (vt [Tõrkeotsing](#troubleshooting)) ja käivita kontroll uuesti.

2. Kui oled Omarchy Secure Boot juba seadistanud ja selle võtmed alles hoidnud või haldad oma võtmeid `sbctl`-ga, liigu 3. sammu juurde. Kui tugined teistele kohandatud Secure Boot võtmetele, peatu siin ja kontrolli nende võtmete haldajaga. Nende kustutamine võib takistada teise operatsioonisüsteemi käivitumist. Vastasel juhul taaskäivita UEFI seadetesse käsuga `systemctl reboot --firmware-setup`, kustuta kõik Secure Boot võtmed, nagu allolevas tabelis näidatud, seejärel salvesta ja välju.

3. Tagasi Omarchys registreeri Secure Boot võtmed:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 puhul taaskäivita otse UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja määra **Secure Boot** väärtuseks **Enabled** enne Omarchy käivitamist. Esimesel käivitamisel kohe pärast valikut **Clear All Secure Boot Keys** võib HP püsivara äsja registreeritud võtmed üks kord kustutada (isegi otse UEFI-sse sisenemisel); kui UEFI näitab endiselt **Platform Key: Not Enrolled**, välju salvestamata, registreeri veel kord ja seejärel luba UEFI-s **Secure Boot**. Teistel mudelitel taaskäivita tavapäraselt.

4. Enamik arvuteid lülitab Secure Boot pärast seda ise sisse. Kui sinu oma ei tee, lülita see oma UEFI seadetes sisse. ASUS plaatidel määra ka **OS Type** väärtuseks **Windows UEFI Mode**.

   MSI plaatidel, kui sinu UEFI seadetes on valik **Secure Boot Preset**, veendu, et see oleks määratud väärtusele **Maximum Security**, isegi kui Secure Boot lülitus automaatselt sisse. Tee seda enne BitLockeri jätkamist, kui selle peatasid. Eelseadistus **Hardware/OS Compatibility** võib lubada alglaadimiskomponente, mis allkirjakontrollis läbi ei lähe.

5. Kontrolli, et see töötab. Iga rida peaks ütlema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kui peatasid BitLockeri, käivita Windows ja [lülita see tagasi sisse](#windows-and-bitlocker).

### Secure Boot võtmete kustutamine

Vali valik, mis kustutab **kõik** võtmed. Ära vali **Restore Factory Keys**, **Reset All Keys** ega **Reset BIOS Defaults**. Menüünimed erinevad mudeliti, nii et kontrolli oma arvuti juhendit, kui sa seda ei leia.

| Bränd | Kust see leida |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: luba **Custom Mode**, seejärel **Delete All Keys**. Jäta Custom Mode sisse. InsydeH2O _Security_ menüüga mudelitel (näiteks XPS 13 DX13260) määra **Secure Boot** väärtuseks **Enabled**, **Select Secure Mode** väärtuseks **Audit Mode**, seejärel jaotises _Expert Key Management_ luba **Custom Mode** ja määra **Delete all Keys** väärtuseks **YES**; nõustu iga taaskäivitamisel näidatud kinnituskoodiga. Vt [Tõrkeotsing](#troubleshooting). Kui ekraan jääb pärast seda lauaarvutil graafikakaardiga käivitamisel mustaks, ühenda monitor selle asemel emaplaadiga. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Mõnel mudelil **Reset to Setup Mode** ei kustuta neid kõiki. |
| **ASUS** | _Boot > Secure Boot_: määra **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: määra **Secure Boot Mode** väärtuseks **Custom**, lülita välja **Provision Factory Default Keys**, seejärel _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: määra **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Reset to Setup Mode_. Vasta eitavalt, kui see pakub **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: määra **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (või OmniBookil _Boot Options_): **Clear All Secure Boot Keys**, seejärel kinnita taaskäivitamisel. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jäta **Enforce Secure Boot** sisse. |

### Windows ja BitLocker

BitLocker on Windowsi kettakrüpteerimine ja see võib nõuda oma taastevõtit, kui alglaadimisseadistus muutub. Nii et kui kasutad ka Windowsi koos BitLockeriga, peata see Secure Boot seadistamise ajaks. (Peatamisest siin piisab. Omarchy installimine Windowsi kõrvale on teine asi: selleks peab BitLocker olema [täielikult välja lülitatud](04-dual-boot-install.md#bitlocker).)

Esmalt salvesta oma 48-kohaline taastevõti kuhugi mujale kui sellesse arvutisse. Seejärel, enne ühegi UEFI seade muutmist, ava Windowsis administraatorina terminal ja käivita:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kui oled valmis BitLockerit tagasi sisse lülitama, käivita Windows oma arvuti enda alglaadimismenüüst ja käivita see administraatoriterminalis.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot väljalülitamine

1. Kui kasutad Windowsi koos BitLockeriga, [peata see](#windows-and-bitlocker) esmalt.
2. Taaskäivita UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja määra **Secure Boot** väärtuseks **Disabled**.
3. Tagasi Omarchys käivita:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kui peatasid BitLockeri, käivita Windows ja [lülita see tagasi sisse](#windows-and-bitlocker).

### Tõrkeotsing

| Probleem | Lahendus |
|---|---|
| Kontroll mainib DKMS mooduleid | DKMS moodulid on draiverid, mille sinu arvuti ise ehitas, ja Secure Boot ei saa neid laadida. Eemalda nimetatud `-dkms` pakett ja selle järelejäänud kaust kaustas `/var/lib/dkms` või asenda see Omarchy allkirjastatud versiooniga, näiteks `linux-omarchy-nvidia-open` paketi `nvidia-open-dkms` asemel. Xbox kontrollerite jaoks käivita `omarchy install gaming xbox-controllers`. Allkirjastatud draiverid vajavad, et `linux-omarchy` oleks sinu ainus kernel ja et seda ei hoitaks uuendustest tagasi. |
| TPM 2.0 puudub | Lülita oma UEFI seadetes sisse **TPM 2.0** (Intel PTT või AMD fTPM). Kui on PCR panga seade, vali **SHA-256**. |
| IOMMU pole saadaval | Lülita oma UEFI seadetes sisse **Intel VT-d** või **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Käivita `sudo omarchy boot rebuild` ja taaskäivita. |
| `immutable` võtmeviga registreerimisel | Sinu püsivara võis kustutada ainult ühe võtme. Kui seadistad uute võtmetega, kasuta valikut, mis kustutab **kõik** Secure Boot võtmed. |
| Seadistus palub pidevalt võtmeid kustutada või UEFI pakub ainult **Audit Mode** | Mõjutatud Dell püsivara puhul kustuta kõik Secure Boot võtmed ja vali UEFI-s **Audit Mode**. XPS 13 DX13260 InsydeH2O püsivara puhul (_Security_ vahekaart) määra **Secure Boot** väärtuseks **Enabled**, **Select Secure Mode** väärtuseks **Audit Mode**, seejärel jaotises _Expert Key Management_ määra **Custom Mode** väärtuseks **Enabled** ja **Delete all Keys** väärtuseks **YES** ning nõustu taaskäivitamisel näidatud kinnituskoodiga. Secure Boot jõustamine jääb välja, kuni püsivara on Audit Mode režiimis. Käivita Omarchy ja ava _Setup > Security > Secure Boot_. Vali **Re-enroll Secure Boot keys**, kui seda pakutakse, seejärel kinnita **Enable Secure Boot now?** ja järgi viisardi taaskäivitamisjuhiseid. |
| `SecureBoot=0` pärast taaskäivitamist | Lülita **Secure Boot** oma UEFI seadetes sisse. ASUS plaatidel määra ka **OS Type** väärtuseks **Windows UEFI Mode**. |
| `extra signature` viga | Teine tööriist, näiteks `sbctl sign`, allkirjastas Omarchy alglaadimisfailid uuesti. Käivita `sudo omarchy boot secure status` ja kasuta iga `sbctl tracking` real loetletud tee jaoks käsku `sudo sbctl remove-file <path>`. Kui viga nimetab kernelit, installi see uuesti käsuga `sudo pacman -S linux-omarchy`. Kui see nimetab laadurit, käivita `sudo pacman -S systemd-boot-omarchy-signed`. Seejärel käivita `sudo omarchy boot rebuild`. Ära kasuta Omarchy failidel `sbctl sign` käsku. |
| Tehase lähtestamine või hetktõmmise taastamine keeldub töötamast | [Lülita Secure Boot välja](#turn-off-secure-boot) esmalt. |
