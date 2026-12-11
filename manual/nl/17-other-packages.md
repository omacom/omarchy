# Software installeren en verwijderen

Omarchy is gebouwd op Arch, dat een geweldige rijkdom aan software heeft die verpakt en klaar is om te installeren. Er zijn twee bronnen: de officiële Arch-repositories, en de Arch User Repository (AUR), waar de community bijna alles wat overblijft verpakt.

Alles gaat via het Omarchy-menu (`Super + Space`):

| Je wilt | Menu | Terminal |
| --- | --- | --- |
| Een officieel pakket installeren | _Install > Package_ | `omarchy pkg add [package]` |
| Installeren vanuit de AUR | _Install > AUR_ | |
| Een pakket verwijderen | _Remove > Package_ | `omarchy pkg drop [package]` |

Elke menuoptie opent een lijst met pakketten en past er fuzzy-filtering op toe terwijl je typt. Om een app te verwijderen die je in het app-rooster ziet staan, is er een snellere manier: zie [een app verwijderen](#uninstalling-an-app). Bij het verwijderen van een pakket worden ook de systeembrede configuratiebestanden verwijderd die het heeft geïnstalleerd, en alle automatisch geïnstalleerde afhankelijkheden die geen ander pakket nodig heeft. Je eigen instellingen ervoor, in je thuismap, blijven behouden.

Onthoud alleen dat de AUR niet wordt gecontroleerd door het Arch-team. Het is net als RubyGems of npm. Iedereen kan uploaden.

Het menu _Install_ heeft ook installers met één klik voor de gebruikelijke keuzes, ingesteld om bij Omarchy te passen: zie [browsers](18-browsers.md), [ontwikkeltools](31-development-tools.md), [AI](32-ai.md), [commerciële apps en diensten](22-commercial-apps-services.md), [webapps](19-web-apps.md) en [gaming](23-gaming.md). Om de software op te ruimen waar Omarchy mee wordt geleverd, zie [de FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy stelt Flatpak niet standaard in, omdat bijna alles al een Arch- of AUR-pakket is, en die worden actueel gehouden door dezelfde update als de rest van het systeem. Maar sommige apps zijn alleen als Flatpak verkrijgbaar, en het toevoegen ervan kost één commando:

```
omarchy install flatpak
```

Daarna werkt `flatpak install` zoals het overal elders doet, en verschijnen de apps in het Omarchy-menu en het app-rooster naast al het andere. Ze worden niet meegenomen door Omarchy's eigen updates, dus voer af en toe zelf `flatpak update` uit. NVIDIA GeForce NOW, onder _Install > Gaming_, wordt geleverd als een Flatpak en stelt dit voor je in.

## AppImages

Een AppImage is één enkel bestand dat de hele app is. Er valt niets te installeren: maak het uitvoerbaar en voer het uit.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Als het klaagt over FUSE, voer het dan uit met `--appimage-extract-and-run` eraan toegevoegd, of installeer het onderdeel dat het mist met `omarchy pkg add fuse2`.

Het staat niet in het Omarchy-menu of het app-rooster, en het werkt zichzelf bij of helemaal niet. Als dezelfde app in de AUR staat, is dat meestal de betere route.

## Een app verwijderen

De snelste manier om een app te verwijderen is vanuit het app-rooster (`Super + Alt + Space`): klik met de rechtermuisknop op de app, of selecteer deze en druk op `Delete`. Dat werkt of deze nu uit een pakket kwam, een Flatpak is, of een van je [webapps](19-web-apps.md) is.

Het meeste van wat je via het menu _Install_ installeert, heeft een bijbehorende optie onder _Remove_, en _Remove > Package_ handelt al het andere af.
