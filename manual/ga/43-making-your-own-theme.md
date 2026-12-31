# Do Théama Féin a Dhéanamh

Is fillteán é téama i `~/.config/omarchy/themes`. Is é a chroí comhad amháin dathanna, `colors.toml`, a ndéanann Omarchy cumraíochtaí meaitseála de do gach aip a théamaíonn sé. Chomh fada is atá do théama istigh sa bhfillteán sin, tá sé san áireamh i roghchlár roghnúcháin na dtéamaí.

Tá trí bhealach ann chun ceann a dhéanamh:

- **Le gníomhaire.** Roghnaigh _Vibe Studios > Theme_ sa phainéal gníomhairí, oscail Theme Studio ón tosaitheoir aipeanna, nó rith `omarchy studio theme`, agus déan cur síos ar chuma, ar ghiúmar, nó ar áit. Tarraingíonn Theme Studio an téama mar dheasc agus do ghníomhaire ag obair air. Cliceáil an deasc chun an roghchlár agus na painéil a fheiceáil, agus arís chun an páipéar balla amháin a fheiceáil, athraigh aon dath nó páipéar balla tú féin, agus brúigh _Apply theme_ nuair is maith leat é. Cuir tic le _A full theme_ chun ceann a fháil ina bhfuil gach rud is féidir le téama a choinneáil: éadrom agus dorcha, coirnéil fuinneoge, bearnaí agus teorainneacha, beochana, teirminéil thrédhearcacha, roghchláir, cúrsóirí, agus lógónna. Taispeánann _In this theme_ cad atá ag téama agus cuireann sé leis an méid atá in easnamh air, mar sin is féidir le ceann simplí fás níos déanaí.
- **De láimh.** Cóipeáil ceann de na téamaí atá ann cheana mar bhunús (féach in `/usr/share/omarchy/themes`), ansin athraigh é de réir do thaitnimh.
- **Le Aether.** Ligeann feidhmchlár Aether, atá san áireamh, duit téama nua a chruthú le GUI álainn chun spraoi a bheith agat le dathanna agus cúlraí a chuardach. Tosaigh é ón eangach aipeanna ar `Super + Alt + Space`.

### Cad a théamaíonn colors.toml

Is é `colors.toml` an príomhchomhad a chaithfidh tú a athrú. Sainíonn sé an tacar dathanna a úsáidtear chun cumraíochtaí a ghiniúint le haghaidh:

- Blaosc iomlán Omarchy (an barra barr, an roghchlár, fógraí, OSD, agus an scáileán glais) agus Hyprland
- An teirminéal (Foot/Alacritty/Ghostty/Kitty) agus btop
- Chrome agus brabhsálaithe Chromium eile
- Neovim, Helix, VSCode, agus Obsidian
- Aipeanna Qt, deilbhíní na n-aipeanna, an modh ionchuir, agus roghnóir comhroinnte an scáileáin
- Cúlsolas an mhéarchláir
- Roinnt uirlisí AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mód éadrom

Má tá téama móid éadroim á dhéanamh agat, socraigh `mode = "light"` ag barr do `colors.toml`. Ansin péireálfar é go huathoibríoch le mód éadrom do na haipeanna go léir. (Oibríonn sé freisin comhad folamh darb ainm `light.mode` a scaoileadh isteach i bhfréamh do théama.)

### Scáileáin tosaithe agus logála isteach

Tarraingíonn an scáileán a iarrann pasfhocal an tiomántáin ag tosú, agus an scáileán logála isteach, lógó Omarchy i dath `accent` do théama ar a `background`, agus an réimse pasfhocail ina `foreground` agus `red` le haghaidh pasfhocal mícheart. Níl aon rud breise le seoladh leo, ach is féidir le téama: glacann `splash/unlock.png` áit an lógó, agus glacann `splash/shutdown.png` áit dheilbhín an scáileáin múchta. Caitear le híomhánna beaga suas go 320 faoi 200 picteilín mar ealaín picteilín agus méadaítear iad i gcéimeanna iomlána; rindreálann íomhánna níos mó go réidh ag taifeach iomlán (suas go 1920 faoi 1200 le haghaidh díghlasála agus 960 faoi 540 le haghaidh múchta). Chun ceann a chur ag gluaiseacht, cuir a chéad fhrámaí eile in aice leis mar `unlock-2.png`, `unlock-3.png` agus mar sin de (nó `shutdown-2.png`), suas go 16 den mhéid chéanna: seinntear an pictiúr díghlasála fad a dhíghlasálann an tiomántán, agus an pictiúr múchta go dtí go mbíonn an meaisín múchta. Ní úsáidtear `unlock.png` nó `preview-unlock.png` in aice le `colors.toml`. Ar Macanna Apple Silicon, coinníonn scáileán pasfhocail an tiomántáin cuma réamhshocraithe Omarchy beag beann ar an téama.

### Fuaim tosaithe

Is féidir le téama beannú duit le fuaim nuair a logálann tú isteach. Cuir `startup.mp3`, `startup.ogg` nó `startup.wav` de thart ar dhá shoicind le fréamh do théama; gearrtar aon rud thar dhá shoicind go leith. Bíonn fuaimeanna tosaithe múchta go dtí go gcuireann tú ar siúl iad faoi _Appearance > Sounds > Startup_, a sheinneann fuaim an téama reatha freisin ionas gur féidir leat í a chloisteáil. Chun í a chloisteáil arís, rith `omarchy theme startup sound play`.

### Deilbhíní, cúrsóirí, spárálaí scáileáin agus clónna

Is féidir le téama dul thar dhathanna agus a chuid féin de gach ceann a thabhairt leis. Taispeántar iad fad atá do théama ar siúl, agus tagann an méid a bhí roghnaithe ag daoine iad féin ar ais leis an gcéad cheann eile:

- Coinníonn `icons/` deilbhíní aipeanna, leagtha amach cosúil le [tacar deilbhíní](39-themes.md). Chun tacar atá ag Omarchy cheana a úsáid, ainmnigh é in `theme.toml` ina ionad: `name = "Cutout"` faoi `[icons]`. Leis an dá rud, téann do dheilbhíní os cionn an tacair sin.
- Coinníonn `cursors/` cúrsóirí luiche, leagtha amach cosúil le tacar cúrsóirí.
- Coinníonn `screensaver/` `screensaver.mp4` a dhéanann lúb, nó scáthánóir `screensaver.frag` le go dtarraingeoidh an cárta grafaicí é.
- Coinníonn `fonts/` clónna don bharra, do na roghchláir agus do na fógraí. Roghnaíonn `family`, ainm an chló, agus `file`, a chomhad sa bhfillteán, ceann: faoi `[font]` in `shell.toml` le haghaidh téama a bhfuil `colors.toml` aige, nó faoi `[shell.font]` le haghaidh ceann a bhfuil `theme.toml` aige, a choinníonn an téama iomlán agus a ghlacann áit `colors.toml`. Coinníonn an teirminéal an cló a roghnaigh daoine, mura bhfuil `font` ag `theme.toml` faoi `[terminal]`.

### Aipeanna a théamaíocht nach gclúdaíonn Omarchy

Má úsáideann tú aip nach bhfuil sa liosta thuas, is féidir leat a mhúineadh do Omarchy é a théamaíocht tú féin le teimpléad. Buail comhad isteach in `~/.config/omarchy/themed/` ainmnithe i ndiaidh na cumraíochta a ghineann sé móide síneadh `.tpl`, agus scríobh an chumraíocht le `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` go `{{ color15 }}`, agus an chuid eile den phailéad mar ionadaithe. Gach uair a aistríonn tú téamaí, athghintear an comhad le dathanna an téama sin.

Tá `alacritty.toml.tpl.sample` lán-nótaí tráchta sa bhfillteán sin le cóipeáil uaidh. Liostaíonn sé gach athróg is féidir leat a úsáid, móide na modhnóirí `_strip` agus `_rgb` le haghaidh aipeanna a dteastaíonn a ndathanna uathu gan an `#` nó mar RGB deachúil. Tugtar tús áite do do theimpléid thar theimpléid Omarchy féin, mar sin is féidir leat é seo a úsáid freisin chun an chaoi a dtéamaítear aip ionsuite a shárú.

### Do théama a dháileadh

Chun do théama a roinnt, cuir ar fhreastalaí git poiblí é, cosúil le GitHub. Ansin is féidir le daoine é a shuiteáil le _Appearance > Theme > Install_ i roghchlár Omarchy (`Super + Space`) leis an URL sin.

Ainmnigh an repo `omarchy-[themename]-theme`, agus taispeántar an téama i gceart mar `[themename]` amháin i roghchlár roghnúcháin na dtéamaí tar éis na suiteála. Éiríonn an `[themename]` sin ina ainm eolaire ar an téama, mar sin tá rialacha ann dó:

- Caithfidh sé tosú le litir, le digit, nó le fostríoc.
- Féadfaidh an chuid eile litreacha, digití, `.`, `_`, `+`, agus `-` a choinneáil.
- Íslítear litreacha móra ar do shon.
- Diúltaítear d'aon rud eile, cosúil le spás, comhartha athfhriotail, nó carachtar nach carachtar Béarla é, ag am na suiteála.

Mar sin suiteálann `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, agus `omarchy-c++-theme` go breá.

Is féidir leat do théama a chur le [leathanach na dtéamaí breise](https://omarchy.org/themes/) trí iarratas tarraingthe a sheoladh chuig [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Cad is féidir a bheith i dtéama suiteáilte

Ba chóir go n-athródh suiteáil téama duine éigin cuma do dheisce, ní an méid a ritheann sé choíche. Mar sin caitheann Omarchy leis an dá chineál téama ar bhealach difriúil:

- **Téama a scríobhann tú féin** in `~/.config/omarchy/themes`, is féidir leis aon rud is maith leat a choinneáil. Is é do mheaisín agus do chomhad é, agus cuireann Omarchy é go léir i bhfeidhm.
- **Téama a suiteáladh ó repo duine eile** le `omarchy theme install`, coinníonn sé gach rud ar dath é, agus cailleann sé an dornán beag comhad a rithfeadh cód ar do mheaisín.

An méid a scaoiltear ó théama suiteáilte, agus an fáth:

| Comhad | An fáth a scaoiltear é |
| --- | --- |
| Aon chomhad `.lua` | Is é `hyprland.lua` téama Lua a ritheann do chumadóir ag logáil isteach |
| Cumraíochtaí an teirminéil (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Ainmníonn cumraíocht teirminéil an clár a thosaíonn do theirminéal |
| `vscode.json` | Ainmníonn sé síneadh VSCode le suiteáil |

Mura bhfuil `theme.toml` ag an téama, oibríonn gach rud eile fós díreach mar a scríobh údar an téama é: coinnítear `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, na cúlraí, na réamhamhairc, agus aon deilbhíní, cúrsóirí, spárálaí scáileáin agus clónna. Ní athghintear ach an méid a scaoileadh ó `colors.toml` ar do mheaisín. Mar sin má tá tú ag dáileadh téama, ná tóg é thart ar na comhaid sin. Cuir na cuma chéanna in `theme.toml` ina ionad, agus oibreoidh siad do gach duine a shuiteálann é.

Déanann Omarchy idirdhealú idir an dá chineál de réir an bhfuil a repo git féin istigh sa téama, ar é sin an méid a fhágann `omarchy theme install` ina dhiaidh nuair a chlónálann sé.

## Comhad amháin don téama iomlán

Is féidir le `theme.toml` gach rud a choinneáil: na dathanna, cé chomh trédhearcach is atá teirminéil, leagan amach na bhfuinneog, bearnaí, coirnéil, scáthanna, beochana, barraí teidil agus frámaí pictiúir, an barra, an roghchlár agus na painéil, cúrsóirí na luiche, agus an lógó in About. Is féidir leis an barra, an duga agus na deilbhíní ar an deasc a shocrú freisin, agus bíonn do chuid féin ar ais nuair a aistríonn tú go téama eile. Ansin ní shuíonn ach na pictiúir in aice leis, agus déantar neamhaird de na comhaid níos sine. Is féidir leis leagan éadrom agus leagan dorcha den téama a choinneáil freisin:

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

Aistrigh eatarthu le `omarchy theme mode light` agus `omarchy theme mode dark`. [Tá gach socrú liostaithe anseo](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
