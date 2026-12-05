# Terminal

[Foot](https://codeberg.org/dnkl/foot) is de standaardterminal voor Omarchy. Hij is snel, lichtgewicht en compatibel met zelfs oude computers. Hij ondersteunt echter geen native tabs of splits.

Als je Tmux gebruikt, vind je dat misschien niet erg, maar zo niet, dan ondersteunen we ook volledig _Alacritty_, _Ghostty_ en _Kitty_ als opties. Kies je voorkeur onder _Install > Terminal_ in het Omarchy-menu.

Je start een nieuwe terminal met `Super + Return`. (Deze toetsencombinatie wijst automatisch naar de Terminal die je hebt geïnstalleerd via _Install > Terminal_, en je kunt wisselen tussen geïnstalleerde terminals onder _Setup > Defaults > Terminal_.)

## Tmux

Tmux biedt een consistente, programmeerbare interface voor panes, windows (ook wel tabs genoemd) en hervatbare sessies, ongeacht je terminal. Het werkt zelfs op remote hosts, dus wanneer je via SSH inlogt op een server, kun je dezelfde aanpak gebruiken.

`Super + Alt + Return` opent Tmux in een nieuwe terminal. De eerste keer start het een sessie genaamd Work; omdat Tmux een persistent proces is, beëindigt het sluiten van die terminal de sessie niet, en met dezelfde sneltoets val je er direct weer in terug. Druk op `Ctrl + Space` (de prefix key genoemd) en daarna op `s` om al je actieve sessies te zien.

Omarchy wordt geleverd met een ergonomisch geoptimaliseerde Tmux-configuratie, die een heleboel keybindings heeft om te leren, dus houd [het spiekbriefje bij de hand](07-hotkeys.md#tmux).

## Tmux-layoutfuncties

Omdat Tmux programmeerbaar is, kunnen we functies gebruiken om layouts te maken. Omarchy wordt geleverd met vier verschillende functies voor veelgebruikte ontwikkelaarslayouts.

`tdl [agent]` start een in drieën gesplitste IDE-achtige interface met je editor aan de linkerkant, je gekozen AI-agent aan de rechterkant (zoals `c` voor opencode of `cx` voor Claude of `codex` voor OpenAI), en vervolgens een terminal aan de onderkant. De editor is datgene waarnaar `$EDITOR` wijst, dus kies eerst Neovim (of een andere terminaleditor) onder _Setup > Defaults > Editor_; Plain, de standaard op nieuwe installaties, opent in een eigen venster in plaats van in de pane.

Dus `tdl c` zou dit starten (of gewoon `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

Je kunt ook een tweede agent starten met `tdl c cx` (opencode + claude) (of gewoon `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

Er is ook `tds`, dat een vierkant in vieren start met Neovim linksboven, een live diff watcher rechtsboven, een terminal linksonder en opencode rechtsonder. Hiervoor heb je Hunk nodig uit _Install > CLI_ en OpenCode uit _Install > AI > CLI_.

Je kunt deze layoutconfiguratie ook starten voor elke submap in de huidige map met `tdlm [agent]`, en vervolgens navigeren met `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Tot slot kun je een zwerm agents starten met `tsl [panes] [command]`. Dus `tsl 4 c` geeft je een raster van vier opencode-agents:

 ![tmux-tsl](images/tmux-tsl.webp)
