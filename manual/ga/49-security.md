# Slándáil

Tá slándáil fíorthábhachtach do Omarchy. Tá sé i gceist gur córas oibriúcháin é seo is féidir leat a úsáid chun _Real Work_ a dhéanamh sa _Real World_, áit nach féidir le ríomhaire glúine a chailliúint éigeandáil slándála a chruthú. Díreach as an mbosca, gan aon rud le socrú agat:

- **Cuireann an ISO reatha de Omarchy do chóras agus do chomhaid faoi chriptiú.** Úsáideann sé LUKS, an criptiú diosca caighdeánach Linux. Cosnaíonn pasfhocal do dhiosca do chomhaid má chailltear nó má ghoidtear do ríomhaire. D'fhéadfadh suiteálacha níos sine a bheith socraithe gan chriptiú.
- **Tá an balla dóiteáin ar siúl.** Cuirtear bac ar an trácht isteach go léir ach amháin an méid beag a theastaíonn ó líonra baile. Féach [an balla dóiteáin](#the-firewall).
- **Tagann deisiúcháin slándála go tapa.** Is dáileadh rollach é Arch, an dáileadh ar a bhfuil Omarchy bunaithe, mar sin bíonn deisiú ar aon leochaileacht ar fáil chomh luath agus a phacáistítear é. Rith `omarchy update` agus beidh sé agat.
- **Tagann do bhogearraí ó liosta gearr foinsí.** Féach [cá as a dtagann do bhogearraí](#where-your-software-comes-from).

Is é an chuid eile den chaibidil seo na rudaí is féidir leat a athrú: do phasfhocail, cathain a iarrann an meaisín iad, conas meaisín a thabhairt ar aghaidh, agus Secure Boot. Le haghaidh logáil isteach le méarlorg agus FIDO2, féach [fíordheimhniú crua-earraí](38-hardware-authentication.md).

## Ag athrú do phasfhocail

Tá dhá phasfhocal ag suiteáil chriptithe: osclaíonn ceann an tiomántán ag am tosaithe, is le haghaidh logáil isteach agus `sudo` an ceann eile. Déanann an socrú mar an gcéanna iad, agus athraíonn _Nuashonrú > Pasfhocal_ i roghchlár Omarchy (`Super + Space`) an dá cheann le chéile, mar sin fanann siad mar an gcéanna. Iarrann sé pasfhocal reatha an tiomántáin, ansin an ceann nua, athraíonn sé pasfhocal an tiomántáin, agus ansin socraíonn sé do phasfhocal logála isteach le bheith mar an gcéanna leis.

- Ar mheaisín gan criptiú tiomántáin, ní athraíonn sé ach do phasfhocal logála isteach.
- Má chuirtear isteach ar athrú, rith _Nuashonrú > Pasfhocal_ arís. Iarrann sé an pasfhocal a osclaíonn an tiomántán anois, críochnaíonn sé an t-athrú, agus socraíonn sé do phasfhocal logála isteach chuige sin.
- Chun pasfhocal tiomántáin chriptithe eile a athrú, rith `omarchy drive password` i teirminéal.

## sudo gan phasfhocal

Uaireanta ba mhaith leat go stopfadh `sudo` ag iarraidh, go minic nuair a bhíonn gníomhaire AI ag déanamh tréimhse fada oibre córais duit. Fiafraíonn _Socrú > Slándáil > Sudo gan Phasfhocal_ cé chomh fada a cheadófar rochtain: **15 nóiméad**, **1 Uair**, **1 Lá**, nó **Go Buan**. Feictear deilbhín rabhaidh dearg in aice leis na táscairí eile sa bharra uachtarach fad atá an rochtain gníomhach. Cliceáil é nó rith an t-ordú arís chun an rochtain a mhúchadh. Is féidir leat do líon féin nóiméad (ó 1 go 1440) a chur ar aghaidh freisin le `omarchy security passwordless sudo 30`, nó `omarchy security passwordless sudo permanent` a úsáid.

Téann rochtain uainithe in éag go huathoibríoch, lena n-áirítear díreach tar éis athchromadh ó fhionraí a chuaigh thar an spriocdháta. Cuireann atosaigh an ríomhaire deireadh leis go luath. Maireann rochtain bhuan trí atosuithe agus fanann sí cumasaithe go dtí go ndíchumasaíonn tú í.

Is féidir le nuashonrú Omarchy deireadh luath a chur le rochtain uainithe. Agus má thuairiscíonn an t-ordú earráid údaraithe nó glanta, réitigh í sula ndéanann tú iarracht arís: ní chiallaíonn earráid go bhfuil rochtain gan phasfhocal múchta.

Bí soiléir faoi seo: fad atá sé ar siúl, is féidir le haon rud a ritheann mar d'úsáideoir aon rud a dhéanamh mar root gan a bheith fiafraíthe de. Sin é an pointe ar fad, agus sin é an riosca ar fad freisin.

## Logáil isteach gan phasfhocal

Caithfidh roinnt meaisíní tosú gan aon duine ann chun pasfhocal an diosca a chlóscríobh: meaisín cianda, freastalaí baile, nó ceann a thug tú do ghníomhaire. Cuireann _Socrú > Slándáil > Logáil Isteach gan Phasfhocal_ eochair a osclaíonn an diosca isteach san íomhá tosaithe, mar sin tosaíonn an meaisín díreach chuig do deasc, don **Chéad tosú eile**, na **Chéad 3 thosú eile**, nó **I gcónaí**. Stopann dúiseacht ó chodladh ag iarraidh do phasfhocail ort freisin. Rith arís é chun é a mhúchadh, rud a bhaineann an eochair ón diosca.

Fad atá sé ar siúl, ní chosnaíonn an criptiú an meaisín a thuilleadh i gcoinne duine a thógann é: taistealaíonn an eochair leis. Ná cuir ar siúl é ach chomh fada agus a theastaíonn uait é. (Le haghaidh suiteálacha gan duine i láthair de mheaisíní den sórt sin, féach [suiteálacha gan duine i láthair](06-unattended-installs.md).)

## Gníomhaire SSH

Má tá frása pas ag d'eochair SSH, iarrtar ort é gach uair a dhéanann tú `ssh` nó `git push`. Coinníonn gníomhaire SSH an eochair dhíghlasáilte duit, mar sin clóscríobhann tú an frása pas uair amháin. Ní ritheann Omarchy ceann díreach as an mbosca, ach is céim amháin é chun é a chur ar siúl:

1. Roghnaigh _Socrú > Slándáil > Gníomhaire SSH_ i roghchlár Omarchy.
2. Logáil amach agus isteach arís, ionas go mbeidh a fhios ag gach aip faoi.

An chéad uair a úsáideann tú eochair le frása pas, iarrann dialóg ort é, leis an rogha é a mheabhrú i d'fháinne eochracha ionas nach n-iarrfar ort arís é.

Chun é a mhúchadh, roghnaigh _Bain > Seirbhísí > Gníomhaire SSH_, agus logáil amach agus isteach arís.

Má úsáideann tú 1Password do d'eochracha SSH, ní gá duit é seo. Tá a ghníomhaire féin ag 1Password.

## An balla dóiteáin

Tá an balla dóiteáin ar siúl de réir réamhshocraithe agus cuireann sé bac ar an trácht isteach go léir, le roinnt eisceachtaí:

| Ceadaithe isteach | Cén fáth |
| --- | --- |
| Port 53317 | Comhroinnt comhad [LocalSend](https://localsend.org/) |
| DNS Ilchraolta (port 5353) | Ligeann sé do phrintéirí agus gléasanna eile ar do líonra a chéile a aimsiú. Fógraíonn sé ainm do ríomhaire ansin freisin. |
| Ping, DHCP, agus fionnachtain UPnP | Lamháltais chaighdeánacha UFW, lena n-áirítear seoladh a fháil ó do ródaire |
| Ceisteanna DNS ó choimeádáin Docker | Glactar leo ach amháin ag seoladh droichid Docker (172.17.0.1), réiteoir an ríomhaire féin, ó na raonta seoltaí príobháideacha a thugann Docker dá choimeádáin |

Tá dhá rud eile faoi ghlas a shílfeá a bheith oscailte b'fhéidir:

- **Tá SSH múchta** go dtí go gcuireann tú ar siúl é trí _Socrú > Slándáil > SSHD_, a údaraíonn d'eochair SSH, a mhúchann logálacha isteach le pasfhocal, agus ansin amháin a osclaíonn port 22 (teorantach ó thaobh ráta i gcoinne brúidiúlachta).
- **Ní féidir le Docker poirt a oscailt don domhan de thaisme.** Úsáideann Omarchy an socrú [ufw-docker](https://github.com/chaifeng/ufw-docker) chun do choimeádáin a choinneáil ó bheith nochta.

## Cá as a dtagann do bhogearraí

De réir réamhshocraithe, ní bhraitheann Omarchy ach ar phacáistí ó stórtha core/extra/multilib Arch féin (Arch Linux ARM's ar mheaisíní ARM) agus a Stór Pacáistí Omarchy féin. Is féidir leat bogearraí a shuiteáil ón AUR, ach ní dhéanann an tsuiteáil bhunúsach é. Ní tharraingíonn ach cúpla suiteáil roghnach, cosúil leis na brabhsálaithe tríú páirtí, ón AUR.

Tá bonneagar dáilte Omarchy (na ISOanna, pacáistí Omarchy, scáthán Arch) á óstáil ar CDN Cloudflare, taobh thiar dá chosaint DDoS, a choinníonn ar fáil é. Tá gach rud sínithe, féach [eochracha síniúcháin](#signing-keys).

## Meaisín a d'úsáid tú cheana a thabhairt ar aghaidh

Má tá tú ag tabhairt do mheaisín do dhuine eile, ní gá duit é a athshuiteáil. Rith _Bain > Athshocrú Monarcha_ i roghchlár Omarchy, clóscríobh `reset` chun deimhniú, cuir isteach pasfhocal criptithe do thiomántáin má iarrtar ort, agus atosaigh.

Scriosann sé sin gach cuntas úsáideora agus gach rud in `/home`, caitheann sé amach na pacáistí agus na hathruithe córais go léir a rinne tú ón suiteáil, agus glanann sé céannacht an mheaisín: naisc líonra, eochracha óstaigh, agus gach rud. Is é an rud a thagann ar ais suas ná an draoi socraithe ón gcéad tosú, réidh dá úinéir nua a n-ainm féin agus pasfhocal a chur isteach, a osclaíonn an tiomántán freisin má tá sé criptithe.

Trí rud ar chóir duit a fhios a bheith agat ar dtús:

- Oibríonn sé trí [seat](48-system-snapshots.md) bhunlíne an suiteálaí a athchóiriú, mar sin níl sé ar fáil ach ar mheaisíní a suiteáladh ón ISO Omarchy.
- Ní scriosadh slán é athshocrú monarchan. Ar thiomántán neamhchriptithe scriosann sé do chomhaid, agus ar cheann criptithe athraíonn sé an pasfhocal gan athchriptiú a dhéanamh ar an méid a bhí ann. Má bhí na sonraí íogair, úsáid nós imeachta scriosta slán mhonaróir an tiomántáin sula ndéanann tú athshuiteáil agus an meaisín a thabhairt ar aghaidh.
- Má chuir tú Secure Boot ar siúl, [múch é](#turn-off-secure-boot) roimh an athshocrú. Téann meaisín a bhogadh go systemd-boot le haghaidh Secure Boot ar ais chuig a bhunlódaire tosaithe, mar sin socraíonn a úinéir eile Secure Boot ón tús.

## Eochracha Síniúcháin

Tá gach ISO agus pacáiste Omarchy sínithe, ionas gur féidir leat a sheiceáil gurb é an rud a d'íoslódáil tú an rud a d'fhoilsigh Omarchy. Is é `40DFB630FF42BCFFB047046CF0134EE680CAC571` an eochair phoiblí do shínithe ISO go léir agus do phacáistí stóir Omarchy ([fíoraigh ag openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Tá sé sa phacáiste `omarchy/omarchy-keyring` freisin, agus is é sin an chaoi a sroicheann aon athrú eochrach amach anseo do mheaisín.

Is féidir leat síniú aon eisiúna ISO a aimsiú trí `.sig` a chur lena URL, cosúil le `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, nó `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Tosaíonn ISOanna eagrán na Síne le `omarchy-cn` ina ionad, cosúil le `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Cuireann Secure Boot ar do ríomhaire a sheiceáil go bhfuil an lódálaí tosaithe (an clár beag a thosaíonn Omarchy) agus an eithne sínithe sula dtosaíonn sé iad, ionas nach féidir le haon rud a ndearnadh cur isteach air lódáil ag am tosaithe. Ní gá duit é le haghaidh úsáid laethúil, ach tá sé ag teastáil ó roinnt cluichí, cosúil le [Fortnite](23-gaming.md#fortnite).

Oibríonn sé ar fhormhór ríomhairí Intel agus AMD, agus ar mheaisíní UEFI ARM64 le TPM 2.0, ARM SMMU, agus an eithne ARM64 sínithe (`linux-omarchy-efi-signed`, amhail ríomhairí glúine Snapdragon a dtacaítear leo). Níl sé ar fáil ar Macanna, an Raspberry Pi, an Steam Deck, an HP ZBook Ultra G3a 16, nó meaisíní ARM gan TPM 2.0 nó bainistíocht eochracha UEFI Secure Boot. Tá réiteach codlata ag teastáil ón ZBook a thagann salach ar Secure Boot.

Is é an bealach is éasca chun é a shocrú ná _Socrú > Slándáil > Secure Boot_ i roghchlár Omarchy (`Super + Space`), a shiúlann trí gach rud thíos tú agus a athosclaíonn tar éis gach atosaithe. Mura bhfuil an mhír roghchláir sin ann, níl Secure Boot ar fáil ar an tsuiteáil seo. Is iad na céimeanna thíos an rud céanna déanta de láimh.

Tarlaíonn roinnt céimeanna i do shocruithe UEFI, an scáileán socraithe firmware ar a dtugtaí an BIOS roimhe seo. Atosaíonn `systemctl reboot --firmware-setup` díreach isteach ann.

### Sula dtosaíonn tú

Bíodh a fhios agat cad a thugann tú suas:

- Ní oibríonn geimhriú fad atá Secure Boot ar siúl.
- Ní féidir roinnt seatanna níos sine a athchóiriú.

Ansin seiceáil gach ceann díobh seo:

- **Windows le BitLocker?** [Cuir BitLocker ar fionraí](#windows-and-bitlocker) sula n-athraíonn tú aon rud i do shocruithe UEFI.
- **Suas chun dáta?** Rith `omarchy update` agus atosaigh má iarrann sé ort.
- **TPM 2.0 agus IOMMU ar siúl?** I do shocruithe UEFI, cuir **TPM 2.0** ar siúl, an tslis slándála i do ríomhaire (ar a dtugtar Intel PTT nó AMD fTPM go minic), agus **IOMMU**, a chuireann fál ar an méid is féidir le gléasanna a bhaint amach sa chuimhne (Intel VT-d nó AMD-Vi).
- **An féidir leat eochracha Secure Boot a ghlanadh?** Caithfidh do shocruithe UEFI ligean duit. Ní ligeann roinnt ríomhairí glúine, cosúil le go leor Razer Blades, agus ní féidir leo Secure Boot a úsáid fós.
- **Fós ar Limine le diosca MBR?** Sula bhféadfaidh Omarchy aistriú go systemd-boot le haghaidh Secure Boot, caithfidh an diosca a bhfuil do dheighilt córais EFI air GPT a úsáid. Stopann an t-athrú sula ndéanann sé athruithe má aimsíonn sé MBR (`dos`).
- **Cén lódálaí tosaithe?** Rith `omarchy boot backend`. Má deir sé `limine`, caithfidh tú an roghchlár a úsáid seachas na céimeanna thíos, mar bogann sé do ríomhaire go systemd-boot ar dtús, an lódálaí tosaithe a theastaíonn ó Secure Boot. Tógann sé sin dhá atosú agus ní féidir é a chealú. Scriosann an bogadh do sheatanna níos sine, agus d'fhéadfadh Windows titim den roghchlár tosaithe, mar sin déan cinnte gur féidir le roghchlár tosaithe do ríomhaire féin Windows a thosú sula dtosaíonn tú.

### Cas Secure Boot air

1. Seiceáil an bhfuil do ríomhaire réidh.

   ```bash
   sudo omarchy boot secure --check
   ```

   Mura bpriontálann sé rud ar bith, tá tú réidh. Má thuairiscíonn sé fadhb, deisigh í (féach [Fabhtcheartú](#troubleshooting)) agus rith an seiceáil arís.

2. Má tá Secure Boot Omarchy socraithe agat cheana agus a eochracha coinnithe agat, nó má bhainistíonn tú d'eochracha le `sbctl`, scipeáil go céim 3. Má bhraitheann tú ar eochracha saincheaptha Secure Boot eile, stop anseo agus seiceáil le cibé duine a bhainistíonn na heochracha sin. Is féidir le hiad a ghlanadh córas oibriúcháin eile a stopadh ó thosú. Seachas sin, atosaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup`, glan gach eochair Secure Boot mar a thaispeántar sa tábla thíos, ansin sábháil agus scoir.

3. Ar ais in Omarchy, cláraigh eochracha Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Ar an Snapdragon X2 HP OmniBook Ultra 14, atosaigh díreach isteach i socruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Enabled** sula dtosaíonn tú Omarchy. Ar an gcéad tosú díreach tar éis **Clear All Secure Boot Keys**, is féidir le firmware HP eochracha nua-chláraithe a scriosadh uair amháin (fiú nuair a théann tú isteach in UEFI go díreach); má thaispeánann UEFI **Platform Key: Not Enrolled** fós, scoir gan sábháil, cláraigh arís uair amháin eile, ansin cumasaigh **Secure Boot** in UEFI. Ar mhúnlaí eile, atosaigh mar is gnách.

4. Aistríonn formhór ríomhairí Secure Boot ar siúl leo féin ina dhiaidh seo. Mura ndéanann do cheannsa, cuir ar siúl é i do shocruithe UEFI. Ar bhoird ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin.

5. Seiceáil go bhfuil sé ag obair. Ba chóir do gach líne `PASS` a rá:

   ```bash
   sudo omarchy boot secure status
   ```

6. Má chuir tú BitLocker ar fionraí, tosaigh isteach i Windows agus [cas ar ais air é](#windows-and-bitlocker).

### Eochracha Secure Boot a ghlanadh

Roghnaigh an rogha a ghlanann **gach** eochair. Ná roghnaigh **Restore Factory Keys**, **Reset All Keys**, nó **Reset BIOS Defaults**. Athraíonn ainmneacha roghchláir idir mhúnlaí, mar sin seiceáil lámhleabhar do ríomhaire mura féidir leat é a aimsiú.

| Branda | Cá bhfaighidh tú é |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: cumasaigh **Custom Mode**, ansin **Delete All Keys**. Fág Custom Mode ar siúl. Má fhanann an scáileán dubh ag am tosaithe ina dhiaidh sin ar deasc le cárta grafaicí, plugáil an monatóir isteach sa mháthairchlár ina ionad. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ar roinnt múnlaí, ní ghlanann **Reset to Setup Mode** iad go léir. |
| **ASUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, múch **Provision Factory Default Keys**, ansin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Reset to Setup Mode_. Freagair ní hea má thairgeann sé **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nó _Boot Options_ ar OmniBook): **Clear All Secure Boot Keys**, ansin deimhnigh nuair a atosaíonn tú. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Fág **Enforce Secure Boot** ar siúl. |

### Windows agus BitLocker

Is é BitLocker criptiú diosca Windows, agus is féidir leis a eochair athshlánaithe a éileamh nuair a athraíonn an socrú tosaithe. Mar sin má úsáideann tú Windows le BitLocker freisin, cuir ar fionraí é fad a shocraíonn tú Secure Boot. (Tá fionraí go leor anseo. Tá suiteáil Omarchy in aice le Windows difriúil: chuige sin, caithfidh BitLocker a bheith [múchta go hiomlán](04-dual-boot-install.md#bitlocker).)

Ar dtús, sábháil d'eochair athshlánaithe 48 ndigit áit éigin seachas an ríomhaire seo. Ansin, sula n-athraíonn tú aon socruithe UEFI, oscail teirminéal mar riarthóir in Windows agus rith:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Nuair a bheidh tú réidh BitLocker a chur ar siúl arís, tosaigh Windows ó roghchlár tosaithe do ríomhaire féin agus rith é seo i dteirminéal riarthóra.

```powershell
manage-bde -protectors -enable C:
```

### Cas Secure Boot as

1. Má úsáideann tú Windows le BitLocker, [cuir ar fionraí é](#windows-and-bitlocker) ar dtús.
2. Atosaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Disabled**.
3. Ar ais in Omarchy, rith:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Má chuir tú BitLocker ar fionraí, tosaigh isteach i Windows agus [cas ar ais air é](#windows-and-bitlocker).

### Fabhtcheartú

| Fadhb | Deisiú |
|---|---|
| Luann an seiceáil modúil DKMS | Is tiománaithe iad modúil DKMS a thóg do ríomhaire é féin, agus ní féidir le Secure Boot iad sin a lódáil. Bain an pacáiste `-dkms` a ainmníonn sé agus a fhillteán iarmharach in `/var/lib/dkms`, nó cuir leagan sínithe Omarchy ina ionad, amhail `linux-omarchy-nvidia-open` le haghaidh `nvidia-open-dkms`. Le haghaidh rialtóirí Xbox, rith `omarchy install gaming xbox-controllers`. Teastaíonn ó thiománaithe sínithe gurb é `linux-omarchy` an t-aon eithne atá agat, agus nach gcoinnítear siar ó nuashonruithe é. |
| Tá TPM 2.0 ar iarraidh | Cuir **TPM 2.0** (Intel PTT nó AMD fTPM) ar siúl i do shocruithe UEFI. Má tá socrú bainc PCR ann, roghnaigh **SHA-256**. |
| Níl IOMMU ar fáil | Cuir **Intel VT-d** nó **AMD-Vi** ar siúl i do shocruithe UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rith `sudo omarchy boot rebuild` agus atosaigh. |
| Earráid eochrach `immutable` le linn cláraithe | D'fhéadfadh do firmware eochair amháin a bheith glanta aige amháin. Má tá tú ag socrú le heochracha nua, úsáid an rogha a ghlanann **gach** eochair Secure Boot. |
| `SecureBoot=0` tar éis atosaithe | Cuir **Secure Boot** ar siúl i do shocruithe UEFI. Ar bhoird ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin. |
| Earráid `extra signature` | Rinne uirlis eile, amhail `sbctl sign`, comhaid tosaithe Omarchy a athshíniú. Rith `sudo omarchy boot secure status` agus úsáid `sudo sbctl remove-file <path>` do gach cosán a liostaítear ar an líne `sbctl tracking`. Má ainmníonn an earráid an eithne, athshuiteáil í le `sudo pacman -S linux-omarchy`. Má ainmníonn sé an lódálaí, rith `sudo pacman -S systemd-boot-omarchy-signed`. Ansin rith `sudo omarchy boot rebuild`. Ná húsáid `sbctl sign` ar chomhaid Omarchy. |
| Diúltaíonn athshocrú monarchan nó athchóiriú seat rith | [Múch Secure Boot](#turn-off-secure-boot) ar dtús. |
