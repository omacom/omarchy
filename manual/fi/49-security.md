# Tietoturva

Omarchy suhtautuu tietoturvaan äärimmäisen vakavasti. Tämän on tarkoitus olla käyttöjärjestelmä, jolla voit tehdä _oikeaa työtä_ _oikeassa maailmassa_, jossa kannettavan tietokoneen menettäminen ei voi johtaa tietoturvahätätilanteeseen. Valmiiksi käytössä, ilman mitään asetettavaa:

- **Nykyinen Omarchy ISO salaa järjestelmäsi ja tiedostosi.** Se käyttää LUKSia, tavallista Linuxin levyn salausta. Levyn salasana suojaa tiedostojasi, jos tietokoneesi katoaa tai varastetaan. Vanhemmat asennukset on saatettu ottaa käyttöön ilman salausta.
- **Palomuuri on päällä.** Kaikki saapuva liikenne estetään lukuun ottamatta vähäistä määrää, jonka kotiverkko tarvitsee. Katso [palomuuri](#the-firewall).
- **Tietoturvakorjaukset saapuvat nopeasti.** Arch, jakelu, johon Omarchy perustuu, on jatkuvasti päivittyvä jakelu, joten korjaus mihin tahansa haavoittuvuuteen on saatavilla heti, kun se on paketoitu. Suorita `omarchy update`, niin sinulla on se.
- **Ohjelmistosi tulevat lyhyestä lähdeluettelosta.** Katso [mistä ohjelmistosi tulevat](#where-your-software-comes-from).

Tämän luvun loppuosa käsittelee asioita, joita voit muuttaa: salasanojasi, milloin kone kysyy niitä, miten kone luovutetaan eteenpäin, ja Secure Bootia. Sormenjälki- ja FIDO2-kirjautumisesta katso [laitteistotodennus](38-hardware-authentication.md).

## Salasanojen vaihtaminen

Salatussa asennuksessa on kaksi salasanaa: yksi avaa aseman lukituksen käynnistyksen yhteydessä, toinen on kirjautumista ja `sudo`-komentoa varten. Asennus tekee niistä samat, ja Omarchy-valikon _Update > Password_ (`Super + Space`) vaihtaa molemmat yhdessä, joten ne pysyvät samoina. Se kysyy nykyistä aseman salasanaa, sitten uutta, vaihtaa aseman salasanan ja asettaa sitten kirjautumissalasanasi vastaamaan sitä.

- Koneella, jossa ei ole aseman salausta, se vaihtaa vain kirjautumissalasanasi.
- Jos vaihto keskeytyy, suorita _Update > Password_ uudelleen. Se kysyy salasanaa, joka avaa aseman lukituksen nyt, viimeistelee vaihdon ja asettaa kirjautumissalasanasi siksi.
- Jos haluat vaihtaa toisen salatun aseman salasanan, suorita päätteessä `omarchy drive password`.

## Salasanaton sudo

Joskus haluat `sudo`-komennon lopettavan kysymisen, useimmiten silloin, kun AI-agentti tekee puolestasi pitkän jakson järjestelmätyötä. _Setup > Security > Passwordless Sudo_ ottaa sen käyttöön, ja se pysyy käytössä myös uudelleenkäynnistysten yli, kunnes poistat sen käytöstä. Varoituskuvake, useimmissa teemoissa punainen, istuu muiden ilmaisinten vieressä yläpalkissa koko ajan. Napsauta sitä tai suorita komento uudelleen poistaaksesi salasanattoman sudon käytöstä. Päätteestä se on `omarchy security passwordless sudo`.

Jos komento ilmoittaa valtuutus- tai siivousvirheestä, korjaa se ennen kuin yrität uudelleen: virhe ei tarkoita, että salasanaton sudo olisi pois käytöstä.

Ole tämän suhteen selvänäköinen: kun se on käytössä, mikä tahansa käyttäjänäsi toimiva voi tehdä mitä tahansa pääkäyttäjänä ilman, että sitä kysytään. Se on koko tarkoitus, ja se on myös koko riski.

## Levyn lukitus

Tietokoneella, jossa on TPM 2.0 -turvasiru, _Setup > Security > Disk Lock_ sitoo salatun levysi tähän tietokoneeseen. Kirjoitat edelleen saman levyn salasanan käynnistyksen yhteydessä, mutta se toimii vain yhdessä sirun kanssa, joten joku, joka ottaa levyn pois tai kopioi sen, ei voi avata sitä pelkällä salasanalla. Uusi asennus ottaa tämän normaalisti käyttöön itse, kun tietokone tukee sitä, mutta jättää sen pois käytöstä itse valmistelemaltasi salatulta levyltä.

Sen käyttöönotto antaa sinulle palautusavaimen, ellei levyllä jo ole sellaista. Tallenna se salasanojen hallintasovellukseesi: se avaa levyn, jos siru koskaan nollataan tai vaihdetaan. Valitse Disk Lock uudelleen poistaaksesi sen käytöstä, mikä sinun pitäisi tehdä ennen levyn siirtämistä toiseen tietokoneeseen tai emolevyn vaihtamista. Päätteessä `omarchy security tpm` tekee saman.

## Salasanaton kirjautuminen

Joidenkin koneiden on käynnistyttävä ilman, että kukaan on paikalla kirjoittamassa levyn salasanaa: etäkoneen, kotipalvelimen tai sellaisen, jonka olet luovuttanut agentille. _Setup > Security > Passwordless Login_ sijoittaa käynnistyslevykuvaan avaimen, joka avaa levyn lukituksen, joten kone käynnistyy suoraan työpöydällesi. Lepotilasta herääminenkin lakkaa kysymästä salasanaasi. Se pysyy käytössä varoituskuvakkeen kanssa yläpalkissa, kunnes napsautat kyseistä kuvaketta tai suoritat sen uudelleen poistaaksesi sen käytöstä, mikä poistaa avaimen levyltä.

Kun se on käytössä, salaus ei enää suojaa konetta siltä, joka ottaa sen: avain kulkee sen mukana. Ota se käyttöön vain niin pitkäksi aikaa kuin tarvitset sitä. (Tällaisten koneiden valvomatonta asennusta varten katso [valvomattomat asennukset](06-unattended-installs.md).)

## SSH-avaimet

Jokaisella tietokoneella, jossa on TPM, useimpiin kannettaviin vuodesta 2016 lähtien sisäänrakennettu turvasiru, voi olla oma tuohon siruun sidottu SSH-avain. Mitään salaista ei koskaan kopioida tietokoneidesi välillä, ja kannettavan menettäminen tarkoittaa yhden avaimen poistamista. Suorita `omarchy security ssh key` nähdäksesi tämän tietokoneen julkisen avaimen. Ensimmäisellä kerralla se luo sellaisen.

Avain toimii ilman tunnuslausetta tai kehotetta, ja sen tiedosto on hyödytön millä tahansa muulla koneella, joten sitä ei voi kopioida pois ja käyttää muualla. Ohjelma, joka toimii sinuna tällä tietokoneella, voi silti käyttää sitä toimiessaan. TPM-avaimet ovat ECDSA-avaimia, eivät Ed25519-avaimia, minkä sekä GitHub että OpenSSH hyväksyvät.

Tietokone ilman TPM:ää, kuten Apple Silicon Mac, ei saa avainta Omarchylta. Tuo omasi, tunnuslauseen kanssa.

Jos haluat käyttää avainta tietokoneidesi välillä, kirjaudu sisään komennolla `gh auth login`, jotta Publish ja Revoke näkyvät SSH-valikossa.

1. Valitse jokaisella tietokoneella _Setup > Security > SSH > Publish Key to GitHub_ tai suorita `omarchy security ssh publish`. Se luo avaimen, jos sellaista ei vielä ole, kopioi sen ja avaa GitHubin sivun sen lisäämistä varten. Anna sille otsikoksi tietokoneen nimi, jotta voit erottaa ne toisistaan. Sen avulla voit myös tehdä `git push` -toiminnon SSH:n yli.
2. Tietokoneella, johon haluat kirjautua, valitse _Setup > Security > SSH > Allow Logins_ ja valitse avaintesi hakeminen GitHubista.
3. Kun lisäät tai poistat tietokoneen käytöstä, valitse _Setup > Security > SSH > Sync Keys from GitHub_ (tai suorita `omarchy security ssh sync`) niillä, joihin kirjaudut. Se lisää sen jälkeen julkaistut avaimet ja poistaa ne, jotka olet poistanut GitHubista. Käsin lisäämäsi avaimet jätetään rauhaan. Jokainen tili on kiinnitetty sen GitHub-tilin tunnukseen, joten jos joku muu koskaan ottaa käyttäjänimesi haltuunsa, synkronointi kieltäytyy sen sijaan, että päästäisi heidän avaimensa sisään. Kun olet nimennyt oman tilisi uudelleen, synkronoi uusi nimi.

Jos haluat poistaa tietokoneen käytöstä tai katkaista yhteyden menettämääsi tietokoneeseen, valitse _Setup > Security > SSH > Revoke Key on GitHub_ (tai suorita `omarchy security ssh revoke`). Se avaa GitHubin sivun avaimistasi ja näyttää tämän tietokoneen sormenjäljen, jotta voit poistaa oikean, ja synkronoi sitten vaiheen 3 mukaisesti. Jos poistat GitHub-tilisi viimeisen avaimen, synkronointi kieltäytyy sen sijaan, että lukitsisi sinut ulos, joten poista sen `github:`-rivi tiedostosta `~/.ssh/authorized_keys` käsin.

Jos jokaisella synkronoidun tilin avaimella on jo paikallisia SSH-rajoituksia, synkronointi tallentaa sen GitHub-tilin tunnuksen `# omarchy-ssh-sync` -kommenttiin tiedostossa `~/.ssh/authorized_keys`. Poista kyseinen kommentti lopettaaksesi synkronoinnin ja säilyttääksesi rajoitetut avaimesi.

GitHub poistaa avaimet, joita ei ole käytetty sen kanssa vuoteen. Tietokone, joka kirjautuu vain muihin tietokoneisiisi, putoaa pois sillä tavalla, ja seuraava synkronointi poistaa sen käyttöoikeuden.

## SSH-agentti

Tietokoneella, jossa on TPM, Omarchy suorittaa SSH-agentin valmiiksi käytössä: TPM-agentin, joka pitää hallussaan tämän tietokoneen avainta. Muut avaimet, jotka lisäät komennolla `ssh-add`, menevät sen takana olevaan OpenSSH:n omaan agenttiin, joten yksi agentti palvelee molempia, ja kirjoitat avaimen tunnuslauseen kerran kirjautumista kohden.

Jos otit vanhemman gcr-agentin käyttöön aiemmin, Omarchy jätti sen rauhaan. Valitse _Setup > Security > SSH > Switch to TPM_ siirtyäksesi siihen, kirjaudu sitten ulos ja takaisin sisään. Se luo tämän tietokoneen avaimen, ja jos `~/.ssh/config` lähettää ssh:n gcr:lle, se osoittaa kyseisen rivin TPM-agenttiin ja säilyttää vanhan tiedoston nimellä `~/.ssh/config.bak`. Suorita `ssh-add path/to/private-key` jokaisen kirjautumisen jälkeen avataksesi avaimen lukituksen, jonka gcr avasi aiemmin avainrenkaastasi.

Jos käytät 1Passwordia SSH:hen, sen `IdentityAgent`-rivi tiedostossa `~/.ssh/config` lähettää ssh:n tämän tietokoneen avaimen ohi, ja `omarchy security ssh key` sanoo niin. Poista kyseinen rivi käyttääksesi TPM-avainta, tai säilytä molemmat: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` näyttää, miten TPM-agentti saa tavoittaa myös 1Passwordin avaimet.

## Palomuuri

Palomuuri on oletuksena käytössä ja estää kaiken saapuvan liikenteen muutamia poikkeuksia lukuun ottamatta:

| Sallittu sisään | Miksi |
| --- | --- |
| Portti 53317 | [LocalSend](https://localsend.org/) -tiedostonjako |
| Multicast DNS (portti 5353) | Antaa tulostimien ja muiden verkossasi olevien laitteiden löytää toisensa. Se myös ilmoittaa tietokoneesi nimen siellä. |
| Ping, DHCP ja UPnP-haku | UFW:n tavalliset sallimiset, mukaan lukien osoitteen saaminen reitittimeltäsi |
| DNS-kyselyt Docker-säiliöistä | Hyväksytään vain Dockerin siltaosoitteessa (172.17.0.1), tietokoneen omassa nimipalvelussa, Dockerin säiliöilleen antamilta yksityisiltä osoitealueilta |

Kaksi muuta asiaa on lukittu, joiden saattaisit odottaa olevan auki:

- **SSH on pois käytöstä**, kunnes otat sen käyttöön kohdassa _Setup > Security > SSH > Allow Logins_, mikä valtuuttaa SSH-avaimesi, poistaa salasanakirjautumiset käytöstä ja vasta sitten avaa portin 22 (raakaa voimaa vastaan nopeusrajoitettuna). _Stop Logins_ samassa valikossa poistaa sen uudelleen käytöstä.
- **Docker ei voi avata portteja maailmalle vahingossa.** Omarchy käyttää [ufw-docker](https://github.com/chaifeng/ufw-docker) -asetusta estääkseen säiliöidesi altistumisen.

## Mistä ohjelmistosi tulevat

Oletuksena Omarchy luottaa vain paketteihin Archin omista core/extra/multilib-ohjelmistolähteistä (ARM-koneilla Arch Linux ARM:n) ja omaan Omarchy Package Repositoryynsä. Sisäänrakennetut selaimen ja editorin asentimet käyttävät myös näitä ohjelmistolähteitä. Voit silti asentaa ohjelmistoja AUR:sta käyttämällä kohtaa _Install > AUR_.

Omarchyn jakeluinfrastruktuuri (ISO:t, Omarchy-paketit, Archin peilipalvelin) isännöidään Cloudflaren CDN:ssä, sen DDoS-suojauksen takana, mikä pitää sen saatavilla. Kaikki on allekirjoitettu, katso [allekirjoitusavaimet](#signing-keys).

## Jo käyttämäsi koneen luovuttaminen eteenpäin

Jos luovutat koneesi jollekulle toiselle, sinun ei tarvitse asentaa sitä uudelleen. Suorita Omarchy-valikossa _Remove > Factory Reset_, kirjoita `reset` vahvistaaksesi, syötä aseman salaussalasanasi, jos sitä kysytään, ja käynnistä uudelleen.

Se pyyhkii jokaisen käyttäjätilin ja kaiken hakemistossa `/home`, heittää pois kaikki asennuksen jälkeen tekemäsi paketit ja järjestelmämuutokset ja tyhjentää koneen identiteetin: verkkoyhteydet, isäntäavaimet ja kaiken. Käyttöön palaa ensimmäisen käynnistyksen asennusohjelma, valmiina uuden omistajansa syöttämään oman nimensä ja salasanan, joka myös avaa aseman lukituksen, jos se on salattu.

Kolme asiaa, jotka on hyvä tietää ensin:

- Se toimii palauttamalla asentimen ottaman perustason [tilannekuvan](48-system-snapshots.md), joten se on saatavilla vain koneilla, jotka on asennettu Omarchy ISO:sta.
- Tehdasasetusten palautus ei ole turvallinen tyhjennys. Salaamattomalla asemalla se poistaa tiedostosi, ja salatulla asemalla se vaihtaa salasanan salaamatta uudelleen sitä, mikä siellä oli. Jos tiedot olivat arkaluonteisia, käytä aseman valmistajan turvallista tyhjennysmenettelyä ennen uudelleenasennusta ja koneen luovuttamista.
- Jos otit Secure Bootin käyttöön, [poista se käytöstä](#turn-off-secure-boot) ennen palautusta. Kone, joka siirrettiin systemd-bootiin Secure Bootia varten, palaa alkuperäiseen käynnistyslataajaansa, joten sen seuraava omistaja ottaa Secure Bootin käyttöön alusta alkaen.

## Allekirjoitusavaimet

Jokainen Omarchy ISO ja paketti on allekirjoitettu, joten voit tarkistaa, että lataamasi on se, minkä Omarchy julkaisi. Julkinen avain kaikille ISO-allekirjoituksille ja Omarchy-ohjelmistolähteen paketeille on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([tarkista openpgp.orgissa](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketti `omarchy/omarchy-keyring` sisältää sen myös, ja sen kautta mahdollinen tuleva avaimen vaihto tavoittaa koneesi.

Löydät minkä tahansa ISO-julkaisun allekirjoituksen lisäämällä sen URL-osoitteeseen `.sig`, kuten `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` tai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. China editionin ISO:t alkavat sen sijaan merkeillä `omarchy-cn`, kuten `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot saa tietokoneesi tarkistamaan, että käynnistyslataaja (pieni ohjelma, joka käynnistää Omarchyn) ja ydin on allekirjoitettu ennen niiden käynnistämistä, joten mikään peukaloitu ei voi latautua käynnistyksen yhteydessä. Et tarvitse sitä jokapäiväiseen käyttöön, mutta jotkin pelit tarvitsevat, kuten [Fortnite](23-gaming.md#fortnite).

Se toimii useimmilla Intel- ja AMD-PC:illä ja UEFI ARM64 -koneilla, joissa on TPM 2.0, ARM SMMU ja allekirjoitettu ARM64-ydin (`linux-omarchy-efi-signed`, kuten tuetut Snapdragon-kannettavat). Se ei ole saatavilla Maceilla, Raspberry Pi:llä, Steam Deckillä tai ARM-koneilla, joissa ei ole TPM 2.0:aa tai UEFI Secure Boot -avainten hallintaa.

Helpoin tapa ottaa se käyttöön on Omarchy-valikon _Setup > Security > Secure Boot_ (`Super + Space`), joka opastaa sinut asennuksen läpi ja avautuu uudelleen jokaisen uudelleenkäynnistyksen jälkeen. Jos kyseistä valikkokohtaa ei ole siellä, Secure Boot ei ole saatavilla tässä asennuksessa. Alla olevat vaiheet ovat sama asia käsin tehtynä. MSI-emolevyillä tarkista myös laiteohjelmiston esiasetus kohdan [Secure Bootin ottaminen käyttöön](#turn-on-secure-boot) vaiheesta 4.

Useat vaiheet tapahtuvat UEFI-asetuksissasi, laiteohjelmiston asetusnäytössä, jota aiemmin kutsuttiin BIOSiksi. `systemctl reboot --firmware-setup` käynnistyy uudelleen suoraan siihen.

### Ennen kuin aloitat

Tiedä, mistä luovut:

- Lepotila ei toimi, kun Secure Boot on käytössä.
- Joitakin vanhempia tilannekuvia ei voi palauttaa.

Tarkista sitten jokainen näistä:

- **Windows ja BitLocker?** [Keskeytä BitLocker](#windows-and-bitlocker) ennen kuin muutat mitään UEFI-asetuksissasi.
- **Ajan tasalla?** Suorita `omarchy update` ja käynnistä uudelleen, jos se pyytää sinua.
- **TPM 2.0 ja IOMMU käytössä?** Ota UEFI-asetuksissasi käyttöön **TPM 2.0**, tietokoneesi turvasiru (jota kutsutaan usein nimellä Intel PTT tai AMD fTPM), ja **IOMMU**, joka rajaa, mitä laitteet voivat tavoittaa muistissa (Intel VT-d tai AMD-Vi).
- **Voitko tyhjentää Secure Boot -avaimet?** UEFI-asetustesi on annettava sinun tehdä niin. Jotkin kannettavat, kuten monet Razer Bladet, eivät anna, eivätkä voi vielä käyttää Secure Bootia.
- **Edelleen Limine ja MBR-levy?** Ennen kuin Omarchy voi vaihtaa systemd-bootiin Secure Bootia varten, EFI-järjestelmäosion sisältävän levyn on käytettävä GPT:tä. Vaihto pysähtyy ennen muutosten tekemistä, jos se löytää MBR:n (`dos`).
- **Mikä käynnistyslataaja?** Suorita `omarchy boot backend`. Jos se sanoo `limine`, sinun on käytettävä valikkoa alla olevien vaiheiden sijaan, koska se siirtää ensin tietokoneesi systemd-bootiin, Secure Bootin tarvitsemaan käynnistyslataajaan. Se vaatii kaksi uudelleenkäynnistystä eikä sitä voi kumota. Siirto poistaa vanhemmat tilannekuvasi, ja Windows saattaa pudota pois käynnistysvalikosta, joten varmista ennen aloittamista, että tietokoneesi oma käynnistysvalikko voi käynnistää Windowsin.

### Secure Bootin ottaminen käyttöön

1. Tarkista, onko tietokoneesi valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jos se ei tulosta mitään, olet valmis. Jos se ilmoittaa ongelmasta, korjaa se (katso [Vianmääritys](#troubleshooting)) ja suorita tarkistus uudelleen.

2. Jos olet jo ottanut Omarchy Secure Bootin käyttöön ja säilyttänyt sen avaimet tai hallitset avaimiasi `sbctl`-työkalulla, siirry vaiheeseen 3. Jos luotat muihin mukautettuihin Secure Boot -avaimiin, pysähdy tähän ja tarkista asia siltä, joka hallitsee kyseisiä avaimia. Niiden vaihtaminen voi estää toista käyttöjärjestelmää käynnistymästä. Muussa tapauksessa käynnistä uudelleen UEFI-asetuksiisi komennolla `systemctl reboot --firmware-setup` ja siirry Setup Modeen noudattamalla alla olevia laiteohjelmistosi vaiheita. Tallenna lopulliset muutoksesi ja käynnistä Omarchy.

3. Takaisin Omarchyssa ota Secure Boot -avaimet käyttöön:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14:llä käynnistä uudelleen suoraan UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** arvoon **Enabled** ennen Omarchyn käynnistämistä. Ensimmäisellä käynnistyksellä heti kohdan **Clear All Secure Boot Keys** jälkeen HP:n laiteohjelmisto voi pyyhkiä juuri käyttöönotetut avaimet kerran (myös silloin, kun siirryt UEFIin suoraan); jos UEFI näyttää edelleen **Platform Key: Not Enrolled**, poistu tallentamatta, ota avaimet käyttöön vielä kerran ja ota sitten **Secure Boot** käyttöön UEFIissa. Muilla malleilla käynnistä uudelleen normaalisti.

4. Useimmat tietokoneet kytkevät Secure Bootin käyttöön itse tämän jälkeen. Jos omasi ei tee niin, ota se käyttöön UEFI-asetuksissasi. ASUS-emolevyillä aseta myös **OS Type** arvoon **Windows UEFI Mode**.

   MSI-emolevyillä, jos UEFI-asetuksissasi on **Secure Boot Preset** -vaihtoehto, varmista, että se on asetettu arvoon **Maximum Security**, vaikka Secure Boot olisi kytkeytynyt käyttöön automaattisesti. Tee tämä ennen BitLockerin jatkamista, jos keskeytit sen. **Hardware/OS Compatibility** -esiasetus voi sallia käynnistyskomponentteja, jotka eivät läpäise allekirjoitustarkistuksia.

5. Tarkista, että se toimii. Jokaisen rivin pitäisi sanoa `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jos keskeytit BitLockerin, käynnistä Windows ja [ota se takaisin käyttöön](#windows-and-bitlocker).

### Secure Boot -avainten tyhjentäminen

Siirry Setup Modeen laiteohjelmistosi vaiheilla. Muilla merkeillä valitse vaihtoehto, joka tyhjentää **kaikki** Secure Boot -avaimet. Valitse **Restore Factory Keys** vain silloin, kun kyseiset vaiheet kehottavat siihen. Vältä kohtia **Reset All Keys** ja **Reset BIOS Defaults**. Valikoiden nimet vaihtelevat malleittain, joten tarkista tietokoneesi käyttöopas, jos et löydä vaihtoehtoa.

| Merkki | Mistä se löytyy |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ota käyttöön **Custom Mode**, sitten **Delete All Keys**. Jätä Custom Mode päälle. Malleissa, joissa on InsydeH2O _Security_ -valikko (kuten XPS 13 DX13260), aseta **Secure Boot** arvoon **Enabled**, **Select Secure Mode** arvoon **Audit Mode**, ota sitten kohdassa _Expert Key Management_ käyttöön **Custom Mode** ja aseta **Delete all Keys** arvoon **YES**; hyväksy uudelleenkäynnistyksen yhteydessä näytettävä vahvistuskoodi. Katso [Vianmääritys](#troubleshooting). Jos näyttö pysyy mustana käynnistyksen yhteydessä sen jälkeen pöytäkoneella, jossa on näytönohjain, kytke näyttö sen sijaan emolevyyn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Joillakin malleilla **Reset to Setup Mode** ei tyhjennä niitä kaikkia. |
| **ASUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, poista käytöstä **Provision Factory Default Keys**, sitten _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, sitten _Key Management > Reset to Setup Mode_. Vastaa ei, jos se tarjoaa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (tai OmniBookilla _Boot Options_): **Clear All Secure Boot Keys**, vahvista sitten uudelleenkäynnistyksen yhteydessä. |
| **Framework** | _Security > Secure Boot > PK Options_: poista vain **Platform Key (PK)**. Jätä **Enforce Secure Boot** ennalleen PK:ta poistaessasi. Vältä kohtaa **Erase all Secure Boot Settings**, joka voi piilottaa Secure Boot -tilan Linuxilta viallisessa laiteohjelmistossa. Jos jo tyhjensit avaimet, poista **Enforce Secure Boot** käytöstä, valitse **Restore Secure Boot to Factory Settings**, tallenna sitten ja käynnistä Omarchy kerran. Palaa laiteohjelmistoon poistaaksesi PK:n ja jätä **Enforce Secure Boot** pois käytöstä, kunnes Omarchy ottaa avaimensa käyttöön. Kun olet ottanut avaimet käyttöön ja käynnistänyt uudelleen, ota **Enforce Secure Boot** takaisin käyttöön UEFIissa, jos Secure Boot pysyy pois käytöstä. |

### Windows ja BitLocker

BitLocker on Windowsin levyn salaus, ja se voi vaatia palautusavaintaan, kun käynnistysasetukset muuttuvat. Joten jos käytät myös Windowsia BitLockerin kanssa, keskeytä se, kun otat Secure Bootia käyttöön. (Keskeyttäminen riittää tässä. Omarchyn asentaminen Windowsin rinnalle on eri asia: sitä varten BitLocker on [poistettava käytöstä kokonaan](04-dual-boot-install.md#bitlocker).)

Tallenna ensin 48-numeroinen palautusavaimesi jonnekin muualle kuin tähän tietokoneeseen. Sitten, ennen kuin muutat mitään UEFI-asetuksia, avaa pääte järjestelmänvalvojana Windowsissa ja suorita:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kun olet valmis ottamaan BitLockerin takaisin käyttöön, käynnistä Windows tietokoneesi omasta käynnistysvalikosta ja suorita tämä järjestelmänvalvojan päätteessä.

```powershell
manage-bde -protectors -enable C:
```

### Secure Bootin poistaminen käytöstä

1. Jos käytät Windowsia BitLockerin kanssa, [keskeytä se](#windows-and-bitlocker) ensin.
2. Käynnistä uudelleen UEFI-asetuksiisi komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** arvoon **Disabled**.
3. Takaisin Omarchyssa suorita:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jos keskeytit BitLockerin, käynnistä Windows ja [ota se takaisin käyttöön](#windows-and-bitlocker).

### Vianmääritys

| Ongelma | Korjaus |
|---|---|
| Tarkistus mainitsee DKMS-moduulit | DKMS-moduulit ovat ajureita, jotka tietokoneesi rakensi itse, eikä Secure Boot voi ladata niitä. Poista sen nimeämä `-dkms`-paketti ja sen jäljelle jäänyt kansio hakemistossa `/var/lib/dkms` tai korvaa se Omarchyn allekirjoitetulla versiolla, kuten `linux-omarchy-nvidia-open` paketille `nvidia-open-dkms`. Xbox-ohjaimia varten suorita `omarchy install gaming xbox-controllers`. Allekirjoitetut ajurit vaativat, että `linux-omarchy` on ainoa ytimesi eikä sitä pidätetä päivityksistä. |
| TPM 2.0 puuttuu | Ota käyttöön **TPM 2.0** (Intel PTT tai AMD fTPM) UEFI-asetuksissasi. Jos PCR-pankkiasetus on olemassa, valitse **SHA-256**. |
| IOMMU ei ole saatavilla | Ota käyttöön **Intel VT-d** tai **AMD-Vi** UEFI-asetuksissasi. |
| `iommu.passthrough=0 missing or overridden` | Suorita `sudo omarchy boot rebuild` ja käynnistä uudelleen. |
| `immutable`-avainvirhe käyttöönoton aikana | Olemassa oleva laiteohjelmiston avain saattaa estää käyttöönoton. Jos otat käyttöön uusilla avaimilla, siirry Setup Modeen [laiteohjelmistosi ohjeilla](#clearing-secure-boot-keys). |
| Asennus pyytää jatkuvasti tyhjentämään avaimet, tai UEFI tarjoaa vain **Audit Mode** -tilan | Vioittuneessa Dell-laiteohjelmistossa tyhjennä kaikki Secure Boot -avaimet ja valitse UEFIissa **Audit Mode**. XPS 13 DX13260 InsydeH2O -laiteohjelmistossa (_Security_-välilehti) aseta **Secure Boot** arvoon **Enabled**, **Select Secure Mode** arvoon **Audit Mode**, aseta sitten kohdassa _Expert Key Management_ **Custom Mode** arvoon **Enabled** ja **Delete all Keys** arvoon **YES** ja hyväksy uudelleenkäynnistyksen yhteydessä näytettävä vahvistuskoodi. Secure Bootin pakotus pysyy pois käytöstä, kun laiteohjelmisto on Audit Modessa. Käynnistä Omarchy ja avaa _Setup > Security > Secure Boot_. Valitse **Re-enroll Secure Boot keys**, jos sitä tarjotaan, vahvista sitten **Enable Secure Boot now?** ja noudata ohjatun toiminnon uudelleenkäynnistysohjeita. |
| `SecureBoot=0` uudelleenkäynnistyksen jälkeen | Ota **Secure Boot** käyttöön UEFI-asetuksissasi. ASUS-emolevyillä aseta myös **OS Type** arvoon **Windows UEFI Mode**. |
| `extra signature` -virhe | Toinen työkalu, kuten `sbctl sign`, on allekirjoittanut Omarchyn käynnistystiedostot uudelleen. Suorita `sudo omarchy boot secure status` ja käytä komentoa `sudo sbctl remove-file <path>` jokaiselle `sbctl tracking` -rivillä luetellulle polulle. Jos virhe nimeää ytimen, asenna se uudelleen komennolla `sudo pacman -S linux-omarchy`. Jos se nimeää lataajan, suorita `sudo pacman -S systemd-boot-omarchy-signed`. Suorita sitten `sudo omarchy boot rebuild`. Älä käytä `sbctl sign` -komentoa Omarchyn tiedostoihin. |
| Tehdasasetusten palautus tai tilannekuvan palautus kieltäytyy toimimasta | [Poista Secure Boot käytöstä](#turn-off-secure-boot) ensin. |
