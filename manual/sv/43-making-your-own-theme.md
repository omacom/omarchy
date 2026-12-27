# Att göra ditt eget tema

Ett tema är en mapp i `~/.config/omarchy/themes`. Dess hjärta är en enda fil med färger, `colors.toml`, som Omarchy förvandlar till matchande konfigurationer för varje app som den sätter tema för. Så länge ditt tema ligger i den mappen finns det med i menyn för temaval.

Det finns tre sätt att göra ett:

- **Med en agent.** Välj _Vibe Studios > Theme_ i agentpanelen, öppna Theme Studio från appstartaren eller kör `omarchy studio theme`, och beskriv ett utseende, en stämning eller en plats. Theme Studio ritar upp temat som ett skrivbord medan din agent arbetar med det. Klicka på skrivbordet för att se menyn och panelerna, och igen för att bara se bakgrundsbilden, ändra vilken färg eller bakgrundsbild du vill själv, och tryck på _Apply theme_ när du gillar det. Kryssa i _A full theme_ för att få ett med allt ett tema kan innehålla: ljust och mörkt, fönsterhörn, mellanrum och kanter, animationer, genomskinliga terminaler, menyer, markörer och logotyper. _In this theme_ visar vad ett tema har och lägger till det som saknas, så ett enkelt tema kan växa senare.
- **För hand.** Kopiera ett av de befintliga temana som grund (leta i `/usr/share/omarchy/themes`), och justera det sedan efter hjärtans lust.
- **Med Aether.** Med den medföljande appen Aether kan du skapa ett nytt tema i ett härligt GUI där du leker med färger och söker efter bakgrunder. Starta den från apprutnätet med `Super + Alt + Space`.

### Vad colors.toml sätter tema för

Den viktigaste filen du behöver justera är `colors.toml`. Den definierar den färguppsättning som används för att generera konfigurationer för:

- Hela Omarchy-skalet (den övre listen, menyn, aviseringar, OSD och låsskärmen) och Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) och btop
- Chrome och andra Chromium-webbläsare
- Neovim, Helix, VSCode och Obsidian
- Qt-appar, appikonerna, inmatningsmetoden och väljaren för skärmdelning
- Tangentbordets bakgrundsbelysning
- Flera AI-verktyg (Claude, Pi, Hermes, T3 Code, Herdr)

### Ljust läge

Om du gör ett tema med ljust läge sätter du `mode = "light"` högst upp i din `colors.toml`. Då paras det automatiskt ihop med ljust läge för alla appar. (Det fungerar också att lägga en tom fil med namnet `light.mode` i roten av ditt tema.)

### Start- och inloggningsskärmar

Skärmen som ber om lösenordet till disken vid start, och inloggningsskärmen, ritar Omarchy-logotypen i ditt temas `accent`-färg mot dess `background`, med lösenordsfältet i dess `foreground` och `red` för ett felaktigt lösenord. Det finns inget extra att skicka med för dem, men ett tema kan göra det: en `splash/unlock.png` tar logotypens plats, och en `splash/shutdown.png` tar platsen för avstängningsskärmens ikon. Rita dem som pixelkonst på upp till 320 gånger 200 pixlar och 16 färger. Större bilder krymps till den storleken. En `unlock.png` eller `preview-unlock.png` bredvid `colors.toml` används inte. På Mac-datorer med Apple Silicon behåller skärmen för lösenordet till disken Omarchys standardutseende oavsett tema.

### Startljud

Ett tema kan hälsa dig välkommen med ett ljud när du loggar in. Lägg till en `startup.mp3`, `startup.ogg` eller `startup.wav` på ungefär två sekunder i roten av ditt tema; allt efter två och en halv sekund klipps bort. Startljud är avstängda tills du slår på dem under _Appearance > Sounds > Startup_, där det nuvarande temats ljud också spelas upp så att du kan höra det. Kör `omarchy theme startup sound play` om du vill höra det igen.

### Ikoner, markörer, en skärmsläckare och teckensnitt

Ett tema kan gå längre än färger och ta med sina egna av varje slag. De visas medan ditt tema är aktivt, och det folk hade valt själva kommer tillbaka med nästa tema:

- `icons/` innehåller appikoner, upplagda som [ett ikonpaket](39-themes.md).
- `cursors/` innehåller musmarkörer, upplagda som ett markörpaket.
- `screensaver/` innehåller en `screensaver.mp4` som loopar, eller en `screensaver.frag`-shader som grafikkortet ska rita.
- `fonts/` innehåller teckensnitt för listen, menyer och aviseringar. `family`, teckensnittets namn, och `file`, dess fil i mappen, väljer ett: under `[font]` i `shell.toml` för ett tema med en `colors.toml`, eller under `[shell.font]` för ett tema med en `theme.toml`, som innehåller hela temat och ersätter `colors.toml`. Terminalen behåller det teckensnitt folk valde.

### Att sätta tema på appar som Omarchy inte täcker

Om du använder en app som inte finns i listan ovan kan du själv lära Omarchy att sätta tema på den med en mall. Lägg en fil i `~/.config/omarchy/themed/` med samma namn som konfigurationen den genererar plus filändelsen `.tpl`, och skriv konfigurationen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` till `{{ color15 }}` och resten av paletten som platshållare. Varje gång du byter tema genereras filen på nytt med det temats färger.

Det finns en fullständigt kommenterad `alacritty.toml.tpl.sample` i den mappen att kopiera från. Den listar varje variabel du kan använda, plus modifierarna `_strip` och `_rgb` för appar som vill ha sina färger utan `#` eller som decimal RGB. Dina mallar har företräde framför Omarchys egna, så du kan också använda detta för att åsidosätta hur en inbyggd app får sitt tema.

### Att distribuera ditt tema

Om du vill dela ditt tema lägger du det på en offentlig git-server, som GitHub. Sedan kan folk installera det med den URL:en via _Appearance > Theme > Install_ i Omarchy-menyn (`Super + Space`).

Ge repot namnet `omarchy-[themename]-theme`, så visas temat korrekt som bara `[themename]` i menyn för temaval efter installationen. Det där `[themename]` blir temats mappnamn, så det finns regler för det:

- Det måste börja med en bokstav, en siffra eller ett understreck.
- Resten får innehålla bokstäver, siffror, `.`, `_`, `+` och `-`.
- Versaler görs om till gemener åt dig.
- Allt annat, som ett mellanslag, ett citattecken eller ett tecken som inte är engelskt, avvisas vid installationen.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` och `omarchy-c++-theme` går alla fint att installera.

Du kan få ditt tema tillagt på [sidan med extra teman](https://omarchy.org/themes/) genom att skicka en pull request till [omarchy-site-repot](https://github.com/omacom-io/omarchy-site).

### Vad ett installerat tema kan innehålla

Att installera någon annans tema ska ändra hur ditt skrivbord ser ut, aldrig vad det kör. Därför behandlar Omarchy de två slagen av teman olika:

- **Ett tema du skriver själv** i `~/.config/omarchy/themes` kan innehålla precis vad du vill. Det är din dator och din fil, och Omarchy tillämpar allt.
- **Ett tema som installerats från någon annans repo** med `omarchy theme install` behåller allt som är färg, och tappar den handfull filer som skulle köra kod på din dator.

Vad som tas bort från ett installerat tema, och varför:

| Fil | Varför den tas bort |
| --- | --- |
| Vilken `.lua`-fil som helst | Ett temas `hyprland.lua` är Lua som din kompositor kör vid inloggning |
| Terminalkonfigurationerna (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfiguration anger vilket program din terminal startar |
| `vscode.json` | Den anger ett VSCode-tillägg som ska installeras |

Om temat inte har en `theme.toml` fungerar allt annat fortfarande precis som temaförfattaren skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunderna, förhandsvisningarna och alla ikoner, markörer, skärmsläckare och teckensnitt behålls. Bara det som togs bort genereras på nytt från `colors.toml` på din dator. Så om du distribuerar ett tema ska du inte bygga det kring de filerna. Lägg samma utseende i en `theme.toml` i stället, så fungerar de för alla som installerar det.

Omarchy skiljer de två slagen åt genom att se om temat har sitt eget git-repo inuti sig, vilket är vad `omarchy theme install` lämnar efter sig när det klonar.

## En fil för hela temat

En `theme.toml` kan innehålla allt: färgerna, hur genomskinliga terminalerna är, fönstrens layout, mellanrum, hörn, skuggor och animationer, listen, menyn och panelerna, musmarkörerna och logotypen i Om-avsnittet. Sedan ligger bara bilderna bredvid den, och de äldre filerna ignoreras. Den kan också innehålla en ljus och en mörk version av temat:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Byt mellan dem med `omarchy theme mode light` och `omarchy theme mode dark`. [Varje inställning listas här](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
