# Topbjælken

Striben langs toppen af din skærm er topbjælken. Den viser dine workspaces, uret og status for lyd, netværk, batteri og resten, og hvert ikon på den åbner et panel, hvor du ændrer de ting. Det er den ene del af skrivebordet, der altid er på skærmen, så det er værd at vide, hvad alle de små symboler gør.

Topbjælken er en del af Omarchy-skallen, det ene program, der også tegner menuen, notifikationerne, pop op-vinduerne for lydstyrke og lysstyrke samt låseskærmen. Derfor matcher den perfekt i tema med alt andet, og derfor åbner et panel med det samme i stedet for at starte en ny app.

## Hvad der er på den som standard

Topbjælken har tre sektioner:

- **Venstre:** Omarchy-logoet (som åbner Omarchy-menuen) og workspace-indikatorerne.
- **Midten:** status[indikatorerne](#indicators), uret, Elsewhen (et verdensur), vejret og et badge for Omarchy-opdatering.
- **Højre:** systembakken (ikoner fra kørende apps), tastaturlayoutet, agenter, bluetooth, lyd, netværk, skærm og strøm.

![Den venstre del af topbjælken: Omarchy-logoet og workspace-numrene](images/top-bar-left.webp)
![Midten af topbjælken: statusindikatorer, uret, verdensuret og vejret](images/top-bar-center.webp)

![Den højre del af topbjælken: bakken, derefter agenter, bluetooth, lyd, skærm, netværk og strøm](images/top-bar-right.webp)

Nogle af dem vises kun, når de har noget at sige:

- Tastaturlayoutet vises kun, hvis du har konfigureret mere end ét layout eller en indtastningsmetode.
- Opdateringsbadget vises kun, når der venter en Omarchy-opdatering.
- En kamerawidget vises til højre, mens dit webcam er i brug, med gamma, kontrast og mætning for dets billede.
- En Shure MV7+ widget vises til højre, mens den mikrofon er tilsluttet.

## Når du klikker rundt

Næsten hver widget gør noget ved venstre-, højre- og midterklik, og flere reagerer på rulning. Det er den del, folk går glip af: højre- og midterknapperne er der, hvor meget af det gode gemmer sig.

| Widget | Venstre | Højre | Midten / rul |
| --- | --- | --- | --- |
| Menu | Omarchy-menu | Ny terminal | — |
| Workspaces | Fokuser det workspace på denne skærm | — | Rul: næste/forrige workspace |
| Ur | Kalender-pop op | Skift labelformat i ring | Midten: tidszonevælger |
| Verdensur | Verdensurpanel | Opdater | Midten: opdater |
| Vejr | Vejrudsigt-pop op | Fuld vejrudsigt som en notifikation | Midten: opdater |
| Lyd | Lydpanel | Slå lyd fra | Midten: panel · rul: lydstyrke |
| Mikrofon | Slå mikrofonen fra | — | Midten: lydpanel · rul: indgangslydstyrke |
| Netværk | Netværkspanel | — | — |
| Bluetooth | Bluetooth-panel | Slå radioen til/fra | — |
| Skærm | Skærmpanel | — | Rul: lysstyrke |
| Strøm | Strømpanel | Vis/skjul batteriprocenten | — |
| Medier | Afspil/pause | Pop op med coverbillede | Midten: næste · rul: forrige/næste |
| Agenter | Agentpanel | Start din agent | Midten: opdater forbrug |
| Bakke | Hold musen over for at vise skuffen | Højreklik på chevronen for at administrere | — |
| Omarchy-opdatering | Kør opdateringen | — | — |

Ikke alt i den tabel er på din topbjælke fra start. Mediewidgetten (hvad der spiller nu, med et rullende nummer og kunstner) og mikrofonwidgetten er begge indbyggede, men slået fra som standard. Tilføj dem, hvis du vil have dem, som beskrevet under [omarrangering af bjælken](#rearranging-the-bar).

## Panelerne

Når du klikker på et ikon på topbjælken, åbner det et panel, som er en ordentlig pop op med skydere, lister og tastaturnavigation i stedet for et værktøjstip. Hver af dem har også en genvejstast, så du aldrig behøver at sigte efter et symbol på 16 pixel:

| Genvejstast | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Skift det n-te panel i højre sektion |

Bluetooth, Audio, Display og Power findes også i Omarchy-menuen under _Setup > Hardware_, og Wi-Fi under _Setup > Network_, hver især så længe dens ikon er på bjælken.

Panelerne er ikke bare aflæsninger. Det er her, du faktisk gør tingene:

- **Audio** har en hovedskyder til lydstyrke, en vælger til outputenhed og en mixer pr. app, så du kan skrue ned for den ene browserfane uden at røre ved alt andet.
- **Network** scanner efter Wi-Fi, viser signalstyrke, opretter forbindelse og lader dig vælge en DNS-udbyder.
- **Bluetooth** viser dine enheder med tilslut/afbryd og batteriniveauer. Parring af en ny enhed er beskrevet under [lyd og Bluetooth](#sound-and-bluetooth).
- **Power** viser dit batteris opladning, størrelse og sundhed, og hvor meget batteri den sidste dvale brugte. Den viser de sidste 24 timers batteriniveau og tid på strøm som et diagram (hold musen over en time for at se, hvad den brugte) sammen med din skærmtændt-tid. Den begrænser også opladning for at skåne batteriet (med en engangsopladning til 100% til når du rejser), og skifter strømprofiler (den husker et separat valg for batteri og AC).
- **Display** viser én skærm ad gangen med dens lysstyrke, tekststørrelse, skala, opløsning og opdateringshastighed. Med mere end én skærm viser et kort nedenunder dem alle i deres relative størrelser: træk en hen ved siden af en anden for at arrangere dem, højreklik på en for at rotere den, eller skift hele opsætningen mellem Extend og Mirror. Se [skærme](34-monitors.md) for mere.
- **Clock** åbner et månedsgitter med ISO-ugenumre og mulighed for at bladre mellem måneder.
- **World clock** har en række pr. by med dens vejr, og hvordan dens dag går. Søgning finder byer såvel som tidszoner, så Fort Lauderdale er Fort Lauderdale og ikke New York. Hvis linjen øverst nævner den forkerte by, så klik på den og fortæl, hvor du er. Vælg et sted i en anden tidszone, og systemuret flytter også derhen, hvilket er praktisk, når du rejser. Hold musen over en by, og klik på personknappen for at fortælle, hvem der bor der: almindelige navne eller `@` GitHub-brugernavne for at tage deres ansigter med.

Hvert panel tager imod tastaturet såvel som musen: pilene flytter, `Return` aktiverer, `Tab` går til nabopanelet, og `Esc` lukker.

`Super + Ctrl + 1-9` tæller paneler fra venstre mod højre i højre sektion og springer bakken over, da den ikke har sit eget panel. Så nummeret matcher det ikon, du ville pege på.

### Tailscale og Dropbox

To widgets mere vises på topbjælken, først når du installerer den tilsvarende tjeneste fra _Install > Service_, og begge gør mere end at rapportere status. Se [kommercielle apps og tjenester](22-commercial-apps-services.md) for selve tjenesterne.

**Tailscale**-panelet opretter og afbryder forbindelsen til dit tailnet (det private netværk, Tailscale laver af dine maskiner), skifter mellem konti og vælger en exit node, en maskine din internettrafik forlader netværket igennem (både dine egne maskiner og Mullvad-regioner vises på den liste).

Den gennemser også dine maskiner. Med en maskine valgt sender `s` filer til den via Taildrop, Tailscales filoverførsel, som er den hurtigste måde at flytte en fil til din telefon eller en anden bærbar. `c` kopierer maskinens IP, `n` dens navn og `d` dens fulde DNS-navn. Der er også en send-knap på hver maskinrække, hvis du hellere vil klikke. Det samme fra terminalen er `omarchy tailscale send <machine> [file...]`. Se [netværk](36-networking.md) for mere.

**Dropbox**-panelet håndterer login, viser hvor meget lagerplads du har brugt, og viser nyligt synkroniserede filer.

Hvis du fjerner en af tjenesterne, forsvinder dens widget igen fra topbjælken.

## Lyd og Bluetooth

To paneler dækker alt om, hvad du hører, og hvad der hører dig: Audio på `Super + Ctrl + A` og Bluetooth på `Super + Ctrl + B`. Begge åbner også fra deres ikoner på topbjælken.

### Tilslutning af Bluetooth-hovedtelefoner, -højttalere, -mus og -tastaturer

1. Sæt enheden i parringstilstand. Det er som regel et langt tryk på dens tænd- eller Bluetooth-knap, indtil en lampe blinker.
2. Åbn Bluetooth-panelet med `Super + Ctrl + B`. Det scanner, så snart det åbner. Hvis Bluetooth er slået fra, så slå det til i panelet først.
3. Find enheden under _AVAILABLE_, og tryk på _Pair_.

Det var det. Enheden flytter op til _CONNECTED_, og fra da af opretter den forbindelse igen af sig selv, når den tændes i nærheden. Den bliver i panelet under _PAIRED_, mens den er væk, hvor du kan _Connect_ den manuelt, _Disconnect_ den eller _Forget_ den for at starte forfra.

Hvis lyden bliver ved med at komme ud af den bærbare, efter hovedtelefonerne har oprettet forbindelse, så vælg dem som output i Audio-panelet.

### Valg af hvor lyden kommer ud og går ind

Audio-panelet har tre dele:

- _OUTPUT_ har lydstyrken og alle steder, lyden kan gå hen: den bærbares højttalere, hovedtelefoner, en skærm via HDMI, en Bluetooth-højttaler. Klik på et sted for at sende alt derhen, også det der allerede spiller. AirPods med støjreduktion viser også deres batteri og tre lyttetilstande her: _Noiseless_ lukker verden ude, _Adaptive_ tilpasser sig den, og _Transparent_ lukker den ind.
- _INPUT_ gør det samme for mikrofoner.
- _SOURCES_ viser hver app, der laver lyd lige nu, med sin egen lydstyrke, så du kan skrue ned for en browserfane eller et spil uden at røre resten. Den vises kun, mens noget spiller.

På tastaturet gør lydstyrke- og mute-tasterne, hvad du ville forvente, og `Alt` sammen med lydstyrke op eller ned bevæger sig i finere trin. `Shift + Mute` springer til næste output, hvilket er den hurtige måde at skifte mellem højttalere og hovedtelefoner på. Mikrofonens mute-tast slår mikrofonen fra.

### Fra terminalen

| Kommando | Hvad den gør |
| --- | --- |
| `omarchy bluetooth status` | Om Bluetooth er slået til, og hvad der er tilsluttet |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radioen, husket på tværs af genstarter |
| `omarchy bluetooth scan` | Søg efter enheder i nærheden |
| `omarchy bluetooth pair "AirPods Pro"` | Par, stol på og tilslut en enhed efter navn eller adresse |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Det samme som panelets knapper |
| `omarchy audio output switch` | Spring til næste output |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Lydstyrke, eller `+1` og `-1` for fine trin |
| `omarchy audio input mute` | Slå mikrofonen fra eller til |

Hvis lyd eller Bluetooth holder helt op med at virke, se [fejlfinding](50-troubleshooting.md).

## Indikatorer

Den lille klynge i midten er indikatorwidgetten. Det er statussymboler for tilstande, du har slået til: forstyr ikke, natlys, en [påmindelse](13-reminders.md) i kø, en aktiv skærmoptagelse og hold vågen, plus røde advarsler, mens passwordless sudo eller [passwordless login](49-security.md#passwordless-login) er slået til. De lyser, når tilstanden er aktiv, og holder sig ellers i baggrunden. Hold musen lige ved siden af dem, hvor de inaktive ville sidde, og de toner frem nedtonet, så du kan klikke på en for at slå den til uden at kende dens genvejstast. Når du klikker på en aktiv, slår den fra igen. Én mere er kun status: en fjernsession lyser rødt, mens nogen er forbundet til denne maskine via gliff. Selve tilstandene er beskrevet i [tilvalg](16-toggles-idle-screensaver.md).

Hvis du hellere vil have, at de altid er synlige, så sæt `alwaysShow` til `true` på posten `omarchy.indicators` i [konfigurationsfilen](#the-config-file). Og hvis du kun går op i nogle af dem, så anfør dem, du vil have, i `items`: `["Dnd", "Reminder", "NightLight"]`. Du kan have mere end én indikatorwidget, så forskellige sektioner kan vise forskellige delmængder.

## Omarrangering af bjælken

Du behøver ikke åbne en konfigurationsfil for at flytte ting. Du gør det med musen:

- **Flyt bjælken.** Tag fat i et tomt område på bjælken omkring midten, og træk det mod en anden skærmkant, og bjælken flytter derhen. Venstre, højre, top eller bund virker alle, og hver widget tilpasser sig (lodrette bjælker falder tilbage til kompakte former kun med ikoner). Et klik-og-hold starter det samme træk.
- **Skift dens baggrund.** Dobbeltklik med venstre knap på det samme tomme område for at bladre bjælkens baggrund fra klar til glasagtig til uigennemsigtig.
- **Flyt en widget.** Træk en vilkårlig widget for at omarrangere den eller smide den ind i en anden sektion. De andre widgets glider fra hinanden for at gøre plads, hvor den vil lande.

Midten af bjælken er en boks: hvad der end er i den, forbliver centreret som én gruppe, og widgettene på hver side af den hænger ud fra dens kanter. Mens du trækker en widget, vises boksen som en kontur, eller en linje på tværs af bjælken, når den er tom, og du kan slippe den i den eller ved siden af den. Når et slip ville lande i boksen, vokser boksen for at tage widgetten ind.

En widget, du vil have ved hånden, men ikke altid i syne, kan komme i bakkens skuffe: træk den hen på bakken, og skuffen åbner for at tage den. Den sidder der efter app-ikonerne, vises, hver gang skuffen gør, og holder sin skuffe åben, mens dens panel er oppe. Træk den tilbage ud på bjælken for at sætte den tilbage.

Hvis du hellere vil vælge fra en menu, har _Appearance > Menu Bar_ positionen, og _Background_ vælger, hvordan bjælken tegnes: _Opaque_, _Glassy_ (gennemsigtig, med det bagved sløret) eller _Clear_.

Det samme har kommandoer, hvilket er det, du vil have til en [dotfiles](44-dotfiles.md)-opsætning:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

For at tilføje eller fjerne en widget helt skal du bruge plugin-kommandoerne. `omarchy plugin list` udskriver hver widget, skallen kender til, med dens id, og derefter:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Skjulning af bjælken

`Super + Shift + Space` slår bjælken fra og til igen. Paneler og genvejstaster virker stadig, du får bare pixelene tilbage. Den findes også i menuen under _Appearance > Menu Bar > Hide_.

## Konfigurationsfilen

Det hele er gemt i `~/.config/omarchy/shell.json` under nøglen `bar`. Her er en beskåret version:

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

Hver widget er én post i et af de fem layout-arrays, og dens indstillinger sidder inline på den post. Der er ingen separat indstillingsfil og intet `config`-underobjekt. Urets `format`, `formatAlt` (hvad højreklik bladrer til) og `verticalFormat` bor alle lige der på `{ "id": "omarchy.clock" }`.

`center` er boksen i midten af bjælken: alt i den er centreret på skærmen som én gruppe. `centerBegin` og `centerEnd` hænger på hver side af boksen, hvilket er sådan, uret forbliver helt i midten, selv mens vejret og opdateringsbadget kommer og går. Sæt mere end én widget i `center`, og de centreres sammen; lad den stå tom, og `centerBegin` og `centerEnd` mødes i midten af bjælken.

Én regel, der er værd at tage til sig: **når du først har din egen `shell.json`, er det den, der tæller**. Indtil du tilpasser noget, læser skallen Omarchys standardfil. I det øjeblik du trækker en widget, kører `omarchy bar` eller selv redigerer filen, ejer du den. Omarchy fletter ikke sine standarder ind i din fil, så nye standardwidgets i fremtidige Omarchy-udgivelser vises ikke automatisk på din bjælke. `omarchy bar defaults` sætter det medfølgende layout tilbage, når du vil starte på en frisk.

Den samme fil rummer også dine idle-tider på øverste niveau uden for nøglen `bar`. Se [idle](16-toggles-idle-screensaver.md#idle).
