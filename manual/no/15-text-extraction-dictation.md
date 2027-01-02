# Tekstuttrekk og diktering

To måter å få tekst uten å skrive den på: hent den ut av hva som helst på skjermen, eller si den høyt.

### Tekstuttrekk

Trykk `Super + Ctrl + Print Screen` for å velge et område på skjermen til tekstuttrekk. Tesseract, en OCR-motor (tekstgjenkjenning) med åpen kildekode, konverterer deretter raskt utvalget til tekst og legger det på utklippstavlen. Deretter trykker du bare `Super + V` for å lime inn. Den finnes også under _Utløser > Opptak_ i Omarchy-menyen, sammen med resten av [opptaksverktøyene](14-screenshots-recording.md).

Dette er svært nyttig når du skal hente adresser ut av bildebunntekster eller telefonnumre som er bygget inn i overskrifter på nettsteder.

![Et varsel som bekrefter at tekst fra utvalget ble kopiert til utklippstavlen](images/text-extraction.webp)

### Diktering

Hold nede `Right Alt` og snakk, så vises den dikterte teksten i det fokuserte inndatafeltet. Eller trykk `Alt + Space` for å starte diktering og igjen for å stoppe.

To dikteringsbackender (programmene som transkriberer) støttes, og de samme hurtigtastene fungerer med begge. Velg én via _Oppsett > Diktering > Motor_ i Omarchy-menyen. Når du velger en backend, installeres den ved behov og gjøres til standard for diktering.

| Backend | Slik fungerer den | Innstillinger |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Standarden på ferske installasjoner på alle andre språk, der et trykk på `Alt + Space` første gang installerer den (en nedlasting på 65MB). Bruker skybehandling uten nedlasting av frakoblede modeller | Eget innstillingsvindu, der du velger skybehandling eller lokal behandling. Den holdes oppdatert av `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Standarden på ferske installasjoner på arabisk, kinesisk, nederlandsk, engelsk, fransk, tysk, gresk, italiensk, japansk, koreansk, polsk, portugisisk, spansk og vietnamesisk, og den hører selv hvilket av dem du snakker. Kjører utelukkende på din egen maskin, uten konto eller bakgrunnstjeneste. En nedlasting på 430MB, pluss omtrent 440MB på Intel Panther Lake, der den kjører på NPU-en. Fjerner også «um»-er og falske starter | Ingenting å sette opp. Den skriver alt på én gang når du stopper, eller mens du snakker med _Oppsett > Diktering > Direkte_. Navn i vinduet du dikterer inn i, blir riktige, fordi den leser vinduet mens du snakker, uten å lagre eller sende noe. Før opp andre navn og begreper den tar feil av under _Oppsett > Diktering > Ord_, ett per linje. Mens den lytter, settes musikk og videoer på pause, et mikrofonikon vises i topplinjen, og et lysglimt følger stemmen din langs bunnen av vinduet |

Kjør `omarchy default dictation` for å se hvilken som er valgt.

Noen ting du bør vite om tastene:

- `Right Alt` starter også diktering når den brukes sammen med en annen modifikator, så bruk `Left Alt` til hurtigtaster som trenger Alt.
- På tastaturoppsett der `Right Alt` er AltGr, også når et slikt oppsett er ett du bytter til, holder du den nede alene et øyeblikk for å diktere. AltGr trykket sammen med en annen tast skriver fortsatt tegnet sitt.
- Når du velger Superwhisper, deaktiveres dens egen hold-nede-hurtigtast, og dens egen veksletast settes til `Ctrl + Alt + Space`, slik at den holdes adskilt fra Omarchy sine opptakstaster. Superwhisper krever minst én egen opptakshurtigtast, og avbruddshurtigtasten forblir tilgjengelig. Ingen Superwhisper-konfigurasjon trengs i `~/.config/hypr/`.
- Hvis du satte opp diktering før `Alt + Space` ble standarden, har du kanskje fortsatt `F9` til push-to-talk eller `Super + Ctrl + X` til å veksle diktering. Agentpanelet bruker også `Super + Ctrl + X`. For å frigjøre disse tastene til apper og panelet fjerner du eventuelle gamle dikteringsbindinger under _Oppsett > Tastatur > Tastebindinger_.

Til egne hurtigtaster og skript bruker du `omarchy dictation start`, `omarchy dictation stop` og `omarchy dictation toggle`. Den valgte backenden håndterer opptaket og transkripsjonen.

### Slik legger du til en annen backend

Flere backender kan integreres uten å endre Omarchy:

- Sørg for en kjørbar fil med navnet `omarchy-dictation-<backend>` på `PATH` som godtar `start`, `stop` og `toggle` og returnerer raskt, med en status ulik null ved feil. `stop` må lykkes når leverandøren er inaktiv eller utilgjengelig.
- Sørg for `omarchy-install-dictation-<backend>` til oppsett; `omarchy default dictation <backend>` starter den. Den konfigurerer leverandøren og kaller `omarchy-dictation-use <backend>` etter vellykket oppsett, noe som stopper den forrige backenden og lagrer valget.
- Backend-navn bruker små bokstaver, sifre og bindestreker.
- Legg til et menyelement under `setup.dictation.engine` via en Omarchy-menyutvidelse for å kalle den velgeren.
- Valgfri skrivebordsintegrasjon kan ligge i `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
