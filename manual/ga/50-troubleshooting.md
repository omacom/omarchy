# Fabhtcheartú

Tá an chaibidil seo ann nuair a bhíonn rud éigin briste. Aimsigh do shiomptóm thíos. Le haghaidh ceisteanna "conas a dhéanaim...", féach [an FAQ](51-faq.md).

Mura bhfuil d'fhadhb anseo, rith `omarchy debug` i gcríochfort. Roghnaigh _Uaslódáil an loga_ agus roinn an nasc in #omarchy-help ar [Discord](https://omarchy.org/discord). Má tá tú as líne, roghnaigh _Sábháil san eolaire reatha_ agus roinn an loga nuair a bheidh tú ar ais ar líne.

## Suiteáil agus tosú

### Ní thosóidh an maide USB

Múch **Secure Boot** i do shocruithe UEFI (scáileán socraithe an firmware, ar a dtugtar an BIOS freisin) sula dtosaíonn tú an maide, ach fág **TPM 2.0** casta air. Ní féidir leis an suiteálaí tosú agus Secure Boot casta air. [Socraíonn tú Secure Boot suas](49-security.md#secure-boot) arís nuair a bheidh Omarchy suiteáilte. Féach [Omarchy a shuiteáil](02-getting-started.md).

### Ní féidir liom pasfhocal an diosca a chlóscríobh ag an tosú

Is dócha go bhfuil tú ar mhéarchlár Bluetooth. Ní féidir pasfhocal an diosca a iontráil ó cheann ag an tosú, díreach mar nach féidir leat méarchlár Bluetooth a úsáid chun an BIOS a iontráil ar PC. Bain úsáid as méarchlár le cábla nó le dongle 2.4GHz. Féach [Omarchy a shuiteáil](02-getting-started.md).

### Tá Windows imithe ón roghchlár tosaithe

Rith `omarchy boot backend` chun a fheiceáil cén bootloader atá agat. Le `systemd-boot`, coinnigh `Space` síos agus an ríomhaire ag tosú chun an roghchlár a thaispeáint, agus mura bhfuil Windows liostaithe, roghnaigh Windows Boot Manager ó roghchlár tosaithe do ríomhaire féin ina ionad sin. Le `limine`, rith `limine-scan` chun Windows a chur leis. Féach [tosú déach](04-dual-boot-install.md#choosing-your-os-at-boot).

### Iarrann Windows eochair athshlánaithe BitLocker

Tarlaíonn sé sin nuair a thosaítear Windows le BitLocker ó roghchlár tosaithe Omarchy. Tosaigh é ó roghchlár tosaithe do ríomhaire féin ina ionad sin. Féach [tosú déach](04-dual-boot-install.md#turning-bitlocker-back-on).

### Teipeann ar shocrú Secure Boot nó tuairiscíonn sé earráid

Féach [an tábla fabhtcheartaithe Secure Boot](49-security.md#troubleshooting).

## Nuashonruithe

### Bhris nuashonrú mo chóras

Dírollaigh ar ais chuig an seat a tógadh díreach roimh an nuashonrú: féach [seataí córais](48-system-snapshots.md). Mura réitíonn sé sin é, rith `omarchy debug`, roghnaigh _Uaslódáil an loga_, agus roinn an nasc in #omarchy-help ar [Discord](https://omarchy.org/discord). Mar rogha dheireanach, cuireann `omarchy reinstall` gach pacáiste agus cumraíocht réamhshocraithe ar ais, agus forscríobhann sé do chuid athruithe cumraíochta féin. Féach [athshocrú chuig na réamhshocruithe](44-dotfiles.md#resetting-to-the-defaults).

## Logáil isteach

### Diúltaítear do mo phasfhocal ag logáil isteach nó sudo

Is dócha gur chlóscríobh tú mícheart é deich n-uaire agus gur glasáladh amach tú. Glanann an glasáil amach as féin tar éis dhá nóiméad.

Má tá cuntas riarthóra eile agat, brúigh `Ctrl + Alt + F2` chun síniú isteach ann ag consól téacs agus rith `sudo faillock --reset --user <your-username>`. Seachas sin, fan go nglanfaidh an glasáil amach sula mbainfidh tú triail eile as.

### Glactar le mo phasfhocal, ach fillim ar an scáileán logála isteach

Is féidir le comhad timpeallachta seisiúin briste cosc a chur ar an deasc tosú fiú nuair a bhíonn do phasfhocal ceart. Is fiú é seo a sheiceáil go háirithe tar éis duit `~/.config/uwsm/env.d/` a chur in eagar.

Brúigh `Ctrl + Alt + F2`, logáil isteach le d'ainm úsáideora agus do phasfhocal gnáth, agus scrúdaigh dialann úsáideora an tosaithe reatha:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Cuardaigh earráid a ainmníonn ceann de do chomhaid timpeallachta, amhail `bad substitution`, díreach roimh theachtaireacht nár aimsíodh marc aschuir env. Bog an comhad sin amach as `env.d` sula mbainfidh tú triail as logáil isteach arís. Mar shampla, má ainmníonn an earráid `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Scipeálann UWSM, an bainisteoir seisiúin a thosaíonn an deasc, comhad a bhfuil earráid chomhréire air, ach is féidir le hearráid mharfach nach dtaispeántar ach amháin agus an comhad á rith, amhail `bad substitution`, cosc a chur ar an deasc tosú fós. Ní dhéanann dírollú chuig seat córais na comhaid seo a dheisiú, mar ní dhéantar `/home` a dhírollú.

Nuair is féidir leat logáil isteach, deisigh an chóip shábháilte sula mbogfaidh tú ar ais í. Gabhann `sh -n` earráidí comhréire gan an comhad a rith, ach ní féidir leis gach earráid a tharlaíonn nuair a fhoinsítear é a ghabháil. Coinnigh críochfort atá ag obair ar oscailt agus tú ag tástáil athruithe.

### Ní thosóidh an deasc, nó tá rólag cuimhne ag an meaisín di

Is é Tiny ná Omarchy agus gach rud ach an bainisteoir fuinneog bainte de. Faigheann tú Hyprland le d'eochracha gasta agus fuinneoga fíora, barra stádais beag leis na spásanna oibre, an clog, agus an ceallra, agus lainseálaí beag ar `Super + Space` a osclaíonn aipeanna agus a atosnaíonn nó a mhúchann. Fanann an barra uachtarach, na painéil, na fógraí, agus na beochaintí múchta.

Bheadh sé uait in dhá chás: mar bhealach ar ais isteach nuair nach dtagann an deasc iomlán aníos, nó chun meaisín a bhfuil fíorbheagán cuimhne aige (ríomhaire glúine 2 GB, Raspberry Pi) a rith nó ceann ar cheart dó a chuimhne go léir a thabhairt d'aon phost amháin, amhail samhail áitiúil.

Chun dul isteach le haghaidh aon tosaithe amháin, nuair a bhíonn an deasc briste:

1. Tabhair an roghchlár tosaithe aníos agus an ríomhaire ag tosú. Ar systemd-boot, coinnigh `Space` síos. Ar Limine, brúigh aon eochair chomh luath agus a thaispeántar é. (D'inis `omarchy boot backend` duit cé acu ceann atá agat, siar nuair a bhí rudaí ag obair; mura bhfuil a fhios agat, bain triail as an dá cheann.)
2. Ar systemd-boot, roghnaigh _Tiny Omarchy_. Ar Limine, brúigh `e` ar an iontráil Omarchy agus cuir `omarchy.tiny` le deireadh líne ordaithe an eithne.
3. Logáil isteach, oscail críochfort, agus deisigh a bhfuil briste. Is í an deasc iomlán an chéad tosú eile arís.

Chun fanacht in Tiny go dtí go ndéarfaidh tú a mhalairt:

1. Oscail roghchlár an Chórais (`Super + Escape`), coinnigh `Ctrl` síos, agus athraíonn _Atosaigh_ go _Atosaigh isteach i Tiny_. Nó rith `omarchy system tiny on`.
2. Chun teacht ar ais, rith `omarchy system tiny off`, a atosnaíonn isteach sa deasc iomlán.

Insíonn `omarchy system tiny status` duit cé acu ceann ina bhfuil tú agus cé acu ceann a bheidh sa chéad tosú eile.

Oibríonn roinnt rudaí ar bhealach difriúil in Tiny, mar nach bhfuil na codanna a dhéanann de ghnáth iad ag rith:

- Síníonn glasáil le `Super + Ctrl + L`, dúnadh an chlúdaigh, nó fionraí amach chuig an scáileán logála isteach tú. Ní ghlasálann aon rud nuair a shuíonn an meaisín díomhaoin, ach ar ríomhaire glúine múchtar an scáileán tar éis deich nóiméad gan chlóscríobh nó gan an pointeoir a bhogadh (ní chomhairtear scrolláil, cliceáil nó tadhall astu féin), agus casann aon eochair air arís é. Coinníonn físeáin agus cluichí air é.
- Níl aon fhógraí ann.
- Socraítear Wi-Fi agus Bluetooth ón gcríochfort: `nmtui` le haghaidh Wi-Fi, agus `omarchy bluetooth start` chun Bluetooth a chasadh air sula n-úsáidfidh tú `omarchy bluetooth`.
- Teastaíonn `sudo` i gcríochfort ina ionad sin ó aon rud a thaispeánfadh leid pasfhocail de ghnáth.
- Athraítear téamaí le `omarchy theme set`.

## Méarchlár agus taispeáint

### Stop mo heochracha gasta Super go léir ag obair

Ar roinnt ríomhairí glúine ASUS ROG agus TUF, is corda atá éasca a chailleadh é `Fn + Super` a scoránaíonn glas eochrach Windows sa firmware (atá ceaptha le haghaidh cearrbhachais ionas nach bhfágfaidh tú cluiche trí thimpiste). Ní insíonn aon rud ar an scáileán duit gur tharla sé. Agus an glas air, ní astaíonn Super aon rud ar chor ar bith, agus mar sin stopann gach eochair ghasta Omarchy a úsáideann Super, agus is cosúil gur bhris Hyprland.

Brúigh `Fn + Super` uair amháin sula dtosóidh tú ag tochailt in `~/.config/hypr/`, agus mura dtugann sé sin Super ar ais, brúigh arís é ionas nach bhfágfaidh tú an glas air. Ní Fn-lock é seo, nach n-athraíonn ach an méid a dhéanann sraith na n-eochracha F.

### Tá roinnt aipeanna ollmhór ar mo thaispeáint

Tosaíonn aipeanna GTK agus X11 tarraingthe do thaispeáint 2x. Má tá tú ar thaispeáint 1x, roghnaigh 1x dó sa phainéal taispeána (`Super + Ctrl + D`), agus ansin atosaigh aon aip atá rómhór. Féach [monatóirí](34-monitors.md#when-some-apps-come-out-oversized).

I gcás Spotify, is féidir leat `Ctrl + Minus` a úsáid chun an UI a chrapadh (agus `Ctrl + Plus` chun é a dhéanamh níos mó).

## Crua-earraí

### An bhfuil mo chrua-earraí go léir ag obair?

Rith `omarchy rollcall` i gcríochfort. Seiceálann sé na rudaí a bhíonn ar iarraidh go minic ar chrua-earraí nua nó neamhghnácha, agus deir sé pas, teip, nó scipeáil do gach ceann, leis an gcúis:

| Seiceáil | Éiríonn leis nuair |
| --- | --- |
| `wifi` | Tá tiománaí ag an oiriúntóir Wi-Fi agus is féidir le NetworkManager é a úsáid |
| `bluetooth` | Tá tiománaí ag an rialaitheoir Bluetooth agus tá cumhacht air |
| `audio-output` | Sroicheann callairí nó cluasáin an córas fuaime |
| `audio-input` | Déanann an micreafón ionsuite amhlaidh freisin (ríomhairí glúine) |
| `panel` | Tá an scáileán ionsuite ceangailte (ríomhairí glúine) |
| `backlight` | Is féidir gile an scáileáin ionsuite a shocrú (ríomhairí glúine) |
| `touchpad` | Aimsítear an ceap tadhaill ionsuite (ríomhairí glúine) |
| `graphics` | Is é an GPU, seachas an CPU, a tharraingíonn an deasc |
| `battery` | Is féidir lucht agus sláinte an cheallra a léamh |
| `services` | Níor theip ar aon seirbhís chórais |

Scipeáiltear crua-earraí nach bhfuil ag do mheaisín, agus scipeáiltear raidió a mhúch tú féin freisin. Is teip í crua-earraí atá ann gan tiománaí atá ag obair.

Ainmnigh na seiceálacha chun roinnt acu amháin a rith, amhail `omarchy rollcall wifi bluetooth`. Ní athraíonn sé aon rud agus ní theastaíonn pasfhocal uaidh.

Fágann an tuairisc aon rud pearsanta amach, amhail ainmneacha líonra, sraithuimhreacha, agus d'ainm úsáideora, ionas gur féidir leat í a ghreamú díreach isteach i [saincheist GitHub](https://github.com/omacom/omarchy/issues) nó #omarchy-help ar Discord.

### Stop Wi-Fi, Bluetooth, fuaim, nó an ceap tadhaill ag obair díreach

Sula ndéanfaidh tú atosaigh, bain triail as an bpíosa ciontach a atosú as féin. Tá Wi-Fi, Bluetooth, Audio, agus Trackpad in _Nuashonrú > Crua-earraí_ i roghchlár Omarchy (`Super + Space`), agus glanann athlódáil ceann acu formhór na gcásanna "d'oibrigh sé cúig nóiméad ó shin": gléas cinn Bluetooth nach n-athcheanglóidh, ceap tadhaill a d'éag tar éis fionraí, fuaim a d'imigh nuair a dhíphlugáil tú monatóir.

### Níl mo challairí seachtracha ag seinm

Is dócha toisc nach bhfuil siad socraithe mar an príomhaschur. Cliceáil deilbhín an challaire ar thaobh deas an bharra uachtair, agus osclaíonn sé an painéal toirte áit ar féidir leat an gléas aschuir a roghnú (agus toirteanna de réir aipe a mheascadh freisin).

### Fuaimníonn callairí mo ríomhaire glúine aisteach

Ar roinnt ríomhairí glúine, cuireann Omarchy tiúnadh callaire i bhfeidhm go huathoibríoch a cheartaíonn freagairt minicíochta na gcallairí ionsuite. Insíonn `omarchy audio tuning status` duit an bhfuil ceann gníomhach ar do mheaisín, agus múchann `omarchy audio tuning off` é más fearr leat na callairí a chloisteáil amh.

### Ní oibríonn fionraí nó geimhriú go hiontaofa

Ní chodlaíonn gach crua-earra go maith. Is féidir leat fionraí a cheilt le `omarchy toggle suspend` agus geimhriú a bhaint le `omarchy hibernation remove`. Féach [cumhacht, codladh agus geimhriú](37-system-sleep.md).

### Ní thaispeántar an ceamara ar mo Intel Mac

Íoslódáiltear a firmware nuair a bhíonn an Mac ar líne. Féach [an ceamara FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aipeanna

### Ní thaispeántar leideanna údaraithe 1Password don ghníomhaire SSH nó don CLI

Tá dhá chúis fhéideartha ann:

1. Tá luasghéarú crua-earraí múchta. Chun go dtaispeánfar an leid cheadaithe shaibhir, ní mór _Socruithe > Ardleibhéal > Use Hardware Acceleration_ a bheith casta air in 1Password. Teastaíonn atosaigh chun go dtosóidh sé seo ag obair.
2. Níor lainseáil tú 1Password ó thosaigh tú. Tosaigh é, agus taispeántar na leideanna.

![Ardsocruithe 1Password agus Use Hardware Acceleration ticithe](images/troubleshooting-1password.webp)
