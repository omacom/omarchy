# Lav dit eget tema

Et tema er en mappe i `~/.config/omarchy/themes`. Dets hjerte er én fil med farver, `colors.toml`, som Omarchy gør til matchende konfigurationer for hver app, den sætter tema for. Så længe dit tema ligger i den mappe, er det med i menuen til valg af tema.

Der er tre måder at lave et på:

- **Med en agent.** Vælg _Vibe Studios > Theme_ i agentpanelet, åbn Theme Studio fra appstarteren, eller kør `omarchy studio theme`, og beskriv et look, en stemning eller et sted. Theme Studio tegner temaet som et skrivebord, mens din agent arbejder på det. Klik på skrivebordet for at se menuen og panelerne, og igen for kun at se baggrunden, ændr selv enhver farve eller baggrund, og tryk på _Apply theme_, når du kan lide det. Sæt kryds ved _A full theme_ for at få et med alt, hvad et tema kan rumme: lys og mørk, vindueshjørner, mellemrum og kanter, animationer, gennemsigtige terminaler, menuer, markører og logoer. _In this theme_ viser, hvad et tema har, og tilføjer, hvad det mangler, så et simpelt et kan vokse senere.
- **I hånden.** Kopiér et af de eksisterende temaer som udgangspunkt (se i `/usr/share/omarchy/themes`), og justér så til din store fornøjelse.
- **Med Aether.** Den medfølgende Aether-applikation lader dig oprette et nyt tema med en dejlig GUI, hvor du kan lege med farver og søge efter baggrunde. Start den fra appgitteret på `Super + Alt + Space`.

### Hvad colors.toml sætter tema for

Den vigtigste fil, du skal justere, er `colors.toml`. Den definerer det farvesæt, der bruges til at generere konfigurationer til:

- Hele Omarchy-skallen (øverste bjælke, menu, notifikationer, OSD og låseskærm) og Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og andre Chromium-browsere
- Neovim, Helix, VSCode og Obsidian
- Qt-apps, appikonerne, inputmetoden og vælgeren til skærmdeling
- Tastaturbaggrundsbelysningen
- Flere AI-værktøjer (Claude, Pi, Hermes, T3 Code, Herdr)

### Lys tilstand

Hvis du laver et tema i lys tilstand, så sæt `mode = "light"` øverst i din `colors.toml`. Så parres det automatisk med lys tilstand for alle appsene. (Det virker også at lægge en tom fil ved navn `light.mode` i roden af dit tema.)

### Opstarts- og loginskærme

Skærmen, der beder om adgangskoden til drevet ved opstart, og loginskærmen tegner Omarchy-logoet i dit temas `accent`-farve på dets `background`, med adgangskodefeltet i dets `foreground` og `red` ved en forkert adgangskode. Der er ikke noget ekstra, du skal levere til dem, men et tema kan: en `splash/unlock.png` tager logoets plads, og en `splash/shutdown.png` ikonet på nedlukningsskærmen. Tegn dem som pixelart på op til 320 gange 200 pixels og 16 farver. Større bliver krympet til det. En `unlock.png` eller `preview-unlock.png` ved siden af `colors.toml` bliver ikke brugt. På Apple Silicon Macs beholder skærmen til adgangskoden til drevet Omarchys standardlook, uanset temaet.

### Opstartslyd

Et tema kan hilse på dig med en lyd, når du logger ind. Tilføj en `startup.mp3`, `startup.ogg` eller `startup.wav` på cirka to sekunder i roden af dit tema; alt over to et halvt sekund bliver skåret fra. Opstartslyde er slået fra, indtil du slår dem til under _Appearance > Sounds > Startup_, som også afspiller det aktuelle temas lyd, så du kan høre den. Kør `omarchy theme startup sound play` for at høre den igen.

### Ikoner, markører, en pauseskærm og skrifttyper

Et tema kan gå videre end farver og medbringe sine egne af hver slags. De vises, mens dit tema er slået til, og det, folk selv havde valgt, kommer tilbage med det næste:

- `icons/` indeholder appikoner, lagt ud som [et ikonsæt](39-themes.md).
- `cursors/` indeholder musemarkører, lagt ud som et markørsæt.
- `screensaver/` indeholder en `screensaver.mp4`, der kører i løkke, eller en `screensaver.frag`-shader, som grafikkortet skal tegne.
- `fonts/` indeholder skrifttyper til bjælken, menuerne og notifikationerne. `family`, skrifttypens navn, og `file`, dens fil i mappen, vælger en: under `[font]` i `shell.toml` for et tema med en `colors.toml`, eller under `[shell.font]` for et med en `theme.toml`, som rummer hele temaet og tager pladsen for `colors.toml`. Terminalen beholder den skrifttype, folk har valgt, medmindre en `theme.toml` har en `font` under `[terminal]`.

### Sæt tema for apps, Omarchy ikke dækker

Hvis du bruger en app, der ikke står på listen ovenfor, kan du selv lære Omarchy at sætte tema for den med en skabelon. Læg en fil i `~/.config/omarchy/themed/` opkaldt efter den konfiguration, den genererer, plus en `.tpl`-endelse, og skriv konfigurationen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}` og resten af paletten som pladsholdere. Hver gang du skifter tema, bliver filen genereret igen med det temas farver.

Der ligger en fuldt kommenteret `alacritty.toml.tpl.sample` i den mappe, du kan kopiere fra. Den lister alle de variable, du kan bruge, plus modifikatorerne `_strip` og `_rgb` til apps, der vil have deres farver uden `#` eller som decimal RGB. Dine skabeloner har forrang over Omarchys egne, så du kan også bruge det til at tilsidesætte, hvordan en indbygget app får sat tema.

### Distribuér dit tema

Hvis du vil dele dit tema, så læg det på en offentlig git-server, som GitHub. Så kan folk installere det med den URL via _Appearance > Theme > Install_ i Omarchy-menuen (`Super + Space`).

Kald repoet `omarchy-[themename]-theme`, så vises temaet korrekt som bare `[themename]` i menuen til valg af tema efter installation. Det `[themename]` bliver temaets mappenavn, så der er regler for det:

- Det skal starte med et bogstav, et tal eller en understreg.
- Resten må indeholde bogstaver, tal, `.`, `_`, `+` og `-`.
- Store bogstaver bliver lavet til små for dig.
- Alt andet, som et mellemrum, et anførselstegn eller et ikke-engelsk tegn, bliver afvist ved installation.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` installerer alle fint.

Du kan få dit tema tilføjet til [siden med ekstra temaer](https://omarchy.org/themes/) ved at sende en pull request til [omarchy-site-repoet](https://github.com/omacom-io/omarchy-site).

### Hvad et installeret tema må indeholde

At installere en andens tema bør ændre, hvordan dit skrivebord ser ud, aldrig hvad det kører. Så Omarchy behandler de to slags temaer forskelligt:

- **Et tema, du selv skriver** i `~/.config/omarchy/themes`, må indeholde, hvad du vil. Det er din maskine og din fil, og Omarchy anvender det hele.
- **Et tema installeret fra en andens repo** med `omarchy theme install` beholder alt, der er farve, og mister den håndfuld filer, der ville køre kode på din maskine.

Hvad der bliver droppet fra et installeret tema, og hvorfor:

| Fil | Hvorfor den bliver droppet |
| --- | --- |
| Enhver `.lua`-fil | Et temas `hyprland.lua` er Lua, din compositor kører ved login |
| Terminalkonfigurationerne (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfiguration navngiver det program, din terminal starter |
| `vscode.json` | Den navngiver en VSCode-udvidelse, der skal installeres |

Medmindre temaet har en `theme.toml`, virker alt andet stadig præcis, som temaets forfatter skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, baggrundene, forhåndsvisningerne og alle ikoner, markører, pauseskærm og skrifttyper bliver bevaret. Kun det, der blev droppet, bliver genereret igen fra `colors.toml` på din maskine. Så hvis du distribuerer et tema, skal du ikke bygge det op omkring de filer. Læg de samme looks i en `theme.toml` i stedet, så virker de for alle, der installerer det.

Omarchy skelner mellem de to slags ved, om temaet har sit eget git-repo inde i sig, hvilket er det, `omarchy theme install` efterlader, når den kloner.

## Én fil til hele temaet

En `theme.toml` kan rumme alt: farverne, hvor gennemsigtige terminalerne er, vinduernes layout, mellemrum, hjørner, skygger, animationer, titellinjer og billedrammer, bjælken, menuen og panelerne, musemarkørerne og logoet i About. Den kan også arrangere bjælken, dokken og ikonerne på skrivebordet, og dine er tilbage, når du skifter til et andet tema. Så sidder kun billederne ved siden af den, og de ældre filer bliver ignoreret. Den kan også rumme en lys og en mørk version af temaet:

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
