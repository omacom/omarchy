# Yleiset säädöt

Nämä ovat pieniä muutoksia, joita ihmiset tekevät useimmin Omarchyn ulkonäköön. Tietoa siitä, missä asetustiedostot sijaitsevat ja miten ne toimivat, löydät kohdasta [asetustiedostot](44-dotfiles.md).

Toisinaan järjestelmäpäivityksen on palautettava asetustiedosto alkuperäiseen tilaansa. Jos näin käy, muutoksesi eivät katoa, vaan ne tallennetaan alkuperäisen tiedoston viereen `.bak.<timestamp>`-tiedostoon.

Jos mokaat jotain, voit palauttaa yksittäisen asetustiedoston Omarchy-valikon kohdasta _Update > Config_ (`Super + Space`). Jos mokaat _todella_ kaiken, katso [oletusasetusten palauttaminen](44-dotfiles.md#resetting-to-the-defaults).

### Näytä kaikki ilmaisinalueen kuvakkeet koko ajan

Oletuksena ilmaisinalueen kuvakkeet, kuten Dropbox, 1Password ja Steam, ovat piilossa yläpalkissa olevan ilmaisinalueen laajennusnuolen takana, joka paljastaa ne, kun viet osoittimen sen päälle. Jos haluat niiden olevan esillä koko ajan, napsauta laajennusnuolta hiiren oikealla painikkeella avataksesi ilmaisinalueen kuvakkeiden hallinnan ja kiinnitä sitten kuvakkeet, joiden haluat pysyvän näkyvissä. Voit myös piilottaa ne, joita et halua koskaan nähdä.

### Pyöristetyt ikkunoiden kulmat

Omarchyn oletusilmeessä kulmat ovat teräviä, mutta jos haluat pehmentää sitä hieman, valitse Omarchy-valikosta _Appearance > Windows > Corners > Rounded_ tai suorita `omarchy hyprland corners rounded`. _Theme_ palauttaa käyttöön sen, mitä teema käyttää.

Jos haluat valita oman säteesi, pysy asetuksessa _Theme_ (`omarchy hyprland corners theme`), sillä Rounded ja Sharp latautuvat oman asetuksesi jälkeen ja ohittavat sen. Poista sitten pyöristyksen kommentointi tiedostossa `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Poista ikkunoiden välit

Kannettavien tietokoneiden näytöillä jotkut eivät halua tuhlata yhtäkään pikseliä ikkunoiden väleihin (tai edes yläpalkkiin, jonka voit kytkeä pois päältä näppäimillä `Super + Shift + Space`). Poista kaikki välit ja reunukset käytöstä Omarchy-valikon kohdasta _Appearance > Windows > Gaps Off_ tai näppäimillä `Super + Shift + Backspace`. Ne pysyvät pois päältä, kunnes kytket ne takaisin päälle.

### Asioiden tekeminen helpommin nähtäviksi

Omarchyssa on kourallinen asetuksia tilanteisiin, joissa näyttöä on vaikea lukea tai se on liian rauhaton:

- **Zoomaa koko näyttöä.** `Super + Ctrl + Z` lähentää näkymää osoittimen kohdalta, ja näkymä seuraa osoitinta, kun liikutat sitä. Paina sitä uudelleen lähentääksesi lisää ja `Super + Ctrl + Alt + Z` loitontaaksesi näkymän kokonaan takaisin.
- **Suurempi teksti kaikkialla.** Yläpalkin näyttöpaneelissa on tekstin koon asetus, joka skaalaa tekstiä Omarchyn omissa valikoissa ja paneeleissa, sovelluksissa ja terminaaleissa tekemättä kaikesta muusta suurempaa. `omarchy display text size 16` tekee sen terminaalista, ja `omarchy display text size reset` palauttaa sen ennalleen.
- **Kaikki suurempana.** `Super + /` lisää näytön skaalausta portaittain ja `Super + Alt + /` pienentää sitä portaittain. Katso [näytöt](34-monitors.md).
- **Ei liikettä.** Omarchy-valikon _Appearance > Animations Off_ poistaa käytöstä animaatiot, sumennuksen ja varjot.
- **Läpinäkymättömät ikkunat.** _Appearance > Windows > Opacity > Opaque_ estää mitään näkymästä sen takaa, mitä olet lukemassa.
- **Sanelu kirjoittamisen sijaan.** Pidä `Right Alt` painettuna ja puhu. Katso [sanelu](15-text-extraction-dictation.md).

Omarchyn mukana ei tule näytönlukijaa, näyttönäppäimistöä tai tahmeita näppäimiä.
