# Lag ditt eget tema

Et tema er en mappe i `~/.config/omarchy/themes`. Hjertet i det er én fargefil, `colors.toml`, som Omarchy gjør om til matchende konfigurasjoner for hver app det setter tema for. Så lenge temaet ditt ligger i den mappen, er det med i menyen for valg av tema.

Det finnes tre måter å lage ett på:

- **Med en agent.** Velg _Vibe Studios > Theme_ i agentpanelet, åpne Theme Studio fra appstarteren, eller kjør `omarchy studio theme`, og beskriv en stil, en stemning eller et sted. Theme Studio tegner temaet som et skrivebord mens agenten din jobber med det. Bytt det mellom vinduer, menyen og paneler, og bare bakgrunnen, endre en hvilken som helst farge eller bakgrunn selv, og trykk _Apply theme_ når du liker det. Velg _Full theme_ for å få ett med alt et tema kan inneholde: lys og mørk, vindushjørner, mellomrom og kanter, animasjoner, gjennomsiktige terminaler, menyer, pekere og logoer. _Add to this theme_ legger til det et tema mangler, så et enkelt tema kan vokse senere.
- **For hånd.** Kopier et av de eksisterende temaene som utgangspunkt (se i `/usr/share/omarchy/themes`), og juster så mye du vil.
- **Med Aether.** Den medfølgende Aether-applikasjonen lar deg lage et nytt tema med et nydelig GUI der du kan leke med farger og søke etter bakgrunner. Start den fra apprutenettet på `Super + Alt + Space`.

### Hva colors.toml setter tema for

Hovedfilen du må justere er `colors.toml`. Den definerer fargesettet som brukes til å generere konfigurasjoner for:

- Hele Omarchy-skallet (topplinje, meny, varsler, OSD og låseskjerm) og Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og andre Chromium-nettlesere
- Neovim, Helix, VSCode og Obsidian
- Qt-apper, appikonene, inndatametoden og velgeren for skjermdeling
- Tastaturbakgrunnslyset
- Flere AI-verktøy (Claude, Pi, Hermes, T3 Code, Herdr)

### Lys modus

Hvis du lager et tema i lys modus, sett `mode = "light"` øverst i `colors.toml`. Da blir det automatisk koblet med lys modus for alle appene. (Å legge en tom fil kalt `light.mode` i roten av temaet ditt fungerer også.)

### Oppstarts- og innloggingsskjermer

Skjermen som ber om diskpassordet ved oppstart, og innloggingsskjermen, tegner Omarchy-logoen i temaets `accent`-farge på dets `background`, med passordfeltet i dets `foreground` og `red` for et feil passord. Du trenger ikke å levere noe ekstra til dem, men et tema kan: en `splash/unlock.png` tar logoens plass, og en `splash/shutdown.png` ikonet på avslutningsskjermen. Små bilder opptil 320 ganger 200 piksler behandles som pixel art og forstørres i hele trinn; større bilder gjengis jevnt i full oppløsning (opptil 1920 ganger 1200 for opplåsing og 960 ganger 540 for avslutning). For å få et bilde til å bevege seg, legg de neste bildene ved siden av det som `unlock-2.png`, `unlock-3.png` og så videre (eller `shutdown-2.png`), opptil 16 med samme størrelse: opplåsingsbildet spilles av mens disken låses opp, og avslutningsbildet til maskinen er av. En `unlock.png` eller `preview-unlock.png` ved siden av `colors.toml` brukes ikke. På Apple Silicon-Macer beholder skjermen for diskpassord Omarchys standardutseende uansett tema.

### Oppstartslyd

Et tema kan hilse deg med en lyd når du logger inn. Legg til en `startup.mp3`, `startup.ogg` eller `startup.wav` på omtrent to sekunder i roten av temaet ditt; alt etter to og et halvt sekund klippes bort. Oppstartslyder er av til du slår dem på under _Appearance > Sounds > Startup_, som også spiller av det gjeldende temaets lyd så du kan høre den. For å høre den igjen, kjør `omarchy theme startup sound play`.

### Ikoner, pekere, en skjermsparer og fonter

Et tema kan gå utover farger og ta med sine egne av hver. De vises mens temaet ditt er på, og det folk selv hadde valgt, kommer tilbake med det neste temaet:

- `icons/` inneholder appikoner, lagt ut som [et ikonsett](39-themes.md). For å bruke et sett Omarchy allerede har, navngi det i `theme.toml` i stedet: `name = "Cutout"` under `[icons]`. Med begge går ikonene dine over det settet.
- `cursors/` inneholder musepekere, lagt ut som et pekersett.
- `screensaver/` inneholder en `screensaver.mp4` som går i loop, eller en `screensaver.frag`-shader som GPU-en skal tegne.
- `fonts/` inneholder fonter for linjen, menyer og varsler. `family`, fontens navn, og `file`, filen dens i mappen, velger én: under `[font]` i `shell.toml` for et tema med en `colors.toml`, eller under `[shell.font]` for et med en `theme.toml`, som inneholder hele temaet og tar plassen til `colors.toml`. Terminalen beholder fonten folk valgte, med mindre en `theme.toml` har en `font` under `[terminal]`.

### Sette tema for apper Omarchy ikke dekker

Hvis du bruker en app som ikke er i listen over, kan du lære Omarchy å sette tema for den selv med en mal. Legg en fil i `~/.config/omarchy/themed/` med navn etter konfigurasjonen den genererer pluss filendelsen `.tpl`, og skriv konfigurasjonen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til og med `{{ color15 }}`, og resten av paletten som plassholdere. Hver gang du bytter tema, genereres filen på nytt med det temaets farger.

Det ligger en fullstendig kommentert `alacritty.toml.tpl.sample` i den mappen du kan kopiere fra. Den lister opp hver variabel du kan bruke, pluss modifikatorene `_strip` og `_rgb` for apper som vil ha fargene sine uten `#` eller som desimal RGB. Malene dine har prioritet over Omarchys egne, så du kan også bruke dette til å overstyre hvordan en innebygd app får tema.

### Distribuere temaet ditt

For å dele temaet ditt, legg det på en offentlig git-server, som GitHub. Da kan folk installere det med _Appearance > Theme > Install_ i Omarchy-menyen (`Super + Space`) med den URL-en.

Gi repoet navnet `omarchy-[themename]-theme`, så vises temaet riktig som bare `[themename]` i menyen for valg av tema etter installasjon. Det `[themename]` blir temaets mappenavn, så det finnes regler for det:

- Det må starte med en bokstav, et siffer eller en understrek.
- Resten kan inneholde bokstaver, sifre, `.`, `_`, `+` og `-`.
- Store bokstaver gjøres om til små bokstaver for deg.
- Alt annet, som et mellomrom, et anførselstegn eller et ikke-engelsk tegn, avvises ved installasjon.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` installeres alle uten problemer.

Du kan få temaet ditt lagt til på [siden med ekstratemaer](https://omarchy.org/themes/) ved å sende en pull request til [omarchy-site-repoet](https://github.com/omacom-io/omarchy-site).

### Hva et installert tema kan inneholde

Å installere en annens tema bør endre hvordan skrivebordet ditt ser ut, aldri hva det kjører. Derfor behandler Omarchy de to typene tema ulikt:

- **Et tema du skriver selv** i `~/.config/omarchy/themes` kan inneholde hva du vil. Det er din maskin og din fil, og Omarchy bruker alt sammen.
- **Et tema installert fra en annens repo** med `omarchy theme install` beholder alt som er farge, og mister den håndfullen filer som ville kjørt kode på maskinen din.

Hva som droppes fra et installert tema, og hvorfor:

| Fil | Hvorfor den droppes |
| --- | --- |
| Enhver `.lua`-fil | Et temas `hyprland.lua` er Lua som kompositoren din kjører ved innlogging |
| Terminalkonfigurasjonene (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfigurasjon navngir programmet terminalen din starter |
| `vscode.json` | Den navngir en VSCode-utvidelse som skal installeres |

Med mindre temaet har en `theme.toml`, fungerer alt annet fortsatt nøyaktig slik temaforfatteren skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnene, forhåndsvisningene og eventuelle ikoner, pekere, skjermsparer og fonter beholdes alle. Bare det som ble droppet, genereres på nytt fra `colors.toml` på maskinen din. Så hvis du distribuerer et tema, ikke bygg det rundt de filene. Legg det samme utseendet i en `theme.toml` i stedet, så fungerer de for alle som installerer det.

Omarchy skiller de to typene fra hverandre ved om temaet har sitt eget git-repo inni seg, som er det `omarchy theme install` etterlater seg når det kloner.

## Én fil for hele temaet

En `theme.toml` kan inneholde alt: fargene, hvor gjennomsiktige terminaler er, vinduenes layout, mellomrom, hjørner, skygger, animasjoner, tittellinjer og bilderammer, linjen, menyen og panelene, musepekerne og logoen i About. Den kan også ordne linjen, dokken og ikonene på skrivebordet, og dine er tilbake når du bytter til et annet tema. Da er det bare bildene som ligger ved siden av den, og de eldre filene ignoreres. Den kan også inneholde en lys og en mørk versjon av temaet:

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

Bytt mellom dem med `omarchy theme mode light` og `omarchy theme mode dark`. [Hver innstilling er listet opp her](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
