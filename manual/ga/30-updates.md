# Nuashonruithe

Coinnítear Omarchy agus do phacáistí cothrom le dáta trí _Nuashonrú > Omarchy_ sa roghchlár Omarchy (`Super + Space`).

Suiteáiltear Omarchy féin mar phacáistí rialta pacman ón [Stór Pacáistí Omarchy](https://github.com/omacom-io/omarchy-pkgs), mar sin suiteálann nuashonrú [an eisiúint is déanaí de Omarchy](https://github.com/omacom/omarchy/releases), ritheann sé aon imirce ar feitheamh chun do chóras a chur i sionc leis an gceann is déanaí, agus nuashonraíonn sé gach pacáiste córais ón [Scáthán Arch Omarchy](https://github.com/omacom-io/omarchy-mirror) agus [AUR](https://aur.archlinux.org/) (má tá aon phacáistí AUR suiteáilte agat).

Nuair a dhéantar eisiúintí nua, beidh deilbhín saighead chiorclaigh le feiceáil ar dheis do chloig. Cliceáil air agus tosóidh an próiseas nuashonraithe.

![update-available](images/update-available.webp)

### Ceithre chainéal

Nuashonraítear Omarchy ar feadh ceithre chainéal: stable, RC, edge, agus dev. Tosaíonn suiteálacha nua ar an gcainéal stable (edge ar Apple Silicon, áit ar féidir leat stable a roghnú faoi _Nuashonrú > Cainéal_), a leanann na [heisiúintí oifigiúla](https://github.com/omacom/omarchy/releases/), chomh maith leis an [scáthán cobhsaí Arch Omarchy](https://github.com/omacom-io/omarchy-mirror) atá mí amháin taobh thiar den cheann is déanaí, ionas gur féidir linn aon neamh-chomhoiriúnachtaí nua a aimsiú a dteastaíonn athruithe cumraíochta uathu sula gcruthaíonn siad fadhbanna do dhaoine.

Ach más mian leat cuidiú leis na fadhbanna féideartha sin a aimsiú, is féidir leat rith ar an gcainéal edge. Coinneoidh sé sin do phacáistí Omarchy ag leanúint na leaganacha forbartha is déanaí, agus ligeann sé duit nuashonrú chuig na pacáistí Arch is déanaí chomh luath agus a bhíonn siad ar fáil. Níor cheart duit é seo a dhéanamh ach amháin má tá taithí agat ar Linux, agus má tá a fhios agat conas córas a bhfuil fadhbanna aige a aisghabháil.

Roimh aon mhóreisiúint nua, beimid ag déanamh bailíochtaithe deiridh ag baint úsáide as an gcainéal RC. Má tá suim agat cuidiú leis an snas deiridh, tar agus bí linn i #omarchy-release-candidates ar an Discord.

Ar deireadh, tá an cainéal dev ann, a nascann Omarchy go díreach le seiceáil amach git den chód foinseach i `~/omarchy`, in éineacht leis na pacáistí edge. Níor cheart duit an cainéal seo a úsáid ach amháin más úsáideoir Linux le taithí tú, ag obair go díreach ar Omarchy, agus toilteanach briseadh a fhulaingt.

Is féidir leat aistriú idir cainéil ag baint úsáide as _Nuashonrú > Cainéal_ ón roghchlár Omarchy (nó `omarchy channel set <stable|rc|edge|dev>` sa teirminéal, le `omarchy channel current` chun a fheiceáil cá bhfuil tú).

### Eithní a athrú

Tosaíonn Omarchy a eithne féin `linux-omarchy`, ach is féidir leat cinn eile a choinneáil suiteáilte in aice leis, cosúil leis an eithne stoc Arch `linux` nó leagan turgnamhach atá á thástáil agat. Nuair a bhíonn níos mó ná ceann amháin ann, liostaíonn _Nuashonrú > Eithne_ sa roghchlár Omarchy iad le tic in aice leis an gceann a thosaíonn mar réamhshocrú. Roghnaigh ceann eile, cuir isteach d'fhocal faire uair amháin, agus tosóidh sé tar éis an chéad atosaigh eile. Fanann na heithní eile sa roghchlár tosaithe, mar sin is féidir leat ceann a roghnú de láimh fós má chruthaíonn an réamhshocrú nua trioblóid duit. Sa teirminéal, is é `omarchy kernel` chun an réamhshocrú reatha a fheiceáil, `omarchy kernel list` le haghaidh a bhfuil suiteáilte, agus `omarchy kernel set <kernel>` chun aistriú.

### Nuashonruithe Firmware

Ní hiad do phacáistí an t-aon rud a théann as dáta. Seolann go leor ríomhairí glúine agus forimeallaigh firmware BIOS, SSD, agus dugála tríd an Linux Vendor Firmware Service, agus gheobhaidh agus suiteálfaidh _Nuashonrú > Firmware_ sa roghchlár Omarchy cibé rud atá ag fanacht le do chrua-earraí. Suiteálann sé `fwupd` an chéad uair a ritheann tú é. Ní féidir go leor firmware a scríobh ach amháin le linn atosaigh, mar sin ná bíodh iontas ort má iarrtar ceann ort.

Nuair a bhíonn ort socrú a athrú sa BIOS féin, coinnigh `Alt` sa roghchlár córais (`Super + Escape`) agus athraíonn _Atosaigh_ go _Atosaigh go BIOS_, a atosaíonn díreach isteach i socrú an firmware gan ort an eochair cheart a aimsiú ag an tosú. Ón teirminéal, is é `omarchy system firmware` é.

### Rabhadh faoi nuashonruithe díreacha pacman/yay

Má tá tú eolach ar Arch cheana féin, b'fhéidir go mbeidh cathú ort `pacman -Syu` nó `yay -Syu` a rith tú féin, ach má dhéanann tú é sin, caillfidh tú an seat, na himircí, agus na nuashonruithe cumraíochta a ritheann Omarchy in éineacht le pacáistí nua. Sin é an fáth go stopfaidh Omarchy uasghrádú díreach córais agus go dtreoróidh sé thú chuig `omarchy update` ina áit. (Má tá a fhios agat i ndáiríre cad atá á dhéanamh agat, inseoidh an garda duit conas é a sheachaint d'aon idirbheart amháin.)

### Nuashonruithe dona a rolladh ar ais

Má bhíonn fadhb agat riamh tar éis nuashonrú a dhéanamh, is féidir leat do chóras a rolladh ar ais chuig an seat a tógadh roimh an nuashonrú. Ar shuiteálacha nua, roghnaigh _Córas > Seatanna_ sa roghchlár Omarchy, nó coinnigh `Space` agus an meaisín ag tosú, agus roghnaigh an seat ó roimh an nuashonrú. Ar shuiteálacha níos sine a thosaíonn le Limine, brúigh aon eochair agus Limine ag tosú agus roghnaigh an seat ansin. Féach [seatanna córais](47-system-snapshots.md) chun seat a dhéanamh mar do chóras arís.

![bootloader](images/bootloader.webp)

Má tá do chomhaid chumraíochta truaillithe ar bhealach éigin, is féidir leat athshuiteáil Omarchy a dhéanamh freisin ag baint úsáide as `omarchy reinstall` sa teirminéal. Athshuiteálfaidh sé seo gach pacáiste réamhshocraithe Omarchy, cuirfidh sé ar stable thú (edge ar Apple Silicon) agus íosghrádóidh sé aon phacáistí atá ró-nua, agus athshocróidh sé gach comhad cumraíochta. Tabhair faoi deara go bhforscríobhfar gach athrú cumraíochta úsáideora a rinne tú ar réamhshocruithe Omarchy agus é seo á dhéanamh agat!
