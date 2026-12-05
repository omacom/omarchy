# Slándáil

Glacann Omarchy slándáil go fíorthrom. Is é atá i gceist leis seo ná córas oibriúcháin ar féidir leat _Fíorobair_ a dhéanamh leis sa _Domhan Réadach_. Sa chaoi nach dtiocfaidh éigeandáil slándála as ríomhaire glúine a chailliúint. Seo a dhéanaimid:

1. *Tá criptiú diosca iomlán ar siúl i gcónaí*: Is é seo an chéim is tábhachtaí chun slándáil fhisiciúil do shonraí a chosaint. Má chailltear nó má ghoidtear do ríomhaire, tá na sonraí criptithe go hiomlán le LUKS caighdeánach (Linux Unified Key Setup).
2. *Tá an balla dóiteáin cumasaithe mar réamhshocrú*: Tá gach trácht isteach blocáilte mar réamhshocrú, le roinnt eisceachtaí: port 53317 do [LocalSend](https://localsend.org/); ceisteanna DNS chuig réiteoir an ríomhaire féin ag seoladh droichid Docker (172.17.0.1), a nglactar leo ó na raonta seoltaí príobháideacha a thugann Docker dá choimeádáin; agus DNS ilchraolta (port 5353), a ligeann do phrintéirí agus do ghléasanna eile ar do líonra a chéile a aimsiú agus a fhógraíonn ainm do ríomhaire ansin freisin. Anuas orthu sin, coinníonn an balla dóiteáin ceadanna caighdeánacha UFW do ping, do sheoladh a fháil ó do ródaire (DHCP), agus d'fhionnachtain UPnP. Tá fiú ssh múchta go dtí go gcuireann tú ar siúl é trí _Socrú > Slándáil > SSHD_, a údaraíonn d'eochair SSH, a mhúchann logálacha isteach le focal faire, agus nach n-osclaíonn port 22 go dtí sin (teoranta ó thaobh ráta in aghaidh ionsaithe brúidiúla). Daingnímid rochtain Docker fiú ag úsáid shocrú [ufw-docker](https://github.com/chaifeng/ufw-docker) chun cosc a chur ar do choimeádáin a nochtadh don domhan de thaisme.
3. *Bíonn na nuashonruithe is déanaí ag Arch i gcónaí*: Is dáileadh rollach é Arch, an distro bunúsach ar a bhfuil Omarchy tógtha. Ciallaíonn sé seo go mbíonn aon leochaileacht slándála a aimsítear agus a phaisteáiltear in aon phacáiste ar fáil go tapa le suiteáil ag úsáid `omarchy-update`. Bíonn na leaganacha is déanaí, is sláine de gach rud á rith agat ar an mbealach sin i gcónaí.
4. *Coinníonn Omarchy a phacáistí agus a scáthán féin*: Ní bhraitheann Omarchy ach ar phacáistí ó stórtha core/extra/multilib Arch féin (stórtha Arch Linux ARM ar mheaisíní ARM) agus óna Stór Pacáistí Omarchy féin mar réamhshocrú. Is féidir leat bogearraí a shuiteáil go díreach ó AUR, ach ní dhéanann an tsuiteáil bhunúsach é — níl ach roinnt suiteálacha roghnacha, amhail na brabhsálaithe tríú páirtí, a tharraingíonn ó AUR.
5. *Cosnaíonn Cloudflare sinn ó DDoS*: Tá bonneagar dáileacháin Omarchy — na ISOanna, pacáistí Omarchy, scáthán Arch — cosanta taobh thiar de sciath DDoS láidir Cloudflare agus á óstáil ar a CDN. Soláthraíonn sé seo infhaighteacht den scoth.

## Do chuid focal faire a athrú

Tá dhá fhocal faire agat ar shuiteáil chriptithe: an ceann a dhíghlasálann an tiomántán ag an tosú, agus an ceann lena logálann tú isteach agus lena n-úsáideann tú `sudo`. Déanann an Socrú mar an gcéanna iad. Athraíonn _Nuashonrú > Focal Faire_ sa roghchlár Omarchy an dá cheann ag an am céanna, ionas go bhfanann siad mar an gcéanna: iarrann sé focal faire reatha an tiomántáin, ansin an ceann nua, athraíonn sé focal faire an tiomántáin agus ansin socraíonn sé d'fhocal faire logála isteach chun a bheith mar an gcéanna leis. Gan criptiú tiomántáin ní athraíonn sé ach d'fhocal faire logála isteach. Má chuirtear isteach ar athrú, rith _Nuashonrú > Focal Faire_ arís: iarrann sé an focal faire a dhíghlasálann an tiomántán anois, críochnaíonn sé an t-athrú, agus socraíonn sé d'fhocal faire logála isteach chuige sin. Chun focal faire tiomántáin chriptithe eile a athrú, rith `omarchy-drive-password` i dteirminéal.

## Meaisín atá in úsáid agat cheana a thabhairt ar aghaidh

Má tá do mheaisín á thabhairt agat do dhuine eile, ní gá duit é a athshuiteáil. Rith _Bain > Athshocrú Monarcha_ sa roghchlár Omarchy, clóscríobh `reset` chun deimhniú, cuir isteach d'fhocal faire criptiúcháin tiomántáin má iarrtar é, agus atosnaigh. Scriosann sé sin gach cuntas úsáideora agus gach rud i `/home`, caitheann sé amach gach pacáiste agus gach athrú córais a rinne tú ó shuiteáil, agus glanann sé céannacht an mheaisín — naisc líonra, eochracha óstaigh, agus gach rud. Is é a thagann aníos arís ná draoi an tsocraithe ón gcéad tosú, réidh dá úinéir nua a n-ainm féin agus focal faire a chur isteach, a dhíghlasálann an tiomántán freisin má tá sé criptithe.

Oibríonn sé trí ghreim bhunlíne a thóg an suiteálaí a athbhunú, mar sin níl sé ar fáil ach ar mheaisíní a suiteáladh ó ISO Omarchy. Agus ar thiomántán a suiteáladh gan criptiú, mar a cheadaigh suiteálaithe níos sine, is scriosadh seachas scriosadh slán atá in athshocrú, mar sin má bhí na sonraí íogair, déan suiteáil úr ina ionad. Má chuir tú Secure Boot ar siúl, [múch é](#turn-off-secure-boot) roimh an athshocrú. Téann meaisín a aistríodh go systemd-boot le haghaidh Secure Boot ar ais go dtí a luchtóir tosaithe bunaidh, mar sin cuireann a chéad úinéir eile Secure Boot ar bun ón tús.

## sudo gan focal faire

Uaireanta ba mhaith leat go stopfadh `sudo` ag iarraidh, go minic nuair a bhíonn gníomhaí AI ag déanamh seal fada oibre córais duit. Fiafraíonn _Socrú > Slándáil > Sudo Gan Focal Faire_ cá fhad a cheadófar rochtain: **15 nóiméad**, **1 Uair**, **1 Lá**, nó **Go Buan**. Feictear deilbhín rabhaidh dearg in aice leis na táscairí eile ar an mbarra roghchláir fad atá an rochtain gníomhach. Cliceáil é nó rith an t-ordú arís chun an rochtain a mhúchadh. Is féidir leat do líon nóiméad féin (ó 1 go 1440) a chur ar aghaidh freisin le `omarchy-sudo-passwordless 30`, nó `omarchy-sudo-passwordless permanent` a úsáid.

Téann rochtain uainithe in éag go huathoibríoch, lena n-áirítear díreach tar éis atosú ó fhionraí a thrasnaigh an spriocdháta. Cuireann atosú an ríomhaire deireadh leis go luath. Maireann rochtain bhuan thar atosuithe agus fanann sí cumasaithe go dtí go ndíchumasaíonn tú í.

Cuireann nuashonrú nó baint phacáiste socruithe Omarchy deireadh le haon deonú sealadach sula n-athraíonn a thacaíocht éaga. Má thuairiscíonn an t-ordú earráid údarúcháin nó glanta, réitigh í sula ndéanann tú iarracht deonú eile a chumasú; ní chiallaíonn earráid go bhfuil rochtain gan focal faire neamhghníomhach.

Bí soiléir faoi seo: fad atá sé ar siúl, is féidir le haon rud a ritheann mar d'úsáideoir aon rud a dhéanamh mar root gan a bheith iarrtha. Sin an pointe ar fad, agus sin an riosca ar fad freisin.

## Logáil isteach gan focal faire

Caithfidh roinnt meaisíní tosú gan éinne ann chun focal faire an diosca a chlóscríobh: meaisín cianda, freastalaí baile, nó ceann a thug tú do ghníomhaí. Cuireann _Socrú > Slándáil > Logáil Isteach Gan Focal Faire_ eochair a dhíghlasálann an diosca isteach san íomhá tosaithe, ionas go dtosaíonn an meaisín díreach chuig do dheasc, don **Chéad tosú eile**, do na **3 thosú eile**, nó **I gcónaí**. Stopann dúiseacht ó chodladh d'fhocal faire a iarraidh freisin. Rith arís é chun é a mhúchadh, rud a bhaineann an eochair den diosca.

Fad atá sé ar siúl, ní chosnaíonn an criptiú an meaisín a thuilleadh in aghaidh duine a thógann é: taistealaíonn an eochair leis. Ná cuir ar siúl é ach fad a bhíonn sé de dhíth ort.

## Secure Boot

Cuireann Secure Boot ar do ríomhaire seiceáil go bhfuil an luchtóir tosaithe agus an eithne sínithe sula dtosaíonn sé iad. Teastaíonn sé ó roinnt cluichí, amhail [Fortnite](26-gaming.md#fortnite). Oibríonn sé ar fhormhór na ríomhairí pearsanta Intel agus AMD. Níl sé ar fáil ar mheaisíní ARM (ríomhairí glúine RTX Spark, an DGX Spark, ríomhairí glúine Snapdragon, an Raspberry Pi), ar Macs, ar an Steam Deck, ná ar an HP ZBook Ultra G3a 16. Teastaíonn réiteach sealadach codlata ón ZBook a thagann salach ar Secure Boot.

### Sula dtosaíonn tú

- Má úsáideann tú Windows le BitLocker freisin, [cuir BitLocker ar fionraí](#windows-and-bitlocker) sula n-athraíonn tú aon rud i do shocruithe UEFI.
- Rith `omarchy update` agus atosnaigh má iarrann sé ort é a dhéanamh.
- I do shocruithe UEFI, cuir **TPM 2.0** ar siúl (ar a dtugtar Intel PTT nó AMD fTPM go minic) agus **IOMMU** (Intel VT-d nó AMD-Vi).
- Caithfidh do shocruithe UEFI ligean duit eochracha Secure Boot a ghlanadh. Ní ligeann roinnt ríomhairí glúine, amhail go leor Razer Blades, dó, agus ní féidir leo Secure Boot a úsáid fós.
- Is é an bealach is éasca ná _Socrú > Slándáil > Secure Boot_ sa roghchlár Omarchy (`Super + Space`), a shiúlann trí gach rud thíos tú agus a athosclaíonn tar éis gach atosaithe. Mura bhfuil an mhír roghchláir sin ann, níl Secure Boot ar fáil ar an tsuiteáil seo.
- Rith `omarchy-boot-backend` ar dtús. Má deir sé `limine`, caithfidh tú an roghchlár a úsáid, mar aistríonn sé do ríomhaire ar dtús go systemd-boot, an luchtóir tosaithe a theastaíonn ó Secure Boot. Tógann sé sin dhá atosú agus ní féidir é a chealú. Scriosann an t-aistriú do ghreimeanna níos sine, agus d'fhéadfadh Windows titim den roghchlár tosaithe, mar sin déan cinnte gur féidir le roghchlár tosaithe do ríomhaire féin Windows a thosú sula dtosaíonn tú.
- Ní oibríonn geimhreadh fad atá Secure Boot ar siúl, agus ní féidir roinnt greimeanna níos sine a athbhunú.

### Cuir Secure Boot ar siúl

1. Seiceáil an bhfuil do ríomhaire réidh.

   ```bash
   sudo omarchy boot secure --check
   ```

   Mura gclóbhuann sé rud ar bith, tá tú réidh. Má thuairiscíonn sé fadhb, deisigh í (féach [Fabhtcheartú](#troubleshooting)) agus rith an tseiceáil arís.

2. Má tá Omarchy Secure Boot socraithe agat cheana agus a eochracha coinnithe agat, nó má bhainistíonn tú d'eochracha le `sbctl`, scipeáil go céim 3. Má bhraitheann tú ar eochracha Secure Boot saincheaptha eile, stop anseo agus seiceáil le cibé duine a bhainistíonn na heochracha sin. Is féidir le hiad a ghlanadh córas oibriúcháin eile a stopadh ó thosú. Seachas sin, atosnaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup`, glan gach eochair Secure Boot mar a thaispeántar sa tábla thíos, ansin sábháil agus scoir.

3. Ar ais in Omarchy, cuir Secure Boot ar siúl agus atosnaigh:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Casann formhór na ríomhairí Secure Boot orthu féin ina dhiaidh seo. Mura ndéanann do cheannsa é, cuir ar siúl é i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin.

5. Seiceáil go bhfuil sé ag obair. Ba chóir do gach líne `PASS` a rá:

   ```bash
   sudo omarchy boot secure status
   ```

6. Má chuir tú BitLocker ar fionraí, tosaigh isteach i Windows agus [cas ar ais air é](#windows-and-bitlocker).

### Eochracha Secure Boot a ghlanadh

Roghnaigh an rogha a ghlanann na heochracha **go léir**. Ná roghnaigh **Restore Factory Keys**, **Reset All Keys**, ná **Reset BIOS Defaults**. Athraíonn ainmneacha roghchláir idir samhlacha, mar sin seiceáil lámhleabhar do ríomhaire mura féidir leat é a aimsiú.

| Branda | Cá bhfaighidh tú é |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: cumasaigh **Custom Mode**, ansin **Delete All Keys**. Fág Custom Mode ar siúl. Má fhanann an scáileán dubh ag an tosú ina dhiaidh sin ar dheasc le cárta grafaicí, plugáil an monatóir isteach sa mháthairchlár ina ionad. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ar roinnt samhlacha, ní ghlanann **Reset to Setup Mode** iad go léir. |
| **ASUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, múch **Provision Factory Default Keys**, ansin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Reset to Setup Mode_. Freagair no má thairgeann sé **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, ansin deimhnigh nuair a atosaíonn tú. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Fág **Enforce Secure Boot** ar siúl. |

### Windows agus BitLocker

Má úsáideann tú Windows le BitLocker freisin, sábháil d'eochair athshlánaithe 48 ndigit áit éigin seachas an ríomhaire seo. Sula n-athraíonn tú aon socruithe UEFI, oscail teirminéal mar riarthóir in Windows agus rith:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Nuair a bhíonn tú réidh le BitLocker a chasadh ar ais air, tosaigh Windows ó roghchlár tosaithe do ríomhaire féin agus rith é seo i dteirminéal riarthóra.

```powershell
manage-bde -protectors -enable C:
```

### Múch Secure Boot

1. Má úsáideann tú Windows le BitLocker, [cuir ar fionraí ar dtús é](#windows-and-bitlocker).
2. Atosnaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Disabled**.
3. Ar ais in Omarchy, rith:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Má chuir tú BitLocker ar fionraí, tosaigh isteach i Windows agus [cas ar ais air é](#windows-and-bitlocker).

### Fabhtcheartú

| Fadhb | Deisiú |
|---|---|
| Luann an tseiceáil modúil DKMS | Ní féidir le Secure Boot tiománaithe a rinne do ríomhaire féin a luchtú. Bain an pacáiste `-dkms` a ainmníonn sé agus a fhillteán iarmharach in `/var/lib/dkms`, nó cuir leagan sínithe Omarchy ina ionad, amhail `linux-omarchy-nvidia-open` in ionad `nvidia-open-dkms`. Do rialaitheoirí Xbox, rith `omarchy install gaming xbox-controllers`. Teastaíonn ó thiománaithe sínithe gurb é `linux-omarchy` an t-aon eithne atá agat, agus nach gcoinnítear siar ó nuashonruithe é. |
| Tá TPM 2.0 in easnamh | Cuir **TPM 2.0** ar siúl (Intel PTT nó AMD fTPM) i do shocruithe UEFI. Má tá socrú bainc PCR ann, roghnaigh **SHA-256**. |
| Níl IOMMU ar fáil | Cuir **Intel VT-d** nó **AMD-Vi** ar siúl i do shocruithe UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rith `sudo omarchy-boot-rebuild` agus atosnaigh. |
| Earráid eochrach `immutable` le linn cláraithe | Seans nach ndearna do fhirmware ach eochair amháin a ghlanadh. Má tá tú ag socrú le heochracha nua, bain úsáid as an rogha a ghlanann na heochracha Secure Boot **go léir**. |
| `SecureBoot=0` tar éis atosaithe | Cuir **Secure Boot** ar siúl i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin. |
| Earráid `extra signature` | Rinne uirlis eile, amhail `sbctl sign`, comhaid tosaithe Omarchy a athshíniú. Rith `sudo omarchy boot secure status` agus bain úsáid as `sudo sbctl remove-file <path>` do gach conair a liostaítear ar líne `sbctl tracking`. Má ainmníonn an earráid an eithne, athshuiteáil í le `sudo pacman -S linux-omarchy`. Má ainmníonn sí an luchtóir, rith `sudo pacman -S systemd-boot-omarchy-signed`. Ansin rith `sudo omarchy-boot-rebuild`. Ná bain úsáid as `sbctl sign` ar chomhaid Omarchy. |
| Diúltaíonn athshocrú monarcha nó athbhunú greime rith | [Múch Secure Boot](#turn-off-secure-boot) ar dtús. |

## Eochracha Síniúcháin

Is é `40DFB630FF42BCFFB047046CF0134EE680CAC571` an eochair phoiblí do gach síniú ISO agus do phacáiste stóir Omarchy ([fíoraigh ag openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Tá sé seo sa phacáiste `omarchy/omarchy-keyring` freisin agus úsáidfear é chun aon nuashonruithe féideartha a scaipeadh gan uaim.

Is féidir leat síniú aon eisiúna ISO a aimsiú trí `.sig` a chur lena URL, amhail `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, nó `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Tosaíonn ISOanna eagrán na Síne le `omarchy-cn` ina ionad sin, amhail `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
