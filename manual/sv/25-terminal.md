# Terminalen

Terminalen är där du skriver kommandon, och i Omarchy kommer du att använda den mycket. Du startar en ny med `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) är standardterminalen för Omarchy. Den är snabb, lättviktig och kompatibel med även gamla datorer. Den har dock inte stöd för inbyggda flikar eller delningar.

Om du använder [Tmux](#tmux) kanske du inte bryr dig, men om du inte gör det stöder Omarchy även _Alacritty_, _Ghostty_ och _Kitty_ fullt ut som alternativ. Välj det du föredrar under _Install > Terminal_ i Omarchy-menyn. `Super + Return` pekar automatiskt på den terminal du har installerat på det sättet, och du kan växla mellan installerade terminaler under _Setup > Defaults > Terminal_.

## Tmux

Tmux delar upp en terminal i rutor och fönster (även kallade flikar) och håller dem igång i en session efter att du har stängt terminalen. Det fungerar likadant oavsett vilken terminal du använder, och även på fjärrvärdar, så när du SSH:ar in på en server kan du använda samma tillvägagångssätt.

`Super + Alt + Return` öppnar Tmux i en ny terminal. Första gången startar det en session som heter Work. Att stänga den terminalen avslutar inte sessionen, och samma snabbtangent tar dig rakt tillbaka in i den.

De flesta snabbtangenter i Tmux börjar med prefixtangenten: tryck på `Ctrl + Space`, släpp och tryck sedan på nästa tangent. Så `Ctrl + Space` och sedan `s` visar alla dina aktiva sessioner.

Omarchy levereras med en ergonomiskt optimerad Tmux-konfiguration, som har många snabbtangenter att lära sig, så ha [fusklappen till hands](10-hotkeys.md#tmux) (`Super + Alt + K` visar den på skärmen).

## Layoutfunktioner i Tmux

Eftersom Tmux är programmerbar kan ett enda kommando bygga en hel layout. Omarchy levereras med fyra funktioner för vanliga utvecklarlayouter. Kör dem inifrån en Tmux-session. Den korta listan finns i [skalfunktioner](28-shell-functions.md#dev-layouts).

`tdl [agent]` startar ett IDE-liknande gränssnitt uppdelat i tre delar med din redigerare till vänster, din valda [AI-agent](32-ai.md) till höger (som `c` för opencode eller `cx` för Claude eller `codex` för OpenAI) och sedan en terminal längst ner.

Redigeraren är den som `$EDITOR` pekar på, så välj Neovim (eller en annan terminalredigerare) under _Setup > Defaults > Editor_ först. Plain, som är standard på nya installationer, öppnas i sitt eget fönster i stället för i rutan.

Så `tdl c` skulle starta det här (eller bara `ic`):

![tdl-layouten: redigerare till vänster, en agent till höger och en terminal längs undersidan](images/tmux-tdl.webp)

Du kan också starta en andra agent med `tdl c cx` (opencode + claude) (eller bara `icx`):

![tdl-layouten med två agenter staplade till höger](images/tmux-tdl2.webp)

Det finns också `tds`, som startar en fyrkant uppdelad i fyra delar med Neovim uppe till vänster, en live-bevakare för diff uppe till höger, en terminal nere till vänster och opencode nere till höger. Den kräver Hunk från _Install > CLI_ och OpenCode från _Install > AI > CLI_.

Du kan också starta den här layoutkonfigurationen för varje underkatalog i den aktuella katalogen med `tdlm [agent]` och sedan navigera med `Alt + 1/2/3/4/5/...`:

![tdlm-layouten med ett tmux-fönster per projektmapp](images/tmux-tdlm.webp)

Slutligen kan du starta en svärm av agenter med `tsl [panes] [command]`. Så `tsl 4 c` ger dig ett rutnät med fyra opencode-agenter:

![tsl-layouten med fyra agenter i ett rutnät](images/tmux-tsl.webp)
