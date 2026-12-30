# Den övre listen

Listen längs skärmens överkant är den övre listen. Den visar dina arbetsytor, klockan och statusen för ljud, nätverk, batteri och resten, och varje ikon på den öppnar en panel där du ändrar de sakerna. Det är den enda delen av skrivbordet som alltid syns på skärmen, så det är värt att veta vad alla de där små symbolerna gör.

Den övre listen är en del av Omarchy-skalet, det enda program som också ritar menyn, aviseringarna, popup-fönstren för volym och ljusstyrka samt låsskärmen. Det är därför den matchar temat perfekt med allt annat och varför en panel öppnas direkt i stället för att starta en ny app.

## Vad som finns på den som standard

Den övre listen har tre sektioner:

- **Vänster:** Omarchy-logotypen (som öppnar Omarchy-menyn) och arbetsyteindikatorerna.
- **Mitten:** status[indikatorerna](#indicators), klockan, Elsewhen (en världsklocka), vädret och ett uppdateringsmärke för Omarchy.
- **Höger:** systembrickan (ikoner från appar som körs), tangentbordslayouten, agenter, Bluetooth, ljud, nätverk, skärm och ström.

![Den övre listens vänstra del: Omarchy-logotypen och arbetsytenumren](images/top-bar-left.webp)
![Den övre listens mitt: statusindikatorer, klockan, världsklockan och vädret](images/top-bar-center.webp)

![Den övre listens högra del: brickan, sedan agenter, Bluetooth, ljud, skärm, nätverk och ström](images/top-bar-right.webp)

Några av dem visas bara när de har något att säga:

- Tangentbordslayouten visas bara om du har konfigurerat mer än en layout eller inmatningsmetod.
- Uppdateringsmärket visas bara när en Omarchy-uppdatering väntar.
- En kamera-widget visas till höger medan din webbkamera används, med gamma, kontrast och mättnad för dess bild.
- En widget för Shure MV7+ visas till höger medan den mikrofonen är inkopplad.

## Att klicka runt

Nästan varje widget gör något vid vänster-, höger- och mittklick, och flera svarar på rullning. Det här är delen folk missar: det är på höger- och mittenknapparna som mycket av det bra gömmer sig.

| Widget | Vänster | Höger | Mitten / rulla |
| --- | --- | --- | --- |
| Meny | Omarchy-menyn | Ny terminal | — |
| Arbetsytor | Fokusera den arbetsytan på den här skärmen | — | Rulla: nästa/föregående arbetsyta |
| Klocka | Popup med kalender | Växla etikettformatet i turordning | Mitten: tidszonsväljare |
| Världsklocka | Panel för världsklocka | Uppdatera | Mitten: uppdatera |
| Väder | Popup med prognos | Fullständigt väder som en avisering | Mitten: uppdatera |
| Ljud | Ljudpanel | Stäng av ljudet | Mitten: panel · rulla: volym |
| Mikrofon | Stäng av mikrofonen | — | Mitten: ljudpanel · rulla: inmatningsvolym |
| Nätverk | Nätverkspanel | — | — |
| Bluetooth | Bluetooth-panel | Slå på/av radion | — |
| Skärm | Skärmpanel | — | Rulla: ljusstyrka |
| Ström | Strömpanel | Slå på/av batteriprocenten | — |
| Media | Spela/pausa | Popup med omslagsbild | Mitten: nästa · rulla: föregående/nästa |
| Agenter | Agentpanel | Starta din agent | Mitten: uppdatera användning |
| Bricka | Hovra för att visa lådan | Högerklicka på chevronen för att hantera | — |
| Omarchy-uppdatering | Kör uppdateringen | — | — |

Allt i den tabellen finns inte på din övre list direkt från start. Media-widgeten (vad som spelas nu, med en rullande låt och artist) och mikrofon-widgeten är båda inbyggda men avstängda som standard. Lägg till dem om du vill ha dem, så som det beskrivs under [ordna om listen](#rearranging-the-bar).

## Panelerna

Att klicka på en ikon i den övre listen öppnar en panel, vilket är ett riktigt popup-fönster med reglage, listor och tangentbordsnavigering snarare än ett verktygstips. Varje panel har också en snabbtangent, så du aldrig behöver sikta på en symbol på 16 pixlar:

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

Bluetooth, Ljud, Skärm och Ström finns också i Omarchy-menyn under _Inställningar > Maskinvara_, och Wi-Fi under _Inställningar > Nätverk_, var och en så länge dess ikon finns på listen.

Panelerna är inte bara avläsningar. Det är där du faktiskt gör saken:

- **Ljud** har ett huvudvolymreglage, en väljare för utmatningsenhet och en mixer per app, så du kan sänka den där enda webbläsarfliken utan att röra allt annat.
- **Nätverk** söker efter Wi-Fi, visar signalstyrka, ansluter och låter dig välja en DNS-leverantör.
- **Bluetooth** listar dina enheter med anslut/koppla från och batterinivåer. Att para ihop en ny enhet beskrivs under [ljud och Bluetooth](#sound-and-bluetooth).
- **Ström** visar batteriets laddning, storlek och hälsa, och hur mycket batteri den senaste vilan använde. Den visar ett diagram över de senaste 24 timmarnas batterinivå och tid på ström (hovra över en timme för att se vad den använde) tillsammans med din skärmtid. Den begränsar också laddning för att skona batteriet (med en engångspåfyllning till 100% för när du reser), och växlar strömprofiler (den minns ett separat val för batteri och AC).
- **Skärm** visar en skärm i taget, med dess ljusstyrka, textstorlek, skala, upplösning och uppdateringsfrekvens. Med mer än en skärm visar en karta nedanför dem alla i deras relativa storlekar: dra en bredvid en annan för att arrangera dem, högerklicka på en för att rotera den, eller växla hela konfigurationen mellan Extend och Mirror. Se [skärmar](34-monitors.md) för mer.
- **Klocka** öppnar ett månadsschema med ISO-veckonummer och stegning mellan månader.
- **Världsklocka** har en rad per stad, med dess väder och hur dess dag fortlöper. Sökning hittar orter såväl som tidszoner, så Fort Lauderdale är Fort Lauderdale och inte New York. Om raden högst upp anger fel stad klickar du på den och säger var du är. Välj någonstans i en annan tidszon så flyttar systemklockan dit också, vilket är praktiskt när du reser. Hovra över en stad och klicka på personknappen för att säga vem som bor där: enkla namn, eller `@` GitHub-användarnamn för att ta med deras ansikten.

Varje panel tar emot tangentbordet såväl som musen: pilarna flyttar, `Return` aktiverar, `Tab` går vidare till grannpanelen och `Esc` stänger.

`Super + Ctrl + 1-9` räknar paneler från vänster till höger i den högra sektionen, och hoppar över brickan eftersom den inte har någon egen panel. Så numret matchar ikonen du skulle peka på.

### Tailscale och Dropbox

Två widgetar till visas i den övre listen först när du installerar den matchande tjänsten från _Installera > Tjänst_, och båda gör mer än att rapportera status. Se [kommersiella appar och tjänster](22-commercial-apps-services.md) för själva tjänsterna.

**Tailscale**-panelen ansluter och kopplar från ditt tailnet (det privata nätverk som Tailscale gör av dina maskiner), växlar mellan konton och väljer en exit-nod, en maskin som din internettrafik lämnar genom (både dina egna maskiner och Mullvad-regioner visas i den listan).

Den bläddrar också bland dina maskiner. Med en vald skickar `s` filer till den via Taildrop, Tailscales filöverföring, vilket är det snabbaste sättet att flytta en fil till din telefon eller en annan bärbar dator. `c` kopierar maskinens IP, `n` dess namn och `d` dess fullständiga DNS-namn. Det finns en skicka-knapp på varje maskinrad också, om du hellre klickar. Samma sak från terminalen är `omarchy tailscale send <machine> [file...]`. Se [nätverk](36-networking.md) för mer.

**Dropbox**-panelen hanterar inloggning, visar hur mycket lagring du har använt och listar nyligen synkroniserade filer.

Att ta bort någon av tjänsterna tar bort dess widget från den övre listen igen.

## Ljud och Bluetooth

Två paneler täcker allt om vad du hör och vad som hör dig: Ljud på `Super + Ctrl + A` och Bluetooth på `Super + Ctrl + B`. Båda öppnas också från sina ikoner i den övre listen.

### Ansluta Bluetooth-hörlurar, högtalare, möss och tangentbord

1. Sätt enheten i parningsläge. Det är vanligtvis ett långt tryck på dess ström- eller Bluetooth-knapp tills en lampa blinkar.
2. Öppna Bluetooth-panelen med `Super + Ctrl + B`. Den söker så snart den öppnas. Om Bluetooth är avstängt slår du på det i panelen först.
3. Hitta enheten under _TILLGÄNGLIGA_ och tryck på _Para ihop_.

Så enkelt är det. Enheten flyttar upp till _ANSLUTEN_, och från och med då återansluter den av sig själv när den slås på i närheten. Den stannar kvar i panelen under _PARADE_ medan den är borta, där du kan _Ansluta_ den för hand, _Koppla från_ den eller _Glömma_ den för att börja om.

Om ljudet fortsätter komma ut ur den bärbara datorn efter att hörlurarna anslutit väljer du dem som utgång i Ljud-panelen.

### Välja var ljudet kommer ut och går in

Ljud-panelen har tre delar:

- _UTGÅNG_ har volymen, och varje plats ljud kan gå till: bärbara datorns högtalare, hörlurar, en skärm via HDMI, en Bluetooth-högtalare. Klicka på en för att skicka allt dit, inklusive det som redan spelas. AirPods med brusreducering visar också sitt batteri och tre lyssningslägen här: _Noiseless_ stänger ute världen, _Adaptive_ anpassar sig efter den och _Transparent_ släpper in den.
- _INGÅNG_ gör samma sak för mikrofoner.
- _KÄLLOR_ listar varje app som ger ifrån sig ljud just nu med en egen volym, så du kan sänka en webbläsarflik eller ett spel utan att röra resten. Den visas bara medan något spelas.

På tangentbordet gör volym- och tystknapparna vad du förväntar dig, och `Alt` med volym upp eller ner rör sig i finare steg. `Shift + Mute` hoppar till nästa utgång, vilket är det snabba sättet att växla mellan högtalare och hörlurar. Mikrofonens tystknapp tystar mikrofonen.

### Från terminalen

| Kommando | Vad det gör |
| --- | --- |
| `omarchy bluetooth status` | Om Bluetooth är på, och vad som är anslutet |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radion, ihågkommen över omstarter |
| `omarchy bluetooth scan` | Sök efter enheter i närheten |
| `omarchy bluetooth pair "AirPods Pro"` | Para ihop, lita på och anslut en enhet, efter namn eller adress |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Samma som panelens knappar |
| `omarchy audio output switch` | Hoppa till nästa utgång |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volym, eller `+1` och `-1` för fina steg |
| `omarchy audio input mute` | Tysta eller slå på mikrofonen |

Om ljud eller Bluetooth slutar fungera helt, se [felsökning](50-troubleshooting.md).

## Indikatorer

Den lilla klungan i mitten är indikator-widgeten. Det här är statusglyfer för lägen du har slagit på: stör ej, nattljus, en köad [påminnelse](13-reminders.md), en aktiv skärminspelning och håll dig vaken, plus varningar, röda i de flesta teman, medan lösenordslös sudo eller [lösenordslös inloggning](49-security.md#passwordless-login) är på. De tänds när läget är aktivt och håller sig annars undan. Hovra precis bredvid dem, där de inaktiva skulle sitta, så tonas de fram nedtonade, så att du kan klicka på en för att slå på den utan att känna till dess snabbtangent. Att klicka på en aktiv stänger av den igen. En till är bara status: en fjärrsession lyser rött medan någon är ansluten till den här maskinen via gliff. Själva lägena beskrivs i [växlingar](16-toggles-idle-screensaver.md).

Medan [Omarchy Dictation](15-text-extraction-dictation.md) lyssnar visas en mikrofon i listen. Klicka på den för att stoppa inspelningen och klistra in texten.

Om du hellre vill att de alltid ska synas sätter du `alwaysShow` till `true` på posten `omarchy.indicators` i [konfigurationsfilen](#the-config-file). Och om du bara bryr dig om några av dem listar du dem du vill ha i `items`: `["Dnd", "Reminder", "NightLight"]`. Du kan ha mer än en indikator-widget, så olika sektioner kan visa olika delmängder.

## Ordna om listen

Du behöver inte öppna en konfigurationsfil för att flytta saker. Du gör det med musen:

- **Flytta listen.** Ta tag i en tom yta på listen runt mitten och dra den mot en annan skärmkant, så flyttar listen dit. Vänster, höger, överkant eller underkant fungerar alla, och varje widget anpassar sig (vertikala lister faller tillbaka på kompakta former med bara ikoner). Ett klick-och-håll börjar samma dragning.
- **Ändra dess bakgrund.** Dubbelvänsterklicka på samma tomma yta för att växla listens bakgrund i turordning från genomskinlig till glasartad till ogenomskinlig.
- **Flytta en widget.** Dra en widget för att ordna om den eller kasta in den i en annan sektion. De andra widgetarna glider isär för att göra plats där den kommer att landa.

Listens mitt är en låda: vad som än finns i den stannar centrerat som en grupp, och widgetarna på vardera sidan om den hänger på dess kanter. Medan du drar en widget visas lådan som en kontur, eller en linje tvärs över listen när den är tom, och du kan släppa in i den eller bredvid den. När ett släpp skulle landa i lådan växer lådan för att ta in widgeten.

En widget som du vill ha till hands men inte alltid i sikte kan hamna i brickans låda: dra den till brickan, så öppnas lådan för att ta emot den. Den sitter där efter appikonerna, visas närhelst lådan gör det och håller sin låda öppen medan dess panel är uppe. Dra den tillbaka ut på listen för att sätta tillbaka den.

Om du hellre väljer från en meny har _Utseende > Menyrad_ positionen, och _Bakgrund_ väljer hur listen ritas: _Ogenomskinlig_, _Glasartad_ (genomskinlig, med det som ligger bakom suddigt) eller _Genomskinlig_.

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

### Ett aktivitetsfält eller en menyrad

Tre widgetar till är inbyggda och avstängda som standard, för en list som fungerar som den på datorn du kom från. De visas på en list längs överkanten eller underkanten.

| Widget | Vad det är | Slå på den |
| --- | --- | --- |
| Fönsterlista | Arbetsytans fönster efter ikon och titel. Klicka på ett för att fokusera det, eller för att minimera det du är i; mittklicka stänger det | `omarchy plugin enable omarchy.window-list` |
| Menyrad | Menyer för appen du är i och dess fönster, och en för systemet när Omarchy-menyn inte finns på listen | `omarchy plugin enable omarchy.menu-bar` |
| Skärmtitel | Omarchy-versionen och minnet som är ledigt | `omarchy plugin enable omarchy.screen-title` |

Fönsterlistan och menyraden tar också tillbaka minimerade fönster. Utan någon av dem kommer en docka som är av fram medan ett fönster är minimerat.

Omarchy-menyn kan bära ett ord bredvid sin logotyp, till exempel Start:

```bash
omarchy bar set omarchy.menu label Start
```

Menyn öppnas i mitten av skärmen. För att i stället få den att öppnas mot sin knapp, så som en startmeny gör:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Dölja listen

`Super + Shift + Space` slår av listen och slår på den igen. Paneler och snabbtangenter fortsätter fungera, du får bara tillbaka pixlarna. Det finns också i menyn under _Utseende > Menyrad > Dölj_.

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

Varje widget är en post i en av de fem layoutlistorna, och dess inställningar sitter infogade på den posten. Det finns ingen separat inställningsfil och inget `config`-underobjekt. Klockans `format`, `formatAlt` (vad högerklick växlar till i turordning) och `verticalFormat` bor alla just där på `{ "id": "omarchy.clock" }`.

`center` är lådan i mitten av listen: allt i den centreras på skärmen som en grupp. `centerBegin` och `centerEnd` hänger på vardera sidan av lådan, vilket är hur klockan stannar exakt i mitten även när vädret och uppdateringsmärket kommer och går. Sätt mer än en widget i `center` så centreras de tillsammans; lämna den tom så möts `centerBegin` och `centerEnd` i mitten av listen.

En regel värd att lägga på minnet: **när du väl har din egen `shell.json` är det den som gäller**. Tills du anpassar något läser skalet Omarchys standardfil. I samma ögonblick som du drar en widget, kör `omarchy bar` eller redigerar filen själv äger du den. Omarchy slår inte ihop sina standardvärden i din fil, så nya standardwidgetar i framtida Omarchy-versioner kommer inte att visas på din list automatiskt. `omarchy bar defaults` sätter tillbaka den levererade layouten närhelst du vill börja med ett rent bord.

Samma fil innehåller också dina vilotider på översta nivån, utanför `bar`-nyckeln. Se [viloläge](16-toggles-idle-screensaver.md#idle).
