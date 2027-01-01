# Sådan laver du dit eget tema

Et tema er en mappe i `~/.config/omarchy/themes`. Dets hjerte er én farvefil, `colors.toml`, som Omarchy laver til matchende konfigurationer til hver app, den sætter tema for. Så længe dit tema ligger i den mappe, er det med i menuen til valg af tema.

Der er tre måder at lave et på:

- **Med en agent.** Vælg _Vibe Studios > Theme_ i agentpanelet, åbn Theme Studio fra appstarteren, eller kør `omarchy studio theme`, og beskriv et udseende, en stemning eller et sted. Theme Studio tegner temaet som et skrivebord, mens din agent arbejder på det. Skift det mellem vinduerne, menuen og panelerne og kun baggrunden, ændr selv en hvilken som helst farve eller baggrund, og tryk på _Apply theme_, når du kan lide det. Vælg _Full theme_ for at få et med alt, hvad et tema kan indeholde: lyst og mørkt, vindueshjørner, mellemrum og kanter, animationer, gennemsigtige terminaler, menuer, markører og logoer. _Add to this theme_ tilføjer det, et tema mangler, så et enkelt tema kan vokse senere.
- **I hånden.** Kopiér et af de eksisterende temaer som udgangspunkt (se i `/usr/share/omarchy/themes`), og finpuds det derefter, så det bliver præcis, som du vil have det.
- **Med Aether.** Den medfølgende app Aether lader dig oprette et nyt tema med en dejlig GUI, hvor du kan lege med farver og søge efter baggrunde. Start den fra appgitteret med `Super + Alt + Space`.

### Hvad colors.toml sætter tema for

Den vigtigste fil, du skal justere, er `colors.toml`. Den definerer det farvesæt, der bruges til at generere konfigurationer til:

- Hele Omarchy-skallen (øverste bjælke, menu, notifikationer, OSD og låseskærm) og Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og andre Chromium-browsere
- Neovim, Helix, VSCode og Obsidian
- Qt-apps, appikonerne, inputmetoden og vælgeren til skærmdeling
- Baggrundsbelysningen på tastaturet
- Flere AI-værktøjer (Claude, Pi, Hermes, T3 Code, Herdr)

### Lys tilstand

Hvis du laver et tema med lys tilstand, skal du sætte `mode = "light"` øverst i din `colors.toml`. Så bliver det automatisk parret med lys tilstand for alle apps. (Det virker også at lægge en tom fil ved navn `light.mode` i roden af dit tema.)

### Opstarts- og loginskærme

Skærmen, der beder om adgangskoden til drevet ved opstart, og loginskærmen tegner Omarchy-logoet i dit temas `accent`-farve på dets `background`, med adgangskodefeltet i dets `foreground` og `red` ved en forkert adgangskode. Der er ikke noget ekstra at levere til dem, men et tema kan: en `splash/unlock.png` træder i stedet for logoet, og en `splash/shutdown.png` i stedet for ikonet på lukkeskærmen. Små billeder på op til 320 x 200 pixel behandles som pixel art og forstørres i hele trin; større billeder gengives jævnt i fuld opløsning (op til 1920 x 1200 til oplåsning og 960 x 540 til lukning). For at få et billede til at bevæge sig skal du lægge dets næste billeder ved siden af det som `unlock-2.png`, `unlock-3.png` osv. (eller `shutdown-2.png`), op til 16 i samme størrelse: oplåsningsbilledet afspilles, mens drevet låses op, og lukningsbilledet, indtil maskinen er slukket. En `unlock.png` eller `preview-unlock.png` ved siden af `colors.toml` bruges ikke. På Apple Silicon-Macs beholder skærmen til adgangskoden til drevet Omarchys standardudseende, uanset temaet.

### Opstartslyd

Et tema kan hilse på dig med en lyd, når du logger ind. Læg en `startup.mp3`, `startup.ogg` eller `startup.wav` på cirka to sekunder i roden af dit tema; alt efter to et halvt sekund bliver skåret fra. Opstartslyde er slået fra, indtil du slår dem til under _Appearance > Sounds > Startup_, som også afspiller det aktuelle temas lyd, så du kan høre den. Kør `omarchy theme startup sound play` for at høre den igen.

### Ikoner, markører, en pauseskærm og skrifttyper

Et tema kan gå videre end farver og medbringe sine egne af hver slags. De vises, mens dit tema er slået til, og det, folk selv havde valgt, kommer tilbage med det næste:

- `icons/` indeholder appikoner, lagt ud som [et ikonsæt](39-themes.md). Hvis du vil bruge et sæt, Omarchy allerede har, skal du navngive det i `theme.toml` i stedet: `name = "Cutout"` under `[icons]`. Med begge dele lægger dine ikoner sig oven på det sæt.
- `cursors/` indeholder musemarkører, lagt ud som et markørsæt.
- `screensaver/` indeholder en `screensaver.mp4`, der kører i loop, eller en `screensaver.frag`-shader, som grafikkortet skal tegne.
- `fonts/` indeholder skrifttyper til bjælken, menuer og notifikationer. `family`, skrifttypens navn, og `file`, dens fil i mappen, vælger en: under `[font]` i `shell.toml` for et tema med en `colors.toml`, eller under `[shell.font]` for et med en `theme.toml`, som indeholder hele temaet og træder i stedet for `colors.toml`. Terminalen beholder den skrifttype, folk har valgt, medmindre en `theme.toml` har en `font` under `[terminal]`.

### Sådan sætter du tema for apps, Omarchy ikke dækker

Hvis du bruger en app, der ikke er på listen ovenfor, kan du selv lære Omarchy at sætte tema for den med en skabelon. Læg en fil i `~/.config/omarchy/themed/` opkaldt efter den konfiguration, den genererer, plus filendelsen `.tpl`, og skriv konfigurationen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til og med `{{ color15 }}` og resten af paletten som pladsholdere. Hver gang du skifter tema, bliver filen genereret igen med det temas farver.

Der ligger en fuldt kommenteret `alacritty.toml.tpl.sample` i den mappe, du kan kopiere fra. Den viser hver variabel, du kan bruge, plus modifikatorerne `_strip` og `_rgb` til apps, der vil have deres farver uden `#` eller som decimal RGB. Dine skabeloner har forrang over Omarchys egne, så du kan også bruge dette til at tilsidesætte, hvordan en indbygget app får tema.

### Sådan distribuerer du dit tema

Læg det på en offentlig git-server som GitHub for at dele dit tema. Derefter kan folk installere det med den URL via _Appearance > Theme > Install_ i Omarchy-menuen (`Super + Space`).

Navngiv repositoriet `omarchy-[themename]-theme`, og temaet vises korrekt som blot `[themename]` i menuen til valg af tema efter installationen. Det `[themename]` bliver temaets mappenavn, så der er regler for det:

- Det skal starte med et bogstav, et ciffer eller en understreg.
- Resten må indeholde bogstaver, cifre, `.`, `_`, `+` og `-`.
- Store bogstaver laves automatisk til små bogstaver for dig.
- Alt andet, som et mellemrum, et anførselstegn eller et ikke-engelsk tegn, afvises ved installationen.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` kan alle installeres uden problemer.

Du kan få dit tema føjet til [siden med ekstra temaer](https://omarchy.org/themes/) ved at sende en pull request til [omarchy-site-repositoriet](https://github.com/omacom-io/omarchy-site).

### Hvad et installeret tema kan indeholde

At installere en andens tema skal ændre, hvordan dit skrivebord ser ud, aldrig hvad det kører. Derfor behandler Omarchy de to slags temaer forskelligt:

- **Et tema, du selv skriver** i `~/.config/omarchy/themes`, kan indeholde lige, hvad du vil. Det er din maskine og din fil, og Omarchy anvender det hele.
- **Et tema installeret fra en andens repo** med `omarchy theme install` beholder alt, der er farve, og mister den håndfuld filer, der ville køre kode på din maskine.

Hvad der fjernes fra et installeret tema, og hvorfor:

| Fil | Hvorfor den fjernes |
| --- | --- |
| Alle `.lua`-filer | Et temas `hyprland.lua` er Lua, som din compositor kører ved login |
| Terminalkonfigurationerne (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfiguration navngiver det program, din terminal starter |
| `vscode.json` | Den navngiver en VSCode-udvidelse, der skal installeres |

Medmindre temaet har en `theme.toml`, virker alt andet stadig præcis, som temaets forfatter skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, baggrundene, forhåndsvisningerne og alle ikoner, markører, pauseskærm og skrifttyper bevares. Kun det, der blev fjernet, genereres igen fra `colors.toml` på din maskine. Så hvis du distribuerer et tema, må du ikke bygge det op omkring disse filer. Læg i stedet det samme udseende i en `theme.toml`, og de virker for alle, der installerer det.

Omarchy kender forskel på de to slags ved, om temaet har sit eget git-repo indeni, hvilket er det, `omarchy theme install` efterlader, når den kloner.

## Én fil til hele temaet

En `theme.toml` kan indeholde det hele: farverne, hvor gennemsigtige terminaler er, vinduernes layout, mellemrum, hjørner, skygger, animationer, titellinjer og billedrammer, bjælken, menuen og panelerne, musemarkørerne og logoet i About. Den kan også arrangere bjælken, docken og ikonerne på skrivebordet, og dine er tilbage, når du skifter til et andet tema. Derefter ligger kun billederne ved siden af den, og de ældre filer ignoreres. Den kan også indeholde en lys og en mørk version af temaet:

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
