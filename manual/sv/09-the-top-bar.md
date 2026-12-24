# Det översta fältet

Remsan längs överkanten av skärmen är det översta fältet. Det visar dina arbetsytor, klockan och tillståndet för ljud, nätverk, batteri och resten, och varje ikon på det öppnar en panel där du ändrar de sakerna. Det är den enda delen av skrivbordet som alltid syns på skärmen, så det är värt att veta vad alla de där små glyferna gör.

Det översta fältet är en del av Omarchy-skalet, det enda program som också ritar menyn, aviseringarna, popupfönstren för volym och ljusstyrka och låsskärmen. Det är därför det matchar resten perfekt i tema och varför en panel öppnas direkt i stället för att starta en ny app.

## Vad som finns på det som standard

Det översta fältet har tre sektioner:

- **Vänster:** Omarchy-logotypen (som öppnar Omarchy-menyn) och arbetsyteindikatorerna.
- **Mitten:** status[indikatorerna](#indicators), klockan, Elsewhen (en världsklocka), vädret och ett uppdateringsmärke för Omarchy.
- **Höger:** systemfältet (ikoner från appar som körs), tangentbordslayouten, agenter, bluetooth, ljud, nätverk, skärm och ström.

![Det översta fältets vänstra del: Omarchy-logotypen och arbetsytenumren](images/top-bar-left.webp)
![Det översta fältets mittdel: statusindikatorer, klockan, världsklockan och vädret](images/top-bar-center.webp)

![Det översta fältets högra del: systemfältet, sedan agenter, bluetooth, ljud, skärm, nätverk och ström](images/top-bar-right.webp)

Några av dem visas bara när de har något att säga:

- Tangentbordslayouten visas bara om du har konfigurerat mer än en layout eller inmatningsmetod.
- Uppdateringsmärket visas bara när en Omarchy-uppdatering väntar.
- En kamerawidget visas till höger medan din webbkamera används, med gamma, kontrast och mättnad för dess bild.
- En Shure MV7+-widget visas till höger medan den mikrofonen är inkopplad.

## Att klicka runt

Nästan varje widget gör något vid vänsterklick, högerklick och mittenklick, och flera svarar på scrollning. Det här är delen folk missar: höger- och mittenknapparna är där mycket av det bra gömmer sig.

| Widget | Vänster | Höger | Mitten / scroll |
| --- | --- | --- | --- |
| Meny | Omarchy-menyn | Ny terminal | — |
| Arbetsytor | Fokusera den arbetsytan på den här skärmen | — | Scroll: nästa/föregående arbetsyta |
| Klocka | Popup med kalender | Växla formatet på etiketten | Mitten: tidszonsväljare |
| Världsklocka | Panel för världsklocka | Uppdatera | Mitten: uppdatera |
| Väder | Popup med prognos | Fullständigt väder som en avisering | Mitten: uppdatera |
| Ljud | Ljudpanel | Tysta | Mitten: panel · scroll: volym |
| Mikrofon | Tysta mikrofonen | — | Mitten: ljudpanel · scroll: involym |
| Nätverk | Nätverkspanel | — | — |
| Bluetooth | Bluetooth-panel | Växla radion | — |
| Skärm | Skärmpanel | — | Scroll: ljusstyrka |
| Ström | Strömpanel | Växla batteriprocenten | — |
| Media | Spela/pausa | Popup med omslagsbild | Mitten: nästa · scroll: föregående/nästa |
| Agenter | Agentpanel | Starta din agent | Mitten: uppdatera användning |
| Systemfält | Hovra för att visa lådan | Högerklicka på chevronen för att hantera | — |
| Omarchy-uppdatering | Kör uppdateringen | — | — |

Allt i den tabellen finns inte på ditt översta fält från början. Mediawidgeten (vad som spelas just nu, med ett scrollande spår och artist) och mikrofonwidgeten är båda inbyggda men avstängda som standard. Lägg till dem om du vill ha dem, som det beskrivs under [att ordna om fältet](#rearranging-the-bar).

## Panelerna

När du klickar på en ikon i det översta fältet öppnas en panel, som är ett riktigt popupfönster med skjutreglage, listor och tangentbordsnavigering snarare än ett verktygstips. Var och en har också ett kortkommando, så du aldrig behöver sikta på en 16-pixlars glyf:

| Kortkommando | Panel |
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

Panelerna är inte avläsningar. Det är där du faktiskt gör saken:

- **Ljud** har ett skjutreglage för huvudvolym, en väljare för utenhet och en mixer per app, så du kan sänka den där enda webbläsarfliken utan att röra allt annat.
- **Nätverk** söker efter Wi-Fi, visar signalstyrka, ansluter och låter dig välja en DNS-leverantör.
- **Bluetooth** listar dina enheter med anslut/koppla från och batterinivåer. Att para ihop en ny enhet tas upp under [ljud och Bluetooth](#sound-and-bluetooth).
- **Ström** visar ditt batteris laddning, storlek och hälsa, och hur mycket batteri den senaste vilan använde. Den ritar ett diagram över de senaste 24 timmarnas batterinivå och tid på ström (hovra över en timme för att se vad den använde) tillsammans med din tid med skärmen på. Den begränsar också laddning för att skona batteriet (med en engångspåfyllning till 100% när du ska resa), och växlar strömprofiler (den minns ett separat val för batteri och AC).
- **Skärm** visar en skärm i taget, med dess ljusstyrka, textstorlek, skala, upplösning och uppdateringsfrekvens. Med mer än en skärm visar en karta nedan dem alla i deras relativa storlekar: dra en bredvid en annan för att ordna dem, högerklicka på en för att rotera den, eller växla hela uppställningen mellan Extend och Mirror. Se [skärmar](34-monitors.md) för mer.
- **Klocka** öppnar ett månadsgaller med ISO-veckonummer och stegning mellan månader.
- **Världsklocka** har en rad per stad, med dess väder och hur dess dag fortlöper. Sök hittar orter såväl som tidszoner, så Fort Lauderdale är Fort Lauderdale och inte New York. Om raden högst upp anger fel stad klickar du på den och säger var du är. Välj någonstans i en annan tidszon så flyttar systemklockan dit också, vilket är praktiskt när du reser. Hovra över en stad och klicka på personknappen för att säga vem som bor där: vanliga namn, eller `@` GitHub-handtag för att få med deras ansikten.

Varje panel tar emot tangentbordet såväl som musen: pilarna flyttar, `Return` aktiverar, `Tab` går till panelen bredvid och `Esc` stänger.

`Super + Ctrl + 1-9` räknar paneler från vänster till höger i den högra sektionen och hoppar över systemfältet eftersom det inte har någon egen panel. Så numret matchar ikonen du skulle peka på.

### Tailscale och Dropbox

Ytterligare två widgetar visas i det översta fältet först när du installerar motsvarande tjänst från _Install > Service_, och båda gör mer än att rapportera status. Se [kommersiella appar och tjänster](22-commercial-apps-services.md) för själva tjänsterna.

**Tailscale**-panelen ansluter och kopplar från ditt tailnet (det privata nätverk som Tailscale gör av dina maskiner), växlar mellan konton och väljer en exit node, en maskin som din internettrafik lämnar genom (både dina egna maskiner och Mullvad-regioner visas i den listan).

Den bläddrar också bland dina maskiner. Med en vald skickar `s` filer till den över Taildrop, Tailscales filöverföring, som är det snabbaste sättet att flytta en fil till din telefon eller en annan bärbar dator. `c` kopierar maskinens IP, `n` dess namn och `d` dess fullständiga DNS-namn. Det finns också en skicka-knapp på varje maskinrad, om du hellre klickar. Samma sak från terminalen är `omarchy tailscale send <machine> [file...]`. Se [nätverk](36-networking.md) för mer.

**Dropbox**-panelen hanterar inloggning, visar hur mycket lagringsutrymme du har använt och listar nyligen synkade filer.

Om du tar bort någon av tjänsterna försvinner dess widget från det översta fältet igen.

## Ljud och Bluetooth

Två paneler täcker allt om vad du hör och vad som hör dig: Ljud på `Super + Ctrl + A` och Bluetooth på `Super + Ctrl + B`. Båda öppnas också från sina ikoner i det översta fältet.

### Ansluta Bluetooth-hörlurar, högtalare, möss och tangentbord

1. Sätt enheten i parningsläge. Det är vanligtvis ett långt tryck på dess ström- eller Bluetooth-knapp tills en lampa blinkar.
2. Öppna Bluetooth-panelen med `Super + Ctrl + B`. Den söker så snart den öppnas. Om Bluetooth är avstängt slår du på det i panelen först.
3. Hitta enheten under _AVAILABLE_ och tryck på _Pair_.

Det är allt. Enheten flyttas upp till _CONNECTED_, och från och med då återansluter den av sig själv när den är påslagen i närheten. Den stannar kvar i panelen under _PAIRED_ medan den är borta, där du för hand kan _Connect_ den, _Disconnect_ den eller _Forget_ den för att börja om.

Om ljudet fortsätter komma ur den bärbara datorn efter att hörlurarna anslutit väljer du dem som utgång i Ljudpanelen.

### Välja var ljud kommer ut och går in

Ljudpanelen har tre delar:

- _OUTPUT_ har volymen, och varje ställe ljud kan gå till: den bärbara datorns högtalare, hörlurar, en skärm över HDMI, en Bluetooth-högtalare. Klicka på ett för att skicka allt dit, inklusive det som redan spelas.
- _INPUT_ gör samma sak för mikrofoner.
- _SOURCES_ listar varje app som ger ifrån sig ljud just nu med en egen volym, så du kan sänka en webbläsarflik eller ett spel utan att röra resten. Den visas bara medan något spelas.

På tangentbordet gör volym- och tystknapparna vad du förväntar dig, och `Alt` med volym upp eller ner rör sig i finare steg. `Shift + Mute` hoppar till nästa utgång, vilket är det snabba sättet att växla mellan högtalare och hörlurar. Mikrofonens tystknapp tystar mikrofonen.

### Från terminalen

| Kommando | Vad det gör |
| --- | --- |
| `omarchy bluetooth status` | Om Bluetooth är på, och vad som är anslutet |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radion, ihågkommen över omstarter |
| `omarchy bluetooth scan` | Leta efter enheter i närheten |
| `omarchy bluetooth pair "AirPods Pro"` | Para ihop, lita på och anslut en enhet, efter namn eller adress |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Samma som panelens knappar |
| `omarchy audio output switch` | Hoppa till nästa utgång |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volym, eller `+1` och `-1` för fina steg |
| `omarchy audio input mute` | Tysta eller slå på mikrofonen |

Om ljud eller Bluetooth slutar fungera helt, se [felsökning](50-troubleshooting.md).

## Indikatorer

Den lilla klungan i mitten är indikatorwidgeten. Det här är statusglyfer för lägen du har slagit på: stör ej, nattljus, en köad [påminnelse](13-reminders.md), en aktiv skärminspelning och håll dig vaken, plus röda varningar medan lösenordslös sudo eller [lösenordslös inloggning](49-security.md#passwordless-login) är på. De lyser upp när läget är aktivt och håller sig annars ur vägen. Hovra precis bredvid dem, där de inaktiva skulle sitta, så tonar de fram nedtonade, så du kan klicka på en för att slå på den utan att känna till dess kortkommando. Att klicka på en aktiv slår av den igen. En till är bara status: en fjärrsession lyser rött medan någon är ansluten till den här maskinen genom gliff. Själva lägena tas upp i [växlar](16-toggles-idle-screensaver.md).

Om du hellre vill att de alltid ska synas sätter du `alwaysShow` till `true` på posten `omarchy.indicators` i [konfigurationsfilen](#the-config-file). Och om du bara bryr dig om några av dem listar du de du vill ha i `items`: `["Dnd", "Reminder", "NightLight"]`. Du kan ha mer än en indikatorwidget, så olika sektioner kan visa olika delmängder.

## Ordna om fältet

Du behöver inte öppna en konfigurationsfil för att flytta saker. Du gör det med musen:

- **Flytta fältet.** Ta tag i en tom yta på fältet runt mitten och dra den mot en annan skärmkant, så flyttar fältet dit. Vänster, höger, överkant eller underkant fungerar alla, och varje widget anpassar sig (vertikala fält faller tillbaka till kompakta former med bara ikoner). Ett klick-och-håll startar samma dragning.
- **Ändra dess bakgrund.** Dubbelklicka med vänsterknappen på samma tomma yta för att växla fältets bakgrund från genomskinlig till glasig till ogenomskinlig.
- **Flytta en widget.** Dra vilken widget som helst för att ordna om den eller kasta in den i en annan sektion. De andra widgetarna glider isär för att göra plats där den kommer att landa.

Mitten av fältet är en låda: vad som än finns i den stannar centrerat som en grupp, och widgetarna på vardera sidan om den hänger från dess kanter. Medan du drar en widget visas lådan som en kontur, eller som en linje tvärs över fältet när den är tom, och du kan släppa i den eller bredvid den. När en släppning skulle landa i lådan växer lådan för att ta in widgeten.

En widget som du vill ha i närheten men inte alltid i sikte kan hamna i systemfältets låda: dra den till systemfältet, så öppnas lådan för att ta emot den. Den sitter där efter appikonerna, visas närhelst lådan gör det och håller sin låda öppen medan dess panel är uppe. Dra tillbaka den ut på fältet för att sätta tillbaka den.

Om du hellre väljer från en meny har _Appearance > Menu Bar_ positionen, och _Background_ väljer hur fältet ritas: _Opaque_, _Glassy_ (genomskinlig, med det som finns bakom suddigt) eller _Clear_.

Samma saker har kommandon, vilket är vad du vill ha för en [dotfiles](44-dotfiles.md)-uppsättning:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

För att lägga till eller ta bort en widget helt använder du pluginkommandona. `omarchy plugin list` skriver ut varje widget som skalet känner till med dess id, och sedan:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Dölja fältet

`Super + Shift + Space` växlar fältet av och på igen. Paneler och kortkommandon fortsätter fungera, du får bara tillbaka pixlarna. Det finns också i menyn under _Appearance > Menu Bar > Hide_.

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

Varje widget är en post i en av de fem layoutlistorna, och dess inställningar sitter inbäddade på den posten. Det finns ingen separat inställningsfil och inget underobjekt `config`. Klockans `format`, `formatAlt` (det som högerklick växlar till) och `verticalFormat` bor alla precis där på `{ "id": "omarchy.clock" }`.

`center` är lådan i mitten av fältet: allt i den centreras på skärmen som en grupp. `centerBegin` och `centerEnd` hänger på vardera sidan om lådan, vilket är hur klockan håller sig exakt i mitten även medan vädret och uppdateringsmärket kommer och går. Lägg mer än en widget i `center` så centreras de tillsammans; lämna den tom så möts `centerBegin` och `centerEnd` i mitten av fältet.

En regel värd att lägga på minnet: **när du väl har din egen `shell.json` är det den som räknas**. Fram tills du anpassar något läser skalet Omarchys standardfil. I samma ögonblick som du drar en widget, kör `omarchy bar` eller redigerar filen själv äger du den. Omarchy slår inte ihop sina standardvärden med din fil, så nya standardwidgetar i framtida Omarchy-utgåvor dyker inte upp på ditt fält automatiskt. `omarchy bar defaults` sätter tillbaka den medföljande layouten närhelst du vill börja med ett blankt blad.

Samma fil innehåller också dina vilotider på toppnivån, utanför nyckeln `bar`. Se [vila](16-toggles-idle-screensaver.md#idle).
