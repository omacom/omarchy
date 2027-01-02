# Installera och ta bort programvara

Omarchy är byggt på Arch, som har en fantastisk mängd programvara paketerad och redo att installera. Det finns två källor: de officiella Arch-arkiven och Arch User Repository (AUR), där communityn paketerar nästan allt annat.

Allt går via Omarchy-menyn (`Super + Space`):

| Du vill | Meny | Terminal |
| --- | --- | --- |
| Installera ett officiellt paket | _Installera > Paket_ | `omarchy pkg add [package]` |
| Installera från AUR | _Installera > AUR_ | |
| Ta bort ett paket | _Ta bort > Paket_ | `omarchy pkg drop [package]` |

Varje menyalternativ öppnar en lista med paket och filtrerar den med fuzzy-matchning medan du skriver. Om du vill ta bort en app som du ser i rutnätet med appar finns det ett snabbare sätt: se [avinstallera en app](#uninstalling-an-app). När du tar bort ett paket tas också de systemomfattande konfigurationsfiler bort som det installerade, liksom alla automatiskt installerade beroenden som inget annat paket behöver. Dina egna inställningar för det, i din hemkatalog, blir kvar.

Kom bara ihåg att AUR inte granskas av Arch-teamet. Det är som RubyGems eller npm. Vem som helst kan ladda upp.

_Installera_-menyn har också ettklicksinstallationer för de vanliga valen, uppsatta för att passa Omarchy: se [webbläsare](18-browsers.md), [utvecklingsverktyg](31-development-tools.md), [AI](32-ai.md), [kommersiella appar och tjänster](22-commercial-apps-services.md), [webbappar](19-web-apps.md) och [spel](23-gaming.md). Om du vill rensa bort programvaran som Omarchy levererades med, se [FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy sätter inte upp Flatpak från start, eftersom nästan allt redan finns som Arch- eller AUR-paket, och de hålls aktuella av samma uppdatering som resten av systemet. Men vissa appar finns bara som Flatpak, och det tar ett enda kommando att lägga till det:

```
omarchy install flatpak
```

Efter det fungerar `flatpak install` som överallt annars, och apparna dyker upp i Omarchy-menyn och i rutnätet med appar bredvid allt annat. De påverkas inte av Omarchys egna uppdateringar, så kör `flatpak update` själv då och då. NVIDIA GeForce NOW, under _Installera > Spel_, kommer som Flatpak och sätter upp detta åt dig.

## AppImages

En AppImage är en enda fil som är hela appen. Det finns inget att installera: gör den körbar och kör den.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Om den klagar på FUSE kör du den med `--appimage-extract-and-run` tillagt, eller installerar delen den saknar med `omarchy pkg add fuse2`.

Den kommer inte att finnas i Omarchy-menyn eller i rutnätet med appar, och den uppdaterar sig själv eller inte alls. Om samma app finns i AUR är det oftast den bättre vägen.

## Avinstallera en app

Det snabbaste sättet att ta bort en app är från rutnätet med appar (`Super + Alt + Space`): högerklicka på appen, eller markera den och tryck på `Delete`. Det fungerar oavsett om den kom från ett paket, en Flatpak eller är en av dina [webbappar](19-web-apps.md).

Det mesta du installerar via _Installera_-menyn har ett motsvarande alternativ under _Ta bort_, och _Ta bort > Paket_ hanterar allt annat. När du avinstallerar en app frågar den efter ditt lösenord och talar om när den är borta.
