# Yleiset hienosäädöt

Nämä ovat pieniä muutoksia, joita ihmiset tekevät useimmin Omarchyn ulkoasuun. Tietoa siitä, missä määritystiedostot sijaitsevat ja miten ne toimivat, on kohdassa [määritystiedostot](44-dotfiles.md).

Joskus järjestelmäpäivityksen on palautettava määritys alkuperäiseen tilaansa. Jos näin tapahtuu, muutoksiasi ei menetetä, vaan ne siirretään alkuperäisen tiedoston viereen `.bak.<timestamp>`-tiedostoon.

Jos sotket jotakin, voit palauttaa yksittäisen määrityksen Omarchy-valikon kohdasta _Päivitys > Määritys_ (`Super + Space`). Jos sotket _todella_ kaiken, katso [oletusasetusten palauttaminen](44-dotfiles.md#resetting-to-the-defaults).

### Näytä kaikki ilmaisinalueen kuvakkeet koko ajan

Oletuksena ilmaisinalueen kuvakkeet, kuten Dropbox, 1Password tai Steam, ovat piilossa yläpalkin ilmaisinalueen laajennusnuolen takana, joka paljastaa ne, kun viet osoittimen sen päälle. Jos haluat niiden olevan näkyvissä koko ajan, napsauta laajennusnuolta hiiren oikealla painikkeella avataksesi ilmaisinalueen kuvakkeiden hallinnan ja kiinnitä sitten kuvakkeet, jotka haluat pitää näkyvissä. Voit myös piilottaa ne, joita et halua koskaan nähdä.

### Pyöristetyt ikkunan kulmat

Omarchyn oletusmuotoilussa kulmat ovat teräviä, mutta jos haluat pehmentää sitä hieman, valitse Omarchy-valikosta _Ulkoasu > Ikkunat > Ikkunan kulmat > Pyöristetyt kulmat_ tai suorita `omarchy hyprland corners rounded`. _Teeman kulmat_ palauttaa takaisin sen, mitä teema käyttää.

Jos haluat valita oman säteen, pysy kohdassa _Teeman kulmat_ (`omarchy hyprland corners theme`), koska Pyöristetyt ja Terävät latautuvat määrityksesi jälkeen ja ohittavat sen. Poista sitten pyöristyksen kommentointi tiedostossa `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Poista ikkunavälit

Kannettavien tietokoneiden näytöillä jotkut eivät halua tuhlata yhtään pikseliä ikkunaväleihin (tai edes yläpalkkiin, jonka voit ottaa pois käytöstä näppäimillä `Super + Shift + Space`). Poista kaikki välit ja reunat käytöstä Omarchy-valikon kohdasta _Ulkoasu > Ikkunat > Ikkunavälit pois_ tai näppäimillä `Super + Shift + Backspace`. Ne pysyvät poissa käytöstä, kunnes otat ne takaisin käyttöön.

### Näkemisen helpottaminen

Omarchyssa on kourallinen asetuksia tilanteisiin, joissa näyttöä on vaikea lukea tai se on liian rauhaton:

- **Zoomaa koko näyttöä.** `Super + Ctrl + Z` zoomaa osoittimen kohdalle, ja näkymä seuraa osoitinta liikkuessasi. Paina sitä uudelleen zoomataksesi lisää ja `Super + Ctrl + Alt + Z` zoomataksesi kokonaan takaisin ulos.
- **Suurempi teksti kaikkialla.** Yläpalkin näyttöpaneelissa on tekstin koko -asetus, joka skaalaa tekstiä Omarchyn omissa valikoissa ja paneeleissa, sovelluksissa ja terminaaleissa tekemättä kaikesta muusta suurempaa. `omarchy display text size 16` tekee sen terminaalista ja `omarchy display text size reset` palauttaa takaisin.
- **Kaikki suurempana.** `Super + /` kasvattaa näytön skaalausta askel kerrallaan ja `Super + Alt + /` pienentää sitä. Katso [näytöt](34-monitors.md).
- **Ei liikettä.** _Ulkoasu > Animaatiot pois_ Omarchy-valikossa poistaa käytöstä animaatiot, sumennuksen ja varjot.
- **Läpinäkymättömät ikkunat.** _Ulkoasu > Ikkunat > Ikkunan läpinäkyvyys > Läpinäkymättömät ikkunat_ estää mitään näkymästä läpi sen takaa, mitä olet lukemassa.
- **Sanelu kirjoittamisen sijaan.** Pidä `Right Alt` painettuna ja puhu. Katso [sanelu](15-text-extraction-dictation.md).

Omarchyn mukana ei tule näytönlukijaa, näyttönäppäimistöä eikä tahmeita näppäimiä.
