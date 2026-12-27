# Je eigen thema maken

Een thema is een map in `~/.config/omarchy/themes`. Het hart ervan is één kleurenbestand, `colors.toml`, dat Omarchy omzet in bijpassende configuraties voor elke app waarvoor het thema's maakt. Zolang je thema in die map staat, wordt het opgenomen in het menu voor themaselectie.

Er zijn drie manieren om er een te maken:

- **Met een agent.** Kies _Vibe Studios > Theme_ in het agentpaneel, open Theme Studio vanuit de app launcher, of voer `omarchy studio theme` uit, en beschrijf een uiterlijk, een sfeer of een plaats. Theme Studio tekent het thema als een bureaublad terwijl je agent eraan werkt. Klik op het bureaublad om de achtergrond zonder vensters te zien, wijzig zelf een kleur of achtergrond, en druk op _Apply theme_ wanneer het je bevalt.
- **Met de hand.** Kopieer een van de bestaande thema's als basis (kijk in `/usr/share/omarchy/themes`), en pas het daarna naar hartenlust aan.
- **Met Aether.** Met de meegeleverde Aether-applicatie kun je een nieuw thema maken met een mooie GUI om met kleuren te spelen en naar achtergronden te zoeken. Start deze vanuit het app-raster met `Super + Alt + Space`.

### Waar `colors.toml` een thema voor maakt

Het hoofdbestand dat je moet aanpassen is `colors.toml`. Het definieert de kleurenset die wordt gebruikt om configuraties te genereren voor:

- De volledige Omarchy-shell (bovenbalk, menu, meldingen, OSD en vergrendelscherm) en Hyprland
- De terminal (Foot/Alacritty/Ghostty/Kitty) en btop
- Chrome en andere Chromium-browsers
- Neovim, Helix, VSCode en Obsidian
- Qt-apps, de app-pictogrammen, de invoermethode en de kiezer voor scherm delen
- De achtergrondverlichting van het toetsenbord
- Verschillende AI-tools (Claude, Pi, Hermes, T3 Code, Herdr)

### Lichte modus

Als je een thema in lichte modus maakt, stel dan `mode = "light"` in bovenaan je `colors.toml`. Dan wordt het automatisch gekoppeld aan de lichte modus voor alle apps. (Een leeg bestand met de naam `light.mode` in de hoofdmap van je thema neerzetten werkt ook.)

### Opstart- en inlogschermen

Het scherm dat bij het opstarten om het schijfwachtwoord vraagt, en het inlogscherm, tekenen het Omarchy-logo in de `accent`-kleur van je thema op zijn `background`, met het wachtwoordveld in zijn `foreground` en `red` voor een verkeerd wachtwoord. Je hoeft er niets extra voor mee te leveren, en een `unlock.png` of `preview-unlock.png` van een thema wordt niet gebruikt. Op Apple Silicon Macs behoudt het scherm voor het schijfwachtwoord de standaardweergave van Omarchy, welk thema je ook gebruikt.

### Thema's maken voor apps die Omarchy niet dekt

Als je een app gebruikt die niet in de bovenstaande lijst staat, kun je Omarchy zelf leren er een thema voor te maken met een sjabloon. Zet een bestand in `~/.config/omarchy/themed/` met als naam de configuratie die het genereert plus de extensie `.tpl`, en schrijf de configuratie met `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` tot en met `{{ color15 }}`, en de rest van het palet als plaatshouders. Telkens wanneer je van thema wisselt, wordt het bestand opnieuw gegenereerd met de kleuren van dat thema.

In die map staat een volledig van commentaar voorziene `alacritty.toml.tpl.sample` om als uitgangspunt te kopiëren. Daarin staat elke variabele die je kunt gebruiken, plus de modifiers `_strip` en `_rgb` voor apps die hun kleuren zonder de `#` willen, of als decimale RGB. Je sjablonen hebben voorrang op die van Omarchy zelf, dus je kunt dit ook gebruiken om te overschrijven hoe een ingebouwde app van een thema wordt voorzien.

### Je thema verspreiden

Om je thema te delen, zet je het op een openbare git-server, zoals GitHub. Daarna kunnen mensen het met die URL installeren via _Appearance > Theme > Install_ in het Omarchy-menu (`Super + Space`).

Geef de repo de naam `omarchy-[themename]-theme`, en het thema wordt na installatie correct weergegeven als alleen `[themename]` in het menu voor themaselectie. Die `[themename]` wordt de mapnaam van het thema, dus daar gelden regels voor:

- Hij moet beginnen met een letter, een cijfer of een underscore.
- De rest mag letters, cijfers, `.`, `_`, `+` en `-` bevatten.
- Hoofdletters worden voor je omgezet naar kleine letters.
- Al het andere, zoals een spatie, een aanhalingsteken of een niet-Engels teken, wordt geweigerd tijdens de installatie.

Dus `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` en `omarchy-c++-theme` installeren allemaal probleemloos.

Je kunt je thema laten toevoegen aan [de pagina met extra thema's](https://omarchy.org/themes/) door een pull request te sturen naar [de omarchy-site-repo](https://github.com/omacom-io/omarchy-site).

### Wat een geïnstalleerd thema kan bevatten

Het installeren van iemands thema moet veranderen hoe je bureaublad eruitziet, nooit wat het uitvoert. Daarom behandelt Omarchy de twee soorten thema's verschillend:

- **Een thema dat je zelf schrijft** in `~/.config/omarchy/themes` kan bevatten wat je maar wilt. Het is jouw machine en jouw bestand, en Omarchy past alles toe.
- **Een thema dat is geïnstalleerd vanuit de repo van iemand anders** met `omarchy theme install` behoudt alles wat kleur is, en verliest het handjevol bestanden dat code zou uitvoeren op jouw machine.

Wat er uit een geïnstalleerd thema wordt verwijderd, en waarom:

| Bestand | Waarom het wordt verwijderd |
| --- | --- |
| Elk `.lua`-bestand | De `hyprland.lua` van een thema is Lua die je compositor uitvoert bij het inloggen |
| De terminalconfiguraties (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Een terminalconfiguratie benoemt het programma dat je terminal start |
| `vscode.json` | Het benoemt een VSCode-extensie om te installeren |

Tenzij het thema een `theme.toml` heeft, werkt al het andere nog precies zoals de auteur van het thema het heeft geschreven: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, de achtergronden en de voorbeelden blijven allemaal behouden. Alleen wat is verwijderd, wordt op jouw machine opnieuw gegenereerd uit `colors.toml`. Dus als je een thema verspreidt, bouw het dan niet rond die bestanden. Zet dezelfde looks in plaats daarvan in een `theme.toml`, en ze werken voor iedereen die het installeert.

Omarchy houdt de twee soorten uit elkaar aan de hand van of het thema een eigen git-repo in zich heeft, wat `omarchy theme install` achterlaat wanneer het kloont.

## Eén bestand voor het hele thema

Een `theme.toml` kan alles bevatten: de kleuren, hoe doorzichtig terminals zijn, de indeling van de vensters, tussenruimtes, hoeken, schaduwen en animaties, de balk, het menu en de panelen, de muiscursors, en het logo in About. Dan staan alleen de afbeeldingen ernaast, en worden de oudere bestanden genegeerd. Het kan ook een lichte en een donkere versie van het thema bevatten:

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

Wissel ertussen met `omarchy theme mode light` en `omarchy theme mode dark`. [Elke instelling staat hier vermeld](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
