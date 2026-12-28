# Turvalisus

Omarchy suhtub turvalisusse äärmiselt tõsiselt. See on mõeldud operatsioonisüsteemina, millega saad teha _Päris Tööd_ _Päris Maailmas_, kus sülearvuti kaotamine ei saa viia turvahädaolukorrani. Karbist võttes, ilma et sa peaksid midagi seadistama:

- **Praegune Omarchy ISO krüpteerib su süsteemi ja failid.** See kasutab LUKS-i, standardset Linuxi kettakrüpteeringut. Su kettaparool kaitseb su faile, kui su arvuti läheb kaduma või varastatakse. Vanemad installid võidi seadistada ilma krüpteeringuta.
- **Tulemüür on sees.** Kogu sissetulev liiklus on blokeeritud, välja arvatud see vähese, mida koduvõrk vajab. Vt [tulemüüri](#the-firewall).
- **Turvaparandused jõuavad kohale kiiresti.** Arch, distributsioon, millele Omarchy on ehitatud, on jooksvalt uuenev distributsioon, nii et iga haavatavuse parandus on saadaval kohe, kui see on pakendatud. Käivita `omarchy update` ja sul on see olemas.
- **Su tarkvara pärineb lühikesest allikate loendist.** Vt [kust su tarkvara pärineb](#where-your-software-comes-from).

Selle peatüki ülejäänud osa räägib sellest, mida sa saad muuta: su paroole, millal masin neid küsib, kuidas masinat edasi anda ja Secure Boot-i. Sõrmejälje ja FIDO2-ga sisselogimise kohta vt [riistvara autentimine](38-hardware-authentication.md).

## Paroolide muutmine

Krüpteeritud installil on kaks parooli: üks avab draivi alglaadimisel, teine on sisselogimiseks ja `sudo` jaoks. Seadistus teeb need samaks ja _Update > Password_ Omarchy menüüs (`Super + Space`) muudab mõlemat koos, nii et need jäävad samaks. See küsib praegust draivi parooli, seejärel uut, muudab draivi oma ja seab seejärel su sisselogimisparooli sellega ühtima.

- Ilma draivikrüpteeringuta masinal muudab see ainult su sisselogimisparooli.
- Kui muutmine katkeb, käivita _Update > Password_ uuesti. See küsib parooli, mis draivi praegu avab, viib muudatuse lõpule ja seab su sisselogimisparooli selleks.
- Teise krüpteeritud draivi parooli muutmiseks käivita terminalis `omarchy drive password`.

## Paroolita sudo

Mõnikord tahad, et `sudo` lõpetaks küsimise, kõige sagedamini siis, kui AI agent teeb su eest pikka süsteemitööd. _Setup > Security > Passwordless Sudo_ lülitab selle sisse ja see jääb sisse, ka pärast taaskäivitusi, kuni sa selle välja lülitad. Hoiatusikoon, enamikus teemades punane, istub kogu aeg ülaribal teiste indikaatorite kõrval. Klõpsa sellel või käivita käsk uuesti, et paroolita sudo välja lülitada. Terminalist on see `omarchy security passwordless sudo`.

Kui käsk annab teada autoriseerimis- või puhastusveast, lahenda see enne uuesti proovimist: viga ei tähenda, et paroolita sudo on väljas.

Ole selle osas selge pilguga: kuni see on sees, saab kõik, mis töötab sinu kasutajana, teha kõike root-ina, ilma et küsitaks. See ongi kogu mõte ja see on ka kogu risk.

## Ketta lukustus

TPM 2.0 turvakiibiga arvutil seob _Setup > Security > Disk Lock_ su krüpteeritud ketta selle arvutiga. Sa sisestad käivitamisel ikka sama kettaparooli, kuid see töötab ainult koos kiibiga, nii et keegi, kes ketta välja võtab või selle kopeerib, ei saa seda ainult parooliga avada. Uus install lülitab selle tavaliselt ise sisse, kui arvuti seda toetab, kuid jätab selle välja lülitatuks krüpteeritud kettal, mille sa ise ette valmistasid.

Selle sisselülitamine annab sulle taastevõtme, välja arvatud juhul, kui kettal on see juba olemas. Salvesta see oma paroolihaldurisse: see avab ketta, kui kiip kunagi lähtestatakse või välja vahetatakse. Vali Disk Lock uuesti, et see välja lülitada, mida sa peaksid tegema enne ketta teise arvutisse viimist või emaplaadi väljavahetamist. Terminalis teeb sama `omarchy security tpm`.

## Paroolita sisselogimine

Mõned masinad peavad käivituma nii, et kedagi pole kettaparooli sisestamas: kaugmasin, koduserver või masin, mille oled agendile andnud. _Setup > Security > Passwordless Login_ paneb alglaadimiskujutisse võtme, mis ketta avab, nii et masin käivitub otse su töölauale. Unerežiimist ärkamine lõpetab samuti su parooli küsimise. See jääb sisse, hoiatusikooniga ülaribal, kuni sa klõpsad sellel ikoonil või käivitad selle uuesti, et see välja lülitada, mis eemaldab võtme kettalt.

Kui see on sees, ei kaitse krüpteering masinat enam selle eest, kes selle kaasa võtab: võti rändab koos sellega. Lülita see sisse ainult nii kauaks, kui sul seda vaja on. (Selliste masinate käed-vabad installide kohta vt [järelevalveta installid](06-unattended-installs.md).)

## SSH võtmed

Igal TPM-iga arvutil, turvakiibiga, mis on enamikku sülearvutitesse sisse ehitatud alates 2016. aastast, saab olla oma SSH võti, mis on selle kiibiga seotud. Midagi salajast ei kopeerita kunagi su arvutite vahel ja sülearvuti kaotamine tähendab ühe võtme eemaldamist. Käivita `omarchy security ssh key`, et näha selle arvuti avalikku võtit. Esimesel korral loob see ühe.

Võti töötab ilma paroolifraasi või küsimiseta ja selle fail on igal teisel masinal kasutu, nii et seda ei saa ära kopeerida ja mujal kasutada. Programm, mis töötab sinuna sellel arvutil, saab seda selle töötamise ajal siiski kasutada. TPM võtmed on ECDSA, mitte Ed25519, mida nii GitHub kui ka OpenSSH aktsepteerivad.

Ilma TPM-ita arvuti, näiteks Apple Silicon Mac, ei saa Omarchy-lt võtit. Too oma, koos paroolifraasiga.

Võtme kasutamiseks oma arvutite vahel logi sisse käsuga `gh auth login`, et SSH menüüs kuvataks Publish ja Revoke.

1. Vali igal arvutil _Setup > Security > SSH > Publish Key to GitHub_ või käivita `omarchy security ssh publish`. See loob võtme, kui seda veel pole, kopeerib selle ja avab GitHubi lehe selle lisamiseks. Pane sellele pealkirjaks arvuti nimi, et sa saaksid neil vahet teha. See võimaldab sul ka SSH kaudu `git push` teha.
2. Arvutil, kuhu tahad sisse logida, vali _Setup > Security > SSH > Allow Logins_ ja vali, et võtmed võetaks GitHubist.
3. Kui lisad arvuti või kõrvaldad selle kasutuselt, vali arvutitel, kuhu sisse logid, _Setup > Security > SSH > Sync Keys from GitHub_ (või käivita `omarchy security ssh sync`). See lisab vahepeal avaldatud võtmed ja eemaldab need, mille oled GitHubist kustutanud. Käsitsi lisatud võtmed jäetakse rahule. Iga konto on kinnitatud selle GitHubi konto ID külge, nii et kui keegi teine kunagi su kasutajanime üle võtab, keeldub sünkroonimine nende võtmeid sisse laskmast. Pärast oma konto ümbernimetamist sünkrooni uue nimega.

Arvuti kasutuselt kõrvaldamiseks või kaotatud arvuti juurdepääsu äravõtmiseks vali _Setup > Security > SSH > Revoke Key on GitHub_ (või käivita `omarchy security ssh revoke`). See avab GitHubi lehe su võtmetega ja näitab selle arvuti sõrmejälge, et sa saaksid õige kustutada, seejärel sünkrooni nagu 3. sammus. Kui kustutad oma GitHubi kontolt viimase võtme, keeldub sünkroonimine, et sind välja ei lukustataks, nii et eemalda selle `github:` rida käsitsi failist `~/.ssh/authorized_keys`.

Kui igal sünkroonitud konto võtmel on juba kohalikud SSH piirangud, salvestab sünkroonimine selle GitHubi konto ID failis `~/.ssh/authorized_keys` kommentaari `# omarchy-ssh-sync`. Eemalda see kommentaar, et sünkroonimine peatada, hoides samal ajal oma piiratud võtmed alles.

GitHub eemaldab võtmed, mida pole sellega aasta jooksul kasutatud. Arvuti, mis logib kunagi sisse ainult su teistesse arvutitesse, langeb sel viisil välja ja järgmine sünkroonimine eemaldab selle juurdepääsu.

## SSH agent

TPM-iga arvutil käitab Omarchy karbist võttes SSH agenti: TPM agenti, mis hoiab selle arvuti võtit. Teised võtmed, mille lisad käsuga `ssh-add`, lähevad edasi selle taga olevasse OpenSSH enda agenti, nii et üks agent teenindab mõlemat ja sa sisestad võtme paroolifraasi ühe korra sisselogimise kohta.

Kui seadistasid varem vanema gcr agendi, jättis Omarchy selle rahule. Üleminekuks vali _Setup > Security > SSH > Switch to TPM_, seejärel logi välja ja tagasi sisse. See loob selle arvuti võtme ja kui `~/.ssh/config` saadab ssh gcr-i, suunab see selle rea TPM agendile ja säilitab vana faili nimega `~/.ssh/config.bak`. Käivita pärast iga sisselogimist `ssh-add path/to/private-key`, et avada võti, mille gcr varem su võtmehoidlast avas.

Kui kasutad SSH jaoks 1Passwordi, saadab selle rida `IdentityAgent` failis `~/.ssh/config` ssh selle arvuti võtmest mööda ja `omarchy security ssh key` ütleb seda. Eemalda see rida, et kasutada TPM võtit, või säilita mõlemad: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` näitab, kuidas lasta TPM agendil jõuda ka 1Passwordi võtmeteni.

## Tulemüür

Tulemüür on vaikimisi sees ja blokeerib kogu sissetuleva liikluse, mõne erandiga:

| Lubatud sisse | Miks |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) failijagamine |
| Multicast DNS (port 5353) | Laseb printeritel ja teistel su võrgus olevatel seadmetel üksteist leida. See kuulutab seal välja ka su arvuti nime. |
| Ping, DHCP ja UPnP avastamine | UFW standardsed load, sealhulgas aadressi saamine su ruuterilt |
| DNS päringud Docker konteineritelt | Aktsepteeritakse ainult Docker silla aadressil (172.17.0.1), arvuti enda resolveril, privaatsetest aadressivahemikest, mille Docker oma konteineritele annab |

Veel kaks asja on lukus, mille puhul võiksid eeldada, et need on avatud:

- **SSH on väljas**, kuni sa selle _Setup > Security > SSH > Allow Logins_ kaudu sisse lülitad, mis autoriseerib su SSH võtme, lülitab parooliga sisselogimised välja ja avab alles seejärel pordi 22 (jõurünnakute vastu kiirusepiiranguga). _Stop Logins_ samas menüüs lülitab selle uuesti välja.
- **Docker ei saa kogemata maailmale porte avada.** Omarchy kasutab [ufw-docker](https://github.com/chaifeng/ufw-docker) seadistust, et su konteinerid ei oleks avalikustatud.

## Kust su tarkvara pärineb

Vaikimisi tugineb Omarchy ainult pakettidele Archi enda core/extra/multilib repositooriumitest (ARM masinatel Arch Linux ARM omadest) ja omaenda Omarchy Package Repository-st. Sa saad installida tarkvara AUR-ist, kuid baasinstall seda ei tee. Ainult mõned valikulised installid, näiteks kolmandate osapoolte brauserid, võtavad AUR-ist.

Omarchy jaotustaristu (ISO-d, Omarchy paketid, Archi peegel) on majutatud Cloudflare CDN-is, selle DDoS kaitse taga, mis hoiab selle kättesaadavana. Kõik on allkirjastatud, vt [allkirjastamisvõtmed](#signing-keys).

## Juba kasutatud masina edasiandmine

Kui annad oma masina kellelegi teisele üle, ei pea sa seda uuesti installima. Käivita Omarchy menüüs _Remove > Factory Reset_, sisesta kinnitamiseks `reset`, sisesta küsimisel oma draivikrüpteeringu parool ja taaskäivita.

See pühib iga kasutajakonto ja kõik failis `/home` oleva, viskab ära kõik paketid ja süsteemimuudatused, mille oled alates installimisest teinud, ning kustutab masina identiteedi: võrguühendused, hostivõtmed ja kõik. Üles tuleb esimeselt alglaadimiselt pärit seadistusviisard, mis on valmis selleks, et uus omanik sisestaks oma nime ja parooli, mis avab ka draivi, kui see on krüpteeritud.

Kolm asja, mida enne teada:

- See töötab paigaldaja tehtud algse [hetktõmmise](48-system-snapshots.md) taastamise teel, nii et see on saadaval ainult masinatel, mis on installitud Omarchy ISO-lt.
- Tehaseseadete taastamine ei ole turvaline kustutamine. Krüpteerimata draivil kustutab see su failid ja krüpteeritud draivil muudab see parooli, ilma seal olnut uuesti krüpteerimata. Kui andmed olid tundlikud, kasuta enne uuesti installimist ja masina üleandmist draivi tootja turvalise kustutamise protseduuri.
- Kui lülitasid Secure Boot-i sisse, [lülita see välja](#turn-off-secure-boot) enne lähtestamist. Masin, mis viidi Secure Boot-i jaoks systemd-boot-ile, läheb tagasi oma algsele alglaadurile, nii et selle järgmine omanik seadistab Secure Boot-i algusest peale.

## Allkirjastamisvõtmed

Iga Omarchy ISO ja pakett on allkirjastatud, nii et sa saad kontrollida, et allalaaditu on see, mille Omarchy avaldas. Kõigi ISO allkirjade ja Omarchy repo pakettide avalik võti on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kontrolli saidil openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakett `omarchy/omarchy-keyring` sisaldab seda samuti ja selle kaudu jõuab iga tulevane võtmemuudatus su masinasse.

Iga ISO väljalaske allkirja leiad, kui lisad selle URL-ile `.sig`, näiteks `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` või `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Hiina väljaande ISO-d algavad selle asemel prefiksiga `omarchy-cn`, näiteks `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot paneb su arvuti enne nende käivitamist kontrollima, et alglaadur (väike programm, mis Omarchy käivitab) ja kernel on allkirjastatud, nii et alglaadimisel ei saa laadida midagi rikutut. Sa ei vaja seda igapäevaseks kasutamiseks, kuid mõned mängud vajavad, näiteks [Fortnite](23-gaming.md#fortnite).

See töötab enamikul Intel ja AMD PC-del ning UEFI ARM64 masinatel, millel on TPM 2.0, ARM SMMU ja allkirjastatud ARM64 kernel (`linux-omarchy-efi-signed`, näiteks toetatud Snapdragon sülearvutid). See pole saadaval Macidel, Raspberry Pi-l, Steam Deckil ega ARM masinatel, millel puudub TPM 2.0 või UEFI Secure Boot võtmehaldus.

Kõige lihtsam viis selle seadistamiseks on _Setup > Security > Secure Boot_ Omarchy menüüs (`Super + Space`), mis juhatab su läbi seadistuse ja avaneb pärast iga taaskäivitust uuesti. Kui seda menüüüksust seal pole, pole Secure Boot sellel installil saadaval. Allolevad sammud on sama asi käsitsi tehtuna. MSI plaatidel kontrolli ka püsivara eelseadistust sammus 4 jaotises [Lülita Secure Boot sisse](#turn-on-secure-boot).

Mitu sammu toimub su UEFI seadetes, püsivara seadistuskuval, mida varem nimetati BIOS-iks. `systemctl reboot --firmware-setup` taaskäivitab otse sinna.

### Enne alustamist

Tea, millest sa loobud:

- Talveuni ei tööta, kui Secure Boot on sees.
- Mõnda vanemat hetktõmmist ei saa taastada.

Seejärel kontrolli igaüht neist:

- **Windows koos BitLockeriga?** [Peata BitLocker](#windows-and-bitlocker) enne, kui muudad oma UEFI seadetes midagi.
- **Ajakohane?** Käivita `omarchy update` ja taaskäivita, kui see palub.
- **TPM 2.0 ja IOMMU sees?** Lülita oma UEFI seadetes sisse **TPM 2.0**, su arvutis olev turvakiip (sageli nimega Intel PTT või AMD fTPM), ja **IOMMU**, mis piirab, milleni seadmed mälus jõuavad (Intel VT-d või AMD-Vi).
- **Kas saad Secure Boot võtmed kustutada?** Su UEFI seaded peavad seda lubama. Mõned sülearvutid, näiteks paljud Razer Blade'id, seda ei tee ega saa Secure Boot-i veel kasutada.
- **Ikka veel Limine'il koos MBR kettaga?** Enne kui Omarchy saab Secure Boot-i jaoks systemd-boot-ile üle minna, peab ketas, millel on su EFI süsteemipartitsioon, kasutama GPT-d. Üleminek peatub enne muudatuste tegemist, kui see leiab MBR-i (`dos`).
- **Milline alglaadur?** Käivita `omarchy boot backend`. Kui see ütleb `limine`, pead allolevate sammude asemel kasutama menüüd, sest see viib su arvuti esmalt systemd-boot-ile, alglaadurile, mida Secure Boot vajab. See võtab kaks taaskäivitust ja seda ei saa tagasi võtta. Üleviimine kustutab su vanemad hetktõmmised ja Windows võib alglaadimismenüüst ära kaduda, nii et veendu enne alustamist, et su arvuti enda alglaadimismenüü saab Windowsi käivitada.

### Lülita Secure Boot sisse

1. Kontrolli, kas su arvuti on valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kui see ei prindi midagi, oled valmis. Kui see annab teada probleemist, paranda see (vt [Veaotsing](#troubleshooting)) ja käivita kontroll uuesti.

2. Kui oled Omarchy Secure Boot-i juba seadistanud ja selle võtmed alles hoidnud või haldad oma võtmeid tööriistaga `sbctl`, liigu edasi 3. sammu juurde. Kui toetud teistele kohandatud Secure Boot võtmetele, peatu siin ja kontrolli sellelt, kes neid võtmeid haldab. Nende kustutamine võib takistada teise operatsioonisüsteemi alglaadimist. Vastasel juhul taaskäivita oma UEFI seadetesse käsuga `systemctl reboot --firmware-setup`, kustuta kõik Secure Boot võtmed, nagu allolevas tabelis näidatud, seejärel salvesta ja välju.

3. Tagasi Omarchys registreeri Secure Boot võtmed:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 puhul taaskäivita käsuga `systemctl reboot --firmware-setup` otse UEFI seadetesse ja sea **Secure Boot** enne Omarchy alglaadimist valikule **Enabled**. Esimesel alglaadimisel kohe pärast toimingut **Clear All Secure Boot Keys** võib HP püsivara äsja registreeritud võtmed üks kord pühkida (isegi otse UEFI-sse sisenemisel); kui UEFI näitab endiselt **Platform Key: Not Enrolled**, välju salvestamata, registreeri veel üks kord ja seejärel luba UEFI-s **Secure Boot**. Teistel mudelitel taaskäivita tavapäraselt.

4. Enamik arvuteid lülitab Secure Boot-i pärast seda ise sisse. Kui sinu oma seda ei tee, lülita see oma UEFI seadetes sisse. ASUS plaatidel sea ka **OS Type** valikule **Windows UEFI Mode**.

   MSI plaatidel, kui su UEFI seadetes on valik **Secure Boot Preset**, veendu, et see on seatud valikule **Maximum Security**, isegi kui Secure Boot lülitus automaatselt sisse. Tee seda enne BitLockeri jätkamist, kui selle peatasid. Eelseadistus **Hardware/OS Compatibility** võib lubada alglaadimiskomponente, mis allkirjakontrolli ei läbi.

5. Kontrolli, et see töötab. Iga rida peaks ütlema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kui peatasid BitLockeri, alglaadi Windowsi ja [lülita see tagasi sisse](#windows-and-bitlocker).

### Secure Boot võtmete kustutamine

Vali valik, mis kustutab **kõik** võtmed. Ära vali valikuid **Restore Factory Keys**, **Reset All Keys** ega **Reset BIOS Defaults**. Menüünimed erinevad mudelite lõikes, nii et kontrolli oma arvuti juhendit, kui sa seda ei leia.

| Bränd | Kust seda leida |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: luba **Custom Mode**, seejärel **Delete All Keys**. Jäta Custom Mode sisse. InsydeH2O _Security_ menüüga mudelitel (näiteks XPS 13 DX13260) sea **Secure Boot** valikule **Enabled**, **Select Secure Mode** valikule **Audit Mode**, seejärel luba jaotises _Expert Key Management_ **Custom Mode** ja sea **Delete all Keys** valikule **YES**; aktsepteeri taaskäivitamisel näidatav kinnituskood. Vt [Veaotsing](#troubleshooting). Kui ekraan jääb pärast seda käivitamisel mustaks graafikakaardiga lauaarvutil, ühenda monitor selle asemel emaplaadi külge. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Mõnel mudelil **Reset to Setup Mode** ei kustuta neid kõiki. |
| **ASUS** | _Boot > Secure Boot_: sea **Secure Boot Mode** valikule **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sea **Secure Boot Mode** valikule **Custom**, lülita välja **Provision Factory Default Keys**, seejärel _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sea **Secure Boot Mode** valikule **Custom**, seejärel _Key Management > Reset to Setup Mode_. Vasta eitavalt, kui see pakub valikut **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sea **Secure Boot Mode** valikule **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (või OmniBookil _Boot Options_): **Clear All Secure Boot Keys**, seejärel kinnita taaskäivitamisel. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jäta **Enforce Secure Boot** sisse. |

### Windows ja BitLocker

BitLocker on Windowsi kettakrüpteering ja see võib nõuda oma taastevõtit, kui alglaadimisseadistus muutub. Nii et kui kasutad ka Windowsi koos BitLockeriga, peata see Secure Boot-i seadistamise ajaks. (Siin piisab peatamisest. Omarchy installimine Windowsi kõrvale on teine asi: selleks peab BitLocker olema [täielikult välja lülitatud](04-dual-boot-install.md#bitlocker).)

Esmalt salvesta oma 48-kohaline taastevõti kuhugi mujale kui sellesse arvutisse. Seejärel ava enne UEFI seadete muutmist Windowsis administraatorina terminal ja käivita:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kui oled valmis BitLockerit tagasi sisse lülitama, käivita Windows oma arvuti enda alglaadimismenüüst ja käivita see administraatori terminalis.

```powershell
manage-bde -protectors -enable C:
```

### Lülita Secure Boot välja

1. Kui kasutad Windowsi koos BitLockeriga, [peata see](#windows-and-bitlocker) esmalt.
2. Taaskäivita käsuga `systemctl reboot --firmware-setup` oma UEFI seadetesse ja sea **Secure Boot** valikule **Disabled**.
3. Tagasi Omarchys käivita:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kui peatasid BitLockeri, alglaadi Windowsi ja [lülita see tagasi sisse](#windows-and-bitlocker).

### Veaotsing

| Probleem | Parandus |
|---|---|
| Kontroll mainib DKMS mooduleid | DKMS moodulid on draiverid, mille su arvuti ise ehitas, ja Secure Boot ei saa neid laadida. Eemalda selle nimetatud pakett `-dkms` ja selle järelejäänud kaust kataloogis `/var/lib/dkms` või asenda see Omarchy allkirjastatud versiooniga, näiteks `linux-omarchy-nvidia-open` paketi `nvidia-open-dkms` asemel. Xboxi kontrollerite jaoks käivita `omarchy install gaming xbox-controllers`. Allkirjastatud draiverid vajavad, et `linux-omarchy` oleks su ainus kernel ega oleks uuendustest tagasi hoitud. |
| TPM 2.0 puudub | Lülita oma UEFI seadetes sisse **TPM 2.0** (Intel PTT või AMD fTPM). Kui seal on PCR panga seade, vali **SHA-256**. |
| IOMMU pole saadaval | Lülita oma UEFI seadetes sisse **Intel VT-d** või **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Käivita `sudo omarchy boot rebuild` ja taaskäivita. |
| Registreerimisel `immutable` võtme viga | Su püsivara võis kustutada ainult ühe võtme. Kui seadistad uute võtmetega, kasuta valikut, mis kustutab **kõik** Secure Boot võtmed. |
| Seadistus palub sul aina võtmeid kustutada või UEFI pakub ainult valikut **Audit Mode** | Mõjutatud Delli püsivaral kustuta kõik Secure Boot võtmed ja vali UEFI-s **Audit Mode**. XPS 13 DX13260 InsydeH2O püsivaral (_Security_ vahekaart) sea **Secure Boot** valikule **Enabled**, **Select Secure Mode** valikule **Audit Mode**, seejärel sea jaotises _Expert Key Management_ **Custom Mode** valikule **Enabled** ja **Delete all Keys** valikule **YES** ning aktsepteeri taaskäivitamisel näidatav kinnituskood. Secure Boot-i jõustamine jääb väljas, kuni püsivara on Audit Mode'is. Alglaadi Omarchy ja ava _Setup > Security > Secure Boot_. Vali **Re-enroll Secure Boot keys**, kui seda pakutakse, seejärel kinnita **Enable Secure Boot now?** ja järgi viisardi taaskäivitamisjuhiseid. |
| `SecureBoot=0` pärast taaskäivitamist | Lülita oma UEFI seadetes sisse **Secure Boot**. ASUS plaatidel sea ka **OS Type** valikule **Windows UEFI Mode**. |
| `extra signature` viga | Teine tööriist, näiteks `sbctl sign`, allkirjastas Omarchy alglaadimisfailid uuesti. Käivita `sudo omarchy boot secure status` ja kasuta iga rea `sbctl tracking` loetletud tee jaoks käsku `sudo sbctl remove-file <path>`. Kui viga nimetab kernelit, installi see uuesti käsuga `sudo pacman -S linux-omarchy`. Kui see nimetab laadurit, käivita `sudo pacman -S systemd-boot-omarchy-signed`. Seejärel käivita `sudo omarchy boot rebuild`. Ära kasuta Omarchy failidel käsku `sbctl sign`. |
| Tehaseseadete taastamine või hetktõmmise taastamine keeldub töötamast | [Lülita Secure Boot välja](#turn-off-secure-boot) esmalt. |
