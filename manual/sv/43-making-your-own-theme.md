# Skapa ditt eget tema

Ett tema är en mapp i `~/.config/omarchy/themes`. Dess hjärta är en enda fil med färger, `colors.toml`, som Omarchy förvandlar till matchande konfigurationer för varje app som den sätter tema för. Så länge ditt tema finns i den mappen ingår det i menyn för temaval.

Det finns tre sätt att skapa ett:

- **Med en agent.** Välj _Vibe Studios > Tema_ i agentpanelen, öppna Theme Studio från appstartaren eller kör `omarchy studio theme` och beskriv ett utseende, en stämning eller en plats. Theme Studio ritar temat som ett skrivbord medan din agent arbetar med det. Växla det mellan fönster, menyn och panelerna och bara bakgrundsbilden, ändra vilken färg eller bakgrundsbild du vill själv och tryck på _Tillämpa tema_ när du gillar det. Välj _Fullständigt tema_ för att få ett med allt ett tema kan innehålla: ljust och mörkt, fönsterhörn, mellanrum och kanter, animationer, genomskinliga terminaler, menyer, markörer och logotyper. _Lägg till i detta tema_ lägger till det som ett tema saknar, så ett enkelt tema kan växa senare.
- **För hand.** Kopiera ett av de befintliga temana som grund (titta i `/usr/share/omarchy/themes`) och justera sedan tills du är nöjd.
- **Med Aether.** Den medföljande appen Aether låter dig skapa ett nytt tema med ett trevligt GUI där du kan leka med färger och söka efter bakgrunder. Starta den från apprutnätet med `Super + Alt + Space`.

### Vad colors.toml sätter tema för

Huvudfilen du behöver justera är `colors.toml`. Den definierar färguppsättningen som används för att generera konfigurationer för:

- Hela Omarchy-skalet (toppanelen, menyn, aviseringar, OSD och låsskärmen) och Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) och btop
- Chrome och andra Chromium-webbläsare
- Neovim, Helix, VSCode och Obsidian
- Qt-appar, appikonerna, inmatningsmetoden och väljaren för skärmdelning
- Tangentbordets bakgrundsbelysning
- Flera AI-verktyg (Claude, Pi, Hermes, T3 Code, Herdr)

### Ljust läge

Om du gör ett tema med ljust läge anger du `mode = "light"` högst upp i din `colors.toml`. Då paras det automatiskt ihop med ljust läge för alla appar. (Att lägga en tom fil med namnet `light.mode` i roten av ditt tema fungerar också.)

### Start- och inloggningsskärmar

Skärmen som ber om lösenordet till disken vid start och inloggningsskärmen ritar Omarchy-logotypen i ditt temas `accent`-färg på dess `background`, med lösenordsfältet i dess `foreground` och `red` för ett felaktigt lösenord. Det finns inget extra att skicka med för dem, men ett tema kan göra det: en `splash/unlock.png` tar logotypens plats, och en `splash/shutdown.png` tar platsen för avstängningsskärmens ikon. Små bilder på upp till 320 gånger 200 pixlar behandlas som pixelkonst och förstoras i hela steg; större bilder renderas jämnt i full upplösning (upp till 1920 gånger 1200 för upplåsning och 960 gånger 540 för avstängning). För att få en att röra sig lägger du dess nästa bildrutor bredvid den som `unlock-2.png`, `unlock-3.png` och så vidare (eller `shutdown-2.png`), upp till 16 av samma storlek: upplåsningsbilden spelas upp medan disken låses upp, och avstängningsbilden tills maskinen är avstängd. En `unlock.png` eller `preview-unlock.png` bredvid `colors.toml` används inte. På Apple Silicon-Macar behåller skärmen för lösenordet till disken Omarchys standardutseende oavsett tema.

### Startljud

Ett tema kan hälsa dig välkommen med ett ljud när du loggar in. Lägg till en `startup.mp3`, `startup.ogg` eller `startup.wav` på ungefär två sekunder i roten av ditt tema; allt efter två och en halv sekund klipps bort. Startljud är avstängda tills du slår på dem under _Utseende > Ljud > Start_, vilket också spelar upp det aktuella temats ljud så att du kan höra det. För att höra det igen kör du `omarchy theme startup sound play`.

### Ikoner, markörer, en skärmsläckare och typsnitt

Ett tema kan gå bortom färger och ta med sina egna av varje slag. De visas medan ditt tema är aktivt, och det som folk hade valt själva kommer tillbaka med nästa tema:

- `icons/` innehåller appikoner, upplagda som [en ikonuppsättning](39-themes.md). För att använda en uppsättning som Omarchy redan har anger du den i `theme.toml` i stället: `name = "Cutout"` under `[icons]`. Med båda läggs dina ikoner över den uppsättningen.
- `cursors/` innehåller musmarkörer, upplagda som en marköruppsättning.
- `screensaver/` innehåller en `screensaver.mp4` som loopar, eller en `screensaver.frag`-shader som grafikkortet ska rita.
- `fonts/` innehåller typsnitt för listen, menyerna och aviseringarna. `family`, typsnittets namn, och `file`, dess fil i mappen, väljer ett: under `[font]` i `shell.toml` för ett tema med en `colors.toml`, eller under `[shell.font]` för ett tema med en `theme.toml`, som innehåller hela temat och tar platsen för `colors.toml`. Terminalen behåller typsnittet som folk valde, om inte en `theme.toml` har ett `font` under `[terminal]`.

### Sätta tema för appar som Omarchy inte täcker

Om du använder en app som inte finns i listan ovan kan du lära Omarchy att sätta tema för den själv med en mall. Lägg en fil i `~/.config/omarchy/themed/` döpt efter konfigurationen den genererar plus ett `.tpl`-tillägg, och skriv konfigurationen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` till och med `{{ color15 }}`, och resten av paletten som platshållare. Varje gång du byter tema genereras filen på nytt med det temats färger.

Det finns en fullständigt kommenterad `alacritty.toml.tpl.sample` i den mappen att kopiera från. Den listar varje variabel du kan använda, plus modifierarna `_strip` och `_rgb` för appar som vill ha sina färger utan `#` eller som decimal RGB. Dina mallar har företräde framför Omarchys egna, så du kan också använda detta för att åsidosätta hur en inbyggd app får sitt tema.

### Distribuera ditt tema

För att dela ditt tema lägger du det på en offentlig git-server, som GitHub. Sedan kan folk installera det med _Utseende > Tema > Installera_ i Omarchy-menyn (`Super + Space`) med den URL:en.

Döp repot till `omarchy-[themename]-theme`, så visas temat korrekt som bara `[themename]` i menyn för temaval efter installationen. Det där `[themename]` blir temats mappnamn, så det finns regler för det:

- Det måste börja med en bokstav, en siffra eller ett understreck.
- Resten får innehålla bokstäver, siffror, `.`, `_`, `+` och `-`.
- Versaler görs om till gemener åt dig.
- Allt annat, som ett mellanslag, ett citattecken eller ett icke-engelskt tecken, avvisas vid installationen.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` och `omarchy-c++-theme` installeras alla utan problem.

Du kan få ditt tema tillagt på [sidan med extra teman](https://omarchy.org/themes/) genom att skicka en pull request till [repot omarchy-site](https://github.com/omacom-io/omarchy-site).

### Vad ett installerat tema kan innehålla

Att installera någons tema ska ändra hur ditt skrivbord ser ut, aldrig vad det kör. Så Omarchy behandlar de två tematyperna olika:

- **Ett tema du skriver själv** i `~/.config/omarchy/themes` kan innehålla vad du vill. Det är din maskin och din fil, och Omarchy tillämpar allt.
- **Ett tema installerat från någon annans repo** med `omarchy theme install` behåller allt som är färg, och förlorar den handfull filer som skulle köra kod på din maskin.

Vad som tas bort från ett installerat tema, och varför:

| Fil | Varför den tas bort |
| --- | --- |
| Alla `.lua`-filer | Ett temas `hyprland.lua` är Lua som din kompositor kör vid inloggning |
| Terminalkonfigurationerna (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfiguration namnger programmet som din terminal startar |
| `vscode.json` | Den namnger ett VSCode-tillägg som ska installeras |

Om inte temat har en `theme.toml` fungerar allt annat fortfarande exakt som temats författare skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunderna, förhandsvisningarna och alla ikoner, markörer, skärmsläckare och typsnitt behålls alla. Bara det som togs bort genereras på nytt från `colors.toml` på din maskin. Så om du distribuerar ett tema ska du inte bygga det kring de filerna. Lägg samma utseende i en `theme.toml` i stället, så fungerar de för alla som installerar det.

Omarchy skiljer de två typerna åt genom om temat har sitt eget git-repo inuti sig, vilket är det som `omarchy theme install` lämnar efter sig när det klonar.

## En fil för hela temat

En `theme.toml` kan innehålla allt: färgerna, hur genomskinliga terminaler är, fönstrens layout, mellanrum, hörn, skuggor, animationer, titelfält och bildramar, listen, menyn och panelerna, musmarkörerna och logotypen i About. Den kan också arrangera listen, dockan och ikonerna på skrivbordet, och dina är tillbaka när du byter till ett annat tema. Sedan ligger bara bilderna bredvid den, och de äldre filerna ignoreras. Den kan också innehålla en ljus och en mörk version av temat:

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

Växla mellan dem med `omarchy theme mode light` och `omarchy theme mode dark`. [Varje inställning listas här](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
