# Gabhálacha Scáileáin & Taifeadadh

Tá gach rud is féidir leat a ghabháil ón scáileán ag brath ar an eochair Print Screen. Tógann eochair amháin inti féin pictiúr, agus tugann na modhnóirí taifeadadh, dath, nó an téacs laistigh de réigiún duit. Mura bhfuil eochair Print Screen ar bith ar do mhéarchlár, tógann `Super + Ctrl + Alt + C` an gabháil scáileáin chéanna, agus osclaíonn `Super + Ctrl + C` an tacar iomlán mar roghchlár.

| Aicearra | Feidhm |
| ------ | -------- |
| `Print Screen` | Gabháil scáileáin |
| `Super + Ctrl + Alt + C` | Gabháil scáileáin |
| `Alt + Print Screen` | Taifeadadh scáileáin (nó stop an ceann atá ag rith) |
| `Super + Shift + Ctrl + Alt + C` | Taifeadadh scáileáin gan fuaim, ag seachaint an roghchláir (brúigh arís chun stopadh) |
| `Super + Print Screen` | Roghnóir dathanna |
| `Super + Ctrl + Print Screen` | Bain téacs as réigiún |
| `Super + Ctrl + C` | Roghchlár gabhála |
| `Super + Ctrl + .` | Traschódaigh pictiúr nó físeán |

## Gabhálacha Scáileáin

Brúigh `Print Screen` (nó `Super + Ctrl + Alt + C`) agus gabhann Omasnap an monatóir atá i bhfócas sula dtagann a fhorleagan i láthair, mar sin ní aistríonn aon rud fút agus tú ag díriú. Tarraing réigiún saorfhoirme, cliceáil fuinneog chun í a ghabháil, nó cliceáil spás oscailte chun an monatóir iomlán a ghabháil. Brúigh `S` sula dtarraingíonn tú chun réigiún scrollaithe a ghabháil. Ar athraigh tú d'intinn? Brúigh an eochair chéanna arís chun Omasnap a dhíbhe.

Tar éis duit limistéar a roghnú, sábhálann Omasnap an ghabháil, cóipeálann sé chuig an ngearrthaisce í, agus taispeánann sé fógra lena mionsamhail, mar a dhéanann taifeadadh scáileáin sábháilte. Roghnaigh Open chun an seat sábháilte a fheiceáil i d'amharcóir íomhánna, nó Edit chun nótaí a chur leis.

Is féidir leis an eagarthóir nótaí saigheada, línte, cruthanna, buaicphointí, marcóirí uimhrithe, téacs, agus ceilt shlán a tharraingt; cuid den íomhá a bhearradh nó a ghearradh amach; OCR a dhéanamh ar a téacs; agus cúlra a chur leis. San eagarthóir, brúigh `Enter` chun an PNG críochnaithe a chóipeáil agus a shábháil, `Ctrl + C` chun é a chóipeáil gan sábháil, nó `Ctrl + S` chun é a shábháil gan cóipeáil.

Sábháiltear gabhálacha scáileáin i `~/Pictures/Screenshots` de réir réamhshocraithe, le hainm ar nós `screenshot-2026-08-13_14-22-05-firefox.png`. Socraigh `OMASNAP_SCREENSHOT_DIR` chun eolaire eile a úsáid — féach [an FAQ](46-faq.md) chun a fháil amach cá gcuirfear athróga timpeallachta seisiúin. Cruthaíonn Omasnap an t-eolaire nuair a shábhálann sé an chéad seat. Socraigh `[output] autosave = false` in `~/.config/omasnap/omasnap.conf` chun sábháil uathoibríoch a dhíchumasú; ní chóipeáiltear na gabhálacha ansin ach amháin, agus taispeántar iad i réamhamharc ar feadh 7 soicind ar féidir leat a choinneáil ar an scáileán lena cnaipe bioráin nó le `Ctrl + P`.

Ón teirminéal, osclaíonn `omarchy screenshot` an forleagan céanna, agus is féidir leat a mhodh tosaigh a roghnú: `omarchy capture screenshot region`, `windows`, `fullscreen`, nó `scroll`. Seolann an dara hargóint `copy` nó `save` an seat díreach chuig an gceann scríbe sin. Chun eagarthóireacht a dhéanamh roimh an aschur, úsáid `omarchy screenshot --editor=overlay` le haghaidh eagarthóra lánscáileáin nó `omarchy screenshot --editor=window` le haghaidh fuinneoige ar leith.

### An roghnóir a thiomáint ón méarchlár

Nuair atá an roghnúchán suas, ní gá duit an luch a úsáid ar chor ar bith:

| Eochair | Feidhm |
| --- | -------- |
| `S` | Athraigh mód an réigiúin scrollaithe |
| `Super + Arrow keys` | Bog idir fuinneoga i mód Fuinneoige |
| `Return` | Gabh an fhuinneog aibhsithe |
| `Ctrl + A` | Gabh an monatóir iomlán atá i bhfócas |
| `R` | Athchuir an réigiún deireanach a tarraingíodh sa seisiún seo |
| `Esc` | Díbhe Omasnap |

Ní bhíonn na ceangaltáin seo ann ach amháin fad a bhíonn Omasnap ar oscailt, mar sin ní féidir leo teacht salach ar aon rud i do chumraíocht féin.

## Taifeadadh scáileáin

Osclaíonn `Alt + Print Screen` _Trigger > Capture > Screenrecord_, a fhiafraíonn cén fhuaimrian atá uait: gan fuaim, fuaim deisce, deasc móide micreafón, nó deasc móide micreafón móide ceamara gréasáin. Ní thaispeántar an ceann deireanach sin ach amháin má tá ceamara plugáilte isteach agat i ndáiríre. Roghnaigh ceann agus ligeann roghnóir taifeadta Omarchy duit réigiún a tharraingt nó fuinneog nó monatóir a chliceáil. Chun an roghchlár a sheachaint agus taifeadadh gan fuaim ar an toirt, brúigh `Super + Shift + Ctrl + Alt + C`.

Ritheann an taifeadadh ar gpu-screen-recorder, a ionchódaíonn ar an GPU ag 60fps agus a thiteann ar ais chuig an CPU más gá dó. Taifeadtar aon rud is mó ná 4K ag 4K, mar sin seinntear an comhad i ngach áit. Ar GPUanna nach dtacaíonn sé leo, ar nós Apple Silicon, taifeadann Omarchy le wf-recorder ina ionad. Is MP4 in `~/Videos` an toradh, darb ainm `screenrecording-2026-08-13_14-22-05.mp4`. Socraigh `OMARCHY_SCREENRECORD_DIR` chun é sin a athrú — ach tabhair faoi deara, murab ionann agus eolaire na ngabhálacha scáileáin, go gcaithfidh an ceann seo a bheith ann cheana, nó diúltóidh an taifeadadh tosú.

Fad a bhíonn tú ag taifeadadh, taispeántar táscaire beag sa bharra. Cliceáil é chun stopadh. Is féidir leat stopadh freisin le `Alt + Print Screen` arís, nó leis an iontráil _Stop Screenrecording_ faoi _Trigger > Capture > Screenrecord_, nach dtaispeántar ach amháin fad a bhíonn rud éigin ag taifeadadh i ndáiríre.

Déanann stopadh beagán slachtmhar sula dtugann sé an comhad duit: bearrtar an chéad fhráma, agus má tá fuaim ann déantar í a normalú go -14 LUFS agus múchtar an pléasc ghabhála PipeWire ag an tús ar fad amach. Ansin taispeántar fógra le mionsamhail ón taifeadadh. Roghnaigh _Open_ chun an comhad a sheinm in Omaview, nó _Cut_ chun é a bhearradh in Omacut.

### An forleagan ceamara gréasáin

Nuair a thaifeadann tú le ceamara gréasáin, taispeántar an ceamara mar fhuinneog phortráide bhioráilte, bhearrtha sa chúinne íochtair ar dheis de cibé rud atá á thaifeadadh agat. Má tá sé ina shuí ar bharr rud éigin atá ag teastáil uait, athraigh a mhéid ar an toirt:

| Aicearra | Feidhm |
| ------ | -------- |
| `Super + Alt + [` | Déan forleagan an cheamara gréasáin níos lú |
| `Super + Alt + ]` | Déan forleagan an cheamara gréasáin níos mó |

Tá trí mhéid ann — beag, meánach, agus mór — agus céimníonn na haicearraí eatarthu. Is é an meánach an réamhshocrú. Tá siad comhréireach leis an taifeadadh, mar sin tógann an ceamara an sciar céanna den fhráma cibé an bhfuil tú ag taifeadadh monatóir 1080p nó monatóir 6K. Agus má thaifead tú réigiún seachas taispeáint iomlán, ancaireann an forleagan chuig cúinne an réigiúin sin seachas cúinne an mhonatóra, mar sin fanann sé laistigh den seat.

Is féidir leat é a ghlaoch go díreach freisin le `omarchy-capture-webcam-resize small`, nó `reset` chun dul ar ais go dtí an meán.

## Téacs, cóid QR, agus dathanna

Roghnaíonn `Super + Ctrl + Print Screen` réigiún agus déanann sé OCR air chuig an ngearrthaisce. Clúdaítear é sin i gceart in [Eastóscadh Téacs & Deachtú](11-text-extraction-dictation.md).

Déanann _Trigger > Capture > QR Code_ an cleas céanna do chóid QR. Roghnaigh an réigiún ina bhfuil an cód, agus téann an luach díchódaithe chuig an ngearrthaisce. Ní lorgaíonn sé ach cóid QR amháin — is nós le hábhar scáileáin dlúth bréag-dearfach a thabhairt mar bharrachód murach sin. Is fiú a fhios a bheith agat: téann an luach díchódaithe chuig an ngearrthaisce agus ní théann sé in áit ar bith eile. Ní phriontáiltear é, níl sé san fhógra, agus marcáiltear mar rud íogair é mar sin ní fhanann sé in [stair na gearrthaisce](08-unified-clipboard-history.md). Is gnách le cóid QR rúin a iompar — an URI `otpauth://` taobh thiar de chód socraithe 2FA, mar shampla — agus níor mhaith leat é sin i loga. Oibríonn greamú go breá fós.

Déanann `Super + Print Screen` (nó _Trigger > Capture > Color_) súileog den chúrsóir. Cliceáil aon rud ar an scáileán agus tuirlingíonn an dath ar an ngearrthaisce. Brúigh an aicearra arís chun tarraingt siar gan piocadh.

## Traschódú sula roinneann tú

Is minic a bhíonn taifeadadh scáileáin 4K nó HEIC amh ó do ghuthán rómhór le seoladh go díreach. Réitíonn `Super + Ctrl + .` (nó _Trigger > Transcode_) é sin. Cuireann sé roghnóir comhad doiléir ar fáil duit thar `~/Pictures` agus `~/Videos`, ansin iarrann sé formáid agus méid.

Téann pictiúir go jpg nó png ag ard, meánach, nó íseal, a chuireann uasteorainn leis an leithead ag 3160, 2160, agus 1080 picteilín. Téann físeáin go mp4 nó gif beoite ag 4k, 1080p, nó 720p. Scríobhtar an comhad tiontaithe in aice leis an mbunchomhad agus an taifeach san ainm — `demo-1080p.mp4` — agus cóipeáiltear an chonair chuig an ngearrthaisce mar URI comhaid, mar sin is féidir leat é a ghreamú go díreach in aip a ghlacann le comhaid a thiteann isteach.

Oibríonn sé ón teirminéal freisin, má tá a fhios agat cheana féin cad atá uait: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Tá `omarchy transcode ascii` ann freisin, a dhéanann ealaín ASCII de íomhá — is le haghaidh [brandála](41-branding.md) is mó atá an ceann sin.

## É a sheoladh áit éigin

Nuair a bhíonn an comhad agat, osclaíonn `Super + Ctrl + S` an roghchlár Share agus seolann sé é chuig gléas eile ar do líonra trí LocalSend. Féach [GUIs](22-guis.md) chuige sin.
