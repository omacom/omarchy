# Turvalisus

Omarchy võtab turvalisust äärmiselt tõsiselt. See peab olema operatsioonisüsteem, mida saad kasutada _päris töö_ tegemiseks _päris maailmas_, kus sülearvuti kaotamine ei saa põhjustada turvahädaolukorda. Karbist võttes, ilma et sa peaksid midagi seadistama:

- **Praegune Omarchy ISO krüpteerib su süsteemi ja failid.** See kasutab LUKS-i, standardset Linuxi kettakrüpteerimist. Su kettaparool kaitseb su faile, kui su arvuti kaob või varastatakse. Vanemad paigaldused võidi seadistada ilma krüpteerimiseta.
- **Tulemüür on sees.** Kogu sissetulev liiklus on blokeeritud, välja arvatud see vähese, mida koduvõrk vajab. Vaata [tulemüüri](#the-firewall).
- **Turvaparandused saabuvad kiiresti.** Arch, distributsioon, millele Omarchy on ehitatud, on jooksvalt uuenev distributsioon, nii et iga haavatavuse parandus on saadaval kohe, kui see on pakendatud. Käivita `omarchy update` ja sul on see olemas.
- **Su tarkvara tuleb lühikesest allikate loendist.** Vaata, [kust su tarkvara tuleb](#where-your-software-comes-from).

Selle peatüki ülejäänud osa räägib sellest, mida sa saad muuta: su paroolid, millal masin neid küsib, kuidas masin edasi anda ja Secure Boot. Sõrmejälje ja FIDO2-ga sisselogimise kohta vaata [riistvaralist autentimist](38-hardware-authentication.md).

## Paroolide muutmine

Krüpteeritud paigaldusel on kaks parooli: üks avab ketta käivitamisel, teine on sisselogimiseks ja `sudo` jaoks. Seadistamine teeb need samaks ja Omarchy menüü _Uuendus > Parool_ (`Super + Space`) muudab mõlemat koos, nii et need jäävad samaks. See küsib praegust kettaparooli, seejärel uut, muudab ketta oma ja määrab seejärel su sisselogimisparooli sellega ühtima.

- Ilma kettakrüpteerimiseta masinal muudab see ainult su sisselogimisparooli.
- Kui muutmine katkeb, käivita _Uuendus > Parool_ uuesti. See küsib parooli, mis ketta praegu avab, viib muutmise lõpule ja määrab su sisselogimisparooli selleks.
- Teise krüpteeritud ketta parooli muutmiseks käivita terminalis `omarchy drive password`.

## Paroolita sudo

Mõnikord tahad, et `sudo` lõpetaks küsimise, kõige sagedamini siis, kui AI agent teeb su eest pikka süsteemitööd. _Seadistamine > Turvalisus > Paroolita sudo_ küsib, kui kauaks juurdepääsu lubada: **15 minutit**, **1 tund**, **1 päev** või **Püsivalt**. Punane hoiatusikoon ilmub ülemisel ribal teiste näidikute kõrvale, kuni juurdepääs on aktiivne. Klõpsa seda või käivita käsk uuesti, et juurdepääs välja lülitada. Sa saad ka oma minutite arvu (1 kuni 1440) anda käsuga `omarchy security passwordless sudo 30` või kasutada käsku `omarchy security passwordless sudo permanent`.

Ajastatud juurdepääs aegub automaatselt, sealhulgas kohe pärast jätkamist peatamisest, mis ületas tähtaja. Arvuti taaskäivitamine lõpetab selle varem. Püsiv juurdepääs säilib taaskäivituste järel ja jääb lubatuks, kuni sa selle keelad.

Omarchy uuendus võib ajastatud juurdepääsu varem lõpetada. Ja kui käsk teatab autoriseerimis- või puhastusveast, lahenda see enne uuesti proovimist: viga ei tähenda, et paroolita juurdepääs on väljas.

Ole selle osas selge pilguga: kuni see on sees, saab kõik, mis töötab su kasutajana, teha kõike root-ina, ilma küsimata. See on kogu mõte ja see on ka kogu risk.

## Paroolita sisselogimine

Mõned masinad peavad käivituma nii, et keegi pole kohal kettaparooli sisestamas: kaugmasin, koduserver või masin, mille oled agendile andnud. _Seadistamine > Turvalisus > Paroolita sisselogimine_ paneb ketta avava võtme käivituspilti, nii et masin käivitub otse su töölauale, **Järgmiseks käivituseks**, **Järgmisteks 3 käivituseks** või **Alati**. Unerežiimist ärkamine lõpetab ka su parooli küsimise. Käivita see uuesti, et see välja lülitada, mis eemaldab võtme kettalt.

Kuni see on sees, ei kaitse krüpteerimine masinat enam selle vastu, kes selle võtab: võti liigub sellega kaasa. Lülita see sisse ainult nii kauaks, kui sul seda vaja on. (Selliste masinate käed-vabad paigalduste kohta vaata [järelevalveta paigaldusi](06-unattended-installs.md).)

## SSH võtmed

Igal arvutil, millel on TPM, enamikku sülearvutitesse alates 2016. aastast sisseehitatud turvakiip, võib olla oma SSH võti, mis on selle kiibiga seotud. Midagi salajast ei kopeerita kunagi su arvutite vahel ja sülearvuti kaotamine tähendab ühe võtme eemaldamist. Käivita `omarchy security ssh key`, et näha selle arvuti avalikku võtit. Esimesel korral loob see ühe.

Võti töötab ilma paroolifraasi või küsimiseta ja selle fail on kasutuskõlbmatu ühelgi teisel masinal, nii et seda ei saa ära kopeerida ja mujal kasutada. Programm, mis töötab sinuna sellel arvutil, saab seda selle töötamise ajal siiski kasutada. TPM-i võtmed on ECDSA, mitte Ed25519, mida nii GitHub kui ka OpenSSH aktsepteerivad.

TPM-ita arvuti, näiteks Apple Silicon Mac, ei saa Omarchylt võtit. Too oma, koos paroolifraasiga.

Võtme kasutamiseks oma arvutite vahel logi sisse käsuga `gh auth login`, et SSH menüüs näidata valikuid Avalda ja Tühista.

1. Vali iga arvuti puhul _Seadistamine > Turvalisus > SSH > Avalda SSH võti GitHubis_ või käivita `omarchy security ssh publish`. See loob võtme, kui seda veel pole, kopeerib selle ja avab GitHubi lehe selle lisamiseks. Pane sellele pealkirjaks arvuti nimi, et sa saaksid neid eristada. See võimaldab sul ka SSH kaudu `git push` teha.
2. Arvutil, kuhu tahad sisse logida, vali _Seadistamine > Turvalisus > SSH > Luba SSH sisselogimised_ ja vali, et haarata oma võtmed GitHubist.
3. Kui lisad või eemaldad arvuti, vali _Seadistamine > Turvalisus > SSH > Sünkrooni SSH võtmed GitHubist_ (või käivita `omarchy security ssh sync`) nendel, kuhu sisse logid. See lisab vahepeal avaldatud võtmed ja eemaldab need, mille oled GitHubist kustutanud. Käsitsi lisatud võtmed jäetakse rahule. Iga konto on seotud selle GitHubi konto ID-ga, nii et kui keegi teine kunagi su kasutajanime üle võtab, keeldub sünkroonimine, selle asemel et nende võtmed sisse lasta. Pärast oma konto ümbernimetamist sünkrooni uus nimi.

Arvuti kasutuse lõpetamiseks või kaotatud arvuti äralõikamiseks vali _Seadistamine > Turvalisus > SSH > Tühista SSH võti GitHubis_ (või käivita `omarchy security ssh revoke`). See avab GitHubi lehe su võtmetega ja näitab selle arvuti sõrmejälge, et sa saaksid õige kustutada, seejärel sünkrooni nagu 3. sammus. Kui kustutad oma GitHubi kontol viimase võtme, keeldub sünkroonimine, selle asemel et sind välja lukustada, nii et eemalda selle `github:` rida käsitsi failist `~/.ssh/authorized_keys`.

Kui igal sünkroonitud konto võtmel on juba kohalikud SSH piirangud, salvestab sünkroonimine selle GitHubi konto ID `# omarchy-ssh-sync` kommentaari failis `~/.ssh/authorized_keys`. Eemalda see kommentaar, et sünkroonimine peatada, hoides samal ajal oma piiratud võtmed alles.

GitHub eemaldab võtmed, mida pole sellega aasta jooksul kasutatud. Arvuti, mis logib kunagi ainult su teistesse arvutitesse, kukub sel viisil ära ja järgmine sünkroonimine eemaldab selle juurdepääsu.

## SSH agent

TPM-iga arvutil käitab Omarchy karbist võttes SSH agenti: TPM-agenti, mis hoiab selle arvuti võtit. Teised võtmed, mille lisad käsuga `ssh-add`, lähevad edasi OpenSSH enda agenti selle taga, nii et üks agent teenindab mõlemat ja sa sisestad võtme paroolifraasi üks kord sisselogimise kohta.

Kui seadistasid varem vanema gcr agendi, jättis Omarchy selle rahule. Üleminekuks vali _Seadistamine > Turvalisus > SSH > Lülita SSH TPM-ile_, seejärel logi välja ja tagasi sisse. See loob selle arvuti võtme ja kui `~/.ssh/config` saadab ssh gcr-i, suunab see selle rea TPM-agendile ja hoiab vana faili alles kui `~/.ssh/config.bak`. Käivita pärast iga sisselogimist `ssh-add path/to/private-key`, et avada võti, mille gcr varem su võtmehoidlast avas.

Kui kasutad SSH jaoks 1Passwordi, saadab selle `IdentityAgent` rida failis `~/.ssh/config` ssh selle arvuti võtmest mööda ja `omarchy security ssh key` ütleb nii. TPM-i võtme kasutamiseks eemalda see rida või hoia mõlemad alles: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` näitab, kuidas lasta TPM-agendil jõuda ka 1Passwordi võtmeteni.

## Tulemüür

Tulemüür on vaikimisi sees ja blokeerib kogu sissetuleva liikluse, mõne erandiga:

| Lubatud sisse | Miks |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) failijagamine |
| Multisaate DNS (port 5353) | Võimaldab printeritel ja teistel seadmetel su võrgus üksteist leida. See teatab seal ka su arvuti nime. |
| Ping, DHCP ja UPnP avastamine | UFW standardsed load, sealhulgas aadressi saamine su ruuterilt |
| DNS päringud Dockeri konteineritest | Aktsepteeritakse ainult Dockeri silla aadressil (172.17.0.1), arvuti enda resolverilt, privaatsetest aadressivahemikest, mida Docker oma konteineritele annab |

Veel kaks asja on lukus, mille puhul võiksid oodata, et need on avatud:

- **SSH on väljas**, kuni lülitad selle sisse valikuga _Seadistamine > Turvalisus > SSH > Luba SSH sisselogimised_, mis autoriseerib su SSH võtme, lülitab parooliga sisselogimised välja ja avab alles seejärel pordi 22 (kiirus on toore jõu vastu piiratud). _Peata SSH sisselogimised_ samas menüüs lülitab selle uuesti välja.
- **Docker ei saa kogemata maailmale porte avada.** Omarchy kasutab [ufw-docker](https://github.com/chaifeng/ufw-docker) seadistust, et hoida su konteinereid avalikuks muutumast.

## Kust su tarkvara tuleb

Vaikimisi tugineb Omarchy ainult Archi enda core/extra/multilib hoidlate pakettidele (ARM-masinate puhul Arch Linux ARM-i omadele) ja oma Omarchy paketihoidlale. Sa saad paigaldada tarkvara AUR-ist, kuid baaspaigaldus seda ei tee. Ainult mõned valikulised paigaldused, näiteks kolmandate osapoolte brauserid, võtavad AUR-ist.

Omarchy distributsiooni taristu (ISO-d, Omarchy paketid, Archi peegel) on majutatud Cloudflare'i CDN-is, selle DDoS-kaitse taga, mis hoiab selle kättesaadavana. Kõik on allkirjastatud, vaata [allkirjavõtmeid](#signing-keys).

## Kasutatud masina edasiandmine

Kui annad oma masina kellelegi teisele üle, ei pea sa seda uuesti paigaldama. Käivita Omarchy menüüs _Eemalda > Tehase lähtestamine_, kirjuta kinnitamiseks `reset`, sisesta vajaduse korral oma kettakrüpteerimise parool ja taaskäivita.

See pühib iga kasutajakonto ja kõik `/home`-is, viskab ära kõik paketid ja süsteemimuudatused, mille oled paigaldamisest saadik teinud, ja kustutab masina identiteedi: võrguühendused, hostivõtmed ja kõik. Tagasi tuleb esimese käivituse seadistusviisard, mis on valmis, et selle uus omanik sisestaks oma nime ja parooli, mis avab ka ketta, kui see on krüpteeritud.

Kolm asja, mida enne teada:

- See töötab, taastades baas [hetktõmmise](48-system-snapshots.md), mille paigaldaja võtab, nii et see on saadaval ainult masinatel, mis on paigaldatud Omarchy ISO-lt.
- Tehase lähtestamine ei ole turvaline kustutamine. Krüpteerimata kettal kustutab see su failid ja krüpteeritud kettal muudab see parooli, ilma seal olnut uuesti krüpteerimata. Kui andmed olid tundlikud, kasuta enne uuesti paigaldamist ja masina üleandmist ketta tootja turvalise kustutamise protseduuri.
- Kui lülitasid Secure Booti sisse, [lülita see välja](#turn-off-secure-boot) enne lähtestamist. Masin, mis viidi Secure Booti jaoks systemd-bootile, läheb tagasi oma algsele alglaadurile, nii et selle järgmine omanik seadistab Secure Booti algusest peale.

## Allkirjavõtmed

Iga Omarchy ISO ja pakett on allkirjastatud, nii et sa saad kontrollida, et allalaaditu on see, mille Omarchy avaldas. Avalik võti kõigi ISO allkirjade ja Omarchy hoidla pakettide jaoks on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kontrolli openpgp.org-is](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakett `omarchy/omarchy-keyring` sisaldab seda samuti ja see on viis, kuidas iga tulevane võtmemuudatus su masinasse jõuab.

Iga ISO väljalaske allkirja leiad, lisades selle URL-ile `.sig`, näiteks `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` või `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Hiina väljaande ISO-d algavad selle asemel `omarchy-cn`-iga, näiteks `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot paneb su arvuti kontrollima, et alglaadur (väike programm, mis Omarchy käivitab) ja kernel on enne nende käivitamist allkirjastatud, nii et midagi rikutut ei saa käivitamisel laadida. Sa ei vaja seda igapäevaseks kasutamiseks, kuid mõned mängud vajavad, näiteks [Fortnite](23-gaming.md#fortnite).

See töötab enamikul Intel ja AMD arvutitel ning UEFI ARM64 masinatel, millel on TPM 2.0, ARM SMMU ja allkirjastatud ARM64 kernel (`linux-omarchy-efi-signed`, näiteks toetatud Snapdragoni sülearvutid). See ei ole saadaval Macidel, Raspberry Pi-l, Steam Deckil, HP ZBook Ultra G3a 16-l ega ARM-masinate puhul, millel pole TPM 2.0 ega UEFI Secure Booti võtmehaldust. ZBook vajab unerežiimi lahendust, mis läheb Secure Bootiga vastuollu.

Lihtsaim viis selle seadistamiseks on Omarchy menüüs (`Super + Space`) _Seadistamine > Turvalisus > Secure Boot_, mis juhendab sind läbi kõige allpool oleva ja avaneb pärast iga taaskäivitust uuesti. Kui seda menüüpunkti pole, ei ole Secure Boot selles paigalduses saadaval. Allolevad sammud on sama asi käsitsi tehtuna.

Mitu sammu toimub su UEFI seadetes, püsivara seadistuskuval, mida varem nimetati BIOS-iks. `systemctl reboot --firmware-setup` taaskäivitab otse sinna.

### Enne alustamist

Tea, millest loobud:

- Talveuni ei tööta, kui Secure Boot on sees.
- Mõnda vanemat hetktõmmist ei saa taastada.

Seejärel kontrolli neid kõiki:

- **Windows koos BitLockeriga?** [Peata BitLocker](#windows-and-bitlocker) enne, kui muudad midagi oma UEFI seadetes.
- **Ajakohane?** Käivita `omarchy update` ja taaskäivita, kui see sind palub.
- **TPM 2.0 ja IOMMU sees?** Lülita oma UEFI seadetes sisse **TPM 2.0**, su arvutis olev turvakiip (seda nimetatakse sageli Intel PTT või AMD fTPM), ja **IOMMU**, mis piirab, milleni seadmed mälus jõuavad (Intel VT-d või AMD-Vi).
- **Kas saad Secure Booti võtmed kustutada?** Su UEFI seaded peavad seda lubama. Mõned sülearvutid, näiteks paljud Razer Blade'id, ei luba ja ei saa Secure Booti veel kasutada.
- **Ikka Limine koos MBR-kettaga?** Enne, kui Omarchy saab Secure Booti jaoks systemd-bootile lülituda, peab ketas, millel on su EFI süsteemipartitsioon, kasutama GPT-d. Lülitumine peatub enne muudatuste tegemist, kui see leiab MBR-i (`dos`).
- **Milline alglaadur?** Käivita `omarchy boot backend`. Kui see ütleb `limine`, pead allolevate sammude asemel kasutama menüüd, sest see viib su arvuti esmalt systemd-bootile, alglaadurile, mida Secure Boot vajab. See võtab kaks taaskäivitust ja seda ei saa tagasi võtta. Üleviimine kustutab su vanemad hetktõmmised ja Windows võib käivitusmenüüst ära kukkuda, nii et veendu enne alustamist, et su arvuti oma käivitusmenüü saab Windowsi käivitada.

### Secure Booti sisselülitamine

1. Kontrolli, kas su arvuti on valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kui see ei prindi midagi, oled valmis. Kui see teatab probleemist, paranda see (vaata [Tõrkeotsingut](#troubleshooting)) ja käivita kontroll uuesti.

2. Kui oled Omarchy Secure Booti juba seadistanud ja selle võtmed alles hoidnud või haldad oma võtmeid `sbctl`-iga, jätka 3. sammuga. Kui tugined teistele kohandatud Secure Booti võtmetele, peatu siin ja kontrolli nende võtmete haldajaga. Nende kustutamine võib takistada teise operatsioonisüsteemi käivitumist. Vastasel juhul taaskäivita `systemctl reboot --firmware-setup` abil oma UEFI seadetesse, kustuta kõik Secure Booti võtmed, nagu on näidatud allolevas tabelis, seejärel salvesta ja välju.

3. Tagasi Omarchys registreeri Secure Booti võtmed:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragoni X2 HP OmniBook Ultra 14 puhul taaskäivita `systemctl reboot --firmware-setup` abil otse UEFI seadetesse ja määra **Secure Boot** enne Omarchy käivitamist olekusse **Enabled**. Esimesel käivitamisel kohe pärast toimingut **Clear All Secure Boot Keys** võib HP püsivara äsja registreeritud võtmed ühe korra pühkida (isegi otse UEFI-sse sisenemisel); kui UEFI näitab ikka **Platform Key: Not Enrolled**, välju salvestamata, registreeri veel kord ja luba seejärel UEFI-s **Secure Boot**. Teiste mudelite puhul taaskäivita tavapäraselt.

4. Enamik arvuteid lülitab Secure Booti pärast seda ise sisse. Kui sinu oma seda ei tee, lülita see oma UEFI seadetes sisse. ASUS plaatide puhul määra ka **OS Type** olekusse **Windows UEFI Mode**.

5. Kontrolli, et see töötab. Iga rida peaks ütlema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kui peatasid BitLockeri, käivita Windows ja [lülita see uuesti sisse](#windows-and-bitlocker).

### Secure Booti võtmete kustutamine

Vali valik, mis kustutab **kõik** võtmed. Ära vali **Restore Factory Keys**, **Reset All Keys** ega **Reset BIOS Defaults**. Menüüde nimed erinevad mudeliti, nii et vaata oma arvuti juhendit, kui sa seda ei leia.

| Bränd | Kust seda leida |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: luba **Custom Mode**, seejärel **Delete All Keys**. Jäta Custom Mode sisse. InsydeH2O _Security_ menüüga mudelitel (näiteks XPS 13 DX13260) määra **Secure Boot** olekusse **Enabled**, **Select Secure Mode** olekusse **Audit Mode**, seejärel luba jaotises _Expert Key Management_ **Custom Mode** ja määra **Delete all Keys** olekusse **YES**; nõustu iga kinnituskoodiga, mis taaskäivitamisel näidatakse. Vaata [Tõrkeotsingut](#troubleshooting). Kui ekraan jääb graafikakaardiga lauaarvutil pärast seda käivitamisel mustaks, ühenda monitor selle asemel emaplaadiga. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Mõnel mudelil ei kustuta **Reset to Setup Mode** neid kõiki. |
| **ASUS** | _Boot > Secure Boot_: määra **Secure Boot Mode** olekusse **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: määra **Secure Boot Mode** olekusse **Custom**, lülita välja **Provision Factory Default Keys**, seejärel _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: määra **Secure Boot Mode** olekusse **Custom**, seejärel _Key Management > Reset to Setup Mode_. Vasta eitavalt, kui see pakub **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: määra **Secure Boot Mode** olekusse **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (või OmniBookil _Boot Options_): **Clear All Secure Boot Keys**, seejärel kinnita taaskäivitamisel. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jäta **Enforce Secure Boot** sisse. |

### Windows ja BitLocker

BitLocker on Windowsi kettakrüpteerimine ja see võib nõuda oma taastevõtit, kui käivitusseadistus muutub. Nii et kui kasutad ka Windowsi koos BitLockeriga, peata see Secure Booti seadistamise ajaks. (Siin piisab peatamisest. Omarchy paigaldamine Windowsi kõrvale on teine asi: selle jaoks peab BitLocker olema [täielikult välja lülitatud](04-dual-boot-install.md#bitlocker).)

Esmalt salvesta oma 48-kohaline taastevõti kuhugi mujale kui sellesse arvutisse. Seejärel ava enne UEFI seadete muutmist Windowsis administraatorina terminal ja käivita:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kui oled valmis BitLockerit uuesti sisse lülitama, käivita Windows oma arvuti käivitusmenüüst ja käivita see administraatori terminalis.

```powershell
manage-bde -protectors -enable C:
```

### Secure Booti väljalülitamine

1. Kui kasutad Windowsi koos BitLockeriga, [peata see](#windows-and-bitlocker) esmalt.
2. Taaskäivita `systemctl reboot --firmware-setup` abil oma UEFI seadetesse ja määra **Secure Boot** olekusse **Disabled**.
3. Tagasi Omarchys käivita:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kui peatasid BitLockeri, käivita Windows ja [lülita see uuesti sisse](#windows-and-bitlocker).

### Tõrkeotsing

| Probleem | Lahendus |
|---|---|
| Kontroll mainib DKMS-mooduleid | DKMS-moodulid on draiverid, mille su arvuti ise ehitas, ja Secure Boot ei saa neid laadida. Eemalda selle nimetatud `-dkms` pakett ja selle järelejäänud kaust kaustas `/var/lib/dkms` või asenda see Omarchy allkirjastatud versiooniga, näiteks `nvidia-open-dkms` puhul `linux-omarchy-nvidia-open`. Xboxi kontrollerite puhul käivita `omarchy install gaming xbox-controllers`. Allkirjastatud draiverid vajavad, et `linux-omarchy` oleks su ainus kernel ja et seda ei hoitaks uuendustest tagasi. |
| TPM 2.0 puudub | Lülita oma UEFI seadetes sisse **TPM 2.0** (Intel PTT või AMD fTPM). Kui on PCR-panga seade, vali **SHA-256**. |
| IOMMU ei ole saadaval | Lülita oma UEFI seadetes sisse **Intel VT-d** või **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Käivita `sudo omarchy boot rebuild` ja taaskäivita. |
| `immutable` võtme viga registreerimise ajal | Su püsivara võis kustutada ainult ühe võtme. Kui seadistad uute võtmetega, kasuta valikut, mis kustutab **kõik** Secure Booti võtmed. |
| Seadistamine palub jätkuvalt võtmed kustutada või UEFI pakub ainult valikut **Audit Mode** | Mõjutatud Delli püsivara puhul kustuta kõik Secure Booti võtmed ja vali UEFI-s **Audit Mode**. XPS 13 DX13260 InsydeH2O püsivara puhul (_Security_ vahekaart) määra **Secure Boot** olekusse **Enabled**, **Select Secure Mode** olekusse **Audit Mode**, seejärel määra jaotises _Expert Key Management_ **Custom Mode** olekusse **Enabled** ja **Delete all Keys** olekusse **YES** ning nõustu taaskäivitamisel näidatud kinnituskoodiga. Secure Booti jõustamine jääb väljas, kuni püsivara on Audit Mode'is. Käivita Omarchy ja ava _Seadistamine > Turvalisus > Secure Boot_. Vali **Registreeri Secure Booti võtmed uuesti**, kui seda pakutakse, seejärel kinnita **Luba Secure Boot kohe?** ja järgi viisardi taaskäivitamisjuhiseid. |
| `SecureBoot=0` pärast taaskäivitamist | Lülita oma UEFI seadetes sisse **Secure Boot**. ASUS plaatide puhul määra ka **OS Type** olekusse **Windows UEFI Mode**. |
| `extra signature` viga | Teine tööriist, näiteks `sbctl sign`, kirjutas Omarchy käivitusfailid uuesti alla. Käivita `sudo omarchy boot secure status` ja kasuta iga `sbctl tracking` real loetletud tee puhul käsku `sudo sbctl remove-file <path>`. Kui viga nimetab kerneli, paigalda see uuesti käsuga `sudo pacman -S linux-omarchy`. Kui see nimetab laaduri, käivita `sudo pacman -S systemd-boot-omarchy-signed`. Seejärel käivita `sudo omarchy boot rebuild`. Ära kasuta Omarchy failidel `sbctl sign` käsku. |
| Tehase lähtestamine või hetktõmmise taastamine keeldub töötamast | [Lülita Secure Boot välja](#turn-off-secure-boot) esmalt. |
