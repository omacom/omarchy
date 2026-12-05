# Fejlfinding

Dette kapitel er til, når noget er gået i stykker. Find dit symptom nedenfor. Til spørgsmål af typen "hvordan gør jeg ..." skal du se [FAQ'en](51-faq.md).

Hvis dit problem ikke er her, skal du køre `omarchy debug` i en terminal. Vælg _Upload log_ og del linket i #omarchy-help på [Discord](https://omarchy.org/discord). Hvis du er offline, skal du vælge _Save in current directory_ og dele loggen, når du er online igen.

## Installation og opstart

### USB-nøglen starter ikke

Slå **Secure Boot** fra i dine UEFI-indstillinger (firmwareopsætningsskærmen, også kaldet BIOS), før du starter fra nøglen, men lad **TPM 2.0** være slået til. Installationsprogrammet kan ikke starte med Secure Boot slået til. Du [sætter Secure Boot op](49-security.md#secure-boot) igen, når Omarchy er installeret. Se [Installation af Omarchy](02-getting-started.md).

### Jeg kan ikke indtaste diskadgangskoden ved opstart

Du bruger sandsynligvis et Bluetooth-tastatur. Diskadgangskoden kan ikke indtastes fra et sådant ved opstart, ligesom du ikke kan bruge et Bluetooth-tastatur til at komme ind i BIOS på en PC. Brug et tastatur med kabel eller en 2.4GHz-dongle. Se [Installation af Omarchy](02-getting-started.md).

### Windows er forsvundet fra bootmenuen

Kør `omarchy boot backend` for at se, hvilken bootloader du har. Med `systemd-boot` skal du holde `Space` nede, mens computeren starter, for at vise menuen, og hvis Windows ikke står på listen, skal du i stedet vælge Windows Boot Manager fra computerens egen bootmenu. Med `limine` skal du køre `limine-scan` for at tilføje Windows. Se [dual boot](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows beder om en BitLocker-gendannelsesnøgle

Det sker, når Windows med BitLocker startes fra Omarchys bootmenu. Start det i stedet fra computerens egen bootmenu. Se [dual boot](04-dual-boot-install.md#turning-bitlocker-back-on).

### Opsætning af Secure Boot mislykkes eller giver en fejl

Se [fejlfindingstabellen for Secure Boot](49-security.md#troubleshooting).

## Opdateringer

### En opdatering ødelagde mit system

Rul tilbage til det snapshot, der blev taget lige før opdateringen: se [systemsnapshots](48-system-snapshots.md). Hvis det ikke løser problemet, skal du køre `omarchy debug`, vælge _Upload log_ og dele linket i #omarchy-help på [Discord](https://omarchy.org/discord). Som en sidste udvej sætter `omarchy reinstall` alle standardpakker og -konfigurationer tilbage igen og overskriver dine egne konfigurationsændringer. Se [nulstilling til standardindstillingerne](44-dotfiles.md#resetting-to-the-defaults).

## At logge ind

### Min adgangskode afvises ved login eller sudo

Du har sandsynligvis tastet den forkert ti gange og er blevet låst ude. Udelåsningen ophæves af sig selv efter to minutter.

Hvis du har en anden administratorkonto, skal du trykke på `Ctrl + Alt + F2` for at logge ind på den ved en tekstkonsol og køre `sudo faillock --reset --user <your-username>`. Ellers skal du vente, til udelåsningen ophæves, før du prøver igen.

### Min adgangskode accepteres, men jeg vender tilbage til loginskærmen

En ødelagt fil med sessionsmiljø kan forhindre skrivebordet i at starte, selv når din adgangskode er korrekt. Det er især værd at tjekke efter redigering af `~/.config/uwsm/env.d/`.

Tryk på `Ctrl + Alt + F2`, log ind med dit normale brugernavn og din adgangskode, og inspicér brugerjournalen for den aktuelle opstart:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Kig efter en fejl, der nævner en af dine miljøfiler, f.eks. `bad substitution`, lige før en meddelelse om, at env output mark ikke blev fundet. Flyt den fil ud af `env.d`, før du prøver at logge ind igen. Hvis fejlen f.eks. nævner `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, sessionshåndteringen, der starter skrivebordet, springer en fil med en syntaksfejl over, men en fatal fejl, der først viser sig, mens filen kører, som `bad substitution`, kan stadig forhindre skrivebordet i at starte. En tilbagerulning til et systemsnapshot reparerer ikke disse filer, fordi `/home` ikke rulles tilbage.

Når du kan logge ind igen, skal du rette den gemte kopi, før du flytter den tilbage. `sh -n` fanger syntaksfejl uden at køre filen, men kan ikke fange alle fejl, der opstår, når den sources. Hold en fungerende terminal åben, mens du tester ændringer.

### Skrivebordet vil ikke starte, eller maskinen har for lidt hukommelse til det

Tiny er Omarchy, hvor alt undtagen vindueshåndteringen er fjernet. Du får Hyprland med dine genvejstaster og rigtige vinduer, en lille statuslinje med arbejdsområderne, uret og batteriet samt en lille launcher på `Super + Space`, der åbner apps og genstarter eller lukker ned. Den øverste bjælke, paneler, notifikationer og animationer forbliver slået fra.

Du vil ønske den i to tilfælde: som en vej tilbage, når det fulde skrivebord ikke vil komme op, eller til at køre en maskine med meget lidt hukommelse (en bærbar med 2 GB, en Raspberry Pi) eller en maskine, der skal give al sin hukommelse til ét job, f.eks. en lokal model.

Sådan kommer du ind for én opstart, når skrivebordet er ødelagt:

1. Åbn bootmenuen, mens computeren starter. På systemd-boot skal du holde `Space` nede. På Limine skal du trykke på en vilkårlig tast, så snart den vises. (`omarchy boot backend` fortalte dig, hvilken du har, dengang tingene virkede; hvis du ikke ved det, så prøv begge.)
2. På systemd-boot skal du vælge _Tiny Omarchy_. På Limine skal du trykke på `e` på Omarchy-posten og tilføje `omarchy.tiny` til sidst i kernens kommandolinje.
3. Log ind, åbn en terminal, og ret det, der er ødelagt. Næste opstart er det fulde skrivebord igen.

Sådan bliver du i Tiny, indtil du siger noget andet:

1. Åbn System-menuen (`Super + Escape`), hold `Ctrl` nede, og _Reboot_ bliver til _Reboot into Tiny_. Eller kør `omarchy system tiny on`.
2. For at komme tilbage skal du køre `omarchy system tiny off`, som genstarter til det fulde skrivebord.

`omarchy system tiny status` fortæller dig, hvilken du er i, og hvilken den næste opstart bliver.

Nogle få ting fungerer anderledes i Tiny, fordi de dele, der normalt klarer dem, ikke kører:

- Låsning med `Super + Ctrl + L`, lukning af låget eller slumring logger dig ud til loginskærmen. Intet låser, når maskinen står stille.
- Der er ingen notifikationer.
- Wi-Fi og Bluetooth sættes op fra terminalen: `nmtui` til Wi-Fi og `omarchy bluetooth start` for at slå Bluetooth til, før du bruger `omarchy bluetooth`.
- Alt, der ville vise en adgangskodeprompt, kræver i stedet `sudo` i en terminal.
- Temaer ændres med `omarchy theme set`.

## Tastatur og skærm

### Alle mine Super-genvejstaster er holdt op med at virke

På nogle bærbare ASUS ROG og TUF er `Fn + Super` en akkord, der er let at overse, og som slår en firmwarelås til Windows-tasten til og fra (beregnet til gaming, så du ikke forlader et spil ved et uheld). Intet på skærmen fortæller dig, at det er sket. Mens låsen er slået til, udsender Super slet ingenting, så alle Omarchy-genvejstaster, der bruger Super, holder bare op med at virke, og det ser ud, som om Hyprland er gået i stykker.

Tryk på `Fn + Super` én gang, før du roder i `~/.config/hypr/`, og hvis det ikke bringer Super tilbage, skal du trykke på den igen, så du ikke efterlader låsen slået til. Det er ikke Fn-lock, som kun ændrer, hvad F-tastrækken gør.

### Nogle apps er enorme på min skærm

GTK- og X11-apps tegnes fra start til en 2x-skærm. Hvis du er på en 1x-skærm, skal du vælge 1x til den i skærmpanelet (`Super + Ctrl + D`) og derefter genstarte alle apps, der er for store. Se [skærme](34-monitors.md#when-some-apps-come-out-oversized).

Til Spotify kan du bruge `Ctrl + Minus` til at gøre UI'en mindre (og `Ctrl + Plus` til at gøre den større).

## Hardware

### Virker al min hardware?

Kør `omarchy rollcall` i en terminal. Den tjekker de ting, der har tendens til at mangle på ny eller usædvanlig hardware, og siger bestået, ikke bestået eller spring over for hver enkelt, med begrundelsen:

| Tjek | Består, når |
| --- | --- |
| `wifi` | Wi-Fi-adapteren har en driver, og NetworkManager kan bruge den |
| `bluetooth` | Bluetooth-controlleren har en driver og er tændt |
| `audio-output` | Højttalere eller hovedtelefoner når frem til lydsystemet |
| `audio-input` | Det gør den indbyggede mikrofon også (bærbare) |
| `panel` | Den indbyggede skærm er tilsluttet (bærbare) |
| `backlight` | Lysstyrken på den indbyggede skærm kan indstilles (bærbare) |
| `touchpad` | Den indbyggede touchpad registreres (bærbare) |
| `graphics` | Skrivebordet tegnes af GPU'en, ikke CPU'en |
| `battery` | Batteriopladning og -sundhed kan aflæses |
| `services` | Ingen systemtjeneste er fejlet |

Hardware, din maskine ikke har, springes over, og det samme gør en radio, du selv har slået fra. Hardware, der er der uden en fungerende driver, er en fejl.

Angiv de tjek, der skal køres, for kun at køre nogle af dem, f.eks. `omarchy rollcall wifi bluetooth`. Den ændrer ingenting og kræver ingen adgangskode.

Rapporten udelader alt personligt, som netværksnavne, serienumre og dit brugernavn, så du kan sætte den direkte ind i en [GitHub-issue](https://github.com/omacom/omarchy/issues) eller #omarchy-help på Discord.

### Wi-Fi, Bluetooth, lyd eller trackpad'en er lige holdt op med at virke

Før du genstarter, skal du prøve at genstarte den fejlrende del for sig selv. _Update > Hardware_ i Omarchy-menuen (`Super + Space`) har Wi-Fi, Bluetooth, Audio og Trackpad, og genindlæsning af en af dem klarer de fleste situationer af typen "det virkede for fem minutter siden": et Bluetooth-headset, der ikke vil forbinde igen, en trackpad, der gik død efter en slumring, lyd, der forsvandt, da du tog en skærm ud.

### Mine eksterne højttalere afspiller ikke noget

Sandsynligvis fordi de ikke er indstillet som den primære udgang. Klik på højttalerikonet i højre side af den øverste bjælke, så åbnes lydstyrkepanelet, hvor du kan vælge udgangsenheden (og også mikse lydstyrker pr. app).

### Højttalerne på min bærbare lyder forkert

På nogle bærbare anvender Omarchy automatisk en højttalertuning, der korrigerer de indbyggede højttaleres frekvensrespons. `omarchy audio tuning status` fortæller dig, om en er aktiv på din maskine, og `omarchy audio tuning off` slår den fra, hvis du hellere vil høre højttalerne rå.

### Slumring eller dvale fungerer ikke pålideligt

Ikke al hardware sover godt. Du kan skjule slumring med `omarchy toggle suspend` og fjerne dvale med `omarchy hibernation remove`. Se [strøm, søvn og dvale](37-system-sleep.md).

### Kameraet på min Intel Mac dukker ikke op

Dens firmware downloades, når Mac'en har været online. Se [FaceTime HD-kameraet](05-mac-support.md#the-facetime-hd-camera).

## Apps

### 1Passwords godkendelsesprompter til SSH-agenten eller CLI'en dukker ikke op

Der er to mulige årsager:

1. Hardwareacceleration er slået fra. For at den fyldige godkendelsesprompt kan vises, skal _Settings > Advanced > Use Hardware Acceleration_ være slået til i 1Password. Det kræver en genstart for at begynde at virke.
2. Du har ikke startet 1Password, siden du startede op. Start den, så dukker prompterne op.

![1Passwords avancerede indstillinger med Use Hardware Acceleration markeret](images/troubleshooting-1password.webp)
