# Vitendaji vya Shell

Omarchy huja na seti ya vitendaji vya shell ili kurahisisha kazi za kawaida na kufunika miito ya vigezo yenye utata.

## Ukandamizaji

- `compress [file/dir]`: Unda kumbukumbu ya tar.gz kutoka kwenye faili/dir.
- `decompress [file.tar.gz]`: Panua faili ya tar.gz.

## Diski

- `iso2sd [image.iso]`: Unda diski inayoweza kuwashwa kwenye kadi ya SD kwa kutumia faili ya iso iliyorejelewa na kuchagua diski kwa njia shirikishi.
- `format-drive [device] [name]`: Fomati diski nzima kwa kizigeu kimoja cha exFAT (ambacho hufanya kazi kwenye Windows na macOS pia). Iendeshe bila hoja yoyote ili kuona diski zinazopatikana. Kuwa mwangalifu!

## Mpangilio wa Dev

Mpangilio wa uendelezaji wa vidirisha vingi wa papo hapo kwa ajili ya tmux:

- `tdl [ai]`: Unda Tmux Dev Layout ukiwa na kihariri chako, wakala wa AI, na terminal. Tumia lakabu za wakala, kama `tdl c` kwa opencode au `tdl cx` kwa Claude Code, au pitisha wakala wa pili ili kuendesha wote wawili, kama `tdl c cx`. Weka kihariri cha terminal kama Neovim chini ya _Setup > Defaults > Editor_ ili kukipata kwenye kidirisha cha kushoto; Plain hufunguka kwenye dirisha lake lenyewe.
- `tds`: Unda Tmux Dev Square ukiwa na Neovim, ufuatiliaji wa diff (kupitia `hunk diff --watch`), terminal, na opencode. Sakinisha Hunk kutoka _Install > CLI_ na OpenCode kutoka _Install > AI > CLI_ kwanza.
- `tdlm [ai]`: Unda dirisha la `tdl` kwa kila saraka ndogo katika saraka ya sasa.
- `tsl [count] [command]`: Unda kundi la vidirisha vilivyopangwa katika gridi, vyote vikiendesha amri moja (nzuri sana kwa mawakala wa AI).

Mpangilio huo huo unapatikana kwa Herdr kama `hdl`, `hds`, `hdlm`, na `hsl`.

## Miti ya kazi ya Git

- `ga [branch]`: Unda worktree mpya na tawi karibu na hazina ya sasa na urukie ndani yake.
- `gd`: Ondoa worktree ya sasa na tawi lake (huomba uthibitisho kwanza).

## Vichunguzi vya Rsync

- `rsw [source] [destination]`: Anzisha kichunguzi cha chinichini kinachotumia rsync kusawazisha chanzo kwenda lengwa wakati wowote kitu kinapobadilika. Lengwa linaweza kuwa mwenyeji wa mbali, kama `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Orodhesha vichunguzi vyote vinavyotumika.
- `dsw`: Sitisha vichunguzi vyote vinavyotumika.

## Usambazaji wa Bandari wa SSH

Inafaa sana kwa kufanya uendelezaji wa wavuti ukiwa na haki za muktadha salama wa localhost dhidi ya mashine ya mbali.

- `fip`: Sambaza bandari moja au zaidi kutoka kwa mwenyeji wa mbali kwenda localhost kupitia SSH.
- `dip`: Tenganisha bandari moja au zaidi zilizosambazwa.
- `lip`: Orodhesha usambazaji wote wa bandari wa SSH unaotumika.

Tuseme unaanzisha seva ya uendelezaji kwenye bandari `3000` kwenye mashine inayofikika kama `nyc-dev`, basi unaweza kuendesha `fip nyc-dev 3000` ili kusambaza bandari hiyo, ili `localhost:3000` ifikie kweli `nyc-dev:3000`, lakini bila hitaji la vyeti vya SSL ili kuanzisha muktadha salama unaohitajika kwa kujaribu web sockets au mambo kama hayo.

## Kuunganisha tena SSH

`ssh` yenyewe imefunikwa katika kitendaji kinachosafisha terminal ikiwa muunganisho utakufa wakati tmux ya mbali, Herdr, au kihariri kimeitwaa, na kisha huunganisha tena kiotomatiki wakati kipindi shirikishi kinapokatika (Ctrl-C husitisha kitanzi cha kujaribu tena).
