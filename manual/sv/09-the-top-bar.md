# Den övre listen

Listremsan längs överkanten av skärmen är den övre listen. Den visar dina arbetsytor, klockan och tillståndet för ljud, nätverk, batteri och resten, och varje ikon på den öppnar en panel där du ändrar de sakerna. Det är den enda delen av skrivbordet som alltid syns på skärmen, så det är värt att veta vad alla de små glyferna gör.

Den övre listen är en del av Omarchy-skalet, det enda programmet som också ritar menyn, aviseringarna, popup-fönstren för volym och ljusstyrka samt låsskärmen. Det är därför den matchar temat perfekt med allt annat och varför en panel öppnas direkt i stället för att starta en ny app.

## Vad som finns på den som standard

Den övre listen har tre sektioner:

- **Vänster:** Omarchy-logotypen (som öppnar Omarchy-menyn) och arbetsyteindikatorerna.
- **Mitten:** status[indikatorerna](#indicators), klockan, Elsewhen (en världsklocka), vädret och ett Omarchy-uppdateringsmärke.
- **Höger:** systemfältet (ikoner från appar som körs), tangentbordslayouten, agenter, bluetooth, ljud, nätverk, skärm och ström.

![Den vänstra delen av den övre listen: Omarchy-logotypen och arbetsytenumren](images/top-bar-left.webp)
![Den mellersta delen av den övre listen: statusindikatorerna, klockan, världsklockan och vädret](images/top-bar-center.webp)

![Den högra delen av den övre listen: systemfältet, sedan agenter, bluetooth, ljud, skärm, nätverk och ström](images/top-bar-right.webp)

Några av dem visas bara när de har något att säga:

- Tangentbordslayouten visas bara om du har konfigurerat mer än en layout eller inmatningsmetod.
- Uppdateringsmärket visas bara när det finns en Omarchy-uppdatering som väntar.
- En kamerawidget visas till höger medan din webbkamera används, med gamma, kontrast och mättnad för dess bild.
- En Shure MV7+-widget visas till höger medan den mikrofonen är inkopplad.

## Att klicka runt

Nästan varje widget gör något vid vänster-, höger- och mittenklick, och flera svarar på rullning. Det är den här delen folk missar: höger- och mittenknapparna är där mycket av det bra gömmer sig.

| Widget | Vänster | Höger | Mitten / rullning |
| --- | --- | --- | --- |
| Meny | Omarchy-menyn | Ny terminal | — |
| Arbetsytor | Fokusera den arbetsytan på den här skärmen | — | Rullning: nästa/föregående arbetsyta |
| Klocka | Kalender-popup | Växla etikettformat | Mitten: tidszonsväljare |
| Världsklocka | Världsklockspanelen | Uppdatera | Mitten: uppdatera |
| Väder | Prognos-popup | Fullständigt väder som en avisering | Mitten: uppdatera |
| Ljud | Ljudpanelen | Tysta | Mitten: panel · rullning: volym |
| Mikrofon | Tysta mikrofonen | — | Mitten: ljudpanel · rullning: ingångsvolym |
| Nätverk | Nätverkspanelen | — | — |
| Bluetooth | Bluetooth-panelen | Slå av/på radion | — |
| Skärm | Skärmpanelen | — | Rullning: ljusstyrka |
| Ström | Strömpanelen | Slå av/på batteriprocenten | — |
| Media | Spela/pausa | Popup för omslagsbild | Mitten: nästa · rullning: föregående/nästa |
| Agenter | Agentpanelen | Starta din agent | Mitten: uppdatera användning |
| Systemfält | Hovra för att visa lådan | Högerklick på chevronen för att hantera | — |
| Omarchy-uppdatering | Kör uppdateringen | — | — |

Allt i den tabellen finns inte på din övre list från början. Mediawidgeten (vad som spelas just nu, med ett rullande spår och artist) och mikrofonwidgeten är båda inbyggda men avstängda som standard. Lägg till dem om du vill ha dem, enligt beskrivningen under [att ordna om listen](#rearranging-the-bar).

## Panelerna

Att klicka på en ikon på den övre listen öppnar en panel, vilket är en riktig popup med reglage, listor och tangentbordsnavigering snarare än ett verktygstips. Var och en har också en snabbtangent, så du aldrig behöver sikta på en 16-pixelglyf:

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

Bluetooth, Ljud, Skärm och Ström finns också i Omarchy-menyn under _Setup > Hardware_, och Wi-Fi under _Setup > Network_, var och en så länge dess ikon finns på listen.

Panelerna är inte bara avläsningar. Det är där du faktiskt gör grejen:

- **Ljud** har ett huvudvolymreglage, en väljare för utmatningsenhet och en mixer per app, så att du kan sänka den där enda webbläsarfliken utan att röra allt annat.
- **Nätverk** söker efter Wi-Fi, visar signalstyrka, ansluter och låter dig välja en DNS-leverantör.
- **Bluetooth** listar dina enheter med anslut/koppla från och batterinivåer. Att para ihop en ny enhet beskrivs under [ljud och Bluetooth](#sound-and-bluetooth).
- **Ström** visar batteriets laddning, storlek och hälsa, och hur mycket batteri den senaste viloperioden använde. Den visar diagram för de senaste 24 timmarnas batterinivå och tid på nätström (hovra över en timme för att se vad den använde) tillsammans med din skärmtid. Den begränsar också laddning för att skona batteriet (med en engångspåfyllning till 100 % för när du reser), och växlar strömprofiler (den kommer ihåg ett separat val för batteri och AC).
- **Skärm** visar en skärm i taget, med dess ljusstyrka, textstorlek, skala, upplösning och uppdateringsfrekvens. Med mer än en skärm visar en karta nedanför dem alla i deras relativa storlekar: dra en bredvid en annan för att ordna dem, högerklicka på en för att rotera den, eller växla hela konfigurationen mellan Extend och Mirror. Se [skärmar](34-monitors.md) för mer.
- **Klocka** öppnar ett månadsrutnät med ISO-veckonummer och månadsstegning.
- **Världsklocka** har en rad per stad, med dess väder och hur dess dag går. Sök hittar orter såväl som tidszoner, så Fort Lauderdale är Fort Lauderdale och inte New York. Om raden längst upp anger fel stad, klicka på den och säg var du är. Välj någonstans i en annan tidszon och systemklockan flyttar dit också, vilket är praktiskt när du reser. Hovra över en stad och klicka på personknappen för att säga vem som bor där: enkla namn, eller `@` GitHub-handtag för att ta med deras ansikten.

Varje panel tar emot tangentbordet såväl som musen: pilarna flyttar, `Return` aktiverar, `Tab` stegar till den intilliggande panelen och `Esc` stänger.

`Super + Ctrl + 1-9` räknar paneler från vänster till höger i den högra sektionen och hoppar över systemfältet eftersom det inte har någon egen panel. Så numret motsvarar ikonen du skulle peka på.

### Tailscale och Dropbox

Ytterligare två widgetar visas på den övre listen först när du installerar motsvarande tjänst från _Install > Service_, och båda gör mer än att rapportera status. Se [kommersiella appar och tjänster](22-commercial-apps-services.md) för själva tjänsterna.

**Tailscale**-panelen ansluter och kopplar från ditt tailnet (det privata nätverk som Tailscale gör av dina maskiner), växlar mellan konton och väljer en exitnod, en maskin som din internettrafik lämnar igenom (både dina egna maskiner och Mullvad-regioner visas i den listan).

Den bläddrar också bland dina maskiner. Med en vald skickar `s` filer till den via Taildrop, Tailscales filöverföring, vilket är det snabbaste sättet att flytta en fil till din telefon eller en annan bärbar dator. `c` kopierar maskinens IP, `n` dess namn och `d` dess fullständiga DNS-namn. Det finns också en skicka-knapp på varje maskinrad, om du hellre klickar. Samma sak från terminalen är `omarchy tailscale send <machine> [file...]`. Se [nätverk](36-networking.md) för mer.

**Dropbox**-panelen hanterar inloggning, visar hur mycket lagringsutrymme du har använt och listar nyligen synkade filer.

Att ta bort någon av tjänsterna tar bort dess widget från den övre listen igen.

## Ljud och Bluetooth

Två paneler täcker allt om vad du hör och vad som hör dig: Ljud på `Super + Ctrl + A` och Bluetooth på `Super + Ctrl + B`. Båda öppnas också från sina ikoner på den övre listen.

### Ansluta Bluetooth-hörlurar, högtalare, möss och tangentbord

1. Sätt enheten i parningsläge. Det är vanligtvis ett långt tryck på dess ström- eller Bluetooth-knapp tills en lampa blinkar.
2. Öppna Bluetooth-panelen med `Super + Ctrl + B`. Den söker så snart den öppnas. Om Bluetooth är avstängt, slå på det i panelen först.
3. Hitta enheten under _AVAILABLE_ och tryck på _Pair_.

Det är allt. Enheten flyttar upp till _CONNECTED_, och från och med då återansluter den av sig själv när den slås på i närheten. Den stannar kvar i panelen under _PAIRED_ medan den är borta, där du kan _Connect_ den manuellt, _Disconnect_ den eller _Forget_ den för att börja om.

Om ljudet fortsätter komma ut ur den bärbara datorn efter att hörlurarna har anslutits, välj dem som utgång i Ljudpanelen.

### Välja var ljud kommer ut och går in

Ljudpanelen har tre delar:

- _OUTPUT_ har volymen och varje ställe ljud kan gå till: bärbara datorns högtalare, hörlurar, en skärm via HDMI, en Bluetooth-högtalare. Klicka på ett för att skicka allt dit, inklusive det som redan spelas. AirPods med brusreducering visar också sitt batteri och tre lyssningslägen här: _Noiseless_ stänger ute världen, _Adaptive_ anpassar sig till den och _Transparent_ släpper in den.
- _INPUT_ gör samma sak för mikrofoner.
- _SOURCES_ listar varje app som gör ljud just nu med en egen volym, så att du kan sänka en webbläsarflik eller ett spel utan att röra resten. Den visas bara medan något spelas.

På tangentbordet gör volym- och tystaknapparna vad du förväntar dig, och `Alt` med volym upp eller ner flyttar i finare steg. `Shift + Mute` hoppar till nästa utgång, vilket är det snabba sättet att växla mellan högtalare och hörlurar. Mikrofonens tystaknapp tystar mikrofonen.

### Från terminalen

| Kommando | Vad det gör |
| --- | --- |
| `omarchy bluetooth status` | Om Bluetooth är på och vad som är anslutet |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth-radion, ihågkommen över omstarter |
| `omarchy bluetooth scan` | Sök efter enheter i närheten |
| `omarchy bluetooth pair "AirPods Pro"` | Para ihop, lita på och anslut en enhet, efter namn eller adress |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Samma som panelens knappar |
| `omarchy audio output switch` | Hoppa till nästa utgång |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volym, eller `+1` och `-1` för fina steg |
| `omarchy audio input mute` | Tysta eller slå på mikrofonen |

Om ljud eller Bluetooth slutar fungera helt, se [felsökning](50-troubleshooting.md).

## Indikatorer

Den lilla klungan i mitten är indikatorwidgeten. Det är statusglyfer för lägen du har slagit på: stör ej, nattljus, en köad [påminnelse](13-reminders.md), en aktiv skärminspelning och håll dig vaken, plus röda varningar medan lösenordslös sudo eller [lösenordslös inloggning](49-security.md#passwordless-login) är på. De lyser när läget är aktivt och håller sig annars ur vägen. Hovra precis bredvid dem, där de inaktiva skulle sitta, och de tonar in nedtonade, så att du kan klicka på en för att slå på den utan att känna till dess snabbtangent. Att klicka på en aktiv slår av den igen. En till är endast status: en fjärrsession lyser rött medan någon är ansluten till den här maskinen via gliff. Själva lägena beskrivs i [växlar](16-toggles-idle-screensaver.md).

Om du hellre vill att de alltid ska synas, sätt `alwaysShow` till `true` på posten `omarchy.indicators` i [konfigurationsfilen](#the-config-file). Och om du bara bryr dig om några av dem, lista de du vill ha i `items`: `["Dnd", "Reminder", "NightLight"]`. Du kan ha mer än en indikatorwidget, så att olika sektioner kan visa olika delmängder.

## Ordna om listen

Du behöver inte öppna en konfigurationsfil för att flytta saker. Du gör det med musen:

- **Flytta listen.** Ta tag i en tom fläck på listen runt mitten och dra den mot en annan skärmkant, så flyttar listen dit. Vänster, höger, uppe eller nere fungerar alla, och varje widget anpassar sig (vertikala lister faller tillbaka till kompakta former med endast ikoner). Ett klick-och-håll startar samma dragning.
- **Ändra dess bakgrund.** Dubbelvänsterklicka på samma tomma utrymme för att växla listens bakgrund från klar till glasig till ogenomskinlig.
- **Flytta en widget.** Dra valfri widget för att ordna om den eller kasta in den i en annan sektion. De andra widgetarna glider isär för att göra plats där den kommer att landa.

Mitten av listen är en låda: vad som än finns i den stannar centrerat som en grupp, och widgetarna på vardera sidan hänger på dess kanter. Medan du drar en widget visas lådan som en kontur, eller en linje över listen när den är tom, och du kan släppa in i den eller bredvid den. När en släppning skulle landa i lådan växer lådan för att ta in widgeten.

En widget som du vill ha i närheten men inte alltid i sikte kan hamna i systemfältets låda: dra den till systemfältet, och lådan öppnas för att ta emot den. Den sitter där efter appikonerna, visas närhelst lådan gör det och håller sin låda öppen medan dess panel är uppe. Dra tillbaka den ut på listen för att sätta tillbaka den.

Om du hellre väljer från en meny har _Appearance > Menu Bar_ positionen, och _Background_ väljer hur listen ritas: _Opaque_, _Glassy_ (genomskinlig, med det som ligger bakom suddigt) eller _Clear_.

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

Ytterligare tre widgetar är inbyggda och avstängda som standard, för en list som fungerar som den på datorn du kom från. De visas på en list längs över- eller underkanten.

| Widget | Vad det är | Slå på den |
| --- | --- | --- |
| Fönsterlista | Arbetsytans fönster efter ikon och titel. Klicka på ett för att fokusera det, eller för att minimera det du är i; mittenklick stänger det | `omarchy plugin enable omarchy.window-list` |
| Menylist | Menyer för appen du är i och dess fönster, och en för systemet när Omarchy-menyn inte finns på listen | `omarchy plugin enable omarchy.menu-bar` |
| Skärmtitel | Omarchy-versionen och det minne som är fritt | `omarchy plugin enable omarchy.screen-title` |

Fönsterlistan och menylisten tar också tillbaka minimerade fönster. Utan någon av dem kommer en docka som är av fram medan ett fönster är minimerat.

Omarchy-menyn kan ha ett ord bredvid sin logotyp, till exempel Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Dölja listen

`Super + Shift + Space` slår av listen och slår på den igen. Paneler och snabbtangenter fortsätter att fungera, du får bara tillbaka pixlarna. Den finns också i menyn under _Appearance > Menu Bar > Hide_.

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

Varje widget är en post i en av de fem layoutarrayerna, och dess inställningar sitter inline på den posten. Det finns ingen separat inställningsfil och inget `config`-underobjekt. Klockans `format`, `formatAlt` (vad högerklick växlar till) och `verticalFormat` bor alla precis där på `{ "id": "omarchy.clock" }`.

`center` är lådan i mitten av listen: allt i den centreras på skärmen som en grupp. `centerBegin` och `centerEnd` hänger på vardera sidan om lådan, vilket är hur klockan förblir exakt i mitten även när vädret och uppdateringsmärket kommer och går. Lägg mer än en widget i `center` och de centreras tillsammans; lämna den tom och `centerBegin` och `centerEnd` möts i mitten av listen.

En regel värd att lägga på minnet: **när du väl har din egen `shell.json` är det den som räknas**. Fram tills du anpassar något läser skalet Omarchys standardfil. I samma ögonblick som du drar en widget, kör `omarchy bar` eller redigerar filen själv äger du den. Omarchy slår inte ihop sina standardvärden i din fil, så nya standardwidgetar i framtida Omarchy-utgåvor dyker inte upp på din list automatiskt. `omarchy bar defaults` sätter tillbaka den levererade layouten närhelst du vill börja från ett rent blad.

Samma fil innehåller också dina vilotajmingar på toppnivån, utanför nyckeln `bar`. Se [vila](16-toggles-idle-screensaver.md#idle).
