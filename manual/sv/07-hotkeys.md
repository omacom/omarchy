# Kortkommandon

Du kan se alla huvudsakliga tangentbordsbindningar med `Super + K` (Tmux-bindningar med `Super + Alt + K` och Herdr-bindningar med `Super + Ctrl + K`).

## Så är kortkommandona upplagda

Varje kortkommando ligger på ett plan, som bestäms av dess modifierare, och varje plan har en uppgift. Det är det som hindrar kortkommandona från att flyta ihop, och det betyder att du oftast kan gissa var något finns.

| Plan | Vad som finns där | Exempel |
| --- | --- | --- |
| `Super + key` | Systemet: fönster, arbetsytor, layouter och kärnmenyer | `Super + Space` Omarchy-menyn, `Super + W` stäng fönster, `Super + F` helskärm |
| `Super + Shift + key` | Appar | `Super + Shift + B` webbläsare, `Super + Shift + E` e-post, `Super + Shift + N` redigerare |
| `Super + Ctrl + key` | Paneler och systemmenyer | `Super + Ctrl + A` ljud, `Super + Ctrl + N` nätverk, `Super + Ctrl + C` fångstmeny |
| `Super + Ctrl + Alt + key` | Snabbåtgärder och meddelanden | `Super + Ctrl + Alt + T` visa tid, `Super + Ctrl + Alt + B` batteri, `Super + Ctrl + Alt + C` skärmbild |

Att lägga till `Alt` på ett kortkommando ger dig en variant av samma sak, aldrig något orelaterat:

- `Super + Shift + B` öppnar webbläsaren; `Super + Shift + Alt + B` öppnar ett privat fönster
- `Super + Shift + E` öppnar e-post; `Super + Shift + Alt + E` påbörjar ett nytt
- `Super + F` går till helskärm; `Super + Alt + F` går till full bredd
- `Super + Ctrl + C` öppnar fångstmenyn; `Super + Ctrl + Alt + C` hoppar över menyn och tar en skärmbild

När du lägger till ett kortkommando:

1. Välj plan utifrån vad det gör, välj sedan tangent.
2. Flytta inte ett befintligt kortkommando för att göra plats. Hitta en ledig tangent på rätt plan.
3. Använd bara `Alt` för en variant av kortkommandot utan det.

Några kortkommandon bryter mot dessa regler eftersom de är praktiska. `Shift` med en piltangent eller `Tab` flyttar eller vänder i stället för att öppna en app, och `Print`, medietangenterna, `Alt + Tab` och `Ctrl + Alt + Del` fungerar som de gör överallt annars. De är undantag, inte mönster att kopiera.

Om en standardinställning inte passar dig (säg att du vill ha `Super + Shift + S` för skärmbilder som på Windows) binder du om den i `~/.config/hypr/bindings.lua`.

## Navigering

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Space`           | Omarchy-menyn (appar och allt annat)    |
| `Super + Alt + Space` | Apprutnät |
| `Super + Escape` | Systemmenyn (viloläge, omstart osv.)  |
| `Super + Ctrl + L` | Lås datorn |
| `Super + W` or `Super + Q` | Stäng fönster             |
| `Ctrl + Alt + Del` | Stäng alla fönster |
| `Super + K` | Visa alla kortkommandon |
| `Super + Alt + K` | Visa tmux-kortkommandon |
| `Super + Ctrl + K` | Visa herdr-kortkommandon |
| `Super + M` | Minimera fönstret till dockan |
| `Super + T`               | Växla fönster mellan tiling/floating             |
| `Super + J` | Växla fönsterposition (horisontell/vertikal) |
| `Super + O`               | Växla att fönstret poppar in i sticky'n'floating |
| `Super + L`               | Cykla genom layouterna dwindle, floating och scrolling |
| `Super + Alt + L`         | Cykla genom layouterna i omvänd ordning |
| `Super + F`                 | Gå till helskärm              |
| `Super + Alt + F`                 | Gå till full bredd              |
| `Super + Ctrl + F`                 | Gå till helskärm inuti fönstret              |
| `Super + 1…9/0`         | Hoppa till specifik arbetsyta (0 är 10) på den fokuserade skärmen |
| `Super + Tab` | Hoppa till nästa arbetsyta på den fokuserade skärmen |
| `Super + Shift + Tab` | Hoppa till föregående arbetsyta på den fokuserade skärmen |
| `Super + Ctrl + Tab` | Hoppa till den tidigare arbetsytan på den fokuserade skärmen |
| `Super + Shift + 1…9/0` | Flytta fönster till arbetsyta på den fokuserade skärmen |
| `Super + Shift + Alt + 1…9/0` | Flytta fönster till arbetsyta på den fokuserade skärmen utan att följa efter |
| `Super + S` | Växla full scratchpad |
| `Super + Alt + S` | Flytta fönster till full scratchpad |
| `Super + the key above Tab` (grav accent på amerikanska layouter) | Växla Quake-konsolen |
| `Super + Shift + the key above Tab` (grav accent på amerikanska layouter) | Flytta fönster till Quake-konsolen |
| `Super + Shift + Ctrl + Arrows` | Flytta fönster till skärmen i den riktningen |
| `Super + Shift + Alt + Arrows` | Flytta arbetsyta till skärmen i den riktningen |
| `Super + Arrow`  | Flytta fokus till fönstret i pilens riktning, och över till skärmen på den sidan vid skärmens kant |
| `Super + Shift + Arrow`  | Byt fönster med ett annat i pilens riktning, inklusive ett på skärmen på den sidan |
| `Super + Minus` | Expandera fönster åt vänster |
| `Super + Equal` | Krymp fönster åt vänster |
| `Super + Shift + Minus` | Krymp fönster uppåt |
| `Super + Shift + Equal` | Expandera fönster nedåt |
| `Super + Alt + Minus/Equal` | Samma storleksändring i mindre steg |
| `Super + Ctrl + Minus/Equal` | Samma storleksändring i större steg |
| `Super + Alt + Home` | Spara fönsterbredd |
| `Super + Home` | Återställ sparad fönsterbredd |
| `Super + Left Mouse` | Dra runt fönstret |
| `Super + Right Mouse` | Ändra storlek på fönster |
| `Super + Scroll Wheel` | Bläddra genom arbetsytor på den fokuserade skärmen |
| `Super + G`               | Växla fönstergruppering      |
| `Super + Alt + G`               | Flytta fönster ut ur gruppering      |
| `Super + Alt + Tab`               | Cykla mellan fönster i gruppering      |
| `Super + Alt + Shift + Tab`               | Cykla bakåt mellan fönster i gruppering      |
| `Super + Alt + Scroll Wheel` | Cykla mellan fönster i gruppering |
| `Super + Alt + 1/2/3/4/5`               | Hoppa till specifikt fönster i gruppering      |
| `Super + Alt + Arrow`  | Flytta fönster in i gruppering i pilens riktning, inklusive ett på skärmen på den sidan |
| `Super + Ctrl + Left/Right`  | Flytta mellan fönster inuti en tiling-grupp |
| `Super + Ctrl + Z` | Zooma in på skärmen (upprepa för mer zoom) |
| `Super + Ctrl + Alt + Z` | Zooma ut helt från skärmen |
| `Super + /` | Stega framåt genom alternativ för skärmskalning |
| `Super + Alt + /` | Stega bakåt genom alternativ för skärmskalning |
| `Alt + Tab` | Cykla framåt genom fönster på den aktiva arbetsytan |
| `Alt + Shift + Tab` | Cykla bakåt genom fönster på den aktiva arbetsytan |
| `Ctrl + Alt + Tab`| Cykla fokus framåt genom skärmar |
| `Ctrl + Alt + Shift + Tab`| Cykla fokus bakåt genom skärmar |
| `Super + I` | Byt inmatningsspråk (med mer än en layout eller inmatningsmetod) |
| `Super + Shift + I` | Byt tillbaka inmatningsspråk |

På en styrplatta byter svep med tre och fyra fingrar arbetsytor, flyttar fönster och öppnar menyn och Quake-konsolen; se [tangentbord, mus och styrplatta](34-keyboard-mouse-trackpad.md) för gesterna.

Storleksändring använder de två tangenterna till höger om 0, vad ditt tangentbord än har tryckt på dem: `-` och `=` på amerikanska tangentbord, `+` och `´` på danska och svenska, `+` och `\` på norska, `ß` och `´` på tyska, `'` och `¡` på spanska och `-` och `^` på japanska (JIS). `Super + K` listar dem som ditt tangentbord har tryckt dem. På JIS är `Super + ^` `Super + Equal`, medan `Super + Shift + -` (som skriver `=`) är `Super + Shift + Minus`. Skärmskalning och lösenordshanteraren använder `/`; på layouter som bara skriver `/` med Shift, som de flesta europeiska gör, använder de tangenten till vänster om höger Shift i stället (`-` på danska och tyska).

## Systemkontroller

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Ljudpanel    |
| `Super + Ctrl + B`           | Bluetooth-panel    |
| `Super + Ctrl + N`           | Wifi/nätverkspanel    |
| `Super + Ctrl + D`           | Skärmpanel    |
| `Super + Ctrl + P`           | Strömpanel    |
| `Super + Ctrl + X`           | Agentpanel    |
| `Super + Ctrl + Alt + D`           | Kalenderpanel    |
| `Super + Ctrl + Alt + E`           | Världsklockpanel    |
| `Super + Ctrl + 1-9`           | Växla panel i listen efter position    |
| `Super + Ctrl + S` | Delningsmeny (via LocalSend) |
| `Super + Ctrl + C` | Fångstkontroller (skärmbild/-inspelning/väljare) |
| `Super + Ctrl + O` | Växla meny |
| `Super + Ctrl + H` | Hårdvarumeny |
| `Super + Ctrl + E` | Emoji-väljare |
| `Super + Ctrl + .` | Transkoda media |
| `Super + Shift + Ctrl + A` | Starta din standardagent |
| `Power` key | Systemmeny |
| `Super + Shift + Copilot` key | Omarchy-menyn |

## Justeringar

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maximal skärmljusstyrka |
| `Shift + Brightness Down` | Minimal skärmljusstyrka |
| `Alt + Brightness Up/Down` | Exakta ändringar av ljusstyrkan med 1 % |
| `Alt + Volume Up/Down` | Exakta volymändringar med 1 % |
| `Keyboard Brightness Up/Down` | Tangentbordets bakgrundsbelysning starkare/svagare |
| `Keyboard Backlight` | Cykla genom nivåerna för tangentbordets bakgrundsbelysning |
| `Ctrl + Brightness Up/Down` | Tangentbordets bakgrundsbelysning starkare/svagare, på tangentbord utan egna tangenter |
| `Mic Mute` | Stäng av mikrofonen |
| `Shift + Mute` | Byt ljudutgång |
| `Touchpad Toggle` | Slå på eller av styrplattan |
| `Display` key | Cykla genom arbetsytans layout |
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
| `Super + Shift + D`           | Docker (lazydocker, när det är installerat)    |
| `Super + Shift + T`           | Aktivitet (btop)    |
| `Super + Shift + N`           | Redigerare (Plain, eller din valda standard)  |
| `Super + Shift + C`           | Kalender ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-post ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Ny e-post ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Meddelandeapp (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Meddelandeapp (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Meddelandeapp (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Skrivande (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (nytt inlägg) |
| `Super + Shift + Y`           | YouTube |

Ändra/lägg till bindningar i `~/.config/hypr/bindings.lua`.

I Kina-utgåvan går kortkommandona för tjänster som inte fungerar i fastlands-Kina till deras lokala motsvarigheter: `Super + Shift + A` öppnar DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap och `Super + Shift + X` Weibo. Kortkommandona för Spotify, Signal, HEY, WhatsApp, Google Messages och Google Photos lämnas obundna där.

## Universellt urklipp

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + A`           | Markera allt i appar som stöder `Ctrl + A`    |
| `Super + C`           | Kopiera    |
| `Super + X`           | Klipp ut (inte i terminalen)    |
| `Super + V`           | Klistra in    |
| `Super + Ctrl + V`           | Urklippshanterare    |

Vanligtvis på Linux behöver du `Ctrl + Shift + C/V` för att kopiera och klistra in i terminalen och `Ctrl + C/V` för att göra det överallt annars. Dessa enhetliga Omarchy-kortkommandon för urklipp fungerar överallt.

## Fångst

| Kortkommando              | Funktion                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Skärmbild                      |
| `Super + Ctrl + Alt + C`            | Skärmbild (samma bild, för tangentbord utan Print Screen-tangent) |
| `Super + Ctrl + C` | Fångstmeny |
| `Alt + Print Screen`            | Skärminspelning                     |
| `Super + Shift + Ctrl + Alt + C` | Skärminspelning utan ljud, hoppar över menyn (tryck igen för att stoppa) |
| `Super + Print Screen` | Färgväljare |
| `Super + Ctrl + Print Screen` | Textextrahering till urklipp |
| `Super + Alt + [` | Gör webbkameraöverlägget mindre under inspelning |
| `Super + Alt + ]` | Gör webbkameraöverlägget större under inspelning |
| `Alt + Shift + L` | Kopiera aktuell URL från webbapp eller webbläsare |
| `Alt + Shift + D` | Ladda ner videon på den aktuella sidan till `~/Videos` |
| `Alt + Space` | Starta/stoppa diktering (kräver _Inställningar > Standard > Diktering_) |
| `Right Alt` | Håll för att diktera (kräver _Inställningar > Standard > Diktering_) |

Vid skärminspelningar frågar kortkommandot först vilket ljud du vill ha, sedan startar inspelningen. Tryck igen för att stoppa. Se [skärmbilder och inspelning](12-screenshots-recording.md) för detaljerna.

Alla fångstalternativ finns också under _Utlösare > Fångst_ i Omarchy-menyn (`Super + Space`).

## Aviseringar

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + ,` | Agera på senaste aviseringen: öppna den eller tryck på dess enda knapp, välj bland dess alternativ, eller avfärda den när den inte har några  |
| `Super + Shift + ,` | Avfärda alla aviseringar |
| `Super + Ctrl + ,` | Styr aviseringar med tangentbordet  |
| `Super + Alt + ,` | Avfärda senaste aviseringen  |
| `Super + Shift + Alt + ,` | Öppna aviseringshistorik  |
| `Super + Ctrl + Alt + ,` | Växla tystande av aviseringar  |

## Stil

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Välj ett nytt tema (även `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Välj temabakgrund (även `Super + Ctrl + Space`) |
| `Super + Backspace` | Växla transparens på ett fönster |
| `Super + Ctrl + Backspace` | Växla kvadratiskt format för ett enskilt fönster |

Extra bakgrundsbilder finns i `~/.config/omarchy/backgrounds/<theme name>`. Finns också via _Installera > Stil > Bakgrund_ i Omarchy-menyn.

Alla stilalternativ finns också under _Utseende_ i Omarchy-menyn (`Super + Space`).

## Växlingar

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Växla låsning vid inaktivitet |
| `Super + Ctrl + Delete` | Växla den bärbara datorns skärm på/av |
| `Super + Ctrl + Alt + Delete` | Växla spegling av den bärbara datorns skärm |
| `Super + Shift + Space` | Växla den övre listen  |
| `Shift + Mute` | Byt till nästa ljudutgång |
| `Shift + Play` | Byt till nästa mediekälla |
| `Super + Shift + Backspace` | Växla fönstergap |
| `Super + Ctrl + Alt + F` | Växla helskärmskrivbord (övre listen + fönstergap) |

## Påminnelser

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Ställ in en påminnelse  |
| `Super + Ctrl + Alt + R` | Se alla påminnelser  |
| `Super + Ctrl + Shift + R` | Rensa alla påminnelser  |

## Meddelanden

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Visa tiden som avisering  |
| `Super + Ctrl + Alt + B` | Visa batteriet som avisering  |
| `Super + Ctrl + Alt + W` | Växla vädret som avisering  |

## Tmux

Prefixtangenten är `Ctrl + Space` (`Ctrl + B` fungerar också). Du kan ändra dessa bindningar i `~/.config/tmux/tmux.conf`.

### Rutor

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + v` | Dela rutan bredvid (vertikalt) |
| `Prefix + h` | Dela rutan nedanför (horisontellt) |
| `Prefix + x` | Döda rutan |
| `Prefix + z` | Växla rutans zoom (helskärm) |
| `Alt + Enter` | Dela rutan nedanför (inget prefix) |
| `Alt + Shift + Enter` | Dela rutan bredvid (inget prefix) |
| `Alt + Escape` | Döda rutan (inget prefix) |
| `Ctrl + Alt + Arrows` | Flytta mellan rutor |
| `Ctrl + Alt + Shift + Arrows` | Ändra storlek på rutor |

### Fönster

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nytt fönster |
| `Prefix + k` | Döda fönster |
| `Prefix + r` | Byt namn på fönster |
| `Alt + 1-9` | Gå till specifikt fönster |
| `Alt + Arrow Left/Right` | Flytta mellan fönster |
| `Alt + Shift + Arrow Left/Right` | Flytta fönster åt vänster/höger |

### Sessioner

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + C` | Ny session |
| `Prefix + K` | Döda session |
| `Prefix + R` | Byt namn på session |
| `Prefix + N` | Nästa session |
| `Prefix + P` | Föregående session |
| `Alt + Arrow Up/Down` | Flytta mellan sessioner |
| `Prefix + s` | Lista sessioner |
| `Prefix + d` | Koppla loss från session |

### Kopieringsläge (vi-stil)

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + [` | Gå in i kopieringsläge |
| `v` | Börja markera (i kopieringsläge) |
| `y` | Kopiera markering (i kopieringsläge) |

### Allmänt

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Prefix + q` | Ladda om konfigurationen |
| `Prefix + ?` | Visa Tmux-tangentbindningar |
| `Prefix + :` | Kommandoprompt |

### Tmux-layoutfunktioner

Dessa funktioner måste köras inuti en Tmux-session.

| Kommando | Funktion |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Skapa dev-layout med redigerare, AI och terminal |
| `tdlm <ai> [<second_ai>]` | Skapa dev-layout per underkatalog |
| `tds` | Skapa dev-kvadrat med redigerare, diff-bevakare, terminal och opencode |
| `tsl <count> <command>` | Skapa svärmlayout med flera rutor |

## Ghostty-terminal

Ghostty-terminalen installeras med _Installera > Terminal_ via Omarchy-menyn.

| Kortkommando                  | Funktion              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Ny delning nedanför |
| `Ctrl + Shift + O` | Ny delning bredvid |
| `Ctrl + Alt + Arrows` | Flytta mellan delningar |
| `Super + Ctrl + Shift + Arrows` | Ändra storlek på delning med 10 rader |
| `Super + Ctrl + Shift + Alt + Arrows` | Ändra storlek på delning med 100 rader |
| `Ctrl + Shift + T` | Ny flik  |
| `Ctrl + Shift + Arrows` | Flytta mellan flikar |
| `Alt + Numbers` | Gå till specifik flik |
| `Shift + Pg Up/Down` | Bläddra i historiken |
| `Ctrl + Left mouse` | Öppna länk i webbläsaren |

## Filhanterare

| Kortkommando              | Funktion                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Gå till sökväg                     |
| `Space`               | Förhandsgranska fil (pilarna navigerar) |
| `Alt + Up`       | Gå upp till överordnad mapp        |

## Neovim (w/ lazyvim)

### Navigering

| Kortkommando                   | Funktion                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Visa kommandoalternativ            |
| `Space Space`              | Öppna fil via fuzzysökning      |
| `Space E`                  | Växla sidofält                  |
| `Space G G`                | Visa git-kontroller               |
| `Space S G`                | Sök i filinnehåll             |
| `Ctrl + W W`               | Hoppa mellan sidofält och redigerare |
| `Ctrl + Left/right arrow`  | Ändra storlek på sidofältet          |
| `Shift + H`                      | Gå till vänster filflik             |
| `Shift + L`                      | Gå till höger filflik            |
| `Space B D`                | Stäng filflik                  |

### När du är i sidofältet

| Kortkommando                   | Funktion                        |
| ------------------------ | ------------------------------- |
| `A`                        | Lägg till ny fil i överordnad katalog      |
| `Shift + A`                | Lägg till ny underkatalog i överordnad katalog    |
| `D`                        | Ta bort markerad fil/katalog     |
| `M`                        | Flytta markerad fil/katalog       |
| `R`                        | Byt namn på markerad fil/katalog     |
| `?`                        | Visa hjälp för alla kommandon      |

[Se alla Neovim-kortkommandon som konfigurerats av LazyVim](https://www.lazyvim.org/keymaps).

## Snabbemojier

Du kan använda `Super + Ctrl + E` för att visa en komplett emoji-väljare som skriver ditt val direkt in i appen du är i, eller så kan du använda dessa snabbåtkomstalternativ.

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
| `Shift + CapsLock M E` | 🙄 | ögonrullning    |
| `Shift + CapsLock M I` | 😉 | blinkning       |
| `Shift + CapsLock M P` | 🙏 | bön |
| `Shift + CapsLock M D` | 🤤 | dregla      |
| `Shift + CapsLock M M` | 💰 | pengar      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | skål      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | hälsning |
| `Shift + CapsLock M A` |💪 | arm |
| `Shift + CapsLock M B` |🤯 | blåsning |

## Snabbkompletteringar

| Kortkommando       | Komplettering       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Ditt namn (som det angavs vid installationen)  |
| `Shift + CapsLock Space E` | Din e-post (som den angavs vid installationen)  |

Du kan lägga till fler egna genom att redigera `~/.XCompose`, och sedan köra `omarchy restart xcompose` i terminalen för att ändringarna ska plockas upp.
