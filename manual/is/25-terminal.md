# Skjáhermir

Skjáhermirinn er þar sem þú slærð inn skipanir, og í Omarchy munt þú nota hann mikið. Þú ræsir nýjan með `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) er sjálfgefni skjáhermirinn í Omarchy. Hann er hraður, léttur og samhæfur jafnvel við gamlar tölvur. Hann styður hins vegar ekki innbyggða flipa eða skiptingar.

Ef þú notar [Tmux](#tmux) gæti þér verið sama, en ef ekki styður Omarchy einnig _Alacritty_, _Ghostty_ og _Kitty_ að fullu sem valkosti. Veldu það sem þú kýst undir _Setja upp > Skjáhermir_ í Omarchy-valmyndinni. `Super + Return` mun sjálfkrafa benda á þann skjáhermi sem þú hefur sett upp á þann hátt, og þú getur skipt á milli uppsettra skjáherma undir _Uppsetning > Sjálfgefið > Skjáhermir_.

## Tmux

Tmux skiptir einum skjáhermi í rúður og glugga (einnig kallað flipa) og heldur þeim gangandi í lotu eftir að þú lokar skjáherminum. Það virkar eins óháð skjáherminum þínum, og jafnvel á fjartengdum vélum, svo þegar þú tengist netþjóni með SSH geturðu notað sömu aðferð.

`Super + Alt + Return` opnar Tmux í nýjum skjáhermi. Í fyrsta skipti byrjar það lotu sem heitir Work. Að loka þeim skjáhermi endar ekki lotuna, og sami flýtilykill færir þig beint aftur inn í hana.

Flestir Tmux-flýtilyklar byrja á forskeytislyklinum: ýttu á `Ctrl + Space`, slepptu og ýttu síðan á næsta lykil. Svo `Ctrl + Space` og síðan `s` sýnir allar virkar lotur þínar.

Omarchy kemur með vinnuvistfræðilega fínstillta Tmux-stillingu, sem hefur marga flýtilykla að læra, svo hafðu [yfirlitsblaðið við hendina](10-hotkeys.md#tmux) (`Super + Alt + K` sýnir það á skjánum).

## Tmux-uppsetningaraðgerðir

Vegna þess að Tmux er forritanlegt getur ein skipun byggt heila uppsetningu. Omarchy kemur með fjórar aðgerðir fyrir algengar uppsetningar fyrir forritara. Keyrðu þær inni í Tmux-lotu. Stutti listinn er í [skeljaraðgerðum](28-shell-functions.md#dev-layouts).

`tdl [agent]` ræsir þrískipt IDE-líkt viðmót með ritilinn þinn til vinstri, valinn [AI-umboðsmann](32-ai.md) til hægri (eins og `c` fyrir opencode eða `cx` fyrir Claude eða `codex` fyrir OpenAI), og síðan skjáhermi neðst.

Ritillinn er það sem `$EDITOR` bendir á, svo veldu Neovim (eða annan skjáhermisritil) undir _Uppsetning > Sjálfgefið > Ritill_ fyrst. Plain, sjálfgefni kosturinn í nýjum uppsetningum, opnast í eigin glugga í stað rúðunnar.

Svo `tdl c` myndi ræsa þetta (eða bara `ic`):

![tdl-uppsetningin: ritill til vinstri, umboðsmaður til hægri og skjáhermir neðst](images/tmux-tdl.webp)

Þú getur líka ræst annan umboðsmann með `tdl c cx` (opencode + claude) (eða bara `icx`):

![tdl-uppsetningin með tvo umboðsmenn staflað til hægri](images/tmux-tdl2.webp)

Það er líka `tds`, sem ræsir fjórskiptan ferning með Neovim efst til vinstri, breytingavaktara í beinni efst til hægri, skjáhermi neðst til vinstri og opencode neðst til hægri. Það þarf Hunk úr _Setja upp > CLI_ og OpenCode úr _Setja upp > AI > CLI_.

Þú getur líka ræst þessa uppsetningarstillingu fyrir hverja undirmöppu í núverandi möppu með `tdlm [agent]`, og síðan farið á milli með `Alt + 1/2/3/4/5/...`:

![tdlm-uppsetningin með einn tmux-glugga fyrir hverja verkefnamöppu](images/tmux-tdlm.webp)

Að lokum getur þú ræst sveim af umboðsmönnum með `tsl [panes] [command]`. Svo `tsl 4 c` gefur þér fjórskipta grind af opencode-umboðsmönnum:

![tsl-uppsetningin með fjóra umboðsmenn í grind](images/tmux-tsl.webp)
