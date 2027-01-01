# Den översta listen

Listen längs överkanten på skärmen är den översta listen. Den visar dina arbetsytor, klockan och tillståndet för ljud, nätverk, batteri och resten, och varje ikon på den öppnar en panel där du ändrar de sakerna. Det är den enda delen av skrivbordet som alltid finns på skärmen, så det är värt att veta vad alla de där små glyferna gör.

Den översta listen är en del av Omarchy-skalet, det enda programmet som också ritar menyn, aviseringarna, popup-fönstren för volym och ljusstyrka och låsskärmen. Det är därför den temamässigt passar perfekt ihop med allt annat och varför en panel öppnas ögonblickligen i stället för att starta en ny app.

## Vad som finns på den som standard

Den översta listen har tre sektioner:

- **Vänster:** Omarchy-logotypen (som öppnar Omarchy-menyn) och arbetsyteindikatorerna.
- **Mitten:** status[indikatorerna](#indicators), klockan, Elsewhen (en världsklocka), vädret och ett märke för Omarchy-uppdatering.
- **Höger:** systemfältet (ikoner från appar som körs), tangentbordslayouten, agenter, bluetooth, ljud, nätverk, skärm och ström. När flera personer [delar datorn](49-security.md#sharing-a-computer) finns det en ikon i slutet för att växla mellan dem.

![Den vänstra delen av den översta listen: Omarchy-logotypen och arbetsytenumren](images/top-bar-left.webp)
![Mitten av den översta listen: statusindikatorer, klockan, världsklockan och vädret](images/top-bar-center.webp)

![Den högra delen av den översta listen: systemfältet, sedan agenter, bluetooth, ljud, skärm, nätverk och ström](images/top-bar-right.webp)

Några av dem visas bara när de har något att säga:

- Tangentbordslayouten visas bara om du har konfigurerat mer än en layout eller inmatningsmetod.
- Uppdateringsmärket visas bara när en Omarchy-uppdatering väntar.
- En kamerawidget visas till höger medan din webbkamera används, med gamma, kontrast och mättnad för dess bild.
- En widget för Shure MV7+ visas till höger medan den mikrofonen är ansluten.

## Klicka runt

Nästan varje widget gör något vid vänsterklick, högerklick och mittenklick, och flera reagerar på scrollning. Det här är delen folk missar: höger- och mittenknapparna är där mycket av det bra gömmer sig.

| Widget | Vänster | Höger | Mitten / scroll |
| --- | --- | --- | --- |
| Meny | Omarchy-menyn | Ny terminal | — |
| Arbetsytor | Fokusera den arbetsytan på den här skärmen | — | Scroll: nästa/föregående arbetsyta |
| Klocka | Popup-fönster med kalender | Växla etikettens format i cykel | Mitten: tidszonsväljare |
| Världsklocka | Panel för världsklocka | Uppdatera | Mitten: uppdatera |
| Väder | Popup-fönster med prognos | Fullständigt väder som en avisering | Mitten: uppdatera |
| Ljud | Ljudpanel | Stäng av ljudet | Mitten: panel · scroll: volym |
| Mikrofon | Stäng av mikrofonen | — | Mitten: ljudpanel · scroll: ingångsvolym |
| Nätverk | Nätverkspanel | — | — |
| Bluetooth | Bluetooth-panel | Växla radion | — |
| Skärm | Skärmpanel | — | Scroll: ljusstyrka |
| Ström | Strömpanel | Växla batteriprocenten | — |
| Media | Spela/pausa | Popup-fönster med omslagsbild | Mitten: nästa · scroll: föregående/nästa |
| Agenter | Agentpanel | Starta din agent | Mitten: uppdatera användning |
| Systemfält | Hovra för att visa lådan | Högerklicka på chevronen för att hantera | — |
| Omarchy-uppdatering | Kör uppdateringen | — | — |

Allt i den tabellen finns inte på din översta list som standard. Både mediawidgeten (vad som spelas nu, med ett scrollande spår och artist) och mikrofonwidgeten är inbyggda men avstängda som standard. Lägg till dem om du vill ha dem, så som det beskrivs under [ordna om listen](#rearranging-the-bar).

## Panelerna

Att klicka på en ikon på den översta listen öppnar en panel, vilket är ett riktigt popup-fönster med reglage, listor och tangentbordsnavigering snarare än en verktygstipsruta. Var och en har också en snabbtangent, så du aldrig behöver sikta på en 16-pixlars glyf:

| Snabbtangent | Panel |
| --- | --- |
| `Super + Ctrl + A` | Ljud |
| `Super + Ctrl + N` | Nätverk |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Skärm |
| `Super + Ctrl + P` | Ström |
| `Super + Ctrl + Alt + D` | Kalender |
| `Super + Ctrl + Alt + E` | Världsklocka |
| `Super + Ctrl + X` | Agenter |
| `Super + Ctrl + 1-9` | Växla den n:te panelen i den högra sektionen |

Bluetooth, Audio, Display och Power finns också i Omarchy-menyn under _Setup > Hardware_, och Wi-Fi under _Setup > Network_, var och en så länge dess ikon finns på listen.

Panelerna är inte avläsningar. De är där du faktiskt gör saken:

- **Ljud** har ett huvudvolymreglage, en väljare för utmatningsenhet och en mixer per app, så du kan sänka den där enda webbläsarfliken utan att röra allt annat.
- **Nätverk** söker efter Wi-Fi, visar signalstyrka, ansluter och låter dig välja en DNS-leverantör.
- **Bluetooth** listar dina enheter med anslut/koppla från och batterinivåer. Att para en ny enhet beskrivs under [ljud och Bluetooth](#sound-and-bluetooth).
- **Ström** visar ditt batteris laddning, storlek och hälsa, och hur mycket batteri den senaste vilan använde. Den ritar ett diagram över de senaste 24 timmarnas batterinivå och tid på ström (hovra över en timme för att se vad den använde) tillsammans med din tid med skärmen på. Den begränsar också laddningen för att skona batteriet (med en engångsfyllning till 100% när du reser), och växlar strömprofiler (den kommer ihåg ett separat val för batteri och AC).
- **Skärm** visar en skärm i taget, med dess ljusstyrka, textstorlek, skala, upplösning och uppdateringsfrekvens. Med mer än en skärm visar en karta nedanför alla i deras relativa storlekar: dra en bredvid en annan för att arrangera dem, högerklicka på en för att rotera den, eller växla hela konfigurationen mellan Extend och Mirror. Se [skärmar](34-monitors.md) för mer.
- **Klocka** öppnar ett månadsrutnät med ISO-veckonummer och stegning mellan månader.
- **Världsklocka** har en rad per stad, med dess väder och hur dess dag går. Sökningen hittar orter såväl som tidszoner, så Fort Lauderdale är Fort Lauderdale och inte New York. Om raden längst upp anger fel stad, klicka på den och berätta var du är. Välj någonstans i en annan tidszon så flyttar systemklockan dit också, vilket är praktiskt när du reser. Hovra över en stad och klicka på personknappen för att berätta vem som bor där: vanliga namn, eller `@` GitHub-handtag för att få med deras ansikten.

Varje panel tar också emot tangentbordet såväl som musen: pilarna flyttar, `Return` aktiverar, `Tab` går till grannpanelen och `Esc` stänger.

`Super + Ctrl + 1-9` räknar paneler från vänster till höger i den högra sektionen och hoppar över systemfältet eftersom det inte har någon egen panel. Så numret matchar ikonen du skulle peka på.

### Tailscale och Dropbox

Ytterligare två widgetar visas på den översta listen först när du installerar motsvarande tjänst från _Install > Service_, och båda gör mer än att rapportera status. Se [kommersiella appar och tjänster](22-commercial-apps-services.md) för själva tjänsterna.

**Tailscale**-panelen ansluter och kopplar från ditt tailnet (det privata nätverk som Tailscale gör av dina maskiner), växlar mellan konton och väljer en exit node, en maskin som din internettrafik går ut genom (både dina egna maskiner och Mullvad-regioner visas i den listan).

Den bläddrar också bland dina maskiner. Med en vald skickar `s` filer till den via Taildrop, Tailscales filöverföring, vilket är det snabbaste sättet att flytta en fil till din telefon eller en annan bärbar dator. `c` kopierar maskinens IP, `n` dess namn och `d` dess fullständiga DNS-namn. Det finns också en skicka-knapp på varje maskinrad, om du hellre klickar. Samma sak från terminalen är `omarchy tailscale send <machine> [file...]`. Se [nätverk](36-networking.md) för mer.

**Dropbox**-panelen hanterar inloggning, visar hur mycket lagringsutrymme du har använt och listar nyligen synkade filer.

Att ta bort någon av tjänsterna tar bort dess widget från den översta listen igen.

## Ljud och Bluetooth

Två paneler täcker allt om vad du hör och vad som hör dig: Audio på `Super + Ctrl + A` och Bluetooth på `Super + Ctrl + B`. Båda öppnas också från sina ikoner i den översta listen.

### Ansluta Bluetooth-hörlurar, högtalare, möss och tangentbord

1. Sätt enheten i parningsläge. Det är vanligtvis ett långt tryck på dess ström- eller Bluetooth-knapp tills en lampa blinkar.
2. Öppna Bluetooth-panelen med `Super + Ctrl + B`. Den skannar så snart den öppnas. Om Bluetooth är avstängt, slå på det i panelen först.
3. Hitta enheten under _AVAILABLE_ och tryck på _Pair_.

Det är allt. Enheten flyttar upp till _CONNECTED_, och från och med då ansluter den igen av sig själv när den är påslagen i närheten. Den stannar kvar i panelen under _PAIRED_ medan den är borta, där du kan _Connect_ den manuellt, _Disconnect_ den eller _Forget_ den för att börja om.

Om ljudet fortsätter att komma ut ur den bärbara datorn efter att hörlurarna har anslutits, välj dem som utgång i Audio-panelen.

### Välja var ljudet kommer ut och går in

Audio-panelen har tre delar:

- _OUTPUT_ har volymen och varje plats ljud kan gå till: den bärbara datorns högtalare, hörlurar, en skärm via HDMI, en Bluetooth-högtalare. Klicka på en för att skicka allt dit, inklusive det som redan spelas. AirPods med brusreducering visar också sitt batteri och tre lyssningslägen här: _Noiseless_ stänger ute världen, _Adaptive_ anpassar sig till den och _Transparent_ släpper in den.
- _INPUT_ gör samma sak för mikrofoner.
- _SOURCES_ listar varje app som gör ljud just nu med en egen volym, så du kan sänka en webbläsarflik eller ett spel utan att röra resten. Den visas bara medan något spelas.

På tangentbordet gör volym- och ljudavstängningsknapparna vad du förväntar dig, och `Alt` tillsammans med volym upp eller ner rör sig i finare steg. `Shift + Mute` hoppar till nästa utgång, vilket är det snabba sättet att växla mellan högtalare och hörlurar. Mikrofonens ljudavstängningsknapp stänger av mikrofonen.

### Från terminalen

| Kommando | Vad det gör |
| --- | --- |
| `omarchy bluetooth status` | Om Bluetooth är på och vad som är anslutet |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radion, ihågkommen över omstarter |
| `omarchy bluetooth scan` | Leta efter enheter i närheten |
| `omarchy bluetooth pair "AirPods Pro"` | Para, betro och anslut en enhet, efter namn eller adress |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Samma som panelens knappar |
| `omarchy audio output switch` | Hoppa till nästa utgång |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volym, eller `+1` och `-1` för fina steg |
| `omarchy audio input mute` | Stäng av eller slå på mikrofonen |

Om ljud eller Bluetooth slutar fungera helt, se [felsökning](50-troubleshooting.md).

## Indikatorer

Den lilla klungan i mitten är indikatorwidgeten. Det här är statusglyfer för lägen du har slagit på: stör ej, nattljus, en köad [påminnelse](13-reminders.md), en aktiv skärminspelning och håll dig vaken, plus varningar, röda i de flesta teman, medan lösenordslös sudo eller [lösenordslös inloggning](49-security.md#passwordless-login) är på. De lyser när läget är aktivt och håller sig annars ur vägen. Hovra precis bredvid dem, där de inaktiva skulle sitta, så tonas de in nedtonade, så du kan klicka på en för att slå på den utan att känna till dess snabbtangent. Att klicka på en aktiv stänger av den igen. En till är endast status: en fjärrsession lyser rött medan någon är ansluten till den här maskinen via gliff. Själva lägena beskrivs i [växlar](16-toggles-idle-screensaver.md).

Medan [Omarchy Dictation](15-text-extraction-dictation.md) lyssnar visas en mikrofon i listen. Klicka på den för att stoppa inspelningen och klistra in texten.

Om du hellre vill att de alltid ska vara synliga, sätt `alwaysShow` till `true` på posten `omarchy.indicators` i [konfigurationsfilen](#the-config-file). Och om du bara bryr dig om några av dem, lista dem du vill ha i `items`: `["Dnd", "Reminder", "NightLight"]`. Du kan ha mer än en indikatorwidget, så olika sektioner kan visa olika delmängder.

## Ordna om listen

Du behöver inte öppna en konfigurationsfil för att flytta saker. Du gör det med musen:

- **Flytta listen.** Ta tag i en tom yta på listen runt mitten och dra den mot en annan skärmkant, så flyttar listen dit. Vänster, höger, överst eller nederst fungerar alla, och varje widget anpassar sig (vertikala lister faller tillbaka till kompakta former med endast ikoner). Ett klick-och-håll startar samma dragning.
- **Ändra dess bakgrund.** Dubbelvänsterklicka på samma tomma yta för att cykla listens bakgrund från klar till glasig till ogenomskinlig.
- **Flytta en widget.** Dra valfri widget för att ordna om den eller kasta den in i en annan sektion. De andra widgetarna glider isär för att göra plats där den ska landa.

Mitten av listen är en låda: det som finns i den förblir centrerat som en grupp, och widgetarna på var sida om den hänger från dess kanter. Medan du drar en widget visas lådan som en kontur, eller en linje tvärs över listen när den är tom, och du kan släppa in i den eller bredvid den. När ett släpp skulle landa i lådan växer lådan för att ta in widgeten.

En widget som du vill ha runt dig men inte alltid i sikte kan hamna i systemfältets låda: dra den till systemfältet, så öppnas lådan för att ta emot den. Den sitter där efter appikonerna, visas närhelst lådan gör det och håller sin låda öppen medan dess panel är uppe. Dra tillbaka den ut på listen för att sätta tillbaka den.

Om du hellre väljer från en meny har _Appearance > Menu Bar_ positionen, och _Background_ väljer hur listen ritas: _Opaque_, _Glassy_ (genomskinlig, med det som finns bakom suddigt) eller _Clear_.

Samma saker har kommandon, vilket är vad du vill ha för en [dotfiles](44-dotfiles.md)-konfiguration:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

För att lägga till eller ta bort en widget helt, använd plugin-kommandona. `omarchy plugin list` skriver ut varje widget som skalet känner till med dess id, och sedan:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### En aktivitetslist eller en menylist

Ytterligare tre widgetar är inbyggda och avstängda som standard, för en list som fungerar som den på datorn du kom från. De visas på en list längs överkanten eller nederkanten.

| Widget | Vad det är | Slå på den |
| --- | --- | --- |
| Fönsterlista | Arbetsytans fönster efter ikon och titel. Klicka på ett för att fokusera det, eller för att minimera det du är i; mittenklick stänger det | `omarchy plugin enable omarchy.window-list` |
| Menylist | Menyer för appen du är i och dess fönster, och en för systemet när Omarchy-menyn inte finns på listen | `omarchy plugin enable omarchy.menu-bar` |
| Skärmtitel | Omarchy-versionen och det minne som är ledigt | `omarchy plugin enable omarchy.screen-title` |

Fönsterlistan och menylisten tar också tillbaka minimerade fönster. Utan någon av dem kommer en docka som är avstängd fram medan ett fönster är minimerat.

Omarchy-menyn kan ha ett ord bredvid sin logotyp, till exempel Start:

```bash
omarchy bar set omarchy.menu label Start
```

Menyn öppnas i mitten av skärmen. För att den i stället ska öppnas mot sin knapp, som en startmeny gör:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Dölja listen

`Super + Shift + Space` växlar listen av och på igen. Paneler och snabbtangenter fortsätter att fungera, du får bara tillbaka pixlarna. Det finns också i menyn under _Appearance > Menu Bar > Hide_.

## Konfigurationsfilen

Allt lagras i `~/.config/omarchy/shell.json`, under nyckeln `bar`. Här är en nedkortad version:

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

Varje widget är en post i en av de fem layoutmatriserna, och dess inställningar sitter infogade på den posten. Det finns ingen separat inställningsfil och inget underobjekt `config`. Klockans `format`, `formatAlt` (det som högerklick cyklar till) och `verticalFormat` finns alla precis där på `{ "id": "omarchy.clock" }`.

`center` är lådan i mitten av listen: allt i den centreras på skärmen som en grupp. `centerBegin` och `centerEnd` hänger på var sida om lådan, vilket är hur klockan förblir exakt i mitten även när vädret och uppdateringsmärket kommer och går. Lägg mer än en widget i `center` så centreras de tillsammans; lämna den tom så möts `centerBegin` och `centerEnd` i mitten av listen.

En regel värd att lägga på minnet: **när du väl har din egen `shell.json` är det den som räknas**. Tills du anpassar något läser skalet Omarchys standardfil. I samma ögonblick som du drar en widget, kör `omarchy bar` eller redigerar filen själv äger du den. Omarchy slår inte ihop sina standarder i din fil, så nya standardwidgetar i framtida Omarchy-versioner kommer inte att visas på din list automatiskt. `omarchy bar defaults` sätter tillbaka den levererade layouten närhelst du vill ha ett rent blad.

Samma fil innehåller också dina vilotider på översta nivån, utanför nyckeln `bar`. Se [viloläge](16-toggles-idle-screensaver.md#idle).
