# Probleemoplossing

Dit hoofdstuk is voor wanneer er iets stuk is. Zoek hieronder je symptoom op. Zie [de FAQ](51-faq.md) voor "hoe doe ik..."-vragen.

Als je probleem hier niet staat, voer `omarchy debug` uit in een terminal. Kies _Upload log_ en deel de link in #omarchy-help op [Discord](https://omarchy.org/discord). Als je offline bent, kies _Save in current directory_ en deel de log wanneer je weer online bent.

## Installeren en opstarten

### De USB-stick start niet op

Zet **Secure Boot** uit in je UEFI-instellingen (het firmware-instelscherm, ook wel het BIOS genoemd) voordat je de stick opstart, maar laat **TPM 2.0** aan staan. Het installatieprogramma kan niet starten als Secure Boot aan staat. Je [stelt Secure Boot opnieuw in](49-security.md#secure-boot) zodra Omarchy is geïnstalleerd. Zie [Omarchy installeren](02-getting-started.md).

### Ik kan het schijfwachtwoord niet typen bij het opstarten

Je gebruikt waarschijnlijk een Bluetooth-toetsenbord. Het schijfwachtwoord kan daar bij het opstarten niet mee worden ingevoerd, net zoals je geen Bluetooth-toetsenbord kunt gebruiken om het BIOS op een PC te openen. Gebruik een toetsenbord met een kabel of een 2.4GHz-dongle. Zie [Omarchy installeren](02-getting-started.md).

### Windows is verdwenen uit het opstartmenu

Voer `omarchy boot backend` uit om te zien welke bootloader je hebt. Bij `systemd-boot` houd je `Space` ingedrukt terwijl de computer start om het menu te tonen, en als Windows niet in de lijst staat, kies je in plaats daarvan Windows Boot Manager uit het eigen opstartmenu van je computer. Bij `limine` voer je `limine-scan` uit om Windows toe te voegen. Zie [dual boot](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows vraagt om een BitLocker-herstelsleutel

Dat gebeurt wanneer Windows met BitLocker wordt gestart vanuit het opstartmenu van Omarchy. Start het in plaats daarvan vanuit het eigen opstartmenu van je computer. Zie [dual boot](04-dual-boot-install.md#turning-bitlocker-back-on).

### Secure Boot instellen mislukt of geeft een foutmelding

Zie de [tabel voor probleemoplossing bij Secure Boot](49-security.md#troubleshooting).

## Updates

### Een update heeft mijn systeem stukgemaakt

Rol terug naar de snapshot die vlak voor de update is gemaakt: zie [systeemsnapshots](48-system-snapshots.md). Als dat het niet oplost, voer `omarchy debug` uit, kies _Upload log_ en deel de link in #omarchy-help op [Discord](https://omarchy.org/discord). Als laatste redmiddel zet `omarchy reinstall` elk standaardpakket en elke standaardconfiguratie terug en overschrijft het je eigen configuratiewijzigingen. Zie [terugzetten naar de standaardinstellingen](44-dotfiles.md#resetting-to-the-defaults).

## Inloggen

### Mijn wachtwoord wordt geweigerd bij inloggen of sudo

Je hebt het waarschijnlijk tien keer verkeerd getypt en bent buitengesloten. De blokkering verdwijnt vanzelf na twee minuten.

Als je een ander beheerdersaccount hebt, druk op `Ctrl + Alt + F2` om daarmee in te loggen bij een tekstconsole en voer `sudo faillock --reset --user <your-username>` uit. Wacht anders tot de blokkering is verdwenen voordat je het opnieuw probeert.

### Mijn wachtwoord wordt geaccepteerd, maar ik kom terug bij het inlogscherm

Een stuk sessie-omgevingsbestand kan voorkomen dat het bureaublad start, zelfs als je wachtwoord klopt. Dit is vooral de moeite van het controleren waard nadat je `~/.config/uwsm/env.d/` hebt bewerkt.

Druk op `Ctrl + Alt + F2`, log in met je normale gebruikersnaam en wachtwoord en bekijk het gebruikersjournaal van de huidige opstart:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Zoek naar een fout die een van je omgevingsbestanden noemt, zoals `bad substitution`, vlak voor een melding dat de markering voor de env-uitvoer niet is gevonden. Verplaats dat bestand uit `env.d` voordat je opnieuw probeert in te loggen. Als de fout bijvoorbeeld `99-custom` noemt:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, de sessiemanager die het bureaublad start, slaat een bestand met een syntaxisfout over, maar een fatale fout die pas zichtbaar wordt terwijl het bestand wordt uitgevoerd, zoals `bad substitution`, kan nog steeds voorkomen dat het bureaublad start. Terugrollen naar een systeemsnapshot repareert deze bestanden niet, omdat `/home` niet wordt teruggerold.

Zodra je kunt inloggen, repareer je de opgeslagen kopie voordat je die terugplaatst. `sh -n` vangt syntaxisfouten zonder het bestand uit te voeren, maar kan niet elke fout vangen die optreedt wanneer het bestand wordt geladen. Houd een werkende terminal open terwijl je wijzigingen test.

### Het bureaublad start niet, of de machine heeft er te weinig geheugen voor

Tiny is Omarchy met alles behalve de windowmanager weggehaald. Je krijgt Hyprland met je sneltoetsen en echte vensters, een kleine statusbalk met de werkruimtes, klok en batterij, en een kleine launcher op `Super + Space` waarmee je apps opent en herstart of afsluit. De bovenbalk, panelen, meldingen en animaties blijven uit.

Je wilt het in twee gevallen: als weg terug naar binnen wanneer het volledige bureaublad niet opkomt, of om een machine met heel weinig geheugen te draaien (een laptop met 2 GB, een Raspberry Pi) of een machine die al haar geheugen aan één taak moet geven, zoals een lokaal model.

Om er voor één opstart in te komen, wanneer het bureaublad stuk is:

1. Roep het opstartmenu op terwijl de computer start. Bij systemd-boot houd je `Space` ingedrukt. Bij Limine druk je op een willekeurige toets zodra het verschijnt. (`omarchy boot backend` vertelde je welke je hebt, toen alles nog werkte; als je het niet weet, probeer beide.)
2. Bij systemd-boot kies je _Tiny Omarchy_. Bij Limine druk je op `e` bij het Omarchy-item en voeg je `omarchy.tiny` toe aan het einde van de kernelcommandoregel.
3. Log in, open een terminal en repareer wat er stuk is. De volgende opstart is weer het volledige bureaublad.

Om in Tiny te blijven tot je anders zegt:

1. Open het systeemmenu (`Super + Escape`), houd `Ctrl` ingedrukt, en _Reboot_ verandert in _Reboot into Tiny_. Of voer `omarchy system tiny on` uit.
2. Om terug te komen, voer je `omarchy system tiny off` uit, waarmee je herstart naar het volledige bureaublad.

`omarchy system tiny status` vertelt je in welke je zit en welke de volgende opstart zal zijn.

Een paar dingen werken anders in Tiny, omdat de onderdelen die ze normaal doen niet draaien:

- Vergrendelen met `Super + Ctrl + L`, het deksel sluiten of in slaapstand zetten meldt je af naar het inlogscherm. Er wordt niets vergrendeld wanneer de machine inactief is, maar op een laptop gaat het scherm na tien minuten zonder typen of de aanwijzer te bewegen uit (alleen scrollen, klikken of aanraken telt niet), en elke toets zet het weer aan. Video's en games houden het aan.
- Er zijn geen meldingen.
- Wi-Fi en Bluetooth stel je in vanuit de terminal: `nmtui` voor Wi-Fi, en `omarchy bluetooth start` om Bluetooth aan te zetten voordat je `omarchy bluetooth` gebruikt.
- Alles wat normaal een wachtwoordprompt zou tonen, heeft in plaats daarvan `sudo` in een terminal nodig.
- Thema's wijzig je met `omarchy theme set`.

## Toetsenbord en scherm

### Al mijn Super-sneltoetsen zijn gestopt met werken

Op sommige ASUS ROG- en TUF-laptops is `Fn + Super` een makkelijk te missen akkoord dat een Windows-toetsvergrendeling in de firmware omschakelt (bedoeld voor gamen, zodat je niet per ongeluk een game verlaat). Niets op het scherm vertelt je dat het is gebeurd. Terwijl de vergrendeling aan staat, stuurt Super helemaal niets uit, dus stopt elke Omarchy-sneltoets die Super gebruikt gewoon, en het lijkt alsof Hyprland stuk is.

Druk één keer op `Fn + Super` voordat je in `~/.config/hypr/` gaat graven, en als dat Super niet terugbrengt, druk er nog een keer op zodat je de vergrendeling niet aan laat staan. Dit is geen Fn-lock, dat alleen verandert wat de rij met F-toetsen doet.

### Sommige apps zijn enorm op mijn scherm

GTK- en X11-apps worden in eerste instantie getekend voor een 2x-scherm. Als je op een 1x-scherm zit, kies er dan 1x voor in het schermpaneel (`Super + Ctrl + D`) en herstart daarna elke app die te groot is. Zie [beeldschermen](34-monitors.md#when-some-apps-come-out-oversized).

Voor Spotify kun je `Ctrl + Minus` gebruiken om de UI te verkleinen (en `Ctrl + Plus` om die groter te maken).

## Hardware

### Werkt al mijn hardware?

Voer `omarchy rollcall` uit in een terminal. Het controleert de dingen die op nieuwe of ongebruikelijke hardware vaak ontbreken, en geeft voor elk pass, fail of skip aan, met de reden:

| Controle | Slaagt wanneer |
| --- | --- |
| `wifi` | De Wi-Fi-adapter heeft een driver en NetworkManager kan hem gebruiken |
| `bluetooth` | De Bluetooth-controller heeft een driver en is ingeschakeld |
| `audio-output` | Luidsprekers of een koptelefoon bereiken het geluidssysteem |
| `audio-input` | De ingebouwde microfoon doet dat ook (laptops) |
| `panel` | Het ingebouwde scherm is aangesloten (laptops) |
| `backlight` | De helderheid van het ingebouwde scherm kan worden ingesteld (laptops) |
| `touchpad` | Het ingebouwde touchpad wordt gedetecteerd (laptops) |
| `graphics` | Het bureaublad wordt getekend door de GPU, niet door de CPU |
| `battery` | De batterijlading en -gezondheid kunnen worden uitgelezen |
| `services` | Er is geen enkele systeemservice mislukt |

Hardware die je machine niet heeft, wordt overgeslagen, en dat geldt ook voor een radio die je zelf hebt uitgezet. Hardware die er wel is zonder werkende driver is een mislukking.

Geef de namen van de controles op om er maar een paar uit te voeren, zoals `omarchy rollcall wifi bluetooth`. Het verandert niets en heeft geen wachtwoord nodig.

Het rapport laat alles wat persoonlijk is weg, zoals netwerknamen, serienummers en je gebruikersnaam, zodat je het direct in een [GitHub issue](https://github.com/omacom/omarchy/issues) of #omarchy-help op Discord kunt plakken.

### Wi-Fi, Bluetooth, audio of het trackpad is net gestopt met werken

Probeer voordat je herstart het betreffende onderdeel op zichzelf te herstarten. _Update > Hardware_ in het Omarchy-menu (`Super + Space`) heeft Wi-Fi, Bluetooth, Audio en Trackpad, en het herladen van een daarvan lost het merendeel van de "het werkte vijf minuten geleden nog"-situaties op: een Bluetooth-headset die niet opnieuw wil verbinden, een trackpad dat na een slaapstand dood is gegaan, geluid dat verdween toen je een beeldscherm loskoppelde.

### Mijn externe luidsprekers spelen niets af

Waarschijnlijk omdat ze niet als primaire uitvoer zijn ingesteld. Klik op het luidsprekerpictogram aan de rechterkant van de bovenbalk, en het volumepaneel opent waarin je het uitvoerapparaat kunt kiezen (en ook volumes per app kunt mixen).

### Mijn laptopluidsprekers klinken verkeerd

Op sommige laptops past Omarchy automatisch een luidsprekerafstemming toe die de frequentierespons van de ingebouwde luidsprekers corrigeert. `omarchy audio tuning status` vertelt je of er een actief is op jouw machine, en `omarchy audio tuning off` zet die uit als je de luidsprekers liever rauw hoort.

### Slaapstand of sluimerstand werkt niet betrouwbaar

Niet alle hardware slaapt goed. Je kunt de slaapstand verbergen met `omarchy toggle suspend` en de sluimerstand verwijderen met `omarchy hibernation remove`. Zie [voeding, slaapstand en sluimerstand](37-system-sleep.md).

### De camera op mijn Intel Mac verschijnt niet

De firmware ervan wordt gedownload zodra de Mac online is geweest. Zie [de FaceTime HD-camera](05-mac-support.md#the-facetime-hd-camera).

## Apps

### De autorisatieprompts van 1Password voor de SSH-agent of CLI verschijnen niet

Er zijn twee mogelijke redenen:

1. Hardwareversnelling staat uit. Om de uitgebreide goedkeuringsprompt te laten verschijnen, moet _Settings > Advanced > Use Hardware Acceleration_ in 1Password aan staan. Dit vereist een herstart om te gaan werken.
2. Je hebt 1Password sinds het opstarten niet gestart. Start het, en de prompts verschijnen.

![Geavanceerde instellingen van 1Password met Use Hardware Acceleration aangevinkt](images/troubleshooting-1password.webp)
