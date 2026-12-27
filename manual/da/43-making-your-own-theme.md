# Lav dit eget tema

Et tema er en mappe i `~/.config/omarchy/themes`. Dets hjerte er én farvefil, `colors.toml`, som Omarchy laver om til matchende konfigurationer til alle de apps, den sætter tema på. Så længe dit tema ligger i den mappe, er det med i menuen til temavalg.

Der er tre måder at lave et på:

- **Med en agent.** Vælg _Vibe Studios > Theme_ i agentpanelet, åbn Theme Studio fra appstarteren, eller kør `omarchy studio theme`, og beskriv et udtryk, en stemning eller et sted. Theme Studio tegner temaet som et skrivebord, mens din agent arbejder på det. Klik på skrivebordet for at se menuen og panelerne, og igen for kun at se baggrunden, ændr selv en hvilken som helst farve eller baggrund, og tryk på _Apply theme_, når du kan lide det. Sæt flueben ved _A full theme_ for at få et med alt det, et tema kan rumme: lyst og mørkt, vindueshjørner, mellemrum og kanter, animationer, gennemsigtige terminaler, menuer, markører og logoer. _In this theme_ viser, hvad et tema har, og tilføjer det, det mangler, så et simpelt tema kan vokse senere.
- **I hånden.** Kopiér et af de eksisterende temaer som udgangspunkt (se i `/usr/share/omarchy/themes`), og justér så til din store fornøjelse.
- **Med Aether.** Den medfølgende Aether-applikation lader dig oprette et nyt tema med en dejlig GUI, hvor du kan lege med farver og søge efter baggrunde. Start den fra appgitteret med `Super + Alt + Space`.

### Hvad colors.toml sætter tema på

Den vigtigste fil, du skal justere, er `colors.toml`. Den definerer det farvesæt, der bruges til at generere konfigurationer til:

- Hele Omarchy-skallen (øverste bjælke, menu, notifikationer, OSD og låseskærm) og Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og andre Chromium-browsere
- Neovim, Helix, VSCode og Obsidian
- Qt-apps, appikonerne, inputmetoden og vælgeren til skærmdeling
- Tastaturets baggrundsbelysning
- Flere AI-værktøjer (Claude, Pi, Hermes, T3 Code, Herdr)

### Lys tilstand

Hvis du laver et tema i lys tilstand, skal du sætte `mode = "light"` øverst i din `colors.toml`. Så bliver det automatisk parret med lys tilstand i alle appsene. (Det virker også at lægge en tom fil ved navn `light.mode` i roden af dit tema.)

### Opstarts- og loginskærme

Skærmen, der beder om adgangskoden til drevet ved opstart, og loginskærmen tegner Omarchy-logoet i dit temas `accent`-farve på dets `background`, med adgangskodefeltet i dets `foreground` og `red` ved en forkert adgangskode. Der er ikke noget ekstra, du skal levere til dem, og et temas `unlock.png` eller `preview-unlock.png` bliver ikke brugt. På Apple Silicon Macs beholder skærmen til adgangskoden til drevet Omarchys standardudseende, uanset temaet.

### Opstartslyd

Et tema kan hilse på dig med en lyd, når du logger ind. Føj en `startup.mp3`, `startup.ogg` eller `startup.wav` på omkring to sekunder til roden af dit tema; alt over to et halvt sekund bliver skåret fra. Opstartslyde er slået fra, indtil du slår dem til under _Appearance > Sounds > Startup_, som også afspiller det aktuelle temas lyd, så du kan høre den. Kør `omarchy theme startup sound play` for at høre den igen.

### Ikoner, markører, en pauseskærm og skrifttyper

Et tema kan gå videre end farver og bringe sine egne af hver slags. De vises, mens dit tema er slået til, og det, folk selv havde valgt, kommer tilbage med det næste:

- `icons/` rummer appikoner, lagt ud som [et ikonsæt](39-themes.md).
- `cursors/` rummer musemarkører, lagt ud som et markørsæt.
- `screensaver/` rummer en `screensaver.mp4`, der kører i løkke, eller en `screensaver.frag`-shader, som grafikkortet skal tegne.
- `fonts/` rummer skrifttyper til bjælken, menuer og notifikationer. `family`, skrifttypens navn, og `file`, dens fil i mappen, vælger en: under `[font]` i `shell.toml` for et tema med en `colors.toml`, eller under `[shell.font]` for et med en `theme.toml`, som rummer hele temaet og træder i stedet for `colors.toml`. Terminalen beholder den skrifttype, folk selv har valgt.

### Sådan sætter du tema på apps, Omarchy ikke dækker

Hvis du bruger en app, der ikke er på listen ovenfor, kan du selv lære Omarchy at sætte tema på den med en skabelon. Læg en fil i `~/.config/omarchy/themed/` opkaldt efter den konfiguration, den genererer, plus en `.tpl`-endelse, og skriv konfigurationen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}` og resten af paletten som pladsholdere. Hver gang du skifter tema, bliver filen genereret igen med det temas farver.

Der ligger en fuldt kommenteret `alacritty.toml.tpl.sample` i den mappe, du kan kopiere fra. Den viser alle de variabler, du kan bruge, plus modifikatorerne `_strip` og `_rgb` til apps, der vil have deres farver uden `#` eller som decimale RGB-værdier. Dine skabeloner har forrang over Omarchys egne, så du kan også bruge det til at tilsidesætte, hvordan en indbygget app får sat tema.

### Sådan distribuerer du dit tema

Læg dit tema på en offentlig git-server, som GitHub, for at dele det. Så kan folk installere det med den URL ved hjælp af _Appearance > Theme > Install_ i Omarchy-menuen (`Super + Space`).

Navngiv repoen `omarchy-[themename]-theme`, så vises temaet korrekt som bare `[themename]` i menuen til temavalg efter installationen. Det `[themename]` bliver temaets mappenavn, så der er regler for det:

- Det skal starte med et bogstav, et ciffer eller en underscore.
- Resten må indeholde bogstaver, cifre, `.`, `_`, `+` og `-`.
- Store bogstaver bliver gjort til små for dig.
- Alt andet, som et mellemrum, et anførselstegn eller et ikke-engelsk tegn, bliver afvist ved installationen.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` installerer alle fint.

Du kan få dit tema føjet til [siden med ekstra temaer](https://omarchy.org/themes/) ved at sende en pull request til [omarchy-site-repoen](https://github.com/omacom-io/omarchy-site).

### Hvad et installeret tema kan indeholde

At installere en andens tema skal ændre, hvordan dit skrivebord ser ud, aldrig hvad det kører. Derfor behandler Omarchy de to slags temaer forskelligt:

- **Et tema, du selv skriver** i `~/.config/omarchy/themes`, kan indeholde lige, hvad du vil. Det er din maskine og din fil, og Omarchy anvender det hele.
- **Et tema installeret fra en andens repo** med `omarchy theme install` beholder alt det, der er farve, og mister den håndfuld filer, der ville køre kode på din maskine.

Hvad der bliver droppet fra et installeret tema, og hvorfor:

| Fil | Hvorfor den bliver droppet |
| --- | --- |
| Enhver `.lua`-fil | Et temas `hyprland.lua` er Lua, som din compositor kører ved login |
| Terminalkonfigurationerne (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfiguration navngiver det program, din terminal starter |
| `vscode.json` | Den navngiver en VSCode-udvidelse, der skal installeres |

Medmindre temaet har en `theme.toml`, fungerer alt andet stadig præcis, som temaets forfatter skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, baggrundene, forhåndsvisningerne og alle ikoner, markører, pauseskærm og skrifttyper bliver beholdt. Kun det, der blev droppet, bliver genereret igen fra `colors.toml` på din maskine. Så hvis du distribuerer et tema, skal du ikke bygge det op omkring de filer. Læg det samme udseende i en `theme.toml` i stedet, så virker de for alle, der installerer det.

Omarchy skelner de to slags fra hinanden ved, om temaet har sin egen git-repo inde i sig, hvilket er det, `omarchy theme install` efterlader, når den kloner.

## Én fil til hele temaet

En `theme.toml` kan rumme det hele: farverne, hvor gennemsigtige terminaler er, vinduernes layout, mellemrum, hjørner, skygger og animationer, bjælken, menuen og panelerne, musemarkørerne og logoet i Om. Så sidder kun billederne ved siden af den, og de ældre filer bliver ignoreret. Den kan også rumme en lys og en mørk version af temaet:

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

Skift mellem dem med `omarchy theme mode light` og `omarchy theme mode dark`. [Alle indstillinger er listet her](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
