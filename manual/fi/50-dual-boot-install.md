# Kaksoiskäynnistysasennus

Voit asentaa Omarchyn yhdelle osiolle Windowsin tai muiden asennusten rinnalle.

Tämä asennustapa salaa osion silti LUKSilla, joten se ei käytännössä eroa koko levyn asennuksesta ja vaatii vain, että levyllä on vapaata tilaa.

## Tilan tekeminen Windowsissa

Asentaaksesi Omarchyn Windowsin rinnalle kirjoita aloitusvalikkoon `disk management` ja valitse vaihtoehto **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

Jos Windows käyttää BitLockeria, [sammuta se](#bitlocker) ensin. Napsauta sitten osiota hiiren oikealla painikkeella ja valitse **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Syötä määrä, jolla haluat pienentää osiota. Huomaa, että tämä on tulevan Omarchy-asennuksesi koko käynnistysosio mukaan lukien.

 ![dual-boot-3](images/dual-boot-3.webp)

Kun olet valmis, sinun pitäisi nähdä jotain tämänkaltaista, jossa 50 Gt:n osio on tässä esimerkissä paikka, johon asennamme Omarchyn.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchyn asentaminen

Omarchyn asennusprosessi on käytännössä samanlainen kuin normaalisti. Kun olet valinnut levysi, saat vaihtoehdon **Free space install**. Valitse se vaihtoehto, jotta et tyhjennä koko levyä.

 ![dual-boot-5](images/dual-boot-5.webp)

Vahvista, että kaikki näyttää hyvältä, ja odota asennuksen valmistumista kuten normaalisti.
 ![dual-boot-6](images/dual-boot-6.webp)

## Käyttöjärjestelmän valitseminen käynnistyksessä

Suorita `omarchy-boot-backend` nähdäksesi, mikä käynnistysvalikko sinulla on:

- **`systemd-boot`:** Windows näkyy valikossa itsestään. Jos valikko ei tule näkyviin, pidä `Space` painettuna tietokoneen käynnistyessä. Jos Windowsia ei ole luettelossa, valitse sen sijaan Windows Boot Manager tietokoneesi omasta käynnistysvalikosta.
- **`limine`:** Suorita `limine-scan` lisätäksesi Windowsin valikkoon. Paina mitä tahansa näppäintä heti, kun Limine käynnistyy, avataksesi valikon.

## BitLocker

Asennusohjelma pysähtyy, jos levy käyttää yhä BitLockeria. Sammuta Windowsissa BitLocker jokaiselta kyseisellä levyllä olevalta asemalta kohdassa **Control Panel > BitLocker Drive Encryption** tai sammuta **Settings > Privacy & security > Device encryption**. Odota, kunnes salauksen purkaminen on valmis, ennen kuin pienennät osiota. BitLockerin keskeyttäminen ei riitä.

 ![dual-boot-7](images/dual-boot-7.webp)

Jos otat BitLockerin myöhemmin takaisin käyttöön, käynnistä Windows tietokoneesi omasta käynnistysvalikosta Omarchyn valikon sijaan. Omarchyn valikosta käynnistettynä Windows pyytää BitLocker-palautusavaintaan. Ja [keskeytä BitLocker](48-security.md#windows-and-bitlocker) ennen Secure Bootin käyttöönottoa.

## Windowsin uudelleenasentaminen

Jos tämä tietokone toimitettiin Windowsin kanssa, sen tuoteavain on tallennettu laiteohjelmistoon. Suorita `omarchy windows key` tulostaaksesi sen, jotta voit aktivoida Windowsin uudelleen, jos koskaan asennat sen uudelleen tähän koneeseen.
