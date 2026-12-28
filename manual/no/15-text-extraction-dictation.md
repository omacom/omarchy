# Tekstuttrekk og diktering

To måter å skaffe tekst uten å taste den på: hent den ut fra hva som helst på skjermen, eller si den.

### Tekstuttrekk

Trykk `Super + Ctrl + Print Screen` for å velge et område på skjermen til tekstuttrekk. Tesseract, en OCR-motor (tekstgjenkjenning) med åpen kildekode, gjør deretter raskt utvalget om til tekst og legger det på utklippstavlen. Så trykker du bare `Super + V` for å lime inn. Den finnes også under _Trigger > Capture_ i Omarchy-menyen, sammen med resten av [opptaksverktøyene](14-screenshots-recording.md).

Dette er svært nyttig når du vil hente adresser ut av bildebunntekster eller telefonnumre som er bygd inn i overskrifter på nettsteder.

![Et varsel som bekrefter at tekst fra utvalget ble kopiert til utklippstavlen](images/text-extraction.webp)

### Diktering

Hold nede `Right Alt` og snakk, så vises den dikterte teksten i det fokuserte inndatafeltet når du slipper. Eller trykk `Alt + Space` for å starte diktering og igjen for å stoppe.

Fire dikteringsbackender (programmene som står for transkriberingen) støttes, og de samme hurtigtastene fungerer med alle sammen. Velg en via _Setup > Defaults > Dictation_ i Omarchy-menyen. Når du velger en backend, installeres den om nødvendig og gjøres til standard for diktering.

| Backend | Slik fungerer den | Innstillinger |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standard på ferske installasjoner, med skybehandling uten nedlasting av frakoblede modeller | Dens eget innstillingsvindu, der du velger skybasert eller lokal behandling. Den holdes oppdatert av `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Kjører i sin helhet på maskinen din, uten konto eller bakgrunnstjeneste. En nedlasting på 430MB, pluss om lag 440MB på Intel Panther Lake, der den kjører på NPU-en. Fjerner også «eh»-er og avbrutte setningsstarter | Ingenting å sette opp. Mens den lytter, settes musikk og videoer på pause, et mikrofonikon vises i topplinjen og en glød følger stemmen din langs bunnen av vinduet |
| [Voxtype](https://voxtype.io/) | Kjører på maskinen din. Laster en engelsk grunnmodell som tar 150MB | Endre modellen med `voxtype setup model`, og andre innstillinger i `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Kjører på maskinen din. Laster ned talemodellen sin under oppsettet og kjører som brukertjenesten `hex.service` | Åpne vinduet dens fra ikonet i systemstatusfeltet i topplinjen eller ved å kjøre `hex` for å endre modellen og andre innstillinger |

Kjør `omarchy default dictation` for å se hvilken som er valgt.

Noen ting du bør vite om tastene:

- `Right Alt` starter også diktering når den brukes sammen med en annen modifikasjonstast, så bruk `Left Alt` til hurtigtaster som trenger Alt.
- På tastaturoppsett der `Right Alt` er AltGr, også når et slikt oppsett er ett du veksler til, holder du den nede alene et øyeblikk for å diktere. AltGr trykket sammen med en annen tast skriver fortsatt tegnet sitt.
- Når du velger Superwhisper, deaktiveres dens egen hold-nede-hurtigtast, og dens egen vekslehurtigtast settes til `Ctrl + Alt + Space`, slik at den holdes atskilt fra Omarchys opptakstaster. Superwhisper krever minst én opptakshurtigtast på egen hånd, og avbrytshurtigtasten dens forblir tilgjengelig. Ingen Superwhisper-konfigurasjon trengs i `~/.config/hypr/`.
- Hvis du satte opp diktering før `Alt + Space` ble standarden, kan du fortsatt ha `F9` til push-to-talk eller `Super + Ctrl + X` til å veksle diktering. Agentpanelet bruker også `Super + Ctrl + X`. For å frigjøre disse tastene til apper og panelet fjerner du eventuelle gamle dikteringsbindinger under _Setup > Keyboard > Keybindings_.

Til egne hurtigtaster og skript bruker du `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Den valgte backenden tar seg av opptaket og transkripsjonen.

### Legge til en annen backend

Flere backender kan integreres uten å endre Omarchy:

- Sørg for en kjørbar fil ved navn `omarchy-dictation-<backend>` på `PATH` som godtar `start`, `stop` og `toggle` og returnerer med en gang, med en status som ikke er null ved feil. `stop` må lykkes når leverandøren er inaktiv eller utilgjengelig.
- Sørg for `omarchy-install-dictation-<backend>` til oppsett; `omarchy default dictation <backend>` starter den. Den konfigurerer leverandøren og kaller `omarchy-dictation-use <backend>` etter vellykket oppsett, noe som stopper den forrige backenden og lagrer valget.
- Backend-navn bruker små bokstaver, sifre og bindestreker.
- Legg til et menyelement i Defaults via en Omarchy-menyutvidelse for å kalle den velgeren.
- Valgfri skrivebordsintegrasjon kan ligge i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
