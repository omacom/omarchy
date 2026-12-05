# Järjestelmän tilannekuvat

Luomme tilannekuvat automaattisesti jokaisen Omarchy-päivityksen yhteydessä, mutta jos haluat luoda oman, voit käyttää komentoa `omarchy-snapshot create`.

Se, miten käynnistät tilannekuvan ja palautat sen, riippuu käynnistyslataajasta, jolla koneesi käynnistyy. Uudet UEFI-asennukset käyttävät systemd-bootia; vanhemmat asennukset, BIOS-koneet ja Intel Macit käyttävät Limineä. `omarchy-boot-backend` kertoo, kumpi sinulla on. Vanhempi asennus siirtyy systemd-bootiin, kun suoritat kohdan _Asetukset > Tietoturva > Secure Boot_ (katso [Secure Boot](48-security.md#secure-boot)). Tuota siirtoa ei voi peruuttaa, ja se poistaa ennen sitä otetut tilannekuvat, joten varmista ensin, ettet tarvitse niistä mitään.

## Kun käytössä on systemd-boot

Valitse Omarchy-valikosta _Järjestelmä > Tilannekuvat_ ja valitse tilannekuva, johon haluat käynnistää. Kone käynnistyy siihen uudelleen yhden kerran. Tai pidä Space pohjassa koneen käynnistyessä nähdäksesi käynnistysvalikon, jossa jokainen tilannekuva on lueteltu uusimmasta vanhimpaan Omarchy-versionsa ja päivämääränsä kanssa.

Tilannekuva käynnistyy väliaikainen kerros päällään, joten voit käyttää sitä normaalisti, mutta kaikki tekemäsi muutokset katoavat seuraavassa uudelleenkäynnistyksessä. Jos haluat säilyttää sen, tee siitä järjestelmäsi: napsauta ilmoitusta, joka ilmestyy kirjautuessasi sisään, valitse _Järjestelmä > Tilannekuvat > Palauta tämä tilannekuva_ tai suorita `omarchy-snapshot restore`. Palautus tapahtuu koneen käynnistyessä uudelleen. Aiempi järjestelmä säilyy käynnistysvalikossa nimellä _Ennen palautusta_, ja `omarchy-snapshot restore backup` tuo sen takaisin.

Päätteestä:

- `omarchy-snapshot list` luettelee tilannekuvat, joihin voit käynnistää;
- `omarchy-snapshot boot 12` käynnistää uudelleen tilannekuvaan 12 yhden kerran;
- `omarchy-snapshot restore 12` tekee tilannekuvasta 12 järjestelmän seuraavassa uudelleenkäynnistyksessä, ja `omarchy-snapshot restore --cancel` peruu sen ennen tuota uudelleenkäynnistystä.

## Kun käytössä on Limine

Käynnistääksesi ja palauttaaksesi tilannekuvan valitset sen Limine-käynnistyslataajasta. Käynnistysvalikko pysyy oletuksena piilossa, joten paina mitä tahansa näppäintä heti Liminen käynnistyessä tuodaksesi sen esiin.

Valitse sillä näytöllä päivämäärän ja version perusteella tilannekuva, johon haluat käynnistää. Tilannekuvan ottohetken Omarchy-versio näkyy vasemmassa alakulmassa.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Kun pääset sisään, esiin ponnahtaa ilmoitus, joka kertoo sinun olevan käynnistettävässä tilannekuvassa, ja jos napsautat sitä, palautusprosessi käynnistyy. Vaihtoehtoisesti voit käyttää komentoa `omarchy-snapshot restore`.

 ![snapshots-restore](images/snapshots-restore.webp)

## Mitä palautus kattaa

Palautus tuo takaisin juuritiedostojärjestelmäsi, mutta ei `/home`-hakemistoasi. Se toimii siis rikkinäisen järjestelmäpäivityksen peruuttamiseen, mutta ei kadonneiden henkilökohtaisten tiedostojen palauttamiseen.

Tämä tarkoittaa myös, että `~/.config`-hakemistosi säilyy sellaisenaan. Jos siis palaat aiempaan versioon kirjastosta tai sovelluksesta, joka tallentaa määritystiedostonsa uudessa muodossa, joudut selvittämään sen käsin.

Sama koskee Omarchyn omaa merkintää siitä, mitkä migraatiot on jo suoritettu: se sijaitsee kotihakemistossasi, joten se säilyy palautuksen yli. Migraatiot, jotka suoritettiin tilannekuvan ottamisen jälkeen, pysyvät merkittyinä tehdyiksi, vaikka niiden juuritiedostojärjestelmään tekemät muutokset on peruttu, eikä seuraava `omarchy update` suorita niitä uudelleen. Jos siis päivität uudelleen palautuksen jälkeen ja jotain, minkä aiempi päivitys oli määrittänyt, puuttuu edelleen, se on todennäköinen syy.
