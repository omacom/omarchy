# Slándáil

Glacann Omarchy leis an tslándáil go fíordháiríre. Tá sé i gceist gur córas oibriúcháin é seo is féidir leat a úsáid chun _Obair Fhíor_ a dhéanamh sa _Domhan Fíor_, áit nach féidir le ríomhaire glúine a chailliúint géarchéim slándála a chruthú. Díreach as an mbosca, gan aon rud le socrú agat:

- **Criptíonn an ISO reatha de chuid Omarchy do chóras agus do chomhaid.** Úsáideann sé LUKS, an criptiú diosca caighdeánach ar Linux. Cosnaíonn pasfhocal do dhiosca do chomhaid má chailltear nó má ghoidtear do ríomhaire. D'fhéadfadh suiteálacha níos sine a bheith socraithe gan criptiú.
- **Tá an balla dóiteáin ar siúl.** Tá an trácht isteach go léir blocáilte ach amháin an méid beag a theastaíonn ó líonra baile. Féach [an balla dóiteáin](#the-firewall).
- **Tagann réitigh slándála go tapa.** Is dáileadh rollach é Arch, an dáileadh ar a bhfuil Omarchy bunaithe, mar sin bíonn réiteach ar aon leochaileacht ar fáil chomh luath is a phacáistítear é. Rith `omarchy update` agus beidh sé agat.
- **Tagann do bhogearraí ó liosta gearr foinsí.** Féach [cá as a dtagann do bhogearraí](#where-your-software-comes-from).

Is é an chuid eile den chaibidil seo na rudaí is féidir leat a athrú: do phasfhocail, cathain a iarrann an meaisín iad, conas meaisín a thabhairt ar aghaidh, agus Secure Boot. Maidir le logáil isteach le méarlorg agus FIDO2, féach [fíordheimhniú crua-earraí](38-hardware-authentication.md).

## Ag athrú do phasfhocal

Tá dhá phasfhocal ag suiteáil chriptithe: osclaíonn ceann an tiomántán ag am tosaithe, agus tá an ceann eile ann le haghaidh logáil isteach agus `sudo`. Déanann an socrú mar an gcéanna iad, agus athraíonn _Nuashonrú > Pasfhocal_ sa roghchlár Omarchy (`Super + Space`) an dá cheann le chéile, mar sin fanann siad mar an gcéanna. Iarrann sé pasfhocal reatha an tiomántáin, ansin an ceann nua, athraíonn sé ceann an tiomántáin, agus ansin socraíonn sé do phasfhocal logála isteach chun teacht leis.

- Ar mheaisín gan criptiú tiomántáin, ní athraíonn sé ach do phasfhocal logála isteach.
- Má chuirtear isteach ar athrú, rith _Nuashonrú > Pasfhocal_ arís. Iarrann sé an pasfhocal a dhíghlasálann an tiomántán anois, críochnaíonn sé an t-athrú, agus socraíonn sé do phasfhocal logála isteach dó.
- Chun pasfhocal tiomántáin chriptithe eile a athrú, rith `omarchy drive password` i gcríochfort.

## Sudo gan pasfhocal

Uaireanta ba mhaith leat go stopfadh `sudo` ag iarraidh, go minic nuair a bhíonn gníomhaire AI ag déanamh tréimhse fhada oibre córais duit. Cuireann _Socrú > Slándáil > Sudo Gan Pasfhocal_ sin ar siúl, agus fanann sé ar siúl, trasna atosaíochtaí chomh maith, go dtí go múchann tú é. Suíonn deilbhín rabhaidh, dearg i bhformhór na dtéamaí, in aice leis na táscairí eile sa bharra uachtarach an t-am ar fad. Cliceáil é, nó rith an t-ordú arís, chun sudo gan pasfhocal a mhúchadh. Ó chríochfort, is é `omarchy security passwordless sudo` é.

Má thuairiscíonn an t-ordú earráid údaraithe nó glanta, réitigh í sula ndéanann tú iarracht arís: ní chiallaíonn earráid go bhfuil sudo gan pasfhocal múchta.

Bíodh súile soiléire agat faoi seo: fad atá sé ar siúl, is féidir le haon rud a ritheann mar d'úsáideoir aon rud a dhéanamh mar root gan a bheith fiafraíthe de. Sin é an pointe ar fad, agus sin é an riosca ar fad freisin.

## Glas diosca

Ar ríomhaire a bhfuil sliseog slándála TPM 2.0 aige, ceanglaíonn _Socrú > Slándáil > Glas Diosca_ do dhiosca criptithe leis an ríomhaire seo. Clóscríobhann tú an pasfhocal diosca céanna fós ag an am tosaithe, ach ní oibríonn sé ach in éineacht leis an tslis, mar sin ní féidir le duine a bhaineann an diosca amach, nó a chóipeálann é, é a oscailt leis an bpasfhocal amháin. Cuireann suiteáil nua é seo ar siúl de ghnáth leis féin nuair a thacaíonn an ríomhaire leis, ach fágann sé múchta é ar dhiosca criptithe a d'ullmhaigh tú féin.

Má chuireann tú ar siúl é, gheobhaidh tú eochair aisghabhála, mura bhfuil ceann ag an diosca cheana. Sábháil i do bhainisteoir pasfhocal í: osclaíonn sí an diosca má athshocraítear nó má chuirtear ceann eile in ionad na slise riamh. Roghnaigh Glas Diosca arís chun é a mhúchadh, rud ba cheart duit a dhéanamh sula mbogann tú an diosca go ríomhaire eile nó sula gcuireann tú ceann eile in ionad an mhátharchláir. I gcríochfort, déanann `omarchy security tpm` an rud céanna.

## Logáil isteach gan pasfhocal

Caithfidh roinnt meaisíní tosú gan éinne ann chun pasfhocal an diosca a chlóscríobh: meaisín iargúlta, freastalaí baile, nó ceann a thug tú do ghníomhaire. Cuireann _Socrú > Slándáil > Logáil Isteach Gan Pasfhocal_ eochair a dhíghlasálann an diosca isteach san íomhá tosaithe, mar sin tosaíonn an meaisín díreach chuig do dheasc. Stopann dúiseacht ó chodladh ag iarraidh do phasfhocail ort freisin. Fanann sé ar siúl, le deilbhín rabhaidh sa bharra uachtarach, go dtí go gcloiseann tú an deilbhín sin nó go ritheann tú arís é chun é a mhúchadh, rud a bhainfidh an eochair ón diosca.

Fad atá sé ar siúl, ní chosnaíonn an criptiú an meaisín a thuilleadh i gcoinne duine a thógann é: taistealaíonn an eochair leis. Ná cuir ar siúl é ach chomh fada is a theastaíonn sé uait. (Maidir le suiteálacha gan lámh ar mheaisíní den sórt sin, féach [suiteálacha gan duine i láthair](06-unattended-installs.md).)

## Eochracha SSH

Is féidir lena eochair SSH féin a bheith ag gach ríomhaire a bhfuil TPM aige, an tslis slándála atá ionsuite i bhformhór na ríomhairí glúine ó 2016, ceangailte leis an tslis sin. Ní chóipeáiltear aon rud rúnda riamh idir do ríomhairí, agus ciallaíonn ríomhaire glúine a chailliúint eochair amháin a bhaint. Rith `omarchy security ssh key` chun eochair phoiblí an ríomhaire seo a fheiceáil. An chéad uair, cruthaíonn sé ceann.

Oibríonn an eochair gan pasfhrása nó pras, agus tá a comhad gan úsáid ar aon mheaisín eile, mar sin ní féidir í a chóipeáil de agus a úsáid in áit eile. Is féidir le clár a ritheann mar thusa ar an ríomhaire seo í a úsáid fós fad a ritheann sé. Is ECDSA, ní Ed25519, iad eochracha TPM, rud a ghlacann GitHub agus OpenSSH leis an dá cheann.

Ní fhaigheann ríomhaire gan TPM, ar nós Mac Apple Silicon, aon eochair ó Omarchy. Tabhair leat do cheann féin, le pasfhrása.

Chun an eochair a úsáid idir do ríomhairí, logáil isteach le `gh auth login` chun Foilsigh agus Cúlghair a thaispeáint sa roghchlár SSH.

1. Roghnaigh _Socrú > Slándáil > SSH > Foilsigh Eochair ar GitHub_ ar gach ríomhaire, nó rith `omarchy security ssh publish`. Cruthaíonn sé an eochair mura bhfuil ceann ann fós, cóipeálann sé í, agus osclaíonn sé leathanach GitHub chun í a chur leis. Tabhair ainm an ríomhaire mar theideal uirthi, ionas gur féidir leat iad a aithint óna chéile. Sin é a ligeann duit `git push` a dhéanamh thar SSH freisin.
2. Ar ríomhaire ar mian leat logáil isteach air, roghnaigh _Socrú > Slándáil > SSH > Ceadaigh Logálacha Isteach_ agus roghnaigh d'eochracha a ghabháil ó GitHub.
3. Nuair a chuireann tú ríomhaire leis nó nuair a scoireann tú ceann, roghnaigh _Socrú > Slándáil > SSH > Sioncronaigh Eochracha ó GitHub_ (nó rith `omarchy security ssh sync`) ar na cinn a logálann tú isteach orthu. Cuireann sé na heochracha a foilsíodh ó shin leis agus baineann sé na cinn a scrios tú ó GitHub. Fágtar eochracha a chuir tú leis de láimh leo féin. Tá gach cuntas pinithe dá ID cuntais GitHub, mar sin má ghlacann duine eile do ainm úsáideora ar láimh riamh, diúltaíonn an sioncronú seachas ligean dá n-eochracha isteach. Tar éis duit do chuntas féin a athainmniú, sioncronaigh an t-ainm nua.

Chun ríomhaire a scor, nó ceann a chaill tú a ghearradh amach, roghnaigh _Socrú > Slándáil > SSH > Cúlghair Eochair ar GitHub_ (nó rith `omarchy security ssh revoke`). Osclaíonn sé leathanach GitHub de d'eochracha agus taispeánann sé méarlorg an ríomhaire seo, ionas gur féidir leat an ceann ceart a scriosadh, ansin sioncronaigh mar atá i gcéim 3. Má scriosann tú an eochair dheireanach ar do chuntas GitHub, diúltaíonn an sioncronú seachas tú a ghlasáil amach, mar sin bain a líne `github:` ó `~/.ssh/authorized_keys` de láimh.

Má tá srianta SSH áitiúla ag gach eochair ar chuntas sioncronaithe cheana, taifeadann an sioncronú a ID cuntais GitHub i dtrácht `# omarchy-ssh-sync` i `~/.ssh/authorized_keys`. Bain an trácht sin chun stop a chur leis an sioncronú fad a choinníonn tú d'eochracha srianta.

Baineann GitHub eochracha nár úsáideadh leis ar feadh bliana. Titimfidh ríomhaire nach logálann isteach ach ar do ríomhairí eile riamh ar an mbealach sin, agus bainfidh an chéad sioncronú eile a rochtain.

## Gníomhaire SSH

Ar ríomhaire a bhfuil TPM aige, ritheann Omarchy gníomhaire SSH díreach as an mbosca: gníomhaire an TPM, a choinníonn eochair an ríomhaire seo. Téann eochracha eile a chuireann tú leis le `ssh-add` ar aghaidh chuig gníomhaire OpenSSH féin taobh thiar de, mar sin freastalaíonn gníomhaire amháin ar an dá cheann, agus clóscríobhann tú pasfhrása eochrach uair amháin in aghaidh an logála isteach.

Má shocraigh tú an gníomhaire gcr níos sine roimhe seo, d'fhág Omarchy leis féin é. Roghnaigh _Socrú > Slándáil > SSH > Athraigh go TPM_ chun bogadh anonn, ansin logáil amach agus ar ais isteach. Cruthaíonn sé eochair an ríomhaire seo, agus má sheolann `~/.ssh/config` ssh chuig gcr, díríonn sé an líne sin ar ghníomhaire an TPM agus coinníonn sé an sean-chomhad mar `~/.ssh/config.bak`. Rith `ssh-add path/to/private-key` tar éis gach logáil isteach chun eochair a dhíghlasáil a dhíghlasáil gcr ó d'fháinne eochracha roimhe seo.

Má úsáideann tú 1Password le haghaidh SSH, seolann a líne `IdentityAgent` i `~/.ssh/config` ssh thar eochair an ríomhaire seo, agus deir `omarchy security ssh key` amhlaidh. Bain an líne sin chun eochair an TPM a úsáid, nó coinnigh an dá cheann: taispeánann `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` conas ligean do ghníomhaire an TPM eochracha 1Password a bhaint amach freisin.

## An balla dóiteáin

Tá an balla dóiteáin ar siúl de réir réamhshocraithe agus blocálann sé an trácht isteach go léir, le roinnt eisceachtaí:

| Ceadaithe isteach | Cén fáth |
| --- | --- |
| Port 53317 | Comhroinnt comhad [LocalSend](https://localsend.org/) |
| DNS Ilchraolta (port 5353) | Ligeann sé do phrintéirí agus do ghléasanna eile ar do líonra a chéile a aimsiú. Fógraíonn sé ainm do ríomhaire ansin freisin. |
| Ping, DHCP, agus fionnachtain UPnP | Liúntais chaighdeánacha UFW, lena n-áirítear seoladh a fháil ó do ródaire |
| Ceisteanna DNS ó choimeádáin Docker | Glactar leo ach ag seoladh droichid Docker (172.17.0.1), réiteoir an ríomhaire féin, ó na raonta seoltaí príobháideacha a thugann Docker dá choimeádáin |

Tá dhá rud eile faoi ghlas a mbeifeá ag súil go mbeidís oscailte b'fhéidir:

- **Tá SSH múchta** go dtí go gcuireann tú ar siúl é trí _Socrú > Slándáil > SSH > Ceadaigh Logálacha Isteach_, a údaróidh d'eochair SSH, a mhúchann logálacha isteach le pasfhocal, agus nach osclaíonn port 22 ach ansin (ráta-theorannaithe i gcoinne brúidiúlachta). Múchann _Stop Logálacha Isteach_ sa roghchlár céanna arís é.
- **Ní féidir le Docker calafoirt a oscailt don domhan de thaisme.** Úsáideann Omarchy an socrú [ufw-docker](https://github.com/chaifeng/ufw-docker) chun do choimeádáin a choinneáil ó bheith nochta.

## Cá as a dtagann do bhogearraí

De réir réamhshocraithe, ní bhraitheann Omarchy ach ar phacáistí ó stórtha core/extra/multilib Arch féin (Arch Linux ARM ar mheaisíní ARM) agus ar a Stór Pacáistí Omarchy féin. Is féidir leat bogearraí a shuiteáil ón AUR, ach ní dhéanann an tsuiteáil bhunúsach é. Ní tharraingíonn ach cúpla suiteáil roghnach, ar nós na mbrabhsálaithe tríú páirtí, ón AUR.

Tá bonneagar dáileacháin Omarchy (na ISOanna, pacáistí Omarchy, scáthán Arch) á óstáil ar CDN Cloudflare, taobh thiar dá chosaint DDoS, a choinníonn ar fáil é. Tá gach rud sínithe, féach [eochracha síniúcháin](#signing-keys).

## Meaisín atá úsáidte agat cheana a thabhairt ar aghaidh

Má tá tú ag tabhairt do mheaisín do dhuine eile, ní gá duit é a athshuiteáil. Rith _Bain > Athshocrú Monarchan_ sa roghchlár Omarchy, clóscríobh `reset` chun deimhniú, cuir isteach pasfhocal criptithe do thiomántáin má iarrtar ort, agus atosaigh.

Scriosann sin gach cuntas úsáideora agus gach rud i `/home`, caitheann sé amach na pacáistí agus na hathruithe córais go léir a rinne tú ón tsuiteáil, agus glanann sé céannacht an mheaisín: naisc líonra, eochracha óstach, agus gach rud. Is é a thagann ar ais suas an draoi socraithe ón gcéad tosú, réidh dá úinéir nua a n-ainm féin agus pasfhocal a chur isteach, a dhíghlasálann an tiomántán freisin má tá sé criptithe.

Trí rud ar chóir duit a bheith ar an eolas fúthu ar dtús:

- Oibríonn sé trí [seat](48-system-snapshots.md) bunlíne a thógann an suiteálaí a athchóiriú, mar sin níl sé ar fáil ach ar mheaisíní a suiteáladh ón ISO Omarchy.
- Ní scriosadh slán é athshocrú monarchan. Ar thiomántán neamhchriptithe scriosann sé do chomhaid, agus ar cheann criptithe athraíonn sé an pasfhocal gan an méid a bhí ann a athchriptiú. Má bhí na sonraí íogair, úsáid nós imeachta scriosta slán mhonaróir an tiomántáin sula ndéanann tú athshuiteáil agus sula dtugann tú an meaisín ar aghaidh.
- Má chuir tú Secure Boot ar siúl, [múch é](#turn-off-secure-boot) roimh an athshocrú. Téann meaisín a bogadh go systemd-boot le haghaidh Secure Boot ar ais chuig a bhunlódaire tosaithe, mar sin socraíonn a úinéir nua Secure Boot ón tús.

## Eochracha Síniúcháin

Tá gach ISO agus pacáiste Omarchy sínithe, mar sin is féidir leat a sheiceáil gurb é an méid a d'íoslódáil tú an méid a d'fhoilsigh Omarchy. Is é `40DFB630FF42BCFFB047046CF0134EE680CAC571` an eochair phoiblí do shínithe ISO go léir agus do phacáistí stóir Omarchy ([fíoraigh ag openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Tá sí sa phacáiste `omarchy/omarchy-keyring` chomh maith, agus sin é an chaoi a sroicheann aon athrú eochrach amach anseo do mheaisín.

Is féidir leat an síniú d'aon eisiúint ISO a aimsiú trí `.sig` a chur lena URL, ar nós `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, nó `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Tosaíonn ISOanna eagrán na Síne le `omarchy-cn` ina ionad sin, ar nós `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Cinntíonn Secure Boot go seiceálann do ríomhaire go bhfuil an lódálaí tosaithe (an clár beag a thosaíonn Omarchy) agus an eithne sínithe sula dtosaíonn sé iad, mar sin ní féidir le haon rud a ndearnadh cur isteach air lódáil ag am tosaithe. Ní theastaíonn sé uait le haghaidh úsáid laethúil, ach teastaíonn sé ó roinnt cluichí, ar nós [Fortnite](23-gaming.md#fortnite).

Oibríonn sé ar fhormhór PCanna Intel agus AMD, agus ar mheaisíní UEFI ARM64 a bhfuil TPM 2.0, ARM SMMU, agus an eithne ARM64 sínithe (`linux-omarchy-efi-signed`, ar nós ríomhairí glúine Snapdragon a dtacaítear leo) acu. Níl sé ar fáil ar Mhacanna, ar an Raspberry Pi, ar an Steam Deck, ná ar mheaisíní ARM gan TPM 2.0 nó gan bainistíocht eochracha UEFI Secure Boot.

Is é an bealach is éasca é a shocrú ná _Socrú > Slándáil > Secure Boot_ sa roghchlár Omarchy (`Super + Space`), a threoraíonn tríd an socrú thú agus a athosclaíonn tar éis gach atosaigh. Mura bhfuil an mhír roghchláir sin ann, níl Secure Boot ar fáil ar an tsuiteáil seo. Is iad na céimeanna thíos an rud céanna déanta de láimh. Ar chláir MSI, seiceáil an réamhshocrú firmware i gcéim 4 de [Cuir Secure Boot ar siúl](#turn-on-secure-boot) freisin.

Tarlaíonn roinnt céimeanna i do shocruithe UEFI, an scáileán socraithe firmware a thugtaí an BIOS air tráth. Atosaíonn `systemctl reboot --firmware-setup` díreach isteach ann.

### Sula dtosaíonn tú

Bí ar an eolas faoi na rudaí a thabharfaidh tú suas:

- Ní oibríonn an geimhriú fad atá Secure Boot ar siúl.
- Ní féidir roinnt seatanna níos sine a athchóiriú.

Ansin seiceáil gach ceann díobh seo:

- **Windows le BitLocker?** [Cuir BitLocker ar fionraí](#windows-and-bitlocker) sula n-athraíonn tú aon rud i do shocruithe UEFI.
- **Suas chun dáta?** Rith `omarchy update` agus atosaigh má iarrann sé ort.
- **TPM 2.0 agus IOMMU ar siúl?** I do shocruithe UEFI, cuir **TPM 2.0** ar siúl, an tslis slándála i do ríomhaire (ar a dtugtar Intel PTT nó AMD fTPM go minic), agus **IOMMU**, a chuireann fál timpeall ar na rudaí is féidir le gléasanna a bhaint amach sa chuimhne (Intel VT-d nó AMD-Vi).
- **An féidir leat eochracha Secure Boot a ghlanadh?** Caithfidh do shocruithe UEFI ligean duit. Ní ligeann roinnt ríomhairí glúine, ar nós go leor Razer Blades, duit, agus ní féidir leo Secure Boot a úsáid fós.
- **Fós ar Limine le diosca MBR?** Sular féidir le Omarchy athrú go systemd-boot le haghaidh Secure Boot, caithfidh an diosca a choinníonn do dheighilt chórais EFI GPT a úsáid. Stopann an t-athrú sula ndéanann sé athruithe má aimsíonn sé MBR (`dos`).
- **Cén lódálaí tosaithe?** Rith `omarchy boot backend`. Má deir sé `limine`, caithfidh tú an roghchlár a úsáid seachas na céimeanna thíos, mar bogann sé do ríomhaire go systemd-boot ar dtús, an lódálaí tosaithe a theastaíonn ó Secure Boot. Tógann sé sin dhá atosú agus ní féidir é a chealú. Scriosann an bogadh do sheatanna níos sine, agus d'fhéadfadh Windows titim den roghchlár tosaithe, mar sin cinntigh gur féidir le roghchlár tosaithe do ríomhaire féin Windows a thosú sula dtosaíonn tú.

### Cuir Secure Boot ar siúl

1. Seiceáil an bhfuil do ríomhaire réidh.

   ```bash
   sudo omarchy boot secure --check
   ```

   Mura gclónn sé aon rud, tá tú réidh. Má thuairiscíonn sé fadhb, réitigh í (féach [Fabhtcheartú](#troubleshooting)) agus rith an seiceáil arís.

2. Má tá Secure Boot Omarchy socraithe agat cheana agus a eochracha coinnithe agat, nó má bhainistíonn tú d'eochracha le `sbctl`, scipeáil go céim 3. Má bhraitheann tú ar eochracha Secure Boot saincheaptha eile, stop anseo agus seiceáil leis an té a bhainistíonn na heochracha sin. Is féidir le hiad a ghlanadh córas oibriúcháin eile a stopadh ó thosú. Seachas sin, atosaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup`, glan gach eochair Secure Boot mar a thaispeántar sa tábla thíos, ansin sábháil agus scoir.

3. Ar ais in Omarchy, cláraigh eochracha Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Ar an Snapdragon X2 HP OmniBook Ultra 14, atosaigh díreach isteach i socruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Enabled** sula dtosaíonn tú Omarchy. Ar an gcéad tosú díreach tar éis **Clear All Secure Boot Keys**, is féidir le firmware HP eochracha nua-chláraithe a scriosadh uair amháin (fiú nuair a théann tú isteach in UEFI go díreach); má thaispeánann UEFI **Platform Key: Not Enrolled** fós, scoir gan sábháil, cláraigh arís uair amháin eile, ansin cumasaigh **Secure Boot** in UEFI. Ar mhúnlaí eile, atosaigh de ghnáth.

4. Cuireann formhór na ríomhairí Secure Boot ar siúl leo féin ina dhiaidh seo. Mura ndéanann do cheannsa, cuir ar siúl i do shocruithe UEFI é. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin.

   Ar chláir MSI, má tá rogha **Secure Boot Preset** ag do shocruithe UEFI, cinntigh go bhfuil sé socraithe go **Maximum Security**, fiú má chuir Secure Boot ar siúl go huathoibríoch. Déan é seo sula ndéanann tú BitLocker a atosú má chuir tú ar fionraí é. Is féidir leis an réamhshocrú **Hardware/OS Compatibility** comhpháirteanna tosaithe a theipeann orthu seiceálacha sínithe a cheadú.

5. Seiceáil go bhfuil sé ag obair. Ba cheart do gach líne `PASS` a rá:

   ```bash
   sudo omarchy boot secure status
   ```

6. Má chuir tú BitLocker ar fionraí, tosaigh isteach in Windows agus [cuir ar siúl arís é](#windows-and-bitlocker).

### Eochracha Secure Boot a ghlanadh

Roghnaigh an rogha a ghlanann **gach** eochair. Ná roghnaigh **Restore Factory Keys**, **Reset All Keys**, ná **Reset BIOS Defaults**. Athraíonn ainmneacha roghchlár idir mhúnlaí, mar sin seiceáil lámhleabhar do ríomhaire mura féidir leat é a aimsiú.

| Branda | Cá bhfaighidh tú é |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: cumasaigh **Custom Mode**, ansin **Delete All Keys**. Fág Custom Mode ar siúl. Ar mhúnlaí a bhfuil roghchlár _Security_ InsydeH2O acu (ar nós an XPS 13 DX13260), socraigh **Secure Boot** go **Enabled**, **Select Secure Mode** go **Audit Mode**, ansin faoi _Expert Key Management_ cumasaigh **Custom Mode** agus socraigh **Delete all Keys** go **YES**; glac le haon chód deimhnithe a thaispeántar ag an am tosaithe. Féach [Fabhtcheartú](#troubleshooting). Má fhanann an scáileán dubh ag an am tosaithe ina dhiaidh sin ar dheasc a bhfuil cárta grafach aici, plugáil an monatóir isteach sa mhátharchlár ina ionad sin. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ar roinnt múnlaí, ní ghlanann **Reset to Setup Mode** iad go léir. |
| **ASUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, múch **Provision Factory Default Keys**, ansin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Reset to Setup Mode_. Freagair níl má thairgeann sé **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nó _Boot Options_ ar OmniBook): **Clear All Secure Boot Keys**, ansin deimhnigh nuair a atosaíonn tú. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Fág **Enforce Secure Boot** ar siúl. |

### Windows agus BitLocker

Is é BitLocker criptiú diosca Windows, agus is féidir leis a eochair aisghabhála a éileamh nuair a athraíonn an socrú tosaithe. Mar sin má úsáideann tú Windows le BitLocker freisin, cuir ar fionraí é fad a shocraíonn tú Secure Boot. (Is leor é a chur ar fionraí anseo. Tá suiteáil Omarchy in aice le Windows difriúil: chuige sin, caithfidh BitLocker a bheith [múchta go hiomlán](04-dual-boot-install.md#bitlocker).)

Ar dtús, sábháil d'eochair aisghabhála 48 ndigit áit éigin seachas an ríomhaire seo. Ansin, sula n-athraíonn tú aon socruithe UEFI, oscail críochfort mar riarthóir in Windows agus rith:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Nuair atá tú réidh BitLocker a chur ar siúl arís, tosaigh Windows ó roghchlár tosaithe do ríomhaire féin agus rith é seo i gcríochfort riarthóra.

```powershell
manage-bde -protectors -enable C:
```

### Múch Secure Boot

1. Má úsáideann tú Windows le BitLocker, [cuir ar fionraí é](#windows-and-bitlocker) ar dtús.
2. Atosaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Disabled**.
3. Ar ais in Omarchy, rith:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Má chuir tú BitLocker ar fionraí, tosaigh isteach in Windows agus [cuir ar siúl arís é](#windows-and-bitlocker).

### Fabhtcheartú

| Fadhb | Réiteach |
|---|---|
| Luann an seiceáil modúil DKMS | Is tiománaithe iad modúil DKMS a thóg do ríomhaire féin, agus ní féidir le Secure Boot iad sin a lódáil. Bain an pacáiste `-dkms` a ainmníonn sé agus a fhillteán fágtha in `/var/lib/dkms`, nó cuir leagan sínithe Omarchy ina ionad, ar nós `linux-omarchy-nvidia-open` le haghaidh `nvidia-open-dkms`. Le haghaidh rialtóirí Xbox, rith `omarchy install gaming xbox-controllers`. Caithfidh `linux-omarchy` a bheith mar an t-aon eithne agat le haghaidh tiománaithe sínithe, agus gan é a choinneáil siar ó nuashonruithe. |
| Tá TPM 2.0 ar iarraidh | Cuir **TPM 2.0** (Intel PTT nó AMD fTPM) ar siúl i do shocruithe UEFI. Má tá socrú bainc PCR ann, roghnaigh **SHA-256**. |
| Níl IOMMU ar fáil | Cuir **Intel VT-d** nó **AMD-Vi** ar siúl i do shocruithe UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rith `sudo omarchy boot rebuild` agus atosaigh. |
| Earráid eochrach `immutable` le linn cláraithe | D'fhéadfadh do firmware eochair amháin a bheith glanta aige. Má tá tú ag socrú le heochracha nua, úsáid an rogha a ghlanann **gach** eochair Secure Boot. |
| Coinníonn an socrú ag iarraidh ort na heochracha a ghlanadh, nó ní thairgeann an UEFI ach **Audit Mode** | Ar firmware Dell atá buailte, glan gach eochair Secure Boot agus roghnaigh **Audit Mode** in UEFI. Ar firmware InsydeH2O XPS 13 DX13260 (an cluaisín _Security_), socraigh **Secure Boot** go **Enabled**, **Select Secure Mode** go **Audit Mode**, ansin faoi _Expert Key Management_ socraigh **Custom Mode** go **Enabled** agus **Delete all Keys** go **YES**, agus glac leis an gcód deimhnithe a thaispeántar ag an am tosaithe. Fanann forfheidhmiú Secure Boot múchta fad atá an firmware in Audit Mode. Tosaigh Omarchy agus oscail _Socrú > Slándáil > Secure Boot_. Roghnaigh **Re-enroll Secure Boot keys** má thairgtear é, ansin deimhnigh **Enable Secure Boot now?** agus lean treoracha atosaigh an draoi. |
| `SecureBoot=0` tar éis atosaithe | Cuir **Secure Boot** ar siúl i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin. |
| Earráid `extra signature` | D'athsínigh uirlis eile, ar nós `sbctl sign`, comhaid tosaithe Omarchy. Rith `sudo omarchy boot secure status` agus úsáid `sudo sbctl remove-file <path>` le haghaidh gach conair a liostaítear ar an líne `sbctl tracking`. Má ainmníonn an earráid an eithne, athshuiteáil í le `sudo pacman -S linux-omarchy`. Má ainmníonn sí an lódálaí, rith `sudo pacman -S systemd-boot-omarchy-signed`. Ansin rith `sudo omarchy boot rebuild`. Ná húsáid `sbctl sign` ar chomhaid Omarchy. |
| Diúltaíonn athshocrú monarchan nó athchóiriú seata rith | [Múch Secure Boot](#turn-off-secure-boot) ar dtús. |
