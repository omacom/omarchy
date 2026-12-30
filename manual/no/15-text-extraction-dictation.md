# Tekstekstraksjon og diktering

To måter å få tekst uten å skrive den på: hent den ut fra hva som helst på skjermen, eller si den.

### Tekstekstraksjon

Trykk `Super + Ctrl + Print Screen` for å velge et område på skjermen til tekstekstraksjon. Tesseract, en OCR-motor (tekstgjenkjenning) med åpen kildekode, gjør deretter raskt det valgte området om til tekst og legger den på utklippstavlen. Så trykker du bare `Super + V` for å lime inn. Du finner den også under _Trigger > Capture_ i Omarchy-menyen, sammen med resten av [opptaksverktøyene](14-screenshots-recording.md).

Dette er svært nyttig når du skal hente adresser ut av bunntekster i bilder eller telefonnumre som er bakt inn i overskrifter på nettsteder.

![En varsling som bekrefter at tekst fra det valgte området ble kopiert til utklippstavlen](images/text-extraction.webp)

### Diktering

Hold nede `Right Alt` og snakk, så vises den dikterte teksten i det fokuserte inndatafeltet. Eller trykk `Alt + Space` for å starte diktering, og igjen for å stoppe.

Fire dikteringsbakprogrammer (programmene som gjør transkriberingen) støttes, og de samme hurtigtastene fungerer med alle sammen. Velg ett via _Setup > Dictation > Engine_ i Omarchy-menyen. Når du velger et bakprogram, installeres det om nødvendig og gjøres til standard for diktering.

| Backend | Slik fungerer det | Innstillinger |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standardvalget ved ferske installasjoner på alle andre språk, med skybehandling uten nedlastinger av modeller for frakoblet bruk | Eget innstillingsvindu, der du velger skybehandling eller lokal behandling. Det holdes oppdatert av `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Standardvalget ved ferske installasjoner på arabisk, kinesisk, nederlandsk, engelsk, fransk, tysk, gresk, italiensk, japansk, koreansk, polsk, portugisisk, spansk og vietnamesisk, og det hører selv hvilket av dem du snakker. Kjører utelukkende på din egen maskin, uten konto eller bakgrunnstjeneste. En nedlasting på 430MB, pluss omtrent 440MB på Intel Panther Lake, der det kjører på NPU-en. Fjerner også «um»-er og falske starter | Ingenting å sette opp. Det skriver alt på én gang når du stopper, eller mens du snakker med _Setup > Dictation > Live_. Navn i vinduet du dikterer i, blir riktige, siden det leser vinduet mens du snakker, uten å lagre eller sende noe. Før opp andre navn og begreper det tar feil av, under _Setup > Dictation > Words_, ett per linje. Mens det lytter, settes musikk og videoer på pause, et mikrofonikon vises i topplinjen, og en glød følger stemmen din langs bunnen av vinduet |
| [Voxtype](https://voxtype.io/) | Kjører på din egen maskin. Laster en grunnleggende engelsk modell som tar 150MB | Endre modellen med `voxtype setup model`, og andre innstillinger i `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Kjører på din egen maskin. Laster ned talemodellen sin under oppsettet og kjører som brukertjenesten `hex.service` | Åpne vinduet fra skuffikonet i topplinjen eller ved å kjøre `hex` for å endre modellen og andre innstillinger |

Kjør `omarchy default dictation` for å se hvilket som er valgt.

Noen ting å vite om tastene:

- `Right Alt` starter også diktering når den brukes sammen med en annen modifikator, så bruk `Left Alt` til hurtigtaster som trenger Alt.
- På tastaturoppsett der `Right Alt` er AltGr, også når et slikt oppsett er ett du bytter til, holder du den nede alene et øyeblikk for å diktere. AltGr trykket sammen med en annen tast skriver fortsatt tegnet sitt.
- Når du velger Superwhisper, deaktiveres dens egen hold-hurtigtast, og dens egen veksletast settes til `Ctrl + Alt + Space`, slik at den holdes atskilt fra Omarchys opptakstaster. Superwhisper krever minst én egen opptakshurtigtast, og avbruddshurtigtasten forblir tilgjengelig. Ingen Superwhisper-konfigurasjon er nødvendig i `~/.config/hypr/`.
- Hvis du satte opp diktering før `Alt + Space` ble standarden, kan det hende du fortsatt har `F9` for push-to-talk eller `Super + Ctrl + X` for å veksle diktering. Agentpanelet bruker også `Super + Ctrl + X`. For å frigjøre disse tastene til apper og panelet fjerner du eventuelle gamle dikteringsbindinger under _Setup > Keyboard > Keybindings_.

Til egne hurtigtaster og skript bruker du `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Det valgte bakprogrammet håndterer opptaket og transkriberingen.

### Legge til et annet bakprogram

Flere bakprogrammer kan integreres uten å endre Omarchy:

- Sørg for en kjørbar fil ved navn `omarchy-dictation-<backend>` på `PATH` som godtar `start`, `stop` og `toggle` og returnerer raskt, med en status ulik null ved feil. `stop` må lykkes når leverandøren er inaktiv eller utilgjengelig.
- Sørg for `omarchy-install-dictation-<backend>` til oppsett; `omarchy default dictation <backend>` starter den. Den konfigurerer leverandøren og kaller `omarchy-dictation-use <backend>` etter vellykket oppsett, som stopper det forrige bakprogrammet og lagrer valget.
- Navn på bakprogrammer bruker små bokstaver, sifre og bindestreker.
- Legg til et menyelement under `setup.dictation.engine` via en Omarchy-menyutvidelse for å kalle den velgeren.
- Valgfri skrivebordsintegrasjon kan ligge i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
