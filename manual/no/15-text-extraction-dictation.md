# Tekstekstraksjon og diktering

To måter å få tekst uten å skrive den: hent den ut av alt på skjermen, eller snakk den inn.

### Tekstekstraksjon

Trykk `Super + Ctrl + Print Screen` for å velge et område på skjermen til tekstekstraksjon. Tesseract, en OCR-motor (tekstgjenkjenning) med åpen kildekode, konverterer deretter raskt det valgte området til tekst og legger det på utklippstavlen. Deretter trykker du bare `Super + V` for å lime inn. Den finnes også under _Trigger > Capture_ i Omarchy-menyen, sammen med resten av [fangstverktøyene](14-screenshots-recording.md).

Dette er svært nyttig for å hente adresser ut av bildebunntekster eller telefonnumre som er innebygd i overskrifter på nettsteder.

![En varsling som bekrefter at tekst fra det valgte området ble kopiert til utklippstavlen](images/text-extraction.webp)

### Diktering

Hold nede `Right Alt` og snakk, så vises den dikterte teksten i det fokuserte inndatafeltet. Eller trykk `Alt + Space` for å starte diktering og igjen for å stoppe.

Fire dikteringsbackends (programmene som gjør transkriberingen) støttes, og de samme hurtigtastene fungerer med alle. Velg én gjennom _Setup > Dictation > Engine_ i Omarchy-menyen. Når du velger en backend, installeres den om nødvendig og gjøres til standard for diktering.

| Backend | Slik fungerer den | Innstillinger |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standard på ferske installasjoner på alle andre språk, med skybehandling uten nedlasting av offline-modeller | Dets eget innstillingsvindu, der du velger sky- eller lokal behandling. Den holdes oppdatert av `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Standard på ferske installasjoner på arabisk, kinesisk, nederlandsk, engelsk, fransk, tysk, gresk, italiensk, japansk, koreansk, polsk, portugisisk, spansk og vietnamesisk, og den hører selv hvilket av dem du snakker. Kjører helt på maskinen din, uten konto eller bakgrunnstjeneste. En nedlasting på 430MB, pluss omtrent 440MB på Intel Panther Lake, der den kjører på NPU-en. Den tar også bort «eh»-er og falske starter | Ingenting å sette opp. Den skriver alt på én gang når du stopper, eller mens du snakker med _Setup > Dictation > Live_. List opp navn og begreper den tar feil av under _Setup > Dictation > Words_, ett per linje. Mens den lytter, settes musikk og videoer på pause, et mikrofonikon vises i topplinjen, og en glød følger stemmen din langs bunnen av vinduet |
| [Voxtype](https://voxtype.io/) | Kjører på maskinen din. Laster en grunnleggende engelsk modell som tar 150MB | Endre modellen med `voxtype setup model`, og andre innstillinger i `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Kjører på maskinen din. Laster ned talemodellen sin under oppsettet og kjører som brukertjenesten `hex.service` | Åpne vinduet fra skuffikonet i topplinjen eller ved å kjøre `hex` for å endre modellen og andre innstillinger |

Kjør `omarchy default dictation` for å se hvilken som er valgt.

Noen ting du bør vite om tastene:

- `Right Alt` starter også diktering når den brukes sammen med en annen modifikator, så bruk `Left Alt` for hurtigtaster som trenger Alt.
- På tastaturoppsett der `Right Alt` er AltGr, også når et slikt oppsett er ett du bytter til, holder du den nede alene et øyeblikk for å diktere. AltGr trykket sammen med en annen tast skriver fortsatt tegnet sitt.
- Å velge Superwhisper deaktiverer dens egen hold-nede-hurtigtast og setter dens egen veksletast til `Ctrl + Alt + Space`, slik at den holdes atskilt fra Omarchys opptakstaster. Superwhisper krever minst én egen opptakshurtigtast, og avbruddshurtigtasten forblir tilgjengelig. Ingen Superwhisper-konfigurasjon er nødvendig i `~/.config/hypr/`.
- Hvis du satte opp diktering før `Alt + Space` ble standarden, kan du fortsatt ha `F9` for push-to-talk eller `Super + Ctrl + X` for å veksle diktering. Agentpanelet bruker også `Super + Ctrl + X`. For å frigjøre disse tastene for apper og panelet fjerner du eventuelle eldre dikteringsbindinger under _Setup > Keyboard > Keybindings_.

For dine egne hurtigtaster og skript bruker du `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Den valgte backenden håndterer opptaket og transkripsjonen.

### Legge til en annen backend

Flere backends kan integreres uten å endre Omarchy:

- Sørg for en kjørbar fil med navnet `omarchy-dictation-<backend>` i `PATH` som godtar `start`, `stop` og `toggle` og returnerer raskt, med en status ulik null ved feil. `stop` må lykkes når leverandøren er inaktiv eller utilgjengelig.
- Sørg for `omarchy-install-dictation-<backend>` for oppsett; `omarchy default dictation <backend>` starter den. Den konfigurerer leverandøren og kaller `omarchy-dictation-use <backend>` etter vellykket oppsett, som stopper den forrige backenden og lagrer valget.
- Backend-navn bruker små bokstaver, sifre og bindestreker.
- Legg til et menyelement under `setup.dictation.engine` gjennom en Omarchy-menyutvidelse for å kalle den velgeren.
- Valgfri skrivebordsintegrasjon kan ligge i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
