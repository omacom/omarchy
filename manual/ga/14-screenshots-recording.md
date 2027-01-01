# Pictiúir Scáileáin & Taifeadadh

Braitheann gach rud is féidir leat a ghabháil ón scáileán ar an eochair `Print Screen`. Glacann eochair amháin léi féin pictiúr, agus glacann na modhnóirí taifeadadh, dath, nó an téacs taobh istigh de réigiún. Mura bhfuil eochair `Print Screen` ag do mhéarchlár ar chor ar bith, glacann `Super + Ctrl + Alt + C` an pictiúr scáileáin céanna, agus osclaíonn `Super + Ctrl + C` an tacar iomlán mar roghchlár.

| Aicearra | Feidhm |
| ------ | -------- |
| `Print Screen` | Pictiúr scáileáin |
| `Super + Ctrl + Alt + C` | Pictiúr scáileáin |
| `Alt + Print Screen` | Taifeadadh scáileáin (nó cuir stop leis an gceann atá ar siúl) |
| `Super + Shift + Ctrl + Alt + C` | Taifeadadh scáileáin gan fuaim, gan an roghchlár (buail arís é chun stopadh) |
| `Super + Print Screen` | Roghnóir dathanna |
| `Super + Ctrl + Print Screen` | Bain téacs as réigiún |
| `Super + Ctrl + C` | Roghchlár gabhála |
| `Super + Ctrl + .` | Traschódaigh pictiúr nó físeán |

## Pictiúir Scáileáin

Buail `Print Screen` (nó `Super + Ctrl + Alt + C`) agus gabhann Omasnap, uirlis pictiúr scáileáin Omarchy, an monatóir atá i bhfócas sula dtaispeántar a fhorshuíomh, mar sin ní aistríonn aon rud fút agus tú ag díriú. Tarraing réigiún saorfhoirme, cliceáil fuinneog chun í a ghabháil, nó cliceáil spás oscailte chun an monatóir ar fad a ghabháil. Brúigh `S` sula dtarraingíonn tú chun réigiún scrollaithe a ghabháil. D'athraigh tú d'intinn? Buail an eochair chéanna arís chun Omasnap a dhíbhe.

Tar éis duit limistéar a roghnú, sábhálann Omasnap an ghabháil, cóipeálann sé chuig an ngearrthaisce í, agus taispeánann sé fógra lena mionsamhail, mar a dhéanann taifeadadh scáileáin sábháilte. Roghnaigh Oscail chun an pictiúr sábháilte a fheiceáil i d'amharcóir íomhánna, nó Cuir in Eagar chun nótaí a chur leis.

Is féidir leis an eagarthóir nótaí saigheada, línte, cruthanna, buaicphointí, marcóirí uimhrithe, téacs, agus ceilt shlán a tharraingt. Is féidir leis cuid den íomhá a bhearradh nó a ghearradh amach freisin, a téacs a bhaint amach, agus cúlra a chur leis. San eagarthóir, brúigh `Return` chun an PNG críochnaithe a chóipeáil agus a shábháil, `Ctrl + C` chun é a chóipeáil gan sábháil, nó `Ctrl + S` chun é a shábháil gan cóipeáil.

Socraíonn pictiúir scáileáin shábháilte i `~/Pictures/Screenshots` de réir réamhshocraithe, le hainm mar `screenshot-2026-08-13_14-22-05-firefox.png`. Socraigh an athróg timpeallachta `OMASNAP_SCREENSHOT_DIR` chun eolaire eile a úsáid. Féach [na Ceisteanna Coitianta](51-faq.md) le fáil amach cá gcuirfear athróga timpeallachta. Cruthaíonn Omasnap an t-eolaire nuair a shábhálann sé an chéad phictiúr. Socraigh `[output] autosave = false` i `~/.config/omasnap/omasnap.conf` chun an tsábháil uathoibríoch a dhíchumasú; ní dhéantar ach cóipeáil ar na gabhálacha ansin, agus taispeántar i réamhamharc ar feadh 7 soicind iad is féidir leat a choinneáil ar an scáileán lena chnaipe pionnála nó le `Ctrl + P`.

Ón teirminéal, osclaíonn `omarchy screenshot` an forshuíomh céanna, agus is féidir leat a mhód tosaigh a roghnú: `omarchy capture screenshot region`, `windows`, `fullscreen`, nó `scroll`. Cuireann an dara argóint `copy` nó `save` an pictiúr díreach chuig an gceann scríbe sin. Chun eagarthóireacht a dhéanamh roimh an aschur, úsáid `omarchy screenshot --editor=overlay` le haghaidh eagarthóra lánscáileáin nó `omarchy screenshot --editor=window` le haghaidh fuinneoige ar leith.

### An roghnóir a thiomáint ón méarchlár

Fad atá an roghnú ar bun, ní gá duit an luch a úsáid ar chor ar bith:

| Eochair | Feidhm |
| --- | -------- |
| `S` | Cuir mód réigiúin scrollaithe ar siúl/as |
| `Super + Arrow keys` | Bog idir fuinneoga i mód Fuinneoige |
| `Return` | Gabh an fhuinneog aibhsithe |
| `Ctrl + A` | Gabh an monatóir iomlán atá i bhfócas |
| `R` | Athchuir an réigiún deireanach a tarraingíodh sa seisiún seo |
| `Esc` | Díbhe Omasnap |

Ní bhíonn na ceangail seo ar fáil ach fad atá Omasnap ar oscailt, mar sin ní féidir leo teacht salach ar aon rud i do chumraíocht féin.

## Taifeadadh scáileáin

Osclaíonn `Alt + Print Screen` _Spreagadh > Gabh > Taifeadadh Scáileáin_, a fhiafraíonn díot cad ba mhaith leat ar an bhfuaimrian: gan fuaim, fuaim deisce, deasc móide micreafón, nó deasc móide micreafón móide ceamara gréasáin. Ní thaispeántar an ceann deireanach sin ach amháin má tá ceamara plugáilte isteach agat i ndáiríre. Roghnaigh ceann acu agus ligfidh roghnóir taifeadta Omarchy duit réigiún a tharraingt nó fuinneog nó monatóir a chliceáil. Chun an roghchlár a sheachaint agus taifeadadh gan fuaim láithreach, buail `Super + Shift + Ctrl + Alt + C`.

Is MP4 i `~/Videos` an toradh, ar a dtugtar `screenrecording-2026-08-13_14-22-05.mp4`. Socraigh `OMARCHY_SCREENRECORD_DIR` chun é sin a athrú, ach tabhair faoi deara, murab ionann agus eolaire na bpictiúr scáileáin, go gcaithfidh an ceann seo a bheith ann cheana féin, nó diúltóidh an taifeadadh tosú.

Ritheann an taifeadadh ar gpu-screen-recorder, a ionchódaíonn ar an GPU ag 60fps agus a thiteann ar ais ar an CPU más gá. Déantar aon rud níos mó ná 4K a thaifeadadh ag 4K, mar sin seinnfidh an comhad i ngach áit. Ar GPUanna nach dtacaíonn sé leo, mar GPUanna Apple Silicon, déanann Omarchy taifeadadh le wf-recorder ina ionad.

Fad atá tú ag taifeadadh, taispeántar táscaire beag sa bharra uachtarach. Cliceáil é chun stopadh. Is féidir leat stopadh freisin le `Alt + Print Screen` arís, nó leis an iontráil _Cuir Stop le Taifeadadh Scáileáin_ faoi _Spreagadh > Gabh > Taifeadadh Scáileáin_, nach dtaispeántar ach fad atá rud éigin ag taifeadadh i ndáiríre.

Déanann an stopadh beagán glantacháin sula dtugann sé an comhad duit: bearrtar an chéad fhráma, agus má tá fuaim ann, cothromaítear a glór (go -14 LUFS) agus balbhaítear an phreab ag an tús ar fad. Ansin taispeántar fógra le mionsamhail ón taifeadadh. Roghnaigh _Oscail_ chun an comhad a sheinm in Omaview, nó _Gearr_ chun é a bhearradh in Omacut.

### Aicearraí sofheicthe

Ag déanamh scáileánchraolta? Cuir _Spreagadh > Scoránaigh > Aicearraí Sofheicthe Ar Siúl_ ar siúl (nó rith `omarchy toggle visible-hotkeys`), agus taispeánfar gach aicearra a bhrúnn tú ar an scáileán mar shraith eochracha. Ní thaispeántar ach comhcheangail le `Super`, `Ctrl` nó `Alt`, riamh an méid a chlóscríobhann tú, mar sin ní chríochnóidh pasfhocal sa taifeadadh. Múchann _Aicearraí Sofheicthe As_ san áit chéanna arís é.

### Forshuíomh an cheamara gréasáin

Nuair a dhéanann tú taifeadadh le ceamara gréasáin, taispeántar an ceamara mar fhuinneog phortráide phionnáilte, bhearrtha sa chúinne íochtair ar dheis de cibé rud atá á thaifeadadh agat. Má tá sé ina shuí ar bharr rud éigin a theastaíonn uait, athraigh a mhéid ar an toirt:

| Aicearra | Feidhm |
| ------ | -------- |
| `Super + Alt + [` | Déan forshuíomh an cheamara gréasáin níos lú |
| `Super + Alt + ]` | Déan forshuíomh an cheamara gréasáin níos mó |

Tá trí mhéid ann (beag, meánach, agus mór) agus céimníonn na haicearraí eatarthu. Is é an meánach an réamhshocrú. Tá siad i gcomhréir leis an taifeadadh, mar sin glacann an ceamara an sciar céanna den fhráma cibé an bhfuil tú ag taifeadadh monatóra 1080p nó monatóra 6K. Agus má thaifead tú réigiún seachas taispeáint iomlán, ancaireann an forshuíomh chuig cúinne an réigiúin sin seachas cúinne an mhonatóra, mar sin fanann sé taobh istigh den phictiúr.

Is féidir leat é a ghairm go díreach freisin le `omarchy capture webcam resize small`, nó `reset` chun dul ar ais go dtí an méid meánach.

## Do scáileán a roinnt i nglao

Nuair a bhuaileann tú an cnaipe roinnte i nglao físe, cibé acu in Google Meet, Zoom, Teams, nó Slack sa bhrabhsálaí nó mar fheidhmchlár gréasáin é sin, osclaíonn Omarchy a roghnóir féin agus fiafraíonn sé cad ba cheart don taobh eile a fheiceáil. Leanann sé do théama, agus taispeánann sé réamhamharc ar gach rogha.

1. Tosaigh ag roinnt ón nglao, ar an mbealach céanna a dhéanfá ar aon chóras eile.
2. Roghnaigh cad atá le roinnt: ceann de do scáileáin (sin an cluaisín a osclaíonn an roghnóir air), fuinneog amháin, nó réigiún a tharraingíonn tú amach.
3. Cliceáil an réamhamharc. Is leor cliceáil amháin.

Cuir stop leis an roinnt ón nglao féin.

Tagann an roghnóir céanna aníos d'aon fheidhmchlár eile a iarrann do scáileán a ghabháil.

## Téacs, cóid QR, agus dathanna

Roghnaíonn `Super + Ctrl + Print Screen` réigiún agus cuireann sé an téacs ann ar an ngearrthaisce. Tá sé sin clúdaithe in [eastóscadh téacs](15-text-extraction-dictation.md#text-extraction).

Déanann _Spreagadh > Gabh > Cód QR_ an cleas céanna do chóid QR. Roghnaigh an réigiún ina bhfuil an cód, agus rachaidh an luach díchódaithe chuig an ngearrthaisce. Ní lorgaíonn sé ach cóid QR, ní barrachóid eile.

Téann an luach díchódaithe chuig an ngearrthaisce agus chuig áit ar bith eile. Ní phriontáiltear é, níl sé san fhógra, agus ní fhanann sé thart i [stair na gearrthaisce](11-unified-clipboard-history.md#clipboard-history). Iompraíonn cóid QR rúin go rialta, mar an cód socraithe le haghaidh fíordheimhnithe dhá fhachtóir, agus níor mhaith leat é sin i loga. Oibríonn greamú go breá fós.

Casann `Super + Print Screen` (nó _Spreagadh > Gabh > Dath_) an cúrsóir ina shúileog. Cliceáil aon rud ar an scáileán agus socróidh an dath ar an ngearrthaisce. Brúigh an t-aicearra arís chun cúlú gan piocadh.

## Traschódú sula roinneann tú

Is minic a bhíonn taifeadadh scáileáin 4K nó HEIC amh ó do ghuthán rómhór le seoladh go díreach. Deisíonn `Super + Ctrl + .` (nó _Spreagadh > Traschódaigh_) é sin. Cuireann sé roghnóir comhad doiléir ar fáil duit thar `~/Pictures` agus `~/Videos`, ansin fiafraíonn sé díot cén fhormáid agus cén méid.

Téann pictiúir go jpg nó png ag ard, meánach, nó íseal, a chuireann uasteorainn 3160, 2160, agus 1080 picteilín ar an leithead. Téann físeáin go mp4 nó gif beoite ag 4k, 1080p, nó 720p. Scríobhtar an comhad tiontaithe in aice leis an mbunchomhad agus an taifeach san ainm (`demo-1080p.mp4`), agus cóipeáiltear an chonair chuig an ngearrthaisce mar URI comhaid, mar sin is féidir leat é a ghreamú go díreach isteach i bhfeidhmchlár a ghlacann le comhaid a thiteann isteach.

Oibríonn sé ón teirminéal freisin, má tá a fhios agat cheana féin cad ba mhaith leat: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Tá `omarchy transcode ascii` ann freisin, a chasann íomhá ina healaín ASCII. Is le haghaidh [brandála](42-branding.md) is mó atá an ceann sin.

### Uasscálú agus tras-scríobh

Úsáideann dhá ordú eile [múnlaí áitiúla](32-ai.md#local-models), mar sin ní fhágann aon rud do mheaisín:

- Déanann `omarchy media upscale photo.png --5k` pictiúr níos mó, agus sábhálann sé in aice leis an mbunchomhad é. Socraigh an múnla ar dtús le `omarchy models use best upscale`.
- Priontálann `omarchy media transcribe meeting.m4a` an méid a deirtear i dtaifeadadh nó i bhfíseán, agus déanann `omarchy media transcribe talk.mp4 -o talk.srt` fotheidil. Socraigh an múnla ar dtús le `omarchy models use best voice`.

## É a sheoladh áit éigin

Nuair a bheidh an comhad agat, osclaíonn `Super + Ctrl + S` an roghchlár Roinn agus seolann sé chuig gléas eile ar do líonra é via LocalSend. Féach [LocalSend](20-guis.md#localsend) chuige sin.
