# Slándáil

Tógann Omarchy slándáil go fíorthromchúiseach. Tá sé seo ceaptha a bheith ina chóras oibriúcháin ar féidir leat a úsáid chun _Obair Fhíor_ a dhéanamh sa _Domhan Fíor_, áit nach féidir le cailliúint ríomhaire glúine éigeandáil slándála a chruthú. Díreach as an mbosca, gan aon rud le socrú agat:

- **Criptíonn an ISO reatha de chuid Omarchy do chóras agus do chomhaid.** Úsáideann sé LUKS, an criptiú diosca caighdeánach ar Linux. Cosnaíonn do phasfhocal diosca do chomhaid má chailltear nó má ghoidtear do ríomhaire. D’fhéadfadh suiteálacha níos sine a bheith socraithe gan criptiú.
- **Tá an balla dóiteáin ar siúl.** Cuirtear bac ar gach trácht isteach seachas an beagán a theastaíonn ó líonra baile. Féach [an balla dóiteáin](#the-firewall).
- **Tagann deisiúcháin slándála go tapa.** Is dáileadh rollach é Arch, an dáileadh ar a bhfuil Omarchy bunaithe, mar sin bíonn deisiú ar aon leochaileacht ar fáil chomh luath is a phacáistítear é. Rith `omarchy update` agus tá sé agat.
- **Tagann do bhogearraí ó liosta gearr foinsí.** Féach [an áit as a dtagann do bhogearraí](#where-your-software-comes-from).

An chuid eile den chaibidil seo is ea an méid is féidir leat a athrú: do phasfhocail, cathain a iarrann an meaisín iad, conas meaisín a thabhairt ar aghaidh, agus Secure Boot. Le haghaidh logáil isteach le méarloirg agus FIDO2, féach [fíordheimhniú crua-earraí](38-hardware-authentication.md).

## Do phasfhocail a athrú

Tá dhá phasfhocal ag suiteáil chriptithe: osclaíonn ceann an tiomántán ag tosach, agus is le haghaidh logáil isteach agus `sudo` an ceann eile. Déanann an socrú mar an gcéanna iad, agus athraíonn _Nuashonraigh > Pasfhocal_ sa roghchlár Omarchy (`Super + Space`) an dá cheann le chéile, mar sin fanann siad mar an gcéanna. Iarrann sé pasfhocal reatha an tiomántáin, ansin an ceann nua, athraíonn sé pasfhocal an tiomántáin, agus ansin socraíonn sé do phasfhocal logáil isteach chun a bheith ag teacht leis.

- Ar mheaisín gan criptiú tiomántáin, ní athraíonn sé ach do phasfhocal logáil isteach.
- Má chuirtear isteach ar athrú, rith _Nuashonraigh > Pasfhocal_ arís. Iarrann sé an pasfhocal a osclaíonn an tiomántán anois, críochnaíonn sé an t-athrú, agus socraíonn sé do phasfhocal logáil isteach chuige sin.
- Chun pasfhocal tiomántáin chriptithe eile a athrú, rith `omarchy drive password` i gcríochfort.

## sudo gan phasfhocal

Uaireanta bíonn tú ag iarraidh ar `sudo` stop a chur le hiarratais, go minic nuair a bhíonn gníomhaire AI ag déanamh tréimhse fada oibre córais duit. Cuireann _Socraigh > Slándáil > Sudo Gan Phasfhocal_ sin ar siúl, agus fanann sé ar siúl, trasna atosaíochtaí chomh maith, go dtí go múchann tú é. Suíonn deilbhín rabhaidh, dearg i bhformhór na dtéamaí, in aice leis na táscairí eile sa bharra uachtarach an t-am ar fad. Cliceáil é, nó rith an t-ordú arís, chun sudo gan phasfhocal a mhúchadh. Ó chríochfort, is é `omarchy security passwordless sudo` é.

Má thuairiscíonn an t-ordú earráid údaraithe nó glantacháin, réitigh í sula ndéanann tú iarracht arís: ní chiallaíonn earráid go bhfuil sudo gan phasfhocal múchta.

Bí soiléir faoi seo: fad is atá sé ar siúl, is féidir le haon rud atá ag rith mar d’úsáideoir aon rud a dhéanamh mar root gan a bheith fiafraíthe de. Sin é an pointe ar fad, agus sin é an riosca ar fad chomh maith.

## Glas diosca

Ar ríomhaire a bhfuil slis slándála TPM 2.0 aige, ceanglaíonn _Socraigh > Slándáil > Glas Diosca_ do dhiosca criptithe leis an ríomhaire seo. Clóscríobhann tú an pasfhocal diosca céanna fós ag am tosaithe, ach ní oibríonn sé ach in éineacht leis an slis, mar sin ní féidir le duine a bhaineann an diosca amach, nó a chóipeálann é, é a oscailt leis an bpasfhocal amháin. De ghnáth cuireann suiteáil nua é seo ar siúl leis féin nuair a thacaíonn an ríomhaire leis, ach fágann sé múchta é ar dhiosca criptithe a d’ullmhaigh tú féin.

Tugann é a chur ar siúl eochair athshlánaithe duit, mura bhfuil ceann ag an diosca cheana. Sábháil í i do bhainisteoir pasfhocal: osclaíonn sí an diosca má athshocraítear nó má chuirtear an slis ina háit riamh. Roghnaigh Glas Diosca arís chun é a mhúchadh, rud ba cheart duit a dhéanamh sula mbogann tú an diosca go ríomhaire eile nó sula gcuireann tú an máthairchlár ina áit. I gcríochfort, déanann `omarchy security tpm` an rud céanna.

## Logáil isteach gan phasfhocal

Caithfidh roinnt meaisíní tosú gan aon duine ann chun pasfhocal an diosca a chlóscríobh: meaisín cianda, freastalaí baile, nó ceann atá tugtha agat do ghníomhaire. Cuireann _Socraigh > Slándáil > Logáil Isteach Gan Phasfhocal_ eochair a osclaíonn an diosca isteach san íomhá tosaithe, mar sin tosnaíonn an meaisín díreach chuig do dheasc. Stopann múscailt ó chodladh d’iarraidh do phasfhocal freisin. Fanann sé ar siúl, le deilbhín rabhaidh sa bharra uachtarach, go dtí go gcliceálann tú an deilbhín sin nó go ritheann tú arís é chun é a mhúchadh, rud a bhaineann an eochair den diosca.

Fad is atá sé ar siúl, ní chosnaíonn an criptiú an meaisín a thuilleadh i gcoinne duine a thógann é: taistealaíonn an eochair leis. Ná cuir ar siúl é ach chomh fada is a theastaíonn sé uait. (Le haghaidh suiteálacha gan lámha ar mheaisíní den sórt sin, féach [suiteálacha gan duine i láthair](06-unattended-installs.md).)

## Eochracha SSH

Is féidir le gach ríomhaire a bhfuil TPM aige, an tslis slándála atá tógtha isteach i bhformhór na ríomhairí glúine ó 2016, eochair SSH dá chuid féin a bheith aige, ceangailte leis an tslis sin. Ní chóipeáiltear aon rud rúnda riamh idir do ríomhairí, agus ciallaíonn ríomhaire glúine a chailleadh eochair amháin a bhaint. Rith `omarchy security ssh key` chun eochair phoiblí an ríomhaire seo a fheiceáil. An chéad uair, cruthaíonn sé ceann.

Oibríonn an eochair gan pasfhrása nó pras, agus tá a comhad gan úsáid ar aon mheaisín eile, mar sin ní féidir í a chóipeáil de agus a úsáid in áit eile. Is féidir le clár atá ag rith mar tú ar an ríomhaire seo í a úsáid fós fad is atá sé ag rith. Is ECDSA iad eochracha TPM, ní Ed25519, a nglacann GitHub agus OpenSSH araon leo.

Ní fhaigheann ríomhaire gan TPM, ar nós Mac Apple Silicon, aon eochair ó Omarchy. Tabhair do cheann féin leat, le pasfhrása.

Chun an eochair a úsáid idir do ríomhairí, sínigh isteach le `gh auth login` chun Foilsigh agus Cúlghair a thaispeáint sa roghchlár SSH.

1. Roghnaigh _Socraigh > Slándáil > SSH > Foilsigh Eochair ar GitHub_ ar gach ríomhaire, nó rith `omarchy security ssh publish`. Cruthaíonn sé an eochair mura bhfuil ceann ann fós, cóipeálann sé í, agus osclaíonn sé leathanach GitHub chun í a chur leis. Tabhair ainm an ríomhaire mar theideal uirthi, ionas gur féidir leat iad a aithint óna chéile. Sin é an rud a ligeann duit `git push` a dhéanamh thar SSH freisin.
2. Ar ríomhaire ar mian leat logáil isteach air, roghnaigh _Socraigh > Slándáil > SSH > Ceadaigh Logálacha Isteach_ agus roghnaigh d’eochracha a fháil ó GitHub.
3. Nuair a chuireann tú ríomhaire leis nó nuair a chuireann tú ríomhaire ar scor, roghnaigh _Socraigh > Slándáil > SSH > Sioncrónaigh Eochracha ó GitHub_ (nó rith `omarchy security ssh sync`) orthu siúd a logálann tú isteach orthu. Cuireann sé leis na heochracha a foilsíodh ó shin agus baineann sé na cinn atá scriosta agat ó GitHub. Fágtar eochracha a chuir tú leis de láimh mar atá siad. Tá gach cuntas pionnáilte lena ID cuntais GitHub, mar sin má ghlacann duine eile seilbh ar d’ainm úsáideora riamh, diúltaíonn an sioncrónú seachas a n-eochracha a ligean isteach. Tar éis duit do chuntas féin a athainmniú, sioncrónaigh an t-ainm nua.

Chun ríomhaire a chur ar scor, nó ceann atá caillte agat a ghearradh amach, roghnaigh _Socraigh > Slándáil > SSH > Cúlghair Eochair ar GitHub_ (nó rith `omarchy security ssh revoke`). Osclaíonn sé leathanach GitHub de d’eochracha agus taispeánann sé méarloirg an ríomhaire seo, ionas gur féidir leat an ceann ceart a scriosadh, ansin sioncrónaigh mar atá i gcéim 3. Má scriosann tú an eochair dheireanach ar do chuntas GitHub, diúltaíonn an sioncrónú seachas tú a ghlasáil amach, mar sin bain a líne `github:` de `~/.ssh/authorized_keys` de láimh.

Má tá srianta áitiúla SSH ag gach eochair ar chuntas sioncrónaithe cheana, taifeadann an sioncrónú a ID cuntais GitHub i nóta tráchta `# omarchy-ssh-sync` i `~/.ssh/authorized_keys`. Bain an nóta tráchta sin chun stop a chur le sioncrónú fad is a choinníonn tú d’eochracha srianta.

Baineann GitHub eochracha nach bhfuil úsáidte leis ar feadh bliana. Titfidh ríomhaire nach logálann isteach ach ar do ríomhairí eile amháin as ar an mbealach sin, agus bainfidh an chéad sioncrónú eile a rochtain.

## Gníomhaire SSH

Ar ríomhaire a bhfuil TPM aige, ritheann Omarchy gníomhaire SSH díreach as an mbosca: an gníomhaire TPM, a choinníonn eochair an ríomhaire seo. Téann eochracha eile a chuireann tú leis le `ssh-add` ar aghaidh go gníomhaire féin OpenSSH taobh thiar de, mar sin freastalaíonn gníomhaire amháin ar an dá cheann, agus clóscríobhann tú pasfhrása eochrach uair amháin in aghaidh an logáil isteach.

Má shocraigh tú an gníomhaire gcr níos sine roimhe seo, d’fhág Omarchy mar atá sé é. Roghnaigh _Socraigh > Slándáil > SSH > Athraigh go TPM_ chun bogadh anonn, ansin logáil amach agus isteach arís. Cruthaíonn sé eochair an ríomhaire seo, agus má sheolann `~/.ssh/config` ssh chuig gcr, cuireann sé an líne sin ag díriú ar an ngníomhaire TPM agus coinníonn sé an seanchomhad mar `~/.ssh/config.bak`. Rith `ssh-add path/to/private-key` tar éis gach logáil isteach chun eochair a dhíghlasáil a dhíghlasáladh gcr ó d’fháinne eochracha roimhe seo.

Má úsáideann tú 1Password le haghaidh SSH, seolann a líne `IdentityAgent` i `~/.ssh/config` ssh thar eochair an ríomhaire seo, agus deir `omarchy security ssh key` amhlaidh. Bain an líne sin chun an eochair TPM a úsáid, nó coinnigh an dá cheann: taispeánann `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` conas ligean don ghníomhaire TPM eochracha 1Password a bhaint amach freisin.

## An balla dóiteáin

Tá an balla dóiteáin ar siúl de réir réamhshocraithe agus cuireann sé bac ar gach trácht isteach, le roinnt eisceachtaí:

| Ceadaithe isteach | Cén fáth |
| --- | --- |
| Port 53317 | Comhroinnt comhad [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Ligeann sé do phrintéirí agus gléasanna eile ar do líonra a chéile a aimsiú. Fógraíonn sé ainm do ríomhaire ansin freisin. |
| Fionnachtain Ping, DHCP, agus UPnP | Lamháltais chaighdeánacha UFW, lena n-áirítear seoladh a fháil ó do ródaire |
| Ceisteanna DNS ó choimeádáin Docker | Glactar leo ach amháin ag seoladh droichid Docker (172.17.0.1), réiteoir an ríomhaire féin, ó na raonta seoltaí príobháideacha a thugann Docker dá choimeádáin |

Tá dhá rud eile faoi ghlas a shílfeá a bheith oscailte:

- **Tá SSH múchta** go dtí go gcuireann tú ar siúl é trí _Socraigh > Slándáil > SSH > Ceadaigh Logálacha Isteach_, a údaróidh d’eochair SSH, a mhúchann logálacha isteach le pasfhocal, agus a osclaíonn port 22 (teorantach ó thaobh ráta i gcoinne brute force) amháin ansin. Múchann _Stop Logálacha Isteach_ sa roghchlár céanna arís é.
- **Ní féidir le Docker calafoirt a oscailt don domhan de thaisme.** Úsáideann Omarchy an socrú [ufw-docker](https://github.com/chaifeng/ufw-docker) chun do choimeádáin a choinneáil ó bheith nochta.

## An áit as a dtagann do bhogearraí

De réir réamhshocraithe, ní bhraitheann Omarchy ach ar phacáistí ó stórtha core/extra/multilib féin Arch (iad siúd de chuid Arch Linux ARM ar mheaisíní ARM) agus a Omarchy Package Repository féin. Is féidir leat bogearraí a shuiteáil ón AUR, ach ní dhéanann an tsuiteáil bhunúsach amhlaidh. Ní tharraingíonn ach cúpla suiteáil roghnach, ar nós na mbrabhsálaithe tríú páirtí, ón AUR.

Tá bonneagar dáileacháin Omarchy (na ISOanna, pacáistí Omarchy, scáthán Arch) á óstáil ar CDN Cloudflare, taobh thiar dá chosaint DDoS, a choinníonn ar fáil é. Tá gach rud sínithe, féach [eochracha sínithe](#signing-keys).

## Meaisín atá úsáidte agat cheana a thabhairt ar aghaidh

Má tá do mheaisín á thabhairt agat do dhuine eile, ní gá duit é a athshuiteáil. Rith _Bain > Athshocrú Monarchan_ sa roghchlár Omarchy, clóscríobh `reset` chun deimhniú, cuir isteach do phasfhocal criptithe tiomántáin má iarrtar é, agus atosaigh.

Glanann sé sin gach cuntas úsáideora agus gach rud in `/home`, caitheann sé amach na pacáistí agus na hathruithe córais ar fad a rinne tú ó shuiteáil, agus glanann sé céannacht an mheaisín: naisc líonra, eochracha óstacha, agus an t-iomlán. Is é an rud a thagann ar ais aníos ná an treoraí socraithe ón gcéad tosach, réidh dá úinéir nua a n-ainm féin agus pasfhocal a chur isteach, a dhíghlasálann an tiomántán freisin má tá sé criptithe.

Trí rud ar chóir duit a bheith ar an eolas fúthu ar dtús:

- Oibríonn sé tríd an [seat](48-system-snapshots.md) bonnlíne a thógann an suiteálaí a athchóiriú, mar sin níl sé ar fáil ach ar mheaisíní a suiteáladh ón Omarchy ISO.
- Ní scriosadh slán é athshocrú monarchan. Ar thiomántán neamhchriptithe scriosann sé do chomhaid, agus ar cheann criptithe athraíonn sé an pasfhocal gan an méid a bhí ann a athchriptiú. Má bhí na sonraí íogair, úsáid nós imeachta scriosta slán mhonaróir an tiomántáin sula n-athshuiteálann tú an meaisín agus sula dtugann tú ar aghaidh é.
- Má chuir tú Secure Boot ar siúl, [múch é](#turn-off-secure-boot) roimh an athshocrú. Téann meaisín a bogadh go systemd-boot le haghaidh Secure Boot ar ais go dtí a bhun-lódálaí tosaithe, mar sin socraíonn a chéad úinéir eile Secure Boot ón tús.

## Eochracha Sínithe

Tá gach Omarchy ISO agus pacáiste sínithe, mar sin is féidir leat a sheiceáil gurb é an rud a d’íoslódáil tú an rud a d’fhoilsigh Omarchy. Is í an eochair phoiblí le haghaidh gach síniú ISO agus pacáiste stóir Omarchy ná `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([fíoraigh ag openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Tá sí sa phacáiste `omarchy/omarchy-keyring` freisin, agus is é sin an chaoi a sroicheann aon athrú eochrach amach anseo do mheaisín.

Is féidir leat an síniú le haghaidh aon eisiúint ISO a fháil trí `.sig` a chur lena URL, ar nós `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, nó `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Tosaíonn ISOanna eagrán na Síne le `omarchy-cn` ina áit sin, ar nós `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Cuireann Secure Boot iallach ar do ríomhaire a sheiceáil go bhfuil an lódálaí tosaithe (an clár beag a thosaíonn Omarchy) agus an eithne sínithe sula dtosaíonn sé iad, mar sin ní féidir le haon rud a ndearnadh cur isteach air lódáil ag am tosaithe. Níl sé ag teastáil uait le haghaidh úsáid laethúil, ach tá sé ag teastáil ó roinnt cluichí, ar nós [Fortnite](23-gaming.md#fortnite).

Oibríonn sé ar fhormhór PCanna Intel agus AMD, agus ar mheaisíní UEFI ARM64 le TPM 2.0, ARM SMMU, agus an eithne ARM64 sínithe (`linux-omarchy-efi-signed`, ar nós ríomhairí glúine Snapdragon a dtacaítear leo). Níl sé ar fáil ar Mhacanna, ar an Raspberry Pi, ar an Steam Deck, nó ar mheaisíní ARM gan TPM 2.0 nó gan bainistíocht eochracha UEFI Secure Boot.

Is é an bealach is éasca chun é a shocrú ná _Socraigh > Slándáil > Secure Boot_ sa roghchlár Omarchy (`Super + Space`), a threoraíonn tú tríd an socrú agus a athosclaíonn tar éis gach atosaigh. Mura bhfuil an mhír roghchláir sin ann, níl Secure Boot ar fáil ar an tsuiteáil seo. Is iad na céimeanna thíos an rud céanna á dhéanamh de láimh. Ar chláir MSI, seiceáil an réamhshocrú firmware i gcéim 4 de [Cuir Secure Boot ar siúl](#turn-on-secure-boot) freisin.

Tarlaíonn roinnt céimeanna i do shocruithe UEFI, an scáileán socraithe firmware ar a dtugtaí an BIOS roimhe seo. Atosaíonn `systemctl reboot --firmware-setup` díreach isteach ann.

### Sula dtosaíonn tú

Bíodh a fhios agat cad a thugann tú suas:

- Ní oibríonn geimhriú fad is atá Secure Boot ar siúl.
- Ní féidir roinnt seatanna níos sine a athchóiriú.

Ansin seiceáil gach ceann díobh seo:

- **Windows le BitLocker?** [Cuir BitLocker ar fionraí](#windows-and-bitlocker) sula n-athraíonn tú aon rud i do shocruithe UEFI.
- **Cothrom le dáta?** Rith `omarchy update` agus atosaigh má iarrann sé ort é.
- **TPM 2.0 agus IOMMU ar siúl?** I do shocruithe UEFI, cuir **TPM 2.0** ar siúl, an tslis slándála i do ríomhaire (ar a dtugtar Intel PTT nó AMD fTPM go minic), agus **IOMMU**, a chuireann fál timpeall ar an méid is féidir le gléasanna a bhaint amach sa chuimhne (Intel VT-d nó AMD-Vi).
- **An féidir leat eochracha Secure Boot a ghlanadh?** Caithfidh do shocruithe UEFI ligean duit é. Ní ligeann roinnt ríomhairí glúine, ar nós go leor Razer Blades, duit é, agus ní féidir leo Secure Boot a úsáid go fóill.
- **Fós ar Limine le diosca MBR?** Sular féidir le Omarchy athrú go systemd-boot le haghaidh Secure Boot, caithfidh an diosca a choinníonn do dheighilt chórais EFI GPT a úsáid. Stopann an t-athrú sula ndéanann sé athruithe má aimsíonn sé MBR (`dos`).
- **Cén lódálaí tosaithe?** Rith `omarchy boot backend`. Má deir sé `limine`, caithfidh tú an roghchlár a úsáid seachas na céimeanna thíos, mar bogann sé do ríomhaire go systemd-boot ar dtús, an lódálaí tosaithe a theastaíonn ó Secure Boot. Tógann sé sin dhá atosaigh agus ní féidir é a chealú. Scriosann an bogadh do sheatanna níos sine, agus d’fhéadfadh Windows titim den roghchlár tosaithe, mar sin déan cinnte gur féidir le roghchlár tosaithe do ríomhaire féin Windows a thosú sula dtosaíonn tú.

### Cuir Secure Boot ar siúl

1. Seiceáil an bhfuil do ríomhaire réidh.

   ```bash
   sudo omarchy boot secure --check
   ```

   Mura gclóbhuann sé aon rud, tá tú réidh. Má thuairiscíonn sé fadhb, deisigh í (féach [Fabhtcheartú](#troubleshooting)) agus rith an tseiceáil arís.

2. Má tá Omarchy Secure Boot socraithe agat cheana agus a eochracha coinnithe agat, nó má bhainistíonn tú d’eochracha le `sbctl`, scipeáil go céim 3. Má bhraitheann tú ar eochracha saincheaptha Secure Boot eile, stop anseo agus seiceáil leis an duine a bhainistíonn na heochracha sin. Is féidir le hiad a athrú córas oibriúcháin eile a stopadh ó thosú. Seachas sin, atosaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup` agus lean na céimeanna do d’fhirmware thíos chun dul isteach i Mód Socraithe. Sábháil do chuid athruithe deiridh agus tosaigh Omarchy.

3. Ar ais in Omarchy, cláraigh eochracha Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Ar an Snapdragon X2 HP OmniBook Ultra 14, atosaigh díreach isteach i socruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Enabled** sula dtosaíonn tú Omarchy. Ar an gcéad tosach díreach tar éis **Clear All Secure Boot Keys**, is féidir le firmware HP eochracha nua-chláraithe a ghlanadh uair amháin (fiú nuair a théann tú isteach in UEFI go díreach); má thaispeánann UEFI **Platform Key: Not Enrolled** fós, fág gan sábháil, cláraigh arís uair amháin eile, ansin cumasaigh **Secure Boot** in UEFI. Ar mhúnlaí eile, atosaigh mar is gnách.

4. Casann formhór na ríomhairí Secure Boot ar siúl leo féin tar éis seo. Mura ndéanann do cheannsa amhlaidh, cas ar siúl é i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin.

   Ar chláir MSI, má tá rogha **Secure Boot Preset** ag do shocruithe UEFI, déan cinnte go bhfuil sí socraithe go **Maximum Security**, fiú má chas Secure Boot ar siúl go huathoibríoch. Déan é seo sula n-atosaíonn tú BitLocker má chuir tú ar fionraí é. Is féidir leis an réamhshocrú **Hardware/OS Compatibility** comhpháirteanna tosaithe a theipeann orthu seiceálacha sínithe a cheadú.

5. Seiceáil go bhfuil sé ag obair. Ba cheart do gach líne `PASS` a rá:

   ```bash
   sudo omarchy boot secure status
   ```

6. Má chuir tú BitLocker ar fionraí, tosaigh isteach i Windows agus [cas ar siúl arís é](#windows-and-bitlocker).

### Eochracha Secure Boot a ghlanadh

Úsáid na céimeanna do d’fhirmware chun dul isteach i Mód Socraithe. Ar bhrandaí eile, roghnaigh an rogha a ghlanann **gach** eochair Secure Boot. Ná roghnaigh **Restore Factory Keys** ach amháin nuair a éilíonn na céimeanna sin é. Seachain **Reset All Keys** agus **Reset BIOS Defaults**. Athraíonn ainmneacha roghchláir idir múnlaí, mar sin seiceáil lámhleabhar do ríomhaire mura féidir leat an rogha a aimsiú.

| Branda | An áit a bhfaighidh tú é |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: cumasaigh **Custom Mode**, ansin **Delete All Keys**. Fág Custom Mode ar siúl. Ar mhúnlaí a bhfuil roghchlár _Security_ InsydeH2O acu (ar nós an XPS 13 DX13260), socraigh **Secure Boot** go **Enabled**, **Select Secure Mode** go **Audit Mode**, ansin faoi _Expert Key Management_ cumasaigh **Custom Mode** agus socraigh **Delete all Keys** go **YES**; glac le haon chód deimhnithe a thaispeántar ar atosaigh. Féach [Fabhtcheartú](#troubleshooting). Má fhanann an scáileán dubh ag am tosaithe ina dhiaidh sin ar dheasc le cárta grafaicí, plugáil an monatóir isteach sa mháthairchlár ina áit sin. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ar roinnt múnlaí, ní ghlanann **Reset to Setup Mode** iad go léir. |
| **ASUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, múch **Provision Factory Default Keys**, ansin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Reset to Setup Mode_. Freagair ní hea má thairgeann sé **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nó _Boot Options_ ar OmniBook): **Clear All Secure Boot Keys**, ansin deimhnigh nuair a atosaíonn tú. |
| **Framework** | _Security > Secure Boot > PK Options_: scrios an **Platform Key (PK)** amháin. Fág **Enforce Secure Boot** mar atá sé fad is atá an PK á scriosadh agat. Seachain **Erase all Secure Boot Settings**, ar féidir leis staid Secure Boot a cheilt ó Linux ar firmware atá thíos leis. Má scrios tú na heochracha cheana, múch **Enforce Secure Boot**, roghnaigh **Restore Secure Boot to Factory Settings**, ansin sábháil agus tosaigh Omarchy uair amháin. Fill ar an bhfirmware chun an PK a scriosadh agus fág **Enforce Secure Boot** múchta go dtí go gcláraíonn Omarchy a eochracha. Tar éis clárú agus atosú, cas **Enforce Secure Boot** ar siúl arís in UEFI má fhanann Secure Boot múchta. |

### Windows agus BitLocker

Is é BitLocker criptiú diosca Windows, agus is féidir leis a eochair athshlánaithe a éileamh nuair a athraíonn an socrú tosaithe. Mar sin má úsáideann tú Windows le BitLocker freisin, cuir ar fionraí é fad is a shocraíonn tú Secure Boot. (Is leor é a chur ar fionraí anseo. Tá suiteáil Omarchy in aice le Windows difriúil: chuige sin, caithfidh BitLocker a bheith [múchta go hiomlán](04-dual-boot-install.md#bitlocker).)

Ar dtús, sábháil d’eochair athshlánaithe 48 ndigit áit éigin seachas an ríomhaire seo. Ansin, sula n-athraíonn tú aon socruithe UEFI, oscail críochfort mar riarthóir i Windows agus rith:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Nuair atá tú réidh chun BitLocker a chasadh ar siúl arís, tosaigh Windows ó roghchlár tosaithe do ríomhaire féin agus rith é seo i gcríochfort riarthóra.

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

4. Má chuir tú BitLocker ar fionraí, tosaigh isteach i Windows agus [cas ar siúl arís é](#windows-and-bitlocker).

### Fabhtcheartú

| Fadhb | Deisiú |
|---|---|
| Luann an tseiceáil modúil DKMS | Is tiománaithe iad modúil DKMS a thóg do ríomhaire é féin, agus ní féidir le Secure Boot iad sin a lódáil. Bain an pacáiste `-dkms` a ainmníonn sé agus a fhillteán atá fágtha in `/var/lib/dkms`, nó cuir leagan sínithe Omarchy ina áit, ar nós `linux-omarchy-nvidia-open` in áit `nvidia-open-dkms`. Le haghaidh rialtóirí Xbox, rith `omarchy install gaming xbox-controllers`. Ní mór do thiománaithe sínithe gurb é `linux-omarchy` an t-aon eithne atá agat, agus nach bhfuil sé coinnithe siar ó nuashonruithe. |
| Tá TPM 2.0 ar iarraidh | Cuir **TPM 2.0** (Intel PTT nó AMD fTPM) ar siúl i do shocruithe UEFI. Má tá socrú bainc PCR ann, roghnaigh **SHA-256**. |
| Níl IOMMU ar fáil | Cuir **Intel VT-d** nó **AMD-Vi** ar siúl i do shocruithe UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rith `sudo omarchy boot rebuild` agus atosaigh. |
| Earráid eochrach `immutable` le linn cláraithe | D’fhéadfadh eochair firmware atá ann cheana a bheith ag cur bac ar chlárú. Má tá tú ag socrú le heochracha nua, lean na [treoracha do d’fhirmware](#clearing-secure-boot-keys) chun dul isteach i Mód Socraithe. |
| Leanann an socrú ag iarraidh ort na heochracha a ghlanadh, nó ní thairgeann an UEFI ach **Audit Mode** | Ar firmware Dell atá thíos leis, glan gach eochair Secure Boot agus roghnaigh **Audit Mode** in UEFI. Ar firmware InsydeH2O XPS 13 DX13260 (cluaisín _Security_), socraigh **Secure Boot** go **Enabled**, **Select Secure Mode** go **Audit Mode**, ansin faoi _Expert Key Management_ socraigh **Custom Mode** go **Enabled** agus **Delete all Keys** go **YES**, agus glac leis an gcód deimhnithe a thaispeántar ar atosaigh. Fanann forfheidhmiú Secure Boot múchta fad is atá an firmware i Mód Iniúchta. Tosaigh Omarchy agus oscail _Socraigh > Slándáil > Secure Boot_. Roghnaigh **Re-enroll Secure Boot keys** má thairgtear é, ansin deimhnigh **Enable Secure Boot now?** agus lean treoracha atosaithe an treoraí. |
| `SecureBoot=0` tar éis atosaithe | Cuir **Secure Boot** ar siúl i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin. |
| Earráid `extra signature` | D’athshínigh uirlis eile, ar nós `sbctl sign`, comhaid tosaithe Omarchy. Rith `sudo omarchy boot secure status` agus úsáid `sudo sbctl remove-file <path>` le haghaidh gach conair atá liostaithe ar an líne `sbctl tracking`. Má ainmníonn an earráid an eithne, athshuiteáil í le `sudo pacman -S linux-omarchy`. Má ainmníonn sí an lódálaí, rith `sudo pacman -S systemd-boot-omarchy-signed`. Ansin rith `sudo omarchy boot rebuild`. Ná húsáid `sbctl sign` ar chomhaid Omarchy. |
| Diúltaíonn athshocrú monarchan nó athchóiriú seata a rith | [Múch Secure Boot](#turn-off-secure-boot) ar dtús. |
