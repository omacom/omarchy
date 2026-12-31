# Lav dit eget tema

Et tema er en mappe i `~/.config/omarchy/themes`. Dets hjerte er én farvefil, `colors.toml`, som Omarchy omdanner til matchende konfigurationer til alle de apps, den giver tema til. Så længe dit tema ligger i den mappe, er det med i menuen til valg af tema.

Der er tre måder at lave et på:

- **Med en agent.** Vælg _Vibe Studios > Theme_ i agentpanelet, åbn Theme Studio fra appstarteren, eller kør `omarchy studio theme`, og beskriv et udseende, en stemning eller et sted. Theme Studio tegner temaet som et skrivebord, mens din agent arbejder på det. Klik på skrivebordet for at se menuen og panelerne, og klik igen for kun at se baggrunden, ændr selv enhver farve eller baggrund, og tryk på _Apply theme_, når du kan lide det. Sæt kryds ved _A full theme_ for at få et med alt, hvad et tema kan indeholde: lyst og mørkt, vindueshjørner, mellemrum og kanter, animationer, gennemsigtige terminaler, menuer, markører og logoer. _In this theme_ viser, hvad et tema har, og tilføjer det, det mangler, så et simpelt tema kan vokse senere.
- **I hånden.** Kopiér et af de eksisterende temaer som udgangspunkt (kig i `/usr/share/omarchy/themes`), og tilpas det derefter, til du er helt tilfreds.
- **Med Aether.** Den medfølgende Aether-applikation lader dig oprette et nyt tema i en dejlig GUI, hvor du kan lege med farver og søge efter baggrunde. Start den fra appoversigten med `Super + Alt + Space`.

### Hvad colors.toml giver tema til

Den vigtigste fil, du skal tilpasse, er `colors.toml`. Den definerer det farvesæt, der bruges til at generere konfigurationer til:

- Hele Omarchy-skallen (øverste bar, menu, notifikationer, OSD og låseskærm) og Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og andre Chromium-browsere
- Neovim, Helix, VSCode og Obsidian
- Qt-apps, appikonerne, inputmetoden og vælgeren til skærmdeling
- Tastaturbaggrundsbelysningen
- Flere AI-værktøjer (Claude, Pi, Hermes, T3 Code, Herdr)

### Lys tilstand

Hvis du laver et tema i lys tilstand, skal du sætte `mode = "light"` øverst i din `colors.toml`. Derefter parres det automatisk med lys tilstand til alle apps. (Det virker også at lægge en tom fil ved navn `light.mode` i roden af dit tema.)

### Opstarts- og loginskærme

Skærmen, der beder om adgangskoden til drevet ved opstart, og loginskærmen tegner Omarchy-logoet i dit temas `accent`-farve på dets `background`, med adgangskodefeltet i dets `foreground` og `red` ved en forkert adgangskode. Der er ikke noget ekstra at levere til dem, men et tema kan gøre dette: en `splash/unlock.png` træder i stedet for logoet, og en `splash/shutdown.png` i stedet for ikonet på nedlukningsskærmen. Små billeder på op til 320 gange 200 pixel behandles som pixel art og forstørres i hele trin; større billeder gengives jævnt i fuld opløsning (op til 1920 gange 1200 til oplåsning og 960 gange 540 til nedlukning). For at få et til at bevæge sig skal du tilføje dets næste frames ved siden af det som `unlock-2.png`, `unlock-3.png` osv. (eller `shutdown-2.png`), op til 16 i samme størrelse: oplåsningsbilledet afspilles, mens drevet låses op, og nedlukningsbilledet, indtil maskinen er slukket. En `unlock.png` eller `preview-unlock.png` ved siden af `colors.toml` bruges ikke. På Apple Silicon Macs beholder skærmen til adgangskoden til drevet Omarchys standardudseende, uanset temaet.

### Opstartslyd

Et tema kan byde dig velkommen med en lyd, når du logger ind. Tilføj en `startup.mp3`, `startup.ogg` eller `startup.wav` på omkring to sekunder i roden af dit tema; alt efter to et halvt sekund skæres fra. Opstartslyde er slået fra, indtil du slår dem til under _Appearance > Sounds > Startup_, hvor du også kan afspille det aktuelle temas lyd, så du kan høre den. Kør `omarchy theme startup sound play` for at høre den igen.

### Ikoner, markører, en pauseskærm og skrifttyper

Et tema kan gå videre end farver og medbringe sine egne af hver slags. De vises, mens dit tema er aktivt, og det, folk selv havde valgt, kommer tilbage med det næste tema:

- `icons/` indeholder appikoner, lagt ud som [et ikonsæt](39-themes.md). Hvis du vil bruge et sæt, Omarchy allerede har, skal du i stedet navngive det i `theme.toml`: `name = "Cutout"` under `[icons]`.
- `cursors/` indeholder musemarkører, lagt ud som et markørsæt.
- `screensaver/` indeholder en `screensaver.mp4`, der kører i løkke, eller en `screensaver.frag`-shader, som grafikkortet skal tegne.
- `fonts/` indeholder skrifttyper til baren, menuerne og notifikationerne. `family`, skrifttypens navn, og `file`, dens fil i mappen, vælger en: under `[font]` i `shell.toml` til et tema med en `colors.toml`, eller under `[shell.font]` til et tema med en `theme.toml`, som indeholder hele temaet og træder i stedet for `colors.toml`. Terminalen beholder den skrifttype, folk selv har valgt, medmindre en `theme.toml` har en `font` under `[terminal]`.

### Tema til apps, Omarchy ikke dækker

Hvis du bruger en app, der ikke er på listen ovenfor, kan du selv lære Omarchy at give den tema med en skabelon. Læg en fil i `~/.config/omarchy/themed/` med navn efter den konfiguration, den genererer, plus filendelsen `.tpl`, og skriv konfigurationen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}` og resten af paletten som pladsholdere. Hver gang du skifter tema, genereres filen igen med det temas farver.

Der ligger en fuldt kommenteret `alacritty.toml.tpl.sample` i den mappe, du kan kopiere fra. Den lister alle de variabler, du kan bruge, plus modifikatorerne `_strip` og `_rgb` til apps, der vil have deres farver uden `#` eller som decimal RGB. Dine skabeloner har forrang over Omarchys egne, så du kan også bruge dette til at tilsidesætte, hvordan en indbygget app får tema.

### Sådan distribuerer du dit tema

For at dele dit tema skal du lægge det på en offentlig git-server, f.eks. GitHub. Derefter kan folk installere det med den URL via _Appearance > Theme > Install_ i Omarchy-menuen (`Super + Space`).

Navngiv repoet `omarchy-[themename]-theme`, så vises temaet korrekt som blot `[themename]` i menuen til valg af tema efter installationen. Det `[themename]` bliver temaets mappenavn, så der gælder regler for det:

- Det skal starte med et bogstav, et ciffer eller en understreg.
- Resten må indeholde bogstaver, cifre, `.`, `_`, `+` og `-`.
- Store bogstaver laves om til små for dig.
- Alt andet, f.eks. et mellemrum, et citationstegn eller et ikke-engelsk tegn, afvises ved installationen.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` kan alle installeres uden problemer.

Du kan få dit tema føjet til [siden med ekstra temaer](https://omarchy.org/themes/) ved at sende en pull request til [omarchy-site-repoet](https://github.com/omacom-io/omarchy-site).

### Hvad et installeret tema kan indeholde

At installere en andens tema bør ændre, hvordan dit skrivebord ser ud, aldrig hvad det kører. Derfor behandler Omarchy de to slags temaer forskelligt:

- **Et tema, du selv skriver** i `~/.config/omarchy/themes`, kan indeholde lige, hvad du vil. Det er din maskine og din fil, og Omarchy anvender det hele.
- **Et tema installeret fra en andens repo** med `omarchy theme install` beholder alt, der er farve, og mister den håndfuld filer, der ville køre kode på din maskine.

Hvad der fjernes fra et installeret tema, og hvorfor:

| Fil | Hvorfor den fjernes |
| --- | --- |
| Enhver `.lua`-fil | Et temas `hyprland.lua` er Lua, som din compositor kører ved login |
| Terminalkonfigurationerne (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfiguration navngiver det program, din terminal starter |
| `vscode.json` | Den navngiver en VSCode-udvidelse, der skal installeres |

Medmindre temaet har en `theme.toml`, virker alt andet stadig præcis, som temaets forfatter skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, baggrundene, forhåndsvisningerne og alle ikoner, markører, pauseskærm og skrifttyper bevares. Kun det, der blev fjernet, genereres igen fra `colors.toml` på din maskine. Så hvis du distribuerer et tema, skal du ikke bygge det op omkring de filer. Læg i stedet det samme udseende i en `theme.toml`, så virker det for alle, der installerer det.

Omarchy skelner de to slags fra hinanden ved, om temaet har sit eget git-repo i sig, hvilket er det, `omarchy theme install` efterlader, når den kloner.

## Én fil til hele temaet

En `theme.toml` kan indeholde det hele: farverne, hvor gennemsigtige terminaler er, vinduernes layout, mellemrum, hjørner, skygger, animationer, titellinjer og billedrammer, baren, menuen og panelerne, musemarkørerne og logoet i About. Den kan også arrangere baren, docken og ikonerne på skrivebordet, og dine egne er tilbage, når du skifter til et andet tema. Derefter ligger kun billederne ved siden af den, og de ældre filer ignoreres. Den kan også indeholde en lys og en mørk version af temaet:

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
