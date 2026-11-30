# Toppfältet

Listen längs skärmens överkant är Omarchy-fältet. Det är inte ett påskruvat statusfält utan en del av Omarchy-skalet, den enda långlivade Quickshell-processen som också ritar menyn, aviseringarna, OSD-popupfönstren och låsskärmen. Det är därför det matchar allt annat perfekt i temat och varför en panel öppnas direkt i stället för att starta en ny app.

Det är också den enda delen av skrivbordet som alltid syns på skärmen, så det är värt att veta vad alla de där små symbolerna gör.

## Vad som finns där som standard

Fältet har tre sektioner. Till vänster sitter Omarchy-logotypen (menystartaren) och arbetsyteindikatorerna. I mitten får du statusindikatorerna, klockan, Elsewhen (en världsklocka), vädret och ett uppdateringsmärke för Omarchy. Till höger: systembrickan, tangentbordslayouten (när mer än en layout eller inmatningsmetod är konfigurerad), agenter, bluetooth, nätverk, ljud, skärm och ström.

Några av dem visas bara när de har något att säga. Tangentbordslayouten visas bara om du har konfigurerat mer än en layout eller inmatningsmetod. Uppdateringsmärket visas bara när en Omarchy-uppdatering väntar.

## Att klicka runt

Nästan varje widget gör något vid vänster-, höger- och mittenklick, och flera reagerar på rullning. Det här är delen folk missar — bakom höger- och mittenknapparna gömmer sig mycket av det goda.

| Widget | Vänster | Höger | Mitten / rullning |
| --- | --- | --- | --- |
| Meny | Omarchy-menyn | Ny terminal | — |
| Arbetsytor | Fokusera den arbetsytan på den här skärmen | — | Rullning: nästa/föregående arbetsyta |
| Klocka | Popup med kalender | Växla etikettformatet | Mitten: tidszonsväljare |
| Världsklocka | Panel för världsklocka | Uppdatera | Mitten: uppdatera |
| Väder | Popup med prognos | Fullständigt väder som en avisering | Mitten: uppdatera |
| Ljud | Ljudpanel | Tysta | Mitten: panel · rullning: volym |
| Mikrofon | Tysta mikrofonen | — | Mitten: ljudpanel · rullning: involym |
| Nätverk | Nätverkspanel | — | — |
| Bluetooth | Bluetooth-panel | Växla radion | — |
| Skärm | Skärmpanel | — | Rullning: ljusstyrka |
| Ström | Strömpanel | Växla batteriprocenten | — |
| Media | Spela/pausa | Popup med omslagsbild | Mitten: nästa · rullning: föregående/nästa |
| Agenter | Agentpanel | Starta din agent | Mitten: uppdatera användning |
| Systembricka | Håll musen över för att visa lådan | Högerklicka på chevronen för att hantera | — |
| Omarchy-uppdatering | Kör uppdateringen | — | — |

Allt i den tabellen finns inte på ditt fält från början. Mediawidgeten (MPRIS nu spelas, med en rullande låt och artist) och mikrofonwidgeten är båda inbyggda men avstängda som standard — lägg till dem om du vill ha dem, så som det beskrivs nedan.

## Panelerna

När du klickar på en ikon i fältet öppnas en panel, som är ett riktigt popupfönster med reglage, listor och tangentbordsnavigering snarare än ett verktygstips. Var och en har också en snabbtangent, så du aldrig behöver sikta på en symbol på 16 pixlar:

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

Panelerna är inte avläsningar. Det är där du faktiskt gör saken:

- **Ljud** har ett huvudvolymreglage, en väljare för utenhet och en mixer per app, så du kan sänka den där enda webbläsarfliken utan att röra allt annat.
- **Nätverk** söker efter Wi-Fi, visar signalstyrka, ansluter och låter dig välja en DNS-leverantör.
- **Bluetooth** listar dina enheter med anslut/koppla från och batterinivåer.
- **Ström** visar batteristatistik, ritar ett diagram över de senaste 24 timmarnas batterinivå och tid på ström (håll musen över en timme för att se vad den använde) tillsammans med din tid med skärmen på, begränsar laddning för att skona batteriet, växlar strömprofiler (den kommer ihåg ett separat val för batteri och AC) och skriver ut lite systeminfo.
- **Skärm** har ett reglage för ljusstyrka, textstorlek, förinställningar för skärmskalning och — när du har mer än en skärm — kontroller per skärm. Se [bildskärmar](33-monitors.md) för den djupare historien.
- **Klocka** öppnar ett månadsgaller med ISO-veckonummer och stegning mellan månader.
- **Världsklocka** har en rad per stad, med dess väder och hur dess dag går. Sök hittar orter såväl som tidszoner, så Fort Lauderdale är Fort Lauderdale och inte New York. Om raden högst upp anger fel stad klickar du på den och säger var du är; välj någonstans i en annan tidszon så flyttar systemklockan dit också, vilket är praktiskt när du reser. Håll musen över en stad och klicka på personknappen för att säga vem som bor där — vanliga namn, eller `@` GitHub-handtag för att ta med deras ansikten.

Varje panel tar tangentbordet såväl som musen: pilar flyttar, Return aktiverar, Tab stegar till grannpanelen och Escape stänger.

`Super + Ctrl + 1-9` räknar paneler från vänster till höger i den högra sektionen och hoppar över systembrickan eftersom den inte har någon egen panel. Så numret matchar ikonen du skulle peka på.

### Tailscale och Dropbox

Ytterligare två widgetar visas på fältet först när du installerar den matchande tjänsten från **Installera → Tjänst**, och båda är värda att känna till eftersom de gör mer än att rapportera status.

**Tailscale**-panelen ansluter och kopplar från tailnet, växlar mellan konton och väljer en exitnod (både dina egna maskiner och Mullvad-regioner visas i den listan). Den bläddrar också bland dina maskiner — och med en vald skickar `s` filer till den över Taildrop, vilket är det snabbaste sättet att flytta en fil till din telefon eller en annan bärbar dator. `c` kopierar maskinens IP, `n` dess namn och `d` dess fullständiga DNS-namn. Det finns en skicka-knapp på varje maskinrad också, om du hellre klickar. Samma sak från terminalen är `omarchy tailscale send <machine> [file...]`.

**Dropbox**-panelen hanterar inloggning, visar hur mycket lagringsutrymme du har använt och listar nyligen synkade filer.

Om du tar bort någon av tjänsterna försvinner dess widget från fältet igen.

## Indikatorer

Den lilla klungan i mitten är indikatorwidgeten. Det här är statusglyfer för lägen du har slagit på: stör ej, nattljus, en köad [påminnelse](09-reminders.md), en aktiv skärminspelning och håll dig vaken, plus varningar medan lösenordslös sudo är på eller någon är ansluten till en fjärrsession. De lyser upp när läget är aktivt och håller sig annars undan — håll musen precis bredvid dem, där de inaktiva skulle sitta, för att tjuvkika på dem. Att klicka på en indikator växlar det läget. En till är bara status: en fjärrsession lyser rött medan någon är ansluten till den här maskinen via gliff.

Om du hellre vill att de alltid ska vara synliga sätter du `alwaysShow` till `true` på widgeten. Och om du bara bryr dig om några av dem listar du dem du vill ha i `items`: `["Dnd", "Reminder", "NightLight"]`. Du kan ha mer än en indikatorwidget, så olika sektioner kan visa olika delmängder.

## Arrangera om fältet

Fältet konfigurerar sig självt. Du behöver inte öppna en konfigurationsfil för att flytta saker.

Ta tag i en tom fläck av fältet runt mitten och dra den mot en annan skärmkant, så flyttar fältet dit — vänster, höger, överkant eller underkant fungerar alla, och varje widget anpassar sig (vertikala fält faller tillbaka till kompakta former med bara ikoner). Ett klick-och-håll startar samma dragning. Dubbelvänsterklicka på samma tomma yta för att stega fältets bakgrund från genomskinlig till glasig till ogenomskinlig. Och dra vilken widget som helst för att ordna om den eller kasta den in i en annan sektion; de andra widgetarna glider isär för att göra plats där den kommer att landa.

Mitten av fältet är en låda: vad som än finns i den stannar centrerat som en grupp, och widgetarna på vardera sidan om den hänger på dess kanter. Medan du drar en widget visas lådan som en kontur, eller en linje tvärs över fältet när den är tom, och du kan släppa i den eller bredvid den. När ett släpp skulle landa i lådan växer lådan för att ta in widgeten.

En widget som du vill ha runt men inte alltid i sikte kan hamna i systembrickans låda: dra den till systembrickan, så öppnas lådan för att ta emot den. Den sitter där efter appikonerna, visas närhelst lådan gör det och håller sin låda öppen medan dess panel är uppe. Dra tillbaka den ut på fältet för att sätta tillbaka den.

Om du hellre vill välja från en meny har **Utseende → Menyfält** positionen, och **Fältets bakgrund** väljer hur fältet ritas: **Ogenomskinligt fält**, **Glasigt fält** (genomskinligt, med det som ligger bakom det suddigt) eller **Genomskinligt fält**.

Samma saker har kommandon, vilket är vad du vill ha för en [dotfiles](31-dotfiles.md)-uppsättning:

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

## Dölja fältet

`Super + Shift + Space` växlar fältet av och på igen utan att döda skalet — paneler och snabbtangenter fortsätter att fungera, du får bara tillbaka pixlarna. Det finns också i menyn under **Utseende → Menyfält → Dölj fältet**.

## Konfigurationsfilen

Allt lagras i `~/.config/omarchy/shell.json`, under nyckeln `bar`. Här är en nedbantad version:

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

Varje widget är en post i en av de fem layoutmatriserna, och dess inställningar sitter inbäddade på den posten — det finns ingen separat inställningsfil och inget `config`-underobjekt. Klockans `format`, `formatAlt` (vad högerklick stegar till) och `verticalFormat` finns alla just där på `{ "id": "omarchy.clock" }`.

`center` är lådan i mitten av fältet: allt i den centreras på skärmen som en grupp. `centerBegin` och `centerEnd` hänger på vardera sidan av lådan, vilket är hur klockan stannar exakt i mitten även när vädret och uppdateringsmärket kommer och går. Sätt mer än en widget i `center` så centreras de tillsammans; lämna den tom så möts `centerBegin` och `centerEnd` i mitten av fältet.

En regel värd att lägga på minnet: **när du väl har din egen `shell.json` är den kanonisk**. Tills du anpassar något läser skalet Omarchys standardfil. I samma ögonblick som du drar en widget, kör `omarchy bar` eller redigerar filen själv äger du den — det finns ingen djup sammanslagning, så nya standardwidgetar i framtida Omarchy-utgåvor kommer inte att visas på ditt fält automatiskt. `omarchy bar defaults` sätter tillbaka den medföljande layouten närhelst du vill börja om från ett rent blad.

Samma fil innehåller också dina vilotider på den översta nivån, utanför nyckeln `bar`: `idle.screensaver` och `idle.lock`, båda i sekunder sedan du blev inaktiv. Så standardskärmsläckaren går igång vid 150 sekunder och låset vid 300.
