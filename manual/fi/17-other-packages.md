# Ohjelmistojen asentaminen ja poistaminen

Omarchy perustuu Archiin, jossa on hämmästyttävä määrä ohjelmistoja paketoituna ja asennusvalmiina. Lähteitä on kaksi: viralliset Arch-pakettivarastot ja Arch User Repository (AUR), johon yhteisö paketoi lähes kaiken muun.

Kaikki hoituu Omarchy-valikon kautta (`Super + Space`):

| Haluat | Valikko | Terminaali |
| --- | --- | --- |
| Asentaa virallisen paketin | _Asenna > Paketti_ | `omarchy pkg add [package]` |
| Asentaa AUR:sta | _Asenna > AUR_ | |
| Poistaa paketin | _Poista > Paketti_ | `omarchy pkg drop [package]` |

Jokainen valikon kohta avaa pakettien luettelon ja suodattaa sitä sumeasti kirjoittaessasi. Sovellusruudukossa näkyvän sovelluksen poistamiseen on nopeampi tapa: katso [sovelluksen poistaminen](#uninstalling-an-app). Paketin poistaminen poistaa myös sen asentamat järjestelmänlaajuiset määritystiedostot ja kaikki automaattisesti asennetut riippuvuudet, joita mikään muu paketti ei tarvitse. Omat asetuksesi sille kotihakemistossasi säilyvät.

Muista vain, ettei Arch-tiimi tarkista AUR:ia. Se on kuin RubyGems tai npm. Kuka tahansa voi julkaista siellä.

_Asenna_-valikossa on myös yhden napsautuksen asennusohjelmat yleisimmille valinnoille, Omarchyyn sopiviksi määritettyinä: katso [selaimet](18-browsers.md), [kehitystyökalut](31-development-tools.md), [tekoäly](32-ai.md), [kaupalliset sovellukset ja palvelut](22-commercial-apps-services.md), [verkkosovellukset](19-web-apps.md) ja [pelaaminen](23-gaming.md). Jos haluat siivota pois ohjelmistot, jotka tulivat Omarchyn mukana, katso [UKK](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy ei asenna Flatpakia valmiiksi, koska lähes kaikki on jo saatavilla Arch- tai AUR-pakettina, ja ne pysyvät ajan tasalla samalla päivityksellä kuin muu järjestelmä. Mutta jotkin sovellukset ovat saatavilla vain Flatpakina, ja sen lisääminen vaatii yhden komennon:

```
omarchy install flatpak
```

Sen jälkeen `flatpak install` toimii kuten kaikkialla muuallakin, ja sovellukset näkyvät Omarchy-valikossa ja sovellusruudukossa kaiken muun rinnalla. Omarchyn omat päivitykset eivät koske niitä, joten aja `flatpak update` itse silloin tällöin. NVIDIA GeForce NOW, joka löytyy kohdasta _Asenna > Pelaaminen_, tulee Flatpakina ja hoitaa tämän asennuksen puolestasi.

## AppImages

AppImage on yksittäinen tiedosto, joka on koko sovellus. Mitään ei tarvitse asentaa: tee siitä suoritettava ja aja se.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Jos se valittaa FUSEsta, aja se lisäämällä `--appimage-extract-and-run`, tai asenna puuttuva palanen komennolla `omarchy pkg add fuse2`.

Se ei näy Omarchy-valikossa eikä sovellusruudukossa, ja se päivittää itsensä tai ei päivity lainkaan. Jos sama sovellus on AUR:ssa, se on yleensä parempi reitti.

## Sovelluksen poistaminen

Nopein tapa poistaa sovellus on sovellusruudukosta (`Super + Alt + Space`): napsauta sovellusta hiiren oikealla painikkeella tai valitse se ja paina `Delete`. Se toimii riippumatta siitä, tuliko se paketista, Flatpakista vai onko se yksi [verkkosovelluksistasi](19-web-apps.md).

Useimmilla _Asenna_-valikon kautta asentamillasi asioilla on vastaava kohta kohdassa _Poista_, ja _Poista > Paketti_ hoitaa kaiken muun.
