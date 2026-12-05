# GUIanna

## Files

Is é Files (Folio) an bainisteoir comhad grafach. Osclaíonn `Super + Shift + F` é, agus osclaíonn `Super + Shift + Alt + F` é san eolaire ina bhfuil do theirminéal suite, rud a shábhálann go leor cliceála. Ligeann `Ctrl + L` duit cosán a chlóscríobh, agus má bhrúnn tú `Space` ar aon chomhad réamhamharctar é ag méid iomlán gan é a oscailt.

Plugáil isteach bata USB nó cárta SD agus gléastar go huathoibríoch é, mar sin feictear é sa bharra taoibh díreach. Le haghaidh aon rud níos casta — tiomántán a fhormáidiú, sláinte SMART a sheiceáil, deighiltí a chruthú — seol _Disks_ ón seoladóir feidhmchlár (`Super + Space`).

Iarrann tiomántán criptithe a phasfhocal nuair a phlugáiltear isteach é. Chun go ndíghlasálfaidh ceann leis féin, cuir eochairchomhad leis le `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` agus cuir an t-eochairchomhad sin ag `~/.config/omarchy/drive-keys/<UUID>`, ainmnithe de réir an UUID a phriontálann `lsblk -dno UUID /dev/sdX1` don deighilt chriptithe, agus inléite agatsa amháin (`chmod 600`). Má tá an t-eochairchomhad sin ar iarraidh nó má dhiúltaítear é, iarrtar an pasfhocal ort mar is gnách.

Leanann déchliceáil réamhshocruithe ciallmhara: osclaíonn pictiúir, físeáin agus ceol in Omaview, PDFanna in Document Viewer, Markdown in Omawrite, agus gnáththéacs i d'eagarthóir, Plain mura roghnaíonn tú ceann eile faoi _Setup > Defaults > Editor_.

## Disktree

Nuair a líonann an tiomántán agus nach bhfuil aon tuairim agat cad atá á ithe, seol [Disktree](https://github.com/tobi/disktree) ón seoladóir feidhmchlár (`Super + Space`). Taispeánann sé léarscáil chrainn ghrafach de d'eolaire baile. Tógann bloic níos mó níos mó spáis; siúil isteach in eolairí leis an méarchlár nó leis an luch, marcáil cad ba cheart a dhul, agus athbhreithnigh do roghanna sula mbainfidh tú aon rud. Rith `disktree --disk` chun an diosca ar fad a scanadh.

## Obsidian

Is feidhmchlár nótaí saor in aisce agus an-inleathnaithe é [Obsidian](https://obsidian.md/) a úsáideann comhaid shimplí Markdown le haghaidh stórála.

Tá Obsidian saor in aisce chun gach críche, lena n-áirítear úsáid phearsanta, tráchtála agus neamhbhrabúis.

Cuireann Obsidian [breiseán tráchtála sioncronaithe](https://obsidian.md/sync) ar fáil freisin le haghaidh aipeanna soghluaiste ar iOS agus Android. (https://obsidian.md/pricing).

Tosaíonn tú Obsidian le `Super + Shift + O`. Chun sioncronú téamaí a úsáid, ní mór duit an téama `Omarchy` a roghnú faoi na socruithe.

## Omawrite

Is é [Omawrite](https://github.com/omacom-io/omawrite) aip scríbhneoireachta Markdown fior-shimplí Omarchy féin. Gan boghtaí, gan forlíontáin, tusa agus na focail amháin.

Tosaíonn tú Omawrite le `Super + Shift + W`.

## Plain

Is é [Plain](https://github.com/omacom/plain) eagarthóir téacs fior-shimplí Omarchy féin le haghaidh comhaid chumraíochta, le heochracha rialta mar `Ctrl + S`, `Ctrl + Z`, agus `Ctrl + F`. Is é an t-eagarthóir réamhshocraithe é ar shuiteálacha nua, mar sin is é a osclaíonn comhaid chumraíochta agus téacs mura roghnaíonn tú ceann eile faoi _Setup > Defaults > Editor_.

Tosaíonn tú Plain le `Super + Shift + N`, nó mar _Text Editor_ tríd an seoladóir feidhmchlár (`Super + Space`).

## Fantasi

Déanann [Fantasi](https://github.com/omacom/fantasi) pictiúir, gearrthóga físe agus amhráin ar do mheaisín féin le [samhlacha áitiúla](17-ai.md#local-models) Omarchy. Déan cur síos ar phictiúr agus féach air ag teacht i láthair, ansin athraigh é trína rá cad ba cheart a athrú.

Tosaíonn tú Fantasi tríd an seoladóir feidhmchlár (`Super + Space`).

## Flowtunes

Seinneann [Flowtunes](https://github.com/omacom/flowtunes) ceol gan stad sa seánra a roghnaíonn tú, déanta ar do mheaisín féin ag an tsamhail cheoil áitiúil.

Tosaíonn tú Flowtunes tríd an seoladóir feidhmchlár (`Super + Space`).

## Pinta

Is uirlis bhunúsach eagarthóireachta íomhánna é [Pinta](https://www.pinta-project.com/) atá iontach le haghaidh bearradh, athrú méide agus ionramhálacha bunúsacha eile. Ná bí ag súil le rogha eile ar Photoshop, áfach. Ach tá Magic Wand agus sraitheanna aige fós!

Tosaíonn tú Pinta tríd an seoladóir feidhmchlár (`Super + Space`).

## Aether

Is feidhmchlár téamaithe é [Aether](https://github.com/bjarneo/aether) a fhéadann dathanna a bhaint as íomhá chúlra agus téama iomlán, comhtháite a dhéanamh astu. Is é an bealach is éasca é chun [do théama féin a dhéanamh](43-making-your-own-theme.md).

Tosaíonn tú Aether tríd an seoladóir feidhmchlár (`Super + Space`).

## LocalSend

Ligeann [LocalSend](https://localsend.org/) duit comhaid a sheoladh chuig gléasanna eile ar an líonra céanna atá ag rith na haipe, cosúil le AirDrop ó Apple. Is trasardán é, áfach, mar sin is féidir leat comhaid a sheoladh chuig Windows, macOS, Android, iOS, agus Linux ar ndóigh, agus uathu.

Is féidir leat an roghchlár Share a oscailt ar `Super + Ctrl + S` nó faoi _Trigger > Share_ sa roghchlár Omarchy. Tugann sé ceithre rogha duit:

- **Clipboard** seolann sé cibé rud a chóipeáil tú mar chomhad téacs. Iontach chun nasc nó blúire a fháil ar d'fhón gan ríomhphost a sheoladh chugat féin.
- **File** osclaíonn sé roghnóir comhad inar féidir leat roinnt a roghnú ag an am céanna.
- **Folder** seolann sé eolaire iomlán.
- **Receive** osclaíonn sé LocalSend féin ionas gur féidir le gléas eile rud éigin a sheoladh chugat.

Oibríonn an rud céanna ón teirminéal le `omarchy share clipboard`, `omarchy share file [path]`, agus `omarchy share folder [path]`. Fág an cosán ar lár agus gheobhaidh tú an roghnóir.

Is féidir leat seoladh go díreach ón mbainisteoir comhad freisin: deaschliceáil ar aon rogha in Files agus roinn le LocalSend é.

Tá balla dóiteáin Omarchy dúnta de réir réamhshocraithe seachas port LocalSend, mar sin oibríonn sé seo díreach as an mbosca ar shuiteáil úr. Féach [slándáil](48-security.md).

## LibreOffice

Is pacáiste oifige iomlán é [LibreOffice](https://www.libreoffice.org/) le próiseálaí focal, scarbhileog, cur i láthair, feidhmchlár líníochta, agus tuilleadh. Tá sé comhoiriúnach le comhaid ó Microsoft Office, mar sin is bealach iontach é seo chun na doiciméid Word sin a oscailt.

Tosaíonn tú LibreOffice tríd an seoladóir feidhmchlár (`Super + Space`).

## Hype

Is é [Hype](https://github.com/omacom/hype) aip cur i láthair fior-shimplí Omarchy féin. Is comhad Markdown aonair é do dheic lena íomhánna agus físeáin in aice leis: scríobh gach sleamhnán faoi réamhamharc beo, tarraing sleamhnáin in ord, ansin cuir i láthair ar lánscáileán nó easpórtáil go PDF agus PowerPoint. Glacann sé fiú le do théama Omarchy.

Tosaíonn tú Hype tríd an seoladóir feidhmchlár (`Super + Space`). Brúigh `?` istigh ann chun gach aicearra a fheiceáil.

## Signed

Is é [Signed](https://github.com/omacom/signed) bealach fior-shimplí Omarchy féin chun PDFanna a shíniú agus a líonadh isteach. Cuir do shíniú sábháilte, téacs, agus dáta an lae inniu áit ar bith ar leathanach, ansin sábháil cóip shínithe in aice leis an mbunchóip. Féach [PDFanna a líonadh amach](27-filling-out-pdfs.md) chun a fháil amach conas.

Tosaíonn tú Signed tríd an seoladóir feidhmchlár (`Super + Space`), nó oscail PDF leis ón mbainisteoir comhad.

## Game Vibes

Is in Game Vibes, sa seoladóir feidhmchlár (`Super + Space`), a bhfuil cluichí beaga Omarchy: Checkmate, cluiche fichille 3D i gcoinne cara nó an chéile comhraic ionsuite; Cards, Klondike solitaire; Death Wish, ardánóir picteilín-beacht de dheich seomra lán de spící agus sábha; agus Neon Swarm, lámhachóir stuara. Is leathanach gréasáin aonair é gach ceann acu a leanann do théama. Roghnaigh ceann leis na saigheada agus `Enter`, agus tar ar ais chuig an liosta le `Esc` ó scáileán teidil cluiche nó le `Q` agus é ar sos. Osclaíonn sé ar lánscáileán: déanann `Super + F` fuinneog de, agus dúnann `Super + W` é. Brúigh `N` sa liosta chun cluiche nua a thosú le do ghníomhaire, nó `V` ar chluiche chun é a oscailt leis an gcomhrá gníomhaire in aice leis agus leanúint ar aghaidh ag obair air beo.

Taispeántar na cluichí a dhéanann tú le gníomhaire anseo freisin: roghnaigh _Make something cool → Game_ sa phainéal gníomhairí agus déan cur síos ar cheann, nó ainmnigh cluiche atá in Game Vibes cheana chun leanúint ar aghaidh ag obair air. Cóipeálann an gníomhaire é isteach i `~/Games/vibes`, áit ar leatsa é le hathrú, agus osclaíonn sé é nuair atá sé críochnaithe. Is féidir leat an chóip sin a dhéanamh tú féin le `omarchy games vibes copy <game>`. Suiteálann cluiche a roinneann duine eile cosúil le téama: roghnaigh _Install > Gaming > Game Vibes_ agus greamaigh a sheoladh git, nó rith `omarchy games vibes install <git-repo-url>`. Bainfidh _Remove > Gaming_ ceann amach arís, agus faigheann _Update > Game Vibes Games_ leaganacha nua. Úsáideann cluichí an chóip de three.js a thagann le Omarchy, mar sin imríonn siad gan nasc.

## Omacalc

Is é [Omacalc](https://github.com/omacom-io/omacalc) áireamhán fior-shimplí Omarchy féin, a osclaíonn i bhfuinneog ar snámh.

Tosaíonn tú Omacalc le `Super + Shift + Q` (nó an eochair áireamháin, má tá ceann ag do mhéarchlár).

## Signal

Is é [Signal](https://signal.org/) ceannródaí na teachtaireachtaí criptithe E2E, agus is rogha chumarsáide iontach é d'aon duine ar fearr leis gan dul trí cheann de na comhlachtaí móra teicneolaíochta.

Tosaíonn tú Signal le `Super + Shift + G`. Níl sé mar chuid den bhunsuiteáil, mar sin an chéad uair a bhrúnn tú é sin, tairgfidh Omarchy é a shuiteáil duit (tá sé faoi _Install > Service_ sa roghchlár Omarchy freisin).

## Omaview

Is é [Omaview](https://github.com/omacom/omaview) amharcóir pictiúr agus seinnteoir meán fior-shimplí Omarchy féin: fuinneog amháin do do ghrianghraif, físeáin agus ceol. Oscail grianghraf agus céimníonn na heochracha saighde tríd an gcuid eile dá fhillteán, déanann `N` agus `P` é sin d'aon rud, agus taispeánann `Ctrl + M` an fillteán iomlán mar ghreille. Taispeánann sé grianghraif HEIC, AVIF, agus JPEG XL freisin, agus leanann sé ar aghaidh san áit ar fhág tú aon rud fada.

Brúigh `F` le haghaidh lánscáileáin, `E` chun pictiúr a chur in eagar in Omasnap nó físeán a bhearradh in Omacut, `Ctrl + P` chun pictiúr a phriontáil, agus `Delete` chun comhad a bhogadh chuig an mBruscar (`Ctrl + Z` tugann ar ais é). Brúigh `?` istigh ann chun gach aicearra a fheiceáil.

Tosaíonn tú Omaview mar _Media Viewer_ tríd an seoladóir feidhmchlár (`Super + Space`), nó déchliceáil ar phictiúr, físeán nó amhrán sa bhainisteoir comhad.

## Omacut

Is é [Omacut](https://github.com/omacom-io/omacut) bearrthóir físe fior-shimplí Omarchy féin. Nuair nach gá duit ach tús agus deireadh gearrthóige a ghearradh de, is fearr é ná eagarthóir físe iomlán a thosú.

Tosaíonn tú Omacut tríd an seoladóir feidhmchlár (`Super + Space`).

## Monologue

Is é [Monologue](https://github.com/omacom/monologue) taifeadán ceamara gréasáin fior-shimplí Omarchy féin. Roghnaigh do cheamara agus do mhicreafón uair amháin, ansin brúigh `Space` chun taifeadadh, agus arís chun an taifeadadh céanna a chur ar sos agus a atosú. Taifeadann sé i gcónaí ag an taifeach is airde ar do cheamara, le méadar micreafóin beo ionas gur féidir leat do leibhéil a sheiceáil sula dtosaíonn tú.

Stop an taifeadadh agus osclaíonn sé ar an bpointe in eagarthóir ionsuite. Déchliceáil ar ghearrthóg chun é a scoilt, tarraing na hanlaí chun gach píosa a bhearradh, agus bain na codanna nach dteastaíonn uait. Ansin sábháil mar MP4 é. Coinnítear do thaifeadadh bunaidh go dtí go gcaitheann tú amach é, mar sin is féidir leat teacht ar ais i gcónaí agus é a ghearradh ar bhealach eile.

Tosaíonn tú Monologue tríd an seoladóir feidhmchlár (`Super + Space`).
