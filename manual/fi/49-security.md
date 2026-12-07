# Turvallisuus

Omarchy suhtautuu turvallisuuteen erittäin vakavasti. Tämän on tarkoitus olla käyttöjärjestelmä, jolla voit tehdä _oikeaa työtä_ _oikeassa maailmassa_, jossa kannettavan katoaminen ei voi johtaa turvallisuushätätilanteeseen. Valmiiksi käytössä, ilman mitään asetettavaa:

- **Nykyinen Omarchy ISO salaa järjestelmäsi ja tiedostosi.** Se käyttää LUKSia, Linuxin tavanomaista levysalausta. Levyn salasana suojaa tiedostojasi, jos tietokone katoaa tai varastetaan. Vanhemmat asennukset on saatettu asentaa ilman salausta.
- **Palomuuri on päällä.** Kaikki saapuva liikenne estetään lukuun ottamatta sitä vähää, mitä kotiverkko tarvitsee. Katso [palomuuri](#the-firewall).
- **Turvallisuuskorjaukset saapuvat nopeasti.** Arch, jakelu, jonka päälle Omarchy on rakennettu, on jatkuvasti päivittyvä jakelu, joten minkä tahansa haavoittuvuuden korjaus on saatavilla heti, kun se on paketoitu. Suorita `omarchy update` ja saat sen.
- **Ohjelmistosi tulee lyhyeltä listalta lähteitä.** Katso [mistä ohjelmistosi tulee](#where-your-software-comes-from).

Loppuosa tästä luvusta käsittelee sitä, mitä voit muuttaa: salasanojasi, milloin kone kysyy niitä, miten kone luovutetaan eteenpäin ja Secure Bootia. Sormenjälki- ja FIDO2-kirjautumisesta katso [laitteistotodennus](38-hardware-authentication.md).

## Salasanojesi vaihtaminen

Salatussa asennuksessa on kaksi salasanaa: yksi avaa aseman lukituksen käynnistyksessä, toinen on kirjautumista ja `sudoa` varten. Asennus tekee niistä samat, ja Omarchy-valikon _Update > Password_ (`Super + Space`) vaihtaa molemmat yhdessä, joten ne pysyvät samoina. Se kysyy nykyisen aseman salasanan, sitten uuden, vaihtaa aseman salasanan ja asettaa sitten kirjautumissalasanasi vastaamaan sitä.

- Koneella, jossa ei ole aseman salausta, se vaihtaa vain kirjautumissalasanasi.
- Jos vaihto keskeytyy, suorita _Update > Password_ uudelleen. Se kysyy salasanaa, joka avaa aseman lukituksen nyt, viimeistelee vaihdon ja asettaa kirjautumissalasanasi siihen.
- Vaihtaaksesi toisen salatun aseman salasanan suorita terminaalissa `omarchy drive password`.

## Salasanaton sudo

Joskus haluat `sudon` lakkaavan kysymästä, useimmiten silloin, kun AI-agentti tekee pitkän pätkän järjestelmätyötä puolestasi. _Setup > Security > Passwordless Sudo_ kysyy, kuinka pitkäksi aikaa käyttö sallitaan: **15 minuuttia**, **1 tunti**, **1 päivä** tai **Pysyvästi**. Yläpalkissa muiden ilmaisimien vieressä näkyy punainen varoituskuvake, kun käyttö on aktiivinen. Napsauta sitä tai suorita komento uudelleen kytkeäksesi käytön pois päältä. Voit myös antaa oman minuuttimääräsi (1–1440) komennolla `omarchy security passwordless sudo 30` tai käyttää komentoa `omarchy security passwordless sudo permanent`.

Aikarajoitettu käyttö vanhenee automaattisesti, myös heti lepotilasta palattua, jos määräaika ylittyi lepotilan aikana. Tietokoneen uudelleenkäynnistys päättää sen aikaisin. Pysyvä käyttö säilyy uudelleenkäynnistysten yli ja pysyy käytössä, kunnes kytket sen pois päältä.

Omarchy-päivitys voi päättää aikarajoitetun käytön aikaisin. Ja jos komento ilmoittaa valtuutus- tai siivousvirheen, ratkaise se ennen uutta yritystä: virhe ei tarkoita, että salasanaton käyttö olisi pois päältä.

Ole tästä selvillä: kun se on päällä, kaikki käyttäjänäsi ajettava voi tehdä kaiken pääkäyttäjänä ilman kysymistä. Se on koko idea, ja se on myös koko riski.

## Salasanaton kirjautuminen

Joiltakin koneilta on käynnistyttävä niin, ettei kukaan ole paikalla kirjoittamassa levyn salasanaa: etäkone, kotipalvelin tai kone, jonka olet luovuttanut agentille. _Setup > Security > Passwordless Login_ laittaa käynnistyskuvaan avaimen, joka avaa levyn lukituksen, joten kone käynnistyy suoraan työpöydällesi, **seuraavan käynnistyksen**, **seuraavat 3 käynnistystä** tai **aina**. Lepotilasta herääminenkin lakkaa kysymästä salasanaasi. Suorita se uudelleen kytkeäksesi sen pois päältä, mikä poistaa avaimen levyltä.

Kun se on päällä, salaus ei enää suojaa konetta ketään sen vievää vastaan: avain kulkee sen mukana. Pidä sitä päällä vain niin kauan kuin tarvitset sitä. (Tällaisten koneiden ilman valvontaa tehtävistä asennuksista katso [valvomattomat asennukset](06-unattended-installs.md).)

## SSH-agentti

Jos SSH-avaimellasi on salasana, sitä kysytään joka kerta, kun käytät `ssh`- tai `git push` -komentoa. SSH-agentti pitää lukituksen avatun avaimen puolestasi, joten kirjoitat salasanan kerran. Omarchy ei aja sellaista valmiiksi käytössä, mutta sen saa päälle yhdellä vaiheella:

1. Valitse Omarchy-valikosta _Setup > Security > SSH Agent_.
2. Kirjaudu ulos ja takaisin sisään, jotta jokainen sovellus tietää siitä.

Ensimmäisellä kerralla, kun käytät salasanaa käyttävää avainta, valintaikkuna kysyy sitä ja tarjoaa vaihtoehdon muistaa se avaimenperässäsi, jotta sinulta ei kysytä uudelleen.

Kytkeäksesi sen pois päältä valitse _Remove > Services > SSH Agent_ ja kirjaudu ulos ja takaisin sisään.

Jos käytät 1Passwordia SSH-avaimillesi, et tarvitse tätä. 1Passwordilla on oma agenttinsa.

## Palomuuri

Palomuuri on oletuksena päällä ja estää kaiken saapuvan liikenteen muutamia poikkeuksia lukuun ottamatta:

| Sallittu sisään | Miksi |
| --- | --- |
| Portti 53317 | [LocalSend](https://localsend.org/) -tiedostonjako |
| Multicast DNS (portti 5353) | Antaa tulostimien ja muiden verkkosi laitteiden löytää toisensa. Se ilmoittaa myös tietokoneesi nimen siellä. |
| Ping, DHCP ja UPnP-havaitseminen | UFW:n vakiosallinnat, mukaan lukien osoitteen hankkiminen reitittimeltäsi |
| DNS-kyselyt Docker-säiliöistä | Hyväksytään vain Dockerin siltaosoitteessa (172.17.0.1), tietokoneen omassa selvittimessä, yksityisistä osoitealueista, jotka Docker antaa säiliöilleen |

Kaksi muuta asiaa on lukittu, joiden saattaisit odottaa olevan auki:

- **SSH on pois päältä**, kunnes kytket sen päälle kohdasta _Setup > Security > SSHD_, mikä valtuuttaa SSH-avaimesi, kytkee salasanakirjautumiset pois päältä ja avaa vasta sitten portin 22 (nopeusrajoitettuna raa'an voiman hyökkäyksiä vastaan).
- **Docker ei voi vahingossa avata portteja maailmalle.** Omarchy käyttää [ufw-docker](https://github.com/chaifeng/ufw-docker) -asetusta estääkseen säiliöidesi paljastumisen.

## Mistä ohjelmistosi tulee

Oletuksena Omarchy luottaa vain paketteihin Archin omista core/extra/multilib-pakettivarastoista (ARM-koneilla Arch Linux ARMin) ja omasta Omarchy Package Repositorystaan. Voit asentaa ohjelmistoja AURista, mutta perusasennus ei sitä tee. Vain muutamat valinnaiset asennukset, kuten kolmannen osapuolen selaimet, hakevat AURista.

Omarchyn jakeluinfrastruktuuri (ISO:t, Omarchy-paketit, Arch-peili) isännöidään Cloudflaren CDN:ssä sen DDoS-suojauksen takana, mikä pitää sen saatavilla. Kaikki on allekirjoitettu, katso [allekirjoitusavaimet](#signing-keys).

## Jo käyttämäsi koneen luovuttaminen eteenpäin

Jos luovutat koneesi jollekulle muulle, sinun ei tarvitse asentaa sitä uudelleen. Suorita Omarchy-valikosta _Remove > Factory Reset_, kirjoita `reset` vahvistaaksesi, syötä aseman salaus salasana, jos sitä kysytään, ja käynnistä uudelleen.

Se pyyhkii jokaisen käyttäjätilin ja kaiken hakemistossa `/home`, heittää pois kaikki asennuksen jälkeen tekemäsi paketit ja järjestelmämuutokset ja tyhjentää koneen identiteetin: verkkoyhteydet, isäntäavaimet ja kaiken. Takaisin käynnistyy ensimmäisen käynnistyksen ohjattu asennustoiminto, valmiina uuden omistajansa syöttämään oman nimensä ja salasanan, joka avaa myös aseman lukituksen, jos se on salattu.

Kolme asiaa, jotka on hyvä tietää ensin:

- Se toimii palauttamalla asentajan ottaman perus-[tilannekuvan](48-system-snapshots.md), joten se on saatavilla vain Omarchy ISO:lta asennetuilla koneilla.
- Tehdasasetusten palautus ei ole turvallinen pyyhintä. Salaamattomalla asemalla se poistaa tiedostosi, ja salatulla asemalla se vaihtaa salasanan ilman, että siellä ollutta salataan uudelleen. Jos data oli arkaluonteista, käytä aseman valmistajan turvallista pyyhintää ennen uudelleenasennusta ja koneen luovuttamista.
- Jos otit Secure Bootin käyttöön, [poista se käytöstä](#turn-off-secure-boot) ennen palautusta. Kone, joka siirrettiin systemd-bootiin Secure Bootia varten, palaa alkuperäiseen käynnistyslataajaansa, joten sen seuraava omistaja asettaa Secure Bootin alusta alkaen.

## Allekirjoitusavaimet

Jokainen Omarchy ISO ja paketti on allekirjoitettu, joten voit tarkistaa, että lataamasi on Omarchyn julkaisema. Kaikkien ISO-allekirjoitusten ja Omarchy-pakettivaraston pakettien julkinen avain on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([tarkista openpgp.orgissa](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketti `omarchy/omarchy-keyring` sisältää sen myös, ja sitä kautta mahdollinen tuleva avaimen vaihto saavuttaa koneesi.

Löydät minkä tahansa ISO-julkaisun allekirjoituksen lisäämällä sen URL-osoitteeseen `.sig`, kuten `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` tai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kiina-version ISO:t alkavat sen sijaan nimellä `omarchy-cn`, kuten `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot saa tietokoneesi tarkistamaan, että käynnistyslataaja (pieni ohjelma, joka käynnistää Omarchyn) ja ydin on allekirjoitettu ennen kuin se käynnistää ne, jotta mikään peukaloitu ei voi latautua käynnistyksessä. Et tarvitse sitä jokapäiväiseen käyttöön, mutta jotkin pelit tarvitsevat, kuten [Fortnite](23-gaming.md#fortnite).

Se toimii useimmilla Intel- ja AMD-PC:illä sekä UEFI ARM64 -koneilla, joissa on TPM 2.0, ARM SMMU ja allekirjoitettu ARM64-ydin (`linux-omarchy-efi-signed`, kuten tuetut Snapdragon-kannettavat). Se ei ole saatavilla Maceilla, Raspberry Pi:llä, Steam Deckillä, HP ZBook Ultra G3a 16:lla eikä ARM-koneilla, joissa ei ole TPM 2.0:a tai UEFI Secure Boot -avainten hallintaa. ZBook tarvitsee lepotilan kiertotavan, joka on ristiriidassa Secure Bootin kanssa.

Helpoin tapa ottaa se käyttöön on Omarchy-valikon _Setup > Security > Secure Boot_ (`Super + Space`), joka opastaa sinut kaiken alla olevan läpi ja avautuu uudelleen jokaisen uudelleenkäynnistyksen jälkeen. Jos kyseistä valikkokohtaa ei ole, Secure Boot ei ole saatavilla tällä asennuksella. Alla olevat vaiheet ovat sama asia käsin tehtynä.

Useita vaiheita tehdään UEFI-asetuksissa, laiteohjelmiston asetusnäytössä, jota ennen kutsuttiin BIOSiksi. `systemctl reboot --firmware-setup` käynnistyy suoraan sinne.

### Ennen kuin aloitat

Tiedä, mistä luovut:

- Lepotila ei toimi, kun Secure Boot on päällä.
- Joitakin vanhempia tilannekuvia ei voi palauttaa.

Tarkista sitten jokainen näistä:

- **Windows ja BitLocker?** [Keskeytä BitLocker](#windows-and-bitlocker) ennen kuin muutat mitään UEFI-asetuksissasi.
- **Ajan tasalla?** Suorita `omarchy update` ja käynnistä uudelleen, jos se sitä pyytää.
- **TPM 2.0 ja IOMMU päällä?** Kytke UEFI-asetuksissa päälle **TPM 2.0**, tietokoneesi turvapiiri (usein nimeltään Intel PTT tai AMD fTPM), ja **IOMMU**, joka rajaa, mitä laitteet voivat tavoittaa muistissa (Intel VT-d tai AMD-Vi).
- **Voitko tyhjentää Secure Boot -avaimet?** UEFI-asetustesi on annettava tehdä se. Jotkin kannettavat, kuten monet Razer Bladet, eivät anna, eivätkä voi vielä käyttää Secure Bootia.
- **Mikä käynnistyslataaja?** Suorita `omarchy boot backend`. Jos se sanoo `limine`, sinun on käytettävä valikkoa alla olevien vaiheiden sijaan, koska se siirtää tietokoneesi ensin systemd-bootiin, käynnistyslataajaan, jota Secure Boot tarvitsee. Se vaatii kaksi uudelleenkäynnistystä eikä sitä voi perua. Siirto poistaa vanhemmat tilannekuvasi, ja Windows saattaa pudota käynnistysvalikosta, joten varmista, että tietokoneesi oma käynnistysvalikko voi käynnistää Windowsin ennen kuin aloitat.

### Ota Secure Boot käyttöön

1. Tarkista, onko tietokoneesi valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jos se ei tulosta mitään, olet valmis. Jos se ilmoittaa ongelman, korjaa se (katso [vianmääritys](#troubleshooting)) ja suorita tarkistus uudelleen.

2. Jos olet jo ottanut Omarchy Secure Bootin käyttöön ja säilyttänyt sen avaimet tai hallitset avaimiasi `sbctl`:llä, siirry vaiheeseen 3. Jos luotat muihin mukautettuihin Secure Boot -avaimiin, pysähdy tähän ja tarkista asia avaimia hallinnoivalta. Niiden tyhjentäminen voi estää toista käyttöjärjestelmää käynnistymästä. Muussa tapauksessa käynnistä UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup`, tyhjennä kaikki Secure Boot -avaimet alla olevan taulukon mukaisesti ja tallenna ja poistu.

3. Takaisin Omarchyssa rekisteröi Secure Boot -avaimet:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14:llä käynnistä suoraan UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** arvoon **Enabled** ennen Omarchyn käynnistämistä. Ensimmäisellä käynnistyksellä heti **Clear All Secure Boot Keys** -toiminnon jälkeen HP:n laiteohjelmisto voi pyyhkiä juuri rekisteröidyt avaimet kerran (myös suoraan UEFIin mentäessä); jos UEFI näyttää edelleen **Platform Key: Not Enrolled**, poistu tallentamatta, rekisteröi vielä kerran ja ota sitten **Secure Boot** käyttöön UEFIssa. Muilla malleilla käynnistä normaalisti uudelleen.

4. Useimmat tietokoneet kytkevät Secure Bootin päälle itsekseen tämän jälkeen. Jos omasi ei tee niin, kytke se päälle UEFI-asetuksissa. ASUS-levyillä aseta myös **OS Type** arvoon **Windows UEFI Mode**.

5. Tarkista, että se toimii. Jokaisen rivin pitäisi sanoa `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jos keskeytit BitLockerin, käynnistä Windowsiin ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Secure Boot -avainten tyhjentäminen

Valitse vaihtoehto, joka tyhjentää **kaikki** avaimet. Älä valitse **Restore Factory Keys**, **Reset All Keys** tai **Reset BIOS Defaults**. Valikoiden nimet vaihtelevat mallien välillä, joten tarkista tietokoneesi käyttöopas, jos et löydä sitä.

| Merkki | Mistä se löytyy |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ota käyttöön **Custom Mode**, sitten **Delete All Keys**. Jätä Custom Mode päälle. Jos näyttö pysyy mustana käynnistyksessä tämän jälkeen pöytäkoneella, jossa on näytönohjain, kytke näyttö sen sijaan emolevyyn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Joillakin malleilla **Reset to Setup Mode** ei tyhjennä niitä kaikkia. |
| **ASUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, kytke **Provision Factory Default Keys** pois päältä, sitten _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, sitten _Key Management > Reset to Setup Mode_. Vastaa ei, jos se tarjoaa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (tai _Boot Options_ OmniBookilla): **Clear All Secure Boot Keys**, vahvista sitten uudelleenkäynnistyksen yhteydessä. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jätä **Enforce Secure Boot** päälle. |

### Windows ja BitLocker

BitLocker on Windowsin levysalaus, ja se voi vaatia palautusavaintaan, kun käynnistysasetukset muuttuvat. Joten jos käytät myös Windowsia BitLockerin kanssa, keskeytä se Secure Bootin käyttöönoton ajaksi. (Keskeyttäminen riittää tässä. Omarchyn asentaminen Windowsin rinnalle on eri asia: sitä varten BitLocker on [sammutettava kokonaan](04-dual-boot-install.md#bitlocker).)

Tallenna ensin 48-numeroinen palautusavaimesi jonnekin muualle kuin tähän tietokoneeseen. Ennen kuin muutat mitään UEFI-asetuksia, avaa sitten Windowsissa terminaali järjestelmänvalvojana ja suorita:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kun olet valmis kytkemään BitLockerin takaisin päälle, käynnistä Windows tietokoneesi omasta käynnistysvalikosta ja suorita tämä järjestelmänvalvojan terminaalissa.

```powershell
manage-bde -protectors -enable C:
```

### Poista Secure Boot käytöstä

1. Jos käytät Windowsia BitLockerin kanssa, [keskeytä se](#windows-and-bitlocker) ensin.
2. Käynnistä UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** arvoon **Disabled**.
3. Takaisin Omarchyssa suorita:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jos keskeytit BitLockerin, käynnistä Windowsiin ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Vianmääritys

| Ongelma | Korjaus |
|---|---|
| Tarkistus mainitsee DKMS-moduulit | DKMS-moduulit ovat ajureita, jotka tietokoneesi rakensi itse, eikä Secure Boot voi ladata niitä. Poista sen nimeämä `-dkms`-paketti ja sen jäljelle jäänyt kansio hakemistossa `/var/lib/dkms` tai korvaa se Omarchyn allekirjoitetulla versiolla, kuten `linux-omarchy-nvidia-open` paketin `nvidia-open-dkms` tilalle. Xbox-ohjaimille suorita `omarchy install gaming xbox-controllers`. Allekirjoitetut ajurit tarvitsevat `linux-omarchy`-ytimen ainoaksi ytimeksesi eikä sitä saa pidättää päivityksistä. |
| TPM 2.0 puuttuu | Kytke **TPM 2.0** (Intel PTT tai AMD fTPM) päälle UEFI-asetuksissa. Jos PCR-pankkiasetus on olemassa, valitse **SHA-256**. |
| IOMMU ei ole saatavilla | Kytke **Intel VT-d** tai **AMD-Vi** päälle UEFI-asetuksissa. |
| `iommu.passthrough=0 missing or overridden` | Suorita `sudo omarchy boot rebuild` ja käynnistä uudelleen. |
| `immutable`-avainvirhe rekisteröinnin aikana | Laiteohjelmistosi on saattanut tyhjentää vain yhden avaimen. Jos otat käyttöön uusilla avaimilla, käytä vaihtoehtoa, joka tyhjentää **kaikki** Secure Boot -avaimet. |
| `SecureBoot=0` uudelleenkäynnistyksen jälkeen | Kytke **Secure Boot** päälle UEFI-asetuksissa. ASUS-levyillä aseta myös **OS Type** arvoon **Windows UEFI Mode**. |
| `extra signature` -virhe | Toinen työkalu, kuten `sbctl sign`, allekirjoitti Omarchyn käynnistystiedostot uudelleen. Suorita `sudo omarchy boot secure status` ja käytä `sudo sbctl remove-file <path>` jokaiselle `sbctl tracking` -rivillä luetellulle polulle. Jos virhe nimeää ytimen, asenna se uudelleen komennolla `sudo pacman -S linux-omarchy`. Jos se nimeää lataajan, suorita `sudo pacman -S systemd-boot-omarchy-signed`. Suorita sitten `sudo omarchy boot rebuild`. Älä käytä `sbctl sign` -komentoa Omarchyn tiedostoille. |
| Tehdasasetusten palautus tai tilannekuvan palautus kieltäytyy toimimasta | [Poista Secure Boot käytöstä](#turn-off-secure-boot) ensin. |
