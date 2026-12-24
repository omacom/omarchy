# Slándáil

Glacann Omarchy slándáil an-dáiríre. Is córas oibriúcháin é seo atá beartaithe le húsáid chun _Obair Fhíor_ a dhéanamh sa _Domhan Fíor_, áit nach féidir le ríomhaire glúine a chailliúint éigeandáil slándála a chruthú. As an mbosca, gan aon rud le socrú agat:

- **Criptíonn an ISO reatha Omarchy do chóras agus do chomhaid.** Úsáideann sé LUKS, an criptiú diosca caighdeánach Linux. Cosnaíonn do phasfhocal diosca do chomhaid má chailltear nó má ghoidtear do ríomhaire. Seans gur suiteáladh suiteálacha níos sine gan criptiú.
- **Tá an balla dóiteáin ar siúl.** Tá gach trácht isteach blocáilte ach amháin an méid beag a theastaíonn ó líonra baile. Féach [an balla dóiteáin](#the-firewall).
- **Tagann socruithe slándála go tapa.** Is dáileadh rollach é Arch, an dáileadh ar a bhfuil Omarchy bunaithe, mar sin tá socrú d'aon leochaileacht ar fáil chomh luath agus a phacáiltear é. Rith `omarchy update` agus beidh sé agat.
- **Tagann do bhogearraí ó liosta gearr foinsí.** Féach [cá as a dtagann do bhogearraí](#where-your-software-comes-from).

Is é atá sa chuid eile den chaibidil seo na rudaí is féidir leat a athrú: do phasfhocail, cathain a iarrann an meaisín iad, conas meaisín a thabhairt ar aghaidh, agus Secure Boot. Le haghaidh logáil isteach le méarlorg agus FIDO2, féach [fíordheimhniú crua-earraí](38-hardware-authentication.md).

## Do phasfhocail a athrú

Tá dhá phasfhocal ag suiteáil chriptithe: osclaíonn ceann an tiomántán ag am tosaithe, agus tá an ceann eile le haghaidh logáil isteach agus `sudo`. Cuireann an socrú ar an gceann céanna iad, agus athraíonn _Update > Password_ sa roghchlár Omarchy (`Super + Space`) an dá cheann le chéile, mar sin fanann siad mar an gcéanna. Iarrann sé pasfhocal reatha an tiomántáin, ansin an ceann nua, athraíonn sé ceann an tiomántáin, agus socraíonn sé do phasfhocal logála isteach chun teacht leis ansin.

- Ar mheaisín gan criptiú tiomántáin, ní athraíonn sé ach do phasfhocal logála isteach.
- Má chuirtear isteach ar athrú, rith _Update > Password_ arís. Iarrann sé an pasfhocal a osclaíonn an tiomántán faoi láthair, críochnaíonn sé an t-athrú, agus socraíonn sé do phasfhocal logála isteach dó.
- Chun pasfhocal tiomántáin chriptithe eile a athrú, rith `omarchy drive password` i gcríochfort.

## sudo gan phasfhocal

Uaireanta ba mhaith leat go stopfadh `sudo` ag iarraidh, is minice nuair a bhíonn gníomhaire AI ag déanamh seal fada oibre córais ar do shon. Cuireann _Setup > Security > Passwordless Sudo_ sin ar siúl, agus fanann sé ar siúl, thar atosaíochtaí freisin, go dtí go múchann tú é. Suíonn deilbhín rabhaidh dearg in aice leis na táscairí eile sa bharra uachtarach an t-am ar fad. Cliceáil é, nó rith an t-ordú arís, chun sudo gan phasfhocal a mhúchadh. Ó theirminéal, is é `omarchy security passwordless sudo` é.

Má thuairiscíonn an t-ordú earráid údaraithe nó glantacháin, réitigh é sula ndéanann tú iarracht arís: ní chiallaíonn earráid go bhfuil sudo gan phasfhocal múchta.

Bí soiléir faoi seo: fad atá sé ar siúl, is féidir le haon rud a ritheann mar d'úsáideoir aon rud a dhéanamh mar root gan ceist. Sin é an pointe ar fad, agus sin é an riosca ar fad freisin.

## Glas diosca

Ar ríomhaire le sliseanna slándála TPM 2.0, ceanglaíonn _Setup > Security > Disk Lock_ do dhiosca criptithe leis an ríomhaire seo. Clóscríobhann tú an pasfhocal diosca céanna fós ag am tosaithe, ach ní oibríonn sé ach i dteannta na sliseanna, mar sin ní féidir le duine a bhaineann an diosca amach, nó a chóipeálann é, é a oscailt leis an bpasfhocal amháin. De ghnáth cuireann suiteáil nua é seo ar siúl leis féin nuair a thacaíonn an ríomhaire leis, ach fágann sé múchta é ar dhiosca criptithe a d'ullmhaigh tú féin.

Tugann é a chur ar siúl eochair athshlánaithe duit, mura bhfuil ceann ag an diosca cheana. Sábháil í i do bhainisteoir pasfhocal: osclaíonn sí an diosca má athshocraítear nó má athsholáthraítear an tslis choíche. Roghnaigh Disk Lock arís chun é a mhúchadh, rud ba chóir duit a dhéanamh sula mbogann tú an diosca chuig ríomhaire eile nó sula n-athsholáthraíonn tú an máthairchlár. I gcríochfort, déanann `omarchy security tpm` an rud céanna.

## Logáil isteach gan phasfhocal

Caithfidh roinnt meaisíní tosú gan aon duine ann chun pasfhocal an diosca a chlóscríobh: meaisín cianda, freastalaí baile, nó ceann a thug tú do ghníomhaire. Cuireann _Setup > Security > Passwordless Login_ eochair a osclaíonn an diosca san íomhá tosaithe, mar sin tosnaíonn an meaisín díreach chuig do dheasc. Stopann dúiseacht ó chodladh ag iarraidh do phasfhocail freisin. Fanann sé ar siúl, le deilbhín rabhaidh dearg sa bharra uachtarach, go dtí go gcliceálann tú an deilbhín sin nó go ritheann tú arís é chun é a mhúchadh, rud a bhaineann an eochair ón diosca.

Fad atá sé ar siúl, ní chosnaíonn an criptiú an meaisín a thuilleadh i gcoinne duine a thógann é: taistealaíonn an eochair leis. Ná cuir ar siúl é ach chomh fada agus a theastaíonn sé uait. (Le haghaidh suiteálacha gan lámha ar mheaisíní den sórt sin, féach [suiteálacha gan duine i láthair](06-unattended-installs.md).)

## Eochracha SSH

Is féidir le gach ríomhaire le TPM, an tslis slándála atá tógtha isteach sa chuid is mó de ríomhairí glúine ó 2016, eochair SSH dá chuid féin a bheith aige, ceangailte leis an tslis sin. Ní chóipeáiltear aon rud rúnda go deo idir do ríomhairí, agus ciallaíonn ríomhaire glúine a chailliúint go mbaintear eochair amháin. Rith `omarchy security ssh key` chun eochair phoiblí an ríomhaire seo a fheiceáil. An chéad uair, cruthaíonn sé ceann.

Oibríonn an eochair gan pasfhrása nó pras, agus níl úsáid ar bith ina comhad ar aon mheaisín eile, mar sin ní féidir é a chóipeáil as agus a úsáid in áit eile. Is féidir le clár a ritheann mar tusa ar an ríomhaire seo é a úsáid fós fad a ritheann sé. Is ECDSA iad eochracha TPM, ní Ed25519, rud a nglacann GitHub agus OpenSSH leis.

Ní fhaigheann ríomhaire gan TPM, cosúil le Mac Apple Silicon, aon eochair ó Omarchy. Tabhair do cheann féin, le pasfhrása.

Chun an eochair a úsáid idir do ríomhairí, sínigh isteach le `gh auth login` chun Publish agus Revoke a thaispeáint sa roghchlár SSH.

1. Roghnaigh _Setup > Security > SSH > Publish SSH Key to GitHub_ ar gach ríomhaire, nó rith `omarchy security ssh publish`. Cruthaíonn sé an eochair mura bhfuil ceann ann fós, cóipeálann sé í, agus osclaíonn sé leathanach GitHub chun í a chur leis. Tabhair ainm an ríomhaire mar theideal uirthi, ionas gur féidir leat iad a aithint óna chéile. Sin é a ligeann duit `git push` a dhéanamh thar SSH freisin.
2. Ar ríomhaire ar mian leat logáil isteach air, roghnaigh _Setup > Security > SSH > Allow SSH Logins_ agus roghnaigh do chuid eochracha a fháil ó GitHub.
3. Nuair a chuireann tú ríomhaire leis nó nuair a chuireann tú ríomhaire ar scor, roghnaigh _Setup > Security > SSH > Sync SSH Keys from GitHub_ (nó rith `omarchy security ssh sync`) ar na cinn ar a logálann tú isteach. Cuireann sé na heochracha a foilsíodh ó shin leis agus baineann sé na cinn a scrios tú ó GitHub. Fágtar eochracha a chuir tú leis de láimh leo féin. Tá gach cuntas sannta dá aitheantas cuntais GitHub, mar sin má ghlacann duine eile d'ainm úsáideora choíche, diúltaíonn sync seachas a gcuid eochracha a ligean isteach. Tar éis duit d'ainm cuntais féin a athainmniú, sioncronaigh an t-ainm nua.

Chun ríomhaire a chur ar scor, nó ceann a chaill tú a ghearradh amach, roghnaigh _Setup > Security > SSH > Revoke SSH Key on GitHub_ (nó rith `omarchy security ssh revoke`). Osclaíonn sé leathanach GitHub de do chuid eochracha agus taispeánann sé méarlorg an ríomhaire seo, ionas gur féidir leat an ceann ceart a scriosadh, ansin sioncronaigh mar atá i gcéim 3. Má scriosann tú an eochair dheireanach ar do chuntas GitHub, diúltaíonn sync seachas tú a ghlasáil amach, mar sin bain a líne `github:` ó `~/.ssh/authorized_keys` de láimh.

Má tá srianta áitiúla SSH ag gach eochair ar chuntas sioncronaithe cheana, taifeadann sync a aitheantas cuntais GitHub i nóta `# omarchy-ssh-sync` i `~/.ssh/authorized_keys`. Bain an nóta sin chun stop a chur le sioncronú agus do chuid eochracha srianta a choinneáil.

Baineann GitHub eochracha nár úsáideadh leis ar feadh bliana. Titfidh ríomhaire nach logálann isteach ach chuig do ríomhairí eile amach ar an mbealach sin, agus bainfidh an chéad sioncronú eile a rochtain.

## Gníomhaire SSH

Ar ríomhaire le TPM, ritheann Omarchy gníomhaire SSH as an mbosca: gníomhaire an TPM, a choinníonn eochair an ríomhaire seo. Téann eochracha eile a chuireann tú leis le `ssh-add` ar aghaidh chuig gníomhaire féin OpenSSH taobh thiar de, mar sin freastalaíonn gníomhaire amháin ar an dá cheann, agus clóscríobhann tú pasfhrása eochrach uair amháin in aghaidh na logála isteach.

Má shocraigh tú an sean-ghníomhaire gcr roimhe seo, d'fhág Omarchy é sin leis féin. Roghnaigh _Setup > Security > SSH > Switch SSH to TPM_ chun bogadh anonn, ansin logáil amach agus ar ais isteach. Cruthaíonn sé eochair an ríomhaire seo, agus má sheolann `~/.ssh/config` ssh chuig gcr, díríonn sé an líne sin chuig gníomhaire an TPM agus coinníonn sé an sean-chomhad mar `~/.ssh/config.bak`. Rith `ssh-add path/to/private-key` tar éis gach logáil isteach chun eochair a dhíghlasáil a dhíghlasáileadh gcr ó d'fháinne eochrach.

Má úsáideann tú 1Password le haghaidh SSH, seolann a líne `IdentityAgent` i `~/.ssh/config` ssh thar eochair an ríomhaire seo, agus deir `omarchy security ssh key` é sin. Bain an líne sin chun eochair TPM a úsáid, nó coinnigh an dá cheann: taispeánann `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` conas ligean do ghníomhaire TPM eochracha 1Password a bhaint amach freisin.

## An balla dóiteáin

Tá an balla dóiteáin ar siúl de réir réamhshocraithe agus blocálann sé gach trácht isteach, le roinnt eisceachtaí:

| Ceadaithe isteach | Cén fáth |
| --- | --- |
| Port 53317 | Comhroinnt comhad [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Ligeann sé do phrintéirí agus gléasanna eile ar do líonra a chéile a aimsiú. Fógraíonn sé ainm do ríomhaire ansin freisin. |
| Ping, DHCP, agus fionnachtain UPnP | Lamháltais chaighdeánacha UFW, lena n-áirítear seoladh a fháil ó do ródaire |
| Iarratais DNS ó choimeádáin Docker | Glactar leo ach ag seoladh droichid Docker (172.17.0.1), réiteoir féin an ríomhaire, ó na raonta seoltaí príobháideacha a thugann Docker dá choimeádáin |

Tá dhá rud eile faoi ghlas a shílfeá a bheith oscailte:

- **Tá SSH múchta** go dtí go gcuireann tú ar siúl é trí _Setup > Security > SSH > Allow SSH Logins_, rud a údaraíonn d'eochair SSH, a mhúchann logálacha pasfhocail, agus a osclaíonn port 22 ansin amháin (teoranta ó thaobh ráta in aghaidh ionsaí brúidiúil). Múchann _Stop SSH Logins_ sa roghchlár céanna é arís.
- **Ní féidir le Docker poirt a oscailt don domhan de thaisme.** Úsáideann Omarchy an socrú [ufw-docker](https://github.com/chaifeng/ufw-docker) chun do choimeádáin a choinneáil ó nochtadh.

## Cá as a dtagann do bhogearraí

De réir réamhshocraithe, ní bhraitheann Omarchy ach ar phacáistí ó stórtha core/extra/multilib féin Arch (stórtha Arch Linux ARM ar mheaisíní ARM) agus a Stór Pacáistí féin Omarchy. Is féidir leat bogearraí a shuiteáil ón AUR, ach ní dhéanann an tsuiteáil bhunúsach é sin. Ní tharraingíonn ach roinnt suiteálacha roghnacha, cosúil leis na brabhsálaithe tríú páirtí, ón AUR.

Tá bonneagar dáileacháin Omarchy (na ISOanna, na pacáistí Omarchy, scáthán Arch) óstáilte ar CDN Cloudflare, taobh thiar dá chosaint DDoS, a choinníonn ar fáil é. Tá gach rud sínithe, féach [eochracha sínithe](#signing-keys).

## Meaisín a d'úsáid tú cheana a thabhairt ar aghaidh

Má tá tú ag tabhairt do mheaisín do dhuine eile, ní gá duit é a athshuiteáil. Rith _Remove > Factory Reset_ sa roghchlár Omarchy, clóscríobh `reset` chun deimhniú, cuir isteach pasfhocal criptiúcháin do thiomántáin má iarrtar é, agus atosaigh.

Scriosann sé sin gach cuntas úsáideora agus gach rud in `/home`, caitheann sé ar shiúl na pacáistí agus na hathruithe córais go léir a rinne tú ón tsuiteáil, agus glanann sé céannacht an mheaisín: naisc líonra, eochracha óst, agus ar fad. Is é a thagann ar ais ná an treoraí socraithe ón gcéad tosaithe, réidh dá úinéir nua a n-ainm féin agus pasfhocal a chur isteach, a osclaíonn an tiomántán freisin má tá sé criptithe.

Trí rud is gá a bheith ar eolas agat ar dtús:

- Oibríonn sé trí [seat](48-system-snapshots.md) bonnlíne a thógann an suiteálaí a athchóiriú, mar sin níl sé ar fáil ach ar mheaisíní a suiteáladh ón ISO Omarchy.
- Ní scriosadh slán é athshocrú monarchan. Ar thiomántán neamhchriptithe scriosann sé do chomhaid, agus ar thiomántán criptithe athraíonn sé an pasfhocal gan an méid a bhí ann a athchriptiú. Má bhí na sonraí íogair, bain úsáid as nós imeachta scriosta slán déantóra an thiomántáin sula n-athshuiteálann tú agus sula dtugann tú an meaisín ar aghaidh.
- Má chuir tú Secure Boot ar siúl, [múch é](#turn-off-secure-boot) roimh an athshocrú. Téann meaisín a bogadh chuig systemd-boot le haghaidh Secure Boot ar ais chuig a lucht tosaithe bunaidh, mar sin socraíonn a chéad úinéir eile Secure Boot ón tús.

## Eochracha Sínithe

Tá gach ISO agus pacáiste Omarchy sínithe, ionas gur féidir leat a sheiceáil gurb é a d'fhoilsigh Omarchy a d'íoslódáil tú. Is é `40DFB630FF42BCFFB047046CF0134EE680CAC571` an eochair phoiblí do shínithe ISO go léir agus do phacáistí stór Omarchy ([fíoraigh ag openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Tá sé sa phacáiste `omarchy/omarchy-keyring` freisin, agus is é sin an bealach a shroicheann aon athrú eochrach amach anseo do mheaisín.

Is féidir leat an síniú d'aon scaoileadh ISO a fháil trí `.sig` a chur lena URL, cosúil le `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, nó `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Tosaíonn ISOanna eagrán na Síne le `omarchy-cn` ina ionad, cosúil le `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Déanann Secure Boot do ríomhaire a sheiceáil go bhfuil an lucht tosaithe (an clár beag a thosaíonn Omarchy) agus an eithne sínithe sula dtosaíonn sé iad, mar sin ní féidir le haon rud a ndearnadh cur isteach air lódáil ag am tosaithe. Ní gá duit é le haghaidh úsáid laethúil, ach teastaíonn sé ó roinnt cluichí, cosúil le [Fortnite](23-gaming.md#fortnite).

Oibríonn sé ar fhormhór na ríomhairí Intel agus AMD, agus ar mheaisíní UEFI ARM64 le TPM 2.0, ARM SMMU, agus an eithne ARM64 sínithe (`linux-omarchy-efi-signed`, cosúil le ríomhairí glúine Snapdragon a dtacaítear leo). Níl sé ar fáil ar Macanna, ar an Raspberry Pi, ar an Steam Deck, ar an HP ZBook Ultra G3a 16, nó ar mheaisíní ARM gan TPM 2.0 nó gan bainistíocht eochrach UEFI Secure Boot. Teastaíonn réiteach sealadach codlata ón ZBook a thagann salach ar Secure Boot.

Is é an bealach is éasca é a shocrú ná _Setup > Security > Secure Boot_ sa roghchlár Omarchy (`Super + Space`), a threoraíonn tú tríd an socrú agus a athosclaíonn tar éis gach atosú. Mura bhfuil an mhír roghchláir sin ann, níl Secure Boot ar fáil ar an suiteáil seo. Is iad na céimeanna thíos an rud céanna déanta de láimh. Ar chláir MSI, seiceáil an réamhshocrú firmware i gcéim 4 de [Cuir Secure Boot ar siúl](#turn-on-secure-boot) freisin.

Tarlaíonn roinnt céimeanna i do shocruithe UEFI, an scáileán socraithe firmware a thugtaí an BIOS air tráth. Atosaíonn `systemctl reboot --firmware-setup` díreach ann.

### Sula dtosaíonn tú

Bí ar an eolas faoi na rudaí a thréigeann tú:

- Ní oibríonn an geimhriú fad atá Secure Boot ar siúl.
- Ní féidir roinnt seatanna níos sine a athchóiriú.

Ansin seiceáil gach ceann díobh seo:

- **Windows le BitLocker?** [Cuir BitLocker ar fionraí](#windows-and-bitlocker) sula n-athraíonn tú aon rud i do shocruithe UEFI.
- **Suas chun dáta?** Rith `omarchy update` agus atosaigh má iarrann sé ort é.
- **TPM 2.0 agus IOMMU ar siúl?** I do shocruithe UEFI, cuir **TPM 2.0** ar siúl, an tslis slándála i do ríomhaire (ar a dtugtar Intel PTT nó AMD fTPM go minic), agus **IOMMU**, a chuireann fál timpeall ar a féidir le gléasanna a bhaint amach sa chuimhne (Intel VT-d nó AMD-Vi).
- **An féidir leat eochracha Secure Boot a ghlanadh?** Caithfidh do shocruithe UEFI ligean duit é. Ní ligeann roinnt ríomhairí glúine, cosúil le go leor Razer Blades, agus ní féidir leo Secure Boot a úsáid go fóill.
- **Fós ar Limine le diosca MBR?** Sula féidir le Omarchy aistriú chuig systemd-boot le haghaidh Secure Boot, caithfidh an diosca a choinníonn deighltóir córais EFI GPT a úsáid. Stopann an t-aistriú sula ndéanann sé athruithe má fhaigheann sé MBR (`dos`).
- **Cén lucht tosaithe?** Rith `omarchy boot backend`. Má deir sé `limine`, caithfidh tú an roghchlár a úsáid seachas na céimeanna thíos, mar bogann sé do ríomhaire chuig systemd-boot ar dtús, an lucht tosaithe a theastaíonn ó Secure Boot. Tógann sé sin dhá atosú agus ní féidir é a chealú. Scriosann an bogadh do seatanna níos sine, agus seans go dtitfidh Windows den roghchlár tosaithe, mar sin cinntigh gur féidir le roghchlár tosaithe féin do ríomhaire Windows a thosú sula dtosaíonn tú.

### Cuir Secure Boot ar siúl

1. Seiceáil an bhfuil do ríomhaire réidh.

   ```bash
   sudo omarchy boot secure --check
   ```

   Má phriontálann sé tada, tá tú réidh. Má thuairiscíonn sé fadhb, deisigh í (féach [Fabhtcheartú](#troubleshooting)) agus rith an tseiceáil arís.

2. Má tá Omarchy Secure Boot socraithe agat cheana agus a eochracha coinnithe agat, nó má bhainistíonn tú do chuid eochracha le `sbctl`, scipeáil go céim 3. Má bhraitheann tú ar eochracha saincheaptha eile Secure Boot, stop anseo agus seiceáil leis an té a bhainistíonn na heochracha sin. Is féidir le hiad a ghlanadh stop a chur le córas oibriúcháin eile ó thosú. Seachas sin, atosaigh isteach i do shocruithe UEFI le `systemctl reboot --firmware-setup`, glan gach eochair Secure Boot mar a thaispeántar sa tábla thíos, ansin sábháil agus scoir.

3. Ar ais in Omarchy, cláraigh eochracha Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Ar an Snapdragon X2 HP OmniBook Ultra 14, atosaigh díreach isteach i socruithe UEFI le `systemctl reboot --firmware-setup` agus socraigh **Secure Boot** go **Enabled** sula dtosaíonn tú Omarchy. Ar an gcéad tosaithe díreach tar éis **Clear All Secure Boot Keys**, is féidir le firmware HP eochracha nuachláraithe a scriosadh uair amháin (fiú nuair a théann tú isteach in UEFI go díreach); má thaispeánann UEFI **Platform Key: Not Enrolled** fós, scoir gan sábháil, cláraigh arís uair amháin níos mó, ansin cumasaigh **Secure Boot** in UEFI. Ar mhúnlaí eile, atosaigh mar is gnách.

4. Cuireann formhór na ríomhairí Secure Boot ar siúl leo féin ina dhiaidh seo. Mura ndéanann do ríomhaire é, cuir ar siúl é i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin.

   Ar chláir MSI, má tá rogha **Secure Boot Preset** ag do shocruithe UEFI, cinntigh go bhfuil sé socraithe go **Maximum Security**, fiú má chuir Secure Boot é féin ar siúl go huathoibríoch. Déan é seo sula n-atosaíonn tú BitLocker má chuir tú ar fionraí é. Is féidir leis an réamhshocrú **Hardware/OS Compatibility** comhpháirteanna tosaithe a theipeann ar sheiceálacha sínithe a cheadú.

5. Seiceáil go bhfuil sé ag obair. Ba chóir do gach líne `PASS` a rá:

   ```bash
   sudo omarchy boot secure status
   ```

6. Má chuir tú BitLocker ar fionraí, tosaigh isteach in Windows agus [cuir ar ais ar siúl é](#windows-and-bitlocker).

### Eochracha Secure Boot a ghlanadh

Roghnaigh an rogha a ghlanann **gach** eochair. Ná roghnaigh **Restore Factory Keys**, **Reset All Keys**, ná **Reset BIOS Defaults**. Athraíonn ainmneacha an roghchláir idir mhúnlaí, mar sin seiceáil lámhleabhar do ríomhaire mura féidir leat é a fháil.

| Branda | Cá háit a bhfaighidh tú é |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: cumasaigh **Custom Mode**, ansin **Delete All Keys**. Fág Custom Mode ar siúl. Ar mhúnlaí le roghchlár _Security_ InsydeH2O (cosúil leis an XPS 13 DX13260), socraigh **Secure Boot** go **Enabled**, **Select Secure Mode** go **Audit Mode**, ansin faoi _Expert Key Management_ cumasaigh **Custom Mode** agus socraigh **Delete all Keys** go **YES**; glac le haon chód deimhnithe a thaispeántar ar atosú. Féach [Fabhtcheartú](#troubleshooting). Má fhanann an scáileán dubh ag am tosaithe ina dhiaidh sin ar dheasc le cárta grafaicí, plug an monatóir isteach sa mháthairchlár ina ionad. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Ar roinnt múnlaí, ní ghlanann **Reset to Setup Mode** iad go léir. |
| **ASUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, múch **Provision Factory Default Keys**, ansin _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Reset to Setup Mode_. Freagair no má thairgeann sé **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: socraigh **Secure Boot Mode** go **Custom**, ansin _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (nó _Boot Options_ ar OmniBook): **Clear All Secure Boot Keys**, ansin deimhnigh nuair a atosaíonn tú. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Fág **Enforce Secure Boot** ar siúl. |

### Windows agus BitLocker

Is é BitLocker criptiú diosca Windows, agus féadann sé a eochair athshlánaithe a éileamh nuair a athraíonn an socrú tosaithe. Mar sin má úsáideann tú Windows le BitLocker freisin, cuir ar fionraí é agus tú ag socrú Secure Boot. (Is leor é a chur ar fionraí anseo. Tá suiteáil Omarchy in aice le Windows difriúil: chuige sin, caithfidh BitLocker a bheith [múchta go hiomlán](04-dual-boot-install.md#bitlocker).)

Ar dtús, sábháil d'eochair athshlánaithe 48 ndigit in áit seachas an ríomhaire seo. Ansin, sula n-athraíonn tú aon socruithe UEFI, oscail críochfort mar riarthóir in Windows agus rith:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Nuair atá tú réidh BitLocker a chur ar ais ar siúl, tosaigh Windows ó roghchlár tosaithe féin do ríomhaire agus rith é seo i gcríochfort riarthóra.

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

4. Má chuir tú BitLocker ar fionraí, tosaigh isteach in Windows agus [cuir ar ais ar siúl é](#windows-and-bitlocker).

### Fabhtcheartú

| Fadhb | Deisiú |
|---|---|
| Luann an tseiceáil modúil DKMS | Is tiománaithe iad modúil DKMS a thóg do ríomhaire é féin, agus ní féidir le Secure Boot iad sin a lódáil. Bain an pacáiste `-dkms` a ainmníonn sé agus a fhillteán iarmharach in `/var/lib/dkms`, nó cuir leagan sínithe Omarchy ina ionad, cosúil le `linux-omarchy-nvidia-open` le haghaidh `nvidia-open-dkms`. Le haghaidh rialtóirí Xbox, rith `omarchy install gaming xbox-controllers`. Teastaíonn ó thiománaithe sínithe gurb é `linux-omarchy` an t-aon eithne agat, agus nach gcoinnítear siar ó nuashonruithe é. |
| Tá TPM 2.0 ar iarraidh | Cuir **TPM 2.0** (Intel PTT nó AMD fTPM) ar siúl i do shocruithe UEFI. Má tá socrú bainc PCR ann, roghnaigh **SHA-256**. |
| Níl IOMMU ar fáil | Cuir **Intel VT-d** nó **AMD-Vi** ar siúl i do shocruithe UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rith `sudo omarchy boot rebuild` agus atosaigh. |
| Earráid eochrach `immutable` le linn cláraithe | Seans nach bhfuil ach eochair amháin glanta ag do firmware. Má tá tú ag socrú le heochracha nua, bain úsáid as an rogha a ghlanann **gach** eochair Secure Boot. |
| Coinníonn an socrú ag iarraidh ort na heochracha a ghlanadh, nó ní thairgeann an UEFI ach **Audit Mode** | Ar firmware Dell lena mbaineann, glan gach eochair Secure Boot agus roghnaigh **Audit Mode** in UEFI. Ar firmware InsydeH2O ar an XPS 13 DX13260 (an cluaisín _Security_), socraigh **Secure Boot** go **Enabled**, **Select Secure Mode** go **Audit Mode**, ansin faoi _Expert Key Management_ socraigh **Custom Mode** go **Enabled** agus **Delete all Keys** go **YES**, agus glac leis an gcód deimhnithe a thaispeántar ar atosú. Fanann forfheidhmiú Secure Boot múchta fad atá an firmware in Audit Mode. Tosaigh Omarchy agus oscail _Setup > Security > Secure Boot_. Roghnaigh **Re-enroll Secure Boot keys** má thairgtear é, ansin deimhnigh **Enable Secure Boot now?** agus lean treoracha atosaithe an treoraí. |
| `SecureBoot=0` tar éis atosaithe | Cuir **Secure Boot** ar siúl i do shocruithe UEFI. Ar chláir ASUS, socraigh **OS Type** go **Windows UEFI Mode** freisin. |
| Earráid `extra signature` | D'athshínigh uirlis eile, cosúil le `sbctl sign`, comhaid tosaithe Omarchy. Rith `sudo omarchy boot secure status` agus bain úsáid as `sudo sbctl remove-file <path>` do gach conair a liostaítear ar an líne `sbctl tracking`. Má ainmníonn an earráid an eithne, athshuiteáil í le `sudo pacman -S linux-omarchy`. Má ainmníonn sí an luchtóir, rith `sudo pacman -S systemd-boot-omarchy-signed`. Ansin rith `sudo omarchy boot rebuild`. Ná húsáid `sbctl sign` ar chomhaid Omarchy. |
| Diúltaíonn athshocrú monarchan nó athchóiriú seata a rith | [Múch Secure Boot](#turn-off-secure-boot) ar dtús. |
