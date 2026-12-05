# Skjáhermir

[Foot](https://codeberg.org/dnkl/foot) er sjálfgefni skjáhermirinn fyrir Omarchy. Hann er hraður, léttur og samhæfur jafnvel gömlum tölvum. Hann styður hins vegar ekki innbyggða flipa eða skiptingar.

Ef þú notar Tmux skiptir þetta þig kannski ekki máli, en ef ekki, styðjum við líka að fullu _Alacritty_, _Ghostty_ og _Kitty_ sem valkosti. Veldu það sem þú vilt frekar undir _Install > Terminal_ í Omarchy-valmyndinni.

Þú opnar nýjan skjáhermi með `Super + Return`. (Þessi lyklabinding vísar sjálfkrafa á þann skjáhermi sem þú hefur sett upp í gegnum _Install > Terminal_, og þú getur skipt á milli uppsettra skjáherma undir _Setup > Defaults > Terminal_.)

## Tmux

Tmux býður upp á samræmt, forritanlegt viðmót fyrir rúður, glugga (þ.e. flipa) og lotur sem hægt er að halda áfram með, óháð skjáherminum þínum. Hann virkar meira að segja á fjartengdum vélum, svo þegar þú tengist með SSH inn á netþjón geturðu notað sömu aðferð.

`Super + Alt + Return` opnar Tmux í nýjum skjáhermi. Í fyrsta skipti ræsir hann lotu sem heitir Work; vegna þess að Tmux er viðvarandi ferli lýkur það henni ekki að loka skjáherminum, og sami flýtilykill setur þig beint aftur inn í hana. Ýttu á `Ctrl + Space` (kallaður forskeytislykillinn) og síðan `s` til að sjá allar virkar lotur þínar.

Omarchy fylgir vinnuvistfræðilega fínstillt Tmux-uppsetning, sem hefur mikið af lyklabindingum að læra, svo hafðu [svindlblaðið við höndina](07-hotkeys.md#tmux).

## Föll fyrir Tmux-uppsetningu

Vegna þess að Tmux er forritanlegur getum við notað föll til að búa til uppsetningar. Omarchy fylgja fjögur mismunandi föll fyrir algengar uppsetningar fyrir þróunaraðila.

`tdl [agent]` ræsir þrískipt IDE-líkt viðmót með ritilinn þinn til vinstri, valinn gervigreindarumboðsmann þinn til hægri (eins og `c` fyrir opencode eða `cx` fyrir Claude eða `codex` fyrir OpenAI) og síðan skjáhermi neðst. Ritillinn er sá sem `$EDITOR` bendir á, svo veldu Neovim (eða annan skjáhermiritil) undir _Setup > Defaults > Editor_ fyrst; Plain, sem er sjálfgefið í nýjum uppsetningum, opnast í eigin glugga í stað rúðunnar.

Svo `tdl c` myndi ræsa þetta (eða bara `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

Þú getur líka ræst annan umboðsmann með `tdl c cx` (opencode + claude) (eða bara `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

Það er líka til `tds`, sem ræsir ferningslaga fjórskiptingu með Neovim efst til vinstri, lifandi mismunavaktara efst til hægri, skjáhermi neðst til vinstri og opencode neðst til hægri. Það þarf Hunk frá _Install > CLI_ og OpenCode frá _Install > AI > CLI_.

Þú getur líka ræst þessa uppsetningu fyrir hverja undirmöppu í núverandi möppu með `tdlm [agent]` og síðan flakkað með `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Að lokum geturðu ræst sveim af umboðsmönnum með `tsl [panes] [command]`. Svo `tsl 4 c` gefur þér fjórskipt rist af opencode-umboðsmönnum:

 ![tmux-tsl](images/tmux-tsl.webp)
