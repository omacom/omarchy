# Kaksoiskäynnistys Windowsin kanssa

Voit asentaa Omarchyn Windowsin (tai muun käyttöjärjestelmän) rinnalle samalle asemalle ja valita niiden välillä, kun tietokone käynnistyy. Omarchy tarvitsee vain varaamatonta tilaa, jonka teet pienentämällä Windowsia. Omarchy-puoli salataan täsmälleen samalla tavalla kuin koko aseman asennuksessa, LUKSilla, Linuxin vakiolevysalauksella.

Koko homma käy neljässä vaiheessa:

1. Kytke [BitLocker](#bitlocker) pois päältä Windowsissa, jos se on päällä.
2. [Tee tilaa](#making-space-on-windows) pienentämällä Windows-osiota.
3. [Asenna Omarchy](#installing-omarchy) vapaaseen tilaan.
4. [Valitse käyttöjärjestelmäsi](#choosing-your-os-at-boot) käynnistyksen yhteydessä.

Varmuuskopioi kaikki, mitä sinulla ei ole varaa menettää, ennen kuin aloitat. Osioiden koon muuttaminen on rutiinia, mutta se on silti leikkausta asemallesi.

## BitLocker

BitLocker on Windowsin levysalaus, ja Omarchyn asennusohjelma pysähtyy, jos asema käyttää sitä edelleen. Kytke se siis ensin pois päältä:

1. Kytke Windowsissa BitLocker pois päältä levyn kaikilta asemilta kohdassa **Control Panel > BitLocker Drive Encryption**, tai kytke pois päältä **Settings > Privacy & security > Device encryption**.
2. Odota, kunnes salauksen purku on valmis, ennen kuin pienennät taltiota.

BitLockerin keskeyttäminen ei riitä tässä. (Keskeyttäminen tehdään ennen [Secure Bootin käyttöönottoa](49-security.md#windows-and-bitlocker), mikä on eri homma.)

![Windowsin asetukset, joissa Device encryption on kytketty pois päältä](images/dual-boot-7.webp)

## Tilan tekeminen Windowsissa

1. Kirjoita Käynnistä-valikkoon `disk management` ja valitse vaihtoehto **Create and format hard disk partitions**.

   ![Windowsin Käynnistä-valikossa haetaan tekstiä "disk management"](images/dual-boot-1.webp)

2. Napsauta Windows-osiota hiiren kakkospainikkeella ja valitse **Shrink Volume**.

   ![C:-osiota napsautetaan hiiren kakkospainikkeella Disk Managementissa ja valitaan Shrink Volume](images/dual-boot-2.webp)

3. Syötä määrä, jolla haluat pienentää taltiota. Tämä on tulevan Omarchy-asennuksesi koko, mukaan lukien sen käynnistysosio.

   ![Pienennä-valintaikkuna, jossa pienennettäväksi määräksi on syötetty 51200 MB](images/dual-boot-3.webp)

Kun olet valmis, sinun pitäisi nähdä jotain tämänkaltaista, jossa 50 Gt:n osio on tässä esimerkissä paikka, johon Omarchy asennetaan.

![Disk Management näyttää 50 Gt varaamatonta tilaa C:-osion jälkeen](images/dual-boot-4.webp)

## Omarchyn asentaminen

Käynnistä Omarchyn USB-tikulta ja käy asennusohjelma läpi kuten kohdassa [Omarchyn asentaminen](02-getting-started.md). Ainoa ero tulee sen jälkeen, kun valitset levysi: saat vaihtoehdon **Free space install**. Valitse se, jotta asennusohjelma ei pyyhi koko levyä.

![Asennusohjelma, jossa on valittuna "Free space install (alongside existing data)"](images/dual-boot-5.webp)

Vahvista, että kaikki näyttää hyvältä, ja odota asennuksen valmistumista tavalliseen tapaan.

![Asennusohjelma pyytää vahvistamaan Omarchyn asentamisen 50 Gt:n vapaaseen tilaan](images/dual-boot-6.webp)

## Käyttöjärjestelmän valitseminen käynnistyksen yhteydessä

Se, miten valitset Omarchyn ja Windowsin välillä, riippuu käynnistyslataajastasi, pienestä ohjelmasta, joka käynnistää käyttöjärjestelmän. Näet omasi ajamalla komennon `omarchy boot backend`:

| Se tulostaa | Näin pääset Windowsiin |
| --- | --- |
| `systemd-boot` | Windows näkyy käynnistysvalikossa itsestään. Jos valikko ei tule näkyviin, pidä `Space` pohjassa tietokoneen käynnistyessä. Jos Windowsia ei ole luettelossa, valitse sen sijaan Windows Boot Manager tietokoneesi omasta käynnistysvalikosta. |
| `limine` | Lisää Windows valikkoon ajamalla `limine-scan`. Avaa valikko painamalla mitä tahansa näppäintä heti, kun Limine käynnistyy. |

## BitLockerin kytkeminen takaisin päälle

Jos kytket BitLockerin myöhemmin takaisin päälle, käynnistä Windows tietokoneesi omasta käynnistysvalikosta Omarchyn valikon sijaan. Omarchyn valikosta käynnistettynä Windows pyytää BitLocker-palautusavaintaan.

Ja jos otat Secure Bootin käyttöön jälkeenpäin, [keskeytä BitLocker](49-security.md#windows-and-bitlocker) ennen sitä.

## Windowsin uudelleenasentaminen

Jos tämä tietokone toimitettiin Windowsin kanssa, sen tuoteavain on tallennettu laiteohjelmistoon. Tulosta se ajamalla `omarchy windows key`, jotta voit aktivoida Windowsin uudelleen, jos asennat sen joskus uudelleen tähän koneeseen.
