# Tietoturva

Omarchy ottaa tietoturvan äärimmäisen vakavasti. Tämän on tarkoitus olla käyttöjärjestelmä, jota voit käyttää _Todelliseen Työhön_ _Todellisessa Maailmassa_, jossa kannettavan tietokoneen menettäminen ei voi johtaa tietoturvahätätilanteeseen. Suoraan käyttövalmiina, ilman että sinun tarvitsee määrittää mitään:

- **Nykyinen Omarchy ISO salaa järjestelmäsi ja tiedostosi.** Se käyttää LUKS:ia, Linuxin vakiodiskisalausta. Levy salasana suojaa tiedostojasi, jos tietokoneesi katoaa tai varastetaan. Vanhemmat asennukset on saatettu ottaa käyttöön ilman salausta.
- **Palomuuri on päällä.** Kaikki saapuva liikenne estetään lukuun ottamatta sitä vähää, mitä kotiverkko tarvitsee. Katso [palomuuri](#the-firewall).
- **Tietoturvakorjaukset saapuvat nopeasti.** Arch, jakelu johon Omarchy perustuu, on rolling-jakelu, joten korjaus mihin tahansa haavoittuvuuteen on saatavilla heti, kun se on paketoitu. Aja `omarchy update` ja se on sinulla.
- **Ohjelmistosi tulee lyhyestä lähdeluettelosta.** Katso [mistä ohjelmistosi tulee](#where-your-software-comes-from).

Luvun loppuosa käsittelee sitä, mitä voit muuttaa: salasanasi, milloin kone kysyy niitä, miten kone luovutetaan eteenpäin, ja Secure Boot. Sormenjälki- ja FIDO2-kirjautumisesta katso [laitteistotodennus](38-hardware-authentication.md).

## Salasanojesi vaihtaminen

Salatussa asennuksessa on kaksi salasanaa: yksi avaa aseman lukituksen käynnistyksessä, toinen on kirjautumista ja `sudo`-komentoa varten. Asennus tekee niistä samat, ja _Update > Password_ Omarchy-valikossa (`Super + Space`) vaihtaa molemmat yhdessä, joten ne pysyvät samoina. Se kysyy nykyistä aseman salasanaa, sitten uutta, vaihtaa aseman salasanan, ja asettaa sitten kirjautumissalasanasi vastaamaan sitä.

- Koneella, jossa ei ole aseman salausta, se vaihtaa vain kirjautumissalasanasi.
- Jos vaihto keskeytyy, aja _Update > Password_ uudelleen. Se kysyy salasanaa, joka avaa aseman lukituksen nyt, viimeistelee vaihdon ja asettaa kirjautumissalasanasi siihen.
- Vaihtaaksesi toisen salatun aseman salasanan aja `omarchy drive password` terminaalissa.

## Salasanaton sudo

Joskus haluat `sudo`-komennon lopettavan kysymisen, useimmiten kun AI-agentti tekee pitkän pätkän järjestelmätyötä puolestasi. _Setup > Security > Passwordless Sudo_ kytkee sen päälle, ja se pysyy päällä, myös uudelleenkäynnistysten yli, kunnes kytket sen pois. Punainen varoituskuvake istuu muiden ilmaisimien vieressä yläpalkissa koko ajan. Napsauta sitä, tai aja komento uudelleen, kytkeäksesi salasanattoman sudo pois. Terminaalista se on `omarchy security passwordless sudo`.

Jos komento ilmoittaa valtuutus- tai siivousvirheestä, ratkaise se ennen kuin yrität uudelleen: virhe ei tarkoita, että salasanaton sudo on pois päältä.

Ole tämän suhteen selvänäköinen: kun se on päällä, mikä tahansa käyttäjänäsi ajettava voi tehdä mitä tahansa root-käyttäjänä ilman, että siltä kysytään. Se on koko pointti, ja se on myös koko riski.

## Levylukko

Tietokoneella, jossa on TPM 2.0 -turvapiiri, _Setup > Security > Disk Lock_ sitoo salatun levysi tähän tietokoneeseen. Kirjoitat edelleen saman levyn salasanan käynnistyksessä, mutta se toimii vain yhdessä piirin kanssa, joten joku, joka ottaa levyn ulos tai kopioi sen, ei voi avata sitä pelkällä salasanalla. Uusi asennus kytkee tämän normaalisti päälle itsestään, kun tietokone tukee sitä, mutta jättää sen pois itse valmistelemaltasi salatulta levyltä.

Sen kytkeminen päälle antaa sinulle palautusavaimen, ellei levyllä jo ole sellaista. Tallenna se salasananhallintaasi: se avaa levyn, jos piiri koskaan nollataan tai vaihdetaan. Valitse Disk Lock uudelleen kytkeäksesi sen pois, mikä sinun pitäisi tehdä ennen levyn siirtämistä toiseen tietokoneeseen tai emolevyn vaihtamista. Terminaalissa `omarchy security tpm` tekee saman.

## Salasanaton kirjautuminen

Joidenkin koneiden on käynnistyttävä ilman, että kukaan on paikalla kirjoittamassa levyn salasanaa: etäkone, kotipalvelin tai kone, jonka olet luovuttanut agentille. _Setup > Security > Passwordless Login_ laittaa avaimen, joka avaa levyn lukituksen, käynnistyslevykuvaan, joten kone käynnistyy suoraan työpöydällesi. Unesta herääminen lakkaa myös kysymästä salasanaasi. Se pysyy päällä, punainen varoituskuvake yläpalkissa, kunnes napsautat sitä kuvaketta tai ajat sen uudelleen kytkeäksesi sen pois, mikä poistaa avaimen levyltä.

Kun se on päällä, salaus ei enää suojaa konetta ketään sen ottavaa vastaan: avain kulkee sen mukana. Kytke se päälle vain niin pitkäksi aikaa kuin tarvitset sitä. (Tällaisten koneiden ilman valvontaa tehtävistä asennuksista katso [unattended installs](06-unattended-installs.md).)

## SSH-avaimet

Jokaisella tietokoneella, jossa on TPM, useimpiin kannettaviin vuodesta 2016 lähtien sisäänrakennettu turvapiiri, voi olla oma SSH-avaimensa, sidottuna siihen piiriin. Mitään salaista ei koskaan kopioida tietokoneidesi välillä, ja kannettavan menettäminen tarkoittaa yhden avaimen poistamista. Aja `omarchy security ssh key` nähdäksesi tämän tietokoneen julkisen avaimen. Ensimmäisellä kerralla se luo sellaisen.

Avain toimii ilman tunnuslausetta tai kehotetta, ja sen tiedosto on hyödytön millään muulla koneella, joten sitä ei voi kopioida pois ja käyttää muualla. Ohjelma, joka ajetaan sinuna tällä tietokoneella, voi silti käyttää sitä sen ollessa käynnissä. TPM-avaimet ovat ECDSA, eivät Ed25519, jotka sekä GitHub että OpenSSH hyväksyvät.

Tietokone ilman TPM:ää, kuten Apple Silicon Mac, ei saa avainta Omarchylta. Tuo omasi, tunnuslauseella.

Käyttääksesi avainta tietokoneidesi välillä kirjaudu sisään komennolla `gh auth login` näyttääksesi Publish ja Revoke SSH-valikossa.

1. Valitse _Setup > Security > SSH > Publish Key to GitHub_ jokaisella tietokoneella tai aja `omarchy security ssh publish`. Se luo avaimen, jos sellaista ei vielä ole, kopioi sen ja avaa GitHubin sivun sen lisäämiseksi. Otsikoi se tietokoneen nimellä, jotta voit erottaa ne toisistaan. Sen avulla voit myös `git push` SSH:n yli.
2. Tietokoneella, johon haluat kirjautua, valitse _Setup > Security > SSH > Allow Logins_ ja valitse avainten hakeminen GitHubista.
3. Kun lisäät tai poistat tietokoneen käytöstä, valitse _Setup > Security > SSH > Sync Keys from GitHub_ (tai aja `omarchy security ssh sync`) niillä, joihin kirjaudut. Se lisää sen jälkeen julkaistut avaimet ja poistaa ne, jotka olet poistanut GitHubista. Käsin lisäämäsi avaimet jätetään rauhaan. Jokainen tili on kiinnitetty GitHub-tilinsä tunnukseen, joten jos joku muu koskaan ottaa käyttäjänimesi haltuunsa, sync kieltäytyy sen sijaan, että päästäisi heidän avaimiaan sisään. Kun olet nimennyt oman tilisi uudelleen, synkronoi uusi nimi.

Poistaaksesi tietokoneen käytöstä tai katkaistaksesi kadottamasi tietokoneen pääsyn valitse _Setup > Security > SSH > Revoke Key on GitHub_ (tai aja `omarchy security ssh revoke`). Se avaa GitHubin sivun avaimistasi ja näyttää tämän tietokoneen sormenjäljen, jotta voit poistaa oikean, ja synkronoi sitten vaiheen 3 mukaisesti. Jos poistat GitHub-tilisi viimeisen avaimen, sync kieltäytyy lukitsemasta sinua ulos, joten poista sen `github:`-rivi tiedostosta `~/.ssh/authorized_keys` käsin.

Jos jokaisella jo synkronoidulla tilillä on paikallisia SSH-rajoituksia, sync tallentaa sen GitHub-tilitunnuksen `# omarchy-ssh-sync`-kommenttiin tiedostossa `~/.ssh/authorized_keys`. Poista se kommentti lopettaaksesi synkronoinnin säilyttäen samalla rajoitetut avaimesi.

GitHub poistaa avaimet, joita ei ole käytetty sen kanssa vuoteen. Tietokone, joka kirjautuu aina vain muihin tietokoneisiisi, putoaa pois tällä tavalla, ja seuraava sync poistaa sen pääsyn.

## SSH-agentti

Tietokoneella, jossa on TPM, Omarchy ajaa SSH-agenttia suoraan käyttövalmiina: TPM-agenttia, joka pitää tämän tietokoneen avainta. Muut avaimet, jotka lisäät komennolla `ssh-add`, menevät sen taakse OpenSSH:n omaan agenttiin, joten yksi agentti palvelee molempia, ja kirjoitat avaimen tunnuslauseen kerran kirjautumista kohden.

Jos määritit vanhemman gcr-agentin aiemmin, Omarchy jätti sen rauhaan. Valitse _Setup > Security > SSH > Switch to TPM_ siirtyäksesi siihen, ja kirjaudu sitten ulos ja takaisin sisään. Se luo tämän tietokoneen avaimen, ja jos `~/.ssh/config` lähettää ssh:n gcr:lle, se osoittaa kyseisen rivin TPM-agenttiin ja säilyttää vanhan tiedoston nimellä `~/.ssh/config.bak`. Aja jokaisen kirjautumisen jälkeen `ssh-add path/to/private-key` avataksesi avaimen, jonka gcr avasi avainnipustasi.

Jos käytät 1Passwordia SSH:hen, sen `IdentityAgent`-rivi tiedostossa `~/.ssh/config` lähettää ssh:n tämän tietokoneen avaimen ohi, ja `omarchy security ssh key` kertoo niin. Poista se rivi käyttääksesi TPM-avainta tai säilytä molemmat: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` näyttää, miten TPM-agentti saa myös 1Passwordin avaimet käyttöönsä.

## Palomuuri

Palomuuri on oletuksena päällä ja estää kaiken saapuvan liikenteen, muutamin poikkeuksin:

| Sallittu sisään | Miksi |
| --- | --- |
| Portti 53317 | [LocalSend](https://localsend.org/) tiedostojen jakaminen |
| Multicast DNS (portti 5353) | Antaa tulostimien ja muiden verkossasi olevien laitteiden löytää toisensa. Se ilmoittaa myös tietokoneesi nimen siellä. |
| Ping, DHCP ja UPnP-haku | UFW:n vakiosallinnat, mukaan lukien osoitteen saaminen reitittimeltäsi |
| DNS-kyselyt Docker-säiliöistä | Hyväksytään vain Docker-sillan osoitteessa (172.17.0.1), tietokoneen omassa nimipalvelussa, yksityisiltä osoitealueilta, jotka Docker antaa säiliöilleen |

Kaksi muuta asiaa on lukittu, joiden saattaisit odottaa olevan avoimia:

- **SSH on pois päältä**, kunnes kytket sen päälle kohdasta _Setup > Security > SSH > Allow Logins_, mikä valtuuttaa SSH-avaimesi, kytkee salasanakirjautumiset pois ja vasta sitten avaa portin 22 (nopeusrajoitettuna raa'aa voimaa vastaan). _Stop Logins_ samassa valikossa kytkee sen taas pois.
- **Docker ei voi vahingossa avata portteja maailmalle.** Omarchy käyttää [ufw-docker](https://github.com/chaifeng/ufw-docker)-asetuksia estääkseen säiliöidesi paljastumisen.

## Mistä ohjelmistosi tulee

Oletuksena Omarchy luottaa vain paketteihin Archin omista core/extra/multilib-pakettivarastoista (ARM-koneilla Arch Linux ARM:n) ja omasta Omarchy Package Repository -pakettivarastostaan. Voit asentaa ohjelmistoja AUR:ista, mutta perusasennus ei sitä tee. Vain muutama valinnainen asennus, kuten kolmannen osapuolen selaimet, hakee AUR:ista.

Omarchyn jakeluinfrastruktuuri (ISO:t, Omarchy-paketit, Arch-peili) isännöidään Cloudflaren CDN:ssä, sen DDoS-suojauksen takana, mikä pitää sen saatavilla. Kaikki on allekirjoitettua, katso [allekirjoitusavaimet](#signing-keys).

## Jo käyttämäsi koneen luovuttaminen eteenpäin

Jos luovutat koneesi jollekulle toiselle, sinun ei tarvitse asentaa sitä uudelleen. Aja _Remove > Factory Reset_ Omarchy-valikossa, kirjoita `reset` vahvistaaksesi, syötä aseman salaus salasana jos sitä kysytään, ja käynnistä uudelleen.

Se pyyhkii jokaisen käyttäjätilin ja kaiken hakemistossa `/home`, heittää pois kaikki asennuksen jälkeen tekemäsi paketit ja järjestelmämuutokset ja tyhjentää koneen identiteetin: verkkoyhteydet, isäntäavaimet ja kaiken. Se, mikä käynnistyy, on ensimmäisen käynnistyksen asennusohjelma, valmiina uuden omistajansa syöttämään oman nimensä ja salasanan, joka myös avaa aseman lukituksen, jos se on salattu.

Kolme asiaa, jotka on hyvä tietää ensin:

- Se toimii palauttamalla asennusohjelman ottaman perus-[tilannevedoksen](48-system-snapshots.md), joten se on saatavilla vain Omarchy ISO:sta asennetuilla koneilla.
- Tehdasasetusten palautus ei ole turvallinen pyyhintä. Salaamattomalla asemalla se poistaa tiedostosi, ja salatulla se vaihtaa salasanan salaamatta uudelleen sitä, mitä siellä oli. Jos tiedot olivat arkaluonteisia, käytä aseman valmistajan turvallista pyyhintämenettelyä ennen uudelleenasennusta ja koneen luovuttamista.
- Jos kytkit Secure Bootin päälle, [kytke se pois](#turn-off-secure-boot) ennen palautusta. Kone, joka siirrettiin systemd-bootiin Secure Bootia varten, palaa alkuperäiseen käynnistyslataajaansa, joten sen seuraava omistaja määrittää Secure Bootin alusta alkaen.

## Allekirjoitusavaimet

Jokainen Omarchy ISO ja paketti on allekirjoitettu, joten voit tarkistaa, että lataamasi on se, minkä Omarchy julkaisi. Julkinen avain kaikille ISO-allekirjoituksille ja Omarchy-repon paketeille on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([tarkista openpgp.orgissa](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketti `omarchy/omarchy-keyring` sisältää sen myös, ja sen kautta mahdollinen tuleva avaimen vaihto tavoittaa koneesi.

Löydät allekirjoituksen mille tahansa ISO-julkaisulle lisäämällä `.sig` sen URL-osoitteeseen, kuten `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` tai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kiina-version ISO:t alkavat sen sijaan `omarchy-cn`, kuten `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot saa tietokoneesi tarkistamaan, että käynnistyslataaja (pieni ohjelma, joka käynnistää Omarchyn) ja ydin on allekirjoitettu ennen kuin se käynnistää ne, joten mitään peukaloitua ei voi ladata käynnistyksessä. Et tarvitse sitä jokapäiväiseen käyttöön, mutta jotkin pelit tarvitsevat, kuten [Fortnite](23-gaming.md#fortnite).

Se toimii useimmissa Intel- ja AMD-PC:issä ja UEFI ARM64 -koneissa, joissa on TPM 2.0, ARM SMMU ja allekirjoitettu ARM64-ydin (`linux-omarchy-efi-signed`, kuten tuetut Snapdragon-kannettavat). Se ei ole saatavilla Maceissa, Raspberry Pi:ssä, Steam Deckissä tai ARM-koneissa, joissa ei ole TPM 2.0:aa tai UEFI Secure Boot -avainten hallintaa.

Helpoin tapa määrittää se on _Setup > Security > Secure Boot_ Omarchy-valikossa (`Super + Space`), joka ohjaa sinut määrityksen läpi ja avautuu uudelleen jokaisen uudelleenkäynnistyksen jälkeen. Jos sitä valikkokohtaa ei ole, Secure Boot ei ole saatavilla tässä asennuksessa. Alla olevat vaiheet ovat sama asia käsin tehtynä. MSI-levyillä tarkista myös laiteohjelmiston esiasetus kohdan [Ota Secure Boot käyttöön](#turn-on-secure-boot) vaiheessa 4.

Useita vaiheita tapahtuu UEFI-asetuksissasi, laiteohjelmiston asetusnäytöllä, jota ennen kutsuttiin BIOS:iksi. `systemctl reboot --firmware-setup` käynnistää suoraan siihen.

### Ennen kuin aloitat

Tiedä, mistä luovut:

- Lepotila ei toimi, kun Secure Boot on päällä.
- Joitakin vanhempia tilannevedoksia ei voi palauttaa.

Tarkista sitten jokainen näistä:

- **Windows ja BitLocker?** [Keskeytä BitLocker](#windows-and-bitlocker) ennen kuin muutat mitään UEFI-asetuksissasi.
- **Ajan tasalla?** Aja `omarchy update` ja käynnistä uudelleen, jos se pyytää sinua tekemään niin.
- **TPM 2.0 ja IOMMU päällä?** Kytke UEFI-asetuksissasi päälle **TPM 2.0**, tietokoneesi turvapiiri (jota usein kutsutaan Intel PTT:ksi tai AMD fTPM:ksi), ja **IOMMU**, joka rajaa, mitä laitteet voivat tavoittaa muistissa (Intel VT-d tai AMD-Vi).
- **Voitko tyhjentää Secure Boot -avaimet?** UEFI-asetustesi on annettava sinun tehdä niin. Jotkin kannettavat, kuten monet Razer Bladet, eivät anna, eivätkä voi vielä käyttää Secure Bootia.
- **Vielä Limine ja MBR-levyllä?** Ennen kuin Omarchy voi vaihtaa systemd-bootiin Secure Bootia varten, EFI-järjestelmäosion sisältävän levyn on käytettävä GPT:tä. Vaihto pysähtyy ennen muutosten tekemistä, jos se löytää MBR:n (`dos`).
- **Mikä käynnistyslataaja?** Aja `omarchy boot backend`. Jos se sanoo `limine`, sinun on käytettävä valikkoa alla olevien vaiheiden sijaan, koska se siirtää ensin tietokoneesi systemd-bootiin, käynnistyslataajaan, jota Secure Boot tarvitsee. Se vaatii kaksi uudelleenkäynnistystä eikä sitä voi perua. Siirto poistaa vanhemmat tilannevedoksesi, ja Windows saattaa pudota käynnistysvalikosta, joten varmista, että tietokoneesi oma käynnistysvalikko voi käynnistää Windowsin ennen kuin aloitat.

### Ota Secure Boot käyttöön

1. Tarkista, onko tietokoneesi valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jos se ei tulosta mitään, olet valmis. Jos se ilmoittaa ongelmasta, korjaa se (katso [Vianmääritys](#troubleshooting)) ja aja tarkistus uudelleen.

2. Jos olet jo määrittänyt Omarchy Secure Bootin ja säilyttänyt sen avaimet, tai hallitset avaimiasi `sbctl`:llä, siirry vaiheeseen 3. Jos luotat muihin mukautettuihin Secure Boot -avaimiin, pysähdy tähän ja tarkista asia niiden avainten hallinnoijalta. Niiden tyhjentäminen voi estää toisen käyttöjärjestelmän käynnistymisen. Muussa tapauksessa käynnistä uudelleen UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup`, tyhjennä kaikki Secure Boot -avaimet alla olevan taulukon mukaisesti, ja tallenna ja poistu sitten.

3. Takaisin Omarchyssa rekisteröi Secure Boot -avaimet:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14:ssa käynnistä suoraan uudelleen UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** tilaan **Enabled** ennen Omarchyn käynnistämistä. Ensimmäisellä käynnistyksellä heti **Clear All Secure Boot Keys** -toiminnon jälkeen HP:n laiteohjelmisto voi pyyhkiä juuri rekisteröidyt avaimet kerran (myös UEFIin suoraan mentäessä); jos UEFI näyttää edelleen **Platform Key: Not Enrolled**, poistu tallentamatta, rekisteröi vielä kerran ja ota sitten **Secure Boot** käyttöön UEFI:ssa. Muilla malleilla käynnistä normaalisti uudelleen.

4. Useimmat tietokoneet kytkevät Secure Bootin päälle itsestään tämän jälkeen. Jos omasi ei tee niin, kytke se päälle UEFI-asetuksissasi. ASUS-levyillä aseta myös **OS Type** tilaan **Windows UEFI Mode**.

   MSI-levyillä, jos UEFI-asetuksissasi on **Secure Boot Preset** -vaihtoehto, varmista, että se on asetettu tilaan **Maximum Security**, vaikka Secure Boot olisi kytkeytynyt päälle automaattisesti. Tee tämä ennen BitLockerin jatkamista, jos keskeytit sen. **Hardware/OS Compatibility** -esiasetus voi sallia käynnistyskomponentteja, jotka epäonnistuvat allekirjoitustarkistuksissa.

5. Tarkista, että se toimii. Jokaisen rivin pitäisi sanoa `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jos keskeytit BitLockerin, käynnistä Windows ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Secure Boot -avainten tyhjentäminen

Valitse vaihtoehto, joka tyhjentää **kaikki** avaimet. Älä valitse **Restore Factory Keys**, **Reset All Keys** tai **Reset BIOS Defaults**. Valikoiden nimet vaihtelevat malleittain, joten tarkista tietokoneesi käyttöohje, jos et löydä sitä.

| Merkki | Mistä se löytyy |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ota **Custom Mode** käyttöön, sitten **Delete All Keys**. Jätä Custom Mode päälle. Malleissa, joissa on InsydeH2O _Security_ -valikko (kuten XPS 13 DX13260), aseta **Secure Boot** tilaan **Enabled**, **Select Secure Mode** tilaan **Audit Mode**, ota sitten kohdassa _Expert Key Management_ **Custom Mode** käyttöön ja aseta **Delete all Keys** tilaan **YES**; hyväksy uudelleenkäynnistyksessä näkyvä mahdollinen vahvistuskoodi. Katso [Vianmääritys](#troubleshooting). Jos näyttö pysyy mustana käynnistyksessä tämän jälkeen pöytäkoneella, jossa on näytönohjain, kytke näyttö sen sijaan emolevyyn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Joillakin malleilla **Reset to Setup Mode** ei tyhjennä niitä kaikkia. |
| **ASUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** tilaan **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: aseta **Secure Boot Mode** tilaan **Custom**, kytke **Provision Factory Default Keys** pois, sitten _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** tilaan **Custom**, sitten _Key Management > Reset to Setup Mode_. Vastaa ei, jos se tarjoaa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: aseta **Secure Boot Mode** tilaan **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (tai _Boot Options_ OmniBookissa): **Clear All Secure Boot Keys**, vahvista sitten uudelleenkäynnistyksen yhteydessä. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jätä **Enforce Secure Boot** päälle. |

### Windows ja BitLocker

BitLocker on Windowsin levyn salaus, ja se voi vaatia palautusavaintaan, kun käynnistysasetukset muuttuvat. Joten jos käytät myös Windowsia BitLockerin kanssa, keskeytä se, kun määrität Secure Bootia. (Keskeyttäminen riittää tässä. Omarchyn asentaminen Windowsin rinnalle on eri asia: sitä varten BitLocker on [kytkettävä kokonaan pois](04-dual-boot-install.md#bitlocker).)

Tallenna ensin 48-numeroinen palautusavaimesi jonnekin muualle kuin tähän tietokoneeseen. Avaa sitten, ennen kuin muutat mitään UEFI-asetuksia, terminaali järjestelmänvalvojana Windowsissa ja aja:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kun olet valmis kytkemään BitLockerin takaisin päälle, käynnistä Windows tietokoneesi omasta käynnistysvalikosta ja aja tämä järjestelmänvalvojan terminaalissa.

```powershell
manage-bde -protectors -enable C:
```

### Poista Secure Boot käytöstä

1. Jos käytät Windowsia BitLockerin kanssa, [keskeytä se](#windows-and-bitlocker) ensin.
2. Käynnistä uudelleen UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** tilaan **Disabled**.
3. Takaisin Omarchyssa aja:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jos keskeytit BitLockerin, käynnistä Windows ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Vianmääritys

| Ongelma | Korjaus |
|---|---|
| Tarkistus mainitsee DKMS-moduulit | DKMS-moduulit ovat ajureita, jotka tietokoneesi rakensi itse, eikä Secure Boot voi ladata niitä. Poista sen nimeämä `-dkms`-paketti ja sen jäännöskansio hakemistossa `/var/lib/dkms`, tai korvaa se Omarchyn allekirjoitetulla versiolla, kuten `linux-omarchy-nvidia-open` paketille `nvidia-open-dkms`. Xbox-ohjaimille aja `omarchy install gaming xbox-controllers`. Allekirjoitetut ajurit edellyttävät, että `linux-omarchy` on ainoa ytimenisi, eikä sitä pidätetä päivityksistä. |
| TPM 2.0 puuttuu | Kytke **TPM 2.0** (Intel PTT tai AMD fTPM) päälle UEFI-asetuksissasi. Jos PCR-pankkiasetus on olemassa, valitse **SHA-256**. |
| IOMMU ei ole saatavilla | Kytke **Intel VT-d** tai **AMD-Vi** päälle UEFI-asetuksissasi. |
| `iommu.passthrough=0 missing or overridden` | Aja `sudo omarchy boot rebuild` ja käynnistä uudelleen. |
| `immutable`-avainvirhe rekisteröinnin aikana | Laiteohjelmistosi on saattanut tyhjentää vain yhden avaimen. Jos määrität uusilla avaimilla, käytä vaihtoehtoa, joka tyhjentää **kaikki** Secure Boot -avaimet. |
| Määritys pyytää jatkuvasti sinua tyhjentämään avaimet, tai UEFI tarjoaa vain **Audit Mode** | Dell-laiteohjelmistoissa, joihin tämä vaikuttaa, tyhjennä kaikki Secure Boot -avaimet ja valitse **Audit Mode** UEFI:ssa. XPS 13 DX13260 InsydeH2O -laiteohjelmistossa (_Security_-välilehti) aseta **Secure Boot** tilaan **Enabled**, **Select Secure Mode** tilaan **Audit Mode**, aseta sitten kohdassa _Expert Key Management_ **Custom Mode** tilaan **Enabled** ja **Delete all Keys** tilaan **YES**, ja hyväksy uudelleenkäynnistyksessä näkyvä vahvistuskoodi. Secure Boot -valvonta pysyy pois, kun laiteohjelmisto on Audit Mode -tilassa. Käynnistä Omarchy ja avaa _Setup > Security > Secure Boot_. Valitse **Re-enroll Secure Boot keys**, jos sitä tarjotaan, vahvista sitten **Enable Secure Boot now?** ja noudata ohjatun toiminnon uudelleenkäynnistysohjeita. |
| `SecureBoot=0` uudelleenkäynnistyksen jälkeen | Kytke **Secure Boot** päälle UEFI-asetuksissasi. ASUS-levyillä aseta myös **OS Type** tilaan **Windows UEFI Mode**. |
| `extra signature` -virhe | Toinen työkalu, kuten `sbctl sign`, on allekirjoittanut Omarchyn käynnistystiedostot uudelleen. Aja `sudo omarchy boot secure status` ja käytä `sudo sbctl remove-file <path>` jokaiselle polulle, joka on lueteltu `sbctl tracking` -rivillä. Jos virhe nimeää ytimen, asenna se uudelleen komennolla `sudo pacman -S linux-omarchy`. Jos se nimeää lataajan, aja `sudo pacman -S systemd-boot-omarchy-signed`. Aja sitten `sudo omarchy boot rebuild`. Älä käytä `sbctl sign` Omarchyn tiedostoihin. |
| Tehdasasetusten palautus tai tilannevedoksen palautus kieltäytyy toimimasta | [Poista Secure Boot käytöstä](#turn-off-secure-boot) ensin. |
