# Den øverste bjælke

Strimlen langs toppen af din skærm er den øverste bjælke. Den viser dine arbejdsområder, uret og status for lyd, netværk, batteri og resten, og hvert ikon på den åbner et panel, hvor du ændrer de ting. Det er den ene del af skrivebordet, der altid er på skærmen, så det er værd at vide, hvad alle de små symboler gør.

Den øverste bjælke er en del af Omarchy-skallen, det ene program, der også tegner menuen, notifikationerne, popupperne for lydstyrke og lysstyrke og låseskærmen. Derfor passer dens tema perfekt til alt andet, og derfor åbner et panel øjeblikkeligt i stedet for at starte en ny app.

## Hvad der er på den som standard

Den øverste bjælke har tre sektioner:

- **Venstre:** Omarchy-logoet (som åbner Omarchy-menuen) og arbejdsområdeindikatorerne.
- **Midten:** status[indikatorerne](#indicators), uret, Elsewhen (et verdensur), vejret og et Omarchy-opdateringsmærke.
- **Højre:** systembakken (ikoner fra kørende apps), tastaturlayoutet, agenter, bluetooth, lyd, netværk, skærm og strøm.

![Venstre side af den øverste bjælke: Omarchy-logoet og arbejdsområdenumrene](images/top-bar-left.webp)
![Midten af den øverste bjælke: statusindikatorer, uret, verdensuret og vejret](images/top-bar-center.webp)

![Højre side af den øverste bjælke: bakken, derefter agenter, bluetooth, lyd, skærm, netværk og strøm](images/top-bar-right.webp)

Nogle få af dem vises kun, når de har noget at sige:

- Tastaturlayoutet vises kun, hvis du har konfigureret mere end ét layout eller mere end én inputmetode.
- Opdateringsmærket vises kun, når der venter en Omarchy-opdatering.
- En kamerawidget vises til højre, mens dit webcam er i brug, med gamma, kontrast og mætning for dets billede.
- En Shure MV7+-widget vises til højre, mens den mikrofon er tilsluttet.

## Klik rundt

Næsten hver widget gør noget ved venstre-, højre- og midterklik, og flere reagerer på rulning. Det er den del, folk overser: Det er på højre- og midterknappen, at meget af det gode gemmer sig.

| Widget | Venstre | Højre | Midten / rul |
| --- | --- | --- | --- |
| Menu | Omarchy-menu | Ny terminal | — |
| Arbejdsområder | Fokuser det arbejdsområde på denne skærm | — | Rul: næste/forrige arbejdsområde |
| Ur | Popup med kalender | Skift etikettens format i cyklus | Midten: tidszonevælger |
| Verdensur | Panel til verdensur | Opdater | Midten: opdater |
| Vejr | Popup med vejrudsigt | Fuldt vejr som en notifikation | Midten: opdater |
| Lyd | Lydpanel | Slå lyd fra | Midten: panel · rul: lydstyrke |
| Mikrofon | Slå mikrofonen fra | — | Midten: lydpanel · rul: inputlydstyrke |
| Netværk | Netværkspanel | — | — |
| Bluetooth | Bluetooth-panel | Slå radioen til/fra | — |
| Skærm | Skærmpanel | — | Rul: lysstyrke |
| Strøm | Strømpanel | Slå batteriprocenten til/fra | — |
| Medier | Afspil/pause | Popup med coverbillede | Midten: næste · rul: forrige/næste |
| Agenter | Agentpanel | Start din agent | Midten: opdater forbrug |
| Bakke | Hold musen over for at vise skuffen | Højreklik på chevronen for at administrere | — |
| Omarchy-opdatering | Kør opdateringen | — | — |

Ikke alt i den tabel er på din øverste bjælke fra start. Mediewidgeten (det, der spiller nu, med et rullende nummer og kunstner) og mikrofonwidgeten er begge indbyggede, men slået fra som standard. Tilføj dem, hvis du vil have dem, som beskrevet under [omarrangering af bjælken](#rearranging-the-bar).

## Panelerne

At klikke på et ikon på den øverste bjælke åbner et panel, som er en ordentlig popup med skydere, lister og tastaturnavigation i stedet for et værktøjstip. Hvert panel har også en genvejstast, så du aldrig behøver at sigte efter et symbol på 16 pixel:

| Genvejstast | Panel |
| --- | --- |
| `Super + Ctrl + A` | Lyd |
| `Super + Ctrl + N` | Netværk |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Skærm |
| `Super + Ctrl + P` | Strøm |
| `Super + Ctrl + Alt + D` | Kalender |
| `Super + Ctrl + Alt + E` | Verdensur |
| `Super + Ctrl + X` | Agenter |
| `Super + Ctrl + 1-9` | Skift det n'te panel i højre sektion |

Panelerne er ikke bare aflæsninger. Det er der, du rent faktisk gør tingene:

- **Lyd** har en skyder til masterlydstyrke, en vælger til outputenhed og en mixer per app, så du kan skrue ned for den ene fane i browseren uden at røre ved alt andet.
- **Netværk** scanner efter Wi-Fi, viser signalstyrke, opretter forbindelse og lader dig vælge en DNS-udbyder.
- **Bluetooth** viser dine enheder med tilslut/afbryd og batteriniveauer. Parring af en ny enhed er dækket under [lyd og Bluetooth](#sound-and-bluetooth).
- **Strøm** viser dit batteris opladning, størrelse og sundhed, og hvor meget batteri den seneste dvale brugte. Den viser de seneste 24 timers batteriniveau og tid på strøm som et diagram (hold musen over en time for at se, hvad den brugte) sammen med din tid med skærmen tændt. Den begrænser også opladning for at skåne batteriet (med en engangsopladning til 100 % til når du rejser) og skifter strømprofiler (den husker et separat valg for batteri og AC).
- **Skærm** viser én skærm ad gangen med dens lysstyrke, tekststørrelse, skalering, opløsning og opdateringshastighed. Med mere end én skærm viser et kort nedenunder dem alle i deres relative størrelser: Træk én hen ved siden af en anden for at arrangere dem, højreklik på én for at rotere den, eller skift hele opsætningen mellem Extend og Mirror. Se [skærme](34-monitors.md) for mere.
- **Ur** åbner et månedsgitter med ISO-ugenumre og trin mellem måneder.
- **Verdensur** holder en række per by med dens vejr, og hvordan dens dag går. Søgning finder byer såvel som tidszoner, så Fort Lauderdale er Fort Lauderdale og ikke New York. Hvis linjen øverst nævner den forkerte by, så klik på den og sig, hvor du er. Vælg et sted i en anden tidszone, og systemuret flytter også derhen, hvilket er praktisk, når du rejser. Hold musen over en by, og klik på personknappen for at sige, hvem der bor der: almindelige navne eller `@` GitHub-brugernavne for at få deres ansigter med.

Hvert panel tager imod tastaturet såvel som musen: Pilene flytter, `Return` aktiverer, `Tab` træder til nabopanelet, og `Esc` lukker.

`Super + Ctrl + 1-9` tæller paneler fra venstre mod højre i højre sektion og springer bakken over, da den ikke har sit eget panel. Så nummeret passer til det ikon, du ville pege på.

### Tailscale og Dropbox

To widgets mere vises kun på den øverste bjælke, når du installerer den tilsvarende tjeneste fra _Install > Service_, og begge gør mere end at rapportere status. Se [kommercielle apps og tjenester](22-commercial-apps-services.md) for selve tjenesterne.

**Tailscale**-panelet opretter og afbryder forbindelsen til dit tailnet (det private netværk, Tailscale laver af dine maskiner), skifter mellem konti og vælger en exit node, en maskine, som din internettrafik går ud igennem (både dine egne maskiner og Mullvad-regioner vises på den liste).

Det gennemser også dine maskiner. Når én er valgt, sender `s` filer til den via Taildrop, Tailscales filoverførsel, som er den hurtigste måde at flytte en fil til din telefon eller en anden bærbar på. `c` kopierer maskinens IP, `n` dens navn og `d` dens fulde DNS-navn. Der er også en send-knap på hver maskinrække, hvis du hellere vil klikke. Det samme fra terminalen er `omarchy tailscale send <machine> [file...]`. Se [netværk](36-networking.md) for mere.

**Dropbox**-panelet håndterer login, viser, hvor meget lagerplads du har brugt, og viser nyligt synkroniserede filer.

Fjerner du en af tjenesterne, forsvinder dens widget igen fra den øverste bjælke.

## Lyd og Bluetooth

To paneler dækker alt om, hvad du hører, og hvad der hører dig: Lyd på `Super + Ctrl + A` og Bluetooth på `Super + Ctrl + B`. Begge åbner også fra deres ikoner på den øverste bjælke.

### Tilslut Bluetooth-hovedtelefoner, højttalere, mus og tastaturer

1. Sæt enheden i parringstilstand. Det er som regel et langt tryk på dens tænd/sluk- eller Bluetooth-knap, indtil en lampe blinker.
2. Åbn Bluetooth-panelet med `Super + Ctrl + B`. Det scanner, så snart det åbner. Hvis Bluetooth er slået fra, så slå det til i panelet først.
3. Find enheden under _AVAILABLE_, og tryk på _Pair_.

Det er det. Enheden flytter op til _CONNECTED_, og fra da af opretter den selv forbindelse igen, når den tændes i nærheden. Den bliver i panelet under _PAIRED_, mens den er væk, hvor du kan _Connect_ den manuelt, _Disconnect_ den eller _Forget_ den for at starte forfra.

Hvis lyden bliver ved med at komme ud af den bærbare, efter hovedtelefonerne har oprettet forbindelse, så vælg dem som output i Lyd-panelet.

### Vælg, hvor lyden kommer ud og går ind

Lydpanelet har tre dele:

- _OUTPUT_ har lydstyrken og alle steder, lyden kan gå hen: den bærbare computers højttalere, hovedtelefoner, en skærm via HDMI, en Bluetooth-højttaler. Klik på et sted for at sende alt derhen, også det, der allerede spiller.
- _INPUT_ gør det samme for mikrofoner.
- _SOURCES_ viser hver app, der laver lyd lige nu, med sin egen lydstyrke, så du kan skrue ned for én fane i browseren eller et spil uden at røre ved resten. Den vises kun, mens noget spiller.

På tastaturet gør lydstyrke- og mute-tasterne, hvad du forventer, og `Alt` med lydstyrke op eller ned flytter i finere trin. `Shift + Mute` springer til næste output, hvilket er den hurtige måde at skifte mellem højttalere og hovedtelefoner på. Mikrofonens mute-tast slår mikrofonen fra.

### Fra terminalen

| Kommando | Hvad den gør |
| --- | --- |
| `omarchy bluetooth status` | Om Bluetooth er slået til, og hvad der er tilsluttet |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radioen, husket på tværs af genstarter |
| `omarchy bluetooth scan` | Led efter enheder i nærheden |
| `omarchy bluetooth pair "AirPods Pro"` | Par, stol på og tilslut en enhed efter navn eller adresse |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Det samme som panelets knapper |
| `omarchy audio output switch` | Spring til næste output |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Lydstyrke, eller `+1` og `-1` for fine trin |
| `omarchy audio input mute` | Slå mikrofonen til eller fra |

Hvis lyd eller Bluetooth helt holder op med at virke, se [fejlfinding](50-troubleshooting.md).

## Indikatorer

Den lille klynge i midten er indikatorwidgeten. Det er statussymboler for tilstande, du har slået til: forstyr ikke, natlys, en [påmindelse](13-reminders.md) i kø, en aktiv skærmoptagelse og hold vågen, plus røde advarsler, mens sudo uden adgangskode eller [login uden adgangskode](49-security.md#passwordless-login) er slået til. De lyser, når tilstanden er aktiv, og holder sig ellers af vejen. Hold musen lige ved siden af dem, hvor de inaktive ville sidde, og de fader ind nedtonet, så du kan klikke på én for at slå den til uden at kende dens genvejstast. At klikke på en aktiv slår den fra igen. Én mere er kun status: En fjernsession lyser rødt, mens nogen er tilsluttet til denne maskine via gliff. Selve tilstandene er dækket i [omskiftere](16-toggles-idle-screensaver.md).

Hvis du hellere vil have, at de altid er synlige, så sæt `alwaysShow` til `true` på posten `omarchy.indicators` i [konfigurationsfilen](#the-config-file). Og hvis du kun interesserer dig for nogle af dem, så angiv dem, du vil have, i `items`: `["Dnd", "Reminder", "NightLight"]`. Du kan have mere end én indikatorwidget, så forskellige sektioner kan vise forskellige delmængder.

## Omarrangering af bjælken

Du behøver ikke åbne en konfigurationsfil for at flytte ting. Du gør det med musen:

- **Flyt bjælken.** Tag fat i et tomt område på bjælken omkring midten, og træk det mod en anden skærmkant, så flytter bjælken derhen. Venstre, højre, top eller bund virker alle, og hver widget tilpasser sig (lodrette bjælker falder tilbage til kompakte former kun med ikoner). Et klik-og-hold starter det samme træk.
- **Skift dens baggrund.** Dobbeltklik med venstre knap på det samme tomme område for at lade bjælkens baggrund skifte i cyklus fra klar til glasagtig til uigennemsigtig.
- **Flyt en widget.** Træk enhver widget for at omarrangere den eller smide den ind i en anden sektion. De andre widgets glider til side for at gøre plads, hvor den vil lande.

Midten af bjælken er en boks: Det, der er i den, forbliver centreret som én gruppe, og widgets på begge sider af den hænger ud fra dens kanter. Mens du trækker en widget, vises boksen som en kontur eller en linje på tværs af bjælken, når den er tom, og du kan slippe i den eller ved siden af den. Når et slip ville lande i boksen, vokser boksen for at tage widgeten ind.

En widget, du vil have i nærheden, men ikke altid i syne, kan komme i bakkens skuffe: Træk den hen på bakken, og skuffen åbner for at tage imod den. Den sidder der efter appikonerne, vises, hver gang skuffen gør, og holder sin skuffe åben, mens dens panel er oppe. Træk den tilbage ud på bjælken for at sætte den tilbage.

Hvis du hellere vil vælge fra en menu, har _Appearance > Menu Bar_ positionen, og _Bar Background_ vælger, hvordan bjælken tegnes: _Opaque Bar_, _Glassy Bar_ (gennemsigtig, med det bagved sløret) eller _Clear Bar_.

De samme ting har kommandoer, hvilket er det, du vil have til en [dotfiles](44-dotfiles.md)-opsætning:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

For at tilføje eller fjerne en widget helt skal du bruge pluginkommandoerne. `omarchy plugin list` udskriver hver widget, skallen kender, med dens id, og derefter:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Skjul bjælken

`Super + Shift + Space` slår bjælken fra og til igen. Paneler og genvejstaster virker stadig, du får bare pixlerne tilbage. Den er også i menuen under _Appearance > Menu Bar > Hide Bar_.

## Konfigurationsfilen

Det hele gemmes i `~/.config/omarchy/shell.json` under nøglen `bar`. Her er en beskåret version:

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

Hver widget er én post i et af de fem layoutarrays, og dens indstillinger sidder inline på den post. Der er ingen separat indstillingsfil og intet `config`-underobjekt. Urets `format`, `formatAlt` (det, højreklik skifter til i cyklus) og `verticalFormat` bor alle lige der på `{ "id": "omarchy.clock" }`.

`center` er boksen i midten af bjælken: Alt i den centreres på skærmen som én gruppe. `centerBegin` og `centerEnd` hænger ud fra hver side af boksen, hvilket er sådan, uret forbliver nøjagtigt i midten, selv mens vejret og opdateringsmærket kommer og går. Sæt mere end én widget i `center`, og de centreres sammen; lad den være tom, og `centerBegin` og `centerEnd` mødes i midten af bjælken.

En regel, der er værd at internalisere: **Når du først har din egen `shell.json`, er det den, der tæller**. Indtil du tilpasser noget, læser skallen Omarchys standardfil. I det øjeblik du trækker en widget, kører `omarchy bar` eller selv redigerer filen, ejer du den. Omarchy fletter ikke sine standarder ind i din fil, så nye standardwidgets i fremtidige Omarchy-udgivelser vises ikke automatisk på din bjælke. `omarchy bar defaults` sætter det leverede layout tilbage, når du vil have en ren tavle.

Samme fil rummer også dine tider for inaktivitet på øverste niveau uden for nøglen `bar`. Se [inaktivitet](16-toggles-idle-screensaver.md#idle).
