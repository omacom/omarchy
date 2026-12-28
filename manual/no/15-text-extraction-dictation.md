# Tekstuttrekk og diktering

To måter å få tak i tekst uten å skrive den på: hent den ut av hva som helst på skjermen, eller snakk den inn.

### Tekstuttrekk

Trykk `Super + Ctrl + Print Screen` for å velge et område på skjermen for tekstuttrekk. Tesseract, en OCR-motor (tekstgjenkjenning) med åpen kildekode, konverterer deretter raskt utvalget til tekst og legger det på utklippstavlen. Så trykker du bare `Super + V` for å lime inn. Det ligger også under _Trigger > Capture_ i Omarchy-menyen, sammen med resten av [opptaksverktøyene](14-screenshots-recording.md).

Dette er svært nyttig for å hente adresser ut av bildebunntekster eller telefonnumre som er lagt inn i overskrifter på nettsteder.

![En varsling som bekrefter at tekst fra utvalget ble kopiert til utklippstavlen](images/text-extraction.webp)

### Diktering

Hold nede `Right Alt` og snakk, så vises den dikterte teksten i det fokuserte inndatafeltet når du slipper. Eller trykk `Alt + Space` for å starte diktering og igjen for å stoppe.

Fire dikteringsbackender (programmene som gjør transkriberingen) støttes, og de samme hurtigtastene fungerer med alle sammen. Velg én via _Setup > Defaults > Dictation_ i Omarchy-menyen. Når du velger en backend, installeres den om nødvendig og settes som standard for diktering.

| Backend | Slik fungerer det | Innstillinger |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standarden på nye installasjoner, med skybehandling uten nedlastinger av frakoblede modeller | Eget innstillingsvindu, der du velger sky- eller lokal behandling. Den holdes oppdatert av `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Kjører helt på maskinen din, uten konto eller bakgrunnstjeneste. En nedlasting på 420MB. Fjerner også «um»-er og falske starter, kun på engelsk | Ingenting å sette opp. Mens den lytter, vises et mikrofonikon i topplinjen, og en glød følger stemmen din langs bunnen av vinduet |
| [Voxtype](https://voxtype.io/) | Kjører på maskinen din. Laster en grunnleggende engelsk modell som tar 150MB | Bytt modell med `voxtype setup model`, og andre innstillinger i `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Kjører på maskinen din. Laster ned talemodellen sin under oppsettet og kjører som brukertjenesten `hex.service` | Åpne vinduet fra ikonet i systemstatusfeltet i topplinjen eller ved å kjøre `hex` for å bytte modell og andre innstillinger |

Kjør `omarchy default dictation` for å se hvilken som er valgt.

Noen ting du bør vite om tastene:

- `Right Alt` starter også diktering når den brukes sammen med en annen modifikatortast, så bruk `Left Alt` for hurtigtaster som trenger Alt.
- På tastaturoppsett der `Right Alt` er AltGr, også når et slikt oppsett er ett du bytter til, holder du den nede alene et øyeblikk for å diktere. AltGr trykket sammen med en annen tast skriver fortsatt tegnet sitt.
- Når du velger Superwhisper, deaktiveres dens egen hold-nede-hurtigtast, og dens egen veksletast settes til `Ctrl + Alt + Space`, slik at den holdes atskilt fra Omarchy sine opptakstaster. Superwhisper krever minst én egen opptakshurtigtast, og avbruddshurtigtasten forblir tilgjengelig. Ingen Superwhisper-konfigurasjon er nødvendig i `~/.config/hypr/`.
- Hvis du satte opp diktering før `Alt + Space` ble standarden, kan det hende du fortsatt har `F9` for trykk-og-snakk eller `Super + Ctrl + X` for å veksle diktering. Agentpanelet bruker også `Super + Ctrl + X`. For å frigjøre disse tastene for apper og panelet fjerner du eventuelle eldre dikteringsbindinger under _Setup > Keyboard > Keybindings_.

For egne hurtigtaster og skript bruker du `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Den valgte backenden håndterer opptaket og transkriberingen.

### Legge til en annen backend

Flere backender kan integreres uten å endre Omarchy:

- Sørg for en kjørbar fil med navnet `omarchy-dictation-<backend>` på `PATH` som godtar `start`, `stop` og `toggle` og returnerer raskt, med en status ulik null ved feil. `stop` må lykkes når leverandøren er inaktiv eller utilgjengelig.
- Sørg for `omarchy-install-dictation-<backend>` for oppsett; `omarchy default dictation <backend>` starter den. Den konfigurerer leverandøren og kaller `omarchy-dictation-use <backend>` etter vellykket oppsett, noe som stopper den forrige backenden og lagrer valget.
- Backendnavn bruker små bokstaver, sifre og bindestreker.
- Legg til et menyelement i Defaults via en Omarchy-menyutvidelse for å kalle opp den velgeren.
- Valgfri skrivebordsintegrasjon kan ligge i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
