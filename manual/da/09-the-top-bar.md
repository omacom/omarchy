# Topbjælken

Den stribe øverst på din skærm er topbjælken. Den viser dine arbejdsområder, uret og tilstanden for lyd, netværk, batteri og resten, og hvert ikon på den åbner et panel, hvor du ændrer de ting. Det er det eneste stykke af skrivebordet, der altid er på skærmen, så det er værd at vide, hvad alle de små glyffer gør.

Topbjælken er en del af Omarchy-skallen, det ene program, der også tegner menuen, notifikationerne, popups for lydstyrke og lysstyrke og låseskærmen. Derfor matcher dens tema perfekt alt det andet, og derfor åbner et panel med det samme i stedet for at starte en ny app.

## Hvad der er på den som standard

Topbjælken har tre sektioner:

- **Venstre:** Omarchy-logoet (som åbner Omarchy-menuen) og arbejdsområdeindikatorerne.
- **Midten:** status[indikatorerne](#indicators), uret, Elsewhen (et verdensur), vejret og et Omarchy-opdateringsbadge.
- **Højre:** systembakken (ikoner fra kørende apps), tastaturlayoutet, agenter, bluetooth, lyd, netværk, skærm og strøm.

![Venstre side af topbjælken: Omarchy-logoet og arbejdsområdenumrene](images/top-bar-left.webp)
![Midten af topbjælken: statusindikatorer, uret, verdensuret og vejret](images/top-bar-center.webp)

![Højre side af topbjælken: bakken, derefter agenter, bluetooth, lyd, skærm, netværk og strøm](images/top-bar-right.webp)

Nogle få af dem vises kun, når de har noget at sige:

- Tastaturlayoutet vises kun, hvis du har konfigureret mere end ét layout eller én inputmetode.
- Opdateringsbadget vises kun, når der venter en Omarchy-opdatering.
- En kamera-widget vises til højre, mens dit webcam er i brug, med gamma, kontrast og mætning for dets billede.
- En Shure MV7+-widget vises til højre, mens den mikrofon er tilsluttet.

## At klikke rundt

Næsten hver widget gør noget ved venstre-, højre- og midterklik, og flere reagerer på rulning. Det er den del, folk overser: højre- og midterknapperne er der, hvor meget af det gode gemmer sig.

| Widget | Venstre | Højre | Midten / rul |
| --- | --- | --- | --- |
| Menu | Omarchy-menu | Ny terminal | — |
| Arbejdsområder | Fokuser det arbejdsområde på denne skærm | — | Rul: næste/forrige arbejdsområde |
| Ur | Kalender-popup | Skift etiketformat i cyklus | Midten: tidszonevælger |
| Verdensur | Verdensur-panel | Opdater | Midten: opdater |
| Vejr | Vejrudsigt-popup | Fuld vejrudsigt som en notifikation | Midten: opdater |
| Lyd | Lydpanel | Slå lyden fra | Midten: panel · rul: lydstyrke |
| Mikrofon | Slå mikrofonen fra | — | Midten: lydpanel · rul: indgangslydstyrke |
| Netværk | Netværkspanel | — | — |
| Bluetooth | Bluetooth-panel | Slå radioen til/fra | — |
| Skærm | Skærmpanel | — | Rul: lysstyrke |
| Strøm | Strømpanel | Slå batteriprocenten til/fra | — |
| Medier | Afspil/pause | Coverbillede-popup | Midten: næste · rul: forrige/næste |
| Agenter | Agentpanel | Start din agent | Midten: opdater forbrug |
| Bakke | Hold musen over for at vise skuffen | Højreklik på chevronen for at administrere | — |
| Omarchy-opdatering | Kør opdateringen | — | — |

Ikke alt i den tabel er på din topbjælke fra start. Mediewidgetten (hvad der spiller nu, med et rullende nummer og kunstner) og mikrofonwidgetten er begge indbyggede, men slået fra som standard. Tilføj dem, hvis du vil have dem, som beskrevet under [omarrangering af bjælken](#rearranging-the-bar).

## Panelerne

At klikke på et ikon på topbjælken åbner et panel, som er en rigtig popup med skydere, lister og tastaturnavigation i stedet for et værktøjstip. Hvert panel har også en genvej, så du aldrig behøver at sigte efter en glyf på 16 pixel:

| Genvej | Panel |
| --- | --- |
| `Super + Ctrl + A` | Lyd |
| `Super + Ctrl + N` | Netværk |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Skærm |
| `Super + Ctrl + P` | Strøm |
| `Super + Ctrl + Alt + D` | Kalender |
| `Super + Ctrl + Alt + E` | Verdensur |
| `Super + Ctrl + X` | Agenter |
| `Super + Ctrl + 1-9` | Slå det n'te panel i højre sektion til/fra |

Bluetooth, Lyd, Skærm og Strøm findes også i Omarchy-menuen under _Opsætning > Hardware_, og Wi-Fi under _Opsætning > Netværk_, hver især så længe dens ikon er på bjælken.

Panelerne er ikke bare aflæsninger. Det er der, du rent faktisk gør tingene:

- **Lyd** har en hovedlydstyrkeskyder, en vælger til outputenhed og en mixer pr. app, så du kan skrue ned for den ene browserfane uden at røre alt det andet.
- **Netværk** scanner efter Wi-Fi, viser signalstyrke, opretter forbindelse og lader dig vælge en DNS-udbyder.
- **Bluetooth** viser dine enheder med forbind/afbryd og batteriniveauer. Parring af en ny enhed er dækket under [lyd og Bluetooth](#sound-and-bluetooth).
- **Strøm** viser dit batteris opladning, størrelse og sundhed, og hvor meget batteri den sidste dvale brugte. Den viser de sidste 24 timers batteriniveau og tid på strøm i et diagram (hold musen over en time for at se, hvad den brugte) sammen med din skærmtændt-tid. Den begrænser også opladning for at skåne batteriet (med en engangsopladning til 100% til når du rejser) og skifter strømprofiler (den husker et separat valg for batteri og AC).
- **Skærm** viser én skærm ad gangen med dens lysstyrke, tekststørrelse, skalering, opløsning og opdateringshastighed. Med mere end én skærm viser et kort nedenunder dem alle i deres relative størrelser: træk én hen ved siden af en anden for at arrangere dem, højreklik på én for at rotere den, eller skift hele opsætningen mellem Extend og Mirror. Se [skærme](34-monitors.md) for mere.
- **Ur** åbner et månedsgitter med ISO-ugenumre og mulighed for at skifte måned.
- **Verdensur** holder en række pr. by med dens vejr, og hvordan dens dag går. Søgning finder byer såvel som tidszoner, så Fort Lauderdale er Fort Lauderdale og ikke New York. Hvis linjen øverst nævner den forkerte by, så klik på den og sig, hvor du er. Vælg et sted i en anden tidszone, og systemuret flytter også derhen, hvilket er praktisk, når du rejser. Hold musen over en by, og klik på personknappen for at sige, hvem der bor der: almindelige navne eller `@` GitHub-brugernavne for at tage deres ansigter med.

Hvert panel tager imod tastaturet såvel som musen: pilene flytter, `Return` aktiverer, `Tab` går til nabopanelet, og `Esc` lukker.

`Super + Ctrl + 1-9` tæller paneler fra venstre mod højre i højre sektion og springer bakken over, da den ikke har sit eget panel. Så nummeret svarer til det ikon, du ville pege på.

### Tailscale og Dropbox

To widgets mere vises på topbjælken, først når du installerer den tilsvarende tjeneste fra _Installér > Tjeneste_, og begge gør mere end at rapportere status. Se [kommercielle apps og tjenester](22-commercial-apps-services.md) om selve tjenesterne.

**Tailscale**-panelet forbinder og afbryder dit tailnet (det private netværk, Tailscale laver af dine maskiner), skifter mellem konti og vælger en exit node, en maskine, som din internettrafik forlader netværket igennem (både dine egne maskiner og Mullvad-regioner vises på den liste).

Den gennemser også dine maskiner. Med én valgt sender `s` filer til den via Taildrop, Tailscales filoverførsel, hvilket er den hurtigste måde at flytte en fil til din telefon eller en anden bærbar på. `c` kopierer maskinens IP, `n` dens navn og `d` dens fulde DNS-navn. Der er også en send-knap på hver maskinrække, hvis du hellere vil klikke. Det samme fra terminalen er `omarchy tailscale send <machine> [file...]`. Se [netværk](36-networking.md) for mere.

**Dropbox**-panelet håndterer login, viser, hvor meget lagerplads du har brugt, og viser nyligt synkroniserede filer.

Hvis du fjerner en af tjenesterne, forsvinder dens widget igen fra topbjælken.

## Lyd og Bluetooth

To paneler dækker alt om, hvad du hører, og hvad der hører dig: Lyd på `Super + Ctrl + A` og Bluetooth på `Super + Ctrl + B`. Begge åbner også fra deres ikoner i topbjælken.

### Tilslutning af Bluetooth-hovedtelefoner, -højttalere, -mus og -tastaturer

1. Sæt enheden i parringstilstand. Det er som regel et langt tryk på dens tænd/sluk- eller Bluetooth-knap, indtil en lampe blinker.
2. Åbn Bluetooth-panelet med `Super + Ctrl + B`. Det scanner, så snart det åbner. Hvis Bluetooth er slået fra, så slå det til i panelet først.
3. Find enheden under _TILGÆNGELIGE_, og tryk på _Par_.

Det var det. Enheden flytter op til _FORBUNDET_, og fra da af genopretter den forbindelsen af sig selv, når den tændes i nærheden. Den bliver i panelet under _PARREDE_, mens den er væk, hvor du kan _Forbinde_ den manuelt, _Afbryde_ den eller _Glemme_ den for at starte forfra.

Hvis lyden bliver ved med at komme ud af den bærbare, efter at hovedtelefonerne er forbundet, så vælg dem som output i Lyd-panelet.

### Valg af, hvor lyden kommer ud og går ind

Lydpanelet har tre dele:

- _UDGANG_ har lydstyrken og alle steder, lyden kan komme ud: den bærbare computers højttalere, hovedtelefoner, en skærm via HDMI, en Bluetooth-højttaler. Klik på et sted for at sende alt derhen, inklusive det, der allerede spiller. AirPods med støjreduktion viser også deres batteri og tre lyttetilstande her: _Støjfri_ lukker verden ude, _Adaptiv_ tilpasser sig den, og _Transparent_ lukker den ind.
- _INDGANG_ gør det samme for mikrofoner.
- _KILDER_ viser hver app, der laver lyd lige nu, med sin egen lydstyrke, så du kan skrue ned for én browserfane eller et spil uden at røre resten. Den vises kun, mens noget spiller.

På tastaturet gør lydstyrke- og mute-tasterne, hvad du ville forvente, og `Alt` sammen med lydstyrke op eller ned flytter i finere trin. `Shift + Mute` springer til næste udgang, hvilket er den hurtige måde at skifte mellem højttalere og hovedtelefoner på. Mikrofon-mute-tasten slår mikrofonen fra.

### Fra terminalen

| Kommando | Hvad den gør |
| --- | --- |
| `omarchy bluetooth status` | Om Bluetooth er slået til, og hvad der er forbundet |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radioen, husket på tværs af genstarter |
| `omarchy bluetooth scan` | Led efter enheder i nærheden |
| `omarchy bluetooth pair "AirPods Pro"` | Par, stol på og forbind en enhed efter navn eller adresse |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Samme som panelets knapper |
| `omarchy audio output switch` | Spring til næste udgang |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Lydstyrke, eller `+1` og `-1` for fine trin |
| `omarchy audio input mute` | Slå mikrofonen fra eller til |

Hvis lyd eller Bluetooth holder helt op med at virke, se [fejlfinding](50-troubleshooting.md).

## Indikatorer

Den lille klynge i midten er indikator-widgetten. Det er statusglyffer for tilstande, du har slået til: forstyr ikke, natlys, en [påmindelse](13-reminders.md) i kø, en aktiv skærmoptagelse og hold vågen, plus røde advarsler, mens sudo uden adgangskode eller [login uden adgangskode](49-security.md#passwordless-login) er slået til. De lyser, når tilstanden er aktiv, og holder sig ellers af vejen. Hold musen lige ved siden af dem, hvor de inaktive ville sidde, og de toner frem nedtonet, så du kan klikke på en for at slå den til uden at kende dens genvej. At klikke på en aktiv slår den fra igen. Én mere er kun status: en fjernsession lyser rødt, mens nogen er forbundet til denne maskine gennem gliff. Selve tilstandene er dækket i [skiftefunktioner](16-toggles-idle-screensaver.md).

Hvis du hellere vil have, at de altid er synlige, så sæt `alwaysShow` til `true` på posten `omarchy.indicators` i [konfigurationsfilen](#the-config-file). Og hvis du kun bryder dig om nogle af dem, så angiv dem, du vil have, i `items`: `["Dnd", "Reminder", "NightLight"]`. Du kan have mere end én indikator-widget, så forskellige sektioner kan vise forskellige delmængder.

## Omarrangering af bjælken

Du behøver ikke at åbne en konfigurationsfil for at flytte ting. Du gør det med musen:

- **Flyt bjælken.** Tag fat i et tomt stykke af bjælken omkring midten, og træk det mod en anden skærmkant, og bjælken flytter derhen. Venstre, højre, top eller bund virker alle, og hver widget tilpasser sig (lodrette bjælker falder tilbage til kompakte former kun med ikoner). Et klik-og-hold starter det samme træk.
- **Skift dens baggrund.** Dobbeltklik med venstre knap på det samme tomme sted for at bladre bjælkens baggrund fra klar til glasagtig til uigennemsigtig.
- **Flyt en widget.** Træk en vilkårlig widget for at omarrangere den eller smide den ind i en anden sektion. De andre widgets glider fra hinanden for at gøre plads, hvor den vil lande.

Midten af bjælken er en boks: hvad der end er i den, forbliver centreret som én gruppe, og widgets på hver side af den hænger ud fra dens kanter. Mens du trækker en widget, vises boksen som en kontur, eller en linje på tværs af bjælken, når den er tom, og du kan slippe ind i den eller ved siden af den. Når et slip ville lande i boksen, vokser boksen for at tage widgetten ind.

En widget, du vil have i nærheden, men ikke altid i syne, kan komme i bakkens skuffe: træk den over på bakken, og skuffen åbner for at tage den. Den sidder der efter app-ikonerne, vises, hver gang skuffen gør, og holder sin skuffe åben, mens dens panel er oppe. Træk den tilbage ud på bjælken for at sætte den tilbage.

Hvis du hellere vil vælge fra en menu, har _Udseende > Menubjælke_ placeringen, og _Baggrund_ vælger, hvordan bjælken tegnes: _Uigennemsigtig_, _Glasagtig_ (gennemsigtig, med det bagved sløret) eller _Klar_.

De samme ting har kommandoer, hvilket er det, du vil have til en [dotfiles](44-dotfiles.md)-opsætning:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

For at tilføje eller fjerne en widget helt skal du bruge plugin-kommandoerne. `omarchy plugin list` udskriver hver widget, skallen kender, med dens id, og derefter:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### En proceslinje eller en menubjælke

Tre widgets mere er indbyggede og slået fra som standard, til en bjælke, der virker som den på den computer, du kom fra. De vises på en bjælke langs toppen eller bunden.

| Widget | Hvad den er | Slå den til |
| --- | --- | --- |
| Vinduesliste | Arbejdsområdets vinduer efter ikon og titel. Klik på et for at fokusere det, eller for at minimere det, du er i; midterklik lukker det | `omarchy plugin enable omarchy.window-list` |
| Menubjælke | Menuer til den app, du er i, og dens vinduer, og én til systemet, når Omarchy-menuen ikke er på bjælken | `omarchy plugin enable omarchy.menu-bar` |
| Skærmtitel | Omarchy-versionen og den hukommelse, der er fri | `omarchy plugin enable omarchy.screen-title` |

Vindueslisten og menubjælken bringer også minimerede vinduer tilbage, så med en af dem slået til kan du slå docken fra og stadig minimere.

Omarchy-menuen kan bære et ord ved siden af sit logo, såsom Start:

```bash
omarchy bar set omarchy.menu label Start
```

## At skjule bjælken

`Super + Shift + Space` slår bjælken fra og til igen. Paneler og genveje virker stadig, du får bare pixlerne tilbage. Den findes også i menuen under _Udseende > Menubjælke > Skjul_.

## Konfigurationsfilen

Det hele gemmes i `~/.config/omarchy/shell.json`, under nøglen `bar`. Her er en beskåret version:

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

`center` er boksen i midten af bjælken: alt i den centreres på skærmen som én gruppe. `centerBegin` og `centerEnd` hænger ud fra hver side af boksen, hvilket er sådan, uret forbliver klokkerent i midten, selv mens vejret og opdateringsbadget kommer og går. Sæt mere end én widget i `center`, og de centreres sammen; lad den stå tom, og `centerBegin` og `centerEnd` mødes i midten af bjælken.

Én regel, der er værd at internalisere: **når du først har din egen `shell.json`, er det den, der tæller**. Indtil du tilpasser noget, læser skallen Omarchys standardfil. I det øjeblik du trækker en widget, kører `omarchy bar` eller selv redigerer filen, ejer du den. Omarchy fletter ikke sine standarder ind i din fil, så nye standardwidgets i fremtidige Omarchy-udgivelser vises ikke automatisk på din bjælke. `omarchy bar defaults` sætter det leverede layout tilbage, hver gang du vil have en ren tavle.

Den samme fil holder også dine inaktivitetstider på øverste niveau, uden for nøglen `bar`. Se [inaktivitet](16-toggles-idle-screensaver.md#idle).
