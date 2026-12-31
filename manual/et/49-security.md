# Turvalisus

Omarchy suhtub turvalisusse äärmiselt tõsiselt. See on mõeldud operatsioonisüsteemina, mida saad kasutada _Päris Töö_ tegemiseks _Päris Maailmas_, kus sülearvuti kaotamine ei saa viia turvahädaolukorrani. Karbist võttes, ilma et peaksid ise midagi seadistama:

- **Praegune Omarchy ISO krüpteerib su süsteemi ja failid.** See kasutab LUKS-i, standardset Linuxi kettakrüpteerimist. Su kettaparool kaitseb su faile, kui su arvuti läheb kaduma või varastatakse. Vanemad installid võivad olla seadistatud ilma krüpteerimiseta.
- **Tulemüür on sisse lülitatud.** Kogu sissetulev liiklus on blokeeritud, välja arvatud see vähesed, mida koduvõrk vajab. Vaata [tulemüür](#the-firewall).
- **Turvaparandused jõuavad kiiresti kohale.** Arch, distributsioon, millele Omarchy on ehitatud, on pidevalt uuenev distributsioon, nii et iga haavatavuse parandus on saadaval kohe, kui see on pakendatud. Käivita `omarchy update` ja see on sul olemas.
- **Su tarkvara pärineb lühikesest allikate loendist.** Vaata [kust su tarkvara pärineb](#where-your-software-comes-from).

Selle peatüki ülejäänud osa räägib sellest, mida saad muuta: su paroole, millal masin neid küsib, kuidas masin edasi anda ja Secure Boot. Sõrmejälje ja FIDO2 sisselogimise kohta vaata [riistvaraline autentimine](38-hardware-authentication.md).

## Paroolide muutmine

Krüpteeritud installil on kaks parooli: üks avab ketta alglaadimisel, teine on sisselogimiseks ja `sudo` jaoks. Seadistus teeb need samaks ning _Update > Password_ Omarchy menüüs (`Super + Space`) muudab mõlemat koos, nii et need jäävad samaks. See küsib praegust kettaparooli, seejärel uut, muudab ketta oma ja seab seejärel su sisselogimisparooli sellega vastavaks.

- Masinal ilma kettakrüpteerimiseta muudab see ainult su sisselogimisparooli.
- Kui muudatus katkeb, käivita _Update > Password_ uuesti. See küsib parooli, mis ketta praegu avab, viib muudatuse lõpule ja seab su sisselogimisparooli selleks.
- Teise krüpteeritud ketta parooli muutmiseks käivita terminalis `omarchy drive password`.

## Paroolita sudo

Mõnikord tahad, et `sudo` lõpetaks küsimise, kõige sagedamini siis, kui AI agent teeb su eest pikka süsteemitööd. _Setup > Security > Passwordless Sudo_ lülitab selle sisse ja see jääb sisse, ka taaskäivituste järel, kuni selle välja lülitad. Kogu selle aja istub ülemisel ribal teiste indikaatorite kõrval hoiatusikoon, enamikus teemades punane. Klõpsa seda või käivita käsk uuesti, et paroolita sudo välja lülitada. Terminalist on selleks `omarchy security passwordless sudo`.

Kui käsk annab autoriseerimis- või puhastusvea, lahenda see enne uuesti proovimist: viga ei tähenda, et paroolita sudo on välja lülitatud.

Ole selles osas selge pilguga: kuni see on sisse lülitatud, saab kõik, mis töötab su kasutajana, teha kõike root-ina ilma küsimata. Just selles ongi asja mõte ja just selles ongi kogu risk.

## Kettalukk

TPM 2.0 turvakiibiga arvutil seob _Setup > Security > Disk Lock_ su krüpteeritud ketta selle arvutiga. Sisestad käivitamisel ikka sama kettaparooli, kuid see töötab ainult koos kiibiga, nii et keegi, kes ketta välja võtab või selle kopeerib, ei saa seda avada ainult parooliga. Uus install lülitab selle tavaliselt ise sisse, kui arvuti seda toetab, kuid jätab selle välja lülitatuks krüpteeritud kettal, mille oled ise ette valmistanud.

Selle sisselülitamine annab sulle taastevõtme, välja arvatud juhul, kui kettal on see juba olemas. Salvesta see oma paroolihaldurisse: see avab ketta, kui kiip kunagi lähtestatakse või välja vahetatakse. Vali selle väljalülitamiseks uuesti Disk Lock, mida peaksid tegema enne ketta teise arvutisse viimist või emaplaadi vahetamist. Terminalis teeb sama `omarchy security tpm`.

## Paroolita sisselogimine

Mõned masinad peavad käivituma ilma, et keegi oleks kohal kettaparooli sisestamas: kaugmasin, koduserver või masin, mille oled agendile üle andnud. _Setup > Security > Passwordless Login_ paneb ketta avava võtme alglaadimiskujutisse, nii et masin käivitub otse su töölauale. Unerežiimist või jõudeoleku ekraanilt ärkamine lõpetab samuti su parooli küsimise, nii et sinult küsitakse seda ainult siis, kui oled ekraani ise lukustanud. See jääb sisse lülitatuks koos hoiatusikooniga ülemisel ribal, kuni klõpsad seda ikooni või käivitad selle uuesti väljalülitamiseks, mis eemaldab võtme kettalt.

Kuni see on sisse lülitatud, ei kaitse krüpteerimine masinat enam selle eest, kes selle kaasa võtab: võti rändab koos sellega. Lülita see sisse ainult nii kauaks, kui seda vajad. (Selliste masinate käed-vabad installide kohta vaata [järelevalveta installid](06-unattended-installs.md).)

## SSH võtmed

Igal TPM-iga arvutil, turvakiibiga, mis on enamikku sülearvutitesse sisse ehitatud alates 2016. aastast, saab olla oma SSH võti, mis on selle kiibiga seotud. Mitte midagi salajast ei kopeerita kunagi su arvutite vahel ja sülearvuti kaotamine tähendab ühe võtme eemaldamist. Käivita `omarchy security ssh key`, et näha selle arvuti avalikku võtit. Esimesel korral loob see võtme.

Võti töötab ilma paroolifraasi või küsimiseta ja selle fail on igal teisel masinal kasutu, nii et seda ei saa ära kopeerida ja mujal kasutada. Programm, mis töötab sellel arvutil sinuna, saab seda selle töötamise ajal siiski kasutada. TPM võtmed on ECDSA, mitte Ed25519, mida nii GitHub kui ka OpenSSH aktsepteerivad.

TPM-ita arvuti, näiteks Apple Silicon Mac, ei saa Omarchylt ühtegi võtit. Too oma, koos paroolifraasiga.

Võtme kasutamiseks oma arvutite vahel logi sisse käsuga `gh auth login`, et SSH menüüs kuvataks Publish ja Revoke.

1. Vali igal arvutil _Setup > Security > SSH > Publish Key to GitHub_ või käivita `omarchy security ssh publish`. See loob võtme, kui seda veel pole, kopeerib selle ja avab GitHubi lehe selle lisamiseks. Pane sellele pealkirjaks arvuti nimi, et saaksid neid üksteisest eristada. Just see võimaldab sul ka SSH kaudu `git push` teha.
2. Arvutil, kuhu tahad sisse logida, vali _Setup > Security > SSH > Allow Logins_ ja vali, et võtmed võetaks GitHubist.
3. Kui lisad või eemaldad arvuti, vali nendel, kuhu sisse logid, _Setup > Security > SSH > Sync Keys from GitHub_ (või käivita `omarchy security ssh sync`). See lisab vahepeal avaldatud võtmed ja eemaldab need, mille oled GitHubist kustutanud. Käsitsi lisatud võtmed jäetakse rahule. Iga konto on seotud selle GitHubi konto ID-ga, nii et kui keegi teine kunagi su kasutajanime üle võtab, keeldub sünkroonimine nende võtmeid sisse laskmast. Pärast oma konto ümbernimetamist sünkrooni uus nimi.

Arvuti kasutuselt kõrvaldamiseks või kaotatud arvuti juurdepääsu äravõtmiseks vali _Setup > Security > SSH > Revoke Key on GitHub_ (või käivita `omarchy security ssh revoke`). See avab GitHubi lehe su võtmetega ja näitab selle arvuti sõrmejälge, et saaksid õige kustutada, seejärel sünkrooni nagu 3. sammus. Kui kustutad oma GitHubi kontolt viimase võtme, keeldub sünkroonimine, et sind välja ei lukustataks, nii et eemalda selle `github:` rida failist `~/.ssh/authorized_keys` käsitsi.

Kui igal sünkroonitud konto võtmel on juba kohalikud SSH piirangud, salvestab sünkroonimine selle GitHubi konto ID faili `~/.ssh/authorized_keys` kommentaari `# omarchy-ssh-sync`. Eemalda see kommentaar, et sünkroonimine peatada, säilitades samal ajal oma piiratud võtmed.

GitHub eemaldab võtmed, mida pole sellega aasta jooksul kasutatud. Arvuti, mis logib kunagi sisse ainult su teistesse arvutitesse, kaob sel viisil ära ja järgmine sünkroonimine eemaldab selle juurdepääsu.

## SSH agent

TPM-iga arvutil käitab Omarchy karbist võttes SSH agenti: TPM agenti, mis hoiab selle arvuti võtit. Teised võtmed, mille lisad käsuga `ssh-add`, lähevad edasi selle taga olevasse OpenSSH enda agenti, nii et üks agent teenindab mõlemat ja sisestad võtme paroolifraasi üks kord sisselogimise kohta.

Kui seadistasid varem vanema gcr agendi, jättis Omarchy selle rahule. Vali üleminekuks _Setup > Security > SSH > Switch to TPM_, seejärel logi välja ja tagasi sisse. See loob selle arvuti võtme ja kui `~/.ssh/config` saadab ssh gcr-i, suunab see selle rea TPM agendile ja säilitab vana faili nimega `~/.ssh/config.bak`. Käivita pärast iga sisselogimist `ssh-add path/to/private-key`, et avada võti, mille gcr varem su võtmehoidlast avas.

Kui kasutad SSH jaoks 1Passwordi, saadab selle rida `IdentityAgent` failis `~/.ssh/config` ssh sellest arvuti võtmest mööda ja `omarchy security ssh key` ütleb seda. Eemalda see rida TPM võtme kasutamiseks või säilita mõlemad: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` näitab, kuidas lasta TPM agendil jõuda ka 1Passwordi võtmeteni.

## Tulemüür

Tulemüür on vaikimisi sisse lülitatud ja blokeerib kogu sissetuleva liikluse, mõne erandiga:

| Lubatud sisse | Miks |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) failide jagamine |
| Multicast DNS (port 5353) | Võimaldab printeritel ja teistel seadmetel su võrgus üksteist leida. See teatab seal ka su arvuti nime. |
| Ping, DHCP ja UPnP avastamine | UFW standardlubadused, sealhulgas ruuterilt aadressi saamine |
| DNS päringud Docker konteineritelt | Aktsepteeritakse ainult Docker silla aadressil (172.17.0.1), arvuti enda resolveril, privaatsetest aadressivahemikest, mille Docker oma konteineritele annab |

Veel kaks asja on lukus, mille puhul võiksid eeldada, et need on avatud:

- **SSH on välja lülitatud**, kuni lülitad selle sisse valiku _Setup > Security > SSH > Allow Logins_ kaudu, mis autoriseerib su SSH võtme, lülitab parooliga sisselogimised välja ja avab alles seejärel pordi 22 (kiirusepiiranguga jõurünnete vastu). _Stop Logins_ samas menüüs lülitab selle uuesti välja.
- **Docker ei saa kogemata maailmale porte avada.** Omarchy kasutab [ufw-docker](https://github.com/chaifeng/ufw-docker) seadistust, et hoida su konteinerid varjatuna.

## Kust su tarkvara pärineb

Vaikimisi tugineb Omarchy ainult Archi enda core/extra/multilib hoidlate (ARM masinatel Arch Linux ARM-i) ja oma Omarchy Package Repository pakettidele. Sisseehitatud brauseri ja redaktori installerid kasutavad samuti neid hoidlaid. Saad siiski installida tarkvara AUR-ist, kasutades valikut _Install > AUR_.

Omarchy distributsioonitaristu (ISO-d, Omarchy paketid, Archi peegel) on majutatud Cloudflare'i CDN-is, selle DDoS kaitse taga, mis hoiab selle saadaval. Kõik on allkirjastatud, vaata [allkirjastamisvõtmed](#signing-keys).

## Juba kasutatud masina edasiandmine

Kui annad oma masina kellelegi teisele üle, ei pea sa seda uuesti installima. Käivita Omarchy menüüs _Remove > Factory Reset_, sisesta kinnitamiseks `reset`, sisesta küsimisel oma ketta krüpteerimisparool ja taaskäivita.

See kustutab iga kasutajakonto ja kõik, mis on kaustas `/home`, viskab minema kõik paketid ja süsteemimuudatused, mille oled pärast installimist teinud, ning kustutab masina identiteedi: võrguühendused, hostivõtmed ja kõik. Mis uuesti üles tuleb, on esimese käivituse seadistusviisard, valmis selleks, et uus omanik sisestaks oma nime ja parooli, mis avab ka ketta, kui see on krüpteeritud.

Kolm asja, mida enne teada:

- See töötab, taastades installeri tehtud baas[hetktõmmis](48-system-snapshots.md), nii et see on saadaval ainult Omarchy ISO-lt installitud masinatel.
- Tehase lähtestamine ei ole turvaline kustutamine. Krüpteerimata kettal kustutab see su failid ja krüpteeritud kettal muudab see parooli, ilma seal olnut uuesti krüpteerimata. Kui andmed olid tundlikud, kasuta enne uuesti installimist ja masina üleandmist ketta tootja turvalise kustutamise protseduuri.
- Kui lülitasid Secure Boot sisse, [lülita see välja](#turn-off-secure-boot) enne lähtestamist. Masin, mis viidi Secure Boot jaoks systemd-boot juurde, läheb tagasi oma algse alglaaduri juurde, nii et selle järgmine omanik seadistab Secure Boot algusest peale.

## Allkirjastamisvõtmed

Iga Omarchy ISO ja pakett on allkirjastatud, nii et saad kontrollida, et allalaaditu on see, mille Omarchy avaldas. Kõigi ISO allkirjade ja Omarchy repo pakettide avalik võti on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kontrolli openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakett `omarchy/omarchy-keyring` sisaldab seda samuti ja selle kaudu jõuab iga tulevane võtmemuudatus su masinani.

Allkirja iga ISO väljalaske jaoks leiad, lisades selle URL-ile `.sig`, näiteks `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` või `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Hiina väljaande ISO-d algavad selle asemel `omarchy-cn`-ga, näiteks `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot paneb su arvuti kontrollima, et alglaadur (väike programm, mis käivitab Omarchy) ja kernel on allkirjastatud, enne kui see need käivitab, nii et alglaadimisel ei saa laadida midagi rikutut. Sa ei vaja seda igapäevaseks kasutamiseks, kuid mõned mängud vajavad, näiteks [Fortnite](23-gaming.md#fortnite).

See töötab enamikul Intel ja AMD PC-del ning UEFI ARM64 masinatel, millel on TPM 2.0, ARM SMMU ja allkirjastatud ARM64 kernel (`linux-omarchy-efi-signed`, näiteks toetatud Snapdragon sülearvutid). See pole saadaval Macidel, Raspberry Pi-l, Steam Deckil ega ARM masinatel, millel puudub TPM 2.0 või UEFI Secure Boot võtmehaldus.

Lihtsaim viis selle seadistamiseks on _Setup > Security > Secure Boot_ Omarchy menüüs (`Super + Space`), mis juhatab su läbi seadistuse ja avaneb pärast iga taaskäivitust uuesti. Kui seda menüüüksust seal pole, pole Secure Boot sellel installil saadaval. Allolevad sammud on sama asi käsitsi tehtuna. MSI plaatidel kontrolli ka püsivara eelseadistust 4. sammus jaotises [Secure Boot sisselülitamine](#turn-on-secure-boot).

Mitmed sammud toimuvad su UEFI seadetes, püsivara seadistusekraanil, mida varem nimetati BIOS-iks. `systemctl reboot --firmware-setup` taaskäivitab otse sinna.

### Enne alustamist

Tea, millest loobud:

- Talveuni ei tööta, kuni Secure Boot on sisse lülitatud.
- Mõnda vanemat hetktõmmist ei saa taastada.

Seejärel kontrolli igaüht neist:

- **Windows koos BitLockeriga?** [Peata BitLocker](#windows-and-bitlocker) enne, kui muudad midagi oma UEFI seadetes.
- **Ajakohane?** Käivita `omarchy update` ja taaskäivita, kui see seda palub.
- **TPM 2.0 ja IOMMU sisse lülitatud?** Lülita oma UEFI seadetes sisse **TPM 2.0**, su arvuti turvakiip (sageli nimega Intel PTT või AMD fTPM), ja **IOMMU**, mis piirab, milleni seadmed mälus jõuavad (Intel VT-d või AMD-Vi).
- **Kas saad Secure Boot võtmed kustutada?** Su UEFI seaded peavad seda lubama. Mõned sülearvutid, näiteks paljud Razer Blade'id, ei luba ja ei saa Secure Booti veel kasutada.
- **Ikka veel Limine MBR kettaga?** Enne, kui Omarchy saab Secure Boot jaoks systemd-boot juurde lülituda, peab ketas, millel on su EFI süsteemipartitsioon, kasutama GPT-d. Ümberlülitus peatub enne muudatuste tegemist, kui see leiab MBR-i (`dos`).
- **Milline alglaadur?** Käivita `omarchy boot backend`. Kui see ütleb `limine`, pead allolevate sammude asemel kasutama menüüd, sest see viib su arvuti kõigepealt systemd-boot juurde, alglaaduri juurde, mida Secure Boot vajab. See võtab kaks taaskäivitust ja seda ei saa tagasi võtta. Üleviimine kustutab su vanemad hetktõmmised ja Windows võib alglaadimismenüüst ära kaduda, nii et veendu enne alustamist, et su arvuti enda alglaadimismenüü suudab Windowsi käivitada.

### Secure Boot sisselülitamine

1. Kontrolli, kas su arvuti on valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kui see ei prindi midagi, oled valmis. Kui see teatab probleemist, paranda see (vaata [Tõrkeotsing](#troubleshooting)) ja käivita kontroll uuesti.

2. Kui oled Omarchy Secure Boot juba seadistanud ja selle võtmed säilitanud või haldad oma võtmeid tööriistaga `sbctl`, jäta see vahele ja mine 3. sammu juurde. Kui toetud teistele kohandatud Secure Boot võtmetele, peatu siin ja kontrolli sellelt, kes neid võtmeid haldab. Nende muutmine võib takistada teise operatsioonisüsteemi käivitumist. Vastasel juhul taaskäivita oma UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja järgi allpool oma püsivara samme Setup Mode'i sisenemiseks. Salvesta oma viimased muudatused ja käivita Omarchy.

3. Tagasi Omarchys registreeri Secure Boot võtmed:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 puhul taaskäivita otse UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja sea **Secure Boot** enne Omarchy käivitamist valikule **Enabled**. Esimesel käivitusel kohe pärast valikut **Clear All Secure Boot Keys** võib HP püsivara äsja registreeritud võtmed ühe korra kustutada (isegi otse UEFI-sse sisenedes); kui UEFI näitab endiselt **Platform Key: Not Enrolled**, välju salvestamata, registreeri veel üks kord ja seejärel luba UEFI-s **Secure Boot**. Teistel mudelitel taaskäivita tavapäraselt.

4. Enamik arvuteid lülitab Secure Boot pärast seda ise sisse. Kui sinu oma ei tee seda, lülita see oma UEFI seadetes sisse. ASUS plaatidel sea ka **OS Type** valikule **Windows UEFI Mode**.

   MSI plaatidel, kui su UEFI seadetes on valik **Secure Boot Preset**, veendu, et see on seatud valikule **Maximum Security**, isegi kui Secure Boot lülitus automaatselt sisse. Tee seda enne BitLockeri jätkamist, kui selle peatasid. Eelseadistus **Hardware/OS Compatibility** võib lubada alglaadimiskomponente, mis ei läbi allkirjakontrolli.

5. Kontrolli, et see töötab. Iga rida peaks ütlema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kui peatasid BitLockeri, käivita Windows ja [lülita see uuesti sisse](#windows-and-bitlocker).

### Secure Boot võtmete kustutamine

Kasuta oma püsivara samme Setup Mode'i sisenemiseks. Teistel kaubamärkidel vali valik, mis kustutab **kõik** Secure Boot võtmed. Vali **Restore Factory Keys** ainult siis, kui need sammud seda nõuavad. Väldi valikuid **Reset All Keys** ja **Reset BIOS Defaults**. Menüünimed erinevad mudelite lõikes, nii et kontrolli oma arvuti juhendit, kui valikut ei leia.

| Kaubamärk | Kust seda leida |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: luba **Custom Mode**, seejärel **Delete All Keys**. Jäta Custom Mode sisse. Mudelitel, millel on InsydeH2O _Security_ menüü (näiteks XPS 13 DX13260), sea **Secure Boot** valikule **Enabled**, **Select Secure Mode** valikule **Audit Mode**, seejärel _Expert Key Management_ all luba **Custom Mode** ja sea **Delete all Keys** valikule **YES**; nõustu iga taaskäivitamisel näidatava kinnituskoodiga. Vaata [Tõrkeotsing](#troubleshooting). Kui ekraan jääb pärast seda graafikakaardiga lauaarvutil käivitamisel mustaks, ühenda monitor selle asemel emaplaadiga. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Mõnel mudelil ei kustuta **Reset to Setup Mode** neid kõiki. |
| **ASUS** | _Boot > Secure Boot_: sea **Secure Boot Mode** valikule **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sea **Secure Boot Mode** valikule **Custom**, lülita välja **Provision Factory Default Keys**, seejärel _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sea **Secure Boot Mode** valikule **Custom**, seejärel _Key Management > Reset to Setup Mode_. Vasta ei, kui see pakub valikut **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sea **Secure Boot Mode** valikule **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (või _Boot Options_ OmniBookil): **Clear All Secure Boot Keys**, seejärel kinnita taaskäivitamisel. |
| **Framework** | _Security > Secure Boot > PK Options_: kustuta ainult **Platform Key (PK)**. Jäta **Enforce Secure Boot** PK kustutamise ajal nii, nagu see on. Väldi valikut **Erase all Secure Boot Settings**, mis võib mõjutatud püsivaral Secure Boot oleku Linuxi eest varjata. Kui oled võtmed juba kustutanud, lülita **Enforce Secure Boot** välja, vali **Restore Secure Boot to Factory Settings**, seejärel salvesta ja käivita Omarchy üks kord. Naase püsivarasse, et PK kustutada, ja jäta **Enforce Secure Boot** välja, kuni Omarchy oma võtmed registreerib. Pärast registreerimist ja taaskäivitamist lülita **Enforce Secure Boot** UEFI-s uuesti sisse, kui Secure Boot jääb välja. |

### Windows ja BitLocker

BitLocker on Windowsi kettakrüpteerimine ja see võib alglaadimisseadistuse muutumisel nõuda oma taastevõtit. Nii et kui kasutad ka Windowsi koos BitLockeriga, peata see Secure Boot seadistamise ajaks. (Peatamisest siin piisab. Omarchy installimine Windowsi kõrvale on teine asi: selleks tuleb BitLocker [täielikult välja lülitada](04-dual-boot-install.md#bitlocker).)

Esmalt salvesta oma 48-kohaline taastevõti kuhugi mujale kui sellesse arvutisse. Seejärel, enne UEFI seadete muutmist, ava Windowsis administraatorina terminal ja käivita:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kui oled valmis BitLockerit uuesti sisse lülitama, käivita Windows oma arvuti enda alglaadimismenüüst ja käivita see administraatori terminalis.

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

4. Kui peatasid BitLockeri, käivita Windows ja [lülita see uuesti sisse](#windows-and-bitlocker).

### Tõrkeotsing

| Probleem | Lahendus |
|---|---|
| Kontroll mainib DKMS mooduleid | DKMS moodulid on draiverid, mille su arvuti ise ehitas, ja Secure Boot ei saa neid laadida. Eemalda selle nimetatud `-dkms` pakett ja selle järelejäänud kaust kaustas `/var/lib/dkms` või asenda see Omarchy allkirjastatud versiooniga, näiteks `linux-omarchy-nvidia-open` paketi `nvidia-open-dkms` asemel. Xboxi kontrollerite jaoks käivita `omarchy install gaming xbox-controllers`. Allkirjastatud draiverid nõuavad, et `linux-omarchy` oleks su ainus kernel ja et seda ei hoitaks uuendustest tagasi. |
| TPM 2.0 puudub | Lülita oma UEFI seadetes sisse **TPM 2.0** (Intel PTT või AMD fTPM). Kui on PCR panga seadistus, vali **SHA-256**. |
| IOMMU pole saadaval | Lülita oma UEFI seadetes sisse **Intel VT-d** või **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Käivita `sudo omarchy boot rebuild` ja taaskäivita. |
| `immutable` võtmeviga registreerimisel | Olemasolev püsivara võti võib registreerimist blokeerida. Kui seadistad uute võtmetega, järgi Setup Mode'i sisenemiseks [oma püsivara juhiseid](#clearing-secure-boot-keys). |
| Seadistus palub pidevalt võtmed kustutada või UEFI pakub ainult valikut **Audit Mode** | Mõjutatud Delli püsivaral kustuta kõik Secure Boot võtmed ja vali UEFI-s **Audit Mode**. XPS 13 DX13260 InsydeH2O püsivaral (_Security_ vahekaart) sea **Secure Boot** valikule **Enabled**, **Select Secure Mode** valikule **Audit Mode**, seejärel _Expert Key Management_ all sea **Custom Mode** valikule **Enabled** ja **Delete all Keys** valikule **YES** ning nõustu taaskäivitamisel näidatava kinnituskoodiga. Secure Boot jõustamine jääb välja, kuni püsivara on Audit Mode'is. Käivita Omarchy ja ava _Setup > Security > Secure Boot_. Vali **Re-enroll Secure Boot keys**, kui seda pakutakse, seejärel kinnita **Enable Secure Boot now?** ja järgi viisardi taaskäivitamisjuhiseid. |
| `SecureBoot=0` pärast taaskäivitamist | Lülita oma UEFI seadetes sisse **Secure Boot**. ASUS plaatidel sea ka **OS Type** valikule **Windows UEFI Mode**. |
| `extra signature` viga | Teine tööriist, näiteks `sbctl sign`, allkirjastas Omarchy alglaadimisfailid uuesti. Käivita `sudo omarchy boot secure status` ja kasuta `sudo sbctl remove-file <path>` iga tee jaoks, mis on loetletud real `sbctl tracking`. Kui viga nimetab kerneli, installi see uuesti käsuga `sudo pacman -S linux-omarchy`. Kui see nimetab laaduri, käivita `sudo pacman -S systemd-boot-omarchy-signed`. Seejärel käivita `sudo omarchy boot rebuild`. Ära kasuta Omarchy failidel käsku `sbctl sign`. |
| Tehase lähtestamine või hetktõmmise taastamine keeldub töötamast | [Lülita Secure Boot välja](#turn-off-secure-boot) esmalt. |
