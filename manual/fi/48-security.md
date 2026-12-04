# Tietoturva

Omarchy suhtautuu tietoturvaan äärimmäisen vakavasti. Tämä on käyttöjärjestelmä, jota voit käyttää _oikean työn_ tekemiseen _oikeassa maailmassa_. Jossa kannettavan menettäminen ei voi johtaa tietoturvahätätilanteeseen. Näin me sen hoidamme:

1. *Koko levyn salaus on aina käytössä*: Tämä on tärkein askel tietojesi fyysisen suojauksen turvaamisessa. Jos tietokoneesi katoaa tai varastetaan, tiedot on salattu kokonaan tavallisella LUKSilla (Linux Unified Key Setup).
2. *Palomuuri on oletuksena käytössä*: Kaikki saapuva liikenne on oletuksena estetty muutamaa poikkeusta lukuun ottamatta: portti 53317 [LocalSendille](https://localsend.org/); DNS-kyselyt tietokoneen omalle nimipalvelun selvittäjälle Dockerin siltaosoitteessa (172.17.0.1), jotka hyväksytään niistä yksityisistä osoitealueista, jotka Docker antaa säiliöilleen; ja monilähetys-DNS (portti 5353), jonka avulla tulostimet ja muut verkkosi laitteet löytävät toisensa ja joka myös ilmoittaa tietokoneesi nimen siellä. Näiden lisäksi palomuuri säilyttää UFW:n vakiosallinnat pingille, osoitteen saamiselle reitittimeltäsi (DHCP) ja UPnP-löytämiselle. Jopa ssh on pois päältä, kunnes otat sen käyttöön kohdasta _Setup > Security > SSHD_, mikä valtuuttaa SSH-avaimesi, poistaa salasanakirjautumiset käytöstä ja vasta sitten avaa portin 22 (nopeusrajoitettu raakaa voimaa käyttäviä hyökkäyksiä vastaan). Lukitsemme jopa Dockerin käytön [ufw-docker](https://github.com/chaifeng/ufw-docker)-asetuksilla estääksemme säiliöitäsi paljastumasta vahingossa maailmalle.
3. *Archissa on aina uusimmat päivitykset*: Arch, taustalla oleva jakelu, jolle Omarchy on rakennettu, on jatkuvasti päivittyvä jakelu. Tämä tarkoittaa, että mikä tahansa tietoturva-aukko, joka löydetään ja korjataan missä tahansa paketissa, on nopeasti asennettavissa komennolla `omarchy-update`. Näin käytät aina kaiken uusimpia ja turvallisimpia versioita.
4. *Omarchy ylläpitää omia pakettejaan ja peiliään*: Omarchy käyttää oletuksena vain paketteja Archin omista core/extra/multilib-pakettivarastoista (ARM-koneissa Arch Linux ARM:n) ja omasta Omarchy Package Repository -pakettivarastostaan. Voit asentaa ohjelmistoja suoraan AUR:sta, mutta perusasennus ei tee niin — vain muutamat valinnaiset asennukset, kuten kolmannen osapuolen selaimet, hakevat paketteja AUR:sta.
5. *Cloudflare suojaa meitä DDoS-hyökkäyksiltä*: Omarchyn jakeluinfrastruktuuri — ISO-tiedostot, Omarchy-paketit, Arch-peili — on suojattu Cloudflaren mahtavan DDoS-kilven takana ja isännöity heidän CDN:llään. Tämä tarjoaa erinomaisen saatavuuden.

## Salasanojesi vaihtaminen

Salatulla asennuksella sinulla on kaksi salasanaa: yksi, joka avaa aseman lukituksen käynnistyksessä, ja yksi, jolla kirjaudut sisään ja käytät `sudo`-komentoa. Asetusohjelma tekee niistä samat. Omarchy-valikon _Update > Password_ vaihtaa molemmat kerralla, joten ne pysyvät samoina: se kysyy nykyistä aseman salasanaa, sitten uutta, vaihtaa aseman salasanan ja asettaa sitten kirjautumissalasanasi vastaamaan sitä. Ilman aseman salausta se vaihtaa vain kirjautumissalasanasi. Jos vaihto keskeytyy, suorita _Update > Password_ uudelleen: se kysyy salasanaa, joka avaa aseman lukituksen nyt, viimeistelee vaihdon ja asettaa kirjautumissalasanasi siksi. Vaihtaaksesi toisen salatun aseman salasanan suorita terminaalissa `omarchy-drive-password`.

## Jo käyttämäsi koneen luovuttaminen eteenpäin

Jos luovutat koneesi jollekulle muulle, sinun ei tarvitse asentaa sitä uudelleen. Suorita Omarchy-valikosta _Remove > Factory Reset_, kirjoita vahvistukseksi `reset`, syötä aseman salaus salasana, jos sitä kysytään, ja käynnistä uudelleen. Se pyyhkii jokaisen käyttäjätilin ja kaiken hakemistossa `/home`, heittää pois kaikki asennuksen jälkeen tekemäsi paketit ja järjestelmämuutokset ja tyhjentää koneen identiteetin — verkkoyhteydet, isäntäavaimet ja kaiken. Takaisin käynnistyy ensimmäisen käynnistyksen asennusvelho, valmiina sen uutta omistajaa varten syöttämään oman nimensä ja salasanan, joka myös avaa aseman lukituksen, jos se on salattu.

Se toimii palauttamalla asennusohjelman ottaman perustason tilannevedoksen, joten se on käytettävissä vain koneissa, jotka on asennettu Omarchy ISO:sta. Ja ilman salausta asennetulla asemalla, kuten vanhemmat asennusohjelmat sallivat, nollaus on poistamista eikä suojattua tyhjennystä, joten jos tiedot olivat arkaluonteisia, tee sen sijaan puhdas asennus.

## Salasanaton sudo

Joskus haluat `sudo`-komennon lopettavan kysymisen, useimmiten silloin, kun tekoälyagentti tekee puolestasi pitkän pätkän järjestelmätyötä. _Setup > Security > Passwordless Sudo_ kysyy, kuinka kauan käyttö sallitaan: **15 minuuttia**, **1 tunti**, **1 päivä** tai **pysyvästi**. Punainen varoituskuvake ilmestyy muiden valikkopalkin ilmaisimien viereen, kun käyttö on aktiivinen. Napsauta sitä tai suorita komento uudelleen kytkeäksesi käytön pois. Voit myös antaa oman minuuttimääräsi (1–1440) komennolla `omarchy-sudo-passwordless 30` tai käyttää komentoa `omarchy-sudo-passwordless permanent`.

Aikaperusteinen käyttö vanhenee automaattisesti, myös heti keskeytyksestä jatkamisen jälkeen, jos määräaika ylittyi keskeytyksen aikana. Tietokoneen uudelleenkäynnistys päättää sen ennenaikaisesti. Pysyvä käyttö säilyy uudelleenkäynnistysten yli ja pysyy käytössä, kunnes poistat sen käytöstä.

Omarchyn asetuspaketin päivittäminen tai poistaminen päättää minkä tahansa tilapäisen käyttöoikeuden ennen kuin sen vanhenemistuki muuttuu. Jos komento ilmoittaa valtuutus- tai siivousvirheestä, korjaa se ennen kuin yrität ottaa käyttöön toista käyttöoikeutta; virhe ei tarkoita, että salasanaton käyttö olisi pois käytöstä.

Ole tästä selvillä: kun se on päällä, mikä tahansa käyttäjänäsi suoritettava ohjelma voi tehdä mitä tahansa pääkäyttäjänä ilman kysymistä. Se on koko idea, ja se on myös koko riski.

## Salasanaton kirjautuminen

Joissakin koneissa on käynnistyttävä ilman, että kukaan on paikalla kirjoittamassa levyn salasanaa: etäkone, kotipalvelin tai kone, jonka olet luovuttanut agentille. _Setup > Security > Passwordless Login_ laittaa käynnistyskuvaan avaimen, joka avaa levyn lukituksen, joten kone käynnistyy suoraan työpöydällesi **seuraavan käynnistyksen**, **seuraavat 3 käynnistystä** tai **aina**. Myös unesta herääminen lakkaa kysymästä salasanaasi. Suorita se uudelleen kytkeäksesi sen pois, mikä poistaa avaimen levyltä.

Kun se on päällä, salaus ei enää suojaa konetta siltä, joka sen vie: avain kulkee sen mukana. Ota se käyttöön vain niin pitkäksi aikaa kuin tarvitset sitä.

## Secure Boot

Secure Boot saa tietokoneesi tarkistamaan, että käynnistyslataaja ja ydin on allekirjoitettu, ennen kuin se käynnistää ne. Jotkin pelit tarvitsevat sitä, kuten [Fortnite](26-gaming.md#fortnite). Se toimii useimmissa Intel- ja AMD-PC:issä. Macit, Steam Deck ja HP ZBook Ultra G3a 16 on jätetty pois. ZBook tarvitsee unen kiertotavan, joka on ristiriidassa Secure Bootin kanssa.

### Ennen kuin aloitat

- Jos käytät myös Windowsia BitLockerin kanssa, [keskeytä BitLocker](#windows-and-bitlocker) ennen kuin muutat mitään UEFI-asetuksissasi.
- Suorita `omarchy update` ja käynnistä uudelleen, jos se pyytää niin.
- Ota UEFI-asetuksissasi käyttöön **TPM 2.0** (usein nimeltään Intel PTT tai AMD fTPM) ja **IOMMU** (Intel VT-d tai AMD-Vi).
- UEFI-asetustesi on annettava sinun tyhjentää Secure Boot -avaimet. Jotkin kannettavat, kuten monet Razer Bladet, eivät anna, eivätkä voi vielä käyttää Secure Bootia.
- Suorita `omarchy-boot-backend`. Jos se sanoo `limine`, käytä alla olevien vaiheiden sijaan Omarchy-valikon kohtaa _Setup > Security > Secure Boot_ (`Super + Space`). Se siirtää tietokoneesi ensin systemd-bootiin, käynnistyslataajaan, jota Secure Boot tarvitsee, mikä vaatii kaksi uudelleenkäynnistystä eikä sitä voi peruuttaa, ja opastaa sitten sinut Secure Bootin käyttöönotossa. Siirto poistaa vanhemmat tilannevedoksesi, ja Windows saattaa pudota pois käynnistysvalikosta, joten varmista ennen aloittamista, että tietokoneesi oma käynnistysvalikko voi käynnistää Windowsin. Jos kyseistä valikkokohtaa ei ole siellä, Secure Boot ei ole käytettävissä tässä asennuksessa.
- Lepotila ei toimi Secure Bootin ollessa päällä, eikä joitakin vanhempia tilannevedoksia voi palauttaa.

### Ota Secure Boot käyttöön

1. Tarkista, onko tietokoneesi valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jos se ei tulosta mitään, olet valmis. Jos se ilmoittaa ongelmasta, korjaa se (katso [Vianmääritys](#troubleshooting)) ja suorita tarkistus uudelleen.

2. Jos olet jo ottanut Omarchy Secure Bootin käyttöön ja säilyttänyt sen avaimet tai hallitset avaimiasi `sbctl`-työkalulla, siirry vaiheeseen 3. Jos käytät muita mukautettuja Secure Boot -avaimia, pysähdy tähän ja tarkista asia siltä, joka hallitsee niitä avaimia. Niiden tyhjentäminen voi estää toista käyttöjärjestelmää käynnistymästä. Muussa tapauksessa käynnistä UEFI-asetuksiisi komennolla `systemctl reboot --firmware-setup`, tyhjennä kaikki Secure Boot -avaimet alla olevan taulukon mukaisesti, tallenna sitten ja poistu.

3. Takaisin Omarchyssa ota Secure Boot käyttöön ja käynnistä uudelleen:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Useimmat tietokoneet kytkevät Secure Bootin päälle itsestään tämän jälkeen. Jos sinun koneesi ei tee niin, kytke se päälle UEFI-asetuksissasi. ASUS-emolevyillä aseta myös **OS Type** asetukseksi **Windows UEFI Mode**.

5. Tarkista, että se toimii. Jokaisen rivin pitäisi sanoa `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jos keskeytit BitLockerin, käynnistä Windows ja [ota se takaisin käyttöön](#windows-and-bitlocker).

### Secure Boot -avainten tyhjentäminen

Valitse vaihtoehto, joka tyhjentää **kaikki** avaimet. Älä valitse **Restore Factory Keys**, **Reset All Keys** tai **Reset BIOS Defaults**. Valikoiden nimet vaihtelevat mallien välillä, joten tarkista tietokoneesi käyttöopas, jos et löydä sitä.

| Merkki | Mistä se löytyy |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ota käyttöön **Custom Mode**, sitten **Delete All Keys**. Jätä Custom Mode päälle. Jos näyttö pysyy mustana käynnistyksessä tämän jälkeen pöytäkoneella, jossa on näytönohjain, kytke näyttö sen sijaan emolevyyn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Joissakin malleissa **Reset to Setup Mode** ei tyhjennä niitä kaikkia. |
| **ASUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** asetukseksi **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: aseta **Secure Boot Mode** asetukseksi **Custom**, kytke pois **Provision Factory Default Keys**, sitten _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** asetukseksi **Custom**, sitten _Key Management > Reset to Setup Mode_. Vastaa ei, jos se tarjoaa vaihtoehtoa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: aseta **Secure Boot Mode** asetukseksi **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, vahvista sitten uudelleenkäynnistyksen yhteydessä. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jätä **Enforce Secure Boot** päälle. |

### Windows ja BitLocker

Jos käytät myös Windowsia BitLockerin kanssa, tallenna 48-numeroinen palautusavaimesi jonnekin muualle kuin tähän tietokoneeseen. Ennen kuin muutat mitään UEFI-asetuksia, avaa terminaali järjestelmänvalvojana Windowsissa ja suorita:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kun olet valmis ottamaan BitLockerin takaisin käyttöön, käynnistä Windows tietokoneesi omasta käynnistysvalikosta ja suorita tämä järjestelmänvalvojan terminaalissa.

```powershell
manage-bde -protectors -enable C:
```

### Kytke Secure Boot pois päältä

1. Jos käytät Windowsia BitLockerin kanssa, [keskeytä se](#windows-and-bitlocker) ensin.
2. Käynnistä UEFI-asetuksiisi komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** asetukseksi **Disabled**.
3. Takaisin Omarchyssa suorita:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jos keskeytit BitLockerin, käynnistä Windows ja [ota se takaisin käyttöön](#windows-and-bitlocker).

### Vianmääritys

| Ongelma | Korjaus |
|---|---|
| Tarkistus mainitsee DKMS-moduulit | Secure Boot ei voi ladata ajureita, jotka tietokoneesi on rakentanut itse. Poista sen nimeämä `-dkms`-paketti ja sen jäljelle jäänyt kansio hakemistossa `/var/lib/dkms`, tai korvaa se Omarchyn allekirjoitetulla versiolla, kuten `linux-omarchy-nvidia-open` paketille `nvidia-open-dkms`. Xbox-ohjaimille suorita `omarchy install gaming xbox-controllers`. Allekirjoitetut ajurit vaativat, että `linux-omarchy` on ainoa ytimesi eikä sitä pidätetä päivityksistä. |
| TPM 2.0 puuttuu | Ota käyttöön **TPM 2.0** (Intel PTT tai AMD fTPM) UEFI-asetuksissasi. Jos PCR-pankkiasetus on olemassa, valitse **SHA-256**. |
| IOMMU ei ole käytettävissä | Ota käyttöön **Intel VT-d** tai **AMD-Vi** UEFI-asetuksissasi. |
| `iommu.passthrough=0 missing or overridden` | Suorita `sudo omarchy-boot-rebuild` ja käynnistä uudelleen. |
| `immutable`-avainvirhe käyttöönoton aikana | Laiteohjelmistosi on saattanut tyhjentää vain yhden avaimen. Jos otat käyttöön uusia avaimia, käytä vaihtoehtoa, joka tyhjentää **kaikki** Secure Boot -avaimet. |
| `SecureBoot=0` uudelleenkäynnistyksen jälkeen | Kytke **Secure Boot** päälle UEFI-asetuksissasi. ASUS-emolevyillä aseta myös **OS Type** asetukseksi **Windows UEFI Mode**. |
| `extra signature` -virhe | Toinen työkalu, kuten `sbctl sign`, on allekirjoittanut Omarchyn käynnistystiedostot uudelleen. Suorita `sudo omarchy boot secure status` ja käytä komentoa `sudo sbctl remove-file <path>` jokaiselle `sbctl tracking` -rivillä luetellulle polulle. Jos virhe nimeää ytimen, asenna se uudelleen komennolla `sudo pacman -S linux-omarchy`. Jos se nimeää lataajan, suorita `sudo pacman -S systemd-boot-omarchy-signed`. Suorita sitten `sudo omarchy-boot-rebuild`. Älä käytä `sbctl sign` -komentoa Omarchyn tiedostoihin. |
| Tehdasasetusten palautus tai tilannevedoksen palautus kieltäytyy käynnistymästä | [Kytke Secure Boot pois päältä](#turn-off-secure-boot) ensin. |

## Allekirjoitusavaimet

Kaikkien ISO-allekirjoitusten ja Omarchyn pakettivarastopaketin julkinen avain on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([tarkista openpgp.orgissa](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketti `omarchy/omarchy-keyring` sisältää myös tämän, ja sitä käytetään mahdollisten päivitysten saumattomaan käyttöönottoon.

Löydät minkä tahansa ISO-julkaisun allekirjoituksen lisäämällä sen URL-osoitteeseen `.sig`, kuten `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` tai `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
