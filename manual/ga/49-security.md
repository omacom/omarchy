# Slándáil

Glacann Omarchy leis an tslándáil go han-dáiríre. Tá sé seo ceaptha mar chóras oibriúcháin is féidir leat a úsáid chun _Fhíor-Obair_ a dhéanamh sa _Domhan Réadach_, áit nach féidir le ríomhaire glúine a chailleadh éigeandáil slándála a chruthú. Díreach as an mbosca, gan aon rud le socrú agat:

- **Criptíonn an ISO Omarchy reatha do chóras agus do chomhaid.** Úsáideann sé LUKS, criptiú diosca caighdeánach Linux. Cosnaíonn do phasfhocal diosca do chomhaid má chailltear nó má ghoidtear do ríomhaire. D'fhéadfadh suiteálacha níos sine a bheith socraithe gan criptiú.
- **Tá an balla dóiteáin ar siúl.** Cuirtear bac ar an trácht isteach go léir seachas an beagán a theastaíonn ó líonra baile. Féach [an balla dóiteáin](#the-firewall).
- **Tagann socruithe slándála go tapa.** Is dáileadh rollach é Arch, an dáileadh ar a bhfuil Omarchy bunaithe, mar sin tá socrú ar aon leochaileacht ar fáil chomh luath agus a phacáistítear é. Rith `omarchy update` agus beidh sé agat.
- **Tagann do bhogearraí ó liosta gearr foinsí.** Féach [cá has a dtagann do bhogearraí](#where-your-software-comes-from).

Is é an chuid eile den chaibidil seo cad is féidir leat a athrú: do phasfhocail, cathain a iarrann an meaisín iad, conas meaisín a thabhairt ar aghaidh, agus Secure Boot. Maidir le logáil isteach le méarloirg agus FIDO2, féach [fíordheimhniú crua-earraí](38-hardware-authentication.md).

## Do phasfhocail a athrú

Tá dhá phasfhocal ag suiteáil chriptithe: díghlasálann ceann an tiomántán ag an tosú, is é an ceann eile do phasfhocal logála isteach agus `sudo`. Déanann an socrú iad a bheith mar an gcéanna, agus athraíonn _Update > Password_ sa roghchlár Omarchy (`Super + Space`) iad araon le chéile, mar sin fanann siad mar an gcéanna. Iarrann sé an pasfhocal diosca reatha, ansin an ceann nua, athraíonn sé pasfhocal an tiomántáin, agus ansin socraíonn sé do phasfhocal logála isteach chun teacht leis.

- Ar mheaisín gan criptiú tiomántáin, athraíonn sé do phasfhocal logála isteach amháin.
- Má chuirtear isteach ar athrú, rith _Update > Password_ arís. Iarrann sé an pasfhocal a dhíghlasálann an tiomántán anois, críochnaíonn sé an t-athrú, agus socraíonn sé do phasfhocal logála isteach dó.
- Chun pasfhocal tiomántáin chriptithe eile a athrú, rith `omarchy drive password` i gcríochfort.

## sudo gan pasfhocal

Uaireanta ba mhaith leat go stopfadh `sudo` ag iarraidh, go minic nuair a bhíonn gníomhaí AI ag déanamh tréimhse fada oibre córais duit. Cuireann _Setup > Security > Passwordless Sudo_ sin ar siúl, agus fanann sé ar siúl, ar fud atosaithe freisin, go dtí go múchann tú é. Suíonn deilbhín rabhaidh dearg in aice leis na táscairí eile sa bharra uachtarach an t-am ar fad. Cliceáil air, nó rith an t-ordú arís, chun sudo gan pasfhocal a mhúchadh. Ó chríochfort, is é `omarchy security passwordless sudo` é.

Má thuairiscíonn an t-ordú earráid údaraithe nó glantacháin, réitigh é sula ndéanann tú iarracht arís: ní chiallaíonn earráid go bhfuil sudo gan pasfhocal múchta.

Bí soiléir faoi seo: fad atá sé ar siúl, is féidir le haon rud a ritheann mar do úsáideoir aon rud a dhéanamh mar root gan ceist a chur. Sin an pointe ar fad, agus sin an riosca ar fad freisin.

## Glas diosca

Ar ríomhaire le slis slándála TPM 2.0, ceanglaíonn _Setup > Security > Disk Lock_ do dhiosca criptithe leis an ríomhaire seo. Clóscríobhann tú an pasfhocal diosca céanna fós ag an am tosaithe, ach ní oibríonn sé ach in éineacht leis an tslis, mar sin ní féidir le duine a thógann an diosca amach, nó a chóipeálann é, é a oscailt leis an bpasfhocal amháin. Casann suiteáil nua é seo air féin de ghnáth nuair a thacaíonn an ríomhaire leis, ach fágann sé múchta é ar dhiosca criptithe a d'ullmhaigh tú féin.

Tugann casadh air eochair aisghabhála duit, mura bhfuil ceann ag an diosca cheana. Sábháil í i do bhainisteoir pasfhocal: osclaíonn sí an diosca má athshocraítear nó má athsholáthraítear an tslis riamh. Roghnaigh Disk Lock arís chun é a mhúchadh, rud ba cheart duit a dhéanamh sula mbogann tú an diosca go ríomhaire eile nó sula n-athsholáthraíonn tú an máthairchlár. I gcríochfort, déanann `omarchy security tpm` an rud céanna.

## Logáil isteach gan pasfhocal

Caithfidh roinnt meaisíní tosú gan aon duine ann chun an pasfhocal diosca a chlóscríobh: meaisín cianda, freastalaí baile, nó ceann a thug tú do ghníomhaí. Cuireann _Setup > Security > Passwordless Login_ eochair a dhíghlasálann an diosca isteach san íomhá tosaithe, mar sin tosálann an meaisín díreach go dtí do deasc. Scoirfidh dúiseacht ó chodladh de do phasfhocal a iarraidh freisin. Fanann sé ar siúl, le deilbhín rabhaidh dearg sa bharra uachtarach, go dtí go cliceálann tú an deilbhín sin nó go ritheann tú arís é chun é a mhúchadh, rud a bhainfidh an eochair ón diosca.

Fad atá sé ar siúl, ní chosnaíonn an criptiú an meaisín a thuilleadh i gcoinne duine a thógann é: taistealaíonn an eochair leis. Ná cas air ach fad a theastaíonn sé uait. (Le haghaidh suiteálacha gan duine i láthair ar mheaisíní den sórt sin, féach [suiteálacha gan duine i láthair](06-unattended-installs.md).)

## Eochracha SSH

Is féidir eochair SSH dá chuid féin a bheith ag gach ríomhaire le TPM, an tslis slándála atá ionsuite i bhformhór na ríomhairí glúine ó 2016, ceangailte leis an tslis sin. Ní chóipeáiltear aon rud rúnda riamh idir do ríomhairí, agus ciallaíonn ríomhaire glúine a chailleadh eochair amháin a bhaint. Rith `omarchy security ssh key` chun eochair phoiblí an ríomhaire seo a fheiceáil. An chéad uair, cruthaíonn sé ceann.

Oibríonn an eochair gan pasfhrása nó pras, agus tá a comhad gan úsáid ar aon mheaisín eile, mar sin ní féidir í a chóipeáil as agus a úsáid in áit eile. Is féidir le clár a ritheann mar tusa ar an ríomhaire seo í a úsáid fós fad a ritheann sé. Is ECDSA, ní Ed25519, iad eochracha TPM, a nglacann GitHub agus OpenSSH araon leo.

Ní fhaigheann ríomhaire gan TPM, mar Apple Silicon Mac, aon eochair ó Omarchy. Beir leat do cheann féin, le pasfhrása.

Chun an eochair a úsáid idir do ríomhairí, sínigh isteach le `gh auth login` chun Publish agus Revoke a thaispeáint sa roghchlár SSH.

1. Roghnaigh _Setup > Security > SSH > Publish Key to GitHub_ ar gach ríomhaire, nó rith `omarchy security ssh publish`. Cruthaíonn sé an eochair mura bhfuil ceann ann cheana, cóipeálann sé í, agus osclaíonn sé leathanach GitHub chun í a chur leis. Tabhair ainm an ríomhaire mar theideal uirthi, ionas gur féidir leat iad a aithint óna chéile. Sin a ligeann duit freisin `git push` a dhéanamh thar SSH.
2. Ar ríomhaire ar mian leat logáil isteach air, roghnaigh _Setup > Security > SSH > Allow Logins_ agus roghnaigh d'eochracha a fháil ó GitHub.
3. Nuair a chuireann tú ríomhaire leis nó nuair a scorann tú ceann, roghnaigh _Setup > Security > SSH > Sync Keys from GitHub_ (nó rith `omarchy security ssh sync`) ar na cinn a logálann tú isteach orthu. Cuireann sé na heochracha a foilsíodh ó shin leis agus baineann sé na cinn a scrios tú ó GitHub. Fágtar eochracha a chuir tú leis de láimh mar atá siad. Tá gach cuntas greamaithe dá ID cuntais GitHub, mar sin má ghlacann duine eile do ainm úsáideora ar láimh riamh, diúltaíonn sync seachas ligean dá n-eochracha isteach. Tar éis duit do chuntas féin a athainmniú, sioncrónaigh an t-ainm nua.

Chun ríomhaire a scor, nó ceann a chaill tú a ghearradh amach, roghnaigh _Setup > Security > SSH > Revoke Key on GitHub_ (nó rith `omarchy security ssh revoke`). Osclaíonn sé leathanach GitHub le d'eochracha agus taispeánann sé méarloirg an ríomhaire seo, ionas gur féidir leat an ceann ceart a scriosadh, ansin sioncrónaigh mar atá i gcéim 3. Má scriosann tú an eochair dheireanach ar do chuntas GitHub, diúltaíonn sync seachas tú a ghlasáil amach, mar sin bain a líne `github:` ó `~/.ssh/authorized_keys` de láimh.

Má tá srianta SSH áitiúla ag gach eochair ar chuntas sioncrónaithe cheana, taifeadann sync a ID cuntais GitHub i dtrácht `# omarchy-ssh-sync` i `~/.ssh/authorized_keys`. Bain an trácht sin chun stop a chur le sioncrónú agus do chuid eochracha srianta a choinneáil.

Baineann GitHub eochracha nár úsáideadh leis ar feadh bliana. Titfidh ríomhaire nach logálann isteach riamh ach ar do ríomhairí eile as ar an mbealach sin, agus bainfidh an chéad sync eile a rochtain.

## Gníomhaí SSH

Ar ríomhaire le TPM, ritheann Omarchy gníomhaí SSH díreach as an mbosca: gníomhaí TPM, a choinníonn eochair an ríomhaire seo. Téann eochracha eile a chuireann tú leis le `ssh-add` ar aghaidh go gníomhaí OpenSSH féin taobh thiar de, mar sin freastalaíonn gníomhaí amháin ar an dá cheann, agus clóscríobhann tú pasfhrása eochrach uair amháin in aghaidh na logála isteach.

Má shocraigh tú an gníomhaí gcr níos sine roimhe seo, d'fhág Omarchy mar atá é. Roghnaigh _Setup > Security > SSH > Switch to TPM_ chun bogadh anonn, ansin logáil amach agus ar ais isteach. Cruthaíonn sé eochair an ríomhaire seo, agus má sheolann `~/.ssh/config` ssh chuig gcr, pointeálann sé an líne sin chuig gníomhaí TPM agus coinníonn sé an seanchomhad mar `~/.ssh/config.bak`. Rith `ssh-add path/to/private-key` tar éis gach logála isteach chun eochair a dhíghlasáil a dhíghlasáil gcr ó do fháinne eochracha roimhe seo.

Má úsáideann tú 1Password le haghaidh SSH, seolann a líne `IdentityAgent` i `~/.ssh/config` ssh thar eochair an ríomhaire seo, agus deir `omarchy security ssh key` amhlaidh. Bain an líne sin chun eochair TPM a úsáid, nó coinnigh an dá cheann: taispeánann `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` conas ligean do ghníomhaí TPM eochracha 1Password a bhaint amach freisin.

## An balla dóiteáin

Tá an balla dóiteáin ar siúl de réir réamhshocraithe agus cuireann sé bac ar an trácht isteach go léir, le roinnt eisceachtaí:

| Ceadaithe isteach | Cén fáth |
| --- | --- |
| Port 53317 | Comhroinnt comhad [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Ligeann sé do phrintéirí agus do ghléasanna eile ar do líonra a chéile a aimsiú. Fógraíonn sé ainm do ríomhaire ann freisin. |
| Ping, DHCP, agus fionnachtain UPnP | Liúntais chaighdeánacha UFW, lena n-áirítear seoladh a fháil ó do ródaire |
| Ceisteanna DNS ó choimeádáin Docker | Glactar leo amháin ag seoladh droichid Docker (172.17.0.1), réiteoir an ríomhaire féin, ó na raonta seoltaí príobháideacha a thugann Docker dá choimeádáin |

Tá dhá rud eile faoi ghlas a shílfeá a bheadh oscailte:

- **Tá SSH múchta** go dtí go gcasann tú air é via _Setup > Security > SSH > Allow Logins_, a údarú do eochair SSH, a mhúchann logálacha isteach le pasfhocal, agus a osclaíonn port 22 ansin amháin (teorantach ó thaobh ráta i gcoinne brute force). Múchann _Stop Logins_ sa roghchlár céanna arís é.
- **Ní féidir le Docker poirt a oscailt don domhan trí thaisme.** Úsáideann Omarchy an socrú [ufw-docker](https://github.com/chaifeng/ufw-docker) chun do choimeádáin a choinneáil ó bheith nochta.

## Cá has a dtagann do bhogearraí

De réir réamhshocraithe, ní bhraitheann Omarchy ach ar phacáistí ó stórais core/extra/multilib Arch féin (Arch Linux ARM ar mheaisíní ARM) agus óna Omarchy Package Repository féin. Is féidir leat bogearraí a shuiteáil ón AUR, ach ní dhéanann an bhunsuiteáil amhlaidh. Ní tharraingíonn ach roinnt suiteálacha roghnacha, mar na brabhsálaithe tríú páirtí, ón AUR.

Tá bonneagar dáileacháin Omarchy (na ISOanna, pacáistí Omarchy, scáthán Arch) á óstáil ar CDN Cloudflare, taobh thiar dá chosaint DDoS, a choinníonn ar fáil é. Tá gach rud sínithe, féach [eochracha sínithe](#signing-keys).

## Meaisín a d'úsáid tú cheana a thabhairt ar aghaidh

Má tá tú ag tabhairt do mheaisín ar aghaidh do dhuine eile, ní gá duit é a athshuiteáil. Rith _Remove > Factory Reset_ sa roghchlár Omarchy, clóscríobh `reset` chun deimhniú, cuir isteach do phasfhocal criptithe tiomántáin má iarrtar ort, agus atosaigh.

Glanann sin gach cuntas úsáideora agus gach rud in `/home`, caitheann sé amach na pacáistí agus na hathruithe córais go léir a rinne tú ón tsuiteáil, agus glanann sé céannacht an mheaisín: naisc líonra, eochracha ósta, agus araile. Is é a thagann ar ais an treoraí socraithe ón gcéad tosú, réidh dá úinéir nua a n-ainm féin agus pasfhocal a chur isteach, a dhíghlasálann an tiomántán freisin má tá sé criptithe.

Trí rud ba cheart a bheith ar eolas agat ar dtús:

- Oibríonn sé tríd an [seat](48-system-snapshots.md) bonnlíne a thógann an suiteálaí a athchóiriú, mar sin níl sé ar fáil ach ar mheaisíní a suiteáladh ón ISO Omarchy.
- Ní scriosadh slán é athshocrú monarchan. Ar thiomántán neamhchriptithe scriosann sé do chomhaid, agus ar cheann criptithe athraíonn sé an pasfhocal gan athchriptiú a dhéanamh ar a raibh ann. Má bhí na sonraí íogair, bain úsáid as nós imeachta scriosta shláin mhonaróir an tiomántáin sula ndéanann tú athshuiteáil agus an meaisín a thabhairt ar aghaidh.
- Má chas tú Secure Boot air, [múch é](#turn-off-secure-boot) roimh an athshocrú. Téann meaisín a bogadh go systemd-boot le haghaidh Secure Boot ar ais go dtí a bhuntosaítheoir, mar sin socraíonn a chéad úinéir eile Secure Boot ón tús.

## Eochracha Sínithe

Tá gach ISO agus pacáiste Omarchy sínithe, ionas gur féidir leat a sheiceáil gurb é a d'íoslódáil tú a d'fhoilsigh Omarchy. Is í an eochair phoiblí le haghaidh síniuithe ISO go léir agus pacáistí stórais Omarchy ná `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([fíoraigh ag openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Tá sí sa phacáiste `omarchy/omarchy-keyring` freisin, agus is é sin an bealach a shroicheann aon athrú eochrach amach anseo do mheaisín.

Is féidir leat an síniú le haghaidh aon eisiúint ISO a aimsiú trí `.sig` a chur lena URL, mar `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, nó `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Tosaíonn ISOanna eagrán na Síne le `omarchy-cn` ina ionad, mar `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Cuireann Secure Boot ar do ríomhaire a sheiceáil go bhfuil an tosaitheoir (an clár beag a thosaíonn Omarchy) agus an eithne sínithe sula dtosaíonn sé iad, mar sin ní féidir le haon rud ar cuireadh isteach air lódáil ag an tosú. Ní gá duit é le haghaidh úsáid laethúil, ach tá sé ag teastáil ó roinnt cluichí, mar [Fortnite](23-gaming.md#fortnite).

Oibríonn sé ar fhormhór ríomhairí Intel agus AMD, agus ar mheaisíní UEFI ARM64 le TPM 2.0, ARM SMMU, agus an eithne ARM64 sínithe (`linux-omarchy-efi-signed`, mar ríomhairí glúine Snapdragon a dtacaítear leo). Níl sé ar fáil ar Macanna, ar an Raspberry Pi, ar an Steam Deck, ar an HP ZBook Ultra G3a 16, ná ar mheaisíní ARM gan TPM 2.0 nó gan bainistíocht eochracha UEFI Secure Boot. Tá réiteach sealadach codlata ag teastáil ón ZBook a thagann salach ar Secure Boot.

Is é an bealach is éasca é a shocrú ná _Setup > Security > Secure Boot_ sa roghchlár Omarchy (`Super + Space`), a threoraíonn tú tríd an socrú agus a athosclaíonn tar éis gach atosaigh. Mura bhfuil an mhír roghchláir sin ann, níl Secure Boot ar fáil ar an tsuiteáil seo. Is iad na céimeanna thíos an rud céanna déanta de láimh. Ar chláir MSI, seiceáil an réamhshocrú firmware freisin i gcéim 4 de [Cas Secure Boot air](#turn-on-secure-boot).

Tarlaíonn roinnt céimeanna i do shocruithe UEFI, scáileán socraithe an firmware ar a dtugtaí an BIOS roimhe seo. Atosaíonn `systemctl reboot --firmware-setup` díreach isteach ann.

### Sula dtosaíonn tú

Bíodh a fhios agat cad a thugann tú suas:

- Ní oibríonn geimhriú fad atá Secure Boot ar siúl.
- Ní féidir roinnt seatanna níos sine a athchóiriú.

Ansin seiceáil gach ceann díobh seo:

- **Windows le BitLocker?** [Cuir BitLocker ar fionraí](#windows-and-bitlocker) sula n-athraíonn tú aon rud i do shocruithe UEFI.
- **Suas chun dáta?** Rith `omarchy update` agus atosaigh má iarrann sé ort.
- **TPM 2.0 agus IOMMU ar siúl?** I do shocruithe UEFI, cas air **TPM 2.0**, an tslis slándála i do ríomhaire (ar a dtugtar Intel PTT nó AMD fTPM go minic), agus **IOMMU**, a chuireann fál timpeall ar a bhféadfaidh gléasanna a bhaint amach sa chuimhne (Intel VT-d nó AMD-Vi).
- **An féidir leat eochracha Secure Boot a ghlanadh?** Caithfidh do shocruithe UEFI ligean duit. Ní ligeann roinnt ríomhairí glúine, mar go leor Razer Blades, amhlaidh, agus ní féidir leo Secure Boot a úsáid go fóill.
- **Fós ar Limine le diosca MBR?** Sula bhféadfaidh Omarchy aistriú go systemd-boot le haghaidh Secure Boot, caithfidh an diosca a bhfuil do dheighilt córais EFI air GPT a úsáid. Stopann an t-aistriú sula ndéanann sé athruithe má aimsíonn sé MBR (`dos`).
- **Cén tosaitheoir?** Rith `omarchy boot backend`. Má deir sé `limine`, caithfidh tú an roghchlár a úsáid seachas na céimeanna thíos, mar bogann sé do ríomhaire go systemd-boot ar dtús, an tosaitheoir a theastaíonn ó Secure Boot. Tógann sé sin dhá atosú agus ní féidir é a chealú. Scriosann an bogadh do sheatanna níos sine, agus d'fhéadfadh Windows titim den roghchlár tosaithe, mar sin déan cinnte gur féidir le roghchlár tosaithe do ríomhaire féin Windows a thosú sula dtosaíonn tú.

### Cas Secure Boot air

1. Seiceáil an bhfuil do ríomhaire réidh.

   ```bash
   sudo omarchy boot secure --check
   ```

   Má phriontálann sé rud ar bith, tá tú réidh. Má thuairiscíonn sé fadhb, réitigh í (féach [Fabhtcheartú](#troubleshooting)) agus rith an seiceáil arís.

2. Má tá Secure Boot Omarchy socraithe agat cheana agus a eochracha coinnithe agat, nó má bhainistíonn tú d'eochracha le `sbctl`, scipeáil go céim 3. Má bhraitheann tú ar eochracha Secure Boot saincheaptha eile, stop anseo agus seiceáil leis an té a bhainistíonn na heochracha sin. Is féidir le hiad a ghlanadh córas oibriúcháin eile a stopadh ó thosú. Seachas sin, atosaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup`, glan gach eochair Secure Boot mar a thaispeántar sa tábla thíos, ansin sábháil agus scoir.

3. Ar ais in Omarchy, cláraigh eochracha Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Ar an Snapdragon X2 HP OmniBook Ultra 14, atosaigh díreach isteach i socruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Enabled** sula dtosálann tú Omarchy. Ar an gcéad tosú díreach tar éis **Clear All Secure Boot Keys**, is féidir le firmware HP eochracha nua-chláraithe a ghlanadh uair amháin (fiú nuair a théann tú isteach in UEFI go díreach); má thaispeánann UEFI **Platform Key: Not Enrolled** fós, scoir gan sábháil, cláraigh arís uair amháin eile, ansin cumasaigh **Secure Boot** in UEFI. Ar mhúnlaí eile, atosaigh de ghnáth.

4. Casann formhór na ríomhairí Secure Boot air iad féin tar éis seo. Mura ndéanann do cheannsa, cas air é i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin.

   Ar chláir MSI, má tá rogha **Secure Boot Preset** ag do shocruithe UEFI, déan cinnte go bhfuil sí socraithe go **Maximum Security**, fiú má chas Secure Boot air go huathoibríoch. Déan é seo sula n-atosóidh tú BitLocker má chuir tú ar fionraí é. Is féidir leis an réamhshocrú **Hardware/OS Compatibility** comhpháirteanna tosaithe a theipeann ar sheiceálacha síniúcháin a cheadú.

5. Seiceáil go bhfuil sé ag obair. Ba cheart do gach líne `PASS` a rá:

   ```bash
   sudo omarchy boot secure status
   ```

6. Má chuir tú BitLocker ar fionraí, tosaigh isteach in Windows agus [cas ar ais air é](#windows-and-bitlocker).

### Eochracha Secure Boot a ghlanadh

Roghnaigh an rogha a ghlanann **gach** eochair. Ná roghnaigh **Restore Factory Keys**, **Reset All Keys**, ná **Reset BIOS Defaults**. Athraíonn ainmneacha roghchláir idir mhúnlaí, mar sin seiceáil lámhleabhar do ríomhaire mura féidir leat é a aimsiú.

| Branda | Cá háit a bhfaighidh tú é |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: cumasaigh **Custom Mode**, ansin **Delete All Keys**. Fág Custom Mode ar siúl. Ar mhúnlaí le roghchlár _Security_ InsydeH2O (mar an XPS 13 DX13260), socraigh **Secure Boot** go **Enabled**, **Select Secure Mode** go **Audit Mode**, ansin faoi _Expert Key Management_ cumasaigh **Custom Mode** agus socraigh **Delete all Keys** go **YES**; glac le haon chód deimhnithe a thaispeántar ar an atosú. Féach [Fabhtcheartú](#troubleshooting). Má fhanann an scáileán dubh ag an am tosaithe ina dhiaidh sin ar dheasc le cárta grafaicí, plugáil an monatóir isteach sa mháthairchlár ina ionad. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ar roinnt múnlaí, ní ghlanann **Reset to Setup Mode** iad go léir. |
| **ASUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, múch **Provision Factory Default Keys**, ansin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Reset to Setup Mode_. Freagair ní hea má thairgeann sé **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nó _Boot Options_ ar OmniBook): **Clear All Secure Boot Keys**, ansin deimhnigh nuair a atosaíonn tú. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Fág **Enforce Secure Boot** ar siúl. |

### Windows agus BitLocker

Is é BitLocker criptiú diosca Windows, agus is féidir leis a eochair aisghabhála a éileamh nuair a athraíonn an socrú tosaithe. Mar sin má úsáideann tú Windows le BitLocker freisin, cuir ar fionraí é fad a shocraíonn tú Secure Boot. (Is leor fionraí anseo. Tá suiteáil Omarchy in aice le Windows difriúil: chuige sin, caithfear BitLocker a [mhúchadh go hiomlán](04-dual-boot-install.md#bitlocker).)

Ar dtús, sábháil d'eochair aisghabhála 48 ndigit in áit éigin seachas an ríomhaire seo. Ansin, sula n-athraíonn tú aon socruithe UEFI, oscail críochfort mar riarthóir in Windows agus rith:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Nuair atá tú réidh BitLocker a chasadh ar ais air, tosaigh Windows ó roghchlár tosaithe do ríomhaire féin agus rith é seo i gcríochfort riarthóra.

```powershell
manage-bde -protectors -enable C:
```

### Múch Secure Boot

1. Má úsáideann tú Windows le BitLocker, [cuir ar fionraí é](#windows-and-bitlocker) ar dtús.
2. Atosaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Disabled**.
3. Ar ais in Omarchy, rith:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Má chuir tú BitLocker ar fionraí, tosaigh isteach in Windows agus [cas ar ais air é](#windows-and-bitlocker).

### Fabhtcheartú

| Fadhb | Socrú |
|---|---|
| Luann an seiceáil modúil DKMS | Is tiománaithe iad modúil DKMS a thóg do ríomhaire féin, agus ní féidir le Secure Boot iad sin a lódáil. Bain an pacáiste `-dkms` a ainmníonn sé agus a fhillteán fágtha in `/var/lib/dkms`, nó cuir leagan sínithe Omarchy ina ionad, mar `linux-omarchy-nvidia-open` le haghaidh `nvidia-open-dkms`. Le haghaidh rialtóirí Xbox, rith `omarchy install gaming xbox-controllers`. Caithfidh `linux-omarchy` a bheith mar d'eithne amháin ag tiománaithe sínithe, agus gan é a choinneáil siar ó nuashonruithe. |
| Tá TPM 2.0 ar iarraidh | Cas air **TPM 2.0** (Intel PTT nó AMD fTPM) i do shocruithe UEFI. Má tá socrú bainc PCR ann, roghnaigh **SHA-256**. |
| Níl IOMMU ar fáil | Cas air **Intel VT-d** nó **AMD-Vi** i do shocruithe UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rith `sudo omarchy boot rebuild` agus atosaigh. |
| Earráid eochrach `immutable` le linn clárúcháin | D'fhéadfadh do firmware eochair amháin a bheith glanta aige. Má tá tú ag socrú le heochracha nua, bain úsáid as an rogha a ghlanann **gach** eochair Secure Boot. |
| Coinníonn an socrú ag iarraidh ort na heochracha a ghlanadh, nó ní thairgeann an UEFI ach **Audit Mode** | Ar firmware Dell a bhfuil tionchar air, glan gach eochair Secure Boot agus roghnaigh **Audit Mode** in UEFI. Ar firmware XPS 13 DX13260 InsydeH2O (táb _Security_), socraigh **Secure Boot** go **Enabled**, **Select Secure Mode** go **Audit Mode**, ansin faoi _Expert Key Management_ socraigh **Custom Mode** go **Enabled** agus **Delete all Keys** go **YES**, agus glac leis an gcód deimhnithe a thaispeántar ar an atosú. Fanann forfheidhmiú Secure Boot múchta fad atá an firmware in Audit Mode. Tosaigh Omarchy agus oscail _Setup > Security > Secure Boot_. Roghnaigh **Re-enroll Secure Boot keys** má thairgtear é, ansin deimhnigh **Enable Secure Boot now?** agus lean treoracha atosaigh an treoraí. |
| `SecureBoot=0` tar éis atosaithe | Cas air **Secure Boot** i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin. |
| Earráid `extra signature` | D'athsínigh uirlis eile, mar `sbctl sign`, comhaid tosaithe Omarchy. Rith `sudo omarchy boot secure status` agus bain úsáid as `sudo sbctl remove-file <path>` le haghaidh gach conair a liostaítear ar an líne `sbctl tracking`. Má ainmníonn an earráid an eithne, athshuiteáil í le `sudo pacman -S linux-omarchy`. Má ainmníonn sí an lódálaí, rith `sudo pacman -S systemd-boot-omarchy-signed`. Ansin rith `sudo omarchy boot rebuild`. Ná bain úsáid as `sbctl sign` ar chomhaid Omarchy. |
| Diúltaíonn athshocrú monarchan nó athchóiriú seata rith | [Múch Secure Boot](#turn-off-secure-boot) ar dtús. |
