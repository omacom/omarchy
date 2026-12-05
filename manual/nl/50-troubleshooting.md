# Problemen oplossen

Dit hoofdstuk is voor als er iets kapot is. Zoek hieronder je symptoom. Voor "hoe doe ik..."-vragen, zie [de FAQ](51-faq.md).

Als je probleem hier niet staat, voer `omarchy debug` uit in een terminal. Kies _Upload log_ en deel de link in #omarchy-help op [Discord](https://omarchy.org/discord). Als je offline bent, kies _Save in current directory_ en deel het logboek wanneer je weer online bent.

## Installeren en opstarten

### De USB-stick start niet op

Schakel **Secure Boot** uit in je UEFI-instellingen (het scherm voor firmware-instellingen, ook wel de BIOS genoemd) voordat je de stick opstart, maar laat **TPM 2.0** aanstaan. Het installatieprogramma kan niet starten met Secure Boot aan. Je [stelt Secure Boot weer in](49-security.md#secure-boot) zodra Omarchy is geïnstalleerd. Zie [Omarchy installeren](02-getting-started.md).

### Ik kan het schijfwachtwoord niet typen bij het opstarten

Je gebruikt waarschijnlijk een Bluetooth-toetsenbord. Het schijfwachtwoord kan daarmee bij het opstarten niet worden ingevoerd, net zoals je een Bluetooth-toetsenbord niet kunt gebruiken om de BIOS op een PC in te gaan. Gebruik een toetsenbord met een kabel of een 2.4GHz-dongle. Zie [Omarchy installeren](02-getting-started.md).

### Windows is verdwenen uit het opstartmenu

Voer `omarchy boot backend` uit om te zien welke bootloader je hebt. Houd bij `systemd-boot` `Space` ingedrukt terwijl de computer opstart om het menu te tonen, en als Windows niet wordt vermeld, kies dan Windows Boot Manager uit het eigen opstartmenu van je computer. Voer bij `limine` `limine-scan` uit om Windows toe te voegen. Zie [dual boot](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows vraagt om een BitLocker-herstelsleutel

Dat gebeurt wanneer Windows met BitLocker wordt gestart vanuit het opstartmenu van Omarchy. Start het in plaats daarvan vanuit het eigen opstartmenu van je computer. Zie [dual boot](04-dual-boot-install.md#turning-bitlocker-back-on).

### Secure Boot instellen mislukt of geeft een foutmelding

Zie de [tabel voor het oplossen van problemen met Secure Boot](49-security.md#troubleshooting).

## Updates

### Een update heeft mijn systeem kapotgemaakt

Draai terug naar de snapshot die vlak voor de update is gemaakt: zie [systeemsnapshots](48-system-snapshots.md). Als dat het niet oplost, voer `omarchy debug` uit, kies _Upload log_ en deel de link in #omarchy-help op [Discord](https://omarchy.org/discord). Als laatste redmiddel zet `omarchy reinstall` elk standaardpakket en elke standaardconfiguratie terug en overschrijft het je eigen configuratiewijzigingen. Zie [terugzetten naar de standaardinstellingen](44-dotfiles.md#resetting-to-the-defaults).

## Inloggen

### Mijn wachtwoord wordt geweigerd bij inloggen of sudo

Je hebt het waarschijnlijk tien keer verkeerd getypt en bent buitengesloten. De blokkering verdwijnt vanzelf na twee minuten.

Als je een ander beheerdersaccount hebt, druk op `Ctrl + Alt + F2` om daarmee in te loggen op een tekstconsole en voer `sudo faillock --reset --user <your-username>` uit. Wacht anders tot de blokkering is verdwenen voordat je het opnieuw probeert.

### Mijn wachtwoord wordt geaccepteerd, maar ik kom terug op het inlogscherm

Een kapot bestand met sessieomgevingsvariabelen kan voorkomen dat de desktop start, zelfs als je wachtwoord correct is. Dit is vooral de moeite waard om te controleren nadat je `~/.config/uwsm/env.d/` hebt bewerkt.

Druk op `Ctrl + Alt + F2`, log in met je normale gebruikersnaam en wachtwoord, en inspecteer het gebruikersjournaal van de huidige opstart:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Zoek naar een fout die een van je omgevingsbestanden noemt, zoals `bad substitution`, vlak voor een melding dat de env output mark niet is gevonden. Verplaats dat bestand uit `env.d` voordat je opnieuw probeert in te loggen. Als de fout bijvoorbeeld `99-custom` noemt:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, de sessiemanager die de desktop start, slaat een bestand met een syntaxisfout over, maar een fatale fout die pas zichtbaar wordt terwijl het bestand wordt uitgevoerd, zoals `bad substitution`, kan nog steeds voorkomen dat de desktop start. Terugdraaien naar een systeemsnapshot repareert deze bestanden niet, omdat `/home` niet wordt teruggedraaid.

Zodra je kunt inloggen, repareer je de bewaarde kopie voordat je deze terugplaatst. `sh -n` vangt syntaxisfouten op zonder het bestand uit te voeren, maar kan niet elke fout opvangen die optreedt wanneer het wordt gesourcet. Houd een werkende terminal open terwijl je wijzigingen test.

### De desktop start niet, of de machine heeft er te weinig geheugen voor

Tiny is Omarchy waarbij alles behalve de windowmanager is weggehaald. Je krijgt Hyprland met je sneltoetsen en echte vensters, een kleine statusbalk met de werkruimten, klok en accu, en een kleine launcher op `Super + Space` waarmee je apps opent en opnieuw opstart of afsluit. De bovenbalk, panelen, meldingen en animaties blijven uit.

Je wilt dit in twee gevallen: als manier om er weer in te komen wanneer de volledige desktop niet opkomt, of om een machine te draaien met heel weinig geheugen (een laptop met 2 GB, een Raspberry Pi) of een machine die al haar geheugen aan één taak moet geven, zoals een lokaal model.

Om er voor één keer opstarten in te komen, wanneer de desktop kapot is:

1. Open het opstartmenu terwijl de computer opstart. Houd op systemd-boot `Space` ingedrukt. Druk op Limine op een willekeurige toets zodra het verschijnt. (`omarchy boot backend` vertelde je welke je hebt, toen alles nog werkte; als je het niet weet, probeer beide.)
2. Kies op systemd-boot _Tiny Omarchy_. Druk op Limine op `e` bij het Omarchy-item en voeg `omarchy.tiny` toe aan het einde van de kernelopdrachtregel.
3. Log in, open een terminal en repareer wat kapot is. De volgende keer opstarten is weer de volledige desktop.

Om in Tiny te blijven totdat je anders zegt:

1. Open het System-menu (`Super + Escape`), houd `Ctrl` ingedrukt, en _Reboot_ verandert in _Reboot into Tiny_. Of voer `omarchy system tiny on` uit.
2. Om terug te komen, voer `omarchy system tiny off` uit, waarmee je opnieuw opstart naar de volledige desktop.

`omarchy system tiny status` vertelt je in welke je zit en welke de volgende keer opstarten zal zijn.

Een paar dingen werken anders in Tiny, omdat de onderdelen die ze normaal doen niet draaien:

- Vergrendelen met `Super + Ctrl + L`, het deksel sluiten of in slaapstand zetten meldt je af naar het inlogscherm. Er wordt niets vergrendeld wanneer de machine inactief blijft.
- Er zijn geen meldingen.
- Wi-Fi en Bluetooth worden ingesteld vanuit de terminal: `nmtui` voor Wi-Fi, en `omarchy bluetooth start` om Bluetooth aan te zetten voordat je `omarchy bluetooth` gebruikt.
- Alles wat een wachtwoordprompt zou tonen, heeft in plaats daarvan `sudo` in een terminal nodig.
- Thema's worden gewijzigd met `omarchy theme set`.

## Toetsenbord en scherm

### Al mijn Super-sneltoetsen werken niet meer

Op sommige ASUS ROG- en TUF-laptops is `Fn + Super` een makkelijk te missen toetsencombinatie die een Windows-toetsvergrendeling in de firmware in- en uitschakelt (bedoeld voor gamen, zodat je niet per ongeluk een game verlaat). Niets op het scherm vertelt je dat dit is gebeurd. Zolang de vergrendeling aanstaat, geeft Super helemaal niets door, dus elke Omarchy-sneltoets die Super gebruikt, stopt gewoon, en het lijkt alsof Hyprland kapot is.

Druk één keer op `Fn + Super` voordat je in `~/.config/hypr/` gaat graven, en als dat Super niet terugbrengt, druk er nog een keer op zodat je de vergrendeling niet aan laat staan. Dit is geen Fn-lock, die alleen verandert wat de rij met F-toetsen doet.

### Sommige apps zijn enorm op mijn scherm

GTK- en X11-apps worden in eerste instantie getekend voor een 2x-scherm. Als je op een 1x-scherm zit, kies er 1x voor in het schermpaneel (`Super + Ctrl + D`), en start daarna elke app die te groot is opnieuw op. Zie [monitors](34-monitors.md#when-some-apps-come-out-oversized).

Voor Spotify kun je `Ctrl + Minus` gebruiken om de UI te verkleinen (en `Ctrl + Plus` om deze groter te maken).

## Hardware

### Werkt al mijn hardware?

Voer `omarchy rollcall` uit in een terminal. Het controleert de dingen die vaak ontbreken op nieuwe of ongebruikelijke hardware, en zegt bij elk onderdeel pass, fail of skip, met de reden:

| Controle | Slaagt als |
| --- | --- |
| `wifi` | De Wi-Fi-adapter heeft een stuurprogramma en NetworkManager kan deze gebruiken |
| `bluetooth` | De Bluetooth-controller heeft een stuurprogramma en is ingeschakeld |
| `audio-output` | Luidsprekers of een koptelefoon bereiken het geluidssysteem |
| `audio-input` | De ingebouwde microfoon doet dat ook (laptops) |
| `panel` | Het ingebouwde scherm is aangesloten (laptops) |
| `backlight` | De helderheid van het ingebouwde scherm kan worden ingesteld (laptops) |
| `touchpad` | Het ingebouwde touchpad wordt gedetecteerd (laptops) |
| `graphics` | De desktop wordt getekend door de GPU, niet door de CPU |
| `battery` | Acculading en -gezondheid kunnen worden gelezen |
| `services` | Er is geen systeemservice mislukt |

Hardware die je machine niet heeft, wordt overgeslagen, en dat geldt ook voor een radio die je zelf hebt uitgeschakeld. Hardware die er wel is maar geen werkend stuurprogramma heeft, is een mislukking.

Noem de controles om er maar een paar uit te voeren, zoals `omarchy rollcall wifi bluetooth`. Het verandert niets en heeft geen wachtwoord nodig.

Het rapport laat alles wat persoonlijk is weg, zoals netwerknamen, serienummers en je gebruikersnaam, zodat je het rechtstreeks in een [GitHub issue](https://github.com/omacom/omarchy/issues) of #omarchy-help op Discord kunt plakken.

### Wi-Fi, Bluetooth, audio of het trackpad is net gestopt met werken

Probeer voordat je opnieuw opstart het onderdeel dat problemen geeft op zichzelf opnieuw te starten. _Update > Hardware_ in het Omarchy-menu (`Super + Space`) heeft Wi-Fi, Bluetooth, Audio en Trackpad, en het opnieuw laden van een daarvan lost het merendeel van de "het werkte vijf minuten geleden nog"-situaties op: een Bluetooth-headset die geen verbinding meer wil maken, een trackpad dat dood ging na een slaapstand, geluid dat verdween toen je een monitor loskoppelde.

### Mijn externe luidsprekers spelen niets af

Waarschijnlijk omdat ze niet als primaire uitvoer zijn ingesteld. Klik op het luidsprekerpictogram aan de rechterkant van de bovenbalk, en daarmee open je het volumepaneel waar je het uitvoerapparaat kunt kiezen (en ook het volume per app kunt mixen).

### Mijn laptopluidsprekers klinken niet goed

Op sommige laptops past Omarchy automatisch een luidsprekerafstelling toe die de frequentierespons van de ingebouwde luidsprekers corrigeert. `omarchy audio tuning status` vertelt je of er een actief is op je machine, en `omarchy audio tuning off` schakelt deze uit als je de luidsprekers liever rauw hoort.

### Slaapstand of winterslaap werkt niet betrouwbaar

Niet alle hardware slaapt goed. Je kunt de slaapstand verbergen met `omarchy toggle suspend` en winterslaap verwijderen met `omarchy hibernation remove`. Zie [voeding, slaap en winterslaap](37-system-sleep.md).

### De camera op mijn Intel Mac verschijnt niet

De firmware ervan wordt gedownload zodra de Mac online is geweest. Zie [de FaceTime HD-camera](05-mac-support.md#the-facetime-hd-camera).

## Apps

### De autorisatieprompts van 1Password voor de SSH-agent of CLI verschijnen niet

Er zijn twee mogelijke redenen:

1. Hardwareversnelling staat uit. Om de uitgebreide goedkeuringsprompt te laten verschijnen, moet _Settings > Advanced > Use Hardware Acceleration_ in 1Password zijn ingeschakeld. Dit vereist een herstart om te beginnen werken.
2. Je hebt 1Password sinds het opstarten niet gestart. Start het, en de prompts verschijnen.

![De geavanceerde instellingen van 1Password met Use Hardware Acceleration aangevinkt](images/troubleshooting-1password.webp)
