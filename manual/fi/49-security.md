# Tietoturva

Omarchy suhtautuu tietoturvaan äärimmäisen vakavasti. Tämän on tarkoitus olla käyttöjärjestelmä, jolla voit tehdä _Oikeaa Työtä_ _Oikeassa Maailmassa_, jossa kannettavan tietokoneen menettäminen ei voi johtaa tietoturvahätätilanteeseen. Käyttövalmiina, ilman että sinun tarvitsee määrittää mitään:

- **Nykyinen Omarchy ISO salaa järjestelmäsi ja tiedostosi.** Se käyttää LUKSia, tavallista Linuxin levyn salausta. Levyn salasana suojaa tiedostojasi, jos tietokoneesi katoaa tai varastetaan. Vanhemmat asennukset on saatettu asentaa ilman salausta.
- **Palomuuri on päällä.** Kaikki saapuva liikenne estetään lukuun ottamatta sitä vähää, mitä kotiverkko tarvitsee. Katso [palomuuri](#the-firewall).
- **Tietoturvakorjaukset saapuvat nopeasti.** Arch, jakelu jolle Omarchy on rakennettu, on jatkuvasti päivittyvä jakelu, joten korjaus mihin tahansa haavoittuvuuteen on saatavilla heti, kun se on paketoitu. Aja `omarchy update`, ja se on sinulla.
- **Ohjelmistosi tulee lyhyestä lähdeluettelosta.** Katso [mistä ohjelmistosi tulee](#where-your-software-comes-from).

Tämän luvun loppuosa käsittelee sitä, mitä voit muuttaa: salasanojasi, sitä, milloin kone kysyy niitä, koneen luovuttamista eteenpäin ja Secure Bootia. Sormenjälki- ja FIDO2-kirjautumisesta katso [laitteistotodennus](38-hardware-authentication.md).

## Salasanojen vaihtaminen

Salatussa asennuksessa on kaksi salasanaa: toinen avaa aseman lukituksen käynnistyksessä, toinen on kirjautumista ja `sudo`-komentoa varten. Asennus tekee niistä samat, ja _Update > Password_ Omarchy-valikossa (`Super + Space`) vaihtaa molemmat yhdessä, joten ne pysyvät samoina. Se kysyy nykyistä aseman salasanaa, sitten uutta, vaihtaa aseman salasanan ja asettaa sitten kirjautumissalasanasi vastaamaan sitä.

- Koneella, jossa ei ole aseman salausta, se vaihtaa vain kirjautumissalasanasi.
- Jos vaihto keskeytyy, aja _Update > Password_ uudelleen. Se kysyy salasanaa, joka avaa aseman lukituksen nyt, viimeistelee vaihdon ja asettaa kirjautumissalasanasi siksi.
- Vaihtaaksesi toisen salatun aseman salasanan aja `omarchy drive password` päätteessä.

## Salasanaton sudo

Joskus haluat, että `sudo` lakkaa kysymästä, useimmiten silloin, kun tekoälyagentti tekee puolestasi pitkän rupeaman järjestelmätyötä. _Setup > Security > Passwordless Sudo_ kytkee sen päälle, ja se pysyy päällä, myös uudelleenkäynnistysten yli, kunnes kytket sen pois päältä. Varoituskuvake, useimmissa teemoissa punainen, istuu koko ajan muiden ilmaisimien vieressä yläpalkissa. Napsauta sitä tai aja komento uudelleen kytkeäksesi salasanattoman sudon pois päältä. Päätteestä se on `omarchy security passwordless sudo`.

Jos komento ilmoittaa valtuutus- tai siivousvirheestä, korjaa se ennen uutta yritystä: virhe ei tarkoita, että salasanaton sudo on pois päältä.

Ole tämän suhteen selvänäköinen: kun se on päällä, mikä tahansa käyttäjänäsi käynnissä oleva voi tehdä mitä tahansa root-käyttäjänä ilman, että kysytään. Se on koko idea, ja se on myös koko riski.

## Levyn lukitus

Tietokoneella, jossa on TPM 2.0 -tietoturvasiru, _Setup > Security > Disk Lock_ sitoo salatun levysi tähän tietokoneeseen. Kirjoitat edelleen saman levyn salasanan käynnistyksessä, mutta se toimii vain yhdessä sirun kanssa, joten joku, joka ottaa levyn irti tai kopioi sen, ei voi avata sitä pelkällä salasanalla. Uusi asennus kytkee tämän normaalisti päälle itsestään, kun tietokone tukee sitä, mutta jättää sen pois päältä itse valmistelemaltasi salatulta levyltä.

Sen kytkeminen päälle antaa sinulle palautusavaimen, ellei levyllä jo ole sellaista. Tallenna se salasanojen hallintaohjelmaasi: se avaa levyn, jos siru koskaan nollataan tai vaihdetaan. Valitse Disk Lock uudelleen kytkeäksesi sen pois päältä, mikä sinun tulisi tehdä ennen levyn siirtämistä toiseen tietokoneeseen tai emolevyn vaihtamista. Päätteessä `omarchy security tpm` tekee saman.

## Salasanaton kirjautuminen

Joidenkin koneiden on käynnistyttävä ilman, että kukaan on paikalla kirjoittamassa levyn salasanaa: etäkoneen, kotipalvelimen tai koneen, jonka olet luovuttanut agentille. _Setup > Security > Passwordless Login_ asettaa käynnistyslevykuvaan avaimen, joka avaa levyn lukituksen, joten kone käynnistyy suoraan työpöydällesi. Lepotilasta herääminenkin lakkaa kysymästä salasanaasi. Se pysyy päällä, varoituskuvake yläpalkissa, kunnes napsautat kyseistä kuvaketta tai ajat sen uudelleen kytkeäksesi sen pois päältä, mikä poistaa avaimen levyltä.

Kun se on päällä, salaus ei enää suojaa konetta siltä, joka sen vie: avain kulkee sen mukana. Pidä sitä päällä vain niin kauan kuin tarvitset sitä. (Tällaisten koneiden valvomatonta asennusta varten katso [valvomattomat asennukset](06-unattended-installs.md).)

## SSH-avaimet

Jokaisella tietokoneella, jossa on TPM, vuodesta 2016 lähtien useimpiin kannettaviin sisäänrakennettu tietoturvasiru, voi olla oma SSH-avaimensa, sidottuna kyseiseen siruun. Mitään salaista ei koskaan kopioida tietokoneidesi välillä, ja kannettavan menettäminen tarkoittaa yhden avaimen poistamista. Aja `omarchy security ssh key` nähdäksesi tämän tietokoneen julkisen avaimen. Ensimmäisellä kerralla se luo sellaisen.

Avain toimii ilman tunnuslausetta tai kehotetta, ja sen tiedosto on hyödytön millä tahansa muulla koneella, joten sitä ei voi kopioida pois ja käyttää muualla. Ohjelma, joka on käynnissä sinuna tällä tietokoneella, voi silti käyttää sitä käynnissä ollessaan. TPM-avaimet ovat ECDSA-avaimia, eivät Ed25519-avaimia, minkä sekä GitHub että OpenSSH hyväksyvät.

Tietokone ilman TPM:ää, kuten Apple Silicon Mac, ei saa avainta Omarchylta. Tuo omasi, tunnuslauseen kanssa.

Käyttääksesi avainta tietokoneidesi välillä kirjaudu sisään komennolla `gh auth login`, jotta Publish ja Revoke näkyvät SSH-valikossa.

1. Valitse _Setup > Security > SSH > Publish Key to GitHub_ jokaisella tietokoneella tai aja `omarchy security ssh publish`. Se luo avaimen, jos sellaista ei vielä ole, kopioi sen ja avaa GitHubin sivun sen lisäämistä varten. Otsikoi se tietokoneen nimellä, jotta voit erottaa ne toisistaan. Sen avulla voit myös tehdä `git push` -toiminnon SSH:n yli.
2. Valitse tietokoneella, jolle haluat kirjautua, _Setup > Security > SSH > Allow Logins_ ja valitse avaintesi hakeminen GitHubista.
3. Kun lisäät tai poistat käytöstä tietokoneen, valitse _Setup > Security > SSH > Sync Keys from GitHub_ (tai aja `omarchy security ssh sync`) niillä, joille kirjaudut. Se lisää sen jälkeen julkaistut avaimet ja poistaa ne, jotka olet poistanut GitHubista. Käsin lisäämäsi avaimet jätetään rauhaan. Jokainen tili on kiinnitetty GitHub-tilinsä ID:hen, joten jos joku muu joskus kaappaa käyttäjätunnuksesi, synkronointi kieltäytyy sen sijaan, että päästäisi hänen avaimensa sisään. Kun olet nimennyt oman tilisi uudelleen, synkronoi uusi nimi.

Tietokoneen käytöstä poistamiseksi tai kadottamasi tietokoneen yhteyden katkaisemiseksi valitse _Setup > Security > SSH > Revoke Key on GitHub_ (tai aja `omarchy security ssh revoke`). Se avaa GitHubin sivun avaimistasi ja näyttää tämän tietokoneen sormenjäljen, jotta voit poistaa oikean, ja synkronoi sitten vaiheen 3 mukaisesti. Jos poistat GitHub-tilisi viimeisen avaimen, synkronointi kieltäytyy sen sijaan, että lukitsisi sinut ulos, joten poista sen `github:`-rivi tiedostosta `~/.ssh/authorized_keys` käsin.

Jos jokaisella synkronoidun tilin avaimella on jo paikallisia SSH-rajoituksia, synkronointi tallentaa sen GitHub-tilin ID:n `# omarchy-ssh-sync` -kommenttiin tiedostossa `~/.ssh/authorized_keys`. Poista kyseinen kommentti lopettaaksesi synkronoinnin ja säilyttääksesi rajoitetut avaimesi.

GitHub poistaa avaimet, joita ei ole käytetty sen kanssa vuoteen. Tietokone, joka kirjautuu vain muihin tietokoneisiisi, putoaa pois sillä tavalla, ja seuraava synkronointi poistaa sen käyttöoikeuden.

## SSH-agentti

TPM:llä varustetulla tietokoneella Omarchy ajaa SSH-agenttia käyttövalmiina: TPM-agenttia, joka pitää hallussaan tämän tietokoneen avainta. Muut avaimet, jotka lisäät komennolla `ssh-add`, menevät sen takana olevaan OpenSSH:n omaan agenttiin, joten yksi agentti palvelee molempia, ja kirjoitat avaimen tunnuslauseen kerran kirjautumista kohden.

Jos määritit aiemmin vanhemman gcr-agentin, Omarchy jätti sen rauhaan. Valitse _Setup > Security > SSH > Switch to TPM_ siirtyäksesi siihen, kirjaudu sitten ulos ja takaisin sisään. Se luo tämän tietokoneen avaimen, ja jos `~/.ssh/config` lähettää ssh:n gcr:lle, se osoittaa kyseisen rivin TPM-agenttiin ja säilyttää vanhan tiedoston nimellä `~/.ssh/config.bak`. Aja `ssh-add path/to/private-key` jokaisen kirjautumisen jälkeen avataksesi avaimen, jonka gcr avasi aiemmin avainnipustasi.

Jos käytät 1Passwordia SSH:hon, sen `IdentityAgent`-rivi tiedostossa `~/.ssh/config` lähettää ssh:n tämän tietokoneen avaimen ohi, ja `omarchy security ssh key` kertoo niin. Poista kyseinen rivi käyttääksesi TPM-avainta tai pidä molemmat: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` näyttää, miten TPM-agentti saa yhteyden myös 1Passwordin avaimiin.

## Palomuuri

Palomuuri on oletuksena päällä ja estää kaiken saapuvan liikenteen, muutamia poikkeuksia lukuun ottamatta:

| Sisään päästetään | Miksi |
| --- | --- |
| Portti 53317 | [LocalSend](https://localsend.org/) tiedostojen jakaminen |
| Multicast DNS (portti 5353) | Antaa tulostimien ja muiden verkkosi laitteiden löytää toisensa. Se ilmoittaa siellä myös tietokoneesi nimen. |
| Ping, DHCP ja UPnP-haku | UFW:n tavalliset sallimiset, mukaan lukien osoitteen saaminen reitittimeltäsi |
| DNS-kyselyt Docker-säiliöistä | Hyväksytään vain Docker-sillan osoitteessa (172.17.0.1), tietokoneen omassa nimipalvelussa, Dockerin säiliöilleen antamilta yksityisiltä osoitealueilta |

Kaksi muutakin asiaa on lukittu, joiden saattaisit odottaa olevan auki:

- **SSH on pois päältä**, kunnes kytket sen päälle valikon _Setup > Security > SSH > Allow Logins_ kautta, mikä valtuuttaa SSH-avaimesi, kytkee salasanakirjautumiset pois päältä ja vasta sitten avaa portin 22 (nopeusrajoitettuna raa'an voiman hyökkäyksiä vastaan). _Stop Logins_ samassa valikossa kytkee sen taas pois päältä.
- **Docker ei voi vahingossa avata portteja maailmalle.** Omarchy käyttää [ufw-docker](https://github.com/chaifeng/ufw-docker) -määritystä estääkseen säiliöidesi paljastumisen.

## Mistä ohjelmistosi tulee

Oletuksena Omarchy luottaa vain paketteihin Archin omista core/extra/multilib-pakettivarastoista (ARM-koneilla Arch Linux ARM:n pakettivarastoista) ja omasta Omarchy Package Repository -pakettivarastostaan. Voit asentaa ohjelmistoja AUR:sta, mutta perusasennus ei tee niin. Vain muutamat valinnaiset asennukset, kuten kolmannen osapuolen selaimet, hakevat AUR:sta.

Omarchyn jakeluinfrastruktuuria (ISOja, Omarchy-paketteja, Arch-peiliä) isännöidään Cloudflaren CDN:ssä, sen DDoS-suojauksen takana, mikä pitää sen saatavilla. Kaikki on allekirjoitettu, katso [allekirjoitusavaimet](#signing-keys).

## Jo käyttämäsi koneen luovuttaminen eteenpäin

Jos luovutat koneesi jollekulle muulle, sinun ei tarvitse asentaa sitä uudelleen. Aja _Remove > Factory Reset_ Omarchy-valikossa, kirjoita `reset` vahvistaaksesi, syötä levyn salauksen salasanasi, jos sitä kysytään, ja käynnistä uudelleen.

Se pyyhkii jokaisen käyttäjätilin ja kaiken hakemistossa `/home`, heittää pois kaikki asennuksen jälkeen tekemäsi paketit ja järjestelmämuutokset ja tyhjentää koneen identiteetin: verkkoyhteydet, isäntäavaimet ja kaiken. Takaisin käynnistyy ensimmäisen käynnistyksen asennusvelho, valmiina uutta omistajaansa varten syöttämään oman nimensä ja salasanan, joka avaa myös levyn lukituksen, jos se on salattu.

Kolme asiaa, jotka on hyvä tietää ensin:

- Se toimii palauttamalla asennusohjelman ottaman peruslinjan [tilannevedoksen](48-system-snapshots.md), joten se on saatavilla vain koneilla, jotka on asennettu Omarchy ISOsta.
- Tehdasasetusten palautus ei ole turvallinen pyyhintä. Salaamattomalla levyllä se poistaa tiedostosi, ja salatulla se vaihtaa salasanan salaamatta uudelleen sitä, mikä siellä oli. Jos tiedot olivat arkaluonteisia, käytä levyn valmistajan turvallista pyyhintämenettelyä ennen uudelleenasennusta ja koneen luovuttamista.
- Jos kytkit Secure Bootin päälle, [kytke se pois päältä](#turn-off-secure-boot) ennen palautusta. Kone, joka siirrettiin systemd-bootiin Secure Bootia varten, palaa alkuperäiseen käynnistyslataajaansa, joten sen seuraava omistaja määrittää Secure Bootin alusta alkaen.

## Allekirjoitusavaimet

Jokainen Omarchy ISO ja paketti on allekirjoitettu, joten voit tarkistaa, että lataamasi on se, minkä Omarchy julkaisi. Julkinen avain kaikille ISO-allekirjoituksille ja Omarchy-varaston paketeille on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([tarkista osoitteessa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketti `omarchy/omarchy-keyring` sisältää sen myös, ja sen kautta mahdollinen tuleva avaimen vaihto saapuu koneellesi.

Löydät minkä tahansa ISO-julkaisun allekirjoituksen lisäämällä `.sig` sen URL-osoitteeseen, kuten `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` tai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kiina-version ISOt alkavat sen sijaan nimellä `omarchy-cn`, kuten `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot saa tietokoneesi tarkistamaan, että käynnistyslataaja (pieni ohjelma, joka käynnistää Omarchyn) ja ydin on allekirjoitettu, ennen kuin se käynnistää ne, joten mikään peukaloitu ei voi latautua käynnistyksessä. Et tarvitse sitä jokapäiväiseen käyttöön, mutta jotkin pelit tarvitsevat, kuten [Fortnite](23-gaming.md#fortnite).

Se toimii useimmissa Intel- ja AMD-tietokoneissa sekä UEFI ARM64 -koneissa, joissa on TPM 2.0, ARM SMMU ja allekirjoitettu ARM64-ydin (`linux-omarchy-efi-signed`, kuten tuetut Snapdragon-kannettavat). Se ei ole saatavilla Maceissa, Raspberry Pissa, Steam Deckissä tai ARM-koneissa, joissa ei ole TPM 2.0:aa tai UEFI Secure Boot -avainten hallintaa.

Helpoin tapa määrittää se on _Setup > Security > Secure Boot_ Omarchy-valikossa (`Super + Space`), joka ohjaa sinut määrityksen läpi ja avautuu uudelleen jokaisen uudelleenkäynnistyksen jälkeen. Jos kyseistä valikkokohtaa ei ole siellä, Secure Boot ei ole saatavilla tässä asennuksessa. Alla olevat vaiheet ovat sama asia käsin tehtynä. MSI-emolevyillä tarkista myös laiteohjelmiston esiasetus kohdan [Secure Bootin ottaminen käyttöön](#turn-on-secure-boot) vaiheesta 4.

Useat vaiheet tapahtuvat UEFI-asetuksissasi, laiteohjelmiston määritysnäytössä, jota aiemmin kutsuttiin BIOSiksi. `systemctl reboot --firmware-setup` käynnistää uudelleen suoraan siihen.

### Ennen kuin aloitat

Tiedä, mistä luovut:

- Horrostila ei toimi, kun Secure Boot on päällä.
- Joitakin vanhempia tilannevedoksia ei voi palauttaa.

Tarkista sitten jokainen näistä:

- **Windows ja BitLocker?** [Keskeytä BitLocker](#windows-and-bitlocker) ennen kuin muutat mitään UEFI-asetuksissasi.
- **Ajan tasalla?** Aja `omarchy update` ja käynnistä uudelleen, jos se pyytää sinua tekemään niin.
- **TPM 2.0 ja IOMMU päällä?** Kytke UEFI-asetuksissasi päälle **TPM 2.0**, tietokoneesi tietoturvasiru (jota kutsutaan usein nimellä Intel PTT tai AMD fTPM), ja **IOMMU**, joka rajaa, mitä laitteet voivat tavoittaa muistissa (Intel VT-d tai AMD-Vi).
- **Voitko tyhjentää Secure Boot -avaimet?** UEFI-asetustesi on sallittava se. Jotkin kannettavat, kuten monet Razer Bladet, eivät salli, eivätkä ne voi vielä käyttää Secure Bootia.
- **Vielä Limine ja MBR-levy?** Ennen kuin Omarchy voi vaihtaa systemd-bootiin Secure Bootia varten, EFI-järjestelmäosiotasi säilyttävän levyn on käytettävä GPT:tä. Vaihto pysähtyy ennen muutosten tekemistä, jos se löytää MBR:n (`dos`).
- **Mikä käynnistyslataaja?** Aja `omarchy boot backend`. Jos se sanoo `limine`, sinun on käytettävä valikkoa alla olevien vaiheiden sijaan, koska se siirtää tietokoneesi ensin systemd-bootiin, käynnistyslataajaan, jota Secure Boot tarvitsee. Se vaatii kaksi uudelleenkäynnistystä eikä sitä voi perua. Siirto poistaa vanhemmat tilannevedoksesi, ja Windows saattaa pudota pois käynnistysvalikosta, joten varmista ennen aloittamista, että tietokoneesi oma käynnistysvalikko voi käynnistää Windowsin.

### Secure Bootin ottaminen käyttöön

1. Tarkista, onko tietokoneesi valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jos se ei tulosta mitään, olet valmis. Jos se ilmoittaa ongelmasta, korjaa se (katso [Vianmääritys](#troubleshooting)) ja aja tarkistus uudelleen.

2. Jos olet jo määrittänyt Omarchy Secure Bootin ja säilyttänyt sen avaimet tai hallitset avaimiasi `sbctl`:llä, siirry vaiheeseen 3. Jos luotat muihin mukautettuihin Secure Boot -avaimiin, pysähdy tähän ja tarkista asia siltä, joka hallitsee kyseisiä avaimia. Niiden muuttaminen voi estää toista käyttöjärjestelmää käynnistymästä. Muussa tapauksessa käynnistä uudelleen UEFI-asetuksiisi komennolla `systemctl reboot --firmware-setup` ja seuraa alla olevia laiteohjelmistosi vaiheita siirtyäksesi Setup Mode -tilaan. Tallenna lopulliset muutoksesi ja käynnistä Omarchy.

3. Takaisin Omarchyssa rekisteröi Secure Boot -avaimet:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14:llä käynnistä uudelleen suoraan UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** tilaan **Enabled** ennen Omarchyn käynnistämistä. Ensimmäisellä käynnistyksellä heti **Clear All Secure Boot Keys** -toiminnon jälkeen HP:n laiteohjelmisto voi pyyhkiä juuri rekisteröidyt avaimet kerran (myös silloin, kun siirryt UEFIin suoraan); jos UEFI näyttää edelleen **Platform Key: Not Enrolled**, poistu tallentamatta, rekisteröi vielä kerran ja ota sitten **Secure Boot** käyttöön UEFIssa. Muilla malleilla käynnistä uudelleen normaalisti.

4. Useimmat tietokoneet kytkevät Secure Bootin päälle itsestään tämän jälkeen. Jos omasi ei tee niin, kytke se päälle UEFI-asetuksissasi. ASUS-emolevyillä aseta myös **OS Type** tilaan **Windows UEFI Mode**.

   MSI-emolevyillä, jos UEFI-asetuksissasi on **Secure Boot Preset** -vaihtoehto, varmista, että se on asetettu tilaan **Maximum Security**, vaikka Secure Boot olisi kytkeytynyt päälle automaattisesti. Tee tämä ennen BitLockerin jatkamista, jos keskeytit sen. **Hardware/OS Compatibility** -esiasetus voi sallia käynnistyskomponentteja, jotka eivät läpäise allekirjoitustarkistuksia.

5. Tarkista, että se toimii. Jokaisen rivin pitäisi sanoa `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jos keskeytit BitLockerin, käynnistä Windows ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Secure Boot -avainten tyhjentäminen

Käytä laiteohjelmistosi vaiheita siirtyäksesi Setup Mode -tilaan. Muilla merkeillä valitse vaihtoehto, joka tyhjentää **kaikki** Secure Boot -avaimet. Valitse **Restore Factory Keys** vain, kun kyseiset vaiheet niin kehottavat. Vältä vaihtoehtoja **Reset All Keys** ja **Reset BIOS Defaults**. Valikoiden nimet vaihtelevat mallien välillä, joten tarkista tietokoneesi käyttöopas, jos et löydä vaihtoehtoa.

| Merkki | Mistä se löytyy |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ota käyttöön **Custom Mode** ja valitse sitten **Delete All Keys**. Jätä Custom Mode päälle. Malleissa, joissa on InsydeH2O _Security_ -valikko (kuten XPS 13 DX13260), aseta **Secure Boot** tilaan **Enabled**, **Select Secure Mode** tilaan **Audit Mode**, ota sitten kohdassa _Expert Key Management_ käyttöön **Custom Mode** ja aseta **Delete all Keys** tilaan **YES**; hyväksy uudelleenkäynnistyksen yhteydessä näytettävä vahvistuskoodi. Katso [Vianmääritys](#troubleshooting). Jos näyttö jää sen jälkeen käynnistyksessä mustaksi pöytätietokoneella, jossa on näytönohjain, kytke näyttö sen sijaan emolevyyn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Joissakin malleissa **Reset to Setup Mode** ei tyhjennä niitä kaikkia. |
| **ASUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** tilaan **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: aseta **Secure Boot Mode** tilaan **Custom**, kytke pois päältä **Provision Factory Default Keys**, sitten _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** tilaan **Custom**, sitten _Key Management > Reset to Setup Mode_. Vastaa ei, jos se tarjoaa vaihtoehtoa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: aseta **Secure Boot Mode** tilaan **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (tai _Boot Options_ OmniBookissa): **Clear All Secure Boot Keys**, vahvista sitten uudelleenkäynnistyksen yhteydessä. |
| **Framework** | _Security > Secure Boot > PK Options_: poista vain **Platform Key (PK)**. Jätä **Enforce Secure Boot** ennalleen, kun poistat PK:n. Vältä vaihtoehtoa **Erase all Secure Boot Settings**, joka voi piilottaa Secure Bootin tilan Linuxilta kyseisessä laiteohjelmistossa. Jos jo pyyhit avaimet, kytke **Enforce Secure Boot** pois päältä, valitse **Restore Secure Boot to Factory Settings**, tallenna sitten ja käynnistä Omarchy kerran. Palaa laiteohjelmistoon poistaaksesi PK:n ja jätä **Enforce Secure Boot** pois päältä, kunnes Omarchy rekisteröi avaimensa. Kun olet rekisteröinyt ja käynnistänyt uudelleen, kytke **Enforce Secure Boot** takaisin päälle UEFIssa, jos Secure Boot pysyy pois päältä. |

### Windows ja BitLocker

BitLocker on Windowsin levyn salaus, ja se voi vaatia palautusavaintaan, kun käynnistysmääritys muuttuu. Jos siis käytät myös Windowsia BitLockerin kanssa, keskeytä se, kun määrität Secure Bootia. (Keskeyttäminen riittää tässä. Omarchyn asentaminen Windowsin rinnalle on eri asia: sitä varten BitLocker on [kytkettävä kokonaan pois päältä](04-dual-boot-install.md#bitlocker).)

Tallenna ensin 48-numeroinen palautusavaimesi jonnekin muualle kuin tähän tietokoneeseen. Avaa sitten, ennen kuin muutat mitään UEFI-asetuksia, päätte järjestelmänvalvojana Windowsissa ja aja:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kun olet valmis kytkemään BitLockerin takaisin päälle, käynnistä Windows tietokoneesi omasta käynnistysvalikosta ja aja tämä järjestelmänvalvojan päätteessä.

```powershell
manage-bde -protectors -enable C:
```

### Secure Bootin poistaminen käytöstä

1. Jos käytät Windowsia BitLockerin kanssa, [keskeytä se](#windows-and-bitlocker) ensin.
2. Käynnistä uudelleen UEFI-asetuksiisi komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** tilaan **Disabled**.
3. Takaisin Omarchyssa aja:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jos keskeytit BitLockerin, käynnistä Windows ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Vianmääritys

| Ongelma | Korjaus |
|---|---|
| Tarkistus mainitsee DKMS-moduulit | DKMS-moduulit ovat ajureita, jotka tietokoneesi rakensi itse, eikä Secure Boot voi ladata niitä. Poista sen nimeämä `-dkms`-paketti ja sen jäljelle jäänyt kansio hakemistossa `/var/lib/dkms` tai korvaa se Omarchyn allekirjoitetulla versiolla, kuten `linux-omarchy-nvidia-open` paketille `nvidia-open-dkms`. Xbox-ohjaimia varten aja `omarchy install gaming xbox-controllers`. Allekirjoitetut ajurit vaativat, että `linux-omarchy` on ainoa ytimenäsi eikä sitä pidätetä päivityksistä. |
| TPM 2.0 puuttuu | Kytke **TPM 2.0** (Intel PTT tai AMD fTPM) päälle UEFI-asetuksissasi. Jos siellä on PCR-pankkiasetus, valitse **SHA-256**. |
| IOMMU ei ole käytettävissä | Kytke **Intel VT-d** tai **AMD-Vi** päälle UEFI-asetuksissasi. |
| `iommu.passthrough=0 missing or overridden` | Aja `sudo omarchy boot rebuild` ja käynnistä uudelleen. |
| `immutable`-avainvirhe rekisteröinnin aikana | Olemassa oleva laiteohjelmiston avain saattaa estää rekisteröinnin. Jos määrität uusilla avaimilla, seuraa [laiteohjelmistosi ohjeita](#clearing-secure-boot-keys) siirtyäksesi Setup Mode -tilaan. |
| Määritys pyytää jatkuvasti tyhjentämään avaimet tai UEFI tarjoaa vain **Audit Mode** -tilan | Tyhjennä kyseisessä Dellin laiteohjelmistossa kaikki Secure Boot -avaimet ja valitse **Audit Mode** UEFIssa. XPS 13 DX13260:n InsydeH2O-laiteohjelmistossa (_Security_-välilehti) aseta **Secure Boot** tilaan **Enabled**, **Select Secure Mode** tilaan **Audit Mode**, aseta sitten kohdassa _Expert Key Management_ **Custom Mode** tilaan **Enabled** ja **Delete all Keys** tilaan **YES** ja hyväksy uudelleenkäynnistyksen yhteydessä näytettävä vahvistuskoodi. Secure Bootin valvonta pysyy pois päältä, kun laiteohjelmisto on Audit Mode -tilassa. Käynnistä Omarchy ja avaa _Setup > Security > Secure Boot_. Valitse **Re-enroll Secure Boot keys**, jos sitä tarjotaan, vahvista sitten **Enable Secure Boot now?** ja seuraa velhon uudelleenkäynnistysohjeita. |
| `SecureBoot=0` uudelleenkäynnistyksen jälkeen | Kytke **Secure Boot** päälle UEFI-asetuksissasi. ASUS-emolevyillä aseta myös **OS Type** tilaan **Windows UEFI Mode**. |
| `extra signature` -virhe | Toinen työkalu, kuten `sbctl sign`, allekirjoitti Omarchyn käynnistystiedostot uudelleen. Aja `sudo omarchy boot secure status` ja käytä komentoa `sudo sbctl remove-file <path>` jokaiselle `sbctl tracking` -rivillä luetellulle polulle. Jos virhe nimeää ytimen, asenna se uudelleen komennolla `sudo pacman -S linux-omarchy`. Jos se nimeää lataajan, aja `sudo pacman -S systemd-boot-omarchy-signed`. Aja sitten `sudo omarchy boot rebuild`. Älä käytä `sbctl sign` -komentoa Omarchyn tiedostoihin. |
| Tehdasasetusten palautus tai tilannevedoksen palautus kieltäytyy käynnistymästä | [Kytke Secure Boot pois päältä](#turn-off-secure-boot) ensin. |
