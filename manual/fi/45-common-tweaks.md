# Yleiset säädöt

Nämä ovat pieniä muutoksia, joita ihmiset tekevät Omarchyyn useimmin. Tietoa siitä, missä asetustiedostot sijaitsevat ja miten ne toimivat, löydät kohdasta [asetustiedostot](44-dotfiles.md).

Joskus järjestelmäpäivityksen on palautettava asetustiedosto alkuperäiseen tilaansa. Jos näin käy, muutoksesi eivät katoa, vaan ne siirretään alkuperäisen tiedoston viereen `.bak.<timestamp>`-tiedostoon.

Jos sotket jotakin, voit palauttaa yksittäisen asetustiedoston Omarchy-valikon kohdasta _Update > Config_ (`Super + Space`). Jos sotket _todella_ kaiken, katso [oletusasetusten palauttaminen](44-dotfiles.md#resetting-to-the-defaults).

### Näytä kaikki ilmaisinalueen kuvakkeet koko ajan

Oletuksena ilmaisinalueen kuvakkeet, kuten Dropbox, 1Password tai Steam, ovat piilossa yläpalkin ilmaisinalueen laajennusnuolen takana, joka paljastaa ne, kun viet osoittimen sen päälle. Jos haluat niiden olevan esillä koko ajan, napsauta laajennusnuolta hiiren oikealla painikkeella avataksesi ilmaisinalueen kuvakkeiden hallinnan ja kiinnitä sitten kuvakkeet, jotka haluat pitää näkyvissä. Voit myös piilottaa ne, joita et halua koskaan nähdä.

### Pyöristetyt ikkunoiden kulmat

Omarchyn oletusulkoasu käyttää teräviä kulmia, mutta jos haluat pehmentää sitä hieman, valitse Omarchy-valikosta _Appearance > Windows > Corners > Rounded_ tai suorita `omarchy hyprland corners rounded`. _Theme_ palaa siihen, mitä teema käyttää.

Jos haluat valita oman säteen, pysy valinnassa _Theme_ (`omarchy hyprland corners theme`), koska Rounded ja Sharp latautuvat asetustesi jälkeen ja ohittavat ne. Poista sitten pyöristyksen kommentointi tiedostossa `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Poista ikkunoiden välit

Kannettavan tietokoneen näytöllä jotkut eivät halua tuhlata yhtään pikseliä ikkunoiden väleihin (tai edes yläpalkkiin, jonka voit kytkeä pois painamalla `Super + Shift + Space`). Kytke kaikki välit ja reunat pois Omarchy-valikon kohdasta _Appearance > Windows > Gaps Off_ tai painamalla `Super + Shift + Backspace`. Ne pysyvät pois päältä, kunnes kytket ne takaisin päälle.

### Tee asioista helpommin nähtäviä

Omarchyssa on muutama asetus tilanteisiin, joissa näyttöä on vaikea lukea tai se on liian rauhaton:

- **Zooma koko näyttöä.** `Super + Ctrl + Z` zoomaa osoittimen kohdalle, ja näkymä seuraa osoitinta liikkuessasi. Paina sitä uudelleen zoomataksesi lisää ja `Super + Ctrl + Alt + Z` zoomataksesi kokonaan takaisin ulos.
- **Suurempi teksti kaikkialla.** Yläpalkin näyttöpaneelissa on tekstin koko -asetus, joka skaalaa tekstiä Omarchyn omissa valikoissa ja paneeleissa, sovelluksissa ja päätteissä tekemättä kaikesta muusta suurempaa. `omarchy display text size 16` tekee sen päätteestä, ja `omarchy display text size reset` palauttaa aiemman.
- **Kaikki suurempana.** `Super + /` lisää näytön skaalausta portaittain ja `Super + Alt + /` vähentää sitä. Katso [näytöt](34-monitors.md).
- **Ei liikettä.** Omarchy-valikon _Appearance > Animations Off_ kytkee pois animaatiot, sumennuksen ja varjot.
- **Läpinäkymättömät ikkunat.** _Appearance > Windows > Opacity > Opaque_ estää mitään näkymästä sen takaa, mitä luet.
- **Sanelu kirjoittamisen sijaan.** Pidä `Right Alt` painettuna ja puhu. Katso [sanelu](15-text-extraction-dictation.md).

Omarchyn mukana ei tule ruudunlukijaa, näyttönäppäimistöä eikä pohjaan jääviä näppäimiä.

### Kieli ja alue

Omarchy puhuu 50 kieltä, sama valikoima kuin omarchy.org, ja englanti on oletus. Vaihtaaksesi avaa Omarchy-valikko ja siirry kohtaan _Setup > Region > Language_ tai suorita päätteessä `omarchy language <code>` (`omarchy language list` näyttää koodit). Valikko, työpöytä ja Omarchyn omat ilmoitukset vaihtavat kielen välittömästi, ja jokainen sen jälkeen avaamasi sovellus seuraa mukana. Jo auki olleet sovellukset vaihtavat, kun käynnistät ne uudelleen.

![Omarchy-valikko vaihtamassa englannin, katalaanin, kreikan, puolan ja sinhalan välillä](images/language-menu.webp)

Jos haluat säilyttää kielen mutta kirjoittaa päivämäärät, kellonajat, luvut, rahasummat, yksiköt ja paperikoot toisen alueen tavalla (esimerkiksi englanti eurooppalaisilla päivämäärillä ja 24 tunnin kellolla), valitse alue kohdasta _Setup > Region > Formats_, jossa jokaisen valinnan kohdalla näkyy esimerkki, tai suorita `omarchy region formats <code>` (`omarchy region formats list` näyttää koodit). _Same as language_ palaa kielen omiin muotoihin. Kielen vaihdon tavoin se koskee sovelluksia, jotka avaat sen jälkeen.

Omarchyssa on kaksi painosta. Kiina-painoksessa on Omarchyn Kiina-peilit (palvelimet, joilta päivitykset ladataan) ja sovellukset, jotka toimivat Manner-Kiinassa estettyjen sovellusten sijaan, omine pikanäppäimineen. Maailmanlaajuinen painos on kaikki muu. Asennusohjelma valitsee Kiina-painoksen Manner-Kiinan aikavyöhykkeen perusteella.

Vaihtaaksesi valitse _China_ tai _Global_ kohdasta _Setup > Region > Edition_ tai suorita `omarchy region set cn` tai `omarchy region set global`. Se lisää painoksen sovellukset ja pikanäppäimet ja päivittää järjestelmän sen peileistä heti; kehittäjätyökalut, kuten npm, pip ja Go, seuraavat seuraavan uudelleenkäynnistyksesi jälkeen.
