# Tekstuttrekk og diktering

To måter å få tak i tekst uten å skrive den på: hent den ut fra hva som helst på skjermen, eller si den høyt.

### Tekstuttrekk

Trykk `Super + Ctrl + Print Screen` for å velge et område på skjermen til tekstuttrekk. Tesseract, en OCR-motor (tekstgjenkjenning) med åpen kildekode, gjør deretter raskt det valgte området om til tekst og legger den på utklippstavlen. Så trykker du bare `Super + V` for å lime inn. Den finnes også under _Trigger > Capture_ i Omarchy-menyen, sammen med resten av [opptaksverktøyene](14-screenshots-recording.md).

Dette er svært nyttig når du skal hente adresser ut av bunntekster i bilder eller telefonnumre som ligger innebygd i overskrifter på nettsteder.

![Et varsel som bekrefter at tekst fra det valgte området ble kopiert til utklippstavlen](images/text-extraction.webp)

### Diktering

Hold nede `Right Alt` og snakk, så dukker den dikterte teksten opp i det fokuserte inndatafeltet når du slipper. Eller trykk `Alt + Space` for å starte diktering, og igjen for å stoppe.

Fire dikteringsbackender (programmene som gjør transkriberingen) støttes, og de samme hurtigtastene fungerer med alle sammen. Velg én via _Setup > Defaults > Dictation_ i Omarchy-menyen. Når du velger en backend, installeres den om nødvendig og settes som standard for diktering.

| Backend | Slik fungerer den | Innstillinger |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standard på nye installasjoner på alle andre språk, med skybehandling uten nedlasting av frakoblede modeller | Eget innstillingsvindu, der du velger skybehandling eller lokal behandling. Den holdes oppdatert av `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Standard på nye installasjoner på arabisk, kinesisk, nederlandsk, engelsk, fransk, tysk, gresk, italiensk, japansk, koreansk, polsk, portugisisk, spansk og vietnamesisk, og den hører selv hvilket av dem du snakker. Kjører i sin helhet på maskinen din, uten konto eller bakgrunnstjeneste. En nedlasting på 430MB, pluss omtrent 440MB på Intel Panther Lake, der den kjører på NPU-en. Fjerner også «um»-er og falske starter | Ingenting å sette opp. Mens den lytter, settes musikk og videoer på pause, et mikrofonikon vises i topplinjen, og en glød følger stemmen din langs bunnen av vinduet |
| [Voxtype](https://voxtype.io/) | Kjører på maskinen din. Laster en grunnleggende engelsk modell som tar 150MB | Endre modellen med `voxtype setup model`, og andre innstillinger i `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Kjører på maskinen din. Laster ned talemodellen sin under oppsettet og kjører som brukertjenesten `hex.service` | Åpne vinduet fra systemstatusfeltikonet i topplinjen eller ved å kjøre `hex` for å endre modellen og andre innstillinger |

Kjør `omarchy default dictation` for å se hvilken som er valgt.

Noen ting du bør vite om tastene:

- `Right Alt` starter også diktering når den brukes sammen med en annen modifikasjonstast, så bruk `Left Alt` til hurtigtaster som trenger Alt.
- På tastaturoppsett der `Right Alt` er AltGr, også når et slikt oppsett er ett du bytter til, holder du den nede alene et øyeblikk for å diktere. AltGr trykket sammen med en annen tast skriver fortsatt tegnet sitt.
- Når du velger Superwhisper, deaktiveres dens egen hold-nede-hurtigtast, og dens egen veksletast settes til `Ctrl + Alt + Space`, slik at den holdes atskilt fra Omarchy sine opptakstaster. Superwhisper krever minst én egen opptakshurtigtast, og avbruddshurtigtasten forblir tilgjengelig. Ingen konfigurasjon av Superwhisper er nødvendig i `~/.config/hypr/`.
- Hvis du satte opp diktering før `Alt + Space` ble standarden, kan du fortsatt ha `F9` for trykk-og-snakk eller `Super + Ctrl + X` for å veksle diktering. Agentpanelet bruker også `Super + Ctrl + X`. For å frigjøre disse tastene til apper og panelet fjerner du eventuelle gamle dikteringsbindinger under _Setup > Keyboard > Keybindings_.

Til egne hurtigtaster og skript bruker du `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Den valgte backenden håndterer opptaket og transkriberingen.

### Legge til en annen backend

Flere backender kan integreres uten å endre Omarchy:

- Sørg for en kjørbar fil med navnet `omarchy-dictation-<backend>` på `PATH` som godtar `start`, `stop` og `toggle` og returnerer raskt, med en status ulik null ved feil. `stop` må lykkes når leverandøren er inaktiv eller utilgjengelig.
- Sørg for `omarchy-install-dictation-<backend>` til oppsett; `omarchy default dictation <backend>` starter den. Den konfigurerer leverandøren og kaller `omarchy-dictation-use <backend>` etter vellykket oppsett, som stopper den forrige backenden og lagrer valget.
- Backend-navn bruker små bokstaver, sifre og bindestreker.
- Legg til en menyoppføring i Defaults via en Omarchy-menyutvidelse for å kalle den velgeren.
- Valgfri skrivebordsintegrasjon kan ligge i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
