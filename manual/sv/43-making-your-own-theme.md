# Att skapa ditt eget tema

Ett tema är en mapp i `~/.config/omarchy/themes`. Dess hjärta är en färgfil, `colors.toml`, som Omarchy förvandlar till matchande konfigurationer för varje app det sätter tema på. Så länge ditt tema ligger i den mappen finns det med i menyn för temaval.

Det finns tre sätt att skapa ett:

- **Med en agent.** Välj _Vibe Studios > Theme_ i agentpanelen, öppna Theme Studio från appstartaren eller kör `omarchy studio theme`, och beskriv en look, en stämning eller en plats. Theme Studio ritar temat som ett skrivbord medan din agent arbetar med det. Klicka på skrivbordet för att se menyn och panelerna, och igen för att bara se bakgrunden, ändra valfri färg eller bakgrund själv och tryck på _Apply theme_ när du gillar det. Bocka för _A full theme_ för att få ett med allt ett tema kan innehålla: ljust och mörkt, fönsterhörn, mellanrum och kanter, animationer, genomskinliga terminaler, menyer, markörer och logotyper. _In this theme_ visar vad ett tema har och lägger till det som saknas, så ett enkelt tema kan växa senare.
- **För hand.** Kopiera ett av de befintliga temana som bas (titta i `/usr/share/omarchy/themes`), justera sedan till din förtjusning.
- **Med Aether.** Den medföljande applikationen Aether låter dig skapa ett nytt tema med ett härligt GUI för att leka med färger och söka efter bakgrunder. Starta den från apprutnätet på `Super + Alt + Space`.

### Vad colors.toml sätter tema på

Huvudfilen du ska justera är `colors.toml`. Den definierar färguppsättningen som används för att generera konfigurationer för:

- Hela Omarchy-skalet (listen överst, menyn, aviseringar, OSD och låsskärmen) och Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) och btop
- Chrome och andra Chromium-webbläsare
- Neovim, Helix, VSCode och Obsidian
- Qt-appar, appikonerna, inmatningsmetoden och skärmdelningsväljaren
- Tangentbordets bakgrundsbelysning
- Flera AI-verktyg (Claude, Pi, Hermes, T3 Code, Herdr)

### Ljust läge

Om du gör ett tema i ljust läge sätter du `mode = "light"` högst upp i din `colors.toml`. Då paras det automatiskt ihop med ljust läge för alla appar. (Att släppa en tom fil som heter `light.mode` i roten av ditt tema fungerar också.)

### Start- och inloggningsskärmar

Skärmen som ber om diskens lösenord vid start, och inloggningsskärmen, ritar Omarchy-logotypen i ditt temas `accent`-färg på dess `background`, med lösenordsfältet i dess `foreground` och `red` för ett fel lösenord. Det finns inget extra att skicka med till dem, men ett tema kan det: en `splash/unlock.png` tar logotypens plats, och en `splash/shutdown.png` tar avstängningsskärmens ikon. Små bilder på upp till 320 gånger 200 pixlar behandlas som pixelkonst och förstoras i hela steg; större bilder renderas mjukt i full upplösning (upp till 1920 gånger 1200 för upplåsning och 960 gånger 540 för avstängning). En `unlock.png` eller `preview-unlock.png` bredvid `colors.toml` används inte. På Apple Silicon-Macar behåller skärmen för disklösenord Omarchys standardutseende oavsett tema.

### Startljud

Ett tema kan hälsa dig med ett ljud när du loggar in. Lägg till en `startup.mp3`, `startup.ogg` eller `startup.wav` på ungefär två sekunder i roten av ditt tema; allt efter två och en halv sekund klipps bort. Startljud är avstängda tills du sätter på dem under _Appearance > Sounds > Startup_, som också spelar det aktuella temats ljud så att du kan höra det. För att höra det igen kör du `omarchy theme startup sound play`.

### Ikoner, markörer, en skärmsläckare och typsnitt

Ett tema kan gå bortom färger och ha egna av vart och ett av dem. De visas medan ditt tema är på, och det som folk själva hade valt kommer tillbaka med nästa tema:

- `icons/` innehåller appikoner, upplagda som [en ikonuppsättning](39-themes.md).
- `cursors/` innehåller musmarkörer, upplagda som en marköruppsättning.
- `screensaver/` innehåller en `screensaver.mp4` som loopar, eller en `screensaver.frag`-shader som grafikkortet ska rita.
- `fonts/` innehåller typsnitt för listen, menyerna och aviseringarna. `family`, typsnittets namn, och `file`, dess fil i mappen, väljer ett: under `[font]` i `shell.toml` för ett tema med en `colors.toml`, eller under `[shell.font]` för ett med en `theme.toml`, som innehåller hela temat och tar `colors.toml`:s plats. Terminalen behåller det typsnitt folk har valt, om inte en `theme.toml` har ett `font` under `[terminal]`.

### Att sätta tema på appar som Omarchy inte täcker

Om du använder en app som inte finns i listan ovan kan du själv lära Omarchy att sätta tema på den med en mall. Lägg en fil i `~/.config/omarchy/themed/` uppkallad efter konfigurationen den genererar plus filändelsen `.tpl`, och skriv konfigurationen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` till och med `{{ color15 }}`, och resten av paletten som platshållare. Varje gång du byter tema regenereras filen med det temats färger.

Det finns en fullständigt kommenterad `alacritty.toml.tpl.sample` i den mappen att kopiera från. Den listar varje variabel du kan använda, plus modifierarna `_strip` och `_rgb` för appar som vill ha sina färger utan `#` eller som decimal RGB. Dina mallar har prioritet över Omarchys egna, så du kan också använda detta för att åsidosätta hur en inbyggd app får sitt tema.

### Att distribuera ditt tema

För att dela ditt tema lägger du det på en offentlig git-server, som GitHub. Sedan kan folk installera det med _Appearance > Theme > Install_ i Omarchy-menyn (`Super + Space`) med den URL:en.

Namnge repot `omarchy-[themename]-theme`, så visas temat korrekt som bara `[themename]` i menyn för temaval efter installationen. Det `[themename]` blir temats katalognamn, så det finns regler för det:

- Det måste börja med en bokstav, en siffra eller ett understreck.
- Resten får innehålla bokstäver, siffror, `.`, `_`, `+` och `-`.
- Versaler görs om till gemener åt dig.
- Allt annat, som ett mellanslag, ett citationstecken eller ett icke-engelskt tecken, avvisas vid installationen.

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
| Terminalkonfigurationerna (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfiguration namnger programmet din terminal startar |
| `vscode.json` | Den namnger ett VSCode-tillägg som ska installeras |

Om inte temat har en `theme.toml` fungerar allt annat fortfarande exakt som temaförfattaren skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunderna, förhandsvisningarna och alla ikoner, markörer, skärmsläckare och typsnitt behålls alla. Bara det som togs bort regenereras från `colors.toml` på din maskin. Så om du distribuerar ett tema, bygg det inte runt de filerna. Lägg samma utseende i en `theme.toml` i stället, så fungerar de för alla som installerar det.

Omarchy skiljer de två typerna åt genom om temat har sitt eget git-repo inuti sig, vilket är vad `omarchy theme install` lämnar efter sig när det klonar.

## En fil för hela temat

En `theme.toml` kan innehålla allt: färgerna, hur genomskinliga terminaler är, fönstrens layout, mellanrum, hörn, skuggor, animationer, titelrader och bildramar, listen, menyn och panelerna, musmarkörerna och logotypen i About. Den kan också arrangera listen, dockan och ikonerna på skrivbordet, och dina är tillbaka när du byter till ett annat tema. Sedan ligger bara bilderna bredvid den, och de äldre filerna ignoreras. Den kan också innehålla en ljus och en mörk version av temat:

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
