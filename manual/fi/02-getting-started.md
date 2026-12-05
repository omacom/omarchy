# Aloittaminen

Omarchy asennetaan ISO-tiedoston avulla. Voit valita täyden levyn asennuksen, joka ottaa koko levyn käyttöönsä, tai vapaan tilan asennuksen, joka sijoittaa Omarchyn levyn varaamattomaan tilaan — näin teet kaksoiskäynnistyksen Windowsin tai toisen käyttöjärjestelmän rinnalla (katso [kaksoiskäynnistysasennus](50-dual-boot-install.md) — huomaa, että sinun on ensin poistettava BitLocker käytöstä Windowsissa). Kummassakin tapauksessa asennus on aina täysin salattu, ja täyden levyn vaihtoehto pyyhkii valitun levyn, joten muista ottaa varmuuskopio ennen kuin käytät olemassa olevaa levyä!

Apple Silicon -Macilla asennat sen sen sijaan macOS:stä, ilman ISO-tiedostoa tai USB-tikkua. Katso [Omarchy Apple Siliconille](44-mac-support.md#omarchy-for-apple-silicon).

[Lataa Omarchy ISO](https://omarchy.org/) ensin, laita se USB-tikulle (käytä Windowsissa [Rufus](https://rufus.ie/), Macilla [balenaEtcher](https://etcher.balena.io/) tai Linuxissa [caligula](https://github.com/ifd3f/caligula)), ja käynnistä kone tikulta.

ISO-tiedostoja on kolme, joten valitse koneellesi sopiva:

- **x86** PC-koneille, joissa on Intel- tai AMD-suoritin.
- **ARM** NVIDIA DGX Sparkille, ASUSin ja Dellin RTX Spark -kannettaville ja Raspberry Pi 4:lle.
- **Snapdragon** kannettaville, joissa on Qualcomm Snapdragon -suoritin.

Manner-Kiinassa lataa Kiina-version ISO-tiedostot sen sijaan osoitteesta [omarchy.cn](https://omarchy.cn/).

Omarchy tukee Secure Bootia, ja [määrität sen](48-security.md#secure-boot), kun Omarchy on asennettu. USB-tikku itse ei vielä voi käynnistyä se käytössä, joten poista **Secure Boot** käytöstä UEFI-asetuksissasi ennen tikulta käynnistämistä, mutta jätä **TPM 2.0** päälle.

Etkö ole vielä valmis asentamaan? Paina `Space` asentajan tervetulonäytöllä kokeillaksesi täyttä Omarchy-työpöytää koskematta levyihisi. Koneesi laitteisto ja ajurit määritetään istuntoa varten, joten voit testata Wi-Fiä, ääntä, teemoja ja sovelluksia oikeasti.

Vastaa sitten määrityskysymyksiin ja vahvista ne näin:

 ![install-config](images/install-config.webp)

Valitse sitten asennukselle levy, istu alas ja katso asennusesityksen etenemistä. Se voi valmistua alle minuutissa nopeimmilla nykyaikaisilla koneilla, mutta sen ei pitäisi kestää yli 5 minuuttia edes vanhemmalla tietokoneella.

 ![install-done](images/install-done.webp)

Nyt olet valmis Omarchyilemaan!

### Käytä langallista tai 2.4ghz-näppäimistöä!

Täyden levyn salaus ei anna sinun syöttää salasanaa Bluetooth-näppäimistöllä käynnistyksen yhteydessä. Aivan kuten et voi käyttää Bluetooth-näppäimistöä PC:n BIOSiin siirtymiseen. Tarvitset näppäimistön, joka käyttää joko 2.4ghz-vastaanotinta tai kaapelia (mikä on muutenkin paljon mukavampaa viiveen kannalta!). Itse rakastan [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) -näppäimistöä!

### Asentaminen toiselle omistajalle

Jos valmistelet konetta jollekin toiselle — perheenjäsenelle, uudelle työntekijälle, ostajalle — sinun ei pitäisi vastata henkilökohtaisiin kysymyksiin heidän puolestaan. Paina `Ctrl + C` asentajan aivan ensimmäisellä näytöllä (näppäimistön valinnassa), niin Omarchy tarjoaa sen sijaan mahdollisuutta valmistella koneen toiselle omistajalle. Järjestelmä asennetaan heti, mutta kaikki henkilökohtaiset määritykset — näppäimistöasettelu, käyttäjänimi, salasana — lykätään siihen, kun kone käynnistetään ensimmäisen kerran. Levy on silti salattu, ja salasanasta, jonka uusi omistaja valitsee tuolla ensimmäisellä käynnistyksellä, tulee myös salaussalasana. (Koneen, jota olet jo käyttänyt, voi myös luovuttaa ilman uudelleenasennusta — katso [tietokoneen nollaaminen](48-security.md).)

### Valvomattomat asennukset

ISO voi myös asentaa järjestelmän täysin itsenäisesti — ilman näppäimistöä, ilman ohjattua toimintoa — kun sen määritykset annetaan sille toisella levyllä. Näin Omarchya kannattaa käsitellä VM-koneiden ja koneryhmien peruslevykuvana. Katso [valvomattomat asennukset](51-unattended-installs.md).

### Salaus

Omarchy asennetaan aina salattuna. Se on turvallinen ja vastuullinen valinta jokaiselle tietokoneelle, joka voi mahdollisesti kadota tai tulla varastetuksi. Et halua kenenkään, joka pääsee käsiksi laitteistoosi, voivan saada tietojasi!

Koneelle, jonka on käynnistyttävä ilman, että kukaan on paikalla kirjoittamassa levyn salasanaa, kuten etäkoneelle tai koneelle, jonka olet antanut agentille, ota sen sijaan käyttöön [salasanaton kirjautuminen](48-security.md#passwordless-login).

### Kieli

Omarchy puhuu 50 kieltä — samaa valikoimaa kuin omarchy.org — ja englanti on oletus. Vaihtaaksesi avaa Omarchy-valikko ja siirry kohtaan _Asetukset > Alue > Kieli_, tai suorita päätteessä `omarchy language <code>` (`omarchy language list` näyttää koodit). Valikko, työpöytä ja Omarchyn omat ilmoitukset vaihtavat kieltä heti, ja jokainen sen jälkeen avaamasi sovellus seuraa mukana. Jo auki olleet sovellukset vaihtuvat, kun käynnistät ne uudelleen.

Jos haluat säilyttää kielen mutta kirjoittaa päivämäärät, kellonajat, numerot, rahasummat, yksiköt ja paperikoot toisen alueen tavalla (esimerkiksi englanti eurooppalaisilla päivämäärillä ja 24 tunnin kellolla), valitse alue kohdasta _Asetukset > Alue > Muotoilut_, jossa jokaisesta vaihtoehdosta näytetään esimerkki, tai suorita `omarchy region formats <code>` (`omarchy region formats list` näyttää koodit). _Sama kuin kieli_ palauttaa kielen omat muotoilut. Kielenvaihdon tapaan se koskee sovelluksia, jotka avaat sen jälkeen.

Omarchy on saatavilla kahtena versiona. Kiina-versiossa on Omarchyn Kiinan peilipalvelimet sekä sovellukset, jotka toimivat Manner-Kiinassa estettyjen sovellusten sijaan, niiden pikanäppäimineen; globaali versio on kaikki muu. Asentaja valitsee Kiina-version Manner-Kiinan aikavyöhykkeen perusteella. Vaihtaaksesi valitse _Kiina_ tai _Globaali_ kohdasta _Asetukset > Alue > Versio_, tai suorita `omarchy region set cn` tai `omarchy region set global`. Se lisää version sovellukset ja pikanäppäimet ja päivittää järjestelmän sen peilipalvelimilta heti; kehittäjätyökalut, kuten npm, pip ja Go, seuraavat seuraavan uudelleenkäynnistyksesi jälkeen.

### Apua, jos jäät jumiin

Jos jäät jumiin, löydät yleensä jonkun halukkaan auttamaan _#omarchy-help_-kanavalta [yhteisön Discordissa](https://omarchy.org/discord).
