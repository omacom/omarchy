# Probleemoplossing

Dit hoofdstuk is voor als er iets kapot is. Zoek hieronder naar je symptoom. Voor vragen in de trant van "hoe doe ik..." zie je [de FAQ](51-faq.md).

Als je probleem hier niet staat, voer je `omarchy debug` uit in een terminal. Kies _Upload log_ en deel de link in #omarchy-help op [Discord](https://omarchy.org/discord). Als je offline bent, kies je _Save in current directory_ en deel je het logbestand zodra je weer online bent.

## Installeren en opstarten

### De USB-stick wil niet opstarten

Zet **Secure Boot** uit in je UEFI-instellingen (het scherm met de firmware-instellingen, ook wel het BIOS genoemd) voordat je vanaf de stick opstart, maar laat **TPM 2.0** aanstaan. De installer kan niet starten met Secure Boot aan. Je [stelt Secure Boot weer in](49-security.md#secure-boot) zodra Omarchy is geïnstalleerd. Zie [Omarchy installeren](02-getting-started.md).

### Ik kan het schijfwachtwoord niet typen bij het opstarten

Je gebruikt waarschijnlijk een Bluetooth-toetsenbord. Het schijfwachtwoord kan daar bij het opstarten niet mee worden ingevoerd, net zoals je geen Bluetooth-toetsenbord kunt gebruiken om het BIOS op een pc te openen. Gebruik een toetsenbord met een kabel of een 2.4GHz-dongle. Zie [Omarchy installeren](02-getting-started.md).

### Windows is verdwenen uit het opstartmenu

Voer `omarchy boot backend` uit om te zien welke bootloader je hebt. Bij `systemd-boot` houd je `Space` ingedrukt terwijl de computer opstart om het menu te tonen, en als Windows niet in de lijst staat, kies je in plaats daarvan Windows Boot Manager in het eigen opstartmenu van je computer. Bij `limine` voer je `limine-scan` uit om Windows toe te voegen. Zie [dual boot](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows vraagt om een BitLocker-herstelsleutel

Dat gebeurt wanneer Windows met BitLocker wordt gestart vanuit het opstartmenu van Omarchy. Start Windows in plaats daarvan vanuit het eigen opstartmenu van je computer. Zie [dual boot](04-dual-boot-install.md#turning-bitlocker-back-on).

### Het instellen van Secure Boot mislukt of geeft een fout

Zie de [tabel voor het oplossen van problemen met Secure Boot](49-security.md#troubleshooting).

## Updates

### Een update heeft mijn systeem kapotgemaakt

Ga terug naar de snapshot die vlak voor de update is gemaakt: zie [systeemsnapshots](48-system-snapshots.md). Als dat het niet oplost, voer je `omarchy debug` uit, kies je _Upload log_ en deel je de link in #omarchy-help op [Discord](https://omarchy.org/discord). Als laatste redmiddel zet `omarchy reinstall` elk standaardpakket en elke standaardconfiguratie terug en overschrijft het je eigen configuratiewijzigingen. Zie [terugzetten naar de standaardinstellingen](44-dotfiles.md#resetting-to-the-defaults).

## Inloggen

### Mijn wachtwoord wordt geweigerd bij het inloggen of bij sudo

Je hebt het waarschijnlijk tien keer verkeerd getypt en bent buitengesloten. De blokkering verdwijnt vanzelf na twee minuten.

Als je een ander beheerdersaccount hebt, druk je op `Ctrl + Alt + F2` om daarmee bij een tekstconsole in te loggen en voer je `sudo faillock --reset --user <your-username>` uit. Wacht anders tot de blokkering is opgeheven voordat je het opnieuw probeert.

### Mijn wachtwoord wordt geaccepteerd, maar ik kom terug bij het inlogscherm

Een kapot omgevingbestand voor de sessie kan voorkomen dat het bureaublad start, zelfs als je wachtwoord klopt. Dit is vooral de moeite van het controleren waard nadat je `~/.config/uwsm/env.d/` hebt bewerkt.

Druk op `Ctrl + Alt + F2`, log in met je normale gebruikersnaam en wachtwoord en bekijk het gebruikersjournaal van de huidige opstart:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Zoek naar een fout die een van je omgevingbestanden noemt en verplaats dat bestand uit `env.d` voordat je opnieuw probeert in te loggen. Als de fout bijvoorbeeld `99-custom` noemt:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Een fatale fout terwijl een override wordt uitgevoerd, kan voorkomen dat het bureaublad start. Bij het terugzetten van een systeemsnapshot blijven deze bestanden in `/home` zoals ze zijn.

Zodra je kunt inloggen, herstel je het opgeslagen exemplaar voordat je het terugplaatst. `bash -n` vangt syntaxfouten zonder het bestand uit te voeren. Houd een werkende terminal open terwijl je wijzigingen test.

### Het bureaublad wil niet starten of de machine heeft er te weinig geheugen voor

Tiny is Omarchy met alles behalve de windowmanager weggehaald. Je krijgt Hyprland met je sneltoetsen en echte vensters, een kleine statusbalk met de werkbladen, klok en batterij, en een kleine launcher op `Super + Space` die apps opent en opnieuw opstart of afsluit. De bovenbalk, panelen, meldingen en animaties blijven uit.

Je wilt het in twee gevallen: als manier om weer binnen te komen wanneer het volledige bureaublad niet opkomt, of om een machine te draaien met heel weinig geheugen (een laptop met 2 GB, een Raspberry Pi) of een machine die al haar geheugen aan één taak moet geven, zoals een lokaal model.

Om er voor één opstart in te komen, wanneer het bureaublad kapot is:

1. Roep het opstartmenu op terwijl de computer start. Bij systemd-boot houd je `Space` ingedrukt. Bij Limine druk je op een willekeurige toets zodra het verschijnt. (`omarchy boot backend` vertelde je welke je hebt, toen alles nog werkte; als je het niet weet, probeer je beide.)
2. Bij systemd-boot kies je _Tiny Omarchy_. Bij Limine druk je op `e` bij het Omarchy-item en voeg je `omarchy.tiny` toe aan het einde van de kernelopdrachtregel.
3. Log in, open een terminal en repareer wat er kapot is. Bij de volgende opstart heb je weer het volledige bureaublad.

Om in Tiny te blijven tot je anders aangeeft:

1. Open het System-menu (`Super + Escape`), houd `Ctrl` ingedrukt, en _Reboot_ verandert in _Reboot into Tiny_. Of voer `omarchy system tiny on` uit.
2. Om terug te komen voer je `omarchy system tiny off` uit, waarmee je opnieuw opstart naar het volledige bureaublad.

`omarchy system tiny status` vertelt je in welke je zit en welke de volgende opstart zal zijn.

Een paar dingen werken anders in Tiny, omdat de onderdelen die ze normaal doen niet draaien:

- Vergrendelen met `Super + Ctrl + L`, het deksel sluiten of in slaapstand zetten logt je uit naar het inlogscherm. Er wordt niets vergrendeld wanneer de machine inactief is, maar op een laptop gaat het scherm na tien minuten zonder typen of de aanwijzer te bewegen uit (alleen scrollen, klikken of aanraken telt niet), en elke toets zet het weer aan. Video's en games houden het aan.
- Er zijn geen meldingen.
- Wi-Fi en Bluetooth stel je in vanuit de terminal: `nmtui` voor Wi-Fi, en `omarchy bluetooth start` om Bluetooth aan te zetten voordat je `omarchy bluetooth` gebruikt.
- Alles wat normaal een wachtwoordprompt zou tonen, heeft in plaats daarvan `sudo` in een terminal nodig.
- Thema's wijzig je met `omarchy theme set`.

## Toetsenbord en beeldscherm

### Al mijn Super-sneltoetsen zijn gestopt met werken

Op sommige ASUS ROG- en TUF-laptops is `Fn + Super` een makkelijk te missen akkoord dat een Windows-toetsvergrendeling in de firmware omschakelt (bedoeld voor gaming, zodat je niet per ongeluk een game verlaat). Niets op het scherm vertelt je dat het is gebeurd. Terwijl de vergrendeling aanstaat, geeft Super helemaal niets door, dus stopt elke Omarchy-sneltoets die Super gebruikt gewoon, en lijkt het alsof Hyprland kapot is.

Druk één keer op `Fn + Super` voordat je in `~/.config/hypr/` gaat graven, en als dat Super niet terugbrengt, druk je er nog een keer op zodat je de vergrendeling niet aan laat staan. Dit is geen Fn-lock, die alleen verandert wat de rij met F-toetsen doet.

### Sommige apps zijn te groot of te klein op mijn beeldscherm

GTK- en X11-apps delen één schaal over alle beeldschermen. Met meerdere aangesloten schermen kunnen apps er klein uitzien op het scherm met de hogere dichtheid. Als apps te groot zijn, controleer je op een `GDK_SCALE`-overschrijving in `~/.config/hypr/monitors.lua`. Kies een schaal voor je beeldscherm in het beeldschermpaneel (`Super + Ctrl + D`) en herstart de getroffen apps. Zie [beeldschermen](34-monitors.md#when-some-apps-come-out-oversized).

Voor Spotify kun je `Ctrl + Minus` gebruiken om de UI te verkleinen (en `Ctrl + Plus` om hem groter te maken).

## Hardware

### Werkt al mijn hardware?

Voer `omarchy rollcall` uit in een terminal. Het controleert de dingen die op nieuwe of ongebruikelijke hardware vaak ontbreken en zegt voor elk onderdeel pass, fail of skip, met de reden:

| Controle | Geslaagd wanneer |
| --- | --- |
| `wifi` | De Wi-Fi-adapter heeft een driver en NetworkManager kan hem gebruiken |
| `bluetooth` | De Bluetooth-controller heeft een driver en is ingeschakeld |
| `audio-output` | Speakers of een hoofdtelefoon bereiken het geluidssysteem |
| `audio-input` | De ingebouwde microfoon doet dat ook (laptops) |
| `panel` | Het ingebouwde scherm is aangesloten (laptops) |
| `backlight` | De helderheid van het ingebouwde scherm kan worden ingesteld (laptops) |
| `touchpad` | Het ingebouwde touchpad wordt gedetecteerd (laptops) |
| `graphics` | Het bureaublad wordt getekend door de GPU, niet door de CPU |
| `battery` | De batterijlading en -gezondheid kunnen worden uitgelezen |
| `services` | Er is geen systeemservice mislukt |

Hardware die je machine niet heeft, wordt overgeslagen, en dat geldt ook voor een radio die je zelf hebt uitgezet. Hardware die er wel is maar geen werkende driver heeft, is een mislukking.

Noem de controles om er maar een paar uit te voeren, zoals `omarchy rollcall wifi bluetooth`. Het verandert niets en heeft geen wachtwoord nodig.

Het rapport laat alles persoonlijks weg, zoals netwerknamen, serienummers en je gebruikersnaam, zodat je het rechtstreeks in een [GitHub issue](https://github.com/omacom/omarchy/issues) of #omarchy-help op Discord kunt plakken.

### Wi-Fi, Bluetooth, audio of het trackpad is net gestopt met werken

Voordat je opnieuw opstart, probeer je het onderdeel dat het probleem geeft op zichzelf opnieuw te starten. _Update > Hardware_ in het Omarchy-menu (`Super + Space`) heeft Wi-Fi, Bluetooth, Audio en Trackpad, en het opnieuw laden van een daarvan ruimt de meeste "het werkte vijf minuten geleden nog"-situaties op: een Bluetooth-headset die niet opnieuw wil verbinden, een trackpad dat na een slaapstand dood is, geluid dat verdween toen je een monitor loskoppelde.

### Mijn externe speakers geven geen geluid

Waarschijnlijk omdat ze niet als primaire uitvoer zijn ingesteld. Klik op het speakerpictogram aan de rechterkant van de bovenbalk; daarmee open je het volumepaneel waarin je het uitvoerapparaat kunt kiezen (en ook het volume per app kunt mixen).

### Mijn laptopspeakers klinken niet goed

Op sommige laptops past Omarchy automatisch een speakerafstemming toe die de frequentierespons van de ingebouwde speakers corrigeert. `omarchy audio tuning status` vertelt je of er een actief is op je machine, en `omarchy audio tuning off` zet hem uit als je de speakers liever rauw hoort.

### Slaapstand of sluimerstand werkt niet betrouwbaar

Niet alle hardware slaapt goed. Je kunt de slaapstand verbergen met `omarchy toggle suspend` en sluimerstand verwijderen met `omarchy hibernation remove`. Zie [energiebeheer, slaapstand en sluimerstand](37-system-sleep.md).

### De camera op mijn Intel Mac verschijnt niet

De firmware ervan wordt gedownload zodra de Mac online is geweest. Zie [de FaceTime HD-camera](05-mac-support.md#the-facetime-hd-camera).

## Apps

### De autorisatieprompts van 1Password voor de SSH-agent of CLI verschijnen niet

Er zijn twee mogelijke redenen:

1. Hardwareversnelling staat uit. Om de uitgebreide goedkeuringsprompt te laten verschijnen, moet _Settings > Advanced > Use Hardware Acceleration_ in 1Password aangezet zijn. Hiervoor is een herstart nodig voordat het begint te werken.
2. Je hebt 1Password sinds het opstarten nog niet gestart. Start het, en de prompts verschijnen.

![De geavanceerde instellingen van 1Password met Use Hardware Acceleration aangevinkt](images/troubleshooting-1password.webp)
