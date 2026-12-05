# Terminali

[Foot](https://codeberg.org/dnkl/foot) ndiyo terminali chaguo-msingi ya Omarchy. Ni ya haraka, nyepesi, na inafanya kazi hata kwenye kompyuta za zamani. Hata hivyo, haitumii vichupo wala migawanyiko ya asili.

Kama unatumia Tmux, huenda usijali, lakini kama hutumii, tunatumia kikamilifu _Alacritty_, _Ghostty_, na _Kitty_ pia kama chaguo. Chagua unachopendelea chini ya _Install > Terminal_ katika menyu ya Omarchy.

Unaanzisha terminali mpya kwa kutumia `Super + Return`. (Kiunganishi hiki kitaelekeza kiotomatiki kwenye Terminali yoyote uliyoisakinisha kupitia _Install > Terminal_, na unaweza kubadilisha kati ya terminali zilizosakinishwa chini ya _Setup > Defaults > Terminal_.)

## Tmux

Tmux hutoa kiolesura thabiti, kinachoweza kupangiliwa kwa paneli, madirisha (yanayojulikana pia kama vichupo), na vipindi vinavyoweza kuendelezwa bila kujali terminali yako. Inafanya kazi hata kwenye seva za mbali, kwa hivyo unapounganisha kupitia SSH kwenye seva, unaweza kutumia mbinu hiyo hiyo.

`Super + Alt + Return` hufungua Tmux katika terminali mpya. Mara ya kwanza, huanzisha kipindi kinachoitwa Work; kwa sababu Tmux ni mchakato endelevu, kufunga terminali hiyo hakikimalizi, na hotkey hiyo hiyo inakurudisha moja kwa moja ndani yake. Bonyeza `Ctrl + Space` (inayoitwa kitufe cha kiambishi awali) kisha `s` ili kuona vipindi vyako vyote vinavyofanya kazi.

Omarchy inakuja na usanidi wa Tmux ulioboreshwa kwa ergonomia, ambao una viunganishi vingi vya vitufe vya kujifunza, kwa hivyo weka [karatasi ya udanganyifu karibu](07-hotkeys.md#tmux).

## Vitendakazi vya mpangilio wa Tmux

Kwa sababu Tmux inaweza kupangiliwa, tunaweza kutumia vitendakazi kuunda mipangilio. Omarchy inakuja na vitendakazi vinne tofauti kwa mipangilio ya kawaida ya wasanidi programu.

`tdl [agent]` huanzisha kiolesura cha mgawanyiko wa njia tatu kinachofanana na IDE chenye kihariri chako upande wa kushoto, wakala wako wa AI uliyemchagua upande wa kulia (kama `c` kwa opencode au `cx` kwa Claude au `codex` kwa OpenAI), na kisha terminali chini. Kihariri ni chochote `$EDITOR` kinachoelekeza, kwa hivyo chagua Neovim (au kihariri kingine cha terminali) chini ya _Setup > Defaults > Editor_ kwanza; Plain, ambayo ni chaguo-msingi kwenye usakinishaji mpya, hufunguka katika dirisha lake badala ya paneli.

Kwa hivyo `tdl c` ingeanzisha hii (au `ic` tu):

 ![tmux-tdl](images/tmux-tdl.webp)

Unaweza pia kuanzisha wakala wa pili kwa `tdl c cx` (opencode + claude) (au `icx` tu):

 ![tmux-tdl2](images/tmux-tdl2.webp)

Kuna pia `tds`, ambayo huanzisha mraba wa njia nne wenye Neovim juu kushoto, kitazamaji cha tofauti cha moja kwa moja juu kulia, terminali chini kushoto, na opencode chini kulia. Inahitaji Hunk kutoka _Install > CLI_ na OpenCode kutoka _Install > AI > CLI_.

Unaweza pia kuanzisha usanidi huu wa mpangilio kwa kila saraka ndogo katika saraka ya sasa kwa kutumia `tdlm [agent]`, kisha pitia kwa kutumia `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Mwishowe, unaweza kuanzisha kundi la mawakala kwa kutumia `tsl [panes] [command]`. Kwa hivyo `tsl 4 c` itakupa gridi ya njia nne ya mawakala wa opencode:

 ![tmux-tsl](images/tmux-tsl.webp)
