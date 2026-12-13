# Terminal

De terminal is waar je commando's typt, en in Omarchy zul je hem veel gebruiken. Je start een nieuwe met `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) is de standaardterminal voor Omarchy. Hij is snel, lichtgewicht en compatibel met zelfs oude computers. Hij ondersteunt echter geen native tabbladen of splitsingen.

Als je [Tmux](#tmux) gebruikt, vind je dat misschien niet erg, maar zo niet, dan ondersteunt Omarchy ook _Alacritty_, _Ghostty_ en _Kitty_ volledig als opties. Kies je voorkeur onder _Install > Terminal_ in het Omarchy-menu. `Super + Return` wijst automatisch naar de terminal die je op die manier hebt geïnstalleerd, en je kunt wisselen tussen geïnstalleerde terminals onder _Setup > Defaults > Terminal_.

## Tmux

Tmux splitst één terminal in panelen en vensters (ook wel tabbladen) en houdt ze in een sessie draaiende nadat je de terminal hebt gesloten. Het werkt hetzelfde, ongeacht je terminal, en zelfs op externe hosts, dus als je via SSH op een server inlogt, kun je dezelfde aanpak gebruiken.

`Super + Alt + Return` opent Tmux in een nieuwe terminal. De eerste keer start het een sessie genaamd Work. Die terminal sluiten beëindigt de sessie niet, en met dezelfde sneltoets val je er meteen weer in terug.

De meeste Tmux-sneltoetsen beginnen met de prefix-toets: druk op `Ctrl + Space`, laat los en druk dan op de volgende toets. Dus `Ctrl + Space` en dan `s` toont al je actieve sessies.

Omarchy wordt geleverd met een ergonomisch geoptimaliseerde Tmux-configuratie, met een heleboel sneltoetsen om te leren, dus houd [de cheatsheet bij de hand](10-hotkeys.md#tmux) (`Super + Alt + K` toont hem op het scherm).

## Tmux-layoutfuncties

Omdat Tmux programmeerbaar is, kan één enkel commando een hele layout opbouwen. Omarchy wordt geleverd met vier functies voor veelgebruikte ontwikkelaarslayouts. Voer ze uit binnen een Tmux-sessie. De korte lijst staat bij [shellfuncties](28-shell-functions.md#dev-layouts).

`tdl [agent]` start een in drieën gesplitste, IDE-achtige interface met je editor links, je gekozen [AI agent](32-ai.md) rechts (zoals `c` voor opencode of `cx` voor Claude of `codex` voor OpenAI), en dan een terminal onderaan.

De editor is waar `$EDITOR` naar wijst, dus kies eerst Neovim (of een andere terminaleditor) onder _Setup > Defaults > Editor_. Plain, de standaard op nieuwe installaties, opent in een eigen venster in plaats van in het paneel.

Dus `tdl c` zou dit starten (of gewoon `ic`):

![De tdl-layout: editor links, een agent rechts en een terminal onderlangs](images/tmux-tdl.webp)

Je kunt ook een tweede agent starten met `tdl c cx` (opencode + claude) (of gewoon `icx`):

![De tdl-layout met twee agents rechts op elkaar gestapeld](images/tmux-tdl2.webp)

Er is ook `tds`, dat een vierkant in vieren start met Neovim linksboven, een live diff-watcher rechtsboven, een terminal linksonder en opencode rechtsonder. Daarvoor heb je Hunk nodig uit _Install > CLI_ en OpenCode uit _Install > AI > CLI_.

Je kunt deze layoutconfiguratie ook starten voor elke submap in de huidige map met `tdlm [agent]`, en vervolgens navigeren met `Alt + 1/2/3/4/5/...`:

![De tdlm-layout met één tmux-venster per projectmap](images/tmux-tdlm.webp)

Ten slotte kun je een zwerm agents starten met `tsl [panes] [command]`. Dus `tsl 4 c` geeft je een raster van vier opencode-agents:

![De tsl-layout met vier agents in een raster](images/tmux-tsl.webp)
