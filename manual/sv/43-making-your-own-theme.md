# Skapa ditt eget tema

Ett tema är en mapp i `~/.config/omarchy/themes`. Dess hjärta är en fil med färger, `colors.toml`, som Omarchy förvandlar till matchande konfigurationer för varje app som den sätter tema på. Så länge ditt tema finns i den mappen är det med i menyn för temaval.

Det finns tre sätt att göra ett:

- **Med en agent.** Välj _Vibe Studios > Theme_ i agentpanelen, öppna Theme Studio från appstartaren eller kör `omarchy studio theme`, och beskriv en look, en stämning eller en plats. Theme Studio ritar temat som ett skrivbord medan din agent arbetar med det. Klicka på skrivbordet för att se menyn och panelerna, och en gång till för att bara se bakgrundsbilden, ändra vilken färg eller bakgrundsbild du vill själv, och tryck på _Apply theme_ när du gillar det. Bocka i _A full theme_ för att få ett tema med allt som ett tema kan innehålla: ljust och mörkt, fönsterhörn, mellanrum och ramar, animationer, genomskinliga terminaler, menyer, markörer och logotyper. _In this theme_ visar vad ett tema har och lägger till det som saknas, så att ett enkelt tema kan växa senare.
- **För hand.** Kopiera ett av de befintliga temana som grund (titta i `/usr/share/omarchy/themes`), och pilla sedan vidare tills du är helt nöjd.
- **Med Aether.** Den medföljande appen Aether låter dig skapa ett nytt tema med ett härligt GUI där du kan leka med färger och söka efter bakgrunder. Starta den från apprutnätet med `Super + Alt + Space`.

### Vad colors.toml sätter tema på

Huvudfilen du ska pilla med är `colors.toml`. Den definierar färguppsättningen som används för att generera konfigurationer för:

- Hela Omarchy-skalet (toppfältet, menyn, aviseringar, OSD och låsskärmen) och Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) och btop
- Chrome och andra Chromium-webbläsare
- Neovim, Helix, VSCode och Obsidian
- Qt-appar, appikonerna, inmatningsmetoden och väljaren för skärmdelning
- Tangentbordsbelysningen
- Flera AI-verktyg (Claude, Pi, Hermes, T3 Code, Herdr)

### Ljust läge

Om du gör ett tema med ljust läge anger du `mode = "light"` överst i din `colors.toml`. Då kopplas det automatiskt till ljust läge för alla appar. (Att lägga en tom fil med namnet `light.mode` i temats rot fungerar också.)

### Start- och inloggningsskärmar

Skärmen som frågar efter disklösenordet vid start, och inloggningsskärmen, ritar Omarchy-logotypen i ditt temas `accent`-färg på dess `background`, med lösenordsfältet i dess `foreground` och `red` för ett felaktigt lösenord. Du behöver inte skicka med något extra för dem, men ett tema kan göra det: en `splash/unlock.png` tar logotypens plats, och en `splash/shutdown.png` tar platsen för avstängningsskärmens ikon. Små bilder på upp till 320 gånger 200 pixlar behandlas som pixelkonst och förstoras i hela steg; större bilder renderas mjukt i full upplösning (upp till 1920 gånger 1200 för upplåsning och 960 gånger 540 för avstängning). För att få en bild att röra sig lägger du dess nästa bildrutor bredvid den som `unlock-2.png`, `unlock-3.png` och så vidare (eller `shutdown-2.png`), upp till 16 av samma storlek: upplåsningsbilden spelas upp medan disken låses upp, och avstängningsbilden tills maskinen är avstängd. En `unlock.png` eller `preview-unlock.png` bredvid `colors.toml` används inte. På Mac-datorer med Apple Silicon behåller skärmen för disklösenord Omarchys standardutseende oavsett tema.

### Startljud

Ett tema kan hälsa dig välkommen med ett ljud när du loggar in. Lägg en `startup.mp3`, `startup.ogg` eller `startup.wav` på ungefär två sekunder i temats rot; allt efter två och en halv sekund klipps bort. Startljud är avstängda tills du slår på dem under _Appearance > Sounds > Startup_, där också det aktuella temats ljud spelas upp så att du kan höra det. För att höra det igen kör du `omarchy theme startup sound play`.

### Ikoner, markörer, en skärmsläckare och teckensnitt

Ett tema kan gå längre än färger och ha med sina egna av var och en av dem. De visas medan ditt tema är aktivt, och det som folk själva hade valt kommer tillbaka med nästa tema:

- `icons/` innehåller appikoner, upplagda som [en ikonuppsättning](39-themes.md). För att använda en uppsättning som Omarchy redan har anger du den i `theme.toml` i stället: `name = "Cutout"` under `[icons]`.
- `cursors/` innehåller musmarkörer, upplagda som en marköruppsättning.
- `screensaver/` innehåller en `screensaver.mp4` som går i loop, eller en `screensaver.frag`-shader som grafikkortet ska rita.
- `fonts/` innehåller teckensnitt för fältet, menyerna och aviseringarna. `family`, teckensnittets namn, och `file`, dess fil i mappen, väljer ett: under `[font]` i `shell.toml` för ett tema med en `colors.toml`, eller under `[shell.font]` för ett tema med en `theme.toml`, som innehåller hela temat och ersätter `colors.toml`. Terminalen behåller teckensnittet som folk själva valt, om inte en `theme.toml` har ett `font` under `[terminal]`.

### Sätta tema på appar som Omarchy inte täcker

Om du använder en app som inte finns i listan ovan kan du själv lära Omarchy att sätta tema på den med en mall. Lägg en fil i `~/.config/omarchy/themed/` med namnet på konfigurationen den genererar plus filändelsen `.tpl`, och skriv konfigurationen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` till `{{ color15 }}` och resten av paletten som platshållare. Varje gång du byter tema genereras filen på nytt med det temats färger.

Det finns en fullt kommenterad `alacritty.toml.tpl.sample` i den mappen att kopiera från. Den listar alla variabler du kan använda, plus modifierarna `_strip` och `_rgb` för appar som vill ha sina färger utan `#` eller som decimal RGB. Dina mallar går före Omarchys egna, så du kan också använda detta för att ta över hur en inbyggd app får sitt tema.

### Distribuera ditt tema

För att dela ditt tema lägger du det på en offentlig git-server, som GitHub. Sedan kan folk installera det med din URL via _Appearance > Theme > Install_ i Omarchy-menyn (`Super + Space`).

Ge repot namnet `omarchy-[themename]-theme`, så visas temat korrekt som bara `[themename]` i menyn för temaval efter installationen. Det `[themename]` blir temats mappnamn, så det finns regler för det:

- Det måste börja med en bokstav, en siffra eller ett understreck.
- Resten får innehålla bokstäver, siffror, `.`, `_`, `+` och `-`.
- Versaler görs om till gemener åt dig.
- Allt annat, som ett mellanslag, ett citattecken eller ett icke-engelskt tecken, avvisas vid installationen.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` och `omarchy-c++-theme` går alla fint att installera.

Du kan få ditt tema tillagt på [sidan med extrateman](https://omarchy.org/themes/) genom att skicka en pull request till [repot omarchy-site](https://github.com/omacom-io/omarchy-site).

### Vad ett installerat tema kan innehålla

Att installera någons tema ska ändra hur ditt skrivbord ser ut, aldrig vad det kör. Därför behandlar Omarchy de två slagen av teman olika:

- **Ett tema du skriver själv** i `~/.config/omarchy/themes` kan innehålla precis vad du vill. Det är din maskin och din fil, och Omarchy använder allt.
- **Ett tema som installerats från någon annans repo** med `omarchy theme install` behåller allt som är färg, och tappar den handfull filer som skulle köra kod på din maskin.

Vad som tas bort från ett installerat tema, och varför:

| Fil | Varför den tas bort |
| --- | --- |
| Vilken `.lua`-fil som helst | Ett temas `hyprland.lua` är Lua som din kompositor kör vid inloggning |
| Terminalkonfigurationerna (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfiguration anger vilket program din terminal startar |
| `vscode.json` | Den anger ett VSCode-tillägg att installera |

Om inte temat har en `theme.toml` fungerar allt annat fortfarande precis som temaförfattaren skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunderna, förhandsvisningarna och alla ikoner, markörer, skärmsläckare och teckensnitt behålls. Bara det som togs bort genereras på nytt från `colors.toml` på din maskin. Så om du distribuerar ett tema, bygg det inte runt de filerna. Lägg samma utseende i en `theme.toml` i stället, så fungerar det för alla som installerar det.

Omarchy skiljer de två slagen åt genom om temat har sitt eget git-repo inuti sig, vilket är vad `omarchy theme install` lämnar efter sig när det klonar.

## En fil för hela temat

En `theme.toml` kan innehålla allt: färgerna, hur genomskinliga terminalerna är, fönstrens layout, mellanrum, hörn, skuggor, animationer, titelrader och bildramar, fältet, menyn och panelerna, musmarkörerna och logotypen i About. Den kan också ordna fältet, dockan och ikonerna på skrivbordet, och dina egna är tillbaka när du byter till ett annat tema. Då är det bara bilderna som ligger bredvid den, och de äldre filerna ignoreras. Den kan också innehålla en ljus och en mörk version av temat:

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

Växla mellan dem med `omarchy theme mode light` och `omarchy theme mode dark`. [Alla inställningar listas här](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
