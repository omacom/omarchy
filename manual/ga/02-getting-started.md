# Ag Tosú

Suiteáiltear Omarchy le ISO. Is féidir leat roghnú idir suiteáil lándiosca, a thógann an tiomántán iomlán, nó suiteáil saorspáis, a chuireann Omarchy sa spás neamhdháilte ar thiomántán — sin é an chaoi a ndéanann tú dúbailttosú in éineacht le Windows nó córas oibriúcháin eile (féach [suiteáil dhúbailttosaithe](50-dual-boot-install.md) — tabhair faoi deara go mbeidh ort BitLocker a mhúchadh in Windows ar dtús). Ar an dá shlí, is criptiú iomlán an réamhshocrú don tsuiteáil, agus glanfaidh an rogha lándiosca an tiomántán roghnaithe, mar sin déan cinnte cúltaca a dhéanamh sula n-úsáideann tú ceann atá ann cheana!

Ar Mac Apple Silicon, suiteálann tú ó macOS ina ionad sin, gan ISO ná bata USB. Féach [Omarchy le haghaidh Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Íoslódáil ISO Omarchy](https://omarchy.org/) ar dtús, cuir ar bhata USB é (úsáid [Rufus](https://rufus.ie/) ar Windows, [balenaEtcher](https://etcher.balena.io/) ar Mac, nó [caligula](https://github.com/ifd3f/caligula) ar Linux), agus tosaigh ón mbata.

_Caithfidh tú Secure Boot agus/nó TPM a mhúchadh sa BIOS. Caithfidh tú iad seo a mhúchadh chun go mbeidh tú in ann Omarchy a shuiteáil. Is scéimeanna slándála de chuid Microsoft iad atá beartaithe do Windows agus do dháiltí Linux atá cleamhnaithe le Microsoft._

Ansin freagair na ceisteanna cumraíochta, agus deimhnigh iad mar seo:

 ![install-config](images/install-config.webp)

Ansin roghnaigh tiomántán do do shuiteáil, agus suigh siar agus féach ar sheó na suiteála ar siúl. Is féidir é a dhéanamh i níos lú ná nóiméad ar na meaisíní nua-aimseartha is tapúla, ach níor cheart go dtógfadh sé níos mó ná 5 nóiméad fiú ar ríomhaire níos sine.

 ![install-done](images/install-done.webp)

Anois tá tú réidh le Omarchy!

### Úsáid méarchlár sreangaithe nó 2.4ghz!

Ní ligfidh an criptiú lándiosca duit an pasfhocal a chur isteach ó mhéarchlár Bluetooth ag an tosú. Díreach mar nach féidir leat méarchlár Bluetooth a úsáid chun dul isteach sa BIOS ar PC. Beidh méarchlár uait a úsáideann dongle 2.4ghz nó cábla (atá i bhfad níos deise ó thaobh moille de ar aon nós!). Is breá liom féin an [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Suiteáil le haghaidh úinéir eile

Má tá meaisín á chur ar bun agat do dhuine eile — ball teaghlaigh, fostaí nua, ceannaitheoir — níor cheart duit na ceisteanna pearsanta a fhreagairt ar a son. Brúigh `Ctrl + C` ar an gcéad scáileán den suiteálaí (roghnú an mhéarchláir), agus molfaidh Omarchy an meaisín a ullmhú d'úinéir eile ina ionad sin. Suiteálann an córas láithreach, ach cuirtear an socrú pearsanta ar fad — leagan amach an mhéarchláir, ainm úsáideora, pasfhocal — siar go dtí go dtosaíonn an meaisín den chéad uair. Tá an tiomántán criptithe de réir réamhshocraithe fós, agus is é an pasfhocal a roghnaíonn an t-úinéir nua ar an gcéad tosú sin an pasfhocal criptithe freisin. (Is féidir meaisín a bhí in úsáid agat cheana a thabhairt ar aghaidh gan athshuiteáil chomh maith — féach [an ríomhaire a athshocrú](48-security.md).)

### Suiteálacha gan duine i láthair

Is féidir leis an ISO suiteáil go hiomlán leis féin chomh maith — gan méarchlár, gan draoi — nuair a thugtar a chumraíocht dó ar dhara tiomántán. Sin é an chaoi le caitheamh le Omarchy mar bhuníomhá do VMs agus do mheaisíní flít. Féach [suiteálacha gan duine i láthair](51-unattended-installs.md).

### Criptiú

Suiteáiltear Omarchy i gcónaí le criptiú. Is é an rogha shábháilte, fhreagrach é d'aon ríomhaire a d'fhéadfaí a chailleadh nó a ghoid. Ní mian leat go mbeadh aon duine a bhfuil rochtain aige ar do chrua-earraí in ann do shonraí a fháil!

Do mheaisín a chaithfidh tosú gan aon duine ann chun pasfhocal an diosca a chlóscríobh, cosúil le meaisín i gcéin nó ceann a thug tú d'agent, cuir [Logáil isteach gan phasfhocal](48-security.md#passwordless-login) ar siúl ina ionad sin.

### Teanga

Labhraíonn Omarchy 50 teanga — an tacar céanna le omarchy.org — agus is é Béarla an réamhshocrú. Chun athrú, oscail roghchlár Omarchy agus téigh go _Socrú > Réigiún > Teanga_, nó rith `omarchy language <code>` i dteirminéal (taispeánann `omarchy language list` na cóid). Athraíonn an roghchlár, an deasc, agus fógraí Omarchy féin teanga láithreach, agus leanann gach feidhmchlár a osclaíonn tú ina dhiaidh sin leis. Aistríonn aipeanna a bhí oscailte cheana a luaithe a atosaíonn tú iad.

Chun an teanga a choinneáil ach dátaí, amanna, uimhreacha, airgead, aonaid agus méideanna páipéir a scríobh mar a dhéanann réigiún eile (Béarla le dátaí Eorpacha agus clog 24 uair an chloig, abair), roghnaigh réigiún faoi _Socrú > Réigiún > Formáidí_, áit a dtaispeánann gach rogha sampla, nó rith `omarchy region formats <code>` (taispeánann `omarchy region formats list` na cóid). Téann _Mar an gcéanna leis an teanga_ ar ais go formáidí na teanga féin. Cosúil le hathrú teanga, sroicheann sé na haipeanna a osclaíonn tú ina dhiaidh sin.

Tagann Omarchy in dhá eagrán. In eagrán na Síne tá scátháin Síne Omarchy, agus aipeanna a oibríonn i mórthír na Síne in ionad na cinn atá blocáilte, lena n-aicearraí; is é an t-eagrán domhanda gach rud eile. Roghnaíonn an suiteálaí eagrán na Síne ó chrios ama i mórthír na Síne. Chun athrú, roghnaigh _An tSín_ nó _Domhanda_ faoi _Socrú > Réigiún > Eagrán_, nó rith `omarchy region set cn` nó `omarchy region set global`. Cuireann sé aipeanna agus aicearraí an eagráin leis agus nuashonraíonn sé an córas óna scátháin láithreach; leanann uirlisí forbróra ar nós npm, pip agus Go tar éis an chéad atosaigh eile agat. Ar Apple Silicon, tagann pacáistí Asahi fós ó GitHub, mar sin ní mór GitHub a bheith sroichte chun nuashonrú a dhéanamh ansin.

### Cabhair má tá tú i sáinn

Má tá tú i sáinn, is gnách go bhfaighidh tú duine éigin atá toilteanach cabhrú sa chainéal _#omarchy-help_ ar [Discord an phobail](https://omarchy.org/discord).
