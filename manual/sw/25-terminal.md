# Terminali

Terminali ni mahali unapoandika amri, na katika Omarchy utaitumia sana. Unafungua mpya kwa kutumia `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) ni terminali chaguo-msingi ya Omarchy. Ni ya haraka, nyepesi, na inaoana hata na kompyuta za zamani. Hata hivyo, haiungi mkono vichupo wala migawanyiko asilia.

Ukitumia [Tmux](#tmux), huenda usijali, lakini usipoitumia, Omarchy inaunga mkono kikamilifu _Alacritty_, _Ghostty_, na _Kitty_ kama chaguo pia. Chagua unachopendelea chini ya _Install > Terminal_ katika menyu ya Omarchy. `Super + Return` itaelekeza kiotomatiki kwenye terminali yoyote uliyoisakinisha kwa njia hiyo, na unaweza kubadilisha kati ya terminali zilizosakinishwa chini ya _Setup > Defaults > Terminal_.

## Tmux

Tmux hugawanya terminali moja katika paneli na madirisha (yanayojulikana pia kama vichupo), na huviweka vikifanya kazi katika kikao baada ya kufunga terminali. Inafanya kazi vivyo hivyo bila kujali terminali yako, na hata kwenye wapangishaji wa mbali, kwa hiyo unapounganisha kupitia SSH kwenye seva, unaweza kutumia mbinu hiyo hiyo.

`Super + Alt + Return` hufungua Tmux katika terminali mpya. Mara ya kwanza, huanzisha kikao kiitwacho Work. Kufunga terminali hiyo hakimalizi kikao, na kitufe hicho hicho cha haraka kinakurejesha moja kwa moja ndani yake.

Vitufe vingi vya haraka vya Tmux huanza na kitufe cha kiambishi awali: bonyeza `Ctrl + Space`, achia, kisha bonyeza kitufe kinachofuata. Kwa hiyo `Ctrl + Space` kisha `s` huonyesha vikao vyako vyote vinavyofanya kazi.

Omarchy huja na usanidi wa Tmux ulioboreshwa kwa ergonomia, ambao una vitufe vingi vya haraka vya kujifunza, kwa hiyo weka [karatasi ya marejeleo ya haraka karibu](10-hotkeys.md#tmux) (`Super + Alt + K` huionyesha kwenye skrini).

## Vitendakazi vya mpangilio vya Tmux

Kwa sababu Tmux inaweza kupangiliwa kwa programu, amri moja inaweza kujenga mpangilio mzima. Omarchy huja na vitendakazi vinne vya mipangilio ya kawaida ya wasanidi. Viendeshe ndani ya kikao cha Tmux. Orodha fupi iko katika [vitendakazi vya shell](28-shell-functions.md#dev-layouts).

`tdl [agent]` huanzisha kiolesura kilichogawanywa kwa njia tatu kama IDE chenye kihariri chako upande wa kushoto, [wakala wa AI](32-ai.md) uliyemchagua upande wa kulia (kama `c` kwa opencode au `cx` kwa Claude au `codex` kwa OpenAI), na kisha terminali chini.

Kihariri ni chochote ambacho `$EDITOR` huelekeza, kwa hiyo chagua Neovim (au kihariri kingine cha terminali) chini ya _Setup > Defaults > Editor_ kwanza. Plain, ambayo ni chaguo-msingi kwenye usakinishaji mpya, hufunguka katika dirisha lake lenyewe badala ya paneli.

Kwa hiyo `tdl c` ingeanzisha hii (au `ic` tu):

![Mpangilio wa tdl: kihariri upande wa kushoto, wakala upande wa kulia, na terminali kando ya chini](images/tmux-tdl.webp)

Pia unaweza kuanzisha wakala wa pili kwa `tdl c cx` (opencode + claude) (au `icx` tu):

![Mpangilio wa tdl wenye mawakala wawili waliopangwa mmoja juu ya mwingine upande wa kulia](images/tmux-tdl2.webp)

Pia kuna `tds`, ambayo huanzisha mraba wa njia nne wenye Neovim juu kushoto, kifuatiliaji cha moja kwa moja cha diff juu kulia, terminali chini kushoto, na opencode chini kulia. Inahitaji Hunk kutoka _Install > CLI_ na OpenCode kutoka _Install > AI > CLI_.

Pia unaweza kuanzisha usanidi huu wa mpangilio kwa kila saraka ndogo katika saraka ya sasa kwa kutumia `tdlm [agent]`, kisha pitia kwa kutumia `Alt + 1/2/3/4/5/...`:

![Mpangilio wa tdlm wenye dirisha moja la Tmux kwa kila folda ya mradi](images/tmux-tdlm.webp)

Hatimaye, unaweza kuanzisha kundi la mawakala kwa kutumia `tsl [panes] [command]`. Kwa hiyo `tsl 4 c` itakupa gridi ya njia nne ya mawakala wa opencode:

![Mpangilio wa tsl wenye mawakala wanne katika gridi](images/tmux-tsl.webp)
