# Slándáil

Bíonn Omarchy thar a bheith dáiríre faoin tslándáil. Tá sé i gceist gur córas oibriúcháin é ar féidir leat _Fíorobair_ a dhéanamh leis sa _Domhan Réadach_. Mar a bhféadfadh ríomhaire glúine a chailliúint gan géarchéim slándála a chruthú dá bharr. Mar sin, seo an méid a dhéanaimid:

1. *Bíonn criptiú diosca iomlán ar siúl i gcónaí*: Is é seo an chéim is tábhachtaí chun cosaint fhisiciúil do shonraí a dhaingniú. Má chailltear nó má ghoidtear do ríomhaire, bíonn na sonraí criptithe go hiomlán ag baint úsáide as LUKS caighdeánach (Linux Unified Key Setup).
2. *Bíonn an balla dóiteáin cumasaithe mar réamhshocrú*: Bítear gach trácht isteach blocáilte mar réamhshocrú, le roinnt eisceachtaí: port 53317 do [LocalSend](https://localsend.org/); ceisteanna DNS chuig réiteoir an ríomhaire féin ag seoladh droichid Docker (172.17.0.1), a nglactar leo ó na raonta seoltaí príobháideacha a thugann Docker dá choimeádáin; agus DNS ilchraolta (port 5353), a ligeann do phrintéirí agus do ghléasanna eile ar do líonra a chéile a aimsiú agus a fhógraíonn ainm do ríomhaire ansin freisin. Anuas orthu sin, coinníonn an balla dóiteáin liúntais chaighdeánacha UFW do phing, do sheoladh a fháil ó do ródaire (DHCP), agus d'fhionnachtain UPnP. Bíonn fiú ssh múchta go dtí go gcuireann tú ar siúl é trí _Socrú > Slándáil > SSHD_, a údaraíonn d'eochair SSH, a mhúchann logálacha isteach le pasfhocal, agus nach n-osclaíonn port 22 go dtí sin (le teorainn ráta i gcoinne ionsaithe brúidiúla). Daingnímid rochtain Docker fiú ag baint úsáide as socrú [ufw-docker](https://github.com/chaifeng/ufw-docker) chun cosc a chur ar do choimeádáin a bheith nochta don domhan de thaisme.
3. *Bíonn na nuashonruithe is déanaí ag Arch i gcónaí*: Is dáileadh rollach é Arch, an distro bunúsach ar a bhfuil Omarchy tógtha. Ciallaíonn sé seo go mbíonn aon leochaileacht slándála a aimsítear agus a phaisteáiltear in aon phacáiste ar fáil go tapa le suiteáil ag baint úsáide as `omarchy-update`. Bíonn na leaganacha is déanaí agus is sláine de gach rud á rith agat ar an mbealach sin i gcónaí.
4. *Cothabhálann Omarchy a phacáistí agus a scáthán féin*: Ní bhíonn Omarchy ag brath ach ar phacáistí ó stórtha core/extra/multilib Arch féin (stórtha Arch Linux ARM ar mheaisíní ARM) agus óna Stór Pacáistí Omarchy féin mar réamhshocrú. Is féidir leat bogearraí a shuiteáil go díreach ón AUR, ach ní dhéanann an tsuiteáil bhunúsach é sin — ní tharraingíonn ach roinnt suiteálacha roghnacha, amhail na brabhsálaithe tríú páirtí, ón AUR.
5. *Cosnaíonn Cloudflare sinn ó DDoS*: Tá bonneagar dáilte Omarchy — na ISOanna, pacáistí Omarchy, scáthán Arch — faoi chosaint sciath láidir DDoS Cloudflare agus á óstáil ar a CDN. Soláthraíonn sé seo infhaighteacht den scoth.

## Do phasfhocail a athrú

Bíonn dhá phasfhocal agat ar shuiteáil criptithe: an ceann a dhíghlasálann an tiomántán ag am tosaithe, agus an ceann a úsáideann tú chun logáil isteach agus le `sudo`. Déanann an Socrú mar an gcéanna iad. Athraíonn _Nuashonrú > Pasfhocal_ sa roghchlár Omarchy an dá cheann ag an am céanna, ionas go bhfanann siad mar an gcéanna: iarrann sé pasfhocal reatha an tiomántáin, ansin an ceann nua, athraíonn sé pasfhocal an tiomántáin agus ansin socraíonn sé do phasfhocal logála isteach chun bheith mar an gcéanna leis. Gan criptiú tiomántáin ní athraíonn sé ach do phasfhocal logála isteach. Má chuirtear isteach ar athrú, rith _Nuashonrú > Pasfhocal_ arís: iarrann sé an pasfhocal a dhíghlasálann an tiomántán anois, críochnaíonn sé an t-athrú, agus socraíonn sé do phasfhocal logála isteach chuige. Chun pasfhocal tiomántáin criptithe eile a athrú, rith `omarchy-drive-password` i dteirminéal.

## Meaisín atá úsáidte agat cheana a thabhairt ar aghaidh

Má tá tú ag tabhairt do mheaisín do dhuine eile, ní gá duit é a athshuiteáil. Rith _Bain > Athshocrú Monarcha_ sa roghchlár Omarchy, clóscríobh `reset` chun deimhniú, cuir isteach do phasfhocal criptithe tiomántáin má iarrtar é, agus atosaigh. Glanann sé sin gach cuntas úsáideora agus gach rud in `/home`, caitheann sé amach na pacáistí agus na hathruithe córais go léir a rinne tú ón tsuiteáil, agus glanann sé céannacht an mheaisín — naisc líonra, eochracha óstaigh, agus gach rud. Is é an treoraí socraithe ón gcéad tosú a thagann ar ais, réidh dá úinéir nua a n-ainm féin agus pasfhocal a chur isteach, a dhíghlasálann an tiomántán freisin má tá sé criptithe.

Oibríonn sé trí bhunlíne an ghreimphictiúir a thógann an suiteálaí a athchóiriú, mar sin níl sé ar fáil ach ar mheaisíní a suiteáladh ón ISO Omarchy. Agus ar thiomántán a suiteáladh gan criptiú, mar a cheadaigh suiteálaithe níos sine, is scriosadh seachas scriosadh slán a bhíonn in athshocrú, mar sin má bhí na sonraí íogair, déan suiteáil úr ina ionad.

## sudo gan pasfhocal

Uaireanta bíonn tú ag iarraidh go stopfadh `sudo` ag fiafraí, go minic nuair a bhíonn gníomhaire AI ag déanamh tréimhse fada oibre córais duit. Fiafraíonn _Socrú > Slándáil > Sudo gan Pasfhocal_ cé chomh fada is ceadmhach rochtain a cheadú: **15 nóiméad**, **1 Uair**, **1 Lá**, nó **Go Buan**. Feictear deilbhín rabhaidh dearg in aice leis na táscairí eile ar an mbarra roghchláir fad a bhíonn an rochtain gníomhach. Cliceáil é nó rith an t-ordú arís chun an rochtain a mhúchadh. Is féidir leat do líon nóiméad féin (ó 1 go 1440) a chur ar aghaidh freisin le `omarchy-sudo-passwordless 30`, nó `omarchy-sudo-passwordless permanent` a úsáid.

Téann rochtain uainithe in éag go huathoibríoch, lena n-áirítear díreach tar éis atosú ó fhionraí a chuaigh thar an spriocdháta. Críochnaíonn atosú an ríomhaire í go luath. Maireann rochtain bhuan trí atosuithe agus fanann sí cumasaithe go dtí go ndíchumasaíonn tú í.

Críochnaíonn nuashonrú nó baint phacáiste socruithe Omarchy aon deonú sealadach sula n-athraíonn a thacaíocht éaga. Má thuairiscíonn an t-ordú earráid údaraithe nó glantacháin, réitigh í sula ndéanann tú iarracht deonú eile a chumasú; ní chiallaíonn earráid go bhfuil rochtain gan pasfhocal neamhghníomhach.

Bí soiléir faoi seo: fad a bhíonn sé ar siúl, is féidir le haon rud a ritheann mar d'úsáideoir aon rud a dhéanamh mar root gan ceist a chur. Sin an pointe ar fad, agus is é sin an riosca ar fad freisin.

## Logáil isteach gan pasfhocal

Caithfidh roinnt meaisíní tosú gan éinne ann chun pasfhocal an diosca a chlóscríobh: meaisín cianda, freastalaí baile, nó ceann atá tugtha agat do ghníomhaire. Cuireann _Socrú > Slándáil > Logáil Isteach gan Pasfhocal_ eochair a dhíghlasálann an diosca isteach san íomhá tosaithe, ionas go dtosaíonn an meaisín díreach chuig do dheasc, don **Chéad tosú eile**, don **3 thosú eile**, nó **I gcónaí**. Stopann múscailt ó chodladh ag iarraidh do phasfhocal freisin. Rith arís é chun é a mhúchadh, a bhaineann an eochair ón diosca.

Fad a bhíonn sé ar siúl, ní chosnaíonn an criptiú an meaisín a thuilleadh i gcoinne duine a thógann é: taistealaíonn an eochair leis. Ná cuir ar siúl é ach chomh fada is a theastaíonn sé uait.

## Eochracha Síniúcháin

Is í an eochair phoiblí do gach síniú ISO agus do phacáiste stór Omarchy ná `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([fíoraigh ag openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Tá sé seo sa phacáiste `omarchy/omarchy-keyring` freisin agus úsáidfear é chun aon nuashonruithe féideartha a rolladh amach gan uaim.

Is féidir leat síniú aon eisiúna ISO a aimsiú trí `.sig` a chur lena URL, amhail `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` nó `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
