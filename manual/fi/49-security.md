# Tietoturva

Omarchy suhtautuu tietoturvaan erittäin vakavasti. Tämä on tarkoitettu käyttöjärjestelmäksi, jolla voit tehdä _Oikeaa Työtä_ _Oikeassa Maailmassa_, jossa kannettavan tietokoneen menettäminen ei voi johtaa tietoturvahätätilanteeseen. Valmiina käyttöön, ilman että sinun tarvitsee määrittää mitään:

- **Nykyinen Omarchy ISO salaa järjestelmäsi ja tiedostosi.** Se käyttää LUKSia, tavallista Linuxin levysalausta. Levysalasanasi suojaa tiedostojasi, jos tietokoneesi katoaa tai varastetaan. Vanhemmat asennukset on saatettu asentaa ilman salausta.
- **Palomuuri on päällä.** Kaikki saapuva liikenne estetään lukuun ottamatta sitä vähäistä, mitä kotiverkko tarvitsee. Katso [palomuuri](#the-firewall).
- **Tietoturvakorjaukset saapuvat nopeasti.** Arch, jakelu, jolle Omarchy on rakennettu, on rolling-jakelu, joten korjaus mihin tahansa haavoittuvuuteen on saatavilla heti, kun se on paketoitu. Aja `omarchy update` ja se on sinulla.
- **Ohjelmistosi tulee lyhyeltä listalta lähteitä.** Katso [mistä ohjelmistosi tulee](#where-your-software-comes-from).

Tämän luvun loppuosa käsittelee sitä, mitä voit muuttaa: salasanojasi, milloin kone kysyy niitä, miten luovuttaa kone eteenpäin ja Secure Bootia. Sormenjälki- ja FIDO2-kirjautumisesta katso [laitteistotodennus](38-hardware-authentication.md).

## Salasanojesi vaihtaminen

Salatussa asennuksessa on kaksi salasanaa: yksi avaa aseman lukituksen käynnistyksessä, toinen on kirjautumista ja `sudo`a varten. Asennus tekee niistä samat, ja _Update > Password_ Omarchy-valikossa (`Super + Space`) vaihtaa molemmat yhdessä, joten ne pysyvät samoina. Se kysyy nykyistä aseman salasanaa, sitten uutta, vaihtaa aseman salasanan ja asettaa sitten kirjautumissalasanasi vastaamaan sitä.

- Koneella, jossa ei ole aseman salausta, se vaihtaa vain kirjautumissalasanasi.
- Jos vaihto keskeytyy, aja _Update > Password_ uudelleen. Se kysyy salasanaa, joka avaa aseman lukituksen nyt, viimeistelee vaihdon ja asettaa kirjautumissalasanasi siksi.
- Vaihtaaksesi toisen salatun aseman salasanan, aja `omarchy drive password` päätteessä.

## Salasanaton sudo

Joskus haluat, että `sudo` lakkaa kysymästä, useimmiten kun tekoälyagentti tekee pitkän pätkän järjestelmätyötä puolestasi. _Setup > Security > Passwordless Sudo_ kysyy, kuinka kauan pääsy sallitaan: **15 minutes**, **1 Hour**, **1 Day** tai **Permanently**. Punainen varoituskuvake ilmestyy muiden ilmaisimien viereen yläpalkkiin, kun pääsy on aktiivinen. Napsauta sitä tai aja komento uudelleen kytkeäksesi pääsyn pois päältä. Voit myös antaa oman minuuttimääräsi (1–1440) komennolla `omarchy security passwordless sudo 30` tai käyttää komentoa `omarchy security passwordless sudo permanent`.

Ajastettu pääsy vanhenee automaattisesti, myös heti keskeytyksestä jatkamisen jälkeen, jos määräaika ylittyi sen aikana. Tietokoneen uudelleenkäynnistäminen lopettaa sen aikaisin. Pysyvä pääsy säilyy uudelleenkäynnistysten yli ja pysyy käytössä, kunnes poistat sen käytöstä.

Omarchy-päivitys voi lopettaa ajastetun pääsyn aikaisin. Ja jos komento ilmoittaa valtuutus- tai siivousvirheestä, ratkaise se ennen uutta yritystä: virhe ei tarkoita, että salasanaton pääsy on pois päältä.

Suhtaudu tähän selkeästi: kun se on päällä, mikä tahansa käyttäjänäsi ajettava voi tehdä rootina mitä tahansa ilman kysymistä. Se on koko idea, ja se on myös koko riski.

## Salasanaton kirjautuminen

Jotkin koneet täytyy käynnistyä ilman, että kukaan on paikalla kirjoittamassa levysalasanaa: etäkone, kotipalvelin tai kone, jonka olet luovuttanut agentille. _Setup > Security > Passwordless Login_ asettaa käynnistyskuvaan avaimen, joka avaa levyn lukituksen, joten kone käynnistyy suoraan työpöydällesi, vaihtoehdoilla **Next boot**, **Next 3 boots** tai **Always**. Unesta herääminen lakkaa myös kysymästä salasanaasi. Aja se uudelleen kytkeäksesi sen pois päältä, mikä poistaa avaimen levyltä.

Kun se on päällä, salaus ei enää suojaa konetta siltä, joka sen ottaa: avain kulkee sen mukana. Kytke se päälle vain niin pitkäksi aikaa kuin tarvitset sitä. (Tällaisten koneiden valvomatonta asennusta varten katso [valvomattomat asennukset](06-unattended-installs.md).)

## SSH-agentti

Jos SSH-avaimellasi on tunnuslause, sinulta kysytään sitä joka kerta, kun teet `ssh` tai `git push`. SSH-agentti pitää avatun avaimen puolestasi, joten kirjoitat tunnuslauseen kerran. Omarchy ei aja sellaista valmiina käyttöön, mutta sen saa päälle yhdellä vaiheella:

1. Valitse _Setup > Security > SSH Agent_ Omarchy-valikossa.
2. Kirjaudu ulos ja takaisin sisään, jotta jokainen sovellus tietää siitä.

Ensimmäisellä kerralla, kun käytät avainta, jolla on tunnuslause, valintaikkuna kysyy sitä, ja siinä on vaihtoehto muistaa se avaintenrenkaassasi, jotta sinulta ei kysytä uudelleen.

Kytkeäksesi sen pois päältä, valitse _Remove > Services > SSH Agent_ ja kirjaudu ulos ja takaisin sisään.

Jos käytät 1Passwordia SSH-avaimiisi, et tarvitse tätä. 1Passwordilla on oma agenttinsa.

## Palomuuri

Palomuuri on oletuksena päällä ja estää kaiken saapuvan liikenteen muutamin poikkeuksin:

| Sallittu sisään | Miksi |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) -tiedostonjako |
| Multicast DNS (port 5353) | Antaa tulostimien ja muiden verkkosi laitteiden löytää toisensa. Se ilmoittaa myös tietokoneesi nimen siellä. |
| Ping, DHCP ja UPnP discovery | UFW:n tavalliset sallimiset, mukaan lukien osoitteen saaminen reitittimeltäsi |
| DNS-kyselyt Docker-konteista | Hyväksytään vain Docker bridge -osoitteessa (172.17.0.1), tietokoneen omassa resolverissa, Dockerin konteilleen antamilta yksityisiltä osoitealueilta |

Kaksi muuta asiaa on lukittu, joiden saattaisit odottaa olevan auki:

- **SSH on pois päältä**, kunnes kytket sen päälle valinnalla _Setup > Security > SSHD_, joka valtuuttaa SSH-avaimesi, kytkee salasanakirjautumiset pois päältä ja vasta sitten avaa portin 22 (nopeusrajoitettu raa'an voiman hyökkäyksiä vastaan).
- **Docker ei voi vahingossa avata portteja maailmalle.** Omarchy käyttää [ufw-docker](https://github.com/chaifeng/ufw-docker) -määritystä estääkseen konttejasi paljastumasta.

## Mistä ohjelmistosi tulee

Oletuksena Omarchy luottaa vain paketteihin Archin omista core/extra/multilib-repositorioista (ARM-koneilla Arch Linux ARM:n repositorioista) ja omasta Omarchy Package Repository -repositoriostaan. Voit asentaa ohjelmistoja AUR:sta, mutta perusasennus ei sitä tee. Vain muutamat valinnaiset asennukset, kuten kolmannen osapuolen selaimet, hakevat AUR:sta.

Omarchyn jakeluinfrastruktuuri (ISO:t, Omarchy-paketit, Arch-peili) on hostattu Cloudflaren CDN:ssä sen DDoS-suojauksen takana, mikä pitää sen saatavilla. Kaikki on allekirjoitettu, katso [allekirjoitusavaimet](#signing-keys).

## Jo käyttämäsi koneen luovuttaminen eteenpäin

Jos luovutat koneesi jollekulle toiselle, sinun ei tarvitse asentaa sitä uudelleen. Aja _Remove > Factory Reset_ Omarchy-valikossa, kirjoita `reset` vahvistaaksesi, syötä asemansalaussalasanasi, jos sitä kysytään, ja käynnistä uudelleen.

Se pyyhkii jokaisen käyttäjätilin ja kaiken kohteessa `/home`, heittää pois kaikki paketit ja järjestelmämuutokset, jotka teit asennuksen jälkeen, ja tyhjentää koneen identiteetin: verkkoyhteydet, host-avaimet ja kaiken. Käynnistyvä järjestelmä on ensimmäisen käynnistyksen ohjattu asennus, valmiina uuden omistajan syöttämään oman nimensä ja salasanansa, joka myös avaa aseman lukituksen, jos se on salattu.

Kolme asiaa, jotka kannattaa tietää ensin:

- Se toimii palauttamalla asennusohjelman ottaman perus-[tilannekuvan](48-system-snapshots.md), joten se on saatavilla vain koneilla, jotka on asennettu Omarchy ISO:lta.
- Tehdasasetusten palautus ei ole turvallinen tyhjennys. Salaamattomalla asemalla se poistaa tiedostosi, ja salatulla asemalla se vaihtaa salasanan salaamatta uudelleen sitä, mitä siellä oli. Jos tiedot olivat arkaluonteisia, käytä aseman valmistajan turvallista tyhjennysmenettelyä ennen uudelleenasennusta ja koneen luovuttamista.
- Jos kytkit Secure Bootin päälle, [kytke se pois](#turn-off-secure-boot) ennen palautusta. Kone, joka siirrettiin systemd-bootiin Secure Bootia varten, palaa alkuperäiseen käynnistyslataajaansa, joten sen seuraava omistaja määrittää Secure Bootin alusta.

## Allekirjoitusavaimet

Jokainen Omarchy ISO ja paketti on allekirjoitettu, joten voit tarkistaa, että lataamasi on se, mitä Omarchy julkaisi. Julkinen avain kaikille ISO-allekirjoituksille ja Omarchy-repo-paketeille on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([tarkista openpgp.org:ssa](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketti `omarchy/omarchy-keyring` sisältää sen myös, ja sen kautta mahdollinen tuleva avaimen vaihto tavoittaa koneesi.

Löydät minkä tahansa ISO-julkaisun allekirjoituksen lisäämällä `.sig` sen URL:iin, kuten `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` tai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. China-version ISO:t alkavat sen sijaan etuliitteellä `omarchy-cn`, kuten `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot saa tietokoneesi tarkistamaan, että käynnistyslataaja (pieni ohjelma, joka käynnistää Omarchyn) ja kernel on allekirjoitettu ennen niiden käynnistämistä, joten mikään peukaloitu ei voi latautua käynnistyksessä. Et tarvitse sitä arkeen, mutta jotkin pelit tarvitsevat sitä, kuten [Fortnite](23-gaming.md#fortnite).

Se toimii useimmilla Intel- ja AMD-tietokoneilla ja UEFI ARM64 -koneilla, joissa on TPM 2.0, ARM SMMU ja allekirjoitettu ARM64-kernel (`linux-omarchy-efi-signed`, kuten tuetut Snapdragon-kannettavat). Se ei ole saatavilla Maceilla, Raspberry Pi:llä, Steam Deckillä, HP ZBook Ultra G3a 16:lla tai ARM-koneilla, joissa ei ole TPM 2.0:aa tai UEFI Secure Boot -avainten hallintaa. ZBook tarvitsee unen kiertotavan, joka on ristiriidassa Secure Bootin kanssa.

Helpoin tapa määrittää se on _Setup > Security > Secure Boot_ Omarchy-valikossa (`Super + Space`), joka opastaa sinut kaiken alla olevan läpi ja avautuu uudelleen jokaisen uudelleenkäynnistyksen jälkeen. Jos sitä valikkokohtaa ei ole, Secure Boot ei ole saatavilla tällä asennuksella. Alla olevat vaiheet ovat sama asia käsin tehtynä.

Useita vaiheita tapahtuu UEFI-asetuksissasi, laiteohjelmiston asetusnäkymässä, jota kutsuttiin ennen BIOSiksi. `systemctl reboot --firmware-setup` käynnistää uudelleen suoraan sinne.

### Ennen kuin aloitat

Tiedä, mistä luovut:

- Lepotila ei toimi, kun Secure Boot on päällä.
- Joitain vanhempia tilannekuvia ei voi palauttaa.

Tarkista sitten jokainen näistä:

- **Windows BitLockerilla?** [Keskeytä BitLocker](#windows-and-bitlocker) ennen kuin muutat mitään UEFI-asetuksissasi.
- **Ajan tasalla?** Aja `omarchy update` ja käynnistä uudelleen, jos se pyytää sinua tekemään niin.
- **TPM 2.0 ja IOMMU päällä?** Kytke UEFI-asetuksissasi päälle **TPM 2.0**, tietokoneesi turvapiiri (usein nimeltä Intel PTT tai AMD fTPM), ja **IOMMU**, joka rajaa, mitä laitteet voivat tavoittaa muistissa (Intel VT-d tai AMD-Vi).
- **Voitko tyhjentää Secure Boot -avaimet?** UEFI-asetustesi täytyy antaa sinun tehdä se. Jotkin kannettavat, kuten monet Razer Bladet, eivät anna, eivätkä voi vielä käyttää Secure Bootia.
- **Vielä Liminessä MBR-levyllä?** Ennen kuin Omarchy voi vaihtaa systemd-bootiin Secure Bootia varten, EFI-järjestelmäosiotasi sisältävän levyn täytyy käyttää GPT:tä. Vaihto pysähtyy ennen muutosten tekemistä, jos se löytää MBR:n (`dos`).
- **Mikä käynnistyslataaja?** Aja `omarchy boot backend`. Jos se sanoo `limine`, sinun täytyy käyttää valikkoa alla olevien vaiheiden sijaan, koska se siirtää ensin tietokoneesi systemd-bootiin, käynnistyslataajaan, jota Secure Boot tarvitsee. Se vaatii kaksi uudelleenkäynnistystä eikä sitä voi perua. Siirto poistaa vanhemmat tilannekuvasi, ja Windows saattaa pudota käynnistysvalikosta, joten varmista, että tietokoneesi oma käynnistysvalikko voi käynnistää Windowsin ennen kuin aloitat.

### Kytke Secure Boot päälle

1. Tarkista, onko tietokoneesi valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jos se ei tulosta mitään, olet valmis. Jos se ilmoittaa ongelmasta, korjaa se (katso [Vianmääritys](#troubleshooting)) ja aja tarkistus uudelleen.

2. Jos olet jo määrittänyt Omarchy Secure Bootin ja säilyttänyt sen avaimet tai hallitset avaimiasi työkalulla `sbctl`, hyppää vaiheeseen 3. Jos luotat muihin mukautettuihin Secure Boot -avaimiin, pysähdy tähän ja tarkista asia niitä avaimia hallinnoivalta. Niiden tyhjentäminen voi estää toista käyttöjärjestelmää käynnistymästä. Muussa tapauksessa käynnistä uudelleen UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup`, tyhjennä kaikki Secure Boot -avaimet alla olevan taulukon mukaisesti, tallenna ja poistu sitten.

3. Takaisin Omarchyssa ota Secure Boot -avaimet käyttöön:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14:llä käynnistä uudelleen suoraan UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** asetukseen **Enabled** ennen Omarchyn käynnistämistä. Ensimmäisellä käynnistyksellä heti toiminnon **Clear All Secure Boot Keys** jälkeen HP:n laiteohjelmisto voi pyyhkiä juuri käyttöönotetut avaimet kerran (myös suoraan UEFIin siirryttäessä); jos UEFI näyttää edelleen **Platform Key: Not Enrolled**, poistu tallentamatta, ota avaimet käyttöön kerran uudelleen ja ota sitten **Secure Boot** käyttöön UEFI:ssa. Muilla malleilla käynnistä uudelleen normaalisti.

4. Useimmat tietokoneet kytkevät Secure Bootin päälle itsekseen tämän jälkeen. Jos omasi ei tee niin, kytke se päälle UEFI-asetuksissasi. ASUS-levyillä aseta myös **OS Type** asetukseen **Windows UEFI Mode**.

5. Tarkista, että se toimii. Jokaisen rivin pitäisi sanoa `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jos keskeytit BitLockerin, käynnistä Windows ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Secure Boot -avainten tyhjentäminen

Valitse vaihtoehto, joka tyhjentää **kaikki** avaimet. Älä valitse **Restore Factory Keys**, **Reset All Keys** tai **Reset BIOS Defaults**. Valikoiden nimet vaihtelevat malleittain, joten tarkista tietokoneesi käyttöohje, jos et löydä sitä.

| Merkki | Mistä se löytyy |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ota **Custom Mode** käyttöön, sitten **Delete All Keys**. Jätä Custom Mode päälle. Jos näyttö pysyy sen jälkeen mustana käynnistyksessä pöytäkoneella, jossa on näytönohjain, kytke näyttö sen sijaan emolevyyn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Joissain malleissa **Reset to Setup Mode** ei tyhjennä niitä kaikkia. |
| **ASUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** asetukseen **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: aseta **Secure Boot Mode** asetukseen **Custom**, kytke **Provision Factory Default Keys** pois päältä, sitten _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** asetukseen **Custom**, sitten _Key Management > Reset to Setup Mode_. Vastaa ei, jos se tarjoaa toimintoa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: aseta **Secure Boot Mode** asetukseen **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (tai _Boot Options_ OmniBookilla): **Clear All Secure Boot Keys**, vahvista sitten, kun käynnistät uudelleen. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jätä **Enforce Secure Boot** päälle. |

### Windows ja BitLocker

BitLocker on Windowsin levysalaus, ja se voi vaatia palautusavaintaan, kun käynnistysasetukset muuttuvat. Joten jos käytät myös Windowsia BitLockerilla, keskeytä se, kun määrität Secure Bootia. (Keskeyttäminen riittää tässä. Omarchyn asentaminen Windowsin rinnalle on eri asia: sitä varten BitLocker täytyy [kytkeä kokonaan pois päältä](04-dual-boot-install.md#bitlocker).)

Tallenna ensin 48-numeroinen palautusavaimesi jonnekin muualle kuin tähän tietokoneeseen. Sitten, ennen kuin muutat mitään UEFI-asetuksia, avaa pääte järjestelmänvalvojana Windowsissa ja aja:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kun olet valmis kytkemään BitLockerin takaisin päälle, käynnistä Windows tietokoneesi omasta käynnistysvalikosta ja aja tämä järjestelmänvalvojan päätteessä.

```powershell
manage-bde -protectors -enable C:
```

### Kytke Secure Boot pois päältä

1. Jos käytät Windowsia BitLockerilla, [keskeytä se](#windows-and-bitlocker) ensin.
2. Käynnistä uudelleen UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** asetukseen **Disabled**.
3. Takaisin Omarchyssa aja:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jos keskeytit BitLockerin, käynnistä Windows ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Vianmääritys

| Ongelma | Korjaus |
|---|---|
| Tarkistus mainitsee DKMS-moduulit | DKMS-moduulit ovat ajureita, jotka tietokoneesi rakensi itse, eikä Secure Boot voi ladata niitä. Poista sen nimeämä `-dkms`-paketti ja sen jäännöskansio kohteessa `/var/lib/dkms` tai korvaa se Omarchyn allekirjoitetulla versiolla, kuten `linux-omarchy-nvidia-open` paketille `nvidia-open-dkms`. Xbox-ohjaimia varten aja `omarchy install gaming xbox-controllers`. Allekirjoitetut ajurit edellyttävät, että `linux-omarchy` on ainoa kernelisi eikä sitä pidätetä päivityksistä. |
| TPM 2.0 puuttuu | Kytke **TPM 2.0** (Intel PTT tai AMD fTPM) päälle UEFI-asetuksissasi. Jos PCR bank -asetus on olemassa, valitse **SHA-256**. |
| IOMMU ei ole saatavilla | Kytke **Intel VT-d** tai **AMD-Vi** päälle UEFI-asetuksissasi. |
| `iommu.passthrough=0 missing or overridden` | Aja `sudo omarchy boot rebuild` ja käynnistä uudelleen. |
| `immutable`-avainvirhe käyttöönoton aikana | Laiteohjelmistosi saattoi tyhjentää vain yhden avaimen. Jos määrität järjestelmää uusilla avaimilla, käytä vaihtoehtoa, joka tyhjentää **kaikki** Secure Boot -avaimet. |
| `SecureBoot=0` uudelleenkäynnistyksen jälkeen | Kytke **Secure Boot** päälle UEFI-asetuksissasi. ASUS-levyillä aseta myös **OS Type** asetukseen **Windows UEFI Mode**. |
| `extra signature` -virhe | Toinen työkalu, kuten `sbctl sign`, allekirjoitti uudelleen Omarchyn käynnistystiedostot. Aja `sudo omarchy boot secure status` ja käytä komentoa `sudo sbctl remove-file <path>` jokaiselle polulle, joka on listattu rivillä `sbctl tracking`. Jos virhe nimeää kernelin, asenna se uudelleen komennolla `sudo pacman -S linux-omarchy`. Jos se nimeää lataajan, aja `sudo pacman -S systemd-boot-omarchy-signed`. Aja sitten `sudo omarchy boot rebuild`. Älä käytä komentoa `sbctl sign` Omarchyn tiedostoihin. |
| Tehdasasetusten palautus tai tilannekuvan palautus kieltäytyy ajamasta | [Kytke Secure Boot pois päältä](#turn-off-secure-boot) ensin. |
