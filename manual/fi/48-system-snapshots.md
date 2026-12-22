# Järjestelmän tilannekuvat

Tilannekuva on tallennettu kopio järjestelmästäsi, johon voit käynnistää takaisin, kun jotain menee rikki. Omarchy ottaa sellaisen automaattisesti ennen jokaista päivitystä, joten huono päivitys ei ole koskaan enempää kuin yhden uudelleenkäynnistyksen päässä peruuttamisesta. Voit ottaa omasi milloin tahansa komennolla `omarchy snapshot create`.

Tilannekuva kattaa järjestelmän, ei omia tiedostojasi. Se tuo takaisin juuritiedostojärjestelmän, jossa käyttöjärjestelmä ja sen paketit sijaitsevat, mutta ei `/home`-hakemistoa. Se on siis korjaus rikkinäiseen järjestelmäpäivitykseen eikä keino palauttaa kadonneita henkilökohtaisia tiedostoja. Niitä varten tarvitset oman varmuuskopiosi: katso [tilannekuvat eivät ole varmuuskopioita](#snapshots-are-not-backups).

## Mikä käynnistyslataaja sinulla on?

Käynnistyslataaja on pieni ohjelma, joka käynnistää Omarchyn, kun kone käynnistetään, ja siellä tilannekuvat myös listataan käynnistyksen yhteydessä. Omarchy käyttää toista kahdesta, ja vaiheet eroavat toisistaan. Aja `omarchy boot backend` nähdäksesi, kumpi sinulla on:

| Se tulostaa | Sinulla on | Löytyy |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Uudet UEFI-asennukset |
| `limine` | Limine | Vanhemmat asennukset, BIOS-koneet ja Intel Macit |

## Kun käytössä on systemd-boot

1. **Käynnistä tilannekuvaan.** Valitse Omarchy-valikosta (`Super + Space`) _System > Snapshots_ ja valitse tilannekuva, johon haluat käynnistää. Kone käynnistyy siihen uudelleen yhden kerran. Jos järjestelmä ei käynnisty niin pitkälle, pidä `Space` pohjassa koneen käynnistyessä nähdäksesi käynnistysvalikon, jossa jokainen tilannekuva on listattuna uusimmasta vanhimpaan Omarchy-versionsa ja päivämääränsä kanssa.
2. **Kokeile sitä.** Tilannekuva käynnistyy päällään väliaikainen kerros, joten voit käyttää sitä normaalisti, mutta kaikki tekemäsi muutokset katoavat seuraavassa uudelleenkäynnistyksessä.
3. **Tee siitä järjestelmäsi.** Napsauta ilmoitusta, joka ilmestyy kirjautuessasi sisään, valitse _System > Snapshots > Restore This Snapshot_ tai aja `omarchy snapshot restore`. Palautus tapahtuu koneen käynnistyessä uudelleen.

Järjestelmä sellaisena kuin se oli ennen palautusta säilyy käynnistysvalikossa nimellä _Before restore_, ja `omarchy snapshot restore backup` palauttaa sen takaisin.

Päätteestä:

| Komento | Mitä se tekee |
| --- | --- |
| `omarchy snapshot list` | Listaa tilannekuvat, joihin voit käynnistää |
| `omarchy snapshot boot 12` | Käynnistää uudelleen tilannekuvaan 12 yhden kerran |
| `omarchy snapshot restore 12` | Tekee tilannekuvasta 12 järjestelmän seuraavassa uudelleenkäynnistyksessä |
| `omarchy snapshot restore --cancel` | Muuttaa mielesi ennen kyseistä uudelleenkäynnistystä |

## Kun käytössä on Limine

1. **Avaa käynnistysvalikko.** Se pysyy oletuksena piilossa, joten paina mitä tahansa näppäintä heti Limine käynnistyessä tuodaksesi sen esiin.
2. **Käynnistä tilannekuvaan.** Valitse tilannekuva, johon haluat käynnistää, päivämäärän ja version perusteella. Omarchyn versio tilannekuvan ottohetkellä näkyy vasemmassa alakulmassa.

![Liminen käynnistysvalikko, jossa on luettelo päivämäärällä merkittyjä tilannekuvia Omarchyn alla](images/snapshots-bootloader.webp)

3. **Tee siitä järjestelmäsi.** Kun olet kirjautunut sisään, esiin ponnahtaa ilmoitus, joka kertoo sinun olevan käynnistettävässä tilannekuvassa. Aloita palautus napsauttamalla sitä tai aja `omarchy snapshot restore`.

![Ilmoitus, jossa sanotaan sinun olevan tilannekuvassa ja että se kannattaa palauttaa ennen uudelleenkäynnistystä](images/snapshots-restore.webp)

Limine-asennus siirtyy systemd-bootiin, kun ajat _Setup > Security > Secure Boot_ (katso [Secure Boot](49-security.md#secure-boot)). Siirtoa ei voi peruuttaa, ja se poistaa ennen sitä otetut tilannekuvat, joten varmista ensin, ettet tarvitse niistä mitään.

## Mihin palautus ei koske

Koska `/home`-hakemistoa ei palauteta, kaksi asiaa voi yllättää sinut palautuksen jälkeen:

- **`~/.config`-hakemistosi säilytetään sellaisenaan.** Jos palaat sellaisen kirjaston tai sovelluksen aiempaan versioon, joka tallentaa asetustiedostonsa uudemmassa muodossa, joudut selvittämään asian käsin itse.
- **Myös Omarchyn kirjanpito siitä, mitkä migraatiot on ajettu, säilytetään.** Se sijaitsee kotihakemistossasi, joten tilannekuvan ottamisen jälkeen ajetut migraatiot pysyvät merkittyinä tehdyiksi, vaikka niiden juuritiedostojärjestelmään tekemät muutokset on peruttu, eikä seuraava `omarchy update` aja niitä uudelleen. Jos siis päivität uudelleen palautuksen jälkeen ja jotain, minkä aiempi päivitys oli pystyttänyt, puuttuu edelleen, se on todennäköinen syy.

## Tilannekuvat eivät ole varmuuskopioita

Tilannekuvat suojaavat järjestelmää, eivät työtäsi. Ne eivät sisällä kotihakemistoasi, ja ne sijaitsevat samalla asemalla kuin kaikki muukin, joten ne eivät voi tuoda takaisin poistamaasi tiedostoa, ja ne ovat poissa, jos asema hajoaa tai kannettava varastetaan. Omarchy ei varmuuskopioi tiedostojasi puolestasi. Sinun on valittava tapa ja otettava se käyttöön.

Kaikki säilyttämisen arvoinen on kotihakemistossasi: asiakirjasi, kuvasi ja projektisi, asetuksesi hakemistossa `~/.config` ja avaimesi hakemistossa `~/.ssh`. Kolme helppoa tapaa pitää toinen kopio:

- **Synkronoi pilveen.** Asenna Dropbox valinnalla _Install > Service > Dropbox_ ja säilytä asiakirjasi sen kansiossa. Katso [kaupalliset sovellukset ja palvelut](22-commercial-apps-services.md).
- **Kopioi ulkoiselle asemalle.** Kytke se ja tarkista, missä se näkyy Files-sovelluksessa. Jos se liitetään polkuun `/run/media/$USER/Backup`, aja `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Myöhemmät ajot kopioivat muuttuneet tiedostot ja säilyttävät tiedostot, jotka olet poistanut kannettavalta. Käytä salattua asemaa, jos kopioit arkaluonteisia tiedostoja, kuten SSH-avaimia.
- **Kopioi toiselle koneelle.** Sama `rsync` toimii SSH:n kautta: `rsync -a ~/Work/ nas:Work/`. Kansiolle, jonka haluat peilattavan jatkuvasti työskentelysi aikana, katso `rsw` kohdassa [komentotulkin funktiot](28-shell-functions.md).

Koodi on turvallisinta työnnettynä git-etävarastoon. Katso, mitkä asetustiedostot ovat sinun säilytettäviäsi, kohdasta [dotfiles](44-dotfiles.md).

Valitsitpa minkä tahansa, varmuuskopio, joka kulkee samassa laukussa kuin kannettava, kattaa vain puolet siitä, mikä voi mennä pieleen.
