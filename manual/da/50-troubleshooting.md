# Fejlfinding

Dette kapitel er til, når noget er gået i stykker. Find dit symptom nedenfor. Se [de ofte stillede spørgsmål](51-faq.md) for spørgsmål af typen “hvordan gør jeg ...”.

Hvis dit problem ikke står her, så kør `omarchy debug` i en terminal. Vælg _Upload logfil_, og del linket i #omarchy-help på [Discord](https://omarchy.org/discord). Hvis du er offline, så vælg _Gem i den aktuelle mappe_, og del logfilen, når du er online igen.

## Installation og opstart

### USB-nøglen vil ikke starte

Slå **Secure Boot** fra i dine UEFI-indstillinger (skærmen til opsætning af firmware, også kaldet BIOS), før du starter fra nøglen, men lad **TPM 2.0** være slået til. Installationsprogrammet kan ikke starte, når Secure Boot er slået til. Du [sætter Secure Boot op igen](49-security.md#secure-boot), når Omarchy er installeret. Se [Installation af Omarchy](02-getting-started.md).

### Jeg kan ikke indtaste diskadgangskoden ved opstart

Du bruger sandsynligvis et Bluetooth-tastatur. Diskadgangskoden kan ikke indtastes fra et sådant ved opstart, ligesom du ikke kan bruge et Bluetooth-tastatur til at åbne BIOS på en PC. Brug et tastatur med kabel eller en 2.4GHz-dongle. Se [Installation af Omarchy](02-getting-started.md).

### Windows er forsvundet fra startmenuen

Kør `omarchy boot backend` for at se, hvilken bootloader du har. Med `systemd-boot` skal du holde `Space` nede, mens computeren starter, for at få vist menuen, og hvis Windows ikke står på listen, så vælg i stedet Windows Boot Manager i computerens egen startmenu. Med `limine` skal du køre `limine-scan` for at tilføje Windows. Se [dobbeltstart](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows beder om en BitLocker-genoprettelsesnøgle

Det sker, når Windows med BitLocker startes fra Omarchys startmenu. Start det i stedet fra computerens egen startmenu. Se [dobbeltstart](04-dual-boot-install.md#turning-bitlocker-back-on).

### Opsætningen af Secure Boot mislykkes eller viser en fejl

Se [fejlfindingstabellen for Secure Boot](49-security.md#troubleshooting).

## Opdateringer

### En opdatering ødelagde mit system

Rul tilbage til det snapshot, der blev taget lige før opdateringen: se [systemsnapshots](48-system-snapshots.md). Hvis det ikke løser problemet, så kør `omarchy debug`, vælg _Upload logfil_, og del linket i #omarchy-help på [Discord](https://omarchy.org/discord). Som en sidste udvej sætter `omarchy reinstall` alle standardpakker og -konfigurationer tilbage igen og overskriver dine egne ændringer af konfigurationen. Se [nulstilling til standardindstillingerne](44-dotfiles.md#resetting-to-the-defaults).

## Log ind

### Min adgangskode afvises ved login eller sudo

Du har sandsynligvis indtastet den forkert ti gange og er blevet låst ude. Spærringen ophører af sig selv efter to minutter.

Hvis du har en anden administratorkonto, så tryk på `Ctrl + Alt + F2` for at logge ind på den ved en tekstkonsol og køre `sudo faillock --reset --user <your-username>`. Ellers skal du vente, til spærringen ophører, før du prøver igen.

### Min adgangskode accepteres, men jeg vender tilbage til loginskærmen

En ødelagt fil med sessionsmiljø kan forhindre skrivebordet i at starte, selv når din adgangskode er korrekt. Det er især værd at undersøge, efter du har redigeret `~/.config/uwsm/env.d/`.

Tryk på `Ctrl + Alt + F2`, log ind med dit normale brugernavn og din adgangskode, og undersøg brugerjournalen for den aktuelle opstart:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Se efter en fejl, der nævner en af dine miljøfiler, og flyt den fil ud af `env.d`, før du prøver at logge ind igen. Hvis fejlen for eksempel nævner `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

En fatal fejl, mens en override kører, kan forhindre skrivebordet i at starte. En tilbagerulning til et systemsnapshot lader disse filer i `/home` være, som de er.

Når du kan logge ind, så ret den gemte kopi, før du flytter den tilbage. `bash -n` fanger syntaksfejl uden at køre filen. Hold en terminal, der virker, åben, mens du tester ændringer.

### Skrivebordet vil ikke starte, eller maskinen har for lidt hukommelse til det

Tiny er Omarchy, hvor alt undtagen vindueshåndteringen er fjernet. Du får Hyprland med dine genvejstaster og rigtige vinduer, en lille statuslinje med arbejdsområderne, uret og batteriet og en lille starter på `Super + Space`, som åbner apps og genstarter eller lukker ned. Den øverste linje, paneler, notifikationer og animationer forbliver slået fra.

Du vil have brug for det i to tilfælde: som en vej tilbage, når det fulde skrivebord ikke vil starte, eller til at køre en maskine med meget lidt hukommelse (en bærbar med 2 GB, en Raspberry Pi) eller en maskine, som skal give al sin hukommelse til ét job, for eksempel en lokal model.

Sådan kommer du ind til én opstart, når skrivebordet er ødelagt:

1. Åbn startmenuen, mens computeren starter. På systemd-boot skal du holde `Space` nede. På Limine skal du trykke på en vilkårlig tast, så snart den vises. (`omarchy boot backend` fortalte dig, hvilken en du har, dengang alting virkede; hvis du ikke ved det, så prøv begge dele.)
2. På systemd-boot skal du vælge _Tiny Omarchy_. På Limine skal du trykke på `e` på Omarchy-posten og tilføje `omarchy.tiny` til sidst på kernens kommandolinje.
3. Log ind, åbn en terminal, og ret det, der er ødelagt. Næste opstart er det fulde skrivebord igen.

Sådan bliver du i Tiny, indtil du siger noget andet:

1. Åbn menuen System (`Super + Escape`), hold `Ctrl` nede, og _Genstart_ bliver til _Genstart i Tiny_. Eller kør `omarchy system tiny on`.
2. Kør `omarchy system tiny off` for at komme tilbage, hvilket genstarter til det fulde skrivebord.

`omarchy system tiny status` fortæller dig, hvilken du er i, og hvilken den næste opstart bliver.

Nogle ting virker anderledes i Tiny, fordi de dele, som normalt klarer dem, ikke kører:

- Hvis du låser med `Super + Ctrl + L`, lukker låget eller sætter maskinen i dvale, bliver du logget ud til loginskærmen. Intet låser, når maskinen står stille, men på en bærbar slukker skærmen efter ti minutter uden indtastning eller bevægelse af markøren (rulning, klik eller berøring alene tæller ikke), og enhver tast tænder den igen. Videoer og spil holder den tændt.
- Der er ingen notifikationer.
- Wi-Fi og Bluetooth sættes op fra terminalen: `nmtui` til Wi-Fi og `omarchy bluetooth start` til at slå Bluetooth til, før du bruger `omarchy bluetooth`.
- Alt, hvad der ellers ville vise en prompt om adgangskode, kræver i stedet `sudo` i en terminal.
- Temaer ændres med `omarchy theme set`.

## Tastatur og skærm

### Alle mine Super-genvejstaster holdt op med at virke

På nogle bærbare fra ASUS ROG og TUF er `Fn + Super` en akkord, man let overser, og som slår en firmwarelås til Windows-tasten til og fra (beregnet til gaming, så du ikke forlader et spil ved et uheld). Intet på skærmen fortæller dig, at det er sket. Mens låsen er slået til, sender Super slet ingenting, så alle Omarchy-genvejstaster, der bruger Super, holder bare op med at virke, og det ser ud, som om Hyprland er gået i stykker.

Tryk én gang på `Fn + Super`, før du graver i `~/.config/hypr/`, og hvis det ikke får Super tilbage, så tryk på den igen, så du ikke efterlader låsen slået til. Det er ikke Fn-lock, som kun ændrer, hvad rækken med F-taster gør.

### Nogle apps er enorme på min skærm

GTK- og X11-apps tegnes i første omgang til en 2x-skærm. Hvis du bruger en 1x-skærm, så vælg 1x til den i skærmpanelet (`Super + Ctrl + D`), og genstart derefter alle apps, der er for store. Se [skærme](34-monitors.md#when-some-apps-come-out-oversized).

Til Spotify kan du bruge `Ctrl + Minus` til at gøre brugergrænsefladen mindre (og `Ctrl + Plus` til at gøre den større).

## Hardware

### Virker al min hardware?

Kør `omarchy rollcall` i en terminal. Den tjekker de ting, der har tendens til at mangle på ny eller usædvanlig hardware, og angiver pass, fail eller skip for hver enkelt sammen med årsagen:

| Tjek | Består, når |
| --- | --- |
| `wifi` | Wi-Fi-adapteren har en driver, og NetworkManager kan bruge den |
| `bluetooth` | Bluetooth-controlleren har en driver og er tændt |
| `audio-output` | Højttalere eller høretelefoner når frem til lydsystemet |
| `audio-input` | Det gør den indbyggede mikrofon også (bærbare) |
| `panel` | Den indbyggede skærm er tilsluttet (bærbare) |
| `backlight` | Lysstyrken på den indbyggede skærm kan indstilles (bærbare) |
| `touchpad` | Den indbyggede touchpad registreres (bærbare) |
| `graphics` | Skrivebordet tegnes af GPU, ikke CPU |
| `battery` | Batteriets opladning og helbred kan aflæses |
| `services` | Ingen systemtjeneste er mislykket |

Hardware, som din maskine ikke har, springes over, og det gør en radio også, som du selv har slået fra. Hardware, der er til stede uden en fungerende driver, tæller som ikke bestået.

Nævn de tjek, der skal køres, for kun at køre nogle af dem, for eksempel `omarchy rollcall wifi bluetooth`. Den ændrer ingenting og kræver ingen adgangskode.

Rapporten udelader alt personligt, som netværksnavne, serienumre og dit brugernavn, så du kan sætte den direkte ind i et [GitHub-issue](https://github.com/omacom/omarchy/issues) eller #omarchy-help på Discord.

### Wi-Fi, Bluetooth, lyd eller pegefeltet holdt lige op med at virke

Før du genstarter, så prøv at genstarte den pågældende del for sig selv. _Opdatering > Hardware_ i Omarchy-menuen (`Super + Space`) har Wi-Fi, Bluetooth, Lyd og Pegefelt, og genindlæsning af en af dem klarer de fleste situationer af typen “det virkede for fem minutter siden”: et Bluetooth-headset, der ikke vil oprette forbindelse igen, et pegefelt, der gik i stå efter dvale, eller lyd, der forsvandt, da du tog stikket til en skærm ud.

### Mine eksterne højttalere spiller ikke

Det skyldes sandsynligvis, at de ikke er indstillet som den primære udgang. Klik på højttalerikonet i højre side af den øverste linje, så åbner lydstyrkepanelet, hvor du kan vælge udgangsenheden (og også mikse lydstyrken for hver enkelt app).

### Højttalerne i min bærbare lyder forkert

På nogle bærbare anvender Omarchy automatisk en højttalerjustering, der korrigerer frekvensgangen for de indbyggede højttalere. `omarchy audio tuning status` fortæller dig, om en sådan er aktiv på din maskine, og `omarchy audio tuning off` slår den fra, hvis du hellere vil høre højttalerne ubehandlet.

### Slumring eller dvale virker ikke pålideligt

Ikke al hardware sover godt. Du kan skjule slumring med `omarchy toggle suspend` og fjerne dvale med `omarchy hibernation remove`. Se [strøm, søvn og dvale](37-system-sleep.md).

### Kameraet på min Intel Mac vises ikke

Kameraets firmware downloades, når Mac'en har været online. Se [FaceTime HD-kameraet](05-mac-support.md#the-facetime-hd-camera).

## Apps

### 1Passwords prompter om godkendelse til SSH-agenten eller CLI vises ikke

Der er to mulige årsager:

1. Hardwareacceleration er slået fra. For at den udførlige prompt om godkendelse kan vises, skal _Indstillinger > Avanceret > Brug hardwareacceleration_ være slået til i 1Password. Det kræver en genstart for at begynde at virke.
2. Du har ikke startet 1Password, siden du startede op. Start den, så vises prompterne.

![1Passwords avancerede indstillinger, hvor Brug hardwareacceleration er markeret](images/troubleshooting-1password.webp)
