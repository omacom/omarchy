# Omarchy a Shuiteáil

Ar Mac Apple Silicon, suiteálann tú ó macOS ina ionad sin, gan ISO ná bata USB. Féach [Omarchy do Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Ar mheaisíní eile a dtacaítear leo, suiteálann Omarchy ó bhata USB i níos lú ná nóiméad ar na meaisíní nua-aimseartha is tapúla agus i 5 nóiméad ar a mhéad fiú ar ríomhaire níos sine. Bíonn an tsuiteáil criptithe go hiomlán i gcónaí, agus scriosann suiteáil lándiosca an tiomántán roghnaithe, mar sin déan cinnte cúltaca a dhéanamh sula n-úsáideann tú ceann atá ann cheana!

1. [Íoslódáil ISO Omarchy](https://omarchy.org/) do do mheaisín (féach [cén ISO](#which-iso) thíos).
2. Cuir ar bhata USB é. Úsáid [Rufus](https://rufus.ie/) ar Windows, [balenaEtcher](https://etcher.balena.io/) ar Mac, nó [caligula](https://github.com/ifd3f/caligula) ar Linux.
3. Múch **Secure Boot** i do shocruithe UEFI (an scáileán firmware ar a dtugann ríomhairí níos sine an BIOS), ach fág **TPM 2.0** ar siúl. Tacaíonn Omarchy le Secure Boot, ach ní féidir leis an mbata USB féin tosú agus é ar siúl fós, mar sin [socraíonn tú suas é](49-security.md#secure-boot) nuair a bhíonn Omarchy suiteáilte.
4. Tosaigh ón mbata.
5. Freagair na ceisteanna cumraíochta, agus deimhnigh iad mar seo:

![Tábla athbhreithnithe an tsuiteálaí de do chuid freagraí, le Tá agus "Ní hea, athraigh é" thíos](images/install-config.webp)

6. Roghnaigh tiomántán do do shuiteáil, agus suigh siar agus féach ar sheó na suiteála ar siúl.

![An tsuiteálaí ag tuairisciú gur suiteáladh Omarchy i 2.51 soicind, le cnaipe Atosaigh Anois](images/install-done.webp)

Anois tá tú réidh le dul i mbun Omarchy!

Níl tú réidh le suiteáil fós? Brúigh `Space` ar scáileán fáilte an tsuiteálaí chun deasc iomlán Omarchy a thriail gan teagmháil a dhéanamh le do dhioscaí. Socraítear crua-earraí agus tiománaithe do mheaisín don seisiún, ionas gur féidir leat Wi-Fi, fuaim, téamaí agus aipeanna a thástáil i ndáiríre.

### Cén ISO

Tá trí ISO ann, mar sin roghnaigh an ceann do do mheaisín:

- **x86** do ríomhairí le próiseálaí Intel nó AMD.
- **ARM** do NVIDIA DGX Spark, ríomhairí glúine RTX Spark ó ASUS agus Dell, agus an Raspberry Pi 4.
- **Snapdragon** do ríomhairí glúine le próiseálaí Qualcomm Snapdragon.

Ar mhórthír na Síne, íoslódáil ISOanna eagrán na Síne ó [omarchy.cn](https://omarchy.cn/) ina ionad sin.

### Diosca iomlán nó tosú déach

Cuireann an tsuiteálaí dhá chineál suiteála ar fáil:

- Glacann **suiteáil lándiosca** seilbh ar an tiomántán ar fad agus scriosann sí é.
- Cuireann **suiteáil saorspáis** Omarchy sa spás neamhleithdháilte ar thiomántán. Sin mar a thosaíonn tú go déach in éineacht le Windows nó OS eile. Beidh ort BitLocker a mhúchadh i Windows ar dtús. Féach [suiteáil tosaithe déach](04-dual-boot-install.md).

### Úsáid méarchlár sreangaithe nó 2.4ghz!

Ní ligfidh an criptiú lándiosca duit an pasfhocal a iontráil ó mhéarchlár Bluetooth ag an tosú, díreach mar nach féidir leat méarchlár Bluetooth a úsáid chun dul isteach sa BIOS ar ríomhaire. Beidh méarchlár uait a úsáideann dongal 2.4ghz nó cábla (rud atá i bhfad níos deise ó thaobh moille de ar aon nós!). Is breá liom féin an [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Suiteáil d'úinéir eile

Má tá meaisín á shocrú agat do dhuine eile (ball teaghlaigh, fostaí nua, ceannaitheoir), níor cheart duit na ceisteanna pearsanta a fhreagairt ar a shon. Brúigh `Ctrl + C` ar an gcéad scáileán ar fad den tsuiteálaí (roghnú an mhéarchláir), agus tairgfidh Omarchy an meaisín a ullmhú d'úinéir eile ina ionad sin.

Suiteálann an córas ar an toirt, ach cuirtear an socrú pearsanta ar fad (leagan amach an mhéarchláir, ainm úsáideora, pasfhocal) ar athló go dtí go dtosaíonn an meaisín den chéad uair. Bíonn an tiomántán criptithe fós, agus éiríonn an pasfhocal a roghnaíonn an t-úinéir nua ar an gcéad tosú sin ina phasfhocal criptithe freisin.

Is féidir meaisín a bhí in úsáid agat cheana a thabhairt ar aghaidh gan athshuiteáil freisin. Féach [an ríomhaire a athshocrú](49-security.md).

### Suiteálacha gan duine i láthair

Is féidir leis an ISO suiteáil go hiomlán leis féin freisin, gan méarchlár agus gan treoraí, nuair a thugtar a chumraíocht dó ar thiomántán eile. Sin an bealach le caitheamh le Omarchy mar bhuníomhá do VManna agus do mheaisíní flít. Féach [suiteálacha gan duine i láthair](06-unattended-installs.md).

### Criptiú

Níl aon rogha ann suiteáil gan criptiú. Is é an rogha shábháilte, fhreagrach é d'aon ríomhaire a d'fhéadfaí a chailleadh nó a ghoid. Ní mian leat go mbeadh aon duine a bhfuil rochtain aige ar do chrua-earraí in ann do chuid sonraí a fháil!

Do mheaisín a chaithfidh tosú gan aon duine ann chun pasfhocal an diosca a chlóscríobh, cosúil le meaisín cianda nó ceann a thug tú d'agent, cuir [Logáil isteach gan pasfhocal](49-security.md#passwordless-login) ar siúl ina ionad sin.

### Teanga

Labhraíonn Omarchy 50 teanga, an tacar céanna le omarchy.org, agus is é Béarla an réamhshocrú. Chun athrú, oscail roghchlár Omarchy agus téigh go _Socrú > Réigiún > Teanga_, nó rith `omarchy language <code>` i teirminéal (taispeánann `omarchy language list` na cóid). Athraíonn an roghchlár, an deasc, agus fógraí Omarchy féin teanga láithreach, agus leanann gach aip a osclaíonn tú ina dhiaidh sin iad freisin. Athraíonn aipeanna a bhí oscailte cheana nuair a atosaíonn tú iad.

![Roghchlár Omarchy ag aistriú idir Béarla, Catalóinis, Gréigis, Polainnis, agus Siolóinis](images/language-menu.webp)

Chun an teanga a choinneáil ach dátaí, amanna, uimhreacha, airgead, aonaid agus méideanna páipéir a scríobh mar a dhéanann réigiún eile (Béarla le dátaí Eorpacha agus clog 24 uair an chloig, abair), roghnaigh réigiún faoi _Socrú > Réigiún > Formáidí_, áit a dtaispeánann gach rogha sampla, nó rith `omarchy region formats <code>` (taispeánann `omarchy region formats list` na cóid). Tugann _Mar an gcéanna leis an teanga_ ar ais thú go formáidí na teanga féin. Cosúil le hathrú teanga, sroicheann sé na haipeanna a osclaíonn tú ina dhiaidh sin.

Tagann Omarchy in dhá eagrán. Tá scátháin Síne Omarchy ag eagrán na Síne (na freastalaithe óna n-íoslódálann nuashonruithe), agus aipeanna a oibríonn ar mhórthír na Síne in ionad cinn a bhfuil cosc orthu, lena hotkeys. Is é an t-eagrán domhanda gach rud eile. Roghnaíonn an tsuiteálaí eagrán na Síne ó chrios ama ar mhórthír na Síne.

Chun athrú, roghnaigh _An tSín_ nó _Domhanda_ faoi _Socrú > Réigiún > Eagrán_, nó rith `omarchy region set cn` nó `omarchy region set global`. Cuireann sé aipeanna agus hotkeys an eagráin leis agus nuashonraíonn sé an córas óna scátháin ar an toirt; leanann uirlisí forbróra ar nós npm, pip agus Go ina dhiaidh sin tar éis d'atosaigh eile.

### Cabhair má tá tú i bhfostú

Má théann tú i bhfostú, is gnách go bhfaighidh tú duine éigin sásta cabhrú sa chainéal _#omarchy-help_ ar [Discord an phobail](https://omarchy.org/discord).
