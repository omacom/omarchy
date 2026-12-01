# Slándáil

Glacann Omarchy an tslándáil thar a bheith dáiríre. Tá sé i gceist gur córas oibriúcháin é seo is féidir leat a úsáid chun _Obair Fhíor_ a dhéanamh sa _Domhan Fíor_. Áit nach féidir le cailleadh ríomhaire glúine éigeandáil slándála a chruthú. Mar sin seo an méid a dhéanaimid:

1. *Bíonn criptiú lán-diosca ar siúl i gcónaí*: Is é seo an chéim is tábhachtaí chun cosaint fhisiciúil do shonraí a dhaingniú. Má chailltear nó má ghoidtear do ríomhaire, bíonn na sonraí criptithe go hiomlán ag baint úsáide as LUKS caighdeánach (Linux Unified Key Setup).
2. *Bíonn an balla dóiteáin cumasaithe mar réamhshocrú*: Cuirtear bac ar gach trácht isteach mar réamhshocrú, le roinnt eisceachtaí: port 53317 do [LocalSend](https://localsend.org/); ceisteanna DNS chuig réiteoir an ríomhaire féin ag seoladh droichid Docker (172.17.0.1), a nglactar leo ó na raonta seoltaí príobháideacha a thugann Docker dá choimeádáin; agus DNS ilchraolta (port 5353), a ligeann do phrintéirí agus do ghléasanna eile ar do líonra a chéile a aimsiú agus a fhógraíonn ainm do ríomhaire ansin freisin. Anuas orthu sin, coinníonn an balla dóiteáin ceadanna caighdeánacha UFW le haghaidh ping, seoladh a fháil ó do ródaire (DHCP), agus fionnachtain UPnP. Bíonn ssh féin múchta go dtí go gcuireann tú ar siúl é trí _Socruithe > Slándáil > SSHD_, a údarúnaíonn d'eochair SSH, a mhúchann logálacha isteach le pasfhocal, agus a osclaíonn port 22 ansin amháin (teorantaithe ó thaobh ráta in aghaidh ionsaí brúidiúil). Daingnímid rochtain Docker fiú ag baint úsáide as socrú [ufw-docker](https://github.com/chaifeng/ufw-docker) chun cosc a chur ar do choimeádáin a bheith nochta don domhan de thaisme.
3. *Bíonn na nuashonruithe is déanaí ag Arch i gcónaí*: Is dáileadh rollach é Arch, an dáileadh bunúsach ar a bhfuil Omarchy bunaithe. Ciallaíonn sé seo go mbíonn aon leochaileacht slándála a aimsítear agus a phaisteáiltear in aon phacáiste ar fáil go tapa le suiteáil ag baint úsáide as `omarchy-update`. Ar an mbealach sin bíonn tú i gcónaí ag rith na leaganacha is déanaí agus is sláine de gach rud.
4. *Coinníonn Omarchy a phacáistí agus a scáthán féin*: Ní bhraitheann Omarchy ach ar phacáistí ó stórtha core/extra/multilib Arch féin (stórtha Arch Linux ARM ar mheaisíní ARM) agus óna Omarchy Package Repository féin mar réamhshocrú. Is féidir leat bogearraí a shuiteáil go díreach ó AUR, ach ní dhéanann an tsuiteáil bhunúsach é sin — ní tharraingíonn ach cúpla suiteáil roghnach, cosúil leis na brabhsálaithe tríú páirtí, ó AUR.
5. *Cosnaíonn Cloudflare sinn ó DDoS*: Tá bonneagar dáileacháin Omarchy — na ISOanna, pacáistí Omarchy, scáthán Arch — faoi chosaint taobh thiar de sciath láidir DDoS Cloudflare agus á óstáil ar a CDN. Soláthraíonn sé sin infhaighteacht den scoth.

## Do phasfhocail a athrú

Tá dhá phasfhocal agat ar shuiteáil chriptithe: an ceann a dhíghlasálann an tiomántán ag am tosaithe, agus an ceann a úsáideann tú chun logáil isteach agus le `sudo`. Déanann an socrú an dá cheann mar an gcéanna. Athraíonn _Nuashonrú > Pasfhocal_ sa roghchlár Omarchy an dá cheann ag an am céanna, ionas go bhfanann siad mar an gcéanna: iarrann sé pasfhocal reatha an tiomántáin, ansin an ceann nua, athraíonn sé pasfhocal an tiomántáin agus ansin socraíonn sé do phasfhocal logála isteach chun a bheith ag teacht leis. Gan criptiú tiomántáin ní athraíonn sé ach do phasfhocal logála isteach. Má chuirtear isteach ar athrú, rith _Nuashonrú > Pasfhocal_ arís: iarrann sé an pasfhocal a dhíghlasálann an tiomántán anois, críochnaíonn sé an t-athrú, agus socraíonn sé do phasfhocal logála isteach chuige sin. Chun pasfhocal tiomántáin chriptithe eile a athrú, rith `omarchy-drive-password` i teirminéal.

## Meaisín atá úsáidte agat cheana a thabhairt ar aghaidh

Má tá tú ag tabhairt do mheaisín do dhuine eile, ní gá duit é a athshuiteáil. Rith _Bain > Athshocrú Monarcha_ sa roghchlár Omarchy, clóscríobh `reset` chun deimhniú, cuir isteach pasfhocal criptithe do thiomántáin má iarrtar é, agus atosaigh. Glanann sé sin gach cuntas úsáideora agus gach rud in `/home`, caitheann sé amach gach pacáiste agus athrú córais a rinne tú ón tsuiteáil, agus glanann sé aitheantas an mheaisín — naisc líonra, eochracha ósta, agus gach rud. Is é an treoraí socraithe ón gcéad tosú a thagann ar ais, réidh dá úinéir nua a n-ainm, a bpasfhocal, agus a bpasfhocal criptithe féin a chur isteach.

Oibríonn sé trí ghrianghraf bunlíne a thógann an suiteálaí a chur ar ais, mar sin níl sé ar fáil ach ar mheaisíní a suiteáladh ón Omarchy ISO. Agus ar thiomántán a suiteáladh gan criptiú, mar a cheadaigh suiteálaithe níos sine, is scriosadh seachas glanadh slán a bhíonn in athshocrú, mar sin má bhí na sonraí íogair, déan suiteáil úr ina ionad.

## Sudo gan pasfhocal

Uaireanta bíonn tú ag iarraidh ar `sudo` éirí as a bheith ag iarraidh, go minic nuair a bhíonn gníomhaire AI ag déanamh tréimhse fada oibre córais duit. Fiafraíonn _Socruithe > Slándáil > Sudo Gan Pasfhocal_ díot cé chomh fada a cheadófar rochtain: **15 nóiméad**, **1 Uair**, **1 Lá**, nó **Go Buan**. Feictear deilbhín rabhaidh dearg in aice leis na táscairí eile ar bharra an roghchláir fad a bhíonn an rochtain gníomhach. Cliceáil é nó rith an t-ordú arís chun an rochtain a mhúchadh. Is féidir leat do líon nóiméad féin (ó 1 go 1440) a chur ar aghaidh freisin le `omarchy-sudo-passwordless 30`, nó `omarchy-sudo-passwordless permanent` a úsáid.

Rachaidh rochtain uainithe in éag go huathoibríoch, lena n-áirítear díreach tar éis atosú ó fhionraí a chuaigh thar an spriocdháta. Cuireann atosú an ríomhaire deireadh léi go luath. Maireann rochtain bhuan trí atosuithe agus fanann sí cumasaithe go dtí go ndíchumasaíonn tú í.

Cuireann nuashonrú nó baint phacáiste socruithe Omarchy deireadh le haon deonú sealadach sula n-athraíonn a thacaíocht éaga. Má thuairiscíonn an t-ordú earráid údarúcháin nó glanta, réitigh í sula ndéanann tú iarracht deonú eile a chumasú; ní chiallaíonn earráid nach bhfuil rochtain gan pasfhocal gníomhach.

Bí soiléir faoi seo: fad atá sé ar siúl, is féidir le haon rud a ritheann mar d'úsáideoir aon rud a dhéanamh mar root gan a bheith fiafraíthe de. Sin é an pointe ar fad, agus sin é an riosca ar fad freisin.

## Logáil isteach gan pasfhocal

Caithfidh roinnt meaisíní tosú gan aon duine ann chun pasfhocal an diosca a chlóscríobh: meaisín cianda, freastalaí baile, nó ceann atá tugtha agat do ghníomhaire. Cuireann _Socruithe > Slándáil > Logáil Isteach Gan Pasfhocal_ eochair a dhíghlasálann an diosca isteach san íomhá tosaithe, ionas go dtosaíonn an meaisín díreach chuig do dheasc, don **Chéad tosú eile**, do na **Chéad 3 thosú eile**, nó **I gcónaí**. Éireoidh sé as do phasfhocal a iarraidh freisin nuair a dhúisíonn sé ó chodladh. Rith arís é chun é a mhúchadh, rud a bhaineann an eochair den diosca.

Fad atá sé ar siúl, ní chosnaíonn an criptiú an meaisín a thuilleadh in aghaidh duine a thógann é: téann an eochair leis. Ná cuir ar siúl é ach chomh fada agus is gá duit é.

## Eochracha Sínithe

Is í an eochair phoiblí do gach síniú ISO agus do phacáiste stóir Omarchy ná `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([fíoraigh ag openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Tá sé seo sa phacáiste `omarchy/omarchy-keyring` freisin agus úsáidfear é chun aon nuashonruithe féideartha a rolladh amach go réidh.

Is féidir leat síniú aon eisiúna ISO a aimsiú trí `.sig` a chur lena URL, cosúil le `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` nó `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
