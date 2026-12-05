# Tietoturva

Omarchy suhtautuu tietoturvaan äärimmäisen vakavasti. Tämän on tarkoitus olla käyttöjärjestelmä, jolla voit tehdä _oikeaa työtä_ _oikeassa maailmassa_. Jossa kannettavan katoaminen ei voi johtaa tietoturvahätätilanteeseen. Tässä on siis se, mitä me teemme:

1. *Koko levyn salaus on aina päällä*: Tämä on tärkein askel tietojesi fyysisen suojauksen turvaamisessa. Jos tietokoneesi katoaa tai se varastetaan, tiedot on täysin salattu tavallisella LUKS (Linux Unified Key Setup) -menetelmällä.
2. *Palomuuri on oletuksena käytössä*: Kaikki saapuva liikenne on oletuksena estetty, muutamia poikkeuksia lukuun ottamatta: portti 53317 [LocalSendille](https://localsend.org/); DNS-kyselyt tietokoneen omalle nimipalvelun selvittäjälle Dockerin siltaosoitteessa (172.17.0.1), jotka hyväksytään niistä yksityisistä osoitealueista, joita Docker antaa säiliöilleen; sekä monilähetys-DNS (portti 5353), joka antaa tulostinten ja muiden verkkosi laitteiden löytää toisensa ja myös ilmoittaa tietokoneesi nimen siellä. Näiden päälle palomuuri säilyttää UFW:n tavalliset sallivuudet pingille, osoitteen saamiselle reitittimeltäsi (DHCP) ja UPnP-löytämiselle. Jopa ssh on pois päältä, kunnes otat sen käyttöön kohdassa _Setup > Security > SSHD_, mikä valtuuttaa SSH-avaimesi, poistaa salasanakirjautumiset käytöstä ja vasta sitten avaa portin 22 (nopeusrajoitettu raa'an voiman hyökkäyksiä vastaan). Lukitsemme jopa Dockerin käytön [ufw-docker](https://github.com/chaifeng/ufw-docker) -asetuksilla estääksemme säiliöitäsi paljastumasta vahingossa maailmalle.
3. *Archissa on aina uusimmat päivitykset*: Arch, taustalla oleva jakelu, jolle Omarchy on rakennettu, on jatkuvasti päivittyvä jakelu. Tämä tarkoittaa, että mikä tahansa tietoturva-aukko, joka löydetään ja korjataan missä tahansa paketissa, on nopeasti asennettavissa komennolla `omarchy-update`. Siten käytät aina kaiken uusimpia ja turvallisimpia versioita.
4. *Omarchy ylläpitää omia pakettejaan ja peiliään*: Omarchy nojaa oletuksena vain paketteihin Archin omista core/extra/multilib-pakettivarastoista (ARM-koneilla Arch Linux ARM:n pakettivarastoista) ja omasta Omarchy Package Repositorystaan. Voit asentaa ohjelmistoja suoraan AUR:sta, mutta perusasennus ei tee niin — vain muutama valinnainen asennus, kuten kolmannen osapuolen selaimet, hakee AUR:sta.
5. *Cloudflare suojaa meitä DDoS:lta*: Omarchyn jakeluinfrastruktuuri — ISO-tiedostot, Omarchy-paketit, Arch-peili — on suojattu Cloudflaren mahtavan DDoS-kilven takana ja isännöity heidän CDN:ssään. Tämä tarjoaa erinomaisen saatavuuden.

## Salasanojesi vaihtaminen

Salatussa asennuksessa sinulla on kaksi salasanaa: se, joka avaa aseman lukituksen käynnistettäessä, ja se, jolla kirjaudut sisään ja käytät `sudo`a. Asennus tekee niistä samat. Omarchy-valikon _Update > Password_ vaihtaa molemmat kerralla, joten ne pysyvät samoina: se kysyy nykyistä aseman salasanaa, sitten uutta, vaihtaa aseman salasanan ja asettaa sitten kirjautumissalasanasi vastaamaan sitä. Ilman aseman salausta se vaihtaa vain kirjautumissalasanasi. Jos vaihto keskeytyy, aja _Update > Password_ uudelleen: se kysyy salasanaa, joka avaa aseman nyt, viimeistelee vaihdon ja asettaa kirjautumissalasanasi siksi. Vaihtaaksesi toisen salatun aseman salasanan, aja terminaalissa `omarchy-drive-password`.

## Jo käyttämäsi koneen luovuttaminen eteenpäin

Jos luovutat koneesi jollekulle muulle, sinun ei tarvitse asentaa sitä uudelleen. Aja Omarchy-valikossa _Remove > Factory Reset_, kirjoita vahvistukseksi `reset`, syötä aseman salausalasana, jos sitä kysytään, ja käynnistä uudelleen. Se pyyhkii jokaisen käyttäjätilin ja kaiken kohteessa `/home`, heittää pois kaikki paketit ja järjestelmämuutokset, jotka teit asennuksen jälkeen, ja tyhjentää koneen identiteetin — verkkoyhteydet, isäntäavaimet ja kaiken. Käynnistyvä järjestelmä on ensimmäisen käynnistyksen ohjattu asennustoiminto, valmiina uuden omistajan syöttämään oman nimensä ja salasanan, joka myös avaa aseman lukituksen, jos se on salattu.

Se toimii palauttamalla perusvedoksen, jonka asennusohjelma ottaa, joten se on saatavilla vain koneilla, jotka on asennettu Omarchyn ISO-tiedostosta. Ja asemalla, joka on asennettu ilman salausta, kuten vanhemmat asennusohjelmat sallivat, nollaus on poistamista eikä turvallista tyhjennystä, joten jos tiedot olivat arkaluonteisia, tee sen sijaan uusi asennus. Jos otit Secure Bootin käyttöön, [poista se käytöstä](#turn-off-secure-boot) ennen nollausta. Kone, joka siirrettiin systemd-bootiin Secure Bootia varten, palaa alkuperäiseen käynnistyslataajaansa, joten sen seuraava omistaja ottaa Secure Bootin käyttöön alusta alkaen.

## Salasanaton sudo

Joskus haluat `sudo`n lopettavan kysymisen, useimmiten silloin, kun tekoälyagentti tekee puolestasi pitkän rupeaman järjestelmätyötä. _Setup > Security > Passwordless Sudo_ kysyy, kuinka kauan pääsy sallitaan: **15 minuuttia**, **1 Hour**, **1 Day** tai **Permanently**. Punainen varoituskuvake näkyy muiden valikkopalkin ilmaisinten vieressä, kun pääsy on aktiivinen. Napsauta sitä tai aja komento uudelleen kytkeäksesi pääsyn pois päältä. Voit myös antaa oman minuuttimääräsi (1–1440) komennolla `omarchy-sudo-passwordless 30` tai käyttää komentoa `omarchy-sudo-passwordless permanent`.

Ajastettu pääsy vanhenee automaattisesti, myös heti keskeytyksestä jatkamisen jälkeen, jos määräaika ylittyi sen aikana. Tietokoneen uudelleenkäynnistys lopettaa sen aikaisin. Pysyvä pääsy säilyy uudelleenkäynnistysten yli ja pysyy käytössä, kunnes poistat sen käytöstä.

Omarchyn asetuspaketin päivittäminen tai poistaminen lopettaa minkä tahansa väliaikaisen myönnön ennen sen vanhenemistuen muuttumista. Jos komento ilmoittaa valtuutus- tai siivousvirheestä, korjaa se ennen kuin yrität ottaa käyttöön toista myöntöä; virhe ei tarkoita, että salasanaton pääsy olisi pois käytöstä.

Ole tämän suhteen selväsilmäinen: kun se on päällä, mikä tahansa käyttäjänäsi ajettava voi tehdä mitä tahansa pääkäyttäjänä ilman kysymistä. Se on koko idea, ja se on myös koko riski.

## Salasanaton kirjautuminen

Joidenkin koneiden on käynnistyttävä ilman, että kukaan on paikalla kirjoittamassa levyn salasanaa: etäkone, kotipalvelin tai kone, jonka olet luovuttanut agentille. _Setup > Security > Passwordless Login_ sijoittaa levyn lukituksen avaavan avaimen käynnistyskuvaan, joten kone käynnistyy suoraan työpöydällesi valinnoilla **Next boot**, **Next 3 boots** tai **Always**. Unesta herääminenkin lakkaa kysymästä salasanaasi. Aja se uudelleen kytkeäksesi sen pois päältä, mikä poistaa avaimen levyltä.

Kun se on päällä, salaus ei enää suojaa konetta sitä vastaan, joka sen vie: avain kulkee sen mukana. Pidä sitä päällä vain niin kauan kuin tarvitset sitä.

## Secure Boot

Secure Boot saa tietokoneesi tarkistamaan, että käynnistyslataaja ja ydin on allekirjoitettu, ennen kuin se käynnistää ne. Jotkin pelit tarvitsevat sitä, kuten [Fortnite](26-gaming.md#fortnite). Se toimii useimmissa Intel- ja AMD-PC-tietokoneissa. Se ei ole saatavilla ARM-koneilla (RTX Spark -kannettavat, DGX Spark, Snapdragon-kannettavat, Raspberry Pi), Maceilla, Steam Deckillä tai HP ZBook Ultra G3a 16:lla. ZBook tarvitsee unen kiertoratkaisun, joka on ristiriidassa Secure Bootin kanssa.

### Ennen kuin aloitat

- Jos käytät myös Windowsia BitLockerin kanssa, [keskeytä BitLocker](#windows-and-bitlocker) ennen kuin muutat mitään UEFI-asetuksissasi.
- Aja `omarchy update` ja käynnistä uudelleen, jos se pyytää sinua tekemään niin.
- Kytke UEFI-asetuksissasi päälle **TPM 2.0** (usein nimeltään Intel PTT tai AMD fTPM) ja **IOMMU** (Intel VT-d tai AMD-Vi).
- UEFI-asetustesi on annettava sinun tyhjentää Secure Boot -avaimet. Jotkin kannettavat, kuten monet Razer Bladet, eivät anna, eivätkä ne voi vielä käyttää Secure Bootia.
- Helpoin tapa on Omarchy-valikon _Setup > Security > Secure Boot_ (`Super + Space`), joka opastaa sinut kaiken alla olevan läpi ja avautuu uudelleen jokaisen uudelleenkäynnistyksen jälkeen. Jos kyseistä valikkokohtaa ei ole, Secure Boot ei ole saatavilla tässä asennuksessa.
- Aja ensin `omarchy-boot-backend`. Jos se sanoo `limine`, sinun on käytettävä valikkoa, koska se siirtää ensin tietokoneesi systemd-bootiin, käynnistyslataajaan, jota Secure Boot tarvitsee. Se vaatii kaksi uudelleenkäynnistystä, eikä sitä voi kumota. Siirto poistaa vanhemmat vedoksesi, ja Windows saattaa pudota pois käynnistysvalikosta, joten varmista, että tietokoneesi oma käynnistysvalikko osaa käynnistää Windowsin, ennen kuin aloitat.
- Horrostila ei toimi, kun Secure Boot on päällä, eikä joitakin vanhempia vedoksia voida palauttaa.

### Secure Bootin ottaminen käyttöön

1. Tarkista, onko tietokoneesi valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jos se ei tulosta mitään, olet valmis. Jos se ilmoittaa ongelmasta, korjaa se (katso [Vianmääritys](#troubleshooting)) ja aja tarkistus uudelleen.

2. Jos olet jo ottanut käyttöön Omarchy Secure Bootin ja säilyttänyt sen avaimet, tai hallitset avaimiasi komennolla `sbctl`, siirry vaiheeseen 3. Jos nojaat muihin mukautettuihin Secure Boot -avaimiin, pysähdy tähän ja tarkista asia siltä, joka hallitsee niitä avaimia. Niiden tyhjentäminen voi estää toista käyttöjärjestelmää käynnistymästä. Muussa tapauksessa käynnistä uudelleen UEFI-asetuksiisi komennolla `systemctl reboot --firmware-setup`, tyhjennä kaikki Secure Boot -avaimet alla olevan taulukon mukaisesti, tallenna sitten ja poistu.

3. Takaisin Omarchyssa ota Secure Boot käyttöön ja käynnistä uudelleen:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Useimmat tietokoneet kytkevät Secure Bootin päälle itsekseen tämän jälkeen. Jos omasi ei tee niin, kytke se päälle UEFI-asetuksissasi. ASUS-levyillä aseta lisäksi **OS Type** arvoon **Windows UEFI Mode**.

5. Tarkista, että se toimii. Jokaisen rivin tulisi sanoa `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jos keskeytit BitLockerin, käynnistä Windows ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Secure Boot -avainten tyhjentäminen

Valitse vaihtoehto, joka tyhjentää **kaikki** avaimet. Älä valitse **Restore Factory Keys**, **Reset All Keys** tai **Reset BIOS Defaults**. Valikoiden nimet vaihtelevat mallien välillä, joten tarkista tietokoneesi käyttöopas, jos et löydä sitä.

| Merkki | Mistä se löytyy |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ota käyttöön **Custom Mode**, sitten **Delete All Keys**. Jätä Custom Mode päälle. Jos näyttö pysyy mustana käynnistyksen yhteydessä tämän jälkeen pöytäkoneella, jossa on näytönohjain, kytke näyttö sen sijaan emolevyyn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Joillakin malleilla **Reset to Setup Mode** ei tyhjennä niitä kaikkia. |
| **ASUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, kytke pois päältä **Provision Factory Default Keys**, sitten _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, sitten _Key Management > Reset to Setup Mode_. Vastaa ei, jos se tarjoaa vaihtoehtoa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, vahvista sitten uudelleenkäynnistyksen yhteydessä. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jätä **Enforce Secure Boot** päälle. |

### Windows ja BitLocker

Jos käytät myös Windowsia BitLockerin kanssa, tallenna 48-numeroinen palautusavaimesi jonnekin muualle kuin tähän tietokoneeseen. Ennen kuin muutat mitään UEFI-asetuksia, avaa terminaali järjestelmänvalvojana Windowsissa ja aja:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kun olet valmis kytkemään BitLockerin takaisin päälle, käynnistä Windows tietokoneesi omasta käynnistysvalikosta ja aja tämä järjestelmänvalvojan terminaalissa.

```powershell
manage-bde -protectors -enable C:
```

### Secure Bootin poistaminen käytöstä

1. Jos käytät Windowsia BitLockerin kanssa, [keskeytä se](#windows-and-bitlocker) ensin.
2. Käynnistä uudelleen UEFI-asetuksiisi komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** arvoon **Disabled**.
3. Takaisin Omarchyssa aja:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jos keskeytit BitLockerin, käynnistä Windows ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Vianmääritys

| Ongelma | Korjaus |
|---|---|
| Tarkistus mainitsee DKMS-moduulit | Secure Boot ei voi ladata ajureita, jotka tietokoneesi on rakentanut itse. Poista sen nimeämä `-dkms`-paketti ja sen jäljelle jäänyt kansio kohteessa `/var/lib/dkms`, tai korvaa se Omarchyn allekirjoitetulla versiolla, kuten `linux-omarchy-nvidia-open` paketille `nvidia-open-dkms`. Xbox-ohjaimia varten aja `omarchy install gaming xbox-controllers`. Allekirjoitetut ajurit tarvitsevat, että `linux-omarchy` on ainoana ytimenäsi eikä sitä pidätellä päivityksistä. |
| TPM 2.0 puuttuu | Kytke päälle **TPM 2.0** (Intel PTT tai AMD fTPM) UEFI-asetuksissasi. Jos PCR-pankkiasetus on olemassa, valitse **SHA-256**. |
| IOMMU ei ole saatavilla | Kytke päälle **Intel VT-d** tai **AMD-Vi** UEFI-asetuksissasi. |
| `iommu.passthrough=0 missing or overridden` | Aja `sudo omarchy-boot-rebuild` ja käynnistä uudelleen. |
| `immutable`-avainvirhe rekisteröinnin aikana | Laiteohjelmistosi on saattanut tyhjentää vain yhden avaimen. Jos otat käyttöön uusilla avaimilla, käytä vaihtoehtoa, joka tyhjentää **kaikki** Secure Boot -avaimet. |
| `SecureBoot=0` uudelleenkäynnistyksen jälkeen | Kytke päälle **Secure Boot** UEFI-asetuksissasi. ASUS-levyillä aseta lisäksi **OS Type** arvoon **Windows UEFI Mode**. |
| `extra signature` -virhe | Toinen työkalu, kuten `sbctl sign`, on allekirjoittanut uudelleen Omarchyn käynnistystiedostot. Aja `sudo omarchy boot secure status` ja käytä komentoa `sudo sbctl remove-file <path>` jokaiselle polulle, joka on lueteltu `sbctl tracking` -rivillä. Jos virhe nimeää ytimen, asenna se uudelleen komennolla `sudo pacman -S linux-omarchy`. Jos se nimeää lataajan, aja `sudo pacman -S systemd-boot-omarchy-signed`. Aja sitten `sudo omarchy-boot-rebuild`. Älä käytä komentoa `sbctl sign` Omarchyn tiedostoihin. |
| Tehdasasetusten palautus tai vedoksen palautus kieltäytyy käynnistymästä | [Poista Secure Boot käytöstä](#turn-off-secure-boot) ensin. |

## Allekirjoitusavaimet

Julkisen avaimen kaikkia ISO-allekirjoituksia ja Omarchy-repon paketteja varten on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([tarkista osoitteessa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketti `omarchy/omarchy-keyring` sisältää tämän myös, ja sitä käytetään kaikkien mahdollisten päivitysten saumattomaan käyttöönottoon.

Löydät minkä tahansa ISO-julkaisun allekirjoituksen lisäämällä sen URL-osoitteeseen `.sig`, kuten `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` tai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kiinaversion ISO-tiedostot alkavat sen sijaan nimellä `omarchy-cn`, kuten `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
