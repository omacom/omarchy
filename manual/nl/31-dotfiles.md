# Dotfiles

Omarchy wordt voornamelijk geconfigureerd via de zogenoemde dotfiles die in `~/.config` staan. Die worden beschouwd als jouw bestanden voor jouw wijzigingen. De bestanden die in `/usr/share/omarchy` staan, behoren tot Omarchy zelf, en daar moet je niet mee rommelen. Als je iets in `/usr/share/omarchy` moet wijzigen, moet je in plaats daarvan de waarde overschrijven in `~/.config`.

De belangrijkste configuraties kun je rechtstreeks bewerken vanuit het Omarchy-menu (`Super + Space`), zoals _Setup > Keyboard > Keybindings_, _Setup > Input_ en _Setup > Config > [file]_. Wanneer je het op deze manier doet, wordt elk proces dat opnieuw moet worden gestart na configuratiewijzigingen automatisch opnieuw gestart nadat je de editor sluit (Plain op nieuwe installaties, Neovim op machines die vóór 4.6 zijn geïnstalleerd; wijzig dit via _Setup > Defaults > Editor_).

Hier is een lijst van de belangrijkste bestanden in `~/.config` en wat ze regelen:

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | De hoofdconfiguratie van Hyprland. Laadt de Omarchy-standaardwaarden plus je onderstaande overschrijvingsbestanden. [Meer informatie over Hyprland-configuraties](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Je eigen toetsbindingen en overschrijvingen van de standaardwaarden. |
| `~/.config/hypr/monitors.lua` | Monitorinstellingen die het monitorpaneel niet dekt, zoals rotatie, extra modi, of een monitor uit laten staan. |
| `~/.config/hypr/input.lua` | Regelt je toetsenbordindeling, muis- en trackpadinstellingen. |
| `~/.config/hypr/looknfeel.lua` | Regelt tussenruimtes, randen, animaties en de rest van het uiterlijk. |
| `~/.config/hypr/autostart.lua` | Regelt extra processen die met de sessie worden gestart. |
| `~/.config/omarchy/shell.json` | Regelt de Omarchy-shell: balkpositie, lay-out en widgets, plus tijden voor screensaver, vergrendeling en inactiviteit. |
| `~/.config/foot/foot.ini` | Regelt je terminal (foot is de standaard). |
| `~/.XCompose` | Definieert je snel toegankelijke emoji en autocomplete voor naam/e-mail. Zorg ervoor dat je `omarchy-restart-xcompose` uitvoert na het aanbrengen van wijzigingen. |

Als je uiteindelijk veel wijzigingen aanbrengt om je eigen setup aan te passen, is het een goed idee om een back-up te maken van al deze dotfiles. [Stow is een geweldige manier om dat te doen](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Je eigen apps starten met de sessie

Als je wilt dat iets elke keer wordt uitgevoerd wanneer je inlogt — een sync-daemon, een chatapp, je eigen script — zet het dan in `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Dat start de opdracht als onderdeel van de sessie, zodat deze netjes wordt opgeruimd wanneer je weer uitlogt.

### Scripts uitvoeren bij systeemgebeurtenissen

Omarchy activeert hooks op een handvol momenten, en je kunt er je eigen scripts aan hangen. Ze staan in `~/.config/omarchy/hooks/<event>.d/`, één map per gebeurtenis, en elk bestand daarin dat niet eindigt op `.sample` wordt met bash uitgevoerd wanneer de gebeurtenis plaatsvindt:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | Direct nadat de desktop is gestart |
| `post-update` | Tegen het einde van `omarchy update`, na pakketten, migraties en het opnieuw starten van services, voordat mise-tools worden bijgewerkt |
| `pre-refresh-pacman` | Nadat `omarchy refresh pacman` de pakketconfiguratie opnieuw synchroniseert, voordat deze pakketten bijwerkt; een kanaalwissel voert deze uit tijdens diezelfde verversingsstap |
| `theme-set` | Na een themewijziging (themanaam in `$1`) |
| `font-set` | Na een lettertypewijziging (lettertypenaam in `$1`) |
| `battery-low` | Wanneer de batterij bijna leeg is (percentage in `$1`) |

De `pre-refresh-pacman`-hook is de plek waar aangepaste repositories of `IgnorePkg`-regels thuishoren, aangezien deze wordt uitgevoerd vóór de pakkettransactie. Beide worden uitgevoerd als jouw gebruiker. `post-update` wordt uitgevoerd terwijl de sudo-autorisatie van `omarchy update` nog vers is, dus een hook die `sudo` gebruikt, zal niet opnieuw om je wachtwoord vragen; `pre-refresh-pacman` wordt uitgevoerd direct nadat `omarchy refresh pacman` zelf sudo heeft gebruikt.

Elk van die mappen bevat al een `.sample`-bestand dat de vorm van een hook laat zien — verwijder `.sample` uit de naam om deze aan het werk te zetten. Om een script te installeren dat je elders hebt geschreven, gebruik je `omarchy hook install post-boot ~/my-hook`, waarmee het wordt ingekopieerd en uitvoerbaar wordt gemaakt.

### Je eigen menu-items toevoegen

Het Omarchy-menu (`Super + Space`) kan worden uitgebreid met je eigen regels door `~/.config/omarchy/extensions/omarchy-menu.jsonc` te bewerken. Items worden geïdentificeerd met een id met punten, en de id bepaalt waar ze in de boom terechtkomen, dus `personal` verschijnt in het hoofdmenu en `personal.notes` verschijnt daarbinnen:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Hergebruik een bestaande id en je overschrijft die regel in plaats van een nieuwe toe te voegen. Het bestand wordt geleverd met alle beschikbare velden gedocumenteerd als commentaar.

### Je eigen shell-exports, -functies en -aliassen toevoegen

Omarchy wordt geleverd met een heleboel ergonomische aliassen en handige functies, maar het is heel gebruikelijk om je eigen toe te willen voegen. Je moet zowel aliassen, functies als exports toevoegen in `~/.bashrc`. Dit bestand wordt bij updates niet overschreven. Als je een van de Omarchy-standaardwaarden wilt wijzigen, kun je ze hier ook veilig toevoegen.

### Omgevingsvariabelen instellen voor de desktop

Exports voor de desktopsessie horen in `~/.config/uwsm/env.d/`. Deze bestanden worden uitgevoerd voordat je desktop start, dus een shellfout kan je terugsturen naar het inlogscherm. Houd een werkende terminal open terwijl je ze bewerkt. Om een overschrijving uit te schakelen, verplaats je deze uit `env.d`. Zie [inlogherstel](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) als een wijziging inloggen verhindert.

### Interne Omarchy-bestanden wijzigen

Kijk, dit is jouw computer. Je kunt ermee doen wat je wilt, maar ik raad je af om de bestanden in `/usr/share/omarchy` rechtstreeks te wijzigen. Ze behoren tot het Omarchy pacman-pakket, dus je wijzigingen worden bij de volgende update gewoon overschreven. Je kunt beter gewoon alle standaardwaarden die je niet bevallen overschrijven in de map `~/.config/*`.

Je kunt op die manier vrijwel alles wijzigen, zoals de standaard toetsbindingen. Bewerk gewoon `~/.config/hypr/bindings.lua` om bijvoorbeeld [Obsidian](https://obsidian.md/) te vervangen door [Joplin](https://joplinapp.org/) (installeer met `omarchy-pkg-add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` verwijdert de bestaande binding voordat de vervanging wordt toegevoegd. Het neemt dezelfde argumenten als `o.bind`, inclusief launch-helpers en bindingopties. Gebruik `o.bind` om een binding toe te voegen, of `hl.unbind` om er een te verwijderen zonder deze te vervangen.

Als je erop staat om aan de interne Omarchy-bestanden te sleutelen, schakel dan over naar het dev-kanaal via _Update > Channel > Dev_. Dat koppelt Omarchy aan een git-checkout van de broncode in `~/omarchy`, die je naar hartenlust kunt wijzigen. Er is hier niemand die je vertelt wat je moet doen!

### Alle wijzigingen resetten

Als je er uiteindelijk een puinhoop van maakt met de configuraties, kun je ze altijd terugzetten naar de standaardwaarden via _Update > Config_ in het Omarchy-menu. Of door `omarchy reinstall configs` uit te voeren om alles te resetten.
