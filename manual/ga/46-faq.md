# FAQ

### Conas a aistrím idir leagan amach méarchláir?

Roghnaigh na leagan amach atá uait faoi _Socrú > Méarchlár > Ionchuir Méarchláir_ i roghchlár Omarchy, ansin brúigh `Super + I` chun dul tríothu ceann ar cheann, agus `Super + Shift + I` chun dul ar ais. Taispeánann an barra do leagan amach reatha a luaithe a bhíonn níos mó ná ceann amháin agat, agus is féidir leat cliceáil air chun aistriú freisin. Féach [Méarchlár, Luch, Trackpad](34-keyboard-mouse-trackpad.md) le haghaidh tuilleadh eolais.

### Conas a athraím formáid an chloig go 12 uair an chloig?

Deaschliceáil an clog sa bharra chun dul trí na formáidí coitianta, na cinn 12 uair an chloig san áireamh. Is féidir leat an fhormáid a shocrú go díreach freisin:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Taispeánfaidh sé seo Dé Domhnaigh 10:55 AM.

### Conas a athraím mo chrios ama?

Rith _Socrú > Réigiún > Crios Ama_ i roghchlár Omarchy agus roghnaigh ón liosta. Má tá an crios ama ceart ach an clog féin tar éis imeacht ó am, atosaíonn _Nuashonrú > Am_ an sioncronú ama duit.

### Conas a athraím mo DNS, a roinnim mo Wi-Fi, nó a sheiceálaim luas mo cheangail?

Tá siad sin go léir i [líonrú](35-networking.md).

### Conas a sheiceálaim chomh tapa is atá mo dhiosca?

Tomhaiseann _Truicear > Tástáil Luais > Tástáil Luais Diosca_ luas beo léitheoireachta agus scríbhneoireachta ar do thiomántán, nó `omarchy disk speedtest` ón teirminéal.

### Conas a chuirim printéir leis?

Tá an phriontáil socraithe agus ag rith díreach as an mbosca, agus cuireann tú gach printéir leis tú féin ó _Socruithe Priontála_ sa láinseálaí feidhmchlár (`Super + Alt + Space`).

Roghnaigh _Cuir Leis_, agus tabhair nóiméad dó chun cuardach a dhéanamh: faightear printéir atá plugáilte isteach thar USB, agus an chuid is mó de phrintéirí líonra, duit. Mura bhfuil do cheannsa sa liosta, roghnaigh _Printéir Líonra > Internet Printing Protocol (ipp)_ agus cuir isteach a sheoladh — inseoidh taispeáint an phrintéara féin nó a leathanach gréasáin duit cad é sin, rud éigin cosúil le `192.168.1.50` de ghnáth le scuaine de `ipp/print`. Cuireann _Ar Aghaidh_ tiománaí ar fáil ansin, áit a n-oibríonn printéir nua-aimseartha is fearr ar an bpróifíl _IPP Everywhere_ gan tiománaí agus a dteastaíonn tiománaí an mhúnla féin ó cheann níos sine.

Deaschliceáil printéir agus roghnaigh _Socraigh mar Réamhshocrú_ chun a roghnú cé acu a théann do chuid feidhmchlár chuige ar dtús, agus _Airíonna_ chun méid páipéir, déthaobhach agus cáilíocht a shocrú.

Tá fionnachtain uathoibríoch, áit a dtaispeántar printéirí ar an líonra gan iad a chur leis, múchta go sealadach agus í á hathoibriú, agus is é sin an fáth gur leatsa an chéad chéim thuas seachas uathoibríoch. Oibríonn priontáil chuig comhad PDF gan printéir ar bith ar chor ar bith.

### Conas a athraím cá háit a sábháiltear seatanna scáileáin nó taifeadtaí scáileáin?

Téann seatanna scáileáin sábháilte go `~/Pictures/Screenshots` de réir réamhshocruithe. Chun eolaire eile a úsáid, cuir é seo le comhad faoi `~/.config/uwsm/env.d/` (cosúil le `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Is féidir leat an rud céanna a dhéanamh do thaifeadtaí scáileáin ag úsáid `OMARCHY_SCREENRECORD_DIR`.

Cruthaíonn Omasnap a eolaire seatanna scáileáin go huathoibríoch. Cruthaigh an t-eolaire taifeadtaí scáileáin tú féin, ansin atosaigh Omarchy chun go dtiocfaidh ceachtar athrú timpeallachta i bhfeidhm.

### Conas a chuirim na callairí + an ceamara gréasáin ag obair ar mo Apple Studio Display?

Shílfeá gur cheart go n-oibreodh gach rud díreach trí USB C a phlugáil isteach, ach ar an drochuair ní mar sin atá. Is é an réiteach a fuair mé chun é a chur ag obair go hiontaofa ná [an cábla WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/) a úsáid. Ansin oibríonn na callairí agus an ceamara gréasáin go binn.

Cuimhnigh go bhfuil rialú gile ionsuite agat in Omarchy do na Apple Displays (Studio agus XDR araon) ag úsáid na ngnáthchnaipe gile méarchláir.

### Conas a gheobhaidh mé réidh leis na bogearraí breise go léir?

Mura dteastaíonn cláir mar Obsidian nó LibreOffice nó aon cheann de na rudaí réamhshuiteáilte eile uait, is féidir leat iad a bhaint go han-éasca.

Rith _Bain > Pacáiste_ chun gach pacáiste atá suiteáilte a fheiceáil. Ansin is féidir leat aon phacáiste ar mhaith leat é a bhaint a roghnú le tab, agus tosú ag baint gach rud atá roghnaithe agat le return.

Agus is féidir leat _Bain > Feidhmchlár Gréasáin_ a úsáid ó roghchlár Omarchy chun aon cheann de na feidhmchláir ghréasáin réamhshuiteáilte nach dteastaíonn uait a bhaint.

Nó rith _Bain > Réamhshuiteálacha_ chun na breiseáin réamhshuiteáilte go léir — feidhmchláir ghréasáin, TUIanna, agus feidhmchláir roghnacha — a scuabadh amach in aon turas amháin. Imíonn na heochracha te a sheol iad leo, mar sin fágtar slate glan ceangail agat le líonadh le do chuid féin in `~/.config/hypr/bindings.lua`.

---

Le haghaidh earráidí agus píosaí briste, féach [an rannóg Fabhtcheartaithe](45-troubleshooting.md).
