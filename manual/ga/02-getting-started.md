# Ag Tosú

Suiteáiltear Omarchy le ISO. Is féidir leat roghnú idir suiteáil lán-diosca, a ghlacann seilbh ar an tiomántán ar fad, nó suiteáil spáis shaor, a chuireann Omarchy sa spás neamhleithdháilte ar thiomántán — sin é an chaoi a ndéanann tú dé-bhútáil taobh le Windows nó córas oibriúcháin eile (féach [suiteáil dé-bhútála](50-dual-boot-install.md) — tabhair faoi deara go mbeidh ort BitLocker a mhúchadh in Windows ar dtús). Cibé bealach, is é criptiú iomlán an réamhshocrú don tsuiteáil, agus glanfaidh an rogha lán-diosca an tiomántán roghnaithe, mar sin déan cinnte cúltaca a dhéanamh sula n-úsáideann tú ceann atá ann cheana!

Ar Mac Apple Silicon, suiteálann tú ó macOS ina ionad sin, gan ISO ná bata USB. Féach [Omarchy le haghaidh Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Íoslódáil ISO Omarchy](https://omarchy.org/) ar dtús, cuir ar bhata USB é (bain úsáid as [Rufus](https://rufus.ie/) ar Windows, [balenaEtcher](https://etcher.balena.io/) ar Mac, nó [caligula](https://github.com/ifd3f/caligula) ar Linux), agus bútáil ón mbata.

Múch **Secure Boot** i do shocruithe UEFI sula mbútálann tú an bata USB, ach fág **TPM 2.0** ar siúl. Is féidir leat [Secure Boot a shocrú](48-security.md#secure-boot) nuair a bheidh Omarchy suiteáilte.

Ansin freagair na ceisteanna cumraíochta, agus deimhnigh iad mar seo:

 ![install-config](images/install-config.webp)

Ansin roghnaigh tiomántán do do shuiteáil, agus suigh siar agus féach ar sheó na suiteála. Is féidir é a dhéanamh i níos lú ná nóiméad ar na meaisíní nua-aimseartha is tapúla, ach níor cheart go dtógfadh sé níos mó ná 5 nóiméad fiú ar ríomhaire níos sine.

 ![install-done](images/install-done.webp)

Anois tá tú réidh le haghaidh Omarchy!

### Bain úsáid as méarchlár sreangaithe nó 2.4ghz!

Ní ligfidh criptiú lán-diosca duit an focal faire a iontráil ó mhéarchlár Bluetooth ag an am tosaithe. Díreach mar nach féidir leat méarchlár Bluetooth a úsáid chun dul isteach sa BIOS ar PC. Beidh méarchlár uait a úsáideann dongle 2.4ghz nó cábla (atá i bhfad níos deise ó thaobh moille de ar aon nós!). Is breá liom féin an [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Suiteáil d'úinéir eile

Má tá meaisín á shocrú agat do dhuine eile — ball teaghlaigh, fostaí nua, ceannaitheoir — níor cheart duit na ceisteanna pearsanta a fhreagairt ar a son. Buail `Ctrl + C` ar an gcéad scáileán den suiteálaí (roghnú an mhéarchláir), agus tairgfidh Omarchy an meaisín a ullmhú d'úinéir eile ina ionad sin. Suiteálann an córas láithreach, ach cuirtear an socrú pearsanta ar fad — leagan amach an mhéarchláir, ainm úsáideora, focal faire — ar athlá go dtí go mbútálann an meaisín den chéad uair. Tá an tiomántán criptithe fós, agus déantar focal faire criptithe freisin den fhocal faire a roghnaíonn an t-úinéir nua ag an gcéad bútáil sin. (Is féidir meaisín a bhí in úsáid agat cheana a thabhairt ar aghaidh gan athshuiteáil freisin — féach [an ríomhaire a athshocrú](48-security.md).)

### Suiteálacha gan duine i láthair

Is féidir leis an ISO suiteáil go hiomlán leis féin freisin — gan méarchlár, gan treoraí — nuair a thugtar a chumraíocht dó ar dhara tiomántán. Sin é an chaoi le caitheamh le Omarchy mar bhuníomhá le haghaidh VMs agus meaisíní flít. Féach [suiteálacha gan duine i láthair](51-unattended-installs.md).

### Criptiú

Suiteáiltear Omarchy le criptiú i gcónaí. Is é an rogha shábháilte, fhreagrach é d'aon ríomhaire a d'fhéadfaí a chailleadh nó a ghoid. Níl tú ag iarraidh go mbeadh duine ar bith a bhfuil rochtain aige ar do chrua-earraí in ann do shonraí a fháil!

Do mheaisín a chaithfidh bútáil gan aon duine ann chun focal faire an diosca a chlóscríobh, cosúil le meaisín cianda nó ceann a thug tú do ghníomhaire, cuir [Logáil isteach gan focal faire](48-security.md#passwordless-login) ar siúl ina ionad sin.

### Teanga

Labhraíonn Omarchy 50 teanga — an tacar céanna le omarchy.org — agus is é an Béarla an réamhshocrú. Chun athrú, oscail roghchlár Omarchy agus téigh go _Setup > Region > Language_, nó rith `omarchy language <code>` i teirminéal (taispeánann `omarchy language list` na cóid). Athraíonn an roghchlár, an deasc, agus fógraí Omarchy féin teanga láithreach, agus leanann gach feidhmchlár a osclaíonn tú ina dhiaidh sin freisin. Athraíonn aipeanna a bhí oscailte cheana nuair a atosaíonn tú iad.

Chun an teanga a choinneáil ach dátaí, amanna, uimhreacha, airgead, aonaid agus méideanna páipéir a scríobh mar a dhéanann réigiún eile (Béarla le dátaí Eorpacha agus clog 24 uair an chloig, abair), roghnaigh réigiún faoi _Setup > Region > Formats_, áit a dtaispeánann gach rogha sampla, nó rith `omarchy region formats <code>` (taispeánann `omarchy region formats list` na cóid). Téann _Same as language_ ar ais go formáidí na teanga féin. Cosúil le hathrú teanga, sroicheann sé na haipeanna a osclaíonn tú ina dhiaidh sin.

Tagann Omarchy in dhá eagrán. Tá scátháin na Síne de chuid Omarchy ag eagrán na Síne, agus aipeanna a oibríonn ar mhórthír na Síne in ionad na cinn atá bactha, lena n-aicearraí méarchláir; is é an t-eagrán domhanda gach rud eile. Roghnaíonn an suiteálaí eagrán na Síne ó chrios ama ar mhórthír na Síne. Chun athrú, roghnaigh _China_ nó _Global_ faoi _Setup > Region > Edition_, nó rith `omarchy region set cn` nó `omarchy region set global`. Cuireann sé aipeanna agus aicearraí méarchláir an eagráin leis agus nuashonraíonn sé an córas óna scátháin láithreach; leanann uirlisí forbróra ar nós npm, pip agus Go tar éis d'atosaigh eile.

### Cabhair má tá tú sáinnithe

Má bhíonn tú sáinnithe, is gnách go bhfaighidh tú duine éigin atá sásta cabhrú sa chainéal _#omarchy-help_ ar [Discord an phobail](https://omarchy.org/discord).
