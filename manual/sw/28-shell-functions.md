# Vitendaji vya Shell

Omarchy inakuja na seti ya vitendaji vya shell: amri fupi unazoandika kwenye terminali ambazo hurahisisha kazi za kawaida na kufunika miito ya vigezo yenye utata.

## Mgandamizo

- `compress [file/dir]`: Unda kumbukumbu ya tar.gz kutoka kwenye faili/dir.
- `decompress [file.tar.gz]`: Panua faili ya tar.gz.

## Diski

- `iso2sd [image.iso]`: Unda diski inayoweza kuwashwa kwenye kadi ya SD kwa kutumia faili ya iso iliyorejelewa na kuchagua diski kwa njia shirikishi.
- `format-drive [device] [name]`: Fomati diski nzima kwa kizigeu kimoja cha exFAT (ambacho hufanya kazi kwenye Windows na macOS pia). Iendeshe bila hoja ili kuona diski zinazopatikana. Kuwa mwangalifu!

## Mpangilio wa uendelezaji

Mpangilio wa haraka wa vidirisha vingi wa uendelezaji kwa Tmux. Tazama [Vitendaji vya mpangilio wa Tmux](25-terminal.md#tmux-layout-functions) ili kuona kila mmoja unavyoonekana.

- `tdl [ai]`: Unda Tmux Dev Layout yenye kihariri chako, wakala wa AI, na terminali. Tumia lakabu za wakala, kama `tdl c` kwa opencode au `tdl cx` kwa Claude Code, au pitisha wakala wa pili ili kuendesha wote wawili, kama `tdl c cx`. Weka kihariri cha terminali kama Neovim chini ya _Setup > Defaults > Editor_ ili kukipata kwenye kidirisha cha kushoto; Plain hufunguka kwenye dirisha lake lenyewe.
- `tds`: Unda Tmux Dev Square yenye Neovim, ufuatiliaji wa diff (kupitia `hunk diff --watch`), terminali, na opencode. Sakinisha Hunk kutoka _Install > CLI_ na OpenCode kutoka _Install > AI > CLI_ kwanza.
- `tdlm [ai]`: Unda dirisha la `tdl` kwa kila saraka ndogo iliyo kwenye saraka ya sasa.
- `tsl [count] [command]`: Unda kundi la vidirisha vilivyopangwa kwenye gridi, vyote vikiendesha amri moja (vizuri sana kwa mawakala wa AI).

Mpangilio huo huo unapatikana kwa [Herdr](29-tuis.md#herdr) kama `hdl`, `hds`, `hdlm`, na `hsl`.

## Git worktrees

Worktree ni nakala ya pili ya hifadhi ile ile kwenye saraka yake yenyewe, ili uweze kufanya kazi kwenye matawi mawili kwa wakati mmoja.

- `ga [branch]`: Unda worktree na tawi jipya karibu na hifadhi ya sasa na urukie ndani yake.
- `gd`: Ondoa worktree ya sasa na tawi lake (huomba uthibitisho kwanza).

## Vifuatiliaji vya Rsync

- `rsw [source] [destination]`: Anzisha kifuatiliaji cha chinichini kinachotumia rsync kutoka chanzo hadi lengwa kila kitu kinapobadilika. Lengwa linaweza kuwa mwenyeji wa mbali, kama `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Orodhesha vifuatiliaji vyote vinavyofanya kazi.
- `dsw`: Simamisha vifuatiliaji vyote vinavyofanya kazi.

## Usambazaji wa milango ya SSH

Inafaa kwa kufanya uendelezaji wa wavuti kwa haki za localhost secure-context dhidi ya mashine ya mbali.

- `fip`: Sambaza mlango mmoja au zaidi kutoka kwa mwenyeji wa mbali hadi localhost kupitia SSH.
- `dip`: Tenganisha mlango mmoja au zaidi uliosambazwa.
- `lip`: Orodhesha usambazaji wote unaofanya kazi wa milango ya SSH.

Chukulia unaanzisha seva ya uendelezaji kwenye mlango `3000` kwenye mashine inayofikika kama `nyc-dev`, basi unaweza kuendesha `fip nyc-dev 3000` ili kusambaza mlango huo, ili `localhost:3000` ifikie kweli `nyc-dev:3000`, lakini bila kuhitaji vyeti vya SSL ili kuanzisha muktadha salama unaohitajika kwa kujaribu web sockets au mambo kama hayo.

## Kuunganisha tena kwa SSH

`ssh` yenyewe imefunikwa kwenye kitendaji kinachosafisha terminali kama muunganiko utakufa wakati Tmux, Herdr, au kihariri cha mbali kimeidai, na kisha huunganisha tena kiotomatiki kipindi shirikishi kinapokatika (`Ctrl + C` husimamisha kitanzi cha kujaribu tena).
