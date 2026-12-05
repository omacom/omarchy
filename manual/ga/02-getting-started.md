# Tosú

Suiteáiltear Omarchy le ISO. Is féidir leat roghnú idir suiteáil lándiosca, a ghlacann an tiomántán ar fad, nó suiteáil spás-saor, a chuireann Omarchy sa spás neamhdháilte ar thiomántán — sin é an bealach chun tosú déach le Windows nó córas oibriúcháin eile taobh leis (féach [suiteáil tosú déach](50-dual-boot-install.md) — tabhair faoi deara go mbeidh ort BitLocker a mhúchadh i Windows ar dtús). Ar aon nós, bíonn an tsuiteáil criptithe go hiomlán i gcónaí, agus glanfaidh an rogha lándiosca an tiomántán roghnaithe, mar sin déan cúltaca sula n-úsáidfidh tú ceann atá ann cheana!

Ar Mac Apple Silicon, suiteálann tú ó macOS ina ionad sin, gan ISO ná maide USB. Féach [Omarchy do Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Íoslódáil ISO Omarchy](https://omarchy.org/) ar dtús, cuir ar mhaide USB é (úsáid [Rufus](https://rufus.ie/) ar Windows, [balenaEtcher](https://etcher.balena.io/) ar Mac, nó [caligula](https://github.com/ifd3f/caligula) ar Linux), agus tosú ón maide.

Tá trí ISO ann, mar sin roghnaigh an ceann do do mheaisín:

- **x86** do ríomhairí pearsanta le próiseálaí Intel nó AMD.
- **ARM** do NVIDIA DGX Spark, ríomhairí glúine RTX Spark ó ASUS agus Dell, agus an Raspberry Pi 4.
- **Snapdragon** do ríomhairí glúine le próiseálaí Qualcomm Snapdragon.

Ar mhórthír na Síne, íoslódáil ISOanna eagrán na Síne ó [omarchy.cn](https://omarchy.cn/) ina ionad sin.

Tacaíonn Omarchy le Secure Boot, agus [socraíonn tú é](48-security.md#secure-boot) nuair atá Omarchy suiteáilte. Ní féidir leis an maide USB féin tosú leis ar siúl fós, mar sin múch **Secure Boot** i do shocruithe UEFI sula dtosóidh tú an maide, ach fág **TPM 2.0** ar siúl.

Nach bhfuil tú réidh le suiteáil? Brúigh `Space` ar scáileán fáilte an tsuiteálaí chun an deasc iomlán Omarchy a thriail gan teagmháil a dhéanamh le do dhioscaí. Socraítear crua-earraí agus tiománaithe do mheaisín don seisiún, ionas gur féidir leat Wi-Fi, fuaim, téamaí agus aipeanna a thástáil i ndáiríre.

Ansin freagair na ceisteanna cumraíochta, agus deimhnigh iad mar seo:

 ![install-config](images/install-config.webp)

Ansin roghnaigh tiomántán do do shuiteáil, agus suigh siar agus féach ar sheó na suiteála ag dul ar aghaidh. Is féidir é a dhéanamh i níos lú ná nóiméad ar na meaisíní nua-aimseartha is tapúla, ach níor chóir go dtógfadh sé níos mó ná 5 nóiméad fiú ar ríomhaire níos sine.

 ![install-done](images/install-done.webp)

Tá tú réidh anois le Omarchy!

### Úsáid méarchlár sreangaithe nó 2.4ghz!

Ní ligfidh an criptiú lándiosca duit an pasfhocal a chur isteach ó mhéarchlár Bluetooth ag an am tosaithe. Díreach mar nach féidir leat méarchlár Bluetooth a úsáid chun an BIOS a oscailt ar ríomhaire pearsanta. Beidh méarchlár uait a úsáideann dongle 2.4ghz nó cábla (atá i bhfad níos deise maidir le moill ar aon nós!). Is breá liom féin an [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Suiteáil d'úinéir eile

Má tá tú ag socrú meaisín do dhuine eile — ball teaghlaigh, fostaí nua, ceannaitheoir — níor chóir duit na ceisteanna pearsanta a fhreagairt ar a son. Buail `Ctrl + C` ar an gcéad scáileán den tsuiteálaí (roghnú an mhéarchláir), agus tairgfidh Omarchy an meaisín a ullmhú d'úinéir eile ina ionad sin. Suiteálann an córas láithreach, ach cuirtear an socrú pearsanta ar fad — leagan amach an mhéarchláir, ainm úsáideora, pasfhocal — siar go dtí go dtosaíonn an meaisín den chéad uair. Tá an tiomántán criptithe fós, agus déantar an pasfhocal a roghnaíonn an t-úinéir nua ar an gcéad tosú sin ina phasfhocal criptithe freisin. (Is féidir meaisín a bhí á úsáid agat cheana a thabhairt ar aghaidh gan athshuiteáil freisin — féach [athshocrú an ríomhaire](48-security.md).)

### Suiteálacha gan duine i láthair

Is féidir leis an ISO suiteáil go hiomlán dá bhféin freisin — gan méarchlár, gan draoi — nuair a thugtar a chumraíocht dó ar an dara tiomántán. Sin é an bealach chun Omarchy a láimhseáil mar bhuníomhá do VMs agus meaisíní flít. Féach [suiteálacha gan duine i láthair](51-unattended-installs.md).

### Criptiú

Suiteáiltear Omarchy le criptiú i gcónaí. Is é an rogha shábháilte, fhreagrach é d'aon ríomhaire a d'fhéadfaí a chailleadh nó a ghoid. Ní mian leat go bhféadfadh aon duine a bhfuil rochtain aige ar do chrua-earraí do chuid sonraí a fháil!

Do mheaisín a chaithfidh tosú gan aon duine ann chun pasfhocal an diosca a chlóscríobh, cosúil le meaisín cianda nó ceann a thug tú d'agent, cas [Logáil isteach gan pasfhocal](48-security.md#passwordless-login) air ina ionad sin.

### Teanga

Labhraíonn Omarchy 50 teanga — an tsraith chéanna le omarchy.org — agus is é Béarla an réamhshocrú. Chun athrú, oscail roghchlár Omarchy agus téigh go _Socrú > Réigiún > Teanga_, nó rith `omarchy language <code>` i teirméinal (taispeánann `omarchy language list` na cóid). Athraíonn an roghchlár, an deasc, agus fógraí Omarchy féin teanga láithreach, agus leanann gach feidhmchlár a osclóidh tú ina dhiaidh sin astu freisin. Athraíonn aipeanna a bhí oscailte cheana nuair a atosaíonn tú iad.

Chun an teanga a choinneáil ach dátaí, amanna, uimhreacha, airgead, aonaid agus méideanna páipéir a scríobh mar a dhéanann réigiún eile (Béarla le dátaí Eorpacha agus clog 24 uair an chloig, abair), roghnaigh réigiún faoi _Socrú > Réigiún > Formáidí_, áit a dtaispeánann gach rogha sampla, nó rith `omarchy region formats <code>` (taispeánann `omarchy region formats list` na cóid). Téann _Mar an gcéanna leis an teanga_ ar ais go formáidí na teanga féin. Cosúil le hathrú teanga, sroicheann sé na haipeanna a osclóidh tú ina dhiaidh sin.

Tagann Omarchy in dhá eagrán. Tá scátháin Síne Omarchy ag eagrán na Síne, agus aipeanna a oibríonn ar mhórthír na Síne in ionad na cinn atá bactha, lena aicearraí méarchláir; is é an t-eagrán domhanda gach rud eile. Roghnaíonn an tsuiteálaí eagrán na Síne ó chrios ama mhórthír na Síne. Chun athrú, roghnaigh _An tSín_ nó _Domhanda_ faoi _Socrú > Réigiún > Eagrán_, nó rith `omarchy region set cn` nó `omarchy region set global`. Cuireann sé aipeanna agus aicearraí méarchláir an eagráin leis agus nuashonraíonn sé an córas óna scátháin láithreach; leanann uirlisí forbróra ar nós npm, pip agus Go ar aghaidh tar éis duit atosaú an chéad uair eile.

### Cabhair má tá tú sáinnithe

Má théann tú i bhfostú, is gnách go bhfaighidh tú duine éigin toilteanach cabhrú sa chainéal _#omarchy-help_ ar [Discord an phobail](https://omarchy.org/discord).
