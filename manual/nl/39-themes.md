# Thema's

Een thema bepaalt in één keer de kleuren en de achtergrond van het hele systeem. Omarchy wordt geleverd met dertig prachtige thema's. Je kunt ertussen kiezen via _Uiterlijk > Thema > Kiezen_ in het Omarchy-menu (`Super + Space`) of rechtstreeks naar de themakiezer springen met `Super + Ctrl + T`.

Elk thema bepaalt de stijl van het bureaublad, de terminal, Neovim, Activity Monitor (btop), je browser (Chrome, Chromium, Edge of Brave) en de hele Omarchy-shell: de bovenbalk, het menu, de meldingen, de pop-ups voor volume en helderheid en het vergrendelscherm. Voor Obsidian moet je het Omarchy-thema handmatig selecteren via _Uiterlijk > Thema's_ in de app zelf.

Thema's hebben een reeks achtergrondafbeeldingen waaruit je kunt kiezen met `Super + Ctrl + W`. Zie [achtergronden](40-backgrounds.md) als je je eigen achtergronden wilt toevoegen.

_Vintage Machines_ is een eigen kaart, bijna aan het einde. Druk op `Enter` om hem te openen en kies uit _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_, _Omac OS X_ en _Omarchy XP_, die het hele bureaublad veranderen in een andere computer, met hun eigen pictogrammen, aanwijzers, titelbalken, balk, schermbeveiliging en vergrendelscherm. Met `Escape` ga je terug.

De laatste kaart, _Meer thema's_, opent de thema's die door de community zijn gemaakt op [themes.omarchy.org](https://themes.omarchy.org). Typ om te zoeken en druk op `Enter` om het thema dat je hebt gekozen te installeren en ernaar over te schakelen. Via _Uiterlijk > Thema > Bijwerken_ krijg je hun nieuwste versies. Je kunt ook [je eigen thema maken](43-making-your-own-theme.md).

### Muiscursors

Open _Uiterlijk > Cursors > Kiezen_ om de sets in je huidige kleuren te bekijken. **Kite**, de standaard, heeft een gevouwen aanwijzer en een draaiende ring. **Arcade** combineert getrapte randen en een pixelzandloper met de Arcade-pictogrammen. **Monolith** is de sobere: een wigvorm zonder staart, overal rechte randen en harde hoeken, en een ring van blokken om mee te wachten. Alle drie volgen je kleuren wanneer je van thema wisselt. Kies **Adwaita** om terug te keren naar de standaardcursor.

Cursorthema's die je zelf installeert, uit een pakket of in `~/.local/share/icons`, verschijnen in dezelfde kiezer met hun eigen voorbeeld. Ze behouden hun eigen kleuren.

Je kunt ook `omarchy cursors list`, `omarchy cursors current` en `omarchy cursors set Kite` uitvoeren. Installeer een set uit een Git-repository via _Uiterlijk > Cursors > Installeren_ of met `omarchy cursors install <git-url>`. Om er een te verwijderen, gebruik je _Uiterlijk > Cursors > Verwijderen_ of `omarchy cursors remove <name>`. Als je de actieve set verwijdert, komt Kite terug.

De bureaubladaanwijzer verandert onmiddellijk. Als een venster nog steeds de vorige aanwijzer toont, sluit je de app en open je hem opnieuw vanuit de launcher. Qt-, Electron-, XWayland- en Flatpak-apps kunnen de cursor behouden die ze bij het opstarten hebben geladen. Een terminal die je al open had staan, kan de vorige keuze doorgeven aan zijn onderliggende processen.

### App-pictogrammen

De pictogrammen in de app-launcher en het dock worden getekend in de kleuren van je thema, dus ze veranderen mee wanneer het thema verandert. Ze komen uit een pictogrammenset, die je los van het thema kiest via _Uiterlijk > Pictogrammen > Kiezen_, aan de hand van voorbeelden van elke set, op dezelfde manier waarop je een thema kiest:

- _Papercraft_ is de standaard: alles wat is geïnstalleerd, getekend in één stijl. Apps die bekendstaan om hun logo, zoals Chrome, HEY of YouTube, behouden hun vorm en nemen de kleuren van het thema over.
- _Arcade_ tekent dezelfde apps als 8-bit pixel art, zoals een oude spelcomputer dat zou doen.
- _Cutout_ tekent ze als vette, met de hand uitgeknipte prints met een papieren rand. Het is de set waarmee _Bound_ wordt geleverd.
- _Original_ toont elke app met het pictogram dat de maker eraan heeft gegeven.

#### Pictogrammensets installeren en maken

Je kunt een pictogrammenset installeren die iemand anders heeft gemaakt via _Uiterlijk > Pictogrammen > Installeren_ (of `omarchy icons install <git url>`), en hem weer verwijderen via _Uiterlijk > Pictogrammen > Verwijderen_. Via _Uiterlijk > Pictogrammen > Bijwerken_ haal je de nieuwste versie op van de sets die je hebt geïnstalleerd.

Om je eigen set te maken, plaats je je pictogrammen in `~/.config/omarchy/icons/<name>/`, één bestand per app, genoemd naar de `Icon=`-regel van het `.desktop`-bestand van de app (zijn launcher-vermelding):

- Een bestand dat eindigt op `.svg` wordt weergegeven zoals het is.
- Een bestand dat eindigt op `.svg.tpl` wordt getekend in de kleuren van het thema: schrijf `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` of `{{ icon_orange }}` waar een kleur hoort.
- Voeg een `preview.png` toe om je set in de kiezer te tonen. Zonder zo'n bestand tekent Omarchy een voorbeeld uit je pictogrammen.

De standaardset in `/usr/share/omarchy/icons/papercraft/` is een goed startpunt. Om één pictogram van de standaardset te wijzigen, plaats je jouw versie in `~/.config/omarchy/icons/papercraft/`.

### Opstarten en inloggen

Het scherm dat om je schijfwachtwoord vraagt wanneer de computer start, en het inlogscherm, volgen het thema ook. Telkens wanneer je van thema wisselt, nemen ze de achtergrond, de tekstkleur, de accentkleur en de rode kleuren ervan over, en zijn eigen afbeelding in plaats van het Omarchy-logo als het er een heeft, dus er is geen apart ontgrendelontwerp om te kiezen. Een thema kan ook een afbeelding hebben voor het afsluitscherm. Op Apple Silicon Macs behoudt het scherm voor het schijfwachtwoord het standaarduiterlijk van Omarchy, ongeacht het thema.

![Het scherm voor het schijfwachtwoord in drie thema's, elk met het Omarchy-logo en het wachtwoordveld in de kleuren van dat thema](images/themes-login.webp)

### De thema's

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
