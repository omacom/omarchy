# Järjestelmän tilannekuvat

Tilannekuva on tallennettu kopio järjestelmästäsi, johon voit käynnistää takaisin, kun jotain menee rikki. Omarchy ottaa sellaisen automaattisesti ennen jokaista päivitystä, joten huono päivitys on aina vain yhden uudelleenkäynnistyksen päässä sen perumisesta. Voit ottaa omasi milloin tahansa komennolla `omarchy snapshot create`.

Tilannekuva kattaa järjestelmän, ei omia tiedostojasi. Se palauttaa juuritiedostojärjestelmän, jossa käyttöjärjestelmä ja sen paketit sijaitsevat, mutta ei hakemistoa `/home`. Se on siis korjaus rikkinäiseen järjestelmäpäivitykseen, ei tapa palauttaa kadonneita henkilökohtaisia tiedostoja. Niitä varten tarvitset oman varmuuskopion: katso [tilannekuvat eivät ole varmuuskopioita](#snapshots-are-not-backups).

## Kumpi käynnistyslataaja sinulla on?

Käynnistyslataaja on pieni ohjelma, joka käynnistää Omarchyn, kun kone käynnistetään, ja siellä myös tilannekuvat luetellaan käynnistyksen yhteydessä. Omarchy käyttää toista kahdesta, ja vaiheet eroavat toisistaan. Aja `omarchy boot backend` nähdäksesi, kumpi sinulla on:

| Se tulostaa | Sinulla on | Löytyy |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Uudet UEFI-asennukset |
| `limine` | Limine | Vanhemmat asennukset, BIOS-koneet ja Intel Macit |

## systemd-bootin kanssa

1. **Käynnistä tilannekuvaan.** Valitse Omarchy-valikosta (`Super + Space`) _Järjestelmä > Tilannekuvat_ ja valitse tilannekuva, johon haluat käynnistää. Kone käynnistyy siihen kerran. Jos järjestelmä ei käynnisty niin pitkälle, pidä `Space` pohjassa koneen käynnistyessä nähdäksesi käynnistysvalikon, jossa jokainen tilannekuva on lueteltu uusimmasta vanhimpaan Omarchy-versionsa ja päivämääränsä kanssa.
2. **Kokeile sitä.** Tilannekuva käynnistyy niin, että sen päällä on väliaikainen kerros, joten voit käyttää sitä normaalisti, mutta kaikki tekemäsi muutokset katoavat seuraavassa uudelleenkäynnistyksessä.
3. **Tee siitä järjestelmäsi.** Napsauta ilmoitusta, joka tulee näkyviin kirjautuessasi sisään, valitse _Järjestelmä > Tilannekuvat > Palauta tämä tilannekuva_ tai aja `omarchy snapshot restore`. Palautus tapahtuu, kun kone käynnistyy uudelleen.

Järjestelmä sellaisena kuin se oli ennen palautusta pysyy käynnistysvalikossa nimellä _Before restore_, ja `omarchy snapshot restore backup` palauttaa sen takaisin.

Päätteestä:

| Komento | Mitä se tekee |
| --- | --- |
| `omarchy snapshot list` | Luettelee tilannekuvat, joihin voit käynnistää |
| `omarchy snapshot boot 12` | Käynnistyy uudelleen tilannekuvaan 12 kerran |
| `omarchy snapshot restore 12` | Tekee tilannekuvasta 12 järjestelmän seuraavassa uudelleenkäynnistyksessä |
| `omarchy snapshot restore --cancel` | Peruu aikeesi ennen tuota uudelleenkäynnistystä |

## Limine kanssa

1. **Avaa käynnistysvalikko.** Se pysyy oletuksena piilossa, joten paina mitä tahansa näppäintä heti, kun Limine käynnistyy, saadaksesi sen näkyviin.
2. **Käynnistä tilannekuvaan.** Valitse tilannekuva, johon haluat käynnistää, päivämäärän ja version perusteella. Omarchyn versio tilannekuvan ottohetkellä näytetään vasemmassa alakulmassa.

   ![Limine käynnistysvalikko, jossa on luettelo päivätyistä tilannekuvista Omarchyn alla](images/snapshots-bootloader.webp)

3. **Tee siitä järjestelmäsi.** Kun olet kirjautunut sisään, näkyviin tulee ilmoitus, joka kertoo, että olet käynnistettävässä tilannekuvassa. Aloita palautus napsauttamalla sitä tai aja `omarchy snapshot restore`.

   ![Ilmoitus, jossa sanotaan, että olet tilannekuvassa ja se kannattaa palauttaa ennen uudelleenkäynnistystä](images/snapshots-restore.webp)

Limine-asennus siirtyy systemd-bootiin, kun ajat _Asennus > Tietoturva > Secure Boot_ (katso [Secure Boot](49-security.md#secure-boot)). Tuota siirtoa ei voi perua, ja se poistaa ennen sitä otetut tilannekuvat, joten varmista ensin, ettet tarvitse mitään niistä.

## Mitä palautus ei koske

Koska hakemistoa `/home` ei palauteta, kaksi asiaa voi yllättää sinut palautuksen jälkeen:

- **`~/.config`-hakemistosi säilyy sellaisenaan.** Jos palaat kirjaston tai sovelluksen aikaisempaan versioon, joka tallentaa määritystiedostonsa uudemmassa muodossa, sinun on selvitettävä se käsin.
- **Myös Omarchyn tieto siitä, mitkä migraatiot on ajettu, säilyy.** Se sijaitsee kotihakemistossasi, joten tilannekuvan ottamisen jälkeen ajetut migraatiot pysyvät merkittyinä tehdyiksi, vaikka niiden juuritiedostojärjestelmään tekemät muutokset on peruttu, eikä seuraava `omarchy update` aja niitä uudelleen. Jos siis päivität uudelleen palautuksen jälkeen ja jotain, minkä aikaisempi päivitys oli asentanut, puuttuu edelleen, se on todennäköinen syy.

## Tilannekuvat eivät ole varmuuskopioita

Tilannekuvat suojaavat järjestelmää, eivät työtäsi. Ne eivät sisällä kotihakemistoasi, ja ne sijaitsevat samalla asemalla kuin kaikki muu, joten ne eivät voi palauttaa poistamaasi tiedostoa, ja ne katoavat, jos asema hajoaa tai kannettava varastetaan. Omarchy ei varmuuskopioi tiedostojasi puolestasi. Sinun on valittava tapa ja otettava se käyttöön.

Säilyttämisen arvoiset asiat ovat kaikki kotihakemistossasi: asiakirjasi, kuvasi ja projektisi, asetuksesi hakemistossa `~/.config` ja avaimesi hakemistossa `~/.ssh`. Kolme helppoa tapaa säilyttää toinen kopio:

- **Synkronoi pilveen.** Asenna Dropbox kohdasta _Asenna > Palvelu > Dropbox_ ja pidä asiakirjasi sen kansiossa. Katso [kaupalliset sovellukset ja palvelut](22-commercial-apps-services.md).
- **Kopioi ulkoiselle asemalle.** Kytke se ja tarkista, missä se näkyy Filesissa. Jos se liitetään polkuun `/run/media/$USER/Backup`, aja `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Myöhemmät ajot kopioivat muuttuneet tiedostot ja säilyttävät tiedostot, jotka olet poistanut kannettavalta. Käytä salattua asemaa, jos kopioit arkaluonteisia tiedostoja, kuten SSH-avaimia.
- **Kopioi toiselle koneelle.** Sama `rsync` toimii SSH:n yli: `rsync -a ~/Work/ nas:Work/`. Kansioon, jonka haluat peilattavan jatkuvasti työskennellessäsi, katso `rsw` kohdassa [komentotulkin funktiot](28-shell-functions.md).

Koodi on turvallisimmillaan työnnettynä git-etävarastoon. Katso, mitkä asetustiedostot ovat sinun säilytettäviäsi, kohdasta [dotfiles](44-dotfiles.md).

Valitsitpa minkä tahansa, varmuuskopio, joka on samassa laukussa kuin kannettava, kattaa vain puolet siitä, mikä voi mennä pieleen.
