# Do Théama Féin a Dhéanamh

Is fillteán é téama in `~/.config/omarchy/themes`. Is é a chroí comhad dathanna amháin, `colors.toml`, a ndéanann Omarchy cumraíochtaí meaitseála de do gach aip a théamaíonn sé. Fad is atá do théama taobh istigh den fhillteán sin, tá sé san áireamh sa roghchlár roghnaithe téamaí.

Tá trí bhealach ann chun ceann a dhéanamh:

- **Le gníomhaire.** Roghnaigh _Vibe Studios > Theme_ sa phainéal gníomhairí, oscail Theme Studio ón lainseálaí aipeanna, nó rith `omarchy studio theme`, agus déan cur síos ar chuma, ar ghiúmar, nó ar áit. Tarraingíonn Theme Studio an téama mar dheasc fad is atá do ghníomhaire ag obair air. Malartaigh é idir fuinneoga, an roghchlár agus painéil, agus an páipéar balla amháin, athraigh aon dath nó páipéar balla tú féin, agus brúigh _Cuir an téama i bhfeidhm_ nuair is maith leat é. Roghnaigh _Téama iomlán_ chun ceann a fháil ina bhfuil gach rud is féidir a bheith i dtéama: éadrom agus dorcha, coirnéil fuinneoige, bearnaí agus imill, beochan, teirminéil thrédhearcacha, roghchláir, cúrsóirí, agus lógónna. Cuireann _Cuir leis an téama seo_ leis an méid atá in easnamh ar théama, mar sin is féidir le ceann simplí fás níos déanaí.
- **De láimh.** Cóipeáil ceann de na téamaí atá ann cheana mar bhonn (féach in `/usr/share/omarchy/themes`), ansin athraigh é mar is mian leat.
- **Le Aether.** Ligeann an aip Aether atá san áireamh duit téama nua a chruthú le GUI álainn chun spraoi a bhaint as dathanna agus cúlraí a chuardach. Tosaigh é ón eangach aipeanna ar `Super + Alt + Space`.

### Cad a théamaíonn colors.toml

Is é `colors.toml` an príomhchomhad a chaithfidh tú a athrú. Sainmhíníonn sé an tacar dathanna a úsáidtear chun cumraíochtaí a ghiniúint do:

- An bhlaosc Omarchy ar fad (barra uachtarach, roghchlár, fógraí, OSD, agus scáileán glais) agus Hyprland
- An teirminéal (Foot/Alacritty/Ghostty/Kitty) agus btop
- Chrome agus brabhsálaithe Chromium eile
- Neovim, Helix, VSCode, agus Obsidian
- Aipeanna Qt, deilbhíní na n-aipeanna, an modh ionchuir, agus an roghnóir comhroinnte scáileáin
- Soilsiú cúil an mhéarchláir
- Roinnt uirlisí AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mód éadrom

Má tá téama móid éadroim á dhéanamh agat, socraigh `mode = "light"` ag barr do `colors.toml`. Ansan beidh sé péireáilte go huathoibríoch le mód éadrom do na haipeanna go léir. (Oibríonn sé freisin má scaoileann tú comhad folamh darb ainm `light.mode` i bhfréamh do théama.)

### Scáileáin tosaithe agus logála isteach

Tarraingíonn an scáileán a iarrann pasfhocal an tiomántáin ag am tosaithe, agus an scáileán logála isteach, lógó Omarchy i ndath `accent` do théama ar a `background`, agus an réimse pasfhocail ina `foreground` agus `red` do phasfhocal mícheart. Níl aon rud breise le seoladh chucu, ach is féidir le téama: glacann `splash/unlock.png` áit an lógó, agus glacann `splash/shutdown.png` áit dheilbhín an scáileáin múchta. Caitear le híomhánna beaga suas le 320 faoi 200 picteilín mar ealaín picteilíní agus méadaítear iad i gcéimeanna iomlána; taispeántar íomhánna níos mó go réidh ag lántaifeach (suas le 1920 faoi 1200 don díghlasáil agus 960 faoi 540 don múchadh). Chun ceann a chur ag gluaiseacht, cuir a chéad fhrámaí eile in aice leis mar `unlock-2.png`, `unlock-3.png` agus mar sin de (nó `shutdown-2.png`), suas le 16 cinn den mhéid chéanna: seinneann an pictiúr díghlasála fad is atá an tiomántán á dhíghlasáil, agus an pictiúr múchta go dtí go mbeidh an meaisín múchta. Ní úsáidtear `unlock.png` nó `preview-unlock.png` in aice le `colors.toml`. Ar Macanna Apple Silicon, coinníonn scáileán phasfhocail an tiomántáin cuma réamhshocraithe Omarchy cibé téama atá ann.

### Fuaim tosaithe

Is féidir le téama beannú duit le fuaim nuair a logálann tú isteach. Cuir `startup.mp3`, `startup.ogg` nó `startup.wav` de thart ar dhá shoicind le fréamh do théama; gearrtar aon rud thar dhá shoicind go leith. Tá fuaimeanna tosaithe múchta go dtí go gcuireann tú ar siúl iad faoi _Dealramh > Fuaimeanna > Tosú_, a sheinneann fuaim an téama reatha freisin ionas gur féidir leat í a chloisteáil. Chun í a chloisteáil arís, rith `omarchy theme startup sound play`.

### Deilbhíní, cúrsóirí, spárálaí scáileáin agus clónna

Is féidir le téama dul thar dathanna agus a chuid féin de gach ceann acu a thabhairt leis. Taispeántar iad fad is atá do théama ar siúl, agus tagann an méid a bhí roghnaithe ag daoine iad féin ar ais leis an gcéad cheann eile:

- Tá deilbhíní aipeanna in `icons/`, leagtha amach mar [shraith deilbhíní](39-themes.md). Chun sraith atá ag Omarchy cheana a úsáid, ainmnigh í in `theme.toml` ina ionad sin: `name = "Cutout"` faoi `[icons]`. Leis an dá cheann, téann do dheilbhíní thar an tsraith sin.
- Tá cúrsóirí luchóige in `cursors/`, leagtha amach mar shraith cúrsóirí.
- Tá `screensaver.mp4` a lúbann in `screensaver/`, nó scáthán `screensaver.frag` don chárta grafaicí le tarraingt.
- Tá clónna don bharra, do na roghchláir agus do na fógraí in `fonts/`. Roghnaíonn `family`, ainm an chló, agus `file`, a chomhad san fhillteán, ceann amháin: faoi `[font]` in `shell.toml` do théama a bhfuil `colors.toml` aige, nó faoi `[shell.font]` do cheann a bhfuil `theme.toml` aige, a choinníonn an téama ar fad agus a ghlacann áit `colors.toml`. Coinníonn an teirminéal an cló a roghnaigh daoine, mura bhfuil `font` ag `theme.toml` faoi `[terminal]`.

### Aipeanna nach gclúdaíonn Omarchy a théamú

Má úsáideann tú aip nach bhfuil sa liosta thuas, is féidir leat a mhúineadh do Omarchy í a théamú tú féin le teimpléad. Scaoil comhad in `~/.config/omarchy/themed/` ainmnithe i ndiaidh na cumraíochta a ghineann sé móide síneadh `.tpl`, agus scríobh an chumraíocht le `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` trí `{{ color15 }}`, agus an chuid eile den phailéad mar ionadaithe. Gach uair a mhalartaíonn tú téamaí, athghintear an comhad le dathanna an téama sin.

Tá `alacritty.toml.tpl.sample` atá tuairiscithe go hiomlán san fhillteán sin le cóipeáil uaidh. Liostaíonn sé gach athróg is féidir leat a úsáid, móide na modhnóirí `_strip` agus `_rgb` d'aipeanna ar mian leo a ndathanna gan an `#` nó mar RGB deachúlach. Tá tosaíocht ag do theimpléid ar theimpléid Omarchy féin, mar sin is féidir leat é seo a úsáid freisin chun an chaoi a dtéamaítear aip ionsuite a shárú.

### Do théama a dháileadh

Chun do théama a roinnt, cuir ar fhreastalaí git poiblí é, ar nós GitHub. Ansin is féidir le daoine é a shuiteáil leis an URL sin trí _Dealramh > Téama > Suiteáil_ a úsáid sa roghchlár Omarchy (`Super + Space`).

Ainmnigh an stór `omarchy-[themename]-theme`, agus taispeántar an téama i gceart mar `[themename]` amháin sa roghchlár roghnaithe téamaí tar éis na suiteála. Éiríonn an `[themename]` sin ina ainm eolaire ar an téama, mar sin tá rialacha dó:

- Caithfidh sé tosú le litir, le digit, nó le fostríce.
- Is féidir litreacha, digití, `.`, `_`, `+`, agus `-` a bheith sa chuid eile.
- Déantar litreacha móra a ísliú duit.
- Diúltaítear ag am suiteála d'aon rud eile, ar nós spáis, comhartha athfhriotail, nó carachtar neamh-Bhéarla.

Mar sin suiteálann `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, agus `omarchy-c++-theme` go léir gan fadhb.

Is féidir do théama a chur leis [an leathanach téamaí breise](https://omarchy.org/themes/) trí iarratas tarraingthe a sheoladh chuig [stór omarchy-site](https://github.com/omacom-io/omarchy-site).

### Cad is féidir a bheith i dtéama suiteáilte

Ba chóir go n-athródh suiteáil téama duine éigin an chuma atá ar do dheasc, ní an méid a ritheann sé choíche. Mar sin caitheann Omarchy leis an dá chineál téama go difriúil:

- **Téama a scríobhann tú féin** in `~/.config/omarchy/themes`, is féidir aon rud is mian leat a bheith ann. Is é do mheaisín agus do chomhad é, agus cuireann Omarchy é go léir i bhfeidhm.
- **Téama a suiteáladh ó stór duine éigin eile** le `omarchy theme install`, coinníonn sé gach rud a bhaineann le dath, agus cailleann sé an dornán comhad a rithfeadh cód ar do mheaisín.

An méid a chaitear amach ó théama suiteáilte, agus cén fáth:

| Comhad | Cén fáth a gcaitear amach é |
| --- | --- |
| Aon chomhad `.lua` | Is Lua é `hyprland.lua` téama a ritheann do chumadóir ag logáil isteach |
| Na cumraíochtaí teirminéil (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Ainmníonn cumraíocht teirminéil an clár a thosaíonn do theirminéal |
| `vscode.json` | Ainmníonn sé síneadh VSCode atá le suiteáil |

Mura bhfuil `theme.toml` ag an téama, oibríonn gach rud eile go díreach mar a scríobh údar an téama é fós: coimeádtar `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, na cúlraí, na réamhamhairc, agus aon deilbhíní, cúrsóirí, spárálaí scáileáin agus clónna go léir. Ní athghintear ach an méid a caitheadh amach ó `colors.toml` ar do mheaisín. Mar sin má tá téama á dháileadh agat, ná tóg é timpeall na gcomhad sin. Cuir na cumaí céanna in `theme.toml` ina ionad sin, agus oibríonn siad do gach duine a shuiteálann é.

Déanann Omarchy idirdhealú idir an dá chineál de réir an bhfuil a stór git féin taobh istigh den téama, agus sin a fhágann `omarchy theme install` ina dhiaidh nuair a chlónálann sé é.

## Comhad amháin don téama ar fad

Is féidir le `theme.toml` gach rud a choinneáil: na dathanna, cé chomh trédhearcach is atá teirminéil, leagan amach na bhfuinneog, bearnaí, coirnéil, scáthanna, beochan, barraí teidil agus frámaí pictiúr, an barra, an roghchlár agus na painéil, cúrsóirí na luchóige, agus an lógó in About. Is féidir leis an barra, an duga agus na deilbhíní ar an deasc a shocrú freisin, agus tagann do chuid féin ar ais nuair a mhalartaíonn tú go téama eile. Ansin ní shuíonn ach na pictiúir in aice leis, agus déantar neamhaird de na comhaid níos sine. Is féidir leagan éadrom agus leagan dorcha den téama a bheith ann freisin:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Malartaigh eatarthu le `omarchy theme mode light` agus `omarchy theme mode dark`. [Tá gach socrú liostaithe anseo](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
