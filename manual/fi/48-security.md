# Turvallisuus

Omarchy suhtautuu turvallisuuteen äärimmäisen vakavasti. Tämä on tarkoitettu käyttöjärjestelmäksi, jolla voit tehdä _oikeaa työtä_ _oikeassa maailmassa_. Maailmassa, jossa kannettavan menettäminen ei voi johtaa turvallisuushätätilaan. Tässä on siis, mitä teemme:

1. *Koko levyn salaus on aina päällä*: Tämä on tärkein askel tietojesi fyysisessä suojaamisessa. Jos tietokoneesi katoaa tai varastetaan, tiedot on täysin salattu tavallisella LUKSilla (Linux Unified Key Setup).
2. *Palomuuri on oletuksena käytössä*: Kaikki saapuva liikenne on oletuksena estetty, muutamaa poikkeusta lukuun ottamatta: portti 53317 [LocalSendille](https://localsend.org/); DNS-kyselyt tietokoneen omaan nimipalvelimeen Docker-sillan osoitteessa (172.17.0.1), jotka hyväksytään yksityisiltä osoitealueilta, jotka Docker antaa säilöilleen; ja monilähetys-DNS (portti 5353), jonka avulla verkossasi olevat tulostimet ja muut laitteet löytävät toisensa ja joka myös ilmoittaa tietokoneesi nimen siellä. Näiden lisäksi palomuuri säilyttää UFW:n tavalliset oikeudet pingille, osoitteen saamiseen reitittimeltäsi (DHCP) ja UPnP-löytämiselle. Jopa ssh on pois päältä, kunnes otat sen käyttöön kohdassa _Setup > Security > SSHD_, mikä valtuuttaa SSH-avaimesi, poistaa salasanakirjautumiset käytöstä ja avaa vasta sitten portin 22 (nopeusrajoitettuna raa'an voiman hyökkäyksiä vastaan). Lukitsemme jopa Dockerin käytön [ufw-docker](https://github.com/chaifeng/ufw-docker) -kokoonpanolla estääksemme säilöjäsi paljastumasta vahingossa maailmalle.
3. *Archissa on aina uusimmat päivitykset*: Arch, kohdejakelu jonka päälle Omarchy on rakennettu, on rullaava jakelu. Tämä tarkoittaa, että jokainen tietoturva-aukko, joka löydetään ja korjataan missä tahansa paketissa, on nopeasti asennettavissa komennolla `omarchy-update`. Näin käytät aina kaiken uusimpia ja turvallisimpia versioita.
4. *Omarchy ylläpitää omia pakettejaan ja peiliään*: Omarchy luottaa oletuksena vain Archin omien core/extra/multilib-pakettivarastojen paketteihin (ARM-koneilla Arch Linux ARM:n paketteihin) ja omaan Omarchy Package Repository -pakettivarastoonsa. Voit asentaa ohjelmistoja suoraan AUR:sta, mutta perusasennus ei tee niin — vain muutama valinnainen asennus, kuten kolmannen osapuolen selaimet, hakee AUR:sta.
5. *Cloudflare suojaa meitä DDoS-hyökkäyksiltä*: Omarchyn jakeluinfrastruktuuri — ISO-levykuvat, Omarchy-paketit ja Arch-peili — on suojattu Cloudflaren mahtavan DDoS-kilven takana ja isännöity heidän CDN-verkossaan. Tämä tarjoaa erinomaisen saatavuuden.

## Salasanojesi vaihtaminen

Salatussa asennuksessa sinulla on kaksi salasanaa: se, joka avaa levyn lukituksen käynnistyksessä, ja se, jolla kirjaudut sisään ja käytät `sudo`-komentoa. Asennus tekee niistä samat. Omarchy-valikon _Update > Password_ vaihtaa molemmat samalla kertaa, joten ne pysyvät samoina: se kysyy nykyistä levyn salasanaa, sitten uutta salasanaa, vaihtaa levyn salasanan ja asettaa sitten kirjautumissalasanasi vastaamaan sitä. Ilman levyn salausta se vaihtaa vain kirjautumissalasanasi. Jos vaihto keskeytyy, suorita _Update > Password_ uudelleen: se kysyy salasanaa, joka avaa levyn lukituksen nyt, viimeistelee vaihdon ja asettaa kirjautumissalasanasi sen mukaiseksi. Vaihtaaksesi toisen salatun levyn salasanan, suorita terminaalissa `omarchy-drive-password`.

## Jo käyttämäsi koneen luovuttaminen eteenpäin

Jos luovutat koneesi jollekulle toiselle, sinun ei tarvitse asentaa sitä uudelleen. Suorita Omarchy-valikossa _Remove > Factory Reset_, kirjoita vahvistukseksi `reset`, syötä tarvittaessa levyn salaussalasanasi ja käynnistä kone uudelleen. Tämä pyyhkii jokaisen käyttäjätilin ja kaiken hakemistossa `/home`, heittää pois kaikki asennuksen jälkeen tekemäsi paketit ja järjestelmämuutokset ja tyhjentää koneen identiteetin — verkkoyhteydet, isäntäavaimet, kaiken. Käynnistyksessä esiin tulee ensimmäisen käynnistyksen ohjattu asennus, valmiina uutta omistajaa varten syöttämään oman nimensä ja salasanan, joka myös avaa levyn lukituksen, jos se on salattu.

Se toimii palauttamalla asennusohjelman ottaman perustason tilannevedoksen, joten se on käytettävissä vain koneilla, jotka on asennettu Omarchy ISO -levykuvasta. Ilman salausta asennetulla levyllä, kuten vanhemmat asennusohjelmat sallivat, palautus on poistoa eikä suojattua tyhjennystä, joten jos tiedot olivat arkaluonteisia, tee sen sijaan uusi asennus.

## Salasanaton sudo

Joskus haluat `sudo`-komennon lopettavan kysymisen, useimmiten silloin, kun AI-agentti tekee puolestasi pitkän jakson järjestelmätöitä. _Setup > Security > Passwordless Sudo_ kysyy, kuinka pitkään käyttöoikeus sallitaan: **15 minutes**, **1 Hour**, **1 Day** tai **Permanently**. Muiden valikkopalkin ilmaisimien viereen ilmestyy punainen varoituskuvake, kun käyttöoikeus on aktiivinen. Napsauta sitä tai suorita komento uudelleen kytkeäksesi käyttöoikeuden pois. Voit myös antaa oman minuuttimääräsi (1–1440) komennolla `omarchy-sudo-passwordless 30` tai käyttää komentoa `omarchy-sudo-passwordless permanent`.

Ajastettu käyttöoikeus vanhenee automaattisesti, myös heti keskeytystilasta heräämisen jälkeen, jos määräaika ylittyi keskeytyksen aikana. Tietokoneen uudelleenkäynnistäminen päättää sen etuajassa. Pysyvä käyttöoikeus säilyy uudelleenkäynnistysten yli ja pysyy käytössä, kunnes poistat sen käytöstä.

Omarchyn asetuspaketin päivittäminen tai poistaminen päättää väliaikaisen käyttöoikeuden ennen kuin sen vanhenemisen tuki muuttuu. Jos komento ilmoittaa valtuutus- tai puhdistusvirheestä, ratkaise se ennen kuin yrität ottaa käyttöön toisen käyttöoikeuden; virhe ei tarkoita, että salasanaton käyttöoikeus olisi poissa käytöstä.

Ole tämän suhteen selväsilmäinen: kun se on päällä, kaikki käyttäjänäsi käynnissä oleva voi tehdä mitä tahansa pääkäyttäjänä kysymättä. Se on koko ajatus, ja se on myös koko riski.

## Salasanaton kirjautuminen

Joidenkin koneiden on käynnistyttävä, vaikka kukaan ei ole paikalla kirjoittamassa levyn salasanaa: etäkone, kotipalvelin tai kone, jonka olet luovuttanut agentille. _Setup > Security > Passwordless Login_ sijoittaa levyn lukituksen avaavan avaimen käynnistyskuvaan, joten kone käynnistyy suoraan työpöydällesi valinnoilla **Next boot**, **Next 3 boots** tai **Always**. Myös unesta herääminen lakkaa kysymästä salasanaasi. Suorita se uudelleen kytkeäksesi sen pois, mikä poistaa avaimen levyltä.

Kun se on päällä, salaus ei enää suojaa konetta siltä, joka ottaa sen haltuunsa: avain kulkee sen mukana. Ota se käyttöön vain niin pitkäksi aikaa kuin tarvitset sitä.

## Secure Boot

Omarchy tarjoaa valinnaisen UEFI Secure Boot -tuen x86_64-alustalla Omarchyn allekirjoittamilla käynnistyslataajilla ja ytimillä. Et luo, tallenna tai vaihda ytimen allekirjoitusavaimia koneellasi: Omarchy allekirjoittaa käynnistyslataajan ja ytimen keskitetysti, ja `omarchy-boot-secure` rekisteröi Omarchyn julkisen Root CA:n Microsoftin avainten rinnalle.

Varmista ennen Secure Bootin käyttöönottoa, että koneesi täyttää nämä vaatimukset:

- **x86_64 UEFI -laiteohjelmisto**, jossa **TPM 2.0** ja **laitteisto-IOMMU** (Intel VT-d tai AMD-Vi) on otettu käyttöön UEFI-asetuksissa. BIOS-/legacy-käynnistystä, Intel- ja T2-Maceja, Steam Deckiä, HP ZBook Ultra G3a 16 -mallia ja ARM-alustaa (`aarch64`) ei tueta tällä hetkellä.
- **`systemd-boot` aktiivisena:** tarkista komennolla `omarchy-boot-backend`. Jos koneesi käyttää Limineä, vaihda ensin kohdassa _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`), mikä vaatii valmistuakseen kaksi onnistunutta käynnistystä, ja vahvista tila `Switch: active` komennolla `omarchy-boot-switch status`. Vaihtaminen poistaa Limine-tilannevedokset ja voi pudottaa muiden käyttöjärjestelmien merkinnät käynnistysvalikosta.
- **Ei aktiivisia DKMS-moduuleja:** ytimen lockdownin alaisena paikallisesti rakennetut allekirjoittamattomat DKMS-moduulit eivät voi latautua. Poista kaikki `*-dkms`-paketit ja jäljelle jääneet puut hakemistossa `/var/lib/dkms` tai vaihda valmiiksi rakennettuihin Omarchy-ajuripaketteihin (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (tai olemassa olevat `sbctl`-avaimet):** laiteohjelmistosi on sallittava Secure Boot -avainten tyhjentäminen Setup Modeen, jotta `omarchy-boot-secure` voi rekisteröidä Omarchyn Root CA:n. Kannettavat tietokoneet, joiden laiteohjelmisto piilottaa Secure Boot -avainten hallinnan (kuten monet Razer Blade -mallit), eivät voi rekisteröidä mukautettuja CA:ita, ennen kuin Omarchy toimittaa Microsoftin allekirjoittaman shim-ohjelman.
- **Kompromissi lepotilan kanssa:** ytimen lockdown estää varmentamattomien lepotilakuvien jatkamisen, joten lepotila ei ole käytettävissä, kun Secure Boot on käytössä.

### Secure Bootin käyttöönotto

1. Suorita `omarchy update` ja käynnistä uudelleen, jos uusi ydin asennettiin.

2. Asenna asennustyökalu ja tarkista koneesi ennen UEFI-asetuksiin koskemista:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Jos kaksoiskäynnistät Windowsia **BitLockerilla**, keskeytä BitLocker korotetussa Windows PowerShellissa **ennen** Secure Boot -avainten tai -asetusten muuttamista (mukaan lukien User Mode -avainten päivitykset) ja pidä 48-numeroinen BitLocker-palautusavaimesi saatavilla:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Siirry UEFI Setup Modeen (kertaluonteinen BIOS-vaihe).** Ohita tämä vaihe, jos hallitset avaimia jo `sbctl`:llä User Modessa tai jos Omarchyn Root CA on jo rekisteröity. Varmuuskopioi mukautetut avaimet, jotka haluat säilyttää, käynnistä UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup` ja tyhjennä **kaikki** Secure Boot -avaimet (älä valitse _Restore Factory Keys_, Dellin _Reset All Keys_ tai _Reset BIOS Defaults_):

   | Laiteohjelmisto / Valmistaja | Mistä Setup Modeen siirrytään |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (pidä _Enforce Secure Boot_ käytössä). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Jätä _Custom Mode_ käyttöön ja vältä _Reset All Keys_ -valintaa. Dell XPS -pöytäkoneilla, joissa on erilliset GPU:t (kuten XPS 8950/8960), vaihda näyttö integroituun näyttölähtöön, jos POST-näyttö jää tyhjäksi avainten poistamisen jälkeen. |
   | **ThinkPad / Lenovo** | Käytä mallikohtaista vaihtoehtoa kohdassa _Security > Secure Boot_, joka tyhjentää **kaikki** Secure Boot -avaimet. Pelkän `PK`:n tyhjentäminen voi jättää `KEK`:n ja `db`:n muuttumattomiksi. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, pöytäkoneet)** | _Security_ tai _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (tai _Delete all Secure Boot variables_). |

5. Käynnistä takaisin Omarchyyn ja ota Secure Boot käyttöön:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Käynnistä uudelleen. Monet emolevyt ottavat Secure Bootin automaattisesti käyttöön rekisteröinnin jälkeen; jos omasi jättää sen pois päältä, avaa UEFI-asetukset ja aseta **Secure Boot** tilaan **Enabled**. Kun olet käynnistänyt takaisin Omarchyyn, varmista, että kaikki 14 tarkistusta läpäistään:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Jos kaksoiskäynnistät Windowsia, käynnistä Windows laiteohjelmiston käynnistysvalikon kautta varmistaaksesi, että se käynnistyy puhtaasti. Jos BitLocker keskeytettiin vaiheessa 3, varmista, että `Confirm-SecureBootUEFI` palauttaa arvon `True` korotetussa PowerShellissa, ja jatka BitLockeria, jotta se sinetöityy uudelleen päivitettyä Secure Boot -tietokantaa vasten:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Älä koskaan suorita komentoa `sbctl sign` Omarchyn ytimelle tai `systemd-boot`:lle — molemmat saapuvat Omarchyn valmiiksi allekirjoittamina, ja `omarchy-boot-secure` hylkää paikallisesti uudelleen allekirjoitetut kopiot.

### Secure Bootin poistaminen käytöstä

1. Jos kaksoiskäynnistät Windowsia BitLockerilla, keskeytä BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) ennen UEFI Secure Boot -asetusten muuttamista tai tehdasavainten palauttamista.
2. Käynnistä UEFI-laiteohjelmiston asetuksiin ja aseta **Secure Boot** tilaan **Disabled**.
3. Käynnistä takaisin Omarchyyn ja suorita:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` kieltäytyy toimimasta, kun laiteohjelmisto ilmoittaa edelleen Secure Bootin olevan käytössä, jotta et voi vahingossa jättää konettasi käynnistyskelvottomaksi. Kun se on poistettu käytöstä, voit halutessasi palauttaa tehdasavaimet BIOSissa ja käynnistää sitten Windowsin jatkaaksesi BitLockeria.

### Vianmääritys

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Poista lueteltu `*-dkms`-paketti ja jäljelle jäänyt hakemisto hakemistossa `/var/lib/dkms` tai vaihda valmiiksi rakennettuun allekirjoitettuun pakettiin, kuten `linux-omarchy-nvidia-open` tai `linux-omarchy-nvidia-580xx`, ja suorita sitten uudelleen `sudo omarchy-boot-secure --check`.
- **`File is immutable: .../KEK-...` tai `db-...`:** Vain `PK` tyhjennettiin. Käytä laiteohjelmiston vaihtoehtoa, joka tyhjentää **kaikki** Secure Boot -avaimet, käynnistä uudelleen ja yritä uudelleen komentoa `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` tai `Signed systemd-boot loader has an extra signature`:** Poista ilmoitettu polku seurannasta komennolla `sudo sbctl remove-file <path>`, asenna uudelleen `linux-omarchy` tai `systemd-boot-omarchy-signed`, suorita `sudo omarchy-boot-rebuild` ja yritä uudelleen.
- **`Omarchy Secure Boot is enabled` tehdasasetusten palautuksen tai vanhan tilannevedoksen palautuksen aikana:** Kytke Secure Boot pois päältä laiteohjelmistossa ja suorita ensin `sudo omarchy-boot-secure disable`.

## Allekirjoitusavaimet

Kaikkien ISO-allekirjoitusten ja Omarchy-pakettivaraston pakettien julkinen avain on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([tarkista osoitteessa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Myös paketti `omarchy/omarchy-keyring` sisältää tämän, ja sitä käytetään mahdollisten päivitysten saumattomaan käyttöönottoon.

Löydät minkä tahansa ISO-julkaisun allekirjoituksen lisäämällä sen URL-osoitteeseen `.sig`, kuten `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` tai `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
