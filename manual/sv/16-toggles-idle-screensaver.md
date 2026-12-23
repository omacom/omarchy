# Växlar, inaktivitet & skärmsläckaren

En stor del av det du ändrar till vardags är egentligen inte en inställning. Det är ett läge du slår på i en timme och sedan slår av igen: nattljus medan du jobbar sent, stör ej medan du presenterar, håll dig vaken medan du tittar på något. Omarchy kallar dem växlar, och de fungerar alla på samma sätt: ett kortkommando, ett menyalternativ och ett kommando, som alla träffar samma brytare.

Det här kapitlet tar också upp vad som händer när du går iväg: skärmsläckaren, låsning vid inaktivitet och låsskärmen.

### Växelmenyn

`Super + Ctrl + O` öppnar _Trigger > Toggle_ direkt, eller så kan du gå dit från Omarchy-menyn (`Super + Space`). Växlar för hur skrivbordet ser ut sitter bredvid den, under _Appearance_.

Från terminalen är samma växlar `omarchy toggle <thing>`. Kör `omarchy toggle` på egen hand för att se hela gruppen.

| Växel | Kortkommando | Kommando |
| ------ | ------ | ------- |
| Nattljus | — | `omarchy toggle nightlight` |
| Tysta aviseringar | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Håll dig vaken (ingen låsning vid inaktivitet) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Kraschinsamling | — | `omarchy toggle crash-capture` |
| Skärmsläckare | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) temasynkronisering | — | `omarchy toggle theme sync` |
| Övre listen | `Super + Shift + Space` | `omarchy toggle bar` |
| Skrivbord i helskärm (ingen list, inga mellanrum) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animationer, oskärpa och skuggor | — | `omarchy toggle animations` |
| Styrplatta | tangenten `Touchpad Toggle` | `omarchy device touchpad` |
| Pekskärm | — | `omarchy device touchscreen` |
| Vila | — | `omarchy toggle suspend` |
| Hybrid GPU | — | `omarchy device gpu hybrid` |

Styrplattan, pekskärmen och Hybrid GPU-växlarna finns under _Trigger > Hardware_ (`Super + Ctrl + H`) snarare än under Toggle, eftersom de bara visas när du faktiskt har den hårdvaran. En styrplatta eller pekskärm som du stänger av förblir avstängd efter en omstart.

_Appearance_ innehåller övre listen (under _Menu Bar_) och animationer, plus några saker som inte är `omarchy toggle`-kommandon men beter sig på samma sätt: batteriprocent i övre listen, standardlayouten för arbetsytor och, under _Windows_, fönstermellanrum (`Super + Shift + Backspace`) och kvadratiskt bildförhållande för 1 fönster (`Super + Ctrl + Backspace`).

När skrivbordet inte har någon GPU att rita med och måste rita med CPU:n i stället, som på Mac-datorer vars GPU ännu inte stöds, i de flesta virtuella maskiner, eller när en grafikdrivrutin inte laddas, stänger Omarchy av animationer, oskärpa och skuggor för den sessionen och meddelar dig det en gång med en avisering. _Appearance > Animations On_ sätter på dem igen, och Omarchy kommer ihåg det även för senare sessioner.

För att kontrollera en växel från ett skript använder du `omarchy toggle enabled`, som svarar med sin slutkod:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

De flesta växlar är en flaggfil under `~/.local/state/omarchy/toggles/`. Flaggorna är uppkallade efter av-läget (`screensaver-off`, `suspend-off`, `bar-off`), så deras närvaro betyder att funktionen är inaktiverad.

### Indikatorer i övre listen

När ett läge är på får du en liten glyf i mitten av övre listen bredvid klockan. Klicka på den för att stänga av läget igen. Se [indikatorer](09-the-top-bar.md#indicators) för vad var och en betyder och hur du håller dem alltid synliga.

### Nattljus

Nattljus värmer skärmen till 4000K, och om du växlar den igen återställs den till 6500K. Slå på den från växelmenyn (`Super + Ctrl + O`) eller med `omarchy toggle nightlight`. Den drivs av ett program som heter hyprsunset, som växeln startar åt dig om det inte redan körs.

Som standard förblir skärmen orörd tills du ber om värme. Om du hellre vill att den växlar efter klockan öppnar du _Setup > Config > Hyprsunset_ och ersätter profilen med en tidsprofil:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Starta sedan hyprsunset vid inloggning genom att lägga till `o.launch_on_start("hyprsunset")` i `~/.config/hypr/autostart.lua`. Paret 4000K/6500K som växeln använder är fast, så _Setup > Config > Hyprsunset_ är också dit du går om du vill ha en annan temperatur.

### Stör ej

`Super + Ctrl + Alt + ,` tystar aviseringar, och indikatorn med den överstrukna klockan sitter i övre listen medan den är på. Ingenting går förlorat: tystade aviseringar hålls tillbaka, och `Super + Shift + Alt + ,` lägger tillbaka de senaste på skärmen. Se [tysta aviseringar](12-notices.md#silencing-notifications) för vad som ändå släpps igenom.

### Inaktivitet

När du slutar använda maskinen startar skärmsläckaren efter två och en halv minut och skärmen låses efter fem. Tiderna är ett `idle`-block på toppnivå i `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Båda talen är sekunder räknade från ögonblicket då du blev inaktiv, inte från varandra. Så med standardvärdena tar låsskärmen över vid fem minuter, oavsett om skärmsläckaren kördes eller inte. Spara filen så plockar skalet upp de nya tiderna direkt.

Om du stänger skärmsläckaren innan låsdeadlinen räknas det som aktivitet och den väntande låsningen avbryts. Du blir inte utelåst för att du tittar till din maskin.

För att helt stoppa låsning vid inaktivitet slår `Super + Ctrl + I` (eller `omarchy toggle idle`) på håll dig vaken, och kaffekoppsindikatorn visas i övre listen. Det är den du ska trycka på före en lång presentation eller ett bygge du vill titta på. Tryck på den igen för att återgå till det normala. `omarchy toggle idle status` skriver ut det aktuella läget som JSON om du behöver det från ett skript.

Det här handlar om låsning och skärmsläckaren, inte om ström. Vila och dvala har sin egen konfiguration i [systemvila](37-system-sleep.md).

### Skärmsläckaren

Omarchys skärmsläckare är ASCII-konst som körs genom slumpmässiga texteffekter, en instans per bildskärm. Vilken tangent som helst, klick, rullning eller musrörelse stänger den.

Du kan starta den på begäran från _System > Screensaver_ (`Super + Esc` öppnar System-menyn), vilket tvingar upp den även om du har stängt av skärmsläckaren vid inaktivitet. Den har inget eget kortkommando som standard.

`omarchy toggle screensaver` är det som stänger av den vid inaktivitet, om du hellre går direkt från arbete till låst.

Logotypen den ritar kan du ändra, under _Appearance > Branding > Screensaver_. Ladda upp en png eller svg så konverterar Omarchy den till ASCII. Se [varumärkesprofil](42-branding.md).

### Låsskärmen

`Super + Ctrl + L` låser maskinen. Det kör låsskärmen från Omarchy-skalet, släcker skärmen, återställer din tangentbordslayout till den första så att du inte skriver ditt lösenord i fel alfabet, och, om du har den igång, låser 1Password på vägen ut.

Låsskärmen tar ett lösenord, och den tar också ett fingeravtryck när du väl har ställt in ett. Det, och de andra sätten att autentisera, tas upp i [hårdvaruautentisering](38-hardware-authentication.md).
