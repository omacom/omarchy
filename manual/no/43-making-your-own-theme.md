# Lage ditt eget tema

Et tema er en mappe i `~/.config/omarchy/themes`. Hjertet i det er én fil med farger, `colors.toml`, som Omarchy gjør om til matchende konfigurasjoner for hver app den setter tema for. Så lenge temaet ditt ligger i den mappen, er det med i menyen for valg av tema.

Det er tre måter å lage et på:

- **Med en agent.** Velg _Make something cool > Theme_ i agentpanelet, åpne Theme Studio fra appstarteren, eller kjør `omarchy studio theme`, og beskriv et utseende, en stemning eller et sted. Theme Studio tegner temaet som et skrivebord mens agenten din jobber med det. Klikk på skrivebordet for å se bakgrunnen uten vinduer, endre hvilken farge eller bakgrunn du vil selv, og trykk på _Apply theme_ når du liker det.
- **For hånd.** Kopier et av de eksisterende temaene som utgangspunkt (se i `/usr/share/omarchy/themes`), og juster deretter til hjertens lyst.
- **Med Aether.** Den medfølgende Aether-appen lar deg lage et nytt tema med et nydelig GUI der du kan leke med farger og søke etter bakgrunner. Start den fra appoversikten med `Super + Alt + Space`.

### Hva colors.toml setter tema for

Hovedfilen du må justere, er `colors.toml`. Den definerer fargesettet som brukes til å generere konfigurasjoner for:

- Hele Omarchy-skallet (toppbar, meny, varsler, OSD og låseskjerm) og Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og andre Chromium-nettlesere
- Neovim, Helix, VSCode og Obsidian
- Qt-apper, appikonene, inntastingsmetoden og velgeren for skjermdeling
- Bakbelysningen på tastaturet
- Flere AI-verktøy (Claude, Pi, Hermes, T3 Code, Herdr)

### Lys modus

Hvis du lager et tema med lys modus, setter du `mode = "light"` øverst i `colors.toml`. Da blir det automatisk paret med lys modus for alle appene. (Å legge en tom fil kalt `light.mode` i roten av temaet fungerer også.)

### Oppstarts- og påloggingsskjermer

Skjermen som ber om passordet til disken under oppstart, og påloggingsskjermen, tegner Omarchy-logoen i temaets `accent`-farge på dets `background`, med passordfeltet i dets `foreground` og `red` ved feil passord. Det er ingenting ekstra å levere for dem, og et temas `unlock.png` eller `preview-unlock.png` brukes ikke. På Apple Silicon-Macer beholder skjermen for diskpassord Omarchys standardutseende uansett tema.

### Sette tema på apper Omarchy ikke dekker

Hvis du bruker en app som ikke er i listen over, kan du lære Omarchy å sette tema på den selv med en mal. Legg en fil i `~/.config/omarchy/themed/` oppkalt etter konfigurasjonen den genererer pluss endelsen `.tpl`, og skriv konfigurasjonen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til og med `{{ color15 }}`, og resten av paletten som plassholdere. Hver gang du bytter tema, genereres filen på nytt med fargene fra det temaet.

Det ligger en fullstendig kommentert `alacritty.toml.tpl.sample` i den mappen som du kan kopiere fra. Den lister alle variablene du kan bruke, pluss modifikatorene `_strip` og `_rgb` for apper som vil ha fargene sine uten `#` eller som desimale RGB-verdier. Malene dine går foran Omarchys egne, så du kan også bruke dette til å overstyre hvordan en innebygd app får tema.

### Distribuere temaet ditt

For å dele temaet ditt, legger du det på en offentlig git-server, som GitHub. Da kan folk installere det med _Appearance > Theme > Install_ i Omarchy-menyen (`Super + Space`) med den URL-en.

Gi repoet navnet `omarchy-[themename]-theme`, så vises temaet riktig som bare `[themename]` i menyen for valg av tema etter installasjon. Den `[themename]` blir temaets mappenavn, så det finnes regler for den:

- Den må begynne med en bokstav, et siffer eller en understrek.
- Resten kan inneholde bokstaver, sifre, `.`, `_`, `+` og `-`.
- Store bokstaver gjøres om til små for deg.
- Alt annet, som et mellomrom, et anførselstegn eller et ikke-engelsk tegn, avvises under installasjonen.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` installeres alle uten problemer.

Du kan få temaet ditt lagt til på [siden for ekstra temaer](https://omarchy.org/themes/) ved å sende en pull request til [omarchy-site-repoet](https://github.com/omacom-io/omarchy-site).

### Hva et installert tema kan inneholde

Å installere noens tema skal endre hvordan skrivebordet ditt ser ut, aldri hva det kjører. Så Omarchy behandler de to typene tema ulikt:

- **Et tema du skriver selv** i `~/.config/omarchy/themes` kan inneholde akkurat det du vil. Det er din maskin og din fil, og Omarchy tar i bruk alt sammen.
- **Et tema installert fra noen annens repo** med `omarchy theme install` beholder alt som er farger, og mister den håndfullen med filer som ville kjørt kode på maskinen din.

Hva som droppes fra et installert tema, og hvorfor:

| Fil | Hvorfor den droppes |
| --- | --- |
| Alle `.lua`-filer | Et temas `hyprland.lua` er Lua som kompositoren din kjører ved pålogging |
| Terminalkonfigurasjonene (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfigurasjon navngir programmet terminalen din starter |
| `vscode.json` | Den navngir en VSCode-utvidelse som skal installeres |

Alt annet fungerer fortsatt akkurat slik temaforfatteren skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnene og forhåndsvisningene beholdes alle. Bare det som ble droppet, genereres på nytt fra `colors.toml` på maskinen din. Så hvis du distribuerer et tema, ikke bygg det rundt disse filene.

Omarchy skiller de to typene fra hverandre ved om temaet har sitt eget git-repo inni seg, som er det `omarchy theme install` etterlater seg når den kloner.
