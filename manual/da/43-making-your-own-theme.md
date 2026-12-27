# Sådan laver du dit eget tema

Et tema er en mappe i `~/.config/omarchy/themes`. Dets hjerte er én fil med farver, `colors.toml`, som Omarchy laver om til matchende konfigurationer til hver app, den sætter tema for. Så længe dit tema ligger i den mappe, er det med i menuen til valg af tema.

Der er tre måder at lave et på:

- **Med en agent.** Vælg _Vibe Studios > Tema_ i agentpanelet, åbn Theme Studio fra appstarteren, eller kør `omarchy studio theme`, og beskriv et udseende, en stemning eller et sted. Theme Studio tegner temaet som et skrivebord, mens din agent arbejder på det. Klik på skrivebordet for at se menuen og panelerne, og klik igen for kun at se baggrunden, ændr selv enhver farve eller baggrund, og tryk på _Anvend tema_, når du kan lide det. Sæt kryds ved _Et komplet tema_ for at få et med alt det, et tema kan indeholde: lyst og mørkt, vindueshjørner, mellemrum og kanter, animationer, gennemsigtige terminaler, menuer, markører og logoer. _I dette tema_ viser, hvad et tema har, og tilføjer det, det mangler, så et enkelt tema kan vokse senere.
- **I hånden.** Kopiér et af de eksisterende temaer som grundlag (se i `/usr/share/omarchy/themes`), og tilpas det derefter, som du har lyst.
- **Med Aether.** Med den medfølgende Aether-applikation kan du oprette et nyt tema i en dejlig GUI, hvor du kan lege med farver og søge efter baggrunde. Start den fra appoversigten med `Super + Alt + Space`.

### Hvad colors.toml sætter tema for

Den vigtigste fil, du skal tilpasse, er `colors.toml`. Den definerer det farvesæt, der bruges til at generere konfigurationer til:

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

Skærmen, der beder om adgangskoden til drevet under opstart, og loginskærmen tegner Omarchy-logoet i dit temas `accent`-farve på dets `background`, med adgangskodefeltet i dets `foreground` og `red` ved en forkert adgangskode. Der er ikke noget ekstra at sende med til dem, men et tema kan: en `splash/unlock.png` træder i stedet for logoet, og en `splash/shutdown.png` i stedet for ikonet på nedlukningsskærmen. Tegn dem som pixelart på op til 320 gange 200 pixel og 16 farver. Større billeder bliver formindsket til det. En `unlock.png` eller `preview-unlock.png` ved siden af `colors.toml` bliver ikke brugt. På Apple Silicon-Macs beholder skærmen til adgangskoden til drevet Omarchys standardudseende, uanset temaet.

### Opstartslyd

Et tema kan hilse på dig med en lyd, når du logger ind. Tilføj en `startup.mp3`, `startup.ogg` eller `startup.wav` på cirka to sekunder i roden af dit tema; alt efter to et halvt sekund bliver skåret fra. Opstartslyde er slået fra, indtil du slår dem til under _Udseende > Lyde > Opstart_, hvor det aktuelle temas lyd også afspilles, så du kan høre den. Kør `omarchy theme startup sound play` for at høre den igen.

### Ikoner, markører, en pauseskærm og skrifttyper

Et tema kan gå videre end farver og medbringe sine egne af hver slags. De vises, mens dit tema er slået til, og det, folk selv havde valgt, kommer tilbage med det næste:

- `icons/` indeholder appikoner, lagt ud som [et ikonsæt](39-themes.md).
- `cursors/` indeholder musemarkører, lagt ud som et markørsæt.
- `screensaver/` indeholder en `screensaver.mp4`, der kører i løkke, eller en `screensaver.frag`-shader, som grafikkortet skal tegne.
- `fonts/` indeholder skrifttyper til bjælken, menuerne og notifikationerne. `family`, skrifttypens navn, og `file`, dens fil i mappen, vælger en: under `[font]` i `shell.toml` for et tema med en `colors.toml`, eller under `[shell.font]` for et tema med en `theme.toml`, som indeholder hele temaet og træder i stedet for `colors.toml`. Terminalen beholder den skrifttype, folk har valgt.

### Tema til apps, som Omarchy ikke dækker

Hvis du bruger en app, der ikke står på listen ovenfor, kan du selv lære Omarchy at sætte tema for den med en skabelon. Læg en fil i `~/.config/omarchy/themed/` opkaldt efter den konfiguration, den genererer, plus filendelsen `.tpl`, og skriv konfigurationen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til og med `{{ color15 }}` og resten af paletten som pladsholdere. Hver gang du skifter tema, bliver filen genereret igen med det temas farver.

Der ligger en fuldt kommenteret `alacritty.toml.tpl.sample` i den mappe, som du kan kopiere fra. Den viser alle de variabler, du kan bruge, plus modifikatorerne `_strip` og `_rgb` til apps, der vil have deres farver uden `#` eller som decimale RGB-værdier. Dine skabeloner har forrang over Omarchys egne, så du kan også bruge det til at tilsidesætte, hvordan en indbygget app får sit tema.

### Sådan distribuerer du dit tema

For at dele dit tema skal du lægge det på en offentlig git-server, f.eks. GitHub. Derefter kan folk installere det med den URL via _Udseende > Tema > Installér_ i Omarchy-menuen (`Super + Space`).

Navngiv repoet `omarchy-[themename]-theme`, så vises temaet korrekt som blot `[themename]` i menuen til valg af tema efter installationen. Det `[themename]` bliver temaets mappenavn, så der gælder regler for det:

- Det skal starte med et bogstav, et tal eller en understreg.
- Resten må indeholde bogstaver, tal, `.`, `_`, `+` og `-`.
- Store bogstaver bliver gjort til små for dig.
- Alt andet, f.eks. et mellemrum, et anførselstegn eller et ikke-engelsk tegn, bliver afvist under installationen.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` kan alle installeres uden problemer.

Du kan få dit tema føjet til [siden med ekstra temaer](https://omarchy.org/themes/) ved at sende en pull request til [omarchy-site-repoet](https://github.com/omacom-io/omarchy-site).

### Hvad et installeret tema kan indeholde

At installere en andens tema bør ændre, hvordan dit skrivebord ser ud, aldrig hvad det kører. Derfor behandler Omarchy de to slags temaer forskelligt:

- **Et tema, du selv skriver** i `~/.config/omarchy/themes`, kan indeholde, hvad du vil. Det er din maskine og din fil, og Omarchy anvender det hele.
- **Et tema, der er installeret fra en andens repo** med `omarchy theme install`, beholder alt det, der er farver, og mister den håndfuld filer, der ville køre kode på din maskine.

Hvad der bliver fjernet fra et installeret tema, og hvorfor:

| Fil | Hvorfor den bliver fjernet |
| --- | --- |
| Enhver `.lua`-fil | Et temas `hyprland.lua` er Lua, som din compositor kører ved login |
| Terminalkonfigurationerne (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfiguration angiver det program, din terminal starter |
| `vscode.json` | Den angiver en VSCode-udvidelse, der skal installeres |

Medmindre temaet har en `theme.toml`, virker alt andet stadig præcis, som temaets forfatter skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, baggrundene, forhåndsvisningerne og alle ikoner, markører, pauseskærm og skrifttyper bliver bevaret. Kun det, der blev fjernet, bliver genereret igen ud fra `colors.toml` på din maskine. Så hvis du distribuerer et tema, skal du ikke bygge det op omkring de filer. Læg i stedet det samme udseende i en `theme.toml`, så virker de for alle, der installerer det.

Omarchy kender forskel på de to slags ved, om temaet har sit eget git-repo inde i sig, hvilket er det, `omarchy theme install` efterlader, når den kloner.

## Én fil til hele temaet

En `theme.toml` kan indeholde det hele: farverne, hvor gennemsigtige terminaler er, vinduernes layout, mellemrum, hjørner, skygger og animationer, bjælken, menuen og panelerne, musemarkørerne og logoet i Om. Derefter ligger kun billederne ved siden af den, og de ældre filer bliver ignoreret. Den kan også indeholde en lys og en mørk version af temaet:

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

Skift mellem dem med `omarchy theme mode light` og `omarchy theme mode dark`. [Alle indstillinger er vist her](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
