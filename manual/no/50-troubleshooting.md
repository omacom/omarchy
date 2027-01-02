# Feilsøking

Dette kapitlet er for når noe er ødelagt. Finn symptomet ditt nedenfor. For «hvordan gjør jeg ...»-spørsmål, se [ofte stilte spørsmål](51-faq.md).

Hvis problemet ditt ikke står her, kjører du `omarchy debug` i en terminal. Velg _Upload log_ og del lenken i #omarchy-help på [Discord](https://omarchy.org/discord). Hvis du er frakoblet, velger du _Save in current directory_ og deler loggen når du er på nett igjen.

## Installasjon og oppstart

### USB-minnepinnen vil ikke starte

Slå av **Secure Boot** i UEFI-innstillingene (oppsettskjermen for fastvaren, også kalt BIOS) før du starter fra minnepinnen, men la **TPM 2.0** stå på. Installasjonsprogrammet kan ikke starte med Secure Boot på. Du [setter opp Secure Boot](49-security.md#secure-boot) igjen når Omarchy er installert. Se [Installere Omarchy](02-getting-started.md).

### Jeg kan ikke skrive inn diskpassordet ved oppstart

Du bruker sannsynligvis et Bluetooth-tastatur. Diskpassordet kan ikke skrives inn fra et slikt ved oppstart, akkurat som du ikke kan bruke et Bluetooth-tastatur til å gå inn i BIOS på en PC. Bruk et tastatur med kabel eller en 2.4GHz-dongle. Se [Installere Omarchy](02-getting-started.md).

### Windows er borte fra oppstartsmenyen

Kjør `omarchy boot backend` for å se hvilken oppstartslaster du har. Med `systemd-boot` holder du `Space` inne mens datamaskinen starter for å vise menyen, og hvis Windows ikke står på listen, velger du Windows Boot Manager fra datamaskinens egen oppstartsmeny i stedet. Med `limine` kjører du `limine-scan` for å legge til Windows. Se [dobbeltoppstart](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows ber om en gjenopprettingsnøkkel for BitLocker

Det skjer når Windows med BitLocker startes fra oppstartsmenyen til Omarchy. Start det fra datamaskinens egen oppstartsmeny i stedet. Se [dobbeltoppstart](04-dual-boot-install.md#turning-bitlocker-back-on).

### Oppsett av Secure Boot mislykkes eller melder om en feil

Se [feilsøkingstabellen for Secure Boot](49-security.md#troubleshooting).

## Oppdateringer

### En oppdatering ødela systemet mitt

Rull tilbake til øyeblikksbildet som ble tatt rett før oppdateringen: se [øyeblikksbilder av systemet](48-system-snapshots.md). Hvis det ikke løser det, kjører du `omarchy debug`, velger _Upload log_ og deler lenken i #omarchy-help på [Discord](https://omarchy.org/discord). Som siste utvei setter `omarchy reinstall` tilbake hver standardpakke og -konfigurasjon, og overskriver dine egne konfigurasjonsendringer. Se [tilbakestilling til standardinnstillingene](44-dotfiles.md#resetting-to-the-defaults).

## Innlogging

### Passordet mitt avvises ved innlogging eller sudo

Du skrev det sannsynligvis feil ti ganger og ble låst ute. Utestengingen oppheves av seg selv etter to minutter.

Hvis du har en annen administratorkonto, trykker du `Ctrl + Alt + F2` for å logge inn på den i en tekstkonsoll og kjører `sudo faillock --reset --user <your-username>`. Ellers venter du til utestengingen er opphevet før du prøver igjen.

### Passordet mitt godtas, men jeg kommer tilbake til innloggingsskjermen

En ødelagt miljøfil for økten kan hindre skrivebordet i å starte selv når passordet ditt er riktig. Dette er spesielt verdt å sjekke etter at du har redigert `~/.config/uwsm/env.d/`.

Trykk `Ctrl + Alt + F2`, logg inn med ditt vanlige brukernavn og passord, og undersøk brukerloggen for gjeldende oppstart:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Se etter en feil som navngir en av miljøfilene dine, og flytt den filen ut av `env.d` før du prøver å logge inn igjen. Hvis feilen for eksempel navngir `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

En alvorlig feil mens en overstyring kjører, kan hindre skrivebordet i å starte. En tilbakerulling til et øyeblikksbilde av systemet lar disse filene i `/home` være som de er.

Når du kan logge inn, retter du den lagrede kopien før du flytter den tilbake. `bash -n` fanger opp syntaksfeil uten å kjøre filen. Hold en fungerende terminal åpen mens du tester endringer.

### Skrivebordet vil ikke starte, eller maskinen har for lite minne til det

Tiny er Omarchy med alt unntatt vindushåndtereren fjernet. Du får Hyprland med hurtigtastene dine og ekte vinduer, en liten statuslinje med arbeidsområdene, klokken og batteriet, og en liten starter på `Super + Space` som åpner apper og starter på nytt eller slår av. Topplinjen, paneler, varsler og animasjoner forblir av.

Du vil ha det i to tilfeller: som en vei tilbake inn når det fulle skrivebordet ikke kommer opp, eller for å kjøre en maskin med svært lite minne (en bærbar PC med 2 GB, en Raspberry Pi) eller en som skal gi alt minnet sitt til én jobb, som en lokal modell.

Slik kommer du inn for én oppstart, når skrivebordet er ødelagt:

1. Få opp oppstartsmenyen mens datamaskinen starter. På systemd-boot holder du `Space` inne. På Limine trykker du en hvilken som helst tast så snart den vises. (`omarchy boot backend` fortalte deg hvilken du har, den gang ting virket; hvis du ikke vet det, prøver du begge.)
2. På systemd-boot velger du _Tiny Omarchy_. På Limine trykker du `e` på Omarchy-oppføringen og legger til `omarchy.tiny` på slutten av kommandolinjen til kjernen.
3. Logg inn, åpne en terminal og rett det som er ødelagt. Neste oppstart er det fulle skrivebordet igjen.

Slik blir du i Tiny til du sier noe annet:

1. Åpne System-menyen (`Super + Escape`), hold `Ctrl` inne, og _Reboot_ blir til _Reboot into Tiny_. Eller kjør `omarchy system tiny on`.
2. For å komme tilbake kjører du `omarchy system tiny off`, som starter på nytt til det fulle skrivebordet.

`omarchy system tiny status` forteller deg hvilken du er i, og hvilken neste oppstart blir.

Noen få ting virker annerledes i Tiny, fordi delene som vanligvis gjør dem, ikke kjører:

- Låsing med `Super + Ctrl + L`, lukking av lokket eller hvilemodus logger deg ut til innloggingsskjermen. Ingenting låses når maskinen står ubrukt, men på en bærbar PC slår skjermen seg av etter ti minutter uten at du skriver eller flytter pekeren (rulling, klikking eller berøring alene teller ikke), og en hvilken som helst tast slår den på igjen. Videoer og spill holder den på.
- Det finnes ingen varsler.
- Wi-Fi og Bluetooth settes opp fra terminalen: `nmtui` for Wi-Fi, og `omarchy bluetooth start` for å slå på Bluetooth før du bruker `omarchy bluetooth`.
- Alt som ville ha vist en passordforespørsel, trenger `sudo` i en terminal i stedet.
- Temaer endres med `omarchy theme set`.

## Tastatur og skjerm

### Alle Super-hurtigtastene mine sluttet å virke

På noen bærbare PC-er fra ASUS ROG og TUF er `Fn + Super` en tastekombinasjon som er lett å overse, og som slår en fastvarelås for Windows-tasten av og på (ment for spilling, så du ikke forlater et spill ved et uhell). Ingenting på skjermen forteller deg at det skjedde. Mens låsen er på, sender Super ikke noe i det hele tatt, så hver Omarchy-hurtigtast som bruker Super, bare stopper, og det ser ut som om Hyprland er ødelagt.

Trykk `Fn + Super` én gang før du graver i `~/.config/hypr/`, og hvis det ikke bringer Super tilbake, trykker du den igjen, så du ikke lar låsen stå på. Dette er ikke Fn-lock, som bare endrer hva raden med F-taster gjør.

### Noen apper er for store eller for små på skjermen min

GTK- og X11-apper deler én skalering på tvers av alle skjermer. Med flere skjermer tilkoblet kan apper se små ut på den med høyest tetthet. Hvis apper er for store, sjekker du om det finnes en `GDK_SCALE`-overstyring i `~/.config/hypr/monitors.lua`. Velg en skalering for skjermen din i skjermpanelet (`Super + Ctrl + D`) og start de berørte appene på nytt. Se [skjermer](34-monitors.md#when-some-apps-come-out-oversized).

For Spotify kan du bruke `Ctrl + Minus` for å krympe brukergrensesnittet (og `Ctrl + Plus` for å gjøre det større).

## Maskinvare

### Virker all maskinvaren min?

Kjør `omarchy rollcall` i en terminal. Den sjekker tingene som pleier å mangle på ny eller uvanlig maskinvare, og sier bestått, mislyktes eller hoppet over for hver, med årsaken:

| Sjekk | Består når |
| --- | --- |
| `wifi` | Wi-Fi-adapteren har en driver og NetworkManager kan bruke den |
| `bluetooth` | Bluetooth-kontrolleren har en driver og er slått på |
| `audio-output` | Høyttalere eller hodetelefoner når fram til lydsystemet |
| `audio-input` | Den innebygde mikrofonen gjør det også (bærbare PC-er) |
| `panel` | Den innebygde skjermen er tilkoblet (bærbare PC-er) |
| `backlight` | Lysstyrken til den innebygde skjermen kan stilles inn (bærbare PC-er) |
| `touchpad` | Den innebygde styreflaten oppdages (bærbare PC-er) |
| `graphics` | Skrivebordet tegnes av GPU i stedet for CPU |
| `battery` | Batterilading og batterihelse kan leses |
| `services` | Ingen systemtjeneste har mislyktes |

Maskinvare maskinen din ikke har, hoppes over, og det gjør også en radio du slo av selv. Maskinvare som er der uten en driver som virker, er en feil.

Navngi sjekkene for å kjøre bare noen, som `omarchy rollcall wifi bluetooth`. Den endrer ingenting og trenger ikke noe passord.

Rapporten utelater alt personlig, som nettverksnavn, serienumre og brukernavnet ditt, så du kan lime den rett inn i en [sak på GitHub](https://github.com/omacom/omarchy/issues) eller #omarchy-help på Discord.

### Wi-Fi, Bluetooth, lyd eller styreflaten bare sluttet å virke

Før du starter på nytt, prøver du å starte den plagsomme delen på nytt for seg selv. _Update > Hardware_ i Omarchy-menyen (`Super + Space`) har Wi-Fi, Bluetooth, Audio og Trackpad, og å laste inn en av dem på nytt rydder opp i de fleste «det virket for fem minutter siden»-situasjonene: et Bluetooth-hodesett som ikke vil koble til igjen, en styreflate som ble død etter hvilemodus, lyd som forsvant da du koblet fra en skjerm.

### De eksterne høyttalerne mine spiller ikke

Sannsynligvis fordi de ikke er satt som primærutgang. Klikk på høyttalerikonet på høyre side av topplinjen, og det åpner volumpanelet der du kan velge utgangsenheten (og mikse volum per app også).

### Høyttalerne på den bærbare PC-en min høres feil ut

På noen bærbare PC-er bruker Omarchy automatisk en høyttalerjustering som korrigerer frekvensresponsen til de innebygde høyttalerne. `omarchy audio tuning status` forteller deg om en er aktiv på maskinen din, og `omarchy audio tuning off` slår den av hvis du heller vil høre høyttalerne ubehandlet.

### Hvilemodus eller dvalemodus virker ikke pålitelig

Ikke all maskinvare sover godt. Du kan skjule hvilemodus med `omarchy toggle suspend` og fjerne dvalemodus med `omarchy hibernation remove`. Se [strøm, hvile og dvale](37-system-sleep.md).

### Kameraet på Intel Mac-en min vises ikke

Fastvaren til det lastes ned når Mac-en har vært på nett. Se [FaceTime HD-kameraet](05-mac-support.md#the-facetime-hd-camera).

## Apper

### Godkjenningsforespørslene fra 1Password for SSH-agenten eller CLI vises ikke

Det er to mulige årsaker:

1. Maskinvareakselerasjon er av. For at den fyldige godkjenningsforespørselen skal vises, må _Settings > Advanced > Use Hardware Acceleration_ være slått på i 1Password. Dette krever en omstart for å begynne å virke.
2. Du har ikke startet 1Password siden du startet opp. Start det, og forespørslene vises.

![Avanserte innstillinger i 1Password med Use Hardware Acceleration krysset av](images/troubleshooting-1password.webp)
