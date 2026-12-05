# Slándáil

Tógann Omarchy slándáil go fíorthromchúiseach. Tá sé seo ceaptha a bheith ina chóras oibriúcháin is féidir leat a úsáid chun _Fíorobair_ a dhéanamh sa _Domhan Réalta_, áit nach féidir le ríomhaire glúine a chailliúint géarchéim slándála a chruthú. Díreach as an mbosca, gan aon rud le socrú agat:

- **Criptíonn an ISO reatha de Omarchy do chóras agus do chomhaid.** Úsáideann sé LUKS, an criptiú diosca caighdeánach ar Linux. Cosnaíonn pasfhocal do dhiosca do chomhaid má chailltear nó má ghoidtear do ríomhaire. Seans gur suiteáladh suiteálacha níos sine gan criptiú.
- **Tá an balla dóiteáin ar siúl.** Cuirtear bac ar an trácht go léir a thagann isteach seachas an beagán a theastaíonn ó líonra baile. Féach [an balla dóiteáin](#the-firewall).
- **Tagann socruithe slándála go tapa.** Is dáileadh rollach é Arch, an dáileadh ar a bhfuil Omarchy bunaithe, mar sin bíonn socrú ar aon leochaileacht ar fáil chomh luath is a phacáiltear é. Rith `omarchy update` agus beidh sé agat.
- **Tagann do bhogearraí ó liosta gearr foinsí.** Féach [cá as a dtagann do bhogearraí](#where-your-software-comes-from).

Baineann an chuid eile den chaibidil seo leis an méid is féidir leat a athrú: do phasfhocail, cathain a iarrann an meaisín iad, conas meaisín a thabhairt ar aghaidh, agus Secure Boot. Maidir le logáil isteach le méarloirg agus FIDO2, féach [fíordheimhniú crua-earraí](38-hardware-authentication.md).

## Do phasfhocail a athrú

Tá dhá phasfhocal ag suiteáil chriptithe: osclaíonn ceann an tiomántán ag am tosaithe, agus is don logáil isteach agus do `sudo` an ceann eile. Déanann an socrú mar an gcéanna iad, agus athraíonn _Update > Password_ i roghchlár Omarchy (`Super + Space`) an dá cheann le chéile, mar sin fanann siad mar an gcéanna. Iarrann sé pasfhocal reatha an tiomántáin, ansin an ceann nua, athraíonn sé ceann an tiomántáin, agus ansin socraíonn sé do phasfhocal logála isteach le bheith ag teacht leis.

- Ar mheaisín gan criptiú tiomántáin, athraíonn sé do phasfhocal logála isteach amháin.
- Má chuirtear isteach ar athrú, rith _Update > Password_ arís. Iarrann sé an pasfhocal a osclaíonn an tiomántán anois, críochnaíonn sé an t-athrú, agus socraíonn sé do phasfhocal logála isteach leis.
- Chun pasfhocal tiomántáin chriptithe eile a athrú, rith `omarchy drive password` i dteirminéal.

## sudo gan pasfhocal

Uaireanta bíonn tú ag iarraidh ar `sudo` éirí as a bheith ag fiafraí, go minic nuair a bhíonn gníomhaire AI ag déanamh seal fada oibre córais duit. Fiafraíonn _Setup > Security > Passwordless Sudo_ cá fhad a cheadófar rochtain: **15 nóiméad**, **1 Uair**, **1 Lá**, nó **Go Buan**. Feictear deilbhín rabhaidh dearg in aice leis na táscairí eile sa bharra uachtarach fad a bhíonn an rochtain gníomhach. Cliceáil é nó rith an t-ordú arís chun an rochtain a mhúchadh. Is féidir leat do líon nóiméad féin (ó 1 go 1440) a chur ar aghaidh freisin le `omarchy sudo passwordless 30`, nó `omarchy sudo passwordless permanent` a úsáid.

Téann rochtain uainithe in éag go huathoibríoch, lena n-áirítear díreach tar éis atosú ó fhionraí a chuaigh thar an spriocdháta. Cuireann atosú an ríomhaire deireadh léi go luath. Mairfidh rochtain bhuán trí atosuithe agus fanfaidh sí cumasaithe go dtí go ndíchumasaíonn tú í.

Is féidir le nuashonrú Omarchy deireadh a chur le rochtain uainithe go luath. Agus má thuairiscíonn an t-ordú earráid údaraithe nó glanta, réitigh í sula ndéanann tú iarracht arís: ní chiallaíonn earráid go bhfuil rochtain gan pasfhocal múchta.

Bí soiléir faoi seo: fad a bhíonn sí ar siúl, is féidir le haon rud atá ag rith mar d'úsáideoir aon rud a dhéanamh mar root gan a bheith fiafraíthe de. Sin é an pointe ar fad, agus sin é an riosca ar fad freisin.

## Logáil isteach gan pasfhocal

Caithfidh roinnt meaisíní tosú gan aon duine ann chun pasfhocal an diosca a chlóscríobh: meaisín cianda, freastalaí baile, nó ceann a thug tú do ghníomhaire. Cuireann _Setup > Security > Passwordless Login_ eochair a osclaíonn an diosca isteach san íomhá tosaithe, mar sin tosaíonn an meaisín díreach chuig do dheasc, don **Chéad tosú eile**, don **Chéad 3 thosú eile**, nó **I gcónaí**. Scoirfidh dúiseacht ó chodladh de phasfhocal a iarraidh ort freisin. Rith arís é chun é a mhúchadh, rud a bhainfidh an eochair den diosca.

Fad a bhíonn sé ar siúl, ní chosnaíonn an criptiú an meaisín a thuilleadh i gcoinne duine a thógann é: taistealaíonn an eochair leis. Ná cuir ar siúl é ach chomh fada is a theastaíonn sé uait. (Maidir le suiteálacha gan freastal ar mheaisíní den sórt sin, féach [suiteálacha gan freastal](06-unattended-installs.md).)

## Gníomhaire SSH

Má tá pasfhrása ag d'eochair SSH, iarrtar ort é gach uair a dhéanann tú `ssh` nó `git push`. Coinníonn gníomhaire SSH an eochair dhíghlasáilte duit, mar sin clóscríobhann tú an pasfhrása uair amháin. Ní ritheann Omarchy ceann díreach as an mbosca, ach is céim amháin é chun é a chur ar siúl:

1. Roghnaigh _Setup > Security > SSH Agent_ i roghchlár Omarchy.
2. Logáil amach agus isteach arís, ionas go mbeidh a fhios ag gach aip faoi.

An chéad uair a úsáideann tú eochair le pasfhrása, iarrann dialóg ort é, leis an rogha é a mheabhrú i d'fháinne eochracha ionas nach n-iarrfar ort arís é.

Chun é a mhúchadh, roghnaigh _Remove > Services > SSH Agent_, agus logáil amach agus isteach arís.

Má úsáideann tú 1Password do d'eochracha SSH, ní theastaíonn sé seo uait. Tá a ghníomhaire féin ag 1Password.

## An balla dóiteáin

Tá an balla dóiteáin ar siúl de réir réamhshocraithe agus cuireann sé bac ar an trácht go léir a thagann isteach, le cúpla eisceacht:

| Ceadaithe isteach | Cén fáth |
| --- | --- |
| Port 53317 | Comhroinnt comhad [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Ligeann sé do phrintéirí agus do ghléasanna eile ar do líonra a chéile a aimsiú. Fógraíonn sé ainm do ríomhaire ansin freisin. |
| Ping, DHCP, agus fionnachtain UPnP | Ceadaithe caighdeánacha UFW, lena n-áirítear seoladh a fháil ó do ródaire |
| Ceisteanna DNS ó choimeádáin Docker | Glactar leo amháin ag seoladh droichid Docker (172.17.0.1), réiteoir an ríomhaire féin, ó na raonta seoltaí príobháideacha a thugann Docker dá choimeádáin |

Tá dhá rud eile faoi ghlas a shílfeá a bheadh oscailte:

- **Tá SSH múchta** go dtí go gcuireann tú ar siúl é via _Setup > Security > SSHD_, a údarú d'eochair SSH, a mhúchann logálacha isteach le pasfhocal, agus a osclaíonn port 22 ansin amháin (teoranta ó thaobh ráta i gcoinne brúidiúlachta).
- **Ní féidir le Docker poirt a oscailt don domhan de thaisme.** Úsáideann Omarchy an socrú [ufw-docker](https://github.com/chaifeng/ufw-docker) chun do choimeádáin a choinneáil ó bheith nochta.

## Cá as a dtagann do bhogearraí

De réir réamhshocraithe, ní bhraitheann Omarchy ach ar phacáistí ó stórais core/extra/multilib Arch féin (stórais Arch Linux ARM ar mheaisíní ARM) agus ar a Stór Pacáistí Omarchy féin. Is féidir leat bogearraí a shuiteáil ón AUR, ach ní dhéanann an tsuiteáil bhunúsach é. Ní tharraingíonn ach cúpla suiteáil roghnach, cosúil leis na brabhsálaithe tríú páirtí, ón AUR.

Tá bonneagar dáilte Omarchy (na ISOanna, pacáistí Omarchy, scáthán Arch) á óstáil ar CDN Cloudflare, taobh thiar dá chosaint DDoS, a choinníonn ar fáil é. Tá gach rud sínithe, féach [eochracha sínithe](#signing-keys).

## Meaisín a d'úsáid tú cheana a thabhairt ar aghaidh

Má tá tú ag tabhairt do mheaisín do dhuine eile, ní gá duit é a athshuiteáil. Rith _Remove > Factory Reset_ i roghchlár Omarchy, clóscríobh `reset` chun a dheimhniú, cuir isteach pasfhocal criptithe do thiomántáin má iarrtar é, agus atosnaigh.

Scriosann sin gach cuntas úsáideora agus gach rud in `/home`, caitheann sé amach na pacáistí agus na hathruithe córais go léir a rinne tú ó shuiteáladh é, agus glanann sé céannacht an mheaisín: naisc líonra, eochracha óstaigh, agus gach rud. Is é an rud a thagann ar ais an treoraí socraithe ón gcéad tosú, réidh dá úinéir nua a n-ainm féin agus pasfhocal a chur isteach, a osclaíonn an tiomántán freisin má tá sé criptithe.

Trí rud ar chóir duit a bheith ar an eolas fúthu ar dtús:

- Oibríonn sé trí athchóiriú a dhéanamh ar an [seat](48-system-snapshots.md) bunlíne a thógann an suiteálaí, mar sin níl sé ar fáil ach ar mheaisíní a suiteáladh ón ISO Omarchy.
- Ní scriosadh slán é athshocrú monarchan. Ar thiomántán neamhchriptithe scriosann sé do chomhaid, agus ar cheann criptithe athraíonn sé an pasfhocal gan an méid a bhí ann a athchriptiú. Má bhí na sonraí íogair, úsáid nós imeachta scriosta slán mhonaróir an tiomántáin sula ndéanann tú athshuiteáil agus an meaisín a thabhairt ar aghaidh.
- Má chuir tú Secure Boot ar siúl, [múch é](#turn-off-secure-boot) roimh an athshocrú. Téann meaisín a aistríodh go systemd-boot le haghaidh Secure Boot ar ais go dtí a lódálaí tosaithe bunaidh, mar sin socraíonn a úinéir nua Secure Boot ón tús.

## Eochracha Sínithe

Tá gach ISO agus pacáiste Omarchy sínithe, mar sin is féidir leat a sheiceáil gurb é an rud a d'íoslódáil tú an rud a d'fhoilsigh Omarchy. Is é `40DFB630FF42BCFFB047046CF0134EE680CAC571` an eochair phoiblí do shínithe ISO go léir agus do phacáistí stóir Omarchy ([fíoraigh ag openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Tá sé sa phacáiste `omarchy/omarchy-keyring` freisin, agus is é sin an chaoi a sroicheann aon athrú eochrach amach anseo do mheaisín.

Is féidir leat an síniú d'aon eisiúint ISO a fháil trí `.sig` a chur lena URL, cosúil le `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, nó `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Tosaíonn ISOanna eagrán na Síne le `omarchy-cn` ina ionad sin, cosúil le `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Cuireann Secure Boot ar do ríomhaire a sheiceáil go bhfuil an lódálaí tosaithe (an clár beag a thosaíonn Omarchy) agus an eithne sínithe sula dtosaíonn sé iad, mar sin ní féidir le haon rud ar cuireadh isteach air lódáil ag am tosaithe. Ní theastaíonn sé uait le haghaidh úsáide laethúla, ach teastaíonn ó roinnt cluichí é, cosúil le [Fortnite](23-gaming.md#fortnite).

Oibríonn sé ar fhormhór na ríomhairí pearsanta Intel agus AMD, agus ar mheaisíní UEFI ARM64 le TPM 2.0, ARM SMMU, agus an eithne ARM64 sínithe (`linux-omarchy-efi-signed`, cosúil le ríomhairí glúine Snapdragon a dtacaítear leo). Níl sé ar fáil ar Macanna, ar an Raspberry Pi, ar an Steam Deck, ar an HP ZBook Ultra G3a 16, ná ar mheaisíní ARM gan TPM 2.0 nó gan bhainistíocht eochracha UEFI Secure Boot. Teastaíonn réiteach sealadach codlata ón ZBook a thagann i gcoinne Secure Boot.

Is é an bealach is éasca é a shocrú ná _Setup > Security > Secure Boot_ i roghchlár Omarchy (`Super + Space`), a shiúlann trí gach rud thíos tú agus a athosclaíonn tar éis gach atosaithe. Mura bhfuil an mhír roghchláir sin ann, níl Secure Boot ar fáil ar an tsuiteáil seo. Is iad na céimeanna thíos an rud céanna déanta de láimh.

Tarlaíonn go leor céimeanna i do shocruithe UEFI, an scáileán socraithe firmware ar a dtugtaí an BIOS tráth. Atosaíonn `systemctl reboot --firmware-setup` díreach isteach ann.

### Sula dtosaíonn tú

Bí ar an eolas faoin méid a thugann tú suas:

- Ní oibríonn geimhriú fad a bhíonn Secure Boot ar siúl.
- Ní féidir roinnt seatanna níos sine a athchóiriú.

Ansin seiceáil gach ceann díobh seo:

- **Windows le BitLocker?** [Cuir BitLocker ar fionraí](#windows-and-bitlocker) sula n-athraíonn tú aon rud i do shocruithe UEFI.
- **Cothrom le dáta?** Rith `omarchy update` agus atosnaigh má iarrann sé ort é.
- **TPM 2.0 agus IOMMU ar siúl?** I do shocruithe UEFI, cuir ar siúl **TPM 2.0**, an tslis slándála i do ríomhaire (ar a dtugtar Intel PTT nó AMD fTPM go minic), agus **IOMMU**, a chuireann fál ar an méid is féidir le gléasanna a bhaint amach sa chuimhne (Intel VT-d nó AMD-Vi).
- **An féidir leat eochracha Secure Boot a ghlanadh?** Caithfidh do shocruithe UEFI ligean duit é. Ní ligeann roinnt ríomhairí glúine, cosúil le go leor Razer Blades, é, agus ní féidir leo Secure Boot a úsáid go fóill.
- **Cén lódálaí tosaithe?** Rith `omarchy boot backend`. Má deir sé `limine`, caithfidh tú an roghchlár a úsáid seachas na céimeanna thíos, mar bogann sé do ríomhaire go systemd-boot ar dtús, an lódálaí tosaithe a theastaíonn ó Secure Boot. Tógann sin dhá atosú agus ní féidir é a chealú. Scriosann an bogadh do sheatanna níos sine, agus seans go dtitfidh Windows den roghchlár tosaithe, mar sin déan cinnte gur féidir le roghchlár tosaithe do ríomhaire féin Windows a thosú sula dtosaíonn tú.

### Secure Boot a chur ar siúl

1. Seiceáil an bhfuil do ríomhaire réidh.

   ```bash
   sudo omarchy boot secure --check
   ```

   Mura gclóbhuailfidh sé aon rud, tá tú réidh. Má thuairiscíonn sé fadhb, réitigh í (féach [Fabhtcheartú](#troubleshooting)) agus rith an tseiceáil arís.

2. Má tá Omarchy Secure Boot socraithe agat cheana agus a eochracha coinnithe agat, nó má bhainistíonn tú d'eochracha le `sbctl`, scipeáil go céim 3. Má bhraitheann tú ar eochracha saincheaptha Secure Boot eile, stop anseo agus seiceáil leis an té a bhainistíonn na heochracha sin. Is féidir le hiad a ghlanadh córas oibriúcháin eile a stopadh ó thosú. Seachas sin, atosnaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup`, glan gach eochair Secure Boot mar a thaispeántar sa tábla thíos, ansin sábháil agus scoir.

3. Ar ais in Omarchy, cláraigh eochracha Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Ar an Snapdragon X2 HP OmniBook Ultra 14, atosnaigh díreach isteach i socruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Enabled** sula dtosaíonn tú Omarchy. Ar an gcéad tosú díreach tar éis **Clear All Secure Boot Keys**, is féidir le firmware HP eochracha nua-chláraithe a scriosadh uair amháin (fiú nuair a théann tú isteach in UEFI go díreach); má thaispeánann UEFI **Platform Key: Not Enrolled** fós, scoir gan sábháil, cláraigh uair amháin eile, ansin cumasaigh **Secure Boot** in UEFI. Ar mhúnlaí eile, atosnaigh mar is gnách.

4. Casann formhór na ríomhairí Secure Boot orthu féin ina dhiaidh seo. Mura ndéanann do cheannsa é, cuir ar siúl é i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin.

5. Seiceáil go bhfuil sé ag obair. Ba chóir do gach líne `PASS` a rá:

   ```bash
   sudo omarchy boot secure status
   ```

6. Má chuir tú BitLocker ar fionraí, tosaigh isteach in Windows agus [cuir ar siúl arís é](#windows-and-bitlocker).

### Eochracha Secure Boot a ghlanadh

Roghnaigh an rogha a ghlanann **gach** eochair. Ná roghnaigh **Restore Factory Keys**, **Reset All Keys**, ná **Reset BIOS Defaults**. Athraíonn ainmneacha roghchláir idir mhúnlaí, mar sin seiceáil lámhleabhar do ríomhaire mura féidir leat é a fháil.

| Branda | Cá bhfaighidh tú é |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: cumasaigh **Custom Mode**, ansin **Delete All Keys**. Fág Custom Mode ar siúl. Má fhanann an scáileán dubh ag an am tosaithe ina dhiaidh sin ar dheasc le cárta grafaicí, plugáil an monatóir isteach sa mhátharchlár ina ionad sin. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ar roinnt múnlaí, ní ghlanann **Reset to Setup Mode** iad go léir. |
| **ASUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, múch **Provision Factory Default Keys**, ansin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Reset to Setup Mode_. Freagair ní hea má thairgeann sé **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nó _Boot Options_ ar OmniBook): **Clear All Secure Boot Keys**, ansin deimhnigh nuair a atosnaíonn tú. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Fág **Enforce Secure Boot** ar siúl. |

### Windows agus BitLocker

Is é BitLocker criptiú diosca Windows, agus is féidir leis a eochair aisghabhála a éileamh nuair a athraíonn an socrú tosaithe. Mar sin má úsáideann tú Windows le BitLocker freisin, cuir ar fionraí é fad a shocraíonn tú Secure Boot. (Is leor é a chur ar fionraí anseo. Tá suiteáil Omarchy in aice le Windows difriúil: chuige sin, caithfidh BitLocker a bheith [múchta go hiomlán](04-dual-boot-install.md#bitlocker).)

Ar dtús, sábháil d'eochair aisghabhála 48 ndigit áit éigin eile seachas an ríomhaire seo. Ansin, sula n-athraíonn tú aon socruithe UEFI, oscail teirminéal mar riarthóir in Windows agus rith:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Nuair a bheidh tú réidh BitLocker a chur ar siúl arís, tosaigh Windows ó roghchlár tosaithe do ríomhaire féin agus rith é seo i dteirminéal riarthóra.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot a mhúchadh

1. Má úsáideann tú Windows le BitLocker, [cuir ar fionraí é](#windows-and-bitlocker) ar dtús.
2. Atosnaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Disabled**.
3. Ar ais in Omarchy, rith:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Má chuir tú BitLocker ar fionraí, tosaigh isteach in Windows agus [cuir ar siúl arís é](#windows-and-bitlocker).

### Fabhtcheartú

| Fadhb | Socrú |
|---|---|
| Luann an tseiceáil modúil DKMS | Is tiománaithe iad modúil DKMS a thóg do ríomhaire féin, agus ní féidir le Secure Boot iad sin a lódáil. Bain an pacáiste `-dkms` a ainmníonn sé agus a fhillteán atá fágtha in `/var/lib/dkms`, nó cuir leagan sínithe Omarchy ina ionad, cosúil le `linux-omarchy-nvidia-open` in ionad `nvidia-open-dkms`. Le haghaidh rialtáin Xbox, rith `omarchy install gaming xbox-controllers`. Teastaíonn ó thiománaithe sínithe gurb é `linux-omarchy` an t-aon eithne agat, agus nach gcoinnítear siar ó nuashonruithe é. |
| Tá TPM 2.0 ar iarraidh | Cuir **TPM 2.0** (Intel PTT nó AMD fTPM) ar siúl i do shocruithe UEFI. Má tá socrú bainc PCR ann, roghnaigh **SHA-256**. |
| Níl IOMMU ar fáil | Cuir **Intel VT-d** nó **AMD-Vi** ar siúl i do shocruithe UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rith `sudo omarchy boot rebuild` agus atosnaigh. |
| Earráid eochrach `immutable` le linn cláraithe | Seans nár ghlan do firmware ach eochair amháin. Má tá tú ag socrú le heochracha nua, úsáid an rogha a ghlanann **gach** eochair Secure Boot. |
| `SecureBoot=0` tar éis atosaithe | Cuir **Secure Boot** ar siúl i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin. |
| Earráid `extra signature` | Rinne uirlis eile, cosúil le `sbctl sign`, comhaid tosaithe Omarchy a athshíniú. Rith `sudo omarchy boot secure status` agus úsáid `sudo sbctl remove-file <path>` do gach conair a liostaítear ar an líne `sbctl tracking`. Má ainmníonn an earráid an eithne, athshuiteáil í le `sudo pacman -S linux-omarchy`. Má ainmníonn sí an lódálaí, rith `sudo pacman -S systemd-boot-omarchy-signed`. Ansin rith `sudo omarchy boot rebuild`. Ná húsáid `sbctl sign` ar chomhaid Omarchy. |
| Diúltaíonn athshocrú monarchan nó athchóiriú seata rith | [Múch Secure Boot](#turn-off-secure-boot) ar dtús. |
