# Terminál

A [Foot](https://codeberg.org/dnkl/foot) az Omarchy alapértelmezett terminálja. Gyors, könnyűsúlyú, és még a régi számítógépekkel is kompatibilis. Nem támogat azonban natív füleket és felosztásokat.

Ha Tmuxot használsz, lehet, hogy ez nem zavar, de ha nem, akkor az _Alacritty_, a _Ghostty_ és a _Kitty_ is teljes mértékben támogatott opció. Válaszd ki a neked megfelelőt az Omarchy menüben az _Install > Terminal_ alatt.

Új terminált a `Super + Return` billentyűkombinációval indíthatsz. (Ez a billentyűkötés automatikusan arra a Terminálra mutat, amelyet az _Install > Terminal_ menüponton keresztül telepítettél, és a telepített terminálok között a _Setup > Defaults > Terminal_ alatt válthatsz.)

## Tmux

A Tmux konzisztens, programozható felületet biztosít a panelekhez, az ablakokhoz (más néven fülekhez) és a folytatható munkamenetekhez, függetlenül attól, melyik terminált használod. Még távoli gépeken is működik, így amikor SSH-n keresztül csatlakozol egy szerverhez, ugyanazt a megközelítést használhatod.

A `Super + Alt + Return` egy friss terminálban nyitja meg a Tmuxot. Első alkalommal egy Work nevű munkamenetet indít; mivel a Tmux perzisztens folyamat, a terminál bezárása nem szünteti meg azt, és ugyanez a gyorsbillentyű egyenesen visszadob bele. Nyomd meg a `Ctrl + Space` (ez az úgynevezett prefix billentyű), majd az `s` billentyűt az összes aktív munkameneted megtekintéséhez.

Az Omarchy ergonomikusan optimalizált Tmux-konfigurációval érkezik, amelyhez rengeteg billentyűkötést kell megtanulni, ezért tartsd kéznél [a puskát](07-hotkeys.md#tmux).

## Tmux elrendezési függvények

Mivel a Tmux programozható, függvényekkel hozhatunk létre elrendezéseket. Az Omarchy négy különböző függvényt tartalmaz a gyakori fejlesztői elrendezésekhez.

A `tdl [agent]` egy három részre osztott, IDE-szerű felületet indít, a szerkesztőddel a bal oldalon, az általad választott AI-agenttel a jobb oldalon (például `c` az opencode esetén, `cx` a Claude esetén vagy `codex` az OpenAI esetén), alul pedig egy terminállal. A szerkesztő az, amire a `$EDITOR` mutat, ezért először válaszd ki a Neovimot (vagy egy másik terminálos szerkesztőt) a _Setup > Defaults > Editor_ alatt; a Plain, amely az új telepítéseknél az alapértelmezett, a panel helyett a saját ablakában nyílik meg.

Tehát a `tdl c` ezt indítaná (vagy egyszerűen az `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

Második agentet is indíthatsz a `tdl c cx` paranccsal (opencode + claude) (vagy egyszerűen az `icx` paranccsal):

 ![tmux-tdl2](images/tmux-tdl2.webp)

Létezik a `tds` is, amely egy négy részre osztott négyzetet indít, balra fent a Neovimmal, jobbra fent egy élő diff-figyelővel, balra lent egy terminállal, jobbra lent pedig az opencode-dal. Ehhez a Hunk alkalmazásra van szükség az _Install > CLI_ alól, valamint az OpenCode alkalmazásra az _Install > AI > CLI_ alól.

Ezt az elrendezés-konfigurációt az aktuális könyvtár minden egyes alkönyvtárához is elindíthatod a `tdlm [agent]` használatával, majd az `alt + 1/2/3/4/5/...` segítségével navigálhatsz:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Végül agentek raját is indíthatod a `tsl [panes] [command]` használatával. A `tsl 4 c` például egy négy részre osztott rácsot ad opencode-agentekből:

 ![tmux-tsl](images/tmux-tsl.webp)
