# Slándáil

Tá slándáil thar a bheith tábhachtach do Omarchy. Tá sé seo ceaptha a bheith ina chóras oibriúcháin ar féidir leat a úsáid chun _Fíorobair_ a dhéanamh sa _Domhan Fíor_, áit nach féidir le ríomhaire glúine caillte éigeandáil slándála a chruthú. Díreach as an mbosca, gan aon rud le socrú agat:

- **Criptíonn an ISO reatha de chuid Omarchy do chóras agus do chomhaid.** Úsáideann sé LUKS, an criptiú diosca caighdeánach ar Linux. Cosnaíonn pasfhocal do dhiosca do chomhaid má chailltear nó má ghoidtear do ríomhaire. D’fhéadfadh suiteálacha níos sine a bheith socraithe gan criptiú.
- **Tá an balla dóiteáin ar siúl.** Cuirtear bac ar an trácht isteach go léir seachas an beagán a theastaíonn ó líonra baile. Féach [an balla dóiteáin](#the-firewall).
- **Tagann réitigh slándála go tapa.** Is dáileadh rollach é Arch, an dáileadh ar a bhfuil Omarchy bunaithe, mar sin bíonn réiteach ar aon leochaileacht ar fáil chomh luath is a phacáistítear é. Rith `omarchy update` agus beidh sé agat.
- **Tagann do bhogearraí ó liosta gearr foinsí.** Féach [cá as a dtagann do bhogearraí](#where-your-software-comes-from).

Is é an chuid eile den chaibidil seo a bhfuil tú in ann a athrú: do phasfhocail, cathain a iarrann an meaisín iad, conas meaisín a thabhairt ar aghaidh, agus Secure Boot. Le haghaidh logáil isteach le méarloirg agus FIDO2, féach [fíordheimhniú crua-earraí](38-hardware-authentication.md).

## Do phasfhocail a athrú

Tá dhá phasfhocal ag suiteáil chriptithe: osclaíonn ceann an tiomántán ag am tosaithe, agus tá an ceann eile le haghaidh logáil isteach agus `sudo`. Le linn an tsocraithe déantar iad mar an gcéanna, agus athraíonn _Nuashonrú > Pasfhocal_ i roghchlár Omarchy (`Super + Space`) an dá cheann le chéile, mar sin fanann siad mar an gcéanna. Iarrann sé pasfhocal reatha an tiomántáin, ansin an ceann nua, athraíonn sé ceann an tiomántáin, agus ansin socraíonn sé do phasfhocal logála isteach le go mbeidh sé ag teacht leis.

- Ar mheaisín gan criptiú tiomántáin, ní athraíonn sé ach do phasfhocal logála isteach.
- Má chuirtear isteach ar athrú, rith _Nuashonrú > Pasfhocal_ arís. Iarrann sé an pasfhocal a osclaíonn an tiomántán anois, críochnaíonn sé an t-athrú, agus socraíonn sé do phasfhocal logála isteach chuige.
- Chun pasfhocal tiomántáin chriptithe eile a athrú, rith `omarchy drive password` i gcríochfort.

## Ríomhaire a roinnt

Tugann _Socrú > Úsáideoirí > Cuir leis_ cuntas do dhuine eile ar do ríomhaire. Roghnaíonn gach duine pasfhocal dá gcuid féin, agus is é an pasfhocal sin an t-aon rud a theastaíonn chun a rá cé tú féin: clóscríobh do cheannsa nuair a thosaíonn an ríomhaire agus osclaíonn sé do dheasc, clóscríobh a gceannsan agus osclaíonn sé a ndeasc siúd. Oibríonn an scáileán logála isteach ar an mbealach céanna.

Chun duine a athrú, glasáil an scáileán agus iarr orthu a bpasfhocal a chlóscríobh. Fanann do dheasc ar oscailt taobh thiar dá ndeasc siúd, agus tagann sé ar ais mar a d’fhág tú é nuair a ghlasálann tú a ndeasc siúd agus a chlóscríobhann tú do phasfhocal féin. Taispeánann an deilbhín daoine ag ceann deas an bharra uachtair cé atá sínithe isteach agus cé mhéad spáis atá á úsáid ag comhaid gach duine; má roghnaíonn tú duine ansin glasálann sé an scáileán duit. Tugann múchadh nó atosú rabhadh duit nuair a bhíonn duine eile fós sínithe isteach.

- Is féidir le **Riarthóirí** an córas a athrú agus daoine a chur leis nó a scriosadh. Ní féidir le húsáideoirí **Caighdeánacha** é sin a dhéanamh.
- Caithfidh gach pasfhocal a bheith difriúil ó phasfhocal gach duine eile. Is féidir le riarthóir ceann nua a shocrú do dhuine ar bith faoi _Socrú > Úsáideoirí_. Athraíonn úsáideoirí caighdeánacha a bpasfhocal féin faoi _Nuashonrú > Pasfhocal_, mura bhfuil an ríomhaire criptithe, agus sa chás sin déanann riarthóir é.
- Ar ríomhaire criptithe osclaíonn pasfhocal gach duine an diosca, mar sin níl an diosca ach chomh sábháilte leis an gceann is laige acu. Coinníonn cuntais daoine amach as comhaid a chéile sa ghnáthúsáid, ach is féidir le duine atá in ann an diosca a oscailt agus a bhfuil an t-eolas aige gach rud air a léamh, mar sin roinn ríomhaire le daoine a bhfuil muinín agat astu.
- Oibríonn Glas Diosca (thíos) do dhuine amháin. Má chuirtear an dara duine leis múchtar é, mar aon lena eochair athshlánaithe.
- Nuair a scriosann tú duine, stopann a bpasfhocal ó bheith ag oscailt an diosca. Is féidir leat a gcomhaid a choinneáil, agus ansin is leatsa iad.

## `sudo` gan phasfhocal

Uaireanta ba mhaith leat go stopfadh `sudo` ag iarraidh, go minic nuair a bhíonn gníomhaire AI ag déanamh tréimhse fada oibre córais duit. Casann _Socrú > Slándáil > Sudo Gan Phasfhocal_ é sin air, agus fanann sé air, tar éis atosuithe freisin, go dtí go múchann tú é. Suíonn deilbhín rabhaidh, dearg i bhformhór na dtéamaí, in aice leis na táscairí eile sa bharra uachtar an t-am ar fad. Cliceáil é, nó rith an t-ordú arís, chun `sudo` gan phasfhocal a mhúchadh. Ó chríochfort, is é `omarchy security passwordless sudo` é.

Má thuairiscíonn an t-ordú earráid údaraithe nó glantacháin, réitigh é sula ndéanann tú iarracht arís: ní chiallaíonn earráid go bhfuil `sudo` gan phasfhocal múchta.

Bí soiléir faoi seo: fad is atá sé air, is féidir le haon rud atá ag rith mar d’úsáideoir aon rud a dhéanamh mar root gan a bheith fiafraí de. Sin é an pointe ar fad, agus sin é an riosca ar fad freisin.

## Glas diosca

Ar ríomhaire a bhfuil slis slándála TPM 2.0 aige, ceanglaíonn _Socrú > Slándáil > Glas Diosca_ do dhiosca criptithe leis an ríomhaire seo. Clóscríobhann tú an pasfhocal diosca céanna fós ag am tosaithe, ach ní oibríonn sé ach in éineacht leis an tslis, mar sin ní féidir le duine a bhaineann an diosca amach, nó a chóipeálann é, é a oscailt leis an bpasfhocal amháin. Casann suiteáil nua é seo air de ghnáth inti féin nuair a thacaíonn an ríomhaire leis, ach fágann sí múchta é ar dhiosca criptithe a d’ullmhaigh tú féin.

Má chasann tú air tugann sé eochair athshlánaithe duit, mura bhfuil ceann ar an diosca cheana féin. Sábháil í i do bhainisteoir pasfhocal: osclaíonn sí an diosca má athshocraítear nó má athsholáthraítear an tslis riamh. Roghnaigh Glas Diosca arís chun é a mhúchadh, rud ba chóir duit a dhéanamh sula mbogann tú an diosca go ríomhaire eile nó sula n-athsholáthraíonn tú an máthairchlár. I gcríochfort, déanann `omarchy security tpm` an rud céanna.

## Logáil isteach gan phasfhocal

Caithfidh roinnt meaisíní tosú gan aon duine ann chun pasfhocal an diosca a chlóscríobh: meaisín cianda, freastalaí baile, nó ceann a thug tú do ghníomhaire. Cuireann _Socrú > Slándáil > Logáil Isteach Gan Phasfhocal_ eochair a osclaíonn an diosca isteach san íomhá tosaithe, mar sin tosnaíonn an meaisín díreach chuig do dheasc. Stopann dúiseacht ó chodladh nó ó scáileán díomhaoin ag iarraidh do phasfhocail ort freisin, mar sin ní iarrtar ort é ach amháin nuair a ghlasáil tú an scáileán tú féin. Fanann sé air, le deilbhín rabhaidh sa bharra uachtar, go dtí go gcliceálann tú an deilbhín sin nó go ritheann tú arís é chun é a mhúchadh, rud a bhaineann an eochair den diosca.

Fad is atá sé air, ní chosnaíonn an criptiú an meaisín a thuilleadh i gcoinne duine a thógann é: taistealaíonn an eochair leis. Ná cas air ach ar feadh an ama a theastaíonn sé uait. (Le haghaidh suiteálacha gan duine i láthair ar mheaisíní den sórt sin, féach [suiteálacha gan duine i láthair](06-unattended-installs.md).)

## Eochracha SSH

Is féidir le gach ríomhaire a bhfuil TPM aige, an tslis slándála atá ionsuite i bhformhór na ríomhairí glúine ó 2016 i leith, eochair SSH dá chuid féin a bheith aige, ceangailte leis an tslis sin. Ní chóipeáiltear aon rud rúnda riamh idir do ríomhairí, agus ciallaíonn ríomhaire glúine caillte eochair amháin a bhaint. Rith `omarchy security ssh key` chun eochair phoiblí an ríomhaire seo a fheiceáil. An chéad uair, cruthaíonn sé ceann.

Oibríonn an eochair gan pasfhrása nó pras, agus tá a comhad gan úsáid ar aon mheaisín eile, mar sin ní féidir é a chóipeáil de agus a úsáid in áit eile. Is féidir le clár atá ag rith mar thusa ar an ríomhaire seo é a úsáid fós fad is atá sé ag rith. Is ECDSA, ní Ed25519, iad eochracha TPM, rud a nglacann GitHub agus OpenSSH leis araon.

Ní fhaigheann ríomhaire gan TPM, amhail Mac Apple Silicon, aon eochair ó Omarchy. Tabhair leat do cheann féin, le pasfhrása.

Chun an eochair a úsáid idir do ríomhairí, sínigh isteach le `gh auth login` chun Foilsigh agus Cúlghair a thaispeáint sa roghchlár SSH.

1. Roghnaigh _Socrú > Slándáil > SSH > Foilsigh Eochair chuig GitHub_ ar gach ríomhaire, nó rith `omarchy security ssh publish`. Cruthaíonn sé an eochair mura bhfuil ceann ann fós, cóipeálann sé í, agus osclaíonn sé leathanach GitHub chun í a chur leis. Cuir ainm an ríomhaire mar theideal uirthi, ionas gur féidir leat iad a aithint óna chéile. Sin é a ligeann duit freisin `git push` a dhéanamh thar SSH.
2. Ar ríomhaire ar mian leat logáil isteach air, roghnaigh _Socrú > Slándáil > SSH > Ceadaigh Logálacha Isteach_ agus roghnaigh d’eochracha a fháil ó GitHub.
3. Nuair a chuireann tú ríomhaire leis nó nuair a scorann tú ríomhaire, roghnaigh _Socrú > Slándáil > SSH > Sioncronaigh Eochracha ó GitHub_ (nó rith `omarchy security ssh sync`) ar na cinn a logálann tú isteach orthu. Cuireann sé leis na heochracha a foilsíodh ó shin agus baineann sé na cinn a scrios tú ó GitHub. Fágtar eochracha a chuir tú leis de láimh mar atá siad. Tá gach cuntas greamaithe dá ID cuntais GitHub, mar sin má thógann duine eile d’ainm úsáideora tharstu riamh, diúltaíonn sioncronú seachas ligean dá eochracha isteach. Tar éis duit do chuntas féin a athainmniú, sioncronaigh an t-ainm nua.

Chun ríomhaire a scor, nó ceann a chaill tú a ghearradh amach, roghnaigh _Socrú > Slándáil > SSH > Cúlghair Eochair ar GitHub_ (nó rith `omarchy security ssh revoke`). Osclaíonn sé leathanach GitHub de do eochracha agus taispeánann sé méarloirg an ríomhaire seo, ionas gur féidir leat an ceann ceart a scriosadh, ansin sioncronaigh mar atá i gcéim 3. Má scriosann tú an eochair dheireanach ar do chuntas GitHub, diúltaíonn sioncronú seachas tú a ghlasáil amach, mar sin bain a líne `github:` as `~/.ssh/authorized_keys` de láimh.

Má tá srianta SSH áitiúla ag gach eochair ar chuntas sioncronaithe cheana féin, taifeadann sioncronú a ID cuntais GitHub i dtrácht `# omarchy-ssh-sync` in `~/.ssh/authorized_keys`. Bain an trácht sin chun stopadh ag sioncronú agus do eochracha srianta á gcoinneáil agat.

Baineann GitHub eochracha nár úsáideadh leis ar feadh bliana. Titfidh ríomhaire nach logálann isteach riamh ach ar do ríomhairí eile amach ar an mbealach sin, agus bainfidh an chéad sioncronú eile a rochtain.

## Gníomhaire SSH

Ar ríomhaire a bhfuil TPM aige, ritheann Omarchy gníomhaire SSH díreach as an mbosca: an gníomhaire TPM, a choinníonn eochair an ríomhaire seo. Téann eochracha eile a chuireann tú leis le `ssh-add` ar aghaidh chuig gníomhaire OpenSSH féin taobh thiar de, mar sin freastalaíonn gníomhaire amháin ar an dá cheann, agus clóscríobhann tú pasfhrása eochrach uair amháin in aghaidh an logáil isteach.

Má shocraigh tú an gníomhaire gcr níos sine roimhe seo, d’fhág Omarchy mar atá é. Roghnaigh _Socrú > Slándáil > SSH > Athraigh go TPM_ chun bogadh anonn, ansin logáil amach agus ar ais isteach. Cruthaíonn sé eochair an ríomhaire seo, agus má sheolann `~/.ssh/config` ssh go gcr, díríonn sé an líne sin chuig an ngníomhaire TPM agus coinníonn sé an sean-chomhad mar `~/.ssh/config.bak`. Rith `ssh-add path/to/private-key` tar éis gach logáil isteach chun eochair a dhíghlasáil a mbíodh gcr á díghlasáil ó d’fháinne eochracha.

Má úsáideann tú 1Password le haghaidh SSH, seolann a líne `IdentityAgent` in `~/.ssh/config` ssh thar eochair an ríomhaire seo, agus deir `omarchy security ssh key` amhlaidh. Bain an líne sin chun an eochair TPM a úsáid, nó coinnigh an dá cheann: taispeánann `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` conas ligean don ghníomhaire TPM eochracha 1Password a bhaint amach freisin.

## An balla dóiteáin

Tá an balla dóiteáin ar siúl de réir réamhshocraithe agus cuireann sé bac ar an trácht isteach go léir, le roinnt eisceachtaí:

| Ceadaithe isteach | Cén fáth |
| --- | --- |
| Port 53317 | Comhroinnt comhad [LocalSend](https://localsend.org/) |
| Ilchraoladh DNS (port 5353) | Ligeann sé do phrintéirí agus gléasanna eile ar do líonra a chéile a aimsiú. Fógraíonn sé ainm do ríomhaire ansin freisin. |
| Ping, DHCP, agus fionnachtain UPnP | Lamháltais chaighdeánacha UFW, lena n-áirítear seoladh a fháil ó do ródaire |
| Ceisteanna DNS ó choimeádáin Docker | Glactar leo ach amháin ag seoladh droichid Docker (172.17.0.1), réiteoir an ríomhaire féin, ó na raonta seoltaí príobháideacha a thugann Docker dá choimeádáin |

Tá dhá rud eile faoi ghlas a shílfeá a bheadh ar oscailt:

- **Tá SSH múchta** go dtí go gcasann tú air é via _Socrú > Slándáil > SSH > Ceadaigh Logálacha Isteach_, a údaraíonn d’eochair SSH, a mhúchann logálacha isteach le pasfhocal, agus ansin amháin a osclaíonn port 22 (teorantach ó thaobh ráta i gcoinne brúidiúlacht). Múchann _Stop Logálacha Isteach_ sa roghchlár céanna arís é.
- **Ní féidir le Docker poirt a oscailt don domhan de thaisme.** Úsáideann Omarchy an socrú [ufw-docker](https://github.com/chaifeng/ufw-docker) chun do choimeádáin a choinneáil ó bheith nochta.

## Cá as a dtagann do bhogearraí

De réir réamhshocraithe, ní bhraitheann Omarchy ach ar phacáistí ó stórtha core/extra/multilib Arch féin (stórtha Arch Linux ARM ar mheaisíní ARM) agus a Stór Pacáistí Omarchy féin. Úsáideann na suiteálaithe brabhsálaí agus eagarthóra atá ionsuite na stórtha seo freisin. Is féidir leat bogearraí a shuiteáil ón AUR fós ag úsáid _Suiteáil > AUR_.

Tá bonneagar dáileacháin Omarchy (na ISO-anna, pacáistí Omarchy, scáthán Arch) ar óstáil ar CDN Cloudflare, taobh thiar dá chosaint DDoS, a choinníonn ar fáil é. Tá gach rud sínithe, féach [eochracha sínithe](#signing-keys).

## Meaisín a d’úsáid tú cheana a thabhairt ar aghaidh

Má tá tú ag tabhairt do mheaisín do dhuine eile, ní gá duit é a athshuiteáil. Rith _Bain > Athshocrú Monarchan_ i roghchlár Omarchy, clóscríobh `reset` chun deimhniú, cuir isteach pasfhocal criptithe do thiomántáin má iarrtar ort, agus atosnaigh.

Scriosann sé sin gach cuntas úsáideora agus gach rud in `/home`, caitheann sé amach na pacáistí agus na hathruithe córais go léir a rinne tú ó suiteáladh é, agus glanann sé céannacht an mheaisín: naisc líonra, eochracha ósta, agus gach rud. Is é a thagann ar ais an draoi socraithe ón gcéad tosú, réidh dá úinéir nua a n-ainm féin agus pasfhocal a chur isteach, a dhíghlasálann an tiomántán freisin má tá sé criptithe.

Trí rud ar chóir duit a bheith ar eolas agat ar dtús:

- Oibríonn sé trí athchóiriú a dhéanamh ar an [seat](48-system-snapshots.md) bonnlíne a thógann an suiteálaí, mar sin níl sé ar fáil ach ar mheaisíní a suiteáladh ó ISO Omarchy.
- Ní scriosadh slán é athshocrú monarchan. Ar thiomántán neamhchriptithe scriosann sé do chomhaid, agus ar cheann criptithe athraíonn sé an pasfhocal gan athchriptiú a dhéanamh ar a raibh ann. Má bhí na sonraí íogair, úsáid nós imeachta scriosta slán mhonaróir an tiomántáin sula n-athshuiteálann tú agus sula dtugann tú an meaisín ar aghaidh.
- Má chas tú Secure Boot air, [múch é](#turn-off-secure-boot) roimh an athshocrú. Téann meaisín a bogadh go systemd-boot le haghaidh Secure Boot ar ais chuig a bhunthosaitheoir, mar sin socraíonn a úinéir nua Secure Boot ón tús.

## Eochracha Sínithe

Tá gach ISO agus pacáiste Omarchy sínithe, mar sin is féidir leat a sheiceáil gurb é an rud a d’íoslódáil tú an rud a d’fhoilsigh Omarchy. Is é `40DFB630FF42BCFFB047046CF0134EE680CAC571` an eochair phoiblí le haghaidh sínithe ISO go léir agus pacáistí stóir Omarchy ([fíoraigh ag openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Tá sé sa phacáiste `omarchy/omarchy-keyring` freisin, agus is é sin an chaoi a sroicheann aon athrú eochrach amach anseo do mheaisín.

Is féidir leat an síniú le haghaidh aon eisiúint ISO a aimsiú trí `.sig` a chur lena URL, amhail `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, nó `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Tosaíonn ISO-anna eagrán na Síne le `omarchy-cn` ina ionad sin, amhail `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Cuireann Secure Boot ar do ríomhaire a sheiceáil go bhfuil an lódálaí tosaithe (an clár beag a thosaíonn Omarchy) agus an eithne sínithe sula dtosaíonn sé iad, mar sin ní féidir le haon rud ar a ndearnadh cur isteach lódáil ag am tosaithe. Ní theastaíonn sé uait le haghaidh úsáide laethúla, ach teastaíonn sé ó roinnt cluichí, amhail [Fortnite](23-gaming.md#fortnite).

Oibríonn sé ar fhormhór ríomhairí pearsanta Intel agus AMD, agus ar mheaisíní UEFI ARM64 le TPM 2.0, ARM SMMU, agus an eithne ARM64 sínithe (`linux-omarchy-efi-signed`, amhail ríomhairí glúine Snapdragon a dtacaítear leo). Níl sé ar fáil ar Mhic, an Raspberry Pi, an Steam Deck, nó meaisíní ARM gan TPM 2.0 nó bainistíocht eochracha UEFI Secure Boot.

Is é an bealach is éasca é a shocrú ná _Socrú > Slándáil > Secure Boot_ i roghchlár Omarchy (`Super + Space`), a threoraíonn tú tríd an socrú agus a athosclaíonn tar éis gach atosaithe. Mura bhfuil an mír roghchláir sin ann, níl Secure Boot ar fáil ar an tsuiteáil seo. Is iad na céimeanna thíos an rud céanna déanta de láimh. Ar chláir MSI, seiceáil an réamhshocrú firmware i gcéim 4 de [Cas Secure Boot air](#turn-on-secure-boot) freisin.

Tarlaíonn roinnt céimeanna i do shocruithe UEFI, an scáileán socraithe firmware ar a dtugtaí an BIOS tráth. Atosaíonn `systemctl reboot --firmware-setup` díreach isteach ann.

### Sula dtosaíonn tú

Bíodh a fhios agat cad a thabharfaidh tú suas:

- Ní oibríonn geimhriú fad is atá Secure Boot ar siúl.
- Ní féidir roinnt seatanna níos sine a athchóiriú.

Ansin seiceáil gach ceann díobh seo:

- **Windows le BitLocker?** [Cuir BitLocker ar fionraí](#windows-and-bitlocker) sula n-athraíonn tú aon rud i do shocruithe UEFI.
- **Suas chun dáta?** Rith `omarchy update` agus atosnaigh má iarrann sé ort é.
- **TPM 2.0 agus IOMMU ar siúl?** I do shocruithe UEFI, cas air **TPM 2.0**, an tslis slándála i do ríomhaire (ar a dtugtar Intel PTT nó AMD fTPM go minic), agus **IOMMU**, a chuireann fál timpeall ar a bhfuil gléasanna in ann a bhaint amach sa chuimhne (Intel VT-d nó AMD-Vi).
- **An féidir leat eochracha Secure Boot a ghlanadh?** Caithfidh do shocruithe UEFI ligean duit é. Ní ligeann roinnt ríomhairí glúine, amhail go leor Razer Blades, é, agus ní féidir leo Secure Boot a úsáid fós.
- **Fós ar Limine le diosca MBR?** Sula bhféadfaidh Omarchy athrú go systemd-boot le haghaidh Secure Boot, caithfidh an diosca ina bhfuil do dheighilt chórais EFI GPT a úsáid. Stopann an t-athrú sula ndéanann sé athruithe má aimsíonn sé MBR (`dos`).
- **Cén lódálaí tosaithe?** Rith `omarchy boot backend`. Má deir sé `limine`, caithfidh tú an roghchlár a úsáid seachas na céimeanna thíos, mar bogann sé do ríomhaire go systemd-boot ar dtús, an lódálaí tosaithe a theastaíonn ó Secure Boot. Tógann sé sin dhá atosú agus ní féidir é a chealú. Scriosann an bogadh do sheatanna níos sine, agus d’fhéadfadh Windows titim den roghchlár tosaithe, mar sin déan cinnte gur féidir le roghchlár tosaithe do ríomhaire féin Windows a thosú sula dtosaíonn tú.

### Cas Secure Boot air

1. Seiceáil an bhfuil do ríomhaire réidh.

   ```bash
   sudo omarchy boot secure --check
   ```

   Mura gclóann sé rud ar bith, tá tú réidh. Má thuairiscíonn sé fadhb, réitigh í (féach [Fabhtcheartú](#troubleshooting)) agus rith an seiceáil arís.

2. Má tá Secure Boot Omarchy socraithe agat cheana agus a eochracha coinnithe agat, nó má bhainistíonn tú d’eochracha le `sbctl`, scipeáil go céim 3. Má bhraitheann tú ar eochracha Secure Boot saincheaptha eile, stop anseo agus seiceáil leis an duine a bhainistíonn na heochracha sin. Má athraíonn tú iad is féidir stop a chur le córas oibriúcháin eile ó thosú. Seachas sin, atosnaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup` agus lean na céimeanna do do firmware thíos chun dul isteach i Mód Socraithe. Sábháil do athruithe deireanacha agus tosnaigh Omarchy.

3. Ar ais in Omarchy, cláraigh eochracha Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Ar an Snapdragon X2 HP OmniBook Ultra 14, atosnaigh díreach isteach i socruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Enabled** sula dtosnaíonn tú Omarchy. Ar an gcéad tosú díreach tar éis **Clear All Secure Boot Keys**, is féidir le firmware HP eochracha nua-chláraithe a scriosadh uair amháin (fiú nuair a théann tú isteach in UEFI go díreach); má thaispeánann UEFI **Platform Key: Not Enrolled** fós, éalaigh gan sábháil, athchláraigh uair amháin eile, ansin cumasaigh **Secure Boot** in UEFI. Ar mhúnlaí eile, atosnaigh de ghnáth.

4. Casann formhór na ríomhairí Secure Boot air leo féin tar éis seo. Mura ndéanann do cheannsa é, cas air é i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin.

   Ar chláir MSI, má tá rogha **Secure Boot Preset** ag do shocruithe UEFI, déan cinnte go bhfuil sé socraithe go **Maximum Security**, fiú má chas Secure Boot air go huathoibríoch. Déan é seo sula n-atosaíonn tú BitLocker má chuir tú ar fionraí é. Is féidir leis an réamhshocrú **Hardware/OS Compatibility** comhpháirteanna tosaithe a theipeann orthu seiceálacha sínithe a cheadú.

5. Seiceáil go bhfuil sé ag obair. Ba chóir do gach líne `PASS` a rá:

   ```bash
   sudo omarchy boot secure status
   ```

6. Má chuir tú BitLocker ar fionraí, tosnaigh isteach in Windows agus [cas ar ais air é](#windows-and-bitlocker).

### Eochracha Secure Boot a ghlanadh

Úsáid na céimeanna do do firmware chun dul isteach i Mód Socraithe. Ar bhrandaí eile, roghnaigh an rogha a ghlanann **gach** eochair Secure Boot. Roghnaigh **Restore Factory Keys** ach amháin nuair a iarrann na céimeanna sin é. Seachain **Reset All Keys** agus **Reset BIOS Defaults**. Athraíonn ainmneacha roghchlár idir mhúnlaí, mar sin seiceáil lámhleabhar do ríomhaire mura féidir leat an rogha a aimsiú.

| Branda | Cá bhfaighidh tú é |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: cumasaigh **Custom Mode**, ansin **Delete All Keys**. Fág Custom Mode ar siúl. Ar mhúnlaí a bhfuil roghchlár _Security_ InsydeH2O acu (amhail an XPS 13 DX13260), socraigh **Secure Boot** go **Enabled**, **Select Secure Mode** go **Audit Mode**, ansin faoi _Expert Key Management_ cumasaigh **Custom Mode** agus socraigh **Delete all Keys** go **YES**; glac le haon chód deimhnithe a thaispeántar ar atosú. Féach [Fabhtcheartú](#troubleshooting). Má fhanann an scáileán dubh ag am tosaithe ina dhiaidh sin ar dheasc le cárta grafaicí, plugáil an monatóir isteach sa mháthairchlár ina ionad sin. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ar roinnt múnlaí, ní ghlanann **Reset to Setup Mode** iad go léir. |
| **ASUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, múch **Provision Factory Default Keys**, ansin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Reset to Setup Mode_. Freagair diúltach má thairgeann sé **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nó _Boot Options_ ar OmniBook): **Clear All Secure Boot Keys**, ansin deimhnigh nuair a atosnaíonn tú. |
| **Framework** | _Security > Secure Boot > PK Options_: scrios an **Platform Key (PK)** amháin. Fág **Enforce Secure Boot** mar atá sé fad is atá tú ag scriosadh an PK. Seachain **Erase all Secure Boot Settings**, ar féidir leis staid Secure Boot a cheilt ó Linux ar firmware atá buailte. Má scrios tú na heochracha cheana féin, múch **Enforce Secure Boot**, roghnaigh **Restore Secure Boot to Factory Settings**, ansin sábháil agus tosnaigh Omarchy uair amháin. Fill ar ais ar firmware chun an PK a scriosadh agus fág **Enforce Secure Boot** múchta go dtí go gcláraíonn Omarchy a eochracha. Tar éis clárú agus atosú, cas **Enforce Secure Boot** ar ais air in UEFI má fhanann Secure Boot múchta. |

### Windows agus BitLocker

Is é BitLocker criptiú diosca Windows, agus is féidir leis a eochair athshlánaithe a éileamh nuair a athraíonn an socrú tosaithe. Mar sin má úsáideann tú Windows le BitLocker freisin, cuir ar fionraí é fad is atá tú ag socrú Secure Boot. (Is leor é a chur ar fionraí anseo. Tá suiteáil Omarchy in aice le Windows difriúil: chuige sin, caithfidh BitLocker a bheith [múchta go hiomlán](04-dual-boot-install.md#bitlocker).)

Ar dtús, sábháil d’eochair athshlánaithe 48 ndigit in áit éigin seachas an ríomhaire seo. Ansin, sula n-athraíonn tú aon socruithe UEFI, oscail críochfort mar riarthóir in Windows agus rith:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Nuair atá tú réidh BitLocker a chasadh ar ais air, tosnaigh Windows ó roghchlár tosaithe do ríomhaire féin agus rith é seo i gcríochfort riarthóra.

```powershell
manage-bde -protectors -enable C:
```

### Múch Secure Boot

1. Má úsáideann tú Windows le BitLocker, [cuir ar fionraí é](#windows-and-bitlocker) ar dtús.
2. Atosnaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Disabled**.
3. Ar ais in Omarchy, rith:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Má chuir tú BitLocker ar fionraí, tosnaigh isteach in Windows agus [cas ar ais air é](#windows-and-bitlocker).

### Fabhtcheartú

| Fadhb | Réiteach |
|---|---|
| Luann an seiceáil modúil DKMS | Is tiománaithe iad modúil DKMS a thóg do ríomhaire féin, agus ní féidir le Secure Boot iad sin a lódáil. Bain an pacáiste `-dkms` a ainmníonn sé agus a fhillteán fágtha in `/var/lib/dkms`, nó cuir leagan sínithe Omarchy ina ionad, amhail `linux-omarchy-nvidia-open` le haghaidh `nvidia-open-dkms`. Le haghaidh rialtóirí Xbox, rith `omarchy install gaming xbox-controllers`. Teastaíonn ó thiománaithe sínithe gurb é `linux-omarchy` d’aon eithne amháin, agus nach gcoinnítear siar ó nuashonruithe é. |
| Tá TPM 2.0 ar iarraidh | Cas air **TPM 2.0** (Intel PTT nó AMD fTPM) i do shocruithe UEFI. Má tá socrú bainc PCR ann, roghnaigh **SHA-256**. |
| Níl IOMMU ar fáil | Cas air **Intel VT-d** nó **AMD-Vi** i do shocruithe UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rith `sudo omarchy boot rebuild` agus atosnaigh. |
| Earráid eochrach `immutable` le linn cláraithe | D’fhéadfadh eochair firmware atá ann cheana a bheith ag cur bac ar chlárú. Má tá tú ag socrú le heochracha nua, lean na [treoracha do do firmware](#clearing-secure-boot-keys) chun dul isteach i Mód Socraithe. |
| Coinníonn an socrú ag iarraidh ort na heochracha a ghlanadh, nó ní thairgeann an UEFI ach **Audit Mode** | Ar firmware Dell atá buailte, glan gach eochair Secure Boot agus roghnaigh **Audit Mode** in UEFI. Ar firmware XPS 13 DX13260 InsydeH2O (an cluaisín _Security_), socraigh **Secure Boot** go **Enabled**, **Select Secure Mode** go **Audit Mode**, ansin faoi _Expert Key Management_ socraigh **Custom Mode** go **Enabled** agus **Delete all Keys** go **YES**, agus glac leis an gcód deimhnithe a thaispeántar ar atosú. Fanann forfheidhmiú Secure Boot múchta fad is atá an firmware in Audit Mode. Tosnaigh Omarchy agus oscail _Socrú > Slándáil > Secure Boot_. Roghnaigh **Re-enroll Secure Boot keys** má thairgtear é, ansin deimhnigh **Enable Secure Boot now?** agus lean treoracha atosaithe an draoi. |
| `SecureBoot=0` tar éis atosaithe | Cas air **Secure Boot** i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin. |
| Earráid `extra signature` | D’athsínigh uirlis eile, amhail `sbctl sign`, comhaid tosaithe Omarchy. Rith `sudo omarchy boot secure status` agus úsáid `sudo sbctl remove-file <path>` le haghaidh gach cosáin atá liostaithe ar an líne `sbctl tracking`. Má ainmníonn an earráid an eithne, athshuiteáil í le `sudo pacman -S linux-omarchy`. Má ainmníonn sí an lódálaí, rith `sudo pacman -S systemd-boot-omarchy-signed`. Ansin rith `sudo omarchy boot rebuild`. Ná húsáid `sbctl sign` ar chomhaid Omarchy. |
| Diúltaíonn athshocrú monarchan nó athchóiriú seata rith | [Múch Secure Boot](#turn-off-secure-boot) ar dtús. |
