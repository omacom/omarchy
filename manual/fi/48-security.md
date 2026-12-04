# Tietoturva

Omarchy ottaa tietoturvan äärimmäisen vakavasti. Tämän on tarkoitus olla käyttöjärjestelmä, jota voit käyttää _Oikeaan Työhön_ _Oikeassa Maailmassa_. Jossa kannettavan menettäminen ei voi johtaa tietoturvahätätilanteeseen. Tässä siis, mitä teemme:

1. *Koko levyn salaus on aina päällä*: Tämä on tärkein askel tietojesi fyysisen suojauksen turvaamisessa. Jos tietokoneesi katoaa tai varastetaan, tiedot on salattu kokonaan tavallisella LUKSilla (Linux Unified Key Setup).
2. *Palomuuri on oletuksena käytössä*: Kaikki saapuva liikenne estetään oletuksena, muutamaa poikkeusta lukuun ottamatta: portti 53317 [LocalSendille](https://localsend.org/); DNS-kyselyt tietokoneen omalle nimipalvelimelle Docker-sillan osoitteessa (172.17.0.1), jotka hyväksytään niiltä yksityisiltä osoitealueilta, jotka Docker antaa säiliöilleen; ja monilähetys-DNS (portti 5353), jonka avulla tulostimet ja muut verkkosi laitteet löytävät toisensa ja joka myös ilmoittaa tietokoneesi nimen verkossa. Niiden lisäksi palomuuri säilyttää UFW:n tavalliset sallitut käytöt pingille, osoitteen saamiselle reitittimeltäsi (DHCP) ja UPnP-etsinnälle. Jopa ssh on pois päältä, kunnes otat sen käyttöön kohdassa _Setup > Security > SSHD_, mikä valtuuttaa SSH-avaimesi, poistaa salasanakirjautumiset käytöstä ja vasta sitten avaa portin 22 (nopeusrajoitettu raa'an voiman hyökkäyksiä vastaan). Lukitsemme jopa Dockerin käytön [ufw-docker](https://github.com/chaifeng/ufw-docker)-kokoonpanolla estääksemme säiliöitäsi paljastumasta vahingossa maailmalle.
3. *Archissa on aina uusimmat päivitykset*: Arch, taustalla oleva jakelu, jonka päälle Omarchy on rakennettu, on jatkuvasti päivittyvä jakelu. Tämä tarkoittaa, että mikä tahansa tietoturvahaavoittuvuus, joka löydetään ja korjataan missä tahansa paketissa, on nopeasti asennettavissa komennolla `omarchy-update`. Siten käytät aina kaiken uusimpia ja turvallisimpia versioita.
4. *Omarchy ylläpitää omia pakettejaan ja peiliään*: Omarchy luottaa oletuksena vain paketteihin Archin omista core/extra/multilib-pakettivarastoista (ARM-koneilla Arch Linux ARM:n pakettivarastoista) ja omasta Omarchy Package Repository -pakettivarastostaan. Voit asentaa ohjelmistoja suoraan AUR:sta, mutta perusasennus ei sitä tee — vain muutama valinnainen asennus, kuten kolmannen osapuolen selaimet, hakee AUR:sta.
5. *Cloudflare suojaa meitä DDoS-hyökkäyksiltä*: Omarchyn jakeluinfrastruktuuri — ISO:t, Omarchy-paketit, Arch-peili — on suojattu Cloudflaren mahtavan DDoS-kilven takana ja isännöity heidän CDN:ässään. Tämä tarjoaa erinomaisen saatavuuden.

## Salasanojesi vaihtaminen

Sinulla on salatussa asennuksessa kaksi salasanaa: se, joka avaa aseman lukituksen käynnistyksessä, ja se, jolla kirjaudut sisään ja käytät `sudo`a. Asennus tekee niistä samat. Omarchy-valikon _Update > Password_ vaihtaa molemmat kerralla, joten ne pysyvät samoina: se kysyy nykyisen aseman salasanan, sitten uuden, vaihtaa aseman salasanan ja asettaa sitten kirjautumissalasanasi vastaamaan sitä. Ilman aseman salausta se vaihtaa vain kirjautumissalasanasi. Jos vaihto keskeytyy, suorita _Update > Password_ uudelleen: se kysyy salasanaa, joka avaa aseman lukituksen nyt, viimeistelee vaihdon ja asettaa kirjautumissalasanaksesi sen. Vaihtaaksesi toisen salatun aseman salasanan suorita terminaalissa `omarchy-drive-password`.

## Jo käyttämäsi koneen luovuttaminen eteenpäin

Jos luovutat koneesi jollekulle muulle, sinun ei tarvitse asentaa sitä uudelleen. Suorita Omarchy-valikossa _Remove > Factory Reset_, kirjoita vahvistukseksi `reset`, syötä tarvittaessa aseman salaussalasana ja käynnistä uudelleen. Se pyyhkii jokaisen käyttäjätilin ja kaiken `/home`ssa, heittää pois kaikki asennuksen jälkeen tekemäsi paketit ja järjestelmämuutokset ja tyhjentää koneen identiteetin — verkkoyhteydet, isäntäavaimet ja kaiken. Takaisin käynnistyy ensimmäisen käynnistyksen ohjattu asennus, valmiina uuden omistajansa syöttämään oman nimensä ja salasanan, joka myös avaa aseman lukituksen, jos se on salattu.

Se toimii palauttamalla asennusohjelman ottaman perustilan tilannevedoksen, joten se on käytettävissä vain Omarchy ISO:lta asennetuilla koneilla. Ja ilman salausta asennetulla asemalla, kuten vanhemmat asennusohjelmat sallivat, nollaus on poistamista eikä suojattua tyhjennystä, joten jos tiedot olivat arkaluonteisia, tee sen sijaan puhdas asennus.

## Salasanaton sudo

Joskus haluat `sudo`n lopettavan kysymisen, useimmiten silloin, kun tekoälyagentti tekee puolestasi pitkän rupeaman järjestelmätöitä. _Setup > Security > Passwordless Sudo_ kysyy, kuinka kauan käyttö sallitaan: **15 minuuttia**, **1 tunti**, **1 päivä** tai **Pysyvästi**. Punainen varoituskuvake näkyy muiden valikkopalkin ilmaisimien vieressä, kun käyttö on aktiivinen. Napsauta sitä tai suorita komento uudelleen kytkeäksesi käytön pois. Voit myös antaa oman minuuttimääräsi (1–1440) komennolla `omarchy-sudo-passwordless 30` tai käyttää komentoa `omarchy-sudo-passwordless permanent`.

Ajoitettu käyttö vanhenee automaattisesti, myös heti sen jälkeen, kun laite palautuu keskeytystilasta, joka ylitti määräajan. Tietokoneen uudelleenkäynnistäminen lopettaa sen ennenaikaisesti. Pysyvä käyttö säilyy uudelleenkäynnistysten yli ja pysyy käytössä, kunnes poistat sen käytöstä.

Omarchyn asetuspaketin päivittäminen tai poistaminen lopettaa jokaisen tilapäisen käyttöoikeuden ennen kuin sen vanhenemistuki muuttuu. Jos komento ilmoittaa valtuutus- tai siivousvirheestä, korjaa se ennen kuin yrität ottaa käyttöön toista käyttöoikeutta; virhe ei tarkoita, että salasanaton käyttö ei olisi aktiivinen.

Ole tämän kanssa silmät auki: kun se on päällä, mikä tahansa käyttäjänäsi suoritettava voi tehdä mitä tahansa pääkäyttäjänä kysymättä. Se on koko tarkoitus, ja se on myös koko riski.

## Salasanaton kirjautuminen

Jotkin koneet on käynnistettävä ilman, että kukaan on paikalla kirjoittamassa levyn salasanaa: etäkone, kotipalvelin tai kone, jonka olet luovuttanut agentille. _Setup > Security > Passwordless Login_ asettaa käynnistyslevykuvaan avaimen, joka avaa levyn lukituksen, joten kone käynnistyy suoraan työpöydällesi: **Seuraava käynnistys**, **Seuraavat 3 käynnistystä** tai **Aina**. Unesta herääminenkin lakkaa kysymästä salasanaasi. Suorita se uudelleen kytkeäksesi sen pois, mikä poistaa avaimen levyltä.

Kun se on päällä, salaus ei enää suojaa konetta siltä, joka sen vie: avain kulkee sen mukana. Ota se käyttöön vain niin pitkäksi aikaa kuin tarvitset sitä.

## Secure Boot

Secure Boot saa tietokoneesi tarkistamaan, että käynnistyslataaja ja ydin on allekirjoitettu, ennen kuin se käynnistää ne. Jotkin pelit tarvitsevat sitä, kuten [Fortnite](26-gaming.md#fortnite). Se toimii useimmissa Intel- ja AMD-PC:issä. Macit, Steam Deck ja HP ZBook Ultra G3a 16 on jätetty pois. ZBook tarvitsee unen kiertotavan, joka on ristiriidassa Secure Bootin kanssa.

### Ennen kuin aloitat

- Jos käytät myös Windowsia BitLockerin kanssa, [keskeytä BitLocker](#windows-and-bitlocker) ennen kuin muutat mitään UEFI-asetuksissasi.
- Suorita `omarchy update` ja käynnistä uudelleen, jos se pyytää sinua tekemään niin.
- Kytke UEFI-asetuksissasi päälle **TPM 2.0** (usein nimeltään Intel PTT tai AMD fTPM) ja **IOMMU** (Intel VT-d tai AMD-Vi).
- Suorita `omarchy-boot-backend`. Jos se sanoo `limine`, vaihda ensin systemd-bootiin Omarchy-valikon kohdassa _Update > Secure Bootloader_ (`Super + Space`) ja käynnistä kahdesti uudelleen pyydettäessä. Vaihtaminen poistaa vanhemmat tilannevedoksesi, ja Windows saattaa pudota pois käynnistysvalikosta (voit silti käynnistää sen tietokoneesi omasta käynnistysvalikosta). Jos kyseistä valikon kohtaa ei ole siellä, Secure Boot ei ole käytettävissä tässä asennuksessa.
- UEFI-asetustesi on annettava sinun tyhjentää Secure Boot -avaimet. Jotkin kannettavat, kuten monet Razer Bladet, eivät anna, eivätkä voi vielä käyttää Secure Bootia.
- Lepotila ei toimi, kun Secure Boot on päällä, eikä joitakin vanhempia tilannevedoksia voi palauttaa.

### Ota Secure Boot käyttöön

1. Tarkista, onko tietokoneesi valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jos se ei tulosta mitään, olet valmis. Jos se ilmoittaa ongelmasta, korjaa se (katso [Vianmääritys](#troubleshooting)) ja suorita tarkistus uudelleen.

2. Jos olet jo ottanut käyttöön Omarchy Secure Bootin ja säilyttänyt sen avaimet tai hallitset avaimiasi `sbctl`llä, siirry vaiheeseen 3. Jos luotat muihin mukautettuihin Secure Boot -avaimiin, pysähdy tähän ja tarkista asia siltä, joka hallitsee noita avaimia. Niiden tyhjentäminen voi estää toista käyttöjärjestelmää käynnistymästä. Muussa tapauksessa käynnistä uudelleen UEFI-asetuksiisi komennolla `systemctl reboot --firmware-setup`, tyhjennä kaikki Secure Boot -avaimet alla olevan taulukon mukaisesti, tallenna sitten ja poistu.

3. Takaisin Omarchyssa ota Secure Boot käyttöön ja käynnistä uudelleen:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Useimmat tietokoneet kytkevät Secure Bootin päälle itsestään tämän jälkeen. Jos omasi ei tee niin, kytke se päälle UEFI-asetuksissasi. ASUS-emolevyillä aseta myös **OS Type** -asetukseksi **Windows UEFI Mode**.

5. Tarkista, että se toimii. Jokaisen rivin pitäisi sanoa `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jos keskeytit BitLockerin, käynnistä Windows ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Secure Boot -avainten tyhjentäminen

Valitse vaihtoehto, joka tyhjentää **kaikki** avaimet. Älä valitse **Restore Factory Keys**, **Reset All Keys** tai **Reset BIOS Defaults**. Valikoiden nimet vaihtelevat mallien välillä, joten tarkista tietokoneesi käyttöopas, jos et löydä sitä.

| Merkki | Mistä se löytyy |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ota käyttöön **Custom Mode**, sitten **Delete All Keys**. Jätä Custom Mode päälle. Jos näyttö pysyy mustana käynnistyksessä tämän jälkeen pöytäkoneella, jossa on näytönohjain, kytke näyttö sen sijaan emolevyyn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Joissakin malleissa **Reset to Setup Mode** ei tyhjennä niitä kaikkia. |
| **ASUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** -asetukseksi **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: aseta **Secure Boot Mode** -asetukseksi **Custom**, kytke pois **Provision Factory Default Keys**, sitten _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** -asetukseksi **Custom**, sitten _Key Management > Reset to Setup Mode_. Vastaa ei, jos se tarjoaa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: aseta **Secure Boot Mode** -asetukseksi **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, vahvista sitten uudelleenkäynnistyksen yhteydessä. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jätä **Enforce Secure Boot** päälle. |

### Windows ja BitLocker

Jos käytät myös Windowsia BitLockerin kanssa, tallenna 48-numeroinen palautusavaimesi jonnekin muualle kuin tähän tietokoneeseen. Ennen kuin muutat mitään UEFI-asetuksia, avaa terminaali järjestelmänvalvojana Windowsissa ja suorita:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kun olet valmis kytkemään BitLockerin takaisin päälle, käynnistä Windows tietokoneesi omasta käynnistysvalikosta ja suorita tämä järjestelmänvalvojan terminaalissa.

```powershell
manage-bde -protectors -enable C:
```

### Kytke Secure Boot pois päältä

1. Jos käytät Windowsia BitLockerin kanssa, [keskeytä se](#windows-and-bitlocker) ensin.
2. Käynnistä uudelleen UEFI-asetuksiisi komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** -asetukseksi **Disabled**.
3. Takaisin Omarchyssa suorita:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jos keskeytit BitLockerin, käynnistä Windows ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Vianmääritys

| Ongelma | Korjaus |
|---|---|
| Tarkistus mainitsee DKMS-moduulit | Secure Boot ei voi ladata ajureita, jotka tietokoneesi rakensi itse. Poista sen nimeämä `-dkms`-paketti ja sen jäljelle jäänyt kansio kohteessa `/var/lib/dkms` tai korvaa se Omarchyn allekirjoitetulla versiolla, kuten `linux-omarchy-nvidia-open` paketille `nvidia-open-dkms`. Xbox-ohjaimille suorita `omarchy install gaming xbox-controllers`. Allekirjoitetut ajurit edellyttävät, että `linux-omarchy` on ainoa ytimesi eikä sitä pidätetä päivityksistä. |
| TPM 2.0 puuttuu | Kytke päälle **TPM 2.0** (Intel PTT tai AMD fTPM) UEFI-asetuksissasi. Jos siellä on PCR-pankkiasetus, valitse **SHA-256**. |
| IOMMU ei ole käytettävissä | Kytke päälle **Intel VT-d** tai **AMD-Vi** UEFI-asetuksissasi. |
| `iommu.passthrough=0 missing or overridden` | Suorita `sudo omarchy-boot-rebuild` ja käynnistä uudelleen. |
| `immutable`-avainvirhe käyttöönoton aikana | Laiteohjelmistosi on saattanut tyhjentää vain yhden avaimen. Jos otat käyttöön uusilla avaimilla, käytä vaihtoehtoa, joka tyhjentää **kaikki** Secure Boot -avaimet. |
| `SecureBoot=0` uudelleenkäynnistyksen jälkeen | Kytke **Secure Boot** päälle UEFI-asetuksissasi. ASUS-emolevyillä aseta myös **OS Type** -asetukseksi **Windows UEFI Mode**. |
| `extra signature` -virhe | Toinen työkalu, kuten `sbctl sign`, on allekirjoittanut uudelleen Omarchyn käynnistystiedostot. Suorita `sudo omarchy boot secure status` ja käytä komentoa `sudo sbctl remove-file <path>` jokaiselle `sbctl tracking` -rivillä luetellulle polulle. Jos virhe nimeää ytimen, asenna se uudelleen komennolla `sudo pacman -S linux-omarchy`. Jos se nimeää lataajan, suorita `sudo pacman -S systemd-boot-omarchy-signed`. Suorita sitten `sudo omarchy-boot-rebuild`. Älä käytä `sbctl sign` -komentoa Omarchyn tiedostoihin. |
| Tehdasnollaus tai tilannevedoksen palautus kieltäytyy käynnistymästä | [Kytke Secure Boot pois päältä](#turn-off-secure-boot) ensin. |

## Allekirjoitusavaimet

Kaikkien ISO-allekirjoitusten ja Omarchyn pakettivarastopakettien julkinen avain on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([tarkista openpgp.orgissa](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketti `omarchy/omarchy-keyring` sisältää tämän myös, ja sitä käytetään mahdollisten päivitysten saumattomaan käyttöönottoon.

Löydät minkä tahansa ISO-julkaisun allekirjoituksen lisäämällä sen URL-osoitteeseen `.sig`, kuten `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` tai `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
