# Slándáil

Tugann Omarchy slándáil dáiríre go mór. Tá sé i gceist gur córas oibriúcháin é seo ar féidir leat a úsáid chun _Obair Fhíor_ a dhéanamh sa _Domhan Fíor_. Áit nach féidir le ríomhaire glúine a chailliúint géarchéim slándála a chruthú. Mar sin, seo a dhéanaimid:

1. *Tá criptiú lán-diosca ar siúl i gcónaí*: Is é seo an chéim is tábhachtaí chun cosaint fhisiciúil do shonraí a dhaingniú. Má chailltear nó má ghoidtear do ríomhaire, bíonn na sonraí criptithe go hiomlán ag baint úsáide as LUKS caighdeánach (Linux Unified Key Setup).
2. *Tá an balla dóiteáin cumasaithe mar réamhshocrú*: Cuirtear bac ar gach trácht isteach mar réamhshocrú, le roinnt eisceachtaí: port 53317 do [LocalSend](https://localsend.org/); fiosrúcháin DNS chuig réiteoir an ríomhaire féin ag seoladh droichid Docker (172.17.0.1), a nglactar leo ó na raonta seoltaí príobháideacha a thugann Docker dá choimeádáin; agus DNS ilchraolta (port 5353), a ligeann do phrintéirí agus do ghléasanna eile ar do líonra a chéile a aimsiú agus a fhógraíonn ainm do ríomhaire ann freisin. Anuas orthu sin, coinníonn an balla dóiteáin liúntais chaighdeánacha UFW do phing, do sheoladh a fháil ó do ródaire (DHCP), agus d'fhionnachtain UPnP. Tá fiú ssh múchta go dtí go gcuireann tú ar siúl é trí _Socrú > Slándáil > SSHD_, a údaraíonn d'eochair SSH, a mhúchann logálacha isteach le pasfhocal, agus nach n-osclaíonn port 22 ach ansin (teorannaithe ó thaobh ráta de i gcoinne ionsaithe brúidiúla). Daingnímid fiú rochtain Docker ag baint úsáide as socrú [ufw-docker](https://github.com/chaifeng/ufw-docker) chun cosc a chur ar do choimeádáin a bheith nochta don domhan de thaisme.
3. *Bíonn na nuashonruithe is déanaí ag Arch i gcónaí*: Is dáileadh rollach é Arch, an distro bunúsach ar a bhfuil Omarchy tógtha. Ciallaíonn sé seo go mbíonn aon leochaileacht slándála a aimsítear agus a phaisteáiltear in aon phacáiste ar fáil go tapa le suiteáil ag baint úsáide as `omarchy-update`. Ar an mbealach sin bíonn tú ag rith na leaganacha is déanaí agus is sláine de gach rud i gcónaí.
4. *Coinníonn Omarchy a phacáistí agus a scáthán féin*: Ní bhíonn Omarchy ag brath ach ar phacáistí ó stórtha core/extra/multilib Arch féin (stórtha Arch Linux ARM ar mheaisíní ARM) agus óna Stór Pacáistí Omarchy féin mar réamhshocrú. Is féidir leat bogearraí a shuiteáil go díreach ó AUR, ach ní dhéanann an tsuiteáil bhunúsach é sin — ní tharraingíonn ach roinnt suiteálacha roghnacha, amhail na brabhsálaithe tríú páirtí, ó AUR.
5. *Cosnaíonn Cloudflare sinn ó DDoS*: Tá bonneagar dáileacháin Omarchy — na ISOanna, pacáistí Omarchy, scáthán Arch — cosanta taobh thiar de sciath láidir DDoS Cloudflare agus á óstáil ar a CDN. Soláthraíonn sé seo infhaighteacht den scoth.

## Do phasfhocail a athrú

Bíonn dhá phasfhocal agat ar shuiteáil chriptithe: an ceann a dhíghlasálann an tiomántán ag am tosaithe, agus an ceann lena logálann tú isteach agus lena n-úsáideann tú `sudo`. Déanann an socrú iad mar an gcéanna. Athraíonn _Nuashonrú > Pasfhocal_ sa roghchlár Omarchy an dá cheann ag an am céanna, ionas go bhfanann siad mar an gcéanna: iarrann sé pasfhocal reatha an tiomántáin, ansin an ceann nua, athraíonn sé pasfhocal an tiomántáin agus ansin socraíonn sé do phasfhocal logála isteach chun bheith mar an gcéanna leis. Gan criptiú tiomántáin ní athraíonn sé ach do phasfhocal logála isteach. Má chuirtear isteach ar athrú, rith _Nuashonrú > Pasfhocal_ arís: iarrann sé an pasfhocal a dhíghlasálann an tiomántán anois, críochnaíonn sé an t-athrú, agus socraíonn sé do phasfhocal logála isteach chuige. Chun pasfhocal tiomántáin chriptithe eile a athrú, rith `omarchy-drive-password` i gcríochfort.

## Meaisín atá úsáidte agat cheana a thabhairt ar aghaidh

Má tá tú ag tabhairt do mheaisín do dhuine eile, ní gá duit é a athshuiteáil. Rith _Bain > Athshocrú Monarcha_ sa roghchlár Omarchy, clóscríobh `reset` chun deimhniú, cuir isteach do phasfhocal criptithe tiomántáin má iarrtar é, agus atosaigh. Scriosann sé sin gach cuntas úsáideora agus gach rud in `/home`, caitheann sé amach gach pacáiste agus athrú córais a rinne tú ó suiteáladh é, agus glanann sé céannacht an mheaisín — naisc líonra, eochracha óstaigh, agus gach rud. Is é an rud a thagann ar ais suas ná draoi an tsocraithe ón gcéad tosú, réidh dá úinéir nua a n-ainm féin agus pasfhocal a chur isteach, a dhíghlasálann an tiomántán freisin má tá sé criptithe.

Oibríonn sé trí shnapghraf bunlíne a thógann an suiteálaí a athchóiriú, mar sin níl sé ar fáil ach ar mheaisíní a suiteáladh ó ISO Omarchy. Agus ar thiomántán a suiteáladh gan criptiú, mar a cheadaigh suiteálaithe níos sine, is scriosadh seachas scriosadh slán a bhíonn i gceist le hathshocrú, mar sin má bhí na sonraí íogair, déan suiteáil úr ina ionad.

## sudo gan phasfhocal

Uaireanta bíonn tú ag iarraidh ar `sudo` éirí as a bheith ag fiafraí, go minic nuair a bhíonn gníomhaire AI ag déanamh tréimhse fada oibre córais duit. Fiafraíonn _Socrú > Slándáil > Sudo gan Phasfhocal_ cé chomh fada a cheadófar rochtain: **15 nóiméad**, **1 Uair**, **1 Lá**, nó **Go Buan**. Feictear deilbhín rabhaidh dearg in aice leis na táscairí eile ar bharra an roghchláir fad atá rochtain gníomhach. Cliceáil é nó rith an t-ordú arís chun rochtain a mhúchadh. Is féidir leat do líon nóiméad féin a chur ar aghaidh freisin (ó 1 go 1440) le `omarchy-sudo-passwordless 30`, nó `omarchy-sudo-passwordless permanent` a úsáid.

Téann rochtain uainithe in éag go huathoibríoch, lena n-áirítear díreach tar éis atosú ó fhionraí a chuaigh thar an spriocdháta. Cuireann atosú an ríomhaire deireadh leis go luath. Maireann rochtain bhuan trí atosuithe agus fanann sí cumasaithe go dtí go ndíchumasaíonn tú í.

Cuireann nuashonrú nó baint phacáiste socruithe Omarchy deireadh le haon deonú sealadach sula n-athraíonn a thacaíocht éaga. Má thuairiscíonn an t-ordú earráid údaraithe nó glanta, réitigh í sula ndéanann tú iarracht deonú eile a chumasú; ní chiallaíonn earráid go bhfuil rochtain gan phasfhocal neamhghníomhach.

Bí soiléir faoi seo: fad atá sé ar siúl, is féidir le haon rud atá ag rith mar d'úsáideoir aon rud a dhéanamh mar root gan a bheith fiafraíthe de. Sin é an pointe ar fad, agus sin é an riosca ar fad freisin.

## Logáil isteach gan phasfhocal

Caithfidh roinnt meaisíní tosú gan éinne ann chun pasfhocal an diosca a chlóscríobh: meaisín cianda, freastalaí baile, nó ceann a thug tú do ghníomhaire. Cuireann _Socrú > Slándáil > Logáil Isteach gan Phasfhocal_ eochair a dhíghlasálann an diosca isteach san íomhá tosaithe, ionas go dtosaíonn an meaisín díreach chuig do dheasc, don **Chéad tosú eile**, do na **3 thosú eile romhainn**, nó **I gcónaí**. Stopann dúiseacht ó chodladh ag fiafraí de do phasfhocal freisin. Rith arís é chun é a mhúchadh, rud a bhaineann an eochair den diosca.

Fad atá sé ar siúl, ní chosnaíonn an criptiú an meaisín a thuilleadh i gcoinne duine a thógann é: taistealaíonn an eochair leis. Ná cuir ar siúl é ach chomh fada agus a bhíonn sé de dhíth ort.

## Secure Boot

Cuireann Secure Boot ar do ríomhaire a sheiceáil go bhfuil an lódálaí tosaithe agus an eithne sínithe sula dtosaíonn sé iad. Bíonn sé ag teastáil ó roinnt cluichí, amhail [Fortnite](26-gaming.md#fortnite). Oibríonn sé ar fhormhór ríomhairí pearsanta Intel agus AMD. Tá Macanna, an Steam Deck, agus an HP ZBook Ultra G3a 16 eisiata. Bíonn réiteach sealadach codlata ag teastáil ón ZBook a thagann salach ar Secure Boot.

### Sula dtosaíonn tú

- Má úsáideann tú Windows le BitLocker freisin, [cuir BitLocker ar fionraí](#windows-and-bitlocker) sula n-athraíonn tú rud ar bith i do shocruithe UEFI.
- Rith `omarchy update` agus atosaigh má iarrann sé ort.
- I do shocruithe UEFI, cuir **TPM 2.0** ar siúl (ar a dtugtar Intel PTT nó AMD fTPM go minic) agus **IOMMU** (Intel VT-d nó AMD-Vi).
- Rith `omarchy-boot-backend`. Má deir sé `limine`, aistrigh go systemd-boot ar dtús le _Nuashonrú > Lódálaí Tosaithe Slán_ sa roghchlár Omarchy (`Super + Space`), agus atosaigh faoi dhó nuair a iarrtar ort. Scriosann aistriú do shnapghraif níos sine, agus d'fhéadfadh Windows titim de roghchlár an tosaithe (is féidir leat é a thosú fós ó roghchlár tosaithe do ríomhaire féin). Mura bhfuil an mhír roghchláir sin ann, níl Secure Boot ar fáil ar an tsuiteáil seo.
- Caithfidh do shocruithe UEFI ligean duit eochracha Secure Boot a ghlanadh. Ní ligeann roinnt ríomhairí glúine, amhail go leor Razer Blades, é sin, agus ní féidir leo Secure Boot a úsáid fós.
- Ní oibríonn geimhriú fad atá Secure Boot ar siúl, agus ní féidir roinnt snapghraf níos sine a athchóiriú.

### Cuir Secure Boot ar siúl

1. Seiceáil an bhfuil do ríomhaire réidh.

   ```bash
   sudo omarchy boot secure --check
   ```

   Mura bpriontálann sé rud ar bith, tá tú réidh. Má thuairiscíonn sé fadhb, deisigh í (féach [Fabhtcheartú](#troubleshooting)) agus rith an tseiceáil arís.

2. Má tá Secure Boot Omarchy socraithe agat cheana agus a eochracha coinnithe agat, nó má bhainistíonn tú d'eochracha le `sbctl`, scipeáil go céim 3. Má bhraitheann tú ar eochracha saincheaptha Secure Boot eile, stop anseo agus seiceáil leis an té a bhainistíonn na heochracha sin. Is féidir le hiad a ghlanadh córas oibriúcháin eile a stopadh ó thosú. Seachas sin, atosaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup`, glan gach eochair Secure Boot mar a thaispeántar sa tábla thíos, ansin sábháil agus scoir.

3. Ar ais in Omarchy, cuir Secure Boot ar siúl agus atosaigh:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Cuireann formhór na ríomhairí Secure Boot ar siúl leo féin tar éis seo. Mura ndéanann do cheannsa é, cuir ar siúl é i do shocruithe UEFI. Ar bhoird ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin.

5. Seiceáil go bhfuil sé ag obair. Ba chóir do gach líne `PASS` a rá:

   ```bash
   sudo omarchy boot secure status
   ```

6. Má chuir tú BitLocker ar fionraí, tosaigh isteach i Windows agus [cuir ar siúl arís é](#windows-and-bitlocker).

### Eochracha Secure Boot a ghlanadh

Roghnaigh an rogha a ghlanann **gach** eochair. Ná roghnaigh **Restore Factory Keys**, **Reset All Keys**, nó **Reset BIOS Defaults**. Athraíonn ainmneacha roghchláir idir samhlacha, mar sin seiceáil lámhleabhar do ríomhaire mura féidir leat é a aimsiú.

| Branda | Cá bhfaighidh tú é |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: cumasaigh **Custom Mode**, ansin **Delete All Keys**. Fág Custom Mode ar siúl. Má fhanann an scáileán dubh ag an am tosaithe ina dhiaidh sin ar dheasc le cárta grafaicí, plugáil an monatóir isteach sa mháthairchlár ina ionad. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ar roinnt samhlacha, ní ghlanann **Reset to Setup Mode** iad go léir. |
| **ASUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, múch **Provision Factory Default Keys**, ansin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Reset to Setup Mode_. Freagair níl má thairgeann sé **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, ansin deimhnigh nuair a atosaíonn tú. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Fág **Enforce Secure Boot** ar siúl. |

### Windows agus BitLocker

Má úsáideann tú Windows le BitLocker freisin, sábháil d'eochair athshlánaithe 48 ndigit áit éigin eile seachas an ríomhaire seo. Sula n-athraíonn tú aon socruithe UEFI, oscail críochfort mar riarthóir in Windows agus rith:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Nuair atá tú réidh BitLocker a chur ar siúl arís, tosaigh Windows ó roghchlár tosaithe do ríomhaire féin agus rith é seo i gcríochfort riarthóra.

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

4. Má chuir tú BitLocker ar fionraí, tosaigh isteach i Windows agus [cuir ar siúl arís é](#windows-and-bitlocker).

### Fabhtcheartú

| Fadhb | Deisiú |
|---|---|
| Luann an tseiceáil modúil DKMS | Ní féidir le Secure Boot tiománaithe a rinne do ríomhaire féin a lódáil. Bain an pacáiste `-dkms` a ainmníonn sé agus a fhillteán atá fágtha in `/var/lib/dkms`, nó cuir leagan sínithe Omarchy ina ionad, amhail `linux-omarchy-nvidia-open` in ionad `nvidia-open-dkms`. Do rialaitheoirí Xbox, rith `omarchy install gaming xbox-controllers`. Teastaíonn ó thiománaithe sínithe gurb é `linux-omarchy` an t-aon eithne agat, agus nach gcoinnítear siar ó nuashonruithe é. |
| Tá TPM 2.0 ar iarraidh | Cuir **TPM 2.0** ar siúl (Intel PTT nó AMD fTPM) i do shocruithe UEFI. Má tá socrú bainc PCR ann, roghnaigh **SHA-256**. |
| Níl IOMMU ar fáil | Cuir **Intel VT-d** nó **AMD-Vi** ar siúl i do shocruithe UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rith `sudo omarchy-boot-rebuild` agus atosaigh. |
| Earráid eochrach `immutable` le linn cláraithe | B'fhéidir nár ghlan do fhirmearraí ach aon eochair amháin. Má tá tú ag socrú le heochracha nua, úsáid an rogha a ghlanann **gach** eochair Secure Boot. |
| `SecureBoot=0` tar éis atosú | Cuir **Secure Boot** ar siúl i do shocruithe UEFI. Ar bhoird ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin. |
| Earráid `extra signature` | Rinne uirlis eile, amhail `sbctl sign`, comhaid tosaithe Omarchy a athshíniú. Rith `sudo omarchy boot secure status` agus úsáid `sudo sbctl remove-file <path>` do gach cosán atá liostaithe ar an líne `sbctl tracking`. Má ainmníonn an earráid an eithne, athshuiteáil í le `sudo pacman -S linux-omarchy`. Má ainmníonn sí an lódálaí, rith `sudo pacman -S systemd-boot-omarchy-signed`. Ansin rith `sudo omarchy-boot-rebuild`. Ná húsáid `sbctl sign` ar chomhaid Omarchy. |
| Diúltaíonn athshocrú monarcha nó athchóiriú snapghraif rith | [Múch Secure Boot](#turn-off-secure-boot) ar dtús. |

## Eochracha Síniúcháin

Is é eochair phoiblí gach síniúcháin ISO agus pacáiste stór Omarchy ná `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([deimhnigh ag openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Tá sé seo sa phacáiste `omarchy/omarchy-keyring` freisin agus úsáidfear é chun aon nuashonruithe féideartha a rolladh amach gan uaim.

Is féidir leat síniú aon eisiúna ISO a aimsiú trí `.sig` a chur lena URL, amhail `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` nó `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
