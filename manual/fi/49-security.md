# Tietoturva

Omarchy suhtautuu tietoturvaan äärimmäisen vakavasti. Tämä on tarkoitettu käyttöjärjestelmäksi, jolla voit tehdä _oikeaa työtä_ _oikeassa maailmassa_, jossa kannettavan menettäminen ei voi johtaa tietoturvahätätilanteeseen. Valmiiksi, ilman että sinun tarvitsee määrittää mitään:

- **Nykyinen Omarchy ISO salaa järjestelmäsi ja tiedostosi.** Se käyttää LUKS:ia, tavallista Linuxin levyn salausta. Levyn salasana suojaa tiedostojasi, jos tietokoneesi katoaa tai varastetaan. Vanhemmat asennukset on saatettu asentaa ilman salausta.
- **Palomuuri on päällä.** Kaikki saapuva liikenne on estetty lukuun ottamatta sitä vähää, mitä kotiverkko tarvitsee. Katso [palomuuri](#the-firewall).
- **Tietoturvakorjaukset saapuvat nopeasti.** Arch, jakelu, jonka päälle Omarchy on rakennettu, on rolling-jakelu, joten korjaus mihin tahansa haavoittuvuuteen on saatavilla heti, kun se on paketoitu. Aja `omarchy update`, niin sinulla on se.
- **Ohjelmistosi tulee lyhyeltä lähdelistalta.** Katso [mistä ohjelmistosi tulee](#where-your-software-comes-from).

Tämän luvun loppuosa käsittelee sitä, mitä voit muuttaa: salasanasi, milloin kone pyytää niitä, miten kone luovutetaan eteenpäin, ja Secure Boot. Sormenjälki- ja FIDO2-kirjautumisesta katso [laitteistotodennus](38-hardware-authentication.md).

## Salasanojesi vaihtaminen

Salatulla asennuksella on kaksi salasanaa: toinen avaa levyn käynnistyksessä, toinen on kirjautumista ja `sudo`a varten. Asennus tekee niistä samat, ja Omarchy-valikon _Update > Password_ (`Super + Space`) vaihtaa molemmat yhdessä, joten ne pysyvät samoina. Se pyytää nykyisen levyn salasanan, sitten uuden, vaihtaa levyn salasanan ja asettaa sitten kirjautumissalasanasi vastaamaan sitä.

- Koneella, jossa ei ole levyn salausta, se vaihtaa vain kirjautumissalasanasi.
- Jos vaihto keskeytyy, aja _Update > Password_ uudelleen. Se pyytää salasanaa, joka avaa levyn nyt, viimeistelee vaihdon ja asettaa kirjautumissalasanasi siksi.
- Toisen salatun levyn salasanan vaihtamiseksi aja `omarchy drive password` päätteessä.

## Tietokoneen jakaminen

_Setup > Users > Add_ antaa jollekulle toiselle tilin tietokoneellesi. Jokainen valitsee oman salasanansa, ja tuo salasana on kaikki, mitä tarvitaan kertomaan, kuka olet: kirjoita omasi, kun tietokone käynnistyy, ja se avaa työpöytäsi, kirjoita heidän salasanansa ja se avaa heidän työpöytänsä. Kirjautumisnäyttö toimii samalla tavalla.

Vaihtaaksesi henkilöä lukitse näyttö ja anna heidän kirjoittaa salasanansa. Työpöytäsi pysyy auki heidän työpöytänsä takana ja palaa sellaisena kuin jätit sen, kun lukitset heidän työpöytänsä ja kirjoitat omasi. Yläpalkin oikeassa päässä oleva ihmisikoni näyttää, kuka on kirjautunut sisään ja kuinka paljon tilaa kaikkien tiedostot vievät; jonkun valitseminen siellä lukitsee näytön puolestasi. Sammuttaminen tai uudelleenkäynnistys varoittaa sinua, kun joku muu on vielä kirjautuneena.

- **Administrators** voivat muuttaa järjestelmää ja lisätä tai poistaa ihmisiä. **Standard**-käyttäjät eivät voi.
- Jokaisen salasanan on oltava erilainen kuin kaikkien muiden. Ylläpitäjä voi asettaa uuden kelle tahansa kohdassa _Setup > Users_. Standard-käyttäjät vaihtavat omansa kohdassa _Update > Password_, ellei tietokone ole salattu, jolloin ylläpitäjä tekee sen.
- Salatulla tietokoneella jokaisen henkilön salasana avaa levyn, joten levy on vain niin turvallinen kuin niiden heikoin. Tilit pitävät ihmiset poissa toistensa tiedostoista arkipäiväisessä käytössä, mutta joku, joka voi avata levyn ja osaa, voi lukea kaiken sillä, joten jaa tietokone ihmisten kanssa, joihin luotat.
- Disk Lock (alla) toimii yhdelle henkilölle. Toisen lisääminen kytkee sen pois päältä, samoin sen palautusavaimen.
- Kun poistat jonkun, hänen salasanansa lakkaa avaamasta levyä. Voit pitää hänen tiedostonsa, joista tulee sitten sinun.

## Salasanaton sudo

Joskus haluat `sudo`n lopettavan kysymisen, useimmiten kun AI-agentti tekee pitkän pätkän järjestelmätyötä puolestasi. _Setup > Security > Passwordless Sudo_ kytkee sen päälle, ja se pysyy päällä, myös uudelleenkäynnistysten yli, kunnes kytket sen pois. Varoitusikoni, useimmissa teemoissa punainen, istuu muiden ilmaisimien vieressä yläpalkissa koko ajan. Napsauta sitä tai aja komento uudelleen kytkeäksesi salasanattoman sudon pois. Päätteestä se on `omarchy security passwordless sudo`.

Jos komento ilmoittaa valtuutus- tai siivousvirheestä, korjaa se ennen kuin yrität uudelleen: virhe ei tarkoita, että salasanaton sudo on pois päältä.

Ole selvänäköinen tämän suhteen: kun se on päällä, mikä tahansa käyttäjänäsi ajettava voi tehdä mitä tahansa rootina ilman, että kysytään. Se on koko pointti, ja se on myös koko riski.

## Levyn lukitus

Tietokoneella, jossa on TPM 2.0 -turvasiru, _Setup > Security > Disk Lock_ sitoo salatun levysi tähän tietokoneeseen. Kirjoitat silti saman levyn salasanan käynnistyksessä, mutta se toimii vain yhdessä sirun kanssa, joten joku, joka ottaa levyn ulos tai kopioi sen, ei voi avata sitä pelkällä salasanalla. Uusi asennus kytkee tämän normaalisti päälle itse, kun tietokone tukee sitä, mutta jättää sen pois päältä salatulta levyltä, jonka valmistelit itse.

Sen kytkeminen päälle antaa sinulle palautusavaimen, ellei levyllä jo ole sellaista. Tallenna se salasananhallintaasi: se avaa levyn, jos siru koskaan nollataan tai vaihdetaan. Valitse Disk Lock uudelleen kytkeäksesi sen pois päältä, mikä sinun pitäisi tehdä ennen levyn siirtämistä toiseen tietokoneeseen tai emolevyn vaihtamista. Päätteessä `omarchy security tpm` tekee saman.

## Salasanaton kirjautuminen

Joidenkin koneiden on käynnistyttävä ilman, että kukaan on paikalla kirjoittamassa levyn salasanaa: etäkone, kotipalvelin tai kone, jonka olet antanut agentille. _Setup > Security > Passwordless Login_ laittaa käynnistyskuvaan avaimen, joka avaa levyn, joten kone käynnistyy suoraan työpöydällesi. Unesta tai joutenolon näytöstä herääminen lakkaa myös pyytämästä salasanaasi, joten sinulta kysytään vain, kun lukitsit näytön itse. Se pysyy päällä, varoitusikoni yläpalkissa, kunnes napsautat tuota ikonia tai ajat sen uudelleen kytkeäksesi sen pois, mikä poistaa avaimen levyltä.

Kun se on päällä, salaus ei enää suojaa konetta ketään vastaan, joka ottaa sen: avain kulkee sen mukana. Kytke se päälle vain niin pitkäksi aikaa kuin tarvitset sitä. (Tällaisten koneiden valvomattomista asennuksista katso [valvomattomat asennukset](06-unattended-installs.md).)

## SSH-avaimet

Jokaisella tietokoneella, jossa on TPM, useimpiin kannettaviin vuodesta 2016 lähtien sisäänrakennettu turvasiru, voi olla oma SSH-avaimensa, sidottuna tuohon siruun. Mitään salaista ei koskaan kopioida tietokoneidesi välillä, ja kannettavan menettäminen tarkoittaa yhden avaimen poistamista. Aja `omarchy security ssh key` nähdäksesi tämän tietokoneen julkisen avaimen. Ensimmäisellä kerralla se luo sellaisen.

Avain toimii ilman tunnuslausetta tai kehotetta, ja sen tiedosto on hyödytön millä tahansa muulla koneella, joten sitä ei voi kopioida pois ja käyttää muualla. Ohjelma, joka ajaa sinuna tällä tietokoneella, voi silti käyttää sitä ajaessaan. TPM-avaimet ovat ECDSA, eivät Ed25519, minkä sekä GitHub että OpenSSH hyväksyvät.

Tietokone ilman TPM:ää, kuten Apple Silicon Mac, ei saa avainta Omarchylta. Tuo omasi, tunnuslauseella.

Käyttääksesi avainta tietokoneidesi välillä kirjaudu sisään komennolla `gh auth login` näyttääksesi Publish ja Revoke SSH-valikossa.

1. Valitse _Setup > Security > SSH > Publish Key to GitHub_ jokaisella tietokoneella tai aja `omarchy security ssh publish`. Se luo avaimen, jos sellaista ei vielä ole, kopioi sen ja avaa GitHubin sivun sen lisäämiseksi. Otsikoi se tietokoneen nimellä, jotta voit erottaa ne toisistaan. Se on myös se, mikä antaa sinun tehdä `git push` SSH:n yli.
2. Tietokoneella, johon haluat kirjautua, valitse _Setup > Security > SSH > Allow Logins_ ja valitse napata avaimesi GitHubista.
3. Kun lisäät tai poistat käytöstä tietokoneen, valitse _Setup > Security > SSH > Sync Keys from GitHub_ (tai aja `omarchy security ssh sync`) niillä, joihin kirjaudut. Se lisää sen jälkeen julkaistut avaimet ja poistaa ne, jotka olet poistanut GitHubista. Käsin lisäämäsi avaimet jätetään rauhaan. Jokainen tili on kiinnitetty sen GitHub-tilin ID:hen, joten jos joku muu koskaan ottaa käyttäjänimesi, sync kieltäytyy sen sijaan, että päästäisi heidän avaimensa sisään. Oman tilisi uudelleennimeämisen jälkeen synkronoi uusi nimi.

Tietokoneen käytöstä poistamiseksi tai kadottamasi yhteyden katkaisemiseksi valitse _Setup > Security > SSH > Revoke Key on GitHub_ (tai aja `omarchy security ssh revoke`). Se avaa GitHubin sivusi avaimistasi ja näyttää tämän tietokoneen sormenjäljen, jotta voit poistaa oikean, synkronoi sitten kuten vaiheessa 3. Jos poistat viimeisen avaimen GitHub-tililtäsi, sync kieltäytyy sen sijaan, että lukitsisi sinut ulos, joten poista sen `github:`-rivi tiedostosta `~/.ssh/authorized_keys` käsin.

Jos jokaisella synkronoidun tilin avaimella on jo paikallisia SSH-rajoituksia, sync tallentaa sen GitHub-tilin ID:n `# omarchy-ssh-sync`-kommenttiin tiedostossa `~/.ssh/authorized_keys`. Poista tuo kommentti lopettaaksesi synkronoinnin pitäen samalla rajoitetut avaimesi.

GitHub poistaa avaimet, joita ei ole käytetty sen kanssa vuoteen. Tietokone, joka kirjautuu aina vain muihin tietokoneisiisi, putoaa pois tuolla tavalla, ja seuraava sync poistaa sen pääsyn.

## SSH-agentti

TPM:llä varustetulla tietokoneella Omarchy ajaa SSH-agenttia valmiiksi: TPM-agenttia, joka pitää tämän tietokoneen avainta. Muut avaimet, jotka lisäät komennolla `ssh-add`, menevät sen takana OpenSSH:n omaan agenttiin, joten yksi agentti palvelee molempia, ja kirjoitat avaimen tunnuslauseen kerran kirjautumista kohden.

Jos määritit vanhemman gcr-agentin aiemmin, Omarchy jätti sen rauhaan. Valitse _Setup > Security > SSH > Switch to TPM_ siirtyäksesi, kirjaudu sitten ulos ja takaisin sisään. Se luo tämän tietokoneen avaimen, ja jos `~/.ssh/config` lähettää ssh:n gcr:lle, se osoittaa tuon rivin TPM-agenttiin ja pitää vanhan tiedoston nimellä `~/.ssh/config.bak`. Aja `ssh-add path/to/private-key` jokaisen kirjautumisen jälkeen avataksesi avaimen, jonka gcr avasi ennen avainrenkaastasi.

Jos käytät 1Passwordia SSH:hen, sen `IdentityAgent`-rivi tiedostossa `~/.ssh/config` lähettää ssh:n tämän tietokoneen avaimen ohi, ja `omarchy security ssh key` sanoo niin. Poista tuo rivi käyttääksesi TPM-avainta tai pidä molemmat: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` näyttää, miten TPM-agentti saa myös 1Passwordin avaimet.

## Palomuuri

Palomuuri on oletuksena päällä ja estää kaiken saapuvan liikenteen, muutamin poikkeuksin:

| Sallittu sisään | Miksi |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) -tiedostojen jakaminen |
| Multicast DNS (port 5353) | Antaa tulostimien ja muiden verkkosi laitteiden löytää toisensa. Se myös ilmoittaa tietokoneesi nimen siellä. |
| Ping, DHCP ja UPnP discovery | UFW:n tavalliset sallimiset, mukaan lukien osoitteen saaminen reitittimeltäsi |
| Docker-säiliöistä tulevat DNS-kyselyt | Hyväksytään vain Dockerin siltaosoitteessa (172.17.0.1), tietokoneen omassa resolverissa, Dockerin säiliöilleen antamista yksityisistä osoitealueista |

Kaksi muuta asiaa on lukittu, joiden saattaisit odottaa olevan auki:

- **SSH on pois päältä**, kunnes kytket sen päälle kohdasta _Setup > Security > SSH > Allow Logins_, mikä valtuuttaa SSH-avaimesi, kytkee salasanakirjautumiset pois ja vasta sitten avaa portin 22 (nopeusrajoitettu raa'an voiman hyökkäyksiä vastaan). _Stop Logins_ samassa valikossa kytkee sen taas pois.
- **Docker ei voi avata portteja maailmalle vahingossa.** Omarchy käyttää [ufw-docker](https://github.com/chaifeng/ufw-docker) -määritystä pitääkseen säiliösi paljastumattomina.

## Mistä ohjelmistosi tulee

Oletuksena Omarchy luottaa vain paketteihin Archin omista core/extra/multilib-pakettivarastoista (Arch Linux ARM:n pakettivarastoista ARM-koneilla) ja omaan Omarchy Package Repositoryynsä. Sisäänrakennetut selain- ja editoriasentajat käyttävät myös näitä pakettivarastoja. Voit silti asentaa ohjelmistoja AUR:sta käyttämällä _Install > AUR_.

Omarchyn jakeluinfrastruktuuri (ISO:t, Omarchy-paketit, Arch mirror) isännöidään Cloudflaren CDN:ssä, sen DDoS-suojauksen takana, mikä pitää sen saatavilla. Kaikki on allekirjoitettu, katso [allekirjoitusavaimet](#signing-keys).

## Jo käyttämäsi koneen luovuttaminen eteenpäin

Jos luovutat koneesi jollekulle toiselle, sinun ei tarvitse asentaa sitä uudelleen. Aja _Remove > Factory Reset_ Omarchy-valikossa, kirjoita `reset` vahvistaaksesi, syötä levyn salaus salasana, jos pyydetään, ja käynnistä uudelleen.

Se pyyhkii jokaisen käyttäjätilin ja kaiken kansiossa `/home`, heittää pois kaikki paketit ja järjestelmämuutokset, jotka teit asennuksen jälkeen, ja tyhjentää koneen identiteetin: verkkoyhteydet, host keys ja kaiken. Takaisin tulee ensimmäisen käynnistyksen ohjattu asennustoiminto, valmiina uuden omistajansa syöttämään oman nimensä ja salasanan, joka myös avaa levyn, jos se on salattu.

Kolme asiaa, jotka on hyvä tietää ensin:

- Se toimii palauttamalla perustason [tilannekuvan](48-system-snapshots.md), jonka asentaja ottaa, joten se on saatavilla vain koneilla, jotka on asennettu Omarchy ISO:sta.
- Tehdasasetusten palautus ei ole turvallinen pyyhintä. Salaamattomalla levyllä se poistaa tiedostosi, ja salatulla se vaihtaa salasanan salaamatta uudelleen sitä, mikä siellä oli. Jos tiedot olivat arkaluonteisia, käytä levyn valmistajan turvallista pyyhintämenettelyä ennen uudelleenasennusta ja koneen luovuttamista.
- Jos kytkit Secure Bootin päälle, [kytke se pois päältä](#turn-off-secure-boot) ennen palautusta. Kone, joka siirrettiin systemd-bootiin Secure Bootia varten, palaa alkuperäiseen käynnistyslataajaansa, joten sen seuraava omistaja määrittää Secure Bootin alusta alkaen.

## Allekirjoitusavaimet

Jokainen Omarchy ISO ja paketti on allekirjoitettu, joten voit tarkistaa, että lataamasi on se, minkä Omarchy julkaisi. Julkinen avain kaikille ISO-allekirjoituksille ja Omarchy repo -paketeille on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([tarkista openpgp.orgissa](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring`-paketti sisältää sen myös, ja se on tapa, jolla mahdollinen tuleva avaimen vaihto tavoittaa koneesi.

Löydät minkä tahansa ISO-julkaisun allekirjoituksen lisäämällä `.sig` sen URL:iin, kuten `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` tai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kiina-version ISO:t alkavat sen sijaan `omarchy-cn`:llä, kuten `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot saa tietokoneesi tarkistamaan, että käynnistyslataaja (pieni ohjelma, joka käynnistää Omarchyn) ja kernel on allekirjoitettu ennen kuin se käynnistää ne, joten mikään peukaloitu ei voi latautua käynnistyksessä. Et tarvitse sitä arkipäiväiseen käyttöön, mutta jotkut pelit tarvitsevat, kuten [Fortnite](23-gaming.md#fortnite).

Se toimii useimmilla Intel- ja AMD-PC:illä ja UEFI ARM64 -koneilla, joissa on TPM 2.0, ARM SMMU ja allekirjoitettu ARM64 kernel (`linux-omarchy-efi-signed`, kuten tuetut Snapdragon-kannettavat). Se ei ole saatavilla Maceilla, Raspberry Pi:llä, Steam Deckillä tai ARM-koneilla, joissa ei ole TPM 2.0:a tai UEFI Secure Boot -avainten hallintaa.

Helpoin tapa määrittää se on _Setup > Security > Secure Boot_ Omarchy-valikossa (`Super + Space`), joka opastaa sinut asennuksen läpi ja avautuu uudelleen jokaisen uudelleenkäynnistyksen jälkeen. Jos tuota valikkokohtaa ei ole siellä, Secure Boot ei ole saatavilla tässä asennuksessa. Alla olevat vaiheet ovat sama asia käsin tehtynä. MSI-levyillä tarkista myös firmware preset vaiheessa 4 kohdassa [Secure Bootin kytkeminen päälle](#turn-on-secure-boot).

Useat vaiheet tapahtuvat UEFI-asetuksissasi, firmware-asetusnäytössä, jota kutsuttiin ennen BIOSiksi. `systemctl reboot --firmware-setup` käynnistää uudelleen suoraan siihen.

### Ennen kuin aloitat

Tiedä, mistä luovut:

- Lepotila ei toimi, kun Secure Boot on päällä.
- Joitakin vanhempia tilannekuvia ei voi palauttaa.

Tarkista sitten jokainen näistä:

- **Windows ja BitLocker?** [Keskeytä BitLocker](#windows-and-bitlocker) ennen kuin muutat mitään UEFI-asetuksissasi.
- **Ajan tasalla?** Aja `omarchy update` ja käynnistä uudelleen, jos se pyytää sinua.
- **TPM 2.0 ja IOMMU päällä?** Kytke UEFI-asetuksissasi päälle **TPM 2.0**, tietokoneesi turvasiru (usein nimeltään Intel PTT tai AMD fTPM), ja **IOMMU**, joka aitaa sen, mitä laitteet voivat tavoittaa muistissa (Intel VT-d tai AMD-Vi).
- **Voitko tyhjentää Secure Boot -avaimet?** UEFI-asetustesi on annettava sinun tehdä se. Jotkut kannettavat, kuten monet Razer Bladet, eivät anna, eivätkä voi vielä käyttää Secure Bootia.
- **Vielä Liminessä MBR-levyllä?** Ennen kuin Omarchy voi vaihtaa systemd-bootiin Secure Bootia varten, levyn, jolla EFI system partition on, on käytettävä GPT:tä. Vaihto pysähtyy ennen muutosten tekemistä, jos se löytää MBR:n (`dos`).
- **Mikä käynnistyslataaja?** Aja `omarchy boot backend`. Jos se sanoo `limine`, sinun on käytettävä valikkoa alla olevien vaiheiden sijaan, koska se siirtää ensin tietokoneesi systemd-bootiin, käynnistyslataajaan, jota Secure Boot tarvitsee. Se vie kaksi uudelleenkäynnistystä eikä sitä voi kumota. Siirto poistaa vanhemmat tilannekuvasi, ja Windows saattaa pudota pois käynnistysvalikosta, joten varmista, että tietokoneesi oma käynnistysvalikko voi käynnistää Windowsin ennen kuin aloitat.

### Secure Bootin kytkeminen päälle

1. Tarkista, onko tietokoneesi valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jos se ei tulosta mitään, olet valmis. Jos se ilmoittaa ongelmasta, korjaa se (katso [Vianmääritys](#troubleshooting)) ja aja tarkistus uudelleen.

2. Jos olet jo määrittänyt Omarchy Secure Bootin ja pitänyt sen avaimet tai hallitset avaimiasi `sbctl`:llä, ohita vaiheeseen 3. Jos luotat muihin mukautettuihin Secure Boot -avaimiin, pysähdy tähän ja tarkista asia siltä, joka hallitsee noita avaimia. Niiden vaihtaminen voi estää toista käyttöjärjestelmää käynnistymästä. Muussa tapauksessa käynnistä uudelleen UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup` ja noudata alla olevia firmwareasi koskevia vaiheita siirtyäksesi Setup Modeen. Tallenna lopulliset muutoksesi ja käynnistä Omarchy.

3. Takaisin Omarchyssa ota Secure Boot -avaimet käyttöön:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14:llä käynnistä uudelleen suoraan UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** arvoon **Enabled** ennen Omarchyn käynnistämistä. Ensimmäisellä käynnistyksellä heti **Clear All Secure Boot Keys** -toiminnon jälkeen HP firmware voi pyyhkiä äskettäin käyttöönotetut avaimet kerran (myös suoraan UEFIin siirryttäessä); jos UEFI näyttää vielä **Platform Key: Not Enrolled**, poistu tallentamatta, ota käyttöön vielä kerran ja ota sitten **Secure Boot** käyttöön UEFIissa. Muilla malleilla käynnistä uudelleen normaalisti.

4. Useimmat tietokoneet kytkevät Secure Bootin päälle itse tämän jälkeen. Jos sinun ei tee niin, kytke se päälle UEFI-asetuksissasi. ASUS-levyillä aseta myös **OS Type** arvoon **Windows UEFI Mode**.

   MSI-levyillä, jos UEFI-asetuksissasi on **Secure Boot Preset** -vaihtoehto, varmista, että se on asetettu arvoon **Maximum Security**, myös jos Secure Boot kytkeytyi päälle automaattisesti. Tee tämä ennen BitLockerin jatkamista, jos keskeytit sen. **Hardware/OS Compatibility** preset voi sallia käynnistyskomponentteja, jotka eivät läpäise allekirjoitustarkistuksia.

5. Tarkista, että se toimii. Jokaisen rivin pitäisi sanoa `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jos keskeytit BitLockerin, käynnistä Windowsiin ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Secure Boot -avainten tyhjentäminen

Käytä firmwareasi koskevia vaiheita siirtyäksesi Setup Modeen. Muilla merkeillä valitse vaihtoehto, joka tyhjentää **kaikki** Secure Boot -avaimet. Valitse **Restore Factory Keys** vain, kun nuo vaiheet kehottavat siihen. Vältä **Reset All Keys** ja **Reset BIOS Defaults**. Valikoiden nimet vaihtelevat mallien välillä, joten tarkista tietokoneesi opas, jos et löydä vaihtoehtoa.

| Merkki | Mistä se löytyy |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ota käyttöön **Custom Mode**, sitten **Delete All Keys**. Jätä Custom Mode päälle. Malleilla, joissa on InsydeH2O _Security_ -valikko (kuten XPS 13 DX13260), aseta **Secure Boot** arvoon **Enabled**, **Select Secure Mode** arvoon **Audit Mode**, ota sitten kohdassa _Expert Key Management_ käyttöön **Custom Mode** ja aseta **Delete all Keys** arvoon **YES**; hyväksy mahdollinen vahvistuskoodi, joka näytetään uudelleenkäynnistyksessä. Katso [Vianmääritys](#troubleshooting). Jos näyttö pysyy mustana käynnistyksessä sen jälkeen pöytäkoneella, jossa on näytönohjain, kytke näyttö sen sijaan emolevyyn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Joillakin malleilla **Reset to Setup Mode** ei tyhjennä niitä kaikkia. |
| **ASUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, kytke pois **Provision Factory Default Keys**, sitten _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, sitten _Key Management > Reset to Setup Mode_. Vastaa ei, jos se tarjoaa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (tai _Boot Options_ OmniBookilla): **Clear All Secure Boot Keys**, vahvista sitten uudelleenkäynnistyksessä. |
| **Framework** | _Security > Secure Boot > PK Options_: poista vain **Platform Key (PK)**. Jätä **Enforce Secure Boot** sellaiseksi kuin se on poistaessasi PK:ta. Vältä **Erase all Secure Boot Settings**, mikä voi piilottaa Secure Boot -tilan Linuxilta viallisella firmwarella. Jos jo pyyhit avaimet, kytke **Enforce Secure Boot** pois, valitse **Restore Secure Boot to Factory Settings**, tallenna sitten ja käynnistä Omarchy kerran. Palaa firmwareen poistaaksesi PK:n ja jätä **Enforce Secure Boot** pois päältä, kunnes Omarchy ottaa avaimensa käyttöön. Käyttöönoton ja uudelleenkäynnistyksen jälkeen kytke **Enforce Secure Boot** takaisin päälle UEFIissa, jos Secure Boot pysyy poissa päältä. |

### Windows ja BitLocker

BitLocker on Windowsin levyn salaus, ja se voi vaatia palautusavaintaan, kun käynnistysmääritys muuttuu. Joten jos käytät myös Windowsia BitLockerin kanssa, keskeytä se, kun määrität Secure Bootia. (Keskeyttäminen riittää tässä. Omarchyn asentaminen Windowsin rinnalle on erilaista: siihen BitLocker on [kytkettävä kokonaan pois päältä](04-dual-boot-install.md#bitlocker).)

Tallenna ensin 48-numeroinen palautusavaimesi jonnekin muualle kuin tähän tietokoneeseen. Ennen kuin muutat mitään UEFI-asetuksia, avaa sitten pääte järjestelmänvalvojana Windowsissa ja aja:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kun olet valmis kytkemään BitLockerin takaisin päälle, käynnistä Windows tietokoneesi omasta käynnistysvalikosta ja aja tämä järjestelmänvalvojan päätteessä.

```powershell
manage-bde -protectors -enable C:
```

### Secure Bootin kytkeminen pois päältä

1. Jos käytät Windowsia BitLockerin kanssa, [keskeytä se](#windows-and-bitlocker) ensin.
2. Käynnistä uudelleen UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** arvoon **Disabled**.
3. Takaisin Omarchyssa aja:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jos keskeytit BitLockerin, käynnistä Windowsiin ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Vianmääritys

| Ongelma | Korjaus |
|---|---|
| Tarkistus mainitsee DKMS-moduulit | DKMS-moduulit ovat ajureita, jotka tietokoneesi rakensi itse, eikä Secure Boot voi ladata niitä. Poista sen nimeämä `-dkms`-paketti ja sen jäljelle jäänyt kansio kansiossa `/var/lib/dkms` tai korvaa se Omarchyn allekirjoitetulla versiolla, kuten `linux-omarchy-nvidia-open` paketille `nvidia-open-dkms`. Xbox-ohjaimille aja `omarchy install gaming xbox-controllers`. Allekirjoitetut ajurit tarvitsevat, että `linux-omarchy` on ainoa kernelisi eikä sitä pidätetä päivityksistä. |
| TPM 2.0 puuttuu | Kytke päälle **TPM 2.0** (Intel PTT tai AMD fTPM) UEFI-asetuksissasi. Jos PCR bank -asetus on olemassa, valitse **SHA-256**. |
| IOMMU ei ole saatavilla | Kytke päälle **Intel VT-d** tai **AMD-Vi** UEFI-asetuksissasi. |
| `iommu.passthrough=0 missing or overridden` | Aja `sudo omarchy boot rebuild` ja käynnistä uudelleen. |
| `immutable`-avainvirhe käyttöönoton aikana | Olemassa oleva firmware-avain saattaa estää käyttöönoton. Jos määrität uusilla avaimilla, noudata [firmwareasi koskevia ohjeita](#clearing-secure-boot-keys) siirtyäksesi Setup Modeen. |
| Asennus pyytää yhä tyhjentämään avaimet tai UEFI tarjoaa vain **Audit Mode** | Viallisella Dell firmwarella tyhjennä kaikki Secure Boot -avaimet ja valitse **Audit Mode** UEFIissa. XPS 13 DX13260 InsydeH2O firmwarella (_Security_-välilehti) aseta **Secure Boot** arvoon **Enabled**, **Select Secure Mode** arvoon **Audit Mode**, aseta sitten kohdassa _Expert Key Management_ **Custom Mode** arvoon **Enabled** ja **Delete all Keys** arvoon **YES** ja hyväksy uudelleenkäynnistyksessä näytettävä vahvistuskoodi. Secure Bootin pakottaminen pysyy poissa päältä, kun firmware on Audit Modessa. Käynnistä Omarchy ja avaa _Setup > Security > Secure Boot_. Valitse **Re-enroll Secure Boot keys**, jos sitä tarjotaan, vahvista sitten **Enable Secure Boot now?** ja noudata ohjatun toiminnon uudelleenkäynnistysohjeita. |
| `SecureBoot=0` uudelleenkäynnistyksen jälkeen | Kytke päälle **Secure Boot** UEFI-asetuksissasi. ASUS-levyillä aseta myös **OS Type** arvoon **Windows UEFI Mode**. |
| `extra signature` -virhe | Toinen työkalu, kuten `sbctl sign`, allekirjoitti Omarchyn käynnistystiedostot uudelleen. Aja `sudo omarchy boot secure status` ja käytä `sudo sbctl remove-file <path>` jokaiselle polulle, joka on listattu `sbctl tracking` -rivillä. Jos virhe nimeää kernelin, asenna se uudelleen komennolla `sudo pacman -S linux-omarchy`. Jos se nimeää loaderin, aja `sudo pacman -S systemd-boot-omarchy-signed`. Aja sitten `sudo omarchy boot rebuild`. Älä käytä `sbctl sign` Omarchyn tiedostoihin. |
| Tehdasasetusten palautus tai tilannekuvan palautus kieltäytyy ajamasta | [Kytke Secure Boot pois päältä](#turn-off-secure-boot) ensin. |
