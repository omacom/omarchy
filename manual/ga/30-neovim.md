# Neovim

Is eagarthóir téacs é [Neovim](https://neovim.io/) a oibrítear ón méarchlár agus a ritheann sa teirminéal. Ní hé an t-eagarthóir réamhshocraithe é ar shuiteálacha nua (is é [Plain](20-guis.md#plain) é sin), ach tagann sé suiteáilte le socrú iomlán, an pacáiste `omarchy-nvim`, atá tiúnáilte go cúramach chun an chuid is fearr den méid is féidir a thaispeáint díreach as an mbosca. Gan ort línte amháin cumraíochta a scríobh! Tá sé tógtha ar [LazyVim](https://www.lazyvim.org/), dáileadh de bhreiseáin agus de chumraíochtaí Neovim. Tá sé iontach.

Is cur i bhfeidhm nua-aimseartha é Neovim ar [an eagarthóir vi](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) a chruthaigh Bill Joy siar sa bhliain 1976. Is eagarthóir módúil é ina bhfuil an mód ionsáite agus an mód ordaithe scartha óna chéile, agus is cineál sárchumhachta é nuair a fhoghlaimíonn tú fiú fo-thacar amháin den tsraith ordaithe eochracha thar a bheith domhain. Ach tá cuar foghlama sách mór ag baint leis freisin!

## Neovim a Thosú

De ghnáth is éasca Neovim a oibriú ón teirminéal trí dhul go dtí an t-eolaire ar mian leat oibriú ann agus `n` a chlóscríobh. Is é `n` an t-ailias ar `nvim`, a osclóidh an t-eolaire reatha de réir réamhshocraithe. Is féidir comhad aonair a oscailt le `n myfile.txt`.

Seolann `Super + Shift + N` d'eagarthóir réamhshocraithe, ar Plain é ar shuiteálacha nua. Roghnaigh Neovim faoi _Setup > Defaults > Editor_ chun go seolfaidh sé Neovim ina áit.

## vim a Fhoghlaim

Más rud é go bhfuil tú iomlán nua d'eagarthóireacht ar stíl vim, molaim duit breathnú ar [shraith ThePrimeagen, Vim As Your Editor](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) ar YouTube. Múinfidh sé sin na bunghnéithe duit. Bíodh a fhios agat, murab ionann agus eagarthóirí príomhshrutha a bhfuil níos mó taithí agat orthu, go dtógfaidh sé níos faide ort bunlíofacht a bhaint amach le vim. Ach nuair a bhaineann tú amach í, is mó an toradh freisin.

Más mian leat buntheanga vim a fhoghlaim, tá scríofa agam faoin [gcomhréir thrí chuid](https://world.hey.com/dhh/wonderful-vi-a1d034d3) agus faoin gcaoi leis na gluaiseachtaí comhcheangail iontacha sin a dhéanamh!

Tá Neovim inchumraithe gan teorainn, go bunúsach. Más mian leat dul thar fóir i ndáiríre, is féidir leat do chumraíocht Neovim féin a chruthú ón tús. Tá cúrsa iontach ó [Typecraft ar Neovim a shocrú ón tús](https://www.youtube.com/watch?v=zHTeCSVAFNY). Agus [tá ceann ag ThePrimeagen freisin](https://www.youtube.com/watch?v=w7i4amO_zaE).

## Bunghnéithe LazyVim

Nílim chun vim a mhúineadh duit sa réamhrá gearr seo, ach is féidir liom roinnt bunghnéithe de LazyVim a thaispeáint duit, agus conas do bhealach a dhéanamh timpeall.

Ar dtús, tá coincheap na heochrach ceannaire ag Neovim. Is é sin an geata chuig na horduithe go léir, go bunúsach. Tá sin socraithe ag LazyVim mar `Space`. Mar sin brúigh é sin, fan soicind, agus feicfidh tú roinnt roghanna mínithe go hionlíne.

Seo roinnt orduithe bunúsacha a úsáidim an t-am ar fad:

- `Space Space` - Aimsigh go doiléir aon chomhad san eolaire reatha.
- `Space S G` - Cuardaigh na comhaid go léir ag úsáid grep le réamhamharc.
- `Space E` - Scoránaigh an crann comhad air/as.
- `Ctrl + W W` - Léim ón gcrann comhad go dtí an t-eagarthóir agus ar ais.
- `Shift + H` - Bog ar chlé idir na cluaisíní oscailte (maoláin a thugann vim orthu).
- `Shift + L` - Bog ar dheis idir na cluaisíní oscailte.
- `Space B D` - Dún cluaisín.
- `Space B O` - Dún gach cluaisín eile seachas an ceann reatha.
- `Space G G` - Seol LazyGit i bpána ar snámh ón eolaire reatha.
- `Space U W` - Scoránaigh timfhilleadh bog.

Agus tú sa chrann comhad (`Space E` chun é a thaispeáint, `Ctrl + W W` chun léim anall ann), is féidir leat comhad nua a chur leis le `a` nó eolaire nua le `A`. Brúigh `?` agus tú sa chrann chun na horduithe go léir a fheiceáil.

Is féidir leat na horduithe féideartha go léir a fheiceáil ar [leathanach Keymaps LazyVim](https://www.lazyvim.org/keymaps), agus tá na cinn thuas i dtagairt [na n-eochracha aicearra](10-hotkeys.md#neovim-w-lazyvim) freisin.

## Neovim a Úsáid le haghaidh Eagarthóireachta sudo

Má theastaíonn uait comhaid a chur in eagar nach féidir leat a athrú ach mar riarthóir (root), rith `sudoedit /etc/sudoers.d/00-sudo-only-file`. Osclaíonn sé d'eagarthóir réamhshocraithe, mar sin socraigh Neovim faoi _Setup > Defaults > Editor_ más mian leat é a bheith agat ann le do bhreiseáin go léir.
