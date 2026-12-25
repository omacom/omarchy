# Topbjælken

Striben langs toppen af din skærm er topbjælken. Den viser dine arbejdsområder, uret og status for lyd, netværk, batteri og resten, og hvert ikon på den åbner et panel, hvor du ændrer de ting. Det er det eneste stykke af skrivebordet, der altid er på skærmen, så det er værd at vide, hvad alle de små glyffer gør.

Topbjælken er en del af Omarchy-skallen, det ene program, der også tegner menuen, notifikationerne, popups for lydstyrke og lysstyrke og låseskærmen. Det er derfor, den matcher i tema perfekt med alt andet, og derfor et panel åbner med det samme i stedet for at starte en ny app.

## Hvad der er på den som standard

Topbjælken har tre sektioner:

- **Venstre:** Omarchy-logoet (som åbner Omarchy-menuen) og arbejdsområdeindikatorerne.
- **Midten:** status[indikatorerne](#indicators), uret, Elsewhen (et verdensur), vejret og et Omarchy-opdateringsmærke.
- **Højre:** systembakken (ikoner fra kørende apps), tastaturlayoutet, agenter, bluetooth, lyd, netværk, skærm og strøm.

![Venstre side af topbjælken: Omarchy-logoet og arbejdsområdenumrene](images/top-bar-left.webp)
![Midten af topbjælken: statusindikatorer, uret, verdensuret og vejret](images/top-bar-center.webp)

![Højre side af topbjælken: bakken, derefter agenter, bluetooth, lyd, skærm, netværk og strøm](images/top-bar-right.webp)

Et par af dem vises kun, når de har noget at sige:

- Tastaturlayoutet vises kun, hvis du har konfigureret mere end ét layout eller en inputmetode.
- Opdateringsmærket vises kun, når der venter en Omarchy-opdatering.
- En kamerawidget vises til højre, mens dit webcam er i brug, med gamma, kontrast og mætning for dets billede.
- En Shure MV7+ widget vises til højre, mens den mikrofon er tilsluttet.

## At klikke rundt

Næsten hver widget gør noget ved venstre-, højre- og mellemklik, og flere reagerer på rulning. Det er den del, folk overser: de højre og mellemste knapper er der, hvor meget af det gode gemmer sig.

| Widget | Venstre | Højre | Mellem / rul |
| --- | --- | --- | --- |
| Menu | Omarchy-menu | Ny terminal | — |
| Arbejdsområder | Fokuser det arbejdsområde på denne skærm | — | Rul: næste/forrige arbejdsområde |
| Ur | Popup med kalender | Skift etiketformatet i cyklus | Mellem: tidszonevælger |
| Verdensur | Panel til verdensur | Opdater | Mellem: opdater |
| Vejr | Popup med vejrudsigt | Fuldt vejr som en notifikation | Mellem: opdater |
| Lyd | Lydpanel | Slå lyd fra | Mellem: panel · rul: lydstyrke |
| Mikrofon | Slå mikrofonen fra | — | Mellem: lydpanel · rul: inputlydstyrke |
| Netværk | Netværkspanel | — | — |
| Bluetooth | Bluetooth-panel | Slå radioen til/fra | — |
| Skærm | Skærmpanel | — | Rul: lysstyrke |
| Strøm | Strømpanel | Slå batteriprocenten til/fra | — |
| Medier | Afspil/pause | Popup med coverbillede | Mellem: næste · rul: forrige/næste |
| Agenter | Agentpanel | Start din agent | Mellem: opdater forbrug |
| Bakke | Hold musen over for at vise skuffen | Højreklik på chevronen for at administrere | — |
| Omarchy-opdatering | Kør opdateringen | — | — |

Ikke alt i den tabel er på din topbjælke fra start. Mediewidgeten (hvad der spiller nu, med et rullende nummer og kunstner) og mikrofonwidgeten er begge indbyggede, men slået fra som standard. Tilføj dem, hvis du vil have dem, som beskrevet under [at omarrangere bjælken](#rearranging-the-bar).

## Panelerne

At klikke på et ikon på topbjælken åbner et panel, som er en rigtig popup med skydere, lister og tastaturnavigation i stedet for et værktøjstip. Hver har også en genvejstast, så du aldrig behøver at sigte efter en glyph på 16 pixel:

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
| `Super + Ctrl + 1-9` | Toggle the nth panel in the right section |

Bluetooth, Audio, Display og Power findes også i Omarchy-menuen under _Setup > Hardware_, og Wi-Fi under _Setup > Network_, hver så længe dens ikon er på bjælken.

Panelerne er ikke aflæsninger. De er der, hvor du faktisk gør tingene:

- **Audio** har en hovedlydstyrkeskyder, en vælger til outputenhed og en mixer pr. app, så du kan skrue ned for den ene browsertab uden at røre ved alt andet.
- **Network** scanner efter Wi-Fi, viser signalstyrke, opretter forbindelse og lader dig vælge en DNS-udbyder.
- **Bluetooth** viser dine enheder med tilslut/afbryd og batteriniveauer. Parring af en ny er dækket under [lyd og Bluetooth](#sound-and-bluetooth).
- **Power** viser dit batteris opladning, størrelse og sundhed, og hvor meget batteri den sidste dvale brugte. Den viser de sidste 24 timers batteriniveau og tid på strøm (hold musen over en time for at se, hvad den brugte) sammen med din skærmtændt-tid. Den begrænser også opladning for at skåne batteriet (med en engangsopladning til 100% til når du rejser) og skifter strømprofiler (den husker et separat valg for batteri og AC).
- **Display** viser én skærm ad gangen med dens lysstyrke, tekststørrelse, skala, opløsning og opdateringshastighed. Med mere end én skærm viser et kort nedenunder dem alle i deres relative størrelser: træk én ved siden af en anden for at arrangere dem, højreklik på én for at rotere den, eller skift hele opsætningen mellem Extend og Mirror. Se [skærme](34-monitors.md) for mere.
- **Clock** åbner et månedsgitter med ISO-ugenumre og månedsskift.
- **World clock** holder en række pr. by med dens vejr, og hvordan dens dag går. Søgning finder byer såvel som tidszoner, så Fort Lauderdale er Fort Lauderdale og ikke New York. Hvis linjen øverst nævner den forkerte by, så klik på den og fortæl, hvor du er. Vælg et sted i en anden tidszone, og systemuret flytter også derhen, hvilket er praktisk, når du rejser. Hold musen over en by og klik på personknappen for at fortælle, hvem der bor der: almindelige navne eller `@` GitHub-brugernavne for at tage deres ansigter med.

Hvert panel tager også imod tastaturet såvel som musen: pilene flytter, `Return` aktiverer, `Tab` går til nabopanelet, og `Esc` lukker.

`Super + Ctrl + 1-9` tæller paneler fra venstre mod højre i højre sektion og springer bakken over, da den ikke har sit eget panel. Så tallet matcher det ikon, du ville pege på.

### Tailscale og Dropbox

To widgets mere vises kun på topbjælken, når du installerer den tilsvarende tjeneste fra _Install > Service_, og begge gør mere end at rapportere status. Se [kommercielle apps og tjenester](22-commercial-apps-services.md) for selve tjenesterne.

**Tailscale**-panelet forbinder og afbryder dit tailnet (det private netværk, Tailscale laver af dine maskiner), skifter mellem konti og vælger en exit node, en maskine din internettrafik forlader igennem (både dine egne maskiner og Mullvad-regioner vises på den liste).

Den gennemser også dine maskiner. Med én valgt sender `s` filer til den via Taildrop, Tailscales filoverførsel, hvilket er den hurtigste måde at flytte en fil til din telefon eller en anden bærbar. `c` kopierer maskinens IP, `n` dens navn og `d` dens fulde DNS-navn. Der er også en send-knap på hver maskinrække, hvis du hellere vil klikke. Det samme fra terminalen er `omarchy tailscale send <machine> [file...]`. Se [netværk](36-networking.md) for mere.

**Dropbox**-panelet håndterer login, viser, hvor meget lagerplads du har brugt, og lister nyligt synkroniserede filer.

Fjerner du en af tjenesterne, tager det dens widget af topbjælken igen.

## Lyd og Bluetooth

To paneler dækker alt om, hvad du hører, og hvad der hører dig: Audio på `Super + Ctrl + A` og Bluetooth på `Super + Ctrl + B`. Begge åbner også fra deres ikoner i topbjælken.

### Tilslutning af Bluetooth-hovedtelefoner, højttalere, mus og tastaturer

1. Sæt enheden i parringstilstand. Det er normalt et langt tryk på dens strøm- eller Bluetooth-knap, indtil en lampe blinker.
2. Åbn Bluetooth-panelet med `Super + Ctrl + B`. Det scanner, så snart det åbner. Hvis Bluetooth er slået fra, så slå det til i panelet først.
3. Find enheden under _AVAILABLE_ og tryk på _Pair_.

Det er det. Enheden flytter op til _CONNECTED_, og fra da af genforbinder den af sig selv, når den er tændt i nærheden. Den bliver i panelet under _PAIRED_, mens den er væk, hvor du kan _Connect_ den manuelt, _Disconnect_ den eller _Forget_ den for at starte forfra.

Hvis lyden bliver ved med at komme ud af den bærbare, efter hovedtelefonerne er forbundet, så vælg dem som output i Audio-panelet.

### At vælge, hvor lyden kommer ud og går ind

Audio-panelet har tre dele:

- _OUTPUT_ har lydstyrken og hvert sted, lyden kan gå hen: bærbare højttalere, hovedtelefoner, en skærm over HDMI, en Bluetooth-højttaler. Klik på ét for at sende alt derhen, inklusive det, der allerede spiller.
- _INPUT_ gør det samme for mikrofoner.
- _SOURCES_ lister hver app, der laver lyd lige nu, med sin egen lydstyrke, så du kan skrue ned for en browsertab eller et spil uden at røre ved resten. Den vises kun, mens noget spiller.

På tastaturet gør lydstyrke- og mute-tasterne, hvad du forventer, og `Alt` med lydstyrke op eller ned bevæger sig i finere trin. `Shift + Mute` springer til næste output, hvilket er den hurtige måde at skifte mellem højttalere og hovedtelefoner. Mikrofonens mute-tast slår mikrofonen fra.

### Fra terminalen

| Command | What it does |
| --- | --- |
| `omarchy bluetooth status` | Om Bluetooth er slået til, og hvad der er forbundet |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radioen, husket på tværs af genstarter |
| `omarchy bluetooth scan` | Led efter enheder i nærheden |
| `omarchy bluetooth pair "AirPods Pro"` | Par, stol på og forbind en enhed, efter navn eller adresse |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Det samme som panelets knapper |
| `omarchy audio output switch` | Spring til næste output |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Lydstyrke, eller `+1` og `-1` for fine trin |
| `omarchy audio input mute` | Slå mikrofonen til eller fra |

Hvis lyd eller Bluetooth holder helt op med at virke, se [fejlfinding](50-troubleshooting.md).

## Indikatorer

Den lille klynge i midten er indikatorwidgeten. Disse er statusglyffer for tilstande, du har slået til: forstyr ikke, natlys, en køet [påmindelse](13-reminders.md), en aktiv skærmoptagelse og hold vågen, plus røde advarsler, mens adgangskodeløs sudo eller [adgangskodeløst login](49-security.md#passwordless-login) er slået til. De lyser, når tilstanden er aktiv, og holder sig ellers af vejen. Hold musen lige ved siden af dem, hvor de inaktive ville sidde, og de fader ind nedtonet, så du kan klikke på én for at slå den til uden at kende dens genvejstast. At klikke på en aktiv slår den fra igen. Én mere er kun status: en fjernsession lyser rødt, mens nogen er forbundet til denne maskine gennem gliff. Selve tilstandene er dækket i [skiftere](16-toggles-idle-screensaver.md).

Hvis du hellere vil have dem altid synlige, så sæt `alwaysShow` til `true` på `omarchy.indicators`-posten i [konfigurationsfilen](#the-config-file). Og hvis du kun bryder dig om nogle af dem, så list dem, du vil have, i `items`: `["Dnd", "Reminder", "NightLight"]`. Du kan have mere end én indikatorwidget, så forskellige sektioner kan vise forskellige delmængder.

## At omarrangere bjælken

Du behøver ikke åbne en konfigurationsfil for at flytte ting. Du gør det med musen:

- **Flyt bjælken.** Tag fat i et tomt område af bjælken omkring midten og træk det mod en anden skærmkant, og bjælken flytter derhen. Venstre, højre, top eller bund virker alle, og hver widget tilpasser sig (lodrette bjælker falder tilbage til kompakte former kun med ikoner). Et klik-og-hold starter det samme træk.
- **Skift dens baggrund.** Dobbelt-venstreklik på det samme tomme område for at skifte bjælkens baggrund i cyklus fra klar til glasagtig til uigennemsigtig.
- **Flyt en widget.** Træk en vilkårlig widget for at omarrangere den eller smide den ind i en anden sektion. De andre widgets glider fra hinanden for at gøre plads, hvor den lander.

Midten af bjælken er en boks: hvad der er i den, forbliver centreret som én gruppe, og widgets på hver side af den hænger på dens kanter. Mens du trækker en widget, vises boksen som en kontur, eller en linje på tværs af bjælken, når den er tom, og du kan slippe ind i den eller ved siden af den. Når et slip ville lande i boksen, vokser boksen for at tage widgeten ind.

En widget, du vil have i nærheden, men ikke altid i syne, kan komme i bakkens skuffe: træk den på bakken, og skuffen åbner for at tage den. Den sidder der efter app-ikonerne, vises, hver gang skuffen gør, og holder sin skuffe åben, mens dens panel er oppe. Træk den tilbage ud på bjælken for at sætte den tilbage.

Hvis du hellere vil vælge fra en menu, har _Appearance > Menu Bar_ positionen, og _Background_ vælger, hvordan bjælken tegnes: _Opaque_, _Glassy_ (gennemsigtig, med det bagved sløret) eller _Clear_.

De samme ting har kommandoer, hvilket er det, du vil have til en [dotfiles](44-dotfiles.md)-opsætning:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

For at tilføje eller fjerne en widget helt skal du bruge pluginkommandoerne. `omarchy plugin list` udskriver hver widget, skallen kender til, med dens id, og derefter:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## At skjule bjælken

`Super + Shift + Space` slår bjælken fra og til igen. Paneler og genvejstaster fungerer stadig, du får bare pixelene tilbage. Den findes også i menuen under _Appearance > Menu Bar > Hide_.

## Konfigurationsfilen

Alt gemmes i `~/.config/omarchy/shell.json` under `bar`-nøglen. Her er en beskåret version:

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

Hver widget er én post i ét af de fem layoutarrays, og dens indstillinger sidder inline på den post. Der er ingen separat indstillingsfil og ingen `config`-underobjekt. Urets `format`, `formatAlt` (hvad højreklik skifter til i cyklus) og `verticalFormat` lever alle lige der på `{ "id": "omarchy.clock" }`.

`center` er boksen i midten af bjælken: alt i den centreres på skærmen som én gruppe. `centerBegin` og `centerEnd` hænger på hver side af boksen, hvilket er sådan, uret forbliver helt i midten, selv mens vejret og opdateringsmærket kommer og går. Sæt mere end én widget i `center`, og de centreres sammen; lad den stå tom, og `centerBegin` og `centerEnd` mødes i midten af bjælken.

Én regel er værd at internalisere: **når du først har din egen `shell.json`, er det den, der tæller**. Indtil du tilpasser noget, læser skallen Omarchys standardfil. I det øjeblik du trækker en widget, kører `omarchy bar` eller selv redigerer filen, ejer du den. Omarchy fletter ikke sine standarder ind i din fil, så nye standardwidgets i fremtidige Omarchy-udgivelser vises ikke automatisk på din bjælke. `omarchy bar defaults` sætter det leverede layout tilbage, når du vil have en ren tavle.

Den samme fil holder også dine idle-timinger på øverste niveau uden for `bar`-nøglen. Se [idle](16-toggles-idle-screensaver.md#idle).
