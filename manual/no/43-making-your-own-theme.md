# Lag ditt eget tema

Et tema er en mappe i `~/.config/omarchy/themes`. Kjernen i det er én fil med farger, `colors.toml`, som Omarchy gjør om til matchende konfigurasjoner for hver app den setter tema på. Så lenge temaet ditt ligger inne i den mappen, er det med i menyen for valg av tema.

Det finnes to måter å lage et på:

- **For hånd.** Kopier ett av de eksisterende temaene som utgangspunkt (se i `/usr/share/omarchy/themes`), og juster deretter til hjertets lyst.
- **Med Aether.** Den medfølgende Aether-applikasjonen lar deg lage et nytt tema med et nydelig GUI for å leke med farger og søke etter bakgrunner. Start den fra app-rutenettet med `Super + Alt + Space`.

### Hva colors.toml setter tema på

Hovedfilen du må justere er `colors.toml`. Den definerer fargesettet som brukes til å generere konfigurasjoner for:

- Hele Omarchy-skallet (topplinje, meny, varsler, OSD og låseskjerm) og Hyprland
- Terminalen (Foot/Alacritty/Ghostty/Kitty) og btop
- Chrome og andre Chromium-nettlesere
- Neovim, Helix, VSCode og Obsidian
- Qt-apper, appikonene, inndatametoden og velgeren for skjermdeling
- Bakbelysningen på tastaturet
- Flere AI-verktøy (Claude, Pi, Hermes, T3 Code, Herdr)

### Lys modus

Hvis du lager et tema i lys modus, setter du `mode = "light"` øverst i `colors.toml`. Da blir det automatisk paret med lys modus for alle appene. (Å legge en tom fil kalt `light.mode` i roten av temaet ditt fungerer også.)

### Oppstarts- og innloggingsskjermer

Skjermen som spør etter passordet til disken ved oppstart, og innloggingsskjermen, tegner Omarchy-logoen i temaets `accent`-farge på dets `background`, med passordfeltet i dets `foreground` og `red` for et feil passord. Det er ingenting ekstra å levere med til dem, og et temas `unlock.png` eller `preview-unlock.png` brukes ikke. På Apple Silicon Mac-er beholder skjermen for diskpassord Omarchys standardutseende uansett tema.

### Sette tema på apper Omarchy ikke dekker

Hvis du bruker en app som ikke står på listen ovenfor, kan du selv lære Omarchy å sette tema på den med en mal. Legg en fil i `~/.config/omarchy/themed/` med navn etter konfigurasjonen den genererer pluss en `.tpl`-endelse, og skriv konfigurasjonen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}` og resten av paletten som plassholdere. Hver gang du bytter tema, blir filen generert på nytt med det temaets farger.

Det ligger en fullt kommentert `alacritty.toml.tpl.sample` i den mappen som du kan kopiere fra. Den lister opp alle variablene du kan bruke, pluss modifikatorene `_strip` og `_rgb` for apper som vil ha fargene sine uten `#` eller som desimal RGB. Malene dine går foran Omarchys egne, så du kan også bruke dette til å overstyre hvordan en innebygd app får tema.

### Distribuere temaet ditt

For å dele temaet ditt legger du det på en offentlig git-server, som GitHub. Da kan folk installere det med _Install > Style > Theme_ i Omarchy-menyen (`Super + Space`) med den URL-en.

Gi repoet navnet `omarchy-[themename]-theme`, så vises temaet riktig som bare `[themename]` i menyen for valg av tema etter installasjon. Det `[themename]` blir temaets mappenavn, så det finnes regler for det:

- Det må starte med en bokstav, et siffer eller en understrek.
- Resten kan inneholde bokstaver, siffer, `.`, `_`, `+` og `-`.
- Store bokstaver blir gjort om til små bokstaver for deg.
- Alt annet, som et mellomrom, et anførselstegn eller et ikke-engelsk tegn, blir avvist ved installasjonstidspunktet.

Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` installeres alle helt fint.

Du kan få temaet ditt lagt til på [siden med ekstra temaer](https://omarchy.org/themes/) ved å sende en pull request til [omarchy-site-repoet](https://github.com/omacom-io/omarchy-site).

### Hva et installert tema kan inneholde

Å installere en annens tema skal endre hvordan skrivebordet ditt ser ut, aldri hva det kjører. Derfor behandler Omarchy de to typene tema ulikt:

- **Et tema du skriver selv** i `~/.config/omarchy/themes` kan inneholde hva du vil. Det er din maskin og din fil, og Omarchy tar i bruk alt sammen.
- **Et tema installert fra en annens repo** med `omarchy theme install` beholder alt som er farge, og mister den lille håndfullen med filer som ville kjørt kode på maskinen din.

Hva som droppes fra et installert tema, og hvorfor:

| Fil | Hvorfor den droppes |
| --- | --- |
| En hvilken som helst `.lua`-fil | Et temas `hyprland.lua` er Lua som kompositoren din kjører ved innlogging |
| Terminalkonfigurasjonene (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | En terminalkonfigurasjon navngir programmet terminalen din starter |
| `vscode.json` | Den navngir en VSCode-utvidelse som skal installeres |

Alt annet fungerer fortsatt akkurat som temaforfatteren skrev det: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnene og forhåndsvisningene blir alle beholdt. Bare det som ble droppet, blir generert på nytt fra `colors.toml` på maskinen din. Så hvis du distribuerer et tema, må du ikke bygge det rundt de filene.

Omarchy skiller de to typene fra hverandre ved om temaet har sitt eget git-repo inne i seg, som er det `omarchy theme install` etterlater seg når den kloner.
