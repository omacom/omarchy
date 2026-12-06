# Kaksoiskäynnistys Windowsin kanssa

Voit asentaa Omarchyn Windowsin (tai muun käyttöjärjestelmän) rinnalle samalle levylle ja valita niiden välillä, kun tietokone käynnistyy. Omarchy tarvitsee vain varaamatonta tilaa, jonka teet pienentämällä Windowsia. Omarchy-puoli salataan täsmälleen kuten koko levyn asennuksessa, LUKSilla, joka on Linuxin vakiomuotoinen levyn salaus.

Koko homma on neljä vaihetta:

1. Poista [BitLocker](#bitlocker) käytöstä Windowsissa, jos se on päällä.
2. [Tee tilaa](#making-space-on-windows) pienentämällä Windows-osiota.
3. [Asenna Omarchy](#installing-omarchy) vapaaseen tilaan.
4. [Valitse käyttöjärjestelmäsi](#choosing-your-os-at-boot) käynnistyksen yhteydessä.

Varmuuskopioi kaikki, mitä sinulla ei ole varaa menettää, ennen kuin aloitat. Osioiden koon muuttaminen on rutiinia, mutta se on silti leikkaus levyllesi.

## BitLocker

BitLocker on Windowsin levyn salaus, ja Omarchyn asennusohjelma pysähtyy, jos levy käyttää sitä edelleen. Poista se siis käytöstä ensin:

1. Poista Windowsissa BitLocker käytöstä kyseisen levyn kaikilta asemilta kohdassa **Ohjauspaneeli > BitLocker-aseman salaus** tai poista käytöstä **Asetukset > Tietosuoja ja suojaus > Laitteen salaus**.
2. Odota, kunnes salauksen purku on valmis, ennen kuin pienennät asemaa.

BitLockerin keskeyttäminen ei riitä tässä. (Keskeyttäminen tehdään ennen [Secure Bootin käyttöönottoa](49-security.md#windows-and-bitlocker), mikä on eri työ.)

![Windowsin Asetukset, jossa Laitteen salaus on pois päältä](images/dual-boot-7.webp)

## Tilan tekeminen Windowsissa

1. Kirjoita Käynnistä-valikkoon `disk management` ja valitse vaihtoehto **Luo ja alusta kiintolevyosioita**.

![Windowsin Käynnistä-valikossa haetaan tekstiä "disk management"](images/dual-boot-1.webp)

2. Napsauta Windows-osiota hiiren kakkospainikkeella ja valitse **Pienennä asemaa**.

![C:-osion napsauttaminen hiiren kakkospainikkeella Levynhallinnassa ja Pienennä asemaa -vaihtoehdon valitseminen](images/dual-boot-2.webp)

3. Syötä määrä, jolla haluat pienentää asemaa. Tästä tulee tulevan Omarchy-asennuksesi koko, mukaan lukien sen käynnistysosio.

![Pienennä-valintaikkuna, jossa pienennettäväksi määräksi on syötetty 51200 MB](images/dual-boot-3.webp)

Kun olet valmis, sinun pitäisi nähdä jotain tällaista, jossa 50 Gt:n osa on tässä esimerkissä paikka, johon Omarchy asennetaan.

![Levynhallinta, jossa näkyy 50 Gt varaamatonta tilaa C:-osion jälkeen](images/dual-boot-4.webp)

## Omarchyn asentaminen

Käynnistä Omarchy-USB-tikulta ja käy asennusohjelma läpi kuten kohdassa [Omarchyn asentaminen](02-getting-started.md). Ainoa ero tulee sen jälkeen, kun olet valinnut levysi: saat vaihtoehdon **Free space install**. Valitse se, jotta asennusohjelma ei pyyhi koko levyä.

![Asennusohjelma, jossa on valittuna "Free space install (alongside existing data)"](images/dual-boot-5.webp)

Vahvista, että kaikki näyttää hyvältä, ja odota asennuksen valmistumista normaalisti.

![Asennusohjelma kysyy vahvistusta Omarchyn asentamiselle 50 Gt:n vapaaseen tilaan](images/dual-boot-6.webp)

## Käyttöjärjestelmän valitseminen käynnistyksessä

Se, miten valitset Omarchyn ja Windowsin välillä, riippuu käynnistyslataajastasi, pienestä ohjelmasta, joka käynnistää käyttöjärjestelmän. Suorita `omarchy boot backend` nähdäksesi, mikä sinulla on:

| Se tulostaa | Näin pääset Windowsiin |
| --- | --- |
| `systemd-boot` | Windows näkyy käynnistysvalikossa itsestään. Jos valikko ei tule näkyviin, pidä `Space`-näppäintä painettuna tietokoneen käynnistyessä. Jos Windowsia ei ole luettelossa, valitse sen sijaan Windows Boot Manager tietokoneesi omasta käynnistysvalikosta. |
| `limine` | Suorita `limine-scan` lisätäksesi Windowsin valikkoon. Paina mitä tahansa näppäintä heti Liminen käynnistyttyä avataksesi valikon. |

## BitLockerin ottaminen takaisin käyttöön

Jos otat BitLockerin myöhemmin takaisin käyttöön, käynnistä Windows tietokoneesi omasta käynnistysvalikosta Omarchyn valikon sijaan. Omarchyn valikosta käynnistettynä Windows pyytää BitLocker-palautusavaintaan.

Ja jos otat Secure Bootin käyttöön jälkeenpäin, [keskeytä BitLocker](49-security.md#windows-and-bitlocker) ennen kuin teet sen.

## Windowsin uudelleenasentaminen

Jos tämä tietokone toimitettiin Windowsin kanssa, sen tuoteavain on tallennettu laiteohjelmistoon. Suorita `omarchy windows key` tulostaaksesi sen, jotta voit aktivoida Windowsin uudelleen, jos joskus asennat sen uudelleen tähän koneeseen.
