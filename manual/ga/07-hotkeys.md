# Eochracha aicearra

Is féidir leat gach príomhcheangal méarchláir a fheiceáil le `Super + K` (ceangail Tmux le `Super + Alt + K` agus ceangail Herdr le `Super + Ctrl + K`).

## Conas a leagtar amach na heochracha aicearra

Tá gach eochair aicearra ar phlána, arna shocrú ag a modhnóirí, agus tá jab amháin ag gach plána. Sin a choinníonn na heochracha aicearra ó bheith ag cumasc le chéile, agus ciallaíonn sé gur féidir leat buille faoi thuairim a thabhairt de ghnáth cá bhfuil rud éigin ina chónaí.

| Plána | Cad atá ina chónaí ann | Samplaí |
| --- | --- | --- |
| `Super + key` | An córas: fuinneoga, spásanna oibre, leaganacha amach, agus croí-roghchláir | `Super + Space` roghchlár Omarchy, `Super + W` dún fuinneog, `Super + F` lánscáileán |
| `Super + Shift + key` | Aipeanna | `Super + Shift + B` brabhsálaí, `Super + Shift + E` ríomhphost, `Super + Shift + N` eagarthóir |
| `Super + Ctrl + key` | Painéil agus roghchláir chórais | `Super + Ctrl + A` fuaim, `Super + Ctrl + N` líonra, `Super + Ctrl + C` roghchlár gabhála |
| `Super + Ctrl + Alt + key` | Gníomhartha tapa agus fógraí | `Super + Ctrl + Alt + T` taispeáin an t-am, `Super + Ctrl + Alt + B` cadhnra, `Super + Ctrl + Alt + C` seat scáileáin |

Má chuireann tú `Alt` le heochair aicearra, tugtar leagan malartach den rud céanna duit, ní rud éigin nach mbaineann leis riamh:

- Osclaíonn `Super + Shift + B` an brabhsálaí; osclaíonn `Super + Shift + Alt + B` fuinneog phríobháideach
- Osclaíonn `Super + Shift + E` ríomhphost; tosaíonn `Super + Shift + Alt + E` ceann nua
- Téann `Super + F` go lánscáileán; téann `Super + Alt + F` go lánleithead
- Osclaíonn `Super + Ctrl + C` an roghchlár gabhála; scipeálann `Super + Ctrl + Alt + C` an roghchlár agus glacann sé seat scáileáin

Agus eochair aicearra á cur leis:

1. Roghnaigh an plána óna ndéanann sé, ansin roghnaigh an eochair.
2. Ná bog eochair aicearra atá ann cheana chun spás a dhéanamh. Aimsigh eochair shaor ar an bplána ceart.
3. Ná húsáid `Alt` ach amháin le haghaidh leagan malartach den eochair aicearra gan é.

Briseann cúpla eochair aicearra na rialacha seo mar go bhfuil siad áisiúil. Bogann nó aisiompaíonn `Shift` le saighead nó le `Tab` in ionad aip a oscailt, agus oibríonn `Print`, na heochracha meán, `Alt + Tab`, agus `Ctrl + Alt + Del` ar an mbealach a dhéanann siad i ngach áit eile. Is eisceachtaí iad, ní patrúin le cóipeáil.

Mura n-oireann réamhshocrú duit (abair gur mian leat `Super + Shift + S` le haghaidh seatanna scáileáin mar atá ar Windows), athcheangail é in `~/.config/hypr/bindings.lua`.

## Nascleanúint

| Eochair aicearra                  | Feidhm              |
| ----------------------- | --------------------- |
| `Super + Space`           | Roghchlár Omarchy (aipeanna agus gach rud eile)    |
| `Super + Alt + Space` | Eangach aipeanna |
| `Super + Escape` | Roghchlár an chórais (cuir ar fionraí, atosaigh, srl)  |
| `Super + Ctrl + L` | Glasáil an ríomhaire |
| `Super + W` or `Super + Q` | Dún fuinneog             |
| `Ctrl + Alt + Del` | Dún gach fuinneog |
| `Super + K` | Taispeáin gach eochair aicearra |
| `Super + Alt + K` | Taispeáin eochracha aicearra tmux |
| `Super + Ctrl + K` | Taispeáin eochracha aicearra herdr |
| `Super + M` | Íoslaghdaigh fuinneog chuig an doc |
| `Super + T`               | Scoránaigh fuinneog idir tíliú/ar snámh             |
| `Super + J` | Scoránaigh suíomh na fuinneoige (cothrománach/ingearach) |
| `Super + O`               | Scoránaigh fuinneog a phreabadh isteach i sticky'n'floating |
| `Super + L`               | Rohlaigh trí na leaganacha amach dwindle, ar snámh, agus scrollaithe |
| `Super + Alt + L`         | Rohlaigh trí na leaganacha amach ar gcúl |
| `Super + F`                 | Téigh go lánscáileán              |
| `Super + Alt + F`                 | Téigh go lánleithead              |
| `Super + Ctrl + F`                 | Téigh go lánscáileán taobh istigh den fhuinneog              |
| `Super + 1…9/0`         | Léim go spás oibre ar leith (is é 0 ná 10) ar an monatóir atá i bhfócas |
| `Super + Tab` | Léim go dtí an chéad spás oibre eile ar an monatóir atá i bhfócas |
| `Super + Shift + Tab` | Léim go dtí an spás oibre roimhe ar an monatóir atá i bhfócas |
| `Super + Ctrl + Tab` | Léim go dtí an spás oibre roimhe seo ar an monatóir atá i bhfócas |
| `Super + Shift + 1…9/0` | Bog fuinneog go spás oibre ar an monatóir atá i bhfócas |
| `Super + Shift + Alt + 1…9/0` | Bog fuinneog go spás oibre ar an monatóir atá i bhfócas gan leanúint |
| `Super + S` | Scoránaigh an scratchpad iomlán |
| `Super + Alt + S` | Bog fuinneog go dtí an scratchpad iomlán |
| `Super + the key above Tab` (grave ar leaganacha amach US) | Scoránaigh consól Quake |
| `Super + Shift + the key above Tab` (grave ar leaganacha amach US) | Bog fuinneog go consól Quake |
| `Super + Shift + Ctrl + Arrows` | Bog fuinneog go dtí an monatóir sa treo sin |
| `Super + Shift + Alt + Arrows` | Bog spás oibre go dtí an monatóir sa treo sin |
| `Super + Arrow`  | Bog an fócas go fuinneog i dtreo na saighde, ag trasnú go dtí an monatóir ar an taobh sin ag imeall an scáileáin |
| `Super + Shift + Arrow`  | Malartaigh fuinneog le ceann eile i dtreo na saighde, lena n-áirítear ceann ar an monatóir ar an taobh sin |
| `Super + Minus` | Leathnaigh fuinneog ar chlé |
| `Super + Equal` | Crap fuinneog ar chlé |
| `Super + Shift + Minus` | Crap fuinneog suas |
| `Super + Shift + Equal` | Leathnaigh fuinneog síos |
| `Super + Alt + Minus/Equal` | An t-athrú méide céanna i gcéimeanna níos lú |
| `Super + Ctrl + Minus/Equal` | An t-athrú méide céanna i gcéimeanna níos mó |
| `Super + Alt + Home` | Sábháil leithead na fuinneoige |
| `Super + Home` | Athchóirigh leithead sábháilte na fuinneoige |
| `Super + Left Mouse` | Tarraing fuinneog thart |
| `Super + Right Mouse` | Athraigh méid na fuinneoige |
| `Super + Scroll Wheel` | Scrollaigh trí spásanna oibre ar an monatóir atá i bhfócas |
| `Super + G`               | Scoránaigh grúpáil fuinneog      |
| `Super + Alt + G`               | Bog fuinneog amach as an ngrúpáil      |
| `Super + Alt + Tab`               | Rohlaigh idir fuinneoga sa ghrúpáil      |
| `Super + Alt + Shift + Tab`               | Rohlaigh ar gcúl idir fuinneoga sa ghrúpáil      |
| `Super + Alt + Scroll Wheel` | Rohlaigh idir fuinneoga sa ghrúpáil |
| `Super + Alt + 1/2/3/4/5`               | Léim go fuinneog ar leith sa ghrúpáil      |
| `Super + Alt + Arrow`  | Bog fuinneog isteach sa ghrúpáil i dtreo na saighde, lena n-áirítear ceann ar an monatóir ar an taobh sin |
| `Super + Ctrl + Left/Right`  | Bog idir fuinneoga taobh istigh de ghrúpa tílithe |
| `Super + Ctrl + Z` | Zúmáil isteach ar an scáileán (arís le haghaidh tuilleadh zúmála) |
| `Super + Ctrl + Alt + Z` | Zúmáil amach go hiomlán ón scáileán |
| `Super + /` | Céim ar aghaidh trí roghanna scálaithe an mhonatóra |
| `Super + Alt + /` | Céim ar gcúl trí roghanna scálaithe an mhonatóra |
| `Alt + Tab` | Rohlaigh ar aghaidh trí fhuinneoga ar an spás oibre gníomhach |
| `Alt + Shift + Tab` | Rohlaigh ar gcúl trí fhuinneoga ar an spás oibre gníomhach |
| `Ctrl + Alt + Tab`| Rohlaigh an fócas ar aghaidh trí mhonatóirí |
| `Ctrl + Alt + Shift + Tab`| Rohlaigh an fócas ar gcúl trí mhonatóirí |
| `Super + I` | Athraigh teanga ionchuir (le níos mó ná leagan amach nó modh ionchuir amháin) |
| `Super + Shift + I` | Athraigh teanga ionchuir ar ais |

Ar thaibhleog tadhaill, aistríonn svaidhpeanna trí mhéar agus ceithre mhéar spásanna oibre, bogann siad fuinneoga, agus osclaíonn siad an roghchlár agus consól Quake; féach [méarchlár, luch, agus taibhleog tadhaill](34-keyboard-mouse-trackpad.md) le haghaidh na ngothaí.

Úsáideann athrú méide an dá eochair ar dheis 0, cibé rud a phriontálann do mhéarchlár orthu: `-` agus `=` ar mhéarchláir US, `+` agus `´` ar an Danmhairgis agus ar an tSualainnis, `+` agus `\` ar an Ioruais, `ß` agus `´` ar an nGearmáinis, `'` agus `¡` ar an Spáinnis, agus `-` agus `^` ar an tSeapáinis (JIS). Liostaíonn `Super + K` iad mar a phriontálann do mhéarchlár iad. Ar JIS, is é `Super + ^` ná `Super + Equal`, agus is é `Super + Shift + -` (a chlóscríobhann `=`) ná `Super + Shift + Minus`. Úsáideann scálú monatóra agus an bainisteoir pasfhocal `/`; ar leaganacha amach nach gclóscríobhann `/` ach le Shift, mar a dhéanann an chuid is mó de na cinn Eorpacha, úsáideann siad an eochair ar chlé ón Shift deas ina ionad (`-` ar an Danmhairgis agus ar an nGearmáinis).

## Rialuithe an chórais

| Eochair aicearra                  | Feidhm              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Painéal fuaime    |
| `Super + Ctrl + B`           | Painéal Bluetooth    |
| `Super + Ctrl + N`           | Painéal Wifi/líonra    |
| `Super + Ctrl + D`           | Painéal taispeána    |
| `Super + Ctrl + P`           | Painéal cumhachta    |
| `Super + Ctrl + X`           | Painéal gníomhairí    |
| `Super + Ctrl + Alt + D`           | Painéal féilire    |
| `Super + Ctrl + Alt + E`           | Painéal cloig dhomhanda    |
| `Super + Ctrl + 1-9`           | Scoránaigh painéal an bharra de réir suímh    |
| `Super + Ctrl + S` | Roghchlár comhroinnte (trí LocalSend) |
| `Super + Ctrl + C` | Rialuithe gabhála (seat scáileáin/-taifeadadh/roghnóir) |
| `Super + Ctrl + O` | Scoránaigh roghchlár |
| `Super + Ctrl + H` | Roghchlár crua-earraí |
| `Super + Ctrl + E` | Roghnóir emoji |
| `Super + Ctrl + .` | Traschódaigh meáin |
| `Super + Shift + Ctrl + A` | Tosaigh do ghníomhaire réamhshocraithe |
| `Power` eochair | Roghchlár an chórais |
| `Super + Shift + Copilot` eochair | Roghchlár Omarchy |

## Coigeartuithe

| Eochair aicearra                  | Feidhm              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Uasghile an scáileáin |
| `Shift + Brightness Down` | Íosghile an scáileáin |
| `Alt + Brightness Up/Down` | Athruithe gile beachta 1% |
| `Alt + Volume Up/Down` | Athruithe toirte beachta 1% |
| `Keyboard Brightness Up/Down` | Cúlsholas an mhéarchláir níos gile/níos doiléire |
| `Keyboard Backlight` | Rohlaigh leibhéil chúlsholais an mhéarchláir |
| `Ctrl + Brightness Up/Down` | Cúlsholas an mhéarchláir níos gile/níos doiléire, ar mhéarchláir gan a n-eochracha féin |
| `Mic Mute` | Balbhaigh an micreafón |
| `Shift + Mute` | Athraigh an t-aschur fuaime |
| `Touchpad Toggle` | Cas an taibhleog tadhaill air nó as |
| `Display` eochair | Rohlaigh leagan amach an spáis oibre |
| `Alt + Play` | An chéad traic eile |
| `Alt + Shift + Play` | An traic roimhe |

## Aipeanna a sheoladh

| Eochair aicearra                  | Feidhm              |
| ----------------------- | --------------------- |
| `Super + Return`           | Teirminéal    |
| `Super + Alt + Return` | Teirminéal Tmux |
| `Super + Ctrl + Return` | Herdr (bainisteoir gníomhairí) |
| `Super + Shift + Return` or `Super + Shift + B`  | Brabhsálaí    |
| `Super + Shift + Alt + B`           | Brabhsálaí (príobháideach/incognito)    |
| `Super + Shift + F`           | Bainisteoir comhad    |
| `Super + Shift + Alt + F`           | Bainisteoir comhad in cwd an teirminéil    |
| `Super + Shift + M`           | Ceol (Spotify)    |
| `Super + Shift + Alt + M`           | Ceol (cliamp)    |
| `Super + Shift + /`           | Bainisteoir pasfhocal (1password)    |
| `Super + Shift + Q` or `Calculator` eochair  | Áireamhán (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, nuair a bheidh sé suiteáilte)    |
| `Super + Shift + T`           | Gníomhaíocht (btop)    |
| `Super + Shift + N`           | Eagarthóir (Plain, nó do réamhshocrú roghnaithe)  |
| `Super + Shift + C`           | Féilire ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | Ríomhphost ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Ríomhphost nua ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Teachtaire (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Teachtaire (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Teachtaire (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Scríbhneoireacht (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (postáil nua) |
| `Super + Shift + Y`           | YouTube |

Athraigh/cuir ceangail leis in `~/.config/hypr/bindings.lua`.

## Gearrthaisce uilíoch

| Eochair aicearra                  | Feidhm              |
| ----------------------- | --------------------- |
| `Super + A`           | Roghnaigh gach rud in aipeanna a thacaíonn le `Ctrl + A`    |
| `Super + C`           | Cóipeáil    |
| `Super + X`           | Gearr (ní sa teirminéal)    |
| `Super + V`           | Greamaigh    |
| `Super + Ctrl + V`           | Bainisteoir gearrthaisce    |

De ghnáth ar Linux, bíonn `Ctrl + Shift + C/V` ag teastáil uait chun copy'n'paste a dhéanamh sa teirminéal agus `Ctrl + C/V` chun é a dhéanamh i ngach áit eile. Oibríonn na heochracha aicearra gearrthaisce aontaithe Omarchy seo i ngach áit.

## Gabháil

| Eochair aicearra              | Feidhm                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Seat scáileáin                      |
| `Super + Ctrl + Alt + C`            | Seat scáileáin (an seat céanna, do mhéarchláir gan eochair Print Screen) |
| `Super + Ctrl + C` | Roghchlár gabhála |
| `Alt + Print Screen`            | Taifeadadh scáileáin                     |
| `Super + Shift + Ctrl + Alt + C` | Taifeadadh scáileáin gan fuaim, ag scipeáil an roghchláir (brúigh arís chun stopadh) |
| `Super + Print Screen` | Roghnóir dathanna |
| `Super + Ctrl + Print Screen` | Eastóscadh téacs chuig an ngearrthaisce |
| `Super + Alt + [` | Déan forleagan an cheamara gréasáin níos lú agus tú ag taifeadadh |
| `Super + Alt + ]` | Déan forleagan an cheamara gréasáin níos mó agus tú ag taifeadadh |
| `Alt + Shift + L` | Cóipeáil an URL reatha ón aip ghréasáin nó ón mbrabhsálaí |
| `Alt + Shift + D` | Íoslódáil an físeán ar an leathanach reatha chuig `~/Videos` |
| `Alt + Space` | Tosaigh/stop deachtú (teastaíonn _Setup > Defaults > Dictation_) |
| `Right Alt` | Coinnigh síos chun deachtú (teastaíonn _Setup > Defaults > Dictation_) |

Le taifeadtaí scáileáin, fiafraíonn an eochair aicearra ar dtús cén fhuaim atá uait, ansin tosaíonn sé ag taifeadadh. Brúigh arís é chun stopadh. Féach [seatanna scáileáin agus taifeadadh](12-screenshots-recording.md) le haghaidh na sonraí.

Tá gach rogha gabhála inrochtana freisin faoi _Trigger > Capture_ sa roghchlár Omarchy (`Super + Space`).

## Fógraí

| Eochair aicearra                  | Feidhm              |
| ----------------------- | --------------------- |
| `Super + ,` | Gníomhaigh ar an bhfógra is déanaí: oscail é nó brúigh a chnaipe aonair, roghnaigh óna roghanna, nó cuir uait é nuair nach bhfuil aon cheann aige  |
| `Super + Shift + ,` | Cuir gach fógra uait |
| `Super + Ctrl + ,` | Rialaigh fógraí leis an méarchlár  |
| `Super + Alt + ,` | Cuir an fógra is déanaí uait  |
| `Super + Shift + Alt + ,` | Oscail stair na bhfógraí  |
| `Super + Ctrl + Alt + ,` | Scoránaigh fógraí a chur ina dtost  |

## Stíl

| Eochair aicearra                  | Feidhm              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Roghnaigh téama nua (freisin `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Roghnaigh cúlra téama (freisin `Super + Ctrl + Space`) |
| `Super + Backspace` | Scoránaigh trédhearcacht ar fhuinneog |
| `Super + Ctrl + Backspace` | Scoránaigh gné chearnógach aonfhuinneoge |

Tá íomhánna cúlra breise ina gcónaí in `~/.config/omarchy/backgrounds/<theme name>`. Ar fáil freisin trí _Install > Style > Background_ sa roghchlár Omarchy.

Tá gach rogha stíle inrochtana freisin faoi _Appearance_ sa roghchlár Omarchy (`Super + Space`).

## Scoránaigh

| Eochair aicearra                  | Feidhm              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Scoránaigh glasáil nuair a bhíonn sé díomhaoin |
| `Super + Ctrl + Delete` | Scoránaigh taispeáint an ríomhaire glúine air/as |
| `Super + Ctrl + Alt + Delete` | Scoránaigh scáthánú thaispeáint an ríomhaire glúine |
| `Super + Shift + Space` | Scoránaigh an barra uachtarach  |
| `Shift + Mute` | Athraigh go dtí an chéad aschur fuaime eile |
| `Shift + Play` | Athraigh go dtí an chéad fhoinse meán eile |
| `Super + Shift + Backspace` | Scoránaigh bearnaí fuinneog |
| `Super + Ctrl + Alt + F` | Scoránaigh deasc lánscáileáin (barra uachtarach + bearnaí fuinneog) |

## Meabhrúcháin

| Eochair aicearra                  | Feidhm              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Socraigh meabhrúchán  |
| `Super + Ctrl + Alt + R` | Féach gach meabhrúchán  |
| `Super + Ctrl + Shift + R` | Glan gach meabhrúchán  |

## Fógraí eolais

| Eochair aicearra                  | Feidhm              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Taispeáin an t-am mar fhógra  |
| `Super + Ctrl + Alt + B` | Taispeáin an cadhnra mar fhógra  |
| `Super + Ctrl + Alt + W` | Scoránaigh an aimsir mar fhógra  |

## Tmux

Is é `Ctrl + Space` an eochair réimíre (`Ctrl + B` a oibríonn freisin). Is féidir leat na ceangail seo a athrú in `~/.config/tmux/tmux.conf`.

### Pánaí

| Eochair aicearra                  | Feidhm              |
| ----------------------- | --------------------- |
| `Prefix + v` | Scoilt pána in aice leis (ingearach) |
| `Prefix + h` | Scoilt pána thíos (cothrománach) |
| `Prefix + x` | Maraigh pána |
| `Prefix + z` | Scoránaigh zúmáil pána (lánscáileán) |
| `Alt + Enter` | Scoilt pána thíos (gan réimír) |
| `Alt + Shift + Enter` | Scoilt pána in aice leis (gan réimír) |
| `Alt + Escape` | Maraigh pána (gan réimír) |
| `Ctrl + Alt + Arrows` | Bog idir pánaí |
| `Ctrl + Alt + Shift + Arrows` | Athraigh méid pánaí |

### Fuinneoga

| Eochair aicearra                  | Feidhm              |
| ----------------------- | --------------------- |
| `Prefix + c` | Fuinneog nua |
| `Prefix + k` | Maraigh fuinneog |
| `Prefix + r` | Athainmnigh fuinneog |
| `Alt + 1-9` | Téigh go fuinneog ar leith |
| `Alt + Arrow Left/Right` | Bog idir fuinneoga |
| `Alt + Shift + Arrow Left/Right` | Bog fuinneog ar chlé/ar dheis |

### Seisiúin

| Eochair aicearra                  | Feidhm              |
| ----------------------- | --------------------- |
| `Prefix + C` | Seisiún nua |
| `Prefix + K` | Maraigh seisiún |
| `Prefix + R` | Athainmnigh seisiún |
| `Prefix + N` | An chéad seisiún eile |
| `Prefix + P` | An seisiún roimhe |
| `Alt + Arrow Up/Down` | Bog idir seisiúin |
| `Prefix + s` | Liostaigh seisiúin |
| `Prefix + d` | Scar ón seisiún |

### Mód cóipeála (stíl vi)

| Eochair aicearra                  | Feidhm              |
| ----------------------- | --------------------- |
| `Prefix + [` | Téigh isteach sa mhód cóipeála |
| `v` | Tosaigh an roghnúchán (sa mhód cóipeála) |
| `y` | Cóipeáil an roghnúchán (sa mhód cóipeála) |

### Ginearálta

| Eochair aicearra                  | Feidhm              |
| ----------------------- | --------------------- |
| `Prefix + q` | Athlódáil an chumraíocht |
| `Prefix + ?` | Taispeáin eochaircheangail Tmux |
| `Prefix + :` | Leid ordaithe |

### Feidhmeanna leagan amach Tmux

Ní mór na feidhmeanna seo a rith taobh istigh de sheisiún Tmux.

| Ordú | Feidhm |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Cruthaigh leagan amach forbartha le heagarthóir, AI, agus teirminéal |
| `tdlm <ai> [<second_ai>]` | Cruthaigh leagan amach forbartha in aghaidh an fho-eolaire |
| `tsl <count> <command>` | Cruthaigh leagan amach saithe ilphána |

## Teirminéal Ghostty

Suiteáiltear teirminéal Ghostty ag úsáid _Install > Terminal_ trí roghchlár Omarchy.

| Eochair aicearra                  | Feidhm              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Scoilt nua thíos |
| `Ctrl + Shift + O` | Scoilt nua in aice leis |
| `Ctrl + Alt + Arrows` | Bog idir scoilteanna |
| `Super + Ctrl + Shift + Arrows` | Athraigh méid na scoilte faoi 10 líne |
| `Super + Ctrl + Shift + Alt + Arrows` | Athraigh méid na scoilte faoi 100 líne |
| `Ctrl + Shift + T` | Táb nua  |
| `Ctrl + Shift + Arrows` | Bog idir tába |
| `Alt + Numbers` | Téigh go táb ar leith |
| `Shift + Pg Up/Down` | Scrollaigh an stair |
| `Ctrl + Left mouse` | Oscail an nasc sa bhrabhsálaí |

## Bainisteoir Comhad

| Eochair aicearra              | Feidhm                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Téigh go conair                     |
| `Space`               | Réamhfhéach ar chomhad (téann saigheada thart) |
| `Alt + Up`       | Téigh suas go dtí an fillteán tuismitheora        |

## Neovim (w/ lazyvim)

### Nascleanúint

| Eochair aicearra                   | Feidhm                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Taispeáin roghanna ordaithe            |
| `Space Space`              | Oscail comhad trí chuardach doiléir      |
| `Space E`                  | Scoránaigh an barra taoibh                  |
| `Space G G`                | Taispeáin rialuithe git               |
| `Space S G`                | Cuardaigh ábhar comhaid             |
| `Ctrl + W W`               | Léim idir an barra taoibh agus an t-eagarthóir |
| `Ctrl + Left/right arrow`  | Athraigh méid an bharra taoibh          |
| `Shift + H`                      | Téigh go táb comhaid ar chlé             |
| `Shift + L`                      | Téigh go táb comhaid ar dheis            |
| `Space B D`                | Dún táb comhaid                  |

### Agus tú sa bharra taoibh

| Eochair aicearra                   | Feidhm                        |
| ------------------------ | ------------------------------- |
| `A`                        | Cuir comhad nua leis san eolaire tuismitheora      |
| `Shift + A`                | Cuir fo-eolaire nua leis san eolaire tuismitheora    |
| `D`                        | Scrios an comhad/an t-eolaire aibhsithe     |
| `M`                        | Bog an comhad/an t-eolaire aibhsithe       |
| `R`                        | Athainmnigh an comhad/an t-eolaire aibhsithe     |
| `?`                        | Taispeáin cabhair le haghaidh gach ordaithe      |

[Féach gach eochair aicearra Neovim arna cumrú ag LazyVim](https://www.lazyvim.org/keymaps).

## Emoji Tapa

Is féidir leat `Super + Ctrl + E` a úsáid chun roghnóir emoji iomlán a thaispeáint a chuirfidh an roghnúchán ar an ngearrthaisce nó is féidir leat na roghanna rochtana tapa seo a úsáid.

| Eochair aicearra       | EM | Leid       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | gáire      |
| `Shift + CapsLock M C` | 😂 | gol        |
| `Shift + CapsLock M L` | 😍 | grá       |
| `Shift + CapsLock M V` | ✌️ | bua    |
| `Shift + CapsLock M H` | ❤️ | croí      |
| `Shift + CapsLock M Y` | 👍 | sea        |
| `Shift + CapsLock M N` | 👎 | níl         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | guí       |
| `Shift + CapsLock M R` | 🤘 | rac       |
| `Shift + CapsLock M K` | 😘 | póg       |
| `Shift + CapsLock M E` | 🙄 | rolladh súl    |
| `Shift + CapsLock M I` | 😉 | sméideadh súile       |
| `Shift + CapsLock M P` | 🙏 | urnaí |
| `Shift + CapsLock M D` | 🤤 | ag sileadh seile      |
| `Shift + CapsLock M M` | 💰 | airgead      |
| `Shift + CapsLock M X` | 🎉 | ceiliúradh |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | tósta      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | beannacht |
| `Shift + CapsLock M A` |💪 | lámh |
| `Shift + CapsLock M B` |🤯 | séideadh |

## Comhlánaithe Tapa

| Eochair aicearra       | Comhlánú       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | D'ainm (mar a cuireadh isteach é ag an socrú)  |
| `Shift + CapsLock Space E` | Do ríomhphost (mar a cuireadh isteach é ag an socrú)  |

Is féidir leat níos mó díobh féin a chur leis trí `~/.XCompose` a chur in eagar, ansin `omarchy restart xcompose` a rith sa teirminéal chun na hathruithe a phiocadh suas.
