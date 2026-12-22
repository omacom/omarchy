# Installera och ta bort programvara

Omarchy bygger på Arch, som har en fantastisk mängd programvara paketerad och redo att installera. Det finns två källor: de officiella Arch-förråden och Arch User Repository (AUR), där communityt paketerar nästan allt annat.

Allt går via Omarchy-menyn (`Super + Space`):

| Du vill | Meny | Terminal |
| --- | --- | --- |
| Installera ett officiellt paket | _Installera > Paket_ | `omarchy pkg add [package]` |
| Installera från AUR | _Installera > AUR_ | |
| Ta bort ett paket | _Ta bort > Paket_ | `omarchy pkg drop [package]` |

Varje menyalternativ öppnar en lista över paket och fuzzy-filtrerar den medan du skriver. Om du vill ta bort en app som du ser i apprutnätet finns det ett snabbare sätt: se [avinstallera en app](#uninstalling-an-app). När du tar bort ett paket tas även de systemomfattande konfigurationsfiler som det installerade bort, liksom alla automatiskt installerade beroenden som inget annat paket behöver. Dina egna inställningar för det, i din hemkatalog, blir kvar.

Kom bara ihåg att AUR inte granskas av Arch-teamet. Det är som RubyGems eller npm. Vem som helst kan ladda upp.

Menyn _Installera_ har också ettklicksinstallationer för de vanliga valen, uppsatta för att passa Omarchy: se [webbläsare](18-browsers.md), [utvecklingsverktyg](31-development-tools.md), [AI](32-ai.md), [kommersiella appar och tjänster](22-commercial-apps-services.md), [webbappar](19-web-apps.md) och [spel](23-gaming.md). För att rensa bort programvaran som Omarchy levererades med, se [FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy sätter inte upp Flatpak som standard, eftersom nästan allt redan finns som Arch- eller AUR-paket, och de hålls aktuella av samma uppdatering som resten av systemet. Men vissa appar finns bara som Flatpak, och att lägga till det kräver ett enda kommando:

```
omarchy install flatpak
```

Efter det fungerar `flatpak install` som det gör överallt annars, och apparna dyker upp i Omarchy-menyn och apprutnätet bredvid allt annat. De rörs inte av Omarchys egna uppdateringar, så kör `flatpak update` själv då och då. NVIDIA GeForce NOW, under _Installera > Spel_, kommer som Flatpak och sätter upp detta åt dig.

## AppImages

En AppImage är en enda fil som är hela appen. Det finns inget att installera: gör den körbar och kör den.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Om den klagar på FUSE, kör den med `--appimage-extract-and-run` tillagt, eller installera den del som saknas med `omarchy pkg add fuse2`.

Den kommer inte att finnas i Omarchy-menyn eller apprutnätet, och den uppdaterar sig själv eller inte alls. Om samma app finns i AUR är det oftast det bättre valet.

## Avinstallera en app

Det snabbaste sättet att ta bort en app är från apprutnätet (`Super + Alt + Space`): högerklicka på appen, eller markera den och tryck på `Delete`. Det fungerar oavsett om den kom från ett paket, en Flatpak, eller är en av dina [webbappar](19-web-apps.md).

Det mesta av det du installerar via menyn _Installera_ har ett motsvarande alternativ under _Ta bort_, och _Ta bort > Paket_ hanterar allt annat.
