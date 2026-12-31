# Teirminéal

Is sa teirminéal a chlóscríobhann tú orduithe, agus in Omarchy úsáidfidh tú go leor é. Tosóidh tú ceann nua le `Super + Return`.

Is é [Foot](https://codeberg.org/dnkl/foot) an teirminéal réamhshocraithe do Omarchy. Tá sé tapa, éadrom, agus comhoiriúnach fiú le ríomhairí sean. Ní thacaíonn sé, áfach, le cluaisíní ná scoilteanna dúchasacha.

Má úsáideann tú [Tmux](#tmux), b'fhéidir nach miste leat, ach mura n-úsáideann, tacaíonn Omarchy go hiomlán le _Alacritty_, _Ghostty_, agus _Kitty_ mar roghanna freisin. Roghnaigh an ceann is fearr leat faoi _Install > Terminal_ i roghchlár Omarchy. Dhíríonn `Super + Return` go huathoibríoch ar cibé teirminéal atá suiteáilte agat ar an mbealach sin, agus is féidir leat aistriú idir teirminéil suiteáilte faoi _Setup > Defaults > Terminal_.

## Tmux

Roinneann Tmux teirminéal amháin ina phánaí agus ina fhuinneoga (aka cluaisíní), agus coinníonn sé ar siúl iad i seisiún tar éis duit an teirminéal a dhúnadh. Oibríonn sé mar an gcéanna is cuma cén teirminéal atá agat, agus fiú ar óstáin iargúlta, mar sin nuair a bhíonn tú ag SSH-áil isteach i bhfreastalaí, is féidir leat an cur chuige céanna a úsáid.

Osclaíonn `Super + Alt + Return` Tmux i dteirminéal úr. An chéad uair, tosaíonn sé seisiún darb ainm Work. Ní chuireann dúnadh an teirminéil sin deireadh leis an seisiún, agus cuireann an eochair aicsin chéanna ar ais ann tú láithreach.

Tosaíonn formhór eochracha aicsin Tmux leis an réimír-eochair: brúigh `Ctrl + Space`, lig uait, ansin brúigh an chéad eochair eile. Mar sin taispeánann `Ctrl + Space` ansin `s` do sheisiúin ghníomhacha go léir.

Tagann Omarchy le cumraíocht Tmux atá optamaithe go heirgeanamaíoch, a bhfuil go leor eochracha aicsin le foghlaim inti, mar sin coinnigh [an bhileog tagartha gar duit](10-hotkeys.md#tmux) (`Super + Alt + K` a thaispeánann ar an scáileán í).

## Feidhmeanna leagan amach Tmux

Toisc go bhfuil Tmux in-ríomhchláraithe, is féidir le hordú amháin leagan amach iomlán a thógáil. Tagann Omarchy le ceithre fheidhm do leaganacha amach coitianta forbróra. Rith iad taobh istigh de sheisiún Tmux. Tá an liosta gearr in [feidhmeanna shell](28-shell-functions.md#dev-layouts).

Tosaíonn `tdl [agent]` comhéadan trí-bhealach scoilte cosúil le IDE le d'eagarthóir ar chlé, do [ghníomhaire AI](32-ai.md) roghnaithe ar dheis (mar `c` do opencode nó `cx` do Claude nó `codex` do OpenAI), agus ansin teirminéal ag bun.

Is é an t-eagarthóir cibé rud a dhíríonn `$EDITOR` air, mar sin roghnaigh Neovim (nó eagarthóir teirminéil eile) faoi _Setup > Defaults > Editor_ ar dtús. Osclaíonn Plain, an réamhshocrú ar shuiteálacha nua, ina fhuinneog féin in ionad an phána.

Mar sin thosódh `tdl c` é seo (nó `ic` amháin):

![Leagan amach tdl: eagarthóir ar chlé, gníomhaire ar dheis, agus teirminéal feadh an bhun](images/tmux-tdl.webp)

Is féidir leat an dara gníomhaire a thosú freisin le `tdl c cx` (opencode + claude) (nó `icx` amháin):

![Leagan amach tdl le dhá ghníomhaire chruachta ar dheis](images/tmux-tdl2.webp)

Tá `tds` ann freisin, a thosaíonn cearnóg ceithre-bhealach le Neovim ar bharr ar chlé, faireoir beo difríochta ar bharr ar dheis, teirminéal ag bun ar chlé, agus opencode ag bun ar dheis. Teastaíonn Hunk uaidh ó _Install > CLI_ agus OpenCode ó _Install > AI > CLI_.

Is féidir leat an chumraíocht leagan amach seo a thosú freisin do gach fodhchomhadlann san eolaire reatha ag úsáid `tdlm [agent]`, ansin nascleanúint a dhéanamh ag úsáid `Alt + 1/2/3/4/5/...`:

![Leagan amach tdlm le fuinneog tmux amháin in aghaidh gach fillteáin tionscadail](images/tmux-tdlm.webp)

Ar deireadh, is féidir leat scaoth gníomhairí a thosú ag úsáid `tsl [panes] [command]`. Mar sin tabharfaidh `tsl 4 c` greille ceithre-bhealach de ghníomhairí opencode duit:

![Leagan amach tsl le ceithre ghníomhaire i ngreille](images/tmux-tsl.webp)
