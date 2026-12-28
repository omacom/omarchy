# Tekstekstraksjon og diktering

To måter å få tak i tekst uten å skrive den: hent den ut fra hva som helst på skjermen, eller si den høyt.

### Tekstekstraksjon

Trykk `Super + Ctrl + Print Screen` for å velge et område på skjermen for tekstekstraksjon. Tesseract, en OCR-motor (tekstgjenkjenning) med åpen kildekode, konverterer deretter raskt det valgte området til tekst og legger den på utklippstavlen. Så trykker du bare `Super + V` for å lime inn. Den finnes også under _Trigger > Capture_ i Omarchy-menyen, sammen med resten av [opptaksverktøyene](14-screenshots-recording.md).

Dette er svært nyttig for å hente adresser fra bildebunnetekster eller telefonnumre som er innebygd i overskrifter på nettsider.

![En varsling som bekrefter at tekst fra det valgte området ble kopiert til utklippstavlen](images/text-extraction.webp)

### Diktering

Hold nede `Right Alt` og snakk, så vises den dikterte teksten i det fokuserte inndatafeltet når du slipper. Eller trykk `Alt + Space` for å starte diktering og igjen for å stoppe.

Fire dikteringsbakender (programmene som gjør transkriberingen) støttes, og de samme hurtigtastene fungerer med alle sammen. Velg én gjennom _Setup > Defaults > Dictation_ i Omarchy-menyen. Når du velger en bakende, installeres den om nødvendig og gjøres til standard for diktering.

| Bakende | Hvordan det fungerer | Innstillinger |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standard på ferske installasjoner, med skybehandling uten nedlastinger av frakoblede modeller | Eget innstillingsvindu, der du velger sky- eller lokal behandling. Den holdes oppdatert av `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Kjører helt på maskinen din, uten konto eller bakgrunnstjeneste. En nedlasting på 430MB, pluss omtrent 440MB på Intel Panther Lake, der den kjører på NPU-en. Fjerner også «um»-er og falske starter | Ingenting å sette opp. Mens den lytter, vises et mikrofonikon i topplinjen, og en glød følger stemmen din langs bunnen av vinduet |
| [Voxtype](https://voxtype.io/) | Kjører på maskinen din. Laster en grunnleggende engelsk modell som tar 150MB | Bytt modell med `voxtype setup model`, og andre innstillinger i `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Kjører på maskinen din. Laster ned talemodellen sin under oppsett og kjører som brukertjenesten `hex.service` | Åpne vinduet fra skuffikonet i topplinjen eller ved å kjøre `hex` for å bytte modell og andre innstillinger |

Kjør `omarchy default dictation` for å se hvilken som er valgt.

Noen ting du bør vite om tastene:

- `Right Alt` starter også diktering når den brukes sammen med en annen modifikator, så bruk `Left Alt` for hurtigtaster som trenger Alt.
- På tastaturoppsett der `Right Alt` er AltGr, inkludert når et slikt oppsett er et du bytter til, holder du den nede alene et øyeblikk for å diktere. AltGr trykket sammen med en annen tast skriver fortsatt tegnet sitt.
- Når du velger Superwhisper, deaktiveres dens egen holdehurtigtast, og dens egen vekslefunksjon settes til `Ctrl + Alt + Space`, slik at den holdes adskilt fra Omarchys opptakstaster. Superwhisper krever minst én egen opptakshurtigtast, og avbruddshurtigtasten forblir tilgjengelig. Ingen Superwhisper-konfigurasjon er nødvendig i `~/.config/hypr/`.
- Hvis du satte opp diktering før `Alt + Space` ble standarden, kan du fortsatt ha `F9` for å holde inne for å snakke eller `Super + Ctrl + X` for å veksle diktering. Agentpanelet bruker også `Super + Ctrl + X`. For å frigjøre disse tastene for apper og panelet, fjern eventuelle eldre dikteringsbindinger under _Setup > Keyboard > Keybindings_.

For dine egne hurtigtaster og skript bruker du `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Den valgte bakenden håndterer opptaket og transkriberingen.

### Legge til en annen bakende

Ytterligere bakender kan integreres uten å endre Omarchy:

- Sørg for en kjørbar fil med navnet `omarchy-dictation-<backend>` på `PATH` som godtar `start`, `stop` og `toggle` og returnerer raskt, med en status forskjellig fra null ved feil. `stop` må lykkes når leverandøren er inaktiv eller utilgjengelig.
- Sørg for `omarchy-install-dictation-<backend>` for oppsett; `omarchy default dictation <backend>` starter den. Den konfigurerer leverandøren og kaller `omarchy-dictation-use <backend>` etter vellykket oppsett, noe som stopper den forrige bakenden og lagrer valget.
- Bakendenavn bruker små bokstaver, sifre og bindestreker.
- Legg til en menyoppføring i Defaults gjennom en Omarchy-menyutvidelse for å kalle opp den velgeren.
- Valgfri skrivebordsintegrasjon kan ligge i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
