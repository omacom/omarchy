# Den övre panelen

Remsan längs skärmens överkant är den övre panelen. Den visar dina arbetsytor, klockan och statusen för ljud, nätverk, batteri och resten, och varje ikon på den öppnar en panel där du ändrar de sakerna. Det är den enda delen av skrivbordet som alltid syns på skärmen, så det är värt att veta vad alla de små symbolerna gör.

Den övre panelen är en del av Omarchy-skalet, det enda programmet som också ritar menyn, aviseringarna, popup-fönstren för volym och ljusstyrka och låsskärmen. Det är därför den passar perfekt ihop med allt annat i temat och varför en panel öppnas direkt i stället för att starta en ny app.

## Vad som finns på den som standard

Den övre panelen har tre sektioner:

- **Vänster:** Omarchy-logotypen (som öppnar Omarchy-menyn) och arbetsyteindikatorerna.
- **Mitten:** status[indikatorerna](#indicators), klockan, Elsewhen (en världsklocka), vädret och ett Omarchy-uppdateringsmärke.
- **Höger:** systembrickan (ikoner från appar som körs), tangentbordslayouten, agenter, bluetooth, ljud, nätverk, bildskärm och ström.

![Vänster sida av den övre panelen: Omarchy-logotypen och arbetsytenumren](images/top-bar-left.webp)
![Mitten av den övre panelen: statusindikatorer, klockan, världsklockan och vädret](images/top-bar-center.webp)

![Höger sida av den övre panelen: brickan, sedan agenter, bluetooth, ljud, bildskärm, nätverk och ström](images/top-bar-right.webp)

Några av dem dyker bara upp när de har något att säga:

- Tangentbordslayouten visas bara om du har konfigurerat mer än en layout eller inmatningsmetod.
- Uppdateringsmärket visas bara när det finns en Omarchy-uppdatering som väntar.
- En kamerawidget visas till höger medan din webbkamera används, med gamma, kontrast och mättnad för dess bild.
- En Shure MV7+-widget visas till höger medan den mikrofonen är inkopplad.

## Att klicka runt

Nästan varje widget gör något vid vänsterklick, högerklick och mittenklick, och flera reagerar på rullning. Det är den här delen folk missar: det är under höger- och mittenknappen som mycket av det bra gömmer sig.

| Widget | Vänster | Höger | Mitten / rullning |
| --- | --- | --- | --- |
| Meny | Omarchy-menyn | Ny terminal | — |
| Arbetsytor | Fokusera den arbetsytan på den här skärmen | — | Rullning: nästa/föregående arbetsyta |
| Klocka | Popup-fönster med kalender | Växla etikettformatet i cykel | Mitten: tidszonsväljare |
| Världsklocka | Världsklockspanel | Uppdatera | Mitten: uppdatera |
| Väder | Prognos i popup-fönster | Fullständigt väder som en avisering | Mitten: uppdatera |
| Ljud | Ljudpanel | Tysta | Mitten: panel · rullning: volym |
| Mikrofon | Tysta mikrofonen | — | Mitten: ljudpanel · rullning: ingångsvolym |
| Nätverk | Nätverkspanel | — | — |
| Bluetooth | Bluetooth-panel | Växla radion | — |
| Bildskärm | Bildskärmspanel | — | Rullning: ljusstyrka |
| Ström | Strömpanel | Växla batteriprocenten | — |
| Media | Spela/pausa | Popup-fönster med omslagsbild | Mitten: nästa · rullning: föregående/nästa |
| Agenter | Agentpanel | Starta din agent | Mitten: uppdatera användning |
| Bricka | Hovra för att visa lådan | Högerklicka på chevronen för att hantera | — |
| Omarchy-uppdatering | Kör uppdateringen | — | — |

Allt i den tabellen finns inte på din övre panel direkt från start. Mediawidgeten (vad som spelas just nu, med en rullande låt och artist) och mikrofonwidgeten är båda inbyggda men avstängda som standard. Lägg till dem om du vill ha dem, så som det beskrivs under [att ordna om panelen](#rearranging-the-bar).

## Panelerna

Att klicka på en ikon i den övre panelen öppnar en panel, som är ett riktigt popup-fönster med reglage, listor och tangentbordsnavigering i stället för ett verktygstips. Var och en har också en snabbtangent, så du aldrig behöver sikta på en symbol som är 16 pixlar stor:

| Snabbtangent | Panel |
| --- | --- |
| `Super + Ctrl + A` | Ljud |
| `Super + Ctrl + N` | Nätverk |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Bildskärm |
| `Super + Ctrl + P` | Ström |
| `Super + Ctrl + Alt + D` | Kalender |
| `Super + Ctrl + Alt + E` | Världsklocka |
| `Super + Ctrl + X` | Agenter |
| `Super + Ctrl + 1-9` | Växla den n:te panelen i högersektionen |

Bluetooth, Audio, Display och Power finns också i Omarchy-menyn under _Setup > Hardware_, och Wi-Fi under _Setup > Network_, var och en så länge dess ikon finns på panelen.

Panelerna är inte bara avläsningar. Det är där du faktiskt gör grejen:

- **Ljud** har ett reglage för huvudvolym, en väljare för utmatningsenhet och en mixer per app, så du kan sänka den där ena webbläsarfliken utan att röra allt annat.
- **Nätverk** söker efter Wi-Fi, visar signalstyrka, ansluter och låter dig välja en DNS-leverantör.
- **Bluetooth** listar dina enheter med anslut/koppla från och batterinivåer. Att para ihop en ny enhet beskrivs under [ljud och Bluetooth](#sound-and-bluetooth).
- **Ström** visar batteriets laddning, storlek och hälsa, och hur mycket batteri den senaste viloperioden använde. Den ritar ett diagram över de senaste 24 timmarnas batterinivå och tid på ström (hovra över en timme för att se vad den använde) tillsammans med din tid med skärmen på. Den begränsar också laddningen för att skona batteriet (med en engångspåfyllning till 100 % för när du reser), och växlar strömprofiler (den kommer ihåg ett separat val för batteri och AC).
- **Bildskärm** visar en bildskärm i taget, med dess ljusstyrka, textstorlek, skala, upplösning och uppdateringsfrekvens. Med mer än en skärm visar en karta nedanför dem alla i deras relativa storlekar: dra en intill en annan för att arrangera dem, högerklicka på en för att rotera den, eller växla hela konfigurationen mellan Extend och Mirror. Se [skärmar](34-monitors.md) för mer.
- **Klocka** öppnar ett rutnät för månaden med ISO-veckonummer och stegning mellan månader.
- **Världsklocka** har en rad per stad, med dess väder och hur dess dag går. Sökningen hittar småstäder likaväl som tidszoner, så Fort Lauderdale är Fort Lauderdale och inte New York. Om raden högst upp nämner fel stad klickar du på den och säger var du är. Väljer du någon plats i en annan tidszon flyttar systemklockan dit också, vilket är praktiskt när du reser. Hovra över en stad och klicka på personknappen för att säga vem som bor där: vanliga namn, eller `@`-GitHub-användarnamn för att ta med deras ansikten också.

Varje panel tar tangentbordet likaväl som musen: pilarna flyttar, `Return` aktiverar, `Tab` går vidare till panelen bredvid och `Esc` stänger.

`Super + Ctrl + 1-9` räknar paneler från vänster till höger i högersektionen och hoppar över brickan eftersom den inte har någon egen panel. Så numret matchar ikonen du skulle peka på.

### Tailscale och Dropbox

Två till widgetar dyker upp på den övre panelen först när du installerar den matchande tjänsten från _Install > Service_, och båda gör mer än att rapportera status. Se [kommersiella appar och tjänster](22-commercial-apps-services.md) för själva tjänsterna.

**Tailscale**-panelen ansluter och kopplar från ditt tailnet (det privata nätverk som Tailscale gör av dina maskiner), växlar mellan konton och väljer en exit-nod, en maskin som din internettrafik går ut genom (både dina egna maskiner och Mullvad-regioner dyker upp i den listan).

Den bläddrar också bland dina maskiner. Med en vald skickar `s` filer till den via Taildrop, Tailscales filöverföring, vilket är det snabbaste sättet att flytta en fil till din telefon eller en annan bärbar dator. `c` kopierar maskinens IP, `n` dess namn och `d` dess fullständiga DNS-namn. Det finns en skicka-knapp på varje maskinrad också, om du hellre klickar. Samma sak från terminalen är `omarchy tailscale send <machine> [file...]`. Se [nätverk](36-networking.md) för mer.

**Dropbox**-panelen hanterar inloggning, visar hur mycket lagring du har använt och listar nyligen synkade filer.

Att ta bort någon av tjänsterna tar bort dess widget från den övre panelen igen.

## Ljud och Bluetooth

Två paneler täcker allt om vad du hör och vad som hör dig: Ljud på `Super + Ctrl + A` och Bluetooth på `Super + Ctrl + B`. Båda öppnas också från sina ikoner i den övre panelen.

### Ansluta Bluetooth-hörlurar, högtalare, möss och tangentbord

1. Sätt enheten i parningsläge. Det är vanligtvis ett långt tryck på dess ström- eller Bluetooth-knapp tills en lampa blinkar.
2. Öppna Bluetooth-panelen med `Super + Ctrl + B`. Den söker så snart den öppnas. Om Bluetooth är avstängt slår du på det i panelen först.
3. Hitta enheten under _AVAILABLE_ och tryck på _Pair_.

Det är allt. Enheten flyttas upp till _CONNECTED_, och från och med då återansluter den av sig själv när den slås på i närheten. Den stannar kvar i panelen under _PAIRED_ medan den är borta, där du kan _Connect_ den för hand, _Disconnect_ den eller _Forget_ den för att börja om.

Om ljudet fortsätter komma ut ur den bärbara datorn efter att hörlurarna har anslutits väljer du dem som utmatning i Ljud-panelen.

### Välja var ljudet kommer ut och går in

Ljud-panelen har tre delar:

- _OUTPUT_ har volymen och varje ställe ljudet kan gå till: den bärbara datorns högtalare, hörlurar, en skärm via HDMI, en Bluetooth-högtalare. Klicka på ett för att skicka allt dit, inklusive det som redan spelas. AirPods med brusreducering visar också sitt batteri och tre lyssningslägen här: _Noiseless_ stänger ute världen, _Adaptive_ anpassar sig efter den och _Transparent_ släpper in den.
- _INPUT_ gör samma sak för mikrofoner.
- _SOURCES_ listar varje app som gör ljud just nu med en egen volym, så du kan sänka en webbläsarflik eller ett spel utan att röra resten. Den visas bara medan något spelas.

På tangentbordet gör volym- och tystaknapparna vad du förväntar dig, och `Alt` tillsammans med volym upp eller ner går i finare steg. `Shift + Mute` hoppar till nästa utmatning, vilket är det snabba sättet att växla mellan högtalare och hörlurar. Mikrofonens tystaknapp tystar mikrofonen.

### Från terminalen

| Kommando | Vad det gör |
| --- | --- |
| `omarchy bluetooth status` | Om Bluetooth är på och vad som är anslutet |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radion, ihågkommen över omstarter |
| `omarchy bluetooth scan` | Sök efter enheter i närheten |
| `omarchy bluetooth pair "AirPods Pro"` | Para ihop, lita på och anslut en enhet, efter namn eller adress |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Samma som panelens knappar |
| `omarchy audio output switch` | Hoppa till nästa utmatning |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volym, eller `+1` och `-1` för fina steg |
| `omarchy audio input mute` | Tysta mikrofonen eller ta bort tystningen |

Om ljud eller Bluetooth slutar fungera helt och hållet, se [felsökning](50-troubleshooting.md).

## Indikatorer

Det lilla klustret i mitten är indikator-widgeten. Det är statussymboler för lägen du har slagit på: stör ej, nattljus, en köad [påminnelse](13-reminders.md), en aktiv skärminspelning och håll dig vaken, plus röda varningar medan lösenordslös sudo eller [lösenordslös inloggning](49-security.md#passwordless-login) är på. De lyser upp när läget är aktivt och håller sig annars ur vägen. Hovra precis bredvid dem, där de inaktiva skulle sitta, så tonas de in nedtonade, så du kan klicka på en för att slå på den utan att känna till dess snabbtangent. Att klicka på en aktiv stänger av den igen. En till är bara status: en fjärrsession lyser rött medan någon är ansluten till den här maskinen via gliff. Själva lägena beskrivs i [växlar](16-toggles-idle-screensaver.md).

Om du hellre vill att de alltid ska synas sätter du `alwaysShow` till `true` på posten `omarchy.indicators` i [konfigurationsfilen](#the-config-file). Och om du bara bryr dig om några av dem listar du dem du vill ha i `items`: `["Dnd", "Reminder", "NightLight"]`. Du kan ha mer än en indikator-widget, så olika sektioner kan visa olika delmängder.

## Ordna om panelen

Du behöver inte öppna en konfigurationsfil för att flytta saker. Du gör det med musen:

- **Flytta panelen.** Ta tag i en tom fläck på panelen runt mitten och dra den mot en annan skärmkant, så flyttar panelen dit. Vänster, höger, uppe eller nere fungerar alla, och varje widget anpassar sig (vertikala paneler faller tillbaka på kompakta former med bara ikoner). Ett klick-och-håll startar samma dragning.
- **Ändra dess bakgrund.** Dubbelvänsterklicka på samma tomma yta för att växla panelens bakgrund i en cykel från klar till glasaktig till ogenomskinlig.
- **Flytta en widget.** Dra vilken widget som helst för att ordna om den eller kasta in den i en annan sektion. De andra widgetarna glider isär för att göra plats där den kommer att landa.

Mitten av panelen är en låda: vad som än finns i den stannar centrerat som en grupp, och widgetarna på vardera sidan hänger på dess kanter. Medan du drar en widget visas lådan som en kontur, eller som en linje tvärs över panelen när den är tom, och du kan släppa in i den eller bredvid den. När ett släpp skulle landa i lådan växer lådan för att ta in widgeten.

En widget som du vill ha i närheten men inte alltid i sikte kan hamna i brickans låda: dra den på brickan, så öppnas lådan för att ta emot den. Den sitter där efter appikonerna, dyker upp närhelst lådan gör det och håller sin låda öppen medan dess panel är uppe. Dra den tillbaka ut på panelen för att sätta tillbaka den.

Om du hellre väljer från en meny har _Appearance > Menu Bar_ positionen, och _Background_ väljer hur panelen ritas: _Opaque_, _Glassy_ (genomskinlig, med det som ligger bakom suddigt) eller _Clear_.

Samma saker har kommandon, vilket är vad du vill ha för en [dotfiles](44-dotfiles.md)-konfiguration:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

För att lägga till eller ta bort en widget helt använder du plugin-kommandona. `omarchy plugin list` skriver ut varje widget som skalet känner till med dess id, och sedan:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Dölja panelen

`Super + Shift + Space` slår av panelen och slår på den igen. Paneler och snabbtangenter fortsätter fungera, du får bara tillbaka pixlarna. Den finns också i menyn under _Appearance > Menu Bar > Hide_.

## Konfigurationsfilen

Allt lagras i `~/.config/omarchy/shell.json`, under nyckeln `bar`. Här är en trimmad version:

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

Varje widget är en post i en av de fem layout-arrayerna, och dess inställningar sitter inline på den posten. Det finns ingen separat inställningsfil och inget `config`-underobjekt. Klockans `format`, `formatAlt` (vad högerklick växlar till i cykel) och `verticalFormat` bor alla precis där på `{ "id": "omarchy.clock" }`.

`center` är lådan i mitten av panelen: allt i den centreras på skärmen som en grupp. `centerBegin` och `centerEnd` hänger på vardera sidan av lådan, vilket är hur klockan förblir exakt i mitten även när vädret och uppdateringsmärket kommer och går. Sätt mer än en widget i `center` så centreras de tillsammans; lämna den tom så möts `centerBegin` och `centerEnd` i mitten av panelen.

En regel värd att lägga på minnet: **när du väl har din egen `shell.json` är det den som räknas**. Tills du anpassar något läser skalet Omarchys standardfil. I samma ögonblick som du drar en widget, kör `omarchy bar` eller redigerar filen själv äger du den. Omarchy slår inte ihop sina standardvärden med din fil, så nya standardwidgetar i framtida Omarchy-versioner kommer inte att dyka upp på din panel automatiskt. `omarchy bar defaults` sätter tillbaka den medföljande layouten närhelst du vill börja med ett rent blad.

Samma fil håller också dina vilotider på toppnivå, utanför nyckeln `bar`. Se [vila](16-toggles-idle-screensaver.md#idle).
