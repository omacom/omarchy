# Ag Tosú

Suiteáiltear Omarchy ag baint úsáide as ISO. Is féidir leat roghnú idir suiteáil lán-diosca, a ghlacann seilbh ar an tiomántán ar fad, nó suiteáil spáis saor, a chuireann Omarchy sa spás neamhdháilte ar thiomántán — sin é an chaoi a ndéanann tú dé-thosaithe taobh le Windows nó OS eile (féach [suiteáil dé-thosaithe](50-dual-boot-install.md) — tabhair faoi deara go mbeidh ort BitLocker a mhúchadh in Windows ar dtús). Ar an dá bhealach, is criptiú iomlán an réamhshocrú don tsuiteáil, agus glanfaidh an rogha lán-diosca an tiomántán roghnaithe, mar sin déan cinnte cóip chúltaca a dhéanamh sula n-úsáideann tú ceann atá ann cheana!

Ar Mac Apple Silicon, suiteálann tú ó macOS ina ionad sin, gan ISO ná maide USB ar bith. Féach [Omarchy le haghaidh Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Íoslódáil ISO Omarchy](https://omarchy.org/) ar dtús, cuir ar mhaide USB é (bain úsáid as [Rufus](https://rufus.ie/) ar Windows, [balenaEtcher](https://etcher.balena.io/) ar Mac, nó [caligula](https://github.com/ifd3f/caligula) ar Linux), agus tosaigh ón maide.

_Caithfidh tú Secure Boot agus/nó TPM a mhúchadh sa BIOS. Caithfidh tú iad seo a mhúchadh chun go mbeidh tú in ann Omarchy a shuiteáil. Is scéimeanna slándála Microsoft iad atá beartaithe do Windows agus do dháiltí Linux atá cleamhnaithe le Microsoft._

Ansin freagair na ceisteanna cumraíochta, agus deimhnigh iad mar seo:

 ![install-config](images/install-config.webp)

Ansin roghnaigh tiomántán do do shuiteáil, agus suigh siar agus féach ar sheó na suiteála. Is féidir é a dhéanamh i níos lú ná nóiméad ar na meaisíní nua-aimseartha is tapúla, ach níor cheart go dtógfadh sé níos mó ná 5 nóiméad fiú ar ríomhaire níos sine.

 ![install-done](images/install-done.webp)

Anois tá tú réidh le Omarchy!

### Úsáid méarchlár sreangaithe nó 2.4ghz!

Ní ligfidh an criptiú lán-diosca duit an pasfhocal a iontráil ó mhéarchlár Bluetooth ag an am tosaithe. Díreach mar nach féidir leat méarchlár Bluetooth a úsáid chun dul isteach sa BIOS ar PC. Beidh méarchlár uait a úsáideann dongle 2.4ghz nó cábla (rud atá i bhfad níos deise ó thaobh moille de ar aon nós!). Is breá liom féin an [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Ag suiteáil d'úinéir eile

Má tá tú ag socrú meaisín do dhuine eile — ball teaghlaigh, fostaí nua, ceannaitheoir — níor cheart duit a bheith ag freagairt na gceisteanna pearsanta ar a son. Buail `Ctrl + C` ar an gcéad scáileán den suiteálaí (roghnú an mhéarchláir), agus tairgfidh Omarchy an meaisín a ullmhú d'úinéir eile ina ionad sin. Suiteálann an córas láithreach, ach cuirtear an socrú pearsanta ar fad — leagan amach an mhéarchláir, ainm úsáideora, pasfhocal — siar go dtí go dtosaíonn an meaisín den chéad uair. Tá an tiomántán criptithe de réir réamhshocruithe fós, agus déantar an pasfhocal a roghnaíonn an t-úinéir nua ar an gcéad am tosaithe sin ina phasfhocal criptithe freisin. (Is féidir meaisín atá in úsáid agat cheana a thabhairt ar aghaidh gan athsuiteáil freisin — féach [an ríomhaire a athshocrú](48-security.md).)

### Suiteálacha gan duine i láthair

Is féidir leis an ISO suiteáil go hiomlán leis féin freisin — gan méarchlár, gan treoraí — nuair a thugtar a chumraíocht dó ar an dara tiomántán. Sin é an chaoi le caitheamh le Omarchy mar bhuníomhá le haghaidh VMs agus meaisíní flít. Féach [suiteálacha gan duine i láthair](51-unattended-installs.md).

### Criptiú

Suiteáiltear Omarchy le criptiú i gcónaí. Is é an rogha shábháilte, fhreagrach é d'aon ríomhaire a d'fhéadfaí a chailleadh nó a ghoid. Níor mhaith leat go mbeadh duine ar bith a bhfuil rochtain aige ar do chrua-earraí in ann do shonraí a fháil!

I gcás meaisín a chaithfidh tosú gan duine ar bith ann chun pasfhocal an diosca a chlóscríobh, cosúil le meaisín cianda nó ceann atá tugtha agat do agent, cuir [logáil isteach gan phasfhocal](48-security.md#passwordless-login) ar siúl ina ionad sin.

### Teanga

Labhraíonn Omarchy 50 teanga — an tacar céanna le omarchy.org — agus is é an Béarla an réamhshocrú. Chun athrú, oscail roghchlár Omarchy agus téigh go _Setup > Region > Language_, nó rith `omarchy language <code>` i dteirminéal (taispeánann `omarchy language list` na cóid). Athraíonn an roghchlár, an deasc, agus fógraí Omarchy féin teanga láithreach, agus leanann gach feidhmchlár a osclaíonn tú ina dhiaidh sin é freisin. Athraíonn feidhmchláir a bhí oscailte cheana a luaithe a aththosaíonn tú iad.

Chun an teanga a choinneáil ach dátaí, amanna, uimhreacha, airgead, aonaid agus méideanna páipéir a scríobh mar a dhéanann réigiún eile (Béarla le dátaí Eorpacha agus clog 24 uair an chloig, abair), roghnaigh réigiún faoi _Setup > Region > Formats_, áit a dtaispeánann gach rogha sampla, nó rith `omarchy region formats <code>` (`omarchy region formats list` a thaispeánann na cóid). Téann _Same as language_ ar ais go formáidí na teanga féin. Cosúil le hathrú teanga, sroicheann sé na haipeanna a osclaíonn tú ina dhiaidh sin.

Tagann Omarchy in dhá eagrán. Tá scátháin Síneacha Omarchy san eagrán China, agus aipeanna a oibríonn i mórthír na Síne in ionad na cinn atá blocáilte, lena n-eochracha te; is é an t-eagrán domhanda gach rud eile. Roghnaíonn an suiteálaí eagrán China ó chrios ama i mórthír na Síne. Chun athrú, roghnaigh _China_ nó _Global_ faoi _Setup > Region > Edition_, nó rith `omarchy region set cn` nó `omarchy region set global`. Cuireann sé aipeanna agus eochracha te an eagráin leis agus nuashonraíonn sé an córas óna scátháin láithreach; leanann uirlisí forbróra cosúil le npm, pip agus Go tar éis an chéad aththosaithe eile agat. Ar mheaisíní ARM, leanann pacáistí córais ag teacht ó na scátháin dhomhanda, ó tharla nach n-iompraíonn scátháin na Síne ach pacáistí x86 go dtí seo.

### Cabhair má tá tú i bhfostú

Má théann tú i bhfostú, is gnách go bhfaighidh tú duine éigin atá sásta cabhrú sa chainéal _#omarchy-help_ ar [Discord an phobail](https://omarchy.org/discord).
