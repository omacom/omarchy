# Slándáil

Tá slándáil thar a bheith tábhachtach do Omarchy. Tá sé seo ceaptha a bheith ina chóras oibriúcháin is féidir leat a úsáid chun _Fíorobair_ a dhéanamh sa _Domhan Fíor_, áit nach féidir le ríomhaire glúine a chailliúint éigeandáil slándála a chruthú. Díreach as an mbosca, gan aon rud le socrú agat:

- **Cripteaíonn ISO reatha Omarchy do chóras agus do chomhaid.** Úsáideann sé LUKS, an gnáthchriptiú diosca Linux. Cosnaíonn pasfhocal do dhiosca do chomhaid má chailltear nó má ghoidtear do ríomhaire. D’fhéadfadh suiteálacha níos sine a bheith socraithe gan criptiú.
- **Tá an balla dóiteáin ar siúl.** Tá an trácht isteach go léir blocáilte ach amháin an beagán a theastaíonn ó líonra baile. Féach [an balla dóiteáin](#the-firewall).
- **Tagann deisiúcháin slándála go tapa.** Is dáileadh rollach é Arch, an dáileadh ar a bhfuil Omarchy bunaithe, mar sin bíonn deisiú ar aon leochaileacht ar fáil chomh luath is a dhéantar pacáiste de. Rith `omarchy update` agus beidh sé agat.
- **Tagann do bhogearraí ó liosta gearr foinsí.** Féach [an áit as a dtagann do bhogearraí](#where-your-software-comes-from).

Is é an chuid eile den chaibidil seo na rudaí is féidir leat a athrú: do phasfhocail, cathain a iarrann an meaisín iad, conas meaisín a thabhairt ar aghaidh, agus Secure Boot. Maidir le logáil isteach le méarlorg agus FIDO2, féach [fíordheimhniú crua-earraí](38-hardware-authentication.md).

## Do phasfhocail a athrú

Tá dhá phasfhocal ag suiteáil chriptithe: díghlasálann ceann acu an tiomántán ag am tosaithe, agus tá an ceann eile le haghaidh logáil isteach agus `sudo`. Déanann an socrú mar an gcéanna iad, agus athraíonn _Nuashonrú > Pasfhocal_ i roghchlár Omarchy (`Super + Space`) an dá cheann le chéile, mar sin fanann siad mar an gcéanna. Iarrann sé pasfhocal reatha an tiomántáin, ansin an ceann nua, athraíonn sé ceann an tiomántáin, agus ansin socraíonn sé do phasfhocal logáil isteach ionas go mbeidh sé mar an gcéanna leis.

- Ar mheaisín gan criptiú tiomántáin, ní athraíonn sé ach do phasfhocal logáil isteach.
- Má chuirtear isteach ar athrú, rith _Nuashonrú > Pasfhocal_ arís. Iarrann sé an pasfhocal a dhíghlasálann an tiomántán anois, críochnaíonn sé an t-athrú, agus socraíonn sé do phasfhocal logáil isteach ionas go mbeidh sé mar an gcéanna leis.
- Chun pasfhocal tiomántáin chriptithe eile a athrú, rith `omarchy drive password` i teirminéal.

## Sudo gan phasfhocal

Uaireanta ba mhaith leat go stopfadh `sudo` ag iarradh, go minic nuair a bhíonn gníomhaire AI ag déanamh tréimhse fada oibre córais duit. Iarrann _Socrú > Slándáil > Sudo Gan Pasfhocal_ cé chomh fada a cheadófar rochtain: **15 nóiméad**, **1 Uair**, **1 Lá**, nó **Go Buan**. Bíonn deilbhín rabhaidh dearg le feiceáil in aice leis na táscairí eile sa bharra uachtarach fad atá an rochtain gníomhach. Cliceáil é nó rith an t-ordú arís chun an rochtain a mhúchadh. Is féidir leat do líon féin nóiméad a chur ar aghaidh freisin (ó 1 go 1440) le `omarchy security passwordless sudo 30`, nó `omarchy security passwordless sudo permanent` a úsáid.

Téann rochtain uainithe in éag go huathoibríoch, lena n-áirítear díreach tar éis atosú ó fhionraí a chuaigh thar an spriocdháta. Cuireann atosú an ríomhaire deireadh léi go luath. Maireann rochtain bhuan trí atosuithe agus fanann sí cumasaithe go dtí go ndíchumasaíonn tú í.

Féadfaidh nuashonrú Omarchy deireadh a chur le rochtain uainithe go luath. Agus má thuairiscíonn an t-ordú earráid údaraithe nó glantacháin, réitigh í sula ndéanann tú iarracht arís: ní chiallaíonn earráid go bhfuil rochtain gan phasfhocal as.

Bí soiléir faoi seo: fad atá sé ar siúl, is féidir le haon rud atá ag rith mar do úsáideoir aon rud a dhéanamh mar root gan ceist a chur. Sin é an pointe ar fad, agus sin é an riosca ar fad freisin.

## Logáil isteach gan phasfhocal

Caithfidh roinnt meaisíní tosú gan aon duine ann chun pasfhocal an diosca a chlóscríobh: meaisín cianda, freastalaí baile, nó ceann a thug tú do ghníomhaire. Cuireann _Socrú > Slándáil > Logáil Isteach Gan Pasfhocal_ eochair a dhíghlasálann an diosca isteach san íomhá tosaithe, mar sin tosaíonn an meaisín díreach chuig do dheasc, don **Chéad tosú eile**, na **Chéad 3 thosú eile**, nó **I gcónaí**. Stopann dúiseacht ó chodladh ag iarradh do phasfhocail freisin. Rith arís é chun é a mhúchadh, rud a bhaineann an eochair den diosca.

Fad atá sé ar siúl, ní chosnaíonn an criptiú an meaisín a thuilleadh i gcoinne duine a thógann é: taistealaíonn an eochair leis. Ná cuir ar siúl é ach amháin fad a theastaíonn sé uait. (Maidir le suiteálacha gan lámha ar mheaisíní den sórt sin, féach [suiteálacha gan duine i láthair](06-unattended-installs.md).)

## Eochracha SSH

Is féidir le gach ríomhaire a bhfuil TPM aige, an tslis slándála atá ionsuite i bhformhór na ríomhairí glúine ó 2016, eochair SSH dá chuid féin a bheith aige, ceangailte leis an tslis sin. Ní chóipeáiltear aon rud rúnda riamh idir do ríomhairí, agus ciallaíonn ríomhaire glúine a chailliúint eochair amháin a bhaint. Rith `omarchy security ssh key` chun eochair phoiblí an ríomhaire seo a fheiceáil. An chéad uair, cruthaíonn sé ceann.

Oibríonn an eochair gan frása pas nó leid, agus tá a comhad gan úsáid ar aon mheaisín eile, mar sin ní féidir í a chóipeáil amach agus a úsáid in áit eile. Is féidir le clár atá ag rith mar tú ar an ríomhaire seo í a úsáid fós fad atá sé ag rith. Is ECDSA, ní Ed25519, iad eochracha TPM, rud a nglacann GitHub agus OpenSSH leis araon.

Ní fhaigheann ríomhaire gan TPM, ar nós Mac Apple Silicon, aon eochair ó Omarchy. Tabhair leat do cheann féin, le frása pas.

Chun an eochair a úsáid idir do ríomhairí, logáil isteach le `gh auth login` chun Foilsigh agus Cúlghair a thaispeáint i roghchlár SSH.

1. Roghnaigh _Socrú > Slándáil > SSH > Foilsigh Eochair SSH ar GitHub_ ar gach ríomhaire, nó rith `omarchy security ssh publish`. Cruthaíonn sé an eochair mura bhfuil ceann ann cheana, cóipeálann sé í, agus osclaíonn sé leathanach GitHub chun í a chur leis. Cuir ainm an ríomhaire mar theideal uirthi, ionas gur féidir leat iad a aithint óna chéile. Sin é a ligeann duit `git push` a dhéanamh thar SSH freisin.
2. Ar ríomhaire ar mian leat logáil isteach air, roghnaigh _Socrú > Slándáil > SSH > Ceadaigh Logálacha Isteach SSH_ agus roghnaigh d’eochracha a fháil ó GitHub.
3. Nuair a chuireann tú ríomhaire leis nó nuair a chuireann tú ríomhaire ar scor, roghnaigh _Socrú > Slándáil > SSH > Sioncronaigh Eochracha SSH ó GitHub_ (nó rith `omarchy security ssh sync`) ar na cinn a logálann tú isteach orthu. Cuireann sé na heochracha a foilsíodh ó shin leis agus bhaineann sé na cinn a scrios tú ó GitHub. Fágtar eochracha a chuir tú leis de láimh mar atá siad. Tá gach cuntas greamaithe dá ID cuntais GitHub, mar sin má ghlacann duine eile do ainm úsáideora chugat féin choíche, diúltaíonn an sioncronú seachas ligean dá n-eochracha isteach. Tar éis duit do chuntas féin a athainmniú, sioncronaigh an t-ainm nua.

Chun ríomhaire a chur ar scor, nó ceann a chaill tú a ghearradh amach, roghnaigh _Socrú > Slándáil > SSH > Cúlghair Eochair SSH ar GitHub_ (nó rith `omarchy security ssh revoke`). Osclaíonn sé leathanach GitHub de d’eochracha agus taispeánann sé méarlorg an ríomhaire seo, ionas gur féidir leat an ceann ceart a scriosadh, ansin sioncronaigh mar atá i gcéim 3. Má scriosann tú an eochair dheireanach ar do chuntas GitHub, diúltaíonn an sioncronú seachas tú a ghlasáil amach, mar sin bain a líne `github:` ó `~/.ssh/authorized_keys` de láimh.

Má tá srianta SSH áitiúla ag gach eochair ar chuntas sioncronaithe cheana, taifeadann an sioncronú a ID cuntais GitHub i dtrácht `# omarchy-ssh-sync` in `~/.ssh/authorized_keys`. Bain an trácht sin chun stop a chur leis an sioncronú agus d’eochracha srianta a choinneáil.

Baineann GitHub eochracha nár úsáideadh leis ar feadh bliana. Titimfidh ríomhaire nach logálann isteach ach ar do ríomhairí eile as ar an mbealach sin, agus bainfidh an chéad sioncronú eile a rochtain.

## Gníomhaire SSH

Ar ríomhaire a bhfuil TPM aige, ritheann Omarchy gníomhaire SSH díreach as an mbosca: an gníomhaire TPM, a choinníonn eochair an ríomhaire seo. Téann eochracha eile a chuireann tú leis le `ssh-add` ar aghaidh go gníomhaire OpenSSH féin taobh thiar de, mar sin fónann gníomhaire amháin don dá cheann, agus clóscríobhann tú frása pas eochrach uair amháin in aghaidh an logáil isteach.

Má shocraigh tú an gníomhaire gcr níos sine roimhe seo, d’fhág Omarchy mar a bhí sé. Roghnaigh _Socrú > Slándáil > SSH > Athraigh SSH go TPM_ chun bogadh anonn, ansin logáil amach agus isteach arís. Cruthaíonn sé eochair an ríomhaire seo, agus má sheolann `~/.ssh/config` ssh chuig gcr, díríonn sé an líne sin chuig an ngníomhaire TPM agus coinníonn sé an sean-chomhad mar `~/.ssh/config.bak`. Rith `ssh-add path/to/private-key` tar éis gach logáil isteach chun eochair a dhíghlasáil a dhíghlasáil gcr ó d’fháinne eochracha roimhe seo.

Má úsáideann tú 1Password le haghaidh SSH, seolann a líne `IdentityAgent` in `~/.ssh/config` ssh thar eochair an ríomhaire seo, agus deir `omarchy security ssh key` amhlaidh. Bain an líne sin chun eochair TPM a úsáid, nó coinnigh an dá cheann: taispeánann `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` conas ligean don ghníomhaire TPM eochracha 1Password a bhaint amach freisin.

## An balla dóiteáin

Tá an balla dóiteáin ar siúl de réir réamhshocraithe agus blocálann sé an trácht isteach go léir, le roinnt eisceachtaí:

| Ceadaithe isteach | Cén fáth |
| --- | --- |
| Port 53317 | Comhroinnt comhad [LocalSend](https://localsend.org/) |
| DNS Ilchraolta (port 5353) | Ligeann sé do phrintéirí agus gléasanna eile ar do líonra a chéile a aimsiú. Fógraíonn sé ainm do ríomhaire ansin freisin. |
| Ping, DHCP, agus fionnachtain UPnP | Lamháltais chaighdeánacha UFW, lena n-áirítear seoladh a fháil ó do ródaire |
| Fiosrúcháin DNS ó choimeádáin Docker | Glactar leo amháin ag seoladh droichid Docker (172.17.0.1), réiteoir an ríomhaire féin, ó na raonta seoltaí príobháideacha a thugann Docker dá choimeádáin |

Tá dhá rud eile faoi ghlas a shílfeá a bheadh oscailte:

- **Tá SSH as** go dtí go gcuireann tú ar siúl é via _Socrú > Slándáil > SSH > Ceadaigh Logálacha Isteach SSH_, a údaraíonn d’eochair SSH, a mhúchann logálacha isteach le pasfhocal, agus nach osclaíonn port 22 ach amháin ansin (teoranta ó thaobh ráta i gcoinne brúidfhórsa). Múchann _Stop Logálacha Isteach SSH_ sa roghchlár céanna arís é.
- **Ní féidir le Docker poirt a oscailt don domhan de thaisme.** Úsáideann Omarchy an socrú [ufw-docker](https://github.com/chaifeng/ufw-docker) chun do choimeádáin a choinneáil ó bheith nochta.

## An áit as a dtagann do bhogearraí

De réir réamhshocraithe, ní bhraitheann Omarchy ach ar phacáistí ó stórais core/extra/multilib Arch féin (na cinn de chuid Arch Linux ARM ar mheaisíní ARM) agus ar a Stór Pacáistí Omarchy féin. Is féidir leat bogearraí a shuiteáil ón AUR, ach ní dhéanann an bhunsuiteáil amhlaidh. Ní tharraingíonn ach cúpla suiteáil roghnach, ar nós na mbrabhsálaithe tríú páirtí, ón AUR.

Tá bonneagar dáileacháin Omarchy (na ISOanna, pacáistí Omarchy, scáthán Arch) á óstáil ar CDN Cloudflare, taobh thiar dá chosaint DDoS, rud a choinníonn ar fáil é. Tá gach rud sínithe, féach [eochracha sínithe](#signing-keys).

## Meaisín a d’úsáid tú cheana a thabhairt ar aghaidh

Má tá tú ag tabhairt do mheaisín do dhuine eile, ní gá duit é a athshuiteáil. Rith _Bain > Athshocrú Monarchan_ i roghchlár Omarchy, clóscríobh `reset` chun deimhniú, cuir isteach pasfhocal criptithe do thiomántáin má iarrtar ort, agus atosaigh.

Scriosann sin gach cuntas úsáideora agus gach rud in `/home`, caitheann sé amach na pacáistí agus na hathruithe córais go léir a rinne tú ó shuiteáil, agus glanann sé céannacht an mheaisín: naisc líonra, eochracha óstaigh, agus an méid sin ar fad. Is é an rud a thagann ar ais an treoraí socraithe ón gcéad tosú, réidh dá úinéir nua a n-ainm féin agus pasfhocal a chur isteach, rud a dhíghlasálann an tiomántán freisin má tá sé criptithe.

Trí rud ar chóir duit a bheith ar eolas agat ar dtús:

- Oibríonn sé tríd an [seat](48-system-snapshots.md) bunlíne a thógann an suiteálaí a athchóiriú, mar sin níl sé ar fáil ach ar mheaisíní a suiteáladh ó ISO Omarchy.
- Ní scriosadh slán é athshocrú monarchan. Ar thiomántán neamhchriptithe scriosann sé do chomhaid, agus ar thiomántán criptithe athraíonn sé an pasfhocal gan an méid a bhí ann a athchriptiú. Má bhí na sonraí íogair, bain úsáid as nós imeachta scriosta shláin mhonaróir an tiomántáin sula n-athshuiteálann tú agus sula dtugann tú an meaisín ar aghaidh.
- Má chuir tú Secure Boot ar siúl, [múch é](#turn-off-secure-boot) roimh an athshocrú. Téann meaisín a bogadh chuig systemd-boot le haghaidh Secure Boot ar ais chuig a bhuntosóir, mar sin socraíonn a úinéir nua Secure Boot ón tús.

## Eochracha Sínithe

Tá gach ISO agus pacáiste Omarchy sínithe, mar sin is féidir leat a sheiceáil gurb é an rud a d’íoslódáil tú an rud a d’fhoilsigh Omarchy. Is í an eochair phoiblí le haghaidh shínithe ISO go léir agus phacáistí stóir Omarchy ná `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([fíoraigh ag openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Tá sí sa phacáiste `omarchy/omarchy-keyring` freisin, agus is é sin an chaoi a sroicheann aon athrú eochrach amach anseo do mheaisín.

Is féidir leat an síniú le haghaidh aon eisiúint ISO a aimsiú trí `.sig` a chur lena URL, ar nós `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, nó `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Tosaíonn ISOanna eagrán na Síne le `omarchy-cn` ina ionad sin, ar nós `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Cuireann Secure Boot ar do ríomhaire a sheiceáil go bhfuil an tosóir (an clár beag a thosaíonn Omarchy) agus an eithne sínithe sula dtosaíonn sé iad, mar sin ní féidir le haon rud ar cuireadh isteach air lódáil ag am tosaithe. Níl sé ag teastáil uait le haghaidh úsáid laethúil, ach tá sé ag teastáil ó roinnt cluichí, ar nós [Fortnite](23-gaming.md#fortnite).

Oibríonn sé ar fhormhór na ríomhairí pearsanta Intel agus AMD, agus ar mheaisíní ARM64 UEFI le TPM 2.0, ARM SMMU, agus an eithne ARM64 sínithe (`linux-omarchy-efi-signed`, ar nós ríomhairí glúine Snapdragon a dtacaítear leo). Níl sé ar fáil ar Mhacanna, an Raspberry Pi, an Steam Deck, an HP ZBook Ultra G3a 16, nó meaisíní ARM gan TPM 2.0 nó gan bainistíocht eochracha UEFI Secure Boot. Teastaíonn réiteach codlata ón ZBook a thagann salach ar Secure Boot.

Is é an bealach is éasca chun é a shocrú ná _Socrú > Slándáil > Secure Boot_ i roghchlár Omarchy (`Super + Space`), a shiúlann tú trí gach rud thíos agus a athosclaíonn tar éis gach atosú. Mura bhfuil an mhír roghchláir sin ann, níl Secure Boot ar fáil ar an tsuiteáil seo. Is iad na céimeanna thíos an rud céanna á dhéanamh de láimh.

Tarlaíonn roinnt céimeanna i do shocruithe UEFI, an scáileán socraithe firmware ar a dtugtaí an BIOS roimhe seo. Atosaíonn `systemctl reboot --firmware-setup` díreach isteach ann.

### Sula dtosaíonn tú

Bíodh a fhios agat cad a thugann tú suas:

- Ní oibríonn hibernation fad atá Secure Boot ar siúl.
- Ní féidir roinnt seatanna níos sine a athchóiriú.

Ansin seiceáil gach ceann díobh seo:

- **Windows le BitLocker?** [Cuir BitLocker ar fionraí](#windows-and-bitlocker) sula n-athraíonn tú aon rud i do shocruithe UEFI.
- **Suas chun dáta?** Rith `omarchy update` agus atosaigh má iarrann sé ort.
- **TPM 2.0 agus IOMMU ar siúl?** I do shocruithe UEFI, cuir **TPM 2.0** ar siúl, an tslis slándála i do ríomhaire (ar a dtugtar Intel PTT nó AMD fTPM go minic), agus **IOMMU**, a chuireann teorainn leis an méid is féidir le gléasanna a bhaint amach sa chuimhne (Intel VT-d nó AMD-Vi).
- **An féidir leat eochracha Secure Boot a ghlanadh?** Caithfidh do shocruithe UEFI ligean duit. Ní ligeann roinnt ríomhairí glúine, ar nós go leor Razer Blades, amhlaidh, agus ní féidir leo Secure Boot a úsáid go fóill.
- **Fós ar Limine le diosca MBR?** Sular féidir le Omarchy aistriú go systemd-boot le haghaidh Secure Boot, caithfidh an diosca a choinníonn do dheighilt córais EFI GPT a úsáid. Stopann an t-aistriú sula ndéanann sé athruithe má aimsíonn sé MBR (`dos`).
- **Cén tosóir?** Rith `omarchy boot backend`. Má deir sé `limine`, caithfidh tú an roghchlár a úsáid seachas na céimeanna thíos, mar go mbogann sé do ríomhaire go systemd-boot ar dtús, an tosóir a theastaíonn ó Secure Boot. Tógann sé sin dhá atosú agus ní féidir é a chealú. Scriosann an bogadh do sheatanna níos sine, agus d’fhéadfadh Windows titim den roghchlár tosaithe, mar sin déan cinnte gur féidir le roghchlár tosaithe do ríomhaire féin Windows a thosú sula dtosaíonn tú.

### Cuir Secure Boot ar siúl

1. Seiceáil an bhfuil do ríomhaire réidh.

   ```bash
   sudo omarchy boot secure --check
   ```

   Mura bpriontálann sé aon rud, tá tú réidh. Má thuairiscíonn sé fadhb, deisigh í (féach [Fabhtcheartú](#troubleshooting)) agus rith an tseiceáil arís.

2. Má tá Omarchy Secure Boot socraithe agat cheana agus a eochracha coinnithe agat, nó má bhainistíonn tú d’eochracha le `sbctl`, scipeáil go céim 3. Má bhraitheann tú ar eochracha saincheaptha Secure Boot eile, stop anseo agus seiceáil leis an duine a bhainistíonn na heochracha sin. Is féidir le hiad a ghlanadh stop a chur le córas oibriúcháin eile ó thosú. Seachas sin, atosaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup`, glan gach eochair Secure Boot mar a thaispeántar sa tábla thíos, ansin sábháil agus imigh amach.

3. Ar ais in Omarchy, rollaigh eochracha Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Ar an Snapdragon X2 HP OmniBook Ultra 14, atosaigh díreach isteach i socruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Enabled** sula dtosaíonn tú Omarchy. Ar an gcéad tosú díreach tar éis **Clear All Secure Boot Keys**, is féidir le firmware HP eochracha nuarrollaithe a scriosadh uair amháin (fiú nuair a théann tú isteach in UEFI go díreach); má thaispeánann UEFI **Platform Key: Not Enrolled** fós, imigh amach gan sábháil, rollaigh arís uair amháin eile, ansin cumasaigh **Secure Boot** in UEFI. Ar mhúnlaí eile, atosaigh mar is gnách.

4. Cuireann formhór na ríomhairí Secure Boot ar siúl iad féin ina dhiaidh seo. Mura ndéanann do ríomhaire amhlaidh, cuir ar siúl é i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin.

5. Seiceáil go bhfuil sé ag obair. Ba chóir do gach líne `PASS` a rá:

   ```bash
   sudo omarchy boot secure status
   ```

6. Má chuir tú BitLocker ar fionraí, tosaigh isteach in Windows agus [cuir ar siúl arís é](#windows-and-bitlocker).

### Eochracha Secure Boot a ghlanadh

Roghnaigh an rogha a ghlanann na heochracha **go léir**. Ná roghnaigh **Restore Factory Keys**, **Reset All Keys**, nó **Reset BIOS Defaults**. Athraíonn ainmneacha roghchláir idir mhúnlaí, mar sin seiceáil lámhleabhar do ríomhaire mura féidir leat é a aimsiú.

| Branda | An áit a bhfaighidh tú é |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: cumasaigh **Custom Mode**, ansin **Delete All Keys**. Fág Custom Mode ar siúl. Má fhanann an scáileán dubh ag am tosaithe ina dhiaidh sin ar dheasc le cárta grafach, plugáil an monatóir isteach sa mháthairchlár ina ionad sin. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ar roinnt múnlaí, ní ghlanann **Reset to Setup Mode** iad go léir. |
| **ASUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, múch **Provision Factory Default Keys**, ansin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Reset to Setup Mode_. Freagair níl má thairgeann sé **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nó _Boot Options_ ar OmniBook): **Clear All Secure Boot Keys**, ansin deimhnigh nuair a atosaíonn tú. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Fág **Enforce Secure Boot** ar siúl. |

### Windows agus BitLocker

Is é BitLocker criptiú diosca Windows, agus féadfaidh sé a eochair aisghabhála a éileamh nuair a athraíonn an socrú tosaithe. Mar sin má úsáideann tú Windows le BitLocker freisin, cuir ar fionraí é fad a shocraíonn tú Secure Boot. (Is leor é a chur ar fionraí anseo. Tá suiteáil Omarchy in aice le Windows difriúil: chuige sin, caithfidh BitLocker a bheith [múchta go hiomlán](04-dual-boot-install.md#bitlocker).)

Ar dtús, sábháil d’eochair aisghabhála 48 ndigit áit éigin seachas an ríomhaire seo. Ansin, sula n-athraíonn tú aon socruithe UEFI, oscail teirminéal mar riarthóir in Windows agus rith:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Nuair atá tú réidh chun BitLocker a chur ar siúl arís, tosaigh Windows ó roghchlár tosaithe do ríomhaire féin agus rith é seo i dteirminéal riarthóra.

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

| Fadhb | Deisiú |
|---|---|
| Luann an tseiceáil modúil DKMS | Is tiománaithe iad modúil DKMS a thóg do ríomhaire féin, agus ní féidir le Secure Boot iad sin a lódáil. Bain an pacáiste `-dkms` a ainmníonn sé agus a fhillteán fágtha in `/var/lib/dkms`, nó cuir leagan sínithe Omarchy ina ionad, ar nós `linux-omarchy-nvidia-open` in ionad `nvidia-open-dkms`. Maidir le rialtáin Xbox, rith `omarchy install gaming xbox-controllers`. Teastaíonn ó thiománaithe sínithe gurb é `linux-omarchy` d’aon eithne amháin, agus nach gcoinnítear siar ó nuashonruithe í. |
| Tá TPM 2.0 in easnamh | Cuir **TPM 2.0** (Intel PTT nó AMD fTPM) ar siúl i do shocruithe UEFI. Má tá socrú bainc PCR ann, roghnaigh **SHA-256**. |
| Níl IOMMU ar fáil | Cuir **Intel VT-d** nó **AMD-Vi** ar siúl i do shocruithe UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rith `sudo omarchy boot rebuild` agus atosaigh. |
| Earráid eochrach `immutable` le linn rollú | D’fhéadfadh nach ndearna do firmware ach eochair amháin a ghlanadh. Má tá tú ag socrú le heochracha nua, bain úsáid as an rogha a ghlanann na heochracha Secure Boot **go léir**. |
| `SecureBoot=0` tar éis atosú | Cuir **Secure Boot** ar siúl i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin. |
| Earráid `extra signature` | D’athsínigh uirlis eile, ar nós `sbctl sign`, comhaid tosaithe Omarchy. Rith `sudo omarchy boot secure status` agus bain úsáid as `sudo sbctl remove-file <path>` le haghaidh gach conair a liostaítear ar an líne `sbctl tracking`. Má ainmníonn an earráid an eithne, athshuiteáil í le `sudo pacman -S linux-omarchy`. Má ainmníonn sé an lódálaí, rith `sudo pacman -S systemd-boot-omarchy-signed`. Ansin rith `sudo omarchy boot rebuild`. Ná bain úsáid as `sbctl sign` ar chomhaid Omarchy. |
| Diúltaíonn athshocrú monarchan nó athchóiriú seata rith | [Múch Secure Boot](#turn-off-secure-boot) ar dtús. |
