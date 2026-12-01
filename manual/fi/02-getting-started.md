# Aloittaminen

Omarchy asennetaan ISO-tiedoston avulla. Voit valita täyden levyn asennuksen, joka ottaa koko aseman haltuunsa, tai vapaan tilan asennuksen, joka sijoittaa Omarchyn aseman varaamattomaan tilaan — näin käytät kaksoiskäynnistystä Windowsin tai muun käyttöjärjestelmän rinnalla (katso [kaksoiskäynnistysasennus](50-dual-boot-install.md) — huomaa, että sinun täytyy ensin poistaa BitLocker käytöstä Windowsissa). Kummassakin tapauksessa asennus käyttää oletuksena täyttä salausta, ja täyden levyn vaihtoehto pyyhkii valitun aseman, joten muista ottaa varmuuskopio ennen kuin käytät jo käytössä olevaa asemaa!

Apple Silicon -Macilla asennat sen sen sijaan macOS:stä, ilman ISO-tiedostoa tai USB-tikkua. Katso [Omarchy Apple Siliconille](44-mac-support.md#omarchy-for-apple-silicon).

[Lataa Omarchy ISO](https://omarchy.org/) ensin, laita se USB-tikulle (käytä Windowsissa [Rufus](https://rufus.ie/), Macilla [balenaEtcher](https://etcher.balena.io/) tai Linuxissa [caligula](https://github.com/ifd3f/caligula)) ja käynnistä tikulta.

_Sinun täytyy poistaa Secure Boot ja/tai TPM käytöstä BIOSissa. Sinun täytyy poistaa ne käytöstä, jotta voit asentaa Omarchyn. Ne ovat Microsoftin tietoturvajärjestelmiä, jotka on tarkoitettu Windowsille ja Microsoftiin kytköksissä oleville Linux-jakeluille._

Vastaa sitten määrityskysymyksiin ja vahvista ne näin:

 ![install-config](images/install-config.webp)

Valitse sitten asema asennustasi varten, istu alas ja seuraa asennusnäytöstä. Se voi valmistua alle minuutissa nopeimmilla nykyaikaisilla koneilla, mutta sen ei pitäisi kestää yli 5 minuuttia edes vanhemmalla tietokoneella.

 ![install-done](images/install-done.webp)

Nyt olet valmis Omarchyyn!

### Käytä langallista tai 2.4ghz-näppäimistöä!

Täyden levyn salaus ei salli salasanan syöttämistä Bluetooth-näppäimistöltä käynnistyksen yhteydessä. Aivan kuten et voi käyttää Bluetooth-näppäimistöä BIOSiin siirtymiseen PC:llä. Tarvitset näppäimistön, joka käyttää joko 2.4ghz-vastaanotinta tai kaapelia (mikä on muutenkin paljon mukavampaa viiveen kannalta!). Itse rakastan [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Asentaminen toiselle omistajalle

Jos valmistelet konetta jollekin toiselle — perheenjäsenelle, uudelle työntekijälle, ostajalle — sinun ei pitäisi vastata henkilökohtaisiin kysymyksiin heidän puolestaan. Paina `Ctrl + C` asennusohjelman aivan ensimmäisellä näytöllä (näppäimistön valinnassa), niin Omarchy tarjoaa mahdollisuutta valmistella kone sen sijaan toiselle omistajalle. Järjestelmä asennetaan heti, mutta kaikki henkilökohtainen käyttöönotto — näppäimistöasettelu, käyttäjätunnus, salasana — lykätään siihen asti, kun kone käynnistetään ensimmäisen kerran. Asema salataan silti oletuksena, ja salasanasta, jonka uusi omistaja valitsee ensimmäisellä käynnistyksellä, tulee myös salauksen salasana. (Jo käyttämäsi kone voidaan luovuttaa myös ilman uudelleenasennusta — katso [tietokoneen nollaaminen](48-security.md).)

### Valvomattomat asennukset

ISO voi myös asentaa kaiken täysin itsenäisesti — ilman näppäimistöä, ilman ohjattua toimintoa — kun sen määritykset annetaan sille toisella asemalla. Näin Omarchya kannattaa käsitellä VM-koneiden ja konelaivueiden peruslevykuvana. Katso [valvomattomat asennukset](51-unattended-installs.md).

### Salaus

Omarchy asennetaan aina salauksen kanssa. Se on turvallinen ja vastuullinen valinta jokaiselle tietokoneelle, joka voi mahdollisesti kadota tai tulla varastetuksi. Et halua kenenkään, joka pääsee käsiksi laitteistoosi, voivan saada tietojasi!

Koneelle, jonka täytyy käynnistyä ilman, että kukaan on paikalla kirjoittamassa levyn salasanaa, kuten etäkoneelle tai koneelle, jonka olet luovuttanut agentille, ota sen sijaan käyttöön [Salasanaton kirjautuminen](48-security.md#passwordless-login).

### Kieli

Omarchy puhuu 50 kieltä — samaa valikoimaa kuin omarchy.org — ja englanti on oletus. Vaihtaaksesi avaa Omarchy-valikko ja siirry kohtaan _Asetukset > Alue > Kieli_, tai aja `omarchy language <code>` päätteessä (`omarchy language list` näyttää koodit). Valikko, työpöytä ja Omarchyn omat ilmoitukset vaihtavat kielen heti, ja jokainen sen jälkeen avaamasi sovellus seuraa perässä. Jo avoinna olleet sovellukset vaihtavat, kun käynnistät ne uudelleen.

Jos haluat säilyttää kielen mutta kirjoittaa päivämäärät, kellonajat, numerot, rahat, yksiköt ja paperikoot toisen alueen tavalla (esimerkiksi englanti eurooppalaisilla päivämäärillä ja 24 tunnin kellolla), valitse alue kohdasta _Asetukset > Alue > Muotoilut_, jossa jokainen valinta näyttää esimerkin, tai aja `omarchy region formats <code>` (`omarchy region formats list` näyttää koodit). _Sama kuin kieli_ palauttaa kielen omat muotoilut. Kielenvaihdon tapaan se koskee sovelluksia, jotka avaat sen jälkeen.

Omarchysta on kaksi painosta. Kiina-painoksessa on Omarchyn Kiinan peilipalvelimet ja sovellukset, jotka toimivat Manner-Kiinassa estettyjen sijasta, niiden pikanäppäimineen; globaali painos on kaikki muu. Asennusohjelma valitsee Kiina-painoksen Manner-Kiinan aikavyöhykkeen perusteella. Vaihtaaksesi valitse _Kiina_ tai _Globaali_ kohdasta _Asetukset > Alue > Painos_, tai aja `omarchy region set cn` tai `omarchy region set global`. Se lisää painoksen sovellukset ja pikanäppäimet ja päivittää järjestelmän sen peilipalvelimilta heti; kehittäjätyökalut, kuten npm, pip ja Go, seuraavat seuraavan uudelleenkäynnistyksesi jälkeen.

### Apua, jos jäät jumiin

Jos jäät jumiin, löydät yleensä jonkun halukkaan auttamaan _#omarchy-help_-kanavalta [yhteisön Discordissa](https://omarchy.org/discord).
