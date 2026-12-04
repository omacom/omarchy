# Slándáil

Glacann Omarchy slándáil thar a bheith dáiríre. Tá sé seo ceaptha a bheith ina chóras oibriúcháin is féidir leat a úsáid chun _Fíorobair_ a dhéanamh sa _Domhan Réadúil_. Áit nach féidir le ríomhaire glúine a chailleadh éigeandáil slándála a chruthú. Seo mar sin a dhéanaimid:

1. *Bíonn criptiú lán-diosca ar siúl i gcónaí*: Is é seo an chéim is tábhachtaí chun cosaint fhisiciúil do shonraí a dhaingniú. Má chailltear nó má ghoidtear do ríomhaire, bíonn na sonraí criptithe go hiomlán le LUKS caighdeánach (Linux Unified Key Setup).
2. *Bíonn an balla dóiteáin cumasaithe mar réamhshocrú*: Cuirtear bac ar an trácht isteach go léir mar réamhshocrú, le roinnt eisceachtaí: port 53317 do [LocalSend](https://localsend.org/); fiosrúcháin DNS chuig réiteoir an ríomhaire féin ag seoladh droichid Docker (172.17.0.1), a nglactar leo ó na raonta seoltaí príobháideacha a thugann Docker dá choimeádáin; agus DNS ilchraolta (port 5353), a ligeann do phrintéirí agus do ghléasanna eile ar do líonra a chéile a aimsiú agus a fhógraíonn ainm do ríomhaire ansin freisin. Anuas orthu sin, coinníonn an balla dóiteáin lamháltais chaighdeánacha UFW do phing, do sheoladh a fháil ó do ródaire (DHCP), agus d’fhionnachtain UPnP. Bíonn ssh féin as go dtí go gcuireann tú ar siúl é trí _Setup > Security > SSHD_, a údaraíonn d’eochair SSH, a mhúchann logálacha isteach le pasfhocal, agus nach n-osclaíonn port 22 ach ansin (teoranta ó thaobh ráta in aghaidh ionsaithe brúidiúla). Daingnímid rochtain Docker fiú ag baint úsáide as an socrú [ufw-docker](https://github.com/chaifeng/ufw-docker) chun cosc a chur ar do choimeádáin a bheith nochta don domhan de thaisme.
3. *Bíonn na nuashonruithe is déanaí ag Arch i gcónaí*: Is dáileadh rollach é Arch, an distro bunúsach ar a bhfuil Omarchy tógtha. Ciallaíonn sé sin go mbíonn aon leochaileacht slándála a aimsítear agus a phaisteáiltear in aon phacáiste ar fáil go tapa le suiteáil ag baint úsáide as `omarchy-update`. Bíonn tú ag rith na leaganacha is déanaí agus is sláine de gach rud ar an mbealach sin i gcónaí.
4. *Coinníonn Omarchy a phacáistí agus a scáthán féin*: Ní bhraitheann Omarchy ach ar phacáistí ó stórtha core/extra/multilib Arch féin (Arch Linux ARM ar mheaisíní ARM) agus óna Stór Pacáistí Omarchy féin mar réamhshocrú. Is féidir leat bogearraí a shuiteáil go díreach ón AUR, ach ní dhéanann an tsuiteáil bhunúsach é sin — ní tharraingíonn ach cúpla suiteáil roghnach, cosúil leis na brabhsálaithe tríú páirtí, ón AUR.
5. *Cosnaíonn Cloudflare sinn ó DDoS*: Tá bonneagar dáileacháin Omarchy — na ISOanna, pacáistí Omarchy, scáthán Arch — á chosaint taobh thiar de sciath láidir DDoS Cloudflare agus á óstáil ar a CDN. Soláthraíonn sé sin infhaighteacht den scoth.

## Do phasfhocail a athrú

Tá dhá phasfhocal agat ar shuiteáil criptithe: an ceann a dhíghlasálann an tiomántán ag am tosaithe, agus an ceann a logálann tú isteach agus a úsáideann tú le `sudo`. Déanann an Socrú mar an gcéanna iad. Athraíonn _Update > Password_ i roghchlár Omarchy an dá cheann ag an am céanna, ionas go bhfanann siad mar an gcéanna: iarrann sé pasfhocal reatha an tiomántáin, ansin an ceann nua, athraíonn sé ceann an tiomántáin agus ansin socraíonn sé do phasfhocal logála isteach le bheith mar an gcéanna leis. Gan criptiú tiomántáin athraíonn sé do phasfhocal logála isteach amháin. Má chuirtear isteach ar athrú, rith _Update > Password_ arís: iarrann sé an pasfhocal a dhíghlasálann an tiomántán anois, críochnaíonn sé an t-athrú, agus socraíonn sé do phasfhocal logála isteach chuige. Chun pasfhocal tiomántáin criptithe eile a athrú, rith `omarchy-drive-password` i teirminéal.

## Meaisín atá úsáidte agat cheana a thabhairt ar aghaidh

Má tá do mheaisín á thabhairt agat do dhuine eile, ní gá duit é a athshuiteáil. Rith _Remove > Factory Reset_ i roghchlár Omarchy, clóscríobh `reset` chun é a dheimhniú, cuir isteach pasfhocal criptithe do thiomántáin má iarrtar é, agus atosaigh. Glanann sé sin gach cuntas úsáideora agus gach rud in `/home`, caitheann sé amach na pacáistí agus na hathruithe córais go léir a rinne tú ón tsuiteáil, agus glanann sé féiniúlacht an mheaisín — naisc líonra, eochracha óstaigh, agus gach rud. Is é an treoraí socraithe ón gcéad tosú a thagann ar ais, réidh dá úinéir nua a (h)ainm féin agus pasfhocal a chur isteach, a dhíghlasálann an tiomántán freisin má tá sé criptithe.

Oibríonn sé trí léargas bunlíne a thóg an suiteálaí a athchóiriú, mar sin níl sé ar fáil ach ar mheaisíní a suiteáladh ó ISO Omarchy. Agus ar thiomántán a suiteáladh gan criptiú, mar a cheadaigh suiteálaithe níos sine, is scriosadh seachas scriosadh slán a bhíonn i gceist le hathshocrú, mar sin má bhí na sonraí íogair, déan suiteáil úr ina ionad.

## sudo gan phasfhocal

Uaireanta bíonn tú ag iarraidh ar `sudo` stopadh de bheith ag iarraidh, go minic nuair a bhíonn gníomhaire AI ag déanamh tréimhse fada oibre córais duit. Iarrann _Setup > Security > Passwordless Sudo_ cá fhad a cheadófar rochtain: **15 nóiméad**, **1 Uair**, **1 Lá**, nó **Go Buan**. Feictear deilbhín rabhaidh dearg in aice leis na táscairí eile ar an mbarra roghchláir fad a bhíonn rochtain gníomhach. Cliceáil é nó rith an t-ordú arís chun rochtain a mhúchadh. Is féidir leat do líon nóiméad féin (ó 1 go 1440) a thabhairt freisin le `omarchy-sudo-passwordless 30`, nó `omarchy-sudo-passwordless permanent` a úsáid.

Téann rochtain uainithe in éag go huathoibríoch, lena n-áirítear díreach tar éis atosú ó fhionraí a chuaigh thar an spriocdháta. Cuireann atosú an ríomhaire deireadh léi go luath. Maireann rochtain bhuan trí atosaithe agus fanann sí cumasaithe go dtí go ndíchumasaíonn tú í.

Cuireann nuashonrú nó baint phacáiste socruithe Omarchy deireadh le haon deontas sealadach sula n-athraíonn a thacaíocht éaga. Má thuairiscíonn an t-ordú earráid údaraithe nó glantacháin, réitigh í sula ndéanann tú iarracht deontas eile a chumasú; ní chiallaíonn earráid go bhfuil rochtain gan phasfhocal neamhghníomhach.

Bí soiléir faoi seo: fad a bhíonn sé ar siúl, is féidir le haon rud atá ag rith mar d’úsáideoir aon rud a dhéanamh mar root gan a bheith fiafraíthe de. Sin é an pointe ar fad, agus sin é an riosca ar fad freisin.

## Logáil isteach gan phasfhocal

Caithfidh roinnt meaisíní tosú gan aon duine ann chun pasfhocal an diosca a chlóscríobh: meaisín cianda, freastalaí baile, nó ceann atá tugtha agat do ghníomhaire. Cuireann _Setup > Security > Passwordless Login_ eochair a dhíghlasálann an diosca isteach san íomhá tosaithe, ionas go dtosaíonn an meaisín díreach chuig do dheasc, don **Chéad tosú eile**, do na **Chéad 3 thosú eile**, nó **I gcónaí**. Stopann dúiseacht ó chodladh de bheith ag iarraidh do phasfhocail ort freisin. Rith arís é chun é a mhúchadh, rud a bhaineann an eochair ón diosca.

Fad a bhíonn sé ar siúl, ní chosnaíonn an criptiú an meaisín a thuilleadh in aghaidh duine a thógann é: taistealaíonn an eochair leis. Ná cuir ar siúl é ach chomh fada agus a theastaíonn sé uait.

## Secure Boot

Déanann Secure Boot do ríomhaire a sheiceáil go bhfuil an lódálaí tosaithe agus an eithne sínithe sula dtosaíonn sé iad. Teastaíonn sé ó roinnt cluichí, cosúil le [Fortnite](26-gaming.md#fortnite). Oibríonn sé ar fhormhór na ríomhairí pearsanta Intel agus AMD. Tá Macanna, an Steam Deck, agus an HP ZBook Ultra G3a 16 eisiata. Teastaíonn réiteach sealadach codlata ón ZBook a thagann salach ar Secure Boot.

### Sula dtosaíonn tú

- Má úsáideann tú Windows le BitLocker freisin, [cuir BitLocker ar fionraí](#windows-and-bitlocker) sula n-athraíonn tú aon rud i do shocruithe UEFI.
- Rith `omarchy update` agus atosaigh má iarrann sé ort é.
- I do shocruithe UEFI, cuir **TPM 2.0** ar siúl (ar a dtugtar Intel PTT nó AMD fTPM go minic) agus **IOMMU** (Intel VT-d nó AMD-Vi).
- Caithfidh do shocruithe UEFI ligean duit eochracha Secure Boot a ghlanadh. Ní ligeann roinnt ríomhairí glúine, cosúil le go leor Razer Blades, é sin, agus ní féidir leo Secure Boot a úsáid go fóill.
- Rith `omarchy-boot-backend`. Má deir sé `limine`, úsáid _Setup > Security > Secure Boot_ i roghchlár Omarchy (`Super + Space`) in ionad na gcéimeanna thíos. Bogann sé do ríomhaire ar dtús chuig systemd-boot, an lódálaí tosaithe a theastaíonn ó Secure Boot, a thógann dhá atosú agus nach féidir a chealú, ansin treoraíonn sé tú trí Secure Boot a chur ar siúl. Scriosann an bogadh do léargais níos sine, agus d’fhéadfadh Windows titim den roghchlár tosaithe, mar sin cinntigh gur féidir le roghchlár tosaithe do ríomhaire féin Windows a thosú sula dtosaíonn tú. Mura bhfuil an mhír roghchláir sin ann, níl Secure Boot ar fáil ar an tsuiteáil seo.
- Ní oibríonn geimhriú fad a bhíonn Secure Boot ar siúl, agus ní féidir roinnt léargas níos sine a athchóiriú.

### Cuir Secure Boot ar siúl

1. Seiceáil an bhfuil do ríomhaire réidh.

   ```bash
   sudo omarchy boot secure --check
   ```

   Mura gclóbhuailann sé aon rud, tá tú réidh. Má thuairiscíonn sé fadhb, deisigh í (féach [Fabhtcheartú](#troubleshooting)) agus rith an tseiceáil arís.

2. Má tá Secure Boot Omarchy socraithe agat cheana agus a eochracha coinnithe agat, nó má bhainistíonn tú d’eochracha le `sbctl`, scipeáil chuig céim 3. Má bhraitheann tú ar eochracha saincheaptha Secure Boot eile, stop anseo agus seiceáil leis an té a bhainistíonn na heochracha sin. D’fhéadfadh a nglanadh córas oibriúcháin eile a stopadh ó thosú. Seachas sin, atosaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup`, glan gach eochair Secure Boot mar a thaispeántar sa tábla thíos, ansin sábháil agus scoir.

3. Ar ais in Omarchy, cuir Secure Boot ar siúl agus atosaigh:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Casann formhór na ríomhairí Secure Boot ar siúl leo féin ina dhiaidh seo. Mura ndéanann do cheannsa é, cuir ar siúl é i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** chuig **Windows UEFI Mode** freisin.

5. Seiceáil go bhfuil sé ag obair. Ba chóir do gach líne `PASS` a rá:

   ```bash
   sudo omarchy boot secure status
   ```

6. Má chuir tú BitLocker ar fionraí, tosaigh isteach i Windows agus [cuir ar siúl arís é](#windows-and-bitlocker).

### Eochracha Secure Boot a ghlanadh

Roghnaigh an rogha a ghlanann **gach** eochair. Ná roghnaigh **Restore Factory Keys**, **Reset All Keys**, ná **Reset BIOS Defaults**. Athraíonn ainmneacha roghchláir idir samhlacha, mar sin seiceáil lámhleabhar do ríomhaire mura féidir leat é a aimsiú.

| Branda | Cá bhfaighidh tú é |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: cumasaigh **Custom Mode**, ansin **Delete All Keys**. Fág Custom Mode ar siúl. Má fhanann an scáileán dubh ag am tosaithe ina dhiaidh sin ar dheasc le cárta grafach, plugáil an monatóir isteach sa mháthairchlár ina ionad. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ar roinnt samhlacha, ní ghlanann **Reset to Setup Mode** iad go léir. |
| **ASUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** chuig **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: socraigh **Secure Boot Mode** chuig **Custom**, múch **Provision Factory Default Keys**, ansin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** chuig **Custom**, ansin _Key Management > Reset to Setup Mode_. Freagair ní hea má thairgeann sé **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: socraigh **Secure Boot Mode** chuig **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, ansin deimhnigh nuair a atosaíonn tú. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Fág **Enforce Secure Boot** ar siúl. |

### Windows agus BitLocker

Má úsáideann tú Windows le BitLocker freisin, sábháil d’eochair aisghabhála 48 ndigit áit éigin seachas an ríomhaire seo. Sula n-athraíonn tú aon socruithe UEFI, oscail teirminéal mar riarthóir in Windows agus rith:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Nuair a bhíonn tú réidh BitLocker a chur ar siúl arís, tosaigh Windows ó roghchlár tosaithe do ríomhaire féin agus rith é seo i dteirminéal riarthóra.

```powershell
manage-bde -protectors -enable C:
```

### Múch Secure Boot

1. Má úsáideann tú Windows le BitLocker, [cuir ar fionraí é](#windows-and-bitlocker) ar dtús.
2. Atosaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** chuig **Disabled**.
3. Ar ais in Omarchy, rith:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Má chuir tú BitLocker ar fionraí, tosaigh isteach i Windows agus [cuir ar siúl arís é](#windows-and-bitlocker).

### Fabhtcheartú

| Fadhb | Deisiú |
|---|---|
| Luaitear modúil DKMS sa tseiceáil | Ní féidir le Secure Boot tiománaithe a thóg do ríomhaire é féin a lódáil. Bain an pacáiste `-dkms` a ainmníonn sé agus a fhillteán fágtha in `/var/lib/dkms`, nó cuir leagan sínithe Omarchy ina ionad, cosúil le `linux-omarchy-nvidia-open` do `nvidia-open-dkms`. Do rialaitheoirí Xbox, rith `omarchy install gaming xbox-controllers`. Teastaíonn ó thiománaithe sínithe gurb é `linux-omarchy` d’aon eithne amháin, agus nach gcoinnítear siar ó nuashonruithe é. |
| Tá TPM 2.0 ar iarraidh | Cuir **TPM 2.0** (Intel PTT nó AMD fTPM) ar siúl i do shocruithe UEFI. Má tá socrú bainc PCR ann, roghnaigh **SHA-256**. |
| Níl IOMMU ar fáil | Cuir **Intel VT-d** nó **AMD-Vi** ar siúl i do shocruithe UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rith `sudo omarchy-boot-rebuild` agus atosaigh. |
| Earráid eochrach `immutable` le linn rollaithe | D’fhéadfadh sé nach bhfuil ach eochair amháin glanta ag do fhirmware. Má tá tú ag socrú le heochracha nua, úsáid an rogha a ghlanann **gach** eochair Secure Boot. |
| `SecureBoot=0` tar éis atosaithe | Cuir **Secure Boot** ar siúl i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** chuig **Windows UEFI Mode** freisin. |
| Earráid `extra signature` | D’athsínigh uirlis eile, cosúil le `sbctl sign`, comhaid tosaithe Omarchy. Rith `sudo omarchy boot secure status` agus úsáid `sudo sbctl remove-file <path>` do gach conair a liostaítear ar an líne `sbctl tracking`. Má ainmníonn an earráid an eithne, athshuiteáil í le `sudo pacman -S linux-omarchy`. Má ainmníonn sí an lódálaí, rith `sudo pacman -S systemd-boot-omarchy-signed`. Ansin rith `sudo omarchy-boot-rebuild`. Ná húsáid `sbctl sign` ar chomhaid Omarchy. |
| Diúltaíonn athshocrú monarchan nó athchóiriú léargais rith | [Múch Secure Boot](#turn-off-secure-boot) ar dtús. |

## Eochracha Síniúcháin

Is í an eochair phoiblí do gach síniú ISO agus do phacáiste stóir Omarchy ná `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([fíoraigh ag openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Tá sé seo sa phacáiste `omarchy/omarchy-keyring` freisin agus úsáidfear é chun aon nuashonruithe féideartha a rolladh amach go réidh.

Is féidir leat síniú aon eisiúna ISO a aimsiú trí `.sig` a chur lena URL, cosúil le `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` nó `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
