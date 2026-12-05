# Slándáil

Tógann Omarchy an tslándáil dáiríre go mór. Is córas oibriúcháin é seo atá ceaptha le húsáid chun _Obair Fhíor_ a dhéanamh sa _Domhan Fíor_, áit nach féidir le ríomhaire glúine a chailliúint éigeandáil slándála a chruthú. As an mbosca, gan aon rud le socrú agat:

- **Cripteaíonn ISO reatha Omarchy do chóras agus do chomhaid.** Úsáideann sé LUKS, an criptiú diosca caighdeánach Linux. Cosnaíonn do phasfhocal diosca do chomhaid má chailltear nó má ghoidtear do ríomhaire. D'fhéadfadh suiteálacha níos sine a bheith socraithe gan criptiú.
- **Tá an balla dóiteáin ar siúl.** Cuirtear bac ar gach trácht isteach seachas an beagán a theastaíonn ó líonra baile. Féach [an balla dóiteáin](#the-firewall).
- **Tagann réitigh slándála go tapa.** Is dáileadh rollach é Arch, an dáileadh ar a bhfuil Omarchy bunaithe, mar sin bíonn réiteach ar aon leochaileacht ar fáil chomh luath is a phacáiltear é. Rith `omarchy update` agus beidh sé agat.
- **Tagann do bhogearraí ó liosta gearr foinsí.** Féach [cá as a dtagann do bhogearraí](#where-your-software-comes-from).

Is é an chuid eile den chaibidil seo an méid is féidir leat a athrú: do phasfhocail, cathain a iarrann an meaisín iad, conas meaisín a thabhairt ar aghaidh, agus Secure Boot. Le haghaidh logáil isteach le méarlorg agus FIDO2, féach [fíordheimhniú crua-earraí](38-hardware-authentication.md).

## Ag athrú do phasfhocal

Tá dhá phasfhocal ag suiteáil chriptithe: osclaíonn ceann an tiomántán ag am tosaithe, is le haghaidh logáil isteach agus `sudo` an ceann eile. Déanann an socrú an dá cheann mar an gcéanna, agus athraíonn _Update > Password_ i roghchlár Omarchy (`Super + Space`) an dá cheann le chéile, mar sin fanann siad mar an gcéanna. Iarrann sé phasfhocal reatha an tiomántáin, ansin an ceann nua, athraíonn sé ceann an tiomántáin, agus ansin socraíonn sé do phasfhocal logála isteach le bheith mar an gcéanna leis.

- Ar mheaisín gan criptiú tiomántáin, ní athraíonn sé ach do phasfhocal logála isteach.
- Má chuirtear isteach ar athrú, rith _Update > Password_ arís. Iarrann sé an pasfhocal a osclaíonn an tiomántán anois, críochnaíonn sé an t-athrú, agus socraíonn sé do phasfhocal logála isteach leis.
- Chun pasfhocal tiomántáin chriptithe eile a athrú, rith `omarchy drive password` i teirminéal.

## sudo gan phasfhocal

Uaireanta ba mhaith leat go stopfadh `sudo` ag iarraidh ort, is minice nuair a bhíonn gníomhaire AI ag déanamh píosa fada oibre córais duit. Fiafraíonn _Setup > Security > Passwordless Sudo_ cá fhad a cheadófar rochtain: **15 nóiméad**, **1 Uair**, **1 Lá**, nó **Go Buan**. Feictear deilbhín rabhaidh dearg in aice leis na táscairí eile sa bharra uachtarach fad atá rochtain gníomhach. Cliceáil é nó rith an t-ordú arís chun rochtain a mhúchadh. Is féidir leat do líon nóiméad féin (ó 1 go 1440) a chur ar aghaidh freisin le `omarchy sudo passwordless 30`, nó úsáid `omarchy sudo passwordless permanent`.

Éagann rochtain uainithe go huathoibríoch, lena n-áirítear díreach tar éis athdhúiseacht ó fhionraí a chuaigh thar an spriocdháta. Cuireann atosaigh an ríomhaire deireadh léi go luath. Maireann rochtain bhuan trí atosuithe agus fanann sí cumasaithe go dtí go ndíchumasaíonn tú í.

Is féidir le nuashonrú Omarchy deireadh a chur le rochtain uainithe go luath. Agus má thuairiscíonn an t-ordú earráid údaraithe nó glantacháin, réitigh í sula ndéanann tú iarracht arís: ní chiallaíonn earráid go bhfuil rochtain gan phasfhocal múchta.

Bí soiléir faoi seo: fad atá sé ar siúl, is féidir le haon rud atá ag rith mar do úsáideoir aon rud a dhéanamh mar root gan a bheith fiafraíthe de. Sin é an pointe ar fad, agus sin é an riosca ar fad freisin.

## Logáil isteach gan phasfhocal

Caithfidh roinnt meaisíní tosú gan éinne ann chun pasfhocal an diosca a chlóscríobh: meaisín cianda, freastalaí baile, nó ceann atá tugtha agat do ghníomhaire. Cuireann _Setup > Security > Passwordless Login_ eochair a osclaíonn an diosca isteach san íomhá tosaithe, mar sin tosnaíonn an meaisín díreach chuig do dheasc, don **chéad tosú eile**, don **3 thosú eile**, nó **I gcónaí**. Stopann dúiseacht ó chodladh ag iarraidh do phasfhocail ort freisin. Rith arís é chun é a mhúchadh, rud a bhaineann an eochair den diosca.

Fad atá sé ar siúl, ní chosnaíonn an criptiú an meaisín a thuilleadh i gcoinne duine a thógann é: taistealaíonn an eochair leis. Ná cuir ar siúl é ach chomh fada is a theastaíonn sé uait. (Le haghaidh suiteálacha gan lámh ar mheaisíní den sórt sin, féach [suiteálacha gan duine i láthair](06-unattended-installs.md).)

## Gníomhaire SSH

Má tá pasabhras ag d'eochair SSH, iarrtar ort é gach uair a dhéanann tú `ssh` nó `git push`. Coinníonn gníomhaire SSH an eochair dhíghlasáilte duit, mar sin clóscríobhann tú an pasabhras uair amháin. Ní ritheann Omarchy ceann as an mbosca, ach is céim amháin é a chur ar siúl:

1. Roghnaigh _Setup > Security > SSH Agent_ i roghchlár Omarchy.
2. Logáil amach agus ar ais isteach, mar sin tá a fhios ag gach aip faoi.

An chéad uair a úsáideann tú eochair le pasabhras, iarrann dialóg ort é, leis an rogha é a mheabhrú i d'fháinne eochracha mar sin ní iarrfar ort arís é.

Chun é a mhúchadh, roghnaigh _Remove > Services > SSH Agent_, agus logáil amach agus ar ais isteach.

Má úsáideann tú 1Password do d'eochracha SSH, ní theastaíonn sé seo uait. Tá a ghníomhaire féin ag 1Password.

## An balla dóiteáin

Tá an balla dóiteáin ar siúl de réir réamhshocraithe agus cuireann sé bac ar gach trácht isteach, le cúpla eisceacht:

| Ceadaithe isteach | Cén fáth |
| --- | --- |
| Port 53317 | Comhroinnt comhad [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Ligeann sé do phrintéirí agus gléasanna eile ar do líonra a chéile a aimsiú. Fógraíonn sé ainm do ríomhaire ansin freisin. |
| Ping, DHCP, agus fionnachtain UPnP | Lamháltais chaighdeánacha UFW, lena n-áirítear seoladh a fháil ó do ródaire |
| Ceisteanna DNS ó choimeádáin Docker | Glactar leo ach amháin ag seoladh droichid Docker (172.17.0.1), réiteoir an ríomhaire féin, ó na raonta seoltaí príobháideacha a thugann Docker dá choimeádáin |

Tá dhá rud eile faoi ghlas a mbeifeá ag súil go mbeidís oscailte b'fhéidir:

- **Tá SSH múchta** go dtí go gcuireann tú ar siúl é via _Setup > Security > SSHD_, a údaraíonn d'eochair SSH, a mhúchann logálacha isteach le pasfhocal, agus ansin amháin a osclaíonn port 22 (teorannaithe ó thaobh ráta in aghaidh ionsaithe brúidiúla).
- **Ní féidir le Docker poirt a oscailt don domhan de thaisme.** Úsáideann Omarchy socrú [ufw-docker](https://github.com/chaifeng/ufw-docker) chun do choimeádáin a choinneáil ó bheith nochta.

## Cá as a dtagann do bhogearraí

De réir réamhshocraithe, ní bhraitheann Omarchy ach ar phacáistí ó stórtha core/extra/multilib Arch féin (stórtha Arch Linux ARM ar mheaisíní ARM) agus óna Stór Pacáistí Omarchy féin. Is féidir leat bogearraí a shuiteáil ón AUR, ach ní dhéanann an bhunsuiteáil amhlaidh. Ní tharraingíonn ach cúpla suiteáil roghnach, cosúil leis na brabhsálaithe tríú páirtí, ón AUR.

Tá bonneagar dáileacháin Omarchy (na ISOanna, pacáistí Omarchy, scáthán Arch) arna óstáil ar CDN Cloudflare, taobh thiar dá chosaint DDoS, a choinníonn ar fáil é. Tá gach rud sínithe, féach [eochracha síniúcháin](#signing-keys).

## Meaisín atá úsáidte agat a thabhairt ar aghaidh

Má tá do mheaisín á thabhairt agat do dhuine eile, ní gá duit é a athshuiteáil. Rith _Remove > Factory Reset_ i roghchlár Omarchy, clóscríobh `reset` chun deimhniú, cuir isteach do phasfhocal criptithe tiomántáin má iarrtar ort, agus atosnaigh.

Scriosann sé sin gach cuntas úsáideora agus gach rud in `/home`, caitheann sé amach na pacáistí agus athruithe córais ar fad a rinne tú ó shuiteáil, agus glanann sé céannacht an mheaisín: naisc líonra, eochracha óstach, agus ar fad. Is é an treoraí socraithe ón gcéad tosú a thagann ar ais, réidh dá úinéir nua a n-ainm féin agus pasfhocal a chur isteach, a osclaíonn an tiomántán freisin má tá sé criptithe.

Trí rud le fios ar dtús:

- Oibríonn sé trí athchóiriú a dhéanamh ar an [snapshot](48-system-snapshots.md) bunlíne a thógann an suiteálaí, mar sin níl sé ar fáil ach ar mheaisíní a suiteáladh ó ISO Omarchy.
- Ní scriosadh slán é athshocrú monarchan. Ar thiomántán neamhchriptithe scriosann sé do chomhaid, agus ar cheann criptithe athraíonn sé an pasfhocal gan an méid a bhí ann a athchriptiú. Má bhí na sonraí íogair, úsáid nós imeachta scriosta slán mhonaróir an tiomántáin sula n-athshuiteálann tú agus sula dtugann tú an meaisín ar aghaidh.
- Má chuir tú Secure Boot ar siúl, [múch é](#turn-off-secure-boot) roimh an athshocrú. Téann meaisín a aistríodh go systemd-boot le haghaidh Secure Boot ar ais chuig a bhunlódaire tosaithe, mar sin socraíonn a úinéir nua Secure Boot ón tús.

## Eochracha Síniúcháin

Tá gach ISO agus pacáiste Omarchy sínithe, mar sin is féidir leat a sheiceáil gurb é an méid a d'íoslódáil tú an méid a d'fhoilsigh Omarchy. Is é `40DFB630FF42BCFFB047046CF0134EE680CAC571` an eochair phoiblí do shínithe ISO ar fad agus do phacáistí stóir Omarchy ([fíoraigh ag openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Tá sé sa phacáiste `omarchy/omarchy-keyring` freisin, agus is é sin an chaoi a sroicheann aon athrú eochrach amach anseo do mheaisín.

Is féidir leat an síniú d'aon eisiúint ISO a aimsiú trí `.sig` a chur lena URL, cosúil le `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, nó `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Tosaíonn ISOanna eagrán na Síne le `omarchy-cn` ina ionad, cosúil le `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Cuireann Secure Boot ar do ríomhaire a sheiceáil go bhfuil an lódálaí tosaithe (an clár beag a thosaíonn Omarchy) agus an eithne sínithe sula dtosaíonn sé iad, mar sin ní féidir le haon rud ar cuireadh isteach air lódáil ag am tosaithe. Ní theastaíonn sé uait don úsáid laethúil, ach tá sé ag teastáil ó roinnt cluichí, cosúil le [Fortnite](23-gaming.md#fortnite).

Oibríonn sé ar fhormhór ríomhairí Intel agus AMD. Níl sé ar fáil ar mheaisíní ARM (ríomhairí glúine RTX Spark, an DGX Spark, ríomhairí glúine Snapdragon, an Raspberry Pi), Macanna, an Steam Deck, ná an HP ZBook Ultra G3a 16. Tá réiteach codlata ag teastáil ón ZBook a thagann salach ar Secure Boot.

Is é _Setup > Security > Secure Boot_ i roghchlár Omarchy (`Super + Space`) an bealach is éasca é a shocrú, a threoraíonn tú trí gach rud thíos agus a athosclaíonn tar éis gach atosaithe. Mura bhfuil an mhír roghchláir sin ann, níl Secure Boot ar fáil ar an suiteáil seo. Is iad na céimeanna thíos an rud céanna déanta de láimh.

Tarlaíonn roinnt céimeanna i do shocruithe UEFI, an scáileán socraithe firmware ar a dtugtaí an BIOS tráth. Atosnaíonn `systemctl reboot --firmware-setup` díreach isteach ann.

### Sula dtosaíonn tú

Bíodh a fhios agat cad a thugann tú suas:

- Ní oibríonn an geimhriú fad atá Secure Boot ar siúl.
- Ní féidir roinnt snapshots níos sine a athchóiriú.

Ansin seiceáil gach ceann díobh seo:

- **Windows le BitLocker?** [Cuir BitLocker ar fionraí](#windows-and-bitlocker) sula n-athraíonn tú aon rud i do shocruithe UEFI.
- **Suas chun dáta?** Rith `omarchy update` agus atosnaigh má iarrann sé ort.
- **TPM 2.0 agus IOMMU ar siúl?** I do shocruithe UEFI, cuir **TPM 2.0** ar siúl, an tslis slándála i do ríomhaire (ar a dtugtar Intel PTT nó AMD fTPM go minic), agus **IOMMU**, a chuireann fál ar an méid is féidir le gléasanna a bhaint amach sa chuimhne (Intel VT-d nó AMD-Vi).
- **An féidir leat eochracha Secure Boot a ghlanadh?** Caithfidh do shocruithe UEFI ligean duit. Ní ligeann roinnt ríomhairí glúine, cosúil le go leor Razer Blades, duit, agus ní féidir leo Secure Boot a úsáid go fóill.
- **Cén lódálaí tosaithe?** Rith `omarchy boot backend`. Má deir sé `limine`, caithfidh tú an roghchlár a úsáid seachas na céimeanna thíos, mar go n-aistríonn sé do ríomhaire ar dtús go systemd-boot, an lódálaí tosaithe a theastaíonn ó Secure Boot. Tógann sé sin dhá atosú agus ní féidir é a chealú. Scriosann an t-aistriú do snapshots níos sine, agus d'fhéadfadh Windows titim den roghchlár tosaithe, mar sin déan cinnte gur féidir le roghchlár tosaithe do ríomhaire féin Windows a thosú sula dtosaíonn tú.

### Cuir Secure Boot ar siúl

1. Seiceáil an bhfuil do ríomhaire réidh.

   ```bash
   sudo omarchy boot secure --check
   ```

   Mura gclóbhuailann sé aon rud, tá tú réidh. Má thuairiscíonn sé fadhb, réitigh í (féach [Fabhtcheartú](#troubleshooting)) agus rith an tseiceáil arís.

2. Má tá Secure Boot Omarchy socraithe agat cheana agus a eochracha coinnithe agat, nó má bhainistíonn tú d'eochracha le `sbctl`, téigh ar aghaidh go céim 3. Má bhraitheann tú ar eochracha Secure Boot saincheaptha eile, stop anseo agus seiceáil leis an té a bhainistíonn na heochracha sin. Is féidir le hiad a ghlanadh córas oibriúcháin eile a stopadh ó thosú. Seachas sin, atosnaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup`, glan gach eochair Secure Boot mar a thaispeántar sa tábla thíos, ansin sábháil agus scoir.

3. Ar ais in Omarchy, cuir Secure Boot ar siúl agus atosnaigh:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Casann formhór ríomhairí Secure Boot ar siúl leo féin ina dhiaidh seo. Mura ndéanann do cheannsa, cuir ar siúl é i do shocruithe UEFI. Ar bhoird ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin.

5. Seiceáil go bhfuil sé ag obair. Ba chóir do gach líne `PASS` a rá:

   ```bash
   sudo omarchy boot secure status
   ```

6. Má chuir tú BitLocker ar fionraí, tosnaigh isteach i Windows agus [cas ar ais air é](#windows-and-bitlocker).

### Eochracha Secure Boot a ghlanadh

Roghnaigh an rogha a ghlanann **gach** eochair. Ná roghnaigh **Restore Factory Keys**, **Reset All Keys**, nó **Reset BIOS Defaults**. Athraíonn ainmneacha roghchláir idir samhlacha, mar sin seiceáil lámhleabhar do ríomhaire mura féidir leat é a aimsiú.

| Branda | Cá bhfaighidh tú é |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: cumasaigh **Custom Mode**, ansin **Delete All Keys**. Fág Custom Mode ar siúl. Má fhanann an scáileán dubh ag am tosaithe ina dhiaidh sin ar dheasc le cárta grafaicí, plugáil an monatóir isteach sa mhátharchlár ina ionad. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ar roinnt samhlacha, ní ghlanann **Reset to Setup Mode** iad ar fad. |
| **ASUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, múch **Provision Factory Default Keys**, ansin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Reset to Setup Mode_. Freagair diúltach má thairgeann sé **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, ansin deimhnigh nuair a atosnaíonn tú. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Fág **Enforce Secure Boot** ar siúl. |

### Windows agus BitLocker

Is criptiú diosca Windows é BitLocker, agus is féidir leis a eochair athshlánaithe a éileamh nuair a athraíonn an socrú tosaithe. Mar sin má úsáideann tú Windows le BitLocker freisin, cuir ar fionraí é fad a shocraíonn tú Secure Boot. (Is leor é a chur ar fionraí anseo. Tá suiteáil Omarchy in aice le Windows difriúil: chuige sin, caithfear BitLocker a [mhúchadh go hiomlán](04-dual-boot-install.md#bitlocker).)

Ar dtús, sábháil d'eochair athshlánaithe 48 ndigit áit éigin eile seachas an ríomhaire seo. Ansin, sula n-athraíonn tú aon socruithe UEFI, oscail teirminéal mar riarthóir in Windows agus rith:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Nuair atá tú réidh BitLocker a chur ar siúl arís, tosaigh Windows ó roghchlár tosaithe do ríomhaire féin agus rith é seo i teirminéal riarthóra.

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

4. Má chuir tú BitLocker ar fionraí, tosnaigh isteach i Windows agus [cas ar ais air é](#windows-and-bitlocker).

### Fabhtcheartú

| Fadhb | Réiteach |
|---|---|
| Luann an tseiceáil modúil DKMS | Is tiománaithe iad modúil DKMS a thóg do ríomhaire féin, agus ní féidir le Secure Boot iad sin a lódáil. Bain an pacáiste `-dkms` a ainmníonn sé agus a fhillteán atá fágtha in `/var/lib/dkms`, nó cuir leagan sínithe Omarchy ina ionad, cosúil le `linux-omarchy-nvidia-open` in ionad `nvidia-open-dkms`. Le haghaidh rialaitheoirí Xbox, rith `omarchy install gaming xbox-controllers`. Teastaíonn ó thiománaithe sínithe gurb é `linux-omarchy` an t-aon eithne atá agat, agus nach gcoinnítear siar ó nuashonruithe é. |
| Tá TPM 2.0 ar iarraidh | Cuir **TPM 2.0** (Intel PTT nó AMD fTPM) ar siúl i do shocruithe UEFI. Má tá socrú bainc PCR ann, roghnaigh **SHA-256**. |
| Níl IOMMU ar fáil | Cuir **Intel VT-d** nó **AMD-Vi** ar siúl i do shocruithe UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rith `sudo omarchy boot rebuild` agus atosnaigh. |
| Earráid eochrach `immutable` le linn cláraithe | D'fhéadfadh go ndearna do firmware ach eochair amháin a ghlanadh. Má tá tú ag socrú le heochracha nua, úsáid an rogha a ghlanann **gach** eochair Secure Boot. |
| `SecureBoot=0` tar éis atosaithe | Cuir **Secure Boot** ar siúl i do shocruithe UEFI. Ar bhoird ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin. |
| Earráid `extra signature` | Rinne uirlis eile, cosúil le `sbctl sign`, comhaid tosaithe Omarchy a athshíniú. Rith `sudo omarchy boot secure status` agus úsáid `sudo sbctl remove-file <path>` do gach cosán atá liostaithe ar an líne `sbctl tracking`. Má ainmníonn an earráid an eithne, athshuiteáil é le `sudo pacman -S linux-omarchy`. Má ainmníonn sí an lódálaí, rith `sudo pacman -S systemd-boot-omarchy-signed`. Ansin rith `sudo omarchy boot rebuild`. Ná úsáid `sbctl sign` ar chomhaid Omarchy. |
| Diúltaíonn athshocrú monarchan nó athchóiriú snapshot rith | [Múch Secure Boot](#turn-off-secure-boot) ar dtús. |
