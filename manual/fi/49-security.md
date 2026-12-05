# Turvallisuus

Omarchy ottaa turvallisuuden äärimmäisen vakavasti. Tämä on tarkoitettu käyttöjärjestelmäksi, jolla voit tehdä _Oikeaa Työtä_ _Oikeassa Maailmassa_, jossa kannettavan tietokoneen menettäminen ei voi johtaa turvallisuushätätilaan. Suoraan käyttövalmiina, ilman että sinun tarvitsee asettaa mitään:

- **Nykyinen Omarchy ISO salaa järjestelmäsi ja tiedostosi.** Se käyttää LUKSia, Linuxin vakiolevysalausta. Levysalasanasi suojaa tiedostosi, jos tietokoneesi katoaa tai varastetaan. Vanhemmat asennukset on saatettu asentaa ilman salausta.
- **Palomuuri on päällä.** Kaikki saapuva liikenne estetään lukuun ottamatta sitä vähää, mitä kotiverkko tarvitsee. Katso [palomuuri](#the-firewall).
- **Turvallisuuskorjaukset saapuvat nopeasti.** Arch, jakelu johon Omarchy perustuu, on jatkuvasti päivittyvä jakelu, joten korjaus mihin tahansa haavoittuvuuteen on saatavilla heti, kun se on paketoitu. Aja `omarchy update`, ja se on sinulla.
- **Ohjelmistosi tulee lyhyeltä listalta lähteitä.** Katso [mistä ohjelmistosi tulee](#where-your-software-comes-from).

Tämän luvun loppuosa käsittelee sitä, mitä voit muuttaa: salasanojasi, milloin kone pyytää niitä, miten kone luovutetaan eteenpäin ja Secure Bootia. Sormenjälki- ja FIDO2-kirjautumisesta katso [laitteistotodennus](38-hardware-authentication.md).

## Salasanojesi vaihtaminen

Salatulla asennuksella on kaksi salasanaa: yksi avaa aseman lukituksen käynnistyksessä, toinen on kirjautumista ja `sudo`-komentoa varten. Asennus tekee niistä samat, ja Omarchy-valikon _Päivitys > Salasana_ (`Super + Space`) vaihtaa molemmat yhdessä, joten ne pysyvät samoina. Se kysyy nykyistä aseman salasanaa, sitten uutta salasanaa, vaihtaa aseman salasanan ja asettaa sitten kirjautumissalasanasi vastaamaan sitä.

- Koneella, jossa ei ole aseman salausta, se vaihtaa vain kirjautumissalasanasi.
- Jos muutos keskeytyy, aja _Päivitys > Salasana_ uudelleen. Se kysyy salasanaa, joka avaa aseman lukituksen nyt, viimeistelee muutoksen ja asettaa kirjautumissalasanasi siihen.
- Vaihtaaksesi toisen salatun aseman salasanan aja `omarchy drive password` päätteessä.

## Salasanaton sudo

Joskus haluat `sudo`-komennon lopettavan kysymisen, useimmiten silloin, kun tekoälyagentti tekee puolestasi pitkän jakson järjestelmätyötä. _Asetukset > Turvallisuus > Salasanaton Sudo_ kysyy, kuinka pitkäksi aikaa pääsy sallitaan: **15 minuuttia**, **1 tunti**, **1 päivä** tai **pysyvästi**. Punainen varoituskuvake ilmestyy muiden ilmaisinten viereen yläpalkkiin, kun pääsy on aktiivinen. Kytke pääsy pois napsauttamalla sitä tai ajamalla komento uudelleen. Voit myös antaa oman minuuttimäärän (1–1440) komennolla `omarchy sudo passwordless 30` tai käyttää komentoa `omarchy sudo passwordless permanent`.

Ajastettu pääsy vanhenee automaattisesti, myös heti sen jälkeen, kun kone herää määräajan ylittäneestä keskeytystilasta. Tietokoneen uudelleenkäynnistys lopettaa sen ennenaikaisesti. Pysyvä pääsy säilyy uudelleenkäynnistysten yli ja pysyy käytössä, kunnes poistat sen käytöstä.

Omarchy-päivitys voi lopettaa ajastetun pääsyn ennenaikaisesti. Ja jos komento ilmoittaa valtuutus- tai siivousvirheestä, ratkaise se ennen uutta yritystä: virhe ei tarkoita, että salasanaton pääsy olisi pois päältä.

Ole tämän suhteen selväjärkinen: kun se on päällä, kaikki käyttäjänäsi ajettava voi tehdä mitä tahansa root-käyttäjänä ilman, että siltä kysytään. Se on koko tarkoitus, ja se on myös koko riski.

## Salasanaton kirjautuminen

Joidenkin koneiden on käynnistyttävä ilman, että kukaan on paikalla kirjoittamassa levysalasanaa: etäkoneen, kotipalvelimen tai koneen, jonka olet luovuttanut agentille. _Asetukset > Turvallisuus > Salasanaton kirjautuminen_ sijoittaa levyn lukituksen avaavan avaimen käynnistyskuvaan, joten kone käynnistyy suoraan työpöydällesi **seuraavalla käynnistyksellä**, **seuraavilla 3 käynnistyksellä** tai **aina**. Myös unesta herääminen lakkaa kysymästä salasanaasi. Kytke se pois ajamalla toiminto uudelleen, mikä poistaa avaimen levyltä.

Kun se on päällä, salaus ei enää suojaa konetta siltä, joka sen ottaa: avain kulkee sen mukana. Pidä se päällä vain niin kauan kuin tarvitset sitä. (Tällaisten koneiden valvomattomista asennuksista katso [valvomattomat asennukset](06-unattended-installs.md).)

## SSH-agentti

Jos SSH-avaimellasi on tunnuslause, sinulta kysytään sitä joka kerta, kun käytät `ssh`-komentoa tai `git push` -komentoa. SSH-agentti säilyttää avatun avaimen puolestasi, joten kirjoitat tunnuslauseen vain kerran. Omarchy ei aja sellaista käyttövalmiina, mutta sen käyttöönotto käy yhdellä vaiheella:

1. Valitse Omarchy-valikosta _Asetukset > Turvallisuus > SSH Agent_.
2. Kirjaudu ulos ja takaisin sisään, jotta jokainen sovellus tietää siitä.

Ensimmäisellä kerralla, kun käytät tunnuslauseella suojattua avainta, valintaikkuna kysyy sitä ja tarjoaa mahdollisuuden muistaa se avainnipussasi, jotta sinulta ei kysytä sitä uudelleen.

Kytke se pois valitsemalla _Poista > Palvelut > SSH Agent_ ja kirjautumalla ulos ja takaisin sisään.

Jos käytät 1Passwordia SSH-avaimiisi, et tarvitse tätä. 1Passwordilla on oma agenttinsa.

## Palomuuri

Palomuuri on oletuksena päällä ja estää kaiken saapuvan liikenteen muutamaa poikkeusta lukuun ottamatta:

| Sallittu sisään | Miksi |
| --- | --- |
| Portti 53317 | [LocalSend](https://localsend.org/) -tiedostojenjako |
| Multicast DNS (portti 5353) | Antaa tulostinten ja muiden verkkosi laitteiden löytää toisensa. Se myös ilmoittaa tietokoneesi nimen siellä. |
| Ping, DHCP ja UPnP-etsintä | UFW:n vakio-oikeudet, mukaan lukien osoitteen saaminen reitittimeltäsi |
| Docker-säiliöistä tulevat DNS-kyselyt | Hyväksytään vain Docker-siltaosoitteessa (172.17.0.1), tietokoneen omassa nimipalvelun selvittäjässä, Dockerin säiliöilleen antamilta yksityisiltä osoitealueilta |

Kaksi muutakin asiaa on lukittu, joiden saattaisit odottaa olevan auki:

- **SSH on pois päältä**, kunnes otat sen käyttöön kohdasta _Asetukset > Turvallisuus > SSHD_, joka valtuuttaa SSH-avaimesi, kytkee salasanakirjautumiset pois päältä ja vasta sitten avaa portin 22 (raakaa voimaa vastaan nopeusrajoitettuna).
- **Docker ei voi avata portteja maailmalle vahingossa.** Omarchy käyttää [ufw-docker](https://github.com/chaifeng/ufw-docker) -järjestelyä estääkseen säiliöitäsi paljastumasta.

## Mistä ohjelmistosi tulee

Oletuksena Omarchy luottaa vain Archin omien core/extra/multilib-tietovarastojen paketteihin (ARM-koneilla Arch Linux ARM:n paketteihin) ja omaan Omarchy Package Repository -tietovarastoonsa. Voit asentaa ohjelmistoja AUR:sta, mutta perusasennus ei tee niin. Vain muutamat valinnaiset asennukset, kuten kolmannen osapuolen selaimet, hakevat AUR:sta.

Omarchyn jakeluinfrastruktuuri (ISO:t, Omarchy-paketit, Arch-peili) sijaitsee Cloudflaren CDN:ssä sen DDoS-suojauksen takana, mikä pitää sen saatavilla. Kaikki on allekirjoitettua, katso [allekirjoitusavaimet](#signing-keys).

## Jo käyttämäsi koneen luovuttaminen eteenpäin

Jos luovutat koneesi jollekulle muulle, sinun ei tarvitse asentaa sitä uudelleen. Aja Omarchy-valikosta _Poista > Tehdasasetusten palautus_, kirjoita vahvistukseksi `reset`, syötä aseman salausalasana, jos sitä kysytään, ja käynnistä kone uudelleen.

Se pyyhkii jokaisen käyttäjätilin ja kaiken `/home`-hakemistosta, heittää pois kaikki asennuksen jälkeen tekemäsi paketit ja järjestelmämuutokset ja tyhjentää koneen identiteetin: verkkoyhteydet, isäntäavaimet ja kaiken muun. Käynnistyväksi palaa ensimmäisen käynnistyksen ohjattu asennustoiminto, joka on valmis uutta omistajaa varten syöttämään oman nimensä ja salasanansa, joka myös avaa aseman lukituksen, jos se on salattu.

Kolme asiaa, jotka kannattaa tietää ensin:

- Se toimii palauttamalla asentajan ottaman perus-[tilannekuvan](48-system-snapshots.md), joten se on saatavilla vain Omarchy ISO:lla asennetuilla koneilla.
- Tehdasasetusten palautus ei ole turvallinen tyhjennys. Salaamattomalla asemalla se poistaa tiedostosi, ja salatulla asemalla se vaihtaa salasanan salaamatta uudelleen sitä, mitä siellä oli. Jos tiedot olivat arkaluonteisia, käytä aseman valmistajan turvallista tyhjennysmenettelyä ennen kuin asennat järjestelmän uudelleen ja luovutat koneen eteenpäin.
- Jos otit Secure Bootin käyttöön, [poista se käytöstä](#turn-off-secure-boot) ennen palautusta. Kone, joka siirrettiin systemd-bootiin Secure Bootia varten, palaa alkuperäiseen käynnistyslataajaansa, joten sen seuraava omistaja asettaa Secure Bootin alusta alkaen.

## Allekirjoitusavaimet

Jokainen Omarchy ISO ja paketti on allekirjoitettu, joten voit tarkistaa, että lataamasi on sitä, mitä Omarchy julkaisi. Kaikkien ISO-allekirjoitusten ja Omarchy-tietovaraston pakettien julkinen avain on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([vahvista openpgp.orgissa](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Myös `omarchy/omarchy-keyring`-paketti sisältää sen, ja sen kautta mahdollinen tuleva avaimen muutos tavoittaa koneesi.

Löydät minkä tahansa ISO-julkaisun allekirjoituksen lisäämällä sen URL-osoitteeseen `.sig`, kuten `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` tai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kiinan painoksen ISO:t alkavat sen sijaan merkeillä `omarchy-cn`, kuten `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot saa tietokoneesi tarkistamaan ennen käynnistämistä, että käynnistyslataaja (pieni ohjelma, joka käynnistää Omarchyn) ja ydin on allekirjoitettu, joten mitään peukaloitua ei voi latautua käynnistyksessä. Et tarvitse sitä jokapäiväiseen käyttöön, mutta jotkin pelit tarvitsevat sitä, kuten [Fortnite](23-gaming.md#fortnite).

Se toimii useimmilla Intel- ja AMD-PC:illä. Se ei ole saatavilla ARM-koneilla (RTX Spark -kannettavat, DGX Spark, Snapdragon-kannettavat, Raspberry Pi), Maceilla, Steam Deckillä eikä HP ZBook Ultra G3a 16:lla. ZBook tarvitsee unen kiertoratkaisun, joka on ristiriidassa Secure Bootin kanssa.

Helpoin tapa asettaa se on Omarchy-valikon _Asetukset > Turvallisuus > Secure Boot_ (`Super + Space`), joka opastaa sinut kaiken alla olevan läpi ja avautuu uudelleen jokaisen uudelleenkäynnistyksen jälkeen. Jos tuota valikkokohtaa ei ole, Secure Boot ei ole saatavilla tällä asennuksella. Alla olevat vaiheet ovat sama asia käsin tehtynä.

Useat vaiheet tapahtuvat UEFI-asetuksissasi, laiteohjelmiston asetusnäytössä, jota ennen kutsuttiin BIOSiksi. `systemctl reboot --firmware-setup` käynnistyy suoraan sinne uudelleen.

### Ennen kuin aloitat

Tiedä, mistä luovut:

- Horrostila ei toimi, kun Secure Boot on päällä.
- Joitakin vanhempia tilannekuvia ei voi palauttaa.

Tarkista sitten jokainen näistä:

- **Windows BitLockerilla?** [Keskeytä BitLocker](#windows-and-bitlocker), ennen kuin muutat mitään UEFI-asetuksissasi.
- **Ajantasalla?** Aja `omarchy update` ja käynnistä uudelleen, jos se pyytää sinua tekemään niin.
- **TPM 2.0 ja IOMMU päällä?** Kytke UEFI-asetuksissasi päälle **TPM 2.0**, tietokoneessasi oleva turvapiiri (jota usein kutsutaan nimellä Intel PTT tai AMD fTPM), ja **IOMMU**, joka rajaa, mihin laitteet pääsevät muistissa (Intel VT-d tai AMD-Vi).
- **Voitko tyhjentää Secure Boot -avaimet?** UEFI-asetustesi on sallittava se. Jotkin kannettavat, kuten monet Razer Bladet, eivät salli sitä eivätkä voi vielä käyttää Secure Bootia.
- **Mikä käynnistyslataaja?** Aja `omarchy boot backend`. Jos se sanoo `limine`, sinun on käytettävä valikkoa alla olevien vaiheiden sijaan, koska se siirtää ensin tietokoneesi systemd-bootiin, Secure Bootin tarvitsemaan käynnistyslataajaan. Se vaatii kaksi uudelleenkäynnistystä, eikä sitä voi perua. Siirto poistaa vanhemmat tilannekuvasi, ja Windows saattaa pudota pois käynnistysvalikosta, joten varmista ennen aloittamista, että tietokoneesi oma käynnistysvalikko voi käynnistää Windowsin.

### Secure Bootin käyttöönotto

1. Tarkista, onko tietokoneesi valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jos se ei tulosta mitään, olet valmis. Jos se ilmoittaa ongelmasta, korjaa se (katso [Vianmääritys](#troubleshooting)) ja aja tarkistus uudelleen.

2. Jos olet jo asettanut Omarchy Secure Bootin ja säilyttänyt sen avaimet tai hallitset avaimiasi `sbctl`-työkalulla, siirry vaiheeseen 3. Jos luotat muihin mukautettuihin Secure Boot -avaimiin, pysähdy tähän ja tarkista asia niitä avaimia hallitsevalta taholta. Niiden tyhjentäminen voi estää toista käyttöjärjestelmää käynnistymästä. Muussa tapauksessa käynnistä UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup`, tyhjennä kaikki Secure Boot -avaimet alla olevassa taulukossa esitetyllä tavalla ja tallenna ja poistu sitten.

3. Ota Secure Boot käyttöön takaisin Omarchyssa ja käynnistä uudelleen:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Useimmat tietokoneet kytkevät Secure Bootin päälle itse tämän jälkeen. Jos omasi ei tee niin, kytke se päälle UEFI-asetuksissasi. Aseta ASUS-emolevyillä myös **OS Type** -asetukseksi **Windows UEFI Mode**.

5. Tarkista, että se toimii. Jokaisen rivin pitäisi sanoa `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jos keskeytit BitLockerin, käynnistä Windowsiin ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Secure Boot -avainten tyhjentäminen

Valitse vaihtoehto, joka tyhjentää **kaikki** avaimet. Älä valitse **Restore Factory Keys**, **Reset All Keys** tai **Reset BIOS Defaults**. Valikoiden nimet vaihtelevat mallien välillä, joten tarkista tietokoneesi käyttöopas, jos et löydä sitä.

| Merkki | Mistä se löytyy |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ota **Custom Mode** käyttöön ja valitse sitten **Delete All Keys**. Pidä Custom Mode päällä. Jos näyttö pysyy tämän jälkeen käynnistyksessä mustana näytönohjaimella varustetussa pöytäkoneessa, kytke näyttö sen sijaan emolevyyn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Joillakin malleilla **Reset to Setup Mode** ei tyhjennä niitä kaikkia. |
| **ASUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** -asetukseksi **Custom** ja valitse sitten _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: aseta **Secure Boot Mode** -asetukseksi **Custom**, kytke **Provision Factory Default Keys** pois päältä ja valitse sitten _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** -asetukseksi **Custom** ja valitse sitten _Key Management > Reset to Setup Mode_. Vastaa ei, jos se tarjoaa vaihtoehtoa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: aseta **Secure Boot Mode** -asetukseksi **Custom** ja valitse sitten _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys** ja vahvista sitten uudelleenkäynnistyksen yhteydessä. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Pidä **Enforce Secure Boot** päällä. |

### Windows ja BitLocker

BitLocker on Windowsin levysalaus, ja se voi vaatia palautusavaintaan, kun käynnistysasetukset muuttuvat. Jos siis käytät myös Windowsia BitLockerin kanssa, keskeytä se Secure Bootin asettamisen ajaksi. (Keskeyttäminen riittää tässä. Omarchyn asentaminen Windowsin rinnalle on eri asia: sitä varten BitLocker on [kytkettävä kokonaan pois päältä](04-dual-boot-install.md#bitlocker).)

Tallenna ensin 48-numeroinen palautusavaimesi jonnekin muualle kuin tähän tietokoneeseen. Avaa sitten, ennen kuin muutat mitään UEFI-asetuksia, pääte järjestelmänvalvojana Windowsissa ja aja:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kun olet valmis kytkemään BitLockerin takaisin päälle, käynnistä Windows tietokoneesi omasta käynnistysvalikosta ja aja tämä järjestelmänvalvojan päätteessä.

```powershell
manage-bde -protectors -enable C:
```

### Secure Bootin poistaminen käytöstä

1. Jos käytät Windowsia BitLockerin kanssa, [keskeytä se](#windows-and-bitlocker) ensin.
2. Käynnistä UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** -asetukseksi **Disabled**.
3. Aja takaisin Omarchyssa:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jos keskeytit BitLockerin, käynnistä Windowsiin ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Vianmääritys

| Ongelma | Korjaus |
|---|---|
| Tarkistus mainitsee DKMS-moduulit | DKMS-moduulit ovat ajureita, jotka tietokoneesi rakensi itse, eikä Secure Boot voi ladata niitä. Poista sen nimeämä `-dkms`-paketti ja sen jäljelle jäänyt kansio hakemistossa `/var/lib/dkms`, tai korvaa se Omarchyn allekirjoitetulla versiolla, kuten `linux-omarchy-nvidia-open` paketille `nvidia-open-dkms`. Xbox-ohjaimia varten aja `omarchy install gaming xbox-controllers`. Allekirjoitetut ajurit edellyttävät, että `linux-omarchy` on ainoa ytimesi eikä sitä ole estetty päivittymästä. |
| TPM 2.0 puuttuu | Kytke **TPM 2.0** (Intel PTT tai AMD fTPM) päälle UEFI-asetuksissasi. Jos PCR-pankkiasetus on olemassa, valitse **SHA-256**. |
| IOMMU ei ole saatavilla | Kytke **Intel VT-d** tai **AMD-Vi** päälle UEFI-asetuksissasi. |
| `iommu.passthrough=0 missing or overridden` | Aja `sudo omarchy boot rebuild` ja käynnistä uudelleen. |
| `immutable`-avainvirhe käyttöönoton aikana | Laiteohjelmistosi saattoi tyhjentää vain yhden avaimen. Jos otat käyttöön uusia avaimia, käytä vaihtoehtoa, joka tyhjentää **kaikki** Secure Boot -avaimet. |
| `SecureBoot=0` uudelleenkäynnistyksen jälkeen | Kytke **Secure Boot** päälle UEFI-asetuksissasi. Aseta ASUS-emolevyillä myös **OS Type** -asetukseksi **Windows UEFI Mode**. |
| `extra signature` -virhe | Toinen työkalu, kuten `sbctl sign`, on allekirjoittanut Omarchyn käynnistystiedostot uudelleen. Aja `sudo omarchy boot secure status` ja käytä komentoa `sudo sbctl remove-file <path>` jokaiselle `sbctl tracking` -rivillä luetellulle polulle. Jos virhe nimeää ytimen, asenna se uudelleen komennolla `sudo pacman -S linux-omarchy`. Jos se nimeää lataajan, aja `sudo pacman -S systemd-boot-omarchy-signed`. Aja sitten `sudo omarchy boot rebuild`. Älä käytä `sbctl sign` -komentoa Omarchyn tiedostoihin. |
| Tehdasasetusten palautus tai tilannekuvan palautus kieltäytyy käynnistymästä | [Poista Secure Boot käytöstä](#turn-off-secure-boot) ensin. |
