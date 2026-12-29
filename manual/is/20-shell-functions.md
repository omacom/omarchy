# Skeljarföll

Omarchy kemur með safni skeljarfalla til að einfalda algeng verkefni og umlykja flókin köll með færibreytum.

## Þjöppun

- `compress [file/dir]`: Búa til tar.gz-safnskrá úr skránni/möppunni.
- `decompress [file.tar.gz]`: Afþjappa tar.gz-skrá.

## Drif

- `iso2sd [image.iso]`: Búa til ræsanlegt drif á SD-korti með tilvísuðu iso-skránni og velja drifið gagnvirkt.
- `format-drive [device] [name]`: Forsníða allan disk með einni exFAT-sneið (sem virkar líka á Windows og macOS). Keyrðu það án viðfanga til að sjá tiltæk drif. Farðu varlega!

## Þróunaruppsetningar

Augnabliks fjölglugga þróunaruppsetningar fyrir tmux:

- `tdl [ai]`: Búa til Tmux Dev Layout með ritlinum þínum, gervigreindarumboðsmanni og útstöð. Notaðu samnefni umboðsmannanna, eins og `tdl c` fyrir opencode eða `tdl cx` fyrir Claude Code, eða sendu inn annan umboðsmann til að keyra báða, eins og `tdl c cx`. Stilltu útstöðvarritil eins og Neovim undir _Setup > Defaults > Editor_ til að fá hann í vinstri gluggann; Plain opnast í sínum eigin glugga.
- `tds`: Búa til Tmux Dev Square með Neovim, eftirliti með mismun (í gegnum `hunk diff --watch`), útstöð og opencode. Settu fyrst upp Hunk úr _Install > CLI_ og OpenCode úr _Install > AI > CLI_.
- `tdlm [ai]`: Búa til `tdl`-glugga fyrir hverja undirmöppu í núverandi möppu.
- `tsl [count] [command]`: Búa til hóp glugga raðað í rist, sem allir keyra sömu skipun (frábært fyrir gervigreindarumboðsmenn).

Sömu uppsetningar eru tiltækar fyrir Herdr sem `hdl`, `hds`, `hdlm` og `hsl`.

## Git-vinnutré

- `ga [branch]`: Búa til nýtt vinnutré og grein við hliðina á núverandi geymslu og hoppa inn í það.
- `gd`: Fjarlægja núverandi vinnutré og grein þess (biður fyrst um staðfestingu).

## Rsync-vaktarar

- `rsw [source] [destination]`: Ræsa bakgrunnsvaktara sem rsync-ar uppruna yfir í áfangastað þegar eitthvað breytist. Áfangastaðurinn getur verið fjarlægur hýsill, eins og `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Lista alla virka vaktara.
- `dsw`: Stöðva alla virka vaktara.

## SSH-portframsending

Tilvalið til að stunda vefþróun með localhost-öryggissamhengisréttindum á fjarlægri vél.

- `fip`: Framsenda eina eða fleiri gáttir frá fjarlægum hýsli til localhost í gegnum SSH.
- `dip`: Aftengja eina eða fleiri framsendar gáttir.
- `lip`: Lista allar virkar SSH-portframsendingar.

Segjum að þú ræsir þróunarþjón á gátt `3000` á vél sem er aðgengileg sem `nyc-dev`, þá geturðu keyrt `fip nyc-dev 3000` til að framsenda þá gátt, svo `localhost:3000` nái í raun til `nyc-dev:3000`, en án þess að þurfa SSL-vottorð til að koma á öruggu samhengi sem þarf til að prófa vefinnstungur eða álíka.

## SSH-endurtenging

`ssh` sjálft er vafið inn í fall sem hreinsar útstöðina ef tenging deyr á meðan fjarlæg tmux, Herdr eða ritill hefur tekið hana yfir, og endurtengist síðan sjálfkrafa þegar gagnvirk lota dettur út (Ctrl-C stöðvar endurtilraunalykkjuna).
