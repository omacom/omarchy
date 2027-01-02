# Snabbtangenter

Detta är referensen för varje snabbtangent som Omarchy ställer in. Du behöver inte lära dig den utantill: `Super + K` visar alla de viktigaste snabbtangenterna på skärmen (`Super + Alt + K` för Tmux-tangenterna och `Super + Ctrl + K` för Herdr-tangenterna). Om du precis har börjat, läs [fönster och arbetsytor](08-navigation.md) först.

Super är Windows-tangenten på ett PC-tangentbord och Command på ett Mac-tangentbord.

## Hur snabbtangenterna är upplagda

Varje snabbtangent ligger på ett plan, som bestäms av dess modifierare, och varje plan har en uppgift. Det är det som håller snabbtangenterna från att flyta ihop, och det innebär att du oftast kan gissa var något finns.

| Plan | Vad som finns där | Exempel |
| --- | --- | --- |
| `Super + key` | Systemet: fönster, arbetsytor, layouter och kärnmenyer | `Super + Space` Omarchy-menyn, `Super + W` stäng fönster, `Super + F` helskärm |
| `Super + Shift + key` | Appar | `Super + Shift + B` webbläsare, `Super + Shift + E` e-post, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Paneler och systemmenyer | `Super + Ctrl + A` ljud, `Super + Ctrl + N` nätverk, `Super + Ctrl + C` infångningsmeny |
| `Super + Ctrl + Alt + key` | Snabbåtgärder och aviseringar | `Super + Ctrl + Alt + T` visa tid, `Super + Ctrl + Alt + B` batteri, `Super + Ctrl + Alt + C` skärmbild |

Att lägga till `Alt` i en snabbtangent ger dig en variant av samma sak, aldrig något orelaterat:

- `Super + Shift + B` öppnar webbläsaren; `Super + Shift + Alt + B` öppnar ett privat fönster
- `Super + Shift + E` öppnar e-post; `Super + Shift + Alt + E` börjar ett nytt
- `Super + F` går till helskärm; `Super + Alt + F` går till full bredd
- `Super + Ctrl + C` öppnar infångningsmenyn; `Super + Ctrl + Alt + C` hoppar över menyn och tar en skärmbild

När du lägger till en snabbtangent:

1. Välj planet utifrån vad den gör, välj sedan tangenten.
2. Flytta inte en befintlig snabbtangent för att göra plats. Hitta en ledig tangent på rätt plan.
3. Använd bara `Alt` för en variant av snabbtangenten utan den.

Några snabbtangenter bryter mot de här reglerna eftersom de är praktiska. `Shift` med en pil eller `Tab` flyttar eller vänder i stället för att öppna en app, och `Print`, medietangenterna, `Alt + Tab` och `Ctrl + Alt + Del` fungerar som de gör överallt annars. De är undantag, inte mönster att kopiera.

Om ett standardval inte passar dig (säg att du vill ha `Super + Shift + S` för skärmbilder som på Windows), bind om det under _Setup > Keyboard > Keybindings_ i Omarchy-menyn.

## Navigering

Se [fönster och arbetsytor](08-navigation.md) för en genomgång av de här.

### Menyer och hjälp

| Snabbtangent | Funktion |
| --- | --- |
| `Super + Space` | Omarchy-menyn (appar och allt annat) |
| `Super + Alt + Space` | Apprutnät |
| `Super + D` | Börja eller sluta prata med Omi (säg "stop" för att avsluta) |
| `Super + Escape` | Systemmeny (viloläge, omstart, osv.) |
| `Super + Ctrl + L` | Lås datorn |
| `Super + K` | Visa alla snabbtangenter |
| `Super + Alt + K` | Visa tmux-snabbtangenter |
| `Super + Ctrl + K` | Visa herdr-snabbtangenter |
| `Super + I` | Byt inmatningsspråk (med mer än en layout eller inmatningsmetod) |
| `Super + Shift + I` | Byt tillbaka inmatningsspråk |

### Fönster och fokus

| Snabbtangent | Funktion |
| --- | --- |
| `Super + W` eller `Super + Q` | Stäng fönster |
| `Ctrl + Alt + Del` | Stäng alla fönster |
| `Super + M` | Minimera fönstret till dockan |
| `Super + T` | Växla fönster mellan kaklat/flytande |
| `Super + J` | Växla fönsterposition (horisontell/vertikal) |
| `Super + O` | Växla att fönstret hoppar in i sticky'n'floating |
| `Super + F` | Gå till helskärm |
| `Super + Alt + F` | Gå till full bredd |
| `Super + Ctrl + F` | Gå till helskärm inuti fönster |
| `Super + Arrow` | Flytta fokus till fönstret i pilens riktning, och går över till bildskärmen på den sidan vid skärmens kant |
| `Super + Shift + Arrow` | Byt fönster med ett annat i pilens riktning, inklusive ett på bildskärmen på den sidan |
| `Super + Left Mouse` | Dra runt fönstret |
| `Super + Right Mouse` | Ändra storlek på fönster |
| `Alt + Tab` | Bläddra framåt bland fönster på den aktiva arbetsytan |
| `Alt + Shift + Tab` | Bläddra bakåt bland fönster på den aktiva arbetsytan |

### Layouter

| Snabbtangent | Funktion |
| --- | --- |
| `Super + L` | Bläddra bland layouterna dwindle, floating och scrolling |
| `Super + Alt + L` | Bläddra bland layouterna i omvänd ordning |

### Arbetsytor

| Snabbtangent | Funktion |
| --- | --- |
| `Super + 1…9/0` | Hoppa till en specifik arbetsyta (0 är 10) på den fokuserade bildskärmen |
| `Super + Tab` | Hoppa till nästa arbetsyta på den fokuserade bildskärmen |
| `Super + Shift + Tab` | Hoppa till föregående arbetsyta på den fokuserade bildskärmen |
| `Super + Ctrl + Tab` | Hoppa till den arbetsyta du var på innan på den fokuserade bildskärmen |
| `Super + Shift + 1…9/0` | Flytta fönster till arbetsyta på den fokuserade bildskärmen |
| `Super + Shift + Alt + 1…9/0` | Flytta fönster till arbetsyta på den fokuserade bildskärmen utan att följa med |
| `Super + Scroll Wheel` | Rulla genom arbetsytor på den fokuserade bildskärmen |
| `Super + S` | Slå på/av full scratchpad |
| `Super + Alt + S` | Flytta fönster till full scratchpad |
| `Super + U` | Visa eller dölj agentarbetsytan, där agenter arbetar utan att vara i vägen för dig |
| `Super + the key above Tab` (grav accent på amerikanska layouter) | Slå på/av Quake-konsolen |
| `Super + Shift + the key above Tab` (grav accent på amerikanska layouter) | Flytta fönster till Quake-konsolen |

På en styrplatta växlar svep med tre och fyra fingrar arbetsytor, flyttar fönster och öppnar menyn och Quake-konsolen; se [tangentbord, mus och styrplatta](35-keyboard-mouse-trackpad.md) för gesterna.

### Bildskärmar och zoom

| Snabbtangent | Funktion |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Flytta fönster till bildskärmen i den riktningen |
| `Super + Shift + Alt + Arrows` | Flytta arbetsyta till bildskärmen i den riktningen |
| `Ctrl + Alt + Tab`| Bläddra fokus framåt bland bildskärmar |
| `Ctrl + Alt + Shift + Tab`| Bläddra fokus bakåt bland bildskärmar |
| `Super + /` | Stega framåt genom skalningsalternativ för bildskärm |
| `Super + Alt + /` | Stega bakåt genom skalningsalternativ för bildskärm |
| `Super + Ctrl + Z` | Zooma in på skärmen (upprepa för mer zoom) |
| `Super + Ctrl + Alt + Z` | Zooma helt ut från skärmen |

### Ändra storlek på fönster

| Snabbtangent | Funktion |
| --- | --- |
| `Super + Minus` | Expandera fönster åt vänster |
| `Super + Equal` | Krymp fönster åt vänster |
| `Super + Shift + Minus` | Krymp fönster uppåt |
| `Super + Shift + Equal` | Expandera fönster nedåt |
| `Super + Alt + Minus/Equal` | Samma storleksändring i mindre steg |
| `Super + Ctrl + Minus/Equal` | Samma storleksändring i större steg |
| `Super + Alt + Home` | Spara fönsterbredd |
| `Super + Home` | Återställ sparad fönsterbredd |

Storleksändring använder de två tangenterna till höger om 0, vad ditt tangentbord än har tryckt på dem: `-` och `=` på amerikanska tangentbord, `+` och `´` på danska och svenska, `+` och `\` på norska, `ß` och `´` på tyska, `'` och `¡` på spanska och `-` och `^` på japanska (JIS). `Super + K` listar dem som ditt tangentbord trycker dem. På JIS är `Super + ^` `Super + Equal`, medan `Super + Shift + -` (som skriver `=`) är `Super + Shift + Minus`. Skalning av bildskärm och lösenordshanteraren använder `/`; på layouter som bara skriver `/` med Shift, som de flesta europeiska gör, använder de i stället tangenten till vänster om höger Shift (`-` på danska och tyska).

### Fönstergrupper

| Snabbtangent | Funktion |
| --- | --- |
| `Super + G` | Slå på/av fönstergruppering |
| `Super + Alt + G` | Flytta fönster ut ur gruppering |
| `Super + Alt + Tab` | Bläddra bland fönster i gruppering |
| `Super + Alt + Shift + Tab` | Bläddra bakåt bland fönster i gruppering |
| `Super + Alt + Scroll Wheel` | Bläddra bland fönster i gruppering |
| `Super + Alt + 1/2/3/4/5` | Hoppa till ett specifikt fönster i grupperingen |
| `Super + Alt + Arrow` | Flytta fönster in i gruppering i pilens riktning, inklusive ett på bildskärmen på den sidan |
| `Super + Ctrl + Left/Right` | Flytta mellan fönster inuti en kakelgrupp |

## Systemkontroller

| Snabbtangent | Funktion |
| --- | --- |
| `Super + Ctrl + A` | Ljudpanel |
| `Super + Ctrl + B` | Bluetooth-panel |
| `Super + Ctrl + N` | Wifi-/nätverkspanel |
| `Super + Ctrl + D` | Bildskärmspanel |
| `Super + Ctrl + P` | Strömpanel |
| `Super + Ctrl + X` | Agentpanel |
| `Super + Ctrl + Alt + D` | Kalenderpanel |
| `Super + Ctrl + Alt + E` | Världsklockpanel |
| `Super + Ctrl + 1-9` | Slå på/av panel i listen efter position |
| `Super + Ctrl + S` | Delningsmeny (via LocalSend) |
| `Super + Ctrl + C` | Infångningsmeny (skärmbild, inspelning, färgväljare) |
| `Super + Ctrl + O` | Växlingsmeny |
| `Super + Ctrl + H` | Hårdvarumeny |
| `Super + Ctrl + E` | Emojiväljare |
| `Super + Ctrl + .` | Omkoda media |
| `Super + Shift + Ctrl + A` | Starta din standardagent |
| `Power`-tangenten | Systemmeny |
| `Copilot`-tangenten | Börja eller sluta prata med Omi |

## Justeringar

| Snabbtangent | Funktion |
| --- | --- |
| `Shift + Brightness Up` | Maximal skärmljusstyrka |
| `Shift + Brightness Down` | Minimal skärmljusstyrka |
| `Alt + Brightness Up/Down` | Exakta ändringar av ljusstyrkan med 1% |
| `Alt + Volume Up/Down` | Exakta volymändringar med 1% |
| `Keyboard Brightness Up/Down` | Tangentbordets bakgrundsbelysning starkare/svagare |
| `Keyboard Backlight` | Bläddra bland nivåerna för tangentbordets bakgrundsbelysning |
| `Ctrl + Brightness Up/Down` | Tangentbordets bakgrundsbelysning starkare/svagare, på tangentbord utan egna tangenter för det |
| `Mic Mute` | Tysta mikrofonen |
| `Shift + Mute` | Byt ljudutgång |
| `Touchpad Toggle` | Slå på eller av styrplattan |
| `Display`-tangenten | Bläddra bland arbetsytans layout |
| `Alt + Play` | Nästa spår |
| `Alt + Shift + Play` | Föregående spår |

## Starta appar

| Snabbtangent | Funktion |
| --- | --- |
| `Super + Return` | Terminal |
| `Super + Alt + Return` | Tmux-terminal |
| `Super + Ctrl + Return` | Herdr (agenthanterare) |
| `Super + Shift + Return` eller `Super + Shift + B` | Webbläsare |
| `Super + Shift + Alt + B` | Webbläsare (privat/inkognito) |
| `Super + Shift + F` | Filhanterare |
| `Super + Shift + Alt + F` | Filhanterare i terminalens cwd |
| `Super + Shift + M` | Musik (Spotify) |
| `Super + Shift + Alt + M` | Musik (cliamp) |
| `Super + Shift + /` | Lösenordshanterare (1password) |
| `Super + Shift + Q` eller `Calculator`-tangenten | Kalkylator (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, när den är installerad) |
| `Super + Shift + T` | Aktivitet (btop) |
| `Super + Shift + N` | Textredigerare (Plain, eller den du har valt som standard) |
| `Super + Shift + C` | Kalender ([HEY](https://hey.com/)) |
| `Super + Shift + E` | E-post ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | Ny e-post ([HEY](https://hey.com/)) |
| `Super + Shift + A` | AI (ChatGPT) |
| `Super + Shift + Alt + A` | AI (Grok) |
| `Super + Shift + G` | Meddelandeapp (Signal) |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | Meddelandeapp (WhatsApp) |
| `Super + Shift + Ctrl + G` | Meddelandeapp (Google) |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | Skrivapp (Omawrite) |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X (nytt inlägg) |
| `Super + Shift + Y` | YouTube |

Ändra eller lägg till snabbtangenter under _Setup > Keyboard > Keybindings_.

I Kinautgåvan går snabbtangenterna för tjänster som inte fungerar i Fastlandskina till deras lokala ersättare: `Super + Shift + A` öppnar DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap och `Super + Shift + X` Weibo. Snabbtangenterna för Spotify, Signal, HEY, WhatsApp, Google Messages och Google Photos lämnas obundna där.

## Universellt urklipp

| Snabbtangent | Funktion |
| --- | --- |
| `Super + A` | Markera allt i appar som stödjer `Ctrl + A` |
| `Super + C` | Kopiera |
| `Super + X` | Klipp ut (inte i terminalen) |
| `Super + V` | Klistra in |
| `Super + Ctrl + V` | Urklippshanterare |

De här fungerar överallt, även i terminalen. Se [urklipp](11-unified-clipboard-history.md).

## Infångning

| Snabbtangent | Funktion |
| --- | --- |
| `Print Screen` | Skärmbild |
| `Super + Ctrl + Alt + C` | Skärmbild (samma bild, för tangentbord utan Print Screen-tangent) |
| `Super + Ctrl + C` | Infångningsmeny |
| `Alt + Print Screen` | Skärminspelning |
| `Super + Shift + Ctrl + Alt + C` | Skärminspelning utan ljud, hoppar över menyn (tryck igen för att stoppa) |
| `Super + Print Screen` | Färgväljare |
| `Super + Ctrl + Print Screen` | Textextraktion till urklipp |
| `Super + Alt + [` | Gör webbkameraöverlägget mindre under inspelning |
| `Super + Alt + ]` | Gör webbkameraöverlägget större under inspelning |
| `Alt + Shift + L` | Kopiera aktuell URL från webbapp eller webbläsare |
| `Alt + Shift + D` | Ladda ner videon på den aktuella sidan till `~/Videos` |
| `Alt + Space` | Starta/stoppa diktering (kräver _Setup > Dictation > Engine_) |
| `Right Alt` | Håll in för att diktera (kräver _Setup > Dictation > Engine_) |

Vid skärminspelningar frågar snabbtangenten först vilket ljud du vill ha, och börjar sedan spela in. Tryck på den igen för att stoppa. Se [skärmbilder och inspelning](14-screenshots-recording.md) för detaljerna.

Alla infångningsalternativ finns också under _Trigger > Capture_ i Omarchy-menyn (`Super + Space`).

## Aviseringar

| Snabbtangent | Funktion |
| --- | --- |
| `Super + ,` | Agera på den senaste aviseringen: öppna den eller tryck på dess enda knapp, välj bland dess alternativ, eller avfärda den när den inte har några |
| `Super + Shift + ,` | Avfärda alla aviseringar |
| `Super + Ctrl + ,` | Styr aviseringar med tangentbordet |
| `Super + Alt + ,` | Avfärda den senaste aviseringen |
| `Super + Shift + Alt + ,` | Öppna aviseringshistorik |
| `Super + Ctrl + Alt + ,` | Slå på/av tyst läge för aviseringar |

## Stil

| Snabbtangent | Funktion |
| --- | --- |
| `Super + Ctrl + T` | Välj ett nytt tema (även `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Välj temabakgrund (även `Super + Ctrl + Space`) |
| `Super + Backspace` | Slå på/av transparens på ett fönster |
| `Super + Ctrl + Backspace` | Slå på/av kvadratiskt format för ett enskilt fönster |

Lägg till dina egna bakgrundsbilder med _Appearance > Background > Install_ i Omarchy-menyn.

Alla stilalternativ finns också under _Appearance_ i Omarchy-menyn (`Super + Space`).

## Växlar

| Snabbtangent | Funktion |
| --- | --- |
| `Super + Ctrl + I` | Slå på/av låsning vid inaktivitet |
| `Super + Ctrl + Delete` | Slå på/av den bärbara datorns skärm |
| `Super + Ctrl + Alt + Delete` | Slå på/av spegling av den bärbara datorns skärm |
| `Super + Shift + Space` | Slå på/av den övre listen |
| `Shift + Play` | Byt till nästa mediekälla |
| `Super + Shift + Backspace` | Slå på/av mellanrum mellan fönster |
| `Super + Ctrl + Alt + F` | Slå på/av helskärmsskrivbord (övre listen + mellanrum mellan fönster) |

## Påminnelser

| Snabbtangent | Funktion |
| --- | --- |
| `Super + Ctrl + R` | Ställ in en påminnelse |
| `Super + Ctrl + Alt + R` | Se alla påminnelser |
| `Super + Ctrl + Shift + R` | Rensa alla påminnelser |

## Notiser

| Snabbtangent | Funktion |
| --- | --- |
| `Super + Ctrl + Alt + T` | Visa tiden som avisering |
| `Super + Ctrl + Alt + B` | Visa batteriet som avisering |
| `Super + Ctrl + Alt + W` | Växla väder som avisering |

## Tmux

De flesta Tmux-snabbtangenter börjar med prefixtangenten: tryck på den, släpp den, tryck sedan på nästa tangent. Prefixet är `Ctrl + Space` (`Ctrl + B` fungerar också). Du kan ändra de här snabbtangenterna i `~/.config/tmux/tmux.conf`. Se [terminalen](25-terminal.md#tmux) för vad Tmux är.

### Rutor

| Snabbtangent | Funktion |
| --- | --- |
| `Prefix + v` | Dela rutan bredvid (vertikalt) |
| `Prefix + h` | Dela rutan nedanför (horisontellt) |
| `Prefix + x` | Stäng rutan |
| `Prefix + z` | Växla rutans zoom (helskärm) |
| `Alt + Return` | Dela rutan nedanför (utan prefix) |
| `Alt + Shift + Return` | Dela rutan bredvid (utan prefix) |
| `Alt + Escape` | Stäng rutan (utan prefix) |
| `Ctrl + Alt + Arrows` | Flytta mellan rutor |
| `Ctrl + Alt + Shift + Arrows` | Ändra storlek på rutor |

### Fönster

| Snabbtangent | Funktion |
| --- | --- |
| `Prefix + c` | Nytt fönster |
| `Prefix + k` | Stäng fönster |
| `Prefix + r` | Byt namn på fönster |
| `Alt + 1-9` | Gå till ett specifikt fönster |
| `Alt + Arrow Left/Right` | Flytta mellan fönster |
| `Alt + Shift + Arrow Left/Right` | Flytta fönster åt vänster/höger |

### Sessioner

| Snabbtangent | Funktion |
| --- | --- |
| `Prefix + C` | Ny session |
| `Prefix + K` | Stäng session |
| `Prefix + R` | Byt namn på session |
| `Prefix + N` | Nästa session |
| `Prefix + P` | Föregående session |
| `Alt + Arrow Up/Down` | Flytta mellan sessioner |
| `Prefix + s` | Lista sessioner |
| `Prefix + d` | Koppla från sessionen |

### Kopieringsläge (vi-stil)

| Snabbtangent | Funktion |
| --- | --- |
| `Prefix + [` | Gå in i kopieringsläge |
| `v` | Börja markera (i kopieringsläge) |
| `y` | Kopiera markering (i kopieringsläge) |

### Allmänt

| Snabbtangent | Funktion |
| --- | --- |
| `Prefix + q` | Ladda om konfigurationen |
| `Prefix + ?` | Visa Tmux-snabbtangenter |
| `Prefix + :` | Kommandoprompt |

### Tmux-layoutfunktioner

De här funktionerna måste köras inuti en Tmux-session. Se [Tmux-layoutfunktioner](25-terminal.md#tmux-layout-functions) för hur var och en ser ut.

| Kommando | Funktion |
| --- | --- |
| `tdl <ai> [<second_ai>]` | Skapa en utvecklarlayout med textredigerare, AI och terminal |
| `tdlm <ai> [<second_ai>]` | Skapa en utvecklarlayout per underkatalog |
| `tds` | Skapa en utvecklarruta med textredigerare, diff-bevakare, terminal och opencode |
| `tsl <count> <command>` | Skapa en svärmlayout med flera rutor |

## Ghostty-terminalen

Ghostty är en av [terminalerna](25-terminal.md) som du kan installera med _Install > Terminal_ i Omarchy-menyn.

| Snabbtangent | Funktion |
| --- | --- |
| `Ctrl + Shift + E` | Ny delning nedanför |
| `Ctrl + Shift + O` | Ny delning bredvid |
| `Ctrl + Alt + Arrows` | Flytta mellan delningar |
| `Super + Ctrl + Shift + Arrows` | Ändra storlek på delning med 10 rader |
| `Super + Ctrl + Shift + Alt + Arrows` | Ändra storlek på delning med 100 rader |
| `Ctrl + Shift + T` | Ny flik |
| `Ctrl + Shift + Arrows` | Flytta mellan flikar |
| `Alt + Numbers` | Gå till en specifik flik |
| `Shift + Pg Up/Down` | Rulla i historiken |
| `Ctrl + Left mouse` | Öppna länk i webbläsaren |

## Filhanterare

| Snabbtangent | Funktion |
| --- | --- |
| `Ctrl + L` | Gå till sökväg |
| `Space` | Förhandsgranska fil (pilarna navigerar) |
| `Alt + Up` | Gå upp till överordnad mapp |

## Neovim (med lazyvim)

### Navigering

| Snabbtangent | Funktion |
| --- | --- |
| `Space` | Visa kommandoalternativ |
| `Space Space` | Öppna fil via fuzzysökning |
| `Space E` | Slå på/av sidofältet |
| `Space G G` | Visa git-kontroller |
| `Space S G` | Sök i filinnehåll |
| `Ctrl + W W` | Hoppa mellan sidofältet och textredigeraren |
| `Ctrl + Left/right arrow` | Ändra storlek på sidofältet |
| `Shift + H` | Gå till filfliken till vänster |
| `Shift + L` | Gå till filfliken till höger |
| `Space B D` | Stäng filflik |

### När du är i sidofältet

| Snabbtangent | Funktion |
| --- | --- |
| `A` | Lägg till ny fil i överordnad katalog |
| `Shift + A` | Lägg till ny underkatalog i överordnad katalog |
| `D` | Ta bort markerad fil/katalog |
| `M` | Flytta markerad fil/katalog |
| `R` | Byt namn på markerad fil/katalog |
| `?` | Visa hjälp för alla kommandon |

[Se alla Neovim-snabbtangenter som LazyVim har konfigurerat](https://www.lazyvim.org/keymaps).

## Snabba emojis

Du kan använda `Super + Ctrl + E` för att visa en komplett emojiväljare som skriver ditt val direkt in i appen du är i, eller så kan du använda de här snabbåtkomstalternativen. Tryck på `Shift + CapsLock`, släpp, skriv sedan de två tangenter som följer.

| Snabbtangent | EM | Ledtråd |
| --- | --- | --- |
| `Shift + CapsLock M S` | 😄 | leende |
| `Shift + CapsLock M C` | 😂 | gråt |
| `Shift + CapsLock M L` | 😍 | kärlek |
| `Shift + CapsLock M V` | ✌️ | seger |
| `Shift + CapsLock M H` | ❤️ | hjärta |
| `Shift + CapsLock M Y` | 👍 | ja |
| `Shift + CapsLock M N` | 👎 | nej |
| `Shift + CapsLock M F` | 🖕 | fan |
| `Shift + CapsLock M W` | 🤞 | önskan |
| `Shift + CapsLock M R` | 🤘 | rock |
| `Shift + CapsLock M K` | 😘 | puss |
| `Shift + CapsLock M E` | 🙄 | ögonrullning |
| `Shift + CapsLock M I` | 😉 | blinkning |
| `Shift + CapsLock M P` | 🙏 | be |
| `Shift + CapsLock M D` | 🤤 | dregla |
| `Shift + CapsLock M M` | 💰 | pengar |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | skål |
| `Shift + CapsLock M O` | 👌 | ok |
| `Shift + CapsLock M G` | 👋 | hälsning |
| `Shift + CapsLock M A` | 💪 | arm |
| `Shift + CapsLock M B` | 🤯 | sprängd |

## Snabba kompletteringar

| Snabbtangent | Komplettering |
| --- | --- |
| `Shift + CapsLock Space Space` | — (långt tankstreck) |
| `Shift + CapsLock Space N` | Ditt namn (som du angav under installationen) |
| `Shift + CapsLock Space E` | Din e-post (som du angav under installationen) |

Du kan lägga till fler egna genom att redigera `~/.XCompose` och sedan köra `omarchy restart xcompose` i terminalen för att ändringarna ska plockas upp.
