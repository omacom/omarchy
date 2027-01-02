# Turvalisus

Omarchy võtab turvalisust äärmiselt tõsiselt. See on mõeldud operatsioonisüsteemiks, millega saad teha _päris tööd_ _päris maailmas_, kus sülearvuti kaotamine ei saa muutuda turvahädaolukorraks. Kohe karbist võttes, ilma et peaksid ise midagi seadistama:

- **Praegune Omarchy ISO krüpteerib sinu süsteemi ja failid.** See kasutab LUKS-i, standardset Linuxi kettakrüptimist. Sinu kettaparool kaitseb faile, kui arvuti kaob või varastatakse. Vanemad installid võivad olla seadistatud ilma krüptimiseta.
- **Tulemüür on sisse lülitatud.** Kogu sissetulev liiklus on blokeeritud, välja arvatud vähesed asjad, mida koduvõrk vajab. Vaata [tulemüüri](#the-firewall).
- **Turvaparandused jõuavad kohale kiiresti.** Arch, distributsioon, millele Omarchy on ehitatud, on jooksvalt uuenev distributsioon, nii et iga haavatavuse parandus on saadaval kohe, kui see on pakendatud. Käivita `omarchy update` ja sul on see olemas.
- **Sinu tarkvara pärineb lühikesest allikate loendist.** Vaata, [kust sinu tarkvara pärineb](#where-your-software-comes-from).

Selle peatüki ülejäänud osa räägib sellest, mida saad muuta: sinu paroolid, millal masin neid küsib, kuidas masin edasi anda ja Secure Boot. Sõrmejälje ja FIDO2 sisselogimise kohta vaata [riistvaralist autentimist](38-hardware-authentication.md).

## Paroolide muutmine

Krüpteeritud installil on kaks parooli: üks avab ketta alglaadimisel, teine on sisselogimiseks ja `sudo` jaoks. Seadistus teeb need samaks ja Omarchy menüüs (`Super + Space`) olev _Uuendamine > Parool_ muudab mõlemat koos, nii et need jäävad samaks. See küsib praegust kettaparooli, seejärel uut, muudab ketta oma ja määrab seejärel sinu sisselogimisparooli sellega ühtima.

- Ilma kettakrüptimiseta masinal muudab see ainult sinu sisselogimisparooli.
- Kui muudatus katkeb, käivita _Uuendamine > Parool_ uuesti. See küsib parooli, mis ketta praegu avab, viib muudatuse lõpule ja määrab sinu sisselogimisparooli selleks.
- Teise krüpteeritud ketta parooli muutmiseks käivita terminalis `omarchy drive password`.

## Arvuti jagamine

_Seadistamine > Kasutajad > Lisa_ annab kellelegi teisele sinu arvutis konto. Igaüks valib oma parooli ja sellest paroolist piisab ütlemaks, kes sa oled: sisesta arvuti käivitumisel enda oma ja avaneb sinu töölaud, sisesta nende oma ja avaneb nende töölaud. Sisselogimisekraan töötab samamoodi.

Inimese vahetamiseks lukusta ekraan ja lase neil oma parool sisestada. Sinu töölaud jääb nende oma taha avatuks ja tuleb tagasi sellisena, nagu selle jätsid, kui lukustad nende oma ja sisestad enda oma. Ülemise riba paremas otsas olev inimeste ikoon näitab, kes on sisse logitud ja kui palju ruumi igaühe failid võtavad; kellegi sealt valimine lukustab ekraani sinu eest. Sulgemine või taaskäivitamine hoiatab sind, kui keegi teine on veel sisse logitud.

- **Administraatorid** saavad süsteemi muuta ning inimesi lisada või kustutada. **Standardkasutajad** ei saa.
- Iga parool peab olema kõigi teiste omadest erinev. Administraator saab _Seadistamine > Kasutajad_ all igaühele uue määrata. Standardkasutajad muudavad enda oma _Uuendamine > Parool_ all, välja arvatud juhul, kui arvuti on krüpteeritud, kus seda teeb administraator.
- Krüpteeritud arvutil avab iga inimese parool ketta, nii et ketas on ainult nii turvaline kui nende seast nõrgim. Kontod hoiavad inimesi igapäevases kasutuses üksteise failidest eemal, kuid keegi, kes oskab ketta avada ja teab, kuidas, saab lugeda kõike sellel olevat, nii et jaga arvutit inimestega, keda usaldad.
- Ketta lukustus (allpool) töötab ühe inimese jaoks. Teise lisamine lülitab selle koos taastevõtmega välja.
- Kui kellegi kustutad, lõpetab tema parool ketta avamise. Saad tema failid alles hoida, mis saavad seejärel sinu omadeks.

## Paroolita sudo

Mõnikord tahad, et `sudo` lõpetaks küsimise, kõige sagedamini siis, kui AI agent teeb sinu eest pikka süsteemitööd. _Seadistamine > Turvalisus > Paroolita Sudo_ lülitab selle sisse ja see jääb sisse, ka taaskäivituste korral, kuni selle välja lülitad. Hoiatusikoon, enamikus teemades punane, asub kogu aeg ülemisel ribal teiste näidikute kõrval. Klõpsa seda või käivita käsk uuesti, et paroolita sudo välja lülitada. Terminalist on see `omarchy security passwordless sudo`.

Kui käsk teatab autoriseerimis- või puhastusveast, lahenda see enne uuesti proovimist: viga ei tähenda, et paroolita sudo oleks välja lülitatud.

Ole selle osas selge pilguga: kui see on sisse lülitatud, saab kõik, mis töötab sinu kasutajana, teha kõike root-kasutajana, ilma et küsitaks. See on kogu mõte ja see on ka kogu risk.

## Ketta lukustus

TPM 2.0 turvakiibiga arvutil seob _Seadistamine > Turvalisus > Ketta lukustus_ sinu krüpteeritud ketta selle arvutiga. Sisestad käivitamisel endiselt sama kettaparooli, kuid see töötab ainult koos kiibiga, nii et keegi, kes ketta välja võtab või selle kopeerib, ei saa seda ainult parooliga avada. Uus install lülitab selle tavaliselt ise sisse, kui arvuti seda toetab, kuid jätab selle välja lülitatuks krüpteeritud kettal, mille ise ette valmistasid.

Selle sisselülitamine annab sulle taastevõtme, välja arvatud juhul, kui kettal juba on üks. Salvesta see oma paroolihaldurisse: see avab ketta, kui kiip kunagi lähtestatakse või asendatakse. Vali Ketta lukustus uuesti, et see välja lülitada, mida peaksid tegema enne ketta teise arvutisse viimist või emaplaadi asendamist. Terminalis teeb sama `omarchy security tpm`.

## Paroolita sisselogimine

Mõned masinad peavad käivituma nii, et keegi pole kohal kettaparooli sisestamas: kaugmasin, koduserver või masin, mille oled agendile üle andnud. _Seadistamine > Turvalisus > Paroolita sisselogimine_ paneb alglaadimiskujutisse võtme, mis ketta avab, nii et masin käivitub otse sinu töölauale. Unerežiimist või jõudeoleku ekraanilt ärkamine lõpetab samuti parooli küsimise, nii et sinult küsitakse ainult siis, kui ekraani ise lukustasid. See jääb sisse, koos hoiatusikooniga ülemisel ribal, kuni klõpsad seda ikooni või käivitad selle uuesti, et see välja lülitada, mis eemaldab võtme kettalt.

Kui see on sisse lülitatud, ei kaitse krüptimine masinat enam kellegi eest, kes selle ära võtab: võti liigub sellega kaasa. Lülita see sisse ainult nii kauaks, kui seda vajad. (Selliste masinate käed-vabad installide kohta vaata [järelevalveta installid](06-unattended-installs.md).)

## SSH võtmed

Igal TPM-iga, enamikku sülearvutitesse alates 2016. aastast sisseehitatud turvakiibiga arvutil võib olla oma SSH võti, mis on seotud selle kiibiga. Midagi salajast ei kopeerita kunagi sinu arvutite vahel ja sülearvuti kaotamine tähendab ühe võtme eemaldamist. Käivita `omarchy security ssh key`, et näha selle arvuti avalikku võtit. Esimesel korral loob see ühe.

Võti töötab ilma paroolifraasi või küsimiseta ja selle fail on igal teisel masinal kasutu, nii et seda ei saa ära kopeerida ja mujal kasutada. Programm, mis töötab sinuna selles arvutis, saab seda selle töötamise ajal siiski kasutada. TPM võtmed on ECDSA, mitte Ed25519, mida nii GitHub kui ka OpenSSH aktsepteerivad.

TPM-ita arvuti, näiteks Apple Silicon Mac, ei saa Omarchylt võtit. Too oma, koos paroolifraasiga.

Võtme kasutamiseks oma arvutite vahel logi sisse käsuga `gh auth login`, et SSH menüüs kuvataks Avalda ja Tühista.

1. Vali igal arvutil _Seadistamine > Turvalisus > SSH > Avalda võti GitHubi_ või käivita `omarchy security ssh publish`. See loob võtme, kui seda veel pole, kopeerib selle ja avab GitHubi lehe selle lisamiseks. Pane sellele pealkirjaks arvuti nimi, et saaksid neid eristada. See võimaldab sul ka `git push` SSH kaudu teha.
2. Arvutil, kuhu tahad sisse logida, vali _Seadistamine > Turvalisus > SSH > Luba sisselogimised_ ja vali oma võtmete hankimine GitHubist.
3. Kui lisad või eemaldad arvuti, vali _Seadistamine > Turvalisus > SSH > Sünkrooni võtmed GitHubist_ (või käivita `omarchy security ssh sync`) nendel, kuhu sisse logid. See lisab pärast seda avaldatud võtmed ja eemaldab need, mille oled GitHubist kustutanud. Käsitsi lisatud võtmed jäetakse rahule. Iga konto on seotud selle GitHubi konto ID-ga, nii et kui keegi teine kunagi sinu kasutajanime üle võtab, keeldub sünkroonimine, selle asemel et nende võtmeid sisse lasta. Pärast oma konto ümbernimetamist sünkrooni uus nimi.

Arvuti eemaldamiseks või kaotatud arvuti juurdepääsu äralõikamiseks vali _Seadistamine > Turvalisus > SSH > Tühista võti GitHubis_ (või käivita `omarchy security ssh revoke`). See avab GitHubi lehe sinu võtmetega ja näitab selle arvuti sõrmejälge, et saaksid õige kustutada, seejärel sünkrooni nagu 3. etapis. Kui kustutad oma GitHubi kontolt viimase võtme, keeldub sünkroonimine, selle asemel et sind välja lukustada, nii et eemalda selle `github:` rida failist `~/.ssh/authorized_keys` käsitsi.

Kui sünkroonitud konto igal võtmel on juba kohalikud SSH piirangud, salvestab sünkroonimine selle GitHubi konto ID `# omarchy-ssh-sync` kommentaari failis `~/.ssh/authorized_keys`. Eemalda see kommentaar, et sünkroonimine lõpetada, säilitades samal ajal oma piiratud võtmed.

GitHub eemaldab võtmed, mida pole sellega aasta jooksul kasutatud. Arvuti, mis logib kunagi sisse ainult sinu teistesse arvutitesse, langeb sel viisil välja ja järgmine sünkroonimine eemaldab selle juurdepääsu.

## SSH agent

TPM-iga arvutil käitab Omarchy karbist võttes SSH agenti: TPM agenti, mis hoiab selle arvuti võtit. Teised võtmed, mille lisad käsuga `ssh-add`, lähevad selle taga OpenSSH enda agenti, nii et üks agent teenindab mõlemat ja sisestad võtme paroolifraasi üks kord sisselogimise kohta.

Kui seadistasid varem vanema gcr agendi, jättis Omarchy selle rahule. Üleminekuks vali _Seadistamine > Turvalisus > SSH > Lülitu TPM-ile_, seejärel logi välja ja tagasi sisse. See loob selle arvuti võtme ja kui `~/.ssh/config` saadab ssh gcr-i, suunab see selle rea TPM agendile ja säilitab vana faili nimega `~/.ssh/config.bak`. Käivita `ssh-add path/to/private-key` pärast iga sisselogimist, et avada võti, mille gcr sinu võtmehoidlast avas.

Kui kasutad SSH jaoks 1Passwordi, saadab selle `IdentityAgent` rida failis `~/.ssh/config` ssh selle arvuti võtmest mööda ja `omarchy security ssh key` ütleb seda. Eemalda see rida, et TPM võtit kasutada, või säilita mõlemad: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` näitab, kuidas lasta TPM agendil jõuda ka 1Passwordi võtmeteni.

## Tulemüür

Tulemüür on vaikimisi sisse lülitatud ja blokeerib kogu sissetuleva liikluse, mõne erandiga:

| Lubatud sisse | Miks |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) failide jagamine |
| Multicast DNS (port 5353) | Võimaldab printeritel ja teistel sinu võrgus olevatel seadmetel üksteist leida. See teatab seal ka sinu arvuti nime. |
| Ping, DHCP ja UPnP avastamine | UFW standardlubadused, sealhulgas aadressi saamine sinu ruuterilt |
| DNS päringud Docker konteineritelt | Aktsepteeritakse ainult Docker silla aadressil (172.17.0.1), arvuti enda resolveril, privaatsetest aadressivahemikest, mida Docker oma konteineritele annab |

Veel kaks asja on lukustatud, mille puhul võiksid eeldada, et need on avatud:

- **SSH on välja lülitatud**, kuni selle lülitad sisse _Seadistamine > Turvalisus > SSH > Luba sisselogimised_ kaudu, mis autoriseerib sinu SSH võtme, lülitab parooliga sisselogimised välja ja avab alles seejärel pordi 22 (kiirus piiratud jõurünnakute vastu). _Peata sisselogimised_ samas menüüs lülitab selle uuesti välja.
- **Docker ei saa kogemata maailmale porte avada.** Omarchy kasutab [ufw-docker](https://github.com/chaifeng/ufw-docker) seadistust, et hoida sinu konteinereid kokku puutumast.

## Kust sinu tarkvara pärineb

Vaikimisi tugineb Omarchy ainult pakettidele Arch enda core/extra/multilib hoidlatest (ARM masinatel Arch Linux ARM omadest) ja selle enda Omarchy Package Repository. Sisseehitatud brauseri ja redaktori installerid kasutavad samuti neid hoidlaid. Saad endiselt tarkvara installida AUR-ist, kasutades _Installi > AUR_.

Omarchy levitamise infrastruktuur (ISO-d, Omarchy paketid, Arch peegel) on majutatud Cloudflare CDN-is, selle DDoS kaitse taga, mis hoiab selle saadaval. Kõik on allkirjastatud, vaata [allkirjastamisvõtmeid](#signing-keys).

## Juba kasutatud masina edasiandmine

Kui annad oma masina kellelegi teisele üle, ei pea sa seda uuesti installima. Käivita Omarchy menüüs _Eemalda > Tehase lähtestamine_, sisesta kinnitamiseks `reset`, sisesta küsimisel oma ketta krüptimisparool ja taaskäivita.

See kustutab iga kasutajakonto ja kõik kaustas `/home`, viskab ära kõik paketid ja süsteemimuudatused, mille oled pärast installimist teinud, ning puhastab masina identiteedi: võrguühendused, hostivõtmed ja kõik. Mis tagasi üles tuleb, on esimeselt alglaadimiselt pärit seadistusviisard, mis on valmis selle uue omaniku jaoks oma nime ja parooli sisestamiseks, mis avab ka ketta, kui see on krüpteeritud.

Kolm asja, mida enne teada:

- See töötab, taastades baasjoone [hetktõmmise](48-system-snapshots.md), mille installer teeb, nii et see on saadaval ainult masinatel, mis on installitud Omarchy ISO-lt.
- Tehase lähtestamine ei ole turvaline kustutamine. Krüpteerimata kettal kustutab see sinu failid ja krüpteeritud kettal muudab see parooli, ilma seal olnut uuesti krüptimata. Kui andmed olid tundlikud, kasuta enne uuesti installimist ja masina üleandmist ketta tootja turvalise kustutamise protseduuri.
- Kui lülitasid Secure Boot sisse, [lülita see välja](#turn-off-secure-boot) enne lähtestamist. Masin, mis viidi Secure Boot jaoks systemd-boot juurde, läheb tagasi oma algse alglaaduri juurde, nii et selle järgmine omanik seadistab Secure Boot algusest peale.

## Allkirjastamisvõtmed

Iga Omarchy ISO ja pakett on allkirjastatud, nii et saad kontrollida, et allalaaditu on see, mille Omarchy avaldas. Kõigi ISO allkirjade ja Omarchy repo pakettide avalik võti on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kontrolli openpgp.org-is](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakett `omarchy/omarchy-keyring` sisaldab seda samuti ja selle kaudu jõuab iga tulevane võtmemuudatus sinu masinasse.

Iga ISO väljalaske allkirja leiad, lisades selle URL-ile `.sig`, näiteks `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` või `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. China väljaande ISO-d algavad selle asemel `omarchy-cn`-ga, näiteks `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot paneb sinu arvuti enne nende käivitamist kontrollima, et alglaadur (väike programm, mis Omarchy käivitab) ja kernel on allkirjastatud, nii et midagi rikutut ei saa alglaadimisel laadida. Igapäevaseks kasutamiseks pole sul seda vaja, kuid mõned mängud vajavad, näiteks [Fortnite](23-gaming.md#fortnite).

See töötab enamikul Intel ja AMD arvutitel ning UEFI ARM64 masinatel, millel on TPM 2.0, ARM SMMU ja allkirjastatud ARM64 kernel (`linux-omarchy-efi-signed`, näiteks toetatud Snapdragon sülearvutid). See pole saadaval Macidel, Raspberry Pi-l, Steam Deckil ega ARM masinatel, millel pole TPM 2.0 või UEFI Secure Boot võtmehaldust.

Lihtsaim viis selle seadistamiseks on Omarchy menüüs (`Super + Space`) olev _Seadistamine > Turvalisus > Secure Boot_, mis juhendab sind läbi seadistuse ja avaneb pärast iga taaskäivitamist uuesti. Kui seda menüüelementi seal pole, pole Secure Boot sellel installil saadaval. Allolevad sammud on sama asi käsitsi tehtuna. MSI plaatidel kontrolli ka 4. etapis püsivara eelseadistust jaotises [Secure Boot sisselülitamine](#turn-on-secure-boot).

Mitu sammu toimub sinu UEFI seadetes, püsivara seadistusekraanil, mida varem nimetati BIOS-iks. `systemctl reboot --firmware-setup` taaskäivitab otse sinna.

### Enne alustamist

Tea, millest loobud:

- Talveuni ei tööta, kui Secure Boot on sisse lülitatud.
- Mõnda vanemat hetktõmmist ei saa taastada.

Seejärel kontrolli igaüht neist:

- **Windows koos BitLockeriga?** [Peata BitLocker](#windows-and-bitlocker) enne, kui oma UEFI seadetes midagi muudad.
- **Ajakohane?** Käivita `omarchy update` ja taaskäivita, kui see palub.
- **TPM 2.0 ja IOMMU sisse lülitatud?** Lülita oma UEFI seadetes sisse **TPM 2.0**, sinu arvutis olev turvakiip (sageli nimetatakse Intel PTT või AMD fTPM), ja **IOMMU**, mis piirab, milleni seadmed mälus jõuavad (Intel VT-d või AMD-Vi).
- **Kas saad Secure Boot võtmeid kustutada?** Sinu UEFI seaded peavad seda lubama. Mõned sülearvutid, näiteks paljud Razer Blades, ei luba ja ei saa Secure Boot veel kasutada.
- **Ikka Limine MBR kettaga?** Enne, kui Omarchy saab Secure Boot jaoks systemd-boot juurde lülituda, peab ketas, mis hoiab sinu EFI süsteemipartitsiooni, kasutama GPT-d. Lülitus peatub enne muudatuste tegemist, kui leiab MBR-i (`dos`).
- **Milline alglaadur?** Käivita `omarchy boot backend`. Kui see ütleb `limine`, pead kasutama allolevate sammude asemel menüüd, sest see viib sinu arvuti esmalt systemd-boot juurde, alglaaduri juurde, mida Secure Boot vajab. See võtab kaks taaskäivitamist ja seda ei saa tagasi võtta. Liikumine kustutab sinu vanemad hetktõmmised ja Windows võib alglaadimismenüüst ära kaduda, nii et veendu enne alustamist, et sinu arvuti enda alglaadimismenüü saab Windowsi käivitada.

### Secure Boot sisselülitamine

1. Kontrolli, kas sinu arvuti on valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kui see ei prindi midagi, oled valmis. Kui see teatab probleemist, paranda see (vaata [Tõrkeotsing](#troubleshooting)) ja käivita kontroll uuesti.

2. Kui oled juba Omarchy Secure Boot seadistanud ja selle võtmed alles hoidnud või haldad oma võtmeid `sbctl`-ga, jäta vahele 3. etapini. Kui tugined teistele kohandatud Secure Boot võtmetele, peatu siin ja kontrolli nendega, kes neid võtmeid haldavad. Nende muutmine võib peatada teise operatsioonisüsteemi käivitumise. Vastasel juhul taaskäivita oma UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja järgi allpool oma püsivara jaoks olevaid samme, et siseneda Setup Mode. Salvesta oma viimased muudatused ja käivita Omarchy.

3. Tagasi Omarchys registreeri Secure Boot võtmed:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 puhul taaskäivita käsuga `systemctl reboot --firmware-setup` otse UEFI seadetesse ja määra **Secure Boot** enne Omarchy käivitamist **Enabled**. Esimesel alglaadimisel kohe pärast **Clear All Secure Boot Keys** võib HP püsivara äsja registreeritud võtmed üks kord kustutada (isegi otse UEFI-sse sisenedes); kui UEFI näitab endiselt **Platform Key: Not Enrolled**, välju salvestamata, registreeri veel üks kord ja seejärel luba UEFI-s **Secure Boot**. Teistel mudelitel taaskäivita tavapäraselt.

4. Enamik arvuteid lülitab Secure Boot pärast seda ise sisse. Kui sinu oma ei tee seda, lülita see oma UEFI seadetes sisse. ASUS plaatidel määra ka **OS Type** väärtuseks **Windows UEFI Mode**.

   MSI plaatidel, kui sinu UEFI seadetes on valik **Secure Boot Preset**, veendu, et see oleks määratud **Maximum Security**, isegi kui Secure Boot lülitus automaatselt sisse. Tee seda enne BitLockeri jätkamist, kui selle peatasid. Eelseadistus **Hardware/OS Compatibility** võib lubada alglaadimiskomponente, mis läbivad allkirjakontrolli ebaõnnestunult.

5. Kontrolli, et see töötab. Iga rida peaks ütlema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kui peatasid BitLockeri, käivita Windows ja [lülita see tagasi sisse](#windows-and-bitlocker).

### Secure Boot võtmete kustutamine

Setup Mode sisenemiseks kasuta oma püsivara jaoks olevaid samme. Teistel brändidel vali valik, mis kustutab **kõik** Secure Boot võtmed. Vali **Restore Factory Keys** ainult siis, kui need sammud seda nõuavad. Väldi **Reset All Keys** ja **Reset BIOS Defaults**. Menüünimed erinevad mudelite vahel, nii et kontrolli oma arvuti kasutusjuhendit, kui valikut ei leia.

| Bränd | Kust seda leida |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: luba **Custom Mode**, seejärel **Delete All Keys**. Jäta Custom Mode sisse. Mudelitel, millel on InsydeH2O _Security_ menüü (näiteks XPS 13 DX13260), määra **Secure Boot** väärtuseks **Enabled**, **Select Secure Mode** väärtuseks **Audit Mode**, seejärel luba _Expert Key Management_ all **Custom Mode** ja määra **Delete all Keys** väärtuseks **YES**; aktsepteeri iga taaskäivitamisel näidatud kinnituskoodi. Vaata [Tõrkeotsing](#troubleshooting). Kui ekraan jääb pärast seda käivitamisel mustaks graafikakaardiga lauaarvutil, ühenda monitor selle asemel emaplaadi külge. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Mõnel mudelil ei kustuta **Reset to Setup Mode** neid kõiki. |
| **ASUS** | _Boot > Secure Boot_: määra **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: määra **Secure Boot Mode** väärtuseks **Custom**, lülita välja **Provision Factory Default Keys**, seejärel _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: määra **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Reset to Setup Mode_. Vasta ei, kui see pakub **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: määra **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (või OmniBookil _Boot Options_): **Clear All Secure Boot Keys**, seejärel kinnita taaskäivitamisel. |
| **Framework** | _Security > Secure Boot > PK Options_: kustuta ainult **Platform Key (PK)**. Jäta **Enforce Secure Boot** PK kustutamise ajal nii, nagu see on. Väldi **Erase all Secure Boot Settings**, mis võib mõjutatud püsivaral Secure Boot oleku Linuxi eest peita. Kui oled võtmed juba kustutanud, lülita **Enforce Secure Boot** välja, vali **Restore Secure Boot to Factory Settings**, seejärel salvesta ja käivita Omarchy üks kord. Naase püsivara juurde, et PK kustutada, ja jäta **Enforce Secure Boot** välja, kuni Omarchy oma võtmed registreerib. Pärast registreerimist ja taaskäivitamist lülita UEFI-s **Enforce Secure Boot** tagasi sisse, kui Secure Boot jääb välja. |

### Windows ja BitLocker

BitLocker on Windowsi kettakrüptimine ja see võib nõuda oma taastevõtit, kui alglaadimisseadistus muutub. Nii et kui kasutad ka Windowsi koos BitLockeriga, peata see Secure Boot seadistamise ajaks. (Peatamisest piisab siin. Omarchy installimine Windowsi kõrvale on erinev: selleks tuleb BitLocker [täielikult välja lülitada](04-dual-boot-install.md#bitlocker).)

Esmalt salvesta oma 48-kohaline taastevõti kuhugi mujale kui sellesse arvutisse. Seejärel, enne mis tahes UEFI seadete muutmist, ava Windowsis administraatorina terminal ja käivita:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kui oled valmis BitLockerit tagasi sisse lülitama, käivita Windows oma arvuti enda alglaadimismenüüst ja käivita see administraatori terminalis.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot väljalülitamine

1. Kui kasutad Windowsi koos BitLockeriga, [peata see](#windows-and-bitlocker) esmalt.
2. Taaskäivita käsuga `systemctl reboot --firmware-setup` oma UEFI seadetesse ja määra **Secure Boot** väärtuseks **Disabled**.
3. Tagasi Omarchys käivita:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kui peatasid BitLockeri, käivita Windows ja [lülita see tagasi sisse](#windows-and-bitlocker).

### Tõrkeotsing

| Probleem | Parandus |
|---|---|
| Kontroll mainib DKMS mooduleid | DKMS moodulid on draiverid, mille sinu arvuti ise ehitas, ja Secure Boot ei saa neid laadida. Eemalda `-dkms` pakett, mille see nimetab, ja selle järelejäänud kaust kaustas `/var/lib/dkms`, või asenda see Omarchy allkirjastatud versiooniga, näiteks `linux-omarchy-nvidia-open` paketi `nvidia-open-dkms` jaoks. Xboxi kontrollerite jaoks käivita `omarchy install gaming xbox-controllers`. Allkirjastatud draiverid vajavad, et `linux-omarchy` oleks sinu ainus kernel ja et seda ei hoitaks uuendustest tagasi. |
| TPM 2.0 puudub | Lülita oma UEFI seadetes sisse **TPM 2.0** (Intel PTT või AMD fTPM). Kui on PCR panga seadistus, vali **SHA-256**. |
| IOMMU pole saadaval | Lülita oma UEFI seadetes sisse **Intel VT-d** või **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Käivita `sudo omarchy boot rebuild` ja taaskäivita. |
| `immutable` võtmeviga registreerimise ajal | Olemasolev püsivara võti võib registreerimist blokeerida. Kui seadistad uute võtmetega, järgi [oma püsivara juhiseid](#clearing-secure-boot-keys), et siseneda Setup Mode. |
| Seadistus palub sul pidevalt võtmeid kustutada või UEFI pakub ainult **Audit Mode** | Mõjutatud Delli püsivaral kustuta kõik Secure Boot võtmed ja vali UEFI-s **Audit Mode**. XPS 13 DX13260 InsydeH2O püsivaral (_Security_ vahekaart) määra **Secure Boot** väärtuseks **Enabled**, **Select Secure Mode** väärtuseks **Audit Mode**, seejärel määra _Expert Key Management_ all **Custom Mode** väärtuseks **Enabled** ja **Delete all Keys** väärtuseks **YES** ning aktsepteeri taaskäivitamisel näidatud kinnituskoodi. Secure Boot jõustamine jääb välja, kui püsivara on Audit Mode. Käivita Omarchy ja ava _Seadistamine > Turvalisus > Secure Boot_. Vali **Re-enroll Secure Boot keys**, kui seda pakutakse, seejärel kinnita **Enable Secure Boot now?** ja järgi viisardi taaskäivitamisjuhiseid. |
| `SecureBoot=0` pärast taaskäivitamist | Lülita oma UEFI seadetes sisse **Secure Boot**. ASUS plaatidel määra ka **OS Type** väärtuseks **Windows UEFI Mode**. |
| `extra signature` viga | Teine tööriist, näiteks `sbctl sign`, allkirjastas Omarchy alglaadimisfailid uuesti. Käivita `sudo omarchy boot secure status` ja kasuta `sudo sbctl remove-file <path>` iga tee jaoks, mis on loetletud real `sbctl tracking`. Kui viga nimetab kernelit, installi see uuesti käsuga `sudo pacman -S linux-omarchy`. Kui see nimetab laadurit, käivita `sudo pacman -S systemd-boot-omarchy-signed`. Seejärel käivita `sudo omarchy boot rebuild`. Ära kasuta Omarchy failidel `sbctl sign`. |
| Tehase lähtestamine või hetktõmmise taastamine keeldub töötamast | [Lülita Secure Boot välja](#turn-off-secure-boot) esmalt. |
