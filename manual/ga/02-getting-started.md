# Ag Tosú

Suiteáiltear Omarchy le ISO. Is féidir leat rogha a dhéanamh idir suiteáil lán-diosca, a ghlacann seilbh ar an tiomántán ar fad, nó suiteáil saorspáis, a chuireann Omarchy sa spás neamh-leithdháilte ar thiomántán — sin é an chaoi a ndéanann tú dé-bhútáil in éineacht le Windows nó córas oibriúcháin eile (féach [suiteáil dé-bhútála](50-dual-boot-install.md) — tabhair faoi deara go mbeidh ort BitLocker a mhúchadh in Windows ar dtús). Cibé slí, is criptiú iomlán an réamhshocrú don tsuiteáil, agus scriosfaidh an rogha lán-diosca an tiomántán roghnaithe, mar sin bí cinnte cúltaca a dhéanamh sula n-úsáideann tú ceann atá ann cheana!

Ar Mac le Apple Silicon, suiteálann tú ó macOS ina áit sin, gan ISO ná bata USB. Féach [Omarchy le haghaidh Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Íoslódáil ISO Omarchy](https://omarchy.org/) ar dtús, cuir ar bhata USB é (úsáid [Rufus](https://rufus.ie/) ar Windows, [balenaEtcher](https://etcher.balena.io/) ar Mac, nó [caligula](https://github.com/ifd3f/caligula) ar Linux), agus bútáil ón mbata.

_Ní mór duit Secure Boot agus/nó TPM a mhúchadh sa BIOS. Caithfidh tú iad seo a mhúchadh chun go mbeidh tú in ann Omarchy a shuiteáil. Is scéimeanna slándála Microsoft iad atá ceaptha le haghaidh Windows agus dáiltí Linux atá cleamhnaithe le Microsoft._

Ansin freagair na ceisteanna cumraíochta, agus deimhnigh iad mar seo:

 ![install-config](images/install-config.webp)

Ansin roghnaigh tiomántán le haghaidh do shuiteála, agus suigh siar agus féach ar sheó na suiteála. Is féidir é a dhéanamh i níos lú ná nóiméad ar na meaisíní nua-aimseartha is tapúla, ach níor cheart go dtógfadh sé níos mó ná 5 nóiméad fiú ar ríomhaire níos sine.

 ![install-done](images/install-done.webp)

Anois tá tú réidh le Omarchy!

### Bain úsáid as méarchlár sreangaithe nó 2.4ghz!

Ní ligfidh an criptiú lán-diosca duit an pasfhocal a chur isteach ó mhéarchlár Bluetooth ag an am tosaithe. Díreach mar nach féidir leat méarchlár Bluetooth a úsáid chun dul isteach sa BIOS ar PC. Beidh méarchlár uait a úsáideann dongaile 2.4ghz nó cábla (atá i bhfad níos deise ó thaobh na moille de ar aon nós!). Is breá liom féin an [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Suiteáil d'úinéir eile

Más meaisín atá á chur ar bun agat do dhuine eile — ball teaghlaigh, fostaí nua, ceannaitheoir — níor cheart duit a bheith ag freagairt na gceisteanna pearsanta ar a son. Brúigh `Ctrl + C` ar an gcéad scáileán den suiteálaí (roghnú an mhéarchláir), agus molfaidh Omarchy an meaisín a ullmhú d'úinéir eile ina áit sin. Suiteálann an córas ar an bpointe, ach cuirtear an socrú pearsanta ar fad — leagan amach an mhéarchláir, ainm úsáideora, pasfhocal — siar go dtí go mbútálann an meaisín den chéad uair. Tá an tiomántán criptithe de réir réamhshocruithe fós, agus is é an pasfhocal a roghnaíonn an t-úinéir nua ar an gcéad bhútáil sin an pasfhocal criptithe freisin. (Is féidir meaisín a bhfuil tú á úsáid cheana a thabhairt ar láimh gan athshuiteáil freisin — féach [an ríomhaire a athshocrú](48-security.md).)

### Suiteálacha gan duine i láthair

Is féidir leis an ISO suiteáil leis féin go hiomlán freisin — gan méarchlár, gan draoi — nuair a thugtar a chumraíocht dó ar an dara tiomántán. Sin é an chaoi le caitheamh le Omarchy mar bhuníomhá le haghaidh VM agus meaisíní cabhlaigh. Féach [suiteálacha gan duine i láthair](51-unattended-installs.md).

### Criptiú

Suiteáiltear Omarchy le criptiú i gcónaí. Is é an rogha shábháilte, fhreagrach é d'aon ríomhaire a d'fhéadfaí a chailleadh nó a ghoid. Ní mian leat go mbeadh aon duine a bhfuil rochtain aige ar do chrua-earraí in ann do shonraí a fháil!

Le haghaidh meaisín a chaithfidh bútáil gan aon duine ann chun pasfhocal an diosca a chlóscríobh, cosúil le meaisín cianda nó ceann a thug tú do ghníomhaire, cas air [logáil isteach gan phasfhocal](48-security.md#passwordless-login) ina áit sin.

### Teanga

Labhraíonn Omarchy 50 teanga — an tacar céanna le omarchy.org — agus is é Béarla an réamhshocrú. Chun athrú, oscail roghchlár Omarchy agus téigh go _Socrú > Réigiún > Teanga_, nó rith `omarchy language <code>` i gcríochfort (`omarchy language list` a thaispeánann na cóid). Athraíonn an roghchlár, an deasc, agus fógraí Omarchy féin teanga láithreach, agus leanann gach feidhmchlár a osclaíonn tú ina dhiaidh sin iad freisin. Athraíonn feidhmchláir a bhí oscailte cheana nuair a atosaíonn tú iad.

Chun an teanga a choinneáil ach dátaí, amanna, uimhreacha, airgead, aonaid agus méideanna páipéir a scríobh mar a dhéanann réigiún eile iad (Béarla le dátaí Eorpacha agus clog 24 uair an chloig, abair), roghnaigh réigiún faoi _Socrú > Réigiún > Formáidí_, áit a dtaispeánann gach rogha sampla, nó rith `omarchy region formats <code>` (`omarchy region formats list` a thaispeánann na cóid). Téann _Mar an teanga chéanna_ ar ais go formáidí na teanga féin. Cosúil le hathrú teanga, sroicheann sé na feidhmchláir a osclaíonn tú ina dhiaidh sin.

Tagann Omarchy in dhá eagrán. In eagrán na Síne tá scátháin Síneacha Omarchy, agus feidhmchláir a oibríonn i mórthír na Síne in áit na cinn atá bactha, lena n-aicearraí méarchláir; is é an t-eagrán domhanda gach rud eile. Roghnaíonn an suiteálaí eagrán na Síne ó chrios ama i mórthír na Síne. Chun athrú, roghnaigh _An tSín_ nó _Domhanda_ faoi _Socrú > Réigiún > Eagrán_, nó rith `omarchy region set cn` nó `omarchy region set global`. Cuireann sé feidhmchláir agus aicearraí méarchláir an eagráin leis agus nuashonraíonn sé an córas óna scátháin ar an bpointe; leanann uirlisí forbróra ar nós npm, pip agus Go tar éis d'atosaighse eile.

### Cabhair má tá tú sáite

Má théann tú i bhfostú, is féidir leat duine a fháil de ghnáth atá toilteanach cabhrú leat sa chainéal _#omarchy-help_ ar [Discord an phobail](https://omarchy.org/discord).
