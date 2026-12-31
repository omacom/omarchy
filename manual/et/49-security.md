# Turvalisus

Omarchy suhtub turvalisusse äärmiselt tõsiselt. See on mõeldud operatsioonisüsteemina, mida saate kasutada _päris töö_ tegemiseks _päris maailmas_, kus sülearvuti kaotamine ei saa viia turvahädaolukorrani. Kohe karbist võttes, ilma et peaksite midagi seadistama:

- **Praegune Omarchy ISO krüpteerib teie süsteemi ja failid.** See kasutab LUKS-i, standardset Linuxi kettakrüpteerimist. Teie kettaparool kaitseb teie faile, kui teie arvuti kaob või varastatakse. Vanemad installid võivad olla seadistatud ilma krüpteerimiseta.
- **Tulemüür on sisse lülitatud.** Kogu sissetulev liiklus on blokeeritud, välja arvatud vähesed asjad, mida koduvõrk vajab. Vt [tulemüüri](#the-firewall).
- **Turvaparandused jõuavad kohale kiiresti.** Arch, distributsioon, millele Omarchy on ehitatud, on pidevalt uuenev distributsioon, nii et iga haavatavuse parandus on saadaval kohe, kui see on pakendatud. Käivitage `omarchy update` ja see on teil olemas.
- **Teie tarkvara pärineb lühikesest allikate loendist.** Vt [kust teie tarkvara pärineb](#where-your-software-comes-from).

Selle peatüki ülejäänud osa käsitleb seda, mida saate muuta: teie paroole, seda, millal masin neid küsib, kuidas masinat edasi anda, ja Secure Booti. Sõrmejälje ja FIDO2-ga sisselogimise kohta vt [riistvaralist autentimist](38-hardware-authentication.md).

## Paroolide muutmine

Krüpteeritud installil on kaks parooli: üks avab draivi käivitamisel, teine on sisselogimiseks ja `sudo` jaoks. Seadistus teeb need samaks ja Omarchy menüüs (`Super + Space`) olev _Update > Password_ muudab mõlemat koos, nii et need jäävad samaks. See küsib praegust draivi parooli, seejärel uut, muudab draivi oma ja seab seejärel teie sisselogimisparooli sellega vastavusse.

- Ilma draivi krüpteerimiseta masinal muudab see ainult teie sisselogimisparooli.
- Kui muutmine katkeb, käivitage uuesti _Update > Password_. See küsib parooli, mis draivi praegu avab, viib muutmise lõpule ja seab teie sisselogimisparooli selleks.
- Teise krüpteeritud draivi parooli muutmiseks käivitage terminalis `omarchy drive password`.

## Paroolita sudo

Mõnikord soovite, et `sudo` lõpetaks küsimise, kõige sagedamini siis, kui AI agent teeb teie eest pikka süsteemitööd. _Setup > Security > Passwordless Sudo_ lülitab selle sisse ja see jääb sisse, ka taaskäivituste korral, kuni selle välja lülitate. Hoiatusikoon, enamikus teemades punane, asub kogu aeg ülemisel ribal teiste näidikute kõrval. Paroolita sudo väljalülitamiseks klõpsake sellel või käivitage käsk uuesti. Terminalist on see `omarchy security passwordless sudo`.

Kui käsk teatab autoriseerimis- või puhastusveast, lahendage see enne uuesti proovimist: viga ei tähenda, et paroolita sudo oleks välja lülitatud.

Olge selle osas selge pilguga: kuni see on sisse lülitatud, saab kõik, mis töötab teie kasutajana, teha kõike root-kasutajana, ilma et küsitaks. See ongi kogu mõte ja see on ka kogu risk.

## Ketta lukustus

TPM 2.0 turvakiibiga arvutis seob _Setup > Security > Disk Lock_ teie krüpteeritud ketta selle arvutiga. Sisestate käivitamisel endiselt sama kettaparooli, kuid see töötab ainult koos kiibiga, nii et keegi, kes ketta välja võtab või selle kopeerib, ei saa seda ainult parooliga avada. Uus install lülitab selle tavaliselt ise sisse, kui arvuti seda toetab, kuid jätab selle välja lülitatuks teie enda ettevalmistatud krüpteeritud ketta puhul.

Selle sisselülitamine annab teile taastevõtme, välja arvatud juhul, kui kettal juba on üks. Salvestage see oma paroolihaldurisse: see avab ketta, kui kiip kunagi lähtestatakse või asendatakse. Selle väljalülitamiseks valige uuesti Disk Lock, mida peaksite tegema enne ketta teise arvutisse viimist või emaplaadi asendamist. Terminalis teeb sama `omarchy security tpm`.

## Paroolita sisselogimine

Mõned masinad peavad käivituma nii, et kedagi pole kohal kettaparooli sisestamas: kaugmasin, koduserver või masin, mille olete agendile üle andnud. _Setup > Security > Passwordless Login_ paneb alglaadimiskujutisse võtme, mis avab ketta, nii et masin käivitub otse teie töölauale. Unerežiimist ärkamine lõpetab samuti teie parooli küsimise. See jääb sisse lülitatuks koos hoiatusikooniga ülemisel ribal, kuni klõpsate sellel ikoonil või käivitate selle väljalülitamiseks uuesti, mis eemaldab võtme kettalt.

Kuni see on sisse lülitatud, ei kaitse krüpteerimine enam masinat kellegi eest, kes selle kaasa võtab: võti liigub koos sellega. Lülitage see sisse ainult nii kauaks, kui seda vajate. (Selliste masinate käed-vabad installide kohta vt [järelevalveta installid](06-unattended-installs.md).)

## SSH-võtmed

Igal TPM-iga arvutil, turvakiibiga, mis on enamikku sülearvuteid sisse ehitatud alates 2016. aastast, võib olla oma SSH-võti, mis on selle kiibiga seotud. Midagi salajast ei kopeerita kunagi teie arvutite vahel ja sülearvuti kaotamine tähendab ühe võtme eemaldamist. Selle arvuti avaliku võtme nägemiseks käivitage `omarchy security ssh key`. Esimesel korral loob see ühe.

Võti töötab ilma paroolifraasi või küsimiseta ja selle fail on kasutuskõlbmatu ühelgi teisel masinal, nii et seda ei saa ära kopeerida ja mujal kasutada. Programm, mis töötab teie kasutajana selles arvutis, saab seda selle töötamise ajal siiski kasutada. TPM-võtmed on ECDSA, mitte Ed25519, mida nii GitHub kui ka OpenSSH aktsepteerivad.

TPM-ita arvuti, näiteks Apple Silicon Mac, Omarchylt võtit ei saa. Tooge oma, koos paroolifraasiga.

Võtme kasutamiseks oma arvutite vahel logige sisse käsuga `gh auth login`, et kuvada SSH menüüs Publish ja Revoke.

1. Valige igas arvutis _Setup > Security > SSH > Publish Key to GitHub_ või käivitage `omarchy security ssh publish`. See loob võtme, kui seda veel pole, kopeerib selle ja avab GitHubi lehe selle lisamiseks. Pange sellele pealkirjaks arvuti nimi, et saaksite neid eristada. See võimaldab teil ka SSH kaudu `git push` teha.
2. Valige arvutis, kuhu soovite sisse logida, _Setup > Security > SSH > Allow Logins_ ja valige oma võtmete hankimine GitHubist.
3. Kui lisate või eemaldate arvuti, valige _Setup > Security > SSH > Sync Keys from GitHub_ (või käivitage `omarchy security ssh sync`) nendes, kuhu sisse logite. See lisab pärast seda avaldatud võtmed ja eemaldab need, mille olete GitHubist kustutanud. Käsitsi lisatud võtmeid ei puututa. Iga konto on seotud selle GitHubi konto ID-ga, nii et kui keegi teine kunagi teie kasutajanime üle võtab, keeldub sünkroonimine, selle asemel et nende võtmeid sisse lasta. Pärast oma konto ümbernimetamist sünkroonige uue nimega.

Arvuti kasutuselt kõrvaldamiseks või kaotatud arvuti juurdepääsu katkestamiseks valige _Setup > Security > SSH > Revoke Key on GitHub_ (või käivitage `omarchy security ssh revoke`). See avab GitHubi lehe teie võtmetega ja näitab selle arvuti sõrmejälge, et saaksite õige kustutada, seejärel sünkroonige nagu 3. etapis. Kui kustutate oma GitHubi kontolt viimase võtme, keeldub sünkroonimine, et teid välja ei lukustataks, nii et eemaldage selle `github:` rida failist `~/.ssh/authorized_keys` käsitsi.

Kui igal sünkroonitud konto võtmel on juba kohalikud SSH-piirangud, salvestab sünkroonimine selle GitHubi konto ID faili `~/.ssh/authorized_keys` kommentaari `# omarchy-ssh-sync`. Eemaldage see kommentaar, et sünkroonimine peatada, säilitades samal ajal oma piiratud võtmed.

GitHub eemaldab võtmed, mida pole sellega aasta jooksul kasutatud. Arvuti, mis logib sisse ainult teie teistesse arvutitesse, langeb sel viisil välja ja järgmine sünkroonimine eemaldab selle juurdepääsu.

## SSH-agent

TPM-iga arvutis käitab Omarchy kohe karbist võttes SSH-agenti: TPM-agenti, mis hoiab selle arvuti võtit. Teised võtmed, mille lisate käsuga `ssh-add`, lähevad edasi selle taga olevasse OpenSSH enda agenti, nii et üks agent teenindab mõlemat ja sisestate võtme paroolifraasi üks kord sisselogimise kohta.

Kui seadistasite varem vanema gcr-agendi, jättis Omarchy selle rahule. Üleminekuks valige _Setup > Security > SSH > Switch to TPM_, seejärel logige välja ja uuesti sisse. See loob selle arvuti võtme ja kui `~/.ssh/config` saadab ssh gcr-i, suunab see selle rea TPM-agendile ja säilitab vana faili nimega `~/.ssh/config.bak`. Käivitage pärast iga sisselogimist `ssh-add path/to/private-key`, et avada võti, mille gcr varem teie võtmehoidjast avas.

Kui kasutate SSH jaoks 1Passwordi, saadab selle rida `IdentityAgent` failis `~/.ssh/config` ssh selle arvuti võtmest mööda ja `omarchy security ssh key` ütleb seda. TPM-võtme kasutamiseks eemaldage see rida või hoidke mõlemad alles: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` näitab, kuidas lasta TPM-agendil jõuda ka 1Passwordi võtmeteni.

## Tulemüür

Tulemüür on vaikimisi sisse lülitatud ja blokeerib kogu sissetuleva liikluse, väheste eranditega:

| Lubatud sisse | Miks |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) failide jagamine |
| Multicast DNS (port 5353) | Võimaldab printeritel ja teistel teie võrgus olevatel seadmetel üksteist leida. See teatab seal ka teie arvuti nime. |
| Ping, DHCP ja UPnP avastamine | UFW standardload, sealhulgas aadressi hankimine teie ruuterilt |
| Docker konteinerite DNS-päringud | Aktsepteeritakse ainult Docker silla aadressil (172.17.0.1), arvuti enda resolveril, privaatsetest aadressivahemikest, mille Docker oma konteineritele annab |

Veel kaks asja on lukustatud, mille puhul võiksite eeldada, et need on avatud:

- **SSH on välja lülitatud**, kuni lülitate selle sisse valikuga _Setup > Security > SSH > Allow Logins_, mis autoriseerib teie SSH-võtme, lülitab parooliga sisselogimised välja ja avab alles seejärel pordi 22 (kiirusepiiranguga jõurünnakute vastu). Samas menüüs olev _Stop Logins_ lülitab selle uuesti välja.
- **Docker ei saa kogemata porte maailmale avada.** Omarchy kasutab [ufw-docker](https://github.com/chaifeng/ufw-docker) seadistust, et hoida teie konteinerid avalikuks saamast.

## Kust teie tarkvara pärineb

Vaikimisi tugineb Omarchy ainult Arch enda core/extra/multilib hoidlate pakettidele (ARM-masinate puhul Arch Linux ARM-i omadele) ja oma Omarchy Package Repositoryle. Sisseehitatud brauseri ja redaktori installijad kasutavad samuti neid hoidlaid. Saate siiski installida tarkvara AUR-ist, kasutades _Install > AUR_.

Omarchy distributsiooni infrastruktuur (ISO-d, Omarchy paketid, Arch peegel) on majutatud Cloudflare CDN-is, selle DDoS-kaitse taga, mis hoiab selle kättesaadavana. Kõik on allkirjastatud, vt [allkirjastamisvõtmeid](#signing-keys).

## Kasutatud masina edasiandmine

Kui annate oma masina kellelegi teisele üle, ei pea te seda uuesti installima. Käivitage Omarchy menüüs _Remove > Factory Reset_, tippige kinnitamiseks `reset`, sisestage küsimisel oma draivi krüpteerimisparool ja taaskäivitage.

See kustutab iga kasutajakonto ja kõik, mis on `/home` all, viskab ära kõik paketid ja süsteemimuudatused, mille olete pärast installimist teinud, ja kustutab masina identiteedi: võrguühendused, hostivõtmed ja kõik. Tagasi tuleb esimese käivitamise seadistusviisard, mis on valmis selle uue omaniku jaoks oma nime ja parooli sisestamiseks, mis avab ka draivi, kui see on krüpteeritud.

Kolm asja, mida enne teada:

- See töötab, taastades algtaseme [hetktõmmise](48-system-snapshots.md), mille installija teeb, nii et see on saadaval ainult Omarchy ISO-st installitud masinatel.
- Tehase lähtestamine ei ole turvaline kustutamine. Krüpteerimata draivil kustutab see teie failid ja krüpteeritud draivil muudab see parooli, ilma seal olnut uuesti krüpteerimata. Kui andmed olid tundlikud, kasutage enne uuesti installimist ja masina üleandmist draivi tootja turvalise kustutamise protseduuri.
- Kui lülitasite Secure Booti sisse, [lülitage see välja](#turn-off-secure-boot) enne lähtestamist. Masin, mis viidi Secure Booti jaoks systemd-bootile üle, läheb tagasi oma algsele alglaadurile, nii et selle järgmine omanik seadistab Secure Booti algusest peale.

## Allkirjastamisvõtmed

Iga Omarchy ISO ja pakett on allkirjastatud, nii et saate kontrollida, et allalaaditu on see, mille Omarchy avaldas. Kõigi ISO allkirjade ja Omarchy repo pakettide avalik võti on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kontrollige saidil openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakett `omarchy/omarchy-keyring` sisaldab seda samuti ja nii jõuab iga tulevane võtmemuudatus teie masinasse.

Iga ISO väljalaske allkirja leiate, lisades selle URL-ile `.sig`, näiteks `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` või `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Hiina väljaande ISO-d algavad selle asemel `omarchy-cn`-ga, näiteks `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot paneb teie arvuti enne nende käivitamist kontrollima, et alglaadur (väike programm, mis käivitab Omarchy) ja kernel on allkirjastatud, nii et midagi rikutut ei saa käivitamisel laadida. Te ei vaja seda igapäevaseks kasutamiseks, kuid mõned mängud vajavad, näiteks [Fortnite](23-gaming.md#fortnite).

See töötab enamikul Intel ja AMD arvutitel ning UEFI ARM64 masinatel, millel on TPM 2.0, ARM SMMU ja allkirjastatud ARM64 kernel (`linux-omarchy-efi-signed`, näiteks toetatud Snapdragon sülearvutid). See pole saadaval Macidel, Raspberry Pil, Steam Deckil ega ARM-masinate puhul, millel puudub TPM 2.0 või UEFI Secure Booti võtmehaldus.

Lihtsaim viis selle seadistamiseks on Omarchy menüüs (`Super + Space`) _Setup > Security > Secure Boot_, mis juhatab teid läbi seadistuse ja avaneb pärast iga taaskäivitust uuesti. Kui seda menüüüksust pole, pole Secure Boot selle installi puhul saadaval. Allolevad sammud on sama asi käsitsi tehtuna. MSI plaatide puhul kontrollige ka püsivara eelseadistust jaotise [Secure Booti sisselülitamine](#turn-on-secure-boot) 4. etapis.

Mitu sammu toimub teie UEFI seadetes, püsivara seadistusekraanil, mida varem nimetati BIOS-iks. `systemctl reboot --firmware-setup` taaskäivitab otse sinna.

### Enne alustamist

Teadke, millest loobute:

- Talveunerežiim ei tööta, kui Secure Boot on sisse lülitatud.
- Mõnda vanemat hetktõmmist ei saa taastada.

Seejärel kontrollige kõiki järgmisi:

- **Windows koos BitLockeriga?** [Peatage BitLocker](#windows-and-bitlocker) enne, kui muudate oma UEFI seadetes midagi.
- **Ajakohane?** Käivitage `omarchy update` ja taaskäivitage, kui see seda palub.
- **TPM 2.0 ja IOMMU sisse lülitatud?** Lülitage oma UEFI seadetes sisse **TPM 2.0**, teie arvutis olev turvakiip (sageli nimetatakse Intel PTT või AMD fTPM), ja **IOMMU**, mis piirab, milleni seadmed mälus jõuda saavad (Intel VT-d või AMD-Vi).
- **Kas saate Secure Booti võtmed kustutada?** Teie UEFI seaded peavad seda lubama. Mõned sülearvutid, näiteks paljud Razer Blade'id, seda ei luba ega saa veel Secure Booti kasutada.
- **Endiselt Limine MBR-kettaga?** Enne kui Omarchy saab Secure Booti jaoks systemd-bootile üle minna, peab teie EFI süsteemipartitsiooni hoidev ketas kasutama GPT-d. Üleminek peatub enne muudatuste tegemist, kui leiab MBR-i (`dos`).
- **Milline alglaadur?** Käivitage `omarchy boot backend`. Kui see ütleb `limine`, peate allolevate sammude asemel kasutama menüüd, sest see viib teie arvuti esmalt systemd-bootile, alglaadurile, mida Secure Boot vajab. See võtab kaks taaskäivitust ja seda ei saa tagasi võtta. Üleviimine kustutab teie vanemad hetktõmmised ja Windows võib alglaadimismenüüst välja langeda, nii et veenduge enne alustamist, et teie arvuti enda alglaadimismenüü suudab Windowsi käivitada.

### Secure Booti sisselülitamine

1. Kontrollige, kas teie arvuti on valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kui see ei prindi midagi, olete valmis. Kui see teatab probleemist, parandage see (vt [Tõrkeotsing](#troubleshooting)) ja käivitage kontroll uuesti.

2. Kui olete Omarchy Secure Booti juba seadistanud ja selle võtmed alles hoidnud või haldate oma võtmeid `sbctl`-iga, minge edasi 3. etapi juurde. Kui tuginete teistele kohandatud Secure Booti võtmetele, peatuge siin ja pidage nõu sellega, kes neid võtmeid haldab. Nende muutmine võib takistada teise operatsioonisüsteemi käivitumist. Vastasel juhul taaskäivitage oma UEFI seadetes käsuga `systemctl reboot --firmware-setup` ja järgige oma püsivara jaoks allolevaid samme, et siseneda Setup Mode'i. Salvestage lõplikud muudatused ja käivitage Omarchy.

3. Tagasi Omarchys registreerige Secure Booti võtmed:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 puhul taaskäivitage otse UEFI seadetes käsuga `systemctl reboot --firmware-setup` ja seadke **Secure Boot** olekusse **Enabled** enne Omarchy käivitamist. Esimesel käivitamisel kohe pärast **Clear All Secure Boot Keys** toimingut võib HP püsivara äsja registreeritud võtmed üks kord kustutada (isegi otse UEFI-sse sisenedes); kui UEFI näitab endiselt **Platform Key: Not Enrolled**, väljuge salvestamata, registreerige veel üks kord, seejärel lubage UEFI-s **Secure Boot**. Teistel mudelitel taaskäivitage tavapäraselt.

4. Enamik arvuteid lülitab Secure Booti pärast seda ise sisse. Kui teie oma seda ei tee, lülitage see oma UEFI seadetes sisse. ASUS plaatidel seadke ka **OS Type** olekusse **Windows UEFI Mode**.

   MSI plaatidel, kui teie UEFI seadetes on valik **Secure Boot Preset**, veenduge, et see oleks seatud olekusse **Maximum Security**, isegi kui Secure Boot lülitus automaatselt sisse. Tehke seda enne BitLockeri jätkamist, kui selle peatasite. Eelseadistus **Hardware/OS Compatibility** võib lubada alglaadimiskomponente, mis allkirjakontrolli ei läbi.

5. Kontrollige, et see töötab. Iga rida peaks ütlema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kui peatasite BitLockeri, käivitage Windows ja [lülitage see uuesti sisse](#windows-and-bitlocker).

### Secure Booti võtmete kustutamine

Setup Mode'i sisenemiseks kasutage oma püsivara samme. Teistel kaubamärkidel valige valik, mis kustutab **kõik** Secure Booti võtmed. Valige **Restore Factory Keys** ainult siis, kui need sammud seda nõuavad. Vältige valikuid **Reset All Keys** ja **Reset BIOS Defaults**. Menüünimed erinevad mudelite lõikes, nii et kui te valikut ei leia, vaadake oma arvuti kasutusjuhendit.

| Kaubamärk | Kust seda leida |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: lubage **Custom Mode**, seejärel **Delete All Keys**. Jätke Custom Mode sisse. Mudelitel, millel on InsydeH2O _Security_ menüü (näiteks XPS 13 DX13260), seadke **Secure Boot** olekusse **Enabled**, **Select Secure Mode** olekusse **Audit Mode**, seejärel lubage _Expert Key Management_ all **Custom Mode** ja seadke **Delete all Keys** olekusse **YES**; aktsepteerige taaskäivitamisel kuvatav kinnituskood. Vt [Tõrkeotsing](#troubleshooting). Kui ekraan jääb pärast seda graafikakaardiga lauaarvutil käivitamisel mustaks, ühendage monitor selle asemel emaplaadiga. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Mõnel mudelil ei kustuta **Reset to Setup Mode** neid kõiki. |
| **ASUS** | _Boot > Secure Boot_: seadke **Secure Boot Mode** olekusse **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: seadke **Secure Boot Mode** olekusse **Custom**, lülitage välja **Provision Factory Default Keys**, seejärel _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: seadke **Secure Boot Mode** olekusse **Custom**, seejärel _Key Management > Reset to Setup Mode_. Vastake eitavalt, kui see pakub **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: seadke **Secure Boot Mode** olekusse **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (või OmniBookis _Boot Options_): **Clear All Secure Boot Keys**, seejärel kinnitage taaskäivitamisel. |
| **Framework** | _Security > Secure Boot > PK Options_: kustutage ainult **Platform Key (PK)**. Jätke **Enforce Secure Boot** PK kustutamise ajal nii, nagu see on. Vältige **Erase all Secure Boot Settings**, mis võib mõjutatud püsivara puhul Secure Booti oleku Linuxi eest peita. Kui olete võtmed juba kustutanud, lülitage **Enforce Secure Boot** välja, valige **Restore Secure Boot to Factory Settings**, seejärel salvestage ja käivitage Omarchy üks kord. Naaske püsivarasse, et PK kustutada, ja jätke **Enforce Secure Boot** välja lülitatuks, kuni Omarchy oma võtmed registreerib. Pärast registreerimist ja taaskäivitamist lülitage **Enforce Secure Boot** UEFI-s uuesti sisse, kui Secure Boot jääb välja lülitatuks. |

### Windows ja BitLocker

BitLocker on Windowsi kettakrüpteerimine ja see võib käivitusseadistuse muutumisel nõuda oma taastevõtit. Nii et kui kasutate ka Windowsi koos BitLockeriga, peatage see Secure Booti seadistamise ajaks. (Siin piisab peatamisest. Omarchy installimine Windowsi kõrvale on erinev: selleks tuleb BitLocker [täielikult välja lülitada](04-dual-boot-install.md#bitlocker).)

Esmalt salvestage oma 48-kohaline taastevõti kuhugi mujale kui sellesse arvutisse. Seejärel avage enne UEFI seadete muutmist Windowsis administraatorina terminal ja käivitage:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kui olete valmis BitLockeri uuesti sisse lülitama, käivitage Windows oma arvuti enda alglaadimismenüüst ja käivitage see administraatori terminalis.

```powershell
manage-bde -protectors -enable C:
```

### Secure Booti väljalülitamine

1. Kui kasutate Windowsi koos BitLockeriga, [peatage see](#windows-and-bitlocker) kõigepealt.
2. Taaskäivitage oma UEFI seadetes käsuga `systemctl reboot --firmware-setup` ja seadke **Secure Boot** olekusse **Disabled**.
3. Tagasi Omarchys käivitage:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kui peatasite BitLockeri, käivitage Windows ja [lülitage see uuesti sisse](#windows-and-bitlocker).

### Tõrkeotsing

| Probleem | Parandus |
|---|---|
| Kontroll mainib DKMS-mooduleid | DKMS-moodulid on draiverid, mille teie arvuti ise ehitas, ja Secure Boot ei saa neid laadida. Eemaldage selle nimetatud `-dkms` pakett ja selle järelejäänud kaust kataloogis `/var/lib/dkms` või asendage see Omarchy allkirjastatud versiooniga, näiteks `nvidia-open-dkms` asemel `linux-omarchy-nvidia-open`. Xboxi kontrollerite jaoks käivitage `omarchy install gaming xbox-controllers`. Allkirjastatud draiverid vajavad, et `linux-omarchy` oleks teie ainus kernel ega oleks uuendustest tagasi hoitud. |
| TPM 2.0 puudub | Lülitage oma UEFI seadetes sisse **TPM 2.0** (Intel PTT või AMD fTPM). Kui on PCR-panga seade, valige **SHA-256**. |
| IOMMU pole saadaval | Lülitage oma UEFI seadetes sisse **Intel VT-d** või **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Käivitage `sudo omarchy boot rebuild` ja taaskäivitage. |
| `immutable` võtme viga registreerimisel | Olemasolev püsivara võti võib registreerimist blokeerida. Kui seadistate uute võtmetega, järgige Setup Mode'i sisenemiseks [oma püsivara juhiseid](#clearing-secure-boot-keys). |
| Seadistus palub teil pidevalt võtmed kustutada või UEFI pakub ainult **Audit Mode** | Mõjutatud Dell püsivara puhul kustutage kõik Secure Booti võtmed ja valige UEFI-s **Audit Mode**. XPS 13 DX13260 InsydeH2O püsivara puhul (vahekaart _Security_) seadke **Secure Boot** olekusse **Enabled**, **Select Secure Mode** olekusse **Audit Mode**, seejärel seadke _Expert Key Management_ all **Custom Mode** olekusse **Enabled** ja **Delete all Keys** olekusse **YES** ning aktsepteerige taaskäivitamisel kuvatav kinnituskood. Secure Booti jõustamine jääb välja lülitatuks, kuni püsivara on Audit Mode'is. Käivitage Omarchy ja avage _Setup > Security > Secure Boot_. Valige **Re-enroll Secure Boot keys**, kui seda pakutakse, seejärel kinnitage **Enable Secure Boot now?** ja järgige viisardi taaskäivitamisjuhiseid. |
| `SecureBoot=0` pärast taaskäivitamist | Lülitage oma UEFI seadetes sisse **Secure Boot**. ASUS plaatidel seadke ka **OS Type** olekusse **Windows UEFI Mode**. |
| `extra signature` viga | Teine tööriist, näiteks `sbctl sign`, allkirjastas Omarchy alglaadimisfailid uuesti. Käivitage `sudo omarchy boot secure status` ja kasutage iga `sbctl tracking` real loetletud tee jaoks käsku `sudo sbctl remove-file <path>`. Kui viga nimetab kernelit, installige see uuesti käsuga `sudo pacman -S linux-omarchy`. Kui see nimetab laadurit, käivitage `sudo pacman -S systemd-boot-omarchy-signed`. Seejärel käivitage `sudo omarchy boot rebuild`. Ärge kasutage Omarchy failidel `sbctl sign`. |
| Tehase lähtestamine või hetktõmmise taastamine keeldub töötamast | [Lülitage Secure Boot välja](#turn-off-secure-boot) kõigepealt. |
