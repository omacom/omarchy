# Fabhtcheartú

Tá an chaibidil seo ann nuair atá rud éigin briste. Aimsigh do shiomptóm thíos. Le haghaidh ceisteanna "conas a dhéanaim...", féach [na Ceisteanna Coitianta](51-faq.md).

Mura bhfuil d'fhadhb anseo, rith `omarchy debug` i dteirminéal. Roghnaigh _Upload log_ agus roinn an nasc i #omarchy-help ar [Discord](https://omarchy.org/discord). Má tá tú as líne, roghnaigh _Save in current directory_ agus roinn an log nuair atá tú ar ais ar líne.

## Suiteáil agus tosú

### Ní thosóidh an bata USB

Múch **Secure Boot** i do shocruithe UEFI (scáileán socraithe na dochteimhleachta, ar a dtugtar an BIOS freisin) sula dtosaíonn tú an bata, ach fág **TPM 2.0** ar siúl. Ní féidir leis an suiteálaí tosú agus Secure Boot ar siúl. [Socraíonn tú Secure Boot arís](49-security.md#secure-boot) nuair atá Omarchy suiteáilte. Féach [Omarchy a Shuiteáil](02-getting-started.md).

### Ní féidir liom an pasfhocal diosca a chlóscríobh ag an tosú

Is dócha go bhfuil tú ar mhéarchlár Bluetooth. Ní féidir an pasfhocal diosca a iontráil ó cheann amháin ag an tosú, díreach mar nach féidir leat méarchlár Bluetooth a úsáid chun an BIOS a iontráil ar PC. Úsáid méarchlár le cábla nó dongal 2.4GHz. Féach [Omarchy a Shuiteáil](02-getting-started.md).

### Tá Windows imithe ón roghchlár tosaithe

Rith `omarchy boot backend` chun a fheiceáil cén lódálaí tosaithe atá agat. Le `systemd-boot`, coinnigh `Space` síos agus an ríomhaire ag tosú chun an roghchlár a thaispeáint, agus mura bhfuil Windows liostaithe, roghnaigh Windows Boot Manager ó roghchlár tosaithe do ríomhaire féin ina ionad sin. Le `limine`, rith `limine-scan` chun Windows a chur leis. Féach [tosú déach](04-dual-boot-install.md#choosing-your-os-at-boot).

### Iarrann Windows eochair athshlánaithe BitLocker

Tarlaíonn sé sin nuair a thosaítear Windows le BitLocker ó roghchlár tosaithe Omarchy. Tosaigh é ó roghchlár tosaithe do ríomhaire féin ina ionad sin. Féach [tosú déach](04-dual-boot-install.md#turning-bitlocker-back-on).

### Teipeann ar shocrú Secure Boot nó tuairiscíonn sé earráid

Féach an [tábla fabhtcheartaithe Secure Boot](49-security.md#troubleshooting).

## Nuashonruithe

### Bhris nuashonrú mo chóras

Fill ar an seat a tógadh díreach roimh an nuashonrú: féach [seatanna córais](48-system-snapshots.md). Mura réitíonn sé sin é, rith `omarchy debug`, roghnaigh _Upload log_, agus roinn an nasc i #omarchy-help ar [Discord](https://omarchy.org/discord). Mar rogha dheireanach, cuireann `omarchy reinstall` gach pacáiste agus cumraíocht réamhshocraithe ar ais, agus forscríobhann sé d'athruithe cumraíochta féin. Féach [athshocrú go dtí na réamhshocruithe](44-dotfiles.md#resetting-to-the-defaults).

## Logáil isteach

### Diúltaítear do mo phasfhocal ag logáil isteach nó sudo

Is dócha gur chlóscríobh tú mícheart é deich n-uaire agus gur cuireadh faoi ghlas amach tú. Glanann an glasáil amach leis féin tar éis dhá nóiméad.

Má tá cuntas riarthóra eile agat, brúigh `Ctrl + Alt + F2` chun síniú isteach ann ag consól téacs agus rith `sudo faillock --reset --user <your-username>`. Seachas sin, fan go nglanfaidh an glasáil amach sula ndéanann tú iarracht arís.

### Glactar le mo phasfhocal, ach fillim ar an scáileán logála isteach

Is féidir le comhad timpeallachta seisiúin briste cosc a chur ar an deasc tosú fiú nuair atá do phasfhocal ceart. Is fiú é seo a sheiceáil go háirithe tar éis duit `~/.config/uwsm/env.d/` a chur in eagar.

Brúigh `Ctrl + Alt + F2`, logáil isteach le do ghnáthainm úsáideora agus pasfhocal, agus déan iniúchadh ar iris úsáideora an tosaithe reatha:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Cuardaigh earráid a ainmníonn ceann de do chomhaid timpeallachta agus bog an comhad sin amach as `env.d` sula ndéanann tú iarracht logáil isteach arís. Mar shampla, má ainmníonn an earráid `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Is féidir le hearráid mharfach agus forshocrú ag rith cosc a chur ar an deasc tosú. Fágann rolladh siar seat córais na comhaid seo i `/home` mar atá siad.

Nuair is féidir leat logáil isteach, deisigh an chóip shábháilte sula mbogann tú ar ais í. Gabhann `bash -n` earráidí comhréire gan an comhad a rith. Coinnigh teirminéal a oibríonn ar oscailt agus tú ag tástáil athruithe.

### Ní thosóidh an deasc, nó tá róbheag cuimhne ag an meaisín di

Is é Tiny Omarchy agus gach rud ach an bainisteoir fuinneog bainte de. Faigheann tú Hyprland le d'eochracha te agus fuinneoga fíor, barra beag stádais leis na spásanna oibre, an clog, agus an ceallra, agus lainseálaí beag ar `Super + Space` a osclaíonn aipeanna agus a atosaíonn nó a mhúchann. Fanann an barra uachtarach, na painéil, na fógraí, agus na beochaintí múchta.

Ba mhaith leat é in dhá chás: mar bhealach ar ais isteach nuair nach dtiocfaidh an deasc iomlán suas, nó chun meaisín le cuimhne an-bheag a rith (ríomhaire glúine 2 GB, Raspberry Pi) nó meaisín ar chóir dó a chuimhne go léir a thabhairt d'obair amháin, cosúil le samhail áitiúil.

Chun dul isteach ar feadh tosaithe amháin, nuair atá an deasc briste:

1. Tabhair an roghchlár tosaithe aníos agus an ríomhaire ag tosú. Ar systemd-boot, coinnigh `Space` síos. Ar Limine, brúigh aon eochair chomh luath agus a thaispeántar é. (D'inis `omarchy boot backend` duit cé acu ceann atá agat, nuair a bhí rudaí ag obair; mura bhfuil a fhios agat, bain triail as an dá cheann.)
2. Ar systemd-boot, roghnaigh _Tiny Omarchy_. Ar Limine, brúigh `e` ar an iontráil Omarchy agus cuir `omarchy.tiny` le deireadh na líne ordaithe eithne.
3. Logáil isteach, oscail teirminéal, agus deisigh an rud atá briste. Is í an deasc iomlán an chéad tosú eile arís.

Chun fanacht in Tiny go dtí go ndeir tú a mhalairt:

1. Oscail an roghchlár System (`Super + Escape`), coinnigh `Ctrl` síos, agus athraíonn _Reboot_ ina _Reboot into Tiny_. Nó rith `omarchy system tiny on`.
2. Chun teacht ar ais, rith `omarchy system tiny off`, a atosaíonn isteach sa deasc iomlán.

Insíonn `omarchy system tiny status` duit cé acu ceann ina bhfuil tú agus cé acu ceann a bheidh ag an gcéad tosú eile.

Oibríonn cúpla rud ar bhealach difriúil in Tiny, toisc nach bhfuil na codanna a dhéanann de ghnáth iad ag rith:

- Má ghlasálann tú le `Super + Ctrl + L`, má dhúnann tú an clúdach, nó má chuireann tú ar fionraí é, síníonn sé amach tú go dtí an scáileán logála isteach. Ní ghlasálann aon rud nuair a shuíonn an meaisín díomhaoin, ach ar ríomhaire glúine múchtar an scáileán tar éis deich nóiméad gan clóscríobh nó gan an pointeoir a bhogadh (ní áirítear scrollú, cliceáil nó tadhall amháin), agus casann aon eochair ar ais é. Coinníonn físeáin agus cluichí ar siúl é.
- Níl aon fhógraí ann.
- Socraítear Wi-Fi agus Bluetooth ón teirminéal: `nmtui` le haghaidh Wi-Fi, agus `omarchy bluetooth start` chun Bluetooth a chur ar siúl sula n-úsáideann tú `omarchy bluetooth`.
- Teastaíonn `sudo` i dteirminéal ina ionad sin ó aon rud a thaispeánfadh leid pasfhocail.
- Athraítear téamaí le `omarchy theme set`.

## Méarchlár agus taispeáint

### Stop mo heochracha te Super go léir ag obair

Ar roinnt ríomhairí glúine ASUS ROG agus TUF, is corda atá éasca a chailliúint é `Fn + Super` a athraíonn glas eochair Windows na dochteimhleachta (atá ceaptha le haghaidh cearrbhachais ionas nach bhfágann tú cluiche de thaisme). Ní insíonn aon rud ar an scáileán duit gur tharla sé. Agus an glas ar siúl, ní astaíonn Super aon rud ar chor ar bith, agus mar sin stopann gach eochair the Omarchy a úsáideann Super, agus is cosúil gur bhris Hyprland.

Brúigh `Fn + Super` uair amháin sula dtosaíonn tú ag tochailt i `~/.config/hypr/`, agus mura dtugann sé sin Super ar ais, brúigh arís é ionas nach bhfágann tú an glas ar siúl. Ní Fn-lock é seo, nach n-athraíonn ach an rud a dhéanann an tsraith eochrach F.

### Tá roinnt aipeanna ollmhór ar mo thaispeáint

Tosaíonn aipeanna GTK agus X11 tarraingthe le haghaidh taispeána 2x. Má tá tú ar thaispeáint 1x, roghnaigh 1x di sa phainéal taispeána (`Super + Ctrl + D`), ansin atosaigh aon aip atá rómhór. Féach [monatóirí](34-monitors.md#when-some-apps-come-out-oversized).

Le haghaidh Spotify, is féidir leat `Ctrl + Minus` a úsáid chun an UI a chrapadh (agus `Ctrl + Plus` chun é a dhéanamh níos mó).

## Crua-earraí

### An bhfuil mo chrua-earraí go léir ag obair?

Rith `omarchy rollcall` i dteirminéal. Seiceálann sé na rudaí a bhíonn ar iarraidh go minic ar chrua-earraí nua nó neamhghnácha, agus deir sé pas, teip, nó scipeáil do gach ceann, leis an gcúis:

| Seiceáil | Éiríonn leis nuair |
| --- | --- |
| `wifi` | Tá tiománaí ag an oiriúntóir Wi-Fi agus is féidir le NetworkManager é a úsáid |
| `bluetooth` | Tá tiománaí ag an rialaitheoir Bluetooth agus tá sé casta air |
| `audio-output` | Sroicheann cainteoirí nó cluasáin an córas fuaime |
| `audio-input` | Déanann an micreafón ionsuite amhlaidh freisin (ríomhairí glúine) |
| `panel` | Tá an scáileán ionsuite ceangailte (ríomhairí glúine) |
| `backlight` | Is féidir gile an scáileáin ionsuite a shocrú (ríomhairí glúine) |
| `touchpad` | Braitear an touchpad ionsuite (ríomhairí glúine) |
| `graphics` | Tarraingíonn an GPU an deasc, ní an CPU |
| `battery` | Is féidir lucht agus sláinte an cheallra a léamh |
| `services` | Níor theip ar aon seirbhís chórais |

Scipeáiltear crua-earraí nach bhfuil ag do mheaisín, agus scipeáiltear raidió a mhúch tú féin freisin. Is teip é crua-earraí atá ann gan tiománaí a oibríonn.

Ainmnigh na seiceálacha chun cuid acu amháin a rith, cosúil le `omarchy rollcall wifi bluetooth`. Ní athraíonn sé aon rud agus ní theastaíonn pasfhocal uaidh.

Fágann an tuairisc aon rud pearsanta amach, cosúil le hainmneacha líonra, sraithuimhreacha, agus d'ainm úsáideora, agus mar sin is féidir leat é a ghreamú díreach isteach in [saincheist GitHub](https://github.com/omacom/omarchy/issues) nó #omarchy-help ar Discord.

### Stop Wi-Fi, Bluetooth, fuaim, nó an trackpad ag obair go tobann

Sula n-atosaíonn tú, bain triail as an bpíosa ciontach a atosú leis féin. Tá Wi-Fi, Bluetooth, Audio, agus Trackpad in _Update > Hardware_ sa roghchlár Omarchy (`Super + Space`), agus glanann athlódáil ceann acu formhór na gcásanna "d'oibrigh sé cúig nóiméad ó shin": cluasán Bluetooth nach n-athcheanglóidh, trackpad a d'éag tar éis fionraí, fuaim a d'imigh nuair a dhíphlugáil tú monatóir.

### Níl mo chainteoirí seachtracha ag seinm

Is dócha toisc nach bhfuil siad socraithe mar an príomh-aschur. Cliceáil an deilbhín cainteora ar thaobh deas an bharra uachtair, agus osclaíonn sé an painéal fuaime áit ar féidir leat an gléas aschuir a roghnú (agus fuaimeanna in aghaidh na haipe a mheascadh freisin).

### Tá fuaim chainteoirí mo ríomhaire glúine as

Ar roinnt ríomhairí glúine, cuireann Omarchy tiúnadh cainteora i bhfeidhm go huathoibríoch a cheartaíonn freagairt minicíochta na gcainteoirí ionsuite. Insíonn `omarchy audio tuning status` duit an bhfuil ceann gníomhach ar do mheaisín, agus múchann `omarchy audio tuning off` é más fearr leat na cainteoirí a chloisteáil amh.

### Ní oibríonn fionraí nó hibernation go hiontaofa

Ní chodlaíonn gach crua-earra go maith. Is féidir leat fionraí a cheilt le `omarchy toggle suspend` agus hibernation a bhaint le `omarchy hibernation remove`. Féach [cumhacht, codladh agus hibernation](37-system-sleep.md).

### Ní thaispeántar an ceamara ar mo Intel Mac

Íoslódáiltear a dochteimhleacht nuair a bhíonn an Mac ar líne. Féach [an ceamara FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aipeanna

### Ní thaispeántar leideanna údaraithe 1Password le haghaidh an ghníomhaire SSH nó CLI

Tá dhá chúis fhéideartha ann:

1. Tá luasghéarú crua-earraí múchta. Chun go dtaispeánfar an leid cheadaithe shaibhir, ní mór _Settings > Advanced > Use Hardware Acceleration_ a bheith curtha ar siúl in 1Password. Teastaíonn atosaigh uaidh seo chun tosú ag obair.
2. Níor sheol tú 1Password ó thosaigh tú. Tosaigh é, agus taispeántar na leideanna.

![Ardsocruithe 1Password agus Use Hardware Acceleration ticithe](images/troubleshooting-1password.webp)
