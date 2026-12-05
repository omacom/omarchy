# Den översta listen

Listen längs överkanten på skärmen är Omarchy-listen. Det är ingen påskruvad statuslist utan en del av Omarchy-skalet, den enda långlivade Quickshell-processen som också ritar menyn, aviseringarna, OSD-popupfönstren och låsskärmen. Det är därför den matchar temat perfekt med allt annat och därför en panel öppnas direkt i stället för att starta en ny app.

Den är också den enda delen av skrivbordet som alltid syns på skärmen, så det är värt att veta vad alla de där små symbolerna gör.

## Vad som finns på den som standard

Listen har tre avsnitt. Till vänster sitter Omarchy-logotypen (menystartaren) och arbetsyteindikatorerna. I mitten får du statusindikatorerna, klockan, Elsewhen (en världsklocka), vädret och ett uppdateringsmärke för Omarchy. Till höger: systemfältet, tangentbordslayouten (när mer än en layout eller inmatningsmetod är konfigurerad), agenter, bluetooth, ljud, nätverk, skärm och ström.

Några av dem visas bara när de har något att säga. Tangentbordslayouten visas bara om du har konfigurerat mer än en layout eller inmatningsmetod. Uppdateringsmärket visas bara när en Omarchy-uppdatering väntar. Två widgetar till sitter till höger och visas bara när de är aktuella: en kamerawidget medan webbkameran används, med gamma, kontrast och mättnad för dess bild, och en Shure MV7+-widget medan den mikrofonen är inkopplad.

## Klicka runt

Nästan varje widget gör något vid vänster-, höger- och mittenklick, och flera svarar på rullning. Det här är delen folk missar — höger- och mittenknapparna är där mycket av det goda gömmer sig.

| Widget | Vänster | Höger | Mitten / rullning |
| --- | --- | --- | --- |
| Meny | Omarchy-menyn | Ny terminal | — |
| Arbetsytor | Fokusera den arbetsytan på den här skärmen | — | Rullning: nästa/föregående arbetsyta |
| Klocka | Kalenderpopup | Växla etikettsformatet | Mitten: tidszonsväljare |
| Världsklocka | Världsklockspanel | Uppdatera | Mitten: uppdatera |
| Väder | Prognospopup | Fullständigt väder som en avisering | Mitten: uppdatera |
| Ljud | Ljudpanel | Stäng av ljudet | Mitten: panel · rullning: volym |
| Mikrofon | Stäng av mikrofonen | — | Mitten: ljudpanel · rullning: inmatningsvolym |
| Nätverk | Nätverkspanel | — | — |
| Bluetooth | Bluetooth-panel | Växla radion | — |
| Skärm | Skärmpanel | — | Rullning: ljusstyrka |
| Ström | Strömpanel | Växla batteriprocenten | — |
| Media | Spela/pausa | Popup för omslagsbild | Mitten: nästa · rullning: föregående/nästa |
| Agenter | Agentpanel | Starta din agent | Mitten: uppdatera användning |
| Systemfält | Hovra för att visa lådan | Höger på chevronen för att hantera | — |
| Omarchy-uppdatering | Kör uppdateringen | — | — |

Allt i den tabellen finns inte på din list direkt från start. Mediawidgeten (MPRIS now-playing, med ett rullande spår och artist) och mikrofonwidgeten är båda inbyggda men avstängda som standard — lägg till dem om du vill ha dem, enligt beskrivningen nedan.

## Panelerna

Att klicka på en listikon öppnar en panel, vilket är ett riktigt popupfönster med reglage, listor och tangentbordsnavigering snarare än ett verktygstips. Var och en har också ett kortkommando, så du aldrig behöver sikta på en 16-pixlars glyph:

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
| `Super + Ctrl + 1-9` | Växla den n:te panelen i högeravsnittet |

Panelerna är inte avläsningar. De är där du faktiskt gör saken:

- **Ljud** har ett huvudvolymreglage, en väljare för utmatningsenhet och en mixer per app, så du kan sänka just den webbläsarfliken utan att röra allt annat.
- **Nätverk** söker efter Wi-Fi, visar signalstyrka, ansluter och låter dig välja en DNS-leverantör.
- **Bluetooth** listar dina enheter med anslut/koppla från och batterinivåer.
- **Ström** visar batteriets laddning, storlek och hälsa, ritar diagram över de senaste 24 timmarnas batterinivå och tid på nätström (hovra över en timme för att se vad den använde) tillsammans med din skärmtid, visar hur mycket batteri den senaste viloperioden använde, begränsar laddningen för att skona batteriet (med en engångspåfyllning till 100% för när du ska resa) och växlar energiprofiler (den kommer ihåg ett separat val för batteri och AC).
- **Skärm** visar en skärm i taget, med dess ljusstyrka, textstorlek, skala, upplösning och uppdateringsfrekvens. Med mer än en skärm visar en karta nedanför dem alla i deras relativa storlekar: dra en bredvid en annan för att ordna dem, högerklicka på en för att rotera den, eller växla hela uppställningen mellan Extend och Mirror. Se [skärmar](33-monitors.md) för den djupare historien.
- **Klocka** öppnar ett månadsrutnät med ISO-veckonummer och stegning mellan månader.
- **Världsklocka** håller en rad per stad, med dess väder och hur dess dag går. Sök hittar orter såväl som tidszoner, så Fort Lauderdale är Fort Lauderdale och inte New York. Om raden högst upp anger fel stad klickar du på den och säger var du är; välj någonstans i en annan tidszon och systemklockan flyttar dit också, vilket är praktiskt när du reser. Hovra över en stad och klicka på personknappen för att säga vem som bor där — vanliga namn, eller `@` GitHub-handtag för att ta med deras ansikten.

Varje panel tar tangentbordet såväl som musen: pilar flyttar, Return aktiverar, Tab går till panelen bredvid och Escape stänger.

`Super + Ctrl + 1-9` räknar paneler från vänster till höger i högeravsnittet och hoppar över systemfältet eftersom det inte har någon egen panel. Så numret matchar ikonen du skulle peka på.

### Tailscale och Dropbox

Två widgetar till visas på listen först när du installerar matchande tjänst från **Installera → Tjänst**, och båda är värda att känna till eftersom de gör mer än att rapportera status.

**Tailscale**-panelen ansluter och kopplar från tailnet, växlar mellan konton och väljer en exit node (både dina egna maskiner och Mullvad-regioner dyker upp i den listan). Den bläddrar också bland dina maskiner — och med en vald skickar `s` filer till den via Taildrop, vilket är det snabbaste sättet att flytta en fil till din telefon eller en annan bärbar dator. `c` kopierar maskinens IP, `n` dess namn och `d` dess fullständiga DNS-namn. Det finns en skicka-knapp på varje maskinrad också, om du hellre klickar. Samma sak från terminalen är `omarchy tailscale send <machine> [file...]`.

**Dropbox**-panelen hanterar inloggning, visar hur mycket lagring du har använt och listar nyligen synkroniserade filer.

Att ta bort någon av tjänsterna tar bort dess widget från listen igen.

## Indikatorer

Det lilla klustret i mitten är indikatorwidgeten. Det är statusglyfer för lägen du har slagit på: stör ej, nattljus, en köad [påminnelse](09-reminders.md), en aktiv skärminspelning och håll dig vaken, plus röda varningar medan lösenordslös sudo eller [lösenordslös inloggning](48-security.md#passwordless-login) är på. De lyser när läget är aktivt och håller sig annars undan — hovra precis bredvid dem, där de inaktiva skulle sitta, för att tjuvkika på dem. Att klicka på en indikator växlar det läget. Ytterligare en är endast status: en fjärrsession lyser rött medan någon är ansluten till den här maskinen via gliff.

Om du hellre vill att de alltid ska synas ställer du in `alwaysShow` till `true` på widgeten. Och om du bara bryr dig om några av dem listar du dem du vill ha i `items`: `["Dnd", "Reminder", "NightLight"]`. Du kan ha mer än en indikatorwidget, så att olika avsnitt kan visa olika delmängder.

## Ordna om listen

Listen konfigurerar sig själv. Du behöver inte öppna en konfigurationsfil för att flytta saker.

Ta tag i en tom yta på listen runt mitten och dra den mot en annan skärmkant, så flyttar listen dit — vänster, höger, överst eller underst fungerar alla, och varje widget anpassar sig (vertikala listor faller tillbaka på kompakta former med endast ikoner). Ett klick-och-håll startar samma dragning. Dubbelvänsterklicka på samma tomma yta för att växla listbakgrunden från genomskinlig till glasartad till ogenomskinlig. Och dra valfri widget för att ordna om den eller kasta den till ett annat avsnitt; de andra widgetarna glider isär för att göra plats där den kommer att landa.

Mitten av listen är en låda: vad som än finns i den stannar centrerat som en grupp, och widgetarna på vardera sidan om den hänger på dess kanter. Medan du drar en widget visas lådan som en kontur, eller en linje tvärs över listen när den är tom, och du kan släppa in i den eller bredvid den. När ett släpp skulle landa i lådan växer lådan för att ta in widgeten.

En widget du vill ha till hands men inte alltid synlig kan hamna i systemfältets låda: dra den till systemfältet, så öppnas lådan för att ta emot den. Den sitter där efter appikonerna, visas närhelst lådan gör det och håller sin låda öppen medan dess panel är uppe. Dra den tillbaka ut på listen för att sätta tillbaka den.

Om du hellre väljer från en meny har **Utseende → Menyrad** positionen, och **Listbakgrund** väljer hur listen ritas: **Ogenomskinlig list**, **Glasartad list** (genomskinlig, med det som ligger bakom suddigt) eller **Genomskinlig list**.

Samma saker har kommandon, vilket är vad du vill för en [dotfiles](31-dotfiles.md)-uppsättning:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

För att lägga till eller ta bort en widget helt använder du plugin-kommandona. `omarchy plugin list` skriver ut varje widget skalet känner till med dess id, och sedan:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Dölja listen

`Super + Shift + Space` växlar listen av och på igen utan att döda skalet — paneler och kortkommandon fortsätter att fungera, du får bara tillbaka pixlarna. Det finns också i menyn under **Utseende → Menyrad → Dölj list**.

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

Varje widget är en post i en av de fem layoutlistorna, och dess inställningar sitter inline på den posten — det finns ingen separat inställningsfil och inget `config`-underobjekt. Klockans `format`, `formatAlt` (vad högerklick växlar till) och `verticalFormat` bor alla just där på `{ "id": "omarchy.clock" }`.

`center` är lådan i mitten av listen: allt i den centreras på skärmen som en grupp. `centerBegin` och `centerEnd` hänger på vardera sidan om lådan, vilket är hur klockan förblir exakt i mitten även när vädret och uppdateringsmärket kommer och går. Lägg mer än en widget i `center` så centreras de tillsammans; lämna den tom så möts `centerBegin` och `centerEnd` i mitten av listen.

En regel värd att lägga på minnet: **när du väl har din egen `shell.json` är den kanonisk**. Tills du anpassar något läser skalet Omarchys standardfil. I samma ögonblick som du drar en widget, kör `omarchy bar` eller redigerar filen själv äger du den — det sker ingen djup sammanslagning, så nya standardwidgetar i framtida Omarchy-versioner kommer inte att dyka upp på din list automatiskt. `omarchy bar defaults` sätter tillbaka den levererade layouten närhelst du vill ha ett rent blad.

Samma fil innehåller också dina vilotider på toppnivå, utanför nyckeln `bar`: `idle.screensaver` och `idle.lock`, båda i sekunder sedan du blev inaktiv. Så standardskärmsläckaren drar igång efter 150 sekunder och låset efter 300.
