# Ohjelmiston asentaminen ja poistaminen

Omarchy perustuu Archiin, jossa on hämmästyttävän paljon ohjelmistoja paketoituna ja valmiina asennettavaksi. Lähteitä on kaksi: viralliset Arch-pakettivarastot ja Arch User Repository (AUR), johon yhteisö paketoi lähes kaiken muun.

Kaikki hoituu Omarchy-valikon kautta (`Super + Space`):

| Mitä haluat tehdä | Valikko | Pääte |
| --- | --- | --- |
| Asentaa virallisen paketin | _Install > Package_ | `omarchy pkg add [package]` |
| Asentaa AUR:sta | _Install > AUR_ | |
| Poistaa paketin | _Remove > Package_ | `omarchy pkg drop [package]` |

Jokainen valikkokohta avaa pakettien luettelon ja suodattaa sitä sumeasti kirjoittaessasi. Sovellusruudukossa näkyvän sovelluksen poistamiseen on nopeampi tapa: katso [sovelluksen poistaminen](#uninstalling-an-app). Paketin poistaminen poistaa myös sen asentamat järjestelmänlaajuiset määritystiedostot ja kaikki automaattisesti asennetut riippuvuudet, joita mikään muu paketti ei tarvitse. Omat asetuksesi sille kotihakemistossasi säilyvät.

Muista vain, ettei Arch-tiimi tarkista AUR:ia. Se on kuin RubyGems tai npm. Kuka tahansa voi ladata sinne.

_Install_-valikossa on myös yhden napsautuksen asennusohjelmat yleisimmille valinnoille Omarchyyn sopiviksi konfiguroituina: katso [selaimet](18-browsers.md), [kehitystyökalut](31-development-tools.md), [AI](32-ai.md), [kaupalliset sovellukset ja palvelut](22-commercial-apps-services.md), [verkkosovellukset](19-web-apps.md) ja [pelaaminen](23-gaming.md). Omarchyn mukana tulleiden ohjelmistojen poistamisesta katso [UKK](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy ei ota Flatpakia käyttöön valmiiksi, koska lähes kaikki on jo Arch- tai AUR-pakettina, ja ne pidetään ajan tasalla samalla päivityksellä kuin muu järjestelmä. Mutta jotkin sovellukset ovat saatavilla vain Flatpakina, ja sen lisääminen vaatii yhden komennon:

```
omarchy install flatpak
```

Sen jälkeen `flatpak install` toimii kuten kaikkialla muuallakin, ja sovellukset näkyvät Omarchy-valikossa ja sovellusruudukossa kaiken muun rinnalla. Omarchyn omat päivitykset eivät koske niitä, joten aja `flatpak update` itse silloin tällöin. NVIDIA GeForce NOW kohdassa _Install > Gaming_ tulee Flatpakina ja ottaa tämän käyttöön puolestasi.

## AppImages

AppImage on yksittäinen tiedosto, joka on koko sovellus. Mitään ei tarvitse asentaa: tee siitä suoritettava ja aja se.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Jos se valittaa FUSE:sta, aja se lisäämällä `--appimage-extract-and-run`, tai asenna puuttuva osa komennolla `omarchy pkg add fuse2`.

Se ei näy Omarchy-valikossa eikä sovellusruudukossa, ja se päivittää itsensä tai ei päivity ollenkaan. Jos sama sovellus on AUR:ssa, se on yleensä parempi reitti.

## Sovelluksen poistaminen

Nopein tapa poistaa sovellus on sovellusruudukosta (`Super + Alt + Space`): napsauta sovellusta hiiren oikealla painikkeella tai valitse se ja paina `Delete`. Se toimii, tulipa sovellus paketista tai Flatpakista tai olipa se yksi [verkkosovelluksistasi](19-web-apps.md).

Useimmille _Install_-valikon kautta asentamillesi asioille on vastaava kohta kohdassa _Remove_, ja _Remove > Package_ hoitaa kaiken muun. Sovelluksen poistaminen pyytää salasanaasi ja kertoo, kun sovellus on poissa.
