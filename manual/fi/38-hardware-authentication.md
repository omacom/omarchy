# Laitteistotodennus

Sinun ei tarvitse kirjoittaa salasanaasi joka kerta. Omarchy voi todentaa sinut kannettavan tietokoneesi sormenjälkianturilla tai FIDO2-turva-avaimella. Molemmat määritetään Omarchy-valikosta (`Super + Space`).

| | Sormenjälki | FIDO2-avain |
| --- | --- | --- |
| Lukituksen avaaminen lukitusnäytöltä | Kyllä | Ei |
| `sudo` terminaalissa | Kyllä | Kyllä |
| Järjestelmän valtuutuskehotteet | Kyllä | Kyllä |

### Sormenjälkitodennus

Avaa _Asennus > Suojaus > Sormenjälki_ Omarchy-valikossa. Se avaa koko näytön kokoisen sormenjäljen, joka täyttyy, kun kosketat anturia. Taustalla Omarchy asentaa sormenjälkipaketin, kerää sormenjälkesi ja vahvistaa sen.

Siitä lähtien voit käyttää sormenjälkeäsi lukituksen avaamiseen lukitusnäytöltä (jonka voit käynnistää näppäimillä `Super + Ctrl + L`), sudo-tilaan siirtymiseen ja järjestelmäkehotteiden valtuuttamiseen.

Muutama huomioitava asia:

- Kun lukitusnäyttö on sammuttanut näytön, anturi lepää virran säästämiseksi, joten herätä näyttö millä tahansa näppäimellä tai kosketuslevyllä ennen sen koskettamista.
- Kun kannettavan tietokoneen kansi on kiinni, sormenjälkikehote ohitetaan automaattisesti, joten siirryt suoraan salasanakehotteeseen sen sijaan, että odottaisit anturia, johon et pääse käsiksi.
- Jos sinun täytyy muuten työskennellä ulkoisella näppäimistöllä, jossa ei ole anturia, paina `Ctrl + C`, kun `sudo` pyytää sormenjälkeäsi.

Poista sormenjälkitodennus valitsemalla _Poista > Suojaus > Sormenjälki_.

### FIDO2-todennus

Jos käytät FIDO2-laitetta, määritä se valitsemalla _Asennus > Suojaus > Fido2_. Se kattaa `sudo`-kehotteet ja järjestelmän valtuutuskehotteet, mutta ei tietokoneen lukituksen avaamista.

Poista se valitsemalla _Poista > Suojaus > Fido2_.
