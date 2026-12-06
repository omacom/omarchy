# Slándáil

Tá slándáil thar a bheith tábhachtach ag Omarchy. Tá sé i gceist gur córas oibriúcháin é seo is féidir leat a úsáid chun _Obair Fhíor_ a dhéanamh sa _Domhan Fíor_, áit nach féidir le ríomhaire glúine a chailliúint géarchéim slándála a chruthú. As an mbosca, gan aon rud le socrú agat:

- **Criptíonn an Omarchy ISO reatha do chóras agus do chomhaid.** Úsáideann sé LUKS, an criptiú diosca caighdeánach Linux. Cosnaíonn pasfhocal do dhiosca do chomhaid má chailltear nó má ghoidtear do ríomhaire. D'fhéadfadh suiteálacha níos sine a bheith curtha ar bun gan criptiú.
- **Tá an balla dóiteáin ar siúl.** Cuirtear bac ar an trácht isteach go léir ach amháin an méid beag a theastaíonn ó líonra baile. Féach [an balla dóiteáin](#the-firewall).
- **Tagann réitigh slándála go tapa.** Is dáileadh rollach é Arch, an dáileadh ar a bhfuil Omarchy bunaithe, mar sin bíonn réiteach ar aon leochaileacht ar fáil a luaithe a phacáiltear é. Rith `omarchy update` agus beidh sé agat.
- **Tagann do bhogearraí ó liosta gairid foinsí.** Féach [cad as a dtagann do bhogearraí](#where-your-software-comes-from).

Is é an chuid eile den chaibidil seo na rudaí is féidir leat a athrú: do phasfhocail, cathain a iarrann an meaisín iad, conas meaisín a thabhairt ar aghaidh, agus Secure Boot. Maidir le logáil isteach le méarlorg agus FIDO2, féach [fíordheimhniú crua-earraí](38-hardware-authentication.md).

## Do phasfhocail a athrú

Bíonn dhá phasfhocal ag suiteáil chriptithe: osclaíonn ceann an tiomántán ag am tosaithe, agus is don logáil isteach agus do `sudo` an ceann eile. Déanann an socrú mar an gcéanna iad, agus athraíonn _Nuashonrú > Pasfhocal_ i roghchlár Omarchy (`Super + Space`) an dá cheann le chéile, mar sin fanann siad mar an gcéanna. Iarrann sé pasfhocal reatha an tiomántáin, ansin an ceann nua, athraíonn sé ceann an tiomántáin, agus ansin socraíonn sé do phasfhocal logála isteach chun a bheith ag teacht leis.

- Ar mheaisín gan criptiú tiomántáin, athraíonn sé do phasfhocal logála isteach amháin.
- Má chuirtear isteach ar athrú, rith _Nuashonrú > Pasfhocal_ arís. Iarrann sé an pasfhocal a osclaíonn an tiomántán faoi láthair, críochnaíonn sé an t-athrú, agus socraíonn sé do phasfhocal logála isteach dó.
- Chun pasfhocal tiomántáin chriptithe eile a athrú, rith `omarchy drive password` i gcríochfort.

## Sudo gan pasfhocal

Uaireanta ba mhaith leat go stopfadh `sudo` ag iarraidh, go minic nuair a bhíonn gníomhaire AI ag déanamh tréimhse fada oibre córais duit. Fiafraíonn _Socrú > Slándáil > Sudo Gan Pasfhocal_ cá fhad a cheadófar rochtain: **15 nóiméad**, **1 Uair**, **1 Lá**, nó **Go Buan**. Feictear deilbhín rabhaidh dearg in aice leis na táscairí eile sa bharra uachtarach fad atá an rochtain gníomhach. Cliceáil é nó rith an t-ordú arís chun an rochtain a mhúchadh. Is féidir leat do líon féin nóiméad a chur ar aghaidh freisin (ó 1 go 1440) le `omarchy security passwordless sudo 30`, nó `omarchy security passwordless sudo permanent` a úsáid.

Téann rochtain uainithe in éag go huathoibríoch, lena n-áirítear díreach tar éis atosú ó fhionraí a chuaigh thar an spriocdháta. Cuireann atosú an ríomhaire deireadh léi go luath. Mairfidh rochtain bhuan trí atosuithe agus fanfaidh sí cumasaithe go dtí go ndíchumasaíonn tú í.

Is féidir le nuashonrú Omarchy deireadh a chur le rochtain uainithe go luath. Agus má thuairiscíonn an t-ordú earráid údaraithe nó glantacháin, réitigh í sula ndéanann tú iarracht arís: ní chiallaíonn earráid go bhfuil rochtain gan pasfhocal múchta.

Bí soiléirsúileach faoi seo: fad atá sé ar siúl, is féidir le haon rud atá ag rith mar d'úsáideoir aon rud a dhéanamh mar root gan ceist a chur. Sin an pointe ar fad, agus sin an riosca ar fad freisin.

## Logáil isteach gan pasfhocal

Caithfidh roinnt meaisíní tosú gan aon duine ann chun pasfhocal an diosca a chlóscríobh: meaisín iargúlta, freastalaí baile, nó ceann a thug tú do ghníomhaire. Cuireann _Socrú > Slándáil > Logáil Isteach Gan Pasfhocal_ eochair a osclaíonn an diosca isteach san íomhá tosaithe, mar sin tosnaíonn an meaisín díreach chuig do dheasc, don **Chéad tosú eile**, do na **3 thosú eile**, nó **I gcónaí**. Stopann dúiseacht ó chodladh ag iarraidh do phasfhocail freisin. Rith arís é chun é a mhúchadh, rud a bhaineann an eochair ón diosca.

Fad atá sé ar siúl, ní chosnaíonn an criptiú an meaisín a thuilleadh i gcoinne duine a thógann é: taistealaíonn an eochair leis. Ná cuir ar siúl é ach chomh fada agus is gá duit é. (Maidir le suiteálacha gan lámh ar mheaisíní den sórt sin, féach [suiteálacha gan duine i láthair](06-unattended-installs.md).)

## Gníomhaire SSH

Má tá pasabhras ag d'eochair SSH, iarrtar ort é gach uair a dhéanann tú `ssh` nó `git push`. Coinníonn gníomhaire SSH an eochair dhíghlasáilte duit, mar sin clóscríobhann tú an pasabhras uair amháin. Ní ritheann Omarchy ceann as an mbosca, ach is céim amháin é chun é a chur ar siúl:

1. Roghnaigh _Socrú > Slándáil > Gníomhaire SSH_ i roghchlár Omarchy.
2. Logáil amach agus ar ais isteach, ionas go mbeidh a fhios ag gach aip faoi.

An chéad uair a úsáideann tú eochair le pasabhras, iarrann dialóg é, leis an rogha é a mheabhrú i d'fháinne eochracha ionas nach n-iarrtar ort arís é.

Chun é a mhúchadh, roghnaigh _Baint > Seirbhísí > Gníomhaire SSH_, agus logáil amach agus ar ais isteach.

Má úsáideann tú 1Password do d'eochracha SSH, ní theastaíonn sé seo uait. Tá a ghníomhaire féin ag 1Password.

## An balla dóiteáin

Tá an balla dóiteáin ar siúl de réir réamhshocraithe agus cuireann sé bac ar an trácht isteach go léir, le roinnt eisceachtaí:

| Ceadaithe isteach | Cén fáth |
| --- | --- |
| Port 53317 | Comhroinnt comhad [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Ligeann sé do phrintéirí agus gléasanna eile ar do líonra a chéile a aimsiú. Fógraíonn sé ainm do ríomhaire ansin freisin. |
| Ping, DHCP, agus fionnachtain UPnP | Ceaduithe caighdeánacha UFW, lena n-áirítear seoladh a fháil ó do ródaire |
| Ceisteanna DNS ó choimeádáin Docker | Glactar leo amháin ag seoladh dhroichead Docker (172.17.0.1), réiteoir an ríomhaire féin, ó na raonta seoltaí príobháideacha a thugann Docker dá choimeádáin |

Tá dhá rud eile faoi ghlas a mbeifeá ag súil b'fhéidir a bheith oscailte:

- **Tá SSH múchta** go dtí go gcuireann tú ar siúl é trí _Socrú > Slándáil > SSHD_, a údaróidh d'eochair SSH, a mhúchann logálacha isteach le pasfhocal, agus a osclaíonn port 22 ansin amháin (teoranta ó thaobh ráta in aghaidh brute force).
- **Ní féidir le Docker portanna a oscailt don domhan de thaisme.** Úsáideann Omarchy an socrú [ufw-docker](https://github.com/chaifeng/ufw-docker) chun do choimeádáin a choinneáil ó bheith nochta.

## Cad as a dtagann do bhogearraí

De réir réamhshocraithe, ní bhraitheann Omarchy ach ar phacáistí ó stórtha core/extra/multilib Arch féin (iad siúd de chuid Arch Linux ARM ar mheaisíní ARM) agus óna Omarchy Package Repository féin. Is féidir leat bogearraí a shuiteáil ón AUR, ach ní dhéanann an bhunsuiteáil é. Ní tharraingíonn ach roinnt suiteálacha roghnacha, amhail na brabhsálaithe tríú páirtí, ón AUR.

Tá bonneagar dáilte Omarchy (na ISOanna, pacáistí Omarchy, scáthán Arch) á óstáil ar CDN Cloudflare, taobh thiar dá chosaint DDoS, a choinníonn ar fáil é. Tá gach rud sínithe, féach [eochracha síniúcháin](#signing-keys).

## Meaisín atá úsáidte agat cheana a thabhairt ar aghaidh

Má tá tú ag tabhairt do mheaisín do dhuine eile, ní gá duit é a athshuiteáil. Rith _Baint > Athshocrú Monarcha_ i roghchlár Omarchy, clóscríobh `reset` chun deimhniú, cuir isteach pasfhocal criptithe do thiomántáin má iarrtar é, agus atosaigh.

Scriosann sé sin gach cuntas úsáideora agus gach rud in `/home`, caitheann sé ar shiúl na pacáistí agus na hathruithe córais go léir a rinne tú ó suiteáladh é, agus glanann sé céannacht an mheaisín: naisc líonra, eochracha óstaigh, agus gach rud. Is é an rud a thagann ar ais an draoi socraithe ón gcéad tosú, réidh dá úinéir nua a n-ainm féin agus pasfhocal a chur isteach, rud a osclaíonn an tiomántán freisin má tá sé criptithe.

Trí rud le fios ar dtús:

- Oibríonn sé trí [seat an mheaisín](48-system-snapshots.md) bonnlíne a thógann an suiteálaí a athbhunú, mar sin níl sé ar fáil ach ar mheaisíní a suiteáladh ón Omarchy ISO.
- Ní scriosadh slán é athshocrú monarcha. Ar thiomántán neamhchriptithe scriosann sé do chomhaid, agus ar cheann criptithe athraíonn sé an pasfhocal gan an méid a bhí ann a athchriptiú. Má bhí na sonraí íogair, úsáid nós imeachta scriosta slán mhonaróir an tiomántáin sula ndéanann tú athshuiteáil agus an meaisín a thabhairt ar aghaidh.
- Má chuir tú Secure Boot ar siúl, [múch é](#turn-off-secure-boot) roimh an athshocrú. Téann meaisín a athraíodh go systemd-boot le haghaidh Secure Boot ar ais chuig a bhun-lódálaí tosaithe, mar sin socraíonn a chéad úinéir eile Secure Boot ón tús.

## Eochracha Síniúcháin

Tá gach Omarchy ISO agus pacáiste sínithe, mar sin is féidir leat a sheiceáil gurb é an rud a d'íoslódáil tú an rud a d'fhoilsigh Omarchy. Is é `40DFB630FF42BCFFB047046CF0134EE680CAC571` an eochair phoiblí do shínithe ISO go léir agus do phacáistí stóir Omarchy ([fíoraigh ag openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Tá sé sa phacáiste `omarchy/omarchy-keyring` freisin, agus is é sin an chaoi a sroicheann aon athrú eochrach amach anseo do mheaisín.

Is féidir leat an síniú d'aon eisiúint ISO a fháil trí `.sig` a chur lena URL, amhail `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, nó `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Tosaíonn ISOanna eagrán na Síne le `omarchy-cn` ina ionad sin, amhail `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Cuireann Secure Boot ar do ríomhaire a sheiceáil go bhfuil an lódálaí tosaithe (an clár beag a thosaíonn Omarchy) agus an eithne sínithe sula dtosaíonn sé iad, mar sin ní féidir le haon rud ar cuireadh isteach air lódáil ag am tosaithe. Ní theastaíonn sé uait don úsáid laethúil, ach tá sé ag teastáil ó roinnt cluichí, amhail [Fortnite](23-gaming.md#fortnite).

Oibríonn sé ar fhormhór na ríomhairí pearsanta Intel agus AMD, agus ar mheaisíní UEFI ARM64 le TPM 2.0, ARM SMMU, agus an eithne ARM64 sínithe (`linux-omarchy-efi-signed`, amhail ríomhairí glúine Snapdragon a dtacaítear leo). Níl sé ar fáil ar Macs, ar an Raspberry Pi, ar an Steam Deck, ar an HP ZBook Ultra G3a 16, ná ar mheaisíní ARM gan TPM 2.0 nó gan bhainistíocht eochracha UEFI Secure Boot. Teastaíonn réiteach sealadach codlata ón ZBook a thagann salach ar Secure Boot.

Is é an bealach is éasca é a shocrú ná _Socrú > Slándáil > Secure Boot_ i roghchlár Omarchy (`Super + Space`), a shiúlann trí gach rud thíos thú agus a athosclaíonn tar éis gach atosaithe. Mura bhfuil an mhír roghchláir sin ann, níl Secure Boot ar fáil ar an tsuiteáil seo. Is iad na céimeanna thíos an rud céanna déanta de láimh.

Tarlaíonn roinnt céimeanna i do shocruithe UEFI, an scáileán socraithe firmware ar a dtugtaí an BIOS roimhe seo. Atosaíonn `systemctl reboot --firmware-setup` díreach isteach ann.

### Sula dtosaíonn tú

Bíodh a fhios agat cad a thugann tú suas:

- Ní oibríonn geimhriú fad atá Secure Boot ar siúl.
- Ní féidir roinnt seatanna níos sine a athbhunú.

Ansina sheiceáil gach ceann díobh seo:

- **Windows le BitLocker?** [Cuir BitLocker ar fionraí](#windows-and-bitlocker) sula n-athraíonn tú aon rud i do shocruithe UEFI.
- **Suas chun dáta?** Rith `omarchy update` agus atosaigh má iarrann sé ort é.
- **TPM 2.0 agus IOMMU ar siúl?** I do shocruithe UEFI, cuir **TPM 2.0** ar siúl, an tslis slándála i do ríomhaire (ar a dtugtar Intel PTT nó AMD fTPM go minic), agus **IOMMU**, a chuireann fál timpeall ar a bhféadann gléasanna a shroicheadh sa chuimhne (Intel VT-d nó AMD-Vi).
- **An féidir leat eochracha Secure Boot a ghlanadh?** Caithfidh do shocruithe UEFI ligean duit é. Ní ligeann roinnt ríomhairí glúine, amhail go leor Razer Blades, agus ní féidir leo Secure Boot a úsáid fós.
- **Cén lódálaí tosaithe?** Rith `omarchy boot backend`. Má deir sé `limine`, caithfidh tú an roghchlár a úsáid seachas na céimeanna thíos, mar bogann sé do ríomhaire ar dtús go systemd-boot, an lódálaí tosaithe a theastaíonn ó Secure Boot. Tógann sé sin dhá atosú agus ní féidir é a chealú. Scriosann an bhogadh do sheatanna níos sine, agus d'fhéadfadh Windows titim den roghchlár tosaithe, mar sin déan cinnte gur féidir le roghchlár tosaithe do ríomhaire féin Windows a thosú sula dtosaíonn tú.

### Cuir Secure Boot ar siúl

1. Seiceáil an bhfuil do ríomhaire réidh.

   ```bash
   sudo omarchy boot secure --check
   ```

   Mura gclóbhuann sé aon rud, tá tú réidh. Má thuairiscíonn sé fadhb, réitigh í (féach [Fabhtcheartú](#troubleshooting)) agus rith an tseiceáil arís.

2. Má tá Omarchy Secure Boot socraithe agat cheana agus a eochracha coinnithe agat, nó má bhainistíonn tú d'eochracha le `sbctl`, scipeáil go céim 3. Má bhraitheann tú ar eochracha Secure Boot saincheaptha eile, stop anseo agus seiceáil le cibé duine a bhainistíonn na heochracha sin. Is féidir le hiad a ghlanadh córas oibriúcháin eile a stopadh ó thosú. Seachas sin, atosaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup`, glan gach eochair Secure Boot mar a thaispeántar sa tábla thíos, ansin sábháil agus scoir.

3. Ar ais in Omarchy, cláraigh eochracha Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Ar an Snapdragon X2 HP OmniBook Ultra 14, atosaigh díreach isteach i socruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Enabled** sula dtosnaíonn tú Omarchy. Ar an gcéad tosú díreach tar éis **Clear All Secure Boot Keys**, is féidir le firmware HP eochracha nua-chláraithe a scriosadh uair amháin (fiú nuair a théann tú isteach in UEFI go díreach); má thaispeánann UEFI **Platform Key: Not Enrolled** fós, scoir gan sábháil, cláraigh uair amháin eile, ansin cumasaigh **Secure Boot** in UEFI. Ar mhúnlaí eile, atosaigh de ghnáth.

4. Cuireann formhór na ríomhairí Secure Boot ar siúl leo féin ina dhiaidh seo. Mura ndéanann do cheannsa é, cuir ar siúl é i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin.

5. Seiceáil go bhfuil sé ag obair. Ba chóir do gach líne `PASS` a rá:

   ```bash
   sudo omarchy boot secure status
   ```

6. Má chuir tú BitLocker ar fionraí, tosnaigh isteach in Windows agus [cuir ar ais ar siúl é](#windows-and-bitlocker).

### Eochracha Secure Boot a ghlanadh

Roghnaigh an rogha a ghlanann **gach** eochair. Ná roghnaigh **Restore Factory Keys**, **Reset All Keys**, ná **Reset BIOS Defaults**. Athraíonn ainmneacha roghchláir idir mhúnlaí, mar sin seiceáil lámhleabhar do ríomhaire mura féidir leat é a aimsiú.

| Branda | Cá bhfaighidh tú é |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: cumasaigh **Custom Mode**, ansin **Delete All Keys**. Fág Custom Mode ar siúl. Má fhanann an scáileán dubh ag an am tosaithe ina dhiaidh sin ar dheasc le cárta grafaicí, plugáil an monatóir isteach sa máthairchlár ina ionad sin. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ar roinnt múnlaí, ní ghlanann **Reset to Setup Mode** iad go léir. |
| **ASUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, múch **Provision Factory Default Keys**, ansin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Reset to Setup Mode_. Freagair ní hea má thairgeann sé **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nó _Boot Options_ ar OmniBook): **Clear All Secure Boot Keys**, ansin deimhnigh nuair a atosaíonn tú. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Fág **Enforce Secure Boot** ar siúl. |

### Windows agus BitLocker

Is é BitLocker criptiú diosca Windows, agus is féidir leis a eochair athshlánaithe a éileamh nuair a athraíonn an socrú tosaithe. Mar sin má úsáideann tú Windows le BitLocker freisin, cuir ar fionraí é fad a shocraíonn tú Secure Boot. (Is leor é a chur ar fionraí anseo. Tá suiteáil Omarchy in aice le Windows difriúil: chuige sin, caithfidh BitLocker a bheith [múchta go hiomlán](04-dual-boot-install.md#bitlocker).)

Ar dtús, sábháil d'eochair athshlánaithe 48 ndigit áit éigin seachas an ríomhaire seo. Ansina, sula n-athraíonn tú aon socruithe UEFI, oscail críochfort mar riarthóir in Windows agus rith:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Nuair a bheidh tú réidh BitLocker a chur ar ais ar siúl, tosnaigh Windows ó roghchlár tosaithe do ríomhaire féin agus rith é seo i gcríochfort riarthóra.

```powershell
manage-bde -protectors -enable C:
```

### Cuir Secure Boot as

1. Má úsáideann tú Windows le BitLocker, [cuir ar fionraí é](#windows-and-bitlocker) ar dtús.
2. Atosaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Disabled**.
3. Ar ais in Omarchy, rith:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Má chuir tú BitLocker ar fionraí, tosnaigh isteach in Windows agus [cuir ar ais ar siúl é](#windows-and-bitlocker).

### Fabhtcheartú

| Fadhb | Réiteach |
|---|---|
| Luann an tseiceáil modúil DKMS | Is tiománaithe iad modúil DKMS a thóg do ríomhaire féin, agus ní féidir le Secure Boot iad sin a lódáil. Bain an pacáiste `-dkms` a ainmníonn sé agus a fhillteán fágtha in `/var/lib/dkms`, nó cuir leagan sínithe Omarchy ina ionad, amhail `linux-omarchy-nvidia-open` in ionad `nvidia-open-dkms`. Le haghaidh rialtáin Xbox, rith `omarchy install gaming xbox-controllers`. Teastaíonn ó thiománaithe sínithe gurb é `linux-omarchy` an t-aon eithne agat, agus nach gcoinnítear siar ó nuashonruithe é. |
| Tá TPM 2.0 ar iarraidh | Cuir **TPM 2.0** (Intel PTT nó AMD fTPM) ar siúl i do shocruithe UEFI. Má tá socrú bainc PCR ann, roghnaigh **SHA-256**. |
| Níl IOMMU ar fáil | Cuir **Intel VT-d** nó **AMD-Vi** ar siúl i do shocruithe UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rith `sudo omarchy boot rebuild` agus atosaigh. |
| Earráid eochrach `immutable` le linn clárúcháin | D'fhéadfadh do firmware eochair amháin a bheith glanta aige. Má tá tú ag socrú le heochracha nua, úsáid an rogha a ghlanann **gach** eochair Secure Boot. |
| `SecureBoot=0` tar éis atosaithe | Cuir **Secure Boot** ar siúl i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin. |
| Earráid `extra signature` | D'athsínigh uirlis eile, amhail `sbctl sign`, comhaid tosaithe Omarchy. Rith `sudo omarchy boot secure status` agus úsáid `sudo sbctl remove-file <path>` do gach conair a liostaítear ar an líne `sbctl tracking`. Má ainmníonn an earráid an eithne, athshuiteáil í le `sudo pacman -S linux-omarchy`. Má ainmníonn sí an lódálaí, rith `sudo pacman -S systemd-boot-omarchy-signed`. Ansina rith `sudo omarchy boot rebuild`. Ná húsáid `sbctl sign` ar chomhaid Omarchy. |
| Diúltaíonn athshocrú monarcha nó athbhunú seata rith | [Múch Secure Boot](#turn-off-secure-boot) ar dtús. |
