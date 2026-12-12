# Configuratiebestanden (Dotfiles)

Bijna alles aan Omarchy wordt ingesteld in gewone tekstbestanden, en je setup wijzigen betekent er een bewerken. Op Linux heten deze dotfiles, omdat ze in verborgen mappen staan waarvan de naam met een punt begint. Er zijn twee plekken die je moet kennen:

- `~/.config` bevat jouw bestanden, voor jouw wijzigingen. Updates laten ze met rust, behalve in het zeldzame geval dat een update een configuratie moet herstellen naar het origineel, en dan wordt jouw versie ernaast bewaard als een `.bak.<timestamp>`-bestand.
- `/usr/share/omarchy` bevat Omarchy's eigen standaardinstellingen. Bewerk deze niet: ze horen bij het Omarchy-pakket, dus je wijzigingen worden bij de volgende update gewoon overschreven. Om een standaardinstelling te wijzigen, overschrijf je in plaats daarvan de waarde ervan in `~/.config`.

De makkelijkste manier om binnen te komen is het Omarchy-menu (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ en _Setup > Config > [file]_ openen de belangrijkste configuraties in je editor (Plain op nieuwe installaties, Neovim op machines die voor 4.6 zijn geïnstalleerd; wijzig dit onder _Setup > Defaults > Editor_). Wanneer je een bestand op deze manier bewerkt, wordt alles wat opnieuw moet worden gestart voor je opnieuw gestart wanneer je de editor sluit.

### De belangrijkste bestanden

| Bestand | Doel |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | De hoofdconfiguratie van Hyprland. Laadt de standaardinstellingen van Omarchy plus je onderstaande override-bestanden. [Meer informatie over Hyprland-configuraties](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Je eigen sneltoetsen en overrides van de standaardinstellingen. |
| `~/.config/hypr/monitors.lua` | Monitorinstellingen die het monitorpaneel niet dekt, zoals rotatie, extra modi of een monitor uit laten staan. |
| `~/.config/hypr/input.lua` | Regelt je toetsenbordindeling, muis- en trackpadinstellingen. |
| `~/.config/hypr/looknfeel.lua` | Regelt tussenruimtes, randen, animaties en de rest van het uiterlijk. |
| `~/.config/hypr/autostart.lua` | Regelt extra processen die met de sessie worden gestart. |
| `~/.config/omarchy/shell.json` | Regelt de Omarchy-shell: balkpositie, indeling en widgets, plus timing voor schermbeveiliging, vergrendeling en inactiviteit. |
| `~/.config/foot/foot.ini` | Regelt je terminal (foot is de standaard). |
| `~/.XCompose` | Definieert je snel toegankelijke emoji en automatische aanvulling van naam/e-mail. Zorg dat je na wijzigingen `omarchy restart xcompose` uitvoert. |

Als je uiteindelijk veel wijzigingen aanbrengt om je eigen setup te tweaken, is het een goed idee om al deze dotfiles te back-uppen. [Stow is daar een uitstekende manier voor](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Terugzetten naar de standaardinstellingen

Als je een puinhoop van je configuratie maakt, zijn er drie niveaus van ongedaan maken, van mild tot drastisch:

| Wat | Hoe | Wat het doet |
| --- | --- | --- |
| Eén configuratie | _Update > Config_ in het Omarchy-menu | Zet de configuratie die je kiest terug naar de standaardinstelling van Omarchy |
| Alle configuraties | `omarchy reinstall configs` | Zet elke configuratie terug naar de standaardinstelling |
| Configuraties en pakketten | `omarchy reinstall` | Installeert alle standaard Omarchy-pakketten opnieuw, zet je op het stable-kanaal (edge op Apple Silicon), downgradet alle pakketten die te nieuw zijn en zet alle configuratiebestanden terug |

Alle drie overschrijven ze je eigen wijzigingen in de configuraties die ze terugzetten, dus kopieer eerst alles wat je wilt bewaren.

Als het probleem door een update kwam in plaats van door je eigen wijzigingen, [ga dan in plaats daarvan terug naar een snapshot](48-system-snapshots.md).

### Een sneltoets wijzigen

Je kunt bijna elke standaardinstelling wijzigen vanuit `~/.config`, zoals de standaard sneltoetsen. Bewerk `~/.config/hypr/bindings.lua` om bijvoorbeeld [Obsidian](https://obsidian.md/) te vervangen door [Joplin](https://joplinapp.org/) (installeer met `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` verwijdert de bestaande binding voordat het de vervanging toevoegt. Het neemt dezelfde argumenten als `o.bind`, inclusief launch-helpers en bindingopties. Gebruik `o.bind` om een binding toe te voegen, of `hl.unbind` om er een te verwijderen zonder deze te vervangen.

### Je eigen apps starten met de sessie

Als je wilt dat iets elke keer wordt uitgevoerd wanneer je inlogt, zoals een synchronisatiedaemon, een chat-app of je eigen script, zet het dan in `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Dat start het commando als onderdeel van de sessie, zodat het netjes wordt opgeruimd wanneer je weer uitlogt.

### Je eigen shell-exports, functies en aliassen toevoegen

Omarchy wordt geleverd met een hoop ergonomische aliassen en handige functies, maar het is heel gebruikelijk om je eigen toe te willen voegen. Voeg aliassen, functies en exports toe in `~/.bashrc`. Dit bestand wordt bij updates niet overschreven. Als je een van de standaardinstellingen van Omarchy wilt wijzigen, kun je dat hier ook veilig doen.

### Omgevingsvariabelen voor het bureaublad instellen

Variabelen die het hele bureaublad moet zien, niet alleen je terminal, horen in bestanden onder `~/.config/uwsm/env.d/` (UWSM is de sessiemanager die het bureaublad start). Deze bestanden worden uitgevoerd voordat je bureaublad start, dus een shell-fout in een ervan kan je terugsturen naar het inlogscherm. Houd een werkende terminal open terwijl je ze bewerkt. Om een override uit te schakelen, verplaats je deze uit `env.d`. Zie [herstel bij inloggen](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) als een wijziging inloggen verhindert.

### Je eigen menu-items toevoegen

Het Omarchy-menu (`Super + Space`) kan met je eigen rijen worden uitgebreid door `~/.config/omarchy/extensions/omarchy-menu.jsonc` te bewerken. Items worden gesleuteld met een id met punten, en het id bepaalt waar ze in de boom terechtkomen, dus `personal` verschijnt in het hoofdmenu en `personal.notes` verschijnt daarbinnen:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Hergebruik een bestaand id en je overschrijft die rij in plaats van een nieuwe toe te voegen. Het bestand wordt geleverd met alle beschikbare velden gedocumenteerd als commentaar.

### Scripts uitvoeren bij systeemgebeurtenissen

Omarchy vuurt hooks af op een handvol momenten, en je kunt er je eigen scripts aan hangen. Ze staan in `~/.config/omarchy/hooks/<event>.d/`, één map per gebeurtenis, en elk bestand daarin dat niet eindigt op `.sample` wordt met bash uitgevoerd, als jouw gebruiker, wanneer de gebeurtenis plaatsvindt:

| Gebeurtenis | Wanneer het wordt uitgevoerd |
| ----- | ------------ |
| `post-boot` | Direct nadat het bureaublad is gestart |
| `post-update` | Tegen het einde van `omarchy update`, na pakketten, migraties en het herstarten van services, voordat mise-tools worden bijgewerkt |
| `pre-refresh-pacman` | Nadat `omarchy refresh pacman` de pakketconfiguratie opnieuw heeft gesynchroniseerd, voordat het pakketten bijwerkt; een kanaalwissel voert het uit tijdens diezelfde refresh-stap |
| `theme-set` | Na een themawijziging (themanaam in `$1`) |
| `font-set` | Na een lettertypewijziging (lettertypenaam in `$1`) |
| `battery-low` | Wanneer de batterij bijna leeg is (percentage in `$1`) |

Elk van die mappen bevat al een `.sample`-bestand dat de vorm van een hook laat zien. Haal `.sample` van de naam af om het aan het werk te zetten. Om een script te installeren dat je elders hebt geschreven, gebruik je `omarchy hook install post-boot ~/my-hook`, waarmee het wordt ingekopieerd en uitvoerbaar wordt gemaakt.

Twee opmerkingen voor de pakkethooks:

- `pre-refresh-pacman` is waar aangepaste repositories of `IgnorePkg`-regels horen, aangezien het wordt uitgevoerd voor de pakkettransactie.
- Een hook die `sudo` gebruikt, vraagt niet opnieuw om je wachtwoord: `post-update` wordt uitgevoerd terwijl de sudo-autorisatie van `omarchy update` nog vers is, en `pre-refresh-pacman` wordt uitgevoerd direct nadat `omarchy refresh pacman` zelf sudo heeft gebruikt.

### Zelf hacken aan Omarchy

Kijk, dit is jouw computer. Je kunt ermee doen wat je wilt. Maar als je erop staat de interne Omarchy-bestanden te wijzigen, bewerk dan niet `/usr/share/omarchy`. Schakel in plaats daarvan over naar het dev-kanaal via _Update > Channel > Dev_. Dat koppelt Omarchy aan een git-checkout van de broncode in `~/omarchy`, die je naar hartenlust kunt wijzigen. Er is hier niemand die je vertelt wat je moet doen!
