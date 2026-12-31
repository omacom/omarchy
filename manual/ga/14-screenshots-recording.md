# Gabháil Scáileáin & Taifeadadh

Braitheann gach rud is féidir leat a ghabháil ón scáileán ar an eochair `Print Screen`. Tógann eochair amháin inti féin pictiúr, agus tugann na modhnóirí taifeadadh, dath, nó an téacs taobh istigh de réigiún duit. Mura bhfuil eochair `Print Screen` ag do mhéarchlár ar chor ar bith, tógann `Super + Ctrl + Alt + C` an seat scáileáin céanna, agus osclaíonn `Super + Ctrl + C` an tacar iomlán mar roghchlár.

| Aicearra | Feidhm |
| ------ | -------- |
| `Print Screen` | Seat scáileáin |
| `Super + Ctrl + Alt + C` | Seat scáileáin |
| `Alt + Print Screen` | Taifeadadh scáileáin (nó cuir stop leis an gceann atá ar siúl) |
| `Super + Shift + Ctrl + Alt + C` | Taifeadadh scáileáin gan fuaim, gan an roghchlár (brúigh arís chun stopadh) |
| `Super + Print Screen` | Roghnóir datha |
| `Super + Ctrl + Print Screen` | Bain téacs as réigiún |
| `Super + Ctrl + C` | Roghchlár gabhála |
| `Super + Ctrl + .` | Traschódáil pictiúr nó físeán |

## Seatanna scáileáin

Brúigh `Print Screen` (nó `Super + Ctrl + Alt + C`) agus gabhann Omasnap, uirlis seatanna scáileáin Omarchy, an monatóir ar a bhfuil an fócas sula dtagann a fhorleagan i láthair, ionas nach n-aistríonn aon rud fút agus tú ag díriú. Tarraing réigiún i bhfoirm shaor, cliceáil fuinneog lena gabháil, nó cliceáil spás oscailte chun an monatóir iomlán a ghabháil. Brúigh `S` sula dtarraingíonn tú chun réigiún scrollaithe a ghabháil. D'athraigh tú d'intinn? Brúigh an eochair chéanna arís chun Omasnap a dhíbhe.

Tar éis duit limistéar a roghnú, sábhálann Omasnap an ghabháil, cóipeálann sé í chuig an gearrthaisce, agus taispeánann sé fógra lena mionsamhail, mar a dhéanann taifeadadh scáileáin sábháilte. Roghnaigh Open chun an seat sábháilte a fheiceáil i do bhreathnóir íomhánna, nó Edit chun nótaí a chur leis.

Is féidir leis an eagarthóir nótaí saigheada, línte, cruthanna, buaicphointí, marcóirí uimhrithe, téacs, agus ceilt shlán a tharraingt. Is féidir leis freisin cuid den íomhá a bhearradh nó a ghearradh amach, a téacs a bhaint amach, agus cúlra a chur leis. San eagarthóir, brúigh `Return` chun an PNG críochnaithe a chóipeáil agus a shábháil, `Ctrl + C` chun é a chóipeáil gan é a shábháil, nó `Ctrl + S` chun é a shábháil gan é a chóipeáil.

Téann seatanna scáileáin sábháilte chuig `~/Pictures/Screenshots` de réir réamhshocraithe, le hainm ar nós `screenshot-2026-08-13_14-22-05-firefox.png`. Socraigh an athróg timpeallachta `OMASNAP_SCREENSHOT_DIR` chun eolaire eile a úsáid. Féach [na Ceisteanna Coitianta](51-faq.md) maidir le cá gcuirtear athróga timpeallachta. Cruthaíonn Omasnap an t-eolaire nuair a shábhálann sé an chéad seat. Socraigh `[output] autosave = false` in `~/.config/omasnap/omasnap.conf` chun sábháil uathoibríoch a dhíchumasú; ní chóipeáiltear na gabhálacha ansin ach amháin, agus taispeántar iad i réamhamharc ar feadh 7 soicind ar féidir leat a choinneáil ar an scáileán lena cnaipe pinn nó `Ctrl + P`.

Ón teirminéal, osclaíonn `omarchy screenshot` an forleagan céanna, agus is féidir leat a mhodh tosaithe a roghnú: `omarchy capture screenshot region`, `windows`, `fullscreen`, nó `scroll`. Seolann an dara hargóint, `copy` nó `save`, an seat díreach chuig an gceann scríbe sin. Chun eagarthóireacht a dhéanamh roimh an aschur, úsáid `omarchy screenshot --editor=overlay` le haghaidh eagarthóir lánscáileáin nó `omarchy screenshot --editor=window` le haghaidh fuinneog ar leith.

### An roghnóir a thiomáint ón méarchlár

Fad atá an roghnú ar bun, ní gá duit an luch a úsáid ar chor ar bith:

| Eochair | Feidhm |
| --- | -------- |
| `S` | Scoránaigh mód réigiúin scrollaithe |
| `Super + Arrow keys` | Bog idir fuinneoga i mód Window |
| `Return` | Gabh an fhuinneog aibhsithe |
| `Ctrl + A` | Gabh an monatóir iomlán ar a bhfuil an fócas |
| `R` | Athchuir an réigiún deireanach a tarraingíodh sa seisiún seo |
| `Esc` | Díbhe Omasnap |

Níl na ceangail sin ann ach amháin fad atá Omasnap oscailte, mar sin ní féidir leo teacht salach ar aon rud i do chumraíocht féin.

## Taifeadadh scáileáin

Osclaíonn `Alt + Print Screen` _Trigger > Capture > Screenrecord_, a fhiafraíonn cad a theastaíonn uait ar an bhfuaimrian: gan fuaim, fuaim deisce, deasc móide micreafón, nó deasc móide micreafón móide ceamara gréasáin. Ní thaispeántar an ceann deireanach sin ach amháin má tá ceamara plugáilte isteach agat i ndáiríre. Roghnaigh ceann agus ligeann roghnóir taifeadta Omarchy duit réigiún a tharraingt nó fuinneog nó monatóir a chliceáil. Chun an roghchlár a sheachaint agus taifeadadh gan fuaim láithreach, brúigh `Super + Shift + Ctrl + Alt + C`.

Is MP4 in `~/Videos` an toradh, ar a dtugtar `screenrecording-2026-08-13_14-22-05.mp4`. Socraigh `OMARCHY_SCREENRECORD_DIR` chun é sin a athrú, ach tabhair faoi deara, murab ionann agus eolaire na seatanna scáileáin, go gcaithfidh an ceann seo a bheith ann cheana, nó diúltóidh an taifeadadh tosú.

Ritheann an taifeadadh ar gpu-screen-recorder, a ionchódaíonn ar an GPU ag 60fps agus a thiteann ar ais chuig an CPU más gá dó. Taifeadtar aon rud níos mó ná 4K ag 4K, ionas go seinnfidh an comhad i ngach áit. Ar GPUanna nach dtacaíonn sé leo, ar nós Apple Silicon, déanann Omarchy taifeadadh le wf-recorder ina ionad.

Fad atá tú ag taifeadadh, taispeántar táscaire beag sa bharra uachtarach. Cliceáil é chun stopadh. Is féidir leat stopadh freisin le `Alt + Print Screen` arís, nó leis an iontráil _Stop Screenrecording_ faoi _Trigger > Capture > Screenrecord_, nach dtaispeántar ach amháin fad atá rud éigin ag taifeadadh i ndáiríre.

Déanann stopadh beagán slachtmhara sula dtugann sé an comhad duit: bearrtar an chéad fráma, agus má tá fuaim ann, déantar a treise a chothromú (go -14 LUFS) agus mutáiltear an pop ag an tús ceart amach. Ansin taispeántar fógra le mionsamhail ón taifeadadh. Roghnaigh _Open_ chun an comhad a sheinm in Omaview, nó _Cut_ chun é a bhearradh in Omacut.

### Aicearraí infheicthe

Ag déanamh screencast? Cuir _Trigger > Toggle > Visible Hotkeys On_ ar siúl (nó rith `omarchy toggle visible-hotkeys`), agus taispeánfar gach aicearra a bhrúnn tú ar an scáileán mar shraith eochracha. Ní thaispeántar ach teaglamaí le `Super`, `Ctrl` nó `Alt`, ní thaispeántar riamh a ndéanann tú a chlóscríobh, ionas nach gcríochnóidh pasfhocal sa taifeadadh. Múchann _Visible Hotkeys Off_ san áit chéanna arís é.

### Forleagan an cheamara gréasáin

Nuair a thaifeadann tú le ceamara gréasáin, taispeántar an ceamara mar fhuinneog phortráide phionáilte, bearrtha sa chúinne íochtair ar dheis de cibé rud atá á thaifeadadh agat. Má tá sé ina shuí ar bharr rud éigin a theastaíonn uait, athraigh a mhéid ar an toirt:

| Aicearra | Feidhm |
| ------ | -------- |
| `Super + Alt + [` | Déan forleagan an cheamara gréasáin níos lú |
| `Super + Alt + ]` | Déan forleagan an cheamara gréasáin níos mó |

Tá trí mhéid ann (beag, meánach, agus mór) agus céimníonn na haicearraí eatarthu. Is é an meánach an réamhshocrú. Tá siad comhréireach leis an taifeadadh, mar sin tógann an ceamara an sciar céanna den fhráma bíodh monatóir 1080p nó monatóir 6K á thaifeadadh agat. Agus má thaifead tú réigiún seachas taispeántas iomlán, ancaireann an forleagan le cúinne an réigiúin sin seachas cúinne an mhonatóra, ionas go bhfanann sé taobh istigh den seat.

Is féidir leat é a ghlaoch go díreach freisin le `omarchy capture webcam resize small`, nó `reset` chun dul ar ais go meánach.

## Do scáileán a roinnt i nglao

Nuair a bhrúnn tú an cnaipe roinnte i nglao físe, bíodh sé sin i Google Meet, Zoom, Teams, nó Slack sa bhrabhsálaí nó mar aip gréasáin, osclaíonn Omarchy a roghnóir féin agus fiafraíonn sé cad ba chóir don taobh eile a fheiceáil. Leanann sé do théama, agus taispeánann sé réamhamharc ar gach rogha.

1. Tosaigh ag roinnt ón nglao, ar an mbealach céanna a dhéanfá ar aon chóras eile.
2. Roghnaigh cad atá le roinnt: ceann de do scáileáin (is é sin an cluaisín ar a n-osclaíonn an roghnóir), fuinneog amháin, nó réigiún a tharraingíonn tú amach.
3. Cliceáil an réamhamharc. Is leor cliceáil amháin.

Stop ag roinnt ón nglao féin.

Tagann an roghnóir céanna aníos d'aon aip eile a iarrann do scáileán a ghabháil.

## Téacs, cóid QR, agus dathanna

Roghnaíonn `Super + Ctrl + Print Screen` réigiún agus cuireann sé an téacs ann ar an gearrthaisce. Clúdaítear é sin in [eastóscadh téacs](15-text-extraction-dictation.md#text-extraction).

Déanann _Trigger > Capture > QR Code_ an cleas céanna le haghaidh cóid QR. Roghnaigh an réigiún leis an gcód ann, agus téann an luach díchódaithe chuig an gearrthaisce. Ní fhéachann sé ach amháin le haghaidh cóid QR, ní barrachóid eile.

Téann an luach díchódaithe chuig an gearrthaisce agus chuig áit ar bith eile. Ní phriontáiltear é, níl sé san fhógra, agus ní fhanann sé thart in [stair na gearrthaisce](11-unified-clipboard-history.md#clipboard-history). Is minic a iompraíonn cóid QR rúin, ar nós an cód socraithe le haghaidh fíordheimhniú dhá fhachtóir, agus ní theastaíonn uait é sin i log. Oibríonn greamú go breá fós.

Casann `Super + Print Screen` (nó _Trigger > Capture > Color_) an cúrsóir ina bhraonaire. Cliceáil aon rud ar an scáileán agus tiocfaidh an dath ar an gearrthaisce. Brúigh an aicearra arís chun cúlú amach gan roghnú.

## Traschódáil sula roinneann tú

Is minic a bhíonn taifeadadh scáileáin 4K nó HEIC amh ó do ghuthán rómhór le seoladh go simplí. Deisíonn `Super + Ctrl + .` (nó _Trigger > Transcode_) é sin. Cuireann sé roghnóir comhad doiléir ar fáil duit thar `~/Pictures` agus `~/Videos`, ansin fiafraíonn sé formáid agus méid.

Téann pictiúir go jpg nó png ag ard, meánach, nó íseal, a chuireann uasteorainn 3160, 2160, agus 1080 picteilín ar an leithead. Téann físeáin go mp4 nó gif beoite ag 4k, 1080p, nó 720p. Scríobhtar an comhad tiontaithe in aice leis an mbunchomhad leis an taifeach san ainm (`demo-1080p.mp4`), agus cóipeáiltear an chonair chuig an gearrthaisce mar URI comhaid, ionas gur féidir leat é a ghreamú go díreach isteach in aip a ghlacann le comhaid a scaoiltear isteach.

Oibríonn sé ón teirminéal freisin, má tá a fhios agat cheana cad a theastaíonn uait: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Tá `omarchy transcode ascii` ann freisin, a chasann íomhá ina healaín ASCII. Tá an ceann sin go mór d'[bhrandáil](42-branding.md).

## É a sheoladh chuig áit éigin

Nuair a bhíonn an comhad agat, osclaíonn `Super + Ctrl + S` an roghchlár Share agus seolann sé é chuig gléas eile ar do líonra trí LocalSend. Féach [LocalSend](20-guis.md#localsend) chuige sin.
