# Å lage ditt eget tema

Et tema er en mappe i `~/.config/omarchy/themes`. Hjertet i det er én fil med farger, `colors.toml`, som Omarchy gjør om til matchende konfigurasjoner for hver app den setter tema på. Så lenge temaet ditt ligger i den mappen, er det med i menyen for valg av tema.

Det finnes tre måter å lage ett på:

- **Med en agent.** Velg _Vibe Studios > Theme_ i agentpanelet, åpne Theme Studio fra appstarteren, eller kjør `omarchy studio theme`, og beskriv et utseende, en stemning eller et sted. Theme Studio tegner temaet som et skrivebord mens agenten din jobber med det. Klikk på skrivebordet for å se menyen og panelene, og igjen for å se bare bakgrunnsbildet, endre en hvilken som helst farge eller et bakgrunnsbilde selv, og trykk på _Apply theme_ når du liker det. Kryss av for _A full theme_ for å få ett med alt et tema kan inneholde: lyst og mørkt, vindushjørner, mellomrom og kanter, animasjoner, gjennomsiktige terminaler, menyer, markører og logoer. _In this theme_ viser hva et tema har, og legger til det det mangler, så et enkelt tema kan vokse senere.
- **For hånd.** Kopier ett av de eksisterende temaene som utgangspunkt (se i `/usr/share/omarchy/themes`), og juster deretter til hjertets lyst.
- **Med Aether.** Den medfølgende Aether-appen lar deg lage et nytt tema med et nydelig GUI for å leke med farger og søke etter bakgrunner. Start den fra apprutenettet med `Super + Alt + Space`.

### Hva colors.toml setter tema på

Hovedfilen du må justere, er `colors.toml`. Den definerer fargesettet som brukes til å generere konfigurasjoner for:

- Hele Omarchy-skallet (topplinjen, menyen, varsler, OSD og låseskjermen) og Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og andre Chromium-nettlesere
- Neovim, Helix, VSCode og Obsidian
- Qt-apper, appikonene, inndatametoden og velgeren for skjermdeling
- Bakgrunnsbelysningen på tastaturet
- Flere AI-verktøy (Claude, Pi, Hermes, T3 Code, Herdr)

### Lys modus

Hvis du lager et tema med lys modus, setter du `mode = "light"` øverst i `colors.toml`. Da blir det automatisk paret med lys modus for alle appene. (Å legge en tom fil kalt `light.mode` i roten av temaet ditt fungerer også.)

### Oppstarts- og innloggingsskjermer

Skjermen som ber om passordet til disken ved oppstart, og innloggingsskjermen, tegner Omarchy-logoen i temaets `accent`-farge på dets `background`, med passordfeltet i dets `foreground` og `red` for et feil passord. Det er ingenting ekstra å levere med til dem, men et tema kan det: en `splash/unlock.png` tar logoens plass, og en `splash/shutdown.png` ikonet på avslutningsskjermen. Små bilder på opptil 320 ganger 200 piksler behandles som pixel art og forstørres i hele trinn; større bilder vises jevnt i full oppløsning (opptil 1920 ganger 1200 for opplåsing og 960 ganger 540 for avslutning). For å få ett til å bevege seg, legger du de neste bildene ved siden av det som `unlock-2.png`, `unlock-3.png` og så videre (eller `shutdown-2.png`), opptil 16 av samme størrelse: opplåsingsbildet spilles av mens disken låses opp, og avslutningsbildet til maskinen er av. En `unlock.png` eller `preview-unlock.png` ved siden av `colors.toml` brukes ikke. På Apple Silicon-Macer beholder skjermen for diskpassord Omarchys standardutseende uansett tema.

### Oppstartslyd

Et tema kan hilse deg med en lyd når du logger inn. Legg til en `startup.mp3`, `startup.ogg` eller `startup.wav` på omtrent to sekunder i roten av temaet ditt; alt etter to og et halvt sekund klippes bort. Oppstartslyder er av til du slår dem på under _Appearance > Sounds > Startup_, som også spiller av lyden til det gjeldende temaet, så du kan høre den. For å høre den igjen kjører du `omarchy theme startup sound play`.

### Ikoner, markører, en skjermsparer og fonter

Et tema kan gå lenger enn farger og ha med sine egne av hver av dem. De vises mens temaet ditt er på, og det folk hadde valgt selv, kommer tilbake med det neste:

- `icons/` inneholder appikoner, lagt ut som [et ikonsett](39-themes.md). For å bruke et sett Omarchy allerede har, navngir du det i `theme.toml` i stedet: `name = "Cutout"` under `[icons]`.
- `cursors/` inneholder musemarkører, lagt ut som et markørsett.
- `screensaver/` inneholder en `screensaver.mp4` som går i loop, eller en `screensaver.frag`-shader som grafikkortet skal tegne.
- `fonts/` inneholder fonter for linjen, menyene og varslene. `family`, navnet på fonten, og `file`, filen dens i mappen, velger en: under `[font]` i `shell.toml` for et tema med en `colors.toml`, eller under `[shell.font]` for ett med en `theme.toml`, som inneholder hele temaet og tar plassen til `colors.toml`. Terminalen beholder fonten folk valgte, med mindre en `theme.toml` har en `font` under `[terminal]`.

### Å sette tema på apper Omarchy ikke dekker

Hvis du bruker en app som ikke er i listen over, kan du selv lære Omarchy å sette tema på den med en mal. Legg en fil i `~/.config/omarchy/themed/` oppkalt etter konfigurasjonen den genererer, pluss endelsen `.tpl`, og skriv konfigurasjonen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}`, og resten av paletten som plassholdere. Hver gang du bytter tema, genereres filen på nytt med det temaets farger.

Det finnes en fullt kommentert `alacritty.toml.tpl.sample` i den mappen å kopiere fra. Den lister opp alle variablene du kan bruke, pluss modifikatorene `_strip` og `_rgb` for apper som vil ha fargene sine uten `#` eller som desimale RGB. Malene dine går foran Omarchys egne, så du kan også bruke dette til å overstyre hvordan en innebygd app får tema.

### Å distribuere temaet ditt

For å dele temaet ditt legger du det på en offentlig git-server, som GitHub. Da kan folk installere det med _Appearance > Theme > Install_ i Omarchy-menyen (`Super + Space`) med den URL-en.

Gi repoet navnet `omarchy-[themename]-theme`, så vises temaet riktig som bare `[themename]` i menyen for valg av tema etter installasjon. Dette `[themename]` blir navnet på temaets mappe, så det finnes regler for det:

- Det må starte med en bokstav, et siffer eller en understrek.
- Resten kan inneholde bokstaver, sifre, `.`, `_`, `+` og `-`.
- Store bokstaver gjøres til små bokstaver for deg.
- Alt annet, som et mellomrom, et anførselstegn eller et ikke-engelsk tegn, avvises ved installasjon.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` installeres alle uten problemer.

Du kan få temaet ditt lagt til på [siden med ekstra temaer](https://omarchy.org/themes/) ved å sende en pull request til [omarchy-site-repoet](https://github.com/omacom-io/omarchy-site).

### Hva et installert tema kan inneholde

Å installere en annens tema skal endre hvordan skrivebordet ditt ser ut, aldri hva det kjører. Derfor behandler Omarchy de to typene tema ulikt:

- **Et tema du skriver selv** i `~/.config/omarchy/themes` kan inneholde hva du vil. Det er din maskin og din fil, og Omarchy tar i bruk alt sammen.
- **Et tema installert fra en annens repo** med `omarchy theme install` beholder alt som er farge, og mister den håndfullen filer som ville kjørt kode på maskinen din.

Hva som droppes fra et installert tema, og hvorfor:

| Fil | Hvorfor den droppes |
| --- | --- |
| Enhver `.lua`-fil | Et temas `hyprland.lua` er Lua som kompositoren din kjører ved innlogging |
| Terminalkonfigurasjonene (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfigurasjon navngir programmet terminalen din starter |
| `vscode.json` | Den navngir en VSCode-utvidelse som skal installeres |

Med mindre temaet har en `theme.toml`, fungerer alt annet fortsatt akkurat som temaforfatteren skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnene, forhåndsvisningene og eventuelle ikoner, markører, skjermsparer og fonter beholdes alle. Bare det som ble droppet, genereres på nytt fra `colors.toml` på maskinen din. Så hvis du distribuerer et tema, må du ikke bygge det rundt de filene. Legg det samme utseendet i en `theme.toml` i stedet, så fungerer de for alle som installerer det.

Omarchy skiller de to typene fra hverandre etter om temaet har sitt eget git-repo i seg, som er det `omarchy theme install` etterlater seg når det kloner.

## Én fil for hele temaet

En `theme.toml` kan inneholde alt: fargene, hvor gjennomsiktige terminaler er, vinduenes layout, mellomrom, hjørner, skygger, animasjoner, tittellinjer og bilderammer, linjen, menyen og panelene, musemarkørene og logoen i About. Den kan også arrangere linjen, dokken og ikonene på skrivebordet, og dine er tilbake når du bytter til et annet tema. Da er det bare bildene som ligger ved siden av den, og de eldre filene ignoreres. Den kan også inneholde en lys og en mørk versjon av temaet:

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

Bytt mellom dem med `omarchy theme mode light` og `omarchy theme mode dark`. [Alle innstillinger er listet opp her](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
