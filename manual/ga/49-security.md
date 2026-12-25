# Slándáil

Glacann Omarchy slándáil an-dáiríre. Tá sé i gceist gur córas oibriúcháin é seo is féidir leat a úsáid chun _Fíorobair_ a dhéanamh sa _Domhan Fíor_, áit nach féidir le ríomhaire glúine a chailleadh éigeandáil slándála a chruthú. As an mbosca, gan aon rud le socrú agat:

- **Criptíonn an ISO Omarchy reatha do chóras agus do chomhaid.** Úsáideann sé LUKS, an criptiú diosca caighdeánach Linux. Cosnaíonn pasfhocal do dhiosca do chomhaid má chailltear nó má ghoidtear do ríomhaire. D'fhéadfadh suiteálacha níos sine a bheith socraithe gan criptiú.
- **Tá an balla dóiteáin ar siúl.** Cuirtear bac ar an trácht isteach go léir seachas an beagán a theastaíonn ó líonra baile. Féach [an balla dóiteáin](#the-firewall).
- **Tagann deisiúcháin slándála go tapa.** Is dáileadh rollach é Arch, an dáileadh ar a bhfuil Omarchy bunaithe, mar sin tá deisiú ar aon leochaileacht ar fáil a luaithe a dhéantar pacáiste de. Rith `omarchy update` agus tá sé agat.
- **Tagann do bhogearraí ó liosta gearr foinsí.** Féach [cá as a dtagann do bhogearraí](#where-your-software-comes-from).

Is é an chuid eile den chaibidil seo a bhfuil tú in ann a athrú: do phasfhocail, cathain a iarrann an meaisín iad, conas meaisín a thabhairt ar aghaidh, agus Secure Boot. Le haghaidh logáil isteach le méarloirg agus FIDO2, féach [fíordheimhniú crua-earraí](38-hardware-authentication.md).

## Do phasfhocail a athrú

Tá dhá phasfhocal ag suiteáil chriptithe: díghlasálann ceann an tiomántán ag am tosaithe, is le haghaidh logáil isteach agus `sudo` an ceann eile. Déanann an socrú mar an gcéanna iad, agus athraíonn _Update > Password_ i roghchlár Omarchy (`Super + Space`) an dá cheann le chéile, mar sin fanann siad mar an gcéanna. Iarrann sé pasfhocal reatha an tiomántáin, ansin an ceann nua, athraíonn sé ceann an tiomántáin, agus ansin socraíonn sé do phasfhocal logáil isteach ionas go mbeidh sé mar an gcéanna leis.

- Ar mheaisín gan criptiú tiomántáin, ní athraíonn sé ach do phasfhocal logáil isteach.
- Má chuirtear isteach ar athrú, rith _Update > Password_ arís. Iarrann sé an pasfhocal a dhíghlasálann an tiomántán anois, críochnaíonn sé an t-athrú, agus socraíonn sé do phasfhocal logáil isteach chuige.
- Chun pasfhocal tiomántáin chriptithe eile a athrú, rith `omarchy drive password` i gcríochfort.

## sudo gan pasfhocal

Uaireanta ba mhaith leat go stopfadh `sudo` ag iarradh, go minic nuair a bhíonn gníomhaire AI ag déanamh tréimhse fada oibre córais ar do shon. Cuireann _Setup > Security > Passwordless Sudo_ sin ar siúl, agus fanann sé ar siúl, trasna atosaíochtaí freisin, go dtí go múchann tú é. Suíonn deilbhín rabhaidh dearg in aice leis na táscairí eile sa bharra barr an t-am ar fad. Cliceáil é, nó rith an t-ordú arís, chun sudo gan pasfhocal a mhúchadh. Ó chríochfort, is é `omarchy security passwordless sudo` é.

Má thuairiscíonn an t-ordú earráid údaraithe nó glantacháin, réitigh í sula ndéanann tú iarracht arís: ní chiallaíonn earráid go bhfuil sudo gan pasfhocal múchta.

Bí soiléir faoi seo: fad atá sé ar siúl, is féidir le haon rud a ritheann mar d'úsáideoir aon rud a dhéanamh mar root gan a bheith fiafraíthe de. Sin é an pointe ar fad, agus sin é an riosca ar fad freisin.

## Logáil isteach gan pasfhocal

Caithfidh roinnt meaisíní tosú gan éinne ann chun pasfhocal an diosca a chlóscríobh: meaisín cianda, freastalaí baile, nó ceann a thug tú do ghníomhaire. Cuireann _Setup > Security > Passwordless Login_ eochair a dhíghlasálann an diosca isteach san íomhá tosaithe, mar sin tosnaíonn an meaisín díreach chuig do dheasc. Stopann múscailt ó chodladh ag iarradh do phasfhocail freisin. Fanann sé ar siúl, le deilbhín rabhaidh dearg sa bharra barr, go dtí go gcliceálann tú an deilbhín sin nó go ritheann tú arís é chun é a mhúchadh, rud a bhaineann an eochair den diosca.

Fad atá sé ar siúl, ní chosnaíonn an criptiú an meaisín a thuilleadh i gcoinne duine a thógann é: taistealaíonn an eochair leis. Ná cuir ar siúl é ach chomh fada is a theastaíonn sé uait. (Le haghaidh suiteálacha gan duine i láthair ar mheaisíní den sórt sin, féach [suiteálacha gan duine i láthair](06-unattended-installs.md).)

## Eochracha SSH

Is féidir le gach ríomhaire a bhfuil TPM aige, an tslis slándála atá ionsuite i bhformhór na ríomhairí glúine ó 2016 i leith, eochair SSH dá chuid féin a bheith aige, ceangailte leis an tslis sin. Ní chóipeáiltear aon rud rúnda riamh idir do ríomhairí, agus ciallaíonn ríomhaire glúine a chailleadh go mbaintear eochair amháin. Rith `omarchy security ssh key` chun eochair phoiblí an ríomhaire seo a fheiceáil. An chéad uair, cruthaíonn sé ceann.

Oibríonn an eochair gan pasfhrása nó leid, agus tá a comhad gan úsáid ar aon mheaisín eile, mar sin ní féidir í a chóipeáil de agus a úsáid in áit eile. Is féidir le clár a ritheann mar thusa ar an ríomhaire seo í a úsáid go fóill fad a ritheann sé. Is ECDSA, ní Ed25519, iad eochracha TPM, a nglacann GitHub agus OpenSSH leis an mbeirt.

Ní fhaigheann ríomhaire gan TPM, ar nós Mac Apple Silicon, eochair ar bith ó Omarchy. Tabhair leat do cheann féin, le pasfhrása.

Chun an eochair a úsáid idir do ríomhairí, logáil isteach le `gh auth login` chun Publish agus Revoke a thaispeáint sa roghchlár SSH.

1. Roghnaigh _Setup > Security > SSH > Publish SSH Key to GitHub_ ar gach ríomhaire, nó rith `omarchy security ssh publish`. Cruthaíonn sé an eochair mura bhfuil ceann ann fós, cóipeálann sé í, agus osclaíonn sé leathanach GitHub chun í a chur leis. Tabhair ainm an ríomhaire mar theideal uirthi, ionas gur féidir leat iad a aithint óna chéile. Sin é a ligeann duit `git push` a dhéanamh thar SSH freisin.
2. Ar ríomhaire ar mhaith leat logáil isteach air, roghnaigh _Setup > Security > SSH > Allow SSH Logins_ agus roghnaigh d'eochracha a fháil ó GitHub.
3. Nuair a chuireann tú ríomhaire leis nó a chuireann tú ríomhaire ar scor, roghnaigh _Setup > Security > SSH > Sync SSH Keys from GitHub_ (nó rith `omarchy security ssh sync`) ar na cinn ar a logálann tú isteach. Cuireann sé leis na heochracha a foilsíodh ó shin agus baineann sé na cinn a scrios tú ó GitHub. Fágtar eochracha a chuir tú leis de láimh mar atá siad. Tá gach cuntas greamaithe dá ID cuntais GitHub, mar sin má ghlacann duine eile d'ainm úsáideora chugat riamh, diúltaíonn sync seachas ligean dá n-eochracha isteach. Tar éis duit do chuntas féin a athainmniú, sioncrónaigh an t-ainm nua.

Chun ríomhaire a chur ar scor, nó ceann a chaill tú a ghearradh amach, roghnaigh _Setup > Security > SSH > Revoke SSH Key on GitHub_ (nó rith `omarchy security ssh revoke`). Osclaíonn sé leathanach GitHub de d'eochracha agus taispeánann sé méarlorg an ríomhaire seo, ionas gur féidir leat an ceann ceart a scriosadh, ansin sioncrónaigh mar atá i gcéim 3. Má scriosann tú an eochair dheireanach ar do chuntas GitHub, diúltaíonn sync seachas tú a ghlasáil amach, mar sin bain a líne `github:` as `~/.ssh/authorized_keys` de láimh.

Má tá srianta SSH áitiúla ag gach eochair ar chuntas sioncrónaithe cheana féin, taifeadann sync a ID cuntais GitHub i dtrácht `# omarchy-ssh-sync` in `~/.ssh/authorized_keys`. Bain an trácht sin chun stop a chur le sioncrónú agus do heochracha srianta á gcoinneáil agat.

Baineann GitHub eochracha nár úsáideadh leis ar feadh bliana. Titimfidh ríomhaire nach logálann isteach ach ar do ríomhairí eile riamh as ar an mbealach sin, agus bainfidh an chéad sync eile a rochtain.

## Gníomhaire SSH

Ar ríomhaire a bhfuil TPM aige, ritheann Omarchy gníomhaire SSH as an mbosca: an gníomhaire TPM, a choinníonn eochair an ríomhaire seo. Téann eochracha eile a chuireann tú leis le `ssh-add` ar aghaidh go gníomhaire OpenSSH féin taobh thiar de, mar sin freastalaíonn gníomhaire amháin ar an mbeirt, agus clóscríobhann tú pasfhrása eochrach uair amháin in aghaidh an logáil isteach.

Má shocraigh tú an gníomhaire gcr níos sine roimhe seo, d'fhág Omarchy mar atá é. Roghnaigh _Setup > Security > SSH > Switch SSH to TPM_ chun bogadh anonn, ansin logáil amach agus ar ais isteach arís. Cruthaíonn sé eochair an ríomhaire seo, agus má sheolann `~/.ssh/config` ssh chuig gcr, díríonn sé an líne sin chuig an ngníomhaire TPM agus coinníonn sé an seanchomhad mar `~/.ssh/config.bak`. Rith `ssh-add path/to/private-key` tar éis gach logáil isteach chun eochair a dhíghlasáil a d'úsáid gcr a dhíghlasáil ó d'fháinne eochracha.

Má úsáideann tú 1Password le haghaidh SSH, seolann a líne `IdentityAgent` in `~/.ssh/config` ssh thar eochair an ríomhaire seo, agus deir `omarchy security ssh key` amhlaidh. Bain an líne sin chun an eochair TPM a úsáid, nó coinnigh an dá cheann: taispeánann `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` conas ligean don ghníomhaire TPM eochracha 1Password a bhaint amach freisin.

## An balla dóiteáin

Tá an balla dóiteáin ar siúl de réir réamhshocraithe agus cuireann sé bac ar an trácht isteach go léir, le roinnt eisceachtaí:

| Ceadaithe isteach | Cén fáth |
| --- | --- |
| Port 53317 | Comhroinnt comhad [LocalSend](https://localsend.org/) |
| DNS Ilchraolta (port 5353) | Ligeann sé do phrintéirí agus gléasanna eile ar do líonra a chéile a aimsiú. Fógraíonn sé ainm do ríomhaire ann freisin. |
| Fionnachtain Ping, DHCP, agus UPnP | Lamháltais chaighdeánacha UFW, seoladh a fháil ó do ródaire san áireamh |
| Fiosruithe DNS ó choimeádáin Docker | Glactar leo amháin ag seoladh droichid Docker (172.17.0.1), réiteoir an ríomhaire féin, ó na raonta seoltaí príobháideacha a thugann Docker dá choimeádáin |

Tá dhá rud eile faoi ghlas a mbeifeá ag súil go mbeidís oscailte b'fhéidir:

- **Tá SSH múchta** go dtí go gcuireann tú ar siúl é trí _Setup > Security > SSH > Allow SSH Logins_, a údaróidh d'eochair SSH, a mhúchann logálacha isteach le pasfhocal, agus a osclaíonn port 22 (ráta teoranta i gcoinne ionsaí brúidiúil) ansin amháin. Múchann _Stop SSH Logins_ sa roghchlár céanna arís é.
- **Ní féidir le Docker poirt a oscailt don domhan de thaisme.** Úsáideann Omarchy an socrú [ufw-docker](https://github.com/chaifeng/ufw-docker) chun do choimeádáin a choinneáil ó bheith nochta.

## Cá as a dtagann do bhogearraí

De réir réamhshocraithe, ní bhraitheann Omarchy ach ar phacáistí ó stórtha core/extra/multilib Arch féin (cinn Arch Linux ARM ar mheaisíní ARM) agus ar a Stór Pacáistí Omarchy féin. Is féidir leat bogearraí a shuiteáil ón AUR, ach ní dhéanann an tsuiteáil bhunúsach é. Ní tharraingíonn ach roinnt suiteálacha roghnacha, ar nós na mbrabhsálaithe tríú páirtí, ón AUR.

Tá bonneagar dáilte Omarchy (na ISOanna, pacáistí Omarchy, scáthán Arch) á óstáil ar CDN Cloudflare, taobh thiar dá chosaint DDoS, a choinníonn ar fáil é. Tá gach rud sínithe, féach [eochracha sínithe](#signing-keys).

## Meaisín a d'úsáid tú cheana a thabhairt ar aghaidh

Má tá do mheaisín á thabhairt agat do dhuine eile, ní gá duit é a athshuiteáil. Rith _Remove > Factory Reset_ i roghchlár Omarchy, clóscríobh `reset` chun deimhniú, cuir isteach pasfhocal criptithe do thiomántáin má iarrtar ort é, agus atosaigh.

Scriosann sin gach cuntas úsáideora agus gach rud in `/home`, caitheann sé ar shiúl na pacáistí agus na hathruithe córais go léir a rinne tú ó suiteáladh é, agus glanann sé céannacht an mheaisín: naisc líonra, eochracha ósta, agus an méid sin go léir. Is é an draoi socraithe ón gcéad tosú a thagann ar ais aníos, réidh dá úinéir nua a n-ainm féin agus pasfhocal a chur isteach, a dhíghlasálann an tiomántán freisin má tá sé criptithe.

Trí rud is cóir a bheith ar eolas agat ar dtús:

- Oibríonn sé trí [seat](48-system-snapshots.md) bunlíne a thógann an suiteálaí a athchóiriú, mar sin níl sé ar fáil ach ar mheaisíní a suiteáladh ón ISO Omarchy.
- Ní scriosadh slán é athshocrú monarchan. Ar thiomántán neamhchriptithe scriosann sé do chomhaid, agus ar cheann criptithe athraíonn sé an pasfhocal gan an méid a bhí ann a athchriptiú. Má bhí na sonraí íogair, úsáid nós imeachta scriosta shláin mhonaróir an tiomántáin sula ndéanann tú athshuiteáil agus an meaisín a thabhairt ar aghaidh.
- Má chuir tú Secure Boot ar siúl, [múch é](#turn-off-secure-boot) roimh an athshocrú. Téann meaisín a bogadh go systemd-boot le haghaidh Secure Boot ar ais chuig a bhuntosaí tosaithe, mar sin socraíonn a úinéir nua Secure Boot ón tús.

## Eochracha Sínithe

Tá gach ISO agus pacáiste Omarchy sínithe, mar sin is féidir leat seiceáil gurb é an méid a d'íoslódáil tú an méid a d'fhoilsigh Omarchy. Is í an eochair phoiblí do shínithe ISO go léir agus do phacáistí stóir Omarchy ná `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([fíoraigh ag openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Tá sí sa phacáiste `omarchy/omarchy-keyring` freisin, agus sin é an chaoi a sroicheann aon athrú eochrach amach anseo do mheaisín.

Is féidir leat an síniú d'aon eisiúint ISO a fháil trí `.sig` a chur lena URL, ar nós `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, nó `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Tosaíonn ISOanna eagrán na Síne le `omarchy-cn` ina ionad sin, ar nós `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Cuireann Secure Boot ar do ríomhaire seiceáil go bhfuil an lódálaí tosaithe (an clár beag a thosaíonn Omarchy) agus an eithne sínithe sula dtosaíonn sé iad, mar sin ní féidir le haon rud ar cuireadh isteach air lódáil ag am tosaithe. Ní theastaíonn sé uait le haghaidh úsáid laethúil, ach tá sé ag teastáil ó roinnt cluichí, ar nós [Fortnite](23-gaming.md#fortnite).

Oibríonn sé ar fhormhór PCanna Intel agus AMD, agus ar mheaisíní UEFI ARM64 le TPM 2.0, ARM SMMU, agus an eithne ARM64 sínithe (`linux-omarchy-efi-signed`, ar nós ríomhairí glúine Snapdragon a dtacaítear leo). Níl sé ar fáil ar Mhacanna, ar an Raspberry Pi, ar an Steam Deck, ar an HP ZBook Ultra G3a 16, ná ar mheaisíní ARM gan TPM 2.0 nó gan bainistíocht eochracha UEFI Secure Boot. Teastaíonn réiteach codlata ón ZBook a thagann salach ar Secure Boot.

Is é an bealach is éasca é a shocrú ná _Setup > Security > Secure Boot_ i roghchlár Omarchy (`Super + Space`), a threoraíonn tríd an socrú thú agus a athosclaíonn tar éis gach atosaíochta. Mura bhfuil an mhír roghchláir sin ann, níl Secure Boot ar fáil ar an tsuiteáil seo. Is iad na céimeanna thíos an rud céanna déanta de láimh. Ar bhoird MSI, seiceáil réamhshocrú na mbogearraí dochte i gcéim 4 de [Cuir Secure Boot ar siúl](#turn-on-secure-boot) freisin.

Tarlaíonn roinnt céimeanna i do shocruithe UEFI, an scáileán socraithe bogearraí dochte ar a dtugtaí an BIOS tráth. Atosaíonn `systemctl reboot --firmware-setup` díreach isteach ann.

### Sula dtosaíonn tú

Bíodh a fhios agat cad a thugann tú suas:

- Ní oibríonn geimhriú fad atá Secure Boot ar siúl.
- Ní féidir roinnt seatanna níos sine a athchóiriú.

Ansin seiceáil gach ceann díobh seo:

- **Windows le BitLocker?** [Cuir BitLocker ar fionraí](#windows-and-bitlocker) sula n-athraíonn tú aon rud i do shocruithe UEFI.
- **Cothrom le dáta?** Rith `omarchy update` agus atosaigh má iarrann sé ort é.
- **TPM 2.0 agus IOMMU ar siúl?** I do shocruithe UEFI, cuir **TPM 2.0** ar siúl, an tslis slándála i do ríomhaire (ar a dtugtar Intel PTT nó AMD fTPM go minic), agus **IOMMU**, a chuireann fál timpeall ar a bhfuil gléasanna in ann a bhaint amach sa chuimhne (Intel VT-d nó AMD-Vi).
- **An féidir leat eochracha Secure Boot a ghlanadh?** Caithfidh do shocruithe UEFI ligean duit é. Ní ligeann roinnt ríomhairí glúine, ar nós go leor Razer Blades, é, agus ní féidir leo Secure Boot a úsáid fós.
- **Fós ar Limine le diosca MBR?** Sula bhféadann Omarchy aistriú go systemd-boot le haghaidh Secure Boot, caithfidh an diosca a choinníonn deighilt córais EFI GPT a úsáid. Stopann an t-aistriú sula ndéanann sé athruithe má aimsíonn sé MBR (`dos`).
- **Cén lódálaí tosaithe?** Rith `omarchy boot backend`. Má deir sé `limine`, caithfidh tú an roghchlár a úsáid seachas na céimeanna thíos, mar go mbogann sé do ríomhaire go systemd-boot ar dtús, an lódálaí tosaithe a theastaíonn ó Secure Boot. Tógann sé sin dhá atosú agus ní féidir é a chealú. Scriosann an bogadh do sheatanna níos sine, agus d'fhéadfadh Windows titim den roghchlár tosaithe, mar sin déan cinnte gur féidir le roghchlár tosaithe do ríomhaire féin Windows a thosú sula dtosaíonn tú.

### Cuir Secure Boot ar siúl

1. Seiceáil an bhfuil do ríomhaire réidh.

   ```bash
   sudo omarchy boot secure --check
   ```

   Mura gclónn sé rud ar bith, tá tú réidh. Má thuairiscíonn sé fadhb, deisigh í (féach [Fabhtcheartú](#troubleshooting)) agus rith an tseiceáil arís.

2. Má tá Secure Boot Omarchy socraithe agat cheana agus a eochracha coinnithe agat, nó má bhainistíonn tú d'eochracha le `sbctl`, scipeáil go céim 3. Má bhraitheann tú ar eochracha saincheaptha Secure Boot eile, stop anseo agus seiceáil leis an té a bhainistíonn na heochracha sin. Is féidir le hiad a ghlanadh córas oibriúcháin eile a stopadh ó thosú. Seachas sin, atosaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup`, glan gach eochair Secure Boot mar a thaispeántar sa tábla thíos, ansin sábháil agus scoir.

3. Ar ais in Omarchy, cláraigh eochracha Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Ar an Snapdragon X2 HP OmniBook Ultra 14, atosaigh díreach isteach i socruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Enabled** sula dtosaíonn tú Omarchy. Ar an gcéad tosú díreach tar éis **Clear All Secure Boot Keys**, is féidir le bogearraí dochte HP eochracha nua-chláraithe a scriosadh uair amháin (fiú nuair a théann tú isteach in UEFI go díreach); má thaispeánann UEFI **Platform Key: Not Enrolled** go fóill, scoir gan sábháil, cláraigh arís uair amháin eile, ansin cumasaigh **Secure Boot** in UEFI. Ar mhúnlaí eile, atosaigh mar is gnách.

4. Casann formhór na ríomhairí Secure Boot ar siúl leo féin ina dhiaidh seo. Mura ndéanann do cheannsa é, cuir ar siúl é i do shocruithe UEFI. Ar bhoird ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin.

   Ar bhoird MSI, má tá rogha **Secure Boot Preset** ag do shocruithe UEFI, déan cinnte go bhfuil sé socraithe go **Maximum Security**, fiú má chas Secure Boot ar siúl go huathoibríoch. Déan é seo sula ndéanann tú BitLocker a atosú má chuir tú ar fionraí é. Is féidir leis an réamhshocrú **Hardware/OS Compatibility** comhpháirteanna tosaithe a theipeann ar sheiceálacha sínithe a cheadú.

5. Seiceáil go bhfuil sé ag obair. Ba chóir do gach líne `PASS` a rá:

   ```bash
   sudo omarchy boot secure status
   ```

6. Má chuir tú BitLocker ar fionraí, tosaigh isteach in Windows agus [cuir ar siúl arís é](#windows-and-bitlocker).

### Eochracha Secure Boot a ghlanadh

Roghnaigh an rogha a ghlanann **gach** eochair. Ná roghnaigh **Restore Factory Keys**, **Reset All Keys**, ná **Reset BIOS Defaults**. Athraíonn ainmneacha roghchláir idir múnlaí, mar sin seiceáil lámhleabhar do ríomhaire mura féidir leat í a aimsiú.

| Branda | Cá bhfaighidh tú é |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: cumasaigh **Custom Mode**, ansin **Delete All Keys**. Fág Custom Mode ar siúl. Ar mhúnlaí a bhfuil roghchlár _Security_ InsydeH2O acu (ar nós an XPS 13 DX13260), socraigh **Secure Boot** go **Enabled**, **Select Secure Mode** go **Audit Mode**, ansin faoi _Expert Key Management_ cumasaigh **Custom Mode** agus socraigh **Delete all Keys** go **YES**; glac le haon chód deimhnithe a thaispeántar ar atosú. Féach [Fabhtcheartú](#troubleshooting). Má fhanann an scáileán dubh ag am tosaithe ina dhiaidh sin ar dheasc a bhfuil cárta grafaicí aici, plugáil an monatóir isteach sa mháthairchlár ina ionad sin. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ar roinnt múnlaí, ní ghlanann **Reset to Setup Mode** iad go léir. |
| **ASUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, múch **Provision Factory Default Keys**, ansin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Reset to Setup Mode_. Freagair no má thairgeann sé **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nó _Boot Options_ ar OmniBook): **Clear All Secure Boot Keys**, ansin deimhnigh nuair a atosaíonn tú. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Fág **Enforce Secure Boot** ar siúl. |

### Windows agus BitLocker

Is é BitLocker criptiú diosca Windows, agus is féidir leis a eochair athshlánaithe a éileamh nuair a athraíonn an socrú tosaithe. Mar sin má úsáideann tú Windows le BitLocker freisin, cuir ar fionraí é fad a shocraíonn tú Secure Boot. (Is leor é a chur ar fionraí anseo. Tá suiteáil Omarchy in aice le Windows difriúil: chuige sin, caithfidh BitLocker a bheith [múchta go hiomlán](04-dual-boot-install.md#bitlocker).)

Ar dtús, sábháil d'eochair athshlánaithe 48 ndigit áit éigin seachas an ríomhaire seo. Ansin, sula n-athraíonn tú aon socruithe UEFI, oscail críochfort mar riarthóir in Windows agus rith:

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

4. Má chuir tú BitLocker ar fionraí, tosaigh isteach in Windows agus [cuir ar siúl arís é](#windows-and-bitlocker).

### Fabhtcheartú

| Fadhb | Deisiú |
|---|---|
| Luann an tseiceáil modúil DKMS | Is tiománaithe iad modúil DKMS a thóg do ríomhaire féin, agus ní féidir le Secure Boot iad sin a lódáil. Bain an pacáiste `-dkms` a ainmníonn sé agus a fhillteán atá fágtha in `/var/lib/dkms`, nó cuir leagan sínithe Omarchy ina ionad, ar nós `linux-omarchy-nvidia-open` in ionad `nvidia-open-dkms`. Le haghaidh rialaitheoirí Xbox, rith `omarchy install gaming xbox-controllers`. Teastaíonn ó thiománaithe sínithe gurb é `linux-omarchy` d'aon eithne amháin, agus nach gcoinnítear siar ó nuashonruithe é. |
| Tá TPM 2.0 ar iarraidh | Cuir **TPM 2.0** (Intel PTT nó AMD fTPM) ar siúl i do shocruithe UEFI. Má tá socrú bainc PCR ann, roghnaigh **SHA-256**. |
| Níl IOMMU ar fáil | Cuir **Intel VT-d** nó **AMD-Vi** ar siúl i do shocruithe UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rith `sudo omarchy boot rebuild` agus atosaigh. |
| Earráid eochrach `immutable` le linn cláraithe | B'fhéidir nár ghlan do bhogearraí dochte ach eochair amháin. Má tá tú ag socrú le heochracha nua, úsáid an rogha a ghlanann **gach** eochair Secure Boot. |
| Coinníonn an socrú ag iarraidh ort na heochracha a ghlanadh, nó ní thairgeann an UEFI ach **Audit Mode** | Ar bhogearraí dochte Dell lena mbaineann sé, glan gach eochair Secure Boot agus roghnaigh **Audit Mode** in UEFI. Ar bhogearraí dochte InsydeH2O XPS 13 DX13260 (an cluaisín _Security_), socraigh **Secure Boot** go **Enabled**, **Select Secure Mode** go **Audit Mode**, ansin faoi _Expert Key Management_ socraigh **Custom Mode** go **Enabled** agus **Delete all Keys** go **YES**, agus glac leis an gcód deimhnithe a thaispeántar ar atosú. Fanann forfheidhmiú Secure Boot múchta fad atá na bogearraí dochte in Audit Mode. Tosaigh Omarchy agus oscail _Setup > Security > Secure Boot_. Roghnaigh **Re-enroll Secure Boot keys** má thairgtear é, ansin deimhnigh **Enable Secure Boot now?** agus lean treoracha atosaíochta an draoi. |
| `SecureBoot=0` tar éis atosaíochta | Cuir **Secure Boot** ar siúl i do shocruithe UEFI. Ar bhoird ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin. |
| Earráid `extra signature` | Rinne uirlis eile, ar nós `sbctl sign`, comhaid tosaithe Omarchy a athshíniú. Rith `sudo omarchy boot secure status` agus úsáid `sudo sbctl remove-file <path>` do gach conair a liostaítear ar an líne `sbctl tracking`. Má ainmníonn an earráid an eithne, athshuiteáil í le `sudo pacman -S linux-omarchy`. Má ainmníonn sí an lódálaí, rith `sudo pacman -S systemd-boot-omarchy-signed`. Ansin rith `sudo omarchy boot rebuild`. Ná úsáid `sbctl sign` ar chomhaid Omarchy. |
| Diúltaíonn athshocrú monarchan nó athchóiriú seata rith | [Múch Secure Boot](#turn-off-secure-boot) ar dtús. |
