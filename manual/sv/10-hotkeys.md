# Kortkommandon

Det här är referensen för alla kortkommandon som Omarchy ställer in. Du behöver inte lära dig den utantill: `Super + K` visar alla de viktigaste kortkommandona på skärmen (`Super + Alt + K` för Tmux-kommandona och `Super + Ctrl + K` för Herdr-kommandona). Om du precis har börjat, läs [fönster och arbetsytor](08-navigation.md) först.

Super är Windows-tangenten på ett PC-tangentbord och Command på ett Mac-tangentbord.

## Så är kortkommandona upplagda

Varje kortkommando ligger på ett plan, som bestäms av dess modifierare, och varje plan har en uppgift. Det är det som hindrar kortkommandona från att flyta ihop, och det betyder att du oftast kan gissa var något finns.

| Plan | Vad som finns där | Exempel |
| --- | --- | --- |
| `Super + key` | Systemet: fönster, arbetsytor, layouter och kärnmenyer | `Super + Space` Omarchy-menyn, `Super + W` stäng fönster, `Super + F` helskärm |
| `Super + Shift + key` | Appar | `Super + Shift + B` webbläsare, `Super + Shift + E` e-post, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Paneler och systemmenyer | `Super + Ctrl + A` ljud, `Super + Ctrl + N` nätverk, `Super + Ctrl + C` fångstmeny |
| `Super + Ctrl + Alt + key` | Snabbåtgärder och aviseringar | `Super + Ctrl + Alt + T` visa tid, `Super + Ctrl + Alt + B` batteri, `Super + Ctrl + Alt + C` skärmdump |

Att lägga till `Alt` till ett kortkommando ger dig en variant av samma sak, aldrig något orelaterat:

- `Super + Shift + B` öppnar webbläsaren; `Super + Shift + Alt + B` öppnar ett privat fönster
- `Super + Shift + E` öppnar e-posten; `Super + Shift + Alt + E` börjar ett nytt meddelande
- `Super + F` går till helskärm; `Super + Alt + F` går till full bredd
- `Super + Ctrl + C` öppnar fångstmenyn; `Super + Ctrl + Alt + C` hoppar över menyn och tar en skärmdump

När du lägger till ett kortkommando:

1. Välj planet utifrån vad det gör, välj sedan tangenten.
2. Flytta inte ett befintligt kortkommando för att göra plats. Hitta en ledig tangent på rätt plan.
3. Använd bara `Alt` för en variant av kortkommandot utan det.

Några kortkommandon bryter mot de här reglerna för att de är bekväma. `Shift` med en pil eller `Tab` flyttar eller vänder i stället för att öppna en app, och `Print`, medietangenterna, `Alt + Tab` och `Ctrl + Alt + Del` fungerar som de gör överallt annars. De är undantag, inte mönster att kopiera.

Om en standardinställning inte passar dig (säg att du vill ha `Super + Shift + S` för skärmdumpar som på Windows) kan du binda om den under _Setup > Keyboard > Keybindings_ i Omarchy-menyn.

## Navigering

Se [fönster och arbetsytor](08-navigation.md) för en genomgång av de här.

### Menyer och hjälp

| Kortkommando | Funktion |
| --- | --- |
| `Super + Space` | Omarchy-menyn (appar och allt annat) |
| `Super + Alt + Space` | Rutnät för appar |
| `Super + D` | Börja eller sluta prata med Omi (säg "stop" för att avsluta) |
| `Super + Escape` | Systemmeny (viloläge, omstart, osv.) |
| `Super + Ctrl + L` | Lås datorn |
| `Super + K` | Visa alla kortkommandon |
| `Super + Alt + K` | Visa tmux-kortkommandon |
| `Super + Ctrl + K` | Visa herdr-kortkommandon |
| `Super + I` | Växla inmatningsspråk (med mer än en layout eller inmatningsmetod) |
| `Super + Shift + I` | Växla tillbaka inmatningsspråk |

### Fönster och fokus

| Kortkommando | Funktion |
| --- | --- |
| `Super + W` or `Super + Q` | Stäng fönster |
| `Ctrl + Alt + Del` | Stäng alla fönster |
| `Super + M` | Minimera fönstret till dockan |
| `Super + T` | Växla fönstret mellan kaklat/flytande |
| `Super + J` | Växla fönstrets position (vågrät/lodrät) |
| `Super + O` | Växla fönster till sticky'n'floating |
| `Super + F` | Gå till helskärm |
| `Super + Alt + F` | Gå till full bredd |
| `Super + Ctrl + F` | Gå till helskärm inuti fönstret |
| `Super + Arrow` | Flytta fokus till fönstret i pilens riktning, och vidare till skärmen på den sidan vid skärmkanten |
| `Super + Shift + Arrow` | Byt plats på fönstret med ett annat i pilens riktning, inklusive ett på skärmen på den sidan |
| `Super + Left Mouse` | Dra runt fönstret |
| `Super + Right Mouse` | Ändra storlek på fönstret |
| `Alt + Tab` | Bläddra framåt genom fönstren på den aktiva arbetsytan |
| `Alt + Shift + Tab` | Bläddra bakåt genom fönstren på den aktiva arbetsytan |

### Layouter

| Kortkommando | Funktion |
| --- | --- |
| `Super + L` | Bläddra genom layouterna dwindle, floating och scrolling |
| `Super + Alt + L` | Bläddra genom layouterna i omvänd ordning |

### Arbetsytor

| Kortkommando | Funktion |
| --- | --- |
| `Super + 1…9/0` | Hoppa till en viss arbetsyta (0 är 10) på den fokuserade skärmen |
| `Super + Tab` | Hoppa till nästa arbetsyta på den fokuserade skärmen |
| `Super + Shift + Tab` | Hoppa till föregående arbetsyta på den fokuserade skärmen |
| `Super + Ctrl + Tab` | Hoppa till den tidigare arbetsytan på den fokuserade skärmen |
| `Super + Shift + 1…9/0` | Flytta fönstret till en arbetsyta på den fokuserade skärmen |
| `Super + Shift + Alt + 1…9/0` | Flytta fönstret till en arbetsyta på den fokuserade skärmen utan att följa med |
| `Super + Scroll Wheel` | Rulla genom arbetsytor på den fokuserade skärmen |
| `Super + S` | Växla full scratchpad |
| `Super + Alt + S` | Flytta fönstret till full scratchpad |
| `Super + U` | Visa eller dölj agentarbetsytan, där agenter arbetar utan att vara i vägen |
| `Super + the key above Tab` (grave on US layouts) | Växla Quake-konsolen |
| `Super + Shift + the key above Tab` (grave on US layouts) | Flytta fönstret till Quake-konsolen |

På en styrplatta byter svep med tre och fyra fingrar arbetsytor, flyttar fönster och öppnar menyn och Quake-konsolen; se [tangentbord, mus och styrplatta](35-keyboard-mouse-trackpad.md) för gesterna.

### Skärmar och zoom

| Kortkommando | Funktion |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Flytta fönstret till skärmen i den riktningen |
| `Super + Shift + Alt + Arrows` | Flytta arbetsytan till skärmen i den riktningen |
| `Ctrl + Alt + Tab`| Bläddra fokus framåt genom skärmar |
| `Ctrl + Alt + Shift + Tab`| Bläddra fokus bakåt genom skärmar |
| `Super + /` | Stega framåt genom alternativen för skärmskalning |
| `Super + Alt + /` | Stega bakåt genom alternativen för skärmskalning |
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

Storleksändring använder de två tangenterna till höger om 0, oavsett vad ditt tangentbord har tryckt på dem: `-` och `=` på amerikanska tangentbord, `+` och `´` på danska och svenska, `+` och `\` på norska, `ß` och `´` på tyska, `'` och `¡` på spanska och `-` och `^` på japanska (JIS). `Super + K` listar dem så som ditt tangentbord trycker dem. På JIS är `Super + ^` lika med `Super + Equal`, medan `Super + Shift + -` (som skriver `=`) är `Super + Shift + Minus`. Skärmskalning och lösenordshanteraren använder `/`; på layouter som bara skriver `/` med Shift, som de flesta europeiska gör, använder de i stället tangenten till vänster om höger Shift (`-` på danska och tyska).

### Fönstergrupper

| Kortkommando | Funktion |
| --- | --- |
| `Super + G` | Växla fönstergruppering |
| `Super + Alt + G` | Flytta fönstret ur grupperingen |
| `Super + Alt + Tab` | Bläddra mellan fönster i grupperingen |
| `Super + Alt + Shift + Tab` | Bläddra bakåt mellan fönster i grupperingen |
| `Super + Alt + Scroll Wheel` | Bläddra mellan fönster i grupperingen |
| `Super + Alt + 1/2/3/4/5` | Hoppa till ett visst fönster i grupperingen |
| `Super + Alt + Arrow` | Flytta fönstret in i grupperingen i pilens riktning, inklusive ett på skärmen på den sidan |
| `Super + Ctrl + Left/Right` | Flytta mellan fönster inuti en kaklad grupp |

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
| `Super + Ctrl + Alt + E`           | Världsklockpanel    |
| `Super + Ctrl + 1-9`           | Växla panel i listen efter position    |
| `Super + Ctrl + S` | Delningsmeny (via LocalSend) |
| `Super + Ctrl + C` | Fångstmeny (skärmdump, inspelning, färgväljare) |
| `Super + Ctrl + O` | Växlingsmeny |
| `Super + Ctrl + H` | Hårdvarumeny |
| `Super + Ctrl + E` | Emojiväljare |
| `Super + Ctrl + .` | Transkoda media |
| `Super + Shift + Ctrl + A` | Starta din standardagent |
| `Power` key | Systemmeny |
| `Super + Shift + Copilot` key | Omarchy-menyn |

## Justeringar

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maximal skärmljusstyrka |
| `Shift + Brightness Down` | Minimal skärmljusstyrka |
| `Alt + Brightness Up/Down` | Exakta ändringar av ljusstyrkan på 1 % |
| `Alt + Volume Up/Down` | Exakta volymändringar på 1 % |
| `Keyboard Brightness Up/Down` | Tangentbordsbelysning ljusare/mörkare |
| `Keyboard Backlight` | Bläddra genom nivåerna för tangentbordsbelysningen |
| `Ctrl + Brightness Up/Down` | Tangentbordsbelysning ljusare/mörkare, på tangentbord utan egna tangenter |
| `Mic Mute` | Stäng av mikrofonen |
| `Shift + Mute` | Byt ljudutgång |
| `Touchpad Toggle` | Slå på eller av styrplattan |
| `Display` key | Bläddra genom arbetsytans layout |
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
| `Super + Shift + Q` or `Calculator` key  | Kalkylator (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, när den är installerad)    |
| `Super + Shift + T`           | Aktivitet (btop)    |
| `Super + Shift + N`           | Editor (Plain, eller den du har valt som standard)  |
| `Super + Shift + C`           | Kalender ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-post ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Nytt e-postmeddelande ([HEY](https://hey.com/))  |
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

Ändra eller lägg till kortkommandon under _Setup > Keyboard > Keybindings_.

I Kinautgåvan går kortkommandona för tjänster som inte fungerar i fastlands-Kina till deras lokala motsvarigheter: `Super + Shift + A` öppnar DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap och `Super + Shift + X` Weibo. Kortkommandona för Spotify, Signal, HEY, WhatsApp, Google Messages och Google Photos lämnas obundna där.

## Universellt urklipp

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + A`           | Markera allt i appar som stöder `Ctrl + A`    |
| `Super + C`           | Kopiera    |
| `Super + X`           | Klipp ut (inte i terminalen)    |
| `Super + V`           | Klistra in    |
| `Super + Ctrl + V`           | Urklippshanterare    |

De här fungerar överallt, även i terminalen. Se [urklipp](11-unified-clipboard-history.md).

## Fångst

| Kortkommando              | Funktion                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Skärmdump                      |
| `Super + Ctrl + Alt + C`            | Skärmdump (samma bild, för tangentbord utan Print Screen-tangent) |
| `Super + Ctrl + C` | Fångstmeny |
| `Alt + Print Screen`            | Skärminspelning                     |
| `Super + Shift + Ctrl + Alt + C` | Skärminspelning utan ljud, hoppar över menyn (tryck igen för att stoppa) |
| `Super + Print Screen` | Färgväljare |
| `Super + Ctrl + Print Screen` | Textextrahering till urklipp |
| `Super + Alt + [` | Gör webbkameraöverlägget mindre medan du spelar in |
| `Super + Alt + ]` | Gör webbkameraöverlägget större medan du spelar in |
| `Alt + Shift + L` | Kopiera aktuell URL från webbapp eller webbläsare |
| `Alt + Shift + D` | Ladda ner videon på den aktuella sidan till `~/Videos` |
| `Alt + Space` | Starta/stoppa diktering (kräver _Setup > Dictation > Engine_) |
| `Right Alt` | Håll in för att diktera (kräver _Setup > Dictation > Engine_) |

Vid skärminspelningar frågar kortkommandot först vilket ljud du vill ha, sedan börjar inspelningen. Tryck på det igen för att stoppa. Se [skärmdumpar och inspelning](14-screenshots-recording.md) för detaljerna.

Alla fångstalternativ finns också under _Trigger > Capture_ i Omarchy-menyn (`Super + Space`).

## Aviseringar

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + ,` | Agera på den senaste aviseringen: öppna den eller tryck på dess enda knapp, välj bland dess alternativ, eller avfärda den när den inte har några  |
| `Super + Shift + ,` | Avfärda alla aviseringar |
| `Super + Ctrl + ,` | Styr aviseringar med tangentbordet  |
| `Super + Alt + ,` | Avfärda den senaste aviseringen  |
| `Super + Shift + Alt + ,` | Öppna aviseringshistoriken  |
| `Super + Ctrl + Alt + ,` | Växla tystande av aviseringar  |

## Stil

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Välj ett nytt tema (även `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Välj temabakgrund (även `Super + Ctrl + Space`) |
| `Super + Backspace` | Växla transparens på ett fönster |
| `Super + Ctrl + Backspace` | Växla kvadratiskt format för ett enskilt fönster |

Lägg till dina egna bakgrundsbilder med _Appearance > Background > Install_ i Omarchy-menyn.

Alla stilalternativ finns också under _Appearance_ i Omarchy-menyn (`Super + Space`).

## Växlingar

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Växla låsning vid inaktivitet |
| `Super + Ctrl + Delete` | Slå på/av den bärbara datorns skärm |
| `Super + Ctrl + Alt + Delete` | Växla spegling av den bärbara datorns skärm |
| `Super + Shift + Space` | Växla den övre listen  |
| `Shift + Play` | Byt till nästa mediekälla |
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
| `Super + Ctrl + Alt + T` | Visa tiden som avisering  |
| `Super + Ctrl + Alt + B` | Visa batteriet som avisering  |
| `Super + Ctrl + Alt + W` | Växla vädret som avisering  |

## Tmux

De flesta Tmux-kortkommandon börjar med prefixtangenten: tryck på den, släpp den och tryck sedan på nästa tangent. Prefixet är `Ctrl + Space` (`Ctrl + B` fungerar också). Du kan ändra de här kortkommandona i `~/.config/tmux/tmux.conf`. Se [terminal](25-terminal.md#tmux) för vad Tmux är.

### Rutor

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + v` | Dela rutan bredvid (lodrätt) |
| `Prefix + h` | Dela rutan nedanför (vågrätt) |
| `Prefix + x` | Döda rutan |
| `Prefix + z` | Växla rutans zoom (helskärm) |
| `Alt + Return` | Dela rutan nedanför (inget prefix) |
| `Alt + Shift + Return` | Dela rutan bredvid (inget prefix) |
| `Alt + Escape` | Döda rutan (inget prefix) |
| `Ctrl + Alt + Arrows` | Flytta mellan rutor |
| `Ctrl + Alt + Shift + Arrows` | Ändra storlek på rutor |

### Fönster

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nytt fönster |
| `Prefix + k` | Döda fönstret |
| `Prefix + r` | Byt namn på fönstret |
| `Alt + 1-9` | Gå till ett visst fönster |
| `Alt + Arrow Left/Right` | Flytta mellan fönster |
| `Alt + Shift + Arrow Left/Right` | Flytta fönstret åt vänster/höger |

### Sessioner

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + C` | Ny session |
| `Prefix + K` | Döda sessionen |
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
| `Prefix + q` | Ladda om konfigurationen |
| `Prefix + ?` | Visa Tmux-kortkommandon |
| `Prefix + :` | Kommandoprompt |

### Tmux-layoutfunktioner

De här funktionerna måste köras inuti en Tmux-session. Se [Tmux-layoutfunktioner](25-terminal.md#tmux-layout-functions) för hur var och en ser ut.

| Kommando | Funktion |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Skapa en utvecklarlayout med editor, AI och terminal |
| `tdlm <ai> [<second_ai>]` | Skapa en utvecklarlayout per underkatalog |
| `tds` | Skapa en utvecklarkvadrat med editor, diff-bevakare, terminal och opencode |
| `tsl <count> <command>` | Skapa en svärmlayout med flera rutor |

## Ghostty Terminal

Ghostty är en av [terminalerna](25-terminal.md) som du kan installera med _Install > Terminal_ i Omarchy-menyn.

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Ny delning nedanför |
| `Ctrl + Shift + O` | Ny delning bredvid |
| `Ctrl + Alt + Arrows` | Flytta mellan delningar |
| `Super + Ctrl + Shift + Arrows` | Ändra storlek på delningen med 10 rader |
| `Super + Ctrl + Shift + Alt + Arrows` | Ändra storlek på delningen med 100 rader |
| `Ctrl + Shift + T` | Ny flik  |
| `Ctrl + Shift + Arrows` | Flytta mellan flikar |
| `Alt + Numbers` | Gå till en viss flik |
| `Shift + Pg Up/Down` | Rulla historiken |
| `Ctrl + Left mouse` | Öppna länken i webbläsaren |

## Filhanterare

| Kortkommando              | Funktion                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Gå till sökväg                     |
| `Space`               | Förhandsvisa fil (pilarna navigerar) |
| `Alt + Up`       | Gå upp till överordnad mapp        |

## Neovim (med lazyvim)

### Navigering

| Kortkommando                   | Funktion                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Visa kommandoalternativ            |
| `Space Space`              | Öppna fil via fuzzysökning      |
| `Space E`                  | Växla sidofältet                  |
| `Space G G`                | Visa git-kontroller               |
| `Space S G`                | Sök i filinnehåll             |
| `Ctrl + W W`               | Hoppa mellan sidofältet och editorn |
| `Ctrl + Left/right arrow`  | Ändra storlek på sidofältet          |
| `Shift + H`                      | Gå till filfliken till vänster             |
| `Shift + L`                      | Gå till filfliken till höger            |
| `Space B D`                | Stäng filfliken                  |

### I sidofältet

| Kortkommando                   | Funktion                        |
| ------------------------ | ------------------------------- |
| `A`                        | Lägg till en ny fil i den överordnade katalogen      |
| `Shift + A`                | Lägg till en ny underkatalog i den överordnade katalogen    |
| `D`                        | Ta bort markerad fil/katalog     |
| `M`                        | Flytta markerad fil/katalog       |
| `R`                        | Byt namn på markerad fil/katalog     |
| `?`                        | Visa hjälp för alla kommandon      |

[Se alla Neovim-kortkommandon som LazyVim konfigurerar](https://www.lazyvim.org/keymaps).

## Snabbemojier

Du kan använda `Super + Ctrl + E` för att visa en komplett emojiväljare som skriver ditt val direkt i appen du är i, eller så kan du använda de här snabbåtkomstalternativen. Tryck på `Shift + CapsLock`, släpp och skriv sedan de två tangenter som följer.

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
| `Shift + CapsLock M K` | 😘 | kyss       |
| `Shift + CapsLock M E` | 🙄 | ögonrullning    |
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
| `Shift + CapsLock M B` |🤯 | exploderar |

## Snabbkompletteringar

| Kortkommando       | Komplettering       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (långt tankstreck)   |
| `Shift + CapsLock Space N` | Ditt namn (som du angav vid installationen)  |
| `Shift + CapsLock Space E` | Din e-post (som du angav vid installationen)  |

Du kan lägga till fler egna genom att redigera `~/.XCompose` och sedan köra `omarchy restart xcompose` i terminalen för att ändringarna ska börja gälla.
