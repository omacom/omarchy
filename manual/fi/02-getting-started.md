# Aloittaminen

Omarchy asennetaan ISO-tiedoston avulla. Voit valita koko levyn asennuksen, joka ottaa haltuunsa koko aseman, tai vapaan tilan asennuksen, joka sijoittaa Omarchyn aseman varaamattomaan tilaan — näin kaksoiskäynnistät sen Windowsin tai toisen käyttöjärjestelmän rinnalla (katso [kaksoiskäynnistysasennus](50-dual-boot-install.md) — huomaa, että sinun on ensin poistettava BitLocker käytöstä Windowsissa). Kummassakin tapauksessa asennus käyttää oletuksena täyttä salausta, ja koko levyn vaihtoehto pyyhkii valitun aseman, joten muista ottaa varmuuskopio ennen kuin käytät jo käytössä olevaa asemaa!

Apple Silicon -Macilla asennat sen sen sijaan macOS:stä, ilman ISO-tiedostoa tai USB-tikkua. Katso [Omarchy Apple Siliconille](44-mac-support.md#omarchy-for-apple-silicon).

[Lataa ensin Omarchy ISO](https://omarchy.org/), laita se USB-tikulle (käytä Windowsissa [Rufus](https://rufus.ie/), Macilla [balenaEtcher](https://etcher.balena.io/) tai Linuxissa [caligula](https://github.com/ifd3f/caligula)) ja käynnistä kone tikulta.

_Sinun on poistettava Secure Boot ja/tai TPM käytöstä BIOSissa. Ne on poistettava käytöstä, jotta voit asentaa Omarchyn. Ne ovat Microsoftin suojausjärjestelmiä, jotka on tarkoitettu Windowsille ja Microsoftiin sidoksissa oleville Linux-jakeluille._

Vastaa sitten määrityskysymyksiin ja vahvista ne näin:

 ![install-config](images/install-config.webp)

Valitse sitten asennuksellesi asema, istu alas ja katso asennusnäytöstä. Se voi valmistua alle minuutissa nopeimmilla nykyaikaisilla koneilla, mutta sen ei pitäisi kestää yli 5 minuuttia edes vanhemmalla tietokoneella.

 ![install-done](images/install-done.webp)

Nyt olet valmis Omarchyyn!

### Käytä langallista tai 2.4ghz-näppäimistöä!

Koko levyn salaus ei anna sinun syöttää salasanaa Bluetooth-näppäimistöllä käynnistyksen yhteydessä. Aivan kuten et voi käyttää Bluetooth-näppäimistöä BIOSiin siirtymiseen PC:llä. Tarvitset näppäimistön, joka käyttää joko 2.4ghz-vastaanotinta tai kaapelia (mikä on muutenkin paljon mukavampaa viiveen kannalta!). Rakastan itse [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) -näppäimistöä!

### Asentaminen toiselle omistajalle

Jos valmistelet konetta jollekin toiselle — perheenjäsenelle, uudelle työntekijälle, ostajalle — sinun ei pitäisi vastata henkilökohtaisiin kysymyksiin heidän puolestaan. Paina `Ctrl + C` asentimen aivan ensimmäisellä näytöllä (näppäimistön valinta), niin Omarchy tarjoaa sen sijaan mahdollisuutta valmistella kone toiselle omistajalle. Järjestelmä asentuu heti, mutta kaikki henkilökohtainen määritys — näppäimistöasettelu, käyttäjätunnus, salasana — lykätään siihen asti, kun kone käynnistyy ensimmäisen kerran. Asema on silti oletuksena salattu, ja salasanasta, jonka uusi omistaja valitsee tuolla ensimmäisellä käynnistyksellä, tulee myös salaussalasana. (Jo käyttämäsi koneen voi myös luovuttaa ilman uudelleenasennusta — katso [tietokoneen nollaaminen](48-security.md).)

### Valvomattomat asennukset

ISO voi myös asentaa kaiken täysin itsenäisesti — ilman näppäimistöä, ilman ohjattua asennusta — kun sille annetaan määrityksensä toisella asemalla. Siten Omarchya kannattaa käsitellä VM-koneiden ja koneryhmien peruslevykuvana. Katso [valvomattomat asennukset](51-unattended-installs.md).

### Salaus

Omarchy asennetaan aina salauksen kanssa. Se on turvallinen, vastuullinen valinta jokaiselle tietokoneelle, joka voi mahdollisesti kadota tai tulla varastetuksi. Et halua kenenkään, joka pääsee käsiksi laitteistoosi, pääsevän käsiksi tietoihisi!

Koneelle, jonka on käynnistyttävä ilman, että kukaan on paikalla kirjoittamassa levysalasanaa, kuten etäkoneelle tai koneelle, jonka olet luovuttanut agentille, ota sen sijaan käyttöön [salasanaton kirjautuminen](48-security.md#passwordless-login).

### Kieli

Omarchy puhuu 50 kieltä — samaa valikoimaa kuin omarchy.org — ja englanti on oletus. Vaihtaaksesi avaa Omarchy-valikko ja siirry kohtaan _Asetukset > Alue > Kieli_ tai suorita päätteessä `omarchy language <code>` (`omarchy language list` näyttää koodit). Valikko, työpöytä ja Omarchyn omat ilmoitukset vaihtavat kielen välittömästi, ja jokainen sen jälkeen avaamasi sovellus seuraa mukana. Jo avoinna olleet sovellukset vaihtavat, kun käynnistät ne uudelleen.

Jos haluat säilyttää kielen mutta kirjoittaa päivämäärät, kellonajat, numerot, rahasummat, yksiköt ja paperikoot toisen alueen tavalla (esimerkiksi englanti eurooppalaisilla päivämäärillä ja 24 tunnin kellolla), valitse alue kohdasta _Asetukset > Alue > Muotoilut_, jossa jokainen vaihtoehto näyttää esimerkin, tai suorita `omarchy region formats <code>` (`omarchy region formats list` näyttää koodit). _Sama kuin kieli_ palauttaa kielen omat muotoilut. Kielenvaihdon tavoin se koskee sovelluksia, jotka avaat sen jälkeen.

Omarchy on saatavilla kahtena painoksena. Kiina-painoksessa on Omarchyn Kiinan peilipalvelimet ja Manner-Kiinassa toimivat sovellukset estettyjen tilalla pikanäppäimineen; globaali painos on kaikki muu. Asennin valitsee Kiina-painoksen Manner-Kiinan aikavyöhykkeen perusteella. Vaihtaaksesi valitse _Kiina_ tai _Globaali_ kohdasta _Asetukset > Alue > Painos_ tai suorita `omarchy region set cn` tai `omarchy region set global`. Se lisää painoksen sovellukset ja pikanäppäimet ja päivittää järjestelmän sen peilipalvelimilta heti; kehittäjätyökalut, kuten npm, pip ja Go, seuraavat seuraavan uudelleenkäynnistyksesi jälkeen. ARM-koneilla järjestelmäpaketit tulevat jatkossakin globaaleilta peilipalvelimilta, koska Kiinan peilipalvelimilla on toistaiseksi vain x86-paketteja.

### Apua, jos jäät jumiin

Jos jäät jumiin, löydät yleensä jonkun, joka on valmis auttamaan, _#omarchy-help_-kanavalta [yhteisön Discordissa](https://omarchy.org/discord).
