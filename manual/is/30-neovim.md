# Neovim

[Neovim](https://neovim.io/) er lyklaborðsdrifinn textaritill sem keyrir í útstöðinni. Hann er ekki sjálfgefni ritillinn í nýjum uppsetningum (það er [Plain](20-guis.md#plain)), en hann fylgir uppsettur með fullbúinni uppsetningu, `omarchy-nvim` pakkanum, sem hefur verið fínstilltur af alúð til að sýna það besta sem hægt er beint úr kassanum. Án þess að þú þurfir að skrifa eina einustu línu af stillingum! Hann er byggður á [LazyVim](https://www.lazyvim.org/), dreifingu af Neovim viðbótum og stillingum. Það er æði.

Neovim er nútímaleg útfærsla á [vi ritlinum](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) sem Bill Joy bjó til allt aftur árið 1976. Þetta er hamritill þar sem innskriftarhamur og skipanahamur eru aðskildir, og þetta er dálítill ofurkraftur þegar þú lærir jafnvel bara hluta af hinu ótrúlega djúpa safni lyklaskipana. En námsferillinn er líka nokkuð brattur!

## Að ræsa Neovim

Venjulega er auðveldast að keyra Neovim úr útstöðinni með því að fara í möppuna sem þú vilt vinna í og slá inn `n`. `n` er samnefnið fyrir `nvim`, sem opnar núverandi möppu sjálfgefið. Þú getur opnað eina skrá með `n myfile.txt`.

`Super + Shift + N` ræsir sjálfgefna ritilinn þinn, sem er Plain í nýjum uppsetningum. Veldu Neovim undir _Setup > Defaults > Editor_ til að láta hann ræsa Neovim í staðinn.

## Að læra vim

Ef vim-stíl ritvinnsla er þér alveg ný mæli ég með að þú skoðir [Vim As Your Editor þáttaröð ThePrimeagen](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) á YouTube. Hún mun kenna þér grunnatriðin. Hafðu bara í huga að ólíkt kunnuglegri almennum ritlum mun það taka þig lengri tíma að ná grunnfærni í vim. En þegar þú gerir það er ávinningurinn líka meiri.

Ef þú vilt læra grunninn í vim tungumálinu hef ég skrifað um [þríþættu setningafræðina](https://world.hey.com/dhh/wonderful-vi-a1d034d3) og hvernig þú nærð þessum klikkuðu combo-hreyfingum!

Neovim er í raun óendanlega stillanlegur. Ef þú vilt virkilega ganga fram af þér geturðu búið til þína eigin Neovim stillingu frá grunni. Það er frábært námskeið frá [Typecraft um að setja upp Neovim frá grunni](https://www.youtube.com/watch?v=zHTeCSVAFNY). Og [ThePrimeagen er líka með eitt](https://www.youtube.com/watch?v=w7i4amO_zaE).

## Grunnatriði LazyVim

Ég ætla ekki að kenna þér vim í þessari stuttu kynningu, en ég get sýnt þér nokkur grunnatriði LazyVim og hvernig þú kemst um.

Í fyrsta lagi hefur Neovim hugmyndina um leader lykilinn. Það er í raun gáttin að öllum skipununum. LazyVim hefur stillt hann á `Space`. Svo ýttu bara á hann, bíddu í sekúndu, og þú munt sjá fullt af valkostum útskýrðum á staðnum.

Hér eru nokkrar grunnskipanir sem ég nota alltaf:

- `Space Space` - Finndu hvaða skrá sem er í núverandi möppu með óskýrri leit.
- `Space S G` - Leitaðu í öllum skrám með grep með forskoðun.
- `Space E` - Sýndu eða feldu skráartréð.
- `Ctrl + W W` - Hoppaðu frá skráartrénu yfir í ritilinn og til baka.
- `Shift + H` - Farðu til vinstri á milli opinna flipa (vim kallar þá buffers).
- `Shift + L` - Farðu til hægri á milli opinna flipa.
- `Space B D` - Lokaðu flipa.
- `Space B O` - Lokaðu öllum öðrum flipum en þeim núverandi.
- `Space G G` - Ræstu LazyGit í fljótandi glugga úr núverandi möppu.
- `Space U W` - Kveiktu eða slökktu á soft wrap.

Meðan þú ert í skráartrénu (`Space E` til að birta það, `Ctrl + W W` til að hoppa þangað) geturðu bætt við nýrri skrá með `a` eða nýrri möppu með `A`. Ýttu á `?` meðan þú ert í trénu til að sjá allar skipanir.

Þú getur séð allar mögulegar skipanir á [síðunni um LazyVim lyklaskipanir](https://www.lazyvim.org/keymaps), og þær hér að ofan eru líka í uppflettiritinu fyrir [flýtilykla](10-hotkeys.md#neovim-w-lazyvim).

## Að nota Neovim fyrir sudo breytingar

Ef þú þarft að breyta skrám sem þú getur aðeins breytt sem stjórnandi (root) skaltu keyra `sudoedit /etc/sudoers.d/00-sudo-only-file`. Það opnar sjálfgefna ritilinn þinn, svo stilltu Neovim undir _Setup > Defaults > Editor_ ef þú vilt hafa hann þar með öllum viðbótunum þínum.
