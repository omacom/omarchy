# Tietoturva

Omarchy suhtautuu tietoturvaan äärimmäisen vakavasti. Tämän on tarkoitus olla käyttöjärjestelmä, jolla voit tehdä _Oikeaa Työtä_ _Oikeassa Maailmassa_, jossa kannettavan kadottaminen ei voi johtaa tietoturvahätätilanteeseen. Valmiina käyttöön, ilman että sinun tarvitsee määrittää mitään:

- **Nykyinen Omarchy ISO salaa järjestelmäsi ja tiedostosi.** Se käyttää LUKS:ia, tavallista Linux-levynsalausta. Levysalasanasi suojaa tiedostojasi, jos tietokoneesi katoaa tai varastetaan. Vanhemmat asennukset on mahdollisesti määritetty ilman salausta.
- **Palomuuri on päällä.** Kaikki saapuva liikenne estetään lukuun ottamatta sitä vähää, mitä kotiverkko tarvitsee. Katso [palomuuri](#the-firewall).
- **Tietoturvakorjaukset saapuvat nopeasti.** Arch, jakelu jolle Omarchy on rakennettu, on jatkuvasti päivittyvä jakelu, joten minkä tahansa haavoittuvuuden korjaus on saatavilla heti, kun se on paketoitu. Aja `omarchy update`, niin saat sen.
- **Ohjelmistosi tulee lyhyeltä lähdelistalta.** Katso [mistä ohjelmistosi tulee](#where-your-software-comes-from).

Tämän luvun loppuosa käsittelee sitä, mitä voit muuttaa: salasanojasi, sitä milloin kone kysyy niitä, miten kone luovutetaan eteenpäin, ja Secure Boot -toimintoa. Sormenjälki- ja FIDO2-kirjautumisesta katso [laitteistotodennus](38-hardware-authentication.md).

## Salasanojen vaihtaminen

Salatussa asennuksessa on kaksi salasanaa: yksi avaa aseman lukituksen käynnistyksessä, toinen on kirjautumista ja `sudo`-käskyjä varten. Asennus tekee niistä samat, ja Omarchy-valikon _Update > Password_ (`Super + Space`) vaihtaa molemmat yhdessä, joten ne pysyvät samoina. Se kysyy nykyisen aseman salasanan, sitten uuden, vaihtaa aseman salasanan ja asettaa sitten kirjautumissalasanasi vastaamaan sitä.

- Koneessa, jossa ei ole aseman salausta, se vaihtaa vain kirjautumissalasanasi.
- Jos vaihto keskeytyy, aja _Update > Password_ uudelleen. Se kysyy salasanaa, joka avaa aseman lukituksen nyt, viimeistelee vaihdon ja asettaa kirjautumissalasanasi siihen.
- Jos haluat vaihtaa toisen salatun aseman salasanan, aja `omarchy drive password` päätteessä.

## Salasanaton sudo

Joskus haluat `sudo`-käskyjen lopettavan kysymisen, useimmiten silloin kun tekoälyagentti tekee pitkän rupeaman järjestelmätyötä puolestasi. _Setup > Security > Passwordless Sudo_ kytkee sen päälle, ja se pysyy päällä, myös uudelleenkäynnistysten yli, kunnes kytket sen pois päältä. Varoituskuvake, useimmissa teemoissa punainen, istuu muiden ilmaisinten vieressä yläpalkissa koko ajan. Napsauta sitä tai aja komento uudelleen kytkeäksesi salasanattoman sudo pois päältä. Päätteestä se on `omarchy security passwordless sudo`.

Jos komento ilmoittaa valtuutus- tai siivousvirheestä, korjaa se ennen uutta yritystä: virhe ei tarkoita, että salasanaton sudo on pois päältä.

Katso tätä silmät auki: kun se on päällä, mikä tahansa käyttäjänäsi ajettava voi tehdä root-käyttäjänä mitä tahansa ilman kysymistä. Se on koko idea, ja se on myös koko riski.

## Levyn lukitus

Tietokoneessa, jossa on TPM 2.0 -turvapiiri, _Setup > Security > Disk Lock_ sitoo salatun levysi tähän tietokoneeseen. Kirjoitat edelleen saman levysalasanan käynnistyksessä, mutta se toimii vain yhdessä piirin kanssa, joten joku, joka irrottaa levyn tai kopioi sen, ei voi avata sitä pelkällä salasanalla. Uusi asennus kytkee tämän normaalisti päälle itsestään, kun tietokone tukee sitä, mutta jättää sen pois päältä itse valmistamaltasi salatulta levyltä.

Sen päälle kytkeminen antaa sinulle palautusavaimen, ellei levyllä jo ole sellaista. Tallenna se salasananhallintaasi: se avaa levyn, jos piiri koskaan nollataan tai vaihdetaan. Valitse Disk Lock uudelleen kytkeäksesi sen pois päältä, mikä sinun pitäisi tehdä ennen levyn siirtämistä toiseen tietokoneeseen tai emolevyn vaihtamista. Päätteessä `omarchy security tpm` tekee saman.

## Salasanaton kirjautuminen

Joidenkin koneiden on käynnistyttävä ilman, että kukaan on paikalla kirjoittamassa levysalasanaa: etäkone, kotipalvelin tai kone, jonka olet luovuttanut agentille. _Setup > Security > Passwordless Login_ sijoittaa käynnistyskuvaan avaimen, joka avaa levyn lukituksen, joten kone käynnistyy suoraan työpöydällesi. Herääminen lepotilasta tai joutilaalta näytöltä lakkaa myös kysymästä salasanaasi, joten sinulta kysytään vain, kun lukitsit näytön itse. Se pysyy päällä, varoituskuvake yläpalkissa, kunnes napsautat sitä kuvaketta tai ajat sen uudelleen kytkeäksesi sen pois päältä, mikä poistaa avaimen levyltä.

Kun se on päällä, salaus ei enää suojaa konetta siltä, joka sen vie: avain kulkee sen mukana. Pidä se päällä vain niin kauan kuin tarvitset sitä. (Tällaisten koneiden koskemattomista asennuksista katso [valvomattomat asennukset](06-unattended-installs.md).)

## SSH-avaimet

Jokaisella tietokoneella, jossa on TPM, useimpiin kannettaviin vuodesta 2016 lähtien sisäänrakennettu turvapiiri, voi olla oma SSH-avaimensa, sidottuna siihen piiriin. Mitään salaista ei koskaan kopioida tietokoneidesi välillä, ja kannettavan kadottaminen tarkoittaa yhden avaimen poistamista. Aja `omarchy security ssh key` nähdäksesi tämän tietokoneen julkisen avaimen. Ensimmäisellä kerralla se luo sellaisen.

Avain toimii ilman salalausetta tai kehotetta, ja sen tiedosto on hyödytön millä tahansa muulla koneella, joten sitä ei voi kopioida pois ja käyttää muualla. Ohjelma, joka ajetaan käyttäjänäsi tällä tietokoneella, voi silti käyttää sitä ajaessaan. TPM-avaimet ovat ECDSA, eivät Ed25519, minkä sekä GitHub että OpenSSH hyväksyvät.

Tietokone ilman TPM:ää, kuten Apple Silicon Mac, ei saa avainta Omarchylta. Tuo omasi, salalauseella.

Jos haluat käyttää avainta tietokoneidesi välillä, kirjaudu sisään komennolla `gh auth login`, jotta Publish ja Revoke näkyvät SSH-valikossa.

1. Valitse jokaisella tietokoneella _Setup > Security > SSH > Publish Key to GitHub_ tai aja `omarchy security ssh publish`. Se luo avaimen, jos sellaista ei vielä ole, kopioi sen ja avaa GitHubin sivun sen lisäämistä varten. Nimeä se tietokoneen nimellä, jotta erotat ne toisistaan. Se myös mahdollistaa `git push` -toiminnon SSH:n kautta.
2. Valitse tietokoneella, johon haluat kirjautua, _Setup > Security > SSH > Allow Logins_ ja valitse avaintesi haku GitHubista.
3. Kun lisäät tai poistat tietokoneen käytöstä, valitse _Setup > Security > SSH > Sync Keys from GitHub_ (tai aja `omarchy security ssh sync`) niillä, joihin kirjaudut. Se lisää sen jälkeen julkaistut avaimet ja poistaa ne, jotka olet poistanut GitHubista. Käsin lisäämäsi avaimet jätetään rauhaan. Jokainen tili on kiinnitetty GitHub-tilinsä tunnukseen, joten jos joku muu koskaan ottaa käyttäjänimesi haltuunsa, synkronointi kieltäytyy sen sijaan, että päästäisi heidän avaimensa sisään. Kun olet nimennyt oman tilisi uudelleen, synkronoi uusi nimi.

Jos haluat poistaa tietokoneen käytöstä tai katkaista kadottamasi yhteyden, valitse _Setup > Security > SSH > Revoke Key on GitHub_ (tai aja `omarchy security ssh revoke`). Se avaa GitHubin avaintesi sivun ja näyttää tämän tietokoneen sormenjäljen, jotta voit poistaa oikean, ja synkronoi sitten kuten vaiheessa 3. Jos poistat GitHub-tilisi viimeisen avaimen, synkronointi kieltäytyy sen sijaan, että lukitsisi sinut ulos, joten poista sen `github:`-rivi tiedostosta `~/.ssh/authorized_keys` käsin.

Jos jokaisella synkronoidun tilin avaimella on jo paikalliset SSH-rajoitukset, synkronointi tallentaa sen GitHub-tilitunnuksen `# omarchy-ssh-sync` -kommenttiin tiedostossa `~/.ssh/authorized_keys`. Poista se kommentti lopettaaksesi synkronoinnin ja säilyttääksesi rajoitetut avaimesi.

GitHub poistaa avaimet, joita ei ole käytetty sen kanssa vuoteen. Tietokone, joka kirjautuu vain muihin tietokoneisiisi, putoaa pois tällä tavalla, ja seuraava synkronointi poistaa sen pääsyn.

## SSH-agentti

Tietokoneella, jossa on TPM, Omarchy ajaa SSH-agenttia valmiina: TPM-agenttia, joka pitää hallussaan tämän tietokoneen avainta. Muut avaimet, jotka lisäät komennolla `ssh-add`, menevät sen takana OpenSSH:n omaan agenttiin, joten yksi agentti palvelee molempia, ja kirjoitat avaimen salalauseen kerran kirjautumista kohden.

Jos määritit vanhemman gcr-agentin aiemmin, Omarchy jätti sen rauhaan. Valitse _Setup > Security > SSH > Switch to TPM_ siirtyäksesi, ja kirjaudu sitten ulos ja takaisin sisään. Se luo tämän tietokoneen avaimen, ja jos `~/.ssh/config` lähettää ssh:n gcr:lle, se osoittaa sen rivin TPM-agenttiin ja säilyttää vanhan tiedoston nimellä `~/.ssh/config.bak`. Aja `ssh-add path/to/private-key` jokaisen kirjautumisen jälkeen avataksesi avaimen, jonka gcr avasi aiemmin avainnipustasi.

Jos käytät 1Passwordia SSH:hen, sen `IdentityAgent`-rivi tiedostossa `~/.ssh/config` lähettää ssh:n tämän tietokoneen avaimen ohi, ja `omarchy security ssh key` sanoo niin. Poista se rivi käyttääksesi TPM-avainta, tai säilytä molemmat: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` näyttää, miten TPM-agentti saa yhteyden myös 1Passwordin avaimiin.

## Palomuuri

Palomuuri on oletuksena päällä ja estää kaiken saapuvan liikenteen, muutamin poikkeuksin:

| Sallittu sisään | Miksi |
| --- | --- |
| Portti 53317 | [LocalSend](https://localsend.org/) tiedostojen jakaminen |
| Multicast DNS (portti 5353) | Antaa verkossasi olevien tulostimien ja muiden laitteiden löytää toisensa. Se myös ilmoittaa tietokoneesi nimen siellä. |
| Ping, DHCP ja UPnP-löytäminen | UFW:n vakiosallinnat, mukaan lukien osoitteen saaminen reitittimeltäsi |
| DNS-kyselyt Docker-säiliöiltä | Hyväksytään vain Docker-siltaosoitteessa (172.17.0.1), tietokoneen omassa nimipalvelun selvittäjässä, niistä yksityisistä osoitealueista, jotka Docker antaa säiliöilleen |

Kaksi muuta asiaa on lukittu, joiden saattaisit odottaa olevan auki:

- **SSH on pois päältä**, kunnes kytket sen päälle kohdasta _Setup > Security > SSH > Allow Logins_, joka valtuuttaa SSH-avaimesi, kytkee salasanakirjautumiset pois päältä ja avaa vasta sitten portin 22 (nopeusrajoitettu raa'an voiman hyökkäyksiä vastaan). Saman valikon _Stop Logins_ kytkee sen taas pois päältä.
- **Docker ei voi avata portteja maailmalle vahingossa.** Omarchy käyttää [ufw-docker](https://github.com/chaifeng/ufw-docker) -määritystä pitääkseen säiliösi paljastumattomina.

## Mistä ohjelmistosi tulee

Oletuksena Omarchy luottaa vain Archin omien core/extra/multilib-pakettivarastojen paketteihin (ARM-koneissa Arch Linux ARM:n) ja omaan Omarchy Package Repository -pakettivarastoonsa. Sisäänrakennetut selaimen ja editorin asentajat käyttävät myös näitä pakettivarastoja. Voit silti asentaa ohjelmistoja AUR:sta kohdalla _Install > AUR_.

Omarchyn jakeluinfrastruktuuri (ISO:t, Omarchy-paketit, Arch-peili) isännöidään Cloudflare CDN:ssä, sen DDoS-suojauksen takana, mikä pitää sen saatavilla. Kaikki on allekirjoitettu, katso [allekirjoitusavaimet](#signing-keys).

## Jo käyttämäsi koneen luovuttaminen eteenpäin

Jos luovutat koneesi jollekulle toiselle, sinun ei tarvitse asentaa sitä uudelleen. Aja Omarchy-valikossa _Remove > Factory Reset_, kirjoita `reset` vahvistaaksesi, syötä aseman salaussalasanasi jos sitä kysytään, ja käynnistä uudelleen.

Se pyyhkii jokaisen käyttäjätilin ja kaiken hakemistossa `/home`, heittää pois kaikki asennuksen jälkeen tekemäsi paketit ja järjestelmämuutokset ja tyhjentää koneen identiteetin: verkkoyhteydet, isäntäavaimet ja kaiken. Se, mikä käynnistyy takaisin, on ensimmäisen käynnistyksen ohjattu asennustoiminto, valmiina uutta omistajaansa varten syöttämään oman nimensä ja salasanan, joka myös avaa aseman lukituksen, jos se on salattu.

Kolme asiaa, jotka on hyvä tietää ensin:

- Se toimii palauttamalla asentajan ottaman peruslinjan [tilannekuvan](48-system-snapshots.md), joten se on saatavilla vain Omarchy ISO:sta asennetuilla koneilla.
- Tehdasasetusten palautus ei ole turvallinen pyyhintä. Salaamattomalla asemalla se poistaa tiedostosi, ja salatulla se vaihtaa salasanan salaamatta uudelleen sitä, mikä siellä oli. Jos tiedot olivat arkaluonteisia, käytä aseman valmistajan turvallista tyhjennysmenettelyä ennen uudelleenasennusta ja koneen luovuttamista.
- Jos kytkit Secure Boot -toiminnon päälle, [kytke se pois päältä](#turn-off-secure-boot) ennen palautusta. Kone, joka siirrettiin systemd-bootiin Secure Boot -toiminnon vuoksi, palaa alkuperäiseen käynnistyslataajaansa, joten sen seuraava omistaja määrittää Secure Boot -toiminnon alusta alkaen.

## Allekirjoitusavaimet

Jokainen Omarchy ISO ja paketti on allekirjoitettu, joten voit tarkistaa, että lataamasi on se, mitä Omarchy julkaisi. Julkinen avain kaikille ISO-allekirjoituksille ja Omarchy-pakettivaraston paketeille on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([vahvista openpgp.org:ssa](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketti `omarchy/omarchy-keyring` sisältää sen myös, ja se on tapa, jolla mahdollinen tuleva avaimen vaihto tavoittaa koneesi.

Löydät minkä tahansa ISO-julkaisun allekirjoituksen lisäämällä `.sig` sen URL-osoitteeseen, kuten `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` tai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kiina-version ISO:t alkavat sen sijaan `omarchy-cn`, kuten `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot saa tietokoneesi tarkistamaan, että käynnistyslataaja (pieni ohjelma, joka käynnistää Omarchyn) ja ydin on allekirjoitettu ennen niiden käynnistämistä, joten mikään peukaloitu ei voi latautua käynnistyksessä. Et tarvitse sitä jokapäiväiseen käyttöön, mutta jotkin pelit tarvitsevat, kuten [Fortnite](23-gaming.md#fortnite).

Se toimii useimmissa Intel- ja AMD-PC:issä sekä UEFI ARM64 -koneissa, joissa on TPM 2.0, ARM SMMU ja allekirjoitettu ARM64-ydin (`linux-omarchy-efi-signed`, kuten tuetut Snapdragon-kannettavat). Se ei ole saatavilla Mac-tietokoneissa, Raspberry Pi:ssä, Steam Deckissä tai ARM-koneissa, joissa ei ole TPM 2.0:aa tai UEFI Secure Boot -avainten hallintaa.

Helpoin tapa määrittää se on Omarchy-valikon _Setup > Security > Secure Boot_ (`Super + Space`), joka opastaa sinut asennuksen läpi ja avautuu uudelleen jokaisen uudelleenkäynnistyksen jälkeen. Jos sitä valikkokohtaa ei ole, Secure Boot ei ole saatavilla tässä asennuksessa. Alla olevat vaiheet ovat sama asia käsin tehtynä. MSI-emolevyillä tarkista myös laiteohjelmiston esiasetus vaiheessa 4 kohdassa [Secure Boot -toiminnon kytkeminen päälle](#turn-on-secure-boot).

Useat vaiheet tapahtuvat UEFI-asetuksissasi, laiteohjelmiston asetusnäytössä, jota aiemmin kutsuttiin BIOS:iksi. `systemctl reboot --firmware-setup` käynnistää uudelleen suoraan siihen.

### Ennen kuin aloitat

Tiedä, mistä luovut:

- Horrostila ei toimi, kun Secure Boot on päällä.
- Joitakin vanhempia tilannekuvia ei voi palauttaa.

Tarkista sitten jokainen näistä:

- **Windows ja BitLocker?** [Keskeytä BitLocker](#windows-and-bitlocker) ennen kuin muutat mitään UEFI-asetuksissasi.
- **Ajan tasalla?** Aja `omarchy update` ja käynnistä uudelleen, jos se pyytää sinua tekemään niin.
- **TPM 2.0 ja IOMMU päällä?** Kytke UEFI-asetuksissasi päälle **TPM 2.0**, tietokoneesi turvapiiri (usein nimeltään Intel PTT tai AMD fTPM), ja **IOMMU**, joka rajaa, mihin laitteet pääsevät muistissa (Intel VT-d tai AMD-Vi).
- **Voitko tyhjentää Secure Boot -avaimet?** UEFI-asetustesi on sallittava se. Jotkin kannettavat, kuten monet Razer Bladet, eivät salli, eivätkä voi vielä käyttää Secure Boot -toimintoa.
- **Vielä Limine ja MBR-levy?** Ennen kuin Omarchy voi vaihtaa systemd-bootiin Secure Boot -toimintoa varten, EFI-järjestelmäosiotasi pitävän levyn on käytettävä GPT:tä. Vaihto pysähtyy ennen muutosten tekemistä, jos se löytää MBR:n (`dos`).
- **Mikä käynnistyslataaja?** Aja `omarchy boot backend`. Jos se sanoo `limine`, sinun on käytettävä valikkoa alla olevien vaiheiden sijaan, koska se siirtää ensin tietokoneesi systemd-bootiin, käynnistyslataajaan, jota Secure Boot tarvitsee. Se vaatii kaksi uudelleenkäynnistystä, eikä sitä voi kumota. Siirto poistaa vanhemmat tilannekuvasi, ja Windows saattaa pudota pois käynnistysvalikosta, joten varmista ennen aloittamista, että tietokoneesi oma käynnistysvalikko voi käynnistää Windowsin.

### Secure Boot -toiminnon kytkeminen päälle

1. Tarkista, onko tietokoneesi valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jos se ei tulosta mitään, olet valmis. Jos se ilmoittaa ongelmasta, korjaa se (katso [Vianmääritys](#troubleshooting)) ja aja tarkistus uudelleen.

2. Jos olet jo määrittänyt Omarchy Secure Boot -toiminnon ja säilyttänyt sen avaimet tai hallitset avaimiasi `sbctl`-työkalulla, ohita vaiheeseen 3. Jos luotat muihin mukautettuihin Secure Boot -avaimiin, lopeta tähän ja tarkista asia siltä, joka hallitsee niitä avaimia. Niiden vaihtaminen voi estää toista käyttöjärjestelmää käynnistymästä. Muussa tapauksessa käynnistä uudelleen UEFI-asetuksiisi komennolla `systemctl reboot --firmware-setup` ja siirry Setup Mode -tilaan noudattamalla alla olevia laiteohjelmistosi vaiheita. Tallenna lopulliset muutoksesi ja käynnistä Omarchy.

3. Takaisin Omarchyssa rekisteröi Secure Boot -avaimet:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 -mallissa käynnistä suoraan uudelleen UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** arvoon **Enabled** ennen Omarchyn käynnistämistä. Ensimmäisellä käynnistyksellä heti kohdan **Clear All Secure Boot Keys** jälkeen HP:n laiteohjelmisto voi pyyhkiä juuri rekisteröidyt avaimet kerran (jopa siirryttäessä suoraan UEFI:in); jos UEFI näyttää edelleen **Platform Key: Not Enrolled**, poistu tallentamatta, rekisteröi vielä kerran ja ota sitten **Secure Boot** käyttöön UEFI:ssa. Muissa malleissa käynnistä uudelleen normaalisti.

4. Useimmat tietokoneet kytkevät Secure Boot -toiminnon päälle itsestään tämän jälkeen. Jos omasi ei kytke, kytke se päälle UEFI-asetuksissasi. ASUS-emolevyillä aseta myös **OS Type** arvoon **Windows UEFI Mode**.

   MSI-emolevyillä, jos UEFI-asetuksissasi on **Secure Boot Preset** -vaihtoehto, varmista, että sen arvoksi on asetettu **Maximum Security**, vaikka Secure Boot olisi kytkeytynyt päälle automaattisesti. Tee tämä ennen BitLockerin jatkamista, jos keskeytit sen. **Hardware/OS Compatibility** -esiasetus voi sallia käynnistyskomponentteja, jotka eivät läpäise allekirjoitustarkistuksia.

5. Tarkista, että se toimii. Jokaisen rivin pitäisi sanoa `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jos keskeytit BitLockerin, käynnistä Windows ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Secure Boot -avainten tyhjentäminen

Käytä laiteohjelmistosi vaiheita siirtyäksesi Setup Mode -tilaan. Muilla merkeillä valitse vaihtoehto, joka tyhjentää **kaikki** Secure Boot -avaimet. Valitse **Restore Factory Keys** vain, kun ne vaiheet kehottavat siihen. Vältä kohtia **Reset All Keys** ja **Reset BIOS Defaults**. Valikoiden nimet vaihtelevat mallien välillä, joten tarkista tietokoneesi käyttöopas, jos et löydä vaihtoehtoa.

| Merkki | Mistä se löytyy |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ota käyttöön **Custom Mode** ja sitten **Delete All Keys**. Jätä Custom Mode päälle. Malleissa, joissa on InsydeH2O _Security_ -valikko (kuten XPS 13 DX13260), aseta **Secure Boot** arvoon **Enabled**, **Select Secure Mode** arvoon **Audit Mode**, ota sitten kohdan _Expert Key Management_ alla käyttöön **Custom Mode** ja aseta **Delete all Keys** arvoon **YES**; hyväksy mahdollinen uudelleenkäynnistyksessä näytettävä vahvistuskoodi. Katso [Vianmääritys](#troubleshooting). Jos näyttö pysyy mustana käynnistyksessä tämän jälkeen pöytäkoneessa, jossa on näytönohjain, kytke näyttö sen sijaan emolevyyn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Joissakin malleissa **Reset to Setup Mode** ei tyhjennä niitä kaikkia. |
| **ASUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, kytke pois päältä **Provision Factory Default Keys**, sitten _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, sitten _Key Management > Reset to Setup Mode_. Vastaa ei, jos se tarjoaa kohtaa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (tai _Boot Options_ OmniBookissa): **Clear All Secure Boot Keys**, vahvista sitten uudelleenkäynnistyksen yhteydessä. |
| **Framework** | _Security > Secure Boot > PK Options_: poista vain **Platform Key (PK)**. Jätä **Enforce Secure Boot** ennalleen PK:n poistamisen ajaksi. Vältä kohtaa **Erase all Secure Boot Settings**, joka voi piilottaa Secure Boot -tilan Linuxilta kyseisessä laiteohjelmistossa. Jos jo tyhjensit avaimet, kytke **Enforce Secure Boot** pois päältä, valitse **Restore Secure Boot to Factory Settings** ja tallenna ja käynnistä sitten Omarchy kerran. Palaa laiteohjelmistoon poistaaksesi PK:n ja jätä **Enforce Secure Boot** pois päältä, kunnes Omarchy rekisteröi avaimensa. Rekisteröinnin ja uudelleenkäynnistyksen jälkeen kytke **Enforce Secure Boot** takaisin päälle UEFI:ssa, jos Secure Boot pysyy pois päältä. |

### Windows ja BitLocker

BitLocker on Windowsin levyn salaus, ja se voi vaatia palautusavaintaan, kun käynnistysmääritys muuttuu. Jos siis käytät myös Windowsia BitLockerin kanssa, keskeytä se määrittäessäsi Secure Boot -toimintoa. (Keskeyttäminen riittää tässä. Omarchyn asentaminen Windowsin rinnalle on eri asia: sitä varten BitLocker on [kytkettävä kokonaan pois päältä](04-dual-boot-install.md#bitlocker).)

Tallenna ensin 48-numeroinen palautusavaimesi jonnekin muualle kuin tähän tietokoneeseen. Ennen kuin muutat mitään UEFI-asetuksia, avaa sitten pääte järjestelmänvalvojana Windowsissa ja aja:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kun olet valmis kytkemään BitLockerin takaisin päälle, käynnistä Windows tietokoneesi omasta käynnistysvalikosta ja aja tämä järjestelmänvalvojan päätteessä.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot -toiminnon kytkeminen pois päältä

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
| Tarkistus mainitsee DKMS-moduulit | DKMS-moduulit ovat ajureita, jotka tietokoneesi rakensi itse, eikä Secure Boot voi ladata niitä. Poista sen nimeämä `-dkms`-paketti ja sen jäljelle jäänyt kansio hakemistossa `/var/lib/dkms` tai korvaa se Omarchyn allekirjoitetulla versiolla, kuten `linux-omarchy-nvidia-open` paketille `nvidia-open-dkms`. Xbox-ohjaimia varten aja `omarchy install gaming xbox-controllers`. Allekirjoitetut ajurit edellyttävät, että `linux-omarchy` on ainoa ytimesi eikä sitä pidätetä päivityksistä. |
| TPM 2.0 puuttuu | Kytke **TPM 2.0** (Intel PTT tai AMD fTPM) päälle UEFI-asetuksissasi. Jos PCR-pankkiasetus on olemassa, valitse **SHA-256**. |
| IOMMU ei ole saatavilla | Kytke **Intel VT-d** tai **AMD-Vi** päälle UEFI-asetuksissasi. |
| `iommu.passthrough=0 missing or overridden` | Aja `sudo omarchy boot rebuild` ja käynnistä uudelleen. |
| `immutable`-avainvirhe rekisteröinnin aikana | Olemassa oleva laiteohjelmistoavain saattaa estää rekisteröinnin. Jos määrität uusilla avaimilla, siirry Setup Mode -tilaan noudattamalla [laiteohjelmistosi ohjeita](#clearing-secure-boot-keys). |
| Asennus pyytää jatkuvasti tyhjentämään avaimet tai UEFI tarjoaa vain **Audit Mode** -tilan | Kyseisessä Dell-laiteohjelmistossa tyhjennä kaikki Secure Boot -avaimet ja valitse **Audit Mode** UEFI:ssa. XPS 13 DX13260 InsydeH2O -laiteohjelmistossa (_Security_-välilehti) aseta **Secure Boot** arvoon **Enabled**, **Select Secure Mode** arvoon **Audit Mode**, aseta sitten kohdan _Expert Key Management_ alla **Custom Mode** arvoon **Enabled** ja **Delete all Keys** arvoon **YES** ja hyväksy uudelleenkäynnistyksessä näytettävä vahvistuskoodi. Secure Boot -pakotus pysyy pois päältä, kun laiteohjelmisto on Audit Mode -tilassa. Käynnistä Omarchy ja avaa _Setup > Security > Secure Boot_. Valitse **Re-enroll Secure Boot keys**, jos sitä tarjotaan, vahvista sitten **Enable Secure Boot now?** ja noudata ohjatun toiminnon uudelleenkäynnistysohjeita. |
| `SecureBoot=0` uudelleenkäynnistyksen jälkeen | Kytke **Secure Boot** päälle UEFI-asetuksissasi. ASUS-emolevyillä aseta myös **OS Type** arvoon **Windows UEFI Mode**. |
| `extra signature` -virhe | Toinen työkalu, kuten `sbctl sign`, on allekirjoittanut Omarchyn käynnistystiedostot uudelleen. Aja `sudo omarchy boot secure status` ja käytä komentoa `sudo sbctl remove-file <path>` jokaiselle `sbctl tracking` -rivillä luetellulle polulle. Jos virhe nimeää ytimen, asenna se uudelleen komennolla `sudo pacman -S linux-omarchy`. Jos se nimeää lataajan, aja `sudo pacman -S systemd-boot-omarchy-signed`. Aja sitten `sudo omarchy boot rebuild`. Älä käytä `sbctl sign` -komentoa Omarchyn tiedostoihin. |
| Tehdasasetusten palautus tai tilannekuvan palautus kieltäytyy ajamasta | [Kytke Secure Boot pois päältä](#turn-off-secure-boot) ensin. |
