# Snabbtangenter

Detta är referensen för varje snabbtangent som Omarchy konfigurerar. Du behöver inte lära dig den utantill: `Super + K` visar alla de viktigaste snabbtangenterna på skärmen (`Super + Alt + K` för Tmux-tangenterna och `Super + Ctrl + K` för Herdr-tangenterna). Om du precis har börjat, läs [fönster och arbetsytor](08-navigation.md) först.

Super är Windows-tangenten på ett PC-tangentbord och Command på ett Mac-tangentbord.

## Så är snabbtangenterna upplagda

Varje snabbtangent ligger på ett plan, som bestäms av dess modifierare, och varje plan har en uppgift. Det är det som hindrar snabbtangenterna från att flyta ihop, och det betyder att du oftast kan gissa var något finns.

| Plan | Vad som finns där | Exempel |
| --- | --- | --- |
| `Super + key` | Systemet: fönster, arbetsytor, layouter och kärnmenyer | `Super + Space` Omarchy-menyn, `Super + W` stäng fönster, `Super + F` helskärm |
| `Super + Shift + key` | Appar | `Super + Shift + B` webbläsare, `Super + Shift + E` e-post, `Super + Shift + N` redigerare |
| `Super + Ctrl + key` | Paneler och systemmenyer | `Super + Ctrl + A` ljud, `Super + Ctrl + N` nätverk, `Super + Ctrl + C` infångningsmeny |
| `Super + Ctrl + Alt + key` | Snabbåtgärder och notiser | `Super + Ctrl + Alt + T` visa tid, `Super + Ctrl + Alt + B` batteri, `Super + Ctrl + Alt + C` skärmbild |

Att lägga till `Alt` till en snabbtangent ger dig en variant av samma sak, aldrig något orelaterat:

- `Super + Shift + B` öppnar webbläsaren; `Super + Shift + Alt + B` öppnar ett privat fönster
- `Super + Shift + E` öppnar e-post; `Super + Shift + Alt + E` påbörjar ett nytt
- `Super + F` går till helskärm; `Super + Alt + F` går till full bredd
- `Super + Ctrl + C` öppnar infångningsmenyn; `Super + Ctrl + Alt + C` hoppar över menyn och tar en skärmbild

När du lägger till en snabbtangent:

1. Välj plan utifrån vad den gör, välj sedan tangenten.
2. Flytta inte en befintlig snabbtangent för att göra plats. Hitta en ledig tangent på rätt plan.
3. Använd bara `Alt` för en variant av snabbtangenten utan den.

Några snabbtangenter bryter mot dessa regler eftersom de är bekväma. `Shift` med en pil eller `Tab` flyttar eller vänder i stället för att öppna en app, och `Print`, medietangenterna, `Alt + Tab` och `Ctrl + Alt + Del` fungerar som de gör överallt annars. De är undantag, inte mönster att kopiera.

Om en standardinställning inte passar dig (säg att du vill ha `Super + Shift + S` för skärmbilder som på Windows), bind om den under _Setup > Keyboard > Keybindings_ i Omarchy-menyn.

## Navigering

Se [fönster och arbetsytor](08-navigation.md) för en genomgång av dessa.

### Menyer och hjälp

| Snabbtangent | Funktion |
| --- | --- |
| `Super + Space` | Omarchy-menyn (appar och allt annat) |
| `Super + Alt + Space` | Apprutnät |
| `Super + Escape` | Systemmenyn (viloläge, omstart osv.) |
| `Super + Ctrl + L` | Lås datorn |
| `Super + K` | Visa alla snabbtangenter |
| `Super + Alt + K` | Visa tmux-snabbtangenter |
| `Super + Ctrl + K` | Visa herdr-snabbtangenter |
| `Super + I` | Växla inmatningsspråk (med mer än en layout eller inmatningsmetod) |
| `Super + Shift + I` | Växla tillbaka inmatningsspråk |

### Fönster och fokus

| Snabbtangent | Funktion |
| --- | --- |
| `Super + W` or `Super + Q` | Stäng fönster |
| `Ctrl + Alt + Del` | Stäng alla fönster |
| `Super + M` | Minimera fönster till dockan |
| `Super + T` | Växla fönster mellan tiling/flytande |
| `Super + J` | Växla fönsterposition (horisontell/vertikal) |
| `Super + O` | Växla att fönster hoppar ut till sticky'n'floating |
| `Super + F` | Gå till helskärm |
| `Super + Alt + F` | Gå till full bredd |
| `Super + Ctrl + F` | Gå till helskärm inuti fönster |
| `Super + Arrow` | Flytta fokus till fönster i pilens riktning, och vidare till skärmen på den sidan vid skärmens kant |
| `Super + Shift + Arrow` | Byt fönster med ett annat i pilens riktning, inklusive ett på skärmen på den sidan |
| `Super + Left Mouse` | Dra runt fönster |
| `Super + Right Mouse` | Ändra storlek på fönster |
| `Alt + Tab` | Bläddra framåt genom fönster på den aktiva arbetsytan |
| `Alt + Shift + Tab` | Bläddra bakåt genom fönster på den aktiva arbetsytan |

### Layouter

| Snabbtangent | Funktion |
| --- | --- |
| `Super + L` | Bläddra genom layouterna dwindle, floating och scrolling |
| `Super + Alt + L` | Bläddra genom layouterna i omvänd ordning |

### Arbetsytor

| Snabbtangent | Funktion |
| --- | --- |
| `Super + 1…9/0` | Gå till specifik arbetsyta (0 är 10) på den fokuserade skärmen |
| `Super + Tab` | Gå till nästa arbetsyta på den fokuserade skärmen |
| `Super + Shift + Tab` | Gå till föregående arbetsyta på den fokuserade skärmen |
| `Super + Ctrl + Tab` | Gå till tidigare arbetsyta på den fokuserade skärmen |
| `Super + Shift + 1…9/0` | Flytta fönster till arbetsyta på den fokuserade skärmen |
| `Super + Shift + Alt + 1…9/0` | Flytta fönster till arbetsyta på den fokuserade skärmen utan att följa efter |
| `Super + Scroll Wheel` | Rulla genom arbetsytor på den fokuserade skärmen |
| `Super + S` | Växla fullständig scratchpad |
| `Super + Alt + S` | Flytta fönster till fullständig scratchpad |
| `Super + the key above Tab` (grave på amerikanska layouter) | Växla Quake-konsol |
| `Super + Shift + the key above Tab` (grave på amerikanska layouter) | Flytta fönster till Quake-konsol |

På en styrplatta byter svep med tre och fyra fingrar arbetsytor, flyttar fönster och öppnar menyn och Quake-konsolen; se [tangentbord, mus och styrplatta](35-keyboard-mouse-trackpad.md) för gesterna.

### Skärmar och zoom

| Snabbtangent | Funktion |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Flytta fönster till skärmen i den riktningen |
| `Super + Shift + Alt + Arrows` | Flytta arbetsyta till skärmen i den riktningen |
| `Ctrl + Alt + Tab`| Bläddra fokus framåt genom skärmar |
| `Ctrl + Alt + Shift + Tab`| Bläddra fokus bakåt genom skärmar |
| `Super + /` | Stega framåt genom skalningsalternativ för skärm |
| `Super + Alt + /` | Stega bakåt genom skalningsalternativ för skärm |
| `Super + Ctrl + Z` | Zooma in på skärmen (upprepa för mer zoom) |
| `Super + Ctrl + Alt + Z` | Zooma ut helt från skärmen |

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

Storleksändring använder de två tangenterna till höger om 0, vad ditt tangentbord än har tryckt på dem: `-` och `=` på amerikanska tangentbord, `+` och `´` på danska och svenska, `+` och `\` på norska, `ß` och `´` på tyska, `'` och `¡` på spanska och `-` och `^` på japanska (JIS). `Super + K` listar dem som ditt tangentbord trycker dem. På JIS är `Super + ^` `Super + Equal`, medan `Super + Shift + -` (som skriver `=`) är `Super + Shift + Minus`. Skärmskalning och lösenordshanteraren använder `/`; på layouter som bara skriver `/` med Shift, som de flesta europeiska gör, använder de i stället tangenten till vänster om höger Shift (`-` på danska och tyska).

### Fönstergrupper

| Snabbtangent | Funktion |
| --- | --- |
| `Super + G` | Växla fönstergruppering |
| `Super + Alt + G` | Flytta fönster ut ur gruppering |
| `Super + Alt + Tab` | Bläddra mellan fönster i gruppering |
| `Super + Alt + Shift + Tab` | Bläddra bakåt mellan fönster i gruppering |
| `Super + Alt + Scroll Wheel` | Bläddra mellan fönster i gruppering |
| `Super + Alt + 1/2/3/4/5` | Gå till specifikt fönster i gruppering |
| `Super + Alt + Arrow` | Flytta fönster in i gruppering i pilens riktning, inklusive ett på skärmen på den sidan |
| `Super + Ctrl + Left/Right` | Flytta mellan fönster inuti en tiling-grupp |

## Systemkontroller

| Snabbtangent                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Ljudpanel    |
| `Super + Ctrl + B`           | Bluetooth-panel    |
| `Super + Ctrl + N`           | Wi-Fi/nätverkspanel    |
| `Super + Ctrl + D`           | Bildskärmspanel    |
| `Super + Ctrl + P`           | Strömpanel    |
| `Super + Ctrl + X`           | Agentpanel    |
| `Super + Ctrl + Alt + D`           | Kalenderpanel    |
| `Super + Ctrl + Alt + E`           | Världsklockspanel    |
| `Super + Ctrl + 1-9`           | Växla fältpanel efter position    |
| `Super + Ctrl + S` | Dela-meny (via LocalSend) |
| `Super + Ctrl + C` | Infångningsmeny (skärmbild, inspelning, färgväljare) |
| `Super + Ctrl + O` | Växla meny |
| `Super + Ctrl + H` | Hårdvarumeny |
| `Super + Ctrl + E` | Emojiväljare |
| `Super + Ctrl + .` | Transkoda media |
| `Super + Shift + Ctrl + A` | Starta din standardagent |
| `Power` tangent | Systemmeny |
| `Super + Shift + Copilot` tangent | Omarchy-menyn |

## Justeringar

| Snabbtangent                  | Funktion              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maximal skärmljusstyrka |
| `Shift + Brightness Down` | Minimal skärmljusstyrka |
| `Alt + Brightness Up/Down` | Exakta ändringar av ljusstyrkan med 1 % |
| `Alt + Volume Up/Down` | Exakta volymändringar med 1 % |
| `Keyboard Brightness Up/Down` | Tangentbordsbelysning ljusare/mörkare |
| `Keyboard Backlight` | Bläddra genom nivåerna för tangentbordsbelysning |
| `Ctrl + Brightness Up/Down` | Tangentbordsbelysning ljusare/mörkare, på tangentbord utan egna tangenter |
| `Mic Mute` | Tysta mikrofonen |
| `Shift + Mute` | Växla ljudutgång |
| `Touchpad Toggle` | Slå på eller av styrplattan |
| `Display` tangent | Bläddra genom arbetsytans layout |
| `Alt + Play` | Nästa spår |
| `Alt + Shift + Play` | Föregående spår |

## Starta appar

| Snabbtangent                  | Funktion              |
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
| `Super + Shift + Q` or `Calculator` tangent  | Kalkylator (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, när det är installerat)    |
| `Super + Shift + T`           | Aktivitet (btop)    |
| `Super + Shift + N`           | Redigerare (Plain, eller din valda standard)  |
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

Ändra eller lägg till snabbtangenter under _Setup > Keyboard > Keybindings_.

På Kina-utgåvan går snabbtangenterna för tjänster som inte fungerar i fastlands-Kina till deras lokala motsvarigheter: `Super + Shift + A` öppnar DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap och `Super + Shift + X` Weibo. Snabbtangenterna för Spotify, Signal, HEY, WhatsApp, Google Messages och Google Photos lämnas obundna där.

## Universellt urklipp

| Snabbtangent                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + A`           | Markera allt i appar som stöder `Ctrl + A`    |
| `Super + C`           | Kopiera    |
| `Super + X`           | Klipp ut (inte i terminalen)    |
| `Super + V`           | Klistra in    |
| `Super + Ctrl + V`           | Urklippshanterare    |

Dessa fungerar överallt, inklusive i terminalen. Se [urklipp](11-unified-clipboard-history.md).

## Infångning

| Snabbtangent              | Funktion                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Skärmbild                      |
| `Super + Ctrl + Alt + C`            | Skärmbild (samma bild, för tangentbord utan Print Screen-tangent) |
| `Super + Ctrl + C` | Infångningsmeny |
| `Alt + Print Screen`            | Skärminspelning                     |
| `Super + Shift + Ctrl + Alt + C` | Skärminspelning utan ljud, hoppar över menyn (tryck igen för att stoppa) |
| `Super + Print Screen` | Färgväljare |
| `Super + Ctrl + Print Screen` | Textextrahering till urklipp |
| `Super + Alt + [` | Gör webbkameraöverlägget mindre under inspelning |
| `Super + Alt + ]` | Gör webbkameraöverlägget större under inspelning |
| `Alt + Shift + L` | Kopiera aktuell URL från webbapp eller webbläsare |
| `Alt + Shift + D` | Ladda ner videon på den aktuella sidan till `~/Videos` |
| `Alt + Space` | Starta/stoppa diktering (kräver _Setup > Defaults > Dictation_) |
| `Right Alt` | Håll för att diktera (kräver _Setup > Defaults > Dictation_) |

Med skärminspelningar frågar snabbtangenten först vilket ljud du vill ha, sedan börjar inspelningen. Tryck på den igen för att stoppa. Se [skärmbilder och inspelning](14-screenshots-recording.md) för detaljerna.

Alla infångningsalternativ finns också under _Trigger > Capture_ i Omarchy-menyn (`Super + Space`).

## Aviseringar

| Snabbtangent                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + ,` | Agera på senaste avisering: öppna den eller tryck på dess enda knapp, välj bland dess val, eller avfärda den när den inte har några  |
| `Super + Shift + ,` | Avfärda alla aviseringar |
| `Super + Ctrl + ,` | Styr aviseringar med tangentbordet  |
| `Super + Alt + ,` | Avfärda senaste avisering  |
| `Super + Shift + Alt + ,` | Öppna aviseringshistorik  |
| `Super + Ctrl + Alt + ,` | Växla tystande av aviseringar  |

## Stil

| Snabbtangent                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Välj ett nytt tema (även `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Välj temabakgrund (även `Super + Ctrl + Space`) |
| `Super + Backspace` | Växla transparens på ett fönster |
| `Super + Ctrl + Backspace` | Växla kvadratiskt format för enskilt fönster |

Lägg till dina egna bakgrundsbilder med _Install > Style > Background_ i Omarchy-menyn.

Alla stilalternativ finns också under _Appearance_ i Omarchy-menyn (`Super + Space`).

## Växlingar

| Snabbtangent                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Växla låsning vid inaktivitet |
| `Super + Ctrl + Delete` | Slå på/av den bärbara datorns skärm |
| `Super + Ctrl + Alt + Delete` | Växla spegling av den bärbara datorns skärm |
| `Super + Shift + Space` | Växla det övre fältet  |
| `Shift + Play` | Växla till nästa mediekälla |
| `Super + Shift + Backspace` | Växla fönstermellanrum |
| `Super + Ctrl + Alt + F` | Växla helskärmsskrivbord (övre fältet + fönstermellanrum) |

## Påminnelser

| Snabbtangent                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Ställ in en påminnelse  |
| `Super + Ctrl + Alt + R` | Se alla påminnelser  |
| `Super + Ctrl + Shift + R` | Rensa alla påminnelser  |

## Notiser

| Snabbtangent                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Visa tid som avisering  |
| `Super + Ctrl + Alt + B` | Visa batteri som avisering  |
| `Super + Ctrl + Alt + W` | Växla väder som avisering  |

## Tmux

De flesta Tmux-snabbtangenter börjar med prefixtangenten: tryck på den, släpp den och tryck sedan på nästa tangent. Prefixet är `Ctrl + Space` (`Ctrl + B` fungerar också). Du kan ändra dessa snabbtangenter i `~/.config/tmux/tmux.conf`. Se [terminal](25-terminal.md#tmux) för vad Tmux är.

### Rutor

| Snabbtangent                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + v` | Dela ruta bredvid (vertikal) |
| `Prefix + h` | Dela ruta nedanför (horisontell) |
| `Prefix + x` | Stäng ruta |
| `Prefix + z` | Växla rutzoom (helskärm) |
| `Alt + Return` | Dela ruta nedanför (utan prefix) |
| `Alt + Shift + Return` | Dela ruta bredvid (utan prefix) |
| `Alt + Escape` | Stäng ruta (utan prefix) |
| `Ctrl + Alt + Arrows` | Flytta mellan rutor |
| `Ctrl + Alt + Shift + Arrows` | Ändra storlek på rutor |

### Fönster

| Snabbtangent                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nytt fönster |
| `Prefix + k` | Stäng fönster |
| `Prefix + r` | Byt namn på fönster |
| `Alt + 1-9` | Gå till specifikt fönster |
| `Alt + Arrow Left/Right` | Flytta mellan fönster |
| `Alt + Shift + Arrow Left/Right` | Flytta fönster åt vänster/höger |

### Sessioner

| Snabbtangent                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + C` | Ny session |
| `Prefix + K` | Stäng session |
| `Prefix + R` | Byt namn på session |
| `Prefix + N` | Nästa session |
| `Prefix + P` | Föregående session |
| `Alt + Arrow Up/Down` | Flytta mellan sessioner |
| `Prefix + s` | Lista sessioner |
| `Prefix + d` | Koppla från session |

### Kopieringsläge (vi-stil)

| Snabbtangent                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + [` | Gå in i kopieringsläge |
| `v` | Börja markering (i kopieringsläge) |
| `y` | Kopiera markering (i kopieringsläge) |

### Allmänt

| Snabbtangent                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + q` | Ladda om konfiguration |
| `Prefix + ?` | Visa Tmux-snabbtangenter |
| `Prefix + :` | Kommandoprompt |

### Tmux-layoutfunktioner

Dessa funktioner måste köras inuti en Tmux-session. Se [Tmux-layoutfunktioner](25-terminal.md#tmux-layout-functions) för hur var och en ser ut.

| Kommando | Funktion |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Skapa utvecklarlayout med redigerare, AI och terminal |
| `tdlm <ai> [<second_ai>]` | Skapa utvecklarlayout per underkatalog |
| `tds` | Skapa utvecklarkvadrat med redigerare, diff-bevakare, terminal och opencode |
| `tsl <count> <command>` | Skapa svärmlayout med flera rutor |

## Ghostty Terminal

Ghostty är en av [terminalerna](25-terminal.md) som du kan installera med _Install > Terminal_ i Omarchy-menyn.

| Snabbtangent                  | Funktion              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Ny delning nedanför |
| `Ctrl + Shift + O` | Ny delning bredvid |
| `Ctrl + Alt + Arrows` | Flytta mellan delningar |
| `Super + Ctrl + Shift + Arrows` | Ändra storlek på delning med 10 rader |
| `Super + Ctrl + Shift + Alt + Arrows` | Ändra storlek på delning med 100 rader |
| `Ctrl + Shift + T` | Ny flik  |
| `Ctrl + Shift + Arrows` | Flytta mellan flikar |
| `Alt + Numbers` | Gå till specifik flik |
| `Shift + Pg Up/Down` | Rulla historiken |
| `Ctrl + Left mouse` | Öppna länk i webbläsare |

## Filhanterare

| Snabbtangent              | Funktion                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Gå till sökväg                     |
| `Space`               | Förhandsgranska fil (pilarna navigerar) |
| `Alt + Up`       | Gå upp till överordnad mapp        |

## Neovim (med lazyvim)

### Navigering

| Snabbtangent                   | Funktion                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Visa kommandoalternativ            |
| `Space Space`              | Öppna fil via fuzzy-sökning      |
| `Space E`                  | Växla sidofält                  |
| `Space G G`                | Visa git-kontroller               |
| `Space S G`                | Sök i filinnehåll             |
| `Ctrl + W W`               | Hoppa mellan sidofält och redigerare |
| `Ctrl + Left/right arrow`  | Ändra storlek på sidofält          |
| `Shift + H`                      | Gå till vänster filflik             |
| `Shift + L`                      | Gå till höger filflik            |
| `Space B D`                | Stäng filflik                  |

### I sidofältet

| Snabbtangent                   | Funktion                        |
| ------------------------ | ------------------------------- |
| `A`                        | Lägg till ny fil i överordnad katalog      |
| `Shift + A`                | Lägg till ny underkatalog i överordnad katalog    |
| `D`                        | Ta bort markerad fil/katalog     |
| `M`                        | Flytta markerad fil/katalog       |
| `R`                        | Byt namn på markerad fil/katalog     |
| `?`                        | Visa hjälp för alla kommandon      |

[Se alla Neovim-snabbtangenter som konfigurerats av LazyVim](https://www.lazyvim.org/keymaps).

## Snabba emojis

Du kan använda `Super + Ctrl + E` för att visa en komplett emojiväljare som skriver ditt val direkt in i appen du är i, eller så kan du använda dessa snabbåtkomstalternativ. Tryck på `Shift + CapsLock`, släpp och skriv sedan de två tangenter som följer.

| Snabbtangent       | EM | Ledtråd       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | le      |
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
| `Shift + CapsLock M B` |🤯 | sprängd |

## Snabba kompletteringar

| Snabbtangent       | Komplettering       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (tankstreck)   |
| `Shift + CapsLock Space N` | Ditt namn (som det angavs vid konfigurationen)  |
| `Shift + CapsLock Space E` | Din e-post (som den angavs vid konfigurationen)  |

Du kan lägga till fler egna genom att redigera `~/.XCompose` och sedan köra `omarchy restart xcompose` i terminalen för att ändringarna ska plockas upp.
