# Configuratiebestanden (dotfiles)

Bijna alles in Omarchy wordt ingesteld in gewone tekstbestanden, en je installatie aanpassen betekent dat je er een bewerkt. Op Linux heten deze dotfiles, omdat ze in verborgen mappen staan waarvan de naam met een punt begint. Er zijn twee plekken die je moet kennen:

- `~/.config` bevat jouw bestanden, voor jouw wijzigingen. Updates laten ze met rust, behalve in het zeldzame geval dat een update een configuratie moet terugzetten naar het origineel, en dan wordt jouw versie ernaast bewaard als een `.bak.<timestamp>`-bestand.
- `/usr/share/omarchy` bevat de eigen standaardinstellingen van Omarchy. Bewerk deze niet: ze horen bij het Omarchy-pakket, dus je wijzigingen worden bij de volgende update gewoon overschreven. Om een standaardwaarde te wijzigen, overschrijf je in plaats daarvan de waarde ervan in `~/.config`.

De gemakkelijkste manier om erbij te komen is het Omarchy-menu (`Super + Space`): via _Instellingen > Toetsenbord > Sneltoetsen_, _Instellingen > Hardware > Invoer_ en _Instellingen > Configuratie > [bestand]_ open je de belangrijkste configuraties in je editor (Plain op nieuwe installaties, Neovim op machines die voor 4.6 zijn geïnstalleerd; wijzig dit via _Instellingen > Standaardinstellingen > Editor_). Wanneer je een bestand op deze manier bewerkt, wordt alles wat opnieuw moet worden gestart voor je opnieuw gestart wanneer je de editor sluit.

### De belangrijkste bestanden

| Bestand | Doel |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | De hoofdconfiguratie van Hyprland. Laadt de standaardinstellingen van Omarchy plus je onderstaande override-bestanden. [Meer informatie over Hyprland-configuraties](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Je eigen sneltoetsen en overschrijvingen van de standaardinstellingen. |
| `~/.config/hypr/monitors.lua` | Monitorinstellingen die het monitorpaneel niet dekt, zoals rotatie, extra modi of een monitor uitgeschakeld houden. |
| `~/.config/hypr/input.lua` | Regelt je toetsenbordindeling, muis- en trackpadinstellingen. |
| `~/.config/hypr/looknfeel.lua` | Regelt tussenruimtes, randen, animaties en de rest van het uiterlijk. |
| `~/.config/hypr/autostart.lua` | Regelt extra processen die met de sessie worden gestart. |
| `~/.config/omarchy/shell.json` | Regelt de Omarchy-shell: balkpositie, indeling en widgets, plus de timing voor schermbeveiliging, vergrendeling en inactiviteit. |
| `~/.config/foot/foot.ini` | Regelt je terminal (foot is de standaard). |
| `~/.XCompose` | Definieert je snel toegankelijke emoji en de automatische aanvulling voor naam/e-mail. Zorg dat je na wijzigingen `omarchy restart xcompose` uitvoert. |

Als je uiteindelijk veel wijzigingen aanbrengt om je eigen installatie naar je hand te zetten, is het een goed idee om een back-up te maken van al deze dotfiles. [Stow is daar een uitstekende manier voor](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Terugzetten naar de standaardinstellingen

Als je een zooitje maakt van je configuratie, zijn er drie niveaus om het ongedaan te maken, van mild tot drastisch:

| Wat | Hoe | Wat het doet |
| --- | --- | --- |
| Eén configuratie | _Bijwerken > Configuratie_ in het Omarchy-menu | Zet de configuratie die je kiest terug naar de standaard van Omarchy |
| Alle configuraties | `omarchy reinstall configs` | Zet elke configuratie terug naar de standaard |
| Configuraties en pakketten | `omarchy reinstall` | Installeert alle standaard Omarchy-pakketten opnieuw, zet je op het stable-kanaal (edge op Apple Silicon), downgrade't pakketten die te nieuw zijn en zet alle configuratiebestanden terug |

Alle drie overschrijven ze je eigen wijzigingen in de configuraties die ze terugzetten, dus kopieer eerst alles wat je wilt bewaren.

Als het probleem door een update kwam en niet door je eigen bewerkingen, [ga dan in plaats daarvan terug naar een snapshot](48-system-snapshots.md).

### Een sneltoets wijzigen

Je kunt vanuit `~/.config` vrijwel elke standaardinstelling wijzigen, zoals de standaard sneltoetsen. Bewerk `~/.config/hypr/bindings.lua` om bijvoorbeeld [Obsidian](https://obsidian.md/) te vervangen door [Joplin](https://joplinapp.org/) (installeer met `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` verwijdert de bestaande binding voordat de vervanging wordt toegevoegd. Het neemt dezelfde argumenten als `o.bind`, inclusief launch-helpers en bindingopties. Gebruik `o.bind` om een binding toe te voegen, of `hl.unbind` om er een te verwijderen zonder deze te vervangen.

### Je eigen apps starten met de sessie

Als je wilt dat er elke keer dat je inlogt iets wordt uitgevoerd, zoals een synchronisatiedaemon, een chatapp of je eigen script, zet dat dan in `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Dat start de opdracht als onderdeel van de sessie, zodat deze netjes wordt opgeruimd wanneer je weer uitlogt.

### Je eigen shell-exports, -functies en -aliassen toevoegen

Omarchy wordt geleverd met een heleboel ergonomische aliassen en handige functies, maar het is heel gebruikelijk dat je je eigen wilt toevoegen. Voeg aliassen, functies en exports toe in `~/.bashrc`. Dit bestand wordt bij updates niet overschreven. Als je een van de standaardinstellingen van Omarchy wilt wijzigen, kun je dat hier ook veilig doen.

### Omgevingsvariabelen voor de desktop instellen

Variabelen die de hele desktop moet zien, inclusief grafische apps, horen in bestanden onder `~/.config/uwsm/env.d/`. De sessiehelper van Omarchy leest deze Bash-bestanden voordat Hyprland wordt gestart. Houd een werkende terminal open terwijl je ze bewerkt. Om een override uit te schakelen, verplaats je deze uit `env.d`. Zie [inlogherstel](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) als een wijziging inloggen verhindert.

### Je eigen menu-items toevoegen

Het Omarchy-menu (`Super + Space`) kan worden uitgebreid met je eigen rijen door `~/.config/omarchy/extensions/omarchy-menu.jsonc` te bewerken. Items worden gesleuteld met een id met punten, en het id bepaalt waar ze in de boomstructuur terechtkomen, dus `personal` verschijnt in het hoofdmenu en `personal.notes` verschijnt daarbinnen:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Hergebruik je een bestaand id, dan overschrijf je die rij in plaats van een nieuwe toe te voegen. Het bestand wordt geleverd met alle beschikbare velden gedocumenteerd als commentaar.

### Scripts uitvoeren bij systeemgebeurtenissen

Omarchy activeert hooks op een handvol momenten, en je kunt er je eigen scripts aan hangen. Ze staan in `~/.config/omarchy/hooks/<event>.d/`, één map per gebeurtenis, en elk bestand daarin dat niet eindigt op `.sample` wordt met bash uitgevoerd, als jouw gebruiker, wanneer de gebeurtenis plaatsvindt:

| Gebeurtenis | Wanneer deze wordt uitgevoerd |
| ----- | ------------ |
| `post-boot` | Direct nadat de desktop is gestart |
| `post-update` | Tegen het einde van `omarchy update`, na pakketten, migraties en het opnieuw starten van services, voordat mise-tools worden bijgewerkt |
| `pre-refresh-pacman` | Nadat `omarchy refresh pacman` de pakketconfiguratie opnieuw heeft gesynchroniseerd, voordat het pakketten bijwerkt; een kanaalwisseling voert deze uit tijdens diezelfde verversingsstap |
| `theme-set` | Na een themwijziging (themanaam in `$1`) |
| `font-set` | Na een lettertypewijziging (lettertypenaam in `$1`) |
| `battery-low` | Wanneer de batterij bijna leeg is (percentage in `$1`) |

Elk van die mappen bevat al een `.sample`-bestand dat de vorm van een hook laat zien. Haal `.sample` uit de naam om hem aan het werk te zetten. Om een script te installeren dat je ergens anders hebt geschreven, gebruik je `omarchy hook install post-boot ~/my-hook`, waarmee het wordt ingekopieerd en uitvoerbaar wordt gemaakt.

Twee opmerkingen over de pakkethooks:

- `pre-refresh-pacman` is de plek waar aangepaste repositories of `IgnorePkg`-regels thuishoren, aangezien deze wordt uitgevoerd vóór de pakkettransactie.
- Een hook die `sudo` gebruikt, vraagt niet opnieuw om je wachtwoord: `post-update` wordt uitgevoerd terwijl de sudo-autorisatie van `omarchy update` nog vers is, en `pre-refresh-pacman` wordt uitgevoerd direct nadat `omarchy refresh pacman` zelf sudo heeft gebruikt.

### Sleutelen aan Omarchy zelf

Kijk, dit is jouw computer. Je kunt ermee doen wat je wilt. Maar als je erop staat de interne bestanden van Omarchy te wijzigen, bewerk dan niet `/usr/share/omarchy`. Schakel in plaats daarvan via _Bijwerken > Kanaal > Dev_ over naar het dev-kanaal. Dat koppelt Omarchy aan een git-checkout van de broncode in `~/omarchy`, die je naar hartenlust kunt aanpassen. Er is hier niemand die je vertelt wat je moet doen!
