# Tietoturva

Omarchy suhtautuu tietoturvaan äärimmäisen vakavasti. Tämä on tarkoitettu käyttöjärjestelmäksi, jolla voit tehdä _oikeaa työtä_ _oikeassa maailmassa_, jossa kannettavan menettäminen ei voi johtaa tietoturvahätätilanteeseen. Käyttövalmiina, ilman mitään säädettävää kohdallasi:

- **Nykyinen Omarchy ISO salaa järjestelmäsi ja tiedostosi.** Se käyttää LUKSia, Linuxin vakiomallista levyn salausta. Levysalasanasi suojaa tiedostosi, jos tietokoneesi katoaa tai varastetaan. Vanhemmat asennukset on saatettu asentaa ilman salausta.
- **Palomuuri on päällä.** Kaikki saapuva liikenne estetään lukuun ottamatta sitä vähää, mitä kotiverkko tarvitsee. Katso [palomuuri](#the-firewall).
- **Tietoturvakorjaukset saapuvat nopeasti.** Arch, jakelu jolle Omarchy on rakennettu, on rolling-jakelu, joten minkä tahansa haavoittuvuuden korjaus on saatavilla heti, kun se on paketoitu. Aja `omarchy update`, niin sinulla on se.
- **Ohjelmistosi tulee lyhyestä lähdeluettelosta.** Katso [mistä ohjelmistosi tulee](#where-your-software-comes-from).

Tämän luvun loppuosa käsittelee sitä, mitä voit muuttaa: salasanojasi, milloin kone kysyy niitä, miten kone luovutetaan eteenpäin ja Secure Bootia. Sormenjälki- ja FIDO2-kirjautumisesta katso [laitteistotodennus](38-hardware-authentication.md).

## Salasanojesi vaihtaminen

Salatussa asennuksessa on kaksi salasanaa: yksi avaa aseman lukituksen käynnistyksessä, toinen on kirjautumista ja `sudo`a varten. Asennus tekee niistä samat, ja Omarchy-valikon _Update > Password_ (`Super + Space`) vaihtaa molemmat yhdessä, joten ne pysyvät samoina. Se kysyy nykyistä asemasalasanaa, sitten uutta, vaihtaa aseman salasanan ja asettaa sitten kirjautumissalasanasi vastaamaan sitä.

- Koneessa, jossa ei ole aseman salausta, se vaihtaa vain kirjautumissalasanasi.
- Jos vaihto keskeytyy, aja _Update > Password_ uudelleen. Se kysyy salasanaa, joka avaa aseman lukituksen nyt, viimeistelee vaihdon ja asettaa kirjautumissalasanasi siihen.
- Vaihtaaksesi toisen salatun aseman salasanan aja `omarchy drive password` päätteessä.

## Salasanaton sudo

Joskus haluat `sudo`n lopettavan kysymisen, useimmiten silloin, kun tekoälyagentti tekee pitkän pätkän järjestelmätyötä puolestasi. _Setup > Security > Passwordless Sudo_ kytkee sen päälle, ja se pysyy päällä, myös uudelleenkäynnistysten yli, kunnes kytket sen pois. Punainen varoituskuvake istuu muiden ilmaisinten vieressä yläpalkissa koko ajan. Napsauta sitä tai aja komento uudelleen kytkeäksesi salasanattoman sudon pois. Päätteestä se on `omarchy security passwordless sudo`.

Jos komento ilmoittaa valtuutus- tai siivousvirheestä, ratkaise se ennen uutta yritystä: virhe ei tarkoita, että salasanaton sudo on pois päältä.

Katso tätä silmät auki: kun se on päällä, mikä tahansa käyttäjänäsi ajettava voi tehdä mitä tahansa pääkäyttäjänä kysymättä. Se on koko idea, ja se on myös koko riski.

## Salasanaton kirjautuminen

Jotkut koneet joutuvat käynnistymään ilman ketään paikalla kirjoittamassa levysalasanaa: etäkone, kotipalvelin tai kone, jonka olet luovuttanut agentille. _Setup > Security > Passwordless Login_ laittaa käynnistyskuvaan avaimen, joka avaa levyn lukituksen, joten kone käynnistyy suoraan työpöydällesi. Lepotilasta herääminenkin lakkaa kysymästä salasanaasi. Se pysyy päällä punaisen varoituskuvakkeen kanssa yläpalkissa, kunnes napsautat sitä kuvaketta tai ajat sen uudelleen kytkeäksesi sen pois, mikä poistaa avaimen levyltä.

Kun se on päällä, salaus ei enää suojaa konetta ketään sen vievää vastaan: avain kulkee sen mukana. Kytke se päälle vain niin pitkäksi aikaa kuin tarvitset sitä. (Tällaisten koneiden valvomatonta asennusta varten katso [valvomattomat asennukset](06-unattended-installs.md).)

## SSH-avaimet

Jokaisella tietokoneella, jossa on TPM, useimpiin kannettaviin vuodesta 2016 lähtien sisäänrakennettu turvasiru, voi olla oma SSH-avaimensa, sidottuna siihen siruun. Mitään salaista ei koskaan kopioida tietokoneidesi välillä, ja kannettavan menettäminen tarkoittaa yhden avaimen poistamista. Aja `omarchy security ssh key` nähdäksesi tämän tietokoneen julkisen avaimen. Ensimmäisellä kerralla se luo sellaisen.

Avain toimii ilman tunnuslausetta tai kehotetta, ja sen tiedosto on hyödytön millä tahansa muulla koneella, joten sitä ei voi kopioida pois ja käyttää muualla. Ohjelma, joka ajetaan sinuna tällä tietokoneella, voi silti käyttää sitä ajon aikana. TPM-avaimet ovat ECDSA, eivät Ed25519, minkä sekä GitHub että OpenSSH hyväksyvät.

Tietokone ilman TPM:ää, kuten Apple Silicon Mac, ei saa avainta Omarchylta. Tuo omasi tunnuslauseen kanssa.

Käyttääksesi avainta tietokoneidesi välillä kirjaudu sisään komennolla `gh auth login`, jotta Publish ja Revoke näkyvät SSH-valikossa.

1. Valitse _Setup > Security > SSH > Publish SSH Key to GitHub_ jokaisella tietokoneella tai aja `omarchy security ssh publish`. Se luo avaimen, jos sellaista ei vielä ole, kopioi sen ja avaa GitHubin sivun sen lisäämiseksi. Otsikoi se tietokoneen nimellä, jotta voit erottaa ne toisistaan. Se on myös se, millä `git push` toimii SSH:n kautta.
2. Valitse tietokoneella, johon haluat kirjautua, _Setup > Security > SSH > Allow SSH Logins_ ja valitse hakea avaimesi GitHubista.
3. Kun lisäät tai poistat tietokoneen käytöstä, valitse _Setup > Security > SSH > Sync SSH Keys from GitHub_ (tai aja `omarchy security ssh sync`) niillä, joihin kirjaudut. Se lisää sen jälkeen julkaistut avaimet ja poistaa GitHubista poistamasi. Käsin lisäämäsi avaimet jätetään rauhaan. Jokainen tili on kiinnitetty GitHub-tilinsä ID:hen, joten jos joku muu joskus ottaa käyttäjänimesi haltuunsa, sync kieltäytyy sen sijaan, että päästäisi heidän avaimensa sisään. Kun olet nimennyt oman tilisi uudelleen, synkronoi uusi nimi.

Poistaaksesi tietokoneen käytöstä tai katkaistaksesi kadottamasi yhteyden valitse _Setup > Security > SSH > Revoke SSH Key on GitHub_ (tai aja `omarchy security ssh revoke`). Se avaa GitHubin sivun avaimistasi ja näyttää tämän tietokoneen sormenjäljen, jotta voit poistaa oikean, ja synkronoi sitten vaiheen 3 mukaisesti. Jos poistat GitHub-tilisi viimeisen avaimen, sync kieltäytyy sen sijaan, että lukitsisi sinut ulos, joten poista sen `github:`-rivi tiedostosta `~/.ssh/authorized_keys` käsin.

Jos jokaisella jo synkronoidun tilin avaimella on paikallisia SSH-rajoituksia, sync tallentaa sen GitHub-tilin ID:n `# omarchy-ssh-sync`-kommenttiin tiedostossa `~/.ssh/authorized_keys`. Poista tuo kommentti lopettaaksesi synkronoinnin säilyttäen samalla rajoitetut avaimesi.

GitHub poistaa avaimet, joita ei ole käytetty sen kanssa vuoteen. Tietokone, joka kirjautuu vain muihin tietokoneisiisi, putoaa pois tuolla tavalla, ja seuraava sync poistaa sen pääsyn.

## SSH-agentti

TPM:llä varustetulla tietokoneella Omarchy ajaa SSH-agenttia käyttövalmiina: TPM-agenttia, joka pitää hallussaan tämän tietokoneen avainta. Muut avaimet, jotka lisäät komennolla `ssh-add`, menevät sen takana OpenSSH:n omaan agenttiin, joten yksi agentti palvelee molempia, ja kirjoitat avaimen tunnuslauseen kerran kirjautumista kohden.

Jos asensit vanhemman gcr-agentin aiemmin, Omarchy jätti sen rauhaan. Valitse _Setup > Security > SSH > Switch SSH to TPM_ siirtyäksesi, ja kirjaudu sitten ulos ja takaisin sisään. Se luo tämän tietokoneen avaimen, ja jos `~/.ssh/config` lähettää ssh:n gcr:lle, se osoittaa tuon rivin TPM-agenttiin ja säilyttää vanhan tiedoston nimellä `~/.ssh/config.bak`. Aja `ssh-add path/to/private-key` jokaisen kirjautumisen jälkeen avataksesi avaimen, jonka gcr avasi aiemmin avaimenperästäsi.

Jos käytät 1Passwordia SSH:hon, sen `IdentityAgent`-rivi tiedostossa `~/.ssh/config` lähettää ssh:n tämän tietokoneen avaimen ohi, ja `omarchy security ssh key` sanoo niin. Poista tuo rivi käyttääksesi TPM-avainta, tai pidä molemmat: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` näyttää, miten TPM-agentti saa yhteyden myös 1Passwordin avaimiin.

## Palomuuri

Palomuuri on oletuksena päällä ja estää kaiken saapuvan liikenteen muutamin poikkeuksin:

| Sallittu sisään | Miksi |
| --- | --- |
| Portti 53317 | [LocalSend](https://localsend.org/) tiedostojen jakaminen |
| Multicast DNS (portti 5353) | Antaa tulostimien ja muiden verkkosi laitteiden löytää toisensa. Se myös ilmoittaa tietokoneesi nimen siellä. |
| Ping, DHCP ja UPnP-löytäminen | UFW:n vakiosallinnat, mukaan lukien osoitteen saaminen reitittimeltäsi |
| DNS-kyselyt Docker-säiliöistä | Hyväksytään vain Docker-sillan osoitteessa (172.17.0.1), tietokoneen omassa nimipalvelussa, Dockerin säiliöilleen antamilta yksityisiltä osoitealueilta |

Kaksi muuta asiaa on lukittu, joiden saattaisit odottaa olevan auki:

- **SSH on pois päältä**, kunnes kytket sen päälle kohdasta _Setup > Security > SSH > Allow SSH Logins_, joka valtuuttaa SSH-avaimesi, kytkee salasanakirjautumiset pois ja vasta sitten avaa portin 22 (nopeusrajoitettuna raa'an voiman hyökkäyksiä vastaan). _Stop SSH Logins_ samassa valikossa kytkee sen taas pois.
- **Docker ei voi vahingossa avata portteja maailmalle.** Omarchy käyttää [ufw-docker](https://github.com/chaifeng/ufw-docker) -asetusta estääkseen säiliöidesi altistumisen.

## Mistä ohjelmistosi tulee

Oletuksena Omarchy luottaa vain Archin omien core/extra/multilib-tietovarastojen paketteihin (ARM-koneilla Arch Linux ARM:n) ja omaan Omarchy Package Repositoryynsä. Voit asentaa ohjelmistoja AUR:sta, mutta perusasennus ei tee sitä. Vain muutama valinnainen asennus, kuten kolmannen osapuolen selaimet, hakee AUR:sta.

Omarchyn jakeluinfrastruktuuri (ISO:t, Omarchy-paketit, Arch-peili) isännöidään Cloudflaren CDN:ssä sen DDoS-suojauksen takana, mikä pitää sen saatavilla. Kaikki on allekirjoitettu, katso [allekirjoitusavaimet](#signing-keys).

## Jo käyttämäsi koneen luovuttaminen eteenpäin

Jos luovutat koneesi jollekulle muulle, sinun ei tarvitse asentaa sitä uudelleen. Aja Omarchy-valikossa _Remove > Factory Reset_, kirjoita `reset` vahvistaaksesi, syötä aseman salausalasana, jos kysytään, ja käynnistä uudelleen.

Se pyyhkii jokaisen käyttäjätilin ja kaiken hakemistossa `/home`, heittää pois kaikki asennuksen jälkeen tekemäsi paketit ja järjestelmämuutokset ja tyhjentää koneen identiteetin: verkkoyhteydet, isäntäavaimet ja kaiken. Takaisin käynnistyy ensimmäisen käynnistyksen asennusvelho, valmiina uuden omistajansa syöttämään oman nimensä ja salasanan, joka myös avaa aseman lukituksen, jos se on salattu.

Kolme asiaa, jotka on hyvä tietää ensin:

- Se toimii palauttamalla asennusohjelman ottaman perus-[tilannekuvan](48-system-snapshots.md), joten se on saatavilla vain Omarchy ISO:sta asennetuilla koneilla.
- Tehdasasetusten palautus ei ole turvallinen tyhjennys. Salaamattomalla asemalla se poistaa tiedostosi, ja salatulla se vaihtaa salasanan salaamatta uudelleen sitä, mikä siellä oli. Jos tiedot olivat arkaluonteisia, käytä aseman valmistajan turvallista tyhjennysmenettelyä ennen uudelleenasennusta ja koneen luovuttamista.
- Jos kytkit Secure Bootin päälle, [kytke se pois](#turn-off-secure-boot) ennen palautusta. Kone, joka siirrettiin systemd-bootiin Secure Bootia varten, palaa alkuperäiseen käynnistyslataajaansa, joten sen seuraava omistaja asentaa Secure Bootin alusta.

## Allekirjoitusavaimet

Jokainen Omarchy ISO ja paketti on allekirjoitettu, joten voit tarkistaa, että lataamasi on se, minkä Omarchy julkaisi. Julkinen avain kaikille ISO-allekirjoituksille ja Omarchy-repon paketeille on `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([tarkista osoitteessa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Paketti `omarchy/omarchy-keyring` sisältää sen myös, ja sen kautta mahdollinen tuleva avaimen vaihto saavuttaa koneesi.

Löydät minkä tahansa ISO-julkaisun allekirjoituksen lisäämällä sen URL-osoitteeseen `.sig`, kuten `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` tai `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Kiina-version ISO:t alkavat sen sijaan `omarchy-cn`:llä, kuten `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot saa tietokoneesi tarkistamaan, että käynnistyslataaja (pieni ohjelma, joka käynnistää Omarchyn) ja ydin on allekirjoitettu ennen niiden käynnistämistä, joten mikään peukaloitu ei voi latautua käynnistyksessä. Et tarvitse sitä jokapäiväiseen käyttöön, mutta jotkut pelit tarvitsevat, kuten [Fortnite](23-gaming.md#fortnite).

Se toimii useimmilla Intel- ja AMD-PC:illä ja UEFI ARM64 -koneilla, joissa on TPM 2.0, ARM SMMU ja allekirjoitettu ARM64-ydin (`linux-omarchy-efi-signed`, kuten tuetut Snapdragon-kannettavat). Se ei ole saatavilla Maceilla, Raspberry Pi:llä, Steam Deckillä, HP ZBook Ultra G3a 16:lla tai ARM-koneilla, joissa ei ole TPM 2.0:aa tai UEFI Secure Boot -avainten hallintaa. ZBook tarvitsee univiritelmän, joka on ristiriidassa Secure Bootin kanssa.

Helpoin tapa asentaa se on Omarchy-valikon _Setup > Security > Secure Boot_ (`Super + Space`), joka opastaa sinut asennuksen läpi ja avautuu uudelleen jokaisen uudelleenkäynnistyksen jälkeen. Jos tuota valikkokohtaa ei ole, Secure Boot ei ole saatavilla tässä asennuksessa. Alla olevat vaiheet ovat sama asia käsin tehtynä. MSI-emolevyillä tarkista myös laiteohjelmiston esiasetus vaiheessa 4 kohdassa [Secure Bootin kytkeminen päälle](#turn-on-secure-boot).

Useat vaiheet tapahtuvat UEFI-asetuksissasi, laiteohjelmiston asetusnäytössä, jota ennen kutsuttiin BIOSiksi. `systemctl reboot --firmware-setup` käynnistää uudelleen suoraan siihen.

### Ennen aloittamista

Tiedä, mistä luovut:

- Horrostila ei toimi, kun Secure Boot on päällä.
- Joitakin vanhempia tilannekuvia ei voi palauttaa.

Tarkista sitten jokainen näistä:

- **Windows BitLockerilla?** [Keskeytä BitLocker](#windows-and-bitlocker) ennen minkään muuttamista UEFI-asetuksissasi.
- **Ajan tasalla?** Aja `omarchy update` ja käynnistä uudelleen, jos se pyytää sinua.
- **TPM 2.0 ja IOMMU päällä?** Kytke UEFI-asetuksissasi päälle **TPM 2.0**, tietokoneesi turvasiru (usein nimeltään Intel PTT tai AMD fTPM), ja **IOMMU**, joka rajaa, mitä laitteet voivat tavoittaa muistissa (Intel VT-d tai AMD-Vi).
- **Voitko tyhjentää Secure Boot -avaimet?** UEFI-asetustesi on annettava sinun tehdä se. Jotkut kannettavat, kuten monet Razer Bladet, eivät anna, eivätkä voi vielä käyttää Secure Bootia.
- **Vielä Liminessä MBR-levyllä?** Ennen kuin Omarchy voi vaihtaa systemd-bootiin Secure Bootia varten, EFI-järjestelmäosion sisältävän levyn on käytettävä GPT:tä. Vaihto pysähtyy ennen muutosten tekemistä, jos se löytää MBR:n (`dos`).
- **Mikä käynnistyslataaja?** Aja `omarchy boot backend`. Jos se sanoo `limine`, sinun on käytettävä valikkoa alla olevien vaiheiden sijaan, koska se siirtää tietokoneesi ensin systemd-bootiin, käynnistyslataajaan, jota Secure Boot tarvitsee. Se vaatii kaksi uudelleenkäynnistystä eikä sitä voi perua. Siirto poistaa vanhemmat tilannekuvasi, ja Windows saattaa pudota käynnistysvalikosta, joten varmista, että tietokoneesi oma käynnistysvalikko voi käynnistää Windowsin ennen aloittamista.

### Secure Bootin kytkeminen päälle

1. Tarkista, onko tietokoneesi valmis.

   ```bash
   sudo omarchy boot secure --check
   ```

   Jos se ei tulosta mitään, olet valmis. Jos se ilmoittaa ongelmasta, korjaa se (katso [Vianmääritys](#troubleshooting)) ja aja tarkistus uudelleen.

2. Jos olet jo asentanut Omarchy Secure Bootin ja säilyttänyt sen avaimet tai hallitset avaimiasi `sbctl`:llä, ohita vaiheeseen 3. Jos luotat muihin mukautettuihin Secure Boot -avaimiin, pysähdy tähän ja tarkista asia avaimia hallitsevalta. Niiden tyhjentäminen voi estää toista käyttöjärjestelmää käynnistymästä. Muussa tapauksessa käynnistä uudelleen UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup`, tyhjennä kaikki Secure Boot -avaimet alla olevan taulukon mukaisesti, tallenna ja poistu.

3. Takaisin Omarchyssa rekisteröi Secure Boot -avaimet:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14:llä käynnistä uudelleen suoraan UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** tilaan **Enabled** ennen Omarchyn käynnistämistä. Ensimmäisellä käynnistyksellä heti **Clear All Secure Boot Keys** -toiminnon jälkeen HP:n laiteohjelmisto voi pyyhkiä juuri rekisteröidyt avaimet kerran (myös suoraan UEFIin siirryttäessä); jos UEFI näyttää edelleen **Platform Key: Not Enrolled**, poistu tallentamatta, rekisteröi kerran uudelleen ja ota sitten **Secure Boot** käyttöön UEFIssa. Muilla malleilla käynnistä uudelleen normaalisti.

4. Useimmat tietokoneet kytkevät Secure Bootin päälle itse tämän jälkeen. Jos omasi ei tee sitä, kytke se päälle UEFI-asetuksissasi. ASUS-emolevyillä aseta myös **OS Type** tilaan **Windows UEFI Mode**.

   MSI-emolevyillä, jos UEFI-asetuksissasi on **Secure Boot Preset** -vaihtoehto, varmista, että se on asetettu tilaan **Maximum Security**, vaikka Secure Boot olisi kytkeytynyt päälle automaattisesti. Tee tämä ennen BitLockerin jatkamista, jos keskeytit sen. **Hardware/OS Compatibility** -esiasetus voi sallia käynnistyskomponentteja, jotka eivät läpäise allekirjoitustarkistuksia.

5. Tarkista, että se toimii. Jokaisen rivin pitäisi sanoa `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Jos keskeytit BitLockerin, käynnistä Windows ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Secure Boot -avainten tyhjentäminen

Valitse vaihtoehto, joka tyhjentää **kaikki** avaimet. Älä valitse **Restore Factory Keys**, **Reset All Keys** tai **Reset BIOS Defaults**. Valikoiden nimet vaihtelevat mallien välillä, joten tarkista tietokoneesi käyttöopas, jos et löydä sitä.

| Merkki | Mistä se löytyy |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ota käyttöön **Custom Mode**, sitten **Delete All Keys**. Jätä Custom Mode päälle. Malleissa, joissa on InsydeH2O _Security_ -valikko (kuten XPS 13 DX13260), aseta **Secure Boot** tilaan **Enabled**, **Select Secure Mode** tilaan **Audit Mode**, ota sitten kohdassa _Expert Key Management_ käyttöön **Custom Mode** ja aseta **Delete all Keys** tilaan **YES**; hyväksy mahdollinen uudelleenkäynnistyksessä näytettävä vahvistuskoodi. Katso [Vianmääritys](#troubleshooting). Jos näyttö jää sen jälkeen käynnistyksessä mustaksi pöytäkoneella, jossa on näytönohjain, kytke näyttö sen sijaan emolevyyn. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Joissakin malleissa **Reset to Setup Mode** ei tyhjennä niitä kaikkia. |
| **ASUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** tilaan **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: aseta **Secure Boot Mode** tilaan **Custom**, kytke pois **Provision Factory Default Keys**, sitten _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: aseta **Secure Boot Mode** tilaan **Custom**, sitten _Key Management > Reset to Setup Mode_. Vastaa ei, jos se tarjoaa **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: aseta **Secure Boot Mode** tilaan **Custom**, sitten _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (tai _Boot Options_ OmniBookissa): **Clear All Secure Boot Keys**, vahvista sitten uudelleenkäynnistyksen yhteydessä. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Jätä **Enforce Secure Boot** päälle. |

### Windows ja BitLocker

BitLocker on Windowsin levyn salaus, ja se voi vaatia palautusavaintaan, kun käynnistysasetukset muuttuvat. Joten jos käytät myös Windowsia BitLockerilla, keskeytä se Secure Bootin asentamisen ajaksi. (Keskeyttäminen riittää tässä. Omarchyn asentaminen Windowsin rinnalle on eri asia: sitä varten BitLocker on [kytkettävä kokonaan pois](04-dual-boot-install.md#bitlocker).)

Tallenna ensin 48-numeroinen palautusavaimesi jonnekin muualle kuin tähän tietokoneeseen. Ennen minkään UEFI-asetusten muuttamista avaa sitten pääte järjestelmänvalvojana Windowsissa ja aja:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kun olet valmis kytkemään BitLockerin takaisin päälle, käynnistä Windows tietokoneesi omasta käynnistysvalikosta ja aja tämä järjestelmänvalvojan päätteessä.

```powershell
manage-bde -protectors -enable C:
```

### Secure Bootin kytkeminen pois

1. Jos käytät Windowsia BitLockerilla, [keskeytä se](#windows-and-bitlocker) ensin.
2. Käynnistä uudelleen UEFI-asetuksiin komennolla `systemctl reboot --firmware-setup` ja aseta **Secure Boot** tilaan **Disabled**.
3. Takaisin Omarchyssa aja:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Jos keskeytit BitLockerin, käynnistä Windows ja [kytke se takaisin päälle](#windows-and-bitlocker).

### Vianmääritys

| Ongelma | Korjaus |
|---|---|
| Tarkistus mainitsee DKMS-moduulit | DKMS-moduulit ovat ajureita, jotka tietokoneesi rakensi itse, eikä Secure Boot voi ladata niitä. Poista sen nimeämä `-dkms`-paketti ja sen jäljelle jäänyt kansio hakemistossa `/var/lib/dkms` tai korvaa se Omarchyn allekirjoitetulla versiolla, kuten `linux-omarchy-nvidia-open` paketille `nvidia-open-dkms`. Xbox-ohjaimia varten aja `omarchy install gaming xbox-controllers`. Allekirjoitetut ajurit tarvitsevat `linux-omarchy`n ainoaksi ytimeksesi, eikä sitä pidätetä päivityksistä. |
| TPM 2.0 puuttuu | Kytke **TPM 2.0** (Intel PTT tai AMD fTPM) päälle UEFI-asetuksissasi. Jos PCR-pankkiasetus on olemassa, valitse **SHA-256**. |
| IOMMU ei ole saatavilla | Kytke **Intel VT-d** tai **AMD-Vi** päälle UEFI-asetuksissasi. |
| `iommu.passthrough=0 missing or overridden` | Aja `sudo omarchy boot rebuild` ja käynnistä uudelleen. |
| `immutable`-avainvirhe rekisteröinnin aikana | Laiteohjelmistosi on saattanut tyhjentää vain yhden avaimen. Jos asennat uusilla avaimilla, käytä vaihtoehtoa, joka tyhjentää **kaikki** Secure Boot -avaimet. |
| Asennus pyytää jatkuvasti tyhjentämään avaimet, tai UEFI tarjoaa vain **Audit Mode** -tilan | Kyseessä olevassa Dell-laiteohjelmistossa tyhjennä kaikki Secure Boot -avaimet ja valitse UEFIssa **Audit Mode**. XPS 13 DX13260 InsydeH2O -laiteohjelmistossa (_Security_-välilehti) aseta **Secure Boot** tilaan **Enabled**, **Select Secure Mode** tilaan **Audit Mode**, aseta sitten kohdassa _Expert Key Management_ **Custom Mode** tilaan **Enabled** ja **Delete all Keys** tilaan **YES** ja hyväksy uudelleenkäynnistyksessä näytettävä vahvistuskoodi. Secure Bootin pakottaminen pysyy pois päältä, kun laiteohjelmisto on Audit Mode -tilassa. Käynnistä Omarchy ja avaa _Setup > Security > Secure Boot_. Valitse **Re-enroll Secure Boot keys**, jos sitä tarjotaan, vahvista sitten **Enable Secure Boot now?** ja noudata velhon uudelleenkäynnistysohjeita. |
| `SecureBoot=0` uudelleenkäynnistyksen jälkeen | Kytke **Secure Boot** päälle UEFI-asetuksissasi. ASUS-emolevyillä aseta myös **OS Type** tilaan **Windows UEFI Mode**. |
| `extra signature` -virhe | Toinen työkalu, kuten `sbctl sign`, on allekirjoittanut Omarchyn käynnistystiedostot uudelleen. Aja `sudo omarchy boot secure status` ja käytä `sudo sbctl remove-file <path>` jokaiselle `sbctl tracking` -rivillä luetellulle polulle. Jos virhe nimeää ytimen, asenna se uudelleen komennolla `sudo pacman -S linux-omarchy`. Jos se nimeää lataajan, aja `sudo pacman -S systemd-boot-omarchy-signed`. Aja sitten `sudo omarchy boot rebuild`. Älä käytä `sbctl sign` -komentoa Omarchyn tiedostoihin. |
| Tehdasasetusten palautus tai tilannekuvan palautus kieltäytyy ajamasta | [Kytke Secure Boot pois](#turn-off-secure-boot) ensin. |
