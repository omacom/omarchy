# Tekstuttrekk og diktering

To måter å få tak i tekst uten å skrive den: trekk den ut av hva som helst på skjermen, eller si den.

### Tekstuttrekk

Trykk `Super + Ctrl + Print Screen` for å velge et område på skjermen til tekstuttrekk. Tesseract, en OCR-motor (tekstopptjenning) med åpen kildekode, gjør deretter raskt om utvalget til tekst og legger det på utklippstavlen. Så trykker du bare `Super + V` for å lime inn. Det ligger også under _Trigger > Capture_ i Omarchy-menyen, sammen med resten av [opptaksverktøyene](14-screenshots-recording.md).

Dette er svært nyttig for å hente adresser ut av bildebunntekster eller telefonnumre som er bygget inn i overskrifter på nettsteder.

![Et varsel som bekrefter at tekst fra utvalget ble kopiert til utklippstavlen](images/text-extraction.webp)

### Diktering

Hold inne `Right Alt` og snakk, så dukker den dikterte teksten opp i det fokuserte inndatafeltet. Eller trykk `Alt + Space` for å starte diktering, og igjen for å stoppe.

Fire dikteringsbackender (programmene som gjør transkriberingen) støttes, og de samme hurtigtastene fungerer med alle sammen. Velg én via _Setup > Defaults > Dictation_ i Omarchy-menyen. Når du velger en backend, installeres den om nødvendig og gjøres til standard for diktering.

| Backend | Slik fungerer den | Innstillinger |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standarden på nye installasjoner på alle andre språk, med skybehandling uten nedlasting av frakoblede modeller | Dens eget innstillingsvindu, der du velger skybehandling eller lokal behandling. Den holdes oppdatert av `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Standarden på nye installasjoner på arabisk, kinesisk, nederlandsk, engelsk, fransk, tysk, gresk, italiensk, japansk, koreansk, polsk, portugisisk, spansk og vietnamesisk, og den hører selv hvilket av dem du snakker. Kjører utelukkende på din egen maskin, uten konto eller bakgrunnstjeneste. En nedlasting på 430MB, pluss omtrent 440MB på Intel Panther Lake, der den kjører på NPU-en. Fjerner også «um»-er og falske starter | Ingenting å sette opp. Den skriver mens du snakker, eller alt på en gang når du stopper med `omarchy dictation live off`. Mens den lytter, settes musikk og videoer på pause, et mikrofonikon vises i toppbaren, og en glød følger stemmen din langs bunnen av vinduet |
| [Voxtype](https://voxtype.io/) | Kjører på din egen maskin. Laster en engelsk grunnmodell som tar 150MB | Bytt modell med `voxtype setup model`, og andre innstillinger i `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Kjører på din egen maskin. Laster ned talemodellen sin under oppsettet og kjører som brukertjenesten `hex.service` | Åpne vinduet dens fra statusfeltikonet i toppbaren eller ved å kjøre `hex` for å bytte modell og andre innstillinger |

Kjør `omarchy default dictation` for å se hvilken som er valgt.

Noen ting å vite om tastene:

- `Right Alt` starter også diktering når den brukes sammen med en annen modifikatortast, så bruk `Left Alt` for hurtigtaster som trenger Alt.
- På tastaturoppsett der `Right Alt` er AltGr, også når et slikt oppsett er ett du bytter til, holder du den inne alene et øyeblikk for å diktere. AltGr som trykkes sammen med en annen tast, skriver fortsatt tegnet sitt.
- Når du velger Superwhisper, deaktiveres dens egen hold-inne-hurtigtast, og dens egen veksletast settes til `Ctrl + Alt + Space`, slik at den holdes adskilt fra opptakstastene til Omarchy. Superwhisper krever minst én egen opptakshurtigtast, og avbruddshurtigtasten dens forblir tilgjengelig. Ingen Superwhisper-konfigurasjon trengs i `~/.config/hypr/`.
- Hvis du satte opp diktering før `Alt + Space` ble standarden, har du kanskje fortsatt `F9` for trykk-og-snakk eller `Super + Ctrl + X` for å veksle diktering. Agentpanelet bruker også `Super + Ctrl + X`. For å frigjøre disse tastene for apper og panelet fjerner du eventuelle eldre dikteringsbindinger under _Setup > Keyboard > Keybindings_.

For dine egne hurtigtaster og skript bruker du `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Den valgte backenden tar seg av opptaket og transkriberingen.

### Legge til en annen backend

Flere backender kan integreres uten å endre Omarchy:

- Sørg for en kjørbar fil med navnet `omarchy-dictation-<backend>` på `PATH` som godtar `start`, `stop` og `toggle` og returnerer raskt, med en status som ikke er null ved feil. `stop` må lykkes når leverandøren er inaktiv eller utilgjengelig.
- Sørg for `omarchy-install-dictation-<backend>` for oppsett; `omarchy default dictation <backend>` starter den. Den konfigurerer leverandøren og kaller `omarchy-dictation-use <backend>` etter vellykket oppsett, noe som stopper den forrige backenden og lagrer valget.
- Backend-navn bruker små bokstaver, sifre og bindestreker.
- Legg til en oppføring i Defaults-menyen via en Omarchy-menyutvidelse for å kalle opp den velgeren.
- Valgfri skrivebordsintegrasjon kan ligge i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
