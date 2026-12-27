# Topplinjen

Stripen langs toppen av skjermen din er topplinjen. Den viser arbeidsområdene dine, klokken og tilstanden for lyd, nettverk, batteri og resten, og hvert ikon på den åpner et panel der du endrer disse tingene. Det er den ene delen av skrivebordet som alltid er på skjermen, så det er verdt å vite hva alle de små symbolene gjør.

Topplinjen er en del av Omarchy-skallet, det ene programmet som også tegner menyen, varslene, popupene for volum og lysstyrke og låseskjermen. Derfor passer den perfekt i temaet sammen med alt annet, og derfor åpnes et panel øyeblikkelig i stedet for å starte en ny app.

## Hva som er der som standard

Topplinjen har tre seksjoner:

- **Venstre:** Omarchy-logoen (som åpner Omarchy-menyen) og arbeidsområdeindikatorene.
- **Midten:** status[indikatorene](#indicators), klokken, Elsewhen (en verdensklokke), været og et merke for Omarchy-oppdatering.
- **Høyre:** systemkurven (ikoner fra apper som kjører), tastaturoppsettet, agenter, bluetooth, lyd, nettverk, skjerm og strøm.

![Venstre del av topplinjen: Omarchy-logoen og arbeidsområdenumrene](images/top-bar-left.webp)
![Midten av topplinjen: statusindikatorer, klokken, verdensklokken og været](images/top-bar-center.webp)

![Høyre del av topplinjen: systemkurven, deretter agenter, bluetooth, lyd, skjerm, nettverk og strøm](images/top-bar-right.webp)

Noen av dem vises bare når de har noe å si:

- Tastaturoppsettet vises bare hvis du har konfigurert mer enn ett oppsett eller én inndatametode.
- Oppdateringsmerket vises bare når det venter en Omarchy-oppdatering.
- En kamerawidget vises til høyre mens webkameraet ditt er i bruk, med gamma, kontrast og metning for bildet ditt.
- En Shure MV7+-widget vises til høyre mens den mikrofonen er koblet til.

## Å klikke rundt

Nesten hver widget gjør noe ved venstre-, høyre- og midtklikk, og flere reagerer på rulling. Dette er delen folk går glipp av: høyre- og midtknappene er der mye av det gode skjuler seg.

| Widget | Venstre | Høyre | Midten / rulling |
| --- | --- | --- | --- |
| Meny | Omarchy-meny | Ny terminal | — |
| Arbeidsområder | Fokuser det arbeidsområdet på denne skjermen | — | Rull: neste/forrige arbeidsområde |
| Klokke | Popup med kalender | Veksle mellom etikettformater | Midten: tidssonevelger |
| Verdensklokke | Verdensklokkepanel | Oppdater | Midten: oppdater |
| Vær | Popup med værmelding | Fullt vær som et varsel | Midten: oppdater |
| Lyd | Lydpanel | Demp | Midten: panel · rull: volum |
| Mikrofon | Demp mikrofonen | — | Midten: lydpanel · rull: inndatavolum |
| Nettverk | Nettverkspanel | — | — |
| Bluetooth | Bluetooth-panel | Slå radioen av/på | — |
| Skjerm | Skjermpanel | — | Rull: lysstyrke |
| Strøm | Strømpanel | Veksle batteriprosenten | — |
| Media | Spill av/pause | Popup med omslagsbilde | Midten: neste · rull: forrige/neste |
| Agenter | Agentpanel | Start agenten din | Midten: oppdater bruk |
| Systemkurv | Hold musepekeren over for å vise skuffen | Høyreklikk på chevronen for å administrere | — |
| Omarchy-oppdatering | Kjør oppdateringen | — | — |

Ikke alt i den tabellen er på topplinjen din rett ut av boksen. Mediawidgeten (hva som spiller nå, med et rullende spor og artist) og mikrofonwidgeten er begge innebygd, men av som standard. Legg dem til hvis du vil ha dem, som beskrevet under [å omorganisere linjen](#rearranging-the-bar).

## Panelene

Å klikke på et ikon på topplinjen åpner et panel, som er en skikkelig popup med glidebrytere, lister og tastaturnavigasjon i stedet for et verktøytips. Hvert panel har også en hurtigtast, så du aldri trenger å sikte på et symbol på 16 piksler:

| Hurtigtast | Panel |
| --- | --- |
| `Super + Ctrl + A` | Lyd |
| `Super + Ctrl + N` | Nettverk |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Skjerm |
| `Super + Ctrl + P` | Strøm |
| `Super + Ctrl + Alt + D` | Kalender |
| `Super + Ctrl + Alt + E` | Verdensklokke |
| `Super + Ctrl + X` | Agenter |
| `Super + Ctrl + 1-9` | Veksle det n-te panelet i høyre seksjon |

Bluetooth, Lyd, Skjerm og Strøm finnes også i Omarchy-menyen under _Setup > Hardware_, og Wi-Fi under _Setup > Network_, hver så lenge ikonet dens er på linjen.

Panelene er ikke avlesninger. De er der du faktisk gjør tingen:

- **Lyd** har en hovedvolumglidebryter, en velger for utgangsenhet og en mikser per app, så du kan skru ned den ene nettleserfanen uten å røre alt annet.
- **Nettverk** skanner etter Wi-Fi, viser signalstyrke, kobler til og lar deg velge en DNS-leverandør.
- **Bluetooth** lister enhetene dine med tilkobling/frakobling og batterinivåer. Å pare en ny enhet er beskrevet under [lyd og Bluetooth](#sound-and-bluetooth).
- **Strøm** viser batteriets lading, størrelse og helse, og hvor mye batteri den siste hvilen brukte. Den tegner de siste 24 timene med batterinivå og tid på strøm (hold musepekeren over en time for å se hva den brukte) sammen med tiden skjermen har vært på. Den begrenser også lading for å spare batteriet (med en engangspåfylling til 100 % for når du reiser), og bytter strømprofiler (den husker et separat valg for batteri og AC).
- **Skjerm** viser én skjerm om gangen, med lysstyrken, tekststørrelsen, skalaen, oppløsningen og oppdateringsfrekvensen dens. Med mer enn én skjerm viser et kart nedenfor dem alle i relative størrelser: dra én ved siden av en annen for å arrangere dem, høyreklikk på én for å rotere den, eller bytt hele oppsettet mellom Extend og Mirror. Se [skjermer](34-monitors.md) for mer.
- **Klokke** åpner et månedsrutenett med ISO-ukenumre og trinnvis bytte av måned.
- **Verdensklokke** holder en rad per by, med været der og hvordan dagen dens går. Søk finner tettsteder så vel som tidssoner, så Fort Lauderdale er Fort Lauderdale og ikke New York. Hvis linjen øverst navngir feil by, klikker du på den og sier hvor du er. Velg et sted i en annen tidssone, og systemklokken flytter dit også, noe som er hendig når du reiser. Hold musepekeren over en by og klikk på personknappen for å si hvem som bor der: enkle navn, eller `@` GitHub-brukernavn for å ta med ansiktene deres.

Hvert panel tar tastaturet så vel som musen: pilene flytter, `Return` aktiverer, `Tab` går til nabopanelet, og `Esc` lukker.

`Super + Ctrl + 1-9` teller paneler fra venstre til høyre i høyre seksjon, og hopper over systemkurven siden den ikke har et eget panel. Så tallet samsvarer med ikonet du ville pekt på.

### Tailscale og Dropbox

To widgeter til vises på topplinjen først når du installerer den tilhørende tjenesten fra _Install > Service_, og begge gjør mer enn å rapportere status. Se [kommersielle apper og tjenester](22-commercial-apps-services.md) for selve tjenestene.

**Tailscale**-panelet kobler til og fra tailnet-et ditt (det private nettverket Tailscale lager av maskinene dine), bytter mellom kontoer og velger en exit node, en maskin internettrafikken din forlater gjennom (både dine egne maskiner og Mullvad-regioner vises i den listen).

Det blar også gjennom maskinene dine. Med én valgt sender `s` filer til den over Taildrop, Tailscale sin filoverføring, som er den raskeste måten å flytte en fil til telefonen din eller en annen bærbar på. `c` kopierer maskinens IP, `n` navnet dens, og `d` det fulle DNS-navnet dens. Det er en sendeknapp på hver maskinrad også, hvis du heller vil klikke. Det samme fra terminalen er `omarchy tailscale send <machine> [file...]`. Se [nettverk](36-networking.md) for mer.

**Dropbox**-panelet håndterer innlogging, viser hvor mye lagringsplass du har brukt, og lister nylig synkroniserte filer.

Å fjerne en av tjenestene tar widgeten dens tilbake av topplinjen.

## Lyd og Bluetooth

To paneler dekker alt om hva du hører og hva som hører deg: Lyd på `Super + Ctrl + A` og Bluetooth på `Super + Ctrl + B`. Begge åpnes også fra ikonene deres i topplinjen.

### Koble til Bluetooth-hodetelefoner, høyttalere, mus og tastaturer

1. Sett enheten i paringsmodus. Det er vanligvis et langt trykk på strøm- eller Bluetooth-knappen dens til et lys blinker.
2. Åpne Bluetooth-panelet med `Super + Ctrl + B`. Det skanner så snart det åpnes. Hvis Bluetooth er av, slår du den på i panelet først.
3. Finn enheten under _AVAILABLE_ og trykk på _Pair_.

Det er det. Enheten flytter opp til _CONNECTED_, og fra da av kobler den seg til igjen av seg selv når den er slått på i nærheten. Den blir i panelet under _PAIRED_ mens den er borte, der du kan _Connect_ den for hånd, _Disconnect_ den, eller _Forget_ den for å starte på nytt.

Hvis lyden fortsetter å komme ut av den bærbare etter at hodetelefonene kobler til, velger du dem som utgang i Lyd-panelet.

### Velge hvor lyden kommer ut og går inn

Lydpanelet har tre deler:

- _OUTPUT_ har volumet, og alle steder lyden kan gå: høyttalerne på den bærbare, hodetelefoner, en skjerm over HDMI, en Bluetooth-høyttaler. Klikk på ett for å sende alt dit, inkludert det som allerede spiller. AirPods med støydemping viser også batteriet sitt og tre lyttemoduser her: _Noiseless_ stenger verden ute, _Adaptive_ tilpasser seg den, og _Transparent_ slipper den inn.
- _INPUT_ gjør det samme for mikrofoner.
- _SOURCES_ lister hver app som lager lyd akkurat nå, med et eget volum, så du kan skru ned én nettleserfane eller et spill uten å røre resten. Den vises bare mens noe spiller.

På tastaturet gjør volum- og dempeknappene det du ville forvente, og `Alt` med volum opp eller ned flytter i finere trinn. `Shift + Mute` hopper til neste utgang, som er den raske måten å veksle mellom høyttalere og hodetelefoner på. Mikrofonens dempeknapp demper mikrofonen.

### Fra terminalen

| Kommando | Hva den gjør |
| --- | --- |
| `omarchy bluetooth status` | Om Bluetooth er på, og hva som er koblet til |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radioen, husket på tvers av omstarter |
| `omarchy bluetooth scan` | Se etter enheter i nærheten |
| `omarchy bluetooth pair "AirPods Pro"` | Par, stol på og koble til en enhet, etter navn eller adresse |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Det samme som knappene i panelet |
| `omarchy audio output switch` | Hopp til neste utgang |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volum, eller `+1` og `-1` for fine trinn |
| `omarchy audio input mute` | Demp eller opphev demping av mikrofonen |

Hvis lyd eller Bluetooth slutter å virke helt, se [feilsøking](50-troubleshooting.md).

## Indikatorer

Den lille klyngen i midten er indikatorwidgeten. Disse er statusymboler for moduser du har slått på: ikke forstyrr, nattlys, en [påminnelse](13-reminders.md) i kø, en aktiv skjerminnspilling og hold deg våken, pluss røde advarsler mens passordløs sudo eller [passordløs innlogging](49-security.md#passwordless-login) er på. De lyser opp når modusen er aktiv og holder seg ellers unna. Hold musepekeren like ved siden av dem, der de inaktive ville sittet, og de toner inn dempet, så du kan klikke på én for å slå den på uten å kjenne hurtigtasten dens. Å klikke på en aktiv slår den av igjen. Én til er bare status: en ekstern økt lyser rødt mens noen er koblet til denne maskinen gjennom gliff. Selve modusene er beskrevet i [brytere](16-toggles-idle-screensaver.md).

Hvis du heller vil at de alltid skal være synlige, setter du `alwaysShow` til `true` på `omarchy.indicators`-oppføringen i [konfigurasjonsfilen](#the-config-file). Og hvis du bare bryr deg om noen av dem, lister du dem du vil ha i `items`: `["Dnd", "Reminder", "NightLight"]`. Du kan ha mer enn én indikatorwidget, så forskjellige seksjoner kan vise forskjellige delsett.

## Omorganisere linjen

Du trenger ikke åpne en konfigurasjonsfil for å flytte ting. Du gjør det med musen:

- **Flytt linjen.** Grip en tom flekk på linjen rundt midten og dra den mot en annen skjermkant, og linjen flytter dit. Venstre, høyre, topp eller bunn fungerer alle, og hver widget tilpasser seg (vertikale linjer faller tilbake til kompakte former med bare ikoner). Et klikk-og-hold starter den samme dragingen.
- **Endre bakgrunnen dens.** Dobbeltklikk med venstre knapp på det samme tomme området for å veksle bakgrunnen på linjen fra gjennomsiktig til glassaktig til ugjennomsiktig.
- **Flytt en widget.** Dra en hvilken som helst widget for å omorganisere den eller kaste den inn i en annen seksjon. De andre widgetene glir fra hverandre for å gi plass der den vil lande.

Midten av linjen er en boks: det som er i den, blir sentrert som én gruppe, og widgetene på hver side av den henger fra kantene dens. Mens du drar en widget, vises boksen som en kontur, eller en linje på tvers av linjen når den er tom, og du kan slippe inn i den eller ved siden av den. Når et slipp ville landet i boksen, vokser boksen for å ta widgeten inn.

En widget du vil ha i nærheten, men ikke alltid i syne, kan gå i systemkurvens skuff: dra den på systemkurven, og skuffen åpnes for å ta den. Den sitter der etter appikonene, vises hver gang skuffen gjør det, og holder skuffen sin åpen mens panelet dens er oppe. Dra den tilbake ut på linjen for å sette den tilbake.

Hvis du heller vil velge fra en meny, har _Appearance > Menu Bar_ posisjonen, og _Background_ velger hvordan linjen tegnes: _Opaque_, _Glassy_ (gjennomsiktig, med det som er bak den uskarpt), eller _Clear_.

De samme tingene har kommandoer, som er det du vil ha for et [dotfiles](44-dotfiles.md)-oppsett:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

For å legge til eller fjerne en widget helt, bruker du plugin-kommandoene. `omarchy plugin list` skriver ut hver widget skallet kjenner til med id-en dens, og deretter:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### En oppgavelinje eller en menylinje

Tre widgeter til er innebygd og av som standard, for en linje som fungerer som den på datamaskinen du kom fra. De vises på en linje langs toppen eller bunnen.

| Widget | Hva den er | Slå den på |
| --- | --- | --- |
| Vindusliste | Vinduene i arbeidsområdet etter ikon og tittel. Klikk på ett for å fokusere det, eller for å minimere det du er i; midtklikk lukker det | `omarchy plugin enable omarchy.window-list` |
| Menylinje | Menyer for appen du er i og vinduene dens, og én for systemet når Omarchy-menyen ikke er på linjen | `omarchy plugin enable omarchy.menu-bar` |
| Skjermtittel | Omarchy-versjonen og minnet som er ledig | `omarchy plugin enable omarchy.screen-title` |

Vinduslisten og menylinjen henter også minimerte vinduer tilbake. Uten noen av dem kommer en dock som er av, ut mens et vindu er minimert.

Omarchy-menyen kan bære et ord ved siden av logoen sin, for eksempel Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Skjule linjen

`Super + Shift + Space` slår linjen av og på igjen. Paneler og hurtigtaster fortsetter å virke, du får bare pikslene tilbake. Den er også i menyen under _Appearance > Menu Bar > Hide_.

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

Hver widget er én oppføring i ett av de fem layout-arrayene, og innstillingene dens sitter inne i den oppføringen. Det er ingen separat innstillingsfil og intet `config`-underobjekt. Klokkens `format`, `formatAlt` (det høyreklikk veksler til), og `verticalFormat` bor alle rett der på `{ "id": "omarchy.clock" }`.

`center` er boksen i midten av linjen: alt i den sentreres på skjermen som én gruppe. `centerBegin` og `centerEnd` henger på hver side av boksen, som er hvordan klokken forblir død sentrert selv når været og oppdateringsmerket kommer og går. Sett mer enn én widget i `center`, og de sentreres sammen; la den være tom, og `centerBegin` og `centerEnd` møtes i midten av linjen.

Én regel verdt å internalisere: **når du har din egen `shell.json`, er det den som teller**. Til du tilpasser noe som helst, leser skallet Omarchy sin standardfil. I det øyeblikket du drar en widget, kjører `omarchy bar`, eller redigerer filen selv, eier du den. Omarchy fletter ikke standardene sine inn i filen din, så nye standardwidgeter i fremtidige Omarchy-utgivelser vil ikke dukke opp på linjen din automatisk. `omarchy bar defaults` setter det leverte oppsettet tilbake hver gang du vil ha blanke ark.

Den samme filen holder også inaktivitetstidene dine på øverste nivå, utenfor `bar`-nøkkelen. Se [inaktivitet](16-toggles-idle-screensaver.md#idle).
