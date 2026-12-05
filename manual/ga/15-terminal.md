# Teirminéal

Is é [Foot](https://codeberg.org/dnkl/foot) an teirminéal réamhshocraithe do Omarchy. Tá sé tapa, éadrom, agus comhoiriúnach fiú le ríomhairí sean. Ní thacaíonn sé, áfach, le cluaisíní ná le scoilteanna dúchasacha.

Má úsáideann tú Tmux, b'fhéidir nach miste leat é, ach mura n-úsáideann, tacaímid go hiomlán le _Alacritty_, _Ghostty_, agus _Kitty_ mar roghanna freisin. Roghnaigh an ceann is fearr leat faoi _Suiteáil > Teirminéal_ i roghchlár Omarchy.

Tosaíonn tú teirminéal nua le `Super + Return`. (Díreoidh an ceangal seo go huathoibríoch chuig cibé Teirminéal atá suiteáilte agat trí _Suiteáil > Teirminéal_, agus is féidir leat aistriú idir teirminéil shuiteáilte faoi _Socrú > Réamhshocruithe > Teirminéal_.)

## Tmux

Cuireann Tmux comhéadan comhsheasmhach, in-ríomhchláraithe ar fáil do phánaí, d'fhuinneoga (ar a dtugtar cluaisíní freisin), agus do sheisiúin is féidir a atosú, beag beann ar do theirminéal. Oibríonn sé fiú ar óstaigh iargúlta, mar sin nuair a bhíonn tú ag SSH-áil isteach i bhfreastalaí, is féidir leat an cur chuige céanna a úsáid.

Osclaíonn `Super + Alt + Return` Tmux i dteirminéal úr. An chéad uair, tosaíonn sé seisiún darbh ainm Work; toisc gur próiseas leanúnach é Tmux, ní chuireann dúnadh an teirminéil sin deireadh leis, agus tugann an t-aicearra céanna ar ais isteach ann tú láithreach. Brúigh `Ctrl + Space` (ar a dtugtar an eochair réimíre) ansin `s` chun do sheisiúin ghníomhacha go léir a fheiceáil.

Tagann cumraíocht Tmux atá optamaithe go heirgeanamaíoch le Omarchy, a bhfuil go leor ceangal eochrach le foghlaim inti, mar sin coinnigh [an bhileog tagartha gar duit](07-hotkeys.md#tmux).

## Feidhmeanna leagan amach Tmux

Toisc go bhfuil Tmux in-ríomhchláraithe, is féidir linn feidhmeanna a úsáid chun leaganacha amach a chruthú. Tagann ceithre fheidhm dhifriúla le Omarchy do leaganacha amach coitianta forbróra.

Tosaíonn `tdl [agent]` comhéadan trí-bhealach scoilte atá cosúil le IDE agus d'eagarthóir ar chlé, an gníomhaire AI is rogha leat ar dheis (mar `c` do opencode nó `cx` do Claude nó `codex` do OpenAI), agus teirminéal ag an mbun ansin. Is é an t-eagarthóir cibé rud a díríonn `$EDITOR` chuige, mar sin roghnaigh Neovim (nó eagarthóir teirminéil eile) faoi _Socrú > Réamhshocruithe > Eagarthóir_ ar dtús; osclaíonn Plain, an réamhshocrú ar shuiteálacha nua, ina fhuinneog féin in ionad an phána.

Mar sin thosódh `tdl c` é seo (nó `ic` amháin):

 ![tmux-tdl](images/tmux-tdl.webp)

Is féidir leat an dara gníomhaire a thosú freisin le `tdl c cx` (opencode + claude) (nó `icx` amháin):

 ![tmux-tdl2](images/tmux-tdl2.webp)

Tá `tds` ann freisin, a thosaíonn cearnóg ceithre-bhealach le Neovim ag barr ar chlé, faireoir difríochta beo ag barr ar dheis, teirminéal ag bun ar chlé, agus opencode ag bun ar dheis. Teastaíonn Hunk uaidh ó _Suiteáil > CLI_ agus OpenCode ó _Suiteáil > AI > CLI_.

Is féidir leat an chumraíocht leagan amach seo a thosú freisin do gach fochomhadlann sa chomhadlann reatha le `tdlm [agent]`, ansin nascleanúint a dhéanamh le `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Ar deireadh, is féidir leat scata gníomhairí a thosú le `tsl [panes] [command]`. Mar sin tabharfaidh `tsl 4 c` greille ceithre-bhealach de ghníomhairí opencode duit:

 ![tmux-tsl](images/tmux-tsl.webp)
