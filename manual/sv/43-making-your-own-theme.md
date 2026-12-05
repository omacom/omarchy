# Gör ditt eget tema

Du kan lägga till egna teman i `~/.config/omarchy/themes`. Kopiera bara ett av de befintliga som utgångspunkt (titta i `/usr/share/omarchy/themes`) och anpassa det sedan precis som du vill. Så länge ditt tema ligger i den mappen kommer det att finnas med i menyn för temaval.

Den viktigaste filen du behöver justera är `colors.toml`. Den definierar färguppsättningen som sedan används för att generera konfigurationer för terminalen (Foot/Alacritty/Ghostty/Kitty), btop, Chrome och andra Chromium-webbläsare, Hyprland, Neovim, Helix, VSCode, Obsidian, Qt-appar, tangentbordets bakgrundsbelysning, inmatningsmetoden, väljaren för skärmdelning, appikonerna, flera AI-verktyg (Claude, Pi, Hermes, T3 Code, Herdr) och hela Omarchy-skalet (övre fältet, menyn, aviseringar, OSD och låsskärmen).

Du kan också använda den medföljande appen Aether för att skapa ett nytt tema med ett trevligt GUI-gränssnitt där du kan leka med färger och söka efter bakgrunder. Starta den bara från apprutnätet med `Super + Alt + Space`.

### Vad ett installerat tema kan innehålla

Ett tema du skriver själv i `~/.config/omarchy/themes` kan innehålla vad du vill — det är din dator och din fil, och Omarchy tillämpar allt.

Ett tema du installerar från någon annans repo med `omarchy theme install` behåller allt som är färg och tappar den handfull filer som skulle köra kod på din dator: alla `.lua`-filer, terminalkonfigurationerna (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) och `vscode.json`. Ett temas `hyprland.lua` är Lua som din compositor kör vid inloggning, en terminalkonfiguration anger vilket program din terminal startar, och `vscode.json` anger ett VSCode-tillägg som ska installeras. Att installera någons tema ska ändra hur ditt skrivbord ser ut, aldrig vad det kör.

Allt annat fungerar fortfarande precis som temaförfattaren skrev det — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunderna och förhandsvisningarna behålls alla. Bara det som togs bort återskapas från `colors.toml` på din dator.

Omarchy skiljer de två åt genom att se om temat har sitt eget git-repo inuti sig, vilket är det `omarchy theme install` lämnar efter sig när det klonar. Så ett tema du skrev förblir ditt, och ett du hämtade från internet förblir färger.

### Ljust läge

Om du gör ett tema för ljust läge ställer du in `mode = "light"` högst upp i din `colors.toml`. Då paras det automatiskt ihop med ljust läge för alla appar. (Det gamla sättet att lägga en tom fil som heter `light.mode` i roten av ditt tema fungerar fortfarande också.)

### Start- och inloggningsskärmar

Skärmen som frågar efter lösenordet till disken vid start, och inloggningsskärmen, ritar Omarchy-logotypen i ditt temas `accent`-färg på dess `background`, med lösenordsfältet i dess `foreground` och `red` för ett felaktigt lösenord. Det finns inget extra att skicka med för dem: Omarchy använder inte längre ett temas `unlock.png` eller `preview-unlock.png`. På Apple Silicon-Macar behåller skärmen för lösenordet till disken Omarchys standardutseende oavsett tema.

### Tema för appar som Omarchy inte täcker

Om du använder en app som inte finns med i den listan kan du själv lära Omarchy att sätta tema på den med en mall. Lägg en fil i `~/.config/omarchy/themed/` som är uppkallad efter konfigurationen den genererar plus filändelsen `.tpl`, och skriv konfigurationen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` till `{{ color15 }}` och resten av paletten som platshållare. Varje gång du byter tema återskapas filen med det temats färger.

Det finns en fullständigt kommenterad `alacritty.toml.tpl.sample` i den mappen att kopiera från — den listar varje variabel du kan använda, plus modifierarna `_strip` och `_rgb` för appar som vill ha sina färger utan `#` eller som decimal RGB. Dina mallar har företräde framför Omarchys egna, så du kan också använda detta för att åsidosätta hur en inbyggd app får sitt tema.

### Distribuera ditt tema

Om du vill distribuera ditt tema så att andra kan använda det måste du lägga det på en offentlig git-server, som GitHub. Sedan kan folk installera det via _Install > Style > Theme_ i Omarchy-menyn med den URL:en. Det rekommenderas att du följer namnkonventionen `omarchy-[themename]-theme`, eftersom temat då visas korrekt som bara `[themename]` i menyn för temaval efter installationen.

Den kvarvarande `[themename]` blir temats katalognamn, så det måste vara ett som Omarchy kan hantera säkert: det måste börja med en bokstav, en siffra eller ett understreck, och resten får innehålla bokstäver, siffror, `.`, `_`, `+` och `-`. Versaler görs om till gemener åt dig, men allt annat — ett mellanslag, ett citattecken, ett icke-engelskt tecken — avvisas vid installationstillfället i stället för att göras om till ett katalognamn. Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` och `omarchy-c++-theme` installeras alla utan problem.

Kom ihåg att när det väl är installerat från ett repo så tas alla `.lua`, terminalkonfigurationer eller `vscode.json` som det skickar med bort, så bygg inte temat runt dem.

Du kan få ditt tema tillagt på [sidan med extra teman](https://omarchy.org/themes/) genom att skicka en pull request till [omarchy-site-repot](https://github.com/omacom-io/omarchy-site).
