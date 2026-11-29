# Eochracha Te

Is féidir leat gach príomh-nasc eochrach a fheiceáil le `Super + K` (nascanna Tmux le `Super + Alt + K` agus nascanna Herdr le `Super + Ctrl + K`).

## Conas a leagtar amach eochracha te

Suíonn gach eochair the ar phlána, socraithe ag a modhnóirí, agus post amháin ag gach plána. Sin a choinníonn na heochracha te ó bheith ina meascán, agus ciallaíonn sé gur féidir leat buille faoi thuairim a thabhairt de ghnáth cá gcónaíonn rud éigin.

| Plána | Cad a chónaíonn ann | Samplaí |
| --- | --- | --- |
| `Super + key` | An córas: fuinneoga, spásanna oibre, leaganacha amach, agus croí-roghchláir | `Super + Space` roghchlár Omarchy, `Super + W` dún fuinneog, `Super + F` lánscáileán |
| `Super + Shift + key` | Feidhmchláir | `Super + Shift + B` brabhsálaí, `Super + Shift + E` ríomhphost, `Super + Shift + N` eagarthóir |
| `Super + Ctrl + key` | Painéil agus roghchláir chórais | `Super + Ctrl + A` fuaim, `Super + Ctrl + N` líonra, `Super + Ctrl + C` roghchlár gabhála |
| `Super + Ctrl + Alt + key` | Gníomhartha gasta agus fógraí | `Super + Ctrl + Alt + T` taispeáin an t-am, `Super + Ctrl + Alt + B` ceallra, `Super + Ctrl + Alt + C` gabháil scáileáin |

Tugann `Alt` a chur le heochair the leagan den rud céanna duit, ní rud éigin gan gaol riamh:

- Osclaíonn `Super + Shift + B` an brabhsálaí; osclaíonn `Super + Shift + Alt + B` fuinneog phríobháideach
- Osclaíonn `Super + Shift + E` ríomhphost; tosaíonn `Super + Shift + Alt + E` ceann nua
- Téann `Super + F` go lánscáileán; téann `Super + Alt + F` go lánleithead
- Osclaíonn `Super + Ctrl + C` an roghchlár gabhála; scipeálann `Super + Ctrl + Alt + C` an roghchlár agus glacann sé gabháil scáileáin

Agus eochair the á cur leis:

1. Roghnaigh an plána óna ndéanann sé, ansin roghnaigh an eochair.
2. Ná bog eochair the atá ann cheana le spás a dhéanamh. Aimsigh eochair shaor ar an bplána ceart.
3. Ná húsáid `Alt` ach le haghaidh leagan den eochair the gan é.

Briseann cúpla eochair the na rialacha seo mar go bhfuil siad áisiúil. Bogann nó aisiompaíonn `Shift` le saighead nó `Tab` in ionad feidhmchlár a oscailt, agus oibríonn `Print`, na heochracha meán, `Alt + Tab`, agus `Ctrl + Alt + Del` mar a oibríonn siad i ngach áit eile. Eisceachtaí iad, ní patrúin le cóipeáil.

Mura n-oireann réamhshocrú duit (abair gur mian leat `Super + Shift + S` le haghaidh gabhálacha scáileáin mar atá ar Windows), athnasc é in `~/.config/hypr/bindings.lua`.

## Nascleanúint

| Eochair The | Feidhm |
| --- | --- |
| `Super + Space` | Roghchlár Omarchy (feidhmchláir agus gach rud eile) |
| `Super + Alt + Space` | Eangach feidhmchláir |
| `Super + Escape` | Roghchlár an chórais (fionraí, atosú, srl) |
| `Super + Ctrl + L` | Glasáil an ríomhaire |
| `Super + W` nó `Super + Q` | Dún an fhuinneog |
| `Ctrl + Alt + Del` | Dún gach fuinneog |
| `Super + K` | Taispeáin gach eochair the |
| `Super + Alt + K` | Taispeáin eochracha te tmux |
| `Super + Ctrl + K` | Taispeáin eochracha te herdr |
| `Super + M` | Íoslaghdaigh an fhuinneog go dtí an duga |
| `Super + T` | Scoránaigh an fhuinneog idir tíliú/ar snámh |
| `Super + J` | Scoránaigh suíomh na fuinneoge (cothrománach/ingearach) |
| `Super + O` | Scoránaigh an fhuinneog a chur i mód greamaitheach 's ar snámh |
| `Super + L` | Rothlaigh trí na leaganacha amach dwindle, ar snámh, agus scrollaithe |
| `Super + Alt + L` | Rothlaigh trí na leaganacha amach ar gcúl |
| `Super + P` | Scoránaigh stíl bhréagfhuinneoge (nádúrtha v sínte) |
| `Super + F` | Téigh go lánscáileán |
| `Super + Alt + F` | Téigh go lánleithead |
| `Super + Ctrl + F` | Téigh go lánscáileán taobh istigh den fhuinneog |
| `Super + 1…9/0` | Léim go spás oibre ar leith (is é 0 ná 10) ar an monatóir faoi fhócas |
| `Super + Tab` | Léim go dtí an chéad spás oibre eile ar an monatóir faoi fhócas |
| `Super + Shift + Tab` | Léim go dtí an spás oibre roimhe seo ar an monatóir faoi fhócas |
| `Super + Ctrl + Tab` | Léim go dtí an spás oibre a bhí ann roimhe ar an monatóir faoi fhócas |
| `Super + Shift + 1…9/0` | Bog an fhuinneog go spás oibre ar an monatóir faoi fhócas |
| `Super + Shift + Alt + 1…9/0` | Bog an fhuinneog go spás oibre ar an monatóir faoi fhócas gan leanúint |
| `Super + S` | Scoránaigh an scratchpad iomlán |
| `Super + Alt + S` | Bog an fhuinneog go dtí an scratchpad iomlán |
| `Super + the key above Tab` (grave ar leaganacha amach US) | Scoránaigh consól Quake |
| `Super + Shift + the key above Tab` (grave ar leaganacha amach US) | Bog an fhuinneog go consól Quake |
| `Super + Shift + Ctrl + Arrows` | Bog an fhuinneog go dtí an monatóir sa treo sin |
| `Super + Shift + Alt + Arrows` | Bog an spás oibre go dtí an monatóir sa treo sin |
| `Super + Arrow` | Bog an fócas go fuinneog i dtreo na saighde, ag trasnú go dtí an monatóir ar an taobh sin ag imeall an scáileáin |
| `Super + Shift + Arrow` | Malartaigh an fhuinneog le ceann eile i dtreo na saighde, lena n-áirítear ceann ar an monatóir ar an taobh sin |
| `Super + Minus` | Leathnaigh an fhuinneog ar chlé |
| `Super + Equal` | Laghdaigh an fhuinneog ar chlé |
| `Super + Shift + Minus` | Laghdaigh an fhuinneog suas |
| `Super + Shift + Equal` | Leathnaigh an fhuinneog síos |
| `Super + Alt + Minus/Equal` | An t-athmhéadú céanna i gcéimeanna níos lú |
| `Super + Ctrl + Minus/Equal` | An t-athmhéadú céanna i gcéimeanna níos mó |
| `Super + Alt + Home` | Sábháil leithead na fuinneoge |
| `Super + Home` | Athchóirigh leithead sábháilte na fuinneoge |
| `Super + Left Mouse` | Tarraing an fhuinneog timpeall |
| `Super + Right Mouse` | Athmhéadaigh an fhuinneog |
| `Super + Scroll Wheel` | Scrollaigh trí spásanna oibre ar an monatóir faoi fhócas |
| `Super + G` | Scoránaigh grúpáil fuinneog |
| `Super + Alt + G` | Bog an fhuinneog amach as an ngrúpáil |
| `Super + Alt + Tab` | Rothlaigh idir fuinneoga sa ghrúpáil |
| `Super + Alt + Shift + Tab` | Rothlaigh ar gcúl idir fuinneoga sa ghrúpáil |
| `Super + Alt + Scroll Wheel` | Rothlaigh idir fuinneoga sa ghrúpáil |
| `Super + Alt + 1/2/3/4/5` | Léim go fuinneog ar leith sa ghrúpáil |
| `Super + Alt + Arrow` | Bog an fhuinneog isteach sa ghrúpáil i dtreo na saighde, lena n-áirítear ceann ar an monatóir ar an taobh sin |
| `Super + Ctrl + Left/Right` | Bog idir fuinneoga taobh istigh de ghrúpa tílithe |
| `Super + Ctrl + Z` | Súmáil isteach ar an scáileán (arís le haghaidh tuilleadh súmála) |
| `Super + Ctrl + Alt + Z` | Súmáil amach go hiomlán ón scáileán |
| `Super + /` | Céim ar aghaidh trí roghanna scálaithe an mhonatóra |
| `Super + Alt + /` | Céim ar gcúl trí roghanna scálaithe an mhonatóra |
| `Alt + Tab` | Rothlaigh ar aghaidh trí fhuinneoga ar an spás oibre gníomhach |
| `Alt + Shift + Tab` | Rothlaigh ar gcúl trí fhuinneoga ar an spás oibre gníomhach |
| `Ctrl + Alt + Tab` | Rothlaigh an fócas ar aghaidh trí mhonatóirí |
| `Ctrl + Alt + Shift + Tab` | Rothlaigh an fócas ar gcúl trí mhonatóirí |
| `Super + I` | Athraigh teanga ionchuir (le níos mó ná leagan amach amháin nó modh ionchuir amháin) |
| `Super + Shift + I` | Athraigh teanga ionchuir ar ais |

Ar cheap tadhaill, athraíonn svaidhpeanna trí mhéar agus ceithre mhéar spásanna oibre, bogann siad fuinneoga, agus osclaíonn siad an roghchlár agus consól Quake; féach [méarchlár, luch, agus ceap tadhaill](34-keyboard-mouse-trackpad.md) le haghaidh na ngothaí.

Úsáideann athmhéadú an dá eochair ar dheis ó 0, cibé rud a phriontálann do mhéarchlár orthu: `-` agus `=` ar mhéarchláir US, `+` agus `´` ar an Danmhairgis agus ar an tSualainnis, `+` agus `\` ar an Ioruais, `ß` agus `´` ar an nGearmáinis, `'` agus `¡` ar an Spáinnis, agus `-` agus `^` ar an tSeapáinis (JIS). Liostaíonn `Super + K` iad mar a phriontálann do mhéarchlár iad. Ar JIS, is é `Super + ^` ná `Super + Equal`, agus is é `Super + Shift + -` (a chlóscríobhann `=`) ná `Super + Shift + Minus`. Úsáideann scálú monatóra agus an bainisteoir pasfhocal `/`; ar leaganacha amach nach gclóscríobhann `/` ach le Shift, mar a dhéanann an chuid is mó de na cinn Eorpacha, úsáideann siad an eochair ar chlé ó Shift deas ina ionad (`-` ar an Danmhairgis agus ar an nGearmáinis).

## Rialuithe an chórais

| Eochair The | Feidhm |
| --- | --- |
| `Super + Ctrl + A` | Painéal fuaime |
| `Super + Ctrl + B` | Painéal Bluetooth |
| `Super + Ctrl + N` | Painéal Wi-Fi/líonra |
| `Super + Ctrl + D` | Painéal taispeána |
| `Super + Ctrl + P` | Painéal cumhachta |
| `Super + Ctrl + X` | Painéal gníomhairí |
| `Super + Ctrl + Alt + D` | Painéal féilire |
| `Super + Ctrl + Alt + E` | Painéal clog an domhain |
| `Super + Ctrl + 1-9` | Scoránaigh painéal an bharra de réir suímh |
| `Super + Ctrl + S` | Roghchlár comhroinnte (trí LocalSend) |
| `Super + Ctrl + C` | Rialuithe gabhála (gabháil scáileáin/-taifeadadh/roghnóir) |
| `Super + Ctrl + O` | Scoránaigh an roghchlár |
| `Super + Ctrl + H` | Roghchlár crua-earraí |
| `Super + Ctrl + E` | Roghnóir emoji |
| `Super + Ctrl + .` | Traschódaigh meáin |
| `Super + Shift + Ctrl + A` | Tosaigh do ghníomhaire réamhshocraithe |
| `Power` key | Roghchlár an chórais |
| `Super + Shift + Copilot` key | Roghchlár Omarchy |

## Coigeartuithe

| Eochair The | Feidhm |
| --- | --- |
| `Shift + Brightness Up` | Gile uasta an scáileáin |
| `Shift + Brightness Down` | Gile íosta an scáileáin |
| `Alt + Brightness Up/Down` | Athruithe beachta 1% ar an ngile |
| `Alt + Volume Up/Down` | Athruithe beachta 1% ar an toirt |
| `Keyboard Brightness Up/Down` | Cúlsholas an mhéarchláir níos gile/níos doiléire |
| `Keyboard Backlight` | Rothlaigh leibhéil chúlsholais an mhéarchláir |
| `Ctrl + Brightness Up/Down` | Cúlsholas an mhéarchláir níos gile/níos doiléire, ar mhéarchláir gan a n-eochracha féin |
| `Mic Mute` | Balbhaigh an micreafón |
| `Shift + Mute` | Athraigh an t-aschur fuaime |
| `Touchpad Toggle` | Cas an ceap tadhaill air nó as |
| `Display` key | Rothlaigh leagan amach an spáis oibre |
| `Alt + Play` | An chéad rian eile |
| `Alt + Shift + Play` | An rian roimhe seo |

## Feidhmchláir á seoladh

| Eochair The | Feidhm |
| --- | --- |
| `Super + Return` | Teirminéal |
| `Super + Alt + Return` | Teirminéal Tmux |
| `Super + Ctrl + Return` | Herdr (bainisteoir gníomhairí) |
| `Super + Shift + Return` nó `Super + Shift + B` | Brabhsálaí |
| `Super + Shift + Alt + B` | Brabhsálaí (príobháideach/incognito) |
| `Super + Shift + F` | Bainisteoir comhad |
| `Super + Shift + Alt + F` | Bainisteoir comhad i cwd an teirminéil |
| `Super + Shift + M` | Ceol (Spotify) |
| `Super + Shift + Alt + M` | Ceol (cliamp) |
| `Super + Shift + /` | Bainisteoir pasfhocal (1password) |
| `Super + Shift + Q` nó `Calculator` key | Áireamhán (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, nuair a bheidh sé suiteáilte) |
| `Super + Shift + T` | Gníomhaíocht (btop) |
| `Super + Shift + N` | Eagarthóir (Plain, nó do réamhshocrú roghnaithe) |
| `Super + Shift + C` | Féilire ([HEY](https://hey.com/)) |
| `Super + Shift + E` | Ríomhphost ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | Ríomhphost nua ([HEY](https://hey.com/)) |
| `Super + Shift + A` | AI (ChatGPT) |
| `Super + Shift + Alt + A` | AI (Grok) |
| `Super + Shift + G` | Teachtaire (Signal) |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | Teachtaire (WhatsApp) |
| `Super + Shift + Ctrl + G` | Teachtaire (Google) |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | Scríbhneoireacht (Omawrite) |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X (postáil nua) |
| `Super + Shift + Y` | YouTube |

Athraigh/cuir naisc leis in `~/.config/hypr/bindings.lua`.

## Gearrthaisce uilíoch

| Eochair The | Feidhm |
| --- | --- |
| `Super + A` | Roghnaigh gach rud i bhfeidhmchláir a thacaíonn le `Ctrl + A` |
| `Super + C` | Cóipeáil |
| `Super + X` | Gearr (ní sa teirminéal) |
| `Super + V` | Greamaigh |
| `Super + Ctrl + V` | Bainisteoir gearrthaisce |

De ghnáth ar Linux, bíonn `Ctrl + Shift + C/V` ag teastáil uait chun cóipeáil 's greamú a dhéanamh sa teirminéal agus `Ctrl + C/V` chun é a dhéanamh i ngach áit eile. Oibríonn na heochracha te gearrthaisce aontaithe Omarchy seo i ngach áit.

## Gabháil

| Eochair The | Feidhm |
| --- | --- |
| `Print Screen` | Gabháil scáileáin |
| `Super + Ctrl + Alt + C` | Gabháil scáileáin (an seat céanna, do mhéarchláir gan eochair Print Screen) |
| `Super + Ctrl + C` | Roghchlár gabhála |
| `Alt + Print Screen` | Taifeadadh scáileáin |
| `Super + Shift + Ctrl + Alt + C` | Taifeadadh scáileáin gan fuaim, ag scipeáil an roghchláir (buail arís é chun stopadh) |
| `Super + Print Screen` | Roghnóir dathanna |
| `Super + Ctrl + Print Screen` | Eastóscadh téacs go dtí an ghearrthaisce |
| `Super + Alt + [` | Déan forleagan an cheamara gréasáin níos lú agus tú ag taifeadadh |
| `Super + Alt + ]` | Déan forleagan an cheamara gréasáin níos mó agus tú ag taifeadadh |
| `Alt + Shift + L` | Cóipeáil an URL reatha ón bhfeidhmchlár gréasáin nó ón mbrabhsálaí |
| `Alt + Shift + D` | Íoslódáil an físeán ar an leathanach reatha go `~/Videos` |
| `Alt + Space` | Tosaigh/stop deachtú (teastaíonn _Setup > Defaults > Dictation_) |
| `Right Alt` | Coinnigh síos chun deachtú (teastaíonn _Setup > Defaults > Dictation_) |

Le taifeadtaí scáileáin, fiafraíonn an eochair the ar dtús cén fhuaim atá uait, ansin tosaíonn sí ag taifeadadh. Buail arís í chun stopadh. Féach [gabhálacha scáileáin agus taifeadadh](12-screenshots-recording.md) le haghaidh na sonraí.

Tá gach rogha gabhála inrochtana freisin faoi _Trigger > Capture_ i roghchlár Omarchy (`Super + Space`).

## Fógraí

| Eochair The | Feidhm |
| --- | --- |
| `Super + ,` | Gníomhaigh ar an bhfógra is déanaí: oscail é nó brúigh an t-aon chnaipe atá aige, roghnaigh óna roghanna, nó cuir uait é nuair nach bhfuil aon cheann aige |
| `Super + Shift + ,` | Cuir gach fógra uait |
| `Super + Ctrl + ,` | Rialaigh fógraí leis an méarchlár |
| `Super + Alt + ,` | Cuir an fógra is déanaí uait |
| `Super + Shift + Alt + ,` | Oscail stair na bhfógraí |
| `Super + Ctrl + Alt + ,` | Scoránaigh fógraí a chur ina dtost |

## Stíl

| Eochair The | Feidhm |
| --- | --- |
| `Super + Ctrl + T` | Roghnaigh téama nua (freisin `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Roghnaigh cúlra an téama (freisin `Super + Ctrl + Space`) |
| `Super + Backspace` | Scoránaigh trédhearcacht ar fhuinneog |
| `Super + Ctrl + Backspace` | Scoránaigh gné chearnógach aonfhuinneoge |

Cónaíonn íomhánna cúlra breise in `~/.config/omarchy/backgrounds/<theme name>`. Ar fáil freisin trí _Install > Style > Background_ i roghchlár Omarchy.

Tá gach rogha stíle inrochtana freisin faoi _Appearance_ i roghchlár Omarchy (`Super + Space`).

## Scoránaigh

| Eochair The | Feidhm |
| --- | --- |
| `Super + Ctrl + I` | Scoránaigh glasáil nuair a bhíonn díomhaoin |
| `Super + Ctrl + Delete` | Scoránaigh taispeáint an ríomhaire glúine air/as |
| `Super + Ctrl + Alt + Delete` | Scoránaigh scáthánú thaispeáint an ríomhaire glúine |
| `Super + Shift + Space` | Scoránaigh an barra uachtarach |
| `Shift + Mute` | Athraigh go dtí an chéad aschur fuaime eile |
| `Shift + Play` | Athraigh go dtí an chéad fhoinse meán eile |
| `Super + Shift + Backspace` | Scoránaigh bearnaí fuinneog |
| `Super + Ctrl + Alt + F` | Scoránaigh deasc lánscáileáin (barra uachtarach + bearnaí fuinneog) |

## Meabhrúcháin

| Eochair The | Feidhm |
| --- | --- |
| `Super + Ctrl + R` | Socraigh meabhrúchán |
| `Super + Ctrl + Alt + R` | Féach gach meabhrúchán |
| `Super + Ctrl + Shift + R` | Glan gach meabhrúchán |

## Fógraí eolais

| Eochair The | Feidhm |
| --- | --- |
| `Super + Ctrl + Alt + T` | Taispeáin an t-am mar fhógra |
| `Super + Ctrl + Alt + B` | Taispeáin an ceallra mar fhógra |
| `Super + Ctrl + Alt + W` | Scoránaigh an aimsir mar fhógra |

## Tmux

Is í an eochair réimíre ná `Ctrl + Space` (oibríonn `Ctrl + B` freisin). Is féidir leat na naisc seo a athrú in `~/.config/tmux/tmux.conf`.

### Pánaí

| Eochair The | Feidhm |
| --- | --- |
| `Prefix + v` | Scoilt an pána in aice leis (ingearach) |
| `Prefix + h` | Scoilt an pána thíos (cothrománach) |
| `Prefix + x` | Maraigh an pána |
| `Prefix + z` | Scoránaigh súmáil an phána (lánscáileán) |
| `Alt + Enter` | Scoilt an pána thíos (gan réimír) |
| `Alt + Shift + Enter` | Scoilt an pána in aice leis (gan réimír) |
| `Alt + Escape` | Maraigh an pána (gan réimír) |
| `Ctrl + Alt + Arrows` | Bog idir pánaí |
| `Ctrl + Alt + Shift + Arrows` | Athmhéadaigh pánaí |

### Fuinneoga

| Eochair The | Feidhm |
| --- | --- |
| `Prefix + c` | Fuinneog nua |
| `Prefix + k` | Maraigh an fhuinneog |
| `Prefix + r` | Athainmnigh an fhuinneog |
| `Alt + 1-9` | Téigh go fuinneog ar leith |
| `Alt + Arrow Left/Right` | Bog idir fuinneoga |
| `Alt + Shift + Arrow Left/Right` | Bog an fhuinneog ar chlé/ar dheis |

### Seisiúin

| Eochair The | Feidhm |
| --- | --- |
| `Prefix + C` | Seisiún nua |
| `Prefix + K` | Maraigh an seisiún |
| `Prefix + R` | Athainmnigh an seisiún |
| `Prefix + N` | An chéad seisiún eile |
| `Prefix + P` | An seisiún roimhe seo |
| `Alt + Arrow Up/Down` | Bog idir seisiúin |
| `Prefix + s` | Liostaigh seisiúin |
| `Prefix + d` | Scar ón seisiún |

### Mód cóipeála (stíl vi)

| Eochair The | Feidhm |
| --- | --- |
| `Prefix + [` | Téigh isteach sa mhód cóipeála |
| `v` | Tosaigh an roghnú (sa mhód cóipeála) |
| `y` | Cóipeáil an roghnú (sa mhód cóipeála) |

### Ginearálta

| Eochair The | Feidhm |
| --- | --- |
| `Prefix + q` | Athlódáil an chumraíocht |
| `Prefix + ?` | Taispeáin naisc eochracha Tmux |
| `Prefix + :` | Leid ordaithe |

### Feidhmeanna leagan amach Tmux

Ní mór na feidhmeanna seo a rith taobh istigh de sheisiún Tmux.

| Ordú | Feidhm |
| --- | --- |
| `tdl <ai> [<second_ai>]` | Cruthaigh leagan amach forbartha le heagarthóir, AI, agus teirminéal |
| `tdlm <ai> [<second_ai>]` | Cruthaigh leagan amach forbartha in aghaidh an fhochomhadlanna |
| `tsl <count> <command>` | Cruthaigh leagan amach swarm ilphána |

## Teirminéal Ghostty

Suiteáiltear teirminéal Ghostty ag úsáid _Install > Terminal_ trí roghchlár Omarchy.

| Eochair The | Feidhm |
| --- | --- |
| `Ctrl + Shift + E` | Scoilt nua thíos |
| `Ctrl + Shift + O` | Scoilt nua in aice leis |
| `Ctrl + Alt + Arrows` | Bog idir scoilteanna |
| `Super + Ctrl + Shift + Arrows` | Athmhéadaigh an scoilt faoi 10 líne |
| `Super + Ctrl + Shift + Alt + Arrows` | Athmhéadaigh an scoilt faoi 100 líne |
| `Ctrl + Shift + T` | Cluaisín nua |
| `Ctrl + Shift + Arrows` | Bog idir cluaisíní |
| `Alt + Numbers` | Téigh go cluaisín ar leith |
| `Shift + Pg Up/Down` | Scrollaigh an stair |
| `Ctrl + Left mouse` | Oscail an nasc sa bhrabhsálaí |

## Bainisteoir Comhad

| Eochair The | Feidhm |
| --- | --- |
| `Ctrl + L` | Téigh go dtí an chonair |
| `Space` | Réamhamharc ar chomhad (téann saigheada timpeall) |
| `Alt + Up` | Téigh suas go dtí an máthairfhillteán |

## Neovim (w/ lazyvim)

### Nascleanúint

| Eochair The | Feidhm |
| --- | --- |
| `Space` | Taispeáin roghanna ordaithe |
| `Space Space` | Oscail comhad trí chuardach doiléir |
| `Space E` | Scoránaigh an barra taoibh |
| `Space G G` | Taispeáin rialuithe git |
| `Space S G` | Cuardaigh ábhar comhaid |
| `Ctrl + W W` | Léim idir an barra taoibh agus an t-eagarthóir |
| `Ctrl + Left/right arrow` | Athraigh méid an bharra taoibh |
| `Shift + H` | Téigh go dtí an cluaisín comhaid ar chlé |
| `Shift + L` | Téigh go dtí an cluaisín comhaid ar dheis |
| `Space B D` | Dún an cluaisín comhaid |

### Agus tú sa bharra taoibh

| Eochair The | Feidhm |
| --- | --- |
| `A` | Cuir comhad nua leis sa máthair-chomhadlann |
| `Shift + A` | Cuir fochomhadlann nua leis sa máthair-chomhadlann |
| `D` | Scrios an comhad/comhadlann aibhsithe |
| `M` | Bog an comhad/comhadlann aibhsithe |
| `R` | Athainmnigh an comhad/comhadlann aibhsithe |
| `?` | Taispeáin cabhair le haghaidh gach ordaithe |

[Féach gach eochair the Neovim arna gcumrú ag LazyVim](https://www.lazyvim.org/keymaps).

## Emoji Gasta

Is féidir leat `Super + Ctrl + E` a úsáid chun roghnóir emoji iomlán a thaispeáint a chuirfidh an roghnú ar an ngearrthaisce nó is féidir leat na roghanna rochtana gasta seo a úsáid.

| Eochair The | EM | Leid |
| --- | --- | --- |
| `Shift + CapsLock M S` | 😄 | gáire |
| `Shift + CapsLock M C` | 😂 | gol |
| `Shift + CapsLock M L` | 😍 | grá |
| `Shift + CapsLock M V` | ✌️ | bua |
| `Shift + CapsLock M H` | ❤️ | croí |
| `Shift + CapsLock M Y` | 👍 | tá |
| `Shift + CapsLock M N` | 👎 | níl |
| `Shift + CapsLock M F` | 🖕 | fuck |
| `Shift + CapsLock M W` | 🤞 | mian |
| `Shift + CapsLock M R` | 🤘 | rac |
| `Shift + CapsLock M K` | 😘 | póg |
| `Shift + CapsLock M E` | 🙄 | rolladh súl |
| `Shift + CapsLock M I` | 😉 | caochadh |
| `Shift + CapsLock M P` | 🙏 | guí |
| `Shift + CapsLock M D` | 🤤 | ag sileadh seile |
| `Shift + CapsLock M M` | 💰 | airgead |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | tósta |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | beannacht |
| `Shift + CapsLock M A` |💪 | géag |
| `Shift + CapsLock M B` |🤯 | ag séideadh |

## Comhlánuithe Gasta

| Eochair The | Comhlánú |
| --- | --- |
| `Shift + CapsLock Space Space` | — (mdash) |
| `Shift + CapsLock Space N` | D'ainm (mar a cuireadh isteach é le linn na socraithe) |
| `Shift + CapsLock Space E` | Do ríomhphost (mar a cuireadh isteach é le linn na socraithe) |

Is féidir leat tuilleadh de do chuid féin a chur leis trí `~/.XCompose` a chur in eagar, ansin `omarchy restart xcompose` a rith sa teirminéal chun na hathruithe a phiocadh suas.
