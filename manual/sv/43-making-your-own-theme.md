# Att skapa ditt eget tema

Ett tema är en mapp i `~/.config/omarchy/themes`. Dess hjärta är en enda fil med färger, `colors.toml`, som Omarchy förvandlar till matchande konfigurationer för varje app som den ger tema. Så länge ditt tema ligger i den mappen finns det med i menyn för temaval.

Det finns tre sätt att göra ett:

- **Med en agent.** Välj _Vibe Studios > Theme_ i agentpanelen, öppna Theme Studio från appstartaren eller kör `omarchy studio theme`, och beskriv ett utseende, en stämning eller en plats. Theme Studio ritar temat som ett skrivbord medan din agent arbetar med det. Klicka på skrivbordet för att se menyn och panelerna, och igen för att bara se bakgrundsbilden, ändra vilken färg eller bakgrundsbild du vill själv, och tryck på _Apply theme_ när du gillar det. Kryssa i _A full theme_ för att få ett tema med allt ett tema kan innehålla: ljust och mörkt, fönsterhörn, mellanrum och kanter, animationer, genomskinliga terminaler, menyer, markörer och logotyper. _In this theme_ visar vad ett tema har och lägger till det som saknas, så ett enkelt tema kan växa senare.
- **För hand.** Kopiera ett av de befintliga temana som grund (titta i `/usr/share/omarchy/themes`), och justera sedan tills du är nöjd.
- **Med Aether.** Med den medföljande appen Aether kan du skapa ett nytt tema i ett behagligt GUI där du leker med färger och letar efter bakgrunder. Starta den från apprutnätet på `Super + Alt + Space`.

### Vad colors.toml ger tema

Den viktigaste filen du behöver justera är `colors.toml`. Den definierar färguppsättningen som används för att generera konfigurationer för:

- Hela Omarchy-skalet (översta fältet, meny, aviseringar, OSD och låsskärm) och Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) och btop
- Chrome och andra Chromium-baserade webbläsare
- Neovim, Helix, VSCode och Obsidian
- Qt-appar, appikonerna, inmatningsmetoden och väljaren för skärmdelning
- Tangentbordets bakgrundsbelysning
- Flera AI-verktyg (Claude, Pi, Hermes, T3 Code, Herdr)

### Ljust läge

Om du gör ett tema i ljust läge sätter du `mode = "light"` högst upp i din `colors.toml`. Då kopplas det automatiskt till ljust läge för alla appar. (Det fungerar också att lägga en tom fil med namnet `light.mode` i roten på ditt tema.)

### Start- och inloggningsskärmar

Skärmen som frågar efter lösenordet till disken vid start, och inloggningsskärmen, ritar Omarchy-logotypen i ditt temas `accent`-färg mot dess `background`, med lösenordsfältet i dess `foreground` och `red` vid fel lösenord. Du behöver inte skicka med något extra för dem, men ett tema kan göra det: en `splash/unlock.png` tar logotypens plats, och en `splash/shutdown.png` tar avstängningsskärmens ikons plats. Små bilder upp till 320 gånger 200 pixlar behandlas som pixelkonst och förstoras i hela steg; större bilder återges mjukt i full upplösning (upp till 1920 gånger 1200 för unlock och 960 gånger 540 för shutdown). För att få en bild att röra sig lägger du dess följande bildrutor bredvid den som `unlock-2.png`, `unlock-3.png` och så vidare (eller `shutdown-2.png`), upp till 16 stycken i samma storlek: unlock-bilden spelas medan disken låses upp, och shutdown-bilden tills maskinen har stängts av. En `unlock.png` eller `preview-unlock.png` bredvid `colors.toml` används inte. På Mac-datorer med Apple Silicon behåller skärmen för lösenordet till disken Omarchys standardutseende oavsett tema.

### Startljud

Ett tema kan hälsa dig välkommen med ett ljud när du loggar in. Lägg en `startup.mp3`, `startup.ogg` eller `startup.wav` på ungefär två sekunder i roten på ditt tema; allt efter två och en halv sekund klipps bort. Startljud är avstängda tills du slår på dem under _Appearance > Sounds > Startup_, där det aktuella temats ljud också spelas så att du kan höra det. Kör `omarchy theme startup sound play` för att höra det igen.

### Ikoner, markörer, en skärmsläckare och typsnitt

Ett tema kan gå längre än färger och ha med sig egna varianter av vart och ett av följande. De visas medan ditt tema är aktivt, och det som användarna själva hade valt kommer tillbaka med nästa tema:

- `icons/` innehåller appikoner, ordnade som [ett ikonpaket](39-themes.md). Om du vill använda ett paket som Omarchy redan har anger du dess namn i `theme.toml` i stället: `name = "Cutout"` under `[icons]`. Om båda finns läggs dina ikoner över det paketet.
- `cursors/` innehåller musmarkörer, ordnade som ett markörpaket.
- `screensaver/` innehåller en `screensaver.mp4` som spelas i loop, eller en `screensaver.frag`-shader som grafikkortet ritar.
- `fonts/` innehåller typsnitt för fältet, menyerna och aviseringarna. `family`, typsnittets namn, och `file`, dess fil i mappen, väljer ett: under `[font]` i `shell.toml` för ett tema med en `colors.toml`, eller under `[shell.font]` för ett tema med en `theme.toml`, som innehåller hela temat och ersätter `colors.toml`. Terminalen behåller det typsnitt som användarna har valt, om inte en `theme.toml` har ett `font` under `[terminal]`.

### Att ge tema till appar som Omarchy inte täcker

Om du använder en app som inte finns med i listan ovan kan du själv lära Omarchy att ge den tema med en mall. Lägg en fil i `~/.config/omarchy/themed/` med samma namn som konfigurationen den genererar plus ändelsen `.tpl`, och skriv konfigurationen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` till `{{ color15 }}` och resten av paletten som platshållare. Varje gång du byter tema återskapas filen med det temats färger.

I den mappen finns en fullständigt kommenterad `alacritty.toml.tpl.sample` att kopiera från. Den listar alla variabler du kan använda, samt modifierarna `_strip` och `_rgb` för appar som vill ha sina färger utan `#` eller som decimal RGB. Dina mallar prioriteras före Omarchys egna, så du kan också använda detta för att åsidosätta hur en inbyggd app får tema.

### Att distribuera ditt tema

För att dela ditt tema lägger du det på en offentlig git-server, till exempel GitHub. Sedan kan andra installera det via _Appearance > Theme > Install_ i Omarchy-menyn (`Super + Space`) med den URL:en.

Namnge repot `omarchy-[themename]-theme`, så visas temat korrekt som enbart `[themename]` i menyn för temaval efter installationen. Det `[themename]` blir temats katalognamn, så det finns regler för det:

- Det måste börja med en bokstav, en siffra eller ett understreck.
- Resten får innehålla bokstäver, siffror, `.`, `_`, `+` och `-`.
- Versaler omvandlas till gemener åt dig.
- Allt annat, till exempel ett mellanslag, ett citattecken eller ett tecken som inte är engelskt, avvisas vid installationen.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` och `omarchy-c++-theme` går alla bra att installera.

Du kan få ditt tema tillagt på [sidan med extra teman](https://omarchy.org/themes/) genom att skicka en pull request till [repot omarchy-site](https://github.com/omacom-io/omarchy-site).

### Vad ett installerat tema kan innehålla

Att installera någon annans tema ska ändra hur ditt skrivbord ser ut, aldrig vad det kör. Därför behandlar Omarchy de två typerna av teman olika:

- **Ett tema du skriver själv** i `~/.config/omarchy/themes` kan innehålla vad du vill. Det är din maskin och din fil, och Omarchy tillämpar allt.
- **Ett tema som installerats från någon annans repo** med `omarchy theme install` behåller allt som handlar om färg, och förlorar den lilla mängd filer som skulle köra kod på din maskin.

Det här tas bort från ett installerat tema, och därför:

| Fil | Varför den tas bort |
| --- | --- |
| Alla `.lua`-filer | Ett temas `hyprland.lua` är Lua som din kompositor kör vid inloggning |
| Terminalkonfigurationerna (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfiguration anger vilket program din terminal startar |
| `vscode.json` | Den anger ett VSCode-tillägg som ska installeras |

Om temat inte har någon `theme.toml` fungerar allt annat fortfarande exakt så som temats skapare skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunderna, förhandsvisningarna och eventuella ikoner, markörer, skärmsläckare och typsnitt behålls alla. Bara det som togs bort återskapas från `colors.toml` på din maskin. Så om du distribuerar ett tema ska du inte bygga det kring de filerna. Lägg samma utseende i en `theme.toml` i stället, så fungerar det för alla som installerar det.

Omarchy skiljer de två typerna åt genom att kontrollera om temat har ett eget git-repo inuti sig, vilket är vad `omarchy theme install` lämnar efter sig när det klonar.

## En fil för hela temat

En `theme.toml` kan innehålla allt: färgerna, hur genomskinliga terminalerna är, fönstrens layout, mellanrum, hörn, skuggor, animationer, titellister och bildramar, fältet, menyn och panelerna, musmarkörerna och logotypen i Om. Den kan också ordna fältet, dockan och ikonerna på skrivbordet, och dina egna kommer tillbaka när du byter till ett annat tema. Då ligger bara bilderna bredvid den, och de äldre filerna ignoreras. Den kan också innehålla både en ljus och en mörk version av temat:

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

Byt mellan dem med `omarchy theme mode light` och `omarchy theme mode dark`. [Alla inställningar listas här](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
