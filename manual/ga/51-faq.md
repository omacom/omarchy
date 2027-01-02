# FAQ

Freagraí gearra ar na ceisteanna a chuireann daoine sna chéad seachtainí acu, le nasc chuig an gcaibidil ina bhfuil an scéal iomlán. Má tá rud éigin briste seachas anaithnid, féach [Fabhtcheartú](50-troubleshooting.md).

## An chéad lá

### Conas a osclaím an roghchlár nó a thosaím aip?

Brúigh `Super + Space`. Osclaíonn sin roghchlár Omarchy, arb é an tosaitheoir aipeanna é freisin: tosaigh ag clóscríobh ainm aipe agus brúigh `Enter`. Taispeánann `Super + Alt + Space` gach aip mar eangach. Féach [fuinneoga agus spásanna oibre](08-navigation.md).

### Conas a dhúnaim fuinneog?

`Super + W`. Féach [fuinneoga agus spásanna oibre](08-navigation.md) chun bogadh, méid a athrú, agus an chuid eile a dhéanamh.

### Conas a fheicim na heochracha aicearra go léir?

Taispeánann `Super + K` na príomhchinn go léir ar an scáileán. Féach [eochracha aicearra](10-hotkeys.md) don tagairt iomlán.

### Conas a shuiteálaim aip?

Roghnaigh _Suiteáil > Pacáiste_ i roghchlár Omarchy agus clóscríobh a hainm. Mura bhfuil sí ann, bain triail as _Suiteáil > AUR_. Féach [bogearraí a shuiteáil agus a bhaint](17-other-packages.md).

### Conas a gheobhaidh mé réidh leis na bogearraí breise go léir?

Mura dteastaíonn cláir mar Obsidian nó LibreOffice nó aon cheann den ábhar réamhshuiteáilte eile uait, is féidir leat iad a bhaint go han-éasca:

- **Pacáiste amháin ag an am:** rith _Bain > Pacáiste_ chun gach pacáiste atá suiteáilte a fheiceáil. Roghnaigh aon cheann ar mhaith leat a bhaint le `Tab`, ansin bain gach rud atá roghnaithe agat le `Return`.
- **Aipeanna gréasáin:** úsáid _Bain > Aip Ghréasáin_ chun aon cheann de na haipeanna gréasáin réamhshuiteáilte nach dteastaíonn uait a bhaint.
- **Gach rud in éineacht:** rith _Bain > Réamhshuiteálacha_ chun na breiseáin réamhshuiteáilte go léir (aipeanna gréasáin, TUIanna, agus feidhmchláir roghnacha) a scuabadh amach in aon iarracht amháin. Imíonn na heochracha aicearra a sheoladh iad leo, agus mar sin fágtar clár glan ceangaltán agat le líonadh le do chinn féin faoi _Socrú > Méarchlár > Ceangaltáin Eochracha_.

### Conas a chealaím nuashonrú a chuaigh amú?

Tosaigh ar ais isteach sa seat a thóg Omarchy roimh an nuashonrú. Féach [seatanna córais](48-system-snapshots.md).

### Conas a athraím mo phasfhocal?

Athraíonn _Nuashonraigh > Pasfhocal_ i roghchlár Omarchy do phasfhocal logála isteach agus pasfhocal an diosca le chéile. Féach [slándáil](49-security.md#changing-your-passwords).

### Conas a rithim Omarchy in aice le Windows?

Féach [déthosú le Windows](04-dual-boot-install.md). Chun Windows a rith taobh istigh de Omarchy ina ionad sin, féach [Windows VM](24-windows-vm.md).

## Méarchlár, clog, agus réigiún

### Conas a aistrím idir leagan amach méarchláir?

Roghnaigh na leagan amach atá uait faoi _Socrú > Méarchlár > Leagan Amach_ i roghchlár Omarchy, ansin brúigh `Super + I` chun dul tríothu in ord, agus `Super + Shift + I` chun dul ar ais. Taispeánann an barra uachtarach do leagan amach reatha nuair atá níos mó ná ceann amháin agat, agus is féidir leat cliceáil air chun aistriú freisin. Féach [Méarchlár, Luch, Trackpad](35-keyboard-mouse-trackpad.md).

### Conas a athraím formáid an chloig go 12 uair an chloig?

Cliceáil ar dheis ar an gclog sa bharra uachtarach chun dul trí na formáidí coitianta, lena n-áirítear na cinn 12 uair an chloig. Is féidir leat an fhormáid a shocrú go díreach freisin:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Taispeánfaidh sé seo Domhnach 10:55 AM.

### Conas a athraím mo chrios ama?

Rith _Socrú > Réigiún > Crios Ama_ i roghchlár Omarchy agus roghnaigh ón liosta. Nuair a thaistealaíonn tú, tugann Omarchy faoi deara go bhfuil an t-am áitiúil difriúil agus tairgeann sé aistriú. Má tá an crios ama ceart ach má tá an clog féin tar éis imeacht ó am, atosaíonn _Nuashonraigh > Am_ sioncrónú an ama duit.

## Líonra agus dioscaí

### Conas a athraím mo DNS, a roinnim mo Wi-Fi, nó a sheiceálaim luas mo cheangail?

Tá DNS faoi _Socrú > Líonra > DNS_, taispeánann _Socrú > Líonra > Cód QR_ cód is féidir le fón a scanadh chun dul isteach ar do Wi-Fi, agus tomhaiseann _Truicear > Tástáil Luais > Líonra_ do cheangal. Féach [líonrú](36-networking.md).

### Conas a sheiceálaim cé chomh tapa is atá mo diosca?

Tomhaiseann _Truicear > Tástáil Luais > Diosca_ luas beo léitheoireachta agus scríbhneoireachta ar do thiomántán, nó `omarchy disk speedtest` ón teirminéal.

## Printéirí agus taispeántais

### Conas a chuirim printéir leis?

Tá an priontáil socraithe agus ag rith díreach as an mbosca, ach ní bhíonn printéirí ar an líonra le feiceáil leo féin, mar sin cuireann tú gach ceann leis tú féin:

1. Oscail _Socruithe Priontála_ ón eangach aipeanna (`Super + Alt + Space`).
2. Roghnaigh _Cuir Leis_, agus tabhair nóiméad dó chun cuardach a dhéanamh. Faightear printéir atá plugáilte isteach trí USB, agus an chuid is mó de phrintéirí líonra, duit.
3. Mura bhfuil do cheannsa sa liosta, roghnaigh _Printéir Líonra > Internet Printing Protocol (ipp)_ agus cuir isteach a sheoladh. Inseoidh taispeáint an phrintéara féin nó a leathanach gréasáin duit cad é sin, rud éigin mar `192.168.1.50` de ghnáth le scuaine de `ipp/print`.
4. Roghnaigh _Ar Aghaidh_ agus roghnaigh tiománaí. Oibríonn printéir nua-aimseartha is fearr ar an bpróifíl gan tiománaí _IPP Everywhere_, agus teastaíonn tiománaí an tsamhail féin ó cheann níos sine.

Cliceáil ar dheis ar phrintéir agus roghnaigh _Socraigh mar Réamhshocrú_ chun a roghnú cé acu a théann do haipeanna chuige ar dtús, agus _Airíonna_ chun méid páipéir, priontáil dhá thaobh agus cáilíocht a shocrú.

Oibríonn priontáil chuig comhad PDF gan aon phrintéir ar chor ar bith.

### Conas a chuirim na callairí + an ceamara gréasáin ag obair ar mo Apple Studio Display?

Shílfeá gur chóir go n-oibreodh gach rud ach USB-C a plugáil isteach, ach ar an drochuair ní mar sin atá. Is é an réiteach atá aimsithe agam chun go n-oibreoidh sé go hiontaofa ná [cábla WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/) a úsáid. Ansin oibríonn na callairí agus an ceamara gréasáin go breá réidh.

Tá rialú gile do thaispeántais Apple (Studio agus XDR araon) ionsuite, ar na heochracha rialta gile méarchláir. Féach [monatóirí](34-monitors.md#apple-displays).

## Comhaid

### Conas a athraím cá sábháiltear seatanna scáileáin nó taifeadtaí scáileáin?

Téann seatanna scáileáin a shábháiltear go `~/Pictures/Screenshots` de réir réamhshocraithe. Chun eolaire eile a úsáid, cuir é seo le comhad faoi `~/.config/uwsm/env.d/` (mar `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Is féidir leat an rud céanna a dhéanamh do thaifeadtaí scáileáin ag baint úsáide as `OMARCHY_SCREENRECORD_DIR`.

Cruthaíonn Omasnap, an uirlis seatanna scáileáin, a eolaire seatanna scáileáin go huathoibríoch. Cruthaigh eolaire na dtaifeadtaí scáileáin tú féin, ansin atosaigh Omarchy chun go dtiocfaidh ceachtar athrú i bhfeidhm.
