# Omarchyn asentaminen

Apple Silicon -Macilla asennat sen sijaan macOS:stä, ilman ISO-tiedostoa tai USB-tikkua. Katso [Omarchy Apple Siliconille](05-mac-support.md#omarchy-for-apple-silicon).

Muilla tuetuilla koneilla Omarchy asentuu USB-tikulta jopa muutamassa sekunnissa nopeimmilla nykyaikaisilla koneilla ja enintään 30 sekunnissa jopa vanhemmalla tietokoneella. Asennus on aina täysin salattu, ja koko levyn asennus tyhjentää valitun aseman, joten muista ottaa varmuuskopio ennen kuin käytät olemassa olevaa asemaa!

1. [Lataa Omarchy-ISO](https://omarchy.org/) koneellesi (katso alta [mikä ISO](#which-iso)).
2. Laita se USB-tikulle. Käytä [Rufus](https://rufus.ie/) Windowsissa, [balenaEtcher](https://etcher.balena.io/) Macilla tai [caligula](https://github.com/ifd3f/caligula) Linuxissa.
3. Kytke **Secure Boot** pois päältä UEFI-asetuksissasi (laiteohjelmiston näytöllä, jota vanhemmat PC:t kutsuvat BIOSiksi), mutta jätä **TPM 2.0** päälle. Omarchy tukee Secure Bootia, mutta USB-tikku itse ei vielä käynnisty sen ollessa päällä, joten [otat sen käyttöön](49-security.md#secure-boot) kun Omarchy on asennettu.
4. Käynnistä tikulta.
5. Vastaa määrityskysymyksiin ja vahvista ne näin:

   ![Asentajan yhteenvetotaulukko vastauksistasi, sen alla Yes ja "No, change it"](images/install-config.webp)

6. Valitse asennuksellesi asema, istu alas ja katso asennusshow'n kulkua.

   ![Asentaja ilmoittaa, että Omarchy asennettiin 2.51 sekunnissa, ja Reboot Now -painike](images/install-done.webp)

Nyt olet valmis Omarchyyn!

Etkö ole valmis asentamaan? Paina `Space` asentajan tervetulonäytöllä ja kokeile täyttä Omarchy-työpöytää koskematta levyihisi. Koneesi laitteisto ja ajurit määritetään istuntoa varten, joten voit testata Wi-Fiä, ääntä, teemoja ja sovelluksia oikeasti.

### Mikä ISO

ISO-tiedostoja on kolme, joten valitse koneellesi sopiva:

- **x86** PC:ille, joissa on Intel- tai AMD-prosessori.
- **ARM** NVIDIA DGX Sparkille, ASUSin ja Dellin RTX Spark -kannettaville ja Raspberry Pi 4:lle.
- **Snapdragon** kannettaville, joissa on Qualcomm Snapdragon -prosessori.

Manner-Kiinassa lataa sen sijaan Kiina-julkaisun ISO-tiedostot osoitteesta [omarchy.cn](https://omarchy.cn/).

### Koko levy vai kaksoiskäynnistys

Asentaja tarjoaa kahdenlaisia asennuksia:

- **Koko levyn asennus** ottaa haltuunsa koko aseman ja tyhjentää sen.
- **Vapaan tilan asennus** sijoittaa Omarchyn aseman varaamattomaan tilaan. Sillä tavalla teet kaksoiskäynnistyksen Windowsin tai toisen käyttöjärjestelmän rinnalle. Sinun on ensin kytkettävä BitLocker pois päältä Windowsissa. Katso [kaksoiskäynnistysasennus](04-dual-boot-install.md).

### Käytä langallista tai 2.4ghz-näppäimistöä!

Koko levyn salaus ei salli salasanan syöttämistä Bluetooth-näppäimistöltä käynnistyksen yhteydessä, aivan kuten et voi käyttää Bluetooth-näppäimistöä BIOSin avaamiseen PC:llä. Tarvitset näppäimistön, joka käyttää joko 2.4ghz-donglea tai kaapelia (mikä on muutenkin paljon mukavampaa viiveen kannalta!). Itse rakastan [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) -näppäimistöä!

### Asentaminen toiselle omistajalle

Jos valmistelet konetta jollekin toiselle (perheenjäsenelle, uudelle työntekijälle, ostajalle), sinun ei pitäisi vastata henkilökohtaisiin kysymyksiin heidän puolestaan. Paina `Ctrl + C` asentajan aivan ensimmäisellä näytöllä (näppäimistön valinnassa), niin Omarchy tarjoaa sen sijaan koneen valmistelua toiselle omistajalle.

Järjestelmä asentuu heti, mutta kaikki henkilökohtainen määritys (näppäimistöasettelu, käyttäjänimi, salasana) lykätään siihen asti, kun kone käynnistyy ensimmäisen kerran. Asema on silti salattu, ja salasanasta, jonka uusi omistaja valitsee tuolla ensimmäisellä käynnistyksellä, tulee myös salaussalasana.

Jo käyttämäsi kone voidaan luovuttaa myös ilman uudelleenasennusta. Katso [tietokoneen nollaaminen](49-security.md).

### Valvomattomat asennukset

ISO osaa asentaa myös täysin itsenäisesti, ilman näppäimistöä ja ilman ohjattua toimintoa, kun sille annetaan määrityksensä toisella asemalla. Sillä tavalla Omarchya kohdellaan VM-koneiden ja konelaivueiden peruslevykuvana. Katso [valvomattomat asennukset](06-unattended-installs.md).

### Salaus

Ilman salausta ei voi asentaa. Se on turvallinen ja vastuullinen valinta jokaiselle tietokoneelle, joka voi mahdollisesti kadota tai tulla varastetuksi. Et halua kenenkään, jolla on pääsy laitteistoosi, pääsevän käsiksi tietoihisi!

Koneella, jonka on käynnistyttävä ilman, että kukaan on paikalla kirjoittamassa levysalasanaa, kuten etäkoneella tai koneella, jonka olet luovuttanut agentille, ota sen sijaan käyttöön [Salasanaton kirjautuminen](49-security.md#passwordless-login).

### Apua, jos jäät jumiin

Jos jäät jumiin, löydät yleensä jonkun halukkaan auttamaan _#omarchy-help_-kanavalta [yhteisön Discordissa](https://omarchy.org/discord).
