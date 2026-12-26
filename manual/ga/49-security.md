# Slándáil

Tá slándáil thar a bheith tábhachtach ag Omarchy. Tá sé i gceist gur córas oibriúcháin é seo ar féidir leat a úsáid chun _Obair Fhíor_ a dhéanamh sa _Domhan Fíor_, áit nach féidir le ríomhaire glúine a chailliúint géarchéim slándála a chruthú. Díreach as an mbosca, gan aon rud le socrú agat:

- **Déanann ISO reatha Omarchy do chóras agus do chomhaid a chriptiú.** Úsáideann sé LUKS, an gnáthchriptiú diosca Linux. Cosnaíonn pasfhocal do dhiosca do chomhaid má chailltear nó má ghoidtear do ríomhaire. D’fhéadfadh suiteálacha níos sine a bheith socraithe gan chriptiú.
- **Tá an balla dóiteáin ar siúl.** Tá an trácht isteach go léir blocáilte ach amháin an méid beag a theastaíonn ó líonra baile. Féach [an balla dóiteáin](#the-firewall).
- **Tagann socruithe slándála go tapa.** Is dáileadh rollach é Arch, an dáileadh ar a bhfuil Omarchy bunaithe, mar sin tá socrú ar aon leochaileacht ar fáil a luaithe a dhéantar pacáiste de. Rith `omarchy update` agus tá sé agat.
- **Tagann do bhogearraí ó liosta gearr foinsí.** Féach [cá as a dtagann do bhogearraí](#where-your-software-comes-from).

Is é an chuid eile den chaibidil seo na rudaí is féidir leat a athrú: do phasfhocail, cathain a iarrann an meaisín iad, conas meaisín a thabhairt ar aghaidh, agus Secure Boot. Le haghaidh logáil isteach le méarloirg agus FIDO2, féach [fíordheimhniú crua-earraí](38-hardware-authentication.md).

## Do phasfhocail a athrú

Tá dhá phasfhocal ag suiteáil chriptithe: osclaíonn ceann an tiomántán ag am tosaithe, is le haghaidh logáil isteach agus `sudo` an ceann eile. Déanann an socrú an dá rud mar an gcéanna, agus athraíonn _Update > Password_ i roghchlár Omarchy (`Super + Space`) an dá rud le chéile, mar sin fanann siad mar an gcéanna. Iarrann sé pasfhocal reatha an tiomántáin, ansin an ceann nua, athraíonn sé ceann an tiomántáin, agus ansin socraíonn sé do phasfhocal logáil isteach chun teacht leis.

- Ar mheaisín gan chriptiú tiomántáin, ní athraíonn sé ach do phasfhocal logáil isteach.
- Má chuirtear isteach ar athrú, rith _Update > Password_ arís. Iarrann sé an pasfhocal a osclaíonn an tiomántán anois, críochnaíonn sé an t-athrú, agus socraíonn sé do phasfhocal logáil isteach chuige.
- Chun pasfhocal tiomántáin chriptithe eile a athrú, rith `omarchy drive password` i dteirminéal.

## sudo gan phasfhocal

Uaireanta ba mhaith leat go stopfadh `sudo` ag iarraidh, go minic nuair a bhíonn gníomhaire AI ag déanamh tréimhse fada oibre córais duit. Cuireann _Setup > Security > Passwordless Sudo_ é sin ar siúl, agus fanann sé ar siúl, trasna atosaíochtaí freisin, go dtí go múchann tú é. Suíonn deilbhín rabhaidh dearg in aice leis na táscairí eile sa bharra uachtarach an t-am ar fad. Cliceáil é, nó rith an t-ordú arís, chun sudo gan phasfhocal a mhúchadh. Ó theirminéal, is é `omarchy security passwordless sudo` é.

Má thuairiscíonn an t-ordú earráid údaraithe nó glantacháin, réitigh í sula ndéanann tú iarracht arís: ní chiallaíonn earráid go bhfuil sudo gan phasfhocal múchta.

Bí soiléir faoi seo: fad atá sé ar siúl, is féidir le haon rud a ritheann mar d’úsáideoir aon rud a dhéanamh mar root gan a bheith fiafraíthe de. Sin é an pointe ar fad, agus sin é an riosca ar fad freisin.

## Glas diosca

Ar ríomhaire le sliseog slándála TPM 2.0, ceanglaíonn _Setup > Security > Disk Lock_ do dhiosca criptithe leis an ríomhaire seo. Clóscríobhann tú an pasfhocal diosca céanna fós ag am tosaithe, ach ní oibríonn sé ach in éineacht leis an tslis, mar sin ní féidir le duine a bhaineann an diosca amach, nó a chóipeálann é, é a oscailt leis an bpasfhocal amháin. Cuireann suiteáil nua é seo ar siúl de ghnáth uaithi féin nuair a thacaíonn an ríomhaire leis, ach fágann sé múchta é ar dhiosca criptithe a d’ullmhaigh tú féin.

Má chuireann tú ar siúl é, tugtar eochair aisghabhála duit, mura bhfuil ceann ag an diosca cheana. Sábháil í i do bhainisteoir pasfhocal: osclaíonn sí an diosca má athshocraítear nó má athsholáthraítear an tslis choíche. Roghnaigh Disk Lock arís chun é a mhúchadh, rud ba cheart duit a dhéanamh sula mbogann tú an diosca go ríomhaire eile nó sula n-athsholáthraíonn tú an máthairchlár. I dteirminéal, déanann `omarchy security tpm` an rud céanna.

## Logáil isteach gan phasfhocal

Caithfidh roinnt meaisíní tosú gan aon duine ann chun pasfhocal an diosca a chlóscríobh: meaisín cianda, freastalaí baile, nó ceann a thug tú do ghníomhaire. Cuireann _Setup > Security > Passwordless Login_ eochair a osclaíonn an diosca isteach san íomhá tosaithe, mar sin tosaíonn an meaisín díreach chuig do dheasc. Stopann dúiseacht ó chodladh ag iarraidh do phasfhocal freisin. Fanann sé ar siúl, le deilbhín rabhaidh dearg sa bharra uachtarach, go dtí go gclioceálann tú an deilbhín sin nó go ritheann tú arís é chun é a mhúchadh, rud a bhaineann an eochair den diosca.

Fad atá sé ar siúl, ní chosnaíonn an criptiú an meaisín a thuilleadh i gcoinne duine a thógann é: taistealaíonn an eochair leis. Ná cuir ar siúl é ach ar feadh an ama a theastaíonn uait é. (Le haghaidh suiteálacha gan duine i láthair de mheaisíní den sórt sin, féach [suiteálacha gan duine i láthair](06-unattended-installs.md).)

## Eochracha SSH

Is féidir le gach ríomhaire le TPM, an tslis slándála atá ionsuite i bhformhór na ríomhairí glúine ó 2016, eochair SSH dá chuid féin a bheith aige, ceangailte leis an tslis sin. Ní chóipeáiltear aon rud rúnda riamh idir do ríomhairí, agus ciallaíonn ríomhaire glúine a chailliúint eochair amháin a bhaint. Rith `omarchy security ssh key` chun eochair phoiblí an ríomhaire seo a fheiceáil. An chéad uair, cruthaíonn sé ceann.

Oibríonn an eochair gan frása pas ná leid, agus níl úsáid ar bith ina comhad ar aon mheaisín eile, mar sin ní féidir í a chóipeáil as agus a úsáid in áit eile. Is féidir le clár a ritheann mar thusa ar an ríomhaire seo í a úsáid fós fad a ritheann sé. Is ECDSA iad eochracha TPM, ní Ed25519, rud a ghlacann GitHub agus OpenSSH leis an dá rud.

Ní fhaigheann ríomhaire gan TPM, ar nós Mac Apple Silicon, aon eochair ó Omarchy. Tabhair do cheann féin leat, le frása pas.

Chun an eochair a úsáid idir do ríomhairí, sínigh isteach le `gh auth login` chun Publish agus Revoke a thaispeáint i roghchlár SSH.

1. Roghnaigh _Setup > Security > SSH > Publish Key to GitHub_ ar gach ríomhaire, nó rith `omarchy security ssh publish`. Cruthaíonn sé an eochair mura bhfuil ceann ann fós, cóipeálann sé í, agus osclaíonn sé leathanach GitHub chun í a chur leis. Tabhair ainm an ríomhaire mar theideal uirthi, ionas gur féidir leat iad a aithint óna chéile. Sin é a ligeann duit `git push` a dhéanamh thar SSH freisin.
2. Ar ríomhaire ar mian leat logáil isteach chuige, roghnaigh _Setup > Security > SSH > Allow Logins_ agus roghnaigh do eochracha a fháil ó GitHub.
3. Nuair a chuireann tú ríomhaire leis nó nuair a scaoilfidh tú ceann, roghnaigh _Setup > Security > SSH > Sync Keys from GitHub_ (nó rith `omarchy security ssh sync`) ar na cinn a logálann tú isteach chucu. Cuireann sé na heochracha a foilsíodh ó shin leis agus baineann sé na cinn a scrios tú ó GitHub. Fágtar eochracha a chuir tú leis de láimh mar atá siad. Tá gach cuntas pinithe lena ID cuntais GitHub, mar sin má ghabhann duine eile d’ainm úsáideora choíche, diúltaíonn sync seachas a n-eochracha a ligean isteach. Tar éis duit do chuntas féin a athainmniú, sioncronaigh an t-ainm nua.

Chun ríomhaire a scor, nó ceann a chaill tú a ghearradh amach, roghnaigh _Setup > Security > SSH > Revoke Key on GitHub_ (nó rith `omarchy security ssh revoke`). Osclaíonn sé leathanach GitHub de do eochracha agus taispeánann sé méarloirg an ríomhaire seo, ionas gur féidir leat an ceann ceart a scriosadh, ansin sioncronaigh mar atá i gcéim 3. Má scriosann tú an eochair dheireanach ar do chuntas GitHub, diúltaíonn sync seachas tú a ghlasáil amach, mar sin bain a líne `github:` as `~/.ssh/authorized_keys` de láimh.

Má tá srianta SSH áitiúla ag gach eochair ar chuntas sioncronaithe cheana, taifeadann sync a ID cuntais GitHub i dtrácht `# omarchy-ssh-sync` in `~/.ssh/authorized_keys`. Bain an trácht sin chun stop a chur le sioncronú agus do eochracha srianta á gcoimeád agat.

Baineann GitHub eochracha nár úsáideadh leis ar feadh bliana. Titimfidh ríomhaire nach logálann isteach ach chuig do ríomhairí eile as ar an mbealach sin, agus bainfidh an chéad sioncronú eile a rochtain.

## Gníomhaire SSH

Ar ríomhaire le TPM, ritheann Omarchy gníomhaire SSH díreach as an mbosca: gníomhaire TPM, a choinníonn eochair an ríomhaire seo. Téann eochracha eile a chuireann tú leis le `ssh-add` ar aghaidh chuig gníomhaire OpenSSH féin taobh thiar de, mar sin freastalaíonn gníomhaire amháin ar an dá rud, agus clóscríobhann tú frása pas eochrach uair amháin in aghaidh an logála isteach.

Má bhunaigh tú an gníomhaire gcr níos sine roimhe seo, d’fhág Omarchy mar atá é. Roghnaigh _Setup > Security > SSH > Switch to TPM_ chun bogadh anonn, ansin logáil amach agus ar ais isteach. Cruthaíonn sé eochair an ríomhaire seo, agus má sheolann `~/.ssh/config` ssh chuig gcr, díríonn sé an líne sin chuig gníomhaire TPM agus coimeádann sé an sean-chomhad mar `~/.ssh/config.bak`. Rith `ssh-add path/to/private-key` tar éis gach logála isteach chun eochair a dhíghlasáil a dhíghlasáladh gcr as d’fháinne eochracha roimhe seo.

Má úsáideann tú 1Password le haghaidh SSH, seolann a líne `IdentityAgent` in `~/.ssh/config` ssh thar eochair an ríomhaire seo, agus deir `omarchy security ssh key` amhlaidh. Bain an líne sin chun eochair TPM a úsáid, nó coimeád an dá rud: taispeánann `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` conas ligean do ghníomhaire TPM eochracha 1Password a bhaint amach freisin.

## An balla dóiteáin

Tá an balla dóiteáin ar siúl de réir réamhshocraithe agus blocálann sé an trácht isteach go léir, le roinnt eisceachtaí:

| Ceadaithe isteach | Cén fáth |
| --- | --- |
| Port 53317 | Comhroinnt comhad [LocalSend](https://localsend.org/) |
| DNS Ilchraolta (port 5353) | Ligeann sé do phrintéirí agus gléasanna eile ar do líonra a chéile a aimsiú. Fógraíonn sé ainm do ríomhaire ann freisin. |
| Ping, DHCP, agus fionnachtain UPnP | Lamháltais chaighdeánacha UFW, lena n-áirítear seoladh a fháil ó do ródaire |
| Ceisteanna DNS ó choimeádáin Docker | Glactar leo ach amháin ag seoladh droichid Docker (172.17.0.1), réiteoir an ríomhaire féin, ó na raonta seoltaí príobháideacha a thugann Docker dá choimeádáin |

Tá dhá rud eile faoi ghlas a shílfeá a bheadh oscailte:

- **Tá SSH múchta** go dtí go gcuireann tú ar siúl é via _Setup > Security > SSH > Allow Logins_, rud a údaraíonn d’eochair SSH, a mhúchann logálacha isteach le pasfhocal, agus a osclaíonn port 22 (teorantach ó thaobh ráta i gcoinne brute force) ansin amháin. Múchann _Stop Logins_ sa roghchlár céanna arís é.
- **Ní féidir le Docker calafoirt a oscailt don domhan de thaisme.** Úsáideann Omarchy socrú [ufw-docker](https://github.com/chaifeng/ufw-docker) chun do choimeádáin a choinneáil ó bheith nochta.

## Cá as a dtagann do bhogearraí

De réir réamhshocraithe, ní bhraitheann Omarchy ach ar phacáistí ó stórtha core/extra/multilib Arch féin (Arch Linux ARM ar mheaisíní ARM) agus a Stór Pacáistí Omarchy féin. Is féidir leat bogearraí a shuiteáil ón AUR, ach ní dhéanann an bhunsuiteáil amhlaidh. Ní tharraingíonn ach cúpla suiteáil roghnach, ar nós na mbrabhsálaithe tríú páirtí, ón AUR.

Tá bonneagar dáileacháin Omarchy (na ISO-anna, pacáistí Omarchy, scáthán Arch) á óstáil ar CDN Cloudflare, taobh thiar dá chosaint DDoS, a choinníonn ar fáil é. Tá gach rud sínithe, féach [eochracha sínithe](#signing-keys).

## Meaisín a d’úsáid tú cheana a thabhairt ar aghaidh

Má tá tú ag tabhairt do mheaisín ar aghaidh do dhuine eile, ní gá duit é a athshuiteáil. Rith _Remove > Factory Reset_ i roghchlár Omarchy, clóscríobh `reset` chun deimhniú, cuir isteach pasfhocal criptithe do thiomántáin má iarrtar ort, agus atosnaigh.

Scriosann sin gach cuntas úsáideora agus gach rud in `/home`, caitheann sé amach na pacáistí agus na hathruithe córais go léir a rinne tú ó shuiteáil, agus glanann sé céannacht an mheaisín: naisc líonra, eochracha óstach, agus gach rud. Is é an treoraí socraithe ón gcéad tosú a thagann ar ais, réidh dá úinéir nua a n-ainm féin agus pasfhocal a chur isteach, rud a dhíghlasálann an tiomántán freisin má tá sé criptithe.

Trí rud le heolas ar dtús:

- Oibríonn sé trí [seat](48-system-snapshots.md) bonnlíne an tsuiteálaí a athchóiriú, mar sin níl sé ar fáil ach ar mheaisíní a suiteáladh ón ISO Omarchy.
- Ní scriosadh slán é athshocrú monarchan. Ar thiomántán neamhchriptithe scriosann sé do chomhaid, agus ar cheann criptithe athraíonn sé an pasfhocal gan an méid a bhí ann a athchriptiú. Má bhí na sonraí íogair, úsáid nós imeachta scriosta shláin mhonaróir an tiomántáin sula n-athsuiteálann tú agus sula dtugann tú an meaisín ar aghaidh.
- Má chuir tú Secure Boot ar siúl, [múch é](#turn-off-secure-boot) roimh an athshocrú. Téann meaisín a bogadh chuig systemd-boot le haghaidh Secure Boot ar ais chuig a bhuntosaítheoir, mar sin bunaíonn a úinéir nua Secure Boot ón tús.

## Eochracha Sínithe

Tá gach ISO agus pacáiste Omarchy sínithe, mar sin is féidir leat a sheiceáil gurb é an méid a d’íoslódáil tú an méid a d’fhoilsigh Omarchy. Is é `40DFB630FF42BCFFB047046CF0134EE680CAC571` an eochair phoiblí le haghaidh síniúcháin ISO go léir agus pacáistí stóir Omarchy ([fíoraigh ag openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Tá sí sa phacáiste `omarchy/omarchy-keyring` freisin, agus sin é an chaoi a sroicheann aon athrú eochrach amach anseo do mheaisín.

Is féidir leat síniú aon eisiúna ISO a fháil trí `.sig` a chur lena URL, ar nós `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, nó `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Tosaíonn ISO-anna eagrán na Síne le `omarchy-cn` ina ionad sin, ar nós `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Déanann Secure Boot do ríomhaire a sheiceáil go bhfuil an tosaitheoir (an clár beag a thosaíonn Omarchy) agus an eithne sínithe sula dtosaíonn sé iad, mar sin ní féidir le haon rud a ndearnadh cur isteach air lódáil ag am tosaithe. Ní gá duit é le haghaidh úsáide laethúla, ach tá sé ag teastáil ó roinnt cluichí, ar nós [Fortnite](23-gaming.md#fortnite).

Oibríonn sé ar fhormhór PC-anna Intel agus AMD, agus ar mheaisíní UEFI ARM64 le TPM 2.0, ARM SMMU, agus an eithne ARM64 sínithe (`linux-omarchy-efi-signed`, ar nós ríomhairí glúine Snapdragon tacaithe). Níl sé ar fáil ar Mac-anna, ar an Raspberry Pi, ar an Steam Deck, ná ar mheaisíní ARM gan TPM 2.0 nó gan bhainistíocht eochracha UEFI Secure Boot.

Is é an bealach is éasca é a bhunú ná _Setup > Security > Secure Boot_ i roghchlár Omarchy (`Super + Space`), a threoraíonn tú tríd an socrú agus a athosclaíonn tar éis gach atosaigh. Mura bhfuil an mhír roghchláir sin ann, níl Secure Boot ar fáil ar an tsuiteáil seo. Is iad na céimeanna thíos an rud céanna déanta de láimh. Ar chláir MSI, seiceáil freisin an réamhshocrú firmware i gcéim 4 de [Secure Boot a chur ar siúl](#turn-on-secure-boot).

Tarlaíonn roinnt céimeanna i do shocruithe UEFI, an scáileán socraithe firmware ar tugadh an BIOS air roimhe seo. Atosnaíonn `systemctl reboot --firmware-setup` díreach isteach ann.

### Sula dtosaíonn tú

Bíodh a fhios agat cad a thugann tú suas:

- Ní oibríonn geimhriú fad atá Secure Boot ar siúl.
- Ní féidir roinnt seatanna níos sine a athchóiriú.

Ansin seiceáil gach ceann díobh seo:

- **Windows le BitLocker?** [Cuir BitLocker ar fionraí](#windows-and-bitlocker) sula n-athraíonn tú aon rud i do shocruithe UEFI.
- **Suas chun dáta?** Rith `omarchy update` agus atosnaigh má iarrann sé ort.
- **TPM 2.0 agus IOMMU ar siúl?** I do shocruithe UEFI, cuir **TPM 2.0** ar siúl, an tslis slándála i do ríomhaire (ar a dtugtar Intel PTT nó AMD fTPM go minic), agus **IOMMU**, a chuireann fál ar an méid is féidir le gléasanna a bhaint amach sa chuimhne (Intel VT-d nó AMD-Vi).
- **An féidir leat eochracha Secure Boot a ghlanadh?** Caithfidh do shocruithe UEFI ligean duit. Ní ligeann roinnt ríomhairí glúine, ar nós go leor Razer Blades, agus ní féidir leo Secure Boot a úsáid fós.
- **Fós ar Limine le diosca MBR?** Sula bhféadfaidh Omarchy aistriú chuig systemd-boot le haghaidh Secure Boot, caithfidh an diosca ina bhfuil do dheighilt córais EFI GPT a úsáid. Stopann an t-aistriú sula ndéanann sé athruithe má aimsíonn sé MBR (`dos`).
- **Cén tosaitheoir?** Rith `omarchy boot backend`. Má deir sé `limine`, caithfidh tú an roghchlár a úsáid seachas na céimeanna thíos, mar bogann sé do ríomhaire chuig systemd-boot ar dtús, an tosaitheoir a theastaíonn ó Secure Boot. Tógann sé sin dhá atosú agus ní féidir é a chealú. Scriosann an bogadh do sheatanna níos sine, agus d’fhéadfadh Windows titim den roghchlár tosaithe, mar sin déan cinnte gur féidir le roghchlár tosaithe do ríomhaire féin Windows a thosú sula dtosaíonn tú.

### Secure Boot a chur ar siúl

1. Seiceáil an bhfuil do ríomhaire réidh.

   ```bash
   sudo omarchy boot secure --check
   ```

   Mura bpriontálann sé aon rud, tá tú réidh. Má thuairiscíonn sé fadhb, réitigh í (féach [Fabhtcheartú](#troubleshooting)) agus rith an tseiceáil arís.

2. Má bhunaigh tú Omarchy Secure Boot cheana agus má choinnigh tú a eochracha, nó má bhainistíonn tú d’eochracha le `sbctl`, scipeáil chuig céim 3. Má bhraitheann tú ar eochracha Secure Boot saincheaptha eile, stop anseo agus seiceáil le cibé duine a bhainistíonn na heochracha sin. Is féidir le hiad a ghlanadh córas oibriúcháin eile a stopadh ó thosú. Seachas sin, atosnaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup`, glan gach eochair Secure Boot mar a thaispeántar sa tábla thíos, ansin sábháil agus scoir.

3. Ar ais in Omarchy, cláraigh eochracha Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Ar an Snapdragon X2 HP OmniBook Ultra 14, atosnaigh díreach isteach i socruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Enabled** sula dtosaíonn tú Omarchy. Ar an gcéad tosú díreach tar éis **Clear All Secure Boot Keys**, is féidir le firmware HP eochracha nuachláraithe a scriosadh uair amháin (fiú nuair a théann tú isteach in UEFI go díreach); má thaispeánann UEFI **Platform Key: Not Enrolled** fós, scoir gan sábháil, cláraigh uair amháin eile, ansin cumasaigh **Secure Boot** in UEFI. Ar mhúnlaí eile, atosnaigh de ghnáth.

4. Cuireann formhór na ríomhairí Secure Boot ar siúl leo féin ina dhiaidh seo. Mura ndéanann do cheann amhlaidh, cuir ar siúl é i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin.

   Ar chláir MSI, má tá rogha **Secure Boot Preset** i do shocruithe UEFI, déan cinnte go bhfuil sí socraithe go **Maximum Security**, fiú má chuir Secure Boot ar siúl go huathoibríoch. Déan é seo sula n-atosnaíonn tú BitLocker má chuir tú ar fionraí é. Is féidir leis an réamhshocrú **Hardware/OS Compatibility** comhpháirteanna tosaithe a ligean isteach a theipeann orthu seiceálacha síniúcháin.

5. Seiceáil go bhfuil sé ag obair. Ba cheart do gach líne `PASS` a rá:

   ```bash
   sudo omarchy boot secure status
   ```

6. Má chuir tú BitLocker ar fionraí, tosnaigh isteach in Windows agus [cuir ar siúl arís é](#windows-and-bitlocker).

### Eochracha Secure Boot a ghlanadh

Roghnaigh an rogha a ghlanann **gach** eochair. Ná roghnaigh **Restore Factory Keys**, **Reset All Keys**, ná **Reset BIOS Defaults**. Athraíonn ainmneacha roghchláir idir mhúnlaí, mar sin seiceáil lámhleabhar do ríomhaire mura féidir leat é a aimsiú.

| Branda | Cá háit a bhfaighidh tú é |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: cumasaigh **Custom Mode**, ansin **Delete All Keys**. Fág Custom Mode ar siúl. Ar mhúnlaí le roghchlár _Security_ InsydeH2O (ar nós an XPS 13 DX13260), socraigh **Secure Boot** go **Enabled**, **Select Secure Mode** go **Audit Mode**, ansin faoi _Expert Key Management_ cumasaigh **Custom Mode** agus socraigh **Delete all Keys** go **YES**; glac le haon chód deimhnithe a thaispeántar ar atosú. Féach [Fabhtcheartú](#troubleshooting). Má fhanann an scáileán dubh ag am tosaithe ina dhiaidh sin ar dheasc le cárta grafaicí, plugáil an monatóir isteach sa mháthairchlár ina ionad sin. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ar roinnt múnlaí, ní ghlanann **Reset to Setup Mode** iad go léir. |
| **ASUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, múch **Provision Factory Default Keys**, ansin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Reset to Setup Mode_. Freagair níl má thairgeann sé **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nó _Boot Options_ ar OmniBook): **Clear All Secure Boot Keys**, ansin deimhnigh nuair a atosnaíonn tú. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Fág **Enforce Secure Boot** ar siúl. |

### Windows agus BitLocker

Is é BitLocker criptiú diosca Windows, agus is féidir leis a eochair aisghabhála a éileamh nuair a athraíonn an socrú tosaithe. Mar sin má úsáideann tú Windows le BitLocker freisin, cuir ar fionraí é fad a bhunaíonn tú Secure Boot. (Is leor é a chur ar fionraí anseo. Tá suiteáil Omarchy in aice le Windows difriúil: chuige sin, caithfidh BitLocker a bheith [múchta go hiomlán](04-dual-boot-install.md#bitlocker).)

Ar dtús, sábháil d’eochair aisghabhála 48 ndigit áit éigin seachas an ríomhaire seo. Ansin, sula n-athraíonn tú aon socruithe UEFI, oscail teirminéal mar riarthóir in Windows agus rith:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Nuair a bhíonn tú réidh chun BitLocker a chur ar siúl arís, tosnaigh Windows ó roghchlár tosaithe do ríomhaire féin agus rith é seo i dteirminéal riarthóra.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot a mhúchadh

1. Má úsáideann tú Windows le BitLocker, [cuir ar fionraí ar dtús é](#windows-and-bitlocker).
2. Atosnaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Disabled**.
3. Ar ais in Omarchy, rith:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Má chuir tú BitLocker ar fionraí, tosnaigh isteach in Windows agus [cuir ar siúl arís é](#windows-and-bitlocker).

### Fabhtcheartú

| Fadhb | Socrú |
|---|---|
| Deir an tseiceáil faoi mhodúil DKMS | Is tiománaithe iad modúil DKMS a thóg do ríomhaire é féin, agus ní féidir le Secure Boot iad sin a lódáil. Bain an pacáiste `-dkms` a ainmníonn sé agus a fhillteán fágtha in `/var/lib/dkms`, nó cuir leagan sínithe Omarchy ina ionad, ar nós `linux-omarchy-nvidia-open` le haghaidh `nvidia-open-dkms`. Le haghaidh rialtóirí Xbox, rith `omarchy install gaming xbox-controllers`. Teastaíonn ó thiománaithe sínithe gurb é `linux-omarchy` an t-aon eithne atá agat, agus nach gcuirtear siar ó nuashonruithe é. |
| Tá TPM 2.0 ar iarraidh | Cuir **TPM 2.0** (Intel PTT nó AMD fTPM) ar siúl i do shocruithe UEFI. Má tá socrú bainc PCR ann, roghnaigh **SHA-256**. |
| Níl IOMMU ar fáil | Cuir **Intel VT-d** nó **AMD-Vi** ar siúl i do shocruithe UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rith `sudo omarchy boot rebuild` agus atosnaigh. |
| Earráid eochrach `immutable` le linn cláraithe | D’fhéadfadh do firmware eochair amháin a bheith glanta aige. Má tá tú ag bunú le heochracha nua, úsáid an rogha a ghlanann **gach** eochair Secure Boot. |
| Leanann an socrú ag iarraidh ort na heochracha a ghlanadh, nó ní thairgeann an UEFI ach **Audit Mode** | Ar firmware Dell a bhfuil tionchar air, glan gach eochair Secure Boot agus roghnaigh **Audit Mode** in UEFI. Ar firmware XPS 13 DX13260 InsydeH2O (cluaisín _Security_), socraigh **Secure Boot** go **Enabled**, **Select Secure Mode** go **Audit Mode**, ansin faoi _Expert Key Management_ socraigh **Custom Mode** go **Enabled** agus **Delete all Keys** go **YES**, agus glac leis an gcód deimhnithe a thaispeántar ar atosú. Fanann forfheidhmiú Secure Boot múchta fad atá an firmware in Audit Mode. Tosnaigh Omarchy agus oscail _Setup > Security > Secure Boot_. Roghnaigh **Re-enroll Secure Boot keys** má thairgtear é, ansin deimhnigh **Enable Secure Boot now?** agus lean treoracha atosaigh an treoraí. |
| `SecureBoot=0` tar éis atosaigh | Cuir **Secure Boot** ar siúl i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin. |
| Earráid `extra signature` | D’athshínigh uirlis eile, ar nós `sbctl sign`, comhaid tosaithe Omarchy. Rith `sudo omarchy boot secure status` agus úsáid `sudo sbctl remove-file <path>` le haghaidh gach conaire a liostaítear ar líne `sbctl tracking`. Má ainmníonn an earráid an eithne, athshuiteáil í le `sudo pacman -S linux-omarchy`. Má ainmníonn sí an lódálaí, rith `sudo pacman -S systemd-boot-omarchy-signed`. Ansin rith `sudo omarchy boot rebuild`. Ná húsáid `sbctl sign` ar chomhaid Omarchy. |
| Diúltaíonn athshocrú monarchan nó athchóiriú seat rith | [Múch Secure Boot](#turn-off-secure-boot) ar dtús. |
