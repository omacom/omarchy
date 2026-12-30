# Skapa ditt eget tema

Ett tema är en mapp i `~/.config/omarchy/themes`. Dess hjärta är en färgfil, `colors.toml`, som Omarchy förvandlar till matchande konfigurationer för varje app den ger tema. Så länge ditt tema ligger i den mappen finns det med i menyn för temaval.

Det finns tre sätt att göra ett:

- **Med en agent.** Välj _Vibe Studios > Theme_ i agentpanelen, öppna Theme Studio från appstartaren eller kör `omarchy studio theme`, och beskriv en look, en stämning eller en plats. Theme Studio ritar temat som ett skrivbord medan din agent arbetar med det. Klicka på skrivbordet för att se menyn och panelerna, och igen för att bara se bakgrunden, ändra valfri färg eller bakgrund själv och tryck på _Apply theme_ när du gillar det. Kryssa i _A full theme_ för att få ett med allt ett tema kan innehålla: ljust och mörkt, fönsterhörn, mellanrum och kanter, animationer, genomskinliga terminaler, menyer, markörer och logotyper. _In this theme_ visar vad ett tema har och lägger till det som saknas, så ett enkelt tema kan växa senare.
- **För hand.** Kopiera ett av de befintliga temana som grund (leta i `/usr/share/omarchy/themes`), och justera sedan till din förtjusning.
- **Med Aether.** Den medföljande appen Aether låter dig skapa ett nytt tema med ett ljuvligt GUI för att leka med färger och söka efter bakgrunder. Starta den från apprutnätet med `Super + Alt + Space`.

### Vad colors.toml ger tema till

Den viktigaste filen du behöver justera är `colors.toml`. Den definierar färguppsättningen som används för att generera konfigurationer för:

- Hela Omarchy-skalet (översta raden, meny, aviseringar, OSD och låsskärm) och Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) och btop
- Chrome och andra Chromium-webbläsare
- Neovim, Helix, VSCode och Obsidian
- Qt-appar, appikonerna, inmatningsmetoden och väljaren för skärmdelning
- Tangentbordets bakgrundsbelysning
- Flera AI-verktyg (Claude, Pi, Hermes, T3 Code, Herdr)

### Ljust läge

Om du gör ett tema med ljust läge, sätt `mode = "light"` längst upp i din `colors.toml`. Då paras det automatiskt ihop med ljust läge för alla appar. (Att lägga en tom fil som heter `light.mode` i roten av ditt tema fungerar också.)

### Start- och inloggningsskärmar

Skärmen som ber om lösenordet till disken vid start, och inloggningsskärmen, ritar Omarchy-logotypen i ditt temas `accent`-färg på dess `background`, med lösenordsfältet i dess `foreground` och `red` för ett felaktigt lösenord. Det finns inget extra att skicka med för dem, men ett tema kan: en `splash/unlock.png` tar logotypens plats, och en `splash/shutdown.png` ikonen på avstängningsskärmen. Små bilder upp till 320 gånger 200 pixlar behandlas som pixelkonst och förstoras i hela steg; större bilder renderas mjukt i full upplösning (upp till 1920 gånger 1200 för upplåsning och 960 gånger 540 för avstängning). För att få en att röra sig, lägg dess nästa bildrutor bredvid den som `unlock-2.png`, `unlock-3.png` och så vidare (eller `shutdown-2.png`), upp till 16 av samma storlek: upplåsningsbilden spelas medan disken låses upp, och avstängningsbilden tills maskinen är avstängd. En `unlock.png` eller `preview-unlock.png` bredvid `colors.toml` används inte. På Apple Silicon-Macar behåller skärmen för diskens lösenord Omarchys standardutseende oavsett tema.

### Startljud

Ett tema kan hälsa dig med ett ljud när du loggar in. Lägg till en `startup.mp3`, `startup.ogg` eller `startup.wav` på ungefär två sekunder i roten av ditt tema; allt efter två och en halv sekund klipps bort. Startljud är avstängda tills du slår på dem under _Appearance > Sounds > Startup_, där det aktuella temats ljud också spelas upp så att du kan höra det. För att höra det igen, kör `omarchy theme startup sound play`.

### Ikoner, markörer, en skärmsläckare och teckensnitt

Ett tema kan gå bortom färger och ta med sina egna av vardera. De visas medan ditt tema är på, och det folk hade valt själva kommer tillbaka med nästa:

- `icons/` innehåller appikoner, upplagda som [ett ikonpaket](39-themes.md).
- `cursors/` innehåller musmarkörer, upplagda som ett markörpaket.
- `screensaver/` innehåller en `screensaver.mp4` som loopar, eller en `screensaver.frag`-shader som grafikkortet ska rita.
- `fonts/` innehåller teckensnitt för raden, menyer och aviseringar. `family`, teckensnittets namn, och `file`, dess fil i mappen, väljer ett: under `[font]` i `shell.toml` för ett tema med en `colors.toml`, eller under `[shell.font]` för ett med en `theme.toml`, som innehåller hela temat och tar platsen för `colors.toml`. Terminalen behåller det teckensnitt folk valt, om inte en `theme.toml` har ett `font` under `[terminal]`.

### Ge tema till appar Omarchy inte täcker

Om du använder en app som inte finns i listan ovan kan du lära Omarchy att ge den tema själv med en mall. Lägg en fil i `~/.config/omarchy/themed/` namngiven efter konfigurationen den genererar plus en `.tpl`-ändelse, och skriv konfigurationen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` till och med `{{ color15 }}`, och resten av paletten som platshållare. Varje gång du byter tema genereras filen om med det temats färger.

Det finns en fullt kommenterad `alacritty.toml.tpl.sample` i den mappen att kopiera från. Den listar varje variabel du kan använda, plus modifierarna `_strip` och `_rgb` för appar som vill ha sina färger utan `#` eller som decimal RGB. Dina mallar har företräde framför Omarchys egna, så du kan också använda detta för att åsidosätta hur en inbyggd app får tema.

### Distribuera ditt tema

För att dela ditt tema, lägg det på en offentlig git-server, som GitHub. Sedan kan folk installera det med _Appearance > Theme > Install_ i Omarchy-menyn (`Super + Space`) med den URL:en.

Namnge repot `omarchy-[themename]-theme`, så visas temat korrekt som bara `[themename]` i menyn för temaval efter installation. Det `[themename]` blir temats katalognamn, så det finns regler för det:

- Det måste börja med en bokstav, en siffra eller ett understreck.
- Resten får innehålla bokstäver, siffror, `.`, `_`, `+` och `-`.
- Versaler omvandlas till gemener åt dig.
- Allt annat, som ett mellanslag, ett citattecken eller ett icke-engelskt tecken, avvisas vid installationen.

Alltså installeras `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` och `omarchy-c++-theme` alla utan problem.

Du kan få ditt tema tillagt på [sidan med extrateman](https://omarchy.org/themes/) genom att skicka en pull request till [omarchy-site-repot](https://github.com/omacom-io/omarchy-site).

### Vad ett installerat tema kan innehålla

Att installera någons tema ska ändra hur ditt skrivbord ser ut, aldrig vad det kör. Så Omarchy behandlar de två slagen av teman olika:

- **Ett tema du skriver själv** i `~/.config/omarchy/themes` kan innehålla vad du vill. Det är din maskin och din fil, och Omarchy tillämpar allt.
- **Ett tema installerat från någon annans repo** med `omarchy theme install` behåller allt som är färg, och förlorar den handfull filer som skulle köra kod på din maskin.

Vad som tas bort från ett installerat tema, och varför:

| Fil | Varför den tas bort |
| --- | --- |
| Alla `.lua`-filer | Ett temas `hyprland.lua` är Lua som din kompositor kör vid inloggning |
| Terminalkonfigurationerna (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfiguration namnger programmet som din terminal startar |
| `vscode.json` | Den namnger ett VSCode-tillägg att installera |

Om temat inte har en `theme.toml` fungerar allt annat fortfarande exakt som temats författare skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunderna, förhandsvisningarna och alla ikoner, markörer, skärmsläckare och teckensnitt behålls alla. Bara det som togs bort genereras om från `colors.toml` på din maskin. Så om du distribuerar ett tema, bygg det inte runt de filerna. Lägg samma utseende i en `theme.toml` istället, så fungerar de för alla som installerar det.

Omarchy skiljer de två slagen åt genom om temat har sitt eget git-repo inuti sig, vilket är det `omarchy theme install` lämnar efter sig när det klonar.

## En fil för hela temat

En `theme.toml` kan innehålla allt: färgerna, hur genomskinliga terminaler är, fönstrens layout, mellanrum, hörn, skuggor, animationer, titelrader och bildramar, raden, menyn och panelerna, musmarkörerna och logotypen i About. Den kan också arrangera raden, dockan och ikonerna på skrivbordet, och dina är tillbaka när du byter till ett annat tema. Då ligger bara bilderna bredvid den, och de äldre filerna ignoreras. Den kan också innehålla en ljus och en mörk version av temat:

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

Växla mellan dem med `omarchy theme mode light` och `omarchy theme mode dark`. [Alla inställningar finns listade här](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
