# Lage ditt eget tema

Et tema er en mappe i `~/.config/omarchy/themes`. Hjertet i det er én fil med farger, `colors.toml`, som Omarchy gjør om til matchende konfigurasjoner for hver app den setter tema på. Så lenge temaet ditt ligger i den mappen, er det med i menyen for temavalg.

Det finnes tre måter å lage et på:

- **Med en agent.** Velg _Vibe Studios > Theme_ i agentpanelet, åpne Theme Studio fra appstarteren, eller kjør `omarchy studio theme`, og beskriv et utseende, en stemning eller et sted. Theme Studio tegner temaet som et skrivebord mens agenten din jobber med det. Klikk på skrivebordet for å se menyen og panelene, og igjen for å se bare bakgrunnen, endre en hvilken som helst farge eller bakgrunn selv, og trykk på _Apply theme_ når du liker det. Kryss av for _A full theme_ for å få et med alt et tema kan inneholde: lyst og mørkt, vindushjørner, mellomrom og kanter, animasjoner, gjennomsiktige terminaler, menyer, markører og logoer. _In this theme_ viser hva et tema har og legger til det det mangler, slik at et enkelt tema kan vokse senere.
- **For hånd.** Kopier et av de eksisterende temaene som utgangspunkt (se i `/usr/share/omarchy/themes`), og tilpass det deretter akkurat som du vil.
- **Med Aether.** Den medfølgende Aether-applikasjonen lar deg lage et nytt tema med et nydelig GUI der du kan leke med farger og søke etter bakgrunner. Start den fra apprutenettet på `Super + Alt + Space`.

### Hva colors.toml setter tema på

Hovedfilen du må justere er `colors.toml`. Den definerer fargesettet som brukes til å generere konfigurasjoner for:

- Hele Omarchy-skallet (topplinjen, menyen, varslene, OSD-en og låseskjermen) og Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og andre Chromium-nettlesere
- Neovim, Helix, VSCode og Obsidian
- Qt-apper, appikonene, inndatametoden og velgeren for skjermdeling
- Bakgrunnsbelysningen på tastaturet
- Flere AI-verktøy (Claude, Pi, Hermes, T3 Code, Herdr)

### Lys modus

Hvis du lager et tema med lys modus, setter du `mode = "light"` øverst i `colors.toml`. Da kobles det automatisk til lys modus for alle appene. (Det fungerer også å slippe en tom fil kalt `light.mode` i roten av temaet ditt.)

### Oppstarts- og innloggingsskjermer

Skjermen som ber om passordet til disken ved oppstart, og innloggingsskjermen, tegner Omarchy-logoen i temaets `accent`-farge på dets `background`, med passordfeltet i dets `foreground` og `red` for et feil passord. Det er ingenting ekstra å levere med til dem, men et tema kan det: en `splash/unlock.png` tar logoens plass, og en `splash/shutdown.png` tar plassen til ikonet på avslutningsskjermen. Små bilder på opptil 320 ganger 200 piksler behandles som pixel art og forstørres i hele trinn; større bilder vises jevnt i full oppløsning (opptil 1920 ganger 1200 for opplåsing og 960 ganger 540 for avslutning). En `unlock.png` eller `preview-unlock.png` ved siden av `colors.toml` brukes ikke. På Mac-er med Apple Silicon beholder skjermen for diskpassord Omarchys standardutseende uansett tema.

### Oppstartslyd

Et tema kan hilse deg med en lyd når du logger inn. Legg en `startup.mp3`, `startup.ogg` eller `startup.wav` på omtrent to sekunder i roten av temaet ditt; alt etter to og et halvt sekund klippes bort. Oppstartslyder er av til du slår dem på under _Appearance > Sounds > Startup_, som også spiller av lyden til det gjeldende temaet slik at du kan høre den. For å høre den igjen kjører du `omarchy theme startup sound play`.

### Ikoner, markører, en skjermsparer og skrifter

Et tema kan gå lenger enn farger og ta med sine egne av hver av disse. De vises mens temaet ditt er på, og det folk selv hadde valgt, kommer tilbake med det neste:

- `icons/` inneholder appikoner, lagt ut som [et ikonsett](39-themes.md).
- `cursors/` inneholder musemarkører, lagt ut som et markørsett.
- `screensaver/` inneholder en `screensaver.mp4` som går i løkke, eller en `screensaver.frag`-shader som grafikkortet skal tegne.
- `fonts/` inneholder skrifter for linjen, menyene og varslene. `family`, skriftens navn, og `file`, filen dens i mappen, velger en: under `[font]` i `shell.toml` for et tema med en `colors.toml`, eller under `[shell.font]` for et tema med en `theme.toml`, som inneholder hele temaet og tar plassen til `colors.toml`. Terminalen beholder skriften folk har valgt, med mindre en `theme.toml` har en `font` under `[terminal]`.

### Sette tema på apper Omarchy ikke dekker

Hvis du bruker en app som ikke står i listen ovenfor, kan du selv lære Omarchy å sette tema på den med en mal. Slipp en fil i `~/.config/omarchy/themed/` oppkalt etter konfigurasjonen den genererer pluss endelsen `.tpl`, og skriv konfigurasjonen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til og med `{{ color15 }}`, og resten av paletten som plassholdere. Hver gang du bytter tema, genereres filen på nytt med fargene til det temaet.

Det ligger en fullt kommentert `alacritty.toml.tpl.sample` i den mappen som du kan kopiere fra. Den lister alle variablene du kan bruke, pluss modifikatorene `_strip` og `_rgb` for apper som vil ha fargene sine uten `#` eller som desimale RGB-verdier. Malene dine har forrang foran Omarchys egne, så du kan også bruke dette til å overstyre hvordan en innebygd app får tema.

### Distribuere temaet ditt

For å dele temaet ditt legger du det på en offentlig git-server, som GitHub. Da kan folk installere det med URL-en via _Appearance > Theme > Install_ i Omarchy-menyen (`Super + Space`).

Gi repositoriet navnet `omarchy-[themename]-theme`, så vises temaet riktig som bare `[themename]` i menyen for temavalg etter installasjonen. Denne `[themename]` blir temaets mappenavn, så det finnes regler for den:

- Den må starte med en bokstav, et siffer eller en understrek.
- Resten kan inneholde bokstaver, sifre, `.`, `_`, `+` og `-`.
- Store bokstaver gjøres om til små bokstaver for deg.
- Alt annet, som et mellomrom, et anførselstegn eller et ikke-engelsk tegn, avvises ved installasjonen.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` installeres alle uten problemer.

Du kan få temaet ditt lagt til på [siden med ekstra temaer](https://omarchy.org/themes/) ved å sende en pull request til [omarchy-site-repositoriet](https://github.com/omacom-io/omarchy-site).

### Hva et installert tema kan inneholde

Å installere noen andres tema skal endre hvordan skrivebordet ditt ser ut, aldri hva det kjører. Derfor behandler Omarchy de to typene temaer forskjellig:

- **Et tema du skriver selv** i `~/.config/omarchy/themes` kan inneholde akkurat det du vil. Det er din maskin og din fil, og Omarchy tar i bruk alt sammen.
- **Et tema installert fra noen andres repo** med `omarchy theme install` beholder alt som er farge, og mister den håndfullen filer som ville kjørt kode på maskinen din.

Hva som fjernes fra et installert tema, og hvorfor:

| Fil | Hvorfor den fjernes |
| --- | --- |
| Enhver `.lua`-fil | Et temas `hyprland.lua` er Lua som kompositoren din kjører ved innlogging |
| Terminalkonfigurasjonene (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfigurasjon navngir programmet terminalen din starter |
| `vscode.json` | Den navngir en VSCode-utvidelse som skal installeres |

Med mindre temaet har en `theme.toml`, fungerer alt annet fortsatt nøyaktig slik temaforfatteren skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnene, forhåndsvisningene og alle ikoner, markører, skjermspareren og skrifter beholdes. Bare det som ble fjernet, genereres på nytt fra `colors.toml` på maskinen din. Så hvis du distribuerer et tema, må du ikke bygge det rundt disse filene. Legg det samme utseendet i en `theme.toml` i stedet, så fungerer det for alle som installerer det.

Omarchy skiller de to typene fra hverandre etter om temaet har sitt eget git-repo inni seg, som er det `omarchy theme install` etterlater seg når den kloner.

## Én fil for hele temaet

En `theme.toml` kan inneholde alt: fargene, hvor gjennomsiktige terminalene er, vinduenes oppsett, mellomrom, hjørner, skygger, animasjoner, tittellinjer og bilderammer, linjen, menyen og panelene, musemarkørene og logoen i About. Den kan også ordne linjen, dokken og ikonene på skrivebordet, og dine kommer tilbake når du bytter til et annet tema. Da ligger bare bildene ved siden av den, og de eldre filene ignoreres. Den kan også inneholde en lys og en mørk versjon av temaet:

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

Bytt mellom dem med `omarchy theme mode light` og `omarchy theme mode dark`. [Alle innstillingene er listet her](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
