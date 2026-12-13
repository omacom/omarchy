# Je eigen thema maken

Een thema is een map in `~/.config/omarchy/themes`. Het hart ervan is één kleurenbestand, `colors.toml`, dat Omarchy omzet in bijpassende configuraties voor elke app waarvoor het thema's maakt. Zolang je thema in die map staat, wordt het opgenomen in het menu voor themaselectie.

Er zijn twee manieren om er een te maken:

- **Met de hand.** Kopieer een van de bestaande thema's als basis (kijk in `/usr/share/omarchy/themes`) en pas het daarna naar hartenlust aan.
- **Met Aether.** Met de meegeleverde applicatie Aether kun je een nieuw thema maken via een fraaie GUI om met kleuren te spelen en achtergronden te zoeken. Start hem vanuit het app-overzicht met `Super + Alt + Space`.

### Waar colors.toml thema's voor maakt

Het belangrijkste bestand dat je moet aanpassen is `colors.toml`. Het definieert de kleurenset waarmee configuraties worden gegenereerd voor:

- De volledige Omarchy-shell (bovenbalk, menu, meldingen, OSD en vergrendelscherm) en Hyprland
- De terminal (Foot/Alacritty/Ghostty/Kitty) en btop
- Chrome en andere Chromium-browsers
- Neovim, Helix, VSCode en Obsidian
- Qt-apps, de app-pictogrammen, de invoermethode en de kiezer voor schermdeling
- De toetsenbordverlichting
- Diverse AI-tools (Claude, Pi, Hermes, T3 Code, Herdr)

### Lichte modus

Als je een thema voor de lichte modus maakt, zet dan `mode = "light"` bovenaan je `colors.toml`. Dan wordt het automatisch gekoppeld aan de lichte modus voor alle apps. (Een leeg bestand met de naam `light.mode` in de hoofdmap van je thema neerzetten werkt ook.)

### Opstart- en inlogschermen

Het scherm dat bij het opstarten om het schijfwachtwoord vraagt, en het inlogscherm, tekenen het Omarchy-logo in de `accent`-kleur van je thema op de `background` ervan, met het wachtwoordveld in de `foreground` en `red` voor een verkeerd wachtwoord. Je hoeft er niets extra's voor mee te leveren, en een `unlock.png` of `preview-unlock.png` van een thema wordt niet gebruikt. Op Apple Silicon Macs behoudt het scherm voor het schijfwachtwoord altijd de standaardlook van Omarchy, ongeacht het thema.

### Thema's maken voor apps die Omarchy niet dekt

Als je een app gebruikt die niet in de bovenstaande lijst staat, kun je Omarchy zelf leren er een thema voor te maken met een template. Zet een bestand in `~/.config/omarchy/themed/` met de naam van de configuratie die het genereert plus de extensie `.tpl`, en schrijf de configuratie met `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` tot en met `{{ color15 }}` en de rest van het palet als placeholders. Telkens wanneer je van thema wisselt, wordt het bestand opnieuw gegenereerd met de kleuren van dat thema.

In die map staat een volledig van commentaar voorziene `alacritty.toml.tpl.sample` om als uitgangspunt te kopiëren. Daarin staan alle variabelen die je kunt gebruiken, plus de modifiers `_strip` en `_rgb` voor apps die hun kleuren zonder de `#` willen of als decimale RGB. Je templates hebben voorrang op die van Omarchy zelf, dus je kunt dit ook gebruiken om te overschrijven hoe een ingebouwde app een thema krijgt.

### Je thema verspreiden

Om je thema te delen, zet je het op een openbare git-server, zoals GitHub. Vervolgens kunnen mensen het installeren via _Install > Style > Theme_ in het Omarchy-menu (`Super + Space`) met die URL.

Noem de repo `omarchy-[themename]-theme`, dan wordt het thema na installatie correct weergegeven als alleen `[themename]` in het menu voor themaselectie. Die `[themename]` wordt de mapnaam van het thema, dus daar gelden regels voor:

- Het moet beginnen met een letter, een cijfer of een underscore.
- De rest mag letters, cijfers, `.`, `_`, `+` en `-` bevatten.
- Hoofdletters worden voor je omgezet naar kleine letters.
- Al het andere, zoals een spatie, een aanhalingsteken of een niet-Engels teken, wordt bij installatie geweigerd.

Dus `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` en `omarchy-c++-theme` installeren allemaal probleemloos.

Je kunt je thema laten toevoegen aan [de pagina met extra thema's](https://omarchy.org/themes/) door een pull request te sturen naar [de omarchy-site repo](https://github.com/omacom-io/omarchy-site).

### Wat een geïnstalleerd thema mag bevatten

Het installeren van iemands thema hoort te veranderen hoe je desktop eruitziet, nooit wat hij uitvoert. Daarom behandelt Omarchy de twee soorten thema's verschillend:

- **Een thema dat je zelf schrijft** in `~/.config/omarchy/themes` mag bevatten wat je maar wilt. Het is jouw machine en jouw bestand, en Omarchy past het allemaal toe.
- **Een thema dat is geïnstalleerd vanuit de repo van iemand anders** met `omarchy theme install` behoudt alles wat kleur is, en verliest het handjevol bestanden dat code zou uitvoeren op jouw machine.

Wat er uit een geïnstalleerd thema wordt verwijderd, en waarom:

| Bestand | Waarom het wordt verwijderd |
| --- | --- |
| Elk `.lua`-bestand | De `hyprland.lua` van een thema is Lua die je compositor uitvoert bij het inloggen |
| De terminalconfiguraties (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Een terminalconfiguratie benoemt het programma dat je terminal start |
| `vscode.json` | Het benoemt een VSCode-extensie die moet worden geïnstalleerd |

Al het andere werkt nog precies zoals de thema-auteur het heeft geschreven: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, de achtergronden en de previews blijven allemaal behouden. Alleen wat is verwijderd, wordt op jouw machine opnieuw gegenereerd vanuit `colors.toml`. Dus als je een thema verspreidt, bouw het dan niet rond die bestanden.

Omarchy onderscheidt de twee soorten aan de hand van de vraag of het thema een eigen git-repo in zich heeft, wat `omarchy theme install` achterlaat wanneer het kloont.
