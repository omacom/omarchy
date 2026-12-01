# Ag Tosú

Suiteáiltear Omarchy ag baint úsáide as ISO. Is féidir leat roghnú idir suiteáil lándiosca, a thógann an tiomántán ar fad ar láimh, nó suiteáil spáis shaoir, a chuireann Omarchy sa spás neamhleithdháilte ar thiomántán — sin é an chaoi a ndéanann tú dúbailt-bhútáil in éineacht le Windows nó córas oibriúcháin eile (féach [suiteáil dúbailt-bhútála](50-dual-boot-install.md) — tabhair faoi deara go mbeidh ort BitLocker a mhúchadh in Windows ar dtús). Ar aon nós, is é an réamhshocrú don tsuiteáil ná criptiú iomlán, agus bainfidh an rogha lándiosca an tiomántán roghnaithe go glan, mar sin déan cinnte cóip chúltaca a dhéanamh roimh thiomántán reatha a úsáid!

Ar Mac Apple Silicon, suiteálann tú ó macOS ina ionad sin, gan ISO ná bata USB. Féach [Omarchy do Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Íoslódáil ISO Omarchy](https://omarchy.org/) ar dtús, cuir ar bhata USB é (bain úsáid as [Rufus](https://rufus.ie/) ar Windows, [balenaEtcher](https://etcher.balena.io/) ar Mac, nó [caligula](https://github.com/ifd3f/caligula) ar Linux), agus bútáil ón mbata.

_Ní mór duit Secure Boot agus/nó TPM a mhúchadh sa BIOS. Ní mór duit iad seo a mhúchadh chun Omarchy a shuiteáil. Is scéimeanna slándála de chuid Microsoft iad atá beartaithe do Windows agus do dháiltí Linux atá cleamhnaithe le Microsoft._

Ansin freagair na ceisteanna cumraíochta, agus deimhnigh iad mar seo:

 ![install-config](images/install-config.webp)

Ansin roghnaigh tiomántán do do shuiteáil, agus suigh siar agus féach ar sheó na suiteála. Is féidir é a dhéanamh i níos lú ná nóiméad ar na meaisíní nua-aimseartha is tapúla, ach níor cheart go dtógfadh sé níos mó ná 5 nóiméad fiú ar ríomhaire níos sine.

 ![install-done](images/install-done.webp)

Anois tá tú réidh le hOmarchy a úsáid!

### Bain úsáid as méarchlár sreangaithe nó 2.4ghz!

Ní ligfidh an criptiú lándiosca duit an pasfhocal a iontráil ó mhéarchlár Bluetooth ag am tosaithe. Díreach mar nach féidir leat méarchlár Bluetooth a úsáid chun an BIOS a iontráil ar PC. Beidh méarchlár uait a úsáideann dongal 2.4ghz nó cábla (rud atá i bhfad níos deise don mhoill ar aon nós!). Is breá liom féin an [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Suiteáil d'úinéir eile

Má tá tú ag socrú meaisín do dhuine eile — ball teaghlaigh, fostaí nua, ceannaitheoir — níor cheart duit na ceisteanna pearsanta a fhreagairt ar a son. Brúigh `Ctrl + C` ar an gcéad scáileán den suiteálaí (roghnú an mhéarchláir), agus tairgfidh Omarchy an meaisín a ullmhú d'úinéir eile ina ionad sin. Suiteáiltear an córas láithreach, ach cuirtear an socrú pearsanta ar fad — leagan amach an mhéarchláir, ainm úsáideora, pasfhocal — ar athló go dtí go mbútálann an meaisín don chéad uair. Tá an tiomántán criptithe fós, agus is é an pasfhocal a roghnaíonn an t-úinéir nua ar an gcéad bhútáil sin an pasfhocal criptiúcháin freisin. (Is féidir meaisín a bhí in úsáid agat cheana a thabhairt ar aghaidh gan athshuiteáil freisin — féach [an ríomhaire a athshocrú](48-security.md).)

### Suiteálacha gan freastal

Is féidir leis an ISO suiteáil go hiomlán leis féin freisin — gan méarchlár, gan draoi — nuair a thugtar a chumraíocht dó ar an dara tiomántán. Sin é an chaoi le déileáil le Omarchy mar bhuníomhá do VMs agus do mheaisíní flíte. Féach [suiteálacha gan freastal](51-unattended-installs.md).

### Criptiú

Suiteáiltear Omarchy le criptiú i gcónaí. Is é an rogha shábháilte, fhreagrach é d'aon ríomhaire a d'fhéadfadh a bheith caillte nó goidte. Níor mhaith leat go mbeadh duine ar bith a bhfuil rochtain aige ar do chrua-earraí in ann do shonraí a fháil!

Do mheaisín a chaithfidh bútáil gan aon duine ann chun pasfhocal an diosca a chlóscríobh, cosúil le meaisín cianda nó ceann a thug tú do ghníomhaire, cas air [Logáil isteach gan phasfhocal](48-security.md#passwordless-login) ina ionad sin.

### Teanga

Labhraíonn Omarchy 50 teanga — an tsraith chéanna le omarchy.org — agus is é Béarla an réamhshocrú. Chun athrú, oscail roghchlár Omarchy agus téigh go _Socrú > Réigiún > Teanga_, nó rith `omarchy language <code>` i teirminéal (`omarchy language list` a thaispeánann na cóid). Athraíonn an roghchlár, an deasc, agus fógraí Omarchy féin teanga láithreach, agus leanann gach feidhmchlár a osclaíonn tú ina dhiaidh sin freisin. Athraíonn aipeanna a bhí oscailte cheana nuair a atosóidh tú iad.

Chun an teanga a choinneáil ach dátaí, amanna, uimhreacha, airgead, aonaid agus méideanna páipéir a scríobh mar a dhéanann réigiún eile (Béarla le dátaí Eorpacha agus clog 24 uair an chloig, abair), roghnaigh réigiún faoi _Socrú > Réigiún > Formáidí_, áit a dtaispeánann gach rogha sampla, nó rith `omarchy region formats <code>` (`omarchy region formats list` a thaispeánann na cóid). Téann _Mar an teanga chéanna_ ar ais go formáidí na teanga féin. Cosúil le hathrú teanga, sroicheann sé na haipeanna a osclaíonn tú ina dhiaidh sin.

Tagann Omarchy in dhá eagrán. Tá scátháin Shíne Omarchy ag eagrán na Síne, agus aipeanna a oibríonn i mórthír na Síne in ionad na cinn atá bactha, lena n-eochracha te; is é an t-eagrán domhanda gach rud eile. Roghnaíonn an suiteálaí eagrán na Síne ó chrios ama i mórthír na Síne. Chun athrú, roghnaigh _An tSín_ nó _Domhanda_ faoi _Socrú > Réigiún > Eagrán_, nó rith `omarchy region set cn` nó `omarchy region set global`. Cuireann sé aipeanna agus eochracha te an eagráin leis agus nuashonraíonn sé an córas óna scátháin láithreach; leanann uirlisí forbróra ar nós npm, pip agus Go tar éis duit atosú an chéad uair eile.

### Cabhair má tá tú i bhfostú

Má théann tú i bhfostú, is gnách go bhfaighidh tú duine éigin atá sásta cabhrú sa chainéal _#omarchy-help_ ar [Discord an phobail](https://omarchy.org/discord).
