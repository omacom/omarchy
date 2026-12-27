# Skapa ditt eget tema

Ett tema är en mapp i `~/.config/omarchy/themes`. Dess hjärta är en enda färgfil, `colors.toml`, som Omarchy förvandlar till matchande konfigurationer för varje app som den sätter tema för. Så länge ditt tema ligger i den mappen finns det med i menyn för temaval.

Det finns tre sätt att skapa ett:

- **Med en agent.** Välj _Vibe Studios > Tema_ i agentpanelen, öppna Theme Studio från appstartaren eller kör `omarchy studio theme` och beskriv en stil, en stämning eller en plats. Theme Studio ritar temat som ett skrivbord medan din agent arbetar med det. Klicka på skrivbordet för att se bakgrundsbilden utan fönster, ändra valfri färg eller bakgrundsbild själv och tryck på _Använd tema_ när du gillar det.
- **För hand.** Kopiera ett av de befintliga temana som grund (titta i `/usr/share/omarchy/themes`) och justera sedan tills du är riktigt nöjd.
- **Med Aether.** Med den medföljande appen Aether kan du skapa ett nytt tema i ett härligt GUI där du kan leka med färger och söka efter bakgrunder. Starta den från apprutnätet med `Super + Alt + Space`.

### Vad `colors.toml` sätter tema för

Huvudfilen du behöver justera är `colors.toml`. Den definierar den färguppsättning som används för att generera konfigurationer för:

- Hela Omarchy-gränssnittet (övre listen, menyn, aviseringar, OSD och låsskärmen) och Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) och btop
- Chrome och andra Chromium-webbläsare
- Neovim, Helix, VSCode och Obsidian
- Qt-appar, appikonerna, inmatningsmetoden och väljaren för skärmdelning
- Tangentbordets bakgrundsbelysning
- Flera AI-verktyg (Claude, Pi, Hermes, T3 Code, Herdr)

### Ljust läge

Om du skapar ett tema i ljust läge sätter du `mode = "light"` högst upp i din `colors.toml`. Då paras det automatiskt ihop med ljust läge för alla appar. (Det fungerar också att lägga en tom fil med namnet `light.mode` i roten av ditt tema.)

### Start- och inloggningsskärmar

Skärmen som ber om diskens lösenord vid start och inloggningsskärmen ritar Omarchy-logotypen i ditt temas `accent`-färg på dess `background`, med lösenordsfältet i dess `foreground` och `red` för ett felaktigt lösenord. Det finns inget extra att skicka med för dem, och ett temas `unlock.png` eller `preview-unlock.png` används inte. På Apple Silicon-Macar behåller skärmen för diskens lösenord Omarchys standardutseende oavsett tema.

### Sätta tema på appar som Omarchy inte täcker

Om du använder en app som inte finns i listan ovan kan du själv lära Omarchy att sätta tema på den med en mall. Lägg en fil i `~/.config/omarchy/themed/` med samma namn som konfigurationen den genererar plus filändelsen `.tpl`, och skriv konfigurationen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` till `{{ color15 }}` och resten av paletten som platshållare. Varje gång du byter tema genereras filen på nytt med det temats färger.

Det finns en fullständigt kommenterad `alacritty.toml.tpl.sample` i den mappen att kopiera från. Den listar varje variabel du kan använda, plus modifierarna `_strip` och `_rgb` för appar som vill ha sina färger utan `#` eller som decimal RGB. Dina mallar har företräde framför Omarchys egna, så du kan också använda detta för att åsidosätta hur en inbyggd app får sitt tema.

### Distribuera ditt tema

För att dela ditt tema lägger du det på en offentlig git-server, som GitHub. Sedan kan andra installera det med _Utseende > Tema > Installera_ i Omarchy-menyn (`Super + Space`) med den URL:en.

Ge repot namnet `omarchy-[themename]-theme`, så visas temat korrekt som bara `[themename]` i menyn för temaval efter installationen. Det där `[themename]` blir temats katalognamn, så det finns regler för det:

- Det måste börja med en bokstav, en siffra eller ett understreck.
- Resten får innehålla bokstäver, siffror, `.`, `_`, `+` och `-`.
- Versaler görs automatiskt om till gemener åt dig.
- Allt annat, som ett mellanslag, ett citattecken eller ett icke-engelskt tecken, avvisas vid installationen.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` och `omarchy-c++-theme` går alla utmärkt att installera.

Du kan få ditt tema tillagt på [sidan med extra teman](https://omarchy.org/themes/) genom att skicka en pull request till [repot omarchy-site](https://github.com/omacom-io/omarchy-site).

### Vad ett installerat tema får innehålla

Att installera någon annans tema ska ändra hur ditt skrivbord ser ut, aldrig vad det kör. Därför behandlar Omarchy de två slagen av teman olika:

- **Ett tema du skriver själv** i `~/.config/omarchy/themes` kan innehålla vad du vill. Det är din dator och din fil, och Omarchy använder allt.
- **Ett tema som installerats från någon annans repo** med `omarchy theme install` behåller allt som är färg och förlorar den handfull filer som skulle köra kod på din dator.

Vad som tas bort från ett installerat tema, och varför:

| Fil | Varför den tas bort |
| --- | --- |
| Valfri `.lua`-fil | Ett temas `hyprland.lua` är Lua som din kompositor kör vid inloggning |
| Terminalkonfigurationerna (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfiguration anger vilket program din terminal startar |
| `vscode.json` | Den anger ett VSCode-tillägg som ska installeras |

Om temat inte har en `theme.toml` fungerar allt annat fortfarande exakt som temaupphovspersonen skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunderna och förhandsvisningarna behålls alla. Bara det som togs bort genereras på nytt från `colors.toml` på din dator. Så om du distribuerar ett tema ska du inte bygga det kring de filerna. Lägg samma utseende i en `theme.toml` i stället, så fungerar de för alla som installerar det.

Omarchy skiljer de två slagen åt genom att se om temat har ett eget git-repo inuti sig, vilket är vad `omarchy theme install` lämnar efter sig när det klonar.

## En fil för hela temat

En `theme.toml` kan innehålla allt: färgerna, hur genomskinliga terminaler är, fönstrens layout, mellanrum, hörn, skuggor och animationer, listen, menyn och panelerna, muspekarna och logotypen i Om. Sedan ligger bara bilderna bredvid den, och de äldre filerna ignoreras. Den kan också innehålla en ljus och en mörk version av temat:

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
