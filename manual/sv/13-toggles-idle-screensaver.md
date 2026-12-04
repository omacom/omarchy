# Växlar, inaktivitet och skärmsläckaren

Mycket av det du ändrar till vardags är egentligen ingen inställning. Det är ett läge du slår på i en timme och sedan slår av igen: nattljus medan du jobbar sent, stör ej medan du presenterar, håll vaken medan du tittar på något. Omarchy kallar dem växlar, och de fungerar alla på samma sätt — en snabbtangent, en menypost och ett kommando, som alla träffar samma brytare.

### Växelmenyn

`Super + Ctrl + O` öppnar _Trigger > Toggle_ direkt, eller så kan du gå dit från Omarchy-menyn (`Super + Space`). Allt i den listan är en brytare du kan slå om utan att fundera på var tillståndet bor. Brytare för hur skrivbordet ser ut sitter bredvid, under _Appearance_.

Från terminalen är samma brytare `omarchy toggle <thing>`. Kör `omarchy toggle` på egen hand för att se hela gruppen.

| Växling | Snabbtangent | Kommando |
| ------ | ------ | ------- |
| Nattljus | — | `omarchy toggle nightlight` |
| Tysta aviseringar | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Håll vaken (ingen låsning vid inaktivitet) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Kraschinsamling | — | `omarchy toggle crash-capture` |
| Skärmsläckare | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) temasynk | — | `omarchy toggle theme sync` |
| Menyrad | `Super + Shift + Space` | `omarchy toggle bar` |
| Helskärmsskrivbord (ingen rad, inga mellanrum) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animationer, oskärpa och skuggor | — | `omarchy toggle animations` |
| Styrplatta | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Pekskärm | — | `omarchy device touchscreen` |
| Viloläge | — | `omarchy toggle suspend` |
| Hybrid GPU | — | `omarchy device gpu hybrid` |

Växlarna för styrplatta, pekskärm och hybrid GPU bor under _Trigger > Hardware_ (`Super + Ctrl + H`) snarare än under Toggle, eftersom de bara dyker upp när du faktiskt har den hårdvaran. Växlarna för styrplatta och pekskärm överlever en omladdning av Hyprland — den inaktiverade enhetens namn sparas i en liten tillståndsfil som Hyprland läser vid start för att inaktivera den igen.

_Appearance_ innehåller menyraden och animationerna, plus några saker som inte är `omarchy toggle`-kommandon men beter sig likadant: batteriprocent i raden, standardlayouten för arbetsytor och, under _Windows_, fönstermellanrum (`Super + Shift + Backspace`) och det kvadratiska bildförhållandet för 1 fönster (`Super + Ctrl + Backspace`).

När Hyprland inte har någon GPU att rita med och renderar på CPU:n i stället (llvmpipe), som på Mac-datorer vars GPU ännu inte stöds, i de flesta virtuella maskiner eller när en grafikdrivrutin inte laddas, stänger Omarchy av animationer, oskärpa och skuggor för den sessionen och berättar det en gång med en avisering. _Appearance > Animations On_ tar tillbaka dem, och Omarchy kommer ihåg det även för senare sessioner.

De flesta av dem är bara en flaggfil under `~/.local/state/omarchy/toggles/`. Om du vill grena på en av dem i ett skript ger `omarchy-toggle-enabled` dig en slutkod i stället för att tvinga dig att gå och leta:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Flaggorna är namngivna efter av-läget — `screensaver-off`, `suspend-off`, `bar-off` — så deras närvaro betyder att funktionen är inaktiverad.

### Indikatorer i raden

När ett läge är på får du en liten glyf mitt i den övre raden bredvid klockan. Det är indikatorwidgeten, och den bär skärminspelning, väntande påminnelser, nattljus, stör ej och håll vaken, plus varningar medan lösenordslös sudo eller lösenordslös inloggning är på, eller någon är ansluten till en fjärrsession.

Inaktiva indikatorer är dolda. Håll pekaren precis bredvid de aktiva, där de dolda skulle sitta, så tonar de in nedtonade, så att du kan klicka på en för att slå på den utan att känna till dess snabbtangent. Klickar du på en aktiv stängs den av igen. Om du hellre vill se alla hela tiden sätter du `alwaysShow` till `true` på posten `omarchy.indicators` i `~/.config/omarchy/shell.json` — se [den övre raden](05-the-top-bar.md) för hur widgetar i raden konfigureras.

### Nattljus

Nattljus värmer skärmen till 4000K, och växlar du igen går den tillbaka till 6500K. Slå om den från växelmenyn (`Super + Ctrl + O`) eller med `omarchy toggle nightlight`. Den drivs av hyprsunset, som växeln startar åt dig om den inte redan körs.

Som standard gör hyprsunset ingenting alls med din skärm. `~/.config/hypr/hyprsunset.conf` levereras med en identitetsprofil just för att skärmen ska förbli orörd tills du ber om värme. Om du hellre vill att den växlar efter klockan ersätter du den med en tidsprofil:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Starta sedan hyprsunset vid inloggning genom att lägga till `o.launch_on_start("hyprsunset")` i `~/.config/hypr/autostart.lua`. Paret 4000K/6500K som växeln använder är fast, så konfigurationsfilen är dit du går om du vill ha en annan temperatur.

### Stör ej

`Super + Ctrl + Alt + ,` tystar aviseringar. Inga toast-rutor dyker upp medan det är på, och indikatorn med den överstrukna klockan sitter i raden för att påminna dig om varför skrivbordet har blivit tyst.

Ingenting går förlorat, dock. Tystade aviseringar hålls tillbaka: sätt tillbaka de senaste på skärmen med `Super + Shift + Alt + ,`. Se [aviseringar](10-notices.md) för resten.

Tre sorters meddelanden tar sig fortfarande igenom: Omarchys egna bekräftelsetoastar för något du just gjorde ("Theme changed", "Screenshot saved"), kritiska varningar som skickas från kommandoraden och verifieringskoder. Chattappar som markerar allt som kritiskt för att tvinga sig framför dig räknas inte.

### Inaktivitet

Omarchy-skalet äger inaktivitetsbeteendet, och tiderna är ett `idle`-block på toppnivå i `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Båda talen är sekunder räknade från ögonblicket du blev inaktiv — inte från varandra. Så med standardvärdena kommer skärmsläckaren upp efter två och en halv minut och låsskärmen tar över vid fem minuter, oavsett om skärmsläckaren kördes eller inte. Spara filen så plockar skalet upp de nya tiderna direkt.

Om du avfärdar skärmsläckaren före låsdeadlinen räknas det som aktivitet och den väntande låsningen avbryts. Du blir inte utlåst för att du kastar en blick på din maskin.

För att sluta låsa vid inaktivitet helt slår `Super + Ctrl + I` — eller `omarchy toggle idle` — på håll vaken, och indikatorn med kaffekoppen dyker upp i raden. Det är den du ska trycka på före en lång presentation eller ett bygge du vill titta på. Tryck igen för att gå tillbaka till normalt. `omarchy toggle idle status` skriver ut det aktuella tillståndet som JSON om du behöver det från ett skript.

Det här handlar om låsning och skärmsläckaren, inte om ström. Viloläge och dvala har sin egen konfiguration i [systemvila](36-system-sleep.md).

### Skärmsläckaren

Omarchys skärmsläckare är ASCII-konst som körs genom slumpmässiga texteffekter, en instans per bildskärm. Valfri tangent eller musrörelse avslutar den.

Du kan starta den på begäran från _System > Screensaver_ (`Super + Esc`), vilket tvingar upp den även om du har stängt av skärmsläckaren vid inaktivitet. Det finns ingen snabbtangent bunden till den som standard.

`omarchy toggle screensaver` är det som stänger av den vid inaktivitet, om du hellre går direkt från arbete till låst. Valfri tangent, klick, rullning eller musrörelse stänger den.

Logotypen den ritar är din att ändra, under _Appearance > Branding > Screensaver_. Ladda upp en png eller svg så konverterar Omarchy den till ASCII. Se [varumärket](41-branding.md).

### Låsskärmen

`Super + Ctrl + L` låser maskinen. Det kör låsskärmen från Omarchy-skalet, släcker skärmen, återställer din tangentbordslayout till den första så att du inte skriver ditt lösenord med fel alfabet, och — om du har den igång — låser 1Password på vägen ut.

Låsskärmen tar ett lösenord, och den tar ett fingeravtryck också när du väl har ställt in ett. Det, och de andra sätten att autentisera, täcks i [hårdvaruautentisering](37-hardware-authentication.md).
