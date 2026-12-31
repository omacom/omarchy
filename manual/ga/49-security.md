# Slándáil

Glacann Omarchy slándáil go han-dáiríre. Tá sé i gceist gur córas oibriúcháin é seo ar féidir leat a úsáid chun _Obair Fhíor_ a dhéanamh sa _Domhan Fíor_, áit nach féidir le ríomhaire glúine caillte éigeandáil slándála a chruthú. Díreach as an mbosca, gan aon rud le socrú agat:

- **Criptíonn ISO reatha Omarchy do chóras agus do chomhaid.** Úsáideann sé LUKS, an criptiú diosca caighdeánach Linux. Cosnaíonn do phasfhocal diosca do chomhaid má chailltear nó má ghoidtear do ríomhaire. D'fhéadfadh suiteálacha níos sine a bheith socraithe gan criptiú.
- **Tá an balla dóiteáin ar siúl.** Cuirtear bac ar an trácht isteach go léir seachas an beagán a theastaíonn ó líonra baile. Féach [an balla dóiteáin](#the-firewall).
- **Tagann deisiúcháin slándála go tapa.** Is dáileadh rollach é Arch, an dáileadh ar a bhfuil Omarchy bunaithe, mar sin tá deisiú ar aon leochaileacht ar fáil a luaithe a dhéantar pacáiste de. Rith `omarchy update` agus beidh sé agat.
- **Tagann do bhogearraí ó liosta gearr foinsí.** Féach [cá as a dtagann do bhogearraí](#where-your-software-comes-from).

Is é atá sa chuid eile den chaibidil seo na rudaí is féidir leat a athrú: do phasfhocail, cathain a iarrann an meaisín iad, conas meaisín a thabhairt ar aghaidh, agus Secure Boot. Le haghaidh logáil isteach le méarloirg agus FIDO2, féach [fíordheimhniú crua-earraí](38-hardware-authentication.md).

## Ag athrú do phasfhocal

Tá dhá phasfhocal ag suiteáil chriptithe: díghlasálann ceann an tiomántán ag am tosaithe, agus tá an ceann eile le haghaidh logáil isteach agus `sudo`. Déanann an socrú mar an gcéanna iad, agus athraíonn _Nuashonraigh > Pasfhocal_ sa roghchlár Omarchy (`Super + Space`) an dá cheann le chéile, mar sin fanann siad mar an gcéanna. Iarrann sé pasfhocal reatha an tiomántáin, ansin an ceann nua, athraíonn sé ceann an tiomántáin, agus ansin socraíonn sé do phasfhocal logáil isteach chun teacht leis.

- Ar mheaisín gan criptiú tiomántáin, athraíonn sé do phasfhocal logáil isteach amháin.
- Má chuirtear isteach ar athrú, rith _Nuashonraigh > Pasfhocal_ arís. Iarrann sé an pasfhocal a dhíghlasálann an tiomántán anois, críochnaíonn sé an t-athrú, agus socraíonn sé do phasfhocal logáil isteach leis.
- Chun pasfhocal tiomántáin chriptithe eile a athrú, rith `omarchy drive password` i gcríochfort.

## sudo gan pasfhocal

Uaireanta ba mhaith leat go stopfadh `sudo` ag iarraidh, go minic nuair a bhíonn gníomhaire AI ag déanamh tréimhse fada oibre córais duit. Cuireann _Socraigh > Slándáil > Sudo Gan Pasfhocal_ é sin ar siúl, agus fanann sé ar siúl, trasna atosuithe freisin, go dtí go múchann tú é. Suíonn deilbhín rabhaidh, dearg i bhformhór na dtéamaí, in aice leis na táscairí eile sa bharra barr an t-am ar fad. Cliceáil é, nó rith an t-ordú arís, chun sudo gan pasfhocal a mhúchadh. Ó chríochfort, is é `omarchy security passwordless sudo` é.

Má thuairiscíonn an t-ordú earráid údaraithe nó glantacháin, réitigh í sula ndéanann tú iarracht arís: ní chiallaíonn earráid go bhfuil sudo gan pasfhocal múchta.

Bí soiléir faoi seo: fad atá sé ar siúl, is féidir le haon rud a ritheann mar d'úsáideoir aon rud a dhéanamh mar root gan a bheith fiafraí de. Sin é an pointe ar fad, agus sin é an riosca ar fad freisin.

## Glas diosca

Ar ríomhaire le slis slándála TPM 2.0, ceanglaíonn _Socraigh > Slándáil > Glas Diosca_ do dhiosca criptithe leis an ríomhaire seo. Clóscríobhann tú an pasfhocal diosca céanna fós ag am tosaithe, ach ní oibríonn sé ach in éineacht leis an slis, mar sin ní féidir le duine a bhaineann an diosca amach, nó a chóipeálann é, é a oscailt leis an bpasfhocal amháin. Casann suiteáil nua é seo ar siúl de ghnáth uaithi féin nuair a thacaíonn an ríomhaire leis, ach fágann sí múchta é ar dhiosca criptithe a d'ullmhaigh tú féin.

Nuair a chasann tú ar siúl é tugtar eochair athshlánaithe duit, mura bhfuil ceann ag an diosca cheana. Sábháil i do bhainisteoir pasfhocal í: osclaíonn sí an diosca má athshocraítear nó má athsholáthraítear an slis riamh. Roghnaigh Glas Diosca arís chun é a mhúchadh, rud ba chóir duit a dhéanamh sula mbogann tú an diosca chuig ríomhaire eile nó sula n-athsholáthraíonn tú an máthairchlár. I gcríochfort, déanann `omarchy security tpm` an rud céanna.

## Logáil isteach gan pasfhocal

Caithfidh roinnt meaisíní tosú gan aon duine ann chun an pasfhocal diosca a chlóscríobh: meaisín cianda, freastalaí baile, nó ceann a thug tú do ghníomhaire. Cuireann _Socraigh > Slándáil > Logáil Isteach Gan Pasfhocal_ eochair a dhíghlasálann an diosca isteach san íomhá tosaithe, mar sin tosaíonn an meaisín díreach chuig do dheasc. Stopann múscailt ó chodladh nó ó scáileán díomhaoin ag iarraidh do phasfhocal freisin, mar sin ní iarrtar ort ach nuair a ghlasáil tú an scáileán tú féin. Fanann sé ar siúl, le deilbhín rabhaidh sa bharra barr, go dtí go gclíceálann tú an deilbhín sin nó go ritheann tú arís é chun é a mhúchadh, rud a bhaineann an eochair den diosca.

Fad atá sé ar siúl, ní chosnaíonn an criptiú an meaisín a thuilleadh i gcoinne duine a thógann é: taistealaíonn an eochair leis. Ná cas ar siúl é ach ar feadh an ama a theastaíonn uait é. (Le haghaidh suiteálacha gan lámh ar mheaisíní den sórt sin, féach [suiteálacha gan freastal](06-unattended-installs.md).)

## Eochracha SSH

Is féidir le gach ríomhaire le TPM, an slis slándála atá ionsuite i bhformhór na ríomhairí glúine ó 2016, a eochair SSH féin a bheith aige, ceangailte leis an slis sin. Ní chóipeáiltear aon rud rúnda riamh idir do ríomhairí, agus ciallaíonn ríomhaire glúine a chailleadh eochair amháin a bhaint. Rith `omarchy security ssh key` chun eochair phoiblí an ríomhaire seo a fheiceáil. An chéad uair, cruthaíonn sé ceann.

Oibríonn an eochair gan frása pas ná leid, agus tá a comhad gan úsáid ar aon mheaisín eile, mar sin ní féidir í a chóipeáil de agus a úsáid in áit eile. Is féidir le clár a ritheann mar tusa ar an ríomhaire seo í a úsáid fós fad a ritheann sé. Is ECDSA iad eochracha TPM, ní Ed25519, a nglacann GitHub agus OpenSSH araon leo.

Ní fhaigheann ríomhaire gan TPM, ar nós Mac Apple Silicon, aon eochair ó Omarchy. Tabhair do cheann féin leat, le frása pas.

Chun an eochair a úsáid idir do ríomhairí, sínigh isteach le `gh auth login` chun Foilsigh agus Cúlghair a thaispeáint sa roghchlár SSH.

1. Roghnaigh _Socraigh > Slándáil > SSH > Foilsigh Eochair chuig GitHub_ ar gach ríomhaire, nó rith `omarchy security ssh publish`. Cruthaíonn sé an eochair mura bhfuil ceann ann fós, cóipeálann sé í, agus osclaíonn sé leathanach GitHub chun í a chur leis. Tabhair ainm an ríomhaire mar theideal uirthi, ionas gur féidir leat iad a aithint óna chéile. Sin é a ligeann duit `git push` a dhéanamh thar SSH freisin.
2. Ar ríomhaire ar mian leat logáil isteach ann, roghnaigh _Socraigh > Slándáil > SSH > Ceadaigh Logálacha Isteach_ agus roghnaigh d'eochracha a fháil ó GitHub.
3. Nuair a chuireann tú ríomhaire leis nó a chuireann tú ríomhaire ar scor, roghnaigh _Socraigh > Slándáil > SSH > Sioncrónaigh Eochracha ó GitHub_ (nó rith `omarchy security ssh sync`) ar na cinn a logálann tú isteach iontu. Cuireann sé na heochracha a foilsíodh ó shin leis agus baineann sé na cinn a scrios tú ó GitHub. Fágtar eochracha a chuir tú leis de láimh leo féin. Tá gach cuntas greamaithe dá ID cuntais GitHub, mar sin má ghabhann duine eile d'ainm úsáideora riamh, diúltaíonn an sioncrónú seachas a n-eochracha a ligean isteach. Tar éis duit do chuntas féin a athainmniú, sioncrónaigh an t-ainm nua.

Chun ríomhaire a chur ar scor, nó ceann a chaill tú a ghearradh amach, roghnaigh _Socraigh > Slándáil > SSH > Cúlghair Eochair ar GitHub_ (nó rith `omarchy security ssh revoke`). Osclaíonn sé leathanach GitHub de d'eochracha agus taispeánann sé méarloirg an ríomhaire seo, ionas gur féidir leat an ceann ceart a scriosadh, ansin sioncrónaigh mar atá i gcéim 3. Má scriosann tú an eochair dheireanach ar do chuntas GitHub, diúltaíonn an sioncrónú seachas tú a ghlasáil amach, mar sin bain a líne `github:` as `~/.ssh/authorized_keys` de láimh.

Má tá srianta SSH áitiúla ag gach eochair ar chuntas sioncrónaithe cheana, taifeadann an sioncrónú a ID cuntais GitHub i dtrácht `# omarchy-ssh-sync` in `~/.ssh/authorized_keys`. Bain an trácht sin chun stop a chur leis an sioncrónú fad a choinníonn tú d'eochracha srianta.

Baineann GitHub eochracha nach bhfuil úsáidte leis ar feadh bliana. Titfidh ríomhaire nach logálann isteach ach i do ríomhairí eile amháin amach ar an mbealach sin, agus bainfidh an chéad sioncrónú eile a rochtain.

## Gníomhaire SSH

Ar ríomhaire le TPM, ritheann Omarchy gníomhaire SSH díreach as an mbosca: an gníomhaire TPM, a choinníonn eochair an ríomhaire seo. Téann eochracha eile a chuireann tú leis le `ssh-add` ar aghaidh chuig gníomhaire OpenSSH féin taobh thiar de, mar sin freastalaíonn gníomhaire amháin ar an dá cheann, agus clóscríobhann tú frása pas eochrach uair amháin in aghaidh an logála isteach.

Má shocraigh tú an gníomhaire gcr níos sine roimhe seo, d'fhág Omarchy leis féin é. Roghnaigh _Socraigh > Slándáil > SSH > Athraigh chuig TPM_ chun bogadh anonn, ansin logáil amach agus ar ais isteach. Cruthaíonn sé eochair an ríomhaire seo, agus má sheolann `~/.ssh/config` ssh chuig gcr, díríonn sé an líne sin ar an ngníomhaire TPM agus coinníonn sé an sean-chomhad mar `~/.ssh/config.bak`. Rith `ssh-add path/to/private-key` tar éis gach logála isteach chun eochair a dhíghlasáil a dhíghlasáil gcr ó d'fháinne eochracha roimhe seo.

Má úsáideann tú 1Password le haghaidh SSH, seolann a líne `IdentityAgent` in `~/.ssh/config` ssh thar eochair an ríomhaire seo, agus deir `omarchy security ssh key` amhlaidh. Bain an líne sin chun an eochair TPM a úsáid, nó coinnigh an dá cheann: taispeánann `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` conas ligean don ghníomhaire TPM eochracha 1Password a bhaint amach freisin.

## An balla dóiteáin

Tá an balla dóiteáin ar siúl de réir réamhshocraithe agus cuireann sé bac ar an trácht isteach go léir, le roinnt eisceachtaí:

| Ceadaithe isteach | Cúis |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) comhroinnt comhad |
| Multicast DNS (port 5353) | Ligeann sé do phrintéirí agus do ghléasanna eile ar do líonra a chéile a aimsiú. Fógraíonn sé ainm do ríomhaire ann freisin. |
| Ping, DHCP, agus UPnP discovery | Ceadanna caighdeánacha UFW, lena n-áirítear seoladh a fháil ó do ródaire |
| DNS queries from Docker containers | Glactar leo ach ag seoladh droichid Docker (172.17.0.1) amháin, réiteoir an ríomhaire féin, ó na raonta seoltaí príobháideacha a thugann Docker dá choimeádáin |

Tá dhá rud eile glasáilte a mbeifeá ag súil go mbeidís oscailte:

- **Tá SSH múchta** go dtí go gcasann tú ar siúl é trí _Socraigh > Slándáil > SSH > Ceadaigh Logálacha Isteach_, a údaraíonn d'eochair SSH, a mhúchann logálacha isteach le pasfhocal, agus nach osclaíonn port 22 ach ansin (teoranta ó thaobh ráta i gcoinne brute force). Casann _Stop Logálacha Isteach_ sa roghchlár céanna as arís é.
- **Ní féidir le Docker calafoirt a oscailt don domhan de thaisme.** Úsáideann Omarchy an socrú [ufw-docker](https://github.com/chaifeng/ufw-docker) chun do choimeádáin a choinneáil ó bheith nochta.

## Cá as a dtagann do bhogearraí

De réir réamhshocraithe, ní bhraitheann Omarchy ach ar phacáistí ó stórtha core/extra/multilib Arch féin (cinn Arch Linux ARM ar mheaisíní ARM) agus óna Stór Pacáistí Omarchy féin. Úsáideann suiteálaithe ionsuite an bhrabhsálaí agus an eagarthóra na stórtha seo freisin. Is féidir leat bogearraí ón AUR a shuiteáil fós trí _Suiteáil > AUR_ a úsáid.

Tá bonneagar dáileacháin Omarchy (na ISO-anna, na pacáistí Omarchy, scáthán Arch) á óstáil ar CDN Cloudflare, taobh thiar dá chosaint DDoS, a choinníonn ar fáil é. Tá gach rud sínithe, féach [eochracha sínithe](#signing-keys).

## Meaisín a d'úsáid tú cheana a thabhairt ar aghaidh

Má tá tú ag tabhairt do mheaisín do dhuine eile, ní gá duit é a athshuiteáil. Rith _Bain > Athshocrú Monarcha_ sa roghchlár Omarchy, clóscríobh `reset` chun deimhniú, cuir isteach pasfhocal criptithe do thiomántáin má iarrtar ort, agus atosnaigh.

Scriosann sé sin gach cuntas úsáideora agus gach rud in `/home`, caitheann sé amach na pacáistí agus na hathruithe córais go léir a rinne tú ón tsuiteáil, agus glanann sé céannacht an mheaisín: naisc líonra, eochracha óstaigh, agus gach rud. Is é a thagann ar ais aníos an draoi socraithe ón gcéad tosú, réidh dá úinéir nua a n-ainm féin agus pasfhocal a chur isteach, a dhíghlasálann an tiomántán freisin má tá sé criptithe.

Trí rud le fios ar dtús:

- Oibríonn sé trí [ghreimchóip](48-system-snapshots.md) bhonnlíne a ghlacann an suiteálaí a athchóiriú, mar sin níl sé ar fáil ach ar mheaisíní a suiteáladh ón ISO Omarchy.
- Ní scriosadh slán é athshocrú monarchan. Ar thiomántán neamhchriptithe scriosann sé do chomhaid, agus ar cheann criptithe athraíonn sé an pasfhocal gan an méid a bhí ann a athchriptiú. Má bhí na sonraí íogair, úsáid nós imeachta scriosta shláin mhonaróir an tiomántáin sula n-athshuiteálann tú agus sula dtugann tú an meaisín ar aghaidh.
- Má chas tú Secure Boot ar siúl, [múch é](#turn-off-secure-boot) roimh an athshocrú. Téann meaisín a bogadh chuig systemd-boot le haghaidh Secure Boot ar ais chuig a bhun-lódálaí tosaithe, mar sin socraíonn a chéad úinéir eile Secure Boot ón tús.

## Eochracha Sínithe

Tá gach ISO agus pacáiste Omarchy sínithe, mar sin is féidir leat a sheiceáil gurb é an méid a d'íoslódáil tú an méid a d'fhoilsigh Omarchy. Is í an eochair phoiblí do shínithe ISO go léir agus do phacáistí stóir Omarchy ná `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([fíoraigh ag openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Tá sí sa phacáiste `omarchy/omarchy-keyring` freisin, agus sin é an chaoi a sroicheann aon athrú eochrach amach anseo do mheaisín.

Is féidir leat an síniú d'aon eisiúint ISO a aimsiú trí `.sig` a chur lena URL, ar nós `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, nó `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Tosaíonn ISO-anna eagrán na Síne le `omarchy-cn` ina ionad sin, ar nós `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Cuireann Secure Boot ar do ríomhaire seiceáil go bhfuil an lódálaí tosaithe (an clár beag a thosaíonn Omarchy) agus an eithne sínithe sula dtosaíonn sé iad, mar sin ní féidir le haon rud ar cuireadh méara ann é a luchtú ag am tosaithe. Ní theastaíonn sé uait le haghaidh úsáid laethúil, ach teastaíonn ó roinnt cluichí é, ar nós [Fortnite](23-gaming.md#fortnite).

Oibríonn sé ar fhormhór na ríomhairí pearsanta Intel agus AMD, agus ar mheaisíní UEFI ARM64 le TPM 2.0, ARM SMMU, agus an eithne ARM64 sínithe (`linux-omarchy-efi-signed`, ar nós ríomhairí glúine Snapdragon a dtacaítear leo). Níl sé ar fáil ar Mac-anna, an Raspberry Pi, an Steam Deck, nó meaisíní ARM gan TPM 2.0 nó gan bainistíocht eochracha UEFI Secure Boot.

Is é an bealach is éasca é a shocrú ná _Socraigh > Slándáil > Secure Boot_ sa roghchlár Omarchy (`Super + Space`), a threoraíonn tú tríd an socrú agus a athosclaíonn tar éis gach atosaithe. Mura bhfuil an mhír roghchláir sin ann, níl Secure Boot ar fáil ar an tsuiteáil seo. Is iad na céimeanna thíos an rud céanna déanta de láimh. Ar chláir MSI, seiceáil an réamhshocrú firmware i gcéim 4 de [Cas Secure Boot ar siúl](#turn-on-secure-boot) freisin.

Tarlaíonn roinnt céimeanna i do shocruithe UEFI, an scáileán socraithe firmware ar a dtugtaí an BIOS roimhe seo. Atosaíonn `systemctl reboot --firmware-setup` díreach isteach ann.

### Sula dtosaíonn tú

Bíodh a fhios agat cad a thugann tú suas:

- Ní oibríonn an geimhriú fad atá Secure Boot ar siúl.
- Ní féidir roinnt greimchóipeanna níos sine a athchóiriú.

Ansín seiceáil gach ceann díobh seo:

- **Windows le BitLocker?** [Cuir BitLocker ar fionraí](#windows-and-bitlocker) sula n-athraíonn tú aon rud i do shocruithe UEFI.
- **Suas chun dáta?** Rith `omarchy update` agus atosnaigh má iarrann sé ort.
- **TPM 2.0 agus IOMMU ar siúl?** I do shocruithe UEFI, cas ar siúl **TPM 2.0**, an slis slándála i do ríomhaire (ar a dtugtar Intel PTT nó AMD fTPM go minic), agus **IOMMU**, a chuireann fál timpeall ar an méid is féidir le gléasanna a bhaint amach sa chuimhne (Intel VT-d nó AMD-Vi).
- **An féidir leat na heochracha Secure Boot a ghlanadh?** Caithfidh do shocruithe UEFI ligean duit. Ní ligeann roinnt ríomhairí glúine, ar nós go leor Razer Blades, agus ní féidir leo Secure Boot a úsáid fós.
- **Fós ar Limine le diosca MBR?** Sular féidir le Omarchy athrú chuig systemd-boot le haghaidh Secure Boot, caithfidh an diosca a choinníonn deighilt córais EFI GPT a úsáid. Stopann an t-athrú sula ndéanann sé athruithe má aimsíonn sé MBR (`dos`).
- **Cén lódálaí tosaithe?** Rith `omarchy boot backend`. Má deir sé `limine`, caithfidh tú an roghchlár a úsáid seachas na céimeanna thíos, mar bogann sé do ríomhaire chuig systemd-boot ar dtús, an lódálaí tosaithe a theastaíonn ó Secure Boot. Tógann sé sin dhá atosú agus ní féidir é a chealú. Scriosann an bogadh do ghreimchóipeanna níos sine, agus d'fhéadfadh Windows titim den roghchlár tosaithe, mar sin déan cinnte gur féidir le roghchlár tosaithe do ríomhaire féin Windows a thosú sula dtosaíonn tú.

### Cas Secure Boot ar siúl

1. Seiceáil an bhfuil do ríomhaire réidh.

   ```bash
   sudo omarchy boot secure --check
   ```

   Mura gclóbhuailann sé aon rud, tá tú réidh. Má thuairiscíonn sé fadhb, deisigh í (féach [Fabhtcheartú](#troubleshooting)) agus rith an tseiceáil arís.

2. Má tá Omarchy Secure Boot socraithe agat cheana agus a eochracha coinnithe agat, nó má bhainistíonn tú d'eochracha le `sbctl`, scipeáil chuig céim 3. Má bhraitheann tú ar eochracha Secure Boot saincheaptha eile, stop anseo agus seiceáil leis an té a bhainistíonn na heochracha sin. Is féidir le hathrú iad córas oibriúcháin eile a stopadh ó thosú. Seachas sin, atosnaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup` agus lean na céimeanna do do firmware thíos chun dul isteach i Mód Socraithe. Sábháil do athruithe deiridh agus tosaigh Omarchy.

3. Ar ais in Omarchy, cláraigh na heochracha Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Ar an Snapdragon X2 HP OmniBook Ultra 14, atosnaigh díreach isteach i socruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Enabled** sula dtosaíonn tú Omarchy. Ar an gcéad tosú díreach tar éis **Clear All Secure Boot Keys**, is féidir le firmware HP eochracha nua-chláraithe a scriosadh uair amháin (fiú nuair a théann tú isteach in UEFI go díreach); má thaispeánann UEFI **Platform Key: Not Enrolled** fós, fág gan sábháil, cláraigh arís uair amháin eile, ansin cumasaigh **Secure Boot** in UEFI. Ar mhúnlaí eile, atosnaigh mar is gnách.

4. Casann formhór na ríomhairí Secure Boot ar siúl leo féin ina dhiaidh seo. Mura ndéanann do cheannsa, cas ar siúl i do shocruithe UEFI é. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin.

   Ar chláir MSI, má tá rogha **Secure Boot Preset** ag do shocruithe UEFI, déan cinnte go bhfuil sí socraithe go **Maximum Security**, fiú má chas Secure Boot ar siúl go huathoibríoch. Déan é seo sula n-atosnaíonn tú BitLocker má chuir tú ar fionraí é. Is féidir leis an réamhshocrú **Hardware/OS Compatibility** comhpháirteanna tosaithe a theipeann ar sheiceálacha sínithe a cheadú.

5. Seiceáil go bhfuil sé ag obair. Ba chóir do gach líne `PASS` a rá:

   ```bash
   sudo omarchy boot secure status
   ```

6. Má chuir tú BitLocker ar fionraí, tosaigh isteach in Windows agus [cas ar siúl arís é](#windows-and-bitlocker).

### Na heochracha Secure Boot a ghlanadh

Úsáid na céimeanna do do firmware chun dul isteach i Mód Socraithe. Ar bhrandaí eile, roghnaigh an rogha a ghlanann **gach** eochair Secure Boot. Ná roghnaigh **Restore Factory Keys** ach nuair a éilíonn na céimeanna sin é. Seachain **Reset All Keys** agus **Reset BIOS Defaults**. Athraíonn ainmneacha roghchlár idir mhúnlaí, mar sin seiceáil lámhleabhar do ríomhaire mura féidir leat an rogha a aimsiú.

| Branda | Cá bhfaighidh tú é |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: cumasaigh **Custom Mode**, ansin **Delete All Keys**. Fág Custom Mode ar siúl. Ar mhúnlaí le roghchlár _Security_ InsydeH2O (ar nós an XPS 13 DX13260), socraigh **Secure Boot** go **Enabled**, **Select Secure Mode** go **Audit Mode**, ansin faoi _Expert Key Management_ cumasaigh **Custom Mode** agus socraigh **Delete all Keys** go **YES**; glac le haon chód deimhnithe a thaispeántar ar atosú. Féach [Fabhtcheartú](#troubleshooting). Má fhanann an scáileán dubh ag am tosaithe ina dhiaidh sin ar dheasc le cárta grafaicí, plugáil an monatóir isteach sa mháthairchlár ina ionad sin. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ar roinnt múnlaí, ní ghlanann **Reset to Setup Mode** iad go léir. |
| **ASUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, múch **Provision Factory Default Keys**, ansin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Reset to Setup Mode_. Freagair ní hea má thairgeann sé **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nó _Boot Options_ ar OmniBook): **Clear All Secure Boot Keys**, ansin deimhnigh nuair a atosnaíonn tú. |
| **Framework** | _Security > Secure Boot > PK Options_: scrios an **Platform Key (PK)** amháin. Fág **Enforce Secure Boot** mar atá sé fad a scriosann tú an PK. Seachain **Erase all Secure Boot Settings**, ar féidir leis staid Secure Boot a cheilt ó Linux ar firmware atá thíos leis. Má scrios tú na heochracha cheana, múch **Enforce Secure Boot**, roghnaigh **Restore Secure Boot to Factory Settings**, ansin sábháil agus tosaigh Omarchy uair amháin. Fill ar an firmware chun an PK a scriosadh agus fág **Enforce Secure Boot** múchta go dtí go gcláraíonn Omarchy a eochracha. Tar éis cláraithe agus atosaithe, cas **Enforce Secure Boot** ar siúl arís in UEFI má fhanann Secure Boot múchta. |

### Windows agus BitLocker

Is é BitLocker criptiú diosca Windows, agus is féidir leis a eochair athshlánaithe a éileamh nuair a athraíonn an socrú tosaithe. Mar sin má úsáideann tú Windows le BitLocker freisin, cuir ar fionraí é fad a shocraíonn tú Secure Boot. (Is leor é a chur ar fionraí anseo. Tá suiteáil Omarchy in aice le Windows difriúil: chuige sin, caithfidh BitLocker a bheith [múchta go hiomlán](04-dual-boot-install.md#bitlocker).)

Ar dtús, sábháil d'eochair athshlánaithe 48 ndigit áit éigin seachas an ríomhaire seo. Ansín, sula n-athraíonn tú aon socruithe UEFI, oscail críochfort mar riarthóir in Windows agus rith:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Nuair a bhíonn tú réidh BitLocker a chasadh ar siúl arís, tosaigh Windows ó roghchlár tosaithe do ríomhaire féin agus rith é seo i gcríochfort riarthóra.

```powershell
manage-bde -protectors -enable C:
```

### Múch Secure Boot

1. Má úsáideann tú Windows le BitLocker, [cuir ar fionraí é](#windows-and-bitlocker) ar dtús.
2. Atosnaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Disabled**.
3. Ar ais in Omarchy, rith:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Má chuir tú BitLocker ar fionraí, tosaigh isteach in Windows agus [cas ar siúl arís é](#windows-and-bitlocker).

### Fabhtcheartú

| Fadhb | Deisiú |
|---|---|
| Luann an tseiceáil modúil DKMS | Is tiománaithe iad modúil DKMS a thóg do ríomhaire féin, agus ní féidir le Secure Boot iad sin a luchtú. Bain an pacáiste `-dkms` a ainmníonn sé agus a fhillteán fágtha in `/var/lib/dkms`, nó cuir leagan sínithe Omarchy ina ionad, ar nós `linux-omarchy-nvidia-open` in ionad `nvidia-open-dkms`. Le haghaidh rialtáin Xbox, rith `omarchy install gaming xbox-controllers`. Teastaíonn ó thiománaithe sínithe go mbeidh `linux-omarchy` mar an t-aon eithne amháin agat, agus nach gcoinnítear siar ó nuashonruithe é. |
| Tá TPM 2.0 ar iarraidh | Cas ar siúl **TPM 2.0** (Intel PTT nó AMD fTPM) i do shocruithe UEFI. Má tá socrú bainc PCR ann, roghnaigh **SHA-256**. |
| Níl IOMMU ar fáil | Cas ar siúl **Intel VT-d** nó **AMD-Vi** i do shocruithe UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rith `sudo omarchy boot rebuild` agus atosnaigh. |
| Earráid eochrach `immutable` le linn cláraithe | D'fhéadfadh eochair firmware atá ann cheana a bheith ag cur bac ar an gclárú. Má tá tú ag socrú le heochracha nua, lean [na treoracha do do firmware](#clearing-secure-boot-keys) chun dul isteach i Mód Socraithe. |
| Leanann an socrú ag iarraidh ort na heochracha a ghlanadh, nó ní thairgeann an UEFI ach **Audit Mode** | Ar firmware Dell atá thíos leis, glan gach eochair Secure Boot agus roghnaigh **Audit Mode** in UEFI. Ar firmware InsydeH2O an XPS 13 DX13260 (an táb _Security_), socraigh **Secure Boot** go **Enabled**, **Select Secure Mode** go **Audit Mode**, ansin faoi _Expert Key Management_ socraigh **Custom Mode** go **Enabled** agus **Delete all Keys** go **YES**, agus glac leis an gcód deimhnithe a thaispeántar ar atosú. Fanann forfheidhmiú Secure Boot múchta fad atá an firmware in Audit Mode. Tosaigh Omarchy agus oscail _Socraigh > Slándáil > Secure Boot_. Roghnaigh **Re-enroll Secure Boot keys** má thairgtear é, ansin deimhnigh **Enable Secure Boot now?** agus lean treoracha atosaithe an draoi. |
| `SecureBoot=0` tar éis atosaithe | Cas ar siúl **Secure Boot** i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin. |
| Earráid `extra signature` | D'athshínigh uirlis eile, ar nós `sbctl sign`, comhaid tosaithe Omarchy. Rith `sudo omarchy boot secure status` agus úsáid `sudo sbctl remove-file <path>` do gach cosán a liostaítear ar an líne `sbctl tracking`. Má ainmníonn an earráid an eithne, athshuiteáil í le `sudo pacman -S linux-omarchy`. Má ainmníonn sí an lódálaí, rith `sudo pacman -S systemd-boot-omarchy-signed`. Ansín rith `sudo omarchy boot rebuild`. Ná húsáid `sbctl sign` ar chomhaid Omarchy. |
| Diúltaíonn athshocrú monarchan nó athchóiriú greimchóipe rith | [Múch Secure Boot](#turn-off-secure-boot) ar dtús. |
