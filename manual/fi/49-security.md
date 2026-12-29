# Turvallisuus

Omarchy suhtautuu turvallisuuteen erittäin vakavasti. Tämän on tarkoitus olla käyttöjärjestelmä, jolla voit tehdä _Real Work_ -työtä _Real World_ -maailmassa, jossa kannettavan katoaminen ei voi johtaa turvallisuushätätilanteeseen. Valmiina, ilman että sinun tarvitsee määrittää mitään:

- **Nykyinen Omarchy ISO salaa järjestelmäsi ja tiedostosi.** Se käyttää LUKS:ia, tavallista Linuxin levyn salausta. Levysalasanasi suojaa tiedostojasi, jos tietokoneesi katoaa tai varastetaan. Vanhemmat asennukset on saatettu määrittää ilman salausta.
- **Palomuuri on päällä.** Kaikki saapuva liikenne estetään lukuun ottamatta sitä vähää, mitä kotiverkko tarvitsee. Katso [palomuuri](#the-firewall).
- **Turvallisuuskorjaukset saapuvat nopeasti.** Arch, jakelu, johon Omarchy perustuu, on rolling-jakelu, joten korjaus mihin tahansa haavoittuvuuteen on saatavilla heti, kun se on paketoitu. Suorita `omarchy update`, niin sinulla on se.
- **Ohjelmistosi tulee lyhyeltä lähdelistalta.** Katso [mistä ohjelmistosi tulee](#where-your-software-comes-from).

Tämän luvun loppuosa käsittelee sitä, mitä voit muuttaa: salasanojasi, sitä, milloin kone pyytää niitä, sitä, miten kone luovutetaan eteenpäin, ja Secure Bootia. Sormenjälki- ja FIDO2-kirjautumisesta katso [laitteistotodennus](38-hardware-authentication.md).

## Salasanojesi vaihtaminen

Salatussa asennuksessa on kaksi salasanaa: yksi avaa aseman lukituksen käynnistyksessä, toinen on kirjautumista ja `sudo`-komentoa varten. Asennus tekee niistä samat, ja _Update > Password_ Omarchy-valikossa (`Super + Space`) vaihtaa molemmat yhdessä, joten ne pysyvät samoina. Se pyytää nykyisen aseman salasanan, sitten uuden, vaihtaa aseman salasanan ja asettaa sitten kirjautumissalasanasi vastaamaan sitä.

- Koneessa, jossa ei ole aseman salausta, se vaihtaa vain kirjautumissalasanasi.
- Jos vaihto keskeytyy, suorita _Update > Password_ uudelleen. Se pyytää salasanaa, joka avaa aseman lukituksen nyt, viimeistelee vaihdon ja asettaa kirjautumissalasanasi siihen.
- Vaihtaaksesi toisen salatun aseman salasanan, suorita `omarchy drive password` päätteessä.

## Salasanaton sudo

Joskus haluat `sudo`-komennon lopettavan kysymisen, useimmiten silloin, kun AI-agent tekee pitkän pätkän järjestelmätyötä puolestasi. _Setup > Security > Passwordless Sudo_ ottaa sen käyttöön, ja se pysyy päällä, myös uudelleenkäynnistysten yli, kunnes poistat sen käytöstä. Varoituskuvake, useimmissa teemoissa punainen, istuu muiden ilmaisimien vieressä yläpalkissa koko ajan. Napsauta sitä tai suorita komento uudelleen poistaaksesi salasanattoman sudon käytöstä. Päätteestä se on `omarchy security passwordless sudo`.

Jos komento ilmoittaa valtuutus- tai siivousvirheestä, korjaa se ennen kuin yrität uudelleen: virhe ei tarkoita, että salasanaton sudo on pois päältä.

Ole tämän kanssa selväjärkinen: kun se on päällä, kaikki käyttäjänäsi toimiva voi tehdä mitä tahansa pääkäyttäjänä ilman, että siltä kysytään. Se on koko tarkoitus, ja se on myös koko riski.

## Levyn lukitus

Tietokoneessa, jossa on TPM 2.0 -turvapiiri, _Setup > Security > Disk Lock_ sitoo salatun levysi tähän tietokoneeseen. Kirjoitat edelleen saman levysalasanan käynnistyksessä, mutta se toimii vain yhdessä piirin kanssa, joten joku, joka ottaa levyn ulos tai kopioi sen, ei voi avata sitä pelkällä salasanalla. Uusi asennus ottaa tämän normaalisti käyttöön itse, kun tietokone tukee sitä, mutta jättää sen pois päältä salatulta levyltä, jonka valmistelit itse.

Sen käyttöönotto antaa sinulle palautusavaimen, ellei levyllä jo ole sellaista. Tallenna se salasananhallintaasi: se avaa levyn, jos piiri koskaan nollataan tai vaihdetaan. Valitse Disk Lock uudelleen poistaaksesi sen käytöstä, mikä sinun tulisi tehdä ennen levyn siirtämistä toiseen tietokoneeseen tai emolevyn vaihtamista. Päätteessä `omarchy security tpm` tekee saman.

## Salasanaton kirjautuminen

Joidenkin koneiden on käynnistyttävä ilman, että kukaan on paikalla kirjoittamassa levysalasanaa: etäkone, kotipalvelin tai kone, jonka olet luovuttanut agentille. _Setup > Security > Passwordless Login_ sijoittaa avaimen, joka avaa levyn lukituksen, käynnistyskuvaan, joten kone käynnistyy suoraan työpöydällesi. Unesta herääminen lakkaa myös kysymästä salasanaasi. Se pysyy päällä, yläpalkissa olevan varoituskuvakkeen kanssa, kunnes napsautat kyseistä kuvaketta tai suoritat sen uudelleen poistaaksesi sen käytöstä, mikä poistaa avaimen levyltä.

Kun se on päällä, salaus ei enää suojaa konetta siltä, joka sen ottaa: avain kulkee sen mukana. Ota se käyttöön vain niin pitkäksi aikaa kuin tarvitset sitä. (Tällaisten koneiden valvomattomista asennuksista katso [valvomattomat asennukset](06-unattended-installs.md).)

## SSH-avaimet

Jokaisella tietokoneella, jossa on TPM, useimpiin kannettaviin vuodesta 2016 lähtien sisäänrakennettu turvapiiri, voi olla oma SSH-avain, sidottuna kyseiseen piiriin. Mitään salaista ei koskaan kopioida tietokoneidesi välillä, ja kannettavan menettäminen tarkoittaa yhden avaimen poistamista. Suorita `omarchy security ssh key` nähdäksesi tämän tietokoneen julkisen avaimen. Ensimmäisellä kerralla se luo sellaisen.

Avain toimii ilman tunnuslausetta tai kehotetta, ja sen tiedosto on hyödytön millä tahansa muulla koneella, joten sitä ei voi kopioida pois ja käyttää muualla. Ohjelma, joka toimii sinuna tällä tietokoneella, voi silti käyttää sitä toimiessaan. TPM-avaimet ovat ECDSA, eivät Ed25519, minkä sekä GitHub että OpenSSH hyväksyvät.

Tietokone ilman TPM:ää, kuten Apple Silicon Mac, ei saa Omarchylta avainta. Tuo oma, tunnuslauseen kanssa.

Käyttääksesi avainta tietokoneidesi välillä, kirjaudu sisään komennolla `gh auth login`, jotta Publish ja Revoke näkyvät SSH-valikossa.

1. Valitse _Setup > Security > SSH > Publish Key to GitHub_ jokaisella tietokoneella tai suorita `omarchy security ssh publish`. Se luo avaimen, jos sellaista ei vielä ole, kopioi sen ja avaa GitHubin sivun sen lisäämistä varten. Nimeä se tietokoneen nimellä, jotta voit erottaa ne toisistaan. Se myös antaa sinun suorittaa `git push` SSH:n kautta.
2. Tietokoneella, johon haluat kirjautua, valitse _Setup > Security > SSH > Allow Logins_ ja valitse hakea avaimesi GitHubista.
3. Kun lisäät tai poistat tietokoneen käytöstä, valitse _Setup > Security > SSH > Sync Keys from GitHub_ (tai suorita `omarchy security ssh sync`) niillä, joihin kirjaudut. Se lisää sen jälkeen julkaistut avaimet ja poistaa ne, jotka olet poistanut GitHubista. Käsin lisäämäsi avaimet jätetään rauhaan. Jokainen tili on kiinnitetty GitHub-tilinsä ID:hen, joten jos joku muu koskaan ottaa käyttäjänimesi haltuunsa, synkronointi kieltäytyy sen sijaan, että päästäisi heidän avaimensa sisään. Kun olet nimennyt oman tilisi uudelleen, synkronoi uusi nimi.

Poistaaksesi tietokoneen käytöstä tai katkaistaksesi kadottamasi tietokoneen, valitse _Setup > Security > SSH > Revoke Key on GitHub_ (tai suorita `omarchy security ssh revoke`). Se avaa GitHubin sivun avaimistasi ja näyttää tämän tietokoneen sormenjäljen, jotta voit poistaa oikean, ja synkronoi sitten vaiheen 3 mukaisesti. Jos poistat viimeisen avaimen GitHub-tililtäsi, synkronointi kieltäytyy sen sijaan, että lukitsisi sinut ulos, joten poista sen `github:`-rivi tiedostosta `~/.ssh/authorized_keys` käsin.

Jos jokaisella synkronoidun tilin avaimella on jo paikallisia SSH-rajoituksia, synkronointi kirjaa sen GitHub-tilin ID:n `# omarchy-ssh-sync`-kommenttiin tiedostossa `~/.ssh/authorized_keys`. Poista kyseinen kommentti lopettaaksesi synkronoinnin säilyttäen samalla rajoitetut avaimesi.

GitHub poistaa avaimet, joita ei ole käytetty sen kanssa vuoteen. Tietokone, joka kirjautuu vain muihin tietokoneisiisi, putoaa pois tuolla tavalla, ja seuraava synkronointi poistaa sen pääsyn.

## SSH-agent

Tietokoneella, jossa on TPM, Omarchy ajaa SSH-agenttia valmiina: TPM-agenttia, joka pitää hallussaan tämän tietokoneen avainta. Muut avaimet, jotka lisäät komennolla `ssh-add`, siirtyvät OpenSSH:n omaan agenttiin sen takana, joten yksi agentti palvelee molempia, ja kirjoitat avaimen tunnuslauseen kerran kirjautumista kohden.

Jos määritit vanhemman gcr-agentin aiemmin, Omarchy jätti sen rauhaan. Valitse _Setup > Security > SSH > Switch to TPM_ siirtyäksesi, ja kirjaudu sitten ulos ja takaisin sisään. Se luo tämän tietokoneen avaimen, ja jos `~/.ssh/config` lähettää ssh:n gcr:lle, se osoittaa kyseisen rivin TPM-agenttiin ja säilyttää vanhan tiedoston nimellä `~/.ssh/config.bak`. Suorita `ssh-add path/to/private-key` jokaisen kirjautumisen jälkeen avataksesi avaimen lukituksen, jonka gcr avasi avaimenperästäsi.

Jos käytät 1Passwordia SSH:hon, sen `IdentityAgent`-rivi tiedostossa `~/.ssh/config` lähettää ssh:n tämän tietokoneen avaimen ohi, ja `omarchy security ssh key` sanoo niin. Poista kyseinen rivi käyttääksesi TPM-avainta tai säilytä molemmat: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` näyttää, miten TPM-agentti saa yhteyden myös 1Passwordin avaimiin.

## Palomuuri

Palomuuri on oletuksena päällä ja estää kaiken saapuvan liikenteen, muutamin poikkeuksin:

| Sallittu sisään | Miksi |
| --- | --- |
| Portti 53317 | [LocalSend](https://localsend.org/) tiedostonjako |
| Multicast DNS (portti 5353) | Antaa tulostimien ja muiden verkkosi laitteiden löytää toisensa. Se myös ilmoittaa tietokoneesi nimen siellä. |
| Ping, DHCP ja UPnP discovery | UFW:n tavalliset sallimiset, mukaan lukien osoitteen saaminen reitittimeltäsi |
| DNS-kyselyt Docker-säiliöistä | Hyväksytään vain Dockerin siltaosoitteessa (172.17.0.1), tietokoneen omalla resolverilla, yksityisiltä osoitealueilta, jotka Docker antaa säiliöilleen |

Kaksi muuta asiaa on lukittu, joiden saattaisit odottaa olevan auki:

- **SSH on pois päältä**, kunnes otat sen käyttöön kautta _Setup > Security > SSH > Allow Logins_, joka valtuuttaa SSH-avaimesi, poistaa salasanakirjautumiset käytöstä ja vasta sitten avaa portin 22 (nopeusrajoitettu raa'an voiman hyökkäyksiä vastaan). _Stop Logins_ samassa valikossa poistaa sen taas käytöstä.
- **Docker ei voi avata portteja maailmalle vahingossa.** Omarchy käyttää [ufw-docker](https://github.com/chaifeng/ufw-docker)-määritystä pitääkseen säiliösi paljastumattomina.

## Mistä ohjelmistosi tulee

Oletuksena Omarchy luottaa vain paketteihin Archin omista core/extra/multilib-varastoista (ARM-koneilla Arch Linux ARM:n) ja omaan Omarchy Package Repository -varastoonsa. Voit asentaa ohjelmistoja AUR:sta, mutta perusasennus ei tee niin. Vain muutamat valinnaiset asennukset, kuten kolmannen osapuolen selaimet, hakevat AUR:sta.

Omarchyn jakeluinfrastruktuuri (ISO:t, Omarchy-paketit, Arch-peili) isännöidään Cloudflaren CDN:ssä, sen DDoS-suojauksen takana, mikä pitää sen saatavilla. Kaikki on allekirjoitettu, katso [allekirjoitusavaimet](#signing-keys).

## Jo käyttämäsi koneen luovuttaminen eteenpäin

Jos luovutat koneesi jollekulle muulle, sinun ei tarvitse asentaa sitä uudelleen. Suorita _Remove > Factory Reset_ Omarchy-valikossa, kirjoita `reset` vahvistaaksesi, syötä aseman salaussalasanasi, jos sitä pyydetään, ja käynnistä uudelleen.

Se pyyhkii jokaisen käyttäjätilin ja kaiken hakemistossa `/home`, heittää pois kaikki paketit ja järjestelmämuutokset, jotka teit asennuksen jälkeen, ja tyhjentää koneen identiteetin: verkkoyhteydet, isäntäavaimet ja kaiken. Se, mikä käynnistyy, on ensimmäisen käynnistyksen ohjattu asennus, valmiina uudelle omistajalleen syöttämään oman nimensä ja salasanan, joka myös avaa aseman lukituksen, jos se on salattu.

Kolme asiaa, jotka on hyvä tietää ensin:

- Se toimii palauttamalla peruslinjan [tilannekuvan](48-system-snapshots.md), jonka asennusohjelma ottaa, joten se on saatavilla vain koneilla, jotka on asennettu Omarchy ISO:sta.
- Tehdasasetusten palautus ei ole turvallinen pyyhintä. Salaamattomalla asemalla se poistaa tiedostosi, ja salatulla se vaihtaa salasanan salaamatta uudelleen sitä, mitä siellä oli. Jos tiedot olivat arkaluonteisia, käytä aseman valmistajan turvallista pyyhintämenettelyä ennen uudelleenasennusta ja koneen luovuttamista.
- Jos otit Secure Bootin käyttöön, [poista se käytöstä](#turn-off-secure-boot) ennen palautusta. Kone, joka siirrettiin systemd-bootiin Secure Bootia varten, palaa alkuperäiseen käynnistyslataajaansa, joten sen seuraava omistaja määrittää Secure Bootin alusta alkaen.

## Allekirjoitusavaimet

Jokainen Omarchy ISO ja paketti on allekirjoitettu, joten voit tarkistaa, että lataamasi on se, mitä Omarchy julkaisi. Julkinen avain kaikille ISO-allekirjoituksille ja Omarchy-varaston paketeille on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([vahvista openpgp.orgissa](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketti `omarchy/omarchy-keyring` sisältää sen myös, ja sen kautta mahdollinen tuleva avaimen vaihto tavoittaa koneesi.

Löydät allekirjoituksen mille tahansa ISO-julkaisulle lisäämällä `.sig` sen URL-osoitteeseen, kuten `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` tai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kiinan version ISO:t alkavat sen sijaan nimellä `omarchy-cn`, kuten `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot saa tietokoneesi tarkistamaan, että käynnistyslataaja (pieni ohjelma, joka käynnistää Omarchyn) ja kernel on allekirjoitettu, ennen kuin se käynnistää ne, joten mikään peukaloitu ei voi latautua käynnistyksessä. Et tarvitse sitä jokapäiväiseen käyttöön, mutta jotkin pelit tarvitsevat, kuten [Fortnite](23-gaming.md#fortnite).

Se toimii useimmissa Intel- ja AMD-PC:issä ja UEFI ARM64 -koneissa, joissa on TPM 2.0, ARM SMMU ja allekirjoitettu ARM64-kernel (`linux-omarchy-efi-signed`, kuten tuetut Snapdragon-kannettavat). Se ei ole saatavilla Maceissa, Raspberry Pi:ssä, Steam Deckissä tai ARM-koneissa, joissa ei ole TPM 2.0:aa tai UEFI Secure Boot -avainten hallintaa.

Helpoin tapa määrittää se on _Setup > Security > Secure Boot_ Omarchy-valikossa (`Super + Space`), joka opastaa sinut asennuksen läpi ja avautuu uudelleen jokaisen uudelleenkäynnistyksen jälkeen. Jos kyseistä valikkokohtaa ei ole siellä, Secure Boot ei ole saatavilla tässä asennuksessa. Alla olevat vaiheet ovat sama asia käsin tehtynä. MSI-levyillä tarkista myös firmware-esiasetus vaiheessa 4 kohdassa [Ota Secure Boot käyttöön](#turn-on-secure-boot).

Useat vaiheet tapahtuvat UEFI-asetuksissasi, firmware-asetusnäytössä, jota aiemmin kutsuttiin BIOSiksi. `systemctl reboot --firmware-setup` käynnistyy uudelleen suoraan siihen.

### Ennen kuin aloitat

Tiedä, mistä luovut:

- Lepotila ei toimi, kun Secure Boot on päällä.
- Joitakin vanhempia tilannekuvia ei voi palauttaa.

Tarkista sitten jokainen näistä:

- **Windows ja BitLocker?** [Keskeytä BitLocker](#windows-and-bitlocker) ennen kuin muutat mitään UEFI-asetuksissasi.
- **Ajan tasalla?** Suorita `omarchy update` ja käynnistä uudelleen, jos se pyytää sinua tekemään niin.
- **TPM 2.0 ja IOMMU päällä?** UEFI-asetuksissasi ota käyttöön **TPM 2.0**, tietokoneesi turvapiiri (usein nimeltään Intel PTT tai AMD fTPM), ja **IOMMU**, joka rajaa, mitä laitteet voivat tavoittaa muistissa (Intel VT-d tai AMD-Vi).
- **Voitko tyhjentää Secure Boot -avaimet?** UEFI-asetustesi on annettava sinun tehdä se. Jotkin kannettavat, kuten monet Razer Bladet, eivät anna, eivätkä voi vielä käyttää Secure Bootia.
- **Vielä Liminessä MBR-levyllä?** Ennen kuin Omarchy voi vaihtaa systemd-bootiin Secure Bootia varten, levyn, jolla EFI-järjestelmäosiosi on, on käytettävä GPT:tä. Vaihto pysähtyy ennen muutosten tekemistä, jos se löytää MBR:n (`dos`).
- **Mikä käynnistyslataaja?** Suorita `omarchy boot backend`. Jos se sanoo `limine`, sinun on käytettävä valikkoa alla olevien vaiheiden sijaan, koska se siirtää tietokoneesi ensin systemd-bootiin, käynnistyslataajaan, jota Secure Boot tarvitsee. Se vaatii kaksi uudelleenkäynnistystä, eikä sitä voi peruuttaa. Siirto poistaa vanhemmat tilannekuvasi, ja Windows saattaa pudota pois käynnistysvalikosta, joten varmista, että tietokoneesi oma käynnistysvalikko voi käynnistää Windowsin, ennen kuin aloitat.

### Ota Secure Boot käyttöön

1. Tarkista, onko tietokoneesi valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jos se ei tulosta mitään, olet valmis. Jos se ilmoittaa ongelmasta, korjaa se (katso [Vianmääritys](#troubleshooting)) ja suorita tarkistus uudelleen.

2. Jos olet jo määrittänyt Omarchy Secure Bootin ja säilyttänyt sen avaimet tai hallitset avaimiasi komennolla `sbctl`, siirry vaiheeseen 3. Jos luotat muihin mukautettuihin Secure Boot -avaimiin, pysähdy tähän ja tarkista niiden avainten hallinnoijalta. Niiden tyhjentäminen voi estää toista käyttöjärjestelmää käynnistymästä. Muussa tapauksessa käynnistä uudelleen UEFI-asetuksiisi komennolla `systemctl reboot --firmware-setup`, tyhjennä kaikki Secure Boot -avaimet alla olevan taulukon mukaisesti ja tallenna ja poistu sitten.

3. Takaisin Omarchyssa, kirjaa Secure Boot -avaimet:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 -koneessa käynnistä uudelleen suoraan UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** tilaan **Enabled** ennen Omarchyn käynnistämistä. Ensimmäisellä käynnistyksellä heti **Clear All Secure Boot Keys** -toiminnon jälkeen HP firmware voi pyyhkiä juuri kirjatut avaimet kerran (myös silloin, kun siirryt UEFIin suoraan); jos UEFI näyttää edelleen **Platform Key: Not Enrolled**, poistu tallentamatta, kirjaa avaimet vielä kerran ja ota sitten **Secure Boot** käyttöön UEFIissa. Muilla malleilla käynnistä uudelleen normaalisti.

4. Useimmat tietokoneet ottavat Secure Bootin käyttöön itse tämän jälkeen. Jos omasi ei tee niin, ota se käyttöön UEFI-asetuksissasi. ASUS-levyillä aseta myös **OS Type** tilaan **Windows UEFI Mode**.

   MSI-levyillä, jos UEFI-asetuksissasi on **Secure Boot Preset** -vaihtoehto, varmista, että se on asetettu tilaan **Maximum Security**, vaikka Secure Boot olisi käynnistynyt automaattisesti. Tee tämä ennen BitLockerin jatkamista, jos keskeytit sen. **Hardware/OS Compatibility** -esiasetus voi sallia käynnistyskomponentteja, jotka epäonnistuvat allekirjoitustarkistuksissa.

5. Tarkista, että se toimii. Jokaisen rivin tulisi sanoa `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jos keskeytit BitLockerin, käynnistä Windows ja [ota se takaisin käyttöön](#windows-and-bitlocker).

### Secure Boot -avainten tyhjentäminen

Valitse vaihtoehto, joka tyhjentää **kaikki** avaimet. Älä valitse **Restore Factory Keys**, **Reset All Keys** tai **Reset BIOS Defaults**. Valikoiden nimet vaihtelevat mallien välillä, joten tarkista tietokoneesi käyttöopas, jos et löydä sitä.

| Brand | Mistä se löytyy |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ota käyttöön **Custom Mode**, sitten **Delete All Keys**. Jätä Custom Mode päälle. Malleissa, joissa on InsydeH2O _Security_ -valikko (kuten XPS 13 DX13260), aseta **Secure Boot** tilaan **Enabled**, **Select Secure Mode** tilaan **Audit Mode**, ota sitten kohdassa _Expert Key Management_ käyttöön **Custom Mode** ja aseta **Delete all Keys** tilaan **YES**; hyväksy mahdollinen vahvistuskoodi, joka näytetään uudelleenkäynnistyksessä. Katso [Vianmääritys](#troubleshooting). Jos näyttö pysyy mustana käynnistyksessä sen jälkeen pöytäkoneessa, jossa on näytönohjain, liitä näyttö sen sijaan emolevyyn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Joissakin malleissa **Reset to Setup Mode** ei tyhjennä niitä kaikkia. |
| **ASUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** tilaan **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: aseta **Secure Boot Mode** tilaan **Custom**, poista käytöstä **Provision Factory Default Keys**, sitten _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** tilaan **Custom**, sitten _Key Management > Reset to Setup Mode_. Vastaa ei, jos se tarjoaa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: aseta **Secure Boot Mode** tilaan **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (tai _Boot Options_ OmniBookissa): **Clear All Secure Boot Keys**, vahvista sitten, kun käynnistät uudelleen. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jätä **Enforce Secure Boot** päälle. |

### Windows ja BitLocker

BitLocker on Windowsin levyn salaus, ja se voi vaatia palautusavaintaan, kun käynnistysmääritys muuttuu. Joten jos käytät myös Windowsia BitLockerin kanssa, keskeytä se, kun määrität Secure Bootia. (Keskeyttäminen riittää tässä. Omarchyn asentaminen Windowsin rinnalle on eri asia: sitä varten BitLocker on [poistettava käytöstä kokonaan](04-dual-boot-install.md#bitlocker).)

Tallenna ensin 48-numeroinen palautusavaimesi jonnekin muualle kuin tähän tietokoneeseen. Sitten, ennen kuin muutat mitään UEFI-asetuksia, avaa pääte järjestelmänvalvojana Windowsissa ja suorita:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kun olet valmis ottamaan BitLockerin takaisin käyttöön, käynnistä Windows tietokoneesi omasta käynnistysvalikosta ja suorita tämä järjestelmänvalvojan päätteessä.

```powershell
manage-bde -protectors -enable C:
```

### Poista Secure Boot käytöstä

1. Jos käytät Windowsia BitLockerin kanssa, [keskeytä se](#windows-and-bitlocker) ensin.
2. Käynnistä uudelleen UEFI-asetuksiisi komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** tilaan **Disabled**.
3. Takaisin Omarchyssa, suorita:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jos keskeytit BitLockerin, käynnistä Windows ja [ota se takaisin käyttöön](#windows-and-bitlocker).

### Vianmääritys

| Ongelma | Korjaus |
|---|---|
| Tarkistus mainitsee DKMS-moduulit | DKMS-moduulit ovat ajureita, jotka tietokoneesi rakensi itse, eikä Secure Boot voi ladata niitä. Poista sen nimeämä `-dkms`-paketti ja sen jäljelle jäänyt kansio hakemistossa `/var/lib/dkms` tai korvaa se Omarchyn allekirjoitetulla versiolla, kuten `linux-omarchy-nvidia-open` paketille `nvidia-open-dkms`. Xbox-ohjaimille suorita `omarchy install gaming xbox-controllers`. Allekirjoitetut ajurit edellyttävät, että `linux-omarchy` on ainoa kernelisi eikä sitä pidätetä päivityksistä. |
| TPM 2.0 puuttuu | Ota käyttöön **TPM 2.0** (Intel PTT tai AMD fTPM) UEFI-asetuksissasi. Jos PCR-pankkiasetus on olemassa, valitse **SHA-256**. |
| IOMMU ei ole saatavilla | Ota käyttöön **Intel VT-d** tai **AMD-Vi** UEFI-asetuksissasi. |
| `iommu.passthrough=0 missing or overridden` | Suorita `sudo omarchy boot rebuild` ja käynnistä uudelleen. |
| `immutable`-avainvirhe kirjaamisen aikana | Firmware on saattanut tyhjentää vain yhden avaimen. Jos määrität uusilla avaimilla, käytä vaihtoehtoa, joka tyhjentää **kaikki** Secure Boot -avaimet. |
| Asennus pyytää jatkuvasti tyhjentämään avaimet tai UEFI tarjoaa vain **Audit Mode** | Vaikutuksen alaisessa Dell firmwaressa tyhjennä kaikki Secure Boot -avaimet ja valitse **Audit Mode** UEFIissa. XPS 13 DX13260 InsydeH2O firmwaressa (_Security_-välilehti) aseta **Secure Boot** tilaan **Enabled**, **Select Secure Mode** tilaan **Audit Mode**, aseta sitten kohdassa _Expert Key Management_ **Custom Mode** tilaan **Enabled** ja **Delete all Keys** tilaan **YES** ja hyväksy uudelleenkäynnistyksessä näytettävä vahvistuskoodi. Secure Bootin pakottaminen pysyy pois päältä, kun firmware on Audit Modessa. Käynnistä Omarchy ja avaa _Setup > Security > Secure Boot_. Valitse **Re-enroll Secure Boot keys**, jos sitä tarjotaan, vahvista sitten **Enable Secure Boot now?** ja noudata ohjatun toiminnon uudelleenkäynnistysohjeita. |
| `SecureBoot=0` uudelleenkäynnistyksen jälkeen | Ota **Secure Boot** käyttöön UEFI-asetuksissasi. ASUS-levyillä aseta myös **OS Type** tilaan **Windows UEFI Mode**. |
| `extra signature` -virhe | Toinen työkalu, kuten `sbctl sign`, on allekirjoittanut uudelleen Omarchyn käynnistystiedostot. Suorita `sudo omarchy boot secure status` ja käytä komentoa `sudo sbctl remove-file <path>` jokaiselle polulle, joka on lueteltu `sbctl tracking` -rivillä. Jos virhe nimeää kernelin, asenna se uudelleen komennolla `sudo pacman -S linux-omarchy`. Jos se nimeää lataajan, suorita `sudo pacman -S systemd-boot-omarchy-signed`. Suorita sitten `sudo omarchy boot rebuild`. Älä käytä komentoa `sbctl sign` Omarchyn tiedostoihin. |
| Tehdasasetusten palautus tai tilannekuvan palautus kieltäytyy toimimasta | [Poista Secure Boot käytöstä](#turn-off-secure-boot) ensin. |
