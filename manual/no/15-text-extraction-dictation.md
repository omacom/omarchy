# Tekstuthenting og diktering

To måter å skaffe tekst uten å skrive den: hent den ut av hva som helst på skjermen, eller snakk den inn.

### Tekstuthenting

Trykk `Super + Ctrl + Print Screen` for å velge et område på skjermen for tekstuthenting. Tesseract, en OCR-motor (tekstgjenkjenning) med åpen kildekode, konverterer deretter raskt det valgte området til tekst og legger den på utklippstavlen. Deretter trykker du bare `Super + V` for å lime inn. Den finnes også under _Trigger > Capture_ i Omarchy-menyen, sammen med resten av [opptaksverktøyene](14-screenshots-recording.md).

Dette er svært nyttig for å hente adresser ut av bildebunntekster eller telefonnumre innebygd i overskrifter på nettsider.

![Et varsel som bekrefter at tekst fra det valgte området ble kopiert til utklippstavlen](images/text-extraction.webp)

### Diktering

Hold nede `Right Alt` og snakk, så vises den dikterte teksten i det fokuserte inndatafeltet når du slipper. Eller trykk `Alt + Space` for å starte diktering og igjen for å stoppe.

Tre dikteringsbackender (programmene som transkriberer) støttes, og de samme hurtigtastene fungerer med alle. Velg én via _Setup > Defaults > Dictation_ i Omarchy-menyen. Når du velger en backend, installeres den om nødvendig og gjøres til standard for diktering.

| Backend | Hvordan den fungerer | Innstillinger |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standard på ferske installasjoner, bruker skybehandling uten nedlasting av frakoblede modeller | Eget innstillingsvindu, der du velger sky- eller lokal behandling. Den holdes oppdatert av `omarchy update` |
| [Voxtype](https://voxtype.io/) | Kjører på maskinen din. Laster en grunnleggende engelsk modell som tar 150MB | Endre modellen med `voxtype setup model`, og andre innstillinger i `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Kjører på maskinen din. Laster ned talemodellen sin under oppsett og kjører som brukertjenesten `hex.service` | Åpne vinduet fra brettikonet i topplinjen eller ved å kjøre `hex` for å endre modellen og andre innstillinger |

Kjør `omarchy default dictation` for å se hvilken som er valgt.

Noen ting å vite om tastene:

- `Right Alt` starter også diktering når den brukes sammen med en annen modifikator, så bruk `Left Alt` for hurtigtaster som trenger Alt.
- På tastaturoppsett der `Right Alt` er AltGr, inkludert når et slikt oppsett er ett du bytter til, holder du den nede alene et øyeblikk for å diktere. AltGr trykket sammen med en annen tast skriver fortsatt tegnet sitt.
- Når du velger Superwhisper, deaktiveres dens egen hold-hurtigtast og dens egen veksletast settes til `Ctrl + Alt + Space`, slik at den holdes atskilt fra Omarchys opptakstaster. Superwhisper krever minst én egen opptakshurtigtast, og avbruddshurtigtasten forblir tilgjengelig. Ingen Superwhisper-konfigurasjon er nødvendig i `~/.config/hypr/`.
- Hvis du satte opp diktering før `Alt + Space` ble standarden, kan du fortsatt ha `F9` for trykk-og-snakk eller `Super + Ctrl + X` for å veksle diktering. Agentpanelet bruker også `Super + Ctrl + X`. For å frigjøre disse tastene for apper og panelet, fjern eventuelle eldre dikteringsbindinger under _Setup > Keyboard > Keybindings_.

For egne hurtigtaster og skript bruker du `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Den valgte backenden håndterer opptaket og transkripsjonen.

### Legge til en annen backend

Ytterligere backender kan integreres uten å endre Omarchy:

- Sørg for en kjørbar fil ved navn `omarchy-dictation-<backend>` på `PATH` som godtar `start`, `stop` og `toggle` og returnerer raskt, med en annen status enn null ved feil. `stop` må lykkes når tilbyderen er inaktiv eller utilgjengelig.
- Sørg for `omarchy-install-dictation-<backend>` for oppsett; `omarchy default dictation <backend>` starter den. Den konfigurerer tilbyderen og kaller `omarchy-dictation-use <backend>` etter vellykket oppsett, som stopper den forrige backenden og lagrer valget.
- Backendnavn bruker små bokstaver, sifre og bindestreker.
- Legg til en oppføring i Defaults-menyen via en Omarchy-menyutvidelse for å kalle den velgeren.
- Valgfri skrivebordsintegrasjon kan ligge i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
