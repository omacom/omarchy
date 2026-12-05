# Topplinjen

Den stripen langs toppen av skjermen din er Omarchy-linjen. Den er ikke en statuslinje som er boltet på, men en del av Omarchy-skallet, den ene Quickshell-prosessen som kjører lenge og også tegner menyen, varslene, OSD-popupene og låseskjermen. Derfor matcher den temaet perfekt med alt annet, og derfor åpner et panel seg øyeblikkelig i stedet for å starte en ny app.

Den er også den eneste delen av skrivebordet som alltid er på skjermen, så det er verdt å vite hva alle de små glyfene gjør.

## Hva som er på den som standard

Linjen har tre seksjoner. Til venstre sitter Omarchy-logoen (menystarteren) og arbeidsområdeindikatorene. I midten får du statusindikatorene, klokken, Elsewhen (en verdensklokke), været og et merke for Omarchy-oppdatering. Til høyre: systemtrayen, tastaturoppsettet (når mer enn ett oppsett eller én inndatametode er konfigurert), agenter, bluetooth, lyd, nettverk, skjerm og strøm.

Noen av dem dukker bare opp når de har noe å si. Tastaturoppsettet vises bare hvis du har konfigurert mer enn ett oppsett eller én inndatametode. Oppdateringsmerket vises bare når en Omarchy-oppdatering venter. To widgeter til sitter til høyre og dukker bare opp når de er aktuelle: en kamera-widget mens webkameraet ditt er i bruk, med gamma, kontrast og metning for bildet, og en Shure MV7+-widget mens den mikrofonen er koblet til.

## Å klikke rundt

Nesten hver widget gjør noe ved venstre-, høyre- og midtklikk, og flere reagerer på rulling. Dette er delen folk går glipp av — høyre- og midtknappene er der mye av det gode skjuler seg.

| Widget | Venstre | Høyre | Midten / rull |
| --- | --- | --- | --- |
| Menu | Omarchy-menyen | Ny terminal | — |
| Workspaces | Fokuser det arbeidsområdet på denne skjermen | — | Rull: neste/forrige arbeidsområde |
| Clock | Kalender-popup | Bla gjennom etikettformatet i syklus | Midten: tidssonevelger |
| World clock | Verdensklokkepanel | Oppdater | Midten: oppdater |
| Weather | Værvarsel-popup | Fullt vær som et varsel | Midten: oppdater |
| Audio | Lydpanel | Demp | Midten: panel · rull: volum |
| Microphone | Demp mikrofonen | — | Midten: lydpanel · rull: inndatavolum |
| Network | Nettverkspanel | — | — |
| Bluetooth | Bluetooth-panel | Slå radioen av/på | — |
| Display | Skjermpanel | — | Rull: lysstyrke |
| Power | Strømpanel | Slå batteriprosenten av/på | — |
| Media | Spill av/pause | Popup for omslagsbilde | Midten: neste · rull: forrige/neste |
| Agents | Agentpanel | Start agenten din | Midten: oppdater bruk |
| Tray | Hold pekeren over for å vise skuffen | Høyreklikk på chevronen for å administrere | — |
| Omarchy update | Kjør oppdateringen | — | — |

Ikke alt i den tabellen er på linjen din rett ut av boksen. Media-widgeten (MPRIS now-playing, med et rullende spor og artist) og mikrofon-widgeten er begge innebygd, men av som standard — legg dem til hvis du vil ha dem, som beskrevet nedenfor.

## Panelene

Når du klikker på et ikon på linjen, åpnes et panel, som er en skikkelig popup med skyveknapper, lister og tastaturnavigasjon i stedet for et verktøytips. Hvert panel har også en hurtigtast, så du aldri trenger å sikte på en glyf på 16 piksler:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Slå det n-te panelet i høyre seksjon av/på |

Panelene er ikke avlesninger. Det er der du faktisk gjør tingen:

- **Audio** har en skyveknapp for hovedvolum, en velger for utdataenhet og en mikser per app, så du kan dempe den ene nettleserfanen uten å røre alt annet.
- **Network** skanner etter Wi-Fi, viser signalstyrke, kobler til og lar deg velge en DNS-leverandør.
- **Bluetooth** lister opp enhetene dine med tilkobling/frakobling og batterinivåer.
- **Power** viser batteriets ladning, størrelse og helse, tegner grafer over de siste 24 timene med batterinivå og tid på strøm (hold pekeren over en time for å se hva den brukte) sammen med tiden skjermen har vært på, viser hvor mye batteri den siste hvilemodusen brukte, begrenser lading for å skåne batteriet (med en engangspåfylling til 100 % for når du reiser), og bytter strømprofiler (den husker et separat valg for batteri og AC).
- **Display** viser én skjerm om gangen, med lysstyrke, tekststørrelse, skala, oppløsning og oppdateringsfrekvens. Med mer enn én skjerm viser et kart nedenfor dem alle i relative størrelser: dra én ved siden av en annen for å arrangere dem, høyreklikk på én for å rotere den, eller bytt hele oppsettet mellom Extend og Mirror. Se [skjermer](33-monitors.md) for den grundigere historien.
- **Clock** åpner et månedsrutenett med ISO-ukenumre og trinnvis bytte av måned.
- **World clock** har én rad per by, med været der og hvordan dagen går der. Søk finner småbyer like vel som tidssoner, så Fort Lauderdale er Fort Lauderdale og ikke New York. Hvis linjen øverst oppgir feil by, klikker du på den og sier hvor du er; velg et sted i en annen tidssone, og systemklokken flytter dit også, noe som er praktisk når du reiser. Hold pekeren over en by og klikk på personknappen for å si hvem som bor der — vanlige navn, eller `@` GitHub-brukernavn for å ta med ansiktene deres også.

Hvert panel tar imot tastaturet like vel som musen: piltastene flytter, Return aktiverer, Tab går videre til nabopanelet, og Escape lukker.

`Super + Ctrl + 1-9` teller paneler fra venstre mot høyre i høyre seksjon, og hopper over trayen siden den ikke har noe eget panel. Så tallet matcher ikonet du ville pekt på.

### Tailscale and Dropbox

To widgeter til dukker opp på linjen først når du installerer den tilhørende tjenesten fra **Install → Service**, og begge er verdt å kjenne til fordi de gjør mer enn å rapportere status.

**Tailscale**-panelet kobler tailnet-et til og fra, bytter mellom kontoer og velger en exit node (både dine egne maskiner og Mullvad-regioner dukker opp i den listen). Det blar også gjennom maskinene dine — og med én valgt sender `s` filer til den over Taildrop, som er den raskeste måten å flytte en fil til telefonen eller en annen bærbar PC på. `c` kopierer maskinens IP, `n` navnet dens og `d` det fulle DNS-navnet dens. Det er en sendeknapp på hver maskinrad også, hvis du heller vil klikke. Det samme fra terminalen er `omarchy tailscale send <machine> [file...]`.

**Dropbox**-panelet håndterer innlogging, viser hvor mye lagringsplass du har brukt, og lister opp nylig synkroniserte filer.

Hvis du fjerner en av tjenestene, forsvinner widgeten dens fra linjen igjen.

## Indikatorer

Den lille klyngen i midten er indikator-widgeten. Dette er statusglyfer for moduser du har slått på: ikke forstyrr, nattlys, en [påminnelse](09-reminders.md) i kø, en aktiv skjermopptaking og hold deg våken, pluss røde advarsler mens passordløs sudo eller [passordløs innlogging](48-security.md#passwordless-login) er på. De lyser opp når modusen er aktiv og holder seg ellers unna — hold pekeren like ved siden av dem, der de inaktive ville sittet, for å kikke på dem. Når du klikker på en indikator, slås den modusen av eller på. Én til er kun status: en ekstern økt lyser rødt mens noen er koblet til denne maskinen gjennom gliff.

Hvis du heller vil at de alltid skal være synlige, setter du `alwaysShow` til `true` på widgeten. Og hvis du bare bryr deg om noen av dem, lister du opp dem du vil ha i `items`: `["Dnd", "Reminder", "NightLight"]`. Du kan ha mer enn én indikator-widget, så ulike seksjoner kan vise ulike delmengder.

## Flytte rundt på linjen

Linjen konfigurerer seg selv. Du trenger ikke å åpne en konfigurasjonsfil for å flytte på ting.

Ta tak i et tomt område på linjen rundt midten og dra det mot en annen skjermkant, så flytter linjen seg dit — venstre, høyre, topp eller bunn fungerer alle, og hver widget tilpasser seg (vertikale linjer faller tilbake til kompakte former med kun ikoner). Et klikk-og-hold starter den samme dragingen. Dobbeltklikk med venstre knapp på det samme tomme området for å bla gjennom bakgrunnen til linjen fra klar til glassaktig til ugjennomsiktig. Og dra en hvilken som helst widget for å endre rekkefølgen på den eller kaste den inn i en annen seksjon; de andre widgetene glir fra hverandre for å gi plass der den vil lande.

Midten av linjen er en boks: det som er i den, forblir sentrert som én gruppe, og widgetene på hver side av den henger på kantene dens. Mens du drar en widget, vises boksen som en omrisslinje, eller en linje tvers over linjen når den er tom, og du kan slippe inn i den eller ved siden av den. Når et slipp ville landet i boksen, vokser boksen for å ta widgeten inn.

En widget du vil ha i nærheten, men ikke alltid i syne, kan legges i skuffen til trayen: dra den på trayen, så åpner skuffen seg for å ta imot den. Den sitter der etter appikonene, dukker opp hver gang skuffen gjør det, og holder skuffen sin åpen mens panelet dens er oppe. Dra den tilbake ut på linjen for å sette den tilbake.

Hvis du heller vil velge fra en meny, har **Appearance → Menu Bar** posisjonen, og **Bar Background** velger hvordan linjen tegnes: **Opaque Bar**, **Glassy Bar** (gjennomsiktig, med det som er bak den, uskarpt) eller **Clear Bar**.

De samme tingene har kommandoer, som er det du vil ha for et [dotfiles](31-dotfiles.md)-oppsett:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

For å legge til eller fjerne en widget helt bruker du plugin-kommandoene. `omarchy plugin list` skriver ut hver widget skallet kjenner til, med id-en dens, og deretter:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Å skjule linjen

`Super + Shift + Space` slår linjen av og på igjen uten å drepe skallet — paneler og hurtigtaster fungerer fortsatt, du får bare pikslene tilbake. Den er også i menyen under **Appearance → Menu Bar → Hide Bar**.

## Konfigurasjonsfilen

Alt sammen er lagret i `~/.config/omarchy/shell.json`, under `bar`-nøkkelen. Her er en trimmet versjon:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Hver widget er én oppføring i ett av de fem layout-arrayene, og innstillingene dens sitter innebygd på den oppføringen — det er ingen separat innstillingsfil og ikke noe `config`-underobjekt. Klokkens `format`, `formatAlt` (det høyreklikk blar til) og `verticalFormat` bor alle rett der på `{ "id": "omarchy.clock" }`.

`center` er boksen midt på linjen: alt i den sentreres på skjermen som én gruppe. `centerBegin` og `centerEnd` henger på hver sin side av boksen, som er hvordan klokken forblir midt i sentrum selv når været og oppdateringsmerket kommer og går. Sett mer enn én widget i `center`, og de sentreres sammen; la den være tom, og `centerBegin` og `centerEnd` møtes midt på linjen.

Én regel verdt å internalisere: **når du først har din egen `shell.json`, er den kanonisk**. Inntil du tilpasser noe som helst, leser skallet Omarchy sin standardfil. I det øyeblikket du drar en widget, kjører `omarchy bar` eller redigerer filen selv, eier du den — det finnes ingen dyp sammenslåing, så nye standardwidgeter i fremtidige Omarchy-utgivelser dukker ikke opp på linjen din automatisk. `omarchy bar defaults` setter det medfølgende oppsettet tilbake når som helst du vil ha en ren tavle.

Den samme filen inneholder også inaktivitetstidene dine på øverste nivå, utenfor `bar`-nøkkelen: `idle.screensaver` og `idle.lock`, begge i sekunder siden du ble inaktiv. Så standard skjermspareren slår inn ved 150 sekunder og låsen ved 300.
