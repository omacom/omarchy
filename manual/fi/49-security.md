# Tietoturva

Omarchy ottaa tietoturvan erittäin vakavasti. Tämän on tarkoitus olla käyttöjärjestelmä, jota voit käyttää _oikeaan työhön_ _oikeassa maailmassa_, jossa kannettavan menettäminen ei voi johtaa tietoturvahätätilanteeseen. Valmiina käyttöön, ilman että sinun tarvitsee määrittää mitään:

- **Nykyinen Omarchy ISO salaa järjestelmäsi ja tiedostosi.** Se käyttää LUKS-salausta, joka on Linuxin vakiomallinen levyn salaus. Levyn salasanasi suojaa tiedostojasi, jos tietokoneesi katoaa tai varastetaan. Vanhemmat asennukset on saatettu määrittää ilman salausta.
- **Palomuuri on päällä.** Kaikki saapuva liikenne estetään lukuun ottamatta sitä vähää, mitä kotiverkko tarvitsee. Katso [palomuuri](#the-firewall).
- **Tietoturvakorjaukset saapuvat nopeasti.** Arch, jakelu jolle Omarchy on rakennettu, on jatkuvasti päivittyvä jakelu, joten korjaus mihin tahansa haavoittuvuuteen on saatavilla heti kun se on paketoitu. Aja `omarchy update` ja se on sinulla.
- **Ohjelmistosi tulee lyhyeltä lähdelistalta.** Katso [mistä ohjelmistosi tulee](#where-your-software-comes-from).

Tämän luvun loppuosa käsittelee sitä, mitä voit muuttaa: salasanojasi, sitä milloin kone pyytää niitä, miten kone luovutetaan eteenpäin ja Secure Boot -toimintoa. Sormenjälki- ja FIDO2-kirjautumisesta katso [laitteistotodennus](38-hardware-authentication.md).

## Salasanojesi vaihtaminen

Salatussa asennuksessa on kaksi salasanaa: yksi avaa aseman lukituksen käynnistyksessä, toinen on kirjautumista ja `sudo`-komentoa varten. Asennus tekee niistä samat, ja _Päivitys > Salasana_ Omarchy-valikossa (`Super + Space`) vaihtaa molemmat yhdessä, joten ne pysyvät samoina. Se pyytää nykyisen aseman salasanan, sitten uuden, vaihtaa aseman salasanan ja asettaa sitten kirjautumissalasanasi vastaamaan sitä.

- Koneella, jossa ei ole aseman salausta, se vaihtaa vain kirjautumissalasanasi.
- Jos vaihto keskeytyy, aja _Päivitys > Salasana_ uudelleen. Se pyytää salasanaa, joka avaa aseman lukituksen nyt, viimeistelee vaihdon ja asettaa kirjautumissalasanasi siihen.
- Vaihtaaksesi toisen salatun aseman salasanan, aja päätteessä `omarchy drive password`.

## Salasanaton sudo

Joskus haluat, että `sudo` lakkaa kysymästä, useimmiten silloin kun tekoälyagentti tekee pitkän pätkän järjestelmätyötä puolestasi. _Asetukset > Tietoturva > Salasanaton sudo_ kysyy, kuinka kauan käyttöoikeus sallitaan: **15 minuuttia**, **1 tunti**, **1 päivä** tai **Pysyvästi**. Punainen varoituskuvake näkyy muiden ilmaisimien vieressä yläpalkissa, kun käyttöoikeus on aktiivinen. Napsauta sitä tai aja komento uudelleen kytkeäksesi käyttöoikeuden pois. Voit myös antaa oman minuuttimäärän (1–1440) komennolla `omarchy security passwordless sudo 30` tai käyttää komentoa `omarchy security passwordless sudo permanent`.

Ajastettu käyttöoikeus vanhenee automaattisesti, myös heti lepotilasta palautumisen jälkeen, jos määräaika ylittyi sen aikana. Tietokoneen uudelleenkäynnistys lopettaa sen ennenaikaisesti. Pysyvä käyttöoikeus säilyy uudelleenkäynnistysten yli ja pysyy käytössä, kunnes poistat sen käytöstä.

Omarchy-päivitys voi lopettaa ajastetun käyttöoikeuden ennenaikaisesti. Ja jos komento ilmoittaa valtuutus- tai siivousvirheestä, korjaa se ennen uutta yritystä: virhe ei tarkoita, että salasanaton käyttöoikeus on pois päältä.

Ole tämän kanssa rehellinen itsellesi: kun se on päällä, mikä tahansa käyttäjänäsi ajettava ohjelma voi tehdä mitä tahansa pääkäyttäjänä ilman kysymistä. Se on koko idea, ja se on myös koko riski.

## Salasanaton kirjautuminen

Jotkin koneet on käynnistettävä ilman, että kukaan on paikalla kirjoittamassa levyn salasanaa: etäkone, kotipalvelin tai kone, jonka olet luovuttanut agentille. _Asetukset > Tietoturva > Salasanaton kirjautuminen_ lisää käynnistyskuvaan avaimen, joka avaa levyn lukituksen, joten kone käynnistyy suoraan työpöydällesi **Seuraavaa käynnistystä**, **Seuraavia 3 käynnistystä** tai **Aina** varten. Unitilasta herääminen lakkaa myös pyytämästä salasanaasi. Aja se uudelleen kytkeäksesi sen pois, mikä poistaa avaimen levyltä.

Kun se on päällä, salaus ei enää suojaa konetta ketään sitä vastaan, joka vie sen: avain kulkee sen mukana. Kytke se päälle vain niin pitkäksi aikaa kuin tarvitset sitä. (Tällaisten koneiden valvomatonta asennusta varten katso [valvomattomat asennukset](06-unattended-installs.md).)

## SSH-avaimet

Jokaisella tietokoneella, jossa on TPM, useimpiin kannettaviin vuodesta 2016 lähtien sisäänrakennettu turvapiiri, voi olla oma SSH-avaimensa, joka on sidottu kyseiseen piiriin. Mitään salaista ei koskaan kopioida tietokoneidesi välillä, ja kannettavan menettäminen tarkoittaa yhden avaimen poistamista. Aja `omarchy security ssh key` nähdäksesi tämän tietokoneen julkisen avaimen. Ensimmäisellä kerralla se luo sellaisen.

Avain toimii ilman tunnuslausetta tai kehotetta, ja sen tiedosto on hyödytön millä tahansa muulla koneella, joten sitä ei voi kopioida pois ja käyttää muualla. Sinuna tällä tietokoneella ajettava ohjelma voi silti käyttää sitä ajon aikana. TPM-avaimet ovat ECDSA-avaimia, eivät Ed25519-avaimia, ja sekä GitHub että OpenSSH hyväksyvät ne.

Tietokone, jossa ei ole TPM-piiriä, kuten Apple Silicon Mac, ei saa avainta Omarchylta. Tuo omasi tunnuslauseen kanssa.

Käyttääksesi avainta tietokoneidesi välillä, kirjaudu sisään komennolla `gh auth login`, jolloin SSH-valikossa näkyvät Julkaise ja Peruuta.

1. Valitse _Asetukset > Tietoturva > SSH > Julkaise SSH-avain GitHubiin_ jokaisella tietokoneella tai aja `omarchy security ssh publish`. Se luo avaimen, jos sellaista ei vielä ole, kopioi sen ja avaa GitHubin sivun sen lisäämistä varten. Nimeä se tietokoneen nimellä, jotta voit erottaa ne toisistaan. Se myös mahdollistaa sen, että voit tehdä `git push` -toiminnon SSH:n yli.
2. Tietokoneella, johon haluat kirjautua, valitse _Asetukset > Tietoturva > SSH > Salli SSH-kirjautumiset_ ja valitse avaimesi hakeminen GitHubista.
3. Kun lisäät tai poistat tietokoneen käytöstä, valitse _Asetukset > Tietoturva > SSH > Synkronoi SSH-avaimet GitHubista_ (tai aja `omarchy security ssh sync`) niillä koneilla, joihin kirjaudut. Se lisää sen jälkeen julkaistut avaimet ja poistaa ne, jotka olet poistanut GitHubista. Käsin lisäämäsi avaimet jätetään rauhaan. Jokainen tili on kiinnitetty sen GitHub-tilin ID:hen, joten jos joku muu joskus ottaa käyttäjänimesi haltuunsa, synkronointi kieltäytyy sen sijaan, että päästäisi heidän avaimensa sisään. Kun olet nimennyt oman tilisi uudelleen, synkronoi uusi nimi.

Poistaaksesi tietokoneen käytöstä tai katkaistaksesi kadonneen tietokoneen yhteyden, valitse _Asetukset > Tietoturva > SSH > Peruuta SSH-avain GitHubissa_ (tai aja `omarchy security ssh revoke`). Se avaa GitHubin sivun, jossa avaimesi ovat, ja näyttää tämän tietokoneen sormenjäljen, jotta voit poistaa oikean, ja synkronoi sitten vaiheen 3 mukaisesti. Jos poistat GitHub-tilisi viimeisen avaimen, synkronointi kieltäytyy lukitsemasta sinua ulos, joten poista sen `github:`-rivi tiedostosta `~/.ssh/authorized_keys` käsin.

Jos jokaisella jo synkronoidun tilin avaimella on paikallisia SSH-rajoituksia, synkronointi tallentaa sen GitHub-tilin ID:n `# omarchy-ssh-sync` -kommenttiin tiedostossa `~/.ssh/authorized_keys`. Poista kyseinen kommentti lopettaaksesi synkronoinnin ja säilyttääksesi rajoitetut avaimesi.

GitHub poistaa avaimet, joita ei ole käytetty sen kanssa vuoteen. Tietokone, joka kirjautuu vain muihin tietokoneisiisi, putoaa pois tällä tavoin, ja seuraava synkronointi poistaa sen käyttöoikeuden.

## SSH-agentti

TPM-piirillä varustetulla tietokoneella Omarchy ajaa SSH-agenttia valmiina: TPM-agenttia, joka pitää hallussaan tämän tietokoneen avainta. Muut avaimet, jotka lisäät komennolla `ssh-add`, menevät sen takana OpenSSH:n omaan agenttiin, joten yksi agentti palvelee molempia, ja kirjoitat avaimen tunnuslauseen kerran kirjautumista kohti.

Jos määritit vanhemman gcr-agentin aiemmin, Omarchy jätti sen rauhaan. Valitse _Asetukset > Tietoturva > SSH > Vaihda SSH TPM:ään_ siirtyäksesi, ja kirjaudu sitten ulos ja takaisin sisään. Se luo tämän tietokoneen avaimen, ja jos `~/.ssh/config` lähettää ssh:n gcr:lle, se osoittaa kyseisen rivin TPM-agenttiin ja säilyttää vanhan tiedoston nimellä `~/.ssh/config.bak`. Aja `ssh-add path/to/private-key` jokaisen kirjautumisen jälkeen avataksesi avaimen, jonka gcr avasi aiemmin avainrenkaastasi.

Jos käytät 1Passwordia SSH:hen, sen `IdentityAgent`-rivi tiedostossa `~/.ssh/config` lähettää ssh:n tämän tietokoneen avaimen ohi, ja `omarchy security ssh key` kertoo niin. Poista kyseinen rivi käyttääksesi TPM-avainta tai pidä molemmat: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` näyttää, miten TPM-agentti voi tavoittaa myös 1Passwordin avaimet.

## Palomuuri

Palomuuri on oletuksena päällä ja estää kaiken saapuvan liikenteen muutamin poikkeuksin:

| Sallittu sisään | Miksi |
| --- | --- |
| Portti 53317 | [LocalSend](https://localsend.org/) -tiedostojen jako |
| Multicast DNS (portti 5353) | Antaa tulostimien ja muiden verkkosi laitteiden löytää toisensa. Se myös ilmoittaa tietokoneesi nimen siellä. |
| Ping, DHCP ja UPnP-haku | UFW:n vakiomalliset sallimiset, mukaan lukien osoitteen saaminen reitittimeltäsi |
| DNS-kyselyt Docker-säiliöistä | Hyväksytään vain Docker-sillan osoitteessa (172.17.0.1), tietokoneen omassa nimipalvelimessa, Dockerin säiliöilleen antamista yksityisistä osoitealueista |

Kaksi muuta asiaa on lukittu, joiden saattaisit odottaa olevan auki:

- **SSH on pois päältä**, kunnes kytket sen päälle valinnalla _Asetukset > Tietoturva > SSH > Salli SSH-kirjautumiset_, mikä valtuuttaa SSH-avaimesi, kytkee salasanakirjautumiset pois ja vasta sitten avaa portin 22 (rajoitettu nopeus raa'an voiman hyökkäyksiä vastaan). _Pysäytä SSH-kirjautumiset_ samassa valikossa kytkee sen taas pois.
- **Docker ei voi avata portteja maailmalle vahingossa.** Omarchy käyttää [ufw-docker](https://github.com/chaifeng/ufw-docker) -asetusta pitääkseen säiliösi eristettyinä.

## Mistä ohjelmistosi tulee

Oletuksena Omarchy luottaa vain paketteihin Archin omista core/extra/multilib-pakettivarastoista (ARM-koneilla Arch Linux ARM -varastoista) ja sen omasta Omarchy Package Repository -varastosta. Voit asentaa ohjelmistoja AUR:sta, mutta perusasennus ei sitä tee. Vain muutamat valinnaiset asennukset, kuten kolmannen osapuolen selaimet, hakevat AUR:sta.

Omarchyn jakeluinfrastruktuuri (ISO:t, Omarchy-paketit, Arch-peili) isännöidään Cloudflare CDN -palvelussa, sen DDoS-suojauksen takana, mikä pitää sen saatavilla. Kaikki on allekirjoitettu, katso [allekirjoitusavaimet](#signing-keys).

## Jo käyttämäsi koneen luovuttaminen eteenpäin

Jos luovutat koneesi jollekulle muulle, sinun ei tarvitse asentaa sitä uudelleen. Aja _Poista > Tehdasasetusten palautus_ Omarchy-valikossa, kirjoita vahvistukseksi `reset`, anna aseman salausalasana jos sitä pyydetään, ja käynnistä uudelleen.

Se pyyhkii jokaisen käyttäjätilin ja kaiken hakemistossa `/home`, heittää pois kaikki paketit ja järjestelmämuutokset, jotka teit asennuksen jälkeen, ja tyhjentää koneen identiteetin: verkkoyhteydet, isäntäavaimet ja kaiken. Käynnistyy uudelleen asennusvelho ensimmäiseltä käynnistykseltä, valmiina uutta omistajaa varten syöttämään oman nimensä ja salasanan, joka myös avaa aseman lukituksen, jos se on salattu.

Kolme asiaa, jotka on hyvä tietää ensin:

- Se toimii palauttamalla peruslinjan [tilannevedoksen](48-system-snapshots.md), jonka asennusohjelma ottaa, joten se on saatavilla vain koneilla, jotka on asennettu Omarchy ISO -levyltä.
- Tehdasasetusten palautus ei ole turvallinen tyhjennys. Salaamattomalla asemalla se poistaa tiedostosi, ja salatulla se vaihtaa salasanan salaamatta uudelleen sitä, mikä siellä oli. Jos tiedot olivat arkaluonteisia, käytä aseman valmistajan turvallista tyhjennysmenettelyä ennen uudelleenasennusta ja koneen luovuttamista.
- Jos kytkit Secure Boot -toiminnon päälle, [kytke se pois](#turn-off-secure-boot) ennen palautusta. Kone, joka siirrettiin systemd-bootiin Secure Bootia varten, palaa alkuperäiseen käynnistyslataajaansa, joten sen seuraava omistaja määrittää Secure Boot -toiminnon alusta alkaen.

## Allekirjoitusavaimet

Jokainen Omarchy ISO ja paketti on allekirjoitettu, joten voit tarkistaa, että lataamasi on se, minkä Omarchy julkaisi. Julkinen avain kaikille ISO-allekirjoituksille ja Omarchy-pakettivaraston paketeille on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([tarkista osoitteessa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketti `omarchy/omarchy-keyring` sisältää sen myös, ja sen kautta mahdollinen tuleva avaimen vaihto tavoittaa koneesi.

Löydät minkä tahansa ISO-julkaisun allekirjoituksen lisäämällä sen URL-osoitteeseen `.sig`, kuten `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` tai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kiina-version ISO:t alkavat sen sijaan merkeillä `omarchy-cn`, kuten `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot saa tietokoneesi tarkistamaan, että käynnistyslataaja (pieni ohjelma, joka käynnistää Omarchyn) ja ydin on allekirjoitettu ennen niiden käynnistämistä, joten mikään peukaloitu ei voi latautua käynnistyksessä. Et tarvitse sitä jokapäiväiseen käyttöön, mutta jotkin pelit tarvitsevat sitä, kuten [Fortnite](23-gaming.md#fortnite).

Se toimii useimmissa Intel- ja AMD-PC:issä ja UEFI ARM64 -koneissa, joissa on TPM 2.0, ARM SMMU ja allekirjoitettu ARM64-ydin (`linux-omarchy-efi-signed`, kuten tuetut Snapdragon-kannettavat). Se ei ole saatavilla Mac-tietokoneissa, Raspberry Pi -laitteissa, Steam Deck -laitteessa, HP ZBook Ultra G3a 16 -mallissa tai ARM-koneissa, joissa ei ole TPM 2.0 -piiriä tai UEFI Secure Boot -avainten hallintaa. ZBook tarvitsee unitilan kiertotavan, joka on ristiriidassa Secure Bootin kanssa.

Helpoin tapa määrittää se on _Asetukset > Tietoturva > Secure Boot_ Omarchy-valikossa (`Super + Space`), joka opastaa sinut asennuksen läpi ja avautuu uudelleen jokaisen uudelleenkäynnistyksen jälkeen. Jos kyseistä valikkokohtaa ei ole, Secure Boot ei ole saatavilla tässä asennuksessa. Alla olevat vaiheet ovat sama asia käsin tehtynä. MSI-emolevyillä tarkista myös laiteohjelmiston esiasetus kohdan [Ota Secure Boot käyttöön](#turn-on-secure-boot) vaiheesta 4.

Useat vaiheet tapahtuvat UEFI-asetuksissasi, laiteohjelmiston asetusnäytössä, jota aiemmin kutsuttiin BIOSiksi. `systemctl reboot --firmware-setup` käynnistää suoraan siihen uudelleen.

### Ennen kuin aloitat

Tiedä, mistä luovut:

- Lepotila ei toimi, kun Secure Boot on päällä.
- Joitain vanhempia tilannevedoksia ei voi palauttaa.

Tarkista sitten jokainen näistä:

- **Windows ja BitLocker?** [Keskeytä BitLocker](#windows-and-bitlocker) ennen kuin muutat mitään UEFI-asetuksissasi.
- **Ajan tasalla?** Aja `omarchy update` ja käynnistä uudelleen, jos se pyytää sinua tekemään niin.
- **TPM 2.0 ja IOMMU päällä?** Kytke UEFI-asetuksissasi päälle **TPM 2.0**, tietokoneesi turvapiiri (usein nimeltään Intel PTT tai AMD fTPM), ja **IOMMU**, joka rajaa, mitä laitteet voivat tavoittaa muistissa (Intel VT-d tai AMD-Vi).
- **Voitko tyhjentää Secure Boot -avaimet?** UEFI-asetustesi on sallittava se. Jotkin kannettavat, kuten monet Razer Blade -mallit, eivät salli sitä, eivätkä voi vielä käyttää Secure Bootia.
- **Yhä Limine käytössä MBR-levyllä?** Ennen kuin Omarchy voi vaihtaa systemd-bootiin Secure Bootia varten, EFI-järjestelmäosion sisältävän levyn on käytettävä GPT-järjestelmää. Vaihto pysähtyy ennen muutosten tekemistä, jos se löytää MBR-levyn (`dos`).
- **Mikä käynnistyslataaja?** Aja `omarchy boot backend`. Jos se sanoo `limine`, sinun on käytettävä valikkoa alla olevien vaiheiden sijaan, koska se siirtää tietokoneesi ensin systemd-bootiin, käynnistyslataajaan, jota Secure Boot tarvitsee. Se vaatii kaksi uudelleenkäynnistystä eikä sitä voi peruuttaa. Siirto poistaa vanhemmat tilannevedoksesi, ja Windows saattaa pudota pois käynnistysvalikosta, joten varmista, että tietokoneesi oma käynnistysvalikko voi käynnistää Windowsin ennen kuin aloitat.

### Ota Secure Boot käyttöön

1. Tarkista, onko tietokoneesi valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jos se ei tulosta mitään, olet valmis. Jos se ilmoittaa ongelmasta, korjaa se (katso [Vianmääritys](#troubleshooting)) ja aja tarkistus uudelleen.

2. Jos olet jo määrittänyt Omarchy Secure Bootin ja säilyttänyt sen avaimet, tai hallitset avaimiasi työkalulla `sbctl`, siirry vaiheeseen 3. Jos luotat muihin mukautettuihin Secure Boot -avaimiin, pysähdy tähän ja tarkista asia siltä, joka hallitsee niitä avaimia. Niiden tyhjentäminen voi estää toista käyttöjärjestelmää käynnistymästä. Muussa tapauksessa käynnistä uudelleen UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup`, tyhjennä kaikki Secure Boot -avaimet alla olevan taulukon mukaisesti, tallenna sitten ja poistu.

3. Takaisin Omarchyssa rekisteröi Secure Boot -avaimet:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14 -mallissa käynnistä suoraan uudelleen UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** tilaan **Enabled** ennen Omarchyn käynnistämistä. Ensimmäisellä käynnistyksellä heti toiminnon **Clear All Secure Boot Keys** jälkeen HP:n laiteohjelmisto voi pyyhkiä juuri rekisteröidyt avaimet kerran (myös silloin, kun UEFI-asetuksiin siirrytään suoraan); jos UEFI näyttää yhä **Platform Key: Not Enrolled**, poistu tallentamatta, rekisteröi vielä kerran ja ota sitten **Secure Boot** käyttöön UEFI-asetuksissa. Muilla malleilla käynnistä uudelleen normaalisti.

4. Useimmat tietokoneet kytkevät Secure Bootin päälle itsestään tämän jälkeen. Jos omasi ei tee niin, kytke se päälle UEFI-asetuksissasi. ASUS-emolevyillä aseta myös **OS Type** tilaan **Windows UEFI Mode**.

   MSI-emolevyillä, jos UEFI-asetuksissasi on vaihtoehto **Secure Boot Preset**, varmista, että se on asetettu tilaan **Maximum Security**, vaikka Secure Boot olisi kytkeytynyt päälle automaattisesti. Tee tämä ennen BitLockerin jatkamista, jos keskeytit sen. Esiasetus **Hardware/OS Compatibility** voi sallia käynnistyskomponentteja, jotka epäonnistuvat allekirjoitustarkistuksissa.

5. Tarkista, että se toimii. Jokaisen rivin pitäisi sanoa `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jos keskeytit BitLockerin, käynnistä Windowsiin ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Secure Boot -avainten tyhjentäminen

Valitse vaihtoehto, joka tyhjentää **kaikki** avaimet. Älä valitse **Restore Factory Keys**, **Reset All Keys** tai **Reset BIOS Defaults**. Valikoiden nimet vaihtelevat mallien välillä, joten tarkista tietokoneesi opas, jos et löydä sitä.

| Merkki | Mistä se löytyy |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ota käyttöön **Custom Mode** ja sitten **Delete All Keys**. Jätä Custom Mode päälle. Malleissa, joissa on InsydeH2O _Security_ -valikko (kuten XPS 13 DX13260), aseta **Secure Boot** tilaan **Enabled**, **Select Secure Mode** tilaan **Audit Mode**, ota sitten kohdassa _Expert Key Management_ käyttöön **Custom Mode** ja aseta **Delete all Keys** tilaan **YES**; hyväksy uudelleenkäynnistyksessä näytettävä vahvistuskoodi. Katso [Vianmääritys](#troubleshooting). Jos näyttö pysyy mustana käynnistyksessä sen jälkeen pöytäkoneella, jossa on näytönohjain, kytke näyttö sen sijaan emolevyyn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Joissain malleissa **Reset to Setup Mode** ei tyhjennä niitä kaikkia. |
| **ASUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** tilaan **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: aseta **Secure Boot Mode** tilaan **Custom**, kytke pois **Provision Factory Default Keys**, sitten _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** tilaan **Custom**, sitten _Key Management > Reset to Setup Mode_. Vastaa ei, jos se tarjoaa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: aseta **Secure Boot Mode** tilaan **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (tai _Boot Options_ OmniBookissa): **Clear All Secure Boot Keys**, vahvista sitten uudelleenkäynnistyksen yhteydessä. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jätä **Enforce Secure Boot** päälle. |

### Windows ja BitLocker

BitLocker on Windowsin levyn salaus, ja se voi vaatia palautusavaintaan, kun käynnistysasetukset muuttuvat. Joten jos käytät myös Windowsia BitLockerin kanssa, keskeytä se, kun määrität Secure Bootia. (Keskeyttäminen riittää tässä. Omarchyn asentaminen Windowsin rinnalle on eri asia: sitä varten BitLocker on [kytkettävä kokonaan pois](04-dual-boot-install.md#bitlocker).)

Tallenna ensin 48-numeroinen palautusavaimesi jonnekin muualle kuin tähän tietokoneeseen. Avaa sitten, ennen kuin muutat mitään UEFI-asetuksia, pääte järjestelmänvalvojana Windowsissa ja aja:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kun olet valmis kytkemään BitLockerin takaisin päälle, käynnistä Windows tietokoneesi omasta käynnistysvalikosta ja aja tämä järjestelmänvalvojan päätteessä.

```powershell
manage-bde -protectors -enable C:
```

### Kytke Secure Boot pois päältä

1. Jos käytät Windowsia BitLockerin kanssa, [keskeytä se](#windows-and-bitlocker) ensin.
2. Käynnistä uudelleen UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** tilaan **Disabled**.
3. Takaisin Omarchyssa aja:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jos keskeytit BitLockerin, käynnistä Windowsiin ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Vianmääritys

| Ongelma | Korjaus |
|---|---|
| Tarkistus mainitsee DKMS-moduulit | DKMS-moduulit ovat ajureita, jotka tietokoneesi rakensi itse, eikä Secure Boot voi ladata niitä. Poista sen nimeämä `-dkms`-paketti ja sen jäljelle jäänyt kansio hakemistossa `/var/lib/dkms`, tai korvaa se Omarchyn allekirjoitetulla versiolla, kuten `linux-omarchy-nvidia-open` paketille `nvidia-open-dkms`. Xbox-ohjaimille aja `omarchy install gaming xbox-controllers`. Allekirjoitetut ajurit edellyttävät, että `linux-omarchy` on ainoa ytimenäsi eikä sitä pidätetä päivityksistä. |
| TPM 2.0 puuttuu | Kytke päälle **TPM 2.0** (Intel PTT tai AMD fTPM) UEFI-asetuksissasi. Jos PCR-pankkiasetus on olemassa, valitse **SHA-256**. |
| IOMMU ei ole saatavilla | Kytke päälle **Intel VT-d** tai **AMD-Vi** UEFI-asetuksissasi. |
| `iommu.passthrough=0 missing or overridden` | Aja `sudo omarchy boot rebuild` ja käynnistä uudelleen. |
| `immutable`-avainvirhe rekisteröinnin aikana | Laiteohjelmistosi on saattanut tyhjentää vain yhden avaimen. Jos määrität uusia avaimia, käytä vaihtoehtoa, joka tyhjentää **kaikki** Secure Boot -avaimet. |
| Asennus pyytää sinua yhä tyhjentämään avaimet, tai UEFI tarjoaa vain tilan **Audit Mode** | Vaikuttavassa Dell-laiteohjelmistossa tyhjennä kaikki Secure Boot -avaimet ja valitse UEFI-asetuksissa **Audit Mode**. XPS 13 DX13260 InsydeH2O -laiteohjelmistossa (_Security_-välilehti) aseta **Secure Boot** tilaan **Enabled**, **Select Secure Mode** tilaan **Audit Mode**, aseta sitten kohdassa _Expert Key Management_ **Custom Mode** tilaan **Enabled** ja **Delete all Keys** tilaan **YES** ja hyväksy uudelleenkäynnistyksessä näytettävä vahvistuskoodi. Secure Bootin valvonta pysyy pois päältä, kun laiteohjelmisto on Audit Mode -tilassa. Käynnistä Omarchy ja avaa _Asetukset > Tietoturva > Secure Boot_. Valitse **Re-enroll Secure Boot keys**, jos sitä tarjotaan, vahvista sitten **Enable Secure Boot now?** ja noudata velhon uudelleenkäynnistysohjeita. |
| `SecureBoot=0` uudelleenkäynnistyksen jälkeen | Kytke **Secure Boot** päälle UEFI-asetuksissasi. ASUS-emolevyillä aseta myös **OS Type** tilaan **Windows UEFI Mode**. |
| `extra signature` -virhe | Toinen työkalu, kuten `sbctl sign`, on allekirjoittanut uudelleen Omarchyn käynnistystiedostot. Aja `sudo omarchy boot secure status` ja käytä komentoa `sudo sbctl remove-file <path>` jokaiselle polulle, joka on lueteltu rivillä `sbctl tracking`. Jos virhe nimeää ytimen, asenna se uudelleen komennolla `sudo pacman -S linux-omarchy`. Jos se nimeää lataajan, aja `sudo pacman -S systemd-boot-omarchy-signed`. Aja sitten `sudo omarchy boot rebuild`. Älä käytä komentoa `sbctl sign` Omarchyn tiedostoihin. |
| Tehdasasetusten palautus tai tilannevedoksen palautus kieltäytyy käynnistymästä | [Kytke Secure Boot pois päältä](#turn-off-secure-boot) ensin. |
