# Fabhtcheartú

Tá an chaibidil seo ann nuair a bhíonn rud éigin briste. Aimsigh do shiomptóm thíos. Le haghaidh ceisteanna "conas a dhéanaim...", féach [an FAQ](51-faq.md).

Mura bhfuil d'fhadhb anseo, rith `omarchy debug` i dteirminéal. Roghnaigh _Uaslódáil log_ agus roinn an nasc i #omarchy-help ar [Discord](https://omarchy.org/discord). Má tá tú as líne, roghnaigh _Sábháil sa chomhadlann reatha_ agus roinn an log nuair a bheidh tú ar ais ar líne.

## Suiteáil agus tosú

### Ní thosóidh an bata USB

Múch **Secure Boot** i do shocruithe UEFI (scáileán socraithe an firmware, ar a dtugtar an BIOS freisin) sula dtosaíonn tú an bata, ach fág **TPM 2.0** ar siúl. Ní féidir leis an suiteálaí tosú agus Secure Boot ar siúl. Cuireann tú [Secure Boot ar bun](49-security.md#secure-boot) arís nuair a bheidh Omarchy suiteáilte. Féach [Omarchy a shuiteáil](02-getting-started.md).

### Ní féidir liom pasfhocal an diosca a chlóscríobh ag an tosú

Tá tú ar mhéarchlár Bluetooth is dócha. Ní féidir pasfhocal an diosca a iontráil ó cheann ag an tosú, díreach mar nach féidir leat méarchlár Bluetooth a úsáid chun an BIOS a iontráil ar PC. Úsáid méarchlár le cábla nó le dongle 2.4GHz. Féach [Omarchy a shuiteáil](02-getting-started.md).

### Tá Windows imithe ón roghchlár tosaithe

Rith `omarchy boot backend` chun a fheiceáil cén bootloader atá agat. Le `systemd-boot`, coinnigh `Space` síos agus an ríomhaire ag tosú chun an roghchlár a thaispeáint, agus mura bhfuil Windows liostaithe, roghnaigh Windows Boot Manager ó roghchlár tosaithe do ríomhaire féin ina ionad. Le `limine`, rith `limine-scan` chun Windows a chur leis. Féach [tosú déach](04-dual-boot-install.md#choosing-your-os-at-boot).

### Iarrann Windows eochair aisghabhála BitLocker

Tarlaíonn sé sin nuair a thosaítear Windows le BitLocker ó roghchlár tosaithe Omarchy. Tosaigh é ó roghchlár tosaithe do ríomhaire féin ina ionad. Féach [tosú déach](04-dual-boot-install.md#turning-bitlocker-back-on).

### Teipeann ar shocrú Secure Boot nó tuairiscíonn sé earráid

Féach [an tábla fabhtcheartaithe Secure Boot](49-security.md#troubleshooting).

## Nuashonruithe

### Bhris nuashonrú mo chóras

Fill ar an seat a tógadh díreach roimh an nuashonrú: féach [seataí córais](48-system-snapshots.md). Mura réitíonn sé sin é, rith `omarchy debug`, roghnaigh _Uaslódáil log_, agus roinn an nasc i #omarchy-help ar [Discord](https://omarchy.org/discord). Mar rogha dheireanach, cuireann `omarchy reinstall` gach pacáiste agus cumraíocht réamhshocraithe ar ais, agus forscríobhann sé do chuid athruithe cumraíochta féin. Féach [athshocrú go dtí na réamhshocruithe](44-dotfiles.md#resetting-to-the-defaults).

## Logáil isteach

### Diúltaítear do mo phasfhocal ag logáil isteach nó sudo

Is dócha gur chlóscríobh tú mícheart é deich n-uaire agus gur glasáladh amach tú. Glanann an glasáil amach uaithi féin tar éis dhá nóiméad.

Má tá cuntas riarthóra eile agat, brúigh `Ctrl + Alt + F2` chun síniú isteach ann ag consól téacs agus rith `sudo faillock --reset --user <your-username>`. Seachas sin, fan go nglanfaidh an glasáil amach sula ndéanfaidh tú iarracht arís.

### Glactar le mo phasfhocal, ach fillim ar an scáileán logála isteach

Is féidir le comhad timpeallachta seisiúin briste cosc a chur ar an deasc tosú fiú nuair atá do phasfhocal ceart. Is fiú é seo a sheiceáil go háirithe tar éis duit `~/.config/uwsm/env.d/` a chur in eagar.

Brúigh `Ctrl + Alt + F2`, logáil isteach le do ghnáthainm úsáideora agus pasfhocal, agus scrúdaigh log úsáideora an tosaithe reatha:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Cuardaigh earráid a ainmníonn ceann de do chomhaid timpeallachta, ar nós `bad substitution`, díreach roimh theachtaireacht nár aimsíodh marc aschuir env. Bog an comhad sin amach as `env.d` sula ndéanfaidh tú iarracht logáil isteach arís. Mar shampla, má ainmníonn an earráid `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Léimeann UWSM, an bainisteoir seisiúin a thosaíonn an deasc, thar chomhad a bhfuil earráid chomhréire ann, ach is féidir le hearráid mharfach nach dtaispeántar ach amháin agus an comhad á rith, ar nós `bad substitution`, cosc a chur ar an deasc tosú fós. Ní dheisíonn filleadh ar sheat córais na comhaid seo, mar ní fhilleann `/home` ar ais.

Nuair is féidir leat logáil isteach, deisigh an chóip shábháilte sula mbogfaidh tú ar ais í. Gabhann `sh -n` earráidí comhréire gan an comhad a rith, ach ní féidir leis gach earráid a tharlaíonn nuair a fhoinsítear é a ghabháil. Coinnigh teirminéal atá ag obair ar oscailt agus tú ag tástáil athruithe.

### Ní thosóidh an deasc, nó tá róbheag cuimhne ag an meaisín di

Is é Tiny ná Omarchy agus gach rud seachas an bainisteoir fuinneog bainte de. Faigheann tú Hyprland le do heochracha te agus fuinneoga fíor, barra stádais beag leis na spásanna oibre, an clog, agus an ceallra, agus lainseálaí beag ar `Super + Space` a osclaíonn aipeanna agus a atosaíonn nó a mhúchann. Fanann an barra uachtarach, painéil, fógraí, agus beochaintí múchta.

Ba mhaith leat é in dhá chás: mar bhealach ar ais isteach nuair nach dtagann an deasc iomlán aníos, nó chun meaisín a rith a bhfuil fíorbheagán cuimhne aige (ríomhaire glúine 2 GB, Raspberry Pi) nó ceann ar cheart dó a chuimhne go léir a thabhairt d'aon jab amháin, ar nós samhail áitiúil.

Chun dul isteach ar feadh tosú amháin, nuair atá an deasc briste:

1. Tabhair an roghchlár tosaithe aníos agus an ríomhaire ag tosú. Ar systemd-boot, coinnigh `Space` síos. Ar Limine, brúigh eochair ar bith chomh luath agus a thaispeántar é. (D'inis `omarchy boot backend` duit cé acu ceann atá agat, siar nuair a bhí rudaí ag obair; mura bhfuil a fhios agat, bain triail as an dá cheann.)
2. Ar systemd-boot, roghnaigh _Tiny Omarchy_. Ar Limine, brúigh `e` ar an iontráil Omarchy agus cuir `omarchy.tiny` le deireadh líne ordaithe an eithne.
3. Logáil isteach, oscail teirminéal, agus deisigh an rud atá briste. Is í an deasc iomlán an chéad tosú eile arís.

Chun fanacht in Tiny go dtí go ndeir tú a mhalairt:

1. Oscail an roghchlár System (`Super + Escape`), coinnigh `Ctrl` síos, agus athraíonn _Atosaigh_ go _Atosaigh isteach in Tiny_. Nó rith `omarchy system tiny on`.
2. Chun teacht ar ais, rith `omarchy system tiny off`, a atosaíonn isteach sa deasc iomlán.

Insíonn `omarchy system tiny status` duit cé acu ceann ina bhfuil tú agus cé acu ceann a bheidh sa chéad tosú eile.

Oibríonn cúpla rud ar bhealach difriúil in Tiny, mar nach bhfuil na codanna a dhéanann de ghnáth iad ag rith:

- Má ghlasálann tú le `Super + Ctrl + L`, má dhúnann tú an clúdach, nó má chuireann tú ar fionraí é, sínítear amach go dtí an scáileán logála isteach thú. Ní ghlasálann rud ar bith nuair a shuíonn an meaisín díomhaoin.
- Níl aon fhógraí ann.
- Socraítear Wi-Fi agus Bluetooth ón teirminéal: `nmtui` le haghaidh Wi-Fi, agus `omarchy bluetooth start` chun Bluetooth a chur ar siúl sula n-úsáideann tú `omarchy bluetooth`.
- Teastaíonn `sudo` i dteirminéal ina ionad ó rud ar bith a thaispeánfadh leid pasfhocail aníos.
- Athraítear téamaí le `omarchy theme set`.

## Méarchlár agus taispeáint

### Stop mo heochracha te Super go léir ag obair

Ar roinnt ríomhairí glúine ASUS ROG agus TUF, is corda é `Fn + Super` atá éasca a chailleadh a athraíonn glas eochair Windows an firmware (atá ceaptha le haghaidh cearrbhachais ionas nach bhfágfaidh tú cluiche de thaisme). Ní insíonn rud ar bith ar an scáileán duit gur tharla sé. Agus an glas ar siúl, ní astaíonn Super rud ar bith ar chor ar bith, mar sin stopann gach eochair the Omarchy a úsáideann Super, agus tá cuma air gur bhris Hyprland.

Brúigh `Fn + Super` uair amháin sula dtéann tú ag tochailt i `~/.config/hypr/`, agus mura dtugann sé sin Super ar ais, brúigh arís é ionas nach bhfágfaidh tú an glas ar siúl. Ní Fn-lock é seo, nach n-athraíonn ach an rud a dhéanann an tsraith eochracha F.

### Tá roinnt aipeanna ollmhór ar mo thaispeáint

Tosaíonn aipeanna GTK agus X11 amach tarraingthe le haghaidh taispeáint 2x. Má tá tú ar thaispeáint 1x, roghnaigh 1x di sa phainéal taispeána (`Super + Ctrl + D`), ansin atosaigh aip ar bith atá rómhór. Féach [monatóirí](34-monitors.md#when-some-apps-come-out-oversized).

Le haghaidh Spotify, is féidir leat `Ctrl + Minus` a úsáid chun an UI a chrapadh (agus `Ctrl + Plus` chun é a dhéanamh níos mó).

## Crua-earraí

### An bhfuil mo chrua-earraí go léir ag obair?

Rith `omarchy rollcall` i dteirminéal. Seiceálann sé na rudaí a bhíonn ar iarraidh go minic ar chrua-earraí nua nó neamhghnácha, agus deir sé pas, teip, nó scipeáil le haghaidh gach ceann, leis an gcúis:

| Seiceáil | Pasálann nuair |
| --- | --- |
| `wifi` | Tá tiománaí ag an oiriúntóir Wi-Fi agus is féidir le NetworkManager é a úsáid |
| `bluetooth` | Tá tiománaí ag an rialaitheoir Bluetooth agus tá sé faoi chumhacht |
| `audio-output` | Sroicheann callairí nó cluasáin an córas fuaime |
| `audio-input` | Déanann an micreafón ionsuite amhlaidh freisin (ríomhairí glúine) |
| `panel` | Tá an scáileán ionsuite ceangailte (ríomhairí glúine) |
| `backlight` | Is féidir gile an scáileáin ionsuite a shocrú (ríomhairí glúine) |
| `touchpad` | Aimsítear an ceap tadhaill ionsuite (ríomhairí glúine) |
| `graphics` | Tarraingíonn an GPU an deasc, ní an CPU |
| `battery` | Is féidir lucht agus sláinte an cheallra a léamh |
| `services` | Níor theip ar sheirbhís chórais ar bith |

Scipeáiltear crua-earraí nach bhfuil ag do mheaisín, agus scipeáiltear raidió a mhúch tú féin freisin. Is teip í crua-earraí atá ann gan tiománaí atá ag obair.

Ainmnigh na seiceálacha chun cuid acu amháin a rith, ar nós `omarchy rollcall wifi bluetooth`. Ní athraíonn sé rud ar bith agus ní theastaíonn pasfhocal.

Fágann an tuairisc rud ar bith pearsanta ar lár, ar nós ainmneacha líonra, sraithuimhreacha, agus d'ainm úsáideora, mar sin is féidir leat í a ghreamú díreach isteach i [saincheist GitHub](https://github.com/omacom/omarchy/issues) nó i #omarchy-help ar Discord.

### Stop Wi-Fi, Bluetooth, fuaim, nó an ceap tadhaill ag obair díreach

Sula n-atosaíonn tú, bain triail as an bpíosa ciontach a atosú leis féin. Tá Wi-Fi, Bluetooth, Audio, agus Trackpad ag _Nuashonrú > Crua-earraí_ sa roghchlár Omarchy (`Super + Space`), agus glanann athlódáil ceann acu sin formhór na gcásanna "d'oibrigh sé cúig nóiméad ó shin": gléas cinn Bluetooth nach n-athcheanglóidh, ceap tadhaill a d'éag tar éis fionraí, fuaim a d'imigh nuair a dhíphlugáil tú monatóir.

### Níl mo challairí seachtracha ag seinm

Is dócha mar nach bhfuil siad socraithe mar an príomh-aschur. Cliceáil an íocón callaire ar thaobh deas an bharra uachtair, agus osclaíonn sé an painéal toirte áit ar féidir leat an gléas aschuir a roghnú (agus toirteanna de réir aipe a mheascadh freisin).

### Tá fuaim challairí mo ríomhaire glúine as riocht

Ar roinnt ríomhairí glúine, cuireann Omarchy tiúnáil callaire i bhfeidhm go huathoibríoch a cheartaíonn freagairt minicíochta na gcallairí ionsuite. Insíonn `omarchy audio tuning status` duit an bhfuil ceann gníomhach ar do mheaisín, agus múchann `omarchy audio tuning off` é más fearr leat na callairí a chloisteáil amh.

### Ní oibríonn fionraí nó geimhriú go hiontaofa

Ní chodlaíonn gach crua-earraí go maith. Is féidir leat fionraí a cheilt le `omarchy toggle suspend` agus geimhriú a bhaint le `omarchy hibernation remove`. Féach [cumhacht, codladh agus geimhriú](37-system-sleep.md).

### Ní thaispeántar an ceamara ar mo Intel Mac

Íoslódáiltear a firmware nuair a bhíonn an Mac ar líne. Féach [an ceamara FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aipeanna

### Ní thaispeántar leideanna údaraithe 1Password le haghaidh an ghníomhaire SSH nó an CLI

Tá dhá chúis fhéideartha ann:

1. Tá luasghéarú crua-earraí múchta. Chun go dtaispeánfar an leid cheadaithe shaibhir, ní mór _Socruithe > Ardleibhéal > Use Hardware Acceleration_ a bheith curtha ar siúl in 1Password. Teastaíonn atosú chun go dtosóidh sé seo ag obair.
2. Níor sheol tú 1Password ó thosaigh tú suas. Tosaigh é, agus taispeántar na leideanna.

![Socruithe Ardleibhéil 1Password agus Use Hardware Acceleration ticithe](images/troubleshooting-1password.webp)
