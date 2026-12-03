# Slándáil

Glacann Omarchy slándáil an-dáiríre. Tá sé i gceist gur córas oibriúcháin é seo is féidir leat a úsáid chun _Real Work_ a dhéanamh sa _Real World_. Áit nach féidir le ríomhaire glúine a chailliúint éigeandáil slándála a chruthú. Mar sin seo a dhéanaimid:

1. *Bíonn criptiú lán-diosca ar siúl i gcónaí*: Is é seo an chéim is tábhachtaí chun cosaint fhisiciúil do shonraí a dhaingniú. Má chailltear nó má ghoidtear do ríomhaire, bíonn na sonraí criptithe go hiomlán ag baint úsáide as LUKS caighdeánach (Linux Unified Key Setup).
2. *Bíonn balla dóiteáin ar siúl de réir réamhshocraithe*: Cuirtear bac ar gach trácht isteach de réir réamhshocraithe, le cúpla eisceacht: port 53317 le haghaidh [LocalSend](https://localsend.org/); ceisteanna DNS chuig réiteoir an ríomhaire féin ag seoladh droichid Docker (172.17.0.1), a nglactar leo ó raonta seoltaí príobháideacha a thugann Docker dá choimeádáin; agus DNS ilchraolta (port 5353), a ligeann do phrintéirí agus gléasanna eile ar do líonra a chéile a aimsiú agus a fhógraíonn ainm do ríomhaire ansin freisin. Anuas orthu sin, coinníonn an balla dóiteáin ceadanna caighdeánacha UFW le haghaidh ping, seoladh a fháil ó do ródaire (DHCP), agus fionnachtain UPnP. Bíonn ssh múchta fiú go dtí go gcuireann tú ar siúl é trí _Setup > Security > SSHD_, a údaraíonn d'eochair SSH, a mhúchann logálacha isteach le pasfhocal, agus ansin amháin a osclaíonn port 22 (teorannaithe ó thaobh ráta in aghaidh brúidiúlachta). Glasálaimid síos rochtain Docker fiú ag baint úsáide as an socrú [ufw-docker](https://github.com/chaifeng/ufw-docker) chun cosc a chur ar do choimeádáin a bheith nochta don domhan de thaisme.
3. *Bíonn na nuashonruithe is déanaí ag Arch i gcónaí*: Is dáileadh rollach é Arch, an distro bunúsach ar a bhfuil Omarchy tógtha. Ciallaíonn sé seo go mbíonn aon leochaileacht slándála a aimsítear agus a phaisteáiltear in aon phacáiste ar fáil go tapa le suiteáil ag baint úsáide as `omarchy-update`. Bíonn tú ag rith na leaganacha is déanaí agus is sláine de gach rud ar an mbealach sin i gcónaí.
4. *Coinníonn Omarchy a phacáistí agus a scáthán féin*: Ní bhíonn Omarchy ag brath ach ar phacáistí ó stórtha core/extra/multilib Arch féin (Arch Linux ARM ar mheaisíní ARM) agus óna Stór Pacáistí Omarchy féin de réir réamhshocraithe. Is féidir leat bogearraí a shuiteáil go díreach ó AUR, ach ní dhéanann an tsuiteáil bhunúsach é sin — ní tharraingíonn ach cúpla suiteáil roghnach, cosúil leis na brabhsálaithe tríú páirtí, ó AUR.
5. *Cosnaíonn Cloudflare sinn ó DDoS*: Tá bonneagar dáileacháin Omarchy — na ISOanna, pacáistí Omarchy, scáthán Arch — cosanta taobh thiar de sciath láidir DDoS Cloudflare agus óstáilte ar a CDN. Soláthraíonn sé seo infhaighteacht den scoth.

## Ag athrú do phasfhocail

Tá dhá phasfhocal agat ar shuiteáil chriptithe: an ceann a dhíghlasálann an tiomántán ag am tosaithe, agus an ceann a logálann tú isteach agus a úsáideann tú le `sudo`. Déanann Setup mar an gcéanna iad. Athraíonn _Update > Password_ sa roghchlár Omarchy an dá cheann ag an am céanna, ionas go bhfanann siad mar an gcéanna: iarrann sé pasfhocal reatha an tiomántáin, ansin an ceann nua, athraíonn sé ceann an tiomántáin agus ansin socraíonn sé do phasfhocal logála isteach chun teacht leis. Gan criptiú tiomántáin ní athraíonn sé ach do phasfhocal logála isteach. Má chuirtear isteach ar athrú, rith _Update > Password_ arís: iarrann sé an pasfhocal a dhíghlasálann an tiomántán anois, críochnaíonn sé an t-athrú, agus socraíonn sé do phasfhocal logála isteach chuige. Chun pasfhocal tiomántáin chriptithe eile a athrú, rith `omarchy-drive-password` i dteirminéal.

## Meaisín a d'úsáid tú cheana a thabhairt ar aghaidh

Má tá tú ag tabhairt do mheaisín do dhuine eile, ní gá duit é a athshuiteáil. Rith _Remove > Factory Reset_ sa roghchlár Omarchy, clóscríobh `reset` chun deimhniú, cuir isteach do phasfhocal criptithe tiomántáin má iarrtar é, agus atosaigh. Scriosann sé sin gach cuntas úsáideora agus gach rud in `/home`, caitheann sé amach gach pacáiste agus athrú córais a rinne tú ó suiteáladh é, agus glanann sé céannacht an mheaisín — naisc líonra, eochracha ósta, agus gach rud. Is é a thagann ar ais suas ná draoi socraithe an chéad tosaithe, réidh dá úinéir nua a n-ainm féin agus pasfhocal a chur isteach, a dhíghlasálann an tiomántán freisin má tá sé criptithe.

Oibríonn sé trí shnapghraf bunlíne a thógann an suiteálaí a athbhunú, mar sin níl sé ar fáil ach ar mheaisíní a suiteáladh ó ISO Omarchy. Agus ar thiomántán a suiteáladh gan criptiú, mar a cheadaigh suiteálaithe níos sine, is scriosadh seachas scriosadh slán a bhíonn i gceist le hathshocrú, mar sin má bhí na sonraí íogair, déan suiteáil úr ina ionad.

## sudo gan phasfhocal

Uaireanta ba mhaith leat go stopfadh `sudo` ag iarraidh, is minice nuair a bhíonn gníomhaire AI ag déanamh tréimhse fada oibre córais duit. Iarrann _Setup > Security > Passwordless Sudo_ cé chomh fada is ceadmhach rochtain a cheadú: **15 minutes**, **1 Hour**, **1 Day**, nó **Permanently**. Feictear deilbhín rabhaidh dearg in aice leis na táscairí eile ar bharra an roghchláir fad a bhíonn rochtain gníomhach. Cliceáil é nó rith an t-ordú arís chun rochtain a mhúchadh. Is féidir leat do líon nóiméad féin (ó 1 go 1440) a chur ar aghaidh freisin le `omarchy-sudo-passwordless 30`, nó `omarchy-sudo-passwordless permanent` a úsáid.

Téann rochtain uainithe in éag go huathoibríoch, lena n-áirítear díreach tar éis atosú ó fhionraí a thrasnaigh an spriocdháta. Críochnaíonn atosú an ríomhaire go luath é. Maireann rochtain bhuan trí atosuithe agus fanann sí ar siúl go dtí go ndíchumasaíonn tú í.

Críochnaíonn nuashonrú nó baint phacáiste socruithe Omarchy aon deonú sealadach sula n-athraíonn a thacaíocht éaga. Má thuairiscíonn an t-ordú earráid údaraithe nó glantacháin, réitigh í sula ndéanann tú iarracht deonú eile a chumasú; ní chiallaíonn earráid nach bhfuil rochtain gan phasfhocal gníomhach.

Bí soiléir faoi seo: fad a bhíonn sé ar siúl, is féidir le haon rud a ritheann mar d'úsáideoir aon rud a dhéanamh mar root gan a bheith fiafraíthe de. Sin é an pointe ar fad, agus sin é an riosca ar fad freisin.

## Logáil isteach gan phasfhocal

Caithfidh roinnt meaisíní tosú gan éinne ann chun pasfhocal an diosca a chlóscríobh: meaisín cianda, freastalaí baile, nó ceann a thug tú do ghníomhaire. Cuireann _Setup > Security > Passwordless Login_ eochair a dhíghlasálann an diosca isteach san íomhá tosaithe, ionas go dtosaíonn an meaisín díreach chuig do dheasc, don **Next boot**, don **Next 3 boots**, nó **Always**. Stopann dúiseacht ó chodladh ag iarraidh do phasfhocail ort freisin. Rith arís é chun é a mhúchadh, rud a bhaineann an eochair den diosca.

Fad a bhíonn sé ar siúl, ní chosnaíonn an criptiú an meaisín a thuilleadh in aghaidh duine a thógann é: taistealaíonn an eochair leis. Ná cuir ar siúl é ach chomh fada is a theastaíonn sé uait.

## Secure Boot

Tairgeann Omarchy UEFI Secure Boot roghnach ar x86_64 le lódóirí tosaithe agus eithní sínithe ag Omarchy. Ní ghineann tú, ní stórálann tú, agus ní rothlaíonn tú eochracha síniúcháin eithne ar do mheaisín: síníonn Omarchy an lódóir tosaithe agus an eithne go lárnach, agus cláraíonn `omarchy-boot-secure` Root CA poiblí Omarchy taobh le heochracha Microsoft.

Sula gcumasaíonn tú Secure Boot, deimhnigh go gcomhlíonann do mheaisín na riachtanais seo:

- **Dochtearraí UEFI x86_64** le **TPM 2.0** agus **IOMMU crua-earraí** (Intel VT-d nó AMD-Vi) cumasaithe i socruithe UEFI. Ní thacaítear le BIOS/tosú leagáide, Macanna Intel agus T2, Steam Deck, HP ZBook Ultra G3a 16, agus ARM (`aarch64`) inniu.
- **`systemd-boot` gníomhach:** seiceáil le `omarchy-boot-backend`. Má úsáideann do mheaisín Limine, aistrigh ar dtús le _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`), a éilíonn dhá thosú rathúla chun críochnú, agus deimhnigh `Switch: active` le `omarchy-boot-switch status`. Baineann aistriú snapghraif Limine agus is féidir leis iontrálacha OS eile a scaoileadh ó roghchlár an tosaithe.
- **Gan modúil DKMS gníomhacha:** faoi ghlasáil síos eithne, ní féidir le modúil DKMS neamhshínithe a tógadh go háitiúil lódáil. Bain aon phacáistí `*-dkms` agus crainn fágtha faoi `/var/lib/dkms`, nó aistrigh chuig pacáistí tiománaithe réamhthógtha Omarchy (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (nó eochracha `sbctl` atá ann cheana):** caithfidh do dhochtearraí ligean duit eochracha Secure Boot a ghlanadh isteach i Setup Mode ionas gur féidir le `omarchy-boot-secure` Root CA Omarchy a chlárú. Ní féidir le ríomhairí glúine a gceilíonn a ndochtearraí bainistíocht eochracha Secure Boot (amhail go leor samhlacha Razer Blade) CAanna saincheaptha a chlárú go dtí go seolann Omarchy shim sínithe ag Microsoft.
- **Comhbhabhtáil geimhrithe:** cuireann glasáil síos eithne bac ar íomhánna geimhrithe neamhfhíoraithe a atosú, mar sin níl geimhriú ar fáil fad a bhíonn Secure Boot cumasaithe.

### Secure Boot a chumasú

1. Rith `omarchy update` agus atosaigh má suiteáladh eithne nua.

2. Suiteáil an uirlis socraithe agus seiceáil do mheaisín sula dteagmhaíonn tú le socruithe UEFI:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Má dhéanann tú dé-thosú Windows le **BitLocker**, cuir BitLocker ar fionraí i Windows PowerShell ardaithe **sula** n-athraíonn tú aon eochracha nó socruithe Secure Boot (lena n-áirítear nuashonruithe eochracha User Mode), agus coinnigh d'eochair athshlánaithe BitLocker 48 ndigit ar láimh:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Cuir isteach UEFI Setup Mode (céim BIOS aonuaire).** Scipeáil an chéim seo má bhainistíonn tú eochracha cheana le `sbctl` in User Mode nó má tá Root CA Omarchy cláraithe cheana. Déan cúltaca d'aon eochracha saincheaptha ba mhaith leat a choinneáil, atosaigh isteach i socruithe UEFI le `systemctl reboot --firmware-setup`, agus glan **gach** eochair Secure Boot (ná roghnaigh _Restore Factory Keys_, _Reset All Keys_ Dell, nó _Reset BIOS Defaults_):

   | Firmware / Vendor | Cá háit le Setup Mode a chur isteach |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (coinnigh _Enforce Secure Boot_ cumasaithe). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Fág _Custom Mode_ cumasaithe agus seachain _Reset All Keys_. Ar dheasca Dell XPS le GPUanna scoite (amhail XPS 8950/8960), aistrigh an monatóir chuig aschur taispeána comhtháite má théann POST bán tar éis eochracha a scriosadh. |
   | **ThinkPad / Lenovo** | Úsáid an rogha shonrach don tsamhail faoi _Security > Secure Boot_ a ghlanann **gach** eochair Secure Boot. Is féidir le glanadh `PK` amháin `KEK` agus `db` a fhágáil dosháraithe. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, desktops)** | _Security_ nó _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (nó _Delete all Secure Boot variables_). |

5. Tosaigh ar ais isteach in Omarchy agus cumasaigh Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Atosaigh. Casann go leor bord Secure Boot air go huathoibríoch tar éis cláraithe; má fhágann do cheannsa múchta é, oscail socruithe UEFI agus socraigh **Secure Boot** go **Enabled**. Tar éis tosú ar ais isteach in Omarchy, fíoraigh go n-éiríonn le gach ceann de na 14 seiceáil:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Má dhéanann tú dé-thosú Windows, tosaigh Windows trí roghchlár tosaithe do dhochtearraí chun deimhniú go dtosaíonn sé go glan. Má cuireadh BitLocker ar fionraí i gcéim 3, fíoraigh go dtuairisceann `Confirm-SecureBootUEFI` `True` i PowerShell ardaithe agus atosnaigh BitLocker ionas go séalaíonn sé arís in aghaidh bhunachar sonraí nuashonraithe Secure Boot:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Ná rith `sbctl sign` riamh ar eithne Omarchy nó ar `systemd-boot` — tagann an dá cheann réamhshínithe ag Omarchy, agus diúltaíonn `omarchy-boot-secure` do chóipeanna a athshíníodh go háitiúil.

### Secure Boot a dhíchumasú

1. Má dhéanann tú dé-thosú Windows le BitLocker, cuir BitLocker ar fionraí (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) sula n-athraíonn tú socruithe UEFI Secure Boot nó sula n-athbhunaíonn tú eochracha monarchan.
2. Atosaigh isteach i socruithe dochtearraí UEFI agus socraigh **Secure Boot** go **Disabled**.
3. Tosaigh ar ais isteach in Omarchy agus rith:

   ```bash
   sudo omarchy-boot-secure disable
   ```

Diúltaíonn `omarchy-boot-secure disable` fad a thuairiscíonn dochtearraí go bhfuil Secure Boot cumasaithe fós ionas nach féidir leat do mheaisín a fhágáil neamh-intosaithe de thaisme. Nuair a bhíonn sé díchumasaithe, is féidir leat eochracha monarchan a athbhunú go roghnach in BIOS agus ansin Windows a thosú chun BitLocker a atosú.

### Fabhtcheartú

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Bain an pacáiste `*-dkms` liostaithe agus an eolaire fágtha faoi `/var/lib/dkms`, nó aistrigh chuig pacáiste sínithe réamhthógtha amhail `linux-omarchy-nvidia-open` nó `linux-omarchy-nvidia-580xx`, ansin rith `sudo omarchy-boot-secure --check` arís.
- **`File is immutable: .../KEK-...` nó `db-...`:** Níor glanadh ach `PK`. Úsáid rogha an dochtearraí a ghlanann **gach** eochair Secure Boot, atosaigh, agus bain triail as `sudo omarchy-boot-secure enable` arís.
- **`Stored kernel image has an extra signature` nó `Signed systemd-boot loader has an extra signature`:** Dírangaigh an chonair thuairiscithe le `sudo sbctl remove-file <path>`, athshuiteáil `linux-omarchy` nó `systemd-boot-omarchy-signed`, rith `sudo omarchy-boot-rebuild`, agus bain triail arís as.
- **`Omarchy Secure Boot is enabled` le linn athshocrú monarchan nó athbhunú sean-snapghraif:** Múch Secure Boot sa dochtearraí agus rith `sudo omarchy-boot-secure disable` ar dtús.

## Eochracha Síniúcháin

Is í an eochair phoiblí do gach síniú ISO agus do phacáiste stóir Omarchy ná `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([fíoraigh ag openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Tá sé seo sa phacáiste `omarchy/omarchy-keyring` freisin agus úsáidfear é chun aon nuashonruithe féideartha a rolladh amach go réidh.

Is féidir leat síniú aon eisiúna ISO a aimsiú trí `.sig` a chur lena URL, amhail `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` nó `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
