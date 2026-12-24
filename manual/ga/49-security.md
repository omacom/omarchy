# Slándáil

Tógann Omarchy an tslándáil an-dáiríre ar fad. Tá sé seo ceaptha a bheith ina chóras oibriúcháin is féidir leat a úsáid chun _Fíorobair_ a dhéanamh sa _Domhan Fíor_, áit nach féidir le ríomhaire glúine a chailleadh éigeandáil slándála a chruthú. Díreach as an mbosca, gan rud ar bith le socrú agat:

- **Criptíonn an ISO Omarchy reatha do chóras agus do chomhaid.** Úsáideann sé LUKS, an criptiú diosca caighdeánach Linux. Cosnaíonn pasfhocal do diosca do chomhaid má chailltear nó má ghoidtear do ríomhaire. D'fhéadfadh suiteálacha níos sine a bheith socraithe gan criptiú.
- **Tá an balla dóiteáin ar siúl.** Tá gach trácht isteach bactha ach amháin an méid beag a theastaíonn ó líonra baile. Féach [an balla dóiteáin](#the-firewall).
- **Tagann deisiúcháin slándála go tapa.** Is dáileadh rollach é Arch, an dáileadh ar a bhfuil Omarchy bunaithe, mar sin tá deisiú ar aon leochaileacht ar fáil a luaithe a dhéantar pacáiste de. Rith `omarchy update` agus beidh sé agat.
- **Tagann do bhogearraí ó liosta gearr foinsí.** Féach [cá as a dtagann do bhogearraí](#where-your-software-comes-from).

Baineann an chuid eile den chaibidil seo leis an méid is féidir leat a athrú: do phasfhocail, cathain a iarrann an meaisín iad, conas meaisín a thabhairt ar aghaidh, agus Secure Boot. Maidir le logáil isteach le méarlorg agus FIDO2, féach [fíordheimhniú crua-earraí](38-hardware-authentication.md).

## Do phasfhocail a athrú

Tá dhá phasfhocal ag suiteáil chriptithe: díghlasálann ceann an tiomántán ag am tosaithe, agus tá an ceann eile le haghaidh logáil isteach agus `sudo`. Déanann an socrú mar an gcéanna iad, agus athraíonn _Nuashonrú > Pasfhocal_ i roghchlár Omarchy (`Super + Space`) an dá cheann le chéile, mar sin fanann siad mar an gcéanna. Iarrann sé pasfhocal reatha an tiomántáin, ansin an ceann nua, athraíonn sé ceann an tiomántáin, agus ansin socraíonn sé do phasfhocal logála isteach chun teacht leis.

- Ar mheaisín gan criptiú tiomántáin, ní athraíonn sé ach do phasfhocal logála isteach.
- Má chuirtear isteach ar athrú, rith _Nuashonrú > Pasfhocal_ arís. Iarrann sé an pasfhocal a dhíghlasálann an tiomántán anois, críochnaíonn sé an t-athrú, agus socraíonn sé do phasfhocal logála isteach chuige.
- Chun pasfhocal tiomántáin chriptithe eile a athrú, rith `omarchy drive password` i dteirminéal.

## sudo gan phasfhocal

Uaireanta ba mhaith leat go stopfadh `sudo` ag iarraidh, go minic nuair a bhíonn gníomhaire AI ag déanamh tréimhse fada oibre córais duit. Iarrann _Socrú > Slándáil > Sudo Gan Pasfhocal_ cé chomh fada is ceadmhach rochtain a cheadú: **15 nóiméad**, **1 Uair**, **1 Lá**, nó **Go Buan**. Feictear deilbhín rabhaidh dearg in aice leis na táscairí eile sa bharra uachtarach fad atá an rochtain gníomhach. Cliceáil é nó rith an t-ordú arís chun an rochtain a mhúchadh. Is féidir leat do líon nóiméad féin (ó 1 go 1440) a chur ar aghaidh freisin le `omarchy security passwordless sudo 30`, nó `omarchy security passwordless sudo permanent` a úsáid.

Téann rochtain uainithe in éag go huathoibríoch, lena n-áirítear díreach tar éis atosú ó fhionraí a chuaigh thar an spriocdháta. Cuireann atosú an ríomhaire deireadh léi go luath. Maireann rochtain bhuan trí atosuithe agus fanann sí cumasaithe go dtí go ndíchumasaíonn tú í.

Is féidir le nuashonrú Omarchy deireadh a chur le rochtain uainithe go luath. Agus má thuairiscíonn an t-ordú earráid údaraithe nó glantacháin, réitigh í sula ndéanann tú iarracht arís: ní chiallaíonn earráid go bhfuil rochtain gan phasfhocal múchta.

Bí soiléir faoi seo: fad atá sé ar siúl, is féidir le haon rud atá ag rith mar d'úsáideoir aon rud a dhéanamh mar root gan a bheith iarrtha air. Sin é an pointe ar fad, agus sin é an riosca ar fad freisin.

## Logáil isteach gan phasfhocal

Caithfidh roinnt meaisíní tosú gan aon duine ann chun pasfhocal an diosca a chlóscríobh: meaisín iargúlta, freastalaí baile, nó ceann a thug tú do ghníomhaire. Cuireann _Socrú > Slándáil > Logáil Isteach Gan Pasfhocal_ eochair a dhíghlasálann an diosca isteach san íomhá tosaithe, mar sin tosaíonn an meaisín díreach chuig do dheasc, don **Chéad tosú eile**, na **Chéad 3 tosú eile**, nó **I gcónaí**. Stopann dúiseacht ó chodladh ag iarraidh do phasfhocal freisin. Rith arís é chun é a mhúchadh, rud a bhaineann an eochair den diosca.

Fad atá sé ar siúl, ní chosnaíonn an criptiú an meaisín a thuilleadh i gcoinne duine a thógann é: taistealaíonn an eochair leis. Ná cuir ar siúl é ach chomh fada is a theastaíonn sé uait. (Maidir le suiteálacha gan lámh ar mheaisíní den sórt sin, féach [suiteálacha gan freastal](06-unattended-installs.md).)

## Eochracha SSH

Is féidir le gach ríomhaire a bhfuil TPM aige, an tslis slándála atá ionsuite i bhformhór na ríomhairí glúine ó 2016, eochair SSH dá chuid féin a bheith aige, ceangailte leis an tslis sin. Ní chóipeáiltear aon rud rúnda riamh idir do ríomhairí, agus ciallaíonn ríomhaire glúine a chailleadh eochair amháin a bhaint. Rith `omarchy security ssh key` chun eochair phoiblí an ríomhaire seo a fheiceáil. An chéad uair, cruthaíonn sé ceann.

Oibríonn an eochair gan pasfhrása nó leid, agus tá a comhad gan úsáid ar aon mheaisín eile, mar sin ní féidir í a chóipeáil de agus a úsáid in áit eile. Is féidir le clár atá ag rith mar thusa ar an ríomhaire seo í a úsáid go fóill fad atá sé ag rith. Is ECDSA iad eochracha TPM, ní Ed25519, rud a nglacann GitHub agus OpenSSH araon leis.

Ní fhaigheann ríomhaire gan TPM, mar Apple Silicon Mac, aon eochair ó Omarchy. Tabhair do cheann féin leat, le pasfhrása.

Chun an eochair a úsáid idir do ríomhairí, sínigh isteach le `gh auth login` chun Foilsigh agus Cúlghair a thaispeáint sa roghchlár SSH.

1. Roghnaigh _Socrú > Slándáil > SSH > Eochair SSH a Fhoilsiú ar GitHub_ ar gach ríomhaire, nó rith `omarchy security ssh publish`. Cruthaíonn sé an eochair mura bhfuil ceann ann cheana, cóipeálann sé í, agus osclaíonn sé leathanach GitHub chun í a chur leis. Tabhair ainm an ríomhaire mar theideal uirthi, ionas gur féidir leat iad a aithint óna chéile. Sin é freisin a ligeann duit `git push` a dhéanamh thar SSH.
2. Ar ríomhaire ar mian leat logáil isteach air, roghnaigh _Socrú > Slándáil > SSH > Logálacha Isteach SSH a Cheadú_ agus roghnaigh d'eochracha a fháil ó GitHub.
3. Nuair a chuireann tú ríomhaire leis nó a chuireann tú ríomhaire ar scor, roghnaigh _Socrú > Slándáil > SSH > Eochracha SSH a Shioncronú ó GitHub_ (nó rith `omarchy security ssh sync`) ar na cinn a logálann tú isteach orthu. Cuireann sé leis na heochracha a foilsíodh ó shin agus baineann sé na cinn a scrios tú ó GitHub. Fágtar eochracha a chuir tú leis de láimh leo féin. Tá gach cuntas ceangailte dá ID cuntais GitHub, mar sin má ghabhann duine eile d'ainm úsáideora riamh, diúltaíonn an sioncronú seachas a n-eochracha a ligean isteach. Tar éis duit do chuntas féin a athainmniú, sioncronaigh an t-ainm nua.

Chun ríomhaire a chur ar scor, nó ceann a chaill tú a ghearradh amach, roghnaigh _Socrú > Slándáil > SSH > Eochair SSH a Chúlghairm ar GitHub_ (nó rith `omarchy security ssh revoke`). Osclaíonn sé leathanach GitHub de d'eochracha agus taispeánann sé méarlorg an ríomhaire seo, ionas gur féidir leat an ceann ceart a scriosadh, ansin sioncronaigh mar atá i gcéim 3. Má scriosann tú an eochair dheireanach ar do chuntas GitHub, diúltaíonn an sioncronú seachas tú a ghlasáil amach, mar sin bain a líne `github:` de `~/.ssh/authorized_keys` de láimh.

Má tá srianta SSH áitiúla ag gach eochair ar chuntas sioncronaithe cheana, taifeadann an sioncronú a ID cuntais GitHub i dtrácht `# omarchy-ssh-sync` i `~/.ssh/authorized_keys`. Bain an trácht sin chun stop a chur leis an sioncronú agus do heochracha srianta a choinneáil.

Baineann GitHub eochracha nár úsáideadh leis ar feadh bliana. Titfidh ríomhaire nach logálann isteach ach ar do ríomhairí eile amháin ar an mbealach sin, agus bainfidh an chéad sioncronú eile a rochtain.

## Gníomhaire SSH

Ar ríomhaire a bhfuil TPM aige, ritheann Omarchy gníomhaire SSH díreach as an mbosca: an gníomhaire TPM, a choinníonn eochair an ríomhaire seo. Téann eochracha eile a chuireann tú leis le `ssh-add` ar aghaidh chuig gníomhaire OpenSSH féin taobh thiar de, mar sin freastalaíonn gníomhaire amháin ar an dá cheann, agus clóscríobhann tú pasfhrása eochrach uair amháin in aghaidh na logála isteach.

Má shocraigh tú an gníomhaire gcr níos sine roimhe seo, d'fhág Omarchy leis féin é. Roghnaigh _Socrú > Slándáil > SSH > SSH a Athrú go TPM_ chun bogadh anonn, ansin logáil amach agus ar ais isteach. Cruthaíonn sé eochair an ríomhaire seo, agus má sheolann `~/.ssh/config` ssh chuig gcr, díríonn sé an líne sin chuig gníomhaire TPM agus coinníonn sé an seanchomhad mar `~/.ssh/config.bak`. Rith `ssh-add path/to/private-key` tar éis gach logáil isteach chun eochair a dhíghlasáil a bhíodh gcr in ann a dhíghlasáil ó d'fháinne eochracha.

Má úsáideann tú 1Password le haghaidh SSH, seolann a líne `IdentityAgent` i `~/.ssh/config` ssh thar eochair an ríomhaire seo, agus deir `omarchy security ssh key` é sin. Bain an líne sin chun eochair TPM a úsáid, nó coinnigh an dá cheann: taispeánann `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` conas ligean don ghníomhaire TPM eochracha 1Password a bhaint amach freisin.

## An balla dóiteáin

Tá an balla dóiteáin ar siúl de réir réamhshocraithe agus baineann sé bac ar gach trácht isteach, le cúpla eisceacht:

| Ceadaithe isteach | Cén fáth |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) comhroinnt comhad |
| Multicast DNS (port 5353) | Ligeann sé do phrintéirí agus gléasanna eile ar do líonra a chéile a aimsiú. Fógraíonn sé ainm do ríomhaire ansin freisin. |
| Ping, DHCP, agus UPnP discovery | Lamháltais chaighdeánacha UFW, lena n-áirítear seoladh a fháil ó do ródaire |
| DNS queries from Docker containers | Glactar leo ag seoladh droichid Docker (172.17.0.1) amháin, réiteoir an ríomhaire féin, ó na raonta seoltaí príobháideacha a thugann Docker dá choimeádáin |

Tá dhá rud eile faoi ghlas a shílfeá a bheith oscailte:

- **Tá SSH múchta** go dtí go gcuireann tú ar siúl é trí _Socrú > Slándáil > SSH > Logálacha Isteach SSH a Cheadú_, a údaróidh d'eochair SSH, a mhúchann logálacha isteach le pasfhocal, agus a osclaíonn port 22 ansin amháin (teoranta ó thaobh ráta i gcoinne brute force). Múchann _Logálacha Isteach SSH a Stopadh_ sa roghchlár céanna arís é.
- **Ní féidir le Docker poirt a oscailt don domhan de thaisme.** Úsáideann Omarchy an socrú [ufw-docker](https://github.com/chaifeng/ufw-docker) chun do choimeádáin a choinneáil ó bheith nochta.

## Cá as a dtagann do bhogearraí

De réir réamhshocraithe, ní bhraitheann Omarchy ach ar phacáistí ó stórtha core/extra/multilib Arch féin (stórtha Arch Linux ARM ar mheaisíní ARM) agus a Stór Pacáistí Omarchy féin. Is féidir leat bogearraí a shuiteáil ón AUR, ach ní dhéanann an bhunsuiteáil amhlaidh. Ní tharraingíonn ach cúpla suiteáil roghnach, cosúil leis na brabhsálaithe tríú páirtí, ón AUR.

Tá bonneagar dáilte Omarchy (na ISOanna, pacáistí Omarchy, scáthán Arch) á óstáil ar CDN Cloudflare, taobh thiar dá chosaint DDoS, a choinníonn ar fáil é. Tá gach rud sínithe, féach [eochracha sínithe](#signing-keys).

## Meaisín a d'úsáid tú cheana a thabhairt ar aghaidh

Má tá tú ag tabhairt do mheaisín do dhuine eile, ní gá duit é a athshuiteáil. Rith _Bain > Athshocrú Monarcha_ i roghchlár Omarchy, clóscríobh `reset` chun deimhniú, cuir isteach pasfhocal criptithe do thiomántáin má iarrtar é, agus atosaigh.

Glanann sin gach cuntas úsáideora agus gach rud in `/home`, caitheann sé amach na pacáistí agus athruithe córais go léir a rinne tú ón suiteáil, agus glanann sé céannacht an mheaisín: naisc líonra, eochracha óstacha, agus gach rud. Is é an rud a thagann ar ais aníos ná an treoraí socraithe ón gcéad tosú, réidh dá úinéir nua a n-ainm féin agus pasfhocal a chur isteach, a dhíghlasálann an tiomántán freisin má tá sé criptithe.

Trí rud ar chóir duit a bheith ar an eolas fúthu ar dtús:

- Oibríonn sé tríd an [seat](48-system-snapshots.md) bunlíne a thógann an suiteálaí a chur ar ais, mar sin níl sé ar fáil ach ar mheaisíní a suiteáladh ón ISO Omarchy.
- Ní scriosadh slán é athshocrú monarcha. Ar thiomántán neamhchriptithe scriosann sé do chomhaid, agus ar cheann criptithe athraíonn sé an pasfhocal gan an méid a bhí ann a athchriptiú. Má bhí na sonraí íogair, úsáid nós imeachta scriosta slán mhonaróir an tiomántáin sula ndéanann tú athshuiteáil agus an meaisín a thabhairt ar aghaidh.
- Má chuir tú Secure Boot ar siúl, [múch é](#turn-off-secure-boot) roimh an athshocrú. Téann meaisín a bogadh chuig systemd-boot le haghaidh Secure Boot ar ais chuig a bhunlódaire tosaithe, mar sin socraíonn a chéad úinéir eile Secure Boot ón tús.

## Eochracha Sínithe

Tá gach ISO agus pacáiste Omarchy sínithe, ionas gur féidir leat a sheiceáil gurb é an rud a d'fhoilsigh Omarchy an rud a d'íoslódáil tú. Is í an eochair phoiblí do gach síniú ISO agus pacáiste stóir Omarchy ná `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([fíoraigh ag openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Tá sí sa phacáiste `omarchy/omarchy-keyring` freisin, agus is é sin an bealach a shroicheann aon athrú eochrach amach anseo do mheaisín.

Is féidir leat síniú aon eisiúna ISO a aimsiú trí `.sig` a chur lena URL, cosúil le `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, nó `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Tosaíonn ISOanna eagrán na Síne le `omarchy-cn` ina ionad sin, cosúil le `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Déanann Secure Boot do ríomhaire a sheiceáil go bhfuil an lódálaí tosaithe (an clár beag a thosaíonn Omarchy) agus an eithne sínithe sula dtosaíonn sé iad, ionas nach féidir le haon rud ar cuireadh isteach air lódáil ag am tosaithe. Ní theastaíonn sé uait le haghaidh úsáid laethúil, ach teastaíonn ó roinnt cluichí é, cosúil le [Fortnite](23-gaming.md#fortnite).

Oibríonn sé ar fhormhór na ríomhairí Intel agus AMD, agus ar mheaisíní UEFI ARM64 le TPM 2.0, ARM SMMU, agus an eithne ARM64 sínithe (`linux-omarchy-efi-signed`, cosúil le ríomhairí glúine Snapdragon a dtacaítear leo). Níl sé ar fáil ar Macanna, an Raspberry Pi, an Steam Deck, an HP ZBook Ultra G3a 16, nó meaisíní ARM gan TPM 2.0 nó bainistíocht eochracha UEFI Secure Boot. Teastaíonn réiteach sealadach codlata ón ZBook a thagann salach ar Secure Boot.

Is é an bealach is éasca chun é a shocrú ná _Socrú > Slándáil > Secure Boot_ i roghchlár Omarchy (`Super + Space`), a threoraíonn tú tríd an socrú agus a athosclaíonn tar éis gach atosaithe. Mura bhfuil an mhír roghchláir sin ann, níl Secure Boot ar fáil ar an tsuiteáil seo. Is iad na céimeanna thíos an rud céanna déanta de láimh. Ar chláir MSI, seiceáil freisin an réamhshocrú firmware i gcéim 4 de [Secure Boot a Chur Ar Siúl](#turn-on-secure-boot).

Tarlaíonn roinnt céimeanna i do shocruithe UEFI, an scáileán socraithe firmware ar a dtugtaí an BIOS tráth. Atosaíonn `systemctl reboot --firmware-setup` díreach isteach ann.

### Sula dtosaíonn tú

Bíodh a fhios agat cad a thugann tú suas:

- Ní oibríonn geimhriú fad atá Secure Boot ar siúl.
- Ní féidir roinnt seatanna níos sine a chur ar ais.

Ansin seiceáil gach ceann díobh seo:

- **Windows le BitLocker?** [Cuir BitLocker ar Fionraí](#windows-and-bitlocker) sula n-athraíonn tú aon rud i do shocruithe UEFI.
- **Suas chun dáta?** Rith `omarchy update` agus atosaigh má iarrann sé ort é.
- **TPM 2.0 agus IOMMU ar siúl?** I do shocruithe UEFI, cuir **TPM 2.0** ar siúl, an tslis slándála i do ríomhaire (ar a dtugtar Intel PTT nó AMD fTPM go minic), agus **IOMMU**, a chuireann fál timpeall ar an méid is féidir le gléasanna a bhaint amach sa chuimhne (Intel VT-d nó AMD-Vi).
- **An féidir leat eochracha Secure Boot a ghlanadh?** Caithfidh do shocruithe UEFI ligean duit é. Ní ligeann roinnt ríomhairí glúine, cosúil le go leor Razer Blades, duit é, agus ní féidir leo Secure Boot a úsáid fós.
- **Fós ar Limine le diosca MBR?** Sula féidir le Omarchy athrú go systemd-boot le haghaidh Secure Boot, caithfidh an diosca a choinníonn do dheighilt chórais EFI GPT a úsáid. Stopann an t-athrú sula ndéanann sé athruithe má aimsíonn sé MBR (`dos`).
- **Cén lódálaí tosaithe?** Rith `omarchy boot backend`. Má deir sé `limine`, caithfidh tú an roghchlár a úsáid seachas na céimeanna thíos, mar bogann sé do ríomhaire go systemd-boot ar dtús, an lódálaí tosaithe a theastaíonn ó Secure Boot. Tógann sé sin dhá atosú agus ní féidir é a chealú. Scriosann an bogadh do sheatanna níos sine, agus d'fhéadfadh Windows titim den roghchlár tosaithe, mar sin déan cinnte gur féidir le roghchlár tosaithe do ríomhaire féin Windows a thosú sula dtosaíonn tú.

### Secure Boot a Chur Ar Siúl

1. Seiceáil an bhfuil do ríomhaire réidh.

   ```bash
   sudo omarchy boot secure --check
   ```

   Mura bpriontálann sé rud ar bith, tá tú réidh. Má thuairiscíonn sé fadhb, deisigh í (féach [Fabhtcheartú](#troubleshooting)) agus rith an tseiceáil arís.

2. Má tá Omarchy Secure Boot socraithe agat cheana agus a eochracha coinnithe agat, nó má bhainistíonn tú d'eochracha le `sbctl`, scipeáil go céim 3. Má bhraitheann tú ar eochracha saincheaptha Secure Boot eile, stop anseo agus seiceáil leis an té a bhainistíonn na heochracha sin. Is féidir le hiad a ghlanadh córas oibriúcháin eile a stopadh ó thosú. Seachas sin, atosaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup`, glan gach eochair Secure Boot mar a thaispeántar sa tábla thíos, ansin sábháil agus scoir.

3. Ar ais in Omarchy, cláraigh eochracha Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Ar an Snapdragon X2 HP OmniBook Ultra 14, atosaigh díreach isteach i socruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Enabled** sula dtosaíonn tú Omarchy. Ar an gcéad tosú díreach tar éis **Clear All Secure Boot Keys**, is féidir le firmware HP eochracha nua-chláraithe a ghlanadh uair amháin (fiú nuair a théann tú isteach in UEFI go díreach); má thaispeánann UEFI **Platform Key: Not Enrolled** go fóill, scoir gan sábháil, athchláraigh uair amháin eile, ansin cumasaigh **Secure Boot** in UEFI. Ar mhúnlaí eile, atosaigh mar is gnách.

4. Cuireann formhór na ríomhairí Secure Boot ar siúl leo féin tar éis é seo. Mura ndéanann do cheann amhlaidh, cuir ar siúl é i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin.

   Ar chláir MSI, má tá rogha **Secure Boot Preset** ag do shocruithe UEFI, déan cinnte go bhfuil sé socraithe go **Maximum Security**, fiú má chuir Secure Boot ar siúl go huathoibríoch. Déan é seo sula n-atosaíonn tú BitLocker má chuir tú ar fionraí é. Is féidir le réamhshocrú **Hardware/OS Compatibility** comhpháirteanna tosaithe a theipeann seiceálacha sínithe a cheadú.

5. Seiceáil go bhfuil sé ag obair. Ba chóir do gach líne `PASS` a rá:

   ```bash
   sudo omarchy boot secure status
   ```

6. Má chuir tú BitLocker ar fionraí, tosaigh isteach in Windows agus [cuir ar ais ar siúl é](#windows-and-bitlocker).

### Eochracha Secure Boot a Ghlanadh

Roghnaigh an rogha a ghlanann **gach** eochair. Ná roghnaigh **Restore Factory Keys**, **Reset All Keys**, ná **Reset BIOS Defaults**. Athraíonn ainmneacha roghchlár idir múnlaí, mar sin seiceáil lámhleabhar do ríomhaire mura féidir leat í a aimsiú.

| Branda | Cá bhfaighidh tú é |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: cumasaigh **Custom Mode**, ansin **Delete All Keys**. Fág Custom Mode ar siúl. Ar mhúnlaí a bhfuil roghchlár _Security_ InsydeH2O acu (cosúil leis an XPS 13 DX13260), socraigh **Secure Boot** go **Enabled**, **Select Secure Mode** go **Audit Mode**, ansin faoi _Expert Key Management_ cumasaigh **Custom Mode** agus socraigh **Delete all Keys** go **YES**; glac le haon chód deimhnithe a thaispeántar ar atosú. Féach [Fabhtcheartú](#troubleshooting). Má fhanann an scáileán dubh ag an am tosaithe ina dhiaidh sin ar dheasc le cárta grafach, plugáil an monatóir isteach sa mhátharchlár ina ionad sin. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ar roinnt múnlaí, ní ghlanann **Reset to Setup Mode** iad go léir. |
| **ASUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, múch **Provision Factory Default Keys**, ansin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Reset to Setup Mode_. Freagair ní hea má thairgeann sé **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nó _Boot Options_ ar OmniBook): **Clear All Secure Boot Keys**, ansin deimhnigh nuair a atosaíonn tú. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Fág **Enforce Secure Boot** ar siúl. |

### Windows agus BitLocker

Is é BitLocker criptiú diosca Windows, agus is féidir leis a eochair aisghabhála a éileamh nuair a athraíonn an socrú tosaithe. Mar sin má úsáideann tú Windows le BitLocker freisin, cuir ar fionraí é fad a shocraíonn tú Secure Boot. (Is leor é a chur ar fionraí anseo. Tá suiteáil Omarchy in aice le Windows difriúil: chuige sin, caithfidh BitLocker a bheith [múchta go hiomlán](04-dual-boot-install.md#bitlocker).)

Ar dtús, sábháil d'eochair aisghabhála 48 ndigit áit éigin seachas an ríomhaire seo. Ansin, sula n-athraíonn tú aon socruithe UEFI, oscail teirminéal mar riarthóir in Windows agus rith:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Nuair atá tú réidh chun BitLocker a chur ar ais ar siúl, tosaigh Windows ó roghchlár tosaithe do ríomhaire féin agus rith é seo i dteirminéal riarthóra.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot a Mhúchadh

1. Má úsáideann tú Windows le BitLocker, [cuir ar fionraí é](#windows-and-bitlocker) ar dtús.
2. Atosaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Disabled**.
3. Ar ais in Omarchy, rith:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Má chuir tú BitLocker ar fionraí, tosaigh isteach in Windows agus [cuir ar ais ar siúl é](#windows-and-bitlocker).

### Fabhtcheartú

| Fadhb | Deisiú |
|---|---|
| Luann an tseiceáil modúil DKMS | Is tiománaithe iad modúil DKMS a thóg do ríomhaire é féin, agus ní féidir le Secure Boot iad sin a lódáil. Bain an pacáiste `-dkms` a ainmníonn sé agus a fhillteán atá fágtha in `/var/lib/dkms`, nó cuir leagan sínithe Omarchy ina ionad, cosúil le `linux-omarchy-nvidia-open` le haghaidh `nvidia-open-dkms`. Le haghaidh rialtóirí Xbox, rith `omarchy install gaming xbox-controllers`. Teastaíonn ó thiománaithe sínithe go mbeidh `linux-omarchy` mar an t-aon eithne amháin agat, agus nach gcoinnítear siar ó nuashonruithe í. |
| Tá TPM 2.0 ar iarraidh | Cuir **TPM 2.0** (Intel PTT nó AMD fTPM) ar siúl i do shocruithe UEFI. Má tá socrú bainc PCR ann, roghnaigh **SHA-256**. |
| Níl IOMMU ar fáil | Cuir **Intel VT-d** nó **AMD-Vi** ar siúl i do shocruithe UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rith `sudo omarchy boot rebuild` agus atosaigh. |
| Earráid eochrach `immutable` le linn clárúcháin | B'fhéidir nár ghlan do firmware ach eochair amháin. Má tá tú ag socrú le heochracha nua, úsáid an rogha a ghlanann **gach** eochair Secure Boot. |
| Leanann an socrú ag iarraidh ort na heochracha a ghlanadh, nó ní thairgeann an UEFI ach **Audit Mode** | Ar firmware Dell atá buailte, glan gach eochair Secure Boot agus roghnaigh **Audit Mode** in UEFI. Ar firmware InsydeH2O XPS 13 DX13260 (cluaisín _Security_), socraigh **Secure Boot** go **Enabled**, **Select Secure Mode** go **Audit Mode**, ansin faoi _Expert Key Management_ socraigh **Custom Mode** go **Enabled** agus **Delete all Keys** go **YES**, agus glac leis an gcód deimhnithe a thaispeántar ar atosú. Fanann forfheidhmiú Secure Boot múchta fad atá an firmware in Audit Mode. Tosaigh Omarchy agus oscail _Socrú > Slándáil > Secure Boot_. Roghnaigh **Re-enroll Secure Boot keys** má thairgtear é, ansin deimhnigh **Enable Secure Boot now?** agus lean treoracha atosaithe an treoraí. |
| `SecureBoot=0` tar éis atosaithe | Cuir **Secure Boot** ar siúl i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin. |
| Earráid `extra signature` | D'athsínigh uirlis eile, cosúil le `sbctl sign`, comhaid tosaithe Omarchy. Rith `sudo omarchy boot secure status` agus úsáid `sudo sbctl remove-file <path>` le haghaidh gach conair atá liostaithe ar an líne `sbctl tracking`. Má ainmníonn an earráid an eithne, athshuiteáil í le `sudo pacman -S linux-omarchy`. Má ainmníonn sí an lódálaí, rith `sudo pacman -S systemd-boot-omarchy-signed`. Ansin rith `sudo omarchy boot rebuild`. Ná húsáid `sbctl sign` ar chomhaid Omarchy. |
| Diúltaíonn athshocrú monarcha nó athchur seata rith | [Múch Secure Boot](#turn-off-secure-boot) ar dtús. |
