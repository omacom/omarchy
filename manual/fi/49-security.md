# Tietoturva

Omarchy suhtautuu tietoturvaan äärimmäisen vakavasti. Tämä on tarkoitettu käyttöjärjestelmäksi, jolla voit tehdä _oikeaa työtä_ _oikeassa maailmassa_, jossa kannettavan menettäminen ei voi johtaa tietoturvahätätilanteeseen. Valmiiksi, ilman että sinun tarvitsee asentaa mitään:

- **Nykyinen Omarchy ISO salaa järjestelmäsi ja tiedostosi.** Se käyttää LUKSia, Linuxin vakiolevysalausta. Levysalasanasi suojaa tiedostosi, jos tietokoneesi katoaa tai varastetaan. Vanhemmat asennukset on saatettu asentaa ilman salausta.
- **Palomuuri on päällä.** Kaikki saapuva liikenne estetään lukuun ottamatta sitä vähää, mitä kotiverkko tarvitsee. Katso [palomuuri](#the-firewall).
- **Tietoturvakorjaukset saapuvat nopeasti.** Arch, jakelu, johon Omarchy perustuu, on rolling-jakelu, joten korjaus mihin tahansa haavoittuvuuteen on saatavilla heti, kun se on paketoitu. Aja `omarchy update` ja sinulla on se.
- **Ohjelmistosi tulee lyhyestä lähdeluettelosta.** Katso [mistä ohjelmistosi tulee](#where-your-software-comes-from).

Tämän luvun loppuosa käsittelee sitä, mitä voit muuttaa: salasanojasi, milloin kone kysyy niitä, miten kone luovutetaan eteenpäin sekä Secure Bootia. Sormenjälki- ja FIDO2-kirjautumisesta katso [laitteistotodennus](38-hardware-authentication.md).

## Salasanojesi vaihtaminen

Salatussa asennuksessa on kaksi salasanaa: toinen avaa levyn lukituksen käynnistyksessä, toinen on kirjautumista ja `sudo`a varten. Asennus tekee niistä samat, ja _Update > Password_ Omarchy-valikossa (`Super + Space`) vaihtaa molemmat yhdessä, joten ne pysyvät samoina. Se kysyy nykyistä levyn salasanaa, sitten uutta, vaihtaa levyn salasanan ja asettaa sitten kirjautumissalasanasi vastaamaan sitä.

- Koneessa, jossa ei ole levyn salausta, se vaihtaa vain kirjautumissalasanasi.
- Jos vaihto keskeytyy, aja _Update > Password_ uudelleen. Se kysyy salasanaa, joka avaa levyn lukituksen nyt, viimeistelee vaihdon ja asettaa kirjautumissalasanasi siihen.
- Vaihtaaksesi toisen salatun levyn salasanan, aja `omarchy drive password` päätteessä.

## Salasanaton sudo

Joskus haluat `sudo`n lakkaavan kysymästä, useimmiten kun AI-agentti tekee pitkää jaksoa järjestelmätyötä puolestasi. _Setup > Security > Passwordless Sudo_ kysyy, kuinka kauan pääsy sallitaan: **15 minuuttia**, **1 tunti**, **1 päivä** tai **Pysyvästi**. Punainen varoituskuvake ilmestyy muiden ilmaisimien viereen yläpalkkiin, kun pääsy on aktiivinen. Klikkaa sitä tai aja komento uudelleen kytkeäksesi pääsyn pois päältä. Voit myös antaa oman minuuttimääräsi (1–1440) komennolla `omarchy security passwordless sudo 30`, tai käyttää komentoa `omarchy security passwordless sudo permanent`.

Ajastettu pääsy vanhenee automaattisesti, myös heti sen jälkeen, kun jatketaan keskeytyksestä, joka ylitti määräajan. Tietokoneen uudelleenkäynnistys päättää sen ennenaikaisesti. Pysyvä pääsy säilyy uudelleenkäynnistysten yli ja pysyy käytössä, kunnes poistat sen käytöstä.

Omarchy-päivitys voi päättää ajastetun pääsyn ennenaikaisesti. Ja jos komento ilmoittaa valtuutus- tai siivousvirheestä, ratkaise se ennen kuin yrität uudelleen: virhe ei tarkoita, että salasanaton pääsy on pois päältä.

Ole tästä täysin selvillä: kun se on päällä, mikä tahansa käyttäjänäsi ajettava voi tehdä mitä tahansa pääkäyttäjänä kysymättä. Se on koko tarkoitus, ja se on myös koko riski.

## Salasanaton kirjautuminen

Joidenkin koneiden on käynnistyttävä ilman, että kukaan on paikalla kirjoittamassa levyn salasanaa: etäkone, kotipalvelin tai kone, jonka olet luovuttanut agentille. _Setup > Security > Passwordless Login_ laittaa levyn lukituksen avaavan avaimen käynnistyskuvaan, joten kone käynnistyy suoraan työpöydällesi, **Seuraavaksi käynnistykseksi**, **Seuraavaksi 3 käynnistykseksi** tai **Aina**. Unesta herääminen lakkaa myös kysymästä salasanaasi. Aja se uudelleen kytkeäksesi sen pois päältä, mikä poistaa avaimen levyltä.

Kun se on päällä, salaus ei enää suojaa konetta sitä vastaan, joka sen ottaa: avain kulkee sen mukana. Kytke se päälle vain niin pitkäksi aikaa kuin tarvitset sitä. (Tällaisten koneiden valvomatonta asennusta varten katso [valvomattomat asennukset](06-unattended-installs.md).)

## SSH-avaimet

Jokainen tietokone, jossa on TPM, useimpiin kannettaviin vuodesta 2016 lähtien sisäänrakennettu turvapiiri, voi saada oman SSH-avaimensa, joka on sidottu siihen piiriin. Mitään salaista ei koskaan kopioida tietokoneidesi välillä, ja kannettavan menettäminen tarkoittaa yhden avaimen poistamista. Aja `omarchy security ssh key` nähdäksesi tämän tietokoneen julkisen avaimen. Ensimmäisellä kerralla se luo sellaisen.

Avain toimii ilman tunnuslausetta tai kehotetta, ja sen tiedosto on hyödytön millään muulla koneella, joten sitä ei voi kopioida pois ja käyttää muualla. Ohjelma, joka ajetaan käyttäjänäsi tällä tietokoneella, voi silti käyttää sitä ajon aikana. TPM-avaimet ovat ECDSA, eivät Ed25519, minkä sekä GitHub että OpenSSH hyväksyvät.

Tietokone ilman TPM:ää, kuten Apple Silicon Mac, ei saa avainta Omarchylta. Tuo omasi, tunnuslauseen kanssa.

Käyttääksesi avainta tietokoneidesi välillä, kirjaudu sisään komennolla `gh auth login`, jotta Publish ja Revoke näkyvät SSH-valikossa.

1. Valitse _Setup > Security > SSH > Publish SSH Key to GitHub_ jokaisella tietokoneella, tai aja `omarchy security ssh publish`. Se luo avaimen, jos sellaista ei vielä ole, kopioi sen ja avaa GitHubin sivun sen lisäämistä varten. Anna sille nimeksi tietokoneen nimi, jotta erotat ne toisistaan. Sen avulla voit myös tehdä `git push` SSH:n kautta.
2. Tietokoneella, johon haluat kirjautua, valitse _Setup > Security > SSH > Allow SSH Logins_ ja valitse avaimesi hakeminen GitHubista.
3. Kun lisäät tai poistat käytöstä tietokoneen, valitse _Setup > Security > SSH > Sync SSH Keys from GitHub_ (tai aja `omarchy security ssh sync`) niillä, joihin kirjaudut. Se lisää sen jälkeen julkaistut avaimet ja poistaa ne, jotka olet poistanut GitHubista. Käsin lisäämäsi avaimet jätetään rauhaan. Jokainen tili on kiinnitetty GitHub-tilinsä ID:hen, joten jos joku muu joskus ottaa käyttäjänimesi haltuunsa, synkronointi kieltäytyy sen sijaan, että päästäisi heidän avaimensa sisään. Kun olet nimennyt oman tilisi uudelleen, synkronoi uusi nimi.

Tietokoneen poistamiseksi käytöstä tai kadottamasi tietokoneen yhteyden katkaisemiseksi valitse _Setup > Security > SSH > Revoke SSH Key on GitHub_ (tai aja `omarchy security ssh revoke`). Se avaa GitHubin sivun avaimistasi ja näyttää tämän tietokoneen sormenjäljen, jotta voit poistaa oikean, ja synkronoi sitten vaiheen 3 mukaisesti. Jos poistat GitHub-tilisi viimeisen avaimen, synkronointi kieltäytyy sen sijaan, että lukitsisi sinut ulos, joten poista sen `github:`-rivi tiedostosta `~/.ssh/authorized_keys` käsin.

Jos jokaisella synkronoidun tilin avaimella on jo paikallisia SSH-rajoituksia, synkronointi tallentaa sen GitHub-tilin ID:n `# omarchy-ssh-sync` -kommenttiin tiedostossa `~/.ssh/authorized_keys`. Poista tuo kommentti lopettaaksesi synkronoinnin ja säilyttääksesi rajoitetut avaimesi.

GitHub poistaa avaimet, joita ei ole käytetty sen kanssa vuoteen. Tietokone, joka kirjautuu vain muihin tietokoneisiisi, putoaa pois tuolla tavalla, ja seuraava synkronointi poistaa sen pääsyn.

## SSH-agentti

Tietokoneella, jossa on TPM, Omarchy ajaa SSH-agenttia valmiiksi: TPM-agenttia, joka pitää hallussaan tämän tietokoneen avainta. Muut avaimet, jotka lisäät komennolla `ssh-add`, menevät sen takana olevaan OpenSSH:n omaan agenttiin, joten yksi agentti palvelee molempia, ja kirjoitat avaimen tunnuslauseen kerran kirjautumista kohden.

Jos olet aiemmin ottanut käyttöön vanhemman gcr-agentin, Omarchy jätti sen rauhaan. Valitse _Setup > Security > SSH > Switch SSH to TPM_ siirtyäksesi, ja kirjaudu sitten ulos ja takaisin sisään. Se luo tämän tietokoneen avaimen, ja jos `~/.ssh/config` ohjaa ssh:n gcr:ään, se osoittaa tuon rivin TPM-agenttiin ja säilyttää vanhan tiedoston nimellä `~/.ssh/config.bak`. Aja `ssh-add path/to/private-key` jokaisen kirjautumisen jälkeen avataksesi avaimen, jonka gcr avasi aiemmin avainnipustasi.

Jos käytät 1Passwordia SSH:hen, sen `IdentityAgent`-rivi tiedostossa `~/.ssh/config` ohjaa ssh:n tämän tietokoneen avaimen ohi, ja `omarchy security ssh key` kertoo niin. Poista tuo rivi käyttääksesi TPM-avainta, tai säilytä molemmat: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` näyttää, miten TPM-agentin saa tavoittamaan myös 1Passwordin avaimet.

## Palomuuri

Palomuuri on oletuksena päällä ja estää kaiken saapuvan liikenteen, muutamia poikkeuksia lukuun ottamatta:

| Sallittu sisään | Miksi |
| --- | --- |
| Portti 53317 | [LocalSend](https://localsend.org/) -tiedostonjako |
| Multicast DNS (portti 5353) | Antaa tulostimien ja muiden verkkosi laitteiden löytää toisensa. Se myös ilmoittaa tietokoneesi nimen siellä. |
| Ping, DHCP ja UPnP-etsintä | UFW:n vakiosallinnat, mukaan lukien osoitteen saaminen reitittimeltäsi |
| DNS-kyselyt Docker-konteista | Hyväksytään vain Dockerin siltaosoitteessa (172.17.0.1), tietokoneen omassa nimipalvelun selvittäjässä, Dockerin konteilleen antamista yksityisistä osoitealueista |

Kaksi muuta asiaa on lukittu, joiden saattaisit odottaa olevan auki:

- **SSH on pois päältä**, kunnes kytket sen päälle valikon _Setup > Security > SSH > Allow SSH Logins_ kautta, mikä valtuuttaa SSH-avaimesi, kytkee salasanakirjautumiset pois päältä ja vasta sitten avaa portin 22 (nopeusrajoitettu raa'an voiman hyökkäyksiä vastaan). Saman valikon _Stop SSH Logins_ kytkee sen taas pois päältä.
- **Docker ei voi vahingossa avata portteja maailmalle.** Omarchy käyttää [ufw-docker](https://github.com/chaifeng/ufw-docker) -asetusta estääkseen konttejasi paljastumasta.

## Mistä ohjelmistosi tulee

Oletuksena Omarchy luottaa vain paketteihin Archin omista core/extra/multilib-pakettivarastoista (ARM-koneilla Arch Linux ARM:n) ja omaan Omarchy Package Repositoryynsä. Voit asentaa ohjelmistoja AUR:sta, mutta perusasennus ei sitä tee. Vain muutama valinnainen asennus, kuten kolmannen osapuolen selaimet, hakee AUR:sta.

Omarchyn jakeluinfrastruktuuri (ISO:t, Omarchy-paketit, Arch-peili) isännöidään Cloudflaren CDN:ssä, sen DDoS-suojauksen takana, mikä pitää sen saatavilla. Kaikki on allekirjoitettu, katso [allekirjoitusavaimet](#signing-keys).

## Jo käyttämäsi koneen luovuttaminen eteenpäin

Jos luovutat koneesi jollekulle muulle, sinun ei tarvitse asentaa sitä uudelleen. Aja _Remove > Factory Reset_ Omarchy-valikossa, kirjoita `reset` vahvistaaksesi, syötä levyn salaus salasana, jos sitä kysytään, ja käynnistä uudelleen.

Se pyyhkii jokaisen käyttäjätilin ja kaiken hakemistossa `/home`, heittää pois kaikki asennuksen jälkeen tekemäsi paketit ja järjestelmämuutokset ja tyhjentää koneen identiteetin: verkkoyhteydet, isäntäavaimet ja kaiken. Se, mikä käynnistyy takaisin, on ensimmäisen käynnistyksen asennusvelho, valmiina uutta omistajaansa varten syöttämään oman nimensä ja salasanan, joka myös avaa levyn lukituksen, jos se on salattu.

Kolme asiaa, jotka on hyvä tietää ensin:

- Se toimii palauttamalla asentajan ottaman perustason [tilannevedoksen](48-system-snapshots.md), joten se on saatavilla vain koneilla, jotka on asennettu Omarchy ISO:sta.
- Tehdasasetusten palautus ei ole turvallinen tyhjennys. Salaamattomalla levyllä se poistaa tiedostosi, ja salatulla se vaihtaa salasanan salaamatta uudelleen sitä, mikä siellä oli. Jos tiedot olivat arkaluonteisia, käytä levyn valmistajan turvallista tyhjennysmenettelyä ennen uudelleenasennusta ja koneen luovuttamista.
- Jos kytkit Secure Bootin päälle, [kytke se pois päältä](#turn-off-secure-boot) ennen palautusta. Kone, joka siirrettiin systemd-bootiin Secure Bootia varten, palaa alkuperäiseen käynnistyslataajaansa, joten sen seuraava omistaja ottaa Secure Bootin käyttöön alusta alkaen.

## Allekirjoitusavaimet

Jokainen Omarchy ISO ja paketti on allekirjoitettu, joten voit tarkistaa, että lataamasi on se, minkä Omarchy julkaisi. Kaikkien ISO-allekirjoitusten ja Omarchy-pakettivaraston pakettien julkinen avain on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([vahvista osoitteessa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketti `omarchy/omarchy-keyring` sisältää sen myös, ja sen kautta mahdollinen tuleva avaimen vaihto tavoittaa koneesi.

Löydät minkä tahansa ISO-julkaisun allekirjoituksen lisäämällä `.sig` sen URL-osoitteeseen, kuten `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` tai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kiina-version ISO:t alkavat sen sijaan nimellä `omarchy-cn`, kuten `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot saa tietokoneesi tarkistamaan, että käynnistyslataaja (pieni ohjelma, joka käynnistää Omarchyn) ja ydin on allekirjoitettu ennen kuin se käynnistää ne, joten mikään peukaloitu ei voi latautua käynnistyksessä. Et tarvitse sitä jokapäiväiseen käyttöön, mutta jotkin pelit tarvitsevat, kuten [Fortnite](23-gaming.md#fortnite).

Se toimii useimmissa Intel- ja AMD-PC:issä sekä UEFI ARM64 -koneissa, joissa on TPM 2.0, ARM SMMU ja allekirjoitettu ARM64-ydin (`linux-omarchy-efi-signed`, kuten tuetut Snapdragon-kannettavat). Se ei ole saatavilla Maceissa, Raspberry Pi:ssä, Steam Deckissä, HP ZBook Ultra G3a 16:ssa tai ARM-koneissa, joissa ei ole TPM 2.0:aa tai UEFI Secure Boot -avainten hallintaa. ZBook tarvitsee unitilan kiertotavan, joka on ristiriidassa Secure Bootin kanssa.

Helpoin tapa ottaa se käyttöön on _Setup > Security > Secure Boot_ Omarchy-valikossa (`Super + Space`), joka opastaa sinut kaiken alla olevan läpi ja avautuu uudelleen jokaisen uudelleenkäynnistyksen jälkeen. Jos tuota valikkokohtaa ei ole, Secure Boot ei ole saatavilla tässä asennuksessa. Alla olevat vaiheet ovat sama asia käsin tehtynä.

Useita vaiheita tapahtuu UEFI-asetuksissasi, laiteohjelmiston asetusnäytöllä, jota ennen kutsuttiin BIOSiksi. `systemctl reboot --firmware-setup` käynnistää uudelleen suoraan siihen.

### Ennen kuin aloitat

Tiedä, mistä luovut:

- Horrostila ei toimi, kun Secure Boot on päällä.
- Joitakin vanhempia tilannevedoksia ei voi palauttaa.

Tarkista sitten jokainen näistä:

- **Windows ja BitLocker?** [Keskeytä BitLocker](#windows-and-bitlocker) ennen kuin muutat mitään UEFI-asetuksissasi.
- **Ajan tasalla?** Aja `omarchy update` ja käynnistä uudelleen, jos se pyytää sinua tekemään niin.
- **TPM 2.0 ja IOMMU päällä?** Kytke UEFI-asetuksissasi päälle **TPM 2.0**, tietokoneesi turvapiiri (jota usein kutsutaan nimellä Intel PTT tai AMD fTPM), ja **IOMMU**, joka rajaa, mitä laitteet voivat tavoittaa muistissa (Intel VT-d tai AMD-Vi).
- **Voitko tyhjentää Secure Boot -avaimet?** UEFI-asetustesi on annettava sinun tehdä se. Jotkin kannettavat, kuten monet Razer Bladet, eivät anna, eivätkä voi vielä käyttää Secure Bootia.
- **Edelleen Liminessä MBR-levyllä?** Ennen kuin Omarchy voi vaihtaa systemd-bootiin Secure Bootia varten, levyn, jolla EFI-järjestelmäosiosi on, on käytettävä GPT:tä. Vaihto pysähtyy ennen muutosten tekemistä, jos se löytää MBR:n (`dos`).
- **Mikä käynnistyslataaja?** Aja `omarchy boot backend`. Jos se sanoo `limine`, sinun on käytettävä valikkoa alla olevien vaiheiden sijaan, koska se siirtää tietokoneesi ensin systemd-bootiin, käynnistyslataajaan, jota Secure Boot tarvitsee. Se vaatii kaksi uudelleenkäynnistystä, eikä sitä voi perua. Siirto poistaa vanhemmat tilannevedoksesi, ja Windows saattaa pudota pois käynnistysvalikosta, joten varmista ennen aloittamista, että tietokoneesi oma käynnistysvalikko osaa käynnistää Windowsin.

### Secure Bootin kytkeminen päälle

1. Tarkista, onko tietokoneesi valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jos se ei tulosta mitään, olet valmis. Jos se ilmoittaa ongelmasta, korjaa se (katso [Vianmääritys](#troubleshooting)) ja aja tarkistus uudelleen.

2. Jos olet jo ottanut Omarchy Secure Bootin käyttöön ja säilyttänyt sen avaimet, tai hallitset avaimiasi `sbctl`:llä, hyppää vaiheeseen 3. Jos luotat muihin mukautettuihin Secure Boot -avaimiin, pysähdy tähän ja tarkista asia siltä, joka hallitsee noita avaimia. Niiden tyhjentäminen voi estää toista käyttöjärjestelmää käynnistymästä. Muussa tapauksessa käynnistä uudelleen UEFI-asetuksiisi komennolla `systemctl reboot --firmware-setup`, tyhjennä kaikki Secure Boot -avaimet alla olevan taulukon mukaisesti, tallenna sitten ja poistu.

3. Takaisin Omarchyssä rekisteröi Secure Boot -avaimet:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14:llä käynnistä uudelleen suoraan UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** arvoon **Enabled** ennen Omarchyn käynnistämistä. Ensimmäisellä käynnistyksellä heti **Clear All Secure Boot Keys** -toiminnon jälkeen HP:n laiteohjelmisto voi pyyhkiä juuri rekisteröidyt avaimet kerran (myös silloin, kun siirrytään suoraan UEFIin); jos UEFI näyttää edelleen **Platform Key: Not Enrolled**, poistu tallentamatta, rekisteröi avaimet vielä kerran ja ota sitten **Secure Boot** käyttöön UEFI:ssa. Muilla malleilla käynnistä uudelleen normaalisti.

4. Useimmat tietokoneet kytkevät Secure Bootin päälle itsestään tämän jälkeen. Jos omasi ei kytke, kytke se päälle UEFI-asetuksissasi. ASUS-levyillä aseta myös **OS Type** arvoon **Windows UEFI Mode**.

5. Tarkista, että se toimii. Jokaisen rivin pitäisi sanoa `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jos keskeytit BitLockerin, käynnistä Windows ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Secure Boot -avainten tyhjentäminen

Valitse vaihtoehto, joka tyhjentää **kaikki** avaimet. Älä valitse **Restore Factory Keys**, **Reset All Keys** tai **Reset BIOS Defaults**. Valikoiden nimet vaihtelevat mallien välillä, joten tarkista tietokoneesi käyttöopas, jos et löydä sitä.

| Merkki | Mistä se löytyy |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ota **Custom Mode** käyttöön, sitten **Delete All Keys**. Jätä Custom Mode päälle. Jos näyttö pysyy mustana käynnistyksessä tämän jälkeen pöytäkoneella, jossa on näytönohjain, kytke näyttö sen sijaan emolevyyn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Joissakin malleissa **Reset to Setup Mode** ei tyhjennä niitä kaikkia. |
| **ASUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, kytke **Provision Factory Default Keys** pois päältä, sitten _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, sitten _Key Management > Reset to Setup Mode_. Vastaa ei, jos se tarjoaa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: aseta **Secure Boot Mode** arvoon **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (tai _Boot Options_ OmniBookissa): **Clear All Secure Boot Keys**, vahvista sitten, kun käynnistät uudelleen. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jätä **Enforce Secure Boot** päälle. |

### Windows ja BitLocker

BitLocker on Windowsin levyn salaus, ja se voi vaatia palautusavaintaan, kun käynnistysasetukset muuttuvat. Joten jos käytät myös Windowsia BitLockerin kanssa, keskeytä se, kun otat Secure Bootia käyttöön. (Keskeyttäminen riittää tässä. Omarchyn asentaminen Windowsin rinnalle on eri asia: sitä varten BitLocker on [kytkettävä kokonaan pois päältä](04-dual-boot-install.md#bitlocker).)

Tallenna ensin 48-numeroinen palautusavaimesi jonnekin muualle kuin tähän tietokoneeseen. Sitten, ennen kuin muutat mitään UEFI-asetuksia, avaa pääte järjestelmänvalvojana Windowsissa ja aja:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kun olet valmis kytkemään BitLockerin takaisin päälle, käynnistä Windows tietokoneesi omasta käynnistysvalikosta ja aja tämä järjestelmänvalvojan päätteessä.

```powershell
manage-bde -protectors -enable C:
```

### Secure Bootin kytkeminen pois päältä

1. Jos käytät Windowsia BitLockerin kanssa, [keskeytä se](#windows-and-bitlocker) ensin.
2. Käynnistä uudelleen UEFI-asetuksiisi komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** arvoon **Disabled**.
3. Takaisin Omarchyssä aja:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jos keskeytit BitLockerin, käynnistä Windows ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Vianmääritys

| Ongelma | Korjaus |
|---|---|
| Tarkistus mainitsee DKMS-moduulit | DKMS-moduulit ovat ajureita, jotka tietokoneesi rakensi itse, eikä Secure Boot voi ladata niitä. Poista sen nimeämä `-dkms`-paketti ja sen jäljelle jäänyt kansio hakemistossa `/var/lib/dkms`, tai korvaa se Omarchyn allekirjoitetulla versiolla, kuten `linux-omarchy-nvidia-open` paketille `nvidia-open-dkms`. Xbox-ohjaimia varten aja `omarchy install gaming xbox-controllers`. Allekirjoitetut ajurit vaativat, että `linux-omarchy` on ainoa ytimesi, eikä sitä pidätetä päivityksistä. |
| TPM 2.0 puuttuu | Kytke **TPM 2.0** (Intel PTT tai AMD fTPM) päälle UEFI-asetuksissasi. Jos PCR-pankkiasetus on olemassa, valitse **SHA-256**. |
| IOMMU ei ole käytettävissä | Kytke **Intel VT-d** tai **AMD-Vi** päälle UEFI-asetuksissasi. |
| `iommu.passthrough=0 missing or overridden` | Aja `sudo omarchy boot rebuild` ja käynnistä uudelleen. |
| `immutable`-avainvirhe rekisteröinnin aikana | Laiteohjelmistosi on saattanut tyhjentää vain yhden avaimen. Jos otat käyttöön uusia avaimia, käytä vaihtoehtoa, joka tyhjentää **kaikki** Secure Boot -avaimet. |
| `SecureBoot=0` uudelleenkäynnistyksen jälkeen | Kytke **Secure Boot** päälle UEFI-asetuksissasi. ASUS-levyillä aseta myös **OS Type** arvoon **Windows UEFI Mode**. |
| `extra signature` -virhe | Toinen työkalu, kuten `sbctl sign`, allekirjoitti Omarchyn käynnistystiedostot uudelleen. Aja `sudo omarchy boot secure status` ja käytä komentoa `sudo sbctl remove-file <path>` jokaiselle polulle, joka on lueteltu `sbctl tracking` -rivillä. Jos virhe nimeää ytimen, asenna se uudelleen komennolla `sudo pacman -S linux-omarchy`. Jos se nimeää lataajan, aja `sudo pacman -S systemd-boot-omarchy-signed`. Aja sitten `sudo omarchy boot rebuild`. Älä käytä `sbctl sign` -komentoa Omarchyn tiedostoihin. |
| Tehdasasetusten palautus tai tilannevedoksen palautus kieltäytyy toimimasta | [Kytke Secure Boot pois päältä](#turn-off-secure-boot) ensin. |
