# Terminál

A terminál az, ahová parancsokat írsz be, és Omarchy alatt sokat fogod használni. Újat a `Super + Return` billentyűkombinációval indítasz.

[Foot](https://codeberg.org/dnkl/foot) az Omarchy alapértelmezett terminálja. Gyors, könnyűsúlyú, és még régi számítógépeken is működik. Natív lapokat vagy felosztásokat azonban nem támogat.

Ha [Tmux](#tmux)ot használsz, lehet, hogy ez nem zavar, de ha nem, az Omarchy teljes mértékben támogatja az _Alacritty_, _Ghostty_ és _Kitty_ terminálokat is opcióként. Válaszd ki a kedvencedet az Omarchy menüben az _Install > Terminal_ alatt. A `Super + Return` automatikusan arra a terminálra fog mutatni, amelyet így telepítettél, a telepített terminálok között pedig a _Setup > Defaults > Terminal_ alatt válthatsz.

## Tmux

A Tmux egyetlen terminált panelekre és ablakokra (más néven lapokra) oszt fel, és egy munkamenetben tovább futtatja őket azután is, hogy bezártad a terminált. Ugyanúgy működik termináltól függetlenül, sőt távoli gépeken is, így amikor SSH-val csatlakozol egy szerverhez, ugyanazt a módszert használhatod.

A `Super + Alt + Return` friss terminálban nyitja meg a Tmuxot. Első alkalommal egy Work nevű munkamenetet indít. A terminál bezárása nem zárja le a munkamenetet, és ugyanaz a gyorsbillentyű azonnal vissza is visz bele.

A legtöbb Tmux-gyorsbillentyű az előtagbillentyűvel kezdődik: nyomd le a `Ctrl + Space` billentyűket, engedd el őket, majd nyomd le a következő billentyűt. Tehát a `Ctrl + Space`, majd az `s` megmutatja az összes aktív munkamenetedet.

Az Omarchy ergonómiailag optimalizált Tmux-konfigurációval érkezik, amelyhez sok gyorsbillentyűt kell megtanulni, ezért tartsd kéznél [a puskát](10-hotkeys.md#tmux) (a `Super + Alt + K` megjeleníti a képernyőn).

## Tmux elrendezési függvények

Mivel a Tmux programozható, egyetlen parancs egy egész elrendezést fel tud építeni. Az Omarchy négy függvényt szállít a gyakori fejlesztői elrendezésekhez. Futtasd őket egy Tmux-munkameneten belül. A rövid lista a [shellfüggvények](28-shell-functions.md#dev-layouts) alatt található.

A `tdl [agent]` egy háromfelé osztott, IDE-szerű felületet indít, bal oldalon a szerkesztőddel, jobb oldalon a választott [AI-ügynököddel](32-ai.md) (például `c` az opencode-hoz, `cx` a Claude-hoz vagy `codex` az OpenAI-hoz), alul pedig egy terminállal.

A szerkesztő az, amire a `$EDITOR` mutat, ezért először válaszd ki a Neovimet (vagy egy másik terminálos szerkesztőt) a _Setup > Defaults > Editor_ alatt. A Plain, az új telepítéseken alapértelmezett, saját ablakban nyílik meg a panel helyett.

Tehát a `tdl c` ezt indítaná el (vagy egyszerűen az `ic`):

![A tdl elrendezés: szerkesztő bal oldalon, egy ügynök jobb oldalon, és egy terminál végig alul](images/tmux-tdl.webp)

Második ügynököt is indíthatsz a `tdl c cx` paranccsal (opencode + claude) (vagy egyszerűen az `icx` paranccsal):

![A tdl elrendezés két, egymás fölé rendezett ügynökkel jobb oldalon](images/tmux-tdl2.webp)

Ott van még a `tds` is, amely négyfelé osztott négyzetet indít: bal fent Neovim, jobb fent élő diff-figyelő, bal lent terminál, jobb lent opencode. Ehhez szükség van a Hunkra az _Install > CLI_ alól és az OpenCode-ra az _Install > AI > CLI_ alól.

Ezt az elrendezés-konfigurációt az aktuális könyvtár minden alkönyvtárához is elindíthatod a `tdlm [agent]` paranccsal, majd az `Alt + 1/2/3/4/5/...` billentyűkkel navigálhatsz:

![A tdlm elrendezés egy-egy tmux ablakkal minden projektmappához](images/tmux-tdlm.webp)

Végül ügynökrajt is indíthatsz a `tsl [panes] [command]` paranccsal. Tehát a `tsl 4 c` négyes rácsban négy opencode-ügynököt ad:

![A tsl elrendezés négy ügynökkel egy rácsban](images/tmux-tsl.webp)
