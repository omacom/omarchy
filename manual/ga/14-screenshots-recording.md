# Gabhálacha Scáileáin & Taifeadadh

Baineann gach rud is féidir leat a ghabháil den scáileán leis an eochair `Print Screen`. Tógann eochair amháin inti féin pictiúr, agus tógann na modhnóirí taifeadadh, dath, nó an téacs taobh istigh de réigiún. Mura bhfuil eochair `Print Screen` ar bith ar do mhéarchlár, tógann `Super + Ctrl + Alt + C` an ghabháil scáileáin chéanna, agus osclaíonn `Super + Ctrl + C` an tacar ar fad mar roghchlár.

| Eochair aicearra | Feidhm |
| ------ | -------- |
| `Print Screen` | Gabháil scáileáin |
| `Super + Ctrl + Alt + C` | Gabháil scáileáin |
| `Alt + Print Screen` | Taifeadadh scáileáin (nó stop a chur leis an gceann atá ar siúl) |
| `Super + Shift + Ctrl + Alt + C` | Taifeadadh scáileáin gan fuaim ar bith, ag seachaint an roghchláir (buail arís é chun stop a chur leis) |
| `Super + Print Screen` | Roghnóir dathanna |
| `Super + Ctrl + Print Screen` | Téacs a bhaint as réigiún |
| `Super + Ctrl + C` | Roghchlár gabhála |
| `Super + Ctrl + .` | Pictiúr nó físeán a traschódú |

## Gabhálacha Scáileáin

Buail `Print Screen` (nó `Super + Ctrl + Alt + C`) agus gabhann Omasnap, uirlis gabhála scáileáin Omarchy, an monatóir atá i bhfócas sula dtagann a fhorleagan i láthair, ionas nach n-aistríonn aon rud fút agus tú ag díriú. Tarraing réigiún saorfhoirme, cliceáil fuinneog chun í a ghabháil, nó cliceáil spás oscailte chun an monatóir ar fad a ghabháil. Brúigh `S` sula dtarraingíonn tú chun réigiún scrollaithe a ghabháil. Ar athraigh tú d'intinn? Buail an eochair chéanna arís chun Omasnap a dhíbhe.

Tar éis duit limistéar a roghnú, sábhálann Omasnap an ghabháil, cóipeálann chun an ghearrthaisce í, agus taispeánann sé fógra lena mionsamhail, mar a dhéanann taifeadadh scáileáin sábháilte. Roghnaigh Open chun an seat sábháilte a fheiceáil i d'amharcóir íomhánna, nó Edit chun nótaí a chur leis.

Is féidir leis an eagarthóir nótaí saigheada, línte, cruthanna, aibhsiú, marcálaithe uimhrithe, téacs, agus ceilt shlán a tharraingt. Is féidir leis freisin cuid den íomhá a bhearradh nó a ghearradh amach, a téacs a bhaint amach, agus cúlra a chur leis. San eagarthóir, brúigh `Return` chun an PNG críochnaithe a chóipeáil agus a shábháil, `Ctrl + C` chun é a chóipeáil gan é a shábháil, nó `Ctrl + S` chun é a shábháil gan é a chóipeáil.

De réir réamhshocraithe, sroicheann gabhálacha scáileáin sábháilte `~/Pictures/Screenshots`, le hainm amhail `screenshot-2026-08-13_14-22-05-firefox.png`. Socraigh an athróg timpeallachta `OMASNAP_SCREENSHOT_DIR` chun eolaire eile a úsáid. Féach [an FAQ](51-faq.md) maidir le cá háit a gcuirtear athróga timpeallachta. Cruthaíonn Omasnap an t-eolaire nuair a shábhálann sé an chéad seat. Socraigh `[output] autosave = false` in `~/.config/omasnap/omasnap.conf` chun an tsábháil uathoibríoch a dhíchumasú; ní dhéantar na gabhálacha ansin ach a chóipeáil, agus taispeántar iad i réamhamharc ar feadh 7 soicind ar féidir leat a choinneáil ar an scáileán lena chnaipe pionnála nó le `Ctrl + P`.

Ón teirminéal, osclaíonn `omarchy screenshot` an forleagan céanna, agus is féidir leat a mhodh tosaigh a roghnú: `omarchy capture screenshot region`, `windows`, `fullscreen`, nó `scroll`. Seolann an dara hargóint `copy` nó `save` an seat díreach chuig an gceann scríbe sin. Chun eagarthóireacht a dhéanamh roimh an aschur, úsáid `omarchy screenshot --editor=overlay` le haghaidh eagarthóir lánscáileáin nó `omarchy screenshot --editor=window` le haghaidh fuinneog ar leith.

### An roghnóir a thiomáint ón méarchlár

Agus an rogha ar bun, ní gá duit an luch a úsáid ar chor ar bith:

| Eochair | Feidhm |
| --- | -------- |
| `S` | Modh an réigiúin scrollaithe a athrú |
| `Super + Arrow keys` | Bogadh idir fuinneoga i modh Fuinneoige |
| `Return` | An fhuinneog aibhsithe a ghabháil |
| `Ctrl + A` | An monatóir iomlán atá i bhfócas a ghabháil |
| `R` | An réigiún deireanach a tarraingíodh sa seisiún seo a athchur |
| `Esc` | Omasnap a dhíbhe |

Níl na ceangail seo ann ach amháin fad a bhíonn Omasnap ar oscailt, mar sin ní féidir leo teacht salach ar aon rud i do chumraíocht féin.

## Taifeadadh scáileáin

Osclaíonn `Alt + Print Screen` _Trigger > Capture > Screenrecord_, a fhiafraíonn cad ba mhaith leat ar an bhfuaimrian: gan fuaim ar bith, fuaim an deisce, an deasc móide micreafón, nó an deasc móide micreafón móide ceamara gréasáin. Ní thaispeántar an ceann deireanach sin ach amháin má tá ceamara plugáilte isteach agat i ndáiríre. Roghnaigh ceann agus ligeann roghnóir taifeadta Omarchy duit réigiún a tharraingt nó fuinneog nó monatóir a chliceáil. Chun an roghchlár a sheachaint agus taifeadadh gan fuaim ar bith láithreach, buail `Super + Shift + Ctrl + Alt + C`.

Is MP4 in `~/Videos` an toradh, ar a dtugtar `screenrecording-2026-08-13_14-22-05.mp4`. Socraigh `OMARCHY_SCREENRECORD_DIR` chun é sin a athrú, ach tabhair faoi deara, murab ionann agus eolaire na ngabhálacha scáileáin, go gcaithfidh an ceann seo a bheith ann cheana féin, nó diúltóidh an taifeadadh tosú.

Ritheann an taifeadadh ar gpu-screen-recorder, a ionchódaíonn ar an GPU ag 60fps agus a thiteann ar ais chuig an CPU más gá. Déantar aon rud is mó ná 4K a thaifeadadh ag 4K, ionas go seinnfidh an comhad i ngach áit. Ar GPUanna nach dtacaíonn sé leo, amhail ceann Apple Silicon, taifeadann Omarchy le wf-recorder ina ionad.

Agus tú ag taifeadadh, taispeántar táscaire beag sa bharra uachtarach. Cliceáil é chun stop a chur leis. Is féidir leat stop freisin le `Alt + Print Screen` arís, nó leis an iontráil _Stop Screenrecording_ faoi _Trigger > Capture > Screenrecord_, nach dtaispeántar ach amháin fad a bhíonn rud éigin á thaifeadadh i ndáiríre.

Déanann an stopadh beagán slachtmhara sula dtugann sé an comhad duit: bearrtar an chéad fhráma, agus má tá fuaim ann, cothromaítear a glóire (go -14 LUFS) agus múchtar an phreab ag an tús ar fad amach. Ansin taispeántar fógra le mionsamhail ón taifeadadh. Roghnaigh _Open_ chun an comhad a sheinm in Omaview, nó _Cut_ chun é a bhearradh in Omacut.

### Forleagan an cheamara gréasáin

Nuair a thaifeadann tú le ceamara gréasáin, taispeántar an ceamara mar fhuinneog phortráide pionnáilte, bearrtha sa chúinne íochtair ar dheis d'aon rud atá á thaifeadadh agat. Má tá sé ina shuí ar bharr rud éigin a theastaíonn uait, athraigh a mhéid ar an toirt:

| Eochair aicearra | Feidhm |
| ------ | -------- |
| `Super + Alt + [` | Forleagan an cheamara gréasáin a dhéanamh níos lú |
| `Super + Alt + ]` | Forleagan an cheamara gréasáin a dhéanamh níos mó |

Tá trí mhéid ann (beag, meánach, agus mór) agus céimníonn na heochracha aicearra eatarthu. Is é an meánach an réamhshocrú. Tá siad i gcomhréir leis an taifeadadh, mar sin tógann an ceamara an sciar céanna den fhráma cibé an bhfuil monatóir 1080p nó monatóir 6K á thaifeadadh agat. Agus má thaifead tú réigiún seachas taispeáint iomlán, ancaireann an forleagan le cúinne an réigiúin sin seachas le cúinne an mhonatóra, ionas go bhfanann sé taobh istigh den seat.

Is féidir leat é a ghlaoch go díreach freisin le `omarchy capture webcam resize small`, nó `reset` chun dul ar ais go dtí an meánach.

## Do scáileán a roinnt i nglao

Nuair a bhuailfidh tú an cnaipe roinnte i nglao físe, cibé acu in Google Meet, Zoom, Teams, nó Slack sa bhrabhsálaí nó mar aip gréasáin é sin, osclaíonn Omarchy a roghnóir féin agus fiafraíonn sé cad ba cheart don taobh eile a fheiceáil. Leanann sé do théama, agus taispeánann sé réamhamharc ar gach rogha.

1. Tosaigh ag roinnt ón nglao, ar an mbealach céanna a dhéanfá ar aon chóras eile.
2. Roghnaigh cad atá le roinnt: ceann de do scáileáin (sin an cluaisín a osclaíonn an roghnóir air), fuinneog amháin, nó réigiún a tharraingíonn tú amach.
3. Cliceáil an réamhamharc. Is leor cliceáil amháin.

Cuir stop leis an roinnt ón nglao féin.

Tagann an roghnóir céanna aníos d'aon aip eile a iarrann do scáileán a ghabháil.

## Téacs, cóid QR, agus dathanna

Roghnaíonn `Super + Ctrl + Print Screen` réigiún agus cuireann sé an téacs atá ann ar an ngearrthaisce. Tá sé sin clúdaithe in [eastóscadh téacs](15-text-extraction-dictation.md#text-extraction).

Déanann _Trigger > Capture > QR Code_ an cleas céanna do chóid QR. Roghnaigh an réigiún a bhfuil an cód ann, agus téann an luach díchódaithe chun an ghearrthaisce. Ní fhéachann sé ach do chóid QR, ní do bharrachóid eile.

Téann an luach díchódaithe chun an ghearrthaisce agus go háit ar bith eile. Ní phriontáiltear é, níl sé san fhógra, agus ní fhanann sé thart in [stair na gearrthaisce](11-unified-clipboard-history.md#clipboard-history). Bíonn rúin go rialta i gcóid QR, amhail an cód socraithe don fhíordheimhniú dhá fhachtóir, agus níor mhaith leat é sin i loga. Oibríonn greamú go breá fós.

Athraíonn `Super + Print Screen` (nó _Trigger > Capture > Color_) an cúrsóir ina shúileog. Cliceáil aon rud ar an scáileán agus sroicheann an dath an ghearrthaisce. Brúigh an eochair aicearra arís chun cúlú gan roghnú.

## Traschódú sula roinneann tú

Is minic a bhíonn taifeadadh scáileáin 4K nó HEIC amh ó do ghuthán rómhór le seoladh díreach. Deisíonn `Super + Ctrl + .` (nó _Trigger > Transcode_) é sin. Cuireann sé roghnóir comhad doiléir ar fáil duit thar `~/Pictures` agus `~/Videos`, ansin fiafraíonn sé formáid agus méid.

Téann pictiúir go jpg nó png ag ard, meánach, nó íseal, a chuireann uasteorainn leis an leithead ag 3160, 2160, agus 1080 picteilín. Téann físeáin go mp4 nó gif beoite ag 4k, 1080p, nó 720p. Scríobhtar an comhad tiontaithe in aice leis an mbunchomhad leis an taifeach san ainm (`demo-1080p.mp4`), agus cóipeáiltear an chonair chun an ghearrthaisce mar URI comhaid, ionas gur féidir leat é a ghreamú go díreach isteach in aip a ghlacann le comhaid a thiteann isteach.

Oibríonn sé ón teirminéal freisin, má tá a fhios agat cheana féin cad atá uait: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Tá `omarchy transcode ascii` ann freisin, a athraíonn íomhá ina healaín ASCII. Is don [brandáil](42-branding.md) is mó atá an ceann sin.

## É a sheoladh áit éigin

Nuair a bhíonn an comhad agat, osclaíonn `Super + Ctrl + S` an roghchlár Share agus seolann sé é chuig gléas eile ar do líonra trí LocalSend. Féach [LocalSend](20-guis.md#localsend) chuige sin.
