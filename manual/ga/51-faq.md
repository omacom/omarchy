# Ceisteanna Coitianta

Freagraí gearra ar na ceisteanna a chuireann daoine lena gcéad seachtainí, le nasc chuig an gcaibidil ina bhfuil an scéal iomlán. Má tá rud éigin briste seachas nach bhfuil a fhios agat faoi, féach [Fabhtcheartú](50-troubleshooting.md).

## An chéad lá

### Conas a osclaím an roghchlár nó a thosaím aip?

Brúigh `Super + Space`. Osclaíonn sé sin roghchlár Omarchy, arb é an tosaitheoir aip é freisin: tosaigh ag clóscríobh ainm aipe agus brúigh `Enter`. Taispeánann `Super + Alt + Space` gach aip mar ghreille. Féach [fuinneoga agus spásanna oibre](08-navigation.md).

### Conas a dhúnann mé fuinneog?

`Super + W`. Féach [fuinneoga agus spásanna oibre](08-navigation.md) chun iad a bhogadh, a n-athrú méide, agus an chuid eile.

### Conas a fheicim na haicearraí méarchláir go léir?

Taispeánann `Super + K` na príomhchinn go léir ar an scáileán. Féach [aicearraí méarchláir](10-hotkeys.md) le haghaidh na tagartha iomláine.

### Conas a shuiteálaim aip?

Roghnaigh _Suiteáil > Pacáiste_ i roghchlár Omarchy agus clóscríobh a hainm. Mura bhfuil sé ann, bain triail as _Suiteáil > AUR_. Féach [bogearraí a shuiteáil agus a bhaint](17-other-packages.md).

### Conas a chuirim deireadh leis na bogearraí breise go léir?

Mura dteastaíonn cláir mar Obsidian nó LibreOffice nó aon cheann den ábhar réamhshuiteáilte eile uait, is féidir leat iad a bhaint go han-éasca:

- **Pacáiste amháin ag an am:** rith _Bain > Pacáiste_ chun gach pacáiste atá suiteáilte a fheiceáil. Roghnaigh aon cheann ar mhaith leat a bhaint le `Tab`, ansin bain gach rud atá roghnaithe agat le `Return`.
- **Aipeanna gréasáin:** úsáid _Bain > Aip Ghréasáin_ chun aon cheann de na haipeanna gréasáin réamhshuiteáilte nach dteastaíonn uait a bhaint.
- **Gach rud in éineacht:** rith _Bain > Réamhshuiteálacha_ chun na breiseáin réamhshuiteáilte go léir (aipeanna gréasáin, TUIanna, agus feidhmchláir roghnacha) a scuabadh amach in aon turas amháin. Imeoidh na haicearraí méarchláir a sheol iad in éineacht leo, mar sin fágtar clár glan ceangail eochrach agat le líonadh le do chuid féin faoi _Socrú > Méarchlár > Ceangail Eochrach_.

### Conas a chealaím nuashonrú a chuaigh amú?

Tosaigh ar ais isteach sa seat a ghlac Omarchy roimh an nuashonrú. Féach [seatanna córais](48-system-snapshots.md).

### Conas a athraím mo phasfhocal?

Athraíonn _Nuashonraigh > Pasfhocal_ i roghchlár Omarchy do phasfhocal logála isteach agus pasfhocal an diosca in éineacht. Féach [slándáil](49-security.md#changing-your-passwords).

### Conas a rithim Omarchy in aice le Windows?

Féach [tosú déach le Windows](04-dual-boot-install.md). Chun Windows a rith taobh istigh de Omarchy ina áit sin, féach [Windows VM](24-windows-vm.md).

## Méarchlár, clog, agus réigiún

### Conas a aistrím idir leagan amach méarchláir?

Roghnaigh na leagan amach atá uait faoi _Socrú > Méarchlár > Leagan Amach_ i roghchlár Omarchy, ansin brúigh `Super + I` chun dul tríothu, agus `Super + Shift + I` chun dul ar ais. Taispeánann an barra uachtarach do leagan amach reatha chomh luath is a bhíonn níos mó ná ceann amháin agat, agus is féidir leat cliceáil air chun aistriú freisin. Féach [Méarchlár, Luch, Trackpad](35-keyboard-mouse-trackpad.md).

### Conas a athraím formáid an chloig go 12 uair?

Deaschliceáil an clog sa bharra uachtarach chun dul trí na formáidí coitianta, lena n-áirítear na cinn 12 uair. Is féidir leat an fhormáid a shocrú go díreach freisin:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Taispeánfaidh sé seo Dé Domhnaigh 10:55 AM.

### Conas a athraím mo chrios ama?

Rith _Socrú > Réigiún > Crios Ama_ i roghchlár Omarchy agus roghnaigh ón liosta. Má tá an crios ama ceart ach má tá an clog féin tar éis imeacht le sruth, atosaíonn _Nuashonraigh > Am_ sioncronú an ama duit.

## Líonra agus dioscaí

### Conas a athraím mo DNS, a roinnim mo Wi-Fi, nó a sheiceálaim luas mo cheangail?

Tá DNS faoi _Socrú > Líonra > DNS_, taispeánann _Socrú > Líonra > Cód QR_ cód is féidir le fón a scanadh chun dul isteach ar do Wi-Fi, agus tomhaiseann _Truicear > Tástáil Luais > Líonra_ do cheangal. Féach [líonrú](36-networking.md).

### Conas a sheiceálaim cé chomh tapa is atá mo dhiosca?

Tomhaiseann _Truicear > Tástáil Luais > Diosca_ luas léite agus scríofa beo ar do thiomántán, nó `omarchy disk speedtest` ón teirminéal.

## Printéirí agus taispeántais

### Conas a chuirim printéir leis?

Tá priontáil socraithe agus ag rith díreach as an mbosca, ach ní thaispeántar printéirí ar an líonra leo féin, mar sin cuireann tú gach ceann isteach tú féin:

1. Oscail _Socruithe Priontála_ ón ngreille aip (`Super + Alt + Space`).
2. Roghnaigh _Cuir Leis_, agus tabhair nóiméad dó chun cuardach. Faightear printéir atá plugáilte isteach thar USB, agus formhór na bprintéirí líonra, duit.
3. Mura bhfuil do cheannsa sa liosta, roghnaigh _Printéir Líonra > Internet Printing Protocol (ipp)_ agus cuir isteach a sheoladh. Inseoidh taispeáint an phrintéara féin nó a leathanach gréasáin duit cad é sin, rud éigin mar `192.168.1.50` de ghnáth le scuaine `ipp/print`.
4. Roghnaigh _Ar Aghaidh_ agus roghnaigh tiománaí. Oibríonn printéir nua-aimseartha is fearr ar an bpróifíl _IPP Everywhere_ gan tiománaí, agus teastaíonn tiománaí an mhúnla féin ó cheann níos sine.

Deaschliceáil printéir agus roghnaigh _Socraigh mar Réamhshocrú_ chun a roghnú cé acu a théann do haipeanna chuige ar dtús, agus _Airíonna_ chun méid páipéir, déphléacsach agus cáilíocht a shocrú.

Oibríonn priontáil chuig comhad PDF gan printéir ar bith.

### Conas a chuirim na callairí + an ceamara gréasáin ag obair ar mo Apple Studio Display?

Shílfeá gur chóir go n-oibreodh sé go léir ach USB-C a plugáil isteach, ach ar an drochuair ní hea. Is é an réiteach a fuair mé chun go n-oibreodh sé go hiontaofa ná [cábla WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/) a úsáid. Ansin oibríonn callairí agus an ceamara gréasáin go breá.

Tá rialú gile do thaispeántais Apple (Studio agus XDR araon) tógtha isteach, ar na heochracha gile méarchláir rialta. Féach [monatóirí](34-monitors.md#apple-displays).

## Comhaid

### Conas a athraím cá bhfuil seatanna scáileáin nó taifeadtaí scáileáin á sábháil?

Téann seatanna scáileáin sábháilte chuig `~/Pictures/Screenshots` de réir réamhshocruithe. Chun eolaire eile a úsáid, cuir é seo le comhad faoi `~/.config/uwsm/env.d/` (mar `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Is féidir leat an rud céanna a dhéanamh le haghaidh taifeadtaí scáileáin ag úsáid `OMARCHY_SCREENRECORD_DIR`.

Cruthaíonn Omasnap, an uirlis seatanna scáileáin, a eolaire seatanna scáileáin go huathoibríoch. Cruthaigh eolaire na dtaifeadtaí scáileáin tú féin, ansin atosaigh Omarchy chun go dtiocfaidh ceachtar athrú i bhfeidhm.
