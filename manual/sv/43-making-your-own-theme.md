# Skapa ditt eget tema

Ett tema är en mapp i `~/.config/omarchy/themes`. Dess hjärta är en enda färgfil, `colors.toml`, som Omarchy förvandlar till matchande konfigurationer för varje app som den sätter tema på. Så länge ditt tema ligger i den mappen finns det med i menyn för temaval.

Det finns tre sätt att göra ett:

- **Med en agent.** Välj _Vibe Studios > Tema_ i agentpanelen, öppna Theme Studio från appstartaren, eller kör `omarchy studio theme`, och beskriv ett utseende, en stämning eller en plats. Theme Studio ritar temat som ett skrivbord medan din agent arbetar på det. Klicka på skrivbordet för att se bakgrundsbilden utan fönster, ändra själv vilken färg eller bakgrundsbild du vill, och tryck på _Använd tema_ när du gillar det.
- **För hand.** Kopiera ett av de befintliga temana som grund (titta i `/usr/share/omarchy/themes`), och justera sedan tills du är helt nöjd.
- **Med Aether.** Med den medföljande appen Aether kan du skapa ett nytt tema i ett härligt GUI där du leker med färger och söker efter bakgrunder. Starta den från apprutnätet med `Super + Alt + Space`.

### Vad colors.toml sätter tema för

Den viktigaste filen du behöver justera är `colors.toml`. Den definierar den färguppsättning som används för att generera konfigurationer för:

- Hela Omarchy-skalet (översta raden, menyn, aviseringar, OSD och låsskärmen) och Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) och btop
- Chrome och andra Chromium-webbläsare
- Neovim, Helix, VSCode och Obsidian
- Qt-appar, appikonerna, inmatningsmetoden och väljaren för skärmdelning
- Tangentbordets bakgrundsbelysning
- Flera AI-verktyg (Claude, Pi, Hermes, T3 Code, Herdr)

### Ljust läge

Om du gör ett tema i ljust läge sätter du `mode = "light"` överst i din `colors.toml`. Då paras det automatiskt ihop med ljust läge för alla appar. (Det fungerar också att lägga en tom fil med namnet `light.mode` i roten av ditt tema.)

### Start- och inloggningsskärmar

Skärmen som frågar efter diskens lösenord vid start, och inloggningsskärmen, ritar Omarchy-logotypen i ditt temas `accent`-färg på dess `background`, med lösenordsfältet i dess `foreground` och `red` för ett felaktigt lösenord. Det finns inget extra att skicka med för dem, och ett temas `unlock.png` eller `preview-unlock.png` används inte. På Apple Silicon-Macar behåller skärmen för diskens lösenord Omarchys standardutseende oavsett tema.

### Startljud

Ett tema kan hälsa dig välkommen med ett ljud när du loggar in. Lägg till en `startup.mp3`, `startup.ogg` eller `startup.wav` på ungefär två sekunder i roten av ditt tema; allt efter två och en halv sekund klipps bort. Startljud är avstängda tills du slår på dem under _Utseende > Ljud > Start_, som också spelar upp det aktuella temats ljud så att du kan höra det. För att höra det igen kör du `omarchy theme startup sound play`.

### Sätta tema på appar som Omarchy inte täcker

Om du använder en app som inte finns i listan ovan kan du själv lära Omarchy att sätta tema på den med en mall. Lägg en fil i `~/.config/omarchy/themed/` med samma namn som konfigurationen den genererar plus filändelsen `.tpl`, och skriv konfigurationen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` till `{{ color15 }}` och resten av paletten som platshållare. Varje gång du byter tema genereras filen på nytt med det temats färger.

Det finns en fullt kommenterad `alacritty.toml.tpl.sample` i den mappen att kopiera från. Den listar varje variabel du kan använda, plus modifierarna `_strip` och `_rgb` för appar som vill ha sina färger utan `#` eller som decimal RGB. Dina mallar har företräde framför Omarchys egna, så du kan också använda detta för att åsidosätta hur en inbyggd app får sitt tema.

### Distribuera ditt tema

För att dela ditt tema lägger du det på en offentlig git-server, som GitHub. Sedan kan andra installera det med _Utseende > Tema > Installera_ i Omarchy-menyn (`Super + Space`) med den URL:en.

Döp repot till `omarchy-[themename]-theme`, så visas temat korrekt som bara `[themename]` i menyn för temaval efter installationen. Det `[themename]` blir temats katalog namn, så det finns regler för det:

- Det måste börja med en bokstav, en siffra eller ett understreck.
- Resten får innehålla bokstäver, siffror, `.`, `_`, `+` och `-`.
- Versaler görs om till gemener åt dig.
- Allt annat, som ett mellanslag, ett citattecken eller ett icke-engelskt tecken, nekas vid installationen.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` och `omarchy-c++-theme` går alla bra att installera.

Du kan få ditt tema tillagt på [sidan med extra teman](https://omarchy.org/themes/) genom att skicka en pull request till [repot omarchy-site](https://github.com/omacom-io/omarchy-site).

### Vad ett installerat tema får innehålla

Att installera någon annans tema ska ändra hur ditt skrivbord ser ut, aldrig vad det kör. Därför behandlar Omarchy de två sorternas teman olika:

- **Ett tema du skriver själv** i `~/.config/omarchy/themes` kan innehålla vad du vill. Det är din maskin och din fil, och Omarchy tillämpar allt.
- **Ett tema som installerats från någon annans repo** med `omarchy theme install` behåller allt som är färg, och förlorar den handfull filer som skulle köra kod på din maskin.

Vad som tas bort från ett installerat tema, och varför:

| Fil | Varför den tas bort |
| --- | --- |
| Vilken `.lua`-fil som helst | Ett temas `hyprland.lua` är Lua som din compositor kör vid inloggning |
| Terminalkonfigurationerna (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfiguration anger vilket program din terminal startar |
| `vscode.json` | Den anger ett VSCode-tillägg som ska installeras |

Om inte temat har en `theme.toml` fungerar allt annat fortfarande exakt som temats författare skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunderna och förhandsvisningarna behålls alla. Bara det som togs bort genereras på nytt från `colors.toml` på din maskin. Så om du distribuerar ett tema ska du inte bygga det kring de filerna. Lägg samma utseende i en `theme.toml` i stället, så fungerar de för alla som installerar det.

Omarchy skiljer de två sorterna åt genom att se om temat har ett eget git-repo inuti sig, vilket är vad `omarchy theme install` lämnar efter sig när det klonar.

## En fil för hela temat

En `theme.toml` kan innehålla allt: färgerna, hur genomskinliga terminalerna är, fönstrens layout, mellanrum, hörn, skuggor och animationer, raden, menyn och panelerna, muspekarna och logotypen i Om. Då ligger bara bilderna bredvid den, och de äldre filerna ignoreras. Den kan också innehålla en ljus och en mörk version av temat:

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
