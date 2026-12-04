# Terminal

[Foot](https://codeberg.org/dnkl/foot) är standardterminalen för Omarchy. Den är snabb, lättviktig och kompatibel med även gamla datorer. Den har dock inget inbyggt stöd för flikar eller delade paneler.

Om du använder Tmux kanske du inte bryr dig, men om du inte gör det har vi också fullt stöd för _Alacritty_, _Ghostty_ och _Kitty_ som alternativ. Välj den du föredrar under _Installera > Terminal_ i Omarchy-menyn.

Du startar en ny terminal med `Super + Return`. (Det här kortkommandot pekar automatiskt på den terminal du har installerat via _Installera > Terminal_, och du kan växla mellan installerade terminaler under _Inställningar > Standardval > Terminal_.)

## Tmux

Tmux ger ett konsekvent, programmerbart gränssnitt för paneler, fönster (även kallade flikar) och återupptagbara sessioner oavsett vilken terminal du använder. Det fungerar till och med på fjärrvärdar, så när du kör SSH mot en server kan du använda samma tillvägagångssätt.

`Super + Alt + Return` öppnar Tmux i en ny terminal. Första gången startar den en session som heter Work; eftersom Tmux är en bestående process avslutas den inte när du stänger terminalen, och samma snabbtangent tar dig direkt tillbaka till den. Tryck på `Ctrl + Space` (kallas prefix-tangenten) och sedan `s` för att se alla dina aktiva sessioner.

Omarchy levereras med en ergonomiskt optimerad Tmux-konfiguration, som har många kortkommandon att lära sig, så ha [fusklappen nära till hands](07-hotkeys.md#tmux).

## Tmux-layoutfunktioner

Eftersom Tmux är programmerbart kan vi använda funktioner för att skapa layouter. Omarchy levereras med fyra olika funktioner för vanliga utvecklarlayouter.

`tdl [agent]` startar ett IDE-liknande gränssnitt uppdelat i tre delar med din redigerare till vänster, din valda AI-agent till höger (som `c` för opencode eller `cx` för Claude eller `codex` för OpenAI), och sedan en terminal längst ner. Redigeraren är den som `$EDITOR` pekar på, så välj Neovim (eller en annan terminalredigerare) under _Inställningar > Standardval > Editor_ först; Plain, standardvalet vid nya installationer, öppnas i sitt eget fönster i stället för i panelen.

Så `tdl c` skulle starta detta (eller bara `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

Du kan också starta en andra agent med `tdl c cx` (opencode + claude) (eller bara `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

Det finns också `tds`, som startar en fyrvägs kvadrat med Neovim uppe till vänster, en live-bevakare av diffar uppe till höger, en terminal nere till vänster och opencode nere till höger. Den kräver Hunk från _Installera > CLI_ och OpenCode från _Installera > AI > CLI_.

Du kan också starta den här layoutkonfigurationen för varje underkatalog i den aktuella katalogen med `tdlm [agent]`, och sedan navigera med `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Slutligen kan du starta en svärm av agenter med `tsl [panes] [command]`. Så `tsl 4 c` ger dig ett rutnät med fyra opencode-agenter:

 ![tmux-tsl](images/tmux-tsl.webp)
