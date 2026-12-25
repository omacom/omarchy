# Turvalisus

Omarchy suhtub turvalisusse äärmiselt tõsiselt. See on mõeldud olema operatsioonisüsteem, mida saad kasutada _päris töö_ tegemiseks _päris maailmas_, kus sülearvuti kaotamine ei saa viia turvahädaolukorrani. Karbist võttes, ilma et sa peaksid midagi seadistama:

- **Praegune Omarchy ISO krüpteerib su süsteemi ja failid.** See kasutab LUKS-i, standardset Linuxi kettakrüptimist. Kui su arvuti läheb kaduma või varastatakse, kaitseb su kettaparool su faile. Vanemad installid võidi seadistada ilma krüptimiseta.
- **Tulemüür on sees.** Kogu sissetulev liiklus on blokeeritud, välja arvatud vähesed asjad, mida koduvõrk vajab. Vaata [tulemüüri](#the-firewall).
- **Turvaparandused jõuavad kiiresti kohale.** Arch, distributsioon, millele Omarchy on ehitatud, on pidevalt uuenev distributsioon, nii et iga haavatavuse parandus on saadaval kohe, kui see on pakendatud. Käivita `omarchy update` ja sul on see olemas.
- **Su tarkvara pärineb lühikesest allikate loendist.** Vaata [kust su tarkvara pärineb](#where-your-software-comes-from).

Selle peatüki ülejäänud osa räägib sellest, mida saad muuta: su paroolid, millal masin neid küsib, kuidas masin edasi anda ja Secure Boot. Sõrmejälje ja FIDO2-ga sisselogimise kohta vaata [riistvaralist autentimist](38-hardware-authentication.md).

## Paroolide muutmine

Krüpteeritud installil on kaks parooli: üks avab draivi alglaadimisel, teine on sisselogimiseks ja `sudo` jaoks. Seadistamine teeb need ühesuguseks ja Omarchy menüüs (`Super + Space`) _Update > Password_ muudab mõlemat koos, nii et need jäävad samaks. See küsib praegust draivi parooli, seejärel uut, muudab draivi oma ja määrab seejärel su sisselogimisparooli sellega ühtima.

- Ilma kettakrüptimiseta masinal muudab see ainult su sisselogimisparooli.
- Kui muudatus katkeb, käivita uuesti _Update > Password_. See küsib parooli, mis draivi praegu avab, viib muudatuse lõpule ja määrab su sisselogimisparooli selleks.
- Teise krüpteeritud draivi parooli muutmiseks käivita terminalis `omarchy drive password`.

## Paroolita sudo

Mõnikord tahad, et `sudo` lõpetaks küsimise, kõige sagedamini siis, kui AI agent teeb su eest pikka süsteemitöö juppi. _Setup > Security > Passwordless Sudo_ lülitab selle sisse ja see jääb sisse, ka taaskäivituste korral, kuni sa selle välja lülitad. Kogu selle aja istub ülemisel ribal teiste näitajate kõrval punane hoiatusikoon. Klõpsa seda või käivita käsk uuesti, et paroolita sudo välja lülitada. Terminalist on see `omarchy security passwordless sudo`.

Kui käsk teatab autoriseerimis- või puhastusveast, lahenda see enne uuesti proovimist: viga ei tähenda, et paroolita sudo oleks välja lülitatud.

Ole selle osas selge pilguga: kuni see on sees, saab kõik, mis töötab sinu kasutajana, teha kõike root'ina ilma küsimata. See ongi kogu mõte ja see on ka kogu risk.

## Ketta lukustus

TPM 2.0 turvakiibiga arvutil seob _Setup > Security > Disk Lock_ su krüpteeritud ketta selle arvutiga. Sisestad käivitamisel endiselt sama kettaparooli, kuid see töötab ainult koos kiibiga, nii et keegi, kes ketta välja võtab või selle kopeerib, ei saa seda ainult parooliga avada. Uus install lülitab selle tavaliselt ise sisse, kui arvuti seda toetab, kuid jätab selle välja lülitatuks krüpteeritud kettal, mille sa ise ette valmistasid.

Selle sisselülitamine annab sulle taastevõtme, välja arvatud juhul, kui kettal juba on üks. Salvesta see oma paroolihaldurisse: see avab ketta, kui kiip kunagi lähtestatakse või asendatakse. Vali uuesti Disk Lock, et see välja lülitada, mida peaksid tegema enne ketta teise arvutisse viimist või emaplaadi asendamist. Terminalis teeb `omarchy security tpm` sedasama.

## Paroolita sisselogimine

Mõned masinad peavad käivituma nii, et kedagi pole kettaparooli sisestamas: kaugmasin, koduserver või masin, mille oled agendile andnud. _Setup > Security > Passwordless Login_ paneb alglaadimispilti võtme, mis ketta avab, nii et masin laadib otse su töölauale. Unerežiimist ärkamine lõpetab samuti su parooli küsimise. See jääb sisse koos punase hoiatusikooniga ülemisel ribal, kuni klõpsad seda ikooni või käivitad selle uuesti, et see välja lülitada, mis eemaldab võtme kettalt.

Kuni see on sees, ei kaitse krüptimine enam masinat selle vastu, kes selle võtab: võti reisib koos sellega. Lülita see sisse ainult nii kauaks, kui sul seda vaja on. (Selliste masinate käed-vabad installide kohta vaata [järelevalveta installid](06-unattended-installs.md).)

## SSH võtmed

Iga arvuti, millel on TPM, enamikku sülearvutitesse alates 2016. aastast sisseehitatud turvakiip, võib omada oma SSH võtit, mis on selle kiibiga seotud. Mitte midagi salajast ei kopeerita kunagi su arvutite vahel ja sülearvuti kaotamine tähendab ühe võtme eemaldamist. Käivita `omarchy security ssh key`, et näha selle arvuti avalikku võtit. Esimesel korral loob see ühe.

Võti töötab ilma paroolifraasi või küsimiseta ja selle fail on igal teisel masinal kasutu, nii et seda ei saa ära kopeerida ja mujal kasutada. Programm, mis töötab sinuna sellel arvutil, saab seda selle töötamise ajal siiski kasutada. TPM võtmed on ECDSA, mitte Ed25519, mida nii GitHub kui ka OpenSSH aktsepteerivad.

Ilma TPM-ita arvuti, näiteks Apple Silicon Mac, ei saa Omarchy'lt võtit. Too oma, koos paroolifraasiga.

Võtme kasutamiseks oma arvutite vahel logi sisse `gh auth login` abil, et SSH menüüs näidata Publish ja Revoke valikuid.

1. Vali igal arvutil _Setup > Security > SSH > Publish Key to GitHub_ või käivita `omarchy security ssh publish`. See loob võtme, kui seda veel pole, kopeerib selle ja avab GitHubi lehe selle lisamiseks. Pane sellele pealkirjaks arvuti nimi, et saaksid neid üksteisest eristada. See on ka see, mis võimaldab sul `git push` teha SSH kaudu.
2. Arvutil, kuhu tahad sisse logida, vali _Setup > Security > SSH > Allow Logins_ ja vali oma võtmete haaramine GitHubist.
3. Kui lisad või eemaldad arvuti, vali _Setup > Security > SSH > Sync Keys from GitHub_ (või käivita `omarchy security ssh sync`) nendel, kuhu sisse logid. See lisab võtmed, mis on pärast viimast korda avaldatud, ja eemaldab need, mille oled GitHubist kustutanud. Käsitsi lisatud võtmeid ei puututa. Iga konto on kinnitatud selle GitHubi konto ID külge, nii et kui keegi teine kunagi su kasutajanime üle võtab, keeldub sync, selle asemel et nende võtmeid sisse lasta. Pärast oma konto ümbernimetamist sünkrooni uus nimi.

Arvuti kasutuselt kõrvaldamiseks või kaotatud arvuti ligipääsu katkestamiseks vali _Setup > Security > SSH > Revoke Key on GitHub_ (või käivita `omarchy security ssh revoke`). See avab GitHubi lehe su võtmetega ja näitab selle arvuti sõrmejälge, et saaksid õige kustutada, seejärel sünkrooni nagu 3. sammus. Kui kustutad oma GitHubi konto viimase võtme, keeldub sync sind välja lukustamast, seega eemalda selle `github:` rida failist `~/.ssh/authorized_keys` käsitsi.

Kui igal sünkroonitud konto võtmel on juba kohalikud SSH piirangud, salvestab sync selle GitHubi konto ID `~/.ssh/authorized_keys` failis kommentaari `# omarchy-ssh-sync`. Eemalda see kommentaar, et sünkroonimine peatada, säilitades samal ajal oma piiratud võtmed.

GitHub eemaldab võtmed, mida pole sellega aasta jooksul kasutatud. Arvuti, mis logib kunagi sisse ainult su teistesse arvutitesse, langeb sel viisil välja ja järgmine sünkroonimine eemaldab selle ligipääsu.

## SSH agent

TPM-iga arvutil käitab Omarchy karbist võttes SSH agenti: TPM agenti, mis hoiab selle arvuti võtit. Teised võtmed, mille lisad `ssh-add` abil, lähevad selle taga olevale OpenSSH enda agendile, nii et üks agent teenindab mõlemat ja sa sisestad võtme paroolifraasi üks kord sisselogimise kohta.

Kui seadistasid varem vanema gcr agendi, jättis Omarchy selle rahule. Vali _Setup > Security > SSH > Switch to TPM_, et üle kolida, seejärel logi välja ja tagasi sisse. See loob selle arvuti võtme ja kui `~/.ssh/config` saadab ssh gcr-i, suunab see selle rea TPM agendile ja säilitab vana faili nimega `~/.ssh/config.bak`. Käivita `ssh-add path/to/private-key` pärast iga sisselogimist, et avada võti, mille gcr varem su võtmehoidlast avas.

Kui kasutad SSH jaoks 1Passwordi, saadab selle `IdentityAgent` rida failis `~/.ssh/config` ssh sellest arvuti võtmest mööda ja `omarchy security ssh key` ütleb seda. Eemalda see rida, et kasutada TPM võtit, või säilita mõlemad: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` näitab, kuidas lasta TPM agendil jõuda ka 1Passwordi võtmeteni.

## Tulemüür

Tulemüür on vaikimisi sees ja blokeerib kogu sissetuleva liikluse, väheste eranditega:

| Lubatud sisse | Miks |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) failide jagamine |
| Multicast DNS (port 5353) | Laseb printeritel ja teistel su võrgus olevatel seadmetel üksteist leida. See kuulutab seal välja ka su arvuti nime. |
| Ping, DHCP ja UPnP tuvastamine | UFW standardsed load, sealhulgas aadressi saamine su ruuterilt |
| Docker konteinerite DNS päringud | Aktsepteeritakse ainult Docker bridge aadressil (172.17.0.1), arvuti enda resolveril, privaatsetest aadressivahemikest, mille Docker oma konteineritele annab |

Veel kaks asja on lukustatud, mille puhul võiksid eeldada, et need on avatud:

- **SSH on välja lülitatud**, kuni lülitad selle sisse _Setup > Security > SSH > Allow Logins_ kaudu, mis autoriseerib su SSH võtme, lülitab parooliga sisselogimised välja ja alles seejärel avab pordi 22 (jõurünnakute vastu kehtestatud kiirusepiiranguga). _Stop Logins_ samas menüüs lülitab selle uuesti välja.
- **Docker ei saa kogemata maailmale porte avada.** Omarchy kasutab [ufw-docker](https://github.com/chaifeng/ufw-docker) seadistust, et hoida su konteinereid paljastamata.

## Kust su tarkvara pärineb

Vaikimisi tugineb Omarchy ainult Arch' enda core/extra/multilib repositooriumide pakettidele (ARM masinatel Arch Linux ARM omadele) ja oma Omarchy Package Repository'le. Saad installida tarkvara AUR-ist, kuid baasinstall seda ei tee. Ainult vähesed valikulised installid, nagu kolmandate osapoolte brauserid, tõmbavad AUR-ist.

Omarchy distributsiooni infrastruktuur (ISO-d, Omarchy paketid, Arch mirror) on majutatud Cloudflare'i CDN-is, selle DDoS kaitse taga, mis hoiab selle kättesaadavana. Kõik on allkirjastatud, vaata [allkirjastamisvõtmeid](#signing-keys).

## Juba kasutatud masina edasiandmine

Kui annad oma masina kellelegi teisele üle, ei pea sa seda uuesti installima. Käivita Omarchy menüüs _Remove > Factory Reset_, sisesta kinnitamiseks `reset`, sisesta vajaduse korral oma draivi krüptimisparool ja taaskäivita.

See pühib iga kasutajakonto ja kõik, mis on `/home` kaustas, viskab ära kõik paketid ja süsteemimuudatused, mille oled pärast installimist teinud, ja kustutab masina identiteedi: võrguühendused, hosti võtmed ja kõik. Üles tuleb esimese alglaadimise seadistusviisard, mis on valmis selleks, et uus omanik sisestaks oma nime ja parooli, mis avab ka draivi, kui see on krüpteeritud.

Kolm asja, mida enne teada:

- See töötab nii, et taastab installija tehtud lähte [hetktõmmise](48-system-snapshots.md), nii et see on saadaval ainult masinatel, mis on installitud Omarchy ISO-lt.
- Tehaseseadete lähtestamine ei ole turvaline kustutamine. Krüpteerimata draivil kustutab see su failid ja krüpteeritud draivil muudab see parooli, ilma seal olnut uuesti krüpteerimata. Kui andmed olid tundlikud, kasuta enne uuesti installimist ja masina üleandmist draivi tootja turvalise kustutamise protseduuri.
- Kui lülitasid Secure Boot sisse, [lülita see välja](#turn-off-secure-boot) enne lähtestamist. Masin, mis viidi Secure Boot jaoks systemd-boot peale, läheb tagasi oma algsele bootloaderile, nii et selle järgmine omanik seadistab Secure Boot algusest peale.

## Allkirjastamisvõtmed

Iga Omarchy ISO ja pakett on allkirjastatud, nii et saad kontrollida, et allalaaditu on see, mille Omarchy avaldas. Kõigi ISO allkirjade ja Omarchy repo pakettide avalik võti on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kontrolli openpgp.org-s](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pakett `omarchy/omarchy-keyring` sisaldab seda samuti ja selle kaudu jõuab iga tulevane võtmemuudatus su masinani.

Iga ISO väljalaske allkirja leiad, lisades selle URL-ile `.sig`, näiteks `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` või `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Hiina väljaande ISO-d algavad selle asemel `omarchy-cn`-ga, näiteks `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot paneb su arvuti kontrollima, et bootloader (väike programm, mis Omarchy käivitab) ja kernel on enne nende käivitamist allkirjastatud, nii et alglaadimisel ei saa laadida midagi, mida on rikutud. Igapäevaseks kasutamiseks sul seda vaja pole, kuid mõned mängud vajavad, nagu [Fortnite](23-gaming.md#fortnite).

See töötab enamikul Intel ja AMD PC-del ning UEFI ARM64 masinatel, millel on TPM 2.0, ARM SMMU ja allkirjastatud ARM64 kernel (`linux-omarchy-efi-signed`, näiteks toetatud Snapdragon sülearvutid). See pole saadaval Macidel, Raspberry Pi-l, Steam Deckil, HP ZBook Ultra G3a 16-l ega ARM masinatel, millel puudub TPM 2.0 või UEFI Secure Boot võtmehaldus. ZBook vajab unerežiimi lahendust, mis läheb Secure Bootiga vastuollu.

Kõige lihtsam viis selle seadistamiseks on Omarchy menüüs (`Super + Space`) _Setup > Security > Secure Boot_, mis juhendab sind läbi seadistuse ja avaneb pärast iga taaskäivitust uuesti. Kui seda menüüpunkti pole, pole Secure Boot sellel installil saadaval. Allolevad sammud on sama asi käsitsi tehtuna. MSI plaatidel kontrolli ka 4. sammu püsivara eelseadistust jaotises [Secure Boot sisselülitamine](#turn-on-secure-boot).

Mitmed sammud toimuvad su UEFI seadetes, püsivara seadistuskuval, mida varem kutsuti BIOS-iks. `systemctl reboot --firmware-setup` taaskäivitab otse sinna.

### Enne alustamist

Tea, millest loobud:

- Talveunerežiim ei tööta, kui Secure Boot on sees.
- Mõnda vanemat hetktõmmist ei saa taastada.

Seejärel kontrolli igaühte neist:

- **Windows koos BitLockeriga?** [Peata BitLocker ajutiselt](#windows-and-bitlocker) enne, kui muudad midagi oma UEFI seadetes.
- **Ajakohane?** Käivita `omarchy update` ja taaskäivita, kui see sind seda palub.
- **TPM 2.0 ja IOMMU sees?** Lülita oma UEFI seadetes sisse **TPM 2.0**, su arvuti turvakiip (sageli nimetatakse Intel PTT või AMD fTPM), ja **IOMMU**, mis piirab, milleni seadmed mälus jõuda saavad (Intel VT-d või AMD-Vi).
- **Kas saad Secure Boot võtmed kustutada?** Su UEFI seaded peavad seda lubama. Mõned sülearvutid, nagu paljud Razer Blade'id, ei luba ja ei saa Secure Booti veel kasutada.
- **Endiselt Limine MBR kettaga?** Enne, kui Omarchy saab Secure Boot jaoks systemd-boot peale üle minna, peab ketas, mis hoiab su EFI süsteemipartitsiooni, kasutama GPT-d. Üleminek peatub enne muudatuste tegemist, kui see leiab MBR-i (`dos`).
- **Milline bootloader?** Käivita `omarchy boot backend`. Kui see ütleb `limine`, pead allolevate sammude asemel kasutama menüüd, sest see viib su arvuti esmalt üle systemd-boot peale, bootloaderile, mida Secure Boot vajab. See võtab kaks taaskäivitust ja seda ei saa tagasi võtta. Üleviimine kustutab su vanemad hetktõmmised ja Windows võib alglaadimismenüüst ära kukkuda, nii et veendu enne alustamist, et su arvuti enda alglaadimismenüü saab Windowsi käivitada.

### Secure Boot sisselülitamine

1. Kontrolli, kas su arvuti on valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kui see ei prindi midagi, oled valmis. Kui see teatab probleemist, paranda see (vaata [Tõrkeotsing](#troubleshooting)) ja käivita kontroll uuesti.

2. Kui oled Omarchy Secure Boot juba seadistanud ja selle võtmed alles hoidnud või haldad oma võtmeid `sbctl`-ga, liigu edasi 3. sammu juurde. Kui tugined teistele kohandatud Secure Boot võtmetele, peatu siin ja uuri sellelt, kes neid võtmeid haldab. Nende kustutamine võib takistada teise operatsioonisüsteemi käivitumist. Muidu taaskäivita oma UEFI seadetesse käsuga `systemctl reboot --firmware-setup`, kustuta kõik Secure Boot võtmed, nagu allolevas tabelis näidatud, seejärel salvesta ja välju.

3. Tagasi Omarchy's registreeri Secure Boot võtmed:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 puhul taaskäivita otse UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja määra **Secure Boot** väärtuseks **Enabled** enne Omarchy käivitamist. Esimesel käivitamisel kohe pärast **Clear All Secure Boot Keys** toimingut võib HP püsivara äsja registreeritud võtmed ühe korra pühkida (isegi otse UEFI-sse sisenemisel); kui UEFI näitab endiselt **Platform Key: Not Enrolled**, välju salvestamata, registreeri veel üks kord ja seejärel luba UEFI-s **Secure Boot**. Teistel mudelitel taaskäivita tavapäraselt.

4. Enamik arvuteid lülitab Secure Boot pärast seda ise sisse. Kui sinu oma seda ei tee, lülita see oma UEFI seadetes sisse. ASUS plaatidel määra ka **OS Type** väärtuseks **Windows UEFI Mode**.

   MSI plaatidel, kui su UEFI seadetes on valik **Secure Boot Preset**, veendu, et see oleks määratud väärtusele **Maximum Security**, isegi kui Secure Boot lülitus automaatselt sisse. Tee seda enne BitLockeri jätkamist, kui selle peatasid. Eelseadistus **Hardware/OS Compatibility** võib lubada alglaadimiskomponente, mis allkirjakontrolli läbi ei pääse.

5. Kontrolli, et see töötab. Iga rida peaks ütlema `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kui peatasid BitLockeri, käivita Windows ja [lülita see uuesti sisse](#windows-and-bitlocker).

### Secure Boot võtmete kustutamine

Vali valik, mis kustutab **kõik** võtmed. Ära vali **Restore Factory Keys**, **Reset All Keys** ega **Reset BIOS Defaults**. Menüünimed erinevad mudelite lõikes, nii et uuri oma arvuti juhendit, kui sa seda ei leia.

| Bränd | Kust seda leida |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: luba **Custom Mode**, seejärel **Delete All Keys**. Jäta Custom Mode sisse. Mudelitel, millel on InsydeH2O _Security_ menüü (näiteks XPS 13 DX13260), määra **Secure Boot** väärtuseks **Enabled**, **Select Secure Mode** väärtuseks **Audit Mode**, seejärel _Expert Key Management_ all luba **Custom Mode** ja määra **Delete all Keys** väärtuseks **YES**; nõustu iga taaskäivitamisel näidatud kinnituskoodiga. Vaata [Tõrkeotsing](#troubleshooting). Kui ekraan jääb pärast seda graafikakaardiga lauaarvuti käivitamisel mustaks, ühenda monitor selle asemel emaplaadi külge. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Mõnel mudelil ei kustuta **Reset to Setup Mode** neid kõiki. |
| **ASUS** | _Boot > Secure Boot_: määra **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: määra **Secure Boot Mode** väärtuseks **Custom**, lülita välja **Provision Factory Default Keys**, seejärel _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: määra **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Reset to Setup Mode_. Vasta ei, kui see pakub **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: määra **Secure Boot Mode** väärtuseks **Custom**, seejärel _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (või OmniBookil _Boot Options_): **Clear All Secure Boot Keys**, seejärel kinnita taaskäivitamisel. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jäta **Enforce Secure Boot** sisse. |

### Windows ja BitLocker

BitLocker on Windowsi kettakrüptimine ja see võib nõuda oma taastevõtit, kui alglaadimisseadistus muutub. Nii et kui kasutad ka Windowsi koos BitLockeriga, peata see Secure Boot seadistamise ajaks. (Siin piisab peatamisest. Omarchy installimine Windowsi kõrvale on teine asi: selleks peab BitLocker olema [täielikult välja lülitatud](04-dual-boot-install.md#bitlocker).)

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
2. Taaskäivita oma UEFI seadetesse käsuga `systemctl reboot --firmware-setup` ja määra **Secure Boot** väärtuseks **Disabled**.
3. Tagasi Omarchy's käivita:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kui peatasid BitLockeri, käivita Windows ja [lülita see uuesti sisse](#windows-and-bitlocker).

### Tõrkeotsing

| Probleem | Parandus |
|---|---|
| Kontroll mainib DKMS mooduleid | DKMS moodulid on draiverid, mille su arvuti ise ehitas, ja Secure Boot ei saa neid laadida. Eemalda `-dkms` pakett, mille see nimetab, ja selle järelejäänud kaust kaustas `/var/lib/dkms` või asenda see Omarchy allkirjastatud versiooniga, näiteks `linux-omarchy-nvidia-open` paketi `nvidia-open-dkms` asemel. Xbox kontrollerite jaoks käivita `omarchy install gaming xbox-controllers`. Allkirjastatud draiverid vajavad, et `linux-omarchy` oleks su ainus kernel ja et seda ei hoitaks uuendustest tagasi. |
| TPM 2.0 puudub | Lülita oma UEFI seadetes sisse **TPM 2.0** (Intel PTT või AMD fTPM). Kui seal on PCR panga seade, vali **SHA-256**. |
| IOMMU pole saadaval | Lülita oma UEFI seadetes sisse **Intel VT-d** või **AMD-Vi**. |
| `iommu.passthrough=0 missing or overridden` | Käivita `sudo omarchy boot rebuild` ja taaskäivita. |
| `immutable` võtmeviga registreerimise ajal | Su püsivara võis kustutada ainult ühe võtme. Kui seadistad uute võtmetega, kasuta valikut, mis kustutab **kõik** Secure Boot võtmed. |
| Seadistus palub sul aina võtmed kustutada või UEFI pakub ainult **Audit Mode** režiimi | Mõjutatud Delli püsivaral kustuta kõik Secure Boot võtmed ja vali UEFI-s **Audit Mode**. XPS 13 DX13260 InsydeH2O püsivaral (vahekaart _Security_) määra **Secure Boot** väärtuseks **Enabled**, **Select Secure Mode** väärtuseks **Audit Mode**, seejärel _Expert Key Management_ all määra **Custom Mode** väärtuseks **Enabled** ja **Delete all Keys** väärtuseks **YES** ning nõustu taaskäivitamisel näidatud kinnituskoodiga. Secure Boot jõustamine jääb välja, kuni püsivara on Audit Mode režiimis. Käivita Omarchy ja ava _Setup > Security > Secure Boot_. Vali **Re-enroll Secure Boot keys**, kui seda pakutakse, seejärel kinnita **Enable Secure Boot now?** ja järgi viisardi taaskäivitamise juhiseid. |
| `SecureBoot=0` pärast taaskäivitamist | Lülita oma UEFI seadetes sisse **Secure Boot**. ASUS plaatidel määra ka **OS Type** väärtuseks **Windows UEFI Mode**. |
| `extra signature` viga | Teine tööriist, näiteks `sbctl sign`, allkirjastas Omarchy alglaadimisfailid uuesti. Käivita `sudo omarchy boot secure status` ja kasuta `sudo sbctl remove-file <path>` iga tee jaoks, mis on loetletud real `sbctl tracking`. Kui viga nimetab kernelit, installi see uuesti käsuga `sudo pacman -S linux-omarchy`. Kui see nimetab loaderit, käivita `sudo pacman -S systemd-boot-omarchy-signed`. Seejärel käivita `sudo omarchy boot rebuild`. Ära kasuta Omarchy failidel `sbctl sign` käsku. |
| Tehaseseadete lähtestamine või hetktõmmise taastamine keeldub käivitumast | [Lülita Secure Boot välja](#turn-off-secure-boot) esmalt. |
