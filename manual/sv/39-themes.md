# Teman

Ett tema anger färgerna och bakgrunden för hela systemet på en gång. Omarchy levereras med tjugotre vackra teman. Du kan välja mellan dem via _Utseende > Tema_ i Omarchy-menyn (`Super + Space`) eller hoppa direkt till temaväljaren med `Super + Ctrl + T`.

Varje tema sätter stilen på skrivbordet, terminalen, Neovim, Aktivitetsmonitorn (btop), din webbläsare (Chrome, Chromium, Edge eller Brave) och hela Omarchy-skalet: den övre panelen, menyn, aviseringar, popupfönster för volym och ljusstyrka och låsskärmen. För Obsidian måste du manuellt välja Omarchy-temat via _Utseende > Teman_ inne i appen.

Teman har en uppsättning bakgrundsbilder som du kan välja mellan med `Super + Ctrl + W`. Se [bakgrunder](40-backgrounds.md) för att lägga till dina egna.

Du hittar ännu fler teman på [sidan med extrateman](https://omarchy.org/themes/) eller kan till och med [skapa ditt eget tema](43-making-your-own-theme.md).

### Muspekare

Öppna _Utseende > Muspekare_ för att förhandsgranska seten i dina nuvarande färger. **Kite**, standarden, har en vikt pekare och en snurrande ring. **Arcade** kombinerar trappstegsformade kanter och ett timglas i pixelstil med Arcade-ikonerna. Båda följer dina färger när du byter tema. Välj **Adwaita** för att återgå till standardpekaren.

Muspekarteman som du installerar själv, från ett paket eller till `~/.local/share/icons`, visas i samma väljare med sin egen förhandsgranskning. De behåller sina egna färger.

Du kan också köra `omarchy cursors list`, `omarchy cursors current` och `omarchy cursors set Kite`. Installera ett set från ett Git-arkiv via _Installera > Stil > Muspekare_ eller med `omarchy cursors install <git-url>`. För att ta bort ett använder du _Ta bort > Muspekare_ eller `omarchy cursors remove <name>`. Om du tar bort det aktiva setet kommer Kite tillbaka.

Skrivbordspekaren ändras omedelbart. Om ett fönster fortfarande visar den föregående pekaren avslutar du appen och öppnar den igen från startprogrammet. Qt-, Electron-, XWayland- och Flatpak-appar kan behålla pekaren som de laddade vid start. En terminal som du redan hade öppen kan skicka vidare det föregående valet till sina underprocesser.

### Appikoner

Ikonerna i appstartaren och dockan ritas i ditt temas färger, så de ändras tillsammans med det. De kommer från ett ikonset, som du väljer separat från temat under _Utseende > Ikoner_, från förhandsgranskningar av varje set, på samma sätt som du väljer ett tema:

- _Papercraft_ är standarden: allt som följer med installerat, ritat i en enda stil. Appar som känns igen på sin logotyp, som Chrome, HEY eller YouTube, behåller sin form och antar temats färger.
- _Arcade_ ritar samma appar som 8-bitars pixelkonst, som en gammal spelkonsol skulle göra.
- _Original_ visar varje app med ikonen som dess skapare gav den.

#### Installera och skapa ikonset

Du kan installera ett ikonset som någon annan har gjort med _Installera > Stil > Ikoner_ (eller `omarchy icons install <git url>`), och ta bort det igen under _Ta bort > Ikoner_. _Uppdatera > Extraikoner_ hämtar den senaste versionen av seten som du har installerat.

För att skapa ditt eget lägger du dina ikoner i `~/.config/omarchy/icons/<name>/`, en fil per app, namngiven efter `Icon=`-raden i appens `.desktop`-fil (dess startpost):

- En fil som slutar på `.svg` visas som den är.
- En fil som slutar på `.svg.tpl` ritas i temats färger: skriv `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` eller `{{ icon_orange }}` där en färg ska vara.
- Lägg till en `preview.png` för att visa ditt set i väljaren. Utan en sådan ritar Omarchy en förhandsgranskning från dina ikoner.

Standardsetet i `/usr/share/omarchy/icons/papercraft/` är en bra utgångspunkt. För att ändra en enskild ikon i standardsetet lägger du din version i `~/.config/omarchy/icons/papercraft/`.

### Uppstart och inloggning

Skärmen som ber om lösenordet till din disk när datorn startar, och inloggningsskärmen, följer också temat. Varje gång du byter tema tar de över dess bakgrunds-, text-, accent- och röda färger, så det finns ingen separat upplåsningsdesign att välja. På Apple Silicon-Macar behåller skärmen för disklösenord Omarchys standardutseende oavsett tema.

![Skärmen för disklösenord i tre teman, vart och ett med Omarchy-logotypen och lösenordsfältet i det temats färger](images/themes-login.webp)

### Temana

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_
