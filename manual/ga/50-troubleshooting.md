# Fabhtcheartú

Tá an chaibidil seo ann nuair a bhíonn rud éigin briste. Aimsigh do shiomptóm thíos. Le haghaidh ceisteanna "conas a dhéanaim...", féach [na Ceisteanna Coitianta](51-faq.md).

Mura bhfuil d'fhadhb anseo, rith `omarchy debug` i teirminéal. Roghnaigh _Upload log_ agus roinn an nasc in #omarchy-help ar [Discord](https://omarchy.org/discord). Má tá tú as líne, roghnaigh _Save in current directory_ agus roinn an loga nuair a bheidh tú ar ais ar líne.

## Suiteáil agus tosú

### Ní thosóidh an maide USB

Múch **Secure Boot** i do shocruithe UEFI (an scáileán socraithe firmware, ar a dtugtar an BIOS freisin) sula dtosaíonn tú an maide, ach fág **TPM 2.0** casta air. Ní féidir leis an suiteálaí tosú agus Secure Boot casta air. [Socraíonn tú Secure Boot suas](49-security.md#secure-boot) arís nuair a bheidh Omarchy suiteáilte. Féach [Suiteáil Omarchy](02-getting-started.md).

### Ní féidir liom an focal faire diosca a chlóscríobh ag an tosú

Is dócha go bhfuil méarchlár Bluetooth in úsáid agat. Ní féidir an focal faire diosca a iontráil ó cheann acu ag an tosú, díreach mar nach féidir méarchlár Bluetooth a úsáid chun an BIOS a iontráil ar ríomhaire. Úsáid méarchlár le cábla nó le dongal 2.4GHz. Féach [Suiteáil Omarchy](02-getting-started.md).

### Tá Windows imithe ón roghchlár tosaithe

Rith `omarchy boot backend` chun a fháil amach cén tosaitheoir atá agat. Le `systemd-boot`, coinnigh `Space` síos agus an ríomhaire ag tosú chun an roghchlár a thaispeáint, agus mura bhfuil Windows liostaithe, roghnaigh Windows Boot Manager ó roghchlár tosaithe do ríomhaire féin ina ionad. Le `limine`, rith `limine-scan` chun Windows a chur leis. Féach [déthosú](04-dual-boot-install.md#choosing-your-os-at-boot).

### Iarrann Windows eochair athshlánaithe BitLocker

Tarlaíonn sé sin nuair a thosaítear Windows le BitLocker ó roghchlár tosaithe Omarchy. Tosaigh é ó roghchlár tosaithe do ríomhaire féin ina ionad. Féach [déthosú](04-dual-boot-install.md#turning-bitlocker-back-on).

### Teipeann ar shocrú Secure Boot nó tuairiscíonn sé earráid

Féach [tábla fabhtcheartaithe Secure Boot](49-security.md#troubleshooting).

## Nuashonruithe

### Bhris nuashonrú mo chóras

Fill ar an seat a tógadh díreach roimh an nuashonrú: féach [seatanna córais](48-system-snapshots.md). Mura réitíonn sé sin é, rith `omarchy debug`, roghnaigh _Upload log_, agus roinn an nasc in #omarchy-help ar [Discord](https://omarchy.org/discord). Mar rogha dheireanach, cuireann `omarchy reinstall` gach pacáiste agus cumraíocht réamhshocraithe ar ais, agus forscríobhann sé do chuid athruithe cumraíochta féin. Féach [athshocrú go dtí na réamhshocruithe](44-dotfiles.md#resetting-to-the-defaults).

## Logáil isteach

### Diúltaítear do m'fhocal faire ag logáil isteach nó sudo

Is dócha gur chlóscríobh tú mícheart é deich n-uaire agus gur cuireadh faoi ghlas thú. Glanann an glasáil leis féin tar éis dhá nóiméad.

Má tá cuntas riarthóra eile agat, brúigh `Ctrl + Alt + F2` chun síniú isteach ann ag consól téacs agus rith `sudo faillock --reset --user <your-username>`. Seachas sin, fan go nglanfaidh an glasáil sula ndéanann tú iarracht arís.

### Glactar le m'fhocal faire, ach fillim ar an scáileán logála isteach

Is féidir le comhad timpeallachta seisiúin briste cosc a chur ar an deasc tosú fiú nuair a bhíonn d'fhocal faire ceart. Is fiú é seo a sheiceáil go háirithe tar éis duit `~/.config/uwsm/env.d/` a chur in eagar.

Brúigh `Ctrl + Alt + F2`, logáil isteach le do ghnáthainm úsáideora agus focal faire, agus scrúdaigh iris úsáideora an tosaithe reatha:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Cuardaigh earráid a ainmníonn ceann de do chomhaid timpeallachta agus bog an comhad sin amach as `env.d` sula ndéanann tú iarracht logáil isteach arís. Mar shampla, má ainmníonn an earráid `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Is féidir le hearráid mharfach agus forshocrú ag rith cosc a chur ar an deasc tosú. Fágann filleadh ar sheat córais na comhaid seo in `/home` mar atá siad.

Nuair is féidir leat logáil isteach, deisigh an chóip shábháilte sula mbogann tú ar ais í. Gabhann `bash -n` earráidí comhréire gan an comhad a rith. Coinnigh teirminéal atá ag obair ar oscailt agus tú ag tástáil athruithe.

### Ní thosóidh an deasc, nó tá rólag cuimhne ag an meaisín di

Is é Tiny ná Omarchy agus gach rud seachas an bainisteoir fuinneog bainte de. Faigheann tú Hyprland le do heochracha aicearra agus fuinneoga fíor, barra beag stádais leis na spásanna oibre, an clog agus an ceallra, agus lainseálaí beag ar `Super + Space` a osclaíonn aipeanna agus a atosaíonn nó a mhúchann. Fanann an barra uachtarach, na painéil, na fógraí agus na beochaintí múchta.

Bheadh sé uait in dhá chás: mar bhealach ar ais isteach nuair nach dtagann an deasc iomlán aníos, nó chun meaisín a rith a bhfuil fíorbheagán cuimhne aige (ríomhaire glúine 2 GB, Raspberry Pi) nó ceann ar cheart dó a chuimhne go léir a thabhairt d'aon jab amháin, cosúil le samhail áitiúil.

Chun dul isteach ar feadh aon tosaithe amháin, nuair a bhíonn an deasc briste:

1. Tabhair an roghchlár tosaithe aníos agus an ríomhaire ag tosú. Ar systemd-boot, coinnigh `Space` síos. Ar Limine, brúigh eochair ar bith chomh luath agus a fheictear é. (D'inis `omarchy boot backend` duit cé acu ceann atá agat, ar ais nuair a bhí rudaí ag obair; mura bhfuil a fhios agat, bain triail as an dá cheann.)
2. Ar systemd-boot, roghnaigh _Tiny Omarchy_. Ar Limine, brúigh `e` ar an iontráil Omarchy agus cuir `omarchy.tiny` le deireadh na líne ordaithe eithne.
3. Logáil isteach, oscail teirminéal, agus deisigh an rud atá briste. Is í an deasc iomlán arís a bheidh ag an gcéad tosú eile.

Chun fanacht in Tiny go dtí go ndeir tú a mhalairt:

1. Oscail an roghchlár System (`Super + Escape`), coinnigh `Ctrl` síos, agus athraíonn _Reboot_ go _Reboot into Tiny_. Nó rith `omarchy system tiny on`.
2. Chun teacht ar ais, rith `omarchy system tiny off`, a atosaíonn isteach sa deasc iomlán.

Insíonn `omarchy system tiny status` duit cé acu ceann ina bhfuil tú agus cé acu ceann a bheidh ag an gcéad tosú eile.

Oibríonn cúpla rud ar bhealach difriúil in Tiny, mar nach bhfuil na codanna a dhéanann de ghnáth iad ag rith:

- Síníonn glasáil le `Super + Ctrl + L`, dúnadh an chlúdaigh, nó cur ar fionraí amach thú go dtí an scáileán logála isteach. Ní ghlasálann aon rud nuair a shuíonn an meaisín díomhaoin, ach ar ríomhaire glúine múchann an scáileán tar éis deich nóiméad gan clóscríobh nó gan an pointeoir a bhogadh (ní áirítear scrollú, cliceáil nó tadhall leo féin), agus casann eochair ar bith air arís é. Coinníonn físeáin agus cluichí air é.
- Níl aon fhógraí ann.
- Socraítear Wi-Fi agus Bluetooth ón teirminéal: `nmtui` le haghaidh Wi-Fi, agus `omarchy bluetooth start` chun Bluetooth a chasadh air sula n-úsáideann tú `omarchy bluetooth`.
- Teastaíonn `sudo` i dteirminéal ina ionad ó aon rud a d'oscailfeadh leid le haghaidh focal faire.
- Athraítear téamaí le `omarchy theme set`.

## Méarchlár agus taispeáint

### Stop na heochracha aicearra Super go léir ag obair

Ar roinnt ríomhairí glúine ASUS ROG agus TUF, is corda é `Fn + Super` atá éasca a chailliúint agus a mhalartaíonn glas eochrach Windows sa firmware (atá ceaptha le haghaidh cearrbhachais ionas nach bhfágann tú cluiche trí thimpiste). Ní insíonn aon rud ar an scáileán duit gur tharla sé. Agus an glas air, ní astaíonn Super aon rud ar chor ar bith, agus mar sin stopann gach eochair aicearra Omarchy a úsáideann Super, agus tá cuma air gur bhris Hyprland.

Brúigh `Fn + Super` uair amháin sula dtosaíonn tú ag tochailt in `~/.config/hypr/`, agus mura dtugann sé sin Super ar ais, brúigh arís é ionas nach bhfágfaidh tú an glas air. Ní Fn-lock é seo, nach n-athraíonn ach an rud a dhéanann an tsraith eochracha F.

### Tá roinnt aip ró-mhór nó ró-bheag ar mo thaispeáint

Roinneann aipeanna GTK agus X11 aon scála amháin ar fud na dtaispeáintí go léir. Agus roinnt scáileán ceangailte, is féidir le haipeanna breathnú beag ar an gceann is dlúithe. Má tá aipeanna rómhór, seiceáil le haghaidh forshocrú `GDK_SCALE` in `~/.config/hypr/monitors.lua`. Roghnaigh scála do do thaispeáint sa phainéal taispeána (`Super + Ctrl + D`) agus atosaigh na haipeanna lena mbaineann. Féach [monatóirí](34-monitors.md#when-some-apps-come-out-oversized).

Le haghaidh Spotify, is féidir leat `Ctrl + Minus` a úsáid chun an comhéadan a chrapadh (agus `Ctrl + Plus` chun é a dhéanamh níos mó).

## Crua-earraí

### An bhfuil mo chrua-earraí go léir ag obair?

Rith `omarchy rollcall` i dteirminéal. Seiceálann sé na rudaí a bhíonn ar iarraidh go minic ar chrua-earraí nua nó neamhghnácha, agus deir sé pas, teip, nó scipeáil do gach ceann, leis an gcúis:

| Seiceáil | Éiríonn leis nuair |
| --- | --- |
| `wifi` | Tá tiománaí ag an oiriúntóir Wi-Fi agus is féidir le NetworkManager é a úsáid |
| `bluetooth` | Tá tiománaí ag an rialaitheoir Bluetooth agus tá sé casta air |
| `audio-output` | Sroicheann callairí nó cluasáin an córas fuaime |
| `audio-input` | Déanann an micreafón ionsuite amhlaidh freisin (ríomhairí glúine) |
| `panel` | Tá an scáileán ionsuite ceangailte (ríomhairí glúine) |
| `backlight` | Is féidir gile an scáileáin ionsuite a shocrú (ríomhairí glúine) |
| `touchpad` | Aimsítear an ceap tadhaill ionsuite (ríomhairí glúine) |
| `graphics` | Is é an GPU, seachas an CPU, a tharraingíonn an deasc |
| `battery` | Is féidir lucht agus sláinte an cheallra a léamh |
| `services` | Níor theip ar aon seirbhís chórais |

Scipeáiltear crua-earraí nach bhfuil ag do mheaisín, agus scipeáiltear raidió a mhúch tú féin freisin. Is teip é crua-earraí atá ann gan tiománaí atá ag obair.

Ainmnigh na seiceálacha chun cuid acu amháin a rith, cosúil le `omarchy rollcall wifi bluetooth`. Ní athraíonn sé aon rud agus ní theastaíonn focal faire uaidh.

Fágann an tuairisc amach aon rud pearsanta, cosúil le hainmneacha líonra, sraithuimhreacha, agus d'ainm úsáideora, agus mar sin is féidir leat é a ghreamú díreach isteach in [saincheist GitHub](https://github.com/omacom/omarchy/issues) nó in #omarchy-help ar Discord.

### Stop Wi-Fi, Bluetooth, an fhuaim, nó an ceap tadhaill ag obair go tobann

Sula n-atosaíonn tú, déan iarracht an chuid atá ciontach a atosú léi féin. Tá Wi-Fi, Bluetooth, Audio, agus Trackpad ag _Update > Hardware_ sa roghchlár Omarchy (`Super + Space`), agus réitíonn athlódáil ceann acu sin formhór na gcásanna "bhí sé ag obair cúig nóiméad ó shin": cluasáin Bluetooth nach n-athcheanglóidh, ceap tadhaill a d'éag tar éis fionraí, fuaim a d'imigh nuair a dhíphlugáil tú monatóir.

### Níl mo challairí seachtracha ag seinm

Is dócha mar nach bhfuil siad socraithe mar an phríomh-aschur. Cliceáil an deilbhín callaire ar thaobh na láimhe deise den bharra uachtarach, agus osclaíonn sé an painéal toirte áit ar féidir leat an gléas aschuir a roghnú (agus toirteanna in aghaidh na haipe a mheascadh freisin).

### Tá fuaim aisteach ó challairí mo ríomhaire glúine

Ar roinnt ríomhairí glúine, cuireann Omarchy tiúnadh callaire i bhfeidhm go huathoibríoch a cheartaíonn freagairt minicíochta na gcallairí ionsuite. Insíonn `omarchy audio tuning status` duit an bhfuil ceann gníomhach ar do mheaisín, agus múchann `omarchy audio tuning off` é más fhearr leat na callairí a chloisteáil amh.

### Ní oibríonn fionraí nó geimhriú go hiontaofa

Ní chodlaíonn gach crua-earra go maith. Is féidir leat fionraí a cheilt le `omarchy toggle suspend` agus geimhriú a bhaint le `omarchy hibernation remove`. Féach [cumhacht, codladh agus geimhriú](37-system-sleep.md).

### Ní thaispeántar an ceamara ar mo Intel Mac

Íoslódáiltear a firmware nuair a bhíonn an Mac ar líne. Féach [an ceamara FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aipeanna

### Ní thaispeántar leideanna údaraithe 1Password don ghníomhaire SSH nó don CLI

Tá dhá chúis fhéideartha ann:

1. Tá luasghéarú crua-earraí múchta. Chun go dtaispeánfar an leid shaibhir cheadaithe, caithfidh _Settings > Advanced > Use Hardware Acceleration_ a bheith casta air in 1Password. Teastaíonn atosú uaidh seo chun tosú ag obair.
2. Níor lainseáil tú 1Password ó thosaigh tú an meaisín. Tosaigh é, agus taispeántar na leideanna.

![Socruithe Advanced 1Password agus Use Hardware Acceleration ticáilte](images/troubleshooting-1password.webp)
