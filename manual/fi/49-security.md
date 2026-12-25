# Tietoturva

Omarchy ottaa tietoturvan erittäin vakavasti. Tämä on tarkoitettu käyttöjärjestelmäksi, jolla voit tehdä _oikeaa työtä_ _oikeassa maailmassa_, jossa kannettavan menettäminen ei voi johtaa tietoturvahätätilanteeseen. Valmiina, ilman että sinun tarvitsee asentaa mitään:

- **Nykyinen Omarchy ISO salaa järjestelmäsi ja tiedostosi.** Se käyttää LUKSia, tavallista Linuxin levyn salausta. Levysalasanasi suojaa tiedostojasi, jos tietokoneesi katoaa tai varastetaan. Vanhemmat asennukset on saatettu asentaa ilman salausta.
- **Palomuuri on päällä.** Kaikki saapuva liikenne on estetty lukuun ottamatta vähää, mitä kotiverkko tarvitsee. Katso [palomuuri](#the-firewall).
- **Tietoturvakorjaukset saapuvat nopeasti.** Arch, jakelu, jolle Omarchy on rakennettu, on rolling-jakelu, joten korjaus mihin tahansa haavoittuvuuteen on saatavilla heti, kun se on paketoitu. Aja `omarchy update` ja sinulla on se.
- **Ohjelmistosi tulee lyhyeltä listalta lähteitä.** Katso [mistä ohjelmistosi tulee](#where-your-software-comes-from).

Loppuosa tästä luvusta käsittelee sitä, mitä voit muuttaa: salasanojasi, milloin kone kysyy niitä, miten kone luovutetaan eteenpäin ja Secure Bootia. Sormenjälki- ja FIDO2-kirjautumisesta katso [laitteistotodennus](38-hardware-authentication.md).

## Salasanojesi vaihtaminen

Salatulla asennuksella on kaksi salasanaa: toinen avaa aseman käynnistyksessä lukituksen, toinen on kirjautumista ja `sudo`-komentoja varten. Asennus tekee niistä samat, ja Omarchy-valikon _Update > Password_ (`Super + Space`) vaihtaa molemmat yhdessä, joten ne pysyvät samoina. Se kysyy nykyistä aseman salasanaa, sitten uutta, vaihtaa aseman salasanan ja asettaa sitten kirjautumissalasanasi vastaamaan sitä.

- Koneella, jossa ei ole aseman salausta, se vaihtaa vain kirjautumissalasanasi.
- Jos vaihto keskeytyy, aja _Update > Password_ uudelleen. Se kysyy salasanaa, joka avaa aseman nyt lukituksen, viimeistelee vaihdon ja asettaa kirjautumissalasanasi siihen.
- Vaihtaaksesi toisen salatun aseman salasanan aja `omarchy drive password` terminaalissa.

## Salasanaton sudo

Joskus haluat, että `sudo` lakkaa kysymästä, useimmiten silloin, kun AI-agentti tekee pitkän pätkän järjestelmätyötä puolestasi. _Setup > Security > Passwordless Sudo_ kytkee sen päälle, ja se pysyy päällä, myös uudelleenkäynnistysten yli, kunnes kytket sen pois päältä. Punainen varoituskuvake istuu muiden ilmaisimien vieressä yläpalkissa koko ajan. Napsauta sitä tai aja komento uudelleen kytkeäksesi salasanattoman sudon pois päältä. Terminaalista se on `omarchy security passwordless sudo`.

Jos komento ilmoittaa valtuutus- tai siivousvirheestä, korjaa se ennen kuin yrität uudelleen: virhe ei tarkoita, että salasanaton sudo on pois päältä.

Ole tämän kanssa silmät auki: kun se on päällä, mikä tahansa käyttäjänäsi ajettava voi tehdä mitä tahansa roottina ilman, että kysytään. Se on koko idea, ja se on myös koko riski.

## Aseman lukitus

Tietokoneella, jossa on TPM 2.0 -turvapiiri, _Setup > Security > Disk Lock_ sitoo salatun asemasi tähän tietokoneeseen. Kirjoitat edelleen saman aseman salasanan käynnistyksessä, mutta se toimii vain yhdessä piirin kanssa, joten joku, joka ottaa aseman ulos tai kopioi sen, ei voi avata sitä pelkällä salasanalla. Uusi asennus kytkee tämän normaalisti päälle itse, kun tietokone tukee sitä, mutta jättää sen pois päältä salatulta asemalta, jonka valmistelit itse.

Sen päälle kytkeminen antaa sinulle palautusavaimen, ellei asemalla jo ole sitä. Tallenna se salasanojen hallintaan: se avaa aseman, jos piiri joskus nollataan tai vaihdetaan. Valitse Disk Lock uudelleen kytkeäksesi sen pois päältä, mikä sinun pitäisi tehdä ennen aseman siirtämistä toiseen tietokoneeseen tai emolevyn vaihtamista. Terminaalissa `omarchy security tpm` tekee saman.

## Salasanaton kirjautuminen

Joidenkin koneiden on käynnistyttävä ilman, että kukaan on paikalla kirjoittamassa aseman salasanaa: etäkoneen, kotipalvelimen tai koneen, jonka olet luovuttanut agentille. _Setup > Security > Passwordless Login_ laittaa käynnistysimageen avaimen, joka avaa aseman lukituksen, joten kone käynnistyy suoraan työpöydällesi. Unesta herääminenkin lakkaa kysymästä salasanaasi. Se pysyy päällä, punaisella varoituskuvakkeella yläpalkissa, kunnes napsautat sitä kuvaketta tai ajat sen uudelleen kytkeäksesi sen pois päältä, mikä poistaa avaimen asemalta.

Kun se on päällä, salaus ei enää suojaa konetta ketään sitä vastaan, joka vie sen: avain kulkee sen mukana. Kytke se päälle vain niin pitkäksi aikaa kuin tarvitset sitä. (Tällaisten koneiden käsittä asentamisesta katso [valvomattomat asennukset](06-unattended-installs.md).)

## SSH-avaimet

Jokaisella tietokoneella, jossa on TPM, useimpiin kannettaviin vuodesta 2016 lähtien sisäänrakennettu turvapiiri, voi olla oma SSH-avain, sidottuna siihen piiriin. Mitään salaista ei koskaan kopioida tietokoneidesi välillä, ja kannettavan menettäminen tarkoittaa yhden avaimen poistamista. Aja `omarchy security ssh key` nähdäksesi tämän tietokoneen julkisen avaimen. Ensimmäisellä kerralla se luo sellaisen.

Avain toimii ilman tunnuslausetta tai kyselyä, ja sen tiedosto on hyödytön millään muulla koneella, joten sitä ei voi kopioida pois ja käyttää muualla. Ohjelma, joka ajaa sinuna tällä tietokoneella, voi silti käyttää sitä ajaessaan. TPM-avaimet ovat ECDSA:ta, eivät Ed25519:ää, minkä sekä GitHub että OpenSSH hyväksyvät.

Tietokone ilman TPM:ää, kuten Apple Silicon Mac, ei saa avainta Omarchylta. Tuo omasi, tunnuslauseella.

Käyttääksesi avainta tietokoneidesi välillä kirjaudu sisään komennolla `gh auth login`, jolloin Publish ja Revoke näkyvät SSH-valikossa.

1. Valitse _Setup > Security > SSH > Publish Key to GitHub_ jokaisella tietokoneella tai aja `omarchy security ssh publish`. Se luo avaimen, jos sellaista ei vielä ole, kopioi sen ja avaa GitHubin sivun sen lisäämiseksi. Nimeä se tietokoneen nimellä, jotta erotat ne toisistaan. Se myös mahdollistaa sen, että voit tehdä `git push` SSH:n yli.
2. Tietokoneella, johon haluat kirjautua, valitse _Setup > Security > SSH > Allow Logins_ ja valitse hakea avaimesi GitHubista.
3. Kun lisäät tai poistat tietokoneen käytöstä, valitse _Setup > Security > SSH > Sync Keys from GitHub_ (tai aja `omarchy security ssh sync`) niillä, joihin kirjaudut. Se lisää sen jälkeen julkaistut avaimet ja poistaa ne, jotka olet poistanut GitHubista. Käsin lisäämäsi avaimet jätetään rauhaan. Jokainen tili on kiinnitetty sen GitHub-tilin ID:hen, joten jos joku muu joskus ottaa käyttäjänimesi haltuunsa, sync kieltäytyy sen sijaan, että päästäisi heidän avaimensa sisään. Kun olet nimennyt oman tilisi uudelleen, synkronoi uusi nimi.

Poistaaksesi tietokoneen käytöstä tai katkaistaksesi kadottamasi yhteyden valitse _Setup > Security > SSH > Revoke Key on GitHub_ (tai aja `omarchy security ssh revoke`). Se avaa GitHubin sivusi avaimistasi ja näyttää tämän tietokoneen sormenjäljen, jotta voit poistaa oikean, ja synkronoi sitten vaiheen 3 mukaisesti. Jos poistat viimeisen avaimen GitHub-tililtäsi, sync kieltäytyy sen sijaan, että lukitsisi sinut ulos, joten poista sen `github:`-rivi tiedostosta `~/.ssh/authorized_keys` käsin.

Jos jokaisella avaimella synkronoidulla tilillä on jo paikallisia SSH-rajoituksia, sync tallentaa sen GitHub-tilin ID:n `# omarchy-ssh-sync` -kommenttiin tiedostossa `~/.ssh/authorized_keys`. Poista se kommentti lopettaaksesi synkronoinnin säilyttäen samalla rajoitetut avaimesi.

GitHub poistaa avaimet, joita ei ole käytetty sen kanssa vuoteen. Tietokone, joka kirjautuu vain muihin tietokoneisiisi, putoaa pois sillä tavalla, ja seuraava sync poistaa sen pääsyn.

## SSH-agentti

TPM:llä varustetulla tietokoneella Omarchy ajaa SSH-agenttia valmiiksi: TPM-agenttia, joka pitää hallussaan tämän tietokoneen avainta. Muut avaimet, jotka lisäät komennolla `ssh-add`, menevät sen takana olevaan OpenSSH:n omaan agenttiin, joten yksi agentti palvelee molempia, ja kirjoitat avaimen tunnuslauseen kerran kirjautumista kohden.

Jos asensit vanhemman gcr-agentin aiemmin, Omarchy jätti sen rauhaan. Valitse _Setup > Security > SSH > Switch to TPM_ siirtyäksesi, ja kirjaudu sitten ulos ja takaisin sisään. Se luo tämän tietokoneen avaimen, ja jos `~/.ssh/config` lähettää ssh:n gcr:lle, se osoittaa sen rivin TPM-agenttiin ja säilyttää vanhan tiedoston nimellä `~/.ssh/config.bak`. Aja `ssh-add path/to/private-key` jokaisen kirjautumisen jälkeen avataksesi avaimen, jonka gcr avasi aiemmin avainrenkaastasi.

Jos käytät 1Passwordia SSH:hon, sen `IdentityAgent`-rivi tiedostossa `~/.ssh/config` lähettää ssh:n tämän tietokoneen avaimen ohi, ja `omarchy security ssh key` kertoo niin. Poista se rivi käyttääksesi TPM-avainta tai säilytä molemmat: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` näyttää, miten TPM-agentti saa tavoittaa myös 1Passwordin avaimet.

## Palomuuri

Palomuuri on oletuksena päällä ja estää kaiken saapuvan liikenteen, muutamin poikkeuksin:

| Sallittu sisään | Miksi |
| --- | --- |
| Portti 53317 | [LocalSend](https://localsend.org/) tiedostojen jakaminen |
| Multicast DNS (portti 5353) | Antaa tulostimien ja muiden verkkosi laitteiden löytää toisensa. Se myös ilmoittaa tietokoneesi nimen siellä. |
| Ping, DHCP ja UPnP-etsintä | UFW:n vakiosallinnat, mukaan lukien osoitteen saaminen reitittimeltäsi |
| DNS-kyselyt Docker-säiliöistä | Hyväksytään vain Dockerin siltaosoitteessa (172.17.0.1), tietokoneen omassa resolverissa, Dockerin säiliöilleen antamilta yksityisiltä osoitealueilta |

Kaksi muutakin asiaa on lukittu, joiden saattaisit odottaa olevan auki:

- **SSH on pois päältä**, kunnes kytket sen päälle valikosta _Setup > Security > SSH > Allow Logins_, joka valtuuttaa SSH-avaimesi, kytkee salasanakirjautumiset pois päältä ja vasta sitten avaa portin 22 (nopeusrajoitettuna brute forcea vastaan). _Stop Logins_ samassa valikossa kytkee sen taas pois päältä.
- **Docker ei voi avata portteja maailmalle vahingossa.** Omarchy käyttää [ufw-docker](https://github.com/chaifeng/ufw-docker) -asetusta pitääkseen säiliösi paljastumattomina.

## Mistä ohjelmistosi tulee

Oletuksena Omarchy luottaa vain paketteihin Archin omista core/extra/multilib-varastoista (ARM-koneilla Arch Linux ARM:n) ja omaan Omarchy Package Repositoryynsä. Voit asentaa ohjelmistoja AUR:sta, mutta perusasennus ei sitä tee. Vain muutama valinnainen asennus, kuten kolmannen osapuolen selaimet, hakee AUR:sta.

Omarchyn jakeluinfrastruktuuri (ISO:t, Omarchy-paketit, Arch-peili) on hostattu Cloudflaren CDN:ssä, sen DDoS-suojauksen takana, mikä pitää sen saatavilla. Kaikki on allekirjoitettua, katso [allekirjoitusavaimet](#signing-keys).

## Jo käyttämäsi koneen luovuttaminen eteenpäin

Jos luovutat koneesi jollekulle toiselle, sinun ei tarvitse asentaa sitä uudelleen. Aja Omarchy-valikossa _Remove > Factory Reset_, kirjoita `reset` vahvistaaksesi, syötä aseman salaus-salasanasi, jos sitä kysytään, ja käynnistä uudelleen.

Se pyyhkii jokaisen käyttäjätilin ja kaiken hakemistossa `/home`, heittää pois kaikki paketit ja järjestelmämuutokset, jotka teit asennuksen jälkeen, ja tyhjentää koneen identiteetin: verkkoyhteydet, host-avaimet ja kaiken. Se, mikä käynnistyy takaisin, on ensimmäisen käynnistyksen ohjattu asennus, valmiina uuden omistajansa syöttämään oman nimensä ja salasanan, joka myös avaa aseman lukituksen, jos se on salattu.

Kolme asiaa, jotka on hyvä tietää ensin:

- Se toimii palauttamalla asennusohjelman ottaman perustilan [tilannekuva](48-system-snapshots.md)n, joten se on saatavilla vain koneilla, jotka on asennettu Omarchy ISO:lta.
- Tehdasasetusten palautus ei ole turvallinen tyhjennys. Salaamattomalla asemalla se poistaa tiedostosi, ja salatulla se vaihtaa salasanan salaamatta uudelleen sitä, mikä siellä oli. Jos tiedot olivat arkaluonteisia, käytä aseman valmistajan turvallista tyhjennysmenettelyä ennen uudelleenasennusta ja koneen luovuttamista.
- Jos kytkit Secure Bootin päälle, [kytke se pois päältä](#turn-off-secure-boot) ennen palautusta. Kone, joka siirrettiin systemd-bootiin Secure Bootia varten, palaa alkuperäiseen käynnistyslataajaansa, joten sen seuraava omistaja asentaa Secure Bootin alusta.

## Allekirjoitusavaimet

Jokainen Omarchy ISO ja paketti on allekirjoitettu, joten voit tarkistaa, että lataamasi on se, minkä Omarchy julkaisi. Julkinen avain kaikille ISO-allekirjoituksille ja Omarchy-varaston paketeille on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([varmista osoitteessa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketti `omarchy/omarchy-keyring` sisältää sen myös, ja sen kautta mahdollinen tuleva avaimen vaihto tavoittaa koneesi.

Löydät minkä tahansa ISO-julkaisun allekirjoituksen lisäämällä sen URL-osoitteeseen `.sig`, kuten `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` tai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kiina-version ISO:t alkavat sen sijaan `omarchy-cn`:llä, kuten `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot saa tietokoneesi tarkistamaan, että käynnistyslataaja (pieni ohjelma, joka käynnistää Omarchyn) ja kernel on allekirjoitettu ennen kuin se käynnistää ne, joten mitään peukaloitua ei voi latautua käynnistyksessä. Et tarvitse sitä jokapäiväiseen käyttöön, mutta jotkut pelit tarvitsevat, kuten [Fortnite](23-gaming.md#fortnite).

Se toimii useimmilla Intel- ja AMD-PC:illä sekä UEFI ARM64 -koneilla, joissa on TPM 2.0, ARM SMMU ja allekirjoitettu ARM64-kernel (`linux-omarchy-efi-signed`, kuten tuetut Snapdragon-kannettavat). Se ei ole saatavilla Maceilla, Raspberry Pi:llä, Steam Deckillä, HP ZBook Ultra G3a 16:lla tai ARM-koneilla, joissa ei ole TPM 2.0:aa tai UEFI Secure Boot -avainten hallintaa. ZBook tarvitsee unen kiertotavan, joka on ristiriidassa Secure Bootin kanssa.

Helpoin tapa asentaa se on Omarchy-valikon _Setup > Security > Secure Boot_ (`Super + Space`), joka opastaa sinut asennuksen läpi ja avautuu uudelleen jokaisen uudelleenkäynnistyksen jälkeen. Jos sitä valikkokohtaa ei ole, Secure Boot ei ole saatavilla tällä asennuksella. Alla olevat vaiheet ovat sama asia käsin tehtynä. MSI-emolevyillä tarkista myös firmware-esiasetus kohdan [Kytke Secure Boot päälle](#turn-on-secure-boot) vaiheessa 4.

Useat vaiheet tapahtuvat UEFI-asetuksissasi, firmwaren asetusnäytössä, jota aiemmin kutsuttiin BIOS:ksi. `systemctl reboot --firmware-setup` käynnistyy suoraan sinne uudelleen.

### Ennen kuin aloitat

Tiedä, mistä luovut:

- Horrostila ei toimi, kun Secure Boot on päällä.
- Joitakin vanhempia tilannekuvia ei voi palauttaa.

Tarkista sitten jokainen näistä:

- **Windows ja BitLocker?** [Keskeytä BitLocker](#windows-and-bitlocker) ennen kuin muutat mitään UEFI-asetuksissasi.
- **Ajan tasalla?** Aja `omarchy update` ja käynnistä uudelleen, jos se pyytää.
- **TPM 2.0 ja IOMMU päällä?** Kytke UEFI-asetuksissasi päälle **TPM 2.0**, tietokoneesi turvapiiri (jota kutsutaan usein Intel PTT:ksi tai AMD fTPM:ksi), ja **IOMMU**, joka aitaa, mitä laitteet voivat tavoittaa muistissa (Intel VT-d tai AMD-Vi).
- **Voitko tyhjentää Secure Boot -avaimet?** UEFI-asetustesi on annettava sinun tehdä se. Jotkut kannettavat, kuten monet Razer Bladet, eivät anna, eivätkä voi vielä käyttää Secure Bootia.
- **Vielä Liminessä MBR-levyllä?** Ennen kuin Omarchy voi vaihtaa systemd-bootiin Secure Bootia varten, EFI-järjestelmäosion sisältävän levyn on käytettävä GPT:tä. Vaihto pysähtyy ennen muutosten tekemistä, jos se löytää MBR:n (`dos`).
- **Mikä käynnistyslataaja?** Aja `omarchy boot backend`. Jos se sanoo `limine`, sinun on käytettävä valikkoa alla olevien vaiheiden sijaan, koska se siirtää ensin tietokoneesi systemd-bootiin, käynnistyslataajaan, jota Secure Boot tarvitsee. Se vaatii kaksi uudelleenkäynnistystä eikä sitä voi perua. Siirto poistaa vanhemmat tilannekuvasi, ja Windows saattaa pudota pois käynnistysvalikosta, joten varmista, että tietokoneesi oma käynnistysvalikko voi käynnistää Windowsin ennen kuin aloitat.

### Kytke Secure Boot päälle

1. Tarkista, onko tietokoneesi valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jos se ei tulosta mitään, olet valmis. Jos se ilmoittaa ongelmasta, korjaa se (katso [Vianmääritys](#troubleshooting)) ja aja tarkistus uudelleen.

2. Jos olet jo asentanut Omarchy Secure Bootin ja säilyttänyt sen avaimet tai hallitset avaimiasi `sbctl`:llä, siirry vaiheeseen 3. Jos luotat muihin mukautettuihin Secure Boot -avaimiin, pysähdy tähän ja tarkista asia siltä, joka hallitsee niitä avaimia. Niiden tyhjentäminen voi estää toista käyttöjärjestelmää käynnistymästä. Muussa tapauksessa käynnistä uudelleen UEFI-asetuksiisi komennolla `systemctl reboot --firmware-setup`, tyhjennä kaikki Secure Boot -avaimet alla olevan taulukon mukaisesti, tallenna sitten ja poistu.

3. Takaisin Omarchyssa ota Secure Boot -avaimet käyttöön:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14:llä käynnistä uudelleen suoraan UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** arvoon **Enabled** ennen Omarchyn käynnistämistä. Ensimmäisellä käynnistyksellä heti **Clear All Secure Boot Keys** -toiminnon jälkeen HP:n firmware voi pyyhkiä uudet käyttöön otetut avaimet kerran (vaikka siirtyisit UEFIin suoraan); jos UEFI näyttää edelleen **Platform Key: Not Enrolled**, poistu tallentamatta, ota käyttöön vielä kerran ja ota sitten **Secure Boot** käyttöön UEFI:ssa. Muilla malleilla käynnistä uudelleen normaalisti.

4. Useimmat tietokoneet kytkevät Secure Bootin päälle itse tämän jälkeen. Jos omasi ei tee niin, kytke se päälle UEFI-asetuksissasi. ASUS-emolevyillä aseta myös **OS Type** arvoon **Windows UEFI Mode**.

   MSI-emolevyillä, jos UEFI-asetuksissasi on **Secure Boot Preset** -vaihtoehto, varmista, että se on asetettu arvoon **Maximum Security**, vaikka Secure Boot olisi kytkeytynyt päälle automaattisesti. Tee tämä ennen BitLockerin jatkamista, jos keskeytit sen. **Hardware/OS Compatibility** -esiasetus voi sallia käynnistyskomponentteja, jotka eivät läpäise allekirjoitustarkistuksia.

5. Tarkista, että se toimii. Jokaisen rivin pitäisi sanoa `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jos keskeytit BitLockerin, käynnistä Windowsiin ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Secure Boot -avainten tyhjentäminen

Valitse vaihtoehto, joka tyhjentää **kaikki** avaimet. Älä valitse **Restore Factory Keys**, **Reset All Keys** tai **Reset BIOS Defaults**. Valikoiden nimet vaihtelevat mallien välillä, joten tarkista tietokoneesi käyttöopas, jos et löydä sitä.

| Merkki | Mistä se löytyy |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ota käyttöön **Custom Mode**, sitten **Delete All Keys**. Jätä Custom Mode päälle. Malleilla, joissa on InsydeH2O _Security_ -valikko (kuten XPS 13 DX13260), aseta **Secure Boot** arvoon **Enabled**, **Select Secure Mode** arvoon **Audit Mode**, sitten kohdassa _Expert Key Management_ ota käyttöön **Custom Mode** ja aseta **Delete all Keys** arvoon **YES**; hyväksy uudelleenkäynnistyksessä näytettävä vahvistuskoodi. Katso [Vianmääritys](#troubleshooting). Jos näyttö pysyy mustana käynnistyksessä sen jälkeen pöytäkoneella, jossa on näytönohjain, kytke näyttö sen sijaan emolevyyn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Joillakin malleilla **Reset to Setup Mode** ei tyhjennä niitä kaikkia. |
| **ASUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, kytke pois **Provision Factory Default Keys**, sitten _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, sitten _Key Management > Reset to Setup Mode_. Vastaa ei, jos se tarjoaa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (tai _Boot Options_ OmniBookilla): **Clear All Secure Boot Keys**, vahvista sitten uudelleenkäynnistyksessä. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jätä **Enforce Secure Boot** päälle. |

### Windows ja BitLocker

BitLocker on Windowsin levyn salaus, ja se voi vaatia palautusavaintaan, kun käynnistysasetukset muuttuvat. Joten jos käytät myös Windowsia BitLockerin kanssa, keskeytä se, kun asennat Secure Bootia. (Keskeyttäminen riittää tässä. Omarchyn asentaminen Windowsin rinnalle on eri asia: sitä varten BitLocker on [kytkettävä kokonaan pois päältä](04-dual-boot-install.md#bitlocker).)

Tallenna ensin 48-numeroinen palautusavaimesi jonnekin muualle kuin tähän tietokoneeseen. Sitten, ennen kuin muutat mitään UEFI-asetuksia, avaa terminaali järjestelmänvalvojana Windowsissa ja aja:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kun olet valmis kytkemään BitLockerin takaisin päälle, käynnistä Windows tietokoneesi omasta käynnistysvalikosta ja aja tämä järjestelmänvalvojan terminaalissa.

```powershell
manage-bde -protectors -enable C:
```

### Kytke Secure Boot pois päältä

1. Jos käytät Windowsia BitLockerin kanssa, [keskeytä se](#windows-and-bitlocker) ensin.
2. Käynnistä uudelleen UEFI-asetuksiisi komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** arvoon **Disabled**.
3. Takaisin Omarchyssa aja:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jos keskeytit BitLockerin, käynnistä Windowsiin ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Vianmääritys

| Ongelma | Korjaus |
|---|---|
| Tarkistus mainitsee DKMS-moduulit | DKMS-moduulit ovat ajureita, jotka tietokoneesi rakensi itse, eikä Secure Boot voi ladata niitä. Poista sen nimeämä `-dkms`-paketti ja sen jäljelle jäänyt kansio hakemistossa `/var/lib/dkms`, tai korvaa se Omarchyn allekirjoitetulla versiolla, kuten `linux-omarchy-nvidia-open` paketille `nvidia-open-dkms`. Xbox-ohjaimille aja `omarchy install gaming xbox-controllers`. Allekirjoitetut ajurit edellyttävät, että `linux-omarchy` on ainoa kernelisi ja ettei sen päivityksiä estetä. |
| TPM 2.0 puuttuu | Kytke **TPM 2.0** (Intel PTT tai AMD fTPM) päälle UEFI-asetuksissasi. Jos PCR-pankkiasetus on, valitse **SHA-256**. |
| IOMMU ei ole saatavilla | Kytke **Intel VT-d** tai **AMD-Vi** päälle UEFI-asetuksissasi. |
| `iommu.passthrough=0 missing or overridden` | Aja `sudo omarchy boot rebuild` ja käynnistä uudelleen. |
| `immutable`-avainvirhe käyttöönoton aikana | Firmwaresi on saattanut tyhjentää vain yhden avaimen. Jos asennat uusilla avaimilla, käytä vaihtoehtoa, joka tyhjentää **kaikki** Secure Boot -avaimet. |
| Asennus pyytää jatkuvasti tyhjentämään avaimet, tai UEFI tarjoaa vain **Audit Mode** -tilan | Kyseessä olevalla Dell-firmwarella tyhjennä kaikki Secure Boot -avaimet ja valitse **Audit Mode** UEFI:ssa. XPS 13 DX13260 InsydeH2O -firmwarella (_Security_-välilehti) aseta **Secure Boot** arvoon **Enabled**, **Select Secure Mode** arvoon **Audit Mode**, sitten kohdassa _Expert Key Management_ aseta **Custom Mode** arvoon **Enabled** ja **Delete all Keys** arvoon **YES**, ja hyväksy uudelleenkäynnistyksessä näytettävä vahvistuskoodi. Secure Bootin pakottaminen pysyy pois päältä, kun firmware on Audit Mode -tilassa. Käynnistä Omarchy ja avaa _Setup > Security > Secure Boot_. Valitse **Re-enroll Secure Boot keys**, jos sitä tarjotaan, vahvista sitten **Enable Secure Boot now?** ja noudata ohjatun toiminnon uudelleenkäynnistysohjeita. |
| `SecureBoot=0` uudelleenkäynnistyksen jälkeen | Kytke **Secure Boot** päälle UEFI-asetuksissasi. ASUS-emolevyillä aseta myös **OS Type** arvoon **Windows UEFI Mode**. |
| `extra signature` -virhe | Toinen työkalu, kuten `sbctl sign`, allekirjoitti Omarchyn käynnistystiedostot uudelleen. Aja `sudo omarchy boot secure status` ja käytä `sudo sbctl remove-file <path>` jokaiselle polulle, joka on listattu `sbctl tracking` -rivillä. Jos virhe nimeää kernelin, asenna se uudelleen komennolla `sudo pacman -S linux-omarchy`. Jos se nimeää lataajan, aja `sudo pacman -S systemd-boot-omarchy-signed`. Aja sitten `sudo omarchy boot rebuild`. Älä käytä `sbctl sign` -komentoa Omarchyn tiedostoihin. |
| Tehdasasetusten palautus tai tilannekuvan palautus kieltäytyy ajamasta | [Kytke Secure Boot pois päältä](#turn-off-secure-boot) ensin. |
