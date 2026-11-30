# Aloittaminen

Omarchy asennetaan ISO-tiedoston avulla. Voit valita koko levyn asennuksen, joka ottaa koko aseman haltuunsa, tai vapaan tilan asennuksen, joka sijoittaa Omarchyn aseman varaamattomaan tilaan — näin teet dual boot -asennuksen Windowsin tai toisen käyttöjärjestelmän rinnalle (katso [dual-boot-asennus](50-dual-boot-install.md) — huomaa, että sinun täytyy ensin poistaa BitLocker käytöstä Windowsissa). Joka tapauksessa asennus käyttää oletuksena täyttä salausta, ja koko levyn vaihtoehto pyyhkii valitun aseman, joten varmista, että otat varmuuskopion ennen olemassa olevan aseman käyttöä!

Apple Silicon Macilla asennat sen sijaan macOS:stä, ilman ISO-tiedostoa tai USB-tikkua. Katso [Omarchy Apple Siliconille](44-mac-support.md#omarchy-for-apple-silicon).

[Lataa Omarchy ISO](https://omarchy.org/) ensin, laita se USB-tikulle (käytä Windowsissa [Rufus](https://rufus.ie/), Macilla [balenaEtcher](https://etcher.balena.io/) tai Linuxissa [caligula](https://github.com/ifd3f/caligula)) ja käynnistä tikulta.

_Sinun täytyy poistaa Secure Boot ja/tai TPM käytöstä BIOSissa. Sinun täytyy poistaa ne käytöstä, jotta voit asentaa Omarchyn. Ne ovat Microsoftin tietoturvamenetelmiä, jotka on tarkoitettu Windowsille ja Microsoftiin liittyville Linux-jakeluille._

Vastaa sitten määrityskysymyksiin ja vahvista ne näin:

 ![install-config](images/install-config.webp)

Valitse sitten asema asennusta varten, istu alas ja katso asennusesityksen etenemistä. Se voi valmistua alle minuutissa nopeimmilla nykyaikaisilla koneilla, mutta sen ei pitäisi kestää yli 5 minuuttia edes vanhemmalla tietokoneella.

 ![install-done](images/install-done.webp)

Nyt olet valmis Omarchyyn!

### Käytä langallista tai 2.4ghz-näppäimistöä!

Koko levyn salaus ei salli salasanan syöttämistä Bluetooth-näppäimistöltä käynnistyksen yhteydessä. Aivan kuten et voi käyttää Bluetooth-näppäimistöä BIOSiin siirtymiseen PC:llä. Tarvitset näppäimistön, joka käyttää joko 2.4ghz-donglea tai kaapelia (mikä on muutenkin paljon mukavampaa viiveen kannalta!). Itse rakastan [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) -näppäimistöä!

### Toiselle omistajalle asentaminen

Jos valmistelet konetta jollekin toiselle — perheenjäsenelle, uudelle työntekijälle, ostajalle — sinun ei pitäisi vastata henkilökohtaisiin kysymyksiin heidän puolestaan. Paina `Ctrl + C` asennusohjelman aivan ensimmäisessä näytössä (näppäimistön valinnassa), niin Omarchy tarjoaa sen sijaan koneen valmistelua toiselle omistajalle. Järjestelmä asentuu heti, mutta kaikki henkilökohtainen määritys — näppäimistöasettelu, käyttäjänimi, salasana — lykätään siihen asti, kun kone käynnistyy ensimmäisen kerran. Asema salataan silti oletuksena, ja salasanasta, jonka uusi omistaja valitsee tuolla ensimmäisellä käynnistyskerralla, tulee myös salaussalasana. (Koneen, jota olet jo käyttänyt, voi myös luovuttaa ilman uudelleenasennusta — katso [tietokoneen nollaaminen](48-security.md).)

### Valvomattomat asennukset

ISO voi myös asentaa täysin itsenäisesti — ilman näppäimistöä, ilman ohjattua asennusta — kun sille annetaan määrityksensä toisella asemalla. Näin Omarchya kannattaa käsitellä VM-koneiden ja konelaivueiden peruslevykuvana. Katso [valvomattomat asennukset](51-unattended-installs.md).

### Salaus

Omarchy asennetaan aina salauksen kanssa. Se on turvallinen ja vastuullinen valinta kaikille tietokoneille, jotka voivat mahdollisesti kadota tai tulla varastetuiksi. Et halua kenenkään, joka pääsee käsiksi laitteistoosi, voivan saada tietojasi!

Koneelle, jonka täytyy käynnistyä ilman, että kukaan on paikalla kirjoittamassa levysalasanaa, kuten etäkoneelle tai koneelle, jonka olet antanut agentille, ota sen sijaan käyttöön [Salasanaton kirjautuminen](48-security.md#passwordless-login).

### Kieli

Omarchy puhuu 50 kieltä — samaa valikoimaa kuin omarchy.org — ja englanti on oletus. Vaihtaaksesi avaa Omarchy-valikko ja siirry kohtaan _Asetukset > Alue > Kieli_, tai suorita terminaalissa `omarchy language <code>` (`omarchy language list` näyttää koodit). Valikko, työpöytä ja Omarchyn omat ilmoitukset vaihtavat kielen välittömästi, ja jokainen sen jälkeen avaamasi sovellus seuraa mukana. Jo auki olleet sovellukset vaihtavat, kun käynnistät ne uudelleen.

Jos haluat pitää kielen mutta kirjoittaa päivämäärät, ajat, numerot, rahat, yksiköt ja paperikoot niin kuin toisella alueella tehdään (esimerkiksi englanti eurooppalaisilla päivämäärillä ja 24 tunnin kellolla), valitse alue kohdasta _Asetukset > Alue > Muotoilut_, jossa jokainen valinta näyttää esimerkin, tai suorita `omarchy region formats <code>` (`omarchy region formats list` näyttää koodit). _Sama kuin kieli_ palauttaa kielen omat muotoilut. Kuten kielenvaihto, se koskee sovelluksia, jotka avaat sen jälkeen.

Omarchy on saatavilla kahtena versiona. Kiina-versiossa on Omarchyn Kiina-peilit ja sovellukset, jotka toimivat Manner-Kiinassa estettyjen tilalla, niiden pikanäppäimineen; globaali versio on kaikki muu. Asennusohjelma valitsee Kiina-version Manner-Kiinan aikavyöhykkeen perusteella. Vaihtaaksesi valitse _Kiina_ tai _Globaali_ kohdasta _Asetukset > Alue > Versio_, tai suorita `omarchy region set cn` tai `omarchy region set global`. Se lisää version sovellukset ja pikanäppäimet ja päivittää järjestelmän sen peileistä heti; kehittäjätyökalut, kuten npm, pip ja Go, seuraavat seuraavan uudelleenkäynnistyksen jälkeen. Apple Siliconilla Asahi-paketit tulevat edelleen GitHubista, joten siellä päivittäminen edellyttää, että GitHub on tavoitettavissa.

### Apua, jos jäät jumiin

Jos jäät jumiin, löydät yleensä jonkun, joka on valmis auttamaan, _#omarchy-help_-kanavalta [yhteisön Discordissa](https://omarchy.org/discord).
