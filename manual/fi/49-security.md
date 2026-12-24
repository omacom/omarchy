# Tietoturva

Omarchy suhtautuu tietoturvaan äärimmäisen vakavasti. Tämä on tarkoitettu käyttöjärjestelmäksi, jolla voit tehdä _Oikeaa Työtä_ _Oikeassa Maailmassa_, jossa kannettavan tietokoneen menettäminen ei voi johtaa tietoturvahätätilanteeseen. Käyttövalmiina, ilman että sinun tarvitsee määrittää mitään:

- **Nykyinen Omarchy ISO salaa järjestelmäsi ja tiedostosi.** Se käyttää LUKS:ia, Linuxin vakiomuotoista levyn salausta. Levyn salasana suojaa tiedostojasi, jos tietokoneesi katoaa tai varastetaan. Vanhemmat asennukset on saatettu asentaa ilman salausta.
- **Palomuuri on päällä.** Kaikki saapuva liikenne estetään lukuun ottamatta sitä vähää, mitä kotiverkko tarvitsee. Katso [palomuuri](#the-firewall).
- **Tietoturvakorjaukset saapuvat nopeasti.** Arch, jakelu, johon Omarchy perustuu, on jatkuvasti päivittyvä jakelu, joten korjaus mihin tahansa haavoittuvuuteen on saatavilla heti, kun se on paketoitu. Suorita `omarchy update`, niin saat sen.
- **Ohjelmistosi tulevat lyhyestä lähdeluettelosta.** Katso [mistä ohjelmistosi tulevat](#where-your-software-comes-from).

Tämän luvun loppuosa käsittelee sitä, mitä voit muuttaa: salasanojasi, sitä, milloin kone pyytää niitä, koneen luovuttamista eteenpäin ja Secure Bootia. Sormenjälki- ja FIDO2-kirjautumisesta katso [laitteistotodennus](38-hardware-authentication.md).

## Salasanojen vaihtaminen

Salatussa asennuksessa on kaksi salasanaa: yksi avaa aseman lukituksen käynnistyksen yhteydessä, toinen on kirjautumista ja `sudo`-komentoa varten. Asennus tekee niistä samat, ja Omarchy-valikon _Päivitä > Salasana_ (`Super + Space`) vaihtaa molemmat yhdessä, joten ne pysyvät samoina. Se pyytää nykyisen aseman salasanan, sitten uuden salasanan, vaihtaa aseman salasanan ja asettaa sitten kirjautumissalasanasi vastaamaan sitä.

- Koneessa, jossa ei ole aseman salausta, se vaihtaa vain kirjautumissalasanasi.
- Jos vaihto keskeytyy, suorita _Päivitä > Salasana_ uudelleen. Se pyytää salasanaa, joka avaa aseman lukituksen nyt, viimeistelee vaihdon ja asettaa kirjautumissalasanasi siksi.
- Jos haluat vaihtaa toisen salatun aseman salasanan, suorita päätteessä `omarchy drive password`.

## Salasanaton sudo

Joskus haluat, että `sudo` lakkaa kysymästä, useimmiten silloin, kun tekoälyagentti tekee pitkää järjestelmätyötä puolestasi. _Asetukset > Tietoturva > Salasanaton Sudo_ ottaa sen käyttöön, ja se pysyy päällä, myös uudelleenkäynnistysten yli, kunnes poistat sen käytöstä. Punainen varoituskuvake näkyy muiden ilmaisimien vieressä yläpalkissa koko ajan. Napsauta sitä tai suorita komento uudelleen poistaaksesi salasanattoman sudon käytöstä. Päätteestä se on `omarchy security passwordless sudo`.

Jos komento ilmoittaa valtuutus- tai siivousvirheestä, korjaa se ennen uutta yritystä: virhe ei tarkoita, että salasanaton sudo olisi pois päältä.

Suhtaudu tähän selvin silmin: kun se on päällä, mikä tahansa käyttäjänäsi toimiva ohjelma voi tehdä mitä tahansa pääkäyttäjänä ilman, että siltä kysytään. Se on koko idea, ja se on myös koko riski.

## Levyn lukitus

Tietokoneessa, jossa on TPM 2.0 -turvapiiri, _Asetukset > Tietoturva > Levyn lukitus_ sitoo salatun levysi tähän tietokoneeseen. Kirjoitat edelleen saman levyn salasanan käynnistyksen yhteydessä, mutta se toimii vain yhdessä piirin kanssa, joten joku, joka ottaa levyn irti tai kopioi sen, ei voi avata sitä pelkällä salasanalla. Uusi asennus ottaa tämän normaalisti käyttöön itse, kun tietokone tukee sitä, mutta jättää sen pois päältä itse valmistelemaltasi salatulta levyltä.

Käyttöönotto antaa sinulle palautusavaimen, ellei levyllä jo ole sellaista. Tallenna se salasananhallintaasi: se avaa levyn, jos piiri joskus nollataan tai vaihdetaan. Valitse Levyn lukitus uudelleen poistaaksesi sen käytöstä, mikä sinun pitäisi tehdä ennen levyn siirtämistä toiseen tietokoneeseen tai emolevyn vaihtamista. Päätteessä `omarchy security tpm` tekee saman.

## Salasanaton kirjautuminen

Joidenkin koneiden on käynnistyttävä ilman, että kukaan on paikalla kirjoittamassa levyn salasanaa: etäkone, kotipalvelin tai kone, jonka olet luovuttanut agentille. _Asetukset > Tietoturva > Salasanaton kirjautuminen_ sijoittaa levyn lukituksen avaavan avaimen käynnistyslevykuvaan, joten kone käynnistyy suoraan työpöydällesi. Unesta herääminen lakkaa myös pyytämästä salasanaasi. Se pysyy päällä punaisen varoituskuvakkeen kanssa yläpalkissa, kunnes napsautat kyseistä kuvaketta tai suoritat sen uudelleen poistaaksesi sen käytöstä, mikä poistaa avaimen levyltä.

Kun se on päällä, salaus ei enää suojaa konetta siltä, joka sen vie: avain kulkee sen mukana. Ota se käyttöön vain niin pitkäksi aikaa kuin tarvitset sitä. (Tällaisten koneiden valvomatonta asennusta varten katso [valvomattomat asennukset](06-unattended-installs.md).)

## SSH-avaimet

Jokaisella tietokoneella, jossa on TPM, useimpiin kannettaviin vuodesta 2016 lähtien sisäänrakennettu turvapiiri, voi olla oma SSH-avaimensa, joka on sidottu kyseiseen piiriin. Mitään salaista ei koskaan kopioida tietokoneidesi välillä, ja kannettavan menettäminen tarkoittaa yhden avaimen poistamista. Suorita `omarchy security ssh key` nähdäksesi tämän tietokoneen julkisen avaimen. Ensimmäisellä kerralla se luo sellaisen.

Avain toimii ilman tunnuslausetta tai kehotetta, ja sen tiedosto on hyödytön millä tahansa muulla koneella, joten sitä ei voi kopioida pois ja käyttää muualla. Ohjelma, joka toimii sinuna tällä tietokoneella, voi silti käyttää sitä toimiessaan. TPM-avaimet ovat ECDSA-avaimia, eivät Ed25519-avaimia, jotka sekä GitHub että OpenSSH hyväksyvät.

Tietokone ilman TPM:ää, kuten Apple Silicon Mac, ei saa avainta Omarchylta. Tuo omasi, tunnuslauseen kanssa.

Jos haluat käyttää avainta tietokoneidesi välillä, kirjaudu sisään komennolla `gh auth login`, jotta SSH-valikossa näkyvät Julkaise ja Peruuta.

1. Valitse _Asetukset > Tietoturva > SSH > Julkaise SSH-avain GitHubiin_ jokaisella tietokoneella tai suorita `omarchy security ssh publish`. Se luo avaimen, jos sellaista ei vielä ole, kopioi sen ja avaa GitHubin sivun sen lisäämistä varten. Nimeä se tietokoneen nimellä, jotta voit erottaa ne toisistaan. Sen avulla voit myös tehdä `git push` -toiminnon SSH:n kautta.
2. Valitse tietokoneessa, johon haluat kirjautua, _Asetukset > Tietoturva > SSH > Salli SSH-kirjautumiset_ ja valitse avaintesi hakeminen GitHubista.
3. Kun lisäät tai poistat tietokoneen käytöstä, valitse _Asetukset > Tietoturva > SSH > Synkronoi SSH-avaimet GitHubista_ (tai suorita `omarchy security ssh sync`) niillä tietokoneilla, joihin kirjaudut. Se lisää sen jälkeen julkaistut avaimet ja poistaa GitHubista poistamasi avaimet. Käsin lisäämäsi avaimet jätetään rauhaan. Jokainen tili on kiinnitetty GitHub-tilinsä tunnukseen, joten jos joku muu joskus ottaa käyttäjänimesi haltuunsa, synkronointi kieltäytyy sen sijaan, että päästäisi heidän avaimensa sisään. Kun olet nimennyt oman tilisi uudelleen, synkronoi uusi nimi.

Jos haluat poistaa tietokoneen käytöstä tai katkaista yhteyden menettämääsi tietokoneeseen, valitse _Asetukset > Tietoturva > SSH > Peruuta SSH-avain GitHubissa_ (tai suorita `omarchy security ssh revoke`). Se avaa GitHubin sivun, jossa avaimesi ovat, ja näyttää tämän tietokoneen sormenjäljen, jotta voit poistaa oikean, ja synkronoi sitten vaiheen 3 mukaisesti. Jos poistat GitHub-tilisi viimeisen avaimen, synkronointi kieltäytyy sen sijaan, että lukitsisi sinut ulos, joten poista sen `github:`-rivi tiedostosta `~/.ssh/authorized_keys` käsin.

Jos jokaisella synkronoidun tilin avaimella on jo paikallisia SSH-rajoituksia, synkronointi tallentaa sen GitHub-tilin tunnuksen `# omarchy-ssh-sync` -kommenttiin tiedostossa `~/.ssh/authorized_keys`. Poista kyseinen kommentti lopettaaksesi synkronoinnin säilyttäen samalla rajoitetut avaimesi.

GitHub poistaa avaimet, joita ei ole käytetty sen kanssa vuoteen. Tietokone, joka kirjautuu vain muihin tietokoneisiisi, putoaa pois tällä tavoin, ja seuraava synkronointi poistaa sen käyttöoikeuden.

## SSH-agentti

Tietokoneessa, jossa on TPM, Omarchy käyttää SSH-agenttia valmiiksi: TPM-agenttia, joka säilyttää tämän tietokoneen avaimen. Muut avaimet, jotka lisäät komennolla `ssh-add`, menevät sen takana olevaan OpenSSH:n omaan agenttiin, joten yksi agentti palvelee molempia, ja kirjoitat avaimen tunnuslauseen kerran kirjautumista kohden.

Jos määritit aiemmin vanhemman gcr-agentin, Omarchy jätti sen rauhaan. Valitse _Asetukset > Tietoturva > SSH > Vaihda SSH TPM:ään_ siirtyäksesi siihen, ja kirjaudu sitten ulos ja takaisin sisään. Se luo tämän tietokoneen avaimen, ja jos `~/.ssh/config` lähettää ssh:n gcr:lle, se osoittaa kyseisen rivin TPM-agenttiin ja säilyttää vanhan tiedoston nimellä `~/.ssh/config.bak`. Suorita `ssh-add path/to/private-key` jokaisen kirjautumisen jälkeen avataksesi avaimen, jonka gcr avasi aiemmin avaimenperästäsi.

Jos käytät 1Passwordia SSH:hen, sen `IdentityAgent`-rivi tiedostossa `~/.ssh/config` lähettää ssh:n tämän tietokoneen avaimen ohi, ja `omarchy security ssh key` kertoo niin. Poista kyseinen rivi käyttääksesi TPM-avainta tai säilytä molemmat: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` näyttää, miten TPM-agentti saa yhteyden myös 1Passwordin avaimiin.

## Palomuuri

Palomuuri on oletuksena päällä ja estää kaiken saapuvan liikenteen muutamia poikkeuksia lukuun ottamatta:

| Sallittu sisään | Miksi |
| --- | --- |
| Portti 53317 | [LocalSend](https://localsend.org/) -tiedostojen jakaminen |
| Multicast DNS (portti 5353) | Antaa tulostimien ja muiden verkkosi laitteiden löytää toisensa. Se ilmoittaa myös tietokoneesi nimen siellä. |
| Ping, DHCP ja UPnP-haku | UFW:n vakio-oikeudet, mukaan lukien osoitteen saaminen reitittimeltäsi |
| DNS-kyselyt Docker-säiliöistä | Hyväksytään vain Docker-sillan osoitteessa (172.17.0.1), tietokoneen omassa nimipalvelussa, Dockerin säiliöilleen antamilta yksityisiltä osoitealueilta |

Kaksi muuta asiaa on lukittu, joiden saattaisit odottaa olevan auki:

- **SSH on pois päältä**, kunnes otat sen käyttöön kohdassa _Asetukset > Tietoturva > SSH > Salli SSH-kirjautumiset_, mikä valtuuttaa SSH-avaimesi, poistaa salasanakirjautumiset käytöstä ja avaa vasta sitten portin 22 (nopeusrajoitettu raakaa voimaa vastaan). _Lopeta SSH-kirjautumiset_ samassa valikossa poistaa sen taas käytöstä.
- **Docker ei voi avata portteja maailmalle vahingossa.** Omarchy käyttää [ufw-docker](https://github.com/chaifeng/ufw-docker) -asennusta estääkseen säiliöidesi paljastumisen.

## Mistä ohjelmistosi tulevat

Oletuksena Omarchy luottaa vain paketteihin Archin omista core/extra/multilib-tietovarastoista (ARM-koneissa Arch Linux ARM:n) ja omaan Omarchy-pakettivarastoonsa. Voit asentaa ohjelmistoja AUR:sta, mutta perusasennus ei tee sitä. Vain muutama valinnainen asennus, kuten kolmannen osapuolen selaimet, hakee AUR:sta.

Omarchyn jakeluinfrastruktuuri (ISO:t, Omarchy-paketit, Arch-peili) isännöidään Cloudflaren CDN:ssä sen DDoS-suojauksen takana, mikä pitää sen saatavilla. Kaikki on allekirjoitettu, katso [allekirjoitusavaimet](#signing-keys).

## Käyttämäsi koneen luovuttaminen eteenpäin

Jos luovutat koneesi jollekulle muulle, sinun ei tarvitse asentaa sitä uudelleen. Suorita Omarchy-valikossa _Poista > Tehdasasetusten palautus_, kirjoita `reset` vahvistaaksesi, syötä aseman salausalasana, jos sitä pyydetään, ja käynnistä uudelleen.

Se pyyhkii jokaisen käyttäjätilin ja kaiken kansiossa `/home`, heittää pois kaikki asennuksen jälkeen tekemäsi paketit ja järjestelmämuutokset ja tyhjentää koneen identiteetin: verkkoyhteydet, isäntäavaimet ja kaiken. Käynnistyvä järjestelmä on ensimmäisen käynnistyksen ohjattu asennus, valmiina uuden omistajansa syöttämään oman nimensä ja salasanan, joka myös avaa aseman lukituksen, jos se on salattu.

Kolme asiaa, jotka on hyvä tietää ensin:

- Se toimii palauttamalla asennusohjelman ottaman perus-[tilannekuvan](48-system-snapshots.md), joten se on saatavilla vain Omarchy ISO:sta asennetuilla koneilla.
- Tehdasasetusten palautus ei ole turvallinen tyhjennys. Salaamattomalla asemalla se poistaa tiedostosi, ja salatulla asemalla se vaihtaa salasanan salaamatta uudelleen sitä, mikä siellä oli. Jos tiedot olivat arkaluonteisia, käytä aseman valmistajan turvallista tyhjennysmenettelyä ennen uudelleenasennusta ja koneen luovuttamista.
- Jos otit Secure Bootin käyttöön, [poista se käytöstä](#turn-off-secure-boot) ennen palautusta. Kone, joka siirrettiin systemd-bootiin Secure Bootia varten, palaa alkuperäiseen käynnistyslataajaansa, joten sen seuraava omistaja määrittää Secure Bootin alusta alkaen.

## Allekirjoitusavaimet

Jokainen Omarchy ISO ja paketti on allekirjoitettu, joten voit tarkistaa, että lataamasi on Omarchyn julkaisemaa. Julkinen avain kaikille ISO-allekirjoituksille ja Omarchy-varaston paketeille on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([tarkista openpgp.orgissa](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketti `omarchy/omarchy-keyring` sisältää sen myös, ja sen kautta mahdollinen tuleva avaimen vaihto tavoittaa koneesi.

Löydät minkä tahansa ISO-julkaisun allekirjoituksen lisäämällä `.sig` sen URL-osoitteeseen, kuten `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` tai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kiinan version ISO:t alkavat sen sijaan `omarchy-cn`-alkuisesti, kuten `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot saa tietokoneesi tarkistamaan, että käynnistyslataaja (pieni ohjelma, joka käynnistää Omarchyn) ja ydin on allekirjoitettu ennen niiden käynnistämistä, joten mikään peukaloitu ei voi latautua käynnistyksessä. Et tarvitse sitä jokapäiväiseen käyttöön, mutta jotkin pelit tarvitsevat, kuten [Fortnite](23-gaming.md#fortnite).

Se toimii useimmissa Intel- ja AMD-tietokoneissa sekä UEFI ARM64 -koneissa, joissa on TPM 2.0, ARM SMMU ja allekirjoitettu ARM64-ydin (`linux-omarchy-efi-signed`, kuten tuetut Snapdragon-kannettavat). Sitä ei ole saatavilla Maceissa, Raspberry Pi:ssä, Steam Deckissä, HP ZBook Ultra G3a 16:ssa tai ARM-koneissa, joissa ei ole TPM 2.0:aa tai UEFI Secure Boot -avainten hallintaa. ZBook tarvitsee unen kiertotavan, joka on ristiriidassa Secure Bootin kanssa.

Helpoin tapa määrittää se on Omarchy-valikon _Asetukset > Tietoturva > Secure Boot_ (`Super + Space`), joka opastaa sinut asennuksen läpi ja avautuu uudelleen jokaisen uudelleenkäynnistyksen jälkeen. Jos kyseistä valikkokohtaa ei ole, Secure Boot ei ole saatavilla tässä asennuksessa. Alla olevat vaiheet ovat sama asia käsin tehtynä. MSI-levyillä tarkista myös laiteohjelmiston esiasetus kohdan [Secure Bootin ottaminen käyttöön](#turn-on-secure-boot) vaiheessa 4.

Useita vaiheita tapahtuu UEFI-asetuksissasi, laiteohjelmiston asennusnäytössä, jota kutsuttiin aiemmin BIOSiksi. `systemctl reboot --firmware-setup` käynnistyy uudelleen suoraan siihen.

### Ennen kuin aloitat

Tiedä, mistä luovut:

- Lepotila ei toimi, kun Secure Boot on päällä.
- Joitakin vanhempia tilannekuvia ei voi palauttaa.

Tarkista sitten jokainen näistä:

- **Windows ja BitLocker?** [Keskeytä BitLocker](#windows-and-bitlocker) ennen kuin muutat mitään UEFI-asetuksissasi.
- **Ajan tasalla?** Suorita `omarchy update` ja käynnistä uudelleen, jos se pyytää sinua tekemään niin.
- **TPM 2.0 ja IOMMU päällä?** Ota UEFI-asetuksissasi käyttöön **TPM 2.0**, tietokoneesi turvapiiri (jota kutsutaan usein nimellä Intel PTT tai AMD fTPM), ja **IOMMU**, joka rajaa, mitä laitteet voivat tavoittaa muistissa (Intel VT-d tai AMD-Vi).
- **Voitko tyhjentää Secure Boot -avaimet?** UEFI-asetustesi on annettava sinun tehdä se. Jotkin kannettavat, kuten monet Razer Bladet, eivät anna, eivätkä voi vielä käyttää Secure Bootia.
- **Vielä Liminessa MBR-levyllä?** Ennen kuin Omarchy voi vaihtaa systemd-bootiin Secure Bootia varten, EFI-järjestelmäosion sisältävän levyn on käytettävä GPT:tä. Vaihto pysähtyy ennen muutosten tekemistä, jos se löytää MBR:n (`dos`).
- **Mikä käynnistyslataaja?** Suorita `omarchy boot backend`. Jos se sanoo `limine`, sinun on käytettävä valikkoa alla olevien vaiheiden sijaan, koska se siirtää tietokoneesi ensin systemd-bootiin, Secure Bootin tarvitsemaan käynnistyslataajaan. Se vaatii kaksi uudelleenkäynnistystä eikä sitä voi peruuttaa. Siirto poistaa vanhemmat tilannekuvasi, ja Windows saattaa pudota käynnistysvalikosta, joten varmista, että tietokoneesi oma käynnistysvalikko voi käynnistää Windowsin ennen kuin aloitat.

### Secure Bootin ottaminen käyttöön

1. Tarkista, onko tietokoneesi valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jos se ei tulosta mitään, olet valmis. Jos se ilmoittaa ongelmasta, korjaa se (katso [Vianmääritys](#troubleshooting)) ja suorita tarkistus uudelleen.

2. Jos olet jo määrittänyt Omarchy Secure Bootin ja säilyttänyt sen avaimet tai hallitset avaimiasi `sbctl`:llä, siirry vaiheeseen 3. Jos luotat muihin mukautettuihin Secure Boot -avaimiin, pysähdy tähän ja tarkista asia avaimia hallitsevalta taholta. Niiden tyhjentäminen voi estää toista käyttöjärjestelmää käynnistymästä. Muussa tapauksessa käynnistä uudelleen UEFI-asetuksiisi komennolla `systemctl reboot --firmware-setup`, tyhjennä kaikki Secure Boot -avaimet alla olevan taulukon mukaisesti ja tallenna ja poistu sitten.

3. Takaisin Omarchyssa, rekisteröi Secure Boot -avaimet:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14:ssä käynnistä uudelleen suoraan UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** arvoon **Enabled** ennen Omarchyn käynnistämistä. Ensimmäisellä käynnistyksellä heti **Clear All Secure Boot Keys** -toiminnon jälkeen HP:n laiteohjelmisto voi pyyhkiä juuri rekisteröidyt avaimet kerran (vaikka siirtyisit UEFIin suoraan); jos UEFI näyttää edelleen **Platform Key: Not Enrolled**, poistu tallentamatta, rekisteröi vielä kerran ja ota sitten **Secure Boot** käyttöön UEFI:ssa. Muissa malleissa käynnistä uudelleen normaalisti.

4. Useimmat tietokoneet ottavat Secure Bootin käyttöön itse tämän jälkeen. Jos omasi ei tee niin, ota se käyttöön UEFI-asetuksissasi. ASUS-levyillä aseta myös **OS Type** arvoon **Windows UEFI Mode**.

   MSI-levyillä, jos UEFI-asetuksissasi on **Secure Boot Preset** -vaihtoehto, varmista, että se on asetettu arvoon **Maximum Security**, vaikka Secure Boot olisi käynnistynyt automaattisesti. Tee tämä ennen BitLockerin jatkamista, jos keskeytit sen. **Hardware/OS Compatibility** -esiasetus voi sallia käynnistyskomponentteja, jotka eivät läpäise allekirjoitustarkistuksia.

5. Tarkista, että se toimii. Jokaisen rivin pitäisi sanoa `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jos keskeytit BitLockerin, käynnistä Windowsiin ja [ota se takaisin käyttöön](#windows-and-bitlocker).

### Secure Boot -avainten tyhjentäminen

Valitse vaihtoehto, joka tyhjentää **kaikki** avaimet. Älä valitse **Restore Factory Keys**, **Reset All Keys** tai **Reset BIOS Defaults**. Valikoiden nimet vaihtelevat mallien välillä, joten tarkista tietokoneesi käyttöopas, jos et löydä sitä.

| Merkki | Mistä se löytyy |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ota käyttöön **Custom Mode** ja sitten **Delete All Keys**. Jätä Custom Mode päälle. Malleissa, joissa on InsydeH2O _Security_ -valikko (kuten XPS 13 DX13260), aseta **Secure Boot** arvoon **Enabled**, **Select Secure Mode** arvoon **Audit Mode** ja ota sitten kohdassa _Expert Key Management_ käyttöön **Custom Mode** ja aseta **Delete all Keys** arvoon **YES**; hyväksy uudelleenkäynnistyksessä näkyvä vahvistuskoodi. Katso [Vianmääritys](#troubleshooting). Jos näyttö pysyy mustana käynnistyksessä sen jälkeen pöytäkoneessa, jossa on näytönohjain, kytke näyttö sen sijaan emolevyyn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Joissakin malleissa **Reset to Setup Mode** ei tyhjennä niitä kaikkia. |
| **ASUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom** ja sitten _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, poista käytöstä **Provision Factory Default Keys** ja sitten _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom** ja sitten _Key Management > Reset to Setup Mode_. Vastaa ei, jos se tarjoaa **Reset without saving** -vaihtoehtoa. |
| **ASRock** | _Security > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom** ja sitten _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (tai _Boot Options_ OmniBookissa): **Clear All Secure Boot Keys** ja vahvista sitten uudelleenkäynnistyksen yhteydessä. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jätä **Enforce Secure Boot** päälle. |

### Windows ja BitLocker

BitLocker on Windowsin levyn salaus, ja se voi vaatia palautusavaintaan, kun käynnistysasetukset muuttuvat. Joten jos käytät myös Windowsia BitLockerin kanssa, keskeytä se, kun määrität Secure Bootia. (Keskeyttäminen riittää tässä. Omarchyn asentaminen Windowsin rinnalle on eri asia: sitä varten BitLocker on [poistettava kokonaan käytöstä](04-dual-boot-install.md#bitlocker).)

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

4. Jos keskeytit BitLockerin, käynnistä Windowsiin ja [ota se takaisin käyttöön](#windows-and-bitlocker).

### Vianmääritys

| Ongelma | Korjaus |
|---|---|
| Tarkistus mainitsee DKMS-moduulit | DKMS-moduulit ovat ajureita, jotka tietokoneesi rakensi itse, eikä Secure Boot voi ladata niitä. Poista sen nimeämä `-dkms`-paketti ja sen jäljelle jäänyt kansio kansiossa `/var/lib/dkms` tai korvaa se Omarchyn allekirjoitetulla versiolla, kuten `linux-omarchy-nvidia-open` paketille `nvidia-open-dkms`. Xbox-ohjaimia varten suorita `omarchy install gaming xbox-controllers`. Allekirjoitetut ajurit edellyttävät, että `linux-omarchy` on ainoa ytimenäsi, eikä sitä ole estetty päivityksistä. |
| TPM 2.0 puuttuu | Ota käyttöön **TPM 2.0** (Intel PTT tai AMD fTPM) UEFI-asetuksissasi. Jos PCR-pankkiasetus on olemassa, valitse **SHA-256**. |
| IOMMU ei ole saatavilla | Ota käyttöön **Intel VT-d** tai **AMD-Vi** UEFI-asetuksissasi. |
| `iommu.passthrough=0 missing or overridden` | Suorita `sudo omarchy boot rebuild` ja käynnistä uudelleen. |
| `immutable`-avainvirhe rekisteröinnin aikana | Laiteohjelmistosi on saattanut tyhjentää vain yhden avaimen. Jos määrität uusia avaimia, käytä vaihtoehtoa, joka tyhjentää **kaikki** Secure Boot -avaimet. |
| Asennus pyytää jatkuvasti tyhjentämään avaimet, tai UEFI tarjoaa vain **Audit Mode** -tilan | Viallisessa Dell-laiteohjelmistossa tyhjennä kaikki Secure Boot -avaimet ja valitse UEFI:ssa **Audit Mode**. XPS 13 DX13260 InsydeH2O -laiteohjelmistossa (_Security_-välilehti) aseta **Secure Boot** arvoon **Enabled**, **Select Secure Mode** arvoon **Audit Mode** ja aseta sitten kohdassa _Expert Key Management_ **Custom Mode** arvoon **Enabled** ja **Delete all Keys** arvoon **YES** ja hyväksy uudelleenkäynnistyksessä näkyvä vahvistuskoodi. Secure Bootin pakotus pysyy pois päältä, kun laiteohjelmisto on Audit Mode -tilassa. Käynnistä Omarchy ja avaa _Asetukset > Tietoturva > Secure Boot_. Valitse **Re-enroll Secure Boot keys**, jos sitä tarjotaan, vahvista sitten **Enable Secure Boot now?** ja noudata ohjatun toiminnon uudelleenkäynnistysohjeita. |
| `SecureBoot=0` uudelleenkäynnistyksen jälkeen | Ota käyttöön **Secure Boot** UEFI-asetuksissasi. ASUS-levyillä aseta myös **OS Type** arvoon **Windows UEFI Mode**. |
| `extra signature` -virhe | Toinen työkalu, kuten `sbctl sign`, on allekirjoittanut Omarchyn käynnistystiedostot uudelleen. Suorita `sudo omarchy boot secure status` ja käytä `sudo sbctl remove-file <path>` jokaiselle `sbctl tracking` -rivillä luetellulle polulle. Jos virhe nimeää ytimen, asenna se uudelleen komennolla `sudo pacman -S linux-omarchy`. Jos se nimeää lataajan, suorita `sudo pacman -S systemd-boot-omarchy-signed`. Suorita sitten `sudo omarchy boot rebuild`. Älä käytä `sbctl sign` -komentoa Omarchyn tiedostoihin. |
| Tehdasasetusten palautus tai tilannekuvan palautus kieltäytyy toimimasta | [Poista Secure Boot käytöstä](#turn-off-secure-boot) ensin. |
