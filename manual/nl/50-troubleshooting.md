# Probleemoplossing

Dit hoofdstuk is voor als er iets kapot is. Zoek hieronder je symptoom. Zie voor "hoe doe ik ..."-vragen [de FAQ](51-faq.md).

Als je probleem hier niet staat, voer dan `omarchy debug` uit in een terminal. Kies _Upload log_ en deel de link in #omarchy-help op [Discord](https://omarchy.org/discord). Als je offline bent, kies dan _Save in current directory_ en deel het log zodra je weer online bent.

## Installeren en opstarten

### De USB-stick start niet op

Schakel **Secure Boot** uit in je UEFI-instellingen (het firmware-instelvenster, ook wel het BIOS genoemd) voordat je de stick opstart, maar laat **TPM 2.0** aan staan. Het installatieprogramma kan niet starten als Secure Boot aan staat. Je [stelt Secure Boot opnieuw in](49-security.md#secure-boot) zodra Omarchy is geïnstalleerd. Zie [Omarchy installeren](02-getting-started.md).

### Ik kan het schijfwachtwoord niet typen bij het opstarten

Je gebruikt waarschijnlijk een Bluetooth-toetsenbord. Het schijfwachtwoord kan daar bij het opstarten niet mee worden ingevoerd, net zoals je geen Bluetooth-toetsenbord kunt gebruiken om het BIOS op een PC te openen. Gebruik een toetsenbord met een kabel of een 2.4GHz-dongle. Zie [Omarchy installeren](02-getting-started.md).

### Windows is verdwenen uit het opstartmenu

Voer `omarchy boot backend` uit om te zien welke bootloader je hebt. Houd bij `systemd-boot` `Space` ingedrukt terwijl de computer opstart om het menu te tonen, en als Windows daar niet bij staat, kies dan in plaats daarvan Windows Boot Manager uit het eigen opstartmenu van je computer. Voer bij `limine` `limine-scan` uit om Windows toe te voegen. Zie [dual boot](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows vraagt om een BitLocker-herstelsleutel

Dat gebeurt wanneer Windows met BitLocker wordt gestart vanuit het opstartmenu van Omarchy. Start het in plaats daarvan vanuit het eigen opstartmenu van je computer. Zie [dual boot](04-dual-boot-install.md#turning-bitlocker-back-on).

### Het instellen van Secure Boot mislukt of geeft een fout

Zie de [tabel voor het oplossen van Secure Boot-problemen](49-security.md#troubleshooting).

## Updates

### Een update heeft mijn systeem kapotgemaakt

Zet het systeem terug naar de snapshot die vlak voor de update is gemaakt: zie [systeemsnapshots](48-system-snapshots.md). Als dat het niet oplost, voer dan `omarchy debug` uit, kies _Upload log_ en deel de link in #omarchy-help op [Discord](https://omarchy.org/discord). Als laatste redmiddel zet `omarchy reinstall` elk standaardpakket en elke standaardconfiguratie terug, en overschrijft het je eigen configuratiewijzigingen. Zie [terugzetten naar de standaardinstellingen](44-dotfiles.md#resetting-to-the-defaults).

## Inloggen

### Mijn wachtwoord wordt geweigerd bij het inloggen of bij sudo

Je hebt het waarschijnlijk tien keer verkeerd getypt en bent buitengesloten. De blokkering verdwijnt vanzelf na twee minuten.

Als je een ander beheerdersaccount hebt, druk dan op `Ctrl + Alt + F2` om daarmee in te loggen op een tekstconsole en voer `sudo faillock --reset --user <your-username>` uit. Wacht anders tot de blokkering is verdwenen voordat je het opnieuw probeert.

### Mijn wachtwoord wordt geaccepteerd, maar ik kom terug op het inlogscherm

Een kapot omgevingsbestand voor de sessie kan voorkomen dat het bureaublad start, zelfs als je wachtwoord klopt. Dit is vooral de moeite van het controleren waard nadat je `~/.config/uwsm/env.d/` hebt bewerkt.

Druk op `Ctrl + Alt + F2`, log in met je normale gebruikersnaam en wachtwoord en bekijk het gebruikerslogboek van de huidige opstart:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Zoek naar een fout die een van je omgevingsbestanden noemt en verplaats dat bestand uit `env.d` voordat je opnieuw probeert in te loggen. Als de fout bijvoorbeeld `99-custom` noemt:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Een fatale fout terwijl een override wordt uitgevoerd, kan voorkomen dat het bureaublad start. Bij het terugzetten van een systeemsnapshot blijven deze bestanden in `/home` zoals ze zijn.

Zodra je kunt inloggen, herstel je de bewaarde kopie voordat je die terugplaatst. `bash -n` vangt syntaxisfouten op zonder het bestand uit te voeren. Houd een werkende terminal open terwijl je wijzigingen test.

### Het bureaublad start niet, of de machine heeft er te weinig geheugen voor

Tiny is Omarchy waar alles behalve de windowmanager is weggehaald. Je krijgt Hyprland met je sneltoetsen en echte vensters, een kleine statusbalk met de workspaces, de klok en de batterij, en een kleine launcher met `Super + Space` die apps opent en herstart of afsluit. De bovenbalk, panelen, meldingen en animaties blijven uit.

Je wilt het in twee gevallen: als weg terug naar binnen wanneer het volledige bureaublad niet opkomt, of om een machine met heel weinig geheugen te draaien (een laptop met 2 GB, een Raspberry Pi) of een machine die al haar geheugen aan één taak moet geven, zoals een lokaal model.

Om er voor één opstart in te komen, wanneer het bureaublad kapot is:

1. Open het opstartmenu terwijl de computer opstart. Houd bij systemd-boot `Space` ingedrukt. Druk bij Limine op een willekeurige toets zodra het verschijnt. (`omarchy boot backend` vertelde je welke je hebt, toen alles nog werkte; als je het niet weet, probeer dan beide.)
2. Kies bij systemd-boot _Tiny Omarchy_. Druk bij Limine op `e` bij de Omarchy-invoer en voeg `omarchy.tiny` toe aan het einde van de kernelopdrachtregel.
3. Log in, open een terminal en herstel wat kapot is. Bij de volgende opstart is het weer het volledige bureaublad.

Om in Tiny te blijven tot je anders zegt:

1. Open het System-menu (`Super + Escape`), houd `Ctrl` ingedrukt, en _Reboot_ verandert in _Reboot into Tiny_. Of voer `omarchy system tiny on` uit.
2. Voer om terug te komen `omarchy system tiny off` uit, wat herstart naar het volledige bureaublad.

`omarchy system tiny status` vertelt je in welke je zit en welke het bij de volgende opstart wordt.

Een paar dingen werken anders in Tiny, omdat de onderdelen die ze normaal doen niet draaien:

- Vergrendelen met `Super + Ctrl + L`, het deksel sluiten of onderbreken meldt je af naar het inlogscherm. Er wordt niets vergrendeld wanneer de machine inactief is, maar op een laptop gaat het scherm na tien minuten zonder typen of de aanwijzer te bewegen uit (alleen scrollen, klikken of aanraken telt niet), en elke toets zet het weer aan. Video's en games houden het aan.
- Er zijn geen meldingen.
- Wi-Fi en Bluetooth worden ingesteld vanuit de terminal: `nmtui` voor Wi-Fi, en `omarchy bluetooth start` om Bluetooth aan te zetten voordat je `omarchy bluetooth` gebruikt.
- Alles wat een wachtwoordprompt zou openen, heeft in plaats daarvan `sudo` in een terminal nodig.
- Thema's worden gewijzigd met `omarchy theme set`.

## Toetsenbord en beeldscherm

### Al mijn Super-sneltoetsen werken niet meer

Op sommige ASUS ROG- en TUF-laptops is `Fn + Super` een makkelijk te missen akkoord dat een Windows-toetsvergrendeling in de firmware omschakelt (bedoeld voor gamen, zodat je niet per ongeluk een game verlaat). Niets op het scherm vertelt je dat het is gebeurd. Terwijl de vergrendeling aan staat, stuurt Super helemaal niets, dus stopt elke Omarchy-sneltoets die Super gebruikt gewoon, en het lijkt alsof Hyprland kapot is.

Druk één keer op `Fn + Super` voordat je in `~/.config/hypr/` gaat graven, en als dat Super niet terugbrengt, druk er dan nog een keer op zodat je de vergrendeling niet aan laat staan. Dit is geen Fn-lock, wat alleen verandert wat de rij met F-toetsen doet.

### Sommige apps zijn enorm op mijn beeldscherm

GTK- en X11-apps worden in eerste instantie getekend voor een 2x-beeldscherm. Als je op een 1x-beeldscherm zit, kies daarvoor dan 1x in het beeldschermpaneel (`Super + Ctrl + D`) en herstart daarna elke app die te groot is. Zie [beeldschermen](34-monitors.md#when-some-apps-come-out-oversized).

Voor Spotify kun je `Ctrl + Minus` gebruiken om de UI kleiner te maken (en `Ctrl + Plus` om die groter te maken).

## Hardware

### Werkt al mijn hardware?

Voer `omarchy rollcall` uit in een terminal. Het controleert de dingen die op nieuwe of ongebruikelijke hardware vaak ontbreken, en zegt voor elk onderdeel geslaagd, mislukt of overgeslagen, met de reden:

| Controle | Slaagt als |
| --- | --- |
| `wifi` | De Wi-Fi-adapter een driver heeft en NetworkManager die kan gebruiken |
| `bluetooth` | De Bluetooth-controller een driver heeft en is ingeschakeld |
| `audio-output` | Luidsprekers of een koptelefoon het geluidssysteem bereiken |
| `audio-input` | De ingebouwde microfoon dat ook doet (laptops) |
| `panel` | Het ingebouwde scherm is aangesloten (laptops) |
| `backlight` | De helderheid van het ingebouwde scherm kan worden ingesteld (laptops) |
| `touchpad` | Het ingebouwde touchpad wordt gedetecteerd (laptops) |
| `graphics` | Het bureaublad door de GPU wordt getekend, niet door de CPU |
| `battery` | De lading en toestand van de batterij kunnen worden gelezen |
| `services` | Geen enkele systeemservice is mislukt |

Hardware die je machine niet heeft, wordt overgeslagen, en dat geldt ook voor een radio die je zelf hebt uitgezet. Hardware die er is zonder een werkende driver is een mislukking.

Noem de controles om er maar een paar uit te voeren, zoals `omarchy rollcall wifi bluetooth`. Het verandert niets en heeft geen wachtwoord nodig.

Het rapport laat alles wat persoonlijk is weg, zoals netwerknamen, serienummers en je gebruikersnaam, zodat je het rechtstreeks in een [GitHub issue](https://github.com/omacom/omarchy/issues) of in #omarchy-help op Discord kunt plakken.

### Wi-Fi, Bluetooth, audio of het trackpad is net gestopt met werken

Probeer voordat je herstart het onderdeel dat dwarszit op zichzelf te herstarten. _Update > Hardware_ in het Omarchy-menu (`Super + Space`) heeft Wi-Fi, Bluetooth, Audio en Trackpad, en het opnieuw laden van een daarvan ruimt de meeste "het werkte vijf minuten geleden"-situaties op: een Bluetooth-headset die niet opnieuw wil verbinden, een trackpad dat na een onderbreking dood ging, geluid dat verdween toen je een monitor loskoppelde.

### Mijn externe luidsprekers geven geen geluid

Waarschijnlijk omdat ze niet als primaire uitvoer zijn ingesteld. Klik op het luidsprekerpictogram aan de rechterkant van de bovenbalk, en het opent het volumepaneel waar je het uitvoerapparaat kunt kiezen (en ook volumes per app kunt mixen).

### De luidsprekers van mijn laptop klinken niet goed

Op sommige laptops past Omarchy automatisch een luidsprekerafstemming toe die de frequentierespons van de ingebouwde luidsprekers corrigeert. `omarchy audio tuning status` vertelt je of er een actief is op je machine, en `omarchy audio tuning off` zet die uit als je de luidsprekers liever rauw hoort.

### Onderbreken of sluimerstand werkt niet betrouwbaar

Niet alle hardware slaapt goed. Je kunt onderbreken verbergen met `omarchy toggle suspend` en sluimerstand verwijderen met `omarchy hibernation remove`. Zie [energie, slaap en sluimerstand](37-system-sleep.md).

### De camera op mijn Intel Mac verschijnt niet

De firmware daarvan wordt gedownload zodra de Mac online is geweest. Zie [de FaceTime HD-camera](05-mac-support.md#the-facetime-hd-camera).

## Apps

### De autorisatieprompts van 1Password voor de SSH-agent of CLI verschijnen niet

Er zijn twee mogelijke redenen:

1. Hardwareversnelling staat uit. Om de uitgebreide goedkeuringsprompt te laten verschijnen, moet _Settings > Advanced > Use Hardware Acceleration_ in 1Password zijn ingeschakeld. Dit vereist een herstart om te gaan werken.
2. Je hebt 1Password sinds het opstarten nog niet gestart. Start het, en de prompts verschijnen.

![Geavanceerde instellingen van 1Password met Use Hardware Acceleration aangevinkt](images/troubleshooting-1password.webp)
