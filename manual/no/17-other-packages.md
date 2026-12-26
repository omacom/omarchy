# Installere og fjerne programvare

Omarchy er bygget på Arch, som har et fantastisk utvalg av programvare pakket og klar til å installere. Det finnes to kilder: de offisielle Arch-repoene og Arch User Repository (AUR), der fellesskapet pakker nesten alt annet.

Alt går gjennom Omarchy-menyen (`Super + Space`):

| Du vil | Meny | Terminal |
| --- | --- | --- |
| Installere en offisiell pakke | _Installer > Pakke_ | `omarchy pkg add [package]` |
| Installere fra AUR | _Installer > AUR_ | |
| Fjerne en pakke | _Fjern > Pakke_ | `omarchy pkg drop [package]` |

Hvert menyvalg åpner en liste over pakker og fuzzy-filtrerer den mens du skriver. Hvis du vil fjerne en app du kan se i appoversikten, finnes det en raskere måte: se [avinstallere en app](#uninstalling-an-app). Når du fjerner en pakke, fjernes også de systemomfattende konfigurasjonsfilene den installerte, og eventuelle automatisk installerte avhengigheter som ingen annen pakke trenger. Dine egne innstillinger for den, i hjemmemappen din, blir værende.

Bare husk at AUR ikke blir kontrollert av Arch-teamet. Det er som RubyGems eller npm. Hvem som helst kan laste opp.

_Installer_-menyen har også ettklikksinstallasjoner for de vanlige valgene, satt opp så de passer til Omarchy: se [nettlesere](18-browsers.md), [utviklingsverktøy](31-development-tools.md), [AI](32-ai.md), [kommersielle apper og tjenester](22-commercial-apps-services.md), [webapper](19-web-apps.md) og [spill](23-gaming.md). Hvis du vil rydde bort programvaren Omarchy kom med, se [FAQ-en](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy setter ikke opp Flatpak som standard, fordi nesten alt allerede finnes som en Arch- eller AUR-pakke, og de holdes oppdatert av den samme oppdateringen som resten av systemet. Men noen apper finnes bare som en Flatpak, og det tar én kommando å legge den til:

```
omarchy install flatpak
```

Etter det fungerer `flatpak install` som alle andre steder, og appene dukker opp i Omarchy-menyen og i appoversikten ved siden av alt annet. De blir ikke berørt av Omarchys egne oppdateringer, så kjør `flatpak update` selv innimellom. NVIDIA GeForce NOW, under _Installer > Spill_, kommer som en Flatpak og setter dette opp for deg.

## AppImages

En AppImage er en enkelt fil som er hele appen. Det er ingenting å installere: gjør den kjørbar og kjør den.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Hvis den klager over FUSE, kjør den med `--appimage-extract-and-run` lagt til, eller installer delen den mangler med `omarchy pkg add fuse2`.

Den dukker ikke opp i Omarchy-menyen eller i appoversikten, og den oppdaterer seg selv eller ikke i det hele tatt. Hvis den samme appen finnes i AUR, er det vanligvis den bedre veien å gå.

## Avinstallere en app

Den raskeste måten å fjerne en app på er fra appoversikten (`Super + Alt + Space`): høyreklikk på appen, eller velg den og trykk `Delete`. Det fungerer uansett om den kom fra en pakke, en Flatpak eller er en av [webappene](19-web-apps.md) dine.

Det meste av det du installerer gjennom _Installer_-menyen, har et tilsvarende valg under _Fjern_, og _Fjern > Pakke_ tar seg av alt annet. Når du avinstallerer en app, blir du bedt om passordet ditt, og du får beskjed når den er borte.
