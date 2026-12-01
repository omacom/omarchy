# Aloittaminen

Omarchy asennetaan ISO-tiedoston avulla. Voit valita koko levyn asennuksen, joka ottaa haltuunsa koko levyn, tai vapaan tilan asennuksen, joka sijoittaa Omarchyn levyn varaamattomaan tilaan — näin kaksoiskäynnistät sen Windowsin tai muun käyttöjärjestelmän rinnalla (katso [kaksoiskäynnistysasennus](50-dual-boot-install.md) — huomaa, että sinun on ensin poistettava BitLocker käytöstä Windowsissa). Kummassakin tapauksessa asennus käyttää oletuksena täyttä salausta, ja koko levyn vaihtoehto pyyhkii valitun levyn, joten muista ottaa varmuuskopio ennen kuin käytät jo käytössä olevaa levyä!

Apple Silicon Macilla asennat sen sen sijaan macOS:stä, ilman ISO-tiedostoa tai USB-tikkua. Katso [Omarchy Apple Siliconille](44-mac-support.md#omarchy-for-apple-silicon).

[Lataa Omarchy ISO](https://omarchy.org/) ensin, laita se USB-tikulle (käytä [Rufus](https://rufus.ie/) Windowsissa, [balenaEtcher](https://etcher.balena.io/) Macilla tai [caligula](https://github.com/ifd3f/caligula) Linuxissa) ja käynnistä tikulta.

_Sinun on poistettava Secure Boot ja/tai TPM käytöstä BIOSissa. Sinun on poistettava ne käytöstä voidaksesi asentaa Omarchyn. Ne ovat Microsoftin suojausjärjestelmiä, jotka on tarkoitettu Windowsille ja Microsoftiin sidoksissa oleville Linux-jakeluille._

Vastaa sitten määrityskysymyksiin ja vahvista ne näin:

 ![install-config](images/install-config.webp)

Valitse sitten levy asennustasi varten ja nojaa taaksepäin katselemaan asennusnäytöstä. Se voi valmistua alle minuutissa nopeimmilla nykyaikaisilla koneilla, mutta sen ei pitäisi kestää yli 5 minuuttia edes vanhemmalla tietokoneella.

 ![install-done](images/install-done.webp)

Nyt olet valmis Omarchyyn!

### Käytä langallista tai 2.4ghz-näppäimistöä!

Koko levyn salaus ei anna sinun syöttää salasanaa Bluetooth-näppäimistöltä käynnistyksen yhteydessä. Aivan kuten et voi käyttää Bluetooth-näppäimistöä BIOSiin pääsemiseen PC:llä. Tarvitset näppäimistön, joka käyttää joko 2.4ghz-donglea tai kaapelia (mikä on muutenkin paljon mukavampaa viiveen kannalta!). Rakastan itse [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) -näppäimistöä!

### Asennus toiselle omistajalle

Jos valmistelet konetta jollekin muulle — perheenjäsenelle, uudelle työntekijälle, ostajalle — sinun ei pitäisi vastata henkilökohtaisiin kysymyksiin heidän puolestaan. Paina `Ctrl + C` asennusohjelman aivan ensimmäisessä näytössä (näppäimistön valinnassa), niin Omarchy tarjoaa sen sijaan koneen valmistelua toiselle omistajalle. Järjestelmä asentuu heti, mutta koko henkilökohtainen määritys — näppäimistöasettelu, käyttäjänimi, salasana — lykkääntyy, kunnes kone käynnistyy ensimmäisen kerran. Levy on edelleen salattu, ja salasanasta, jonka uusi omistaja valitsee sillä ensimmäisellä käynnistyksellä, tulee myös salaussalasana. (Jo käyttämäsi kone voidaan myös luovuttaa ilman uudelleenasennusta — katso [tietokoneen nollaaminen](48-security.md).)

### Valvomattomat asennukset

ISO voi myös asentua täysin omillaan — ilman näppäimistöä, ilman ohjattua toimintoa — kun sen määritys annetaan sille toisella levyllä. Näin Omarchyä käsitellään VM-koneiden ja koneryhmien peruslevykuvana. Katso [valvomattomat asennukset](51-unattended-installs.md).

### Salaus

Omarchy asennetaan aina salauksella. Se on turvallinen, vastuullinen valinta mille tahansa tietokoneelle, joka voi mahdollisesti kadota tai tulla varastetuksi. Et halua kenenkään, jolla on pääsy laitteistoosi, voivan saada tietojasi haltuunsa!

Koneelle, jonka on käynnistyttävä ilman, että kukaan on paikalla kirjoittamassa levysalasanaa, kuten etäkoneelle tai koneelle, jonka olet luovuttanut agentille, ota sen sijaan käyttöön [Salasanaton kirjautuminen](48-security.md#passwordless-login).

### Kieli

Omarchy puhuu 50 kieltä — samaa valikoimaa kuin omarchy.org — ja englanti on oletus. Vaihtaaksesi sen avaa Omarchy-valikko ja siirry kohtaan _Setup > Region > Language_ tai suorita terminaalissa `omarchy language <code>` (`omarchy language list` näyttää koodit). Valikko, työpöytä ja Omarchyn omat ilmoitukset vaihtavat kielen heti, ja jokainen sen jälkeen avaamasi sovellus seuraa mukana. Jo auki olleet sovellukset vaihtavat, kun käynnistät ne uudelleen.

Jos haluat pitää kielen mutta kirjoittaa päivämäärät, kellonajat, luvut, rahat, mittayksiköt ja paperikoot toisen alueen tavalla (esimerkiksi englanti eurooppalaisilla päivämäärillä ja 24 tunnin kellolla), valitse alue kohdasta _Setup > Region > Formats_, jossa jokainen vaihtoehto näyttää esimerkin, tai suorita `omarchy region formats <code>` (`omarchy region formats list` näyttää koodit). _Same as language_ palauttaa kielen omat muotoilut. Kielenvaihdon tavoin se ulottuu sovelluksiin, jotka avaat sen jälkeen.

Omarchystä on kaksi painosta. Kiina-painoksessa on Omarchyn China-peilipalvelimet ja sovellukset, jotka toimivat mainland Chinassa estettyjen sovellusten sijaan, niiden pikanäppäimineen; globaali painos on kaikki muu. Asennusohjelma valitsee Kiina-painoksen mainland China -aikavyöhykkeen perusteella. Vaihtaaksesi sen valitse _China_ tai _Global_ kohdasta _Setup > Region > Edition_ tai suorita `omarchy region set cn` tai `omarchy region set global`. Se lisää painoksen sovellukset ja pikanäppäimet ja päivittää järjestelmän sen peilipalvelimista heti; kehittäjätyökalut, kuten npm, pip ja Go, seuraavat seuraavan uudelleenkäynnistyksesi jälkeen.

### Apua, jos jäät jumiin

Jos jäät jumiin, löydät yleensä jonkun halukkaan auttamaan _#omarchy-help_-kanavalta [yhteisön Discordista](https://omarchy.org/discord).
