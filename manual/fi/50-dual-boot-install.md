# Kaksoiskäynnistysasennus

Voit asentaa Omarchyn yhdelle osiolle Windowsin tai muiden asennusten rinnalle.

Tässä asennustavassa osio salataan silti oletuksena LUKS-salauksella, joten se ei käytännössä eroa koko levyn asennuksesta ja vaatii vain, että levyllä on vapaata tilaa käytettävissä.

## Tilan tekeminen Windowsissa

Asentaaksesi Windowsin rinnalle kirjoita Käynnistä-valikkoon `disk management` ja valitse vaihtoehto **Luo ja alusta kiintolevyn osiot**.

 ![dual-boot-1](images/dual-boot-1.webp)

Etsi sopiva osio, napsauta sitä hiiren kakkospainikkeella ja valitse **Pienennä taltiota**.

![dual-boot-2](images/dual-boot-2.webp)

 Syötä määrä, jolla haluat pienentää taltiota. Huomaa, että tämä on tulevan Omarchy-asennuksesi koko käynnistysosio mukaan lukien.

 ![dual-boot-3](images/dual-boot-3.webp)

Kun olet valmis, sinun pitäisi nähdä jotain tällaista, jossa 50GB:n osio on se, johon asennamme Omarchyn tässä esimerkissä.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchyn asentaminen

Omarchyn asennusprosessi on käytännössä sama kuin normaalisti. Kun olet valinnut levysi, saat vaihtoehdon **Asennus vapaaseen tilaan**. Valitse se vaihtoehto, jotta koko levyä ei pyyhitä.

 ![dual-boot-5](images/dual-boot-5.webp)

Vahvista, että kaikki näyttää hyvältä, ja odota asennuksen valmistumista normaalisti.
 ![dual-boot-6](images/dual-boot-6.webp)

## Muiden asennusten lisääminen käynnistyslataajaan

Kun Omarchy-asennuksesi on valmis, huomaat, että Limine-käynnistyslataaja on nyt oletuksena. Sen avulla voit myös lisätä Limineen vaihtoehtoja muille asennuksillesi, kuten Windowsille.

Lisätäksesi muita käyttöjärjestelmiä suorita `limine-scan` ja noudata kehotteita lisätäksesi haluamasi merkinnät Limine-määrityksiisi. Käynnistysvalikko pysyy oletuksena piilossa ja käynnistää Omarchyn yhden sekunnin kuluttua. Valitaksesi Windowsin tai muun merkinnän paina mitä tahansa näppäintä heti, kun Limine käynnistyy; kun valikko tulee näkyviin, valitse merkintä nuolinäppäimillä ja paina Enter. Jos Omarchy käynnistyy ennen kuin ehdit painaa näppäintä, käynnistä uudelleen ja yritä uudelleen.

## Bitlocker

On tärkeää huomata, että tämä asennustapa ei ole yhteensopiva Bitlockerin kanssa, koska se salaa koko levyn, ei vain osiota. Jos saat virheen, jonka mukaan Bitlocker on käytössä, käynnistä Windows, siirry kohtaan **Asetukset -> Tietosuoja ja suojaus -> Laitteen salaus** ja kytke Bitlocker pois päältä. Levyn salauksen purkaminen voi kestää jonkin aikaa.

 ![dual-boot-7](images/dual-boot-7.webp)

## Windowsin uudelleenasentaminen

Jos tämä tietokone toimitettiin Windowsin kanssa, sen tuoteavain on tallennettu laiteohjelmistoon. Suorita `omarchy windows key` tulostaaksesi sen, jotta voit aktivoida Windowsin uudelleen, jos joskus asennat sen uudelleen tähän koneeseen.
