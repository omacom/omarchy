# Laitteistotodennus

Sinun ei tarvitse kirjoittaa salasanaasi joka kerta. Omarchy voi todentaa sinut kannettavasi sormenjälkitunnistimella tai FIDO2-suojausavaimella. Molemmat otetaan käyttöön Omarchy-valikosta (`Super + Space`).

| | Sormenjälki | FIDO2-avain |
| --- | --- | --- |
| Lukituksen avaaminen lukitusnäytöltä | Kyllä | Ei |
| `sudo` terminaalissa | Kyllä | Kyllä |
| Järjestelmän valtuutuskehotteet | Kyllä | Kyllä |

### Sormenjälkitunnistautuminen

Suorita Omarchy-valikossa _Asetukset > Tietoturva > Sormenjälki_. Se avaa koko näytön kokoisen sormenjäljen, joka täyttyy, kun kosketat tunnistinta. Taustalla Omarchy asentaa sormenjälkipaketin, kerää jälkesi ja vahvistaa sen.

Siitä lähtien voit käyttää sormenjälkeäsi lukituksen avaamiseen lukitusnäytöltä (jonka saat esiin näppäimillä `Super + Ctrl + L`), sudon käyttöön ja järjestelmän kehotteiden valtuuttamiseen.

Muutama asia, jotka on hyvä tietää:

- Kun lukitusnäyttö on sammuttanut näytön, tunnistin lepää säästääkseen virtaa, joten herätä näyttö millä tahansa näppäimellä tai kosketuslevyä koskettamalla, ennen kuin kosketat sitä.
- Kun kannettavan kansi on suljettu, sormenjälkikehote ohitetaan automaattisesti, joten siirryt suoraan salasanakehotteeseen sen sijaan, että odottaisit tunnistinta, johon et pääse käsiksi.
- Jos sinun on muuten työskenneltävä ulkoisella näppäimistöllä, jossa ei ole tunnistinta, paina `Ctrl + C`, kun `sudo` pyytää sormenjälkeäsi.

Poista sormenjälkitunnistautuminen valinnalla _Poista > Tietoturva > Sormenjälki_.

### FIDO2-tunnistautuminen

Jos käytät FIDO2-laitetta, ota se käyttöön valinnalla _Asetukset > Tietoturva > Suojausavain_. Se kattaa `sudo`-komennon ja järjestelmän valtuutuskehotteet, mutta ei tietokoneen lukituksen avaamista.

Poista se valinnalla _Poista > Tietoturva > Suojausavain_.
