# Neovim

[Neovim](https://neovim.io/) ni kihariri cha maandishi kinachoendeshwa kwa kibodi kinachofanya kazi kwenye terminal. Si kihariri chaguo-msingi kwenye usakinishaji mpya (hicho ni [Plain](20-guis.md#plain)), lakini huja kikiwa kimesakinishwa na usanidi kamili, kifurushi cha `omarchy-nvim`, ambacho kimepangiliwa kwa upendo kuonyesha kilicho bora zaidi kinachowezekana moja kwa moja. Bila wewe kuandika hata mstari mmoja wa usanidi! Kimejengwa juu ya [LazyVim](https://www.lazyvim.org/), usambazaji wa programu-jalizi na usanidi wa Neovim. Ni kiboko.

Neovim ni utekelezaji wa kisasa wa [kihariri cha vi](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) kilichoundwa na Bill Joy tangu mwaka wa 1976. Ni kihariri cha modi ambapo modi ya kuingiza na modi ya amri zimetenganishwa, na ni kama nguvu ya ziada mara tu unapojifunza hata sehemu ndogo tu ya seti ya amri za vitufe yenye kina cha ajabu. Lakini pia ina mteremko mkali wa kujifunza!

## Kuanzisha Neovim

Kwa kawaida ni rahisi zaidi kuendesha Neovim kutoka kwenye terminal kwa kwenda kwenye saraka unayotaka kufanyia kazi na kuandika `n`. `n` ni jina mbadala la `nvim`, ambalo litafungua saraka ya sasa kwa chaguo-msingi. Unaweza kufungua faili moja kwa `n myfile.txt`.

`Super + Shift + N` huzindua kihariri chako chaguo-msingi, ambacho ni Plain kwenye usakinishaji mpya. Chagua Neovim chini ya _Setup > Defaults > Editor_ ili izindue Neovim badala yake.

## Kujifunza vim

Kama wewe ni mpya kabisa katika uhariri wa mtindo wa vim, ninapendekeza uangalie [mfululizo wa ThePrimeagen wa Vim As Your Editor](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) kwenye YouTube. Hiyo itakufundisha misingi. Fahamu tu kwamba tofauti na wahariri wa kawaida unaowafahamu zaidi, itakuchukua muda mrefu zaidi kupata umahiri wa msingi wa vim. Lakini mara tu unapoupata, faida yake pia ni kubwa zaidi.

Kama unataka kujifunza lugha ya msingi ya vim, nimeandika kuhusu [sintaksia ya sehemu tatu](https://world.hey.com/dhh/wonderful-vi-a1d034d3) na jinsi ya kufanya miondoko hiyo mikali ya mchanganyiko!

Neovim kimsingi inaweza kusanidiwa bila kikomo. Kama unataka kweli kuchanganyikiwa nayo, unaweza kuunda usanidi wako mwenyewe wa Neovim kutoka mwanzo. Kuna kozi nzuri kutoka kwa [Typecraft kuhusu kusanidi Neovim kutoka mwanzo](https://www.youtube.com/watch?v=zHTeCSVAFNY). Na [ThePrimeagen anayo pia](https://www.youtube.com/watch?v=w7i4amO_zaE).

## Misingi ya LazyVim

Sitakufundisha vim katika utangulizi huu mfupi, lakini ninaweza kukuonyesha misingi michache ya LazyVim, na jinsi ya kuzunguka.

Kwanza, Neovim ina dhana ya kitufe cha leader. Hicho kimsingi ndicho lango la amri zote. LazyVim imekiweka kuwa `Space`. Kwa hivyo bonyeza tu hicho, subiri sekunde moja, na utaona rundo la chaguo zikielezewa papo hapo.

Hapa kuna baadhi ya amri za msingi ninazotumia kila wakati:

- `Space Space` - Tafuta faili yoyote kwenye saraka ya sasa kwa utafutaji usio mkali (fuzzy).
- `Space S G` - Tafuta faili zote kwa kutumia grep ukiwa na hakikisho.
- `Space E` - Washa/zima mti wa faili.
- `Ctrl + W W` - Ruka kutoka kwenye mti wa faili hadi kwenye kihariri na kurudi.
- `Shift + H` - Sogeza kushoto kati ya vichupo vilivyofunguliwa (vim huviita buffers).
- `Shift + L` - Sogeza kulia kati ya vichupo vilivyofunguliwa.
- `Space B D` - Funga kichupo.
- `Space B O` - Funga vichupo vingine vyote isipokuwa cha sasa.
- `Space G G` - Zindua LazyGit kwenye kidirisha kinachoelea kutoka kwenye saraka ya sasa.
- `Space U W` - Washa/zima ufunganaji laini wa maandishi.

Ukiwa kwenye mti wa faili (`Space E` kuufunua, `Ctrl + W W` kurukia huko), unaweza kuongeza faili mpya kwa `a` au saraka mpya kwa `A`. Bonyeza `?` ukiwa kwenye mti kuona amri zote.

Unaweza kuona amri zote zinazowezekana kwenye [ukurasa wa LazyVim Keymaps](https://www.lazyvim.org/keymaps), na zile zilizo hapo juu ziko kwenye marejeleo ya [hotkeys](10-hotkeys.md#neovim-w-lazyvim) pia.

## Kutumia Neovim kwa uhariri wa sudo

Kama unahitaji kuhariri faili ambazo unaweza kuzibadilisha tu ukiwa msimamizi (root), endesha `sudoedit /etc/sudoers.d/00-sudo-only-file`. Hufungua kihariri chako chaguo-msingi, kwa hivyo weka Neovim chini ya _Setup > Defaults > Editor_ kama unakitaka huko kikiwa na programu-jalizi zako zote.
