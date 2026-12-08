# Turvalisus

Omarchy võtab turvalisust äärmiselt tõsiselt. See on mõeldud operatsioonisüsteemina, mida saad kasutada _päris töö_ tegemiseks _päris maailmas_, kus sülearvuti kaotamine ei saa viia turvahädaolukorrani. Kohe karbist võttes, ilma et peaksid midagi seadistama:

- **Praegune Omarchy ISO krüpteerib sinu süsteemi ja failid.** See kasutab LUKS-i, standardset Linuxi kettakrüptimist. Sinu ketta parool kaitseb sinu faile, kui arvuti kaob või varastatakse. Vanemad paigaldused võidi seadistada ilma krüptimiseta.
- **Tulemüür on sees.** Kogu sissetulev liiklus on blokeeritud, välja arvatud see vähese, mida koduvõrk vajab. Vaata [tulemüüri](#the-firewall).
- **Turvaparandused saabuvad kiiresti.** Arch, distributsioon, millele Omarchy on ehitatud, on jooksev distributsioon, nii et iga haavatavuse parandus on saadaval kohe, kui see on pakendatud. Käivita `omarchy update` ja sul on see olemas.
- **Sinu tarkvara pärineb lühikesest allikate loendist.** Vaata [kust sinu tarkvara pärineb](#where-your-software-comes-from).

Ülejäänud peatükk käsitleb seda, mida saad muuta: sinu paroole, millal masin neid küsib, kuidas masin edasi anda ja Secure Boot-i. Sõrmejälje ja FIDO2 sisselogimise kohta vaata [riistvaralist autentimist](38-hardware-authentication.md).

## Paroolide muutmine

Krüptitud paigaldusel on kaks parooli: üks avab ketta alglaadimisel, teine on sisselogimiseks ja `sudo` jaoks. Seadistamine teeb need samaks ja Omarchy menüüs (`Super + Space`) olev _Värskenda > Parool_ muudab mõlemat koos, nii et need jäävad samaks. See küsib praegust ketta parooli, seejärel uut, muudab ketta oma ja seab seejärel sinu sisselogimisparooli sellega vastavusse.

- Ilma kettakrüptimiseta masinal muudab see ainult sinu sisselogimisparooli.
- Kui muutmine katkeb, käivita _Värskenda > Parool_ uuesti. See küsib parooli, mis ketta praegu avab, viib muudatuse lõpule ja seab sinu sisselogimisparooli selleks.
- Teise krüptitud ketta parooli muutmiseks käivita terminalis `omarchy drive password`.

## Paroolita sudo

Mõnikord soovid, et `sudo` lõpetaks küsimise, kõige sagedamini siis, kui AI agent teeb sinu eest pikka süsteemitööd. _Seadistus > Turvalisus > Paroolita Sudo_ küsib, kui kauaks juurdepääsu lubada: **15 minutit**, **1 tund**, **1 päev** või **Püsivalt**. Punane hoiatusikoon ilmub ülemisel ribal teiste näidikute kõrvale, kuni juurdepääs on aktiivne. Klõpsa sellel või käivita käsk uuesti, et juurdepääs välja lülitada. Saad ka anda oma minutite arvu (1 kuni 1440) käsuga `omarchy security passwordless sudo 30` või kasutada käsku `omarchy security passwordless sudo permanent`.

Ajastatud juurdepääs aegub automaatselt, sealhulgas kohe pärast jätkamist peatatud olekust, mis ületas tähtaja. Arvuti taaskäivitamine lõpetab selle enneaegselt. Püsiv juurdepääs säilib taaskäivituste järel ja jääb lubatuks, kuni selle keelad.

Omarchy värskendus võib ajastatud juurdepääsu enneaegselt lõpetada. Ja kui käsk teatab autoriseerimis- või puhastusveast, lahenda see enne uuesti proovimist: viga ei tähenda, et paroolita juurdepääs on väljas.

Ole selle osas selge pilguga: kui see on sees, saab kõik, mis töötab sinu kasutajana, teha kõike root-ina ilma küsimata. See ongi kogu mõte ja see on ka kogu risk.

## Paroolita sisselogimine

Mõned masinad peavad käivituma ilma, et keegi oleks kohal ketta parooli sisestamas: kaugmasin, koduserver või masin, mille oled agentile andnud. _Seadistus > Turvalisus > Paroolita Sisselogimine_ paneb ketta avava võtme alglaadimiskujutisse, nii et masin laadib otse sinu töölauale, **Järgmiseks alglaadimiseks**, **Järgmiseks 3 alglaadimiseks** või **Alati**. Unerežiimist ärkamine lõpetab samuti sinu parooli küsimise. Käivita see uuesti, et see välja lülitada, mis eemaldab võtme kettalt.

Kui see on sees, ei kaitse krüptimine enam masinat selle vastu, kes selle võtab: võti liigub sellega kaasa. Lülita see sisse ainult nii kauaks, kui seda vajad. (Selliste masinate käed-vabad paigalduste kohta vaata [järelevalveta paigaldusi](06-unattended-installs.md).)

## SSH võtmed

Igal TPM-iga arvutil, enamikesse sülearvutitesse alates 2016. aastast sisseehitatud turvakiibil, saab olla oma SSH võti, mis on seotud selle kiibiga. Midagi salajast ei kopeerita kunagi sinu arvutite vahel ja sülearvuti kaotamine tähendab ühe võtme eemaldamist. Käivita `omarchy security ssh key`, et näha selle arvuti avalikku võtit. Esimesel korral loob see ühe.

Võti töötab ilma paroolifraasi või viibata ja selle fail on kasutu igal teisel masinal, nii et seda ei saa ära kopeerida ja mujal kasutada. Programm, mis töötab sinuna selles arvutis, saab seda siiski kasutada, kuni see töötab. TPM võtmed on ECDSA, mitte Ed25519, mida nii GitHub kui ka OpenSSH aktsepteerivad.

TPM-ita arvuti, näiteks Apple Silicon Mac, ei saa Omarchy-lt võtit. Too oma, paroolifraasiga.

Võtme kasutamiseks sinu arvutite vahel logi sisse käsuga `gh auth login`, et SSH menüüs ilmuksid Avalda ja Tühista.

1. Vali igal arvutil _Seadistus > Turvalisus > SSH > Avalda SSH võti GitHubis_ või käivita `omarchy security ssh publish`. See loob võtme, kui seda veel pole, kopeerib selle ja avab GitHubi lehe selle lisamiseks. Pane sellele pealkirjaks arvuti nimi, et saaksid neid eristada. See võimaldab sul ka SSH kaudu `git push` teha.
2. Arvutil, kuhu soovid sisse logida, vali _Seadistus > Turvalisus > SSH > Luba SSH sisselogimised_ ja vali oma võtmete haaramine GitHubist.
3. Kui lisad või eemaldad arvuti, vali _Seadistus > Turvalisus > SSH > Sünkrooni SSH võtmed GitHubist_ (või käivita `omarchy security ssh sync`) nendel, kuhu sisse logid. See lisab pärast seda avaldatud võtmed ja eemaldab need, mille oled GitHubist kustutanud. Käsitsi lisatud võtmed jäetakse rahule. Iga konto on seotud selle GitHubi konto ID-ga, nii et kui keegi teine kunagi sinu kasutajanime üle võtab, keeldub sünkroonimine, selle asemel et nende võtmeid sisse lasta. Pärast oma konto ümbernimetamist sünkrooni uus nimi.

Arvuti eemaldamiseks või kaotatud arvuti äralõikamiseks vali _Seadistus > Turvalisus > SSH > Tühista SSH võti GitHubis_ (või käivita `omarchy security ssh revoke`). See avab GitHubi lehe sinu võtmetega ja näitab selle arvuti sõrmejälge, et saaksid õige kustutada, seejärel sünkrooni nagu 3. sammus. Kui kustutad oma GitHubi konto viimase võtme, keeldub sünkroonimine, selle asemel et sind välja lukustada, nii et eemalda selle `github:` rida käsitsi failist `~/.ssh/authorized_keys`.

Kui igal sünkroonitud konto võtmel on juba kohalikud SSH piirangud, salvestab sünkroonimine selle GitHubi konto ID `# omarchy-ssh-sync` kommentaari failis `~/.ssh/authorized_keys`. Eemalda see kommentaar, et sünkroonimine peatada, säilitades samal ajal piiratud võtmed.

GitHub eemaldab võtmed, mida pole sellega aasta jooksul kasutatud. Arvuti, mis logib kunagi sisse ainult sinu teistesse arvutitesse, langeb sel viisil välja ja järgmine sünkroonimine eemaldab selle juurdepääsu.

## SSH agent

TPM-iga arvutil käitab Omarchy kohe karbist võttes SSH agenti: TPM agenti, mis hoiab selle arvuti võtit. Teised võtmed, mille lisad käsuga `ssh-add`, lähevad selle taga OpenSSH enda agentile, nii et üks agent teenindab mõlemat ja sisestad võtme paroolifraasi üks kord sisselogimise kohta.

Kui seadistasid varem vanema gcr agendi, jättis Omarchy selle rahule. Vali _Seadistus > Turvalisus > SSH > Lülita SSH TPM-ile_, et üle minna, seejärel logi välja ja tagasi sisse. See loob selle arvuti võtme ja kui `~/.ssh/config` saadab ssh gcr-ile, suunab see selle rea TPM agendile ja säilitab vana faili nimega `~/.ssh/config.bak`. Käivita `ssh-add path/to/private-key` pärast iga sisselogimist, et avada võti, mille gcr varem sinu võtmehoidjast avas.

Kui kasutad SSH jaoks 1Passwordi, saadab selle `IdentityAgent` rida failis `~/.ssh/config` ssh selle arvuti võtmest mööda ja `omarchy security ssh key` ütleb seda. Eemalda see rida TPM võtme kasutamiseks või säilita mõlemad: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` näitab, kuidas lasta TPM agendil jõuda ka 1Passwordi võtmeteni.

## Tulemüür

Tulemüür on vaikimisi sees ja blokeerib kogu sissetuleva liikluse, mõne erandiga:

| Lubatud sisse | Miks |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) failide jagamine |
| Multicast DNS (port 5353) | Võimaldab printeritel ja teistel sinu võrgus olevatel seadmetel üksteist leida. See teatab seal ka sinu arvuti nime. |
| Ping, DHCP ja UPnP avastamine | UFW standardsed lubamised, sealhulgas aadressi saamine sinu ruuterilt |
| DNS päringud Docker konteineritelt | Aktsepteeritakse ainult Docker silla aadressil (172.17.0.1), arvuti enda resolveril, privaatsetest aadressivahemikest, mille Docker oma konteineritele annab |

Veel kaks asja on lukus, mille puhul võiksid eeldada, et need on avatud:

- **SSH on väljas** kuni selle sisse lülitad _Seadistus > Turvalisus > SSH > Luba SSH sisselogimised_ kaudu, mis autoriseerib sinu SSH võtme, lülitab parooliga sisselogimised välja ja alles seejärel avab pordi 22 (kiirus piiratud brute force vastu). _Peata SSH sisselogimised_ samas menüüs lülitab selle uuesti välja.
- **Docker ei saa kogemata maailmale porte avada.** Omarchy kasutab [ufw-docker](https://github.com/chaifeng/ufw-docker) seadistust, et hoida sinu konteinerid eksponeerimata.

## Kust sinu tarkvara pärineb

Vaikimisi tugineb Omarchy ainult Arch enda core/extra/multilib repositooriumide pakettidele (ARM masinatel Arch Linux ARM omadele) ja selle enda Omarchy Package Repository-le. Saad paigaldada tarkvara AUR-ist, kuid baaspaigaldus seda ei tee. Ainult mõned valikulised paigaldused, nagu kolmandate osapoolte brauserid, tõmbavad AUR-ist.

Omarchy distributsiooni infrastruktuur (ISO-d, Omarchy paketid, Arch peegel) on hostitud Cloudflare CDN-il, selle DDoS kaitse taga, mis hoiab selle saadaval. Kõik on allkirjastatud, vaata [allkirjastamisvõtmeid](#signing-keys).

## Juba kasutatud masina edasiandmine

Kui annad oma masina kellelegi teisele üle, ei pea sa seda uuesti paigaldama. Käivita Omarchy menüüs _Eemalda > Tehase lähtestamine_, sisesta kinnitamiseks `reset`, sisesta küsimisel oma ketta krüptimise parool ja taaskäivita.

See pühib iga kasutajakonto ja kõik `/home`-is, viskab ära kõik paketid ja süsteemimuudatused, mille oled paigaldamisest saadik teinud, ja kustutab masina identiteedi: võrguühendused, hosti võtmed ja kõik. Mis üles tuleb, on esimesel alglaadimisel olnud seadistusviisard, valmis selle uue omaniku jaoks sisestama oma nime ja parooli, mis avab ka ketta, kui see on krüptitud.

Kolm asja, mida enne teada:

- See töötab, taastades baas [hetktõmmise](48-system-snapshots.md), mille paigaldaja teeb, nii et see on saadaval ainult Omarchy ISO-lt paigaldatud masinatel.
- Tehase lähtestamine ei ole turvaline kustutamine. Krüptimata kettal kustutab see sinu failid ja krüptitud kettal muudab see parooli, ilma seal olnut uuesti krüptimata. Kui andmed olid tundlikud, kasuta enne uuesti paigaldamist ja masina üleandmist ketta tootja turvalise kustutamise protseduuri.
- Kui lülitasid Secure Boot sisse, [lülita see välja](#turn-off-secure-boot) enne lähtestamist. Masin, mis viidi Secure Boot jaoks systemd-boot-ile, läheb tagasi oma algsele alglaadurile, nii et selle järgmine omanik seadistab Secure Boot algusest peale.

## Allkirjastamisvõtmed

Iga Omarchy ISO ja pakett on allkirjastatud, nii et saad kontrollida, et see, mille alla laadisid, on see, mille Omarchy avaldas. Avalik võti kõigi ISO allkirjade ja Omarchy repo pakettide jaoks on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kontrolli openpgp.org-s](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakett `omarchy/omarchy-keyring` sisaldab seda samuti ja on viis, kuidas iga tulevane võtmemuudatus sinu masinasse jõuab.

Iga ISO väljaande allkirja leiad, lisades selle URL-ile `.sig`, näiteks `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` või `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Hiina väljaande ISO-d algavad selle asemel `omarchy-cn`-ga, näiteks `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot paneb sinu arvuti enne nende käivitamist kontrollima, et alglaadur (väike programm, mis Omarchy käivitab) ja kernel on allkirjastatud, nii et midagi rikutut ei saa alglaadimisel laadida. Igapäevaseks kasutamiseks pole sul seda vaja, kuid mõned mängud vajavad, näiteks [Fortnite](23-gaming.md#fortnite).

See töötab enamikul Intel ja AMD arvutitel ning UEFI ARM64 masinatel, millel on TPM 2.0, ARM SMMU ja allkirjastatud ARM64 kernel (`linux-omarchy-efi-signed`, näiteks toetatud Snapdragon sülearvutid). See pole saadaval Macidel, Raspberry Pi-l, Steam Deckil, HP ZBook Ultra G3a 16-l ega ARM masinatel, millel puudub TPM 2.0 või UEFI Secure Boot võtmehaldus. ZBook vajab unerežiimi lahendust, mis on Secure Boot-iga vastuolus.

Lihtsaim viis selle seadistamiseks on Omarchy menüüs (`Super + Space`) _Seadistus > Turvalisus > Secure Boot_, mis juhendab sind läbi kõige alloleva ja avaneb pärast iga taaskäivitamist uuesti. Kui seda menüüüksust pole, pole Secure Boot sellel paigaldusel saadaval. Allolevad sammud on sama asi käsitsi tehtuna.

Mitu sammu toimub sinu UEFI seadetes, püsivara seadistuskuval, mida varem nimetati BIOS-iks. `systemctl reboot --firmware-setup` taaskäivitab otse sinna.

### Enne alustamist

Tea, millest loobud:

- Talveuni ei tööta, kui Secure Boot on sees.
- Mõnda vanemat hetktõmmist ei saa taastada.

Seejärel kontrolli igaüht neist:

- **Windows koos BitLockeriga?** [Peata BitLocker](#windows-and-bitlocker) enne millegi muutmist oma UEFI seadetes.
- **Ajakohane?** Käivita `omarchy update` ja taaskäivita, kui see palub.
- **TPM 2.0 ja IOMMU sees?** Oma UEFI seadetes lülita sisse **TPM 2.0**, sinu arvutis olev turvakiip (sageli nimetatud Intel PTT või AMD fTPM), ja **IOMMU**, mis piirab, milleni seadmed mälus jõuavad (Intel VT-d või AMD-Vi).
- **Kas saad Secure Boot võtmed kustutada?** Sinu UEFI seaded peavad seda lubama. Mõned sülearvutid, nagu paljud Razer Blade'id, ei luba ja ei saa Secure Boot-i veel kasutada.
- **Ikka Limine MBR kettaga?** Enne kui Omarchy saab Secure Boot jaoks systemd-boot-ile lülituda, peab ketas, millel on sinu EFI süsteemipartitsioon, kasutama GPT-d. Lülitumine peatub enne muudatuste tegemist, kui see leiab MBR-i (`dos`).
- **Milline alglaadur?** Käivita `omarchy boot backend`. Kui see ütleb `limine`, pead kasutama menüüd, mitte allolevaid samme, sest see viib sinu arvuti esmalt systemd-boot-ile, alglaadurile, mida Secure Boot vajab. See võtab kaks taaskäivitamist ja seda ei saa tagasi võtta. Üleviimine kustutab sinu vanemad hetktõmmised ja Windows võib alglaadimismenüüst kaduda, nii et veendu enne alustamist, et sinu arvuti enda alglaadimismenüü saab Windowsi käivitada.

### Secure Boot sisselülitamine

1. Kontrolli, kas sinu arvuti on valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kui see ei prindi midagi, oled valmis. Kui see teatab probleemist, paranda see (vaata [Tõrkeotsing](#troubleshooting)) ja käivita kontroll uuesti.

2. Kui oled Omarchy Secure Boot juba seadistanud ja selle võtmed säilitanud või haldad oma võtmeid `sbctl`-ga, jäta vahele 3. sammuni. Kui tugined teistele kohandatud Secure Boot võtmetele, peatu siin ja kontrolli nende võtmete haldajaga. Nende kustutamine võib takistada teise operatsioonisüsteemi alglaadimist. Vastasel korral taaskäivita oma UEFI seadetesse käsuga `systemctl reboot --firmware-setup`, kustuta kõik Secure Boot võtmed nagu allolevas tabelis näidatud, seejärel salvesta ja välju.

3. Tagasi Omarchy-s registreeri Secure Boot võtmed:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 puhul taaskäivita otse UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja sea **Secure Boot** olekusse **Enabled** enne Omarchy alglaadimist. Esimesel alglaadimisel kohe pärast **Clear All Secure Boot Keys** toimingut võib HP püsivara äsja registreeritud võtmed üks kord pühkida (isegi otse UEFI-sse sisenedes); kui UEFI näitab endiselt **Platform Key: Not Enrolled**, välju salvestamata, registreeri veel üks kord, seejärel luba **Secure Boot** UEFI-s. Teistel mudelitel taaskäivita tavapäraselt.

4. Enamik arvuteid lülitab Secure Boot pärast seda ise sisse. Kui sinu oma ei tee, lülita see sisse oma UEFI seadetes. ASUS plaatidel sea ka **OS Type** olekusse **Windows UEFI Mode**.

5. Kontrolli, et see töötab. Iga rida peaks ütlema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kui peatasid BitLockeri, käivita Windows ja [lülita see uuesti sisse](#windows-and-bitlocker).

### Secure Boot võtmete kustutamine

Vali suvand, mis kustutab **kõik** võtmed. Ära vali **Restore Factory Keys**, **Reset All Keys** ega **Reset BIOS Defaults**. Menüünimed erinevad mudelite lõikes, nii et kontrolli oma arvuti juhendit, kui sa seda ei leia.

| Bränd | Kust seda leida |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: luba **Custom Mode**, seejärel **Delete All Keys**. Jäta Custom Mode sisse. Kui kuvar jääb pärast seda käivitamisel mustaks graafikakaardiga lauaarvutil, ühenda monitor selle asemel emaplaadiga. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Mõnel mudelil **Reset to Setup Mode** ei kustuta neid kõiki. |
| **ASUS** | _Boot > Secure Boot_: sea **Secure Boot Mode** olekusse **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: sea **Secure Boot Mode** olekusse **Custom**, lülita välja **Provision Factory Default Keys**, seejärel _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: sea **Secure Boot Mode** olekusse **Custom**, seejärel _Key Management > Reset to Setup Mode_. Vasta eitavalt, kui see pakub **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: sea **Secure Boot Mode** olekusse **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (või _Boot Options_ OmniBookil): **Clear All Secure Boot Keys**, seejärel kinnita taaskäivitamisel. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jäta **Enforce Secure Boot** sisse. |

### Windows ja BitLocker

BitLocker on Windowsi kettakrüptimine ja see võib nõuda oma taastevõtit, kui alglaadimise seadistus muutub. Nii et kui kasutad ka Windowsi koos BitLockeriga, peata see Secure Boot seadistamise ajal. (Peatamisest piisab siin. Omarchy paigaldamine Windowsi kõrvale on erinev: selleks peab BitLocker olema [täielikult välja lülitatud](04-dual-boot-install.md#bitlocker).)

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
2. Taaskäivita oma UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja sea **Secure Boot** olekusse **Disabled**.
3. Tagasi Omarchy-s käivita:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kui peatasid BitLockeri, käivita Windows ja [lülita see uuesti sisse](#windows-and-bitlocker).

### Tõrkeotsing

| Probleem | Lahendus |
|---|---|
| Kontroll mainib DKMS mooduleid | DKMS moodulid on draiverid, mille sinu arvuti ise ehitas, ja Secure Boot ei saa neid laadida. Eemalda `-dkms` pakett, mille see nimetab, ja selle järelejäänud kaust kataloogis `/var/lib/dkms`, või asenda see Omarchy allkirjastatud versiooniga, näiteks `linux-omarchy-nvidia-open` paketi `nvidia-open-dkms` asemel. Xboxi kontrollerite jaoks käivita `omarchy install gaming xbox-controllers`. Allkirjastatud draiverid vajavad, et `linux-omarchy` oleks sinu ainus kernel ega oleks värskendustest tagasi hoitud. |
| TPM 2.0 puudub | Lülita oma UEFI seadetes sisse **TPM 2.0** (Intel PTT või AMD fTPM). Kui on PCR panga seade, vali **SHA-256**. |
| IOMMU pole saadaval | Lülita oma UEFI seadetes sisse **Intel VT-d** või **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Käivita `sudo omarchy boot rebuild` ja taaskäivita. |
| `immutable` võtmeviga registreerimise ajal | Sinu püsivara võis kustutada ainult ühe võtme. Kui seadistad uute võtmetega, kasuta suvandit, mis kustutab **kõik** Secure Boot võtmed. |
| `SecureBoot=0` pärast taaskäivitamist | Lülita oma UEFI seadetes sisse **Secure Boot**. ASUS plaatidel sea ka **OS Type** olekusse **Windows UEFI Mode**. |
| `extra signature` viga | Teine tööriist, näiteks `sbctl sign`, allkirjastas Omarchy alglaadimisfailid uuesti. Käivita `sudo omarchy boot secure status` ja kasuta käsku `sudo sbctl remove-file <path>` iga tee jaoks, mis on loetletud `sbctl tracking` real. Kui viga nimetab kernelit, paigalda see uuesti käsuga `sudo pacman -S linux-omarchy`. Kui see nimetab laadurit, käivita `sudo pacman -S systemd-boot-omarchy-signed`. Seejärel käivita `sudo omarchy boot rebuild`. Ära kasuta Omarchy failidel `sbctl sign`. |
| Tehase lähtestamine või hetktõmmise taastamine keeldub töötamast | [Lülita Secure Boot välja](#turn-off-secure-boot) esmalt. |
