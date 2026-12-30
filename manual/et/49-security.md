# Turvalisus

Omarchy võtab turvalisust äärmiselt tõsiselt. See on mõeldud olema operatsioonisüsteem, mida saad kasutada _päris töö_ tegemiseks _päris maailmas_, kus sülearvuti kaotamine ei saa viia turvalisushädaolukorrani. Karbist võttes, ilma et peaksid midagi seadistama:

- **Praegune Omarchy ISO krüpteerib su süsteemi ja failid.** See kasutab LUKS-i, standardset Linuxi kettakrüpteerimist. Kui su arvuti kaob või varastatakse, kaitseb kettaparool su faile. Vanemad paigaldused võidi seadistada ilma krüpteerimiseta.
- **Tulemüür on sees.** Kogu sissetulev liiklus on blokeeritud, välja arvatud see vähese, mida koduvõrk vajab. Vaata [tulemüüri](#the-firewall).
- **Turvaparandused jõuavad kohale kiiresti.** Arch, distributsioon, millele Omarchy on ehitatud, on jooksvalt uuenev distributsioon, nii et iga haavatavuse parandus on saadaval kohe, kui see on pakendatud. Käivita `omarchy update` ja sul on see olemas.
- **Su tarkvara pärineb lühikesest allikate loendist.** Vaata [kust su tarkvara pärineb](#where-your-software-comes-from).

Selle peatüki ülejäänud osa käsitleb seda, mida saad muuta: su paroole, millal masin neid küsib, kuidas masin edasi anda ja Secure Booti. Sõrmejälje- ja FIDO2-sisselogimise kohta vaata [riistvaralist autentimist](38-hardware-authentication.md).

## Paroolide muutmine

Krüpteeritud paigaldusel on kaks parooli: üks avab ketta alglaadimisel, teine on sisselogimiseks ja `sudo` jaoks. Seadistamine teeb need samaks ning _Update > Password_ Omarchy menüüs (`Super + Space`) muudab mõlemat koos, nii et need jäävad samaks. See küsib praegust kettaparooli, seejärel uut, muudab ketta oma ja seab seejärel su sisselogimisparooli sellega ühtima.

- Ilma kettakrüpteerimiseta masinal muudab see ainult su sisselogimisparooli.
- Kui muutmine katkeb, käivita _Update > Password_ uuesti. See küsib parooli, mis ketta nüüd avab, viib muudatuse lõpule ja seab su sisselogimisparooli selleks.
- Teise krüpteeritud ketta parooli muutmiseks käivita terminalis `omarchy drive password`.

## Paroolita sudo

Mõnikord tahad, et `sudo` lõpetaks küsimise, kõige sagedamini siis, kui AI agent teeb su eest pikka süsteemitööd. _Setup > Security > Passwordless Sudo_ lülitab selle sisse ja see jääb sisse, ka taaskäivituste järel, kuni selle välja lülitad. Hoiatusikoon, enamikus teemades punane, istub kogu aeg ülaribal teiste indikaatorite kõrval. Klõpsa seda või käivita käsk uuesti, et paroolita sudo välja lülitada. Terminalist on see `omarchy security passwordless sudo`.

Kui käsk teatab autoriseerimis- või puhastusveast, lahenda see enne uuesti proovimist: viga ei tähenda, et paroolita sudo on väljas.

Ole selle puhul selgepilguline: kui see on sees, saab kõik, mis töötab sinu kasutajana, teha kõike root-kasutajana, ilma et küsitaks. See ongi kogu mõte ja see on ka kogu risk.

## Ketta lukustus

TPM 2.0 turvakiibiga arvutil seob _Setup > Security > Disk Lock_ su krüpteeritud ketta selle arvutiga. Sisestad käivitamisel endiselt sama kettaparooli, kuid see töötab ainult koos kiibiga, nii et keegi, kes võtab ketta välja või kopeerib selle, ei saa seda ainult parooliga avada. Uus paigaldus lülitab selle tavaliselt ise sisse, kui arvuti seda toetab, kuid jätab selle välja krüpteeritud kettal, mille valmistasid ise ette.

Selle sisselülitamine annab sulle taastevõtme, välja arvatud juhul, kui kettal juba on üks. Salvesta see oma paroolihaldurisse: see avab ketta, kui kiip kunagi lähtestatakse või asendatakse. Vali selle väljalülitamiseks uuesti Disk Lock, mida peaksid tegema enne ketta teise arvutisse viimist või emaplaadi asendamist. Terminalis teeb sama `omarchy security tpm`.

## Paroolita sisselogimine

Mõni masin peab käivituma nii, et keegi pole kohal kettaparooli sisestamas: kaugmasin, koduserver või masin, mille oled agendile andnud. _Setup > Security > Passwordless Login_ paneb ketta avava võtme alglaadimiskujutisse, nii et masin laadib otse su töölauale. Unerežiimist ärkamine lõpetab samuti parooli küsimise. See jääb sisse, koos hoiatusikooniga ülaribal, kuni klõpsad seda ikooni või käivitad selle uuesti, et see välja lülitada, mis eemaldab võtme kettalt.

Kui see on sees, ei kaitse krüpteerimine masinat enam selle eest, kes selle võtab: võti rändab koos sellega. Lülita see sisse ainult nii kauaks, kui seda vajad. (Selliste masinate käed-vabad paigalduste kohta vaata [järelevalveta paigaldusi](06-unattended-installs.md).)

## SSH võtmed

Igal arvutil, millel on TPM, enamikku sülearvutitesse alates 2016. aastast sisseehitatud turvakiip, võib olla oma SSH võti, mis on selle kiibiga seotud. Mitte midagi salajast ei kopeerita kunagi su arvutite vahel ja sülearvuti kaotamine tähendab ühe võtme eemaldamist. Käivita `omarchy security ssh key`, et näha selle arvuti avalikku võtit. Esimesel korral loob see ühe.

Võti töötab ilma paroolifraasi või küsimiseta ja selle fail on igas teises masinas kasutu, nii et seda ei saa ära kopeerida ja mujal kasutada. Programm, mis töötab selles arvutis sinuna, saab seda töötamise ajal endiselt kasutada. TPM-i võtmed on ECDSA, mitte Ed25519, mida nii GitHub kui ka OpenSSH aktsepteerivad.

Ilma TPM-ita arvuti, näiteks Apple Silicon Mac, ei saa Omarchylt võtit. Too oma, koos paroolifraasiga.

Võtme kasutamiseks oma arvutite vahel logi sisse käsuga `gh auth login`, et SSH menüüs kuvataks Publish ja Revoke.

1. Vali igas arvutis _Setup > Security > SSH > Publish Key to GitHub_ või käivita `omarchy security ssh publish`. See loob võtme, kui seda veel pole, kopeerib selle ja avab GitHubi lehe selle lisamiseks. Pane sellele pealkirjaks arvuti nimi, et saaksid neid eristada. See võimaldab sul ka SSH kaudu `git push` teha.
2. Arvutil, kuhu tahad sisse logida, vali _Setup > Security > SSH > Allow Logins_ ja vali oma võtmete haaramine GitHubist.
3. Kui lisad või eemaldad arvuti, vali _Setup > Security > SSH > Sync Keys from GitHub_ (või käivita `omarchy security ssh sync`) nendel, kuhu sisse logid. See lisab pärast seda avaldatud võtmed ja eemaldab need, mille oled GitHubist kustutanud. Käsitsi lisatud võtmed jäetakse rahule. Iga konto on kinnitatud selle GitHubi konto ID külge, nii et kui keegi teine kunagi su kasutajanime üle võtab, keeldub sünkroonimine, selle asemel et lasta nende võtmed sisse. Pärast oma konto ümbernimetamist sünkrooni uus nimi.

Arvuti kasutuselt kõrvaldamiseks või kaotatud arvuti äralõikamiseks vali _Setup > Security > SSH > Revoke Key on GitHub_ (või käivita `omarchy security ssh revoke`). See avab GitHubi lehe su võtmetega ja näitab selle arvuti sõrmejälge, et saaksid õige kustutada, seejärel sünkrooni nagu 3. sammus. Kui kustutad oma GitHubi kontol viimase võtme, keeldub sünkroonimine, selle asemel et sind välja lukustada, nii et eemalda selle `github:` rida failist `~/.ssh/authorized_keys` käsitsi.

Kui igal võtmel sünkroonitud kontol on juba kohalikud SSH piirangud, salvestab sünkroonimine selle GitHubi konto ID faili `~/.ssh/authorized_keys` kommentaari `# omarchy-ssh-sync`. Eemalda see kommentaar, et sünkroonimine lõpetada, säilitades samal ajal oma piiratud võtmed.

GitHub eemaldab võtmed, mida pole sellega aasta jooksul kasutatud. Arvuti, mis logib kunagi sisse ainult su teistesse arvutitesse, langeb sel viisil välja ja järgmine sünkroonimine eemaldab selle juurdepääsu.

## SSH agent

TPM-iga arvutil käitab Omarchy karbist võttes SSH agenti: TPM agenti, mis hoiab selle arvuti võtit. Teised võtmed, mille lisad käsuga `ssh-add`, lähevad edasi OpenSSH enda agenti selle taga, nii et üks agent teenindab mõlemat ja sisestad võtme paroolifraasi üks kord sisselogimise kohta.

Kui seadistasid varem vanema gcr agendi, jättis Omarchy selle rahule. Üleminekuks vali _Setup > Security > SSH > Switch to TPM_, seejärel logi välja ja tagasi sisse. See loob selle arvuti võtme ja kui `~/.ssh/config` saadab ssh gcr-i, suunab see selle rea TPM agendile ja säilitab vana faili nimega `~/.ssh/config.bak`. Käivita pärast iga sisselogimist `ssh-add path/to/private-key`, et avada võti, mille gcr varem su võtmehoidlast avas.

Kui kasutad SSH jaoks 1Passwordi, saadab selle `IdentityAgent` rida failis `~/.ssh/config` ssh sellest arvuti võtmest mööda ja `omarchy security ssh key` ütleb seda. Eemalda see rida TPM võtme kasutamiseks või säilita mõlemad: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` näitab, kuidas lasta TPM agendil jõuda ka 1Passwordi võtmeteni.

## Tulemüür

Tulemüür on vaikimisi sees ja blokeerib kogu sissetuleva liikluse, mõne erandiga:

| Sisse lubatud | Miks |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) failijagamine |
| Multicast DNS (port 5353) | Võimaldab printeritel ja teistel seadmetel su võrgus üksteist leida. See teatab seal ka su arvuti nime. |
| Ping, DHCP ja UPnP avastamine | UFW standardsed load, sealhulgas aadressi saamine su ruuterilt |
| DNS päringud Docker konteineritelt | Aktsepteeritakse ainult Docker silla aadressil (172.17.0.1), arvuti enda resolveril, privaatsetest aadressivahemikest, mille Docker oma konteineritele annab |

Veel kaks asja on lukustatud, mille puhul võiksid eeldada, et need on avatud:

- **SSH on väljas**, kuni lülitad selle sisse _Setup > Security > SSH > Allow Logins_ kaudu, mis autoriseerib su SSH võtme, lülitab parooliga sisselogimised välja ja avab alles seejärel pordi 22 (jõurünnakute vastu kiirusepiiranguga). _Stop Logins_ samas menüüs lülitab selle uuesti välja.
- **Docker ei saa kogemata porti maailmale avada.** Omarchy kasutab [ufw-docker](https://github.com/chaifeng/ufw-docker) seadistust, et hoida su konteinerid paljastamata.

## Kust su tarkvara pärineb

Vaikimisi tugineb Omarchy ainult pakettidele Archi enda core/extra/multilib hoidlatest (ARM masinatel Arch Linux ARM-i omadest) ja oma Omarchy Package Repositoryst. Saad paigaldada tarkvara AUR-ist, kuid põhipaigaldus seda ei tee. Ainult mõni valikuline paigaldus, näiteks kolmanda osapoole brauserid, tõmbab AUR-ist.

Omarchy jaotustaristu (ISO-d, Omarchy paketid, Archi peegel) asub Cloudflare'i CDN-is, selle DDoS kaitse taga, mis hoiab selle kättesaadavana. Kõik on allkirjastatud, vaata [allkirjastamisvõtmeid](#signing-keys).

## Kasutatud masina edasiandmine

Kui annad oma masina kellelegi teisele üle, ei pea sa seda uuesti paigaldama. Käivita Omarchy menüüs _Remove > Factory Reset_, sisesta kinnitamiseks `reset`, sisesta küsimisel oma ketta krüpteerimisparool ja taaskäivita.

See pühib iga kasutajakonto ja kõik failis `/home`, viskab ära kõik paketid ja süsteemimuudatused, mille oled pärast paigaldamist teinud, ning kustutab masina identiteedi: võrguühendused, hostivõtmed ja kõik. Üles tuleb esimesest alglaadimisest pärit seadistusviisard, mis on valmis selle uue omaniku jaoks oma nime ja parooli sisestamiseks, mis avab ka ketta, kui see on krüpteeritud.

Kolm asja, mida enne teada:

- See töötab paigaldaja tehtud algseisundi [hetktõmmise](48-system-snapshots.md) taastamisega, nii et see on saadaval ainult masinatel, mis on paigaldatud Omarchy ISO-lt.
- Tehase lähtestamine ei ole turvaline kustutamine. Krüpteerimata kettal kustutab see su failid ja krüpteeritud kettal muudab see parooli ilma seal olnut uuesti krüpteerimata. Kui andmed olid tundlikud, kasuta enne uuesti paigaldamist ja masina üleandmist ketta tootja turvalise kustutamise protseduuri.
- Kui lülitasid Secure Booti sisse, [lülita see välja](#turn-off-secure-boot) enne lähtestamist. Masin, mis viidi Secure Booti jaoks systemd-booti, läheb tagasi oma algsele alglaadurile, nii et selle järgmine omanik seadistab Secure Booti algusest peale.

## Allkirjastamisvõtmed

Iga Omarchy ISO ja pakett on allkirjastatud, nii et saad kontrollida, et allalaaditu on see, mille Omarchy avaldas. Avalik võti kõigi ISO allkirjade ja Omarchy hoidla pakettide jaoks on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kontrolli saidil openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakett `omarchy/omarchy-keyring` sisaldab seda samuti ja nii jõuab iga tulevane võtmemuudatus su masinasse.

Iga ISO väljalaske allkirja leiad, lisades selle URL-ile `.sig`, näiteks `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` või `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Hiina väljaande ISO-d algavad selle asemel `omarchy-cn`-ga, näiteks `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot paneb su arvuti enne nende käivitamist kontrollima, et alglaadur (väike programm, mis Omarchy käivitab) ja kernel on allkirjastatud, nii et alglaadimisel ei saa laadida midagi rikutut. Igapäevaseks kasutamiseks sa seda ei vaja, kuid mõni mäng vajab, näiteks [Fortnite](23-gaming.md#fortnite).

See töötab enamikul Intel ja AMD PC-del ning UEFI ARM64 masinatel, millel on TPM 2.0, ARM SMMU ja allkirjastatud ARM64 kernel (`linux-omarchy-efi-signed`, näiteks toetatud Snapdragon sülearvutid). See pole saadaval Macidel, Raspberry Pi-l, Steam Deckil ega ARM masinatel, millel puudub TPM 2.0 või UEFI Secure Boot võtmehaldus.

Lihtsaim viis selle seadistamiseks on _Setup > Security > Secure Boot_ Omarchy menüüs (`Super + Space`), mis juhendab sind seadistamisel ja avaneb pärast iga taaskäivitust uuesti. Kui seda menüüüksust seal pole, pole Secure Boot sellel paigaldusel saadaval. Allolevad sammud on sama asi käsitsi tehtuna. MSI plaatidel kontrolli ka püsivara eelseadistust [Secure Booti sisselülitamise](#turn-on-secure-boot) 4. sammus.

Mitmed sammud toimuvad su UEFI seadetes, püsivara seadistusekraanil, mida varem nimetati BIOS-iks. `systemctl reboot --firmware-setup` taaskäivitab otse sinna.

### Enne alustamist

Tea, millest loobud:

- Talveuni ei tööta, kui Secure Boot on sees.
- Mõnda vanemat hetktõmmist ei saa taastada.

Seejärel kontrolli kõiki neid:

- **Windows koos BitLockeriga?** [Peata BitLocker](#windows-and-bitlocker) enne, kui muudad midagi oma UEFI seadetes.
- **Ajakohane?** Käivita `omarchy update` ja taaskäivita, kui see sind palub.
- **TPM 2.0 ja IOMMU sees?** Lülita oma UEFI seadetes sisse **TPM 2.0**, su arvutis olev turvakiip (sageli nimetatud Intel PTT või AMD fTPM), ja **IOMMU**, mis piirab, milleni seadmed mälus jõuavad (Intel VT-d või AMD-Vi).
- **Kas saad Secure Booti võtmed kustutada?** Su UEFI seaded peavad seda lubama. Mõni sülearvuti, näiteks paljud Razer Blade'id, ei luba ja ei saa Secure Booti veel kasutada.
- **Ikka Limine'il koos MBR kettaga?** Enne, kui Omarchy saab Secure Booti jaoks systemd-bootile lülituda, peab ketas, millel on su EFI süsteemipartitsioon, kasutama GPT-d. Lülitus peatub enne muudatuste tegemist, kui leiab MBR-i (`dos`).
- **Milline alglaadur?** Käivita `omarchy boot backend`. Kui see ütleb `limine`, pead kasutama menüüd, mitte allolevaid samme, sest see viib su arvuti esmalt systemd-booti, alglaadurile, mida Secure Boot vajab. See võtab kaks taaskäivitust ja seda ei saa tagasi võtta. Üleviimine kustutab su vanemad hetktõmmised ja Windows võib alglaadimismenüüst kaduda, nii et veendu enne alustamist, et su arvuti enda alglaadimismenüü saab Windowsi käivitada.

### Secure Booti sisselülitamine

1. Kontrolli, kas su arvuti on valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kui see ei prindi midagi, oled valmis. Kui see teatab probleemist, paranda see (vaata [Tõrkeotsingut](#troubleshooting)) ja käivita kontroll uuesti.

2. Kui oled Omarchy Secure Booti juba seadistanud ja selle võtmed säilitanud või haldad oma võtmeid `sbctl`-ga, jäta vahele 3. sammuni. Kui tugined teistele kohandatud Secure Booti võtmetele, peatu siin ja kontrolli nendega, kes neid võtmeid haldavad. Nende muutmine võib peatada teise operatsioonisüsteemi alglaadimise. Muul juhul taaskäivita oma UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja järgi Setup Mode'i sisenemiseks allpool oma püsivara samme. Salvesta oma lõplikud muudatused ja laadi Omarchy.

3. Tagasi Omarchys registreeri Secure Booti võtmed:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 puhul taaskäivita otse UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja sea **Secure Boot** enne Omarchy laadimist valikule **Enabled**. Esimesel alglaadimisel kohe pärast valikut **Clear All Secure Boot Keys** võib HP püsivara äsja registreeritud võtmed ühe korra pühkida (isegi otse UEFI-sse sisenedes); kui UEFI näitab endiselt **Platform Key: Not Enrolled**, välju salvestamata, registreeri veel kord ja luba seejärel UEFIs **Secure Boot**. Teistel mudelitel taaskäivita tavapäraselt.

4. Enamik arvuteid lülitab Secure Booti pärast seda ise sisse. Kui sinu oma ei tee seda, lülita see oma UEFI seadetes sisse. ASUS plaatidel sea ka **OS Type** valikule **Windows UEFI Mode**.

   MSI plaatidel veendu, et kui su UEFI seadetes on valik **Secure Boot Preset**, on see seatud valikule **Maximum Security**, isegi kui Secure Boot lülitus automaatselt sisse. Tee seda enne BitLockeri jätkamist, kui selle peatasid. Eelseadistus **Hardware/OS Compatibility** võib lubada alglaadimiskomponente, mis allkirjakontrollis läbi ei lähe.

5. Kontrolli, et see töötab. Iga rida peaks ütlema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kui peatasid BitLockeri, laadi Windowsi ja [lülita see tagasi sisse](#windows-and-bitlocker).

### Secure Booti võtmete kustutamine

Setup Mode'i sisenemiseks kasuta oma püsivara samme. Teistel brändidel vali valik, mis kustutab **kõik** Secure Booti võtmed. Vali **Restore Factory Keys** ainult siis, kui need sammud seda nõuavad. Väldi valikuid **Reset All Keys** ja **Reset BIOS Defaults**. Menüünimed erinevad mudelite vahel, nii et kontrolli oma arvuti juhendit, kui valikut ei leia.

| Bränd | Kust selle leiad |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: luba **Custom Mode**, seejärel **Delete All Keys**. Jäta Custom Mode sisse. InsydeH2O _Security_ menüüga mudelitel (näiteks XPS 13 DX13260) sea **Secure Boot** valikule **Enabled**, **Select Secure Mode** valikule **Audit Mode**, seejärel luba _Expert Key Management_ all **Custom Mode** ja sea **Delete all Keys** valikule **YES**; aktsepteeri taaskäivitamisel näidatavat kinnituskoodi. Vaata [Tõrkeotsingut](#troubleshooting). Kui ekraan jääb pärast seda käivitamisel lauaarvutil koos graafikakaardiga mustaks, ühenda monitor selle asemel emaplaadiga. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Mõnel mudelil **Reset to Setup Mode** ei kustuta neid kõiki. |
| **ASUS** | _Boot > Secure Boot_: sea **Secure Boot Mode** valikule **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sea **Secure Boot Mode** valikule **Custom**, lülita välja **Provision Factory Default Keys**, seejärel _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sea **Secure Boot Mode** valikule **Custom**, seejärel _Key Management > Reset to Setup Mode_. Vasta ei, kui see pakub **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sea **Secure Boot Mode** valikule **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (või OmniBookil _Boot Options_): **Clear All Secure Boot Keys**, seejärel kinnita taaskäivitamisel. |
| **Framework** | _Security > Secure Boot > PK Options_: kustuta ainult **Platform Key (PK)**. Jäta **Enforce Secure Boot** PK kustutamise ajal nii, nagu see on. Väldi valikut **Erase all Secure Boot Settings**, mis võib mõjutatud püsivaral Secure Booti oleku Linuxi eest peita. Kui kustutasid võtmed juba, lülita **Enforce Secure Boot** välja, vali **Restore Secure Boot to Factory Settings**, seejärel salvesta ja laadi Omarchy üks kord. Naase püsivarasse, et PK kustutada ja jäta **Enforce Secure Boot** välja, kuni Omarchy oma võtmed registreerib. Pärast registreerimist ja taaskäivitamist lülita UEFIs **Enforce Secure Boot** tagasi sisse, kui Secure Boot jääb välja. |

### Windows ja BitLocker

BitLocker on Windowsi kettakrüpteerimine ja see võib nõuda oma taastevõtit, kui alglaadimisseadistus muutub. Nii et kui kasutad ka Windowsi koos BitLockeriga, peata see Secure Booti seadistamise ajaks. (Peatamisest siin piisab. Omarchy paigaldamine Windowsi kõrvale on erinev: selleks tuleb BitLocker [täielikult välja lülitada](04-dual-boot-install.md#bitlocker).)

Esmalt salvesta oma 48-kohaline taastevõti kuhugi mujale kui sellesse arvutisse. Seejärel ava enne UEFI seadete muutmist Windowsis administraatorina terminal ja käivita:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kui oled valmis BitLockeri tagasi sisse lülitama, käivita Windows oma arvuti enda alglaadimismenüüst ja käivita see administraatori terminalis.

```powershell
manage-bde -protectors -enable C:
```

### Secure Booti väljalülitamine

1. Kui kasutad Windowsi koos BitLockeriga, [peata see](#windows-and-bitlocker) esmalt.
2. Taaskäivita oma UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja sea **Secure Boot** valikule **Disabled**.
3. Tagasi Omarchys käivita:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kui peatasid BitLockeri, laadi Windowsi ja [lülita see tagasi sisse](#windows-and-bitlocker).

### Tõrkeotsing

| Probleem | Lahendus |
|---|---|
| Kontroll mainib DKMS mooduleid | DKMS moodulid on draiverid, mille su arvuti ise ehitas, ja Secure Boot ei saa neid laadida. Eemalda selle nimetatud `-dkms` pakett ja selle järelejäänud kaust kataloogis `/var/lib/dkms` või asenda see Omarchy allkirjastatud versiooniga, näiteks `linux-omarchy-nvidia-open` paketi `nvidia-open-dkms` jaoks. Xboxi kontrollerite jaoks käivita `omarchy install gaming xbox-controllers`. Allkirjastatud draiverid vajavad, et `linux-omarchy` oleks su ainus kernel ja et seda ei hoitaks uuendustest tagasi. |
| TPM 2.0 puudub | Lülita oma UEFI seadetes sisse **TPM 2.0** (Intel PTT või AMD fTPM). Kui seal on PCR panga seadistus, vali **SHA-256**. |
| IOMMU pole saadaval | Lülita oma UEFI seadetes sisse **Intel VT-d** või **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Käivita `sudo omarchy boot rebuild` ja taaskäivita. |
| `immutable` võtmeviga registreerimise ajal | Olemasolev püsivaravõti võib registreerimist blokeerida. Kui seadistad uute võtmetega, järgi Setup Mode'i sisenemiseks [oma püsivara juhiseid](#clearing-secure-boot-keys). |
| Seadistus palub sul pidevalt võtmed kustutada või UEFI pakub ainult **Audit Mode** | Mõjutatud Delli püsivaral kustuta kõik Secure Booti võtmed ja vali UEFIs **Audit Mode**. XPS 13 DX13260 InsydeH2O püsivaral (_Security_ vahekaart) sea **Secure Boot** valikule **Enabled**, **Select Secure Mode** valikule **Audit Mode**, seejärel sea _Expert Key Management_ all **Custom Mode** valikule **Enabled** ja **Delete all Keys** valikule **YES** ning aktsepteeri taaskäivitamisel näidatavat kinnituskoodi. Secure Booti jõustamine jääb välja, kui püsivara on Audit Mode'is. Laadi Omarchy ja ava _Setup > Security > Secure Boot_. Vali **Re-enroll Secure Boot keys**, kui seda pakutakse, seejärel kinnita **Enable Secure Boot now?** ja järgi viisardi taaskäivitamisjuhiseid. |
| `SecureBoot=0` pärast taaskäivitamist | Lülita oma UEFI seadetes sisse **Secure Boot**. ASUS plaatidel sea ka **OS Type** valikule **Windows UEFI Mode**. |
| `extra signature` viga | Teine tööriist, näiteks `sbctl sign`, allkirjastas Omarchy alglaadimisfailid uuesti. Käivita `sudo omarchy boot secure status` ja kasuta iga `sbctl tracking` real loetletud tee jaoks käsku `sudo sbctl remove-file <path>`. Kui viga nimetab kernelit, paigalda see uuesti käsuga `sudo pacman -S linux-omarchy`. Kui see nimetab laadurit, käivita `sudo pacman -S systemd-boot-omarchy-signed`. Seejärel käivita `sudo omarchy boot rebuild`. Ära kasuta Omarchy failidel käsku `sbctl sign`. |
| Tehase lähtestamine või hetktõmmise taastamine keeldub töötamast | [Lülita Secure Boot välja](#turn-off-secure-boot) esmalt. |
