# Nuashonruithe

Coinníonn iontráil amháin sa roghchlár gach rud cothrom le dáta: _Update > Omarchy_ sa roghchlár Omarchy (`Super + Space`), nó `omarchy update` sa teirminéal. Nuashonraíonn sé Omarchy féin agus gach pacáiste ar an gcóras, agus tógann sé [seat](48-system-snapshots.md) ar dtús, mar sin ní bhíonn nuashonrú dona níos faide riamh ná atosaigh amháin ó bheith curtha ar ceal.

Nuair a bhíonn eisiúint nua ar fáil, feictear deilbhín saigheade ciorclaí ar thaobh na láimhe deise de do chlog. Cliceáil é agus tosóidh an próiseas nuashonraithe.

![An deilbhín nuashonraithe in aice leis an gclog sa bharra uachtarach](images/update-available.webp)

### Cad a dhéanann nuashonrú

Tá Omarchy féin suiteáilte mar phacáistí rialta pacman (is é pacman bainisteoir pacáistí Arch) ón [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs). Déanann nuashonrú:

1. Tógann sé seat den chóras mar atá sé.
2. Suiteálann sé [an eisiúint is déanaí de Omarchy](https://github.com/omacom/omarchy/releases) agus nuashonraíonn sé gach pacáiste córais ón [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror).
3. Ritheann sé aon aistrithe atá ar feitheamh, na scripteanna beaga a thugann do shocrú reatha i gcomhréir leis an eisiúint nua.
4. Nuashonraíonn sé pacáistí ón [AUR](https://aur.archlinux.org/), má tá aon cheann suiteáilte agat.

### Ná nuashonraigh le pacman nó yay go díreach

Má tá taithí agat ar Arch cheana féin, b'fhéidir go mbeadh cathú ort `pacman -Syu` nó `yay -Syu` a rith tú féin. Ach ansin chaillfeá an seat, na haistrithe, agus na nuashonruithe cumraíochta a ritheann Omarchy in éineacht le pacáistí nua. Sin é an fáth a stopann Omarchy uasghrádú díreach córais agus a threoraíonn sé thú chuig `omarchy update` ina áit. (Má tá a fhios agat i ndáiríre cad atá á dhéanamh agat, inseoidh an garda duit conas é a sheachaint le haghaidh idirbheart amháin.)

### Ag filleadh ar ais ó nuashonruithe dona

Má bhíonn fadhb agat tar éis nuashonraithe, cuir an córas ar ais go dtí an seat a tógadh díreach roimhe. Roghnaigh _System > Snapshots_ sa roghchlár Omarchy, nó coinnigh `Space` agus an meaisín ag tosú, agus roghnaigh an seat ó roimh an nuashonrú. Ar shuiteálacha níos sine a thosaíonn le Limine, brúigh eochair ar bith agus Limine ag tosú agus roghnaigh an seat ansin. Féach [seataí córais](48-system-snapshots.md) le haghaidh an nóis imeachta iomláin, lena n-áirítear cad atá le déanamh nuair nach dtosóidh an meaisín ar chor ar bith.

Más iad do chomhaid chumraíochta atá briste seachas an nuashonrú, féach [athshocrú chuig na réamhshocruithe](44-dotfiles.md#resetting-to-the-defaults).

### Nuashonruithe firmware

Ní hiad do phacáistí an t-aon rud a théann as dáta. Seolann go leor ríomhairí glúine agus forimeallaigh firmware BIOS, SSD, agus dugála tríd an Linux Vendor Firmware Service, agus gheobhaidh agus suiteálfaidh _Update > Firmware_ sa roghchlár Omarchy cibé rud atá ag fanacht le do chrua-earraí. Suiteálann sé `fwupd` an chéad uair a ritheann tú é. Ní féidir go leor firmware a scríobh ach amháin le linn atosaigh, mar sin ná bíodh iontas ort má iarrtar ceann ort.

Nuair is gá duit socrú a athrú sa BIOS féin, coinnigh `Alt` sa roghchlár córais (`Super + Escape`) agus athraíonn _Reboot_ ina _Reboot to BIOS_, a atosaíonn díreach isteach i socrú an firmware gan ort an eochair cheart a ghabháil ag an tosaithe. Ón teirminéal, is é `omarchy system firmware` é.

### Ceithre chainéal

Cinneann cainéal cé chomh úr agus atá do nuashonruithe. Ba chóir don chuid is mó daoine fanacht ar stable.

| Cainéal | Cad a fhaigheann tú | Cé dó atá sé |
| --- | --- | --- |
| stable | Na [heisiúintí oifigiúla](https://github.com/omacom/omarchy/releases/), móide an [scáthán cobhsaí Omarchy Arch](https://github.com/omacom-io/omarchy-mirror), a ritheann mí amháin taobh thiar de na pacáistí is déanaí de Arch ionas go ngabhtar neamh-chomhoiriúnachtaí nua sula gcuireann siad fadhbanna ort | Gach duine. Tosaíonn suiteálacha nua anseo (edge ar Apple Silicon, áit ar féidir leat stable a roghnú faoi _Update > Channel_). |
| RC | Iarrthóir eisiúna na chéad mhóreisiúna eile, le haghaidh bailíochtaithe dheireanaigh | Aon duine ar mian leis cabhrú leis an snas deireanach. Tar agus bígí linn in #omarchy-release-candidates ar an Discord. |
| edge | Na tógálacha forbartha is déanaí de Omarchy, agus na pacáistí is déanaí de Arch chomh luath agus a bhíonn siad ar fáil | Daoine a bhfuil taithí acu ar Linux agus a bhfuil a fhios acu conas córas a bhfuil fadhbanna aige a aisghabháil, agus ar mian leo cabhrú le fadhbanna a aimsiú go luath. |
| dev | Omarchy nasctha go díreach le seiceáil amach git den chód foinseach in `~/omarchy`, in éineacht leis na pacáistí edge | Úsáideoirí Linux a bhfuil taithí acu agus atá ag obair go díreach ar Omarchy, agus atá sásta glacadh le briseadh. |

Athraigh idir cainéil trí _Update > Channel_ a úsáid ón roghchlár Omarchy, nó `omarchy channel set <stable|rc|edge|dev>` sa teirminéal, le `omarchy channel current` chun a fheiceáil cá bhfuil tú.

### Ag athrú eithní

Is í an eithne croí Linux, an chuid a labhraíonn le do chrua-earraí. Tosaíonn Omarchy a eithne `linux-omarchy` féin, ach is féidir leat cinn eile a choinneáil suiteáilte in aice leis, amhail an eithne stoic Arch `linux` nó tógáil thurgnamhach atá á tástáil agat.

Nuair a bhíonn níos mó ná ceann amháin ann, liostaíonn _Update > Kernel_ sa roghchlár Omarchy iad le tic in aice leis an gceann a thosaíonn de réir réamhshocraithe. Roghnaigh ceann eile, cuir isteach d'fhocal faire uair amháin, agus tosóidh sé tar éis an chéad atosaigh eile. Fanann na heithní eile sa roghchlár tosaithe, mar sin is féidir leat ceann a roghnú de láimh fós má chuireann an réamhshocrú nua trioblóid ort.

Sa teirminéal:

- Taispeánann `omarchy kernel` an réamhshocrú reatha.
- Taispeánann `omarchy kernel list` a bhfuil suiteáilte.
- Athraíonn `omarchy kernel set <kernel>` é.
