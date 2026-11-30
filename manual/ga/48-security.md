# Slándáil

Tógann Omarchy an tslándáil go fíordháiríre. Tá sé seo ceaptha mar chóras oibriúcháin is féidir leat a úsáid chun _Obair Fhíor_ a dhéanamh sa _Domhan Fíor_. Áit nach féidir le cailleadh ríomhaire glúine éigeandáil slándála a chruthú. Seo mar sin a dhéanaimid:

1. *Bíonn criptiú lán-diosca ar siúl i gcónaí*: Is é seo an chéim is tábhachtaí chun cosaint fhisiciúil do shonraí a dhaingniú. Má chailltear nó má ghoidtear do ríomhaire, bíonn na sonraí criptithe go hiomlán le LUKS caighdeánach (Linux Unified Key Setup).
2. *Bíonn an balla dóiteáin cumasaithe mar réamhshocrú*: Cuirtear bac ar gach trácht isteach mar réamhshocrú, le roinnt eisceachtaí: port 53317 le haghaidh [LocalSend](https://localsend.org/); ceisteanna DNS chuig réiteoir an ríomhaire féin ag seoladh droichid Docker (172.17.0.1), a nglactar leo ó na raonta seoltaí príobháideacha a thugann Docker dá choimeádáin; agus DNS ilchraolta (port 5353), a ligeann do phrintéirí agus do ghléasanna eile ar do líonra a chéile a aimsiú agus a fhógraíonn ainm do ríomhaire ansin freisin. Anuas orthu sin, coinníonn an balla dóiteáin liúntais chaighdeánacha UFW le haghaidh ping, seoladh a fháil ó do ródaire (DHCP), agus fionnachtain UPnP. Tá ssh féin as fiú go dtí go gcuireann tú ar siúl é trí _Socruithe > Slándáil > SSHD_, a údaróidh d'eochair SSH, a mhúchfaidh logálacha isteach le pasfhocal, agus nach n-osclóidh port 22 ach ansin (le teorainn ráta in aghaidh ionsaithe brúidiúla). Daingnímid rochtain Docker fiú ag baint úsáide as socrú [ufw-docker](https://github.com/chaifeng/ufw-docker) chun cosc a chur ar do choimeádáin a bheith nochta don domhan de thaisme.
3. *Bíonn na nuashonruithe is déanaí ag Arch i gcónaí*: Is dáileadh rollach é Arch, an distro bunúsach ar a bhfuil Omarchy tógtha. Ciallaíonn sé seo go mbíonn aon leochaileacht slándála a aimsítear agus a phaisteáiltear in aon phacáiste ar fáil go tapa le suiteáil ag baint úsáide as `omarchy-update`. Bíonn tú ag rith na leaganacha is déanaí agus is sláine de gach rud ar an mbealach sin i gcónaí.
4. *Coinníonn Omarchy a phacáistí agus a scáthán féin*: Ní bhraitheann Omarchy ach ar phacáistí ó stórtha core/extra/multilib Arch féin (Arch Linux ARM ar mheaisíní ARM, móide Asahi ALARM ar Apple Silicon) agus óna Stór Pacáistí Omarchy féin mar réamhshocrú. Is féidir leat bogearraí a shuiteáil go díreach ó AUR, ach ní dhéanann an tsuiteáil bhunúsach é sin — ní tharraingíonn ach cúpla suiteáil roghnach, cosúil leis na brabhsálaithe tríú páirtí, ó AUR.
5. *Cosnaíonn Cloudflare sinn ó DDoS*: Tá bonneagar dáileacháin Omarchy — na ISOanna, pacáistí Omarchy, scáthán Arch — cosanta taobh thiar de sciath láidir DDoS Cloudflare agus á óstáil ar a CDN. Soláthraíonn sé seo infhaighteacht den scoth.

## Do phasfhocail a athrú

Bíonn dhá phasfhocal agat ar shuiteáil chriptithe: an ceann a dhíghlasálann an tiomántán ag tosú, agus an ceann lena logálann tú isteach agus lena n-úsáideann tú `sudo`. Déanann an socrú mar an gcéanna iad. Athraíonn _Nuashonrú > Pasfhocal_ sa roghchlár Omarchy an dá cheann ag an am céanna, ionas go bhfanann siad mar an gcéanna: iarrann sé pasfhocal reatha an tiomántáin, ansin an ceann nua, athraíonn sé ceann an tiomántáin agus ansin socraíonn sé do phasfhocal logála isteach chun a bheith ag teacht leis. Gan criptiú tiomántáin ní athraíonn sé ach do phasfhocal logála isteach. Má chuirtear isteach ar athrú, rith _Nuashonrú > Pasfhocal_ arís: iarrann sé an pasfhocal a dhíghlasálann an tiomántán anois, críochnaíonn sé an t-athrú, agus socraíonn sé do phasfhocal logála isteach chuige. Chun pasfhocal tiomántáin chriptithe eile a athrú, rith `omarchy-drive-password` i teirminéal.

## Meaisín a thabhairt ar aghaidh tar éis duit é a úsáid cheana

Má tá tú ag tabhairt do mheaisín do dhuine eile, ní gá duit é a athshuiteáil. Rith _Bain > Athshocrú Monarcha_ sa roghchlár Omarchy, clóscríobh `reset` chun deimhniú, cuir isteach do phasfhocal criptithe tiomántáin má iarrtar é, agus atosaigh. Scriosann sé sin gach cuntas úsáideora agus gach rud in `/home`, caitheann sé amach na pacáistí agus na hathruithe córais go léir a rinne tú ó suiteáladh é, agus glanann sé céannacht an mheaisín — naisc líonra, eochracha óstaigh, agus gach rud. Is é a thagann ar ais an treoraí socraithe ón gcéad tosú, réidh dá úinéir nua a n-ainm féin, a phasfhocal féin, agus a phasfhocal criptithe féin a chur isteach.

Oibríonn sé trí shnapghraf bunlíne a ghlac an suiteálaí a athchóiriú, mar sin níl sé ar fáil ach ar mheaisíní a suiteáladh ó ISO Omarchy. Agus ar thiomántán a suiteáladh gan criptiú, mar a cheadaigh suiteálaithe níos sine, is scriosadh seachas léirscriosadh slán atá in athshocrú, mar sin má bhí na sonraí íogair, déan suiteáil úr ina ionad.

## sudo gan phasfhocal

Uaireanta bíonn tú ag iarraidh ar `sudo` éirí as a bheith ag iarraidh, go minic nuair a bhíonn gníomhaire AI ag déanamh tréimhse fada oibre córais duit. Fiafraíonn _Socruithe > Slándáil > sudo Gan Pasfhocal_ cé chomh fada is cóir rochtain a cheadú: **15 nóiméad**, **1 Uair**, **1 Lá**, nó **Go Buan**. Feictear deilbhín rabhaidh dearg in aice leis na táscairí eile ar bharra an roghchláir fad atá an rochtain gníomhach. Cliceáil é nó rith an t-ordú arís chun an rochtain a mhúchadh. Is féidir leat do líon nóiméad féin a chur ar aghaidh freisin (ó 1 go 1440) le `omarchy-sudo-passwordless 30`, nó `omarchy-sudo-passwordless permanent` a úsáid.

Téann rochtain uainithe in éag go huathoibríoch, lena n-áirítear díreach tar éis athchromadh ó fhionraí a thrasnaigh an spriocdháta. Cuireann atosú an ríomhaire deireadh léi go luath. Maireann rochtain bhuan trí atosuithe agus fanann sí cumasaithe go dtí go ndíchumasaíonn tú í.

Cuireann nuashonrú nó baint phacáiste socruithe Omarchy deireadh le haon deonú sealadach sula n-athraíonn a thacaíocht éaga. Má thuairiscíonn an t-ordú earráid údaraithe nó glantacháin, réitigh í sula ndéanann tú iarracht deonú eile a chumasú; ní chiallaíonn earráid go bhfuil rochtain gan phasfhocal neamhghníomhach.

Bí soiléir faoi seo: fad atá sé ar siúl, is féidir le haon rud atá ag rith mar d'úsáideoir aon rud a dhéanamh mar root gan ceist a chur. Sin an pointe ar fad, agus is é an riosca ar fad é freisin.

## Logáil isteach gan phasfhocal

Caithfidh roinnt meaisíní tosú gan éinne ann chun pasfhocal an diosca a chlóscríobh: meaisín cianda, freastalaí baile, nó ceann a thug tú do ghníomhaire. Cuireann _Socruithe > Slándáil > Logáil Isteach Gan Pasfhocal_ eochair a dhíghlasálann an diosca isteach san íomhá tosaithe, ionas go dtosaíonn an meaisín díreach chuig do dheasc, don **Chéad tosú eile**, do na **Chéad 3 thosú eile**, nó **I gcónaí**. Stopann dúiseacht ó chodladh ag iarraidh do phasfhocail ort freisin. Rith arís é chun é a mhúchadh, a bhainfidh an eochair ón diosca.

Fad atá sé ar siúl, ní chosnaíonn an criptiú an meaisín a thuilleadh in aghaidh duine a thógann é: taistealaíonn an eochair leis. Ná cuir ar siúl é ach chomh fada is a theastaíonn sé uait.

## Eochracha Síniúcháin

Is í an eochair phoiblí do gach síniú ISO agus pacáiste stór Omarchy ná `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([fíoraigh ag openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Tá sé seo sa phacáiste `omarchy/omarchy-keyring` freisin agus úsáidfear é chun aon nuashonruithe féideartha a rolladh amach gan uaim.

Is féidir leat síniú aon eisiúna ISO a aimsiú trí `.sig` a chur lena URL, cosúil le `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` nó `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
