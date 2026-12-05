# Lage ditt eget tema

Du kan legge dine egne temaer til i `~/.config/omarchy/themes`. Bare kopier et av de eksisterende som utgangspunkt (se i `/usr/share/omarchy/themes`), og juster deretter til hjertets lyst. Så lenge temaet ditt ligger i den mappen, blir det med i menyen for temavalg.

Hovedfilen du må justere, er `colors.toml`. Den definerer fargesettet som deretter brukes til å generere konfigurasjoner for terminalen (Foot/Alacritty/Ghostty/Kitty), btop, Chrome og andre Chromium-nettlesere, Hyprland, Neovim, Helix, VSCode, Obsidian, Qt-apper, tastaturbaklyset, inndatametoden, velgeren for skjermdeling, appikonene, flere AI-verktøy (Claude, Pi, Hermes, T3 Code, Herdr) og hele Omarchy-skallet (topplinje, meny, varsler, OSD og låseskjerm).

Du kan også bruke den medfølgende Aether-applikasjonen til å lage et nytt tema med et nydelig GUI-grensesnitt der du kan leke med farger og søke etter bakgrunner. Bare start den fra apprutenettet med `Super + Alt + Space`.

### Hva et installert tema kan inneholde

Et tema du skriver selv i `~/.config/omarchy/themes`, kan inneholde hva du vil — det er din maskin og din fil, og Omarchy bruker alt sammen.

Et tema du installerer fra en annens repo med `omarchy theme install`, beholder alt som er farge, og mister den lille håndfullen filer som ville kjørt kode på maskinen din: alle `.lua`-filer, terminalkonfigurasjonene (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) og `vscode.json`. Et temas `hyprland.lua` er Lua som kompositoren din kjører ved pålogging, en terminalkonfigurasjon angir programmet terminalen din starter, og `vscode.json` angir en VSCode-utvidelse som skal installeres. Å installere en annens tema skal endre hvordan skrivebordet ditt ser ut, aldri hva det kjører.

Alt annet fungerer fortsatt akkurat slik temaforfatteren skrev det — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, bakgrunnene og forhåndsvisningene blir alle beholdt. Bare det som ble droppet, blir regenerert fra `colors.toml` på maskinen din.

Omarchy skiller de to fra hverandre ved om temaet har et eget git-repo inni seg, noe `omarchy theme install` etterlater seg når det kloner. Så et tema du skrev selv, forblir ditt, og et du hentet fra internett, forblir farger.

### Lys modus

Hvis du lager et tema i lys modus, setter du `mode = "light"` øverst i `colors.toml`-filen din. Da blir det automatisk parret med lys modus for alle appene. (Den gamle måten, å legge en tom fil kalt `light.mode` i roten av temaet ditt, fungerer fortsatt også.)

### Oppstarts- og påloggingsskjermer

Skjermen som ber om diskpassordet ved oppstart, og påloggingsskjermen, tegner Omarchy-logoen i temaets `accent`-farge på dets `background`, med passordfeltet i dets `foreground` og `red` ved feil passord. Det er ingenting ekstra å levere for dem: Omarchy bruker ikke lenger et temas `unlock.png` eller `preview-unlock.png`. På Apple Silicon Macs beholder skjermen for diskpassord Omarchys standardutseende uansett tema.

### Tema for apper Omarchy ikke dekker

Hvis du bruker en app som ikke er på den listen, kan du selv lære Omarchy å gi den tema med en mal. Legg en fil i `~/.config/omarchy/themed/` oppkalt etter konfigurasjonen den genererer, pluss filendelsen `.tpl`, og skriv konfigurasjonen med `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` til `{{ color15 }}` og resten av paletten som plassholdere. Hver gang du bytter tema, blir filen regenerert med det temaets farger.

Det finnes en fullt kommentert `alacritty.toml.tpl.sample` i den mappen du kan kopiere fra — den lister opp alle variablene du kan bruke, pluss modifikatorene `_strip` og `_rgb` for apper som vil ha fargene sine uten `#` eller som desimale RGB-verdier. Malene dine har prioritet over Omarchys egne, så du kan også bruke dette til å overstyre hvordan en innebygd app får tema.

### Distribuere temaet ditt

Hvis du vil distribuere temaet ditt så andre kan bruke det, må du legge det på en offentlig git-server, som GitHub. Da kan folk installere det via _Install > Style > Theme_ i Omarchy-menyen ved hjelp av den URL-en. Det anbefales at du følger navnekonvensjonen `omarchy-[themename]-theme`, ettersom temaet da vil vises korrekt som bare `[themename]` i menyen for temavalg etter installasjon.

Den gjenværende `[themename]`-delen blir temaets mappenavn, så det må være ett Omarchy trygt kan håndtere: det må starte med en bokstav, et siffer eller en understrek, og resten kan inneholde bokstaver, sifre, `.`, `_`, `+` og `-`. Store bokstaver gjøres om til små bokstaver for deg, men alt annet — et mellomrom, et anførselstegn, et ikke-engelsk tegn — avvises ved installasjon i stedet for å bli gjort om til et mappenavn. Så `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` og `omarchy-c++-theme` installeres alle helt fint.

Husk at når det først er installert fra et repo, blir alle `.lua`-filer, terminalkonfigurasjoner eller `vscode.json` det leverer med, droppet, så ikke bygg temaet rundt dem.

Du kan få temaet ditt lagt til på [siden for ekstra temaer](https://omarchy.org/themes/) ved å sende en pull request til [omarchy-site-repoet](https://github.com/omacom-io/omarchy-site).
