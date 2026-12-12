# Toppfältet

Remsan längs överkanten av skärmen är toppfältet. Den visar dina arbetsytor, klockan och statusen för ljud, nätverk, batteri och resten, och varje ikon i den öppnar en panel där du ändrar de sakerna. Det är den enda delen av skrivbordet som alltid syns på skärmen, så det är värt att veta vad alla de där små symbolerna gör.

Toppfältet är en del av Omarchy-skalet, det enda program som också ritar menyn, aviseringarna, popupfönstren för volym och ljusstyrka samt låsskärmen. Det är därför det matchar allt annat perfekt i temat och varför en panel öppnas direkt i stället för att starta en ny app.

## Vad som finns i det som standard

Toppfältet har tre sektioner:

- **Vänster:** Omarchy-logotypen (som öppnar Omarchy-menyn) och arbetsyteindikatorerna.
- **Mitten:** status[indikatorerna](#indicators), klockan, Elsewhen (en världsklocka), vädret och ett uppdateringsmärke för Omarchy.
- **Höger:** systembrickan (ikoner från appar som körs), tangentbordslayouten, agenter, bluetooth, ljud, nätverk, skärm och ström.

![Vänstra delen av toppfältet: Omarchy-logotypen och arbetsytenumren](images/top-bar-left.webp)
![Mitten av toppfältet: statusindikatorer, klockan, världsklockan och vädret](images/top-bar-center.webp)

![Högra delen av toppfältet: brickan, sedan agenter, bluetooth, ljud, skärm, nätverk och ström](images/top-bar-right.webp)

Några av dem visas bara när de har något att säga:

- Tangentbordslayouten visas bara om du har konfigurerat mer än en layout eller inmatningsmetod.
- Uppdateringsmärket visas bara när en Omarchy-uppdatering väntar.
- En kamera-widget visas till höger medan din webbkamera används, med gamma, kontrast och mättnad för dess bild.
- En Shure MV7+-widget visas till höger medan den mikrofonen är inkopplad.

## Klicka runt

Nästan varje widget gör något vid vänster-, höger- och mittenklick, och flera reagerar på rullning. Det här är den del folk missar: det är under höger- och mittenknappen som mycket av det bra gömmer sig.

| Widget | Vänster | Höger | Mitten / rulla |
| --- | --- | --- | --- |
| Meny | Omarchy-menyn | Ny terminal | — |
| Arbetsytor | Fokusera den arbetsytan på den här bildskärmen | — | Rulla: nästa/föregående arbetsyta |
| Klocka | Kalender-popup | Växla etikettens format | Mitten: tidszonväljare |
| Världsklocka | Världsklockpanelen | Uppdatera | Mitten: uppdatera |
| Väder | Prognos-popup | Fullständigt väder som en avisering | Mitten: uppdatera |
| Ljud | Ljudpanelen | Tysta | Mitten: panel · rulla: volym |
| Mikrofon | Tysta mikrofonen | — | Mitten: ljudpanel · rulla: ingångsvolym |
| Nätverk | Nätverkspanelen | — | — |
| Bluetooth | Bluetooth-panelen | Slå av/på radion | — |
| Skärm | Skärmpanelen | — | Rulla: ljusstyrka |
| Ström | Strömpanelen | Visa/dölj batteriprocenten | — |
| Media | Spela/pausa | Popup för omslagsbild | Mitten: nästa · rulla: föregående/nästa |
| Agenter | Agentpanelen | Starta din agent | Mitten: uppdatera användning |
| Brickan | Hovra för att visa lådan | Högerklicka på chevronen för att hantera | — |
| Omarchy-uppdatering | Kör uppdateringen | — | — |

Allt i den tabellen finns inte i toppfältet direkt från start. Media-widgeten (det som spelas nu, med ett rullande spår och artist) och mikrofon-widgeten är båda inbyggda men avstängda som standard. Lägg till dem om du vill ha dem, så som det beskrivs under [ordna om fältet](#rearranging-the-bar).

## Panelerna

Att klicka på en ikon i toppfältet öppnar en panel, som är en riktig popup med skjutreglage, listor och tangentbordsnavigering i stället för ett verktygstips. Varje panel har också en snabbtangent, så du aldrig behöver sikta på en symbol på 16 pixlar:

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
| `Super + Ctrl + 1-9` | Slå av/på den n:te panelen i högersektionen |

Panelerna är inte bara avläsningar. Det är där du faktiskt gör saken:

- **Ljud** har ett huvudvolymreglage, en väljare för utenhet och en mixer per app, så att du kan sänka den där enda webbläsarfliken utan att röra allt annat.
- **Nätverk** söker efter Wi-Fi, visar signalstyrka, ansluter och låter dig välja en DNS-leverantör.
- **Bluetooth** listar dina enheter med anslut/koppla från och batterinivåer. Att parkoppla en ny enhet beskrivs under [ljud och Bluetooth](#sound-and-bluetooth).
- **Ström** visar batteriets laddning, storlek och hälsa, och hur mycket batteri den senaste vilan använde. Den kartlägger de senaste 24 timmarnas batterinivå och tid på ström (hovra över en timme för att se vad den använde) tillsammans med din skärmtid. Den begränsar också laddningen för att skona batteriet (med en engångspåfyllning till 100 % för när du reser), och växlar strömprofiler (den kommer ihåg ett separat val för batteri och AC).
- **Skärm** visar en skärm i taget, med dess ljusstyrka, textstorlek, skala, upplösning och uppdateringsfrekvens. Med mer än en skärm visar en karta nedanför dem allihop i deras relativa storlekar: dra en bredvid en annan för att arrangera dem, högerklicka på en för att rotera den, eller växla hela uppsättningen mellan Extend och Mirror. Se [bildskärmar](34-monitors.md) för mer.
- **Klocka** öppnar ett månadsrutnät med ISO-veckonummer och stegning mellan månader.
- **Världsklocka** har en rad per stad, med dess väder och hur dess dag går. Sök hittar orter såväl som tidszoner, så Fort Lauderdale är Fort Lauderdale och inte New York. Om raden högst upp nämner fel stad klickar du på den och säger var du är. Välj någonstans i en annan tidszon så flyttar systemklockan dit också, vilket är praktiskt när du reser. Hovra över en stad och klicka på personknappen för att säga vem som bor där: vanliga namn, eller `@` GitHub-användarnamn för att ta med deras ansikten.

Varje panel tar tangentbordet såväl som musen: pilarna flyttar, `Return` aktiverar, `Tab` stegar till grannpanelen och `Esc` stänger.

`Super + Ctrl + 1-9` räknar paneler från vänster till höger i högersektionen och hoppar över brickan eftersom den inte har någon egen panel. Så numret matchar ikonen du skulle peka på.

### Tailscale och Dropbox

Två widgetar till visas i toppfältet först när du installerar matchande tjänst från _Installera > Tjänst_, och båda gör mer än att rapportera status. Se [kommersiella appar & tjänster](22-commercial-apps-services.md) för själva tjänsterna.

Panelen **Tailscale** ansluter och kopplar från ditt tailnet (det privata nätverk Tailscale gör av dina maskiner), växlar mellan konton och väljer en exit node, en maskin som din internettrafik lämnar genom (både dina egna maskiner och Mullvad-regioner visas i den listan).

Den bläddrar också bland dina maskiner. Med en vald skickar `s` filer till den över Taildrop, Tailscales filöverföring, vilket är det snabbaste sättet att flytta en fil till din telefon eller en annan bärbar dator. `c` kopierar maskinens IP, `n` dess namn och `d` dess fullständiga DNS-namn. Det finns en skicka-knapp på varje maskinrad också, om du hellre klickar. Samma sak från terminalen är `omarchy tailscale send <machine> [file...]`. Se [nätverk](36-networking.md) för mer.

Panelen **Dropbox** hanterar inloggning, visar hur mycket lagring du har använt och listar nyligen synkade filer.

Att ta bort någon av tjänsterna tar bort dess widget från toppfältet igen.

## Ljud och Bluetooth

Två paneler täcker allt om vad du hör och vad som hör dig: Ljud på `Super + Ctrl + A` och Bluetooth på `Super + Ctrl + B`. Båda öppnas också från sina ikoner i toppfältet.

### Ansluta Bluetooth-hörlurar, högtalare, möss och tangentbord

1. Sätt enheten i parkopplingsläge. Det är vanligtvis ett långt tryck på dess ström- eller Bluetooth-knapp tills en lampa blinkar.
2. Öppna Bluetooth-panelen med `Super + Ctrl + B`. Den söker så snart den öppnas. Om Bluetooth är av slår du på den i panelen först.
3. Hitta enheten under _AVAILABLE_ och tryck på _Pair_.

Det var det. Enheten flyttar upp till _CONNECTED_, och från och med då återansluter den av sig själv när den slås på i närheten. Den stannar i panelen under _PAIRED_ medan den är borta, där du kan _Connect_ den för hand, _Disconnect_ den eller _Forget_ den för att börja om.

Om ljudet fortsätter komma ur den bärbara datorn efter att hörlurarna har anslutit väljer du dem som utgång i Ljud-panelen.

### Välja var ljud kommer ut och går in

Ljud-panelen har tre delar:

- _OUTPUT_ har volymen och varje ställe ljud kan gå till: den bärbara datorns högtalare, hörlurar, en bildskärm över HDMI, en Bluetooth-högtalare. Klicka på ett för att skicka allt dit, inklusive det som redan spelas.
- _INPUT_ gör samma sak för mikrofoner.
- _SOURCES_ listar varje app som gör ljud just nu med en egen volym, så att du kan sänka en webbläsarflik eller ett spel utan att röra resten. Den visas bara medan något spelas.

På tangentbordet gör volym- och tystaknapparna vad du förväntar dig, och `Alt` med volym upp eller ner flyttar i finare steg. `Shift + Mute` hoppar till nästa utgång, vilket är det snabba sättet att växla mellan högtalare och hörlurar. Mikrofonens tystaknapp tystar mikrofonen.

### Från terminalen

| Kommando | Vad det gör |
| --- | --- |
| `omarchy bluetooth status` | Om Bluetooth är på, och vad som är anslutet |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radion, ihågkommen över omstarter |
| `omarchy bluetooth scan` | Leta efter enheter i närheten |
| `omarchy bluetooth pair "AirPods Pro"` | Parkoppla, lita på och anslut en enhet, efter namn eller adress |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Samma som panelens knappar |
| `omarchy audio output switch` | Hoppa till nästa utgång |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volym, eller `+1` och `-1` för fina steg |
| `omarchy audio input mute` | Tysta eller slå på mikrofonen |

Om ljud eller Bluetooth slutar fungera helt, se [felsökning](50-troubleshooting.md).

## Indikatorer

Det lilla klustret i mitten är indikator-widgeten. Det är statussymboler för lägen du har slagit på: stör ej, nattljus, en köad [påminnelse](13-reminders.md), en aktiv skärminspelning och håll dig vaken, plus röda varningar medan lösenordslös sudo eller [lösenordslös inloggning](49-security.md#passwordless-login) är på. De lyser när läget är aktivt och håller sig annars ur vägen. Hovra precis bredvid dem, där de inaktiva skulle sitta, så tonar de fram nedtonade, så att du kan klicka på en för att slå på den utan att kunna dess snabbtangent. Att klicka på en aktiv stänger av den igen. En till är bara status: en fjärrsession lyser rött medan någon är ansluten till den här maskinen via gliff. Själva lägena beskrivs i [växlar](16-toggles-idle-screensaver.md).

Om du hellre vill att de alltid ska synas sätter du `alwaysShow` till `true` på posten `omarchy.indicators` i [konfigurationsfilen](#the-config-file). Och om du bara bryr dig om några av dem listar du dem du vill ha i `items`: `["Dnd", "Reminder", "NightLight"]`. Du kan ha mer än en indikator-widget, så olika sektioner kan visa olika delmängder.

## Ordna om fältet

Du behöver inte öppna en konfigurationsfil för att flytta saker. Du gör det med musen:

- **Flytta fältet.** Ta tag i ett tomt område i fältet runt mitten och dra det mot en annan skärmkant, så flyttar fältet dit. Vänster, höger, överkant eller underkant fungerar alla, och varje widget anpassar sig (vertikala fält faller tillbaka på kompakta former med bara ikoner). Ett klick-och-håll startar samma dragning.
- **Ändra dess bakgrund.** Dubbelvänsterklicka på samma tomma yta för att växla fältets bakgrund från genomskinlig till glasig till ogenomskinlig.
- **Flytta en widget.** Dra vilken widget som helst för att ordna om den eller kasta in den i en annan sektion. De andra widgetarna glider isär för att göra plats där den ska landa.

Mitten av fältet är en låda: det som finns i den stannar centrerat som en grupp, och widgetarna på var sida om den hänger på dess kanter. Medan du drar en widget visas lådan som en kontur, eller en linje tvärs över fältet när den är tom, och du kan släppa i den eller bredvid den. När ett släpp skulle landa i lådan växer lådan för att ta in widgeten.

En widget som du vill ha till hands men inte alltid i sikte kan hamna i brickans låda: dra den till brickan, så öppnas lådan för att ta emot den. Den sitter där efter appikonerna, visas närhelst lådan gör det och håller sin låda öppen medan dess panel är uppe. Dra den tillbaka ut på fältet för att lägga tillbaka den.

Om du hellre väljer från en meny har _Utseende > Toppfält_ positionen, och _Fältbakgrund_ väljer hur fältet ritas: _Ogenomskinligt fält_, _Glasigt fält_ (genomskinligt, med det som ligger bakom suddigt) eller _Genomskinligt fält_.

Samma saker har kommandon, vilket är det du vill ha för en [dotfiles](44-dotfiles.md)-uppsättning:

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

## Dölja fältet

`Super + Shift + Space` slår av fältet och slår på det igen. Paneler och snabbtangenter fortsätter fungera, du får bara tillbaka pixlarna. Det finns också i menyn under _Utseende > Toppfält > Dölj fält_.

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

Varje widget är en post i en av de fem layoutmatriserna, och dess inställningar sitter infogade på den posten. Det finns ingen separat inställningsfil och inget `config`-underobjekt. Klockans `format`, `formatAlt` (det högerklick växlar till) och `verticalFormat` bor alla precis där på `{ "id": "omarchy.clock" }`.

`center` är lådan i mitten av fältet: allt i den centreras på skärmen som en grupp. `centerBegin` och `centerEnd` hänger på var sida om lådan, vilket är hur klockan stannar exakt i mitten även när vädret och uppdateringsmärket kommer och går. Lägg mer än en widget i `center` så centreras de tillsammans; lämna den tom så möts `centerBegin` och `centerEnd` i mitten av fältet.

En regel värd att lägga på minnet: **när du väl har din egen `shell.json` är det den som räknas**. Tills du anpassar något läser skalet Omarchys standardfil. I samma ögonblick som du drar en widget, kör `omarchy bar` eller redigerar filen själv äger du den. Omarchy slår inte ihop sina standardvärden i din fil, så nya standardwidgetar i framtida Omarchy-utgåvor dyker inte upp i ditt fält automatiskt. `omarchy bar defaults` lägger tillbaka den medföljande layouten närhelst du vill börja från ett tomt bord.

Samma fil håller också dina vilotider på översta nivån, utanför nyckeln `bar`. Se [vila](16-toggles-idle-screensaver.md#idle).
