# Teman

Ett tema bestämmer färgerna och bakgrunden för hela systemet på en gång. Omarchy kommer med tjugoåtta vackra teman. Du kan välja mellan dem via _Appearance > Theme > Choose_ i Omarchy-menyn (`Super + Space`) eller hoppa direkt till temaväljaren med `Super + Ctrl + T`.

Varje tema sätter stilen på skrivbordet, terminalen, Neovim, Activity Monitor (btop), din webbläsare (Chrome, Chromium, Edge eller Brave) och hela Omarchy-skalet: toppanelen, menyn, aviseringar, popuprutor för volym och ljusstyrka samt låsskärmen. I Obsidian måste du manuellt välja Omarchy-temat via _Appearance > Themes_ inuti appen.

Teman har en uppsättning bakgrundsbilder som du kan välja mellan med `Super + Ctrl + W`. Se [bakgrunder](40-backgrounds.md) för att lägga till egna.

_Vintage Machines_ är ett eget kort nära slutet. Tryck på `Enter` för att öppna det och välj bland _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ och _Omac OS X_, som förvandlar hela skrivbordet till en annan dator, med sina egna ikoner, pekare, titellister, panel och skärmsläckare. `Escape` går tillbaka.

Sista kortet, _More themes_, öppnar teman som communityn har gjort på [themes.omarchy.org](https://themes.omarchy.org). Skriv för att söka, och tryck på `Enter` för att installera det du har valt och byta till det. _Appearance > Theme > Update_ hämtar deras senaste versioner. Du kan också [skapa ditt eget tema](43-making-your-own-theme.md).

### Muspekare

Öppna _Appearance > Cursors > Choose_ för att förhandsgranska uppsättningarna i dina nuvarande färger. **Kite**, som är standard, har en vikt pekare och en snurrande ring. **Arcade** kombinerar trappstegsformade kanter och ett timglas i pixlar med Arcade-ikonerna. **Monolith** är den strama varianten: en kil utan svans, raka kanter och hårda hörn rakt igenom, och en ring av block för vänteläget. Alla tre följer dina färger när du byter tema. Välj **Adwaita** för att gå tillbaka till standardpekaren.

Muspekarteman som du installerar själv, från ett paket eller till `~/.local/share/icons`, dyker upp i samma väljare med sin egen förhandsgranskning. De behåller sina egna färger.

Du kan också köra `omarchy cursors list`, `omarchy cursors current` och `omarchy cursors set Kite`. Installera en uppsättning från ett Git-arkiv under _Appearance > Cursors > Install_ eller med `omarchy cursors install <git-url>`. För att ta bort en använder du _Appearance > Cursors > Remove_ eller `omarchy cursors remove <name>`. Tar du bort den aktiva uppsättningen kommer Kite tillbaka.

Skrivbordspekaren ändras omedelbart. Om ett fönster fortfarande visar den förra pekaren avslutar du appen och öppnar den igen från startmenyn. Qt-, Electron-, XWayland- och Flatpak-appar kan behålla pekaren de laddade vid start. En terminal som du redan hade öppen kan lämna vidare det tidigare valet till sina underprocesser.

### Appikoner

Ikonerna i appstartaren och dockan är ritade i ditt temas färger, så de ändras tillsammans med det. De kommer från en ikonuppsättning, som du väljer separat från temat under _Appearance > Icons > Choose_, från förhandsgranskningar av varje uppsättning, på samma sätt som du väljer ett tema:

- _Papercraft_ är standard: allt som följer med installerat, ritat i en enda stil. Appar som känns igen på sin logotyp, som Chrome, HEY eller YouTube, behåller sin form och får temats färger.
- _Arcade_ ritar samma appar som 8-bitars pixelgrafik, som en gammal spelkonsol skulle göra.
- _Original_ visar varje app med ikonen dess skapare gav den.

#### Installera och skapa ikonuppsättningar

Du kan installera en ikonuppsättning som någon annan har gjort med _Appearance > Icons > Install_ (eller `omarchy icons install <git url>`), och ta bort den igen under _Appearance > Icons > Remove_. _Appearance > Icons > Update_ hämtar den senaste versionen av uppsättningarna du har installerat.

För att göra din egen lägger du dina ikoner i `~/.config/omarchy/icons/<name>/`, en fil per app, döpt efter `Icon=`-raden i appens `.desktop`-fil (dess startpost):

- En fil som slutar på `.svg` visas som den är.
- En fil som slutar på `.svg.tpl` ritas i temats färger: skriv `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` eller `{{ icon_orange }}` där en färg ska vara.
- Lägg till en `preview.png` för att visa din uppsättning i väljaren. Utan en sådan ritar Omarchy en förhandsgranskning från dina ikoner.

Standarduppsättningen i `/usr/share/omarchy/icons/papercraft/` är ett bra ställe att utgå från. För att ändra en enskild ikon i standarduppsättningen lägger du din version i `~/.config/omarchy/icons/papercraft/`.

### Uppstart och inloggning

Skärmen som ber om ditt disklösenord när datorn startar, och inloggningsskärmen, följer också temat. Varje gång du byter tema tar de över dess bakgrunds-, text-, accent- och röda färger, och dess egen bild i stället för Omarchy-logotypen om det har en, så det finns ingen separat upplåsningsdesign att välja. Ett tema kan också ha en bild för avstängningsskärmen. På Macar med Apple Silicon behåller skärmen för disklösenordet Omarchys standardutseende oavsett tema.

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
