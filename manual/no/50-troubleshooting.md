# Feilsøking

Dette kapittelet er for når noe er ødelagt. Finn symptomet ditt nedenfor. For «hvordan gjør jeg ...»-spørsmål, se [vanlige spørsmål](51-faq.md).

Hvis problemet ditt ikke står her, kjør `omarchy debug` i en terminal. Velg _Upload log_ og del lenken i #omarchy-help på [Discord](https://omarchy.org/discord). Hvis du er frakoblet, velg _Save in current directory_ og del loggen når du er på nett igjen.

## Installasjon og oppstart

### USB-pinnen vil ikke starte opp

Slå av **Secure Boot** i UEFI-innstillingene dine (fastvareoppsettskjermen, også kalt BIOS) før du starter opp fra pinnen, men la **TPM 2.0** stå på. Installasjonsprogrammet kan ikke starte med Secure Boot på. Du [setter opp Secure Boot](49-security.md#secure-boot) igjen når Omarchy er installert. Se [Installere Omarchy](02-getting-started.md).

### Jeg får ikke skrevet inn diskpassordet ved oppstart

Du bruker sannsynligvis et Bluetooth-tastatur. Diskpassordet kan ikke skrives inn fra et slikt ved oppstart, akkurat som du ikke kan bruke et Bluetooth-tastatur til å gå inn i BIOS på en PC. Bruk et tastatur med kabel eller en 2.4GHz-dongle. Se [Installere Omarchy](02-getting-started.md).

### Windows er borte fra oppstartsmenyen

Kjør `omarchy boot backend` for å se hvilken oppstartslaster du har. Med `systemd-boot` holder du `Space` inne mens datamaskinen starter for å vise menyen, og hvis Windows ikke står der, velger du i stedet Windows Boot Manager fra datamaskinens egen oppstartsmeny. Med `limine` kjører du `limine-scan` for å legge til Windows. Se [dobbel oppstart](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows ber om en BitLocker-gjenopprettingsnøkkel

Det skjer når Windows med BitLocker startes fra oppstartsmenyen til Omarchy. Start det i stedet fra datamaskinens egen oppstartsmeny. Se [dobbel oppstart](04-dual-boot-install.md#turning-bitlocker-back-on).

### Oppsett av Secure Boot mislykkes eller melder om en feil

Se [feilsøkingstabellen for Secure Boot](49-security.md#troubleshooting).

## Oppdateringer

### En oppdatering ødela systemet mitt

Rull tilbake til øyeblikksbildet som ble tatt rett før oppdateringen: se [øyeblikksbilder av systemet](48-system-snapshots.md). Hvis det ikke løser det, kjør `omarchy debug`, velg _Upload log_ og del lenken i #omarchy-help på [Discord](https://omarchy.org/discord). Som siste utvei setter `omarchy reinstall` tilbake hver standardpakke og -konfigurasjon, og overskriver dine egne konfigurasjonsendringer. Se [tilbakestille til standardene](44-dotfiles.md#resetting-to-the-defaults).

## Innlogging

### Passordet mitt avvises ved innlogging eller sudo

Du har sannsynligvis skrevet det feil ti ganger og blitt låst ute. Utestengingen oppheves av seg selv etter to minutter.

Hvis du har en annen administratorkonto, trykk `Ctrl + Alt + F2` for å logge inn på den ved en tekstkonsoll og kjør `sudo faillock --reset --user <your-username>`. Ellers venter du til utestengingen er opphevet før du prøver igjen.

### Passordet mitt godtas, men jeg kommer tilbake til innloggingsskjermen

En ødelagt miljøfil for økten kan hindre skrivebordet i å starte selv når passordet ditt er riktig. Dette er særlig verdt å sjekke etter at du har redigert `~/.config/uwsm/env.d/`.

Trykk `Ctrl + Alt + F2`, logg inn med ditt vanlige brukernavn og passord, og undersøk brukerjournalen for gjeldende oppstart:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Se etter en feil som navngir en av miljøfilene dine, for eksempel `bad substitution`, rett før en melding om at env output-merket ikke ble funnet. Flytt den filen ut av `env.d` før du prøver å logge inn igjen. Hvis feilen for eksempel navngir `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, øktbehandleren som starter skrivebordet, hopper over en fil med en syntaksfeil, men en fatal feil som først viser seg mens filen kjøres, som `bad substitution`, kan fortsatt hindre skrivebordet i å starte. En tilbakerulling til et øyeblikksbilde av systemet reparerer ikke disse filene, fordi `/home` ikke rulles tilbake.

Når du får logget inn, retter du den lagrede kopien før du flytter den tilbake. `sh -n` fanger syntaksfeil uten å kjøre filen, men kan ikke fange alle feil som oppstår når den leses inn. Hold en terminal som fungerer åpen mens du tester endringer.

### Skrivebordet vil ikke starte, eller maskinen har for lite minne til det

Tiny er Omarchy med alt unntatt vindusbehandleren fjernet. Du får Hyprland med hurtigtastene dine og ekte vinduer, en liten statuslinje med arbeidsområdene, klokken og batteriet, og en liten starter på `Super + Space` som åpner apper og starter på nytt eller slår av. Topplinjen, paneler, varsler og animasjoner forblir av.

Du vil ha den i to tilfeller: som en vei tilbake inn når det fulle skrivebordet ikke kommer opp, eller for å kjøre en maskin med svært lite minne (en bærbar med 2 GB, en Raspberry Pi) eller en som skal gi alt minnet sitt til én jobb, som en lokal modell.

Slik kommer du inn for én oppstart, når skrivebordet er ødelagt:

1. Hent fram oppstartsmenyen mens datamaskinen starter. På systemd-boot holder du `Space` inne. På Limine trykker du en hvilken som helst tast så snart den vises. (`omarchy boot backend` fortalte deg hvilken du har, den gang ting fungerte; hvis du ikke vet det, prøv begge.)
2. På systemd-boot velger du _Tiny Omarchy_. På Limine trykker du `e` på Omarchy-oppføringen og legger `omarchy.tiny` til på slutten av kjernekommandolinjen.
3. Logg inn, åpne en terminal og fiks det som er ødelagt. Neste oppstart er det fulle skrivebordet igjen.

Slik blir du i Tiny til du sier noe annet:

1. Åpne System-menyen (`Super + Escape`), hold `Ctrl` inne, og _Reboot_ blir til _Reboot into Tiny_. Eller kjør `omarchy system tiny on`.
2. For å komme tilbake kjører du `omarchy system tiny off`, som starter på nytt til det fulle skrivebordet.

`omarchy system tiny status` forteller deg hvilken du er i og hvilken neste oppstart blir.

Noen få ting fungerer annerledes i Tiny, fordi delene som vanligvis gjør dem ikke kjører:

- Å låse med `Super + Ctrl + L`, lukke lokket eller gå i hvilemodus logger deg ut til innloggingsskjermen. Ingenting låses når maskinen står ubrukt, men på en bærbar slår skjermen seg av etter ti minutter uten at du skriver eller beveger pekeren (rulling, klikking eller berøring alene teller ikke), og en hvilken som helst tast slår den på igjen. Videoer og spill holder den på.
- Det finnes ingen varsler.
- Wi-Fi og Bluetooth settes opp fra terminalen: `nmtui` for Wi-Fi, og `omarchy bluetooth start` for å slå på Bluetooth før du bruker `omarchy bluetooth`.
- Alt som ellers ville sprette opp en passordmelding trenger i stedet `sudo` i en terminal.
- Temaer endres med `omarchy theme set`.

## Tastatur og skjerm

### Alle Super-hurtigtastene mine sluttet å virke

På noen bærbare ASUS ROG og TUF er `Fn + Super` en tastekombinasjon som er lett å overse, og som slår av og på en fastvarelås for Windows-tasten (ment for spilling, så du ikke forlater et spill ved et uhell). Ingenting på skjermen forteller deg at det har skjedd. Mens låsen er på, sender Super ingenting i det hele tatt, så hver Omarchy-hurtigtast som bruker Super bare stopper, og det ser ut som Hyprland gikk i stykker.

Trykk `Fn + Super` én gang før du graver i `~/.config/hypr/`, og hvis det ikke bringer Super tilbake, trykk den igjen så du ikke lar låsen stå på. Dette er ikke Fn-lock, som bare endrer hva F-tasteraden gjør.

### Noen apper er enorme på skjermen min

GTK- og X11-apper starter tegnet for en 2x-skjerm. Hvis du er på en 1x-skjerm, velg 1x for den i skjermpanelet (`Super + Ctrl + D`), og start deretter alle apper som er for store på nytt. Se [skjermer](34-monitors.md#when-some-apps-come-out-oversized).

For Spotify kan du bruke `Ctrl + Minus` for å krympe grensesnittet (og `Ctrl + Plus` for å gjøre det større).

## Maskinvare

### Fungerer all maskinvaren min?

Kjør `omarchy rollcall` i en terminal. Den sjekker tingene som har en tendens til å mangle på ny eller uvanlig maskinvare, og sier bestått, feilet eller hoppet over for hver, med grunnen:

| Sjekk | Består når |
| --- | --- |
| `wifi` | Wi-Fi-adapteren har en driver og NetworkManager kan bruke den |
| `bluetooth` | Bluetooth-kontrolleren har en driver og er slått på |
| `audio-output` | Høyttalere eller hodetelefoner når fram til lydsystemet |
| `audio-input` | Den innebygde mikrofonen gjør det også (bærbare) |
| `panel` | Den innebygde skjermen er tilkoblet (bærbare) |
| `backlight` | Lysstyrken på den innebygde skjermen kan stilles (bærbare) |
| `touchpad` | Den innebygde styreflaten oppdages (bærbare) |
| `graphics` | Skrivebordet tegnes av GPU-en, ikke CPU-en |
| `battery` | Batterilading og -helse kan leses |
| `services` | Ingen systemtjeneste har feilet |

Maskinvare maskinen din ikke har, hoppes over, og det gjør også en radio du har slått av selv. Maskinvare som er der uten en fungerende driver, er en feil.

Navngi sjekkene for å kjøre bare noen, som `omarchy rollcall wifi bluetooth`. Den endrer ingenting og krever ikke passord.

Rapporten utelater alt personlig, som nettverksnavn, serienumre og brukernavnet ditt, så du kan lime den rett inn i et [GitHub-issue](https://github.com/omacom/omarchy/issues) eller #omarchy-help på Discord.

### Wi-Fi, Bluetooth, lyd eller styreflaten sluttet akkurat å virke

Før du starter på nytt, prøv å starte den delen som bråker på nytt for seg selv. _Update > Hardware_ i Omarchy-menyen (`Super + Space`) har Wi-Fi, Bluetooth, Audio og Trackpad, og å laste inn en av dem på nytt rydder opp i flertallet av «den virket for fem minutter siden»-situasjoner: et Bluetooth-headset som ikke vil koble til igjen, en styreflate som ble død etter hvilemodus, lyd som forsvant da du koblet fra en skjerm.

### De eksterne høyttalerne mine spiller ikke

Sannsynligvis fordi de ikke er satt som primær utgang. Klikk høyttalerikonet på høyre side av topplinjen, og det åpner volumpanelet hvor du kan velge utgangsenheten (og mikse volum per app også).

### Høyttalerne på den bærbare høres feil ut

På noen bærbare bruker Omarchy automatisk en høyttalerjustering som korrigerer frekvensresponsen til de innebygde høyttalerne. `omarchy audio tuning status` forteller deg om en er aktiv på maskinen din, og `omarchy audio tuning off` slår den av hvis du heller vil høre høyttalerne rå.

### Hvilemodus eller dvalemodus fungerer ikke pålitelig

Ikke all maskinvare sover godt. Du kan skjule hvilemodus med `omarchy toggle suspend` og fjerne dvalemodus med `omarchy hibernation remove`. Se [strøm, hvile og dvale](37-system-sleep.md).

### Kameraet på Intel-Macen min vises ikke

Fastvaren dens lastes ned når Macen har vært på nett. Se [FaceTime HD-kameraet](05-mac-support.md#the-facetime-hd-camera).

## Apper

### 1Passwords autoriseringsmeldinger for SSH-agenten eller CLI-en vises ikke

Det er to mulige grunner:

1. Maskinvareakselerasjon er av. For at den fyldige godkjenningsmeldingen skal vises, må _Settings > Advanced > Use Hardware Acceleration_ være slått på i 1Password. Dette krever en omstart for å begynne å virke.
2. Du har ikke startet 1Password siden oppstart. Start den, så vises meldingene.

![Avanserte innstillinger i 1Password med Use Hardware Acceleration huket av](images/troubleshooting-1password.webp)
