# Aloittaminen

Omarchy asennetaan ISO:n avulla. Voit valita koko levyn asennuksen, joka ottaa haltuunsa koko levyn, tai vapaan tilan asennuksen, joka sijoittaa Omarchyn levyn varaamattomaan tilaan — näin teet kaksoiskäynnistyksen Windowsin tai toisen käyttöjärjestelmän rinnalla (katso [kaksoiskäynnistysasennus](50-dual-boot-install.md) — huomaa, että sinun on ensin poistettava BitLocker käytöstä Windowsissa). Kummassakin tapauksessa asennus käyttää oletuksena täyttä salausta, ja koko levyn vaihtoehto tyhjentää valitun levyn, joten muista ottaa varmuuskopio ennen olemassa olevan levyn käyttämistä!

Apple Silicon Macilla asennat sen sen sijaan macOS:stä, ilman ISO:a tai USB-tikkua. Katso [Omarchy Apple Siliconille](44-mac-support.md#omarchy-for-apple-silicon).

[Lataa Omarchy ISO](https://omarchy.org/) ensin, laita se USB-tikulle (käytä Windowsissa [Rufus](https://rufus.ie/), Macilla [balenaEtcher](https://etcher.balena.io/) tai Linuxissa [caligula](https://github.com/ifd3f/caligula)) ja käynnistä tikulta.

_Sinun on poistettava Secure Boot ja/tai TPM käytöstä BIOSissa. Sinun on poistettava ne käytöstä, jotta voit asentaa Omarchyn. Ne ovat Microsoftin suojausjärjestelmiä, jotka on tarkoitettu Windowsille ja Microsoftiin kytköksissä oleville Linux-jakeluille._

Vastaa sitten määrityskysymyksiin ja vahvista ne näin:

 ![install-config](images/install-config.webp)

Valitse sitten levy asennustasi varten ja istu alas seuraamaan asennusnäytöstä. Se voi valmistua alle minuutissa nopeimmilla nykyaikaisilla koneilla, mutta sen ei pitäisi kestää yli 5 minuuttia edes vanhemmalla tietokoneella.

 ![install-done](images/install-done.webp)

Nyt olet valmis Omarchyyn!

### Käytä langallista tai 2.4ghz-näppäimistöä!

Koko levyn salaus ei salli salasanan syöttämistä Bluetooth-näppäimistöltä käynnistyksen yhteydessä. Aivan kuten et voi käyttää Bluetooth-näppäimistöä PC:n BIOSiin siirtymiseen. Tarvitset näppäimistön, joka käyttää joko 2.4ghz-sovitinta tai kaapelia (joka on muutenkin paljon mukavampi viiveen kannalta!). Itse rakastan [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Asentaminen toiselle omistajalle

Jos valmistelet konetta jollekin toiselle — perheenjäsenelle, uudelle työntekijälle, ostajalle — sinun ei pitäisi vastata henkilökohtaisiin kysymyksiin heidän puolestaan. Paina `Ctrl + C` asennusohjelman aivan ensimmäisellä näytöllä (näppäimistön valinta), niin Omarchy tarjoaa mahdollisuuden valmistella kone sen sijaan toiselle omistajalle. Järjestelmä asentuu heti, mutta kaikki henkilökohtainen määritys — näppäimistöasettelu, käyttäjänimi, salasana — lykkääntyy siihen, kun kone käynnistyy ensimmäisen kerran. Levy salataan silti oletuksena, ja salasanasta, jonka uusi omistaja valitsee ensimmäisellä käynnistyskerralla, tulee myös salaussalasana. (Jo käyttämäsi kone voidaan luovuttaa myös ilman uudelleenasennusta — katso [tietokoneen nollaaminen](48-security.md).)

### Valvomattomat asennukset

ISO voi asentua myös täysin itsenäisesti — ilman näppäimistöä, ilman ohjattua toimintoa — kun sen määritys annetaan sille toisella levyllä. Näin Omarchya kannattaa käsitellä VM:ien ja konelaivueiden peruslevykuvana. Katso [valvomattomat asennukset](51-unattended-installs.md).

### Salaus

Omarchy asennetaan aina salauksen kanssa. Se on turvallinen ja vastuullinen valinta jokaiselle tietokoneelle, joka voi mahdollisesti kadota tai tulla varastetuksi. Et halua kenenkään, joka pääsee käsiksi laitteistoosi, pääsevän käsiksi tietoihisi!

Koneelle, jonka on käynnistyttävä ilman, että kukaan on paikalla kirjoittamassa levysalasanaa, kuten etäkoneelle tai koneelle, jonka olet luovuttanut agentille, ota sen sijaan käyttöön [Salasanaton kirjautuminen](48-security.md#passwordless-login).

### Kieli

Omarchy puhuu 50 kieltä — samaa valikoimaa kuin omarchy.org — ja englanti on oletus. Vaihtaaksesi avaa Omarchy-valikko ja siirry kohtaan _Asetukset > Alue > Kieli_ tai aja terminaalissa `omarchy language <code>` (`omarchy language list` näyttää koodit). Valikko, työpöytä ja Omarchyn omat ilmoitukset vaihtavat kielen heti, ja jokainen sen jälkeen avaamasi sovellus seuraa myös. Jo auki olleet sovellukset vaihtavat, kun käynnistät ne uudelleen.

Pitääksesi kielen mutta kirjoittaaksesi päivämäärät, ajat, numerot, rahan, yksiköt ja paperikoot niin kuin toisella alueella tehdään (esimerkiksi englanti eurooppalaisilla päivämäärillä ja 24 tunnin kellolla), valitse alue kohdasta _Asetukset > Alue > Muotoilut_, jossa jokaisen valinnan kohdalla näkyy esimerkki, tai aja `omarchy region formats <code>` (`omarchy region formats list` näyttää koodit). _Sama kuin kieli_ palaa takaisin kielen omiin muotoihin. Kielenvaihdon tavoin se koskee sovelluksia, jotka avaat sen jälkeen.

### Apua, jos jäät jumiin

Jos jäät jumiin, löydät yleensä jonkun, joka on valmis auttamaan, _#omarchy-help_-kanavalta [yhteisön Discordissa](https://omarchy.org/discord).
