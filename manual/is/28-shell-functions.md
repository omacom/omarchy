# Skeljaraðgerðir

Omarchy fylgir safn skeljaraðgerða: stuttar skipanir sem þú skrifar í skelina og einfalda algeng verkefni og pakka inn flóknum færibreytuköllum.

## Þjöppun

- `compress [file/dir]`: Búðu til tar.gz safn úr skránni/möppunni.
- `decompress [file.tar.gz]`: Þenjið út tar.gz skrá.

## Drif

- `iso2sd [image.iso]`: Búðu til ræsanlegt drif á SD-korti með tilvísuðu iso skránni og veldu drifið á gagnvirkan hátt.
- `format-drive [device] [name]`: Forsníddu heilan disk með einni exFAT skiptingu (sem virkar líka á Windows og macOS). Keyrðu það án viðfanga til að sjá tiltæk drif. Farðu varlega!

## Þróunaruppsetningar

Augnabliks fjölrúðu þróunaruppsetningar fyrir Tmux. Sjá [Tmux skipulagsaðgerðir](25-terminal.md#tmux-layout-functions) til að sjá hvernig hver þeirra lítur út.

- `tdl [ai]`: Búðu til Tmux Dev Layout með ritlinum þínum, gervigreindarfulltrúa og skel. Notaðu samnefni fulltrúanna, eins og `tdl c` fyrir opencode eða `tdl cx` fyrir Claude Code, eða sendu inn annan fulltrúa til að keyra báða, eins og `tdl c cx`. Stilltu skeljarritil eins og Neovim undir _Uppsetning > Sjálfgefið > Ritill_ til að fá hann í vinstri rúðuna; Plain opnast í eigin glugga.
- `tds`: Búðu til Tmux Dev Square með Neovim, breytingavöktun (í gegnum `hunk diff --watch`), skel og opencode. Settu fyrst upp Hunk úr _Setja upp > CLI_ og OpenCode úr _Setja upp > AI > CLI_.
- `tdlm [ai]`: Búðu til `tdl` glugga fyrir hverja undirmöppu í núverandi möppu.
- `tsl [count] [command]`: Búðu til hóp rúða sem raðast í grind og keyra allar sömu skipunina (frábært fyrir gervigreindarfulltrúa).

Sömu uppsetningar eru fáanlegar fyrir [Herdr](29-tuis.md#herdr) sem `hdl`, `hds`, `hdlm` og `hsl`.

## Git vinnutré

Vinnutré er önnur úttekt á sömu gagnageymslu í eigin möppu, svo þú getur unnið á tveimur greinum í einu.

- `ga [branch]`: Búðu til nýtt vinnutré og grein við hliðina á núverandi gagnageymslu og hoppaðu inn í það.
- `gd`: Fjarlægðu núverandi vinnutré og grein þess (biður fyrst um staðfestingu).

## Rsync vaktarar

- `rsw [source] [destination]`: Ræstu bakgrunnsvaktara sem rsync-ar uppruna til áfangastaðar í hvert sinn sem eitthvað breytist. Áfangastaðurinn getur verið fjarlæg vél, eins og `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Listaðu alla virka vaktara.
- `dsw`: Stöðvaðu alla virka vaktara.

## SSH gáttaáframsending

Tilvalið fyrir vefþróun með localhost réttindum fyrir öruggt samhengi á móti fjarlægri vél.

- `fip`: Áframsendu eina eða fleiri gáttir frá fjarlægri vél til localhost í gegnum SSH.
- `dip`: Aftengdu eina eða fleiri áframsendar gáttir.
- `lip`: Listaðu allar virkar SSH gáttaáframsendingar.

Segjum að þú ræsir þróunarþjón á gátt `3000` á vél sem er aðgengileg sem `nyc-dev`, þá getur þú keyrt `fip nyc-dev 3000` til að áframsenda þá gátt, svo `localhost:3000` nái í raun til `nyc-dev:3000`, en án þess að þurfa SSL skilríki til að koma á öruggu samhengi sem þarf til að prófa vefinnstungur eða álíka.

## SSH endurtenging

`ssh` sjálft er vafið inn í aðgerð sem hreinsar skelina ef tenging deyr á meðan fjarlægur Tmux, Herdr eða ritill hefur tekið hana yfir, og endurtengist síðan sjálfkrafa þegar gagnvirk seta fellur niður (`Ctrl + C` stöðvar endurtilraunalykkjuna).
