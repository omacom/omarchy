# Lav dit eget tema

Et tema er en mappe i `~/.config/omarchy/themes`. Dets hjerte er én fil med farver, `colors.toml`, som Omarchy forvandler til matchende konfigurationer for hver app, den sætter tema for. Så længe dit tema ligger i den mappe, er det med i menuen til valg af tema.

Der er tre måder at lave et på:

- **Med en agent.** Vælg _Vibe Studios > Tema_ i agentpanelet, åbn Theme Studio fra appstarteren, eller kør `omarchy studio theme`, og beskriv et udseende, en stemning eller et sted. Theme Studio tegner temaet som et skrivebord, mens din agent arbejder på det. Klik på skrivebordet for at se menuen og panelerne, og igen for kun at se baggrunden, ændr selv en hvilken som helst farve eller baggrund, og tryk på _Anvend tema_, når du kan lide det. Sæt kryds ved _Et fuldt tema_ for at få et med alt, hvad et tema kan indeholde: lyst og mørkt, vindueshjørner, mellemrum og kanter, animationer, gennemsigtige terminaler, menuer, markører og logoer. _I dette tema_ viser, hvad et tema har, og tilføjer det, det mangler, så et enkelt tema kan vokse senere.
- **I hånden.** Kopiér et af de eksisterende temaer som grundlag (kig i `/usr/share/omarchy/themes`), og tilpas så løs, som du har lyst til.
- **Med Aether.** Den medfølgende Aether-applikation lader dig oprette et nyt tema med en dejlig GUI, hvor du kan lege med farver og søge efter baggrunde. Start den fra appgitteret med `Super + Alt + Space`.

### Hvad colors.toml sætter tema for

Hovedfilen, du skal tilpasse, er `colors.toml`. Den definerer det farvesæt, der bruges til at generere konfigurationer til:

- Hele Omarchy-skallen (øverste bjælke, menu, notifikationer, OSD og låseskærm) og Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og andre Chromium-browsere
- Neovim, Helix, VSCode og Obsidian
- Qt-apps, appikonerne, inputmetoden og vælgeren til skærmdeling
- Tastaturbaggrundsbelysningen
- Flere AI-værktøjer (Claude, Pi, Hermes, T3 Code, Herdr)

### Lys tilstand

Hvis du laver et tema i lys tilstand, skal du sætte `mode = "light"` øverst i din `colors.toml`. Så bliver det automatisk parret med lys tilstand for alle apps. (Det virker også at lægge en tom fil ved navn `light.mode` i roden af dit tema.)

### Opstarts- og loginskærme

Skærmen, der spørger efter adgangskoden til drevet ved opstart, og loginskærmen tegner Omarchy-logoet i dit temas `accent`-farve på dets `background`, med adgangskodefeltet i dets `foreground` og `red` ved en forkert adgangskode. Der er ikke noget ekstra at levere til dem, men et tema kan: en `splash/unlock.png` træder i stedet for logoet, og en `splash/shutdown.png` træder i stedet for ikonet på nedlukningsskærmen. Tegn dem som pixelart på op til 320 gange 200 pixels og 16 farver. Større billeder krympes til det. En `unlock.png` eller `preview-unlock.png` ved siden af `colors.toml` bliver ikke brugt. På Apple Silicon Macs beholder skærmen til drevadgangskode Omarchys standardudseende, uanset temaet.

### Opstartslyd

Et tema kan hilse på dig med en lyd, når du logger ind. Tilføj en `startup.mp3`, `startup.ogg` eller `startup.wav` på omkring to sekunder i roden af dit tema; alt efter to et halvt sekund bliver skåret fra. Opstartslyde er slået fra, indtil du slår dem til under _Udseende > Lyde > Opstart_, hvor den nuværende temas lyd også afspilles, så du kan høre den. Kør `omarchy theme startup sound play` for at høre den igen.

### Ikoner, markører, en pauseskærm og skrifttyper

Et tema kan gå videre end farver og bringe sine egne af hver slags. De vises, mens dit tema er aktivt, og det, folk selv havde valgt, kommer tilbage med det næste:

- `icons/` indeholder appikoner, organiseret som [et ikonsæt](39-themes.md).
- `cursors/` indeholder musemarkører, organiseret som et markørsæt.
- `screensaver/` indeholder en `screensaver.mp4`, der kører i loop, eller en `screensaver.frag`-shader, som grafikkortet kan tegne.
- `fonts/` indeholder skrifttyper til bjælken, menuerne og notifikationerne. `family`, skrifttypens navn, og `file`, dens fil i mappen, vælger en: under `[font]` i `shell.toml` for et tema med en `colors.toml`, eller under `[shell.font]` for et med en `theme.toml`, som indeholder hele temaet og træder i stedet for `colors.toml`. Terminalen beholder den skrifttype, folk har valgt, medmindre en `theme.toml` har en `font` under `[terminal]`.

### Tema til apps, som Omarchy ikke dækker

Hvis du bruger en app, der ikke står på listen ovenfor, kan du selv lære Omarchy at sætte tema for den med en skabelon. Læg en fil i `~/.config/omarchy/themed/` med navn efter den konfiguration, den genererer, plus filendelsen `.tpl`, og skriv konfigurationen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}` og resten af paletten som pladsholdere. Hver gang du skifter tema, bliver filen genereret igen med det temas farver.

Der ligger en fuldt kommenteret `alacritty.toml.tpl.sample` i den mappe, som du kan kopiere fra. Den viser hver variabel, du kan bruge, plus modifikatorerne `_strip` og `_rgb` til apps, der vil have deres farver uden `#` eller som decimale RGB-værdier. Dine skabeloner har forrang frem for Omarchys egne, så du kan også bruge dette til at tilsidesætte, hvordan en indbygget app får tema.

### Udgiv dit tema

Læg dit tema på en offentlig git-server som GitHub for at dele det. Så kan folk installere det med den URL via _Udseende > Tema > Installer_ i Omarchy-menuen (`Super + Space`).

Navngiv repositoriet `omarchy-[themename]-theme`, så vises temaet korrekt som blot `[themename]` i menuen til valg af tema efter installation. Det `[themename]` bliver temaets mappenavn, så der er regler for det:

- Det skal starte med et bogstav, et ciffer eller en understreg.
- Resten må indeholde bogstaver, cifre, `.`, `_`, `+` og `-`.
- Store bogstaver bliver gjort små for dig.
- Alt andet, som et mellemrum, et anførselstegn eller et ikke-engelsk tegn, bliver afvist ved installation.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` installerer alle fint.

Du kan få dit tema føjet til [siden med ekstra temaer](https://omarchy.org/themes/) ved at sende en pull request til [omarchy-site-repositoriet](https://github.com/omacom-io/omarchy-site).

### Hvad et installeret tema kan indeholde

At installere en andens tema skal ændre, hvordan dit skrivebord ser ud, aldrig hvad det kører. Derfor behandler Omarchy de to slags temaer forskelligt:

- **Et tema, du selv skriver** i `~/.config/omarchy/themes`, kan indeholde, hvad du vil. Det er din maskine og din fil, og Omarchy anvender det hele.
- **Et tema installeret fra en andens repo** med `omarchy theme install` beholder alt, der er farve, og mister den håndfuld filer, der ville køre kode på din maskine.

Hvad der fjernes fra et installeret tema, og hvorfor:

| Fil | Hvorfor den fjernes |
| --- | --- |
| Enhver `.lua`-fil | Et temas `hyprland.lua` er Lua, som din compositor kører ved login |
| Terminalkonfigurationerne (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfiguration navngiver det program, din terminal starter |
| `vscode.json` | Den navngiver en VSCode-udvidelse, der skal installeres |

Medmindre temaet har en `theme.toml`, virker alt andet stadig præcis, som temaets forfatter skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, baggrundene, forhåndsvisningerne og alle ikoner, markører, pauseskærm og skrifttyper bliver alle beholdt. Kun det, der blev fjernet, bliver genereret igen fra `colors.toml` på din maskine. Så hvis du udgiver et tema, skal du ikke bygge det op omkring de filer. Læg i stedet de samme udseender i en `theme.toml`, så virker de for alle, der installerer det.

Omarchy kender de to slags fra hinanden på, om temaet har sit eget git-repo indeni, hvilket er det, `omarchy theme install` efterlader, når den kloner.

## Én fil til hele temaet

En `theme.toml` kan indeholde alt: farverne, hvor gennemsigtige terminalerne er, vinduernes layout, mellemrum, hjørner, skygger, animationer, titellinjer og billedrammer, bjælken, menuen og panelerne, musemarkørerne og logoet i Om. Så ligger kun billederne ved siden af den, og de ældre filer ignoreres. Den kan også indeholde en lys og en mørk version af temaet:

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
