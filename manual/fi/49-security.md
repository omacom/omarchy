# Tietoturva

Omarchy suhtautuu tietoturvaan erittäin vakavasti. Tämän on tarkoitus olla käyttöjärjestelmä, jolla voit tehdä _Todellista Työtä_ _Todellisessa Maailmassa_, jossa kannettavan tietokoneen menettäminen ei voi johtaa tietoturvahätätilanteeseen. Valmiina käyttöön, ilman että sinun tarvitsee määrittää mitään:

- **Nykyinen Omarchy ISO salaa järjestelmäsi ja tiedostosi.** Se käyttää LUKS:ia, Linuxin vakiolevysalausta. Levysalasanasi suojaa tiedostojasi, jos tietokoneesi katoaa tai varastetaan. Vanhemmat asennukset on saatettu asentaa ilman salausta.
- **Palomuuri on päällä.** Kaikki saapuva liikenne estetään lukuun ottamatta sitä vähäistä määrää, jota kotiverkko tarvitsee. Katso [palomuuri](#the-firewall).
- **Tietoturvakorjaukset saapuvat nopeasti.** Arch, jakelu, jolle Omarchy on rakennettu, on jatkuvasti päivittyvä jakelu, joten korjaus mihin tahansa haavoittuvuuteen on saatavilla heti, kun se on paketoitu. Aja `omarchy update`, niin saat sen.
- **Ohjelmistosi tulee lyhyeltä listalta lähteitä.** Katso [mistä ohjelmistosi tulee](#where-your-software-comes-from).

Tämän luvun loppuosa käsittelee sitä, mitä voit muuttaa: salasanojasi, sitä, milloin kone kysyy niitä, sitä, miten kone luovutetaan eteenpäin, ja Secure Bootia. Sormenjälki- ja FIDO2-kirjautumisesta katso [laitteistotodennus](38-hardware-authentication.md).

## Salasanojen vaihtaminen

Salatussa asennuksessa on kaksi salasanaa: yksi avaa aseman käynnistyksessä, toinen on kirjautumista ja `sudo`-käyttöä varten. Asennus tekee niistä samat, ja Omarchy-valikon _Päivitys > Salasana_ (`Super + Space`) vaihtaa molemmat yhdessä, joten ne pysyvät samoina. Se kysyy nykyistä aseman salasanaa, sitten uutta salasanaa, vaihtaa aseman salasanan ja asettaa sitten kirjautumissalasanasi vastaamaan sitä.

- Koneella, jossa ei ole aseman salausta, se vaihtaa vain kirjautumissalasanasi.
- Jos vaihto keskeytyy, aja _Päivitys > Salasana_ uudelleen. Se kysyy salasanaa, joka avaa aseman nyt, viimeistelee vaihdon ja asettaa kirjautumissalasanasi siksi.
- Vaihtaaksesi toisen salatun aseman salasanan aja `omarchy drive password` päätteessä.

## Salasanaton sudo

Joskus haluat, että `sudo` lakkaa kysymästä, useimmiten silloin, kun AI-agentti tekee puolestasi pitkän jakson järjestelmätyötä. _Asetukset > Tietoturva > Salasanaton sudo_ kysyy, kuinka pitkäksi aikaa pääsy sallitaan: **15 minuuttia**, **1 tunti**, **1 päivä** tai **Pysyvästi**. Punainen varoituskuvake ilmestyy muiden ilmaisimien viereen yläpalkkiin niin kauan kuin pääsy on aktiivinen. Napsauta sitä tai aja komento uudelleen kytkeäksesi pääsyn pois. Voit myös antaa oman minuuttimääräsi (1–1440) komennolla `omarchy security passwordless sudo 30` tai käyttää komentoa `omarchy security passwordless sudo permanent`.

Ajoitettu pääsy vanhenee automaattisesti, myös heti sen jälkeen, kun kone palautuu lepotilasta, joka ylitti määräajan. Tietokoneen uudelleenkäynnistäminen lopettaa sen aikaisin. Pysyvä pääsy säilyy uudelleenkäynnistysten yli ja pysyy käytössä, kunnes poistat sen käytöstä.

Omarchy-päivitys voi lopettaa ajoitetun pääsyn aikaisin. Ja jos komento ilmoittaa valtuutus- tai siivousvirheestä, ratkaise se ennen uutta yritystä: virhe ei tarkoita, että salasanaton pääsy on pois päältä.

Tee itsellesi selväksi tämä: kun se on päällä, mikä tahansa käyttäjänäsi ajettava voi tehdä mitä tahansa pääkäyttäjänä ilman, että siltä kysytään. Se on koko tarkoitus, ja se on myös koko riski.

## Salasanaton kirjautuminen

Joidenkin koneiden on käynnistyttävä ilman, että kukaan on paikalla kirjoittamassa levysalasanaa: etäkone, kotipalvelin tai kone, jonka olet luovuttanut agentille. _Asetukset > Tietoturva > Salasanaton kirjautuminen_ asettaa levyn avaavan avaimen käynnistyskuvaan, joten kone käynnistyy suoraan työpöydällesi **Seuraavaa käynnistystä**, **Seuraavia 3 käynnistystä** tai **Aina** varten. Herääminen lepotilasta lakkaa myös kysymästä salasanaasi. Aja se uudelleen kytkeäksesi sen pois, mikä poistaa avaimen levyltä.

Kun se on päällä, salaus ei enää suojaa konetta ketään sen ottavaa vastaan: avain kulkee sen mukana. Kytke se päälle vain niin pitkäksi aikaa kuin tarvitset sitä. (Tällaisten koneiden kädetöntä asennusta varten katso [valvomattomat asennukset](06-unattended-installs.md).)

## SSH-avaimet

Jokaisella tietokoneella, jossa on TPM, useimpiin kannettaviin tietokoneisiin vuodesta 2016 lähtien sisäänrakennettu turvapiiri, voi olla oma SSH-avaimensa, joka on sidottu kyseiseen piiriin. Mitään salaista ei koskaan kopioida tietokoneidesi välillä, ja kannettavan tietokoneen menettäminen tarkoittaa yhden avaimen poistamista. Aja `omarchy security ssh key` nähdäksesi tämän tietokoneen julkisen avaimen. Ensimmäisellä kerralla se luo yhden.

Avain toimii ilman tunnuslausetta tai kehotetta, ja sen tiedosto on hyödytön millä tahansa muulla koneella, joten sitä ei voi kopioida pois ja käyttää muualla. Ohjelma, jota ajetaan sinuna tällä tietokoneella, voi silti käyttää sitä ajon aikana. TPM-avaimet ovat ECDSA-avaimia, eivät Ed25519-avaimia, ja sekä GitHub että OpenSSH hyväksyvät ne.

Tietokone, jossa ei ole TPM:ää, kuten Apple Silicon Mac, ei saa avainta Omarchylta. Tuo omasi tunnuslauseen kanssa.

Käyttääksesi avainta tietokoneidesi välillä kirjaudu sisään komennolla `gh auth login`, jotta Julkaise ja Peruuta näkyvät SSH-valikossa.

1. Valitse _Asetukset > Tietoturva > SSH > Julkaise SSH-avain GitHubiin_ jokaisella tietokoneella tai aja `omarchy security ssh publish`. Se luo avaimen, jos sellaista ei vielä ole, kopioi sen ja avaa GitHubin sivun sen lisäämistä varten. Otsikoi se tietokoneen nimellä, jotta voit erottaa ne toisistaan. Se myös mahdollistaa sen, että voit tehdä `git push` -toiminnon SSH:n kautta.
2. Valitse tietokoneella, johon haluat kirjautua, _Asetukset > Tietoturva > SSH > Salli SSH-kirjautumiset_ ja valitse avaintesi hakeminen GitHubista.
3. Kun lisäät tai poistat tietokoneen käytöstä, valitse _Asetukset > Tietoturva > SSH > Synkronoi SSH-avaimet GitHubista_ (tai aja `omarchy security ssh sync`) niillä koneilla, joihin kirjaudut. Se lisää sen jälkeen julkaistut avaimet ja poistaa ne, jotka olet poistanut GitHubista. Käsin lisäämäsi avaimet jätetään rauhaan. Jokainen tili on kiinnitetty sen GitHub-tilin ID:hen, joten jos joku muu joskus ottaa käyttäjänimesi haltuunsa, synkronointi kieltäytyy päästämästä heidän avaimiaan sisään sen sijaan. Kun olet nimennyt oman tilisi uudelleen, synkronoi uusi nimi.

Poistaaksesi tietokoneen käytöstä tai katkaistaksesi kadottamasi tietokoneen pääsyn valitse _Asetukset > Tietoturva > SSH > Peruuta SSH-avain GitHubissa_ (tai aja `omarchy security ssh revoke`). Se avaa GitHubin sivun avaimistasi ja näyttää tämän tietokoneen sormenjäljen, jotta voit poistaa oikean, ja synkronoi sitten vaiheen 3 mukaisesti. Jos poistat GitHub-tilisi viimeisen avaimen, synkronointi kieltäytyy lukitsemasta sinua ulos sen sijaan, joten poista sen `github:`-rivi tiedostosta `~/.ssh/authorized_keys` käsin.

Jos jokaisella synkronoidun tilin avaimella on jo paikallisia SSH-rajoituksia, synkronointi tallentaa sen GitHub-tilin ID:n `# omarchy-ssh-sync` -kommenttiin tiedostossa `~/.ssh/authorized_keys`. Poista kyseinen kommentti lopettaaksesi synkronoinnin ja säilyttääksesi rajoitetut avaimesi.

GitHub poistaa avaimet, joita ei ole käytetty sen kanssa vuoteen. Tietokone, joka kirjautuu vain muihin tietokoneisiisi, putoaa pois sillä tavalla, ja seuraava synkronointi poistaa sen pääsyn.

## SSH-agentti

TPM:llä varustetulla tietokoneella Omarchy ajaa SSH-agenttia valmiina: TPM-agenttia, joka pitää hallussaan tämän tietokoneen avainta. Muut avaimet, jotka lisäät komennolla `ssh-add`, menevät OpenSSH:n omaan agenttiin sen takana, joten yksi agentti palvelee molempia, ja kirjoitat avaimen tunnuslauseen kerran kirjautumista kohden.

Jos määritit vanhemman gcr-agentin aiemmin, Omarchy jätti sen rauhaan. Valitse _Asetukset > Tietoturva > SSH > Vaihda SSH TPM:ään_ siirtyäksesi, ja kirjaudu sitten ulos ja takaisin sisään. Se luo tämän tietokoneen avaimen, ja jos `~/.ssh/config` lähettää ssh:n gcr:lle, se osoittaa kyseisen rivin TPM-agenttiin ja säilyttää vanhan tiedoston nimellä `~/.ssh/config.bak`. Aja `ssh-add path/to/private-key` jokaisen kirjautumisen jälkeen avataksesi avaimen, jonka gcr avasi aiemmin avainrenkaastasi.

Jos käytät 1Passwordia SSH:lle, sen `IdentityAgent`-rivi tiedostossa `~/.ssh/config` lähettää ssh:n tämän tietokoneen avaimen ohi, ja `omarchy security ssh key` kertoo niin. Poista kyseinen rivi käyttääksesi TPM-avainta tai säilytä molemmat: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` näyttää, kuinka TPM-agentti voi tavoittaa myös 1Passwordin avaimet.

## Palomuuri

Palomuuri on oletuksena päällä ja estää kaiken saapuvan liikenteen muutamia poikkeuksia lukuun ottamatta:

| Sallittu sisään | Miksi |
| --- | --- |
| Portti 53317 | [LocalSend](https://localsend.org/) -tiedostojen jako |
| Multicast DNS (portti 5353) | Antaa tulostimien ja muiden verkkosi laitteiden löytää toisensa. Se myös ilmoittaa tietokoneesi nimen siellä. |
| Ping, DHCP ja UPnP-etsintä | UFW:n vakiosallinnat, mukaan lukien osoitteen saaminen reitittimeltäsi |
| DNS-kyselyt Docker-konteista | Hyväksytään vain Docker-sillan osoitteessa (172.17.0.1), tietokoneen omassa nimipalvelussa, Dockerin konteilleen antamilta yksityisiltä osoitealueilta |

Kaksi muuta asiaa on lukittu, joiden saattaisit odottaa olevan auki:

- **SSH on pois päältä**, kunnes kytket sen päälle kohdasta _Asetukset > Tietoturva > SSH > Salli SSH-kirjautumiset_, mikä valtuuttaa SSH-avaimesi, kytkee salasanakirjautumiset pois ja vasta sitten avaa portin 22 (nopeusrajoitettu raa'an voiman hyökkäyksiä vastaan). _Pysäytä SSH-kirjautumiset_ samassa valikossa kytkee sen taas pois.
- **Docker ei voi avata portteja maailmalle vahingossa.** Omarchy käyttää [ufw-docker](https://github.com/chaifeng/ufw-docker) -asetusta pitääkseen konttisi paljastumasta.

## Mistä ohjelmistosi tulee

Oletuksena Omarchy luottaa vain paketteihin Archin omista core/extra/multilib-varastoista (ARM-koneilla Arch Linux ARM:n varastoista) ja omaan Omarchy Package Repositoryynsä. Voit asentaa ohjelmistoja AUR:sta, mutta perusasennus ei tee sitä. Vain muutamat valinnaiset asennukset, kuten kolmannen osapuolen selaimet, hakevat AUR:sta.

Omarchyn jakeluinfrastruktuuri (ISO:t, Omarchy-paketit, Arch-peili) isännöidään Cloudflaren CDN:ssä sen DDoS-suojauksen takana, mikä pitää sen saatavilla. Kaikki on allekirjoitettu, katso [allekirjoitusavaimet](#signing-keys).

## Jo käyttämäsi koneen luovuttaminen eteenpäin

Jos luovutat koneesi jollekulle muulle, sinun ei tarvitse asentaa sitä uudelleen. Aja Omarchy-valikossa _Poista > Tehdasasetusten palautus_, kirjoita `reset` vahvistaaksesi, syötä aseman salaus-salasanasi, jos sitä kysytään, ja käynnistä uudelleen.

Se pyyhkii jokaisen käyttäjätilin ja kaiken hakemistossa `/home`, heittää pois kaikki paketit ja järjestelmämuutokset, jotka teit asennuksen jälkeen, ja tyhjentää koneen identiteetin: verkkoyhteydet, isäntäavaimet ja kaiken. Takaisin käynnistyy ensimmäisen käynnistyksen asennusvelho, valmiina uuden omistajansa syöttämään oman nimensä ja salasanan, joka myös avaa aseman, jos se on salattu.

Kolme asiaa, jotka on hyvä tietää ensin:

- Se toimii palauttamalla asennusohjelman ottaman perustason [tilannekuvan](48-system-snapshots.md), joten se on saatavilla vain koneilla, jotka on asennettu Omarchy ISO:sta.
- Tehdasasetusten palautus ei ole turvallinen pyyhintä. Salaamattomalla asemalla se poistaa tiedostosi, ja salatulla asemalla se vaihtaa salasanan salaamatta siellä ollutta uudelleen. Jos data oli arkaluonteista, käytä aseman valmistajan turvallista pyyhintämenettelyä ennen uudelleenasennusta ja koneen luovuttamista.
- Jos kytkit Secure Bootin päälle, [sammuta se](#turn-off-secure-boot) ennen palautusta. Kone, joka siirrettiin systemd-bootiin Secure Bootia varten, palaa alkuperäiseen käynnistyslataajaansa, joten sen seuraava omistaja määrittää Secure Bootin alusta alkaen.

## Allekirjoitusavaimet

Jokainen Omarchy ISO ja paketti on allekirjoitettu, joten voit tarkistaa, että lataamasi on se, mitä Omarchy julkaisi. Julkinen avain kaikille ISO-allekirjoituksille ja Omarchy-varaston paketeille on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([vahvista osoitteessa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketti `omarchy/omarchy-keyring` sisältää sen myös, ja sen kautta mahdollinen tuleva avaimen vaihto tavoittaa koneesi.

Löydät minkä tahansa ISO-julkaisun allekirjoituksen lisäämällä `.sig` sen URL:iin, kuten `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` tai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kiina-painoksen ISO:t alkavat sen sijaan nimellä `omarchy-cn`, kuten `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot saa tietokoneesi tarkistamaan, että käynnistyslataaja (pieni ohjelma, joka käynnistää Omarchyn) ja kernel on allekirjoitettu ennen niiden käynnistämistä, joten mikään peukaloitu ei voi latautua käynnistyksessä. Et tarvitse sitä jokapäiväiseen käyttöön, mutta jotkin pelit tarvitsevat, kuten [Fortnite](23-gaming.md#fortnite).

Se toimii useimmissa Intel- ja AMD-tietokoneissa sekä UEFI ARM64 -koneissa, joissa on TPM 2.0, ARM SMMU ja allekirjoitettu ARM64-kernel (`linux-omarchy-efi-signed`, kuten tuetut Snapdragon-kannettavat). Se ei ole saatavilla Maceissa, Raspberry Pi:ssä, Steam Deckissä, HP ZBook Ultra G3a 16:ssa eikä ARM-koneissa, joissa ei ole TPM 2.0:aa tai UEFI Secure Boot -avainten hallintaa. ZBook tarvitsee lepotilan kiertotavan, joka on ristiriidassa Secure Bootin kanssa.

Helpoin tapa määrittää se on Omarchy-valikon _Asetukset > Tietoturva > Secure Boot_ (`Super + Space`), joka ohjaa sinut kaiken alla olevan läpi ja avautuu uudelleen jokaisen uudelleenkäynnistyksen jälkeen. Jos kyseistä valikkokohtaa ei ole siellä, Secure Boot ei ole saatavilla tässä asennuksessa. Alla olevat vaiheet ovat sama asia käsin tehtynä.

Useat vaiheet tapahtuvat UEFI-asetuksissasi, laiteohjelmiston asetusnäytössä, jota kutsuttiin aiemmin BIOSiksi. `systemctl reboot --firmware-setup` käynnistää suoraan siihen.

### Ennen kuin aloitat

Tiedä, mistä luovut:

- Horrostila ei toimi, kun Secure Boot on päällä.
- Joitakin vanhempia tilannekuvia ei voi palauttaa.

Tarkista sitten jokainen näistä:

- **Windows ja BitLocker?** [Keskeytä BitLocker](#windows-and-bitlocker) ennen kuin muutat mitään UEFI-asetuksissasi.
- **Ajan tasalla?** Aja `omarchy update` ja käynnistä uudelleen, jos se pyytää sinua tekemään niin.
- **TPM 2.0 ja IOMMU päällä?** Kytke UEFI-asetuksissasi päälle **TPM 2.0**, tietokoneesi turvapiiri (usein nimeltään Intel PTT tai AMD fTPM), ja **IOMMU**, joka rajaa, mitä laitteet voivat tavoittaa muistissa (Intel VT-d tai AMD-Vi).
- **Voitko tyhjentää Secure Boot -avaimet?** UEFI-asetustesi on annettava sinun tehdä se. Jotkin kannettavat, kuten monet Razer Bladet, eivät anna, eivätkä voi vielä käyttää Secure Bootia.
- **Vielä Liminessä MBR-levyllä?** Ennen kuin Omarchy voi vaihtaa systemd-bootiin Secure Bootia varten, EFI-järjestelmäosiotasi sisältävän levyn on käytettävä GPT:tä. Vaihto pysähtyy ennen muutosten tekemistä, jos se löytää MBR:n (`dos`).
- **Mikä käynnistyslataaja?** Aja `omarchy boot backend`. Jos se sanoo `limine`, sinun on käytettävä valikkoa alla olevien vaiheiden sijaan, koska se siirtää tietokoneesi ensin systemd-bootiin, käynnistyslataajaan, jota Secure Boot tarvitsee. Se vaatii kaksi uudelleenkäynnistystä eikä sitä voi perua. Siirto poistaa vanhemmat tilannekuvasi, ja Windows saattaa pudota pois käynnistysvalikosta, joten varmista, että tietokoneesi oma käynnistysvalikko voi käynnistää Windowsin ennen kuin aloitat.

### Secure Bootin ottaminen käyttöön

1. Tarkista, onko tietokoneesi valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jos se ei tulosta mitään, olet valmis. Jos se ilmoittaa ongelmasta, korjaa se (katso [Vianmääritys](#troubleshooting)) ja aja tarkistus uudelleen.

2. Jos olet jo määrittänyt Omarchy Secure Bootin ja säilyttänyt sen avaimet tai hallitset avaimiasi `sbctl`:llä, siirry vaiheeseen 3. Jos luotat muihin mukautettuihin Secure Boot -avaimiin, pysähdy tähän ja tarkista asia siltä, joka hallitsee kyseisiä avaimia. Niiden tyhjentäminen voi estää toista käyttöjärjestelmää käynnistymästä. Muussa tapauksessa käynnistä UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup`, tyhjennä kaikki Secure Boot -avaimet alla olevan taulukon mukaisesti ja tallenna ja poistu sitten.

3. Takaisin Omarchyssa kirjaa Secure Boot -avaimet:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14:ssä käynnistä suoraan UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** asetukseen **Enabled** ennen Omarchyn käynnistämistä. Ensimmäisellä käynnistyksellä heti **Clear All Secure Boot Keys** -toiminnon jälkeen HP:n laiteohjelmisto voi pyyhkiä juuri kirjatut avaimet kerran (myös silloin, kun siirryt UEFIin suoraan); jos UEFI näyttää edelleen **Platform Key: Not Enrolled**, poistu tallentamatta, kirjaa avaimet vielä kerran ja ota sitten **Secure Boot** käyttöön UEFIissa. Muilla malleilla käynnistä uudelleen normaalisti.

4. Useimmat tietokoneet kytkevät Secure Bootin päälle itse tämän jälkeen. Jos omasi ei tee niin, kytke se päälle UEFI-asetuksissasi. ASUS-levyillä aseta myös **OS Type** asetukseen **Windows UEFI Mode**.

5. Tarkista, että se toimii. Jokaisen rivin pitäisi sanoa `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jos keskeytit BitLockerin, käynnistä Windows ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Secure Boot -avaimien tyhjentäminen

Valitse vaihtoehto, joka tyhjentää **kaikki** avaimet. Älä valitse **Restore Factory Keys**, **Reset All Keys** tai **Reset BIOS Defaults**. Valikoiden nimet vaihtelevat mallien välillä, joten tarkista tietokoneesi käyttöopas, jos et löydä sitä.

| Brändi | Mistä se löytyy |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ota käyttöön **Custom Mode**, sitten **Delete All Keys**. Jätä Custom Mode päälle. Malleissa, joissa on InsydeH2O _Security_ -valikko (kuten XPS 13 DX13260), aseta **Secure Boot** asetukseen **Enabled**, **Select Secure Mode** asetukseen **Audit Mode**, ota sitten kohdassa _Expert Key Management_ käyttöön **Custom Mode** ja aseta **Delete all Keys** asetukseen **YES**; hyväksy mahdollinen uudelleenkäynnistyksessä näytettävä vahvistuskoodi. Katso [Vianmääritys](#troubleshooting). Jos näyttö pysyy mustana käynnistyksessä tämän jälkeen pöytäkoneella, jossa on näytönohjain, kytke näyttö sen sijaan emolevyyn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Joissakin malleissa **Reset to Setup Mode** ei tyhjennä niitä kaikkia. |
| **ASUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** asetukseen **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: aseta **Secure Boot Mode** asetukseen **Custom**, kytke pois **Provision Factory Default Keys**, sitten _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** asetukseen **Custom**, sitten _Key Management > Reset to Setup Mode_. Vastaa ei, jos se tarjoaa **Reset without saving** -vaihtoehtoa. |
| **ASRock** | _Security > Secure Boot_: aseta **Secure Boot Mode** asetukseen **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (tai _Boot Options_ OmniBookissa): **Clear All Secure Boot Keys**, vahvista sitten uudelleenkäynnistyksen yhteydessä. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jätä **Enforce Secure Boot** päälle. |

### Windows ja BitLocker

BitLocker on Windowsin levysalaus, ja se voi vaatia palautusavaintaan, kun käynnistysasetukset muuttuvat. Joten jos käytät myös Windowsia BitLockerin kanssa, keskeytä se, kun määrität Secure Bootia. (Keskeyttäminen riittää tässä. Omarchyn asentaminen Windowsin rinnalle on eri asia: sitä varten BitLocker on [sammutettava kokonaan](04-dual-boot-install.md#bitlocker).)

Tallenna ensin 48-numeroinen palautusavaimesi jonnekin muualle kuin tähän tietokoneeseen. Ennen kuin muutat mitään UEFI-asetuksia, avaa sitten pääte järjestelmänvalvojana Windowsissa ja aja:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kun olet valmis kytkemään BitLockerin takaisin päälle, käynnistä Windows tietokoneesi omasta käynnistysvalikosta ja aja tämä järjestelmänvalvojan päätteessä.

```powershell
manage-bde -protectors -enable C:
```

### Secure Bootin sammuttaminen

1. Jos käytät Windowsia BitLockerin kanssa, [keskeytä se](#windows-and-bitlocker) ensin.
2. Käynnistä UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** asetukseen **Disabled**.
3. Takaisin Omarchyssa aja:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jos keskeytit BitLockerin, käynnistä Windows ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Vianmääritys

| Ongelma | Korjaus |
|---|---|
| Tarkistus mainitsee DKMS-moduulit | DKMS-moduulit ovat ajureita, jotka tietokoneesi rakensi itse, eikä Secure Boot voi ladata niitä. Poista sen nimeämä `-dkms`-paketti ja sen jäljelle jäänyt kansio hakemistossa `/var/lib/dkms` tai korvaa se Omarchyn allekirjoitetulla versiolla, kuten `linux-omarchy-nvidia-open` paketille `nvidia-open-dkms`. Xbox-ohjaimia varten aja `omarchy install gaming xbox-controllers`. Allekirjoitetut ajurit vaativat, että `linux-omarchy` on ainoa kernelisi eikä sitä pidätetä päivityksistä. |
| TPM 2.0 puuttuu | Kytke **TPM 2.0** (Intel PTT tai AMD fTPM) päälle UEFI-asetuksissasi. Jos PCR-pankkiasetus on olemassa, valitse **SHA-256**. |
| IOMMU ei ole saatavilla | Kytke **Intel VT-d** tai **AMD-Vi** päälle UEFI-asetuksissasi. |
| `iommu.passthrough=0 missing or overridden` | Aja `sudo omarchy boot rebuild` ja käynnistä uudelleen. |
| `immutable`-avainvirhe kirjaamisen aikana | Laiteohjelmistosi on saattanut tyhjentää vain yhden avaimen. Jos määrität uusilla avaimilla, käytä vaihtoehtoa, joka tyhjentää **kaikki** Secure Boot -avaimet. |
| Asennus pyytää jatkuvasti tyhjentämään avaimet tai UEFI tarjoaa vain **Audit Mode** -tilan | Tyhjennä kyseisessä Dell-laiteohjelmistossa kaikki Secure Boot -avaimet ja valitse UEFIissa **Audit Mode**. XPS 13 DX13260:n InsydeH2O-laiteohjelmistossa (_Security_-välilehti) aseta **Secure Boot** asetukseen **Enabled**, **Select Secure Mode** asetukseen **Audit Mode**, aseta sitten kohdassa _Expert Key Management_ **Custom Mode** asetukseen **Enabled** ja **Delete all Keys** asetukseen **YES** ja hyväksy uudelleenkäynnistyksessä näytettävä vahvistuskoodi. Secure Bootin täytäntöönpano pysyy pois päältä, kun laiteohjelmisto on Audit Mode -tilassa. Käynnistä Omarchy ja avaa _Asetukset > Tietoturva > Secure Boot_. Valitse **Re-enroll Secure Boot keys**, jos sitä tarjotaan, vahvista sitten **Enable Secure Boot now?** ja noudata ohjatun toiminnon uudelleenkäynnistysohjeita. |
| `SecureBoot=0` uudelleenkäynnistyksen jälkeen | Kytke **Secure Boot** päälle UEFI-asetuksissasi. ASUS-levyillä aseta myös **OS Type** asetukseen **Windows UEFI Mode**. |
| `extra signature` -virhe | Toinen työkalu, kuten `sbctl sign`, on allekirjoittanut Omarchyn käynnistystiedostot uudelleen. Aja `sudo omarchy boot secure status` ja käytä `sudo sbctl remove-file <path>` jokaiselle `sbctl tracking` -rivillä luetellulle polulle. Jos virhe nimeää kernelin, asenna se uudelleen komennolla `sudo pacman -S linux-omarchy`. Jos se nimeää lataajan, aja `sudo pacman -S systemd-boot-omarchy-signed`. Aja sitten `sudo omarchy boot rebuild`. Älä käytä `sbctl sign` -komentoa Omarchyn tiedostoille. |
| Tehdasasetusten palautus tai tilannekuvan palautus kieltäytyy käynnistymästä | [Sammuta Secure Boot](#turn-off-secure-boot) ensin. |
