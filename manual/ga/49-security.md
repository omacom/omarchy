# Slándáil

Glacann Omarchy slándáil an-dáiríre. Tá sé i gceist gur córas oibriúcháin é seo is féidir leat a úsáid chun _Real Work_ a dhéanamh sa _Real World_, áit nach féidir le cailliúint ríomhaire glúine éigeandáil slándála a chruthú. As an mbosca, gan aon rud le socrú agat:

- **Cuireann ISO reatha Omarchy criptiú ar do chóras agus ar do chomhaid.** Úsáideann sé LUKS, an criptiú diosca caighdeánach ar Linux. Cosnaíonn pasfhocal do dhiosca do chomhaid má chailltear nó má ghoidtear do ríomhaire. D'fhéadfadh suiteálacha níos sine a bheith socraithe gan criptiú.
- **Tá an balla dóiteáin ar siúl.** Cuirtear bac ar an trácht isteach go léir ach amháin an méid beag a theastaíonn ó líonra baile. Féach [an balla dóiteáin](#the-firewall).
- **Tagann socruithe slándála go tapa.** Is dáileadh rollach é Arch, an dáileadh ar a bhfuil Omarchy bunaithe, mar sin bíonn socrú le haghaidh aon leochaileachta ar fáil chomh luath agus a phacáistítear é. Rith `omarchy update` agus beidh sé agat.
- **Tagann do bhogearraí ó liosta gearr foinsí.** Féach [an áit óna dtagann do bhogearraí](#where-your-software-comes-from).

Is é an chuid eile den chaibidil seo a bhfuil tú in ann a athrú: do phasfhocail, cathain a iarrann an meaisín iad, conas meaisín a thabhairt ar aghaidh, agus Secure Boot. Maidir le logáil isteach le méarlorg agus FIDO2, féach [fíordheimhniú crua-earraí](38-hardware-authentication.md).

## Ag athrú do phasfhocail

Tá dhá phasfhocal ag suiteáil chriptithe: osclaíonn ceann an tiomántán ag am tosaithe, agus is le haghaidh logáil isteach agus `sudo` an ceann eile. Déanann an socrú iad a bheith mar an gcéanna, agus athraíonn _Update > Password_ sa roghchlár Omarchy (`Super + Space`) an dá cheann le chéile, mar sin fanann siad mar an gcéanna. Iarrann sé pasfhocal reatha an tiomántáin, ansin an ceann nua, athraíonn sé ceann an tiomántáin, agus ansin socraíonn sé do phasfhocal logála isteach chun a bheith mar an gcéanna leis.

- Ar mheaisín gan criptiú tiomántáin, athraíonn sé do phasfhocal logála isteach amháin.
- Má chuirtear isteach ar athrú, rith _Update > Password_ arís. Iarrann sé an pasfhocal a osclaíonn an tiomántán anois, críochnaíonn sé an t-athrú, agus socraíonn sé do phasfhocal logála isteach chuige.
- Chun pasfhocal tiomántáin chriptithe eile a athrú, rith `omarchy drive password` i teirminéal.

## `sudo` gan phasfhocal

Uaireanta ba mhaith leat go stopfadh `sudo` ag iarraidh, go minic nuair a bhíonn gníomhaire AI ag déanamh tréimhse fada oibre córais duit. Iarrann _Setup > Security > Passwordless Sudo_ cá fhad a cheadófar rochtain: **15 nóiméad**, **1 Uair**, **1 Lá**, nó **Go buan**. Feictear deilbhín rabhaidh dearg in aice leis na táscairí eile sa bharra uachtarach fad atá an rochtain gníomhach. Cliceáil é nó rith an t-ordú arís chun an rochtain a mhúchadh. Is féidir leat do líon nóiméad féin a chur ar aghaidh freisin (ó 1 go 1440) le `omarchy security passwordless sudo 30`, nó `omarchy security passwordless sudo permanent` a úsáid.

Téann rochtain uainithe in éag go huathoibríoch, lena n-áirítear díreach tar éis filleadh ó fhionraí a chuaigh thar an spriocdháta. Cuireann atosú an ríomhaire deireadh léi go luath. Mairfidh rochtain bhuan trí atosuithe agus fanann sí cumasaithe go dtí go ndíchumasaíonn tú í.

Is féidir le nuashonrú Omarchy deireadh a chur le rochtain uainithe go luath. Agus má thuairiscíonn an t-ordú earráid údaraithe nó glantacháin, réitigh í sula ndéanann tú iarracht arís: ní chiallaíonn earráid go bhfuil rochtain gan phasfhocal múchta.

Bí soiléir faoi seo: fad atá sé ar siúl, is féidir le haon rud a ritheann mar d'úsáideoir aon rud a dhéanamh mar root gan a bheith fiafraí de. Sin é an pointe ar fad, agus sin é an riosca ar fad freisin.

## Logáil isteach gan phasfhocal

Caithfidh roinnt meaisíní tosú gan éinne ann chun pasfhocal an diosca a chlóscríobh: meaisín cianda, freastalaí baile, nó ceann a thug tú do ghníomhaire. Cuireann _Setup > Security > Passwordless Login_ eochair a osclaíonn an diosca isteach san íomhá tosaithe, mar sin tosaíonn an meaisín díreach chuig do dheasc, le haghaidh an **Chéad tosaithe eile**, na **Chéad 3 tosaithe eile**, nó **I gcónaí**. Stopann dúiseacht ó chodladh ag iarraidh do phasfhocail ort freisin. Rith arís é chun é a mhúchadh, rud a bhaintear an eochair ón diosca.

Fad atá sé ar siúl, ní chosnaíonn an criptiú an meaisín a thuilleadh i gcoinne duine a thógann é: taistealaíonn an eochair leis. Ná cas air ach fad a theastaíonn sé uait. (Maidir le suiteálacha gan lámh ar mheaisíní den sórt sin, féach [suiteálacha gan duine i láthair](06-unattended-installs.md).)

## Eochracha SSH

Is féidir le gach ríomhaire a bhfuil TPM aige, an tslis slándála atá ionsuite i bhformhór na ríomhairí glúine ó 2016, eochair SSH dá chuid féin a bheith aige, atá ceangailte leis an tslis sin. Ní chóipeáiltear aon rud rúnda riamh idir do ríomhairí, agus ciallaíonn cailliúint ríomhaire glúine eochair amháin a bhaint. Rith `omarchy security ssh key` chun eochair phoiblí an ríomhaire seo a fheiceáil. An chéad uair, cruthaíonn sé ceann.

Oibríonn an eochair gan pasfhrása nó pras, agus níl a comhad úsáideach ar aon mheaisín eile, mar sin ní féidir í a chóipeáil de agus a úsáid in áit eile. Is féidir le clár a ritheann mar tusa ar an ríomhaire seo í a úsáid fós fad a ritheann sé. Is ECDSA iad eochracha TPM, ní Ed25519, rud a ghlacann GitHub agus OpenSSH leis an dá cheann.

Ní fhaigheann ríomhaire gan TPM, cosúil le Apple Silicon Mac, aon eochair ó Omarchy. Tabhair leat do cheann féin, le pasfhrása.

Chun an eochair a úsáid idir do ríomhairí, sínigh isteach le `gh auth login` chun Publish agus Revoke a thaispeáint sa roghchlár SSH.

1. Roghnaigh _Setup > Security > SSH > Publish SSH Key to GitHub_ ar gach ríomhaire, nó rith `omarchy security ssh publish`. Cruthaíonn sé an eochair mura bhfuil ceann ann cheana, cóipeálann sé í, agus osclaíonn sé leathanach GitHub chun í a chur leis. Tabhair ainm an ríomhaire mar theideal uirthi, ionas gur féidir leat iad a aithint óna chéile. Sin é a ligeann duit `git push` a dhéanamh thar SSH freisin.
2. Ar ríomhaire ar mian leat logáil isteach chuige, roghnaigh _Setup > Security > SSH > Allow SSH Logins_ agus roghnaigh do eochracha a fháil ó GitHub.
3. Nuair a chuireann tú ríomhaire leis nó nuair a chuireann tú ríomhaire ar scor, roghnaigh _Setup > Security > SSH > Sync SSH Keys from GitHub_ (nó rith `omarchy security ssh sync`) ar na cinn a logálann tú isteach chucu. Cuireann sé na heochracha a foilsíodh ó shin leis agus baineann sé na cinn a scrios tú ó GitHub. Fágtar eochracha a chuir tú leis de láimh mar atá siad. Tá gach cuntas pinithe lena ID cuntais GitHub, mar sin má ghlacann duine eile d'ainm úsáideora ar láimh riamh, diúltaíonn sync seachas a n-eochracha a ligean isteach. Tar éis duit do chuntas féin a athainmniú, sioncronaigh an t-ainm nua.

Chun ríomhaire a chur ar scor, nó ceann a chaill tú a ghearradh amach, roghnaigh _Setup > Security > SSH > Revoke SSH Key on GitHub_ (nó rith `omarchy security ssh revoke`). Osclaíonn sé leathanach GitHub de d'eochracha agus taispeánann sé méarlorg an ríomhaire seo, ionas gur féidir leat an ceann ceart a scriosadh, ansin sioncronaigh mar atá i gcéim 3. Má scriosann tú an eochair dheireanach ar do chuntas GitHub, diúltaíonn sync seachas tú a ghlasáil amach, mar sin bain a líne `github:` ó `~/.ssh/authorized_keys` de láimh.

Má tá srianta SSH áitiúla ag gach eochair ar chuntas sioncronaithe cheana, taifeadann sync a ID cuntais GitHub i dtrácht `# omarchy-ssh-sync` i `~/.ssh/authorized_keys`. Bain an trácht sin chun stop a chur le sioncrónú fad a choinníonn tú do eochracha srianta.

Baineann GitHub eochracha nach bhfuil úsáidte leis ar feadh bliana. Titfidh ríomhaire nach logálann isteach ach chuig do ríomhairí eile amháin as ar an mbealach sin, agus bainfidh an chéad sioncrónú eile a rochtain.

## Gníomhaire SSH

Ar ríomhaire a bhfuil TPM aige, ritheann Omarchy gníomhaire SSH as an mbosca: gníomhaire an TPM, a choinníonn eochair an ríomhaire seo. Téann eochracha eile a chuireann tú leis le `ssh-add` ar aghaidh chuig gníomhaire OpenSSH féin taobh thiar de, mar sin freastalaíonn gníomhaire amháin ar an dá cheann, agus clóscríobhann tú pasfhrása eochrach uair amháin in aghaidh an logála isteach.

Má shocraigh tú an sean-ghníomhaire gcr roimhe seo, d'fhág Omarchy mar atá é. Roghnaigh _Setup > Security > SSH > Switch SSH to TPM_ chun bogadh anonn, ansin logáil amach agus ar ais isteach. Cruthaíonn sé eochair an ríomhaire seo, agus má sheolann `~/.ssh/config` ssh chuig gcr, díríonn sé an líne sin chuig gníomhaire an TPM agus coinníonn sé an sean-chomhad mar `~/.ssh/config.bak`. Rith `ssh-add path/to/private-key` tar éis gach logála isteach chun eochair a dhíghlasáil a dhíghlasáladh gcr ó do fháinne eochracha.

Má úsáideann tú 1Password le haghaidh SSH, seolann a líne `IdentityAgent` i `~/.ssh/config` ssh thar eochair an ríomhaire seo, agus deir `omarchy security ssh key` amhlaidh. Bain an líne sin chun eochair an TPM a úsáid, nó coinnigh an dá cheann: taispeánann `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` conas ligean do ghníomhaire an TPM eochracha 1Password a bhaint amach freisin.

## An balla dóiteáin

Tá an balla dóiteáin ar siúl de réir réamhshocraithe agus cuireann sé bac ar an trácht isteach go léir, le roinnt eisceachtaí:

| Ceadaithe isteach | Cén fáth |
| --- | --- |
| Port 53317 | Comhroinnt comhad [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Ligeann sé do phrintéirí agus gléasanna eile ar do líonra a chéile a aimsiú. Fógraíonn sé ainm do ríomhaire ann freisin. |
| Ping, DHCP, agus fionnachtain UPnP | Ceaduithe caighdeánacha UFW, lena n-áirítear seoladh a fháil ó do ródaire |
| Fiosrúcháin DNS ó choimeádáin Docker | Glactar leo ag seoladh droichid Docker (172.17.0.1) amháin, réiteoir an ríomhaire féin, ó na raonta seoltaí príobháideacha a thugann Docker dá choimeádáin |

Tá dhá rud eile faoi ghlas a mbeifeá ag súil go mbeidís oscailte:

- **Tá SSH múchta** go dtí go gcasa tú air é trí _Setup > Security > SSH > Allow SSH Logins_, a údaraíonn d'eochair SSH, a mhúchann logálacha isteach le pasfhocal, agus is ansin amháin a osclaíonn sé port 22 (teoranta ó thaobh ráta i gcoinne brute force). Múchann _Stop SSH Logins_ sa roghchlár céanna arís é.
- **Ní féidir le Docker poirt a oscailt don domhan de thaisme.** Úsáideann Omarchy an socrú [ufw-docker](https://github.com/chaifeng/ufw-docker) chun do choimeádáin a choinneáil ó bheith nochta.

## An áit óna dtagann do bhogearraí

De réir réamhshocraithe, ní bhraitheann Omarchy ach ar phacáistí ó stórtha core/extra/multilib Arch féin (na cinn de chuid Arch Linux ARM ar mheaisíní ARM) agus óna Stór Pacáistí Omarchy féin. Is féidir leat bogearraí a shuiteáil ón AUR, ach ní dhéanann an tsuiteáil bhunúsach amhlaidh. Ní tharraingíonn ach roinnt suiteálacha roghnacha, cosúil leis na brabhsálaithe tríú páirtí, ón AUR.

Tá bonneagar dáileacháin Omarchy (na ISOanna, pacáistí Omarchy, scáthán Arch) á óstáil ar CDN Cloudflare, taobh thiar dá chosaint DDoS, rud a choinníonn ar fáil é. Tá gach rud sínithe, féach [eochracha sínithe](#signing-keys).

## Meaisín a d'úsáid tú cheana a thabhairt ar aghaidh

Má tá tú ag tabhairt do mheaisín ar aghaidh do dhuine eile, ní gá duit é a athshuiteáil. Rith _Remove > Factory Reset_ sa roghchlár Omarchy, clóscríobh `reset` chun a dheimhniú, cuir isteach pasfhocal criptithe do thiomántáin má iarrtar é, agus atosaigh.

Scriosann sé sin gach cuntas úsáideora agus gach rud i `/home`, caitheann sé amach na pacáistí agus na hathruithe córais go léir a rinne tú ó shuiteáil, agus glanann sé féiniúlacht an mheaisín: naisc líonra, eochracha ósta, agus an chuid eile. Is é a thagann ar ais suas an draoi socraithe ón gcéad tosaithe, réidh dá úinéir nua a n-ainm féin agus pasfhocal a chur isteach, rud a dhíghlasálann an tiomántán freisin má tá sé criptithe.

Trí rud is ceart a bheith ar eolas agat ar dtús:

- Oibríonn sé tríd an [grianghraf córais](48-system-snapshots.md) bonnlíne a thógann an suiteálaí a athchóiriú, mar sin níl sé ar fáil ach ar mheaisíní a suiteáladh ó ISO Omarchy.
- Ní scriosadh slán é athshocrú monarchan. Ar thiomántán neamhchriptithe scriosann sé do chomhaid, agus ar cheann criptithe athraíonn sé an pasfhocal gan athchriptiú a dhéanamh ar a raibh ann. Má bhí na sonraí íogair, úsáid nós imeachta scriosta slán mhonaróir an tiomántáin sula ndéanann tú athshuiteáil agus sula dtugann tú an meaisín ar aghaidh.
- Má chas tú Secure Boot air, [múch é](#turn-off-secure-boot) roimh an athshocrú. Téann meaisín a bogadh chuig systemd-boot le haghaidh Secure Boot ar ais chuig a bhuntósaitheoir, mar sin socraíonn a úinéir nua Secure Boot ón tús.

## Eochracha Sínithe

Tá gach ISO agus pacáiste Omarchy sínithe, mar sin is féidir leat a sheiceáil gurb é an rud a d'íoslódáil tú an rud a d'fhoilsigh Omarchy. Is í an eochair phoiblí le haghaidh sínithe ISO go léir agus pacáistí stóir Omarchy ná `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([fíoraigh ag openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Tá sí sa phacáiste `omarchy/omarchy-keyring` freisin, agus is é sin an chaoi a sroicheann aon athrú eochrach amach anseo do mheaisín.

Is féidir leat an síniú le haghaidh aon eisiúna ISO a aimsiú trí `.sig` a chur lena URL, cosúil le `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, nó `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Tosaíonn ISOanna eagrán na Síne le `omarchy-cn` ina ionad sin, cosúil le `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Cuireann Secure Boot ar do ríomhaire a sheiceáil go bhfuil an tosaitheoir (an clár beag a thosaíonn Omarchy) agus an eithne sínithe sula dtosaíonn sé iad, mar sin ní féidir le haon rud ar cuireadh isteach air lódáil ag am tosaithe. Ní theastaíonn sé uait le haghaidh úsáid laethúil, ach teastaíonn sé ó roinnt cluichí, cosúil le [Fortnite](23-gaming.md#fortnite).

Oibríonn sé ar fhormhór ríomhairí Intel agus AMD, agus ar mheaisíní UEFI ARM64 a bhfuil TPM 2.0, ARM SMMU, agus an eithne ARM64 sínithe (`linux-omarchy-efi-signed`, cosúil le ríomhairí glúine Snapdragon tacaithe) acu. Níl sé ar fáil ar Macanna, ar an Raspberry Pi, ar an Steam Deck, ar an HP ZBook Ultra G3a 16, ná ar mheaisíní ARM gan TPM 2.0 nó gan bainistíocht eochracha UEFI Secure Boot. Teastaíonn réiteach codlata ón ZBook a thagann salach ar Secure Boot.

Is é an bealach is éasca é a shocrú ná _Setup > Security > Secure Boot_ sa roghchlár Omarchy (`Super + Space`), a shiúlann tú trí gach rud thíos agus a athosclaíonn tar éis gach atosaithe. Mura bhfuil an mhír roghchláir sin ann, níl Secure Boot ar fáil ar an tsuiteáil seo. Is iad na céimeanna thíos an rud céanna déanta de láimh.

Tarlaíonn roinnt céimeanna i do shocruithe UEFI, an scáileán socraithe firmware ar a dtugtaí an BIOS tráth. Atosaíonn `systemctl reboot --firmware-setup` díreach isteach ann.

### Sula dtosaíonn tú

Bíodh a fhios agat cad a thugann tú suas:

- Ní oibríonn geimhriú fad atá Secure Boot ar siúl.
- Ní féidir roinnt grianghraf córais níos sine a athchóiriú.

Ansin seiceáil gach ceann díobh seo:

- **Windows le BitLocker?** [Cuir BitLocker ar fionraí](#windows-and-bitlocker) sula n-athraíonn tú aon rud i do shocruithe UEFI.
- **Cothrom le dáta?** Rith `omarchy update` agus atosaigh má iarrann sé ort.
- **TPM 2.0 agus IOMMU ar siúl?** I do shocruithe UEFI, cas air **TPM 2.0**, an tslis slándála i do ríomhaire (ar a dtugtar Intel PTT nó AMD fTPM go minic), agus **IOMMU**, a chuireann fál timpeall ar a bhfuil gléasanna in ann a bhaint amach sa chuimhne (Intel VT-d nó AMD-Vi).
- **An féidir leat eochracha Secure Boot a ghlanadh?** Caithfidh do shocruithe UEFI ligean duit. Ní ligeann roinnt ríomhairí glúine, cosúil le go leor Razer Blades, agus ní féidir leo Secure Boot a úsáid fós.
- **Fós ar Limine le diosca MBR?** Sula bhféadann Omarchy athrú chuig systemd-boot le haghaidh Secure Boot, caithfidh an diosca a choinníonn do dheighilt córais EFI GPT a úsáid. Stopann an t-athrú sula ndéanann sé athruithe má aimsíonn sé MBR (`dos`).
- **Cén tosaitheoir?** Rith `omarchy boot backend`. Má deir sé `limine`, caithfidh tú an roghchlár a úsáid seachas na céimeanna thíos, mar go mbogann sé do ríomhaire chuig systemd-boot ar dtús, an tosaitheoir a theastaíonn ó Secure Boot. Tógann sé sin dhá atosú agus ní féidir é a chealú. Scriosann an bogadh do ghrianghraif chórais níos sine, agus d'fhéadfadh Windows titim den roghchlár tosaithe, mar sin déan cinnte gur féidir le roghchlár tosaithe do ríomhaire féin Windows a thosú sula dtosaíonn tú.

### Cas Secure Boot air

1. Seiceáil an bhfuil do ríomhaire réidh.

   ```bash
   sudo omarchy boot secure --check
   ```

   Mura gclónn sé aon rud, tá tú réidh. Má thuairiscíonn sé fadhb, socraigh í (féach [Fabhtcheartú](#troubleshooting)) agus rith an tseiceáil arís.

2. Má tá Omarchy Secure Boot socraithe agat cheana agus a eochracha coinnithe agat, nó má bhainistíonn tú d'eochracha le `sbctl`, scipeáil chuig céim 3. Má bhraitheann tú ar eochracha Secure Boot saincheaptha eile, stop anseo agus seiceáil leis an té a bhainistíonn na heochracha sin. Is féidir le hiad a ghlanadh stop a chur le córas oibriúcháin eile ó thosú. Seachas sin, atosaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup`, glan gach eochair Secure Boot mar a thaispeántar sa tábla thíos, ansin sábháil agus scoir.

3. Ar ais in Omarchy, cláraigh eochracha Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Ar an Snapdragon X2 HP OmniBook Ultra 14, atosaigh díreach isteach i socruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Enabled** sula dtosaíonn tú Omarchy. Ar an gcéad tosaithe díreach tar éis **Clear All Secure Boot Keys**, is féidir le firmware HP eochracha nua-chláraithe a scriosadh uair amháin (fiú agus UEFI á iontráil go díreach); má thaispeánann UEFI **Platform Key: Not Enrolled** fós, scoir gan sábháil, cláraigh uair eile, ansin cumasaigh **Secure Boot** in UEFI. Ar mhúnlaí eile, atosaigh de ghnáth.

4. Casann formhór na ríomhairí Secure Boot air leo féin tar éis seo. Mura ndéanann do cheannsa, cas air é i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin.

5. Seiceáil go bhfuil sé ag obair. Ba chóir do gach líne `PASS` a rá:

   ```bash
   sudo omarchy boot secure status
   ```

6. Má chuir tú BitLocker ar fionraí, tosaigh isteach in Windows agus [cas ar ais air é](#windows-and-bitlocker).

### Eochracha Secure Boot a ghlanadh

Roghnaigh an rogha a ghlanann **gach** eochair. Ná roghnaigh **Restore Factory Keys**, **Reset All Keys**, ná **Reset BIOS Defaults**. Athraíonn ainmneacha roghchláir idir mhúnlaí, mar sin seiceáil lámhleabhar do ríomhaire mura féidir leat é a aimsiú.

| Branda | An áit a bhfaighidh tú é |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: cumasaigh **Custom Mode**, ansin **Delete All Keys**. Fág Custom Mode ar siúl. Ar mhúnlaí a bhfuil roghchlár _Security_ InsydeH2O acu (cosúil leis an XPS 13 DX13260), socraigh **Secure Boot** go **Enabled**, **Select Secure Mode** go **Audit Mode**, ansin faoi _Expert Key Management_ cumasaigh **Custom Mode** agus socraigh **Delete all Keys** go **YES**; glac le haon chód deimhnithe a thaispeántar ar atosú. Féach [Fabhtcheartú](#troubleshooting). Má fhanann an scáileán dubh ag am tosaithe ina dhiaidh sin ar dheasc a bhfuil cárta grafaicí aici, plugáil an monatóir isteach sa mháthairchlár ina ionad sin. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ar roinnt múnlaí, ní ghlanann **Reset to Setup Mode** iad go léir. |
| **ASUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, múch **Provision Factory Default Keys**, ansin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Reset to Setup Mode_. Freagair ní hea má thairgeann sé **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nó _Boot Options_ ar OmniBook): **Clear All Secure Boot Keys**, ansin deimhnigh nuair a atosaíonn tú. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Fág **Enforce Secure Boot** ar siúl. |

### Windows agus BitLocker

Is é BitLocker criptiú diosca Windows, agus is féidir leis a eochair aisghabhála a éileamh nuair a athraíonn an socrú tosaithe. Mar sin má úsáideann tú Windows le BitLocker freisin, cuir ar fionraí é fad a shocraíonn tú Secure Boot. (Is leor fionraí anseo. Tá suiteáil Omarchy in aice le Windows difriúil: chuige sin, caithfidh BitLocker a bheith [múchta go hiomlán](04-dual-boot-install.md#bitlocker).)

Ar dtús, sábháil d'eochair aisghabhála 48 ndigit áit éigin seachas an ríomhaire seo. Ansin, sula n-athraíonn tú aon socruithe UEFI, oscail teirminéal mar riarthóir in Windows agus rith:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Nuair atá tú réidh BitLocker a chasadh ar ais air, tosaigh Windows ó roghchlár tosaithe do ríomhaire féin agus rith é seo i dteirminéal riarthóra.

```powershell
manage-bde -protectors -enable C:
```

### Múch Secure Boot

1. Má úsáideann tú Windows le BitLocker, [cuir ar fionraí ar dtús é](#windows-and-bitlocker).
2. Atosaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Disabled**.
3. Ar ais in Omarchy, rith:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Má chuir tú BitLocker ar fionraí, tosaigh isteach in Windows agus [cas ar ais air é](#windows-and-bitlocker).

### Fabhtcheartú

| Fadhb | Socrú |
|---|---|
| Luann an tseiceáil modúil DKMS | Is tiománaithe iad modúil DKMS a thóg do ríomhaire féin, agus ní féidir le Secure Boot iad sin a lódáil. Bain an pacáiste `-dkms` a ainmníonn sé agus a fhillteán atá fágtha in `/var/lib/dkms`, nó cuir leagan sínithe Omarchy ina ionad, cosúil le `linux-omarchy-nvidia-open` le haghaidh `nvidia-open-dkms`. Le haghaidh rialtóirí Xbox, rith `omarchy install gaming xbox-controllers`. Teastaíonn ó thiománaithe sínithe go mbeidh `linux-omarchy` mar d'eithne amháin, agus nach gcoinnítear siar ó nuashonruithe é. |
| Tá TPM 2.0 in easnamh | Cas air **TPM 2.0** (Intel PTT nó AMD fTPM) i do shocruithe UEFI. Má tá socrú bainc PCR ann, roghnaigh **SHA-256**. |
| Níl IOMMU ar fáil | Cas air **Intel VT-d** nó **AMD-Vi** i do shocruithe UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rith `sudo omarchy boot rebuild` agus atosaigh. |
| Earráid eochrach `immutable` le linn cláraithe | D'fhéadfadh do firmware eochair amháin a ghlanadh amháin. Má tá tú ag socrú le heochracha nua, úsáid an rogha a ghlanann **gach** eochair Secure Boot. |
| Leanann an socrú ag iarraidh ort na heochracha a ghlanadh, nó ní thairgeann an UEFI ach **Audit Mode** | Ar firmware Dell lena mbaineann, glan gach eochair Secure Boot agus roghnaigh **Audit Mode** in UEFI. Ar firmware XPS 13 DX13260 InsydeH2O (an táb _Security_), socraigh **Secure Boot** go **Enabled**, **Select Secure Mode** go **Audit Mode**, ansin faoi _Expert Key Management_ socraigh **Custom Mode** go **Enabled** agus **Delete all Keys** go **YES**, agus glac leis an gcód deimhnithe a thaispeántar ar atosú. Fanann forfheidhmiú Secure Boot múchta fad atá an firmware in Audit Mode. Tosaigh Omarchy agus oscail _Setup > Security > Secure Boot_. Roghnaigh **Re-enroll Secure Boot keys** má thairgtear é, ansin deimhnigh **Enable Secure Boot now?** agus lean treoracha atosaithe an draoi. |
| `SecureBoot=0` tar éis atosaithe | Cas air **Secure Boot** i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin. |
| Earráid `extra signature` | Rinne uirlis eile, cosúil le `sbctl sign`, comhaid tosaithe Omarchy a athshíniú. Rith `sudo omarchy boot secure status` agus úsáid `sudo sbctl remove-file <path>` le haghaidh gach conaire a liostaítear ar an líne `sbctl tracking`. Má ainmníonn an earráid an eithne, athshuiteáil í le `sudo pacman -S linux-omarchy`. Má ainmníonn sí an lódálaí, rith `sudo pacman -S systemd-boot-omarchy-signed`. Ansin rith `sudo omarchy boot rebuild`. Ná húsáid `sbctl sign` ar chomhaid Omarchy. |
| Diúltaíonn athshocrú monarchan nó athchóiriú grianghraif chórais rith | [Múch Secure Boot](#turn-off-secure-boot) ar dtús. |
