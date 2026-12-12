# Installation og fjernelse af software

Omarchy er bygget på Arch, som har en fantastisk mængde software pakket og klar til at installere. Der er to kilder: de officielle Arch-repositorier og Arch User Repository (AUR), hvor fællesskabet pakker næsten alt andet.

Alting går gennem Omarchy-menuen (`Super + Space`):

| Du vil | Menu | Terminal |
| --- | --- | --- |
| Installere en officiel pakke | _Install > Package_ | `omarchy pkg add [package]` |
| Installere fra AUR | _Install > AUR_ | |
| Fjerne en pakke | _Remove > Package_ | `omarchy pkg drop [package]` |

Hvert menupunkt åbner en liste over pakker og laver fuzzy-filtrering, mens du skriver. Der findes en hurtigere måde at fjerne en app, du kan se i app-oversigten: se [afinstallation af en app](#uninstalling-an-app). Når du fjerner en pakke, fjerner du også de systemomfattende konfigurationsfiler, den installerede, og alle automatisk installerede afhængigheder, som ingen anden pakke har brug for. Dine egne indstillinger til den i din hjemmemappe bliver liggende.

Bare husk, at AUR ikke er kontrolleret af Arch-holdet. Det er ligesom RubyGems eller npm. Alle kan uploade.

_Install_-menuen har også etkliksinstallere til de mest almindelige valg, sat op til at passe til Omarchy: se [browsere](18-browsers.md), [udviklingsværktøjer](31-development-tools.md), [AI](32-ai.md), [kommercielle apps og tjenester](22-commercial-apps-services.md), [webapps](19-web-apps.md) og [gaming](23-gaming.md). Vil du rydde ud i den software, Omarchy kom med, så se [FAQ'en](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy sætter ikke Flatpak op fra start, fordi næsten alting allerede findes som en Arch- eller AUR-pakke, og de holdes opdaterede af den samme opdatering som resten af systemet. Men nogle apps findes kun som en Flatpak, og det kræver én kommando at tilføje det:

```
omarchy install flatpak
```

Derefter virker `flatpak install`, som det gør alle andre steder, og appene dukker op i Omarchy-menuen og app-oversigten ved siden af alt det andet. De bliver ikke rørt af Omarchys egne opdateringer, så kør selv `flatpak update` indimellem. NVIDIA GeForce NOW under _Install > Gaming_ kommer som en Flatpak og sætter det her op for dig.

## AppImages

En AppImage er en enkelt fil, der er hele appen. Der er ikke noget at installere: gør den eksekverbar, og kør den.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Hvis den klager over FUSE, så kør den med `--appimage-extract-and-run` tilføjet, eller installer det stykke, den mangler, med `omarchy pkg add fuse2`.

Den kommer ikke til at være i Omarchy-menuen eller app-oversigten, og den opdaterer sig selv eller slet ikke. Hvis den samme app findes i AUR, er det som regel den bedre vej.

## Afinstallation af en app

Den hurtigste måde at fjerne en app på er fra app-oversigten (`Super + Alt + Space`): højreklik på appen, eller vælg den og tryk på `Delete`. Det virker, uanset om den kom fra en pakke, en Flatpak eller er en af dine [webapps](19-web-apps.md).

Det meste af det, du installerer gennem _Install_-menuen, har et tilsvarende punkt under _Remove_, og _Remove > Package_ klarer alt det andet.
