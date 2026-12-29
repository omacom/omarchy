# Tekstuttrekk og diktering

To måter å skaffe tekst uten å skrive den: trekk den ut av hva som helst på skjermen, eller tal den inn.

### Tekstuttrekk

Trykk `Super + Ctrl + Print Screen` for å velge et område på skjermen for tekstuttrekk. Tesseract, en OCR-motor (tekståtgjenkjenning) med åpen kildekode, konverterer deretter raskt det valgte området til tekst og legger det på utklippstavlen. Deretter trykker du bare `Super + V` for å lime inn. Det finnes også under _Trigger > Capture_ i Omarchy-menyen, sammen med resten av [opptaksverktøyene](14-screenshots-recording.md).

Dette er svært nyttig for å hente adresser ut av bildebunntekster eller telefonnumre som er lagt inn i overskrifter på nettsteder.

![En varsling som bekrefter at tekst fra det valgte området ble kopiert til utklippstavlen](images/text-extraction.webp)

### Diktering

Hold `Right Alt` nede og snakk, så vises den dikterte teksten i det fokuserte inntastingsfeltet. Eller trykk `Alt + Space` for å starte diktering, og igjen for å stoppe.

Fire dikteringsmotorer (programmene som utfører transkripsjonen) støttes, og de samme hurtigtastene fungerer med hver eneste én. Velg én via _Setup > Defaults > Dictation_ i Omarchy-menyen. Når du velger en motor, installeres den om nødvendig og gjøres til standard for diktering.

| Motor | Hvordan den fungerer | Innstillinger |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standard på ferske installasjoner på alle andre språk, med skybehandling uten nedlasting av frakoblede modeller | Et eget innstillingsvindu, der du velger skybehandling eller lokal behandling. Den holdes oppdatert av `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Standard på ferske installasjoner på arabisk, kinesisk, nederlandsk, engelsk, fransk, tysk, gresk, italiensk, japansk, koreansk, polsk, portugisisk, spansk og vietnamesisk, og den hører selv hvilket av dem du snakker. Kjører utelukkende på din egen maskin, uten konto eller bakgrunnstjeneste. En nedlasting på 430MB, pluss om lag 440MB på Intel Panther Lake, der den kjører på NPU-en. Fjerner også «um»-er og falske starter | Ingenting å sette opp. Den skriver ved hver pause mens du snakker. Mens den lytter, settes musikk og videoer på pause, et mikrofonikon vises i topplinjen, og et skjær følger stemmen din langs bunnen av vinduet |
| [Voxtype](https://voxtype.io/) | Kjører på din egen maskin. Laster en grunnleggende engelsk modell som tar 150MB | Endre modellen med `voxtype setup model`, og andre innstillinger i `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Kjører på din egen maskin. Laster ned talemodellen sin under oppsettet og kjører som brukertjenesten `hex.service` | Åpne vinduet dens fra skuffikonet i topplinjen eller ved å kjøre `hex` for å endre modellen og andre innstillinger |

Kjør `omarchy default dictation` for å se hvilken som er valgt.

Noen ting å vite om tastene:

- `Right Alt` starter også diktering når den brukes sammen med en annen modifikatortast, så bruk `Left Alt` for hurtigtaster som trenger Alt.
- På tastaturoppsett der `Right Alt` er AltGr, inkludert når et slikt oppsett er ett du bytter til, holder du den nede alene et øyeblikk for å diktere. AltGr trykket sammen med en annen tast skriver fortsatt tegnet sitt.
- Når du velger Superwhisper, deaktiveres dens egen hold-nede-hurtigtast, og dens egen veksletast settes til `Ctrl + Alt + Space`, slik at den holdes atskilt fra opptakstastene til Omarchy. Superwhisper krever minst én egen opptakshurtigtast, og avbruddshurtigtasten dens forblir tilgjengelig. Ingen Superwhisper-konfigurasjon er nødvendig i `~/.config/hypr/`.
- Hvis du satte opp diktering før `Alt + Space` ble standarden, kan du fortsatt ha `F9` for push-to-talk eller `Super + Ctrl + X` for å veksle diktering. Agentpanelet bruker også `Super + Ctrl + X`. For å frigjøre disse tastene for apper og panelet fjerner du eventuelle eldre dikteringsbindinger under _Setup > Keyboard > Keybindings_.

For dine egne hurtigtaster og skript bruker du `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Den valgte motoren håndterer opptaket og transkripsjonen.

### Legge til en annen motor

Flere motorer kan integreres uten å endre Omarchy:

- Sørg for en kjørbar fil ved navn `omarchy-dictation-<backend>` på `PATH` som godtar `start`, `stop` og `toggle` og returnerer straks, med en status som ikke er null ved feil. `stop` må lykkes når leverandøren er inaktiv eller utilgjengelig.
- Sørg for `omarchy-install-dictation-<backend>` for oppsett; `omarchy default dictation <backend>` starter den. Den konfigurerer leverandøren og kaller `omarchy-dictation-use <backend>` etter vellykket oppsett, noe som stopper den forrige motoren og lagrer valget.
- Motornavn bruker små bokstaver, sifre og bindestreker.
- Legg til en menyoppføring i Defaults via en menyutvidelse for Omarchy for å kalle opp den velgeren.
- Valgfri skrivebordsintegrasjon kan ligge i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
