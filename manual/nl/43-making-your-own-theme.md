# Je eigen thema maken

Een thema is een map in `~/.config/omarchy/themes`. Het hart ervan is één bestand met kleuren, `colors.toml`, dat Omarchy omzet in bijpassende configuraties voor elke app waarvoor het thema's maakt. Zolang je thema in die map staat, staat het in het menu voor themaselectie.

Er zijn drie manieren om er een te maken:

- **Met een agent.** Kies _Vibe Studios > Thema_ in het agentpaneel, open Theme Studio vanuit de appstarter, of voer `omarchy studio theme` uit, en beschrijf een uitstraling, een sfeer of een plek. Theme Studio tekent het thema als een bureaublad terwijl je agent eraan werkt. Schakel het tussen vensters, het menu en panelen, en alleen de achtergrond, wijzig zelf een kleur of achtergrond, en druk op _Thema toepassen_ als het je bevalt. Kies _Volledig thema_ om er een te krijgen met alles wat een thema kan bevatten: licht en donker, vensterhoeken, tussenruimtes en randen, animaties, doorzichtige terminals, menu's, cursors en logo's. _Toevoegen aan dit thema_ voegt toe wat een thema mist, zodat een eenvoudig thema later kan groeien.
- **Met de hand.** Kopieer een van de bestaande thema's als basis (kijk in `/usr/share/omarchy/themes`), en pas het daarna naar hartenlust aan.
- **Met Aether.** Met de meegeleverde Aether-applicatie kun je een nieuw thema maken met een mooie GUI om met kleuren te spelen en naar achtergronden te zoeken. Start het vanuit het app-overzicht met `Super + Alt + Space`.

### Waarvoor colors.toml thema's maakt

Het belangrijkste bestand dat je moet aanpassen is `colors.toml`. Het definieert de kleurenset die wordt gebruikt om configuraties te genereren voor:

- De volledige Omarchy-shell (bovenbalk, menu, meldingen, OSD en vergrendelscherm) en Hyprland
- De terminal (Foot/Alacritty/Ghostty/Kitty) en btop
- Chrome en andere Chromium-browsers
- Neovim, Helix, VSCode en Obsidian
- Qt-apps, de app-iconen, de invoermethode en de kiezer voor schermdelen
- De toetsenbordverlichting
- Verschillende AI-tools (Claude, Pi, Hermes, T3 Code, Herdr)

### Lichte modus

Als je een thema in lichte modus maakt, stel dan `mode = "light"` in bovenaan je `colors.toml`. Dan wordt het automatisch gekoppeld aan de lichte modus voor alle apps. (Een leeg bestand met de naam `light.mode` in de hoofdmap van je thema neerzetten werkt ook.)

### Opstart- en inlogschermen

Het scherm dat bij het opstarten om het wachtwoord van de schijf vraagt, en het inlogscherm, tekenen het Omarchy-logo in de `accent`-kleur van je thema op de `background` ervan, met het wachtwoordveld in de `foreground` ervan en `red` voor een verkeerd wachtwoord. Je hoeft er niets extra voor mee te leveren, maar een thema kan dat wel: een `splash/unlock.png` neemt de plaats van het logo in, en een `splash/shutdown.png` die van het icoon op het afsluitscherm. Kleine afbeeldingen tot 320 bij 200 pixels worden behandeld als pixelart en in hele stappen vergroot; grotere afbeeldingen worden vloeiend weergegeven op volledige resolutie (tot 1920 bij 1200 voor ontgrendelen en 960 bij 540 voor afsluiten). Om er een te laten bewegen, voeg je de volgende frames ernaast toe als `unlock-2.png`, `unlock-3.png` enzovoort (of `shutdown-2.png`), tot 16 van dezelfde grootte: de ontgrendelafbeelding speelt terwijl de schijf wordt ontgrendeld, en de afsluitafbeelding totdat de machine uit is. Een `unlock.png` of `preview-unlock.png` naast `colors.toml` wordt niet gebruikt. Op Apple Silicon Macs behoudt het scherm voor het schijfwachtwoord de standaarduitstraling van Omarchy, ongeacht het thema.

### Opstartgeluid

Een thema kan je bij het inloggen begroeten met een geluid. Voeg een `startup.mp3`, `startup.ogg` of `startup.wav` van ongeveer twee seconden toe aan de hoofdmap van je thema; alles na tweeënhalve seconde wordt afgekapt. Opstartgeluiden staan uit totdat je ze inschakelt onder _Weergave > Geluiden > Opstarten_, waar ook het geluid van het huidige thema wordt afgespeeld zodat je het kunt horen. Om het opnieuw te horen, voer je `omarchy theme startup sound play` uit.

### Iconen, cursors, een schermbeveiliging en lettertypen

Een thema kan verder gaan dan kleuren en van elk zijn eigen exemplaar meebrengen. Ze worden weergegeven terwijl je thema actief is, en wat mensen zelf hadden gekozen komt terug bij het volgende thema:

- `icons/` bevat app-iconen, ingedeeld zoals [een iconenset](39-themes.md). Om een set te gebruiken die Omarchy al heeft, noem je die in plaats daarvan in `theme.toml`: `name = "Cutout"` onder `[icons]`. Met beide gaan jouw iconen over die set heen.
- `cursors/` bevat muiscursors, ingedeeld zoals een cursorset.
- `screensaver/` bevat een `screensaver.mp4` die in een lus speelt, of een `screensaver.frag`-shader die de grafische kaart moet tekenen.
- `fonts/` bevat lettertypen voor de balk, menu's en meldingen. `family`, de naam van het lettertype, en `file`, het bestand ervan in de map, kiezen er een: onder `[font]` in `shell.toml` voor een thema met een `colors.toml`, of onder `[shell.font]` voor een met een `theme.toml`, dat het hele thema bevat en de plaats inneemt van `colors.toml`. De terminal behoudt het lettertype dat mensen hebben gekozen, tenzij een `theme.toml` een `font` heeft onder `[terminal]`.

### Thema's maken voor apps die Omarchy niet dekt

Als je een app gebruikt die niet in de bovenstaande lijst staat, kun je Omarchy zelf leren er een thema voor te maken met een sjabloon. Zet een bestand in `~/.config/omarchy/themed/` dat is vernoemd naar de configuratie die het genereert plus een `.tpl`-extensie, en schrijf de configuratie met `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` tot en met `{{ color15 }}`, en de rest van het palet als plaatshouders. Elke keer dat je van thema wisselt, wordt het bestand opnieuw gegenereerd met de kleuren van dat thema.

Er staat een volledig van commentaar voorziene `alacritty.toml.tpl.sample` in die map om van te kopiëren. Die vermeldt elke variabele die je kunt gebruiken, plus de modifiers `_strip` en `_rgb` voor apps die hun kleuren zonder de `#` willen of als decimale RGB. Je sjablonen hebben voorrang op die van Omarchy zelf, dus je kunt dit ook gebruiken om te overschrijven hoe een ingebouwde app van een thema wordt voorzien.

### Je thema verspreiden

Om je thema te delen, zet je het op een openbare git-server, zoals GitHub. Daarna kunnen mensen het met die URL installeren via _Weergave > Thema > Installeren_ in het Omarchy-menu (`Super + Space`).

Noem de repo `omarchy-[themename]-theme`, en het thema wordt na installatie correct weergegeven als alleen `[themename]` in het menu voor themaselectie. Die `[themename]` wordt de mapnaam van het thema, dus daar gelden regels voor:

- Het moet beginnen met een letter, een cijfer of een underscore.
- De rest mag letters, cijfers, `.`, `_`, `+` en `-` bevatten.
- Hoofdletters worden voor je omgezet in kleine letters.
- Al het andere, zoals een spatie, een aanhalingsteken of een niet-Engels teken, wordt bij de installatie geweigerd.

Dus `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` en `omarchy-c++-theme` installeren allemaal probleemloos.

Je kunt je thema laten toevoegen aan [de pagina met extra thema's](https://omarchy.org/themes/) door een pull request te sturen naar [de omarchy-site-repo](https://github.com/omacom-io/omarchy-site).

### Wat een geïnstalleerd thema mag bevatten

Het installeren van iemands thema hoort te veranderen hoe je bureaublad eruitziet, nooit wat het uitvoert. Daarom behandelt Omarchy de twee soorten thema's verschillend:

- **Een thema dat je zelf schrijft** in `~/.config/omarchy/themes` kan bevatten wat je maar wilt. Het is jouw machine en jouw bestand, en Omarchy past alles toe.
- **Een thema dat is geïnstalleerd vanuit de repo van iemand anders** met `omarchy theme install` behoudt alles wat kleur is, en verliest het handjevol bestanden dat code op jouw machine zou uitvoeren.

Wat er uit een geïnstalleerd thema wordt weggelaten, en waarom:

| Bestand | Waarom het wordt weggelaten |
| --- | --- |
| Elk `.lua`-bestand | De `hyprland.lua` van een thema is Lua die je compositor uitvoert bij het inloggen |
| De terminalconfiguraties (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Een terminalconfiguratie noemt het programma dat je terminal start |
| `vscode.json` | Het noemt een VSCode-extensie om te installeren |

Tenzij het thema een `theme.toml` heeft, werkt alles verder precies zoals de auteur van het thema het heeft geschreven: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, de achtergronden, de voorbeelden en eventuele iconen, cursors, schermbeveiliging en lettertypen blijven allemaal behouden. Alleen wat is weggelaten, wordt op jouw machine opnieuw gegenereerd vanuit `colors.toml`. Dus als je een thema verspreidt, bouw het dan niet rond die bestanden. Zet dezelfde uitstraling in plaats daarvan in een `theme.toml`, en ze werken voor iedereen die het installeert.

Omarchy onderscheidt de twee soorten aan de hand van of het thema een eigen git-repo in zich heeft, wat `omarchy theme install` achterlaat wanneer het kloont.

## Eén bestand voor het hele thema

Een `theme.toml` kan alles bevatten: de kleuren, hoe doorzichtig terminals zijn, de indeling van de vensters, tussenruimtes, hoeken, schaduwen, animaties, titelbalken en fotolijsten, de balk, het menu en de panelen, de muiscursors en het logo in Over. Het kan ook de balk, het dock en de iconen op het bureaublad indelen, en die van jou zijn terug wanneer je naar een ander thema schakelt. Dan staan alleen de afbeeldingen ernaast, en worden de oudere bestanden genegeerd. Het kan ook een lichte en een donkere versie van het thema bevatten:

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

Schakel ertussen met `omarchy theme mode light` en `omarchy theme mode dark`. [Elke instelling staat hier vermeld](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
