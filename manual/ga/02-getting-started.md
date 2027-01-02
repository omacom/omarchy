# Ag Suiteáil Omarchy

Ar Mac Apple Silicon, suiteálann tú ó macOS ina ionad sin, gan ISO ná maide USB. Féach [Omarchy do Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Ar mheaisíní eile a dtacaítear leo, suiteálann Omarchy ó mhaide USB i chomh beag le cúpla soicind ar na meaisíní nua-aimseartha is tapúla agus gan níos mó ná 30 soicind fiú ar ríomhaire níos sine. Bíonn an tsuiteáil criptithe go hiomlán i gcónaí, agus scriosann suiteáil lándiosca an tiomántán roghnaithe, mar sin déan cinnte cúltaca a dhéanamh sula n-úsáideann tú ceann atá ann cheana!

1. [Íoslódáil ISO Omarchy](https://omarchy.org/) do do mheaisín (féach [cén ISO](#which-iso) thíos).
2. Cuir ar mhaide USB é. Úsáid [Rufus](https://rufus.ie/) ar Windows, [balenaEtcher](https://etcher.balena.io/) ar Mac, nó [caligula](https://github.com/ifd3f/caligula) ar Linux.
3. Múch **Secure Boot** i do shocruithe UEFI (an scáileán firmware ar a dtugann PCanna níos sine an BIOS), ach fág **TPM 2.0** ar siúl. Tacaíonn Omarchy le Secure Boot, ach ní féidir leis an maide USB féin tosú agus é ar siúl fós, mar sin [socraigh suas é](49-security.md#secure-boot) nuair a bheidh Omarchy suiteáilte.
4. Tosaigh ón maide.
5. Freagair na ceisteanna cumraíochta, agus deimhnigh iad mar seo:

   ![Tábla athbhreithnithe an tsuiteálaí de do chuid freagraí, le Tá agus "Ní hea, athraigh é" thíos](images/install-config.webp)

6. Roghnaigh tiomántán do do shuiteáil, agus suigh siar agus féach ar sheó na suiteála ar siúl.

   ![An suiteálaí ag tuairisciú gur suiteáladh Omarchy i 2.51 soicind, le cnaipe Atosaigh Anois](images/install-done.webp)

Anois tá tú réidh le dul i mbun Omarchy!

Nach bhfuil tú réidh le suiteáil? Brúigh `Space` ar scáileán fáilte an tsuiteálaí chun deasc iomlán Omarchy a thriail gan teagmháil a dhéanamh le do dhioscaí. Socraítear crua-earraí agus tiománaithe do mheaisín don seisiún, mar sin is féidir leat Wi-Fi, fuaim, téamaí, agus aipeanna a thástáil i ndáiríre.

### Cén ISO

Tá trí ISO ann, mar sin roghnaigh an ceann do do mheaisín:

- **x86** do PCanna le próiseálaí Intel nó AMD.
- **ARM** do NVIDIA DGX Spark, ríomhairí glúine RTX Spark ó ASUS agus Dell, agus an Raspberry Pi 4.
- **Snapdragon** do ríomhairí glúine le próiseálaí Qualcomm Snapdragon.

I mórthír na Síne, íoslódáil ISOanna eagrán na Síne ó [omarchy.cn](https://omarchy.cn/) ina ionad sin.

### Lándiosca nó déthosú

Cuireann an suiteálaí dhá chineál suiteála ar fáil:

- Glacann **suiteáil lándiosca** seilbh ar an tiomántán ar fad agus scriosann sí é.
- Cuireann **suiteáil spáis shaor** Omarchy sa spás neamhleithdháilte ar thiomántán. Sin mar a dhéanann tú déthosú in éineacht le Windows nó OS eile. Beidh ort BitLocker a mhúchadh in Windows ar dtús. Féach [suiteáil déthosaithe](04-dual-boot-install.md).

### Úsáid méarchlár sreangaithe nó 2.4ghz!

Ní ligfidh an criptiú lándiosca duit an pasfhocal a chur isteach ó mhéarchlár Bluetooth ag am tosaithe, díreach mar nach féidir leat méarchlár Bluetooth a úsáid chun an BIOS a chur isteach ar PC. Beidh méarchlár uait a úsáideann dongle 2.4ghz nó cábla (atá i bhfad níos deise ó thaobh moille de ar aon nós!). Is breá liom féin an [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Ag suiteáil d'úinéir eile

Má tá tú ag socrú meaisín do dhuine eile (ball teaghlaigh, fostaí nua, ceannaitheoir), níor cheart duit na ceisteanna pearsanta a fhreagairt ar a son. Buail `Ctrl + C` ar an gcéad scáileán den suiteálaí (roghnú an mhéarchláir), agus tairgfidh Omarchy an meaisín a ullmhú d'úinéir eile ina ionad sin.

Suiteálann an córas láithreach, ach cuirtear an socrú pearsanta ar fad (leagan amach an mhéarchláir, ainm úsáideora, pasfhocal) ar athlá go dtí go dtosaíonn an meaisín den chéad uair. Tá an tiomántán criptithe fós, agus déantar an pasfhocal a roghnaíonn an t-úinéir nua ar an gcéad tosú sin ina phasfhocal criptithe freisin.

Meaisín a bhí in úsáid agat cheana, is féidir é a thabhairt ar aghaidh gan athsuiteáil freisin. Féach [an ríomhaire a athshocrú](49-security.md).

### Suiteálacha gan duine i láthair

Is féidir leis an ISO suiteáil go hiomlán leis féin freisin, gan méarchlár agus gan draoi, nuair a thugtar a chumraíocht dó ar an dara tiomántán. Sin an bealach chun Omarchy a láimhseáil mar bhuníomhá do VManna agus do mheaisíní flít. Féach [suiteálacha gan duine i láthair](06-unattended-installs.md).

### Criptiú

Níl rogha ann suiteáil gan criptiú. Is é an rogha shábháilte, fhreagrach é d'aon ríomhaire a d'fhéadfaí a chailleadh nó a ghoid. Ní mian leat go mbeadh duine ar bith a bhfuil rochtain aige ar do chrua-earraí in ann do chuid sonraí a fháil!

Do mheaisín a chaithfidh tosú gan aon duine ann chun pasfhocal an diosca a chlóscríobh, cosúil le meaisín cianda nó ceann a thug tú do ghníomhaire, cas air [Logáil isteach gan pasfhocal](49-security.md#passwordless-login) ina ionad sin.

### Cabhair má tá tú i bhfostú

Má théann tú i bhfostú, is gnách go bhfaighidh tú duine éigin atá sásta cabhrú sa chainéal _#omarchy-help_ ar [Discord an phobail](https://omarchy.org/discord).
