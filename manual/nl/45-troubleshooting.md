# Probleemoplossing

### Ik heb mijn systeem kapotgemaakt met een update!

Probeer eerst om [je systeem terug te zetten](47-system-snapshots.md) naar de versie van vóór je recente update. Als dat niet werkt, gebruik `omarchy-debug` om je probleem te delen op #omarchy-help in de Discord. En als dat allemaal niet helpt, kun je de standaardconfiguraties en -pakketten opnieuw installeren met `omarchy-reinstall`.

### Waarom zijn sommige apps zo groot op mijn scherm?

Omarchy gaat uit van een 2x-scherm met hoge resolutie voor GTK- en X11-apps, dus stelt het `GDK_SCALE` in op 2 totdat je een schaal kiest in het schermpaneel (`Super + Ctrl + D`). Als je op een 1x-scherm zit en GTK- of X11-apps te groot worden weergegeven, kies dan 1x ervoor in het schermpaneel, of voeg `hl.env("GDK_SCALE", "1")` toe aan `~/.config/hypr/monitors.lua` (en herstart daarna elke app die te groot is). Zie [de handleiding over monitoren](33-monitors.md).

Voor Spotify kun je `Ctrl + Minus` gebruiken om de UI te verkleinen (en `Ctrl + Plus` om hem groter te maken).

### Waarom werken al mijn Super-sneltoetsen niet meer?

Op sommige ASUS ROG- en TUF-laptops is `Fn + Super` een sneltoets die je makkelijk over het hoofd ziet en die een firmwarevergrendeling van de Windows-toets in- en uitschakelt (bedoeld voor gamen, zodat je niet per ongeluk een game verlaat). Niets op het scherm vertelt je dat dit is gebeurd. Zolang de vergrendeling aanstaat, zendt Super helemaal niets uit — dus elke Omarchy-sneltoets die Super gebruikt, stopt er gewoon mee, en het lijkt alsof Hyprland kapot is.

Druk één keer op `Fn + Super` voordat je in `~/.config/hypr/` gaat graven, en als Super daardoor niet terugkomt, druk er dan nog een keer op zodat je de vergrendeling niet aan laat staan. Dit is geen Fn-lock, die verandert alleen wat de F-toetsenrij doet.

### Mijn Wi-Fi, Bluetooth, audio of trackpad werkt ineens niet meer

Probeer voordat je opnieuw opstart het betreffende subsysteem op zichzelf opnieuw te starten. _Update > Hardware_ in het Omarchy-menu heeft Wi-Fi, Bluetooth, Audio en Trackpad, en het opnieuw laden van een daarvan lost het merendeel van de "het werkte vijf minuten geleden nog"-situaties op — een Bluetooth-headset die geen verbinding meer wil maken, een trackpad dat na een slaapstand dood is, geluid dat verdween toen je een monitor loskoppelde.

### Waarom spelen mijn externe speakers niet af?

Waarschijnlijk omdat ze niet als primaire uitvoer zijn ingesteld. Klik op het speakerpictogram aan de rechterkant van de balk, dan opent de volumepopup waar je het uitvoerapparaat kunt kiezen (en ook per app het volume kunt mixen).

### Mijn laptopspeakers klinken niet goed

Op sommige laptops past Omarchy automatisch een speakertuning toe die de frequentierespons van de ingebouwde speakers corrigeert. `omarchy audio tuning status` vertelt je of er een actief is op jouw machine, en `omarchy audio tuning off` schakelt hem uit als je de speakers liever rauw hoort.

### Waarom kan ik niet inloggen of sudo gebruiken met mijn wachtwoord?

Je hebt het waarschijnlijk tien keer verkeerd getypt en bent buitengesloten. De buitensluiting wordt na twee minuten vanzelf opgeheven. Als je niet kunt wachten en dit op het vergrendelscherm gebeurt, kun je op `CTRL + ALT + F2` drukken om een nieuwe TTY te starten waar je als root kunt inloggen, en vervolgens `faillock --reset --user [your-username]` uitvoeren. Dat reset de buitensluiting, en je kunt weer verder.

### Mijn wachtwoord wordt geaccepteerd, maar ik kom terug op het inlogscherm

Een kapot sessie-omgevingsbestand kan voorkomen dat het bureaublad start, zelfs als je wachtwoord correct is. Dit is vooral de moeite waard om te controleren na het bewerken van `~/.config/uwsm/env.d/`.

Druk op `Ctrl + Alt + F2`, log in met je normale gebruikersnaam en wachtwoord, en inspecteer het gebruikersjournal van de huidige opstart:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Zoek naar een fout die een van je omgevingsbestanden noemt, zoals `bad substitution`, net vóór een melding dat de env output mark niet is gevonden. Verplaats dat bestand uit `env.d` voordat je opnieuw probeert in te loggen. Als de fout bijvoorbeeld `99-custom` noemt:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM slaat een bestand met een syntaxfout over, maar een fatale fout die pas zichtbaar wordt terwijl het bestand draait, zoals `bad substitution`, kan nog steeds voorkomen dat het bureaublad start. Een rollback van een systeem snapshot repareert deze bestanden niet, omdat `/home` niet wordt teruggezet.

Zodra je kunt inloggen, herstel je de opgeslagen kopie voordat je hem terugplaatst. `sh -n` vangt syntaxfouten zonder het bestand uit te voeren, maar kan niet elke fout vangen die optreedt wanneer het wordt gesourcet. Houd een werkende terminal open terwijl je wijzigingen test.

### Waarom verschijnen mijn 1Password-autorisatieprompts voor 1Password SSH Agent / CLI niet?

Dit kan 2 redenen hebben:

Om de uitgebreide goedkeuringsprompt te laten verschijnen, moet Settings > Advanced > Use Hardware Acceleration zijn ingeschakeld. _Opmerking: Hiervoor is een herstart nodig om te gaan werken._

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

Of als je 1Password sinds het opstarten nog niet hebt gestart, verschijnt de prompt niet.
