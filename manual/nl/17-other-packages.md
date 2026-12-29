# Software installeren en verwijderen

Omarchy is gebouwd op Arch, dat een verbazingwekkende rijkdom aan software heeft die verpakt en klaar is om te installeren. Er zijn twee bronnen: de officiële Arch-repositories en de Arch User Repository (AUR), waar de community bijna al het andere verpakt.

Alles gaat via het Omarchy-menu (`Super + Space`):

| Wat je wilt | Menu | Terminal |
| --- | --- | --- |
| Een officieel pakket installeren | _Installeren > Pakket_ | `omarchy pkg add [package]` |
| Installeren vanuit de AUR | _Installeren > AUR_ | |
| Een pakket verwijderen | _Verwijderen > Pakket_ | `omarchy pkg drop [package]` |

Elke menuoptie opent een lijst met pakketten en filtert deze fuzzy terwijl je typt. Om een app te verwijderen die je in het apps-raster ziet, is er een snellere manier: zie [een app verwijderen](#uninstalling-an-app). Het verwijderen van een pakket verwijdert ook de systeembrede configuratiebestanden die het heeft geïnstalleerd en alle automatisch geïnstalleerde afhankelijkheden die geen enkel ander pakket nodig heeft. Je eigen instellingen ervoor, in je thuismap, blijven behouden.

Onthoud wel dat de AUR niet wordt gecontroleerd door het Arch-team. Het is net als RubyGems of npm. Iedereen kan uploaden.

Het menu _Installeren_ heeft ook installatieprogramma's met één klik voor de gangbare keuzes, ingesteld om bij Omarchy te passen: zie [browsers](18-browsers.md), [ontwikkeltools](31-development-tools.md), [AI](32-ai.md), [commerciële apps en diensten](22-commercial-apps-services.md), [webapps](19-web-apps.md) en [gamen](23-gaming.md). Om de software te verwijderen waarmee Omarchy werd geleverd, zie [de FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy stelt Flatpak niet out-of-the-box in, omdat bijna alles al een Arch- of AUR-pakket is, en die worden actueel gehouden door dezelfde update als de rest van het systeem. Maar sommige apps zijn alleen als Flatpak verkrijgbaar, en het toevoegen ervan kost één commando:

```
omarchy install flatpak
```

Daarna werkt `flatpak install` zoals overal elders, en de apps verschijnen in het Omarchy-menu en het apps-raster naast al het andere. Ze worden niet aangeraakt door Omarchy's eigen updates, dus voer af en toe zelf `flatpak update` uit. NVIDIA GeForce NOW, onder _Installeren > Gaming_, is verkrijgbaar als Flatpak en stelt dit voor je in.

## AppImages

Een AppImage is één enkel bestand dat de hele app is. Er valt niets te installeren: maak het uitvoerbaar en voer het uit.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Als het klaagt over FUSE, voer het dan uit met `--appimage-extract-and-run` toegevoegd, of installeer het ontbrekende onderdeel met `omarchy pkg add fuse2`.

Het staat niet in het Omarchy-menu of het apps-raster, en het werkt zichzelf bij of helemaal niet. Als dezelfde app in de AUR staat, is dat meestal de betere route.

## Een app verwijderen

De snelste manier om een app te verwijderen is vanuit het apps-raster (`Super + Alt + Space`): klik met de rechtermuisknop op de app, of selecteer deze en druk op `Delete`. Dat werkt ongeacht of deze afkomstig is van een pakket, een Flatpak, of een van je [webapps](19-web-apps.md) is.

Het meeste van wat je via het menu _Installeren_ installeert, heeft een bijbehorende optie onder _Verwijderen_, en _Verwijderen > Pakket_ handelt al het andere af. Bij het verwijderen van een app wordt om je wachtwoord gevraagd en krijg je te horen wanneer deze weg is.
