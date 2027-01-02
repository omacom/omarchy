# Teman

Ett tema sätter färgerna och bakgrunden för hela systemet på en gång. Omarchy levereras med trettio vackra teman. Du kan välja mellan dem via _Utseende > Tema > Välj_ i Omarchy-menyn (`Super + Space`) eller hoppa direkt till temaväljaren med `Super + Ctrl + T`.

Varje tema stylar skrivbordet, terminalen, Neovim, Activity Monitor (btop), din webbläsare (Chrome, Chromium, Edge eller Brave) och hela Omarchy-skalet: toppfältet, menyn, aviseringar, popup-fönster för volym och ljusstyrka och låsskärmen. För Obsidian måste du manuellt välja Omarchy-temat via _Utseende > Teman_ inne i appen.

Teman har en uppsättning bakgrundsbilder som du kan välja mellan med `Super + Ctrl + W`. Se [bakgrunder](40-backgrounds.md) för att lägga till dina egna.

_Vintage Machines_ är ett eget kort nära slutet. Tryck på `Enter` för att öppna det och välj mellan _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_, _Omac OS X_ och _Omarchy XP_, som förvandlar hela skrivbordet till en annan dator, med egna ikoner, pekare, titelfält, toppfält, skärmsläckare och låsskärm. `Escape` går tillbaka.

Det sista kortet, _Fler teman_, öppnar temana som communityt har skapat på [themes.omarchy.org](https://themes.omarchy.org). Skriv för att söka och tryck på `Enter` för att installera det du har valt och byta till det. _Utseende > Tema > Uppdatera_ hämtar de nyaste versionerna av dem. Du kan också [skapa ett eget tema](43-making-your-own-theme.md).

### Musmarkörer

Öppna _Utseende > Markörer > Välj_ för att förhandsgranska uppsättningarna i dina nuvarande färger. **Kite**, standardvalet, har en vikt pekare och en snurrande ring. **Arcade** kombinerar stegade kanter och ett timglas i pixlar med Arcade-ikonerna. **Monolith** är den strama: en kil utan stjärt, raka kanter och hårda hörn rakt igenom, och en ring av block vid väntan. Alla tre följer dina färger när du byter tema. Välj **Adwaita** för att återgå till standardmarkören.

Markörteman som du installerar själv, från ett paket eller till `~/.local/share/icons`, visas i samma väljare med sin egen förhandsgranskning. De behåller sina egna färger.

Du kan också köra `omarchy cursors list`, `omarchy cursors current` och `omarchy cursors set Kite`. Installera en uppsättning från ett Git-repo under _Utseende > Markörer > Installera_ eller med `omarchy cursors install <git-url>`. För att ta bort en använder du _Utseende > Markörer > Ta bort_ eller `omarchy cursors remove <name>`. Om du tar bort den aktiva uppsättningen kommer Kite tillbaka.

Skrivbordspekaren ändras omedelbart. Om ett fönster fortfarande visar den föregående pekaren avslutar du appen och öppnar den igen från startprogrammet. Qt-, Electron-, XWayland- och Flatpak-appar kan behålla markören de laddade vid start. En terminal som du redan har öppen kan lämna över det tidigare valet till sina underprocesser.

### Appikoner

Ikonerna i appstartaren och dockan ritas i ditt temas färger, så de ändras tillsammans med det. De kommer från en ikonuppsättning, som du väljer separat från temat under _Utseende > Ikoner > Välj_, från förhandsgranskningar av varje uppsättning, på samma sätt som du väljer ett tema:

- _Papercraft_ är standardvalet: allt som kommer installerat, ritat i en stil. Appar som känns igen på sin logotyp, som Chrome, HEY eller YouTube, behåller sin form och antar temats färger.
- _Arcade_ ritar samma appar som 8-bitars pixelkonst, som en gammal spelkonsol skulle göra.
- _Cutout_ ritar dem som djärva handklippta tryck med en papperskant. Det är uppsättningen som _Bound_ levereras med.
- _Original_ visar varje app med den ikon som dess skapare gav den.

#### Installera och skapa ikonuppsättningar

Du kan installera en ikonuppsättning som någon annan har skapat med _Utseende > Ikoner > Installera_ (eller `omarchy icons install <git url>`), och ta bort den igen under _Utseende > Ikoner > Ta bort_. _Utseende > Ikoner > Uppdatera_ hämtar den senaste versionen av uppsättningarna du har installerat.

För att skapa en egen lägger du dina ikoner i `~/.config/omarchy/icons/<name>/`, en fil per app, namngiven efter `Icon=`-raden i appens `.desktop`-fil (dess post i startprogrammet):

- En fil som slutar på `.svg` visas som den är.
- En fil som slutar på `.svg.tpl` ritas i temats färger: skriv `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` eller `{{ icon_orange }}` där en färg ska in.
- Lägg till en `preview.png` för att visa din uppsättning i väljaren. Utan en sådan ritar Omarchy en förhandsgranskning från dina ikoner.

Standarduppsättningen i `/usr/share/omarchy/icons/papercraft/` är ett bra ställe att utgå från. För att ändra en enskild ikon i standarduppsättningen lägger du din version i `~/.config/omarchy/icons/papercraft/`.

### Uppstart och inloggning

Skärmen som frågar efter ditt disklösenord när datorn startar, och inloggningsskärmen, följer också temat. Varje gång du byter tema tar de över dess bakgrund, text, accentfärg och röda färger, och dess egen bild i stället för Omarchy-logotypen om det har en sådan, så det finns ingen separat upplåsningsdesign att välja. Ett tema kan också ha en bild för avstängningsskärmen. På Mac-datorer med Apple Silicon behåller skärmen för disklösenord Omarchys standardutseende oavsett tema.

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
