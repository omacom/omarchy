# Aipeanna Deisce

Seo iad na haipeanna grafacha a thagann le Omarchy, do na rudaí is fearr leat a dhéanamh gan teirminéal. Tosaíonn an chuid is mó acu ó roghchlár Omarchy (`Super + Space`, ansin clóscríobh an t-ainm), agus tá eochair aicearra dá cuid féin ag na cinn a úsáidfidh tú go laethúil. Tá [caibidil dá gcuid féin](18-browsers.md) ag brabhsálaithe, mar atá ag [aipeanna gréasáin](19-web-apps.md) agus ag [aipeanna teirminéil](29-tuis.md).

## Comhaid agus dioscaí

### Files

Is é Files (Folio) an bainisteoir comhad grafach. Osclaíonn `Super + Shift + F` é, agus osclaíonn `Super + Shift + Alt + F` é sa chomhadlann ina bhfuil do theirminéal faoi láthair, rud a shábhálann a lán cliceála. Ligeann `Ctrl + L` duit cosán a chlóscríobh, agus réamhamharcann brú `Space` ar aon chomhad é ar lánmhéid gan é a oscailt.

![Files ag taispeáint an fhillteáin Pictures i gcolúin le réamhamharc agus sonraí an íomhá roghnaithe](images/guis-folio.webp)

Plugáil isteach bata USB nó cárta SD agus gléastar é go huathoibríoch, mar sin níl le déanamh ach é a fheiceáil sa bharra taoibh. Le haghaidh aon rud níos casta — tiomántán a fhormáidiú, sláinte SMART a sheiceáil, deighiltí a chruthú — seol _Disks_ ó roghchlár Omarchy (`Super + Space`). Is é SMART tuarascáil sláinte an tiomántáin féin.

Iarrann tiomántán criptithe a phasfhocal nuair a phlugáiltear isteach é. Chun go ndíghlasálfaidh ceann é féin:

1. Cuir keyfile leis le `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Aimsigh UUID na deighilte criptithe le `lsblk -dno UUID /dev/sdX1`.
3. Cuir an keyfile ag `~/.config/omarchy/drive-keys/<UUID>`, inléite agat féin amháin (`chmod 600`).

Má tá an keyfile sin ar iarraidh nó má dhiúltaítear é, iarrtar an pasfhocal ort mar is gnách.

Leanann cliceáil dhúbailte réamhshocruithe ciallmhara: osclaíonn pictiúir, físeáin, agus ceol in Omaview, PDFanna in Document Viewer, Markdown in Omawrite, agus gnáth-théacs i d'eagarthóir, Plain mura roghnaíonn tú ceann eile faoi _Setup > Defaults > Editor_.

#### Ríomhairí eile, scaireanna líonra, agus fóin

Feictear meaisíní ar do líonra [Tailscale](36-networking.md#tailscale) sa bharra taoibh de Files leo féin, agus osclaíonn siad thar SFTP. Sin an bealach is éasca le do ríomhairí féin a bhaint amach.

Teastaíonn ordú amháin i dteirminéal ar dtús le haghaidh scair Windows nó NAS. Tá an méid atá ag teastáil chun iad a ghléasadh ar fáil le Omarchy, ach níl cnaipe ag Files chuige sin:

```
gio mount smb://nas.local/photos
```

Iarrann sé ainm úsáideora agus pasfhocal má theastaíonn siad ón scair. Feictear an scair ansin mar fhillteán faoi `/run/user/$UID/gvfs/`, ar féidir leat a oscailt in Files trí `Ctrl + L` a bhrú agus an cosán sin a chlóscríobh, agus a phionnáil le `Ctrl + P` ionas gur cliceáil amháin a bheidh ann an chéad uair eile. Oibríonn NFS ar an mbealach céanna le `nfs://server/path`. Dínascann `gio mount -u smb://nas.local/photos` é.

Oibríonn fón Android ar an mbealach céanna thar chábla USB. Socraigh an fón go _File transfer_ nuair a fhiafraíonn sé cad chuige an cábla, ansin rith `gio mount -li` chun a sheoladh a fheiceáil (tosaíonn sé le `mtp://`), gléas é sin le `gio mount`, agus feictear a stóras sa bhfillteán céanna.

Ní thacaítear le iPhone thar chábla. Bain úsáid as [LocalSend](#localsend) ina ionad, a oibríonn le haon fhón ar an Wi-Fi céanna agus nach dteastaíonn cábla ar bith uaidh.

#### Comhad a oscailt in aip eile

Chun comhad amháin a oscailt i rud éigin seachas an réamhshocrú, deaschliceáil air in Files (nó brúigh `Alt + Enter`) agus roghnaigh é a oscailt le haip eile.

Roghnaítear do bhrabhsálaí, do theirminéal, agus d'eagarthóir faoi _Setup > Defaults_ i roghchlár Omarchy, agus leanann gach aip an rogha sin.

Le haghaidh aon chineál comhaid eile, athraíonn tú an réamhshocrú ó theirminéal. Abair gur mian leat PDFanna a oscailt in Chrome in ionad Document Viewer:

1. Fiafraigh cén cineál comhaid é: freagraíonn `xdg-mime query filetype ~/Documents/report.pdf` `application/pdf`.
2. Aimsigh ainm na haipe: liostaíonn `ls /usr/share/applications ~/.local/share/applications` gach aip mar chomhad `.desktop`, agus is é `google-chrome.desktop` ceann Chrome.
3. Cuir an dá cheann le chéile: `xdg-mime default google-chrome.desktop application/pdf`.

Taispeánann `xdg-mime query default application/pdf` a bhfuil socraithe faoi láthair.

### Disktree

Nuair a líonann an tiomántán agus gan aon tuairim agat céard atá á ithe, seol [Disktree](https://github.com/tobi/disktree) ó roghchlár Omarchy (`Super + Space`). Taispeánann sé léarscáil chrann grafach de do chomhadlann baile. Tógann bloic níos mó níos mó spáis; siúil isteach i gcomhadlanna leis an méarchlár nó leis an luch, marcáil a bhfuil le baint, agus athbhreithnigh do roghanna sula mbainfidh tú aon rud. Rith `disktree --disk` chun an diosca ar fad a scanadh.

## Scríbhneoireacht agus oifig

### Plain

Is é [Plain](https://github.com/omacom/plain) eagarthóir téacs fíorsimplí Omarchy féin do chomhaid chumraíochta, le heochracha rialta mar `Ctrl + S`, `Ctrl + Z`, agus `Ctrl + F`. Is é an t-eagarthóir réamhshocraithe é ar shuiteálacha nua, mar sin is é a osclaíonn comhaid chumraíochta agus téacs mura roghnaíonn tú ceann eile faoi _Setup > Defaults > Editor_.

![Plain ag cur comhad cumraíochta Lua in eagar le liosta comhad sa bharra taoibh](images/guis-plain.webp)

Tosaíonn tú Plain le `Super + Shift + N`, nó mar _Text Editor_ trí roghchlár Omarchy (`Super + Space`).

### Omawrite

Is é [Omawrite](https://github.com/omacom-io/omawrite) aip scríbhneoireachta Markdown fíorsimplí Omarchy féin. Gan aon stórais, gan aon bhreiseáin, ach tusa agus na focail.

Tosaíonn tú Omawrite le `Super + Shift + W`.

### Obsidian

Is feidhmchlár nótaí saor in aisce agus an-inleathnaithe é [Obsidian](https://obsidian.md/) a úsáideann comhaid shimplí Markdown mar stóras.

Tá Obsidian saor in aisce do gach cuspóir, lena n-áirítear úsáid phearsanta, tráchtála, agus neamhbhrabúis. Cuireann sé [breiseán tráchtála ar fáil freisin le haghaidh sioncronaithe](https://obsidian.md/sync) le haipeanna soghluaiste ar iOS agus Android (féach [praghsáil](https://obsidian.md/pricing)).

Tosaíonn tú Obsidian le `Super + Shift + O`. Chun go leanfaidh sé do théama Omarchy, roghnaigh téama Omarchy trí _Appearance > Themes_ taobh istigh den aip.

### LibreOffice

Is pacáiste oifige iomlán é [LibreOffice](https://www.libreoffice.org/) le próiseálaí focal, scarbhileog, cur i láthair, feidhmchlár líníochta, agus tuilleadh. Tá sé comhoiriúnach le comhaid ó Microsoft Office, mar sin is bealach iontach é seo chun na doiciméid Word sin a oscailt.

Tosaíonn tú LibreOffice trí roghchlár Omarchy (`Super + Space`).

### Hype

Is é [Hype](https://github.com/omacom/hype) aip cur i láthair Omarchy féin. Is comhad Markdown amháin é do dheic lena íomhánna agus físeáin taobh leis: scríobh gach sleamhnán faoi réamhamharc beo, tarraing sleamhnáin in ord, ansin cuir i láthair ar lánscáileán nó easpórtáil go PDF agus PowerPoint. Glacann sé le do théama Omarchy fiú.

![Hype ag cur sleamhnán in eagar, le mionsamhlacha sleamhnán ar chlé agus Markdown an tsleamhnáin faoin réamhamharc](images/guis-hype.webp)

Tosaíonn tú Hype trí roghchlár Omarchy (`Super + Space`). Brúigh `?` taobh istigh de chun gach eochair aicearra a fheiceáil.

### Signed

Is é [Signed](https://github.com/omacom/signed) bealach Omarchy féin chun PDFanna a shíniú agus a líonadh isteach. Cuir do shíniú sábháilte, téacs, agus dáta an lae inniu in áit ar bith ar leathanach, ansin sábháil cóip shínithe taobh leis an mbunchóip. Féach [PDFanna a líonadh amach](21-filling-out-pdfs.md) chun a fháil amach conas.

![Signed le comhaontú cíosa líonta isteach le dátaí agus síniú](images/guis-signed.webp)

Tosaíonn tú Signed trí roghchlár Omarchy (`Super + Space`), nó osclaíonn tú PDF leis ón mbainisteoir comhad.

## Pictiúir, físeán agus ceol

### Omaview

Is é [Omaview](https://github.com/omacom/omaview) amharcóir pictiúr agus seinnteoir meán Omarchy féin: fuinneog amháin do do ghrianghraif, físeáin, agus ceol. Oscail grianghraf agus bogann na heochracha saighede trí chuid eile a fhillteáin, déanann `N` agus `P` é sin d'aon rud, agus taispeánann `Ctrl + M` an fillteán ar fad mar ghreille. Taispeánann sé grianghraif HEIC, AVIF, agus JPEG XL freisin, agus leanann sé ar aghaidh ón áit ar fhág tú aon rud fada.

![Omaview ag taispeáint fillteán pictiúr mar ghreille mionsamhlacha](images/guis-omaview.webp)

Brúigh `F` le haghaidh lánscáileáin, `E` chun pictiúr a chur in eagar in Omasnap nó físeán a bhearradh in Omacut, `Ctrl + P` chun pictiúr a phriontáil, agus `Delete` chun comhad a bhogadh go dtí an Bruscar (tugann `Ctrl + Z` ar ais é). Brúigh `?` taobh istigh de chun gach eochair aicearra a fheiceáil.

Tosaíonn tú Omaview mar _Media Viewer_ trí roghchlár Omarchy (`Super + Space`), nó níl le déanamh ach cliceáil faoi dhó ar phictiúr, físeán, nó amhrán sa bhainisteoir comhad.

### Omacut

Is é [Omacut](https://github.com/omacom-io/omacut) bearrthóir físeán Omarchy féin. Nuair nach dteastaíonn uait ach tús agus deireadh gearrthóige a ghearradh de, is fearr é ná eagarthóir físeán iomlán a thosú.

Tosaíonn tú Omacut trí roghchlár Omarchy (`Super + Space`).

### Monologue

Is é [Monologue](https://github.com/omacom/monologue) taifeadán ceamara gréasáin Omarchy féin. Roghnaigh do cheamara agus do mhicreafón uair amháin, ansin brúigh `Space` chun taifeadadh, agus arís chun an taifeadadh céanna a chur ar sos agus a atosú. Taifeadann sé i gcónaí ag an taifeach is airde de do cheamara, le méadar micreafóin beo ionas gur féidir leat do leibhéil a sheiceáil sula dtosaíonn tú.

Stop an taifeadadh agus osclaíonn sé ar an bpointe in eagarthóir ionsuite. Cliceáil faoi dhó ar ghearrthóg chun í a scoilt, tarraing na hanlaí chun gach píosa a bhearradh, agus bain na codanna nach dteastaíonn uait. Ansin sábháil mar MP4 é. Coinnítear do thaifeadadh bunaidh go dtí go gcaitheann tú amach é, mar sin is féidir leat teacht ar ais i gcónaí agus é a ghearradh ar bhealach difriúil.

Tosaíonn tú Monologue trí roghchlár Omarchy (`Super + Space`).

### Fantasi

Déanann [Fantasi](https://github.com/omacom/fantasi) pictiúir, gearrthóga físe, agus amhráin ar do mheaisín féin le [samhlacha áitiúla](32-ai.md#local-models) Omarchy. Déan cur síos ar phictiúr agus féach air ag teacht chun cinn, ansin athraigh é trí a rá céard ba cheart a athrú.

![Fantasi ag taispeáint íomhá ghinte le torthaí níos luaithe síos an taobh](images/guis-fantasi.webp)

Tosaíonn tú Fantasi trí roghchlár Omarchy (`Super + Space`).

### Flowtunes

Seinneann [Flowtunes](https://github.com/omacom/flowtunes) ceol gan deireadh sa seánra a roghnaíonn tú, déanta ar do mheaisín féin ag an tsamhail ceoil áitiúil.

![Flowtunes ag seinm fonn lo-fi le tonnfhoirm agus rialtáin athsheinm](images/guis-flowtunes.webp)

Tosaíonn tú Flowtunes trí roghchlár Omarchy (`Super + Space`).

## Comhroinnt agus teachtaireachtaí

### LocalSend

Ligeann [LocalSend](https://localsend.org/) duit comhaid a sheoladh chuig gléasanna eile ar an líonra céanna a ritheann an aip, cosúil le AirDrop de chuid Apple. Tá sé tras-ardáin, áfach, mar sin is féidir leat comhaid a sheoladh chuig Windows, macOS, Android, iOS, agus Linux ar ndóigh, agus uathu.

Is féidir leat an roghchlár Share a oscailt ar `Super + Ctrl + S` nó faoi _Trigger > Share_ i roghchlár Omarchy. Tugann sé ceithre rogha duit:

- **Clipboard** seolann sé cibé rud a chóipeáil tú mar chomhad téacs. Iontach chun nasc nó blúire a fháil ar do fhón gan ríomhphost a sheoladh chugat féin.
- **File** osclaíonn sé roghnóir comhad inar féidir leat roinnt a roghnú ag an am céanna.
- **Folder** seolann sé comhadlann iomlán.
- **Receive** osclaíonn sé LocalSend féin ionas gur féidir le gléas eile rud éigin a sheoladh chugat.

Oibríonn an rud céanna ón teirminéal le `omarchy share clipboard`, `omarchy share file [path]`, agus `omarchy share folder [path]`. Fág an cosán ar lár agus gheobhaidh tú an roghnóir.

Is féidir leat seoladh go díreach ón mbainisteoir comhad freisin: deaschliceáil ar aon rogha in Files agus roinn le LocalSend é.

Tá balla dóiteáin Omarchy dúnta de réir réamhshocraithe seachas port LocalSend, mar sin oibríonn sé seo díreach as an mbosca ar shuiteáil nua. Féach [slándáil](49-security.md).

### Signal

Is é [Signal](https://signal.org/) ceannródaí na teachtaireachtaí criptithe ó cheann go ceann, agus is rogha cumarsáide iontach é d'aon duine arbh fhearr leis gan dul trí cheann de na comhlachtaí móra teicneolaíochta.

Tosaíonn tú Signal le `Super + Shift + G`. Níl sé mar chuid den bhunsuiteáil, mar sin an chéad uair a bhrúnn tú é sin, tairgfidh Omarchy é a shuiteáil duit (tá sé faoi _Install > Service_ i roghchlár Omarchy freisin).

## Fóntais agus cluichí

### Omacalc

Is é [Omacalc](https://github.com/omacom-io/omacalc) áireamhán Omarchy féin, a osclaíonn i bhfuinneog ar snámh.

Tosaíonn tú Omacalc le `Super + Shift + Q` (nó an eochair áireamháin, má tá ceann ag do mhéarchlár).

### Aether

Is feidhmchlár téamaithe é [Aether](https://github.com/bjarneo/aether) ar féidir leis dathanna a bhaint as íomhá chúlra agus téama iomlán comhtháite a dhéanamh astu. Is é an bealach is éasca é chun [do théama féin a dhéanamh](43-making-your-own-theme.md).

Tosaíonn tú Aether trí roghchlár Omarchy (`Super + Space`).

### Game Vibes

Is é Game Vibes, i roghchlár Omarchy (`Super + Space`), an áit a bhfuil cluichí beaga Omarchy. Is leathanach gréasáin amháin gach ceann acu a leanann do théama:

![An seoltóir Game Vibes le Cards roghnaithe agus tuilleadh cluichí ar dheis](images/guis-game-vibes.webp)

- **Checkmate** is cluiche fichille 3D é i gcoinne cara nó an chéile comhraic ionsuite.
- **Cards** is Klondike solitaire é.
- **Death Wish** is cluiche ardáin picteilín-chruinn é de dheich seomra lán de spící agus sábha.
- **Neon Swarm** is cluiche lámhaigh stuara é.

Osclaíonn Game Vibes ar lánscáileán: déanann `Super + F` fuinneog de, agus dúnann `Super + W` é.

| Eochair | Feidhm |
| --- | --- |
| Saigheada agus `Return` | Roghnaigh cluiche |
| `Esc` ó scáileán teidil cluiche, nó `Q` fad atá sé ar sos | Tar ar ais go dtí an liosta |
| `N` sa liosta | Tosaigh cluiche nua le d'[agent](32-ai.md) |
| `V` ar chluiche | Oscail é leis an gcomhrá agent taobh leis agus lean ort ag obair air beo |

Feictear na cluichí a dhéanann tú le agent anseo freisin: roghnaigh _Make something cool > Game_ sa phainéal agents agus déan cur síos ar cheann, nó ainmnigh cluiche atá in Game Vibes cheana chun leanúint ar aghaidh ag obair air. Cóipeálann an agent é isteach i `~/Games/vibes`, áit ar leatsa é le hathrú, agus osclaíonn sé é nuair atá sé déanta. Is féidir leat an chóip sin a dhéanamh tú féin le `omarchy games vibes copy <game>`.

Suiteálann cluiche a roinneann duine eile cosúil le téama: roghnaigh _Install > Gaming > Game Vibes_ agus greamaigh a sheoladh git, nó rith `omarchy games vibes install <git-repo-url>`. Bainfidh _Remove > Gaming_ ceann amach arís, agus faigheann _Update > Game Vibes Games_ leaganacha nua. Úsáideann cluichí an chóip de three.js a thagann le Omarchy, mar sin imríonn siad gan nasc.
