# Kortkommandon

Det här är referensen för varje kortkommando som Omarchy sätter upp. Du behöver inte lära dig den utantill: `Super + K` visar alla de viktigaste kortkommandona på skärmen (`Super + Alt + K` för Tmux-kortkommandona och `Super + Ctrl + K` för Herdr-kortkommandona). Om du precis har börjat bör du läsa [fönster och arbetsytor](08-navigation.md) först.

Super är Windows-tangenten på ett PC-tangentbord och Command på ett Mac-tangentbord.

## Så är kortkommandona upplagda

Varje kortkommando ligger på ett plan, som bestäms av dess modifierare, och varje plan har en uppgift. Det är det som hindrar kortkommandona från att flyta ihop, och det gör att du oftast kan gissa var något finns.

| Plan | Vad som finns där | Exempel |
| --- | --- | --- |
| `Super + key` | Systemet: fönster, arbetsytor, layouter och kärnmenyer | `Super + Space` Omarchy-menyn, `Super + W` stäng fönster, `Super + F` helskärm |
| `Super + Shift + key` | Appar | `Super + Shift + B` webbläsare, `Super + Shift + E` e-post, `Super + Shift + N` redigerare |
| `Super + Ctrl + key` | Paneler och systemmenyer | `Super + Ctrl + A` ljud, `Super + Ctrl + N` nätverk, `Super + Ctrl + C` Fånga-menyn |
| `Super + Ctrl + Alt + key` | Snabbåtgärder och notiser | `Super + Ctrl + Alt + T` visa tiden, `Super + Ctrl + Alt + B` batteri, `Super + Ctrl + Alt + C` skärmbild |

Att lägga till `Alt` till ett kortkommando ger dig en variant av samma sak, aldrig något helt annat:

- `Super + Shift + B` öppnar webbläsaren; `Super + Shift + Alt + B` öppnar ett privat fönster
- `Super + Shift + E` öppnar e-posten; `Super + Shift + Alt + E` börjar en ny
- `Super + F` går till helskärm; `Super + Alt + F` går till full bredd
- `Super + Ctrl + C` öppnar Fånga-menyn; `Super + Ctrl + Alt + C` hoppar över menyn och tar en skärmbild

När du lägger till ett kortkommando:

1. Välj planet utifrån vad det gör, välj sedan tangenten.
2. Flytta inte ett befintligt kortkommando för att göra plats. Hitta en ledig tangent på rätt plan.
3. Använd bara `Alt` för en variant av kortkommandot utan `Alt`.

Några kortkommandon bryter mot dessa regler eftersom de är praktiska. `Shift` med en pil eller `Tab` flyttar eller vänder i stället för att öppna en app, och `Print`, medietangenterna, `Alt + Tab` och `Ctrl + Alt + Del` fungerar som de gör överallt annars. De är undantag, inte mönster att kopiera.

Om ett standardval inte passar dig (säg att du vill ha `Super + Shift + S` för skärmbilder som på Windows) kan du binda om det under _Inställningar > Tangentbord > Kortkommandon_ i Omarchy-menyn.

## Navigera

Se [fönster och arbetsytor](08-navigation.md) för en genomgång av dessa.

### Menyer och hjälp

| Kortkommando | Funktion |
| --- | --- |
| `Super + Space` | Omarchy-menyn (appar och allt annat) |
| `Super + Alt + Space` | Rutnät med appar |
| `Super + D` | Starta eller stoppa samtal med Omavoice (säg "stop" för att avsluta) |
| `Super + Escape` | Systemmenyn (viloläge, omstart osv.) |
| `Super + Ctrl + L` | Lås datorn |
| `Super + K` | Visa alla kortkommandon |
| `Super + Alt + K` | Visa Tmux-kortkommandon |
| `Super + Ctrl + K` | Visa Herdr-kortkommandon |
| `Super + I` | Byt inmatningsspråk (med mer än en layout eller inmatningsmetod) |
| `Super + Shift + I` | Byt tillbaka inmatningsspråk |

### Fönster och fokus

| Kortkommando | Funktion |
| --- | --- |
| `Super + W` or `Super + Q` | Stäng fönster |
| `Ctrl + Alt + Del` | Stäng alla fönster |
| `Super + M` | Minimera fönstret till dockan |
| `Super + T` | Växla fönstret mellan rutindelat och flytande läge |
| `Super + J` | Växla fönstrets position (vågrät/lodrät) |
| `Super + O` | Växla om fönstret ska poppa upp som fäst och flytande |
| `Super + F` | Gå till helskärm |
| `Super + Alt + F` | Gå till full bredd |
| `Super + Ctrl + F` | Gå till helskärm inuti fönstret |
| `Super + Arrow` | Flytta fokus till fönstret i pilens riktning, och vidare till bildskärmen på den sidan vid skärmkanten |
| `Super + Shift + Arrow` | Byt plats på fönstret med ett annat i pilens riktning, inklusive ett på bildskärmen på den sidan |
| `Super + Left Mouse` | Dra runt fönstret |
| `Super + Right Mouse` | Ändra fönstrets storlek |
| `Alt + Tab` | Växla framåt mellan fönstren på den aktiva arbetsytan |
| `Alt + Shift + Tab` | Växla bakåt mellan fönstren på den aktiva arbetsytan |

### Layouter

| Kortkommando | Funktion |
| --- | --- |
| `Super + L` | Växla mellan layouterna dwindle, floating och scrolling |
| `Super + Alt + L` | Växla mellan layouterna i omvänd ordning |

### Arbetsytor

| Kortkommando | Funktion |
| --- | --- |
| `Super + 1…9/0` | Gå till en specifik arbetsyta (0 är 10) på den fokuserade bildskärmen |
| `Super + Tab` | Gå till nästa arbetsyta på den fokuserade bildskärmen |
| `Super + Shift + Tab` | Gå till föregående arbetsyta på den fokuserade bildskärmen |
| `Super + Ctrl + Tab` | Gå till den tidigare arbetsytan på den fokuserade bildskärmen |
| `Super + Shift + 1…9/0` | Flytta fönstret till en arbetsyta på den fokuserade bildskärmen |
| `Super + Shift + Alt + 1…9/0` | Flytta fönstret till en arbetsyta på den fokuserade bildskärmen utan att följa efter |
| `Super + Scroll Wheel` | Rulla genom arbetsytorna på den fokuserade bildskärmen |
| `Super + S` | Växla hel scratchpad |
| `Super + Alt + S` | Flytta fönstret till hel scratchpad |
| `Super + U` | Visa eller dölj agentarbetsytan, där agenter arbetar utan att vara i vägen |
| `Super + the key above Tab` (grave on US layouts) | Växla Quake-konsolen |
| `Super + Shift + the key above Tab` (grave on US layouts) | Flytta fönstret till Quake-konsolen |

På en styrplatta byter svep med tre och fyra fingrar arbetsytor, flyttar fönster och öppnar menyn och Quake-konsolen; se [tangentbord, mus och styrplatta](35-keyboard-mouse-trackpad.md) för gesterna.

### Bildskärmar och zoom

| Kortkommando | Funktion |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Flytta fönstret till bildskärmen i den riktningen |
| `Super + Shift + Alt + Arrows` | Flytta arbetsytan till bildskärmen i den riktningen |
| `Ctrl + Alt + Tab`| Växla fokus framåt mellan bildskärmar |
| `Ctrl + Alt + Shift + Tab`| Växla fokus bakåt mellan bildskärmar |
| `Super + /` | Stega framåt genom alternativen för bildskärmsskalning |
| `Super + Alt + /` | Stega bakåt genom alternativen för bildskärmsskalning |
| `Super + Ctrl + Z` | Zooma in på skärmen (upprepa för mer zoom) |
| `Super + Ctrl + Alt + Z` | Zooma ut helt från skärmen |

### Ändra storlek på fönster

| Kortkommando | Funktion |
| --- | --- |
| `Super + Minus` | Expandera fönstret åt vänster |
| `Super + Equal` | Krymp fönstret åt vänster |
| `Super + Shift + Minus` | Krymp fönstret uppåt |
| `Super + Shift + Equal` | Expandera fönstret nedåt |
| `Super + Alt + Minus/Equal` | Samma storleksändring i mindre steg |
| `Super + Ctrl + Minus/Equal` | Samma storleksändring i större steg |
| `Super + Alt + Home` | Spara fönstrets bredd |
| `Super + Home` | Återställ sparad fönsterbredd |

Storleksändring använder de två tangenterna till höger om 0, oavsett vad ditt tangentbord har tryckt på dem: `-` och `=` på amerikanska tangentbord, `+` och `´` på danska och svenska, `+` och `\` på norska, `ß` och `´` på tyska, `'` och `¡` på spanska och `-` och `^` på japanska (JIS). `Super + K` visar dem så som ditt tangentbord visar dem. På JIS är `Super + ^` lika med `Super + Equal`, medan `Super + Shift + -` (som skriver `=`) är `Super + Shift + Minus`. Skalning av bildskärm och lösenordshanteraren använder `/`; på layouter som bara skriver `/` med Shift, som de flesta europeiska gör, använder de i stället tangenten till vänster om höger Shift (`-` på danska och tyska).

### Fönstergrupper

| Kortkommando | Funktion |
| --- | --- |
| `Super + G` | Växla fönstergruppering |
| `Super + Alt + G` | Flytta ut fönstret ur grupperingen |
| `Super + Alt + Tab` | Växla mellan fönster i grupperingen |
| `Super + Alt + Shift + Tab` | Växla bakåt mellan fönster i grupperingen |
| `Super + Alt + Scroll Wheel` | Växla mellan fönster i grupperingen |
| `Super + Alt + 1/2/3/4/5` | Gå till ett specifikt fönster i grupperingen |
| `Super + Alt + Arrow` | Flytta in fönstret i grupperingen i pilens riktning, inklusive ett på bildskärmen på den sidan |
| `Super + Ctrl + Left/Right` | Flytta mellan fönster inuti en rutindelad grupp |

## Systemkontroller

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Ljudpanel    |
| `Super + Ctrl + B`           | Bluetooth-panel    |
| `Super + Ctrl + N`           | Wi-Fi-/nätverkspanel    |
| `Super + Ctrl + D`           | Bildskärmspanel    |
| `Super + Ctrl + P`           | Strömpanel    |
| `Super + Ctrl + X`           | Agentpanel    |
| `Super + Ctrl + Alt + D`           | Kalenderpanel    |
| `Super + Ctrl + Alt + E`           | Världsklockspanel    |
| `Super + Ctrl + 1-9`           | Växla panel i listen efter position    |
| `Super + Ctrl + S` | Dela-menyn (via LocalSend) |
| `Super + Ctrl + C` | Fånga-menyn (skärmbild, inspelning, färgväljare) |
| `Super + Ctrl + O` | Växlingsmenyn |
| `Super + Ctrl + H` | Hårdvarumenyn |
| `Super + Ctrl + E` | Emojiväljare |
| `Super + Ctrl + .` | Transkoda media |
| `Super + Shift + Ctrl + A` | Starta din standardagent |
| `Power`-tangenten | Systemmenyn |
| `Super + Shift + Copilot`-tangenten | Omarchy-menyn |

## Justeringar

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maximal skärmljusstyrka |
| `Shift + Brightness Down` | Minimal skärmljusstyrka |
| `Alt + Brightness Up/Down` | Exakta ändringar av ljusstyrkan med 1 % |
| `Alt + Volume Up/Down` | Exakta volymändringar med 1 % |
| `Keyboard Brightness Up/Down` | Tangentbordsbelysning ljusare/mörkare |
| `Keyboard Backlight` | Växla mellan nivåerna för tangentbordsbelysning |
| `Ctrl + Brightness Up/Down` | Tangentbordsbelysning ljusare/mörkare, på tangentbord utan egna tangenter |
| `Mic Mute` | Tysta mikrofonen |
| `Shift + Mute` | Byt ljudutgång |
| `Touchpad Toggle` | Slå på eller av styrplattan |
| `Display`-tangenten | Växla arbetsytans layout |
| `Alt + Play` | Nästa spår |
| `Alt + Shift + Play` | Föregående spår |

## Starta appar

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Tmux-terminal |
| `Super + Ctrl + Return` | Herdr (agenthanterare) |
| `Super + Shift + Return` or `Super + Shift + B`  | Webbläsare    |
| `Super + Shift + Alt + B`           | Webbläsare (privat/inkognito)    |
| `Super + Shift + F`           | Filhanterare    |
| `Super + Shift + Alt + F`           | Filhanterare i terminalens cwd    |
| `Super + Shift + M`           | Musik (Spotify)    |
| `Super + Shift + Alt + M`           | Musik (cliamp)    |
| `Super + Shift + /`           | Lösenordshanterare (1password)    |
| `Super + Shift + Q` eller `Calculator`-tangenten  | Kalkylator (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, när det är installerat)    |
| `Super + Shift + T`           | Aktivitet (btop)    |
| `Super + Shift + N`           | Redigerare (Plain, eller ditt valda standardval)  |
| `Super + Shift + C`           | Kalender ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-post ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Ny e-post ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Meddelanden (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Meddelanden (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Meddelanden (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Skrivande (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (nytt inlägg) |
| `Super + Shift + Y`           | YouTube |

Ändra eller lägg till kortkommandon under _Inställningar > Tangentbord > Kortkommandon_.

I Kinautgåvan går kortkommandona för tjänster som inte fungerar i Fastlandskina till sina lokala motsvarigheter: `Super + Shift + A` öppnar DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap och `Super + Shift + X` Weibo. Kortkommandona för Spotify, Signal, HEY, WhatsApp, Google Messages och Google Photos lämnas obundna där.

## Universellt urklipp

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + A`           | Markera allt i appar som stöder `Ctrl + A`    |
| `Super + C`           | Kopiera    |
| `Super + X`           | Klipp ut (inte i terminalen)    |
| `Super + V`           | Klistra in    |
| `Super + Ctrl + V`           | Urklippshanterare    |

De fungerar överallt, även i terminalen. Se [urklipp](11-unified-clipboard-history.md).

## Skärmfångst

| Kortkommando              | Funktion                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Skärmbild                      |
| `Super + Ctrl + Alt + C`            | Skärmbild (samma bild, för tangentbord utan Print Screen-tangent) |
| `Super + Ctrl + C` | Fånga-menyn |
| `Alt + Print Screen`            | Skärminspelning                     |
| `Super + Shift + Ctrl + Alt + C` | Skärminspelning utan ljud, utan menyn (tryck igen för att stoppa) |
| `Super + Print Screen` | Färgväljare |
| `Super + Ctrl + Print Screen` | Textextrahering till urklipp |
| `Super + Alt + [` | Gör webbkamerans överlägg mindre under inspelning |
| `Super + Alt + ]` | Gör webbkamerans överlägg större under inspelning |
| `Alt + Shift + L` | Kopiera aktuell URL från webbapp eller webbläsare |
| `Alt + Shift + D` | Ladda ner videon på den aktuella sidan till `~/Videos` |
| `Alt + Space` | Starta/stoppa diktering (kräver _Inställningar > Standardval > Diktering_) |
| `Right Alt` | Håll in för att diktera (kräver _Inställningar > Standardval > Diktering_) |

Vid skärminspelningar frågar kortkommandot först vilket ljud du vill ha och börjar sedan spela in. Tryck på det igen för att stoppa. Se [skärmbilder och inspelning](14-screenshots-recording.md) för detaljerna.

Alla alternativ för skärmfångst finns också under _Utlösare > Fånga_ i Omarchy-menyn (`Super + Space`).

## Aviseringar

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + ,` | Agera på den senaste aviseringen: öppna den eller tryck på dess enda knapp, välj bland dess alternativ eller avfärda den när den inte har några  |
| `Super + Shift + ,` | Avfärda alla aviseringar |
| `Super + Ctrl + ,` | Styr aviseringar med tangentbordet  |
| `Super + Alt + ,` | Avfärda den senaste aviseringen  |
| `Super + Shift + Alt + ,` | Öppna aviseringshistoriken  |
| `Super + Ctrl + Alt + ,` | Växla om aviseringar ska tystas  |

## Stil

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Välj ett nytt tema (även `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Välj temabakgrund (även `Super + Ctrl + Space`) |
| `Super + Backspace` | Växla transparens på ett fönster |
| `Super + Ctrl + Backspace` | Växla kvadratiskt format för ett enskilt fönster |

Lägg till egna bakgrundsbilder med _Installera > Stil > Bakgrund_ i Omarchy-menyn.

Alla stilalternativ finns också under _Utseende_ i Omarchy-menyn (`Super + Space`).

## Växlingar

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Växla låsning vid inaktivitet |
| `Super + Ctrl + Delete` | Växla den bärbara datorns skärm på/av |
| `Super + Ctrl + Alt + Delete` | Växla spegling av den bärbara datorns skärm |
| `Super + Shift + Space` | Växla den övre listen  |
| `Shift + Play` | Byt till nästa mediakälla |
| `Super + Shift + Backspace` | Växla fönstermellanrum |
| `Super + Ctrl + Alt + F` | Växla helskärmsskrivbord (övre listen + fönstermellanrum) |

## Påminnelser

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Ställ in en påminnelse  |
| `Super + Ctrl + Alt + R` | Se alla påminnelser  |
| `Super + Ctrl + Shift + R` | Rensa alla påminnelser  |

## Notiser

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Visa tiden som en avisering  |
| `Super + Ctrl + Alt + B` | Visa batteriet som en avisering  |
| `Super + Ctrl + Alt + W` | Växla vädret som en avisering  |

## Tmux

De flesta Tmux-kortkommandon börjar med prefixtangenten: tryck på den, släpp den och tryck sedan på nästa tangent. Prefixet är `Ctrl + Space` (`Ctrl + B` fungerar också). Du kan ändra dessa kortkommandon i `~/.config/tmux/tmux.conf`. Se [terminal](25-terminal.md#tmux) för vad Tmux är.

### Rutor

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + v` | Dela rutan bredvid (vertikalt) |
| `Prefix + h` | Dela rutan nedanför (vågrätt) |
| `Prefix + x` | Stäng rutan |
| `Prefix + z` | Växla rutans zoom (helskärm) |
| `Alt + Return` | Dela rutan nedanför (utan prefix) |
| `Alt + Shift + Return` | Dela rutan bredvid (utan prefix) |
| `Alt + Escape` | Stäng rutan (utan prefix) |
| `Ctrl + Alt + Arrows` | Flytta mellan rutor |
| `Ctrl + Alt + Shift + Arrows` | Ändra storlek på rutor |

### Fönster

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nytt fönster |
| `Prefix + k` | Stäng fönster |
| `Prefix + r` | Byt namn på fönster |
| `Alt + 1-9` | Gå till ett specifikt fönster |
| `Alt + Arrow Left/Right` | Flytta mellan fönster |
| `Alt + Shift + Arrow Left/Right` | Flytta fönstret åt vänster/höger |

### Sessioner

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + C` | Ny session |
| `Prefix + K` | Stäng sessionen |
| `Prefix + R` | Byt namn på sessionen |
| `Prefix + N` | Nästa session |
| `Prefix + P` | Föregående session |
| `Alt + Arrow Up/Down` | Flytta mellan sessioner |
| `Prefix + s` | Lista sessioner |
| `Prefix + d` | Koppla från sessionen |

### Kopieringsläge (vi-stil)

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + [` | Gå in i kopieringsläge |
| `v` | Börja markera (i kopieringsläge) |
| `y` | Kopiera markeringen (i kopieringsläge) |

### Allmänt

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + q` | Läs in konfigurationen igen |
| `Prefix + ?` | Visa Tmux-kortkommandon |
| `Prefix + :` | Kommandoprompt |

### Funktioner för Tmux-layout

Dessa funktioner måste köras inuti en Tmux-session. Se [Funktioner för Tmux-layout](25-terminal.md#tmux-layout-functions) för hur var och en ser ut.

| Kommando | Funktion |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Skapa en utvecklarlayout med redigerare, AI och terminal |
| `tdlm <ai> [<second_ai>]` | Skapa en utvecklarlayout per underkatalog |
| `tds` | Skapa en utvecklarfyrkant med redigerare, diff-bevakare, terminal och opencode |
| `tsl <count> <command>` | Skapa en svärmlayout med flera rutor |

## Ghostty-terminalen

Ghostty är en av [terminalerna](25-terminal.md) som du kan installera med _Installera > Terminal_ i Omarchy-menyn.

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Ny delning nedanför |
| `Ctrl + Shift + O` | Ny delning bredvid |
| `Ctrl + Alt + Arrows` | Flytta mellan delningar |
| `Super + Ctrl + Shift + Arrows` | Ändra delningens storlek med 10 rader |
| `Super + Ctrl + Shift + Alt + Arrows` | Ändra delningens storlek med 100 rader |
| `Ctrl + Shift + T` | Ny flik  |
| `Ctrl + Shift + Arrows` | Flytta mellan flikar |
| `Alt + Numbers` | Gå till en specifik flik |
| `Shift + Pg Up/Down` | Rulla i historiken |
| `Ctrl + Left mouse` | Öppna länken i webbläsaren |

## Filhanterare

| Kortkommando              | Funktion                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Gå till sökväg                     |
| `Space`               | Förhandsgranska filen (pilarna navigerar) |
| `Alt + Up`       | Gå upp till den överordnade mappen        |

## Neovim (med lazyvim)

### Navigering

| Kortkommando                   | Funktion                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Visa kommandoalternativ            |
| `Space Space`              | Öppna en fil via fuzzysökning      |
| `Space E`                  | Växla sidofältet                  |
| `Space G G`                | Visa git-kontroller               |
| `Space S G`                | Sök i filinnehåll             |
| `Ctrl + W W`               | Hoppa mellan sidofältet och redigeraren |
| `Ctrl + Left/right arrow`  | Ändra storleken på sidofältet          |
| `Shift + H`                      | Gå till filfliken till vänster             |
| `Shift + L`                      | Gå till filfliken till höger            |
| `Space B D`                | Stäng filfliken                  |

### I sidofältet

| Kortkommando                   | Funktion                        |
| ------------------------ | ------------------------------- |
| `A`                        | Lägg till en ny fil i den överordnade katalogen      |
| `Shift + A`                | Lägg till en ny underkatalog i den överordnade katalogen    |
| `D`                        | Ta bort den markerade filen/katalogen     |
| `M`                        | Flytta den markerade filen/katalogen       |
| `R`                        | Byt namn på den markerade filen/katalogen     |
| `?`                        | Visa hjälp för alla kommandon      |

[Se alla Neovim-kortkommandon som konfigurerats av LazyVim](https://www.lazyvim.org/keymaps).

## Snabba emojier

Du kan använda `Super + Ctrl + E` för att visa en komplett emojiväljare som skriver ditt val direkt i appen du använder, eller så kan du använda dessa snabbåtkomstalternativ. Tryck på `Shift + CapsLock`, släpp och skriv sedan de två tangenter som följer.

| Kortkommando       | EM | Ledtråd       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | leende      |
| `Shift + CapsLock M C` | 😂 | gråt        |
| `Shift + CapsLock M L` | 😍 | kärlek       |
| `Shift + CapsLock M V` | ✌️ | seger    |
| `Shift + CapsLock M H` | ❤️ | hjärta      |
| `Shift + CapsLock M Y` | 👍 | ja        |
| `Shift + CapsLock M N` | 👎 | nej         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | önskan       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | puss       |
| `Shift + CapsLock M E` | 🙄 | himla med ögonen    |
| `Shift + CapsLock M I` | 😉 | blinkning       |
| `Shift + CapsLock M P` | 🙏 | be |
| `Shift + CapsLock M D` | 🤤 | dregla      |
| `Shift + CapsLock M M` | 💰 | pengar      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | skål      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | hälsning |
| `Shift + CapsLock M A` |💪 | arm |
| `Shift + CapsLock M B` |🤯 | sprängd |

## Snabba kompletteringar

| Kortkommando       | Komplettering       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Ditt namn (som du angav vid konfigurationen)  |
| `Shift + CapsLock Space E` | Din e-post (som du angav vid konfigurationen)  |

Du kan lägga till fler egna genom att redigera `~/.XCompose` och sedan köra `omarchy restart xcompose` i terminalen för att ändringarna ska börja gälla.
