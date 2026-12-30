# Fejlfinding

Dette kapitel er til, når noget er gået i stykker. Find dit symptom nedenfor. Til "hvordan gør jeg ..."-spørgsmål, se [ofte stillede spørgsmål](51-faq.md).

Hvis dit problem ikke er her, skal du køre `omarchy debug` i en terminal. Vælg _Upload log_, og del linket i #omarchy-help på [Discord](https://omarchy.org/discord). Hvis du er offline, skal du vælge _Save in current directory_ og dele logfilen, når du er online igen.

## Installation og opstart

### USB-stikket vil ikke starte op

Slå **Secure Boot** fra i dine UEFI-indstillinger (firmwareopsætningsskærmen, også kaldet BIOS), før du starter fra stikket, men lad **TPM 2.0** være slået til. Installationsprogrammet kan ikke starte med Secure Boot slået til. Du [slår Secure Boot til](49-security.md#secure-boot) igen, når Omarchy er installeret. Se [Installation af Omarchy](02-getting-started.md).

### Jeg kan ikke indtaste diskadgangskoden ved opstart

Du bruger sandsynligvis et Bluetooth-tastatur. Diskadgangskoden kan ikke indtastes fra et sådant ved opstart, ligesom du ikke kan bruge et Bluetooth-tastatur til at åbne BIOS på en PC. Brug et tastatur med kabel eller en 2.4GHz-dongle. Se [Installation af Omarchy](02-getting-started.md).

### Windows er væk fra opstartsmenuen

Kør `omarchy boot backend` for at se, hvilken bootloader du har. Med `systemd-boot` skal du holde `Space` nede, mens computeren starter, for at få vist menuen, og hvis Windows ikke står på listen, skal du i stedet vælge Windows Boot Manager fra computerens egen opstartsmenu. Med `limine` skal du køre `limine-scan` for at tilføje Windows. Se [dual boot](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows beder om en BitLocker-gendannelsesnøgle

Det sker, når Windows med BitLocker startes fra Omarchys opstartsmenu. Start det i stedet fra computerens egen opstartsmenu. Se [dual boot](04-dual-boot-install.md#turning-bitlocker-back-on).

### Opsætning af Secure Boot mislykkes eller rapporterer en fejl

Se [fejlfindingstabellen for Secure Boot](49-security.md#troubleshooting).

## Opdateringer

### En opdatering ødelagde mit system

Rul tilbage til det snapshot, der blev taget lige før opdateringen: se [systemsnapshots](48-system-snapshots.md). Hvis det ikke løser problemet, skal du køre `omarchy debug`, vælge _Upload log_ og dele linket i #omarchy-help på [Discord](https://omarchy.org/discord). Som en sidste udvej sætter `omarchy reinstall` alle standardpakker og -konfigurationer tilbage og overskriver dine egne konfigurationsændringer. Se [nulstilling til standardindstillingerne](44-dotfiles.md#resetting-to-the-defaults).

## Log ind

### Min adgangskode afvises ved login eller sudo

Du har sandsynligvis indtastet den forkert ti gange og er blevet låst ude. Udelåsen ophæves af sig selv efter to minutter.

Hvis du har en anden administratorkonto, skal du trykke på `Ctrl + Alt + F2` for at logge ind på den ved en tekstkonsol og køre `sudo faillock --reset --user <your-username>`. Ellers skal du vente på, at udelåsen ophæves, før du prøver igen.

### Min adgangskode accepteres, men jeg kommer tilbage til loginskærmen

En ødelagt sessionsmiljøfil kan forhindre skrivebordet i at starte, selv når din adgangskode er korrekt. Det er især værd at tjekke, efter du har redigeret `~/.config/uwsm/env.d/`.

Tryk på `Ctrl + Alt + F2`, log ind med dit normale brugernavn og din normale adgangskode, og undersøg brugerjournalen for den aktuelle opstart:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Se efter en fejl, der nævner en af dine miljøfiler, og flyt den fil ud af `env.d`, før du prøver at logge ind igen. Hvis fejlen for eksempel nævner `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

En fatal fejl, mens en tilsidesættelse kører, kan forhindre skrivebordet i at starte. En tilbagerulning til et systemsnapshot lader disse filer blive i `/home`, som de er.

Når du kan logge ind, skal du rette den gemte kopi, før du flytter den tilbage. `bash -n` fanger syntaksfejl uden at køre filen. Hold en fungerende terminal åben, mens du tester ændringer.

### Skrivebordet vil ikke starte, eller maskinen har for lidt hukommelse til det

Tiny er Omarchy, hvor alt undtagen vindueshåndteringen er fjernet. Du får Hyprland med dine genvejstaster og rigtige vinduer, en lille statuslinje med arbejdsområderne, uret og batteriet og en lille starter på `Super + Space`, som åbner apps og genstarter eller lukker ned. Den øverste bjælke, paneler, notifikationer og animationer forbliver slået fra.

Du vil have brug for den i to tilfælde: som en vej tilbage, når det fulde skrivebord ikke kommer op, eller til at køre en maskine med meget lidt hukommelse (en bærbar med 2 GB, en Raspberry Pi) eller en, der skal give al sin hukommelse til ét job, som en lokal model.

Sådan kommer du ind for én opstart, når skrivebordet er gået i stykker:

1. Få opstartsmenuen frem, mens computeren starter. På systemd-boot skal du holde `Space` nede. På Limine skal du trykke på en vilkårlig tast, så snart den vises. (`omarchy boot backend` fortalte dig, hvilken en du har, dengang tingene virkede; hvis du ikke ved det, så prøv begge.)
2. På systemd-boot skal du vælge _Tiny Omarchy_. På Limine skal du trykke på `e` på Omarchy-posten og tilføje `omarchy.tiny` til sidst i kernens kommandolinje.
3. Log ind, åbn en terminal, og ret det, der er gået i stykker. Næste opstart er det fulde skrivebord igen.

Sådan bliver du i Tiny, indtil du siger andet:

1. Åbn menuen System (`Super + Escape`), hold `Ctrl` nede, og _Reboot_ bliver til _Reboot into Tiny_. Eller kør `omarchy system tiny on`.
2. For at komme tilbage skal du køre `omarchy system tiny off`, som genstarter i det fulde skrivebord.

`omarchy system tiny status` fortæller dig, hvilken en du er i, og hvilken en næste opstart bliver.

Et par ting fungerer anderledes i Tiny, fordi de dele, der normalt klarer dem, ikke kører:

- Låsning med `Super + Ctrl + L`, lukning af låget eller dvale logger dig ud til loginskærmen. Intet låser, når maskinen står ubenyttet, men på en bærbar slukker skærmen efter ti minutter uden indtastning eller bevægelse af markøren (rulning, klik eller berøring alene tæller ikke), og enhver tast tænder den igen. Videoer og spil holder den tændt.
- Der er ingen notifikationer.
- Wi-Fi og Bluetooth sættes op fra terminalen: `nmtui` til Wi-Fi og `omarchy bluetooth start` til at slå Bluetooth til, før du bruger `omarchy bluetooth`.
- Alt, der ellers ville vise en adgangskodeprompt, kræver i stedet `sudo` i en terminal.
- Temaer ændres med `omarchy theme set`.

## Tastatur og skærm

### Alle mine Super-genvejstaster holdt op med at virke

På nogle bærbare ASUS ROG og TUF er `Fn + Super` en akkord, der er nem at overse, og som slår en firmwarelås til Windows-tasten til og fra (beregnet til gaming, så du ikke forlader et spil ved et uheld). Intet på skærmen fortæller dig, at det er sket. Mens låsen er slået til, udsender Super slet ingenting, så alle Omarchy-genvejstaster, der bruger Super, holder bare op med at virke, og det ser ud, som om Hyprland er gået i stykker.

Tryk på `Fn + Super` én gang, før du går i dybden med `~/.config/hypr/`, og hvis det ikke bringer Super tilbage, skal du trykke på den igen, så du ikke efterlader låsen slået til. Det er ikke Fn-lock, som kun ændrer, hvad F-tastrækken gør.

### Nogle apps er for store eller for små på min skærm

GTK- og X11-apps deler én skalering på tværs af alle skærme. Med flere skærme tilsluttet kan apps se små ud på den tættere af dem. Hvis apps er for store, skal du tjekke for en `GDK_SCALE`-tilsidesættelse i `~/.config/hypr/monitors.lua`. Vælg en skalering til din skærm i skærmpanelet (`Super + Ctrl + D`), og genstart de berørte apps. Se [skærme](34-monitors.md#when-some-apps-come-out-oversized).

Til Spotify kan du bruge `Ctrl + Minus` til at formindske brugerfladen (og `Ctrl + Plus` til at gøre den større).

## Hardware

### Virker al min hardware?

Kør `omarchy rollcall` i en terminal. Den tjekker de ting, der har tendens til at mangle på ny eller usædvanlig hardware, og siger bestået, ikke bestået eller spring over for hver enkelt, med begrundelsen:

| Kontrol | Består, når |
| --- | --- |
| `wifi` | Wi-Fi-adapteren har en driver, og NetworkManager kan bruge den |
| `bluetooth` | Bluetooth-controlleren har en driver og er tændt |
| `audio-output` | Højttalere eller høretelefoner når frem til lydsystemet |
| `audio-input` | Den indbyggede mikrofon gør det også (bærbare) |
| `panel` | Den indbyggede skærm er tilsluttet (bærbare) |
| `backlight` | Den indbyggede skærms lysstyrke kan indstilles (bærbare) |
| `touchpad` | Den indbyggede touchpad registreres (bærbare) |
| `graphics` | Skrivebordet tegnes af GPU'en, ikke CPU'en |
| `battery` | Batteriopladning og -tilstand kan aflæses |
| `services` | Ingen systemtjeneste er mislykkedes |

Hardware, som din maskine ikke har, springes over, og det samme gælder en radio, du selv har slået fra. Hardware, der er til stede uden en fungerende driver, er en fejl.

Navngiv de kontroller, der skal køres, for kun at køre nogle af dem, som `omarchy rollcall wifi bluetooth`. Den ændrer ingenting og kræver ingen adgangskode.

Rapporten udelader alt personligt, som netværksnavne, serienumre og dit brugernavn, så du kan indsætte den direkte i en [GitHub issue](https://github.com/omacom/omarchy/issues) eller i #omarchy-help på Discord.

### Wi-Fi, Bluetooth, lyd eller trackpaden holdt bare op med at virke

Før du genstarter, skal du prøve at genstarte den pågældende del alene. _Update > Hardware_ i Omarchy-menuen (`Super + Space`) indeholder Wi-Fi, Bluetooth, Audio og Trackpad, og genindlæsning af en af dem klarer de fleste "det virkede for fem minutter siden"-situationer: et Bluetooth-headset, der ikke vil oprette forbindelse igen, en trackpad, der gik død efter en dvale, lyd, der forsvandt, da du frakoblede en skærm.

### Mine eksterne højttalere spiller ikke

Sandsynligvis fordi de ikke er indstillet som den primære udgang. Klik på højttalerikonet i højre side af den øverste bjælke, og det åbner lydstyrkepanelet, hvor du kan vælge udgangsenheden (og også mikse lydstyrker pr. app).

### Mine bærbare højttalere lyder forkert

På nogle bærbare anvender Omarchy automatisk en højttalerjustering, der korrigerer de indbyggede højttaleres frekvensrespons. `omarchy audio tuning status` fortæller dig, om en justering er aktiv på din maskine, og `omarchy audio tuning off` slår den fra, hvis du hellere vil høre højttalerne råt.

### Dvale eller hviletilstand fungerer ikke pålideligt

Ikke al hardware sover godt. Du kan skjule dvale med `omarchy toggle suspend` og fjerne hviletilstand med `omarchy hibernation remove`. Se [strøm, dvale og hviletilstand](37-system-sleep.md).

### Kameraet på min Intel Mac vises ikke

Dens firmware downloades, når Mac'en har været online. Se [FaceTime HD-kameraet](05-mac-support.md#the-facetime-hd-camera).

## Apps

### 1Passwords godkendelsesprompter til SSH-agenten eller CLI'en vises ikke

Der er to mulige årsager:

1. Hardwareacceleration er slået fra. For at den udførlige godkendelsesprompt kan vises, skal _Settings > Advanced > Use Hardware Acceleration_ være slået til i 1Password. Dette kræver en genstart for at begynde at virke.
2. Du har ikke startet 1Password, siden du startede op. Start det, og prompterne vises.

![1Passwords avancerede indstillinger med Use Hardware Acceleration markeret](images/troubleshooting-1password.webp)
