# Do Théama Féin a Dhéanamh

Is fillteán é téama in `~/.config/omarchy/themes`. Is é croí an téama comhad amháin dathanna, `colors.toml`, a ndéanann Omarchy cumraíochtaí meaitseála de do gach aip a dtéamaíonn sé. Chomh fada is atá do théama taobh istigh den fhillteán sin, tá sé san áireamh sa roghchlár roghnaithe téamaí.

Tá trí bhealach ann chun ceann a dhéanamh:

- **Le gníomhaire.** Roghnaigh _Vibe Studios > Téama_ sa phainéal gníomhairí, oscail Theme Studio ón lainseálaí aipeanna, nó rith `omarchy studio theme`, agus déan cur síos ar chuma, ar ghiúmar, nó ar áit. Tarraingíonn Theme Studio an téama mar dheasc agus do ghníomhaire ag obair air. Cliceáil an deasc chun an roghchlár agus na painéil a fheiceáil, agus arís chun an páipéar balla amháin a fheiceáil, athraigh aon dath nó páipéar balla tú féin, agus brúigh _Cuir an téama i bhfeidhm_ nuair is maith leat é. Cuir tic le _Téama iomlán_ chun ceann a fháil le gach rud is féidir le téama a choinneáil: éadrom agus dorcha, coirnéil fuinneog, bearnaí agus imill, beochan, teirminéil thrédhearcacha, roghchláir, cúrsóirí, agus lógónna. Taispeánann _Sa téama seo_ a bhfuil ag téama agus cuireann sé leis a bhfuil in easnamh air, ionas gur féidir le ceann simplí fás ar ball.
- **De láimh.** Cóipeáil ceann de na téamaí atá ann cheana mar bhonn (féach in `/usr/share/omarchy/themes`), ansin athraigh é mar is mian leat.
- **Le Aether.** Ligeann feidhmchlár Aether atá san áireamh duit téama nua a chruthú le GUI álainn chun spraoi a bheith agat le dathanna agus cúlraí a chuardach. Tosaigh é ón eangach aipeanna ar `Super + Alt + Space`.

### Cad a théamaíonn colors.toml

Is é an príomhchomhad a chaithfidh tú a athrú ná `colors.toml`. Sainíonn sé an tacar dathanna a úsáidtear chun cumraíochtaí a ghiniúint do:

- An bhlaosc Omarchy ar fad (an barra barr, an roghchlár, fógraí, OSD, agus an scáileán glais) agus Hyprland
- An teirminéal (Foot/Alacritty/Ghostty/Kitty) agus btop
- Chrome agus brabhsálaithe Chromium eile
- Neovim, Helix, VSCode, agus Obsidian
- Aipeanna Qt, deilbhíní na n-aipeanna, an modh ionchuir, agus an roghnóir comhroinnte scáileáin
- Cúlsoilsiú an mhéarchláir
- Roinnt uirlisí AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mód éadrom

Má tá téama móid éadroim á dhéanamh agat, socraigh `mode = "light"` ag barr do `colors.toml`. Ansin péireálfar go huathoibríoch é le mód éadrom do na haipeanna go léir. (Oibríonn sé freisin comhad folamh darb ainm `light.mode` a chur i bhfréamh do théama.)

### Scáileáin tosaithe agus logála isteach

Tarraingíonn an scáileán a iarrann pasfhocal an tiomántáin ag am tosaithe, agus an scáileán logála isteach, lógó Omarchy i ndath `accent` do théama ar a `background`, agus an réimse pasfhocail ina `foreground` agus `red` le haghaidh pasfhocal mícheart. Níl aon rud breise le cur ar fáil dóibh, agus ní úsáidtear `unlock.png` ná `preview-unlock.png` téama. Ar ríomhairí Apple Silicon Mac, coinníonn scáileán pasfhocail an tiomántáin cuma réamhshocraithe Omarchy is cuma cén téama atá ann.

### Fuaim tosaithe

Is féidir le téama beannú duit le fuaim nuair a logálann tú isteach. Cuir `startup.mp3`, `startup.ogg` nó `startup.wav` thart ar dhá shoicind le fréamh do théama; gearrtar aon rud thar dhá shoicind go leith. Tá fuaimeanna tosaithe múchta go dtí go gcuireann tú ar siúl iad faoi _Cuma > Fuaimeanna > Tosú_, áit a seinntear fuaim an téama reatha freisin ionas gur féidir leat í a chloisteáil. Chun í a chloisteáil arís, rith `omarchy theme startup sound play`.

### Deilbhíní, cúrsóirí, spárálaí scáileáin agus clónna

Is féidir le téama dul thar dathanna agus a chuid féin de gach ceann a thabhairt leis. Taispeánann siad fad atá do théama ar siúl, agus tagann ar ais leis an gcéad téama eile a roghnaigh daoine iad féin:

- Coinníonn `icons/` deilbhíní aipeanna, leagtha amach cosúil le [tacar deilbhíní](39-themes.md).
- Coinníonn `cursors/` cúrsóirí luiche, leagtha amach cosúil le tacar cúrsóirí.
- Coinníonn `screensaver/` `screensaver.mp4` a dhéanann lúb, nó shader `screensaver.frag` le tarraingt ag an gcárta grafaicí.
- Coinníonn `fonts/` clónna don bharra, do roghchláir agus d'fhógraí. Roghnaíonn `family`, ainm an chló, agus `file`, a chomhad san fhillteán, ceann amháin: faoi `[font]` in `shell.toml` le haghaidh téama le `colors.toml`, nó faoi `[shell.font]` le haghaidh téama le `theme.toml`, ina bhfuil an téama ar fad agus a thagann in áit `colors.toml`. Coinníonn an teirminéal an cló a roghnaigh daoine.

### Aipeanna a théamú nach gcumhdaíonn Omarchy

Má úsáideann tú aip nach bhfuil sa liosta thuas, is féidir leat Omarchy a mhúineadh chun í a théamú tú féin le teimpléad. Cuir comhad in `~/.config/omarchy/themed/` ainmnithe i ndiaidh na cumraíochta a ghineann sé móide síneadh `.tpl`, agus scríobh an chumraíocht le `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` go `{{ color15 }}`, agus an chuid eile den phailéad mar shealbhóirí áite. Gach uair a athraíonn tú téamaí, athghintear an comhad le dathanna an téama sin.

Tá `alacritty.toml.tpl.sample` atá tráchtaithe go hiomlán sa fhillteán sin le cóipeáil uaidh. Liostaíonn sé gach athróg is féidir leat a úsáid, móide na modhnóirí `_strip` agus `_rgb` le haghaidh aipeanna ar mian leo a dathanna gan an `#` nó mar RGB deachúil. Tá tosaíocht ag do theimpléid thar theimpléid Omarchy féin, mar sin is féidir leat é seo a úsáid freisin chun an chaoi a dtéamaítear aip ionsuite a shárú.

### Do théama a dháileadh

Chun do théama a roinnt, cuir ar fhreastalaí git poiblí é, cosúil le GitHub. Ansin is féidir le daoine é a shuiteáil le _Cuma > Téama > Suiteáil_ sa roghchlár Omarchy (`Super + Space`) leis an URL sin.

Ainmnigh an repo `omarchy-[themename]-theme`, agus taispeánann an téama i gceart mar `[themename]` amháin sa roghchlár roghnaithe téamaí tar éis na suiteála. Éiríonn an `[themename]` sin ina ainm eolaire ar an téama, mar sin tá rialacha ann dó:

- Caithfidh sé tosú le litir, le digit, nó le underscore.
- Féadfaidh an chuid eile litreacha, digití, `.`, `_`, `+`, agus `-` a choinneáil.
- Déantar litreacha móra a ísliú duit.
- Diúltaítear aon rud eile, cosúil le spás, comhartha athfhriotail, nó carachtar neamh-Bhéarla, ag am suiteála.

Mar sin suiteálann `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, agus `omarchy-c++-theme` go breá.

Is féidir leat do théama a chur le [leathanach na dtéamaí breise](https://omarchy.org/themes/) trí iarratas tarraingthe a sheoladh chuig [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### A bhfuil i dtéama suiteáilte

Ba chóir go n-athródh suiteáil téama duine éigin an chuma atá ar do dheasc, ní an rud a ritheann sé go deo. Mar sin caitheann Omarchy go difriúil leis an dá chineál téama:

- **Téama a scríobhann tú féin** in `~/.config/omarchy/themes` is féidir leis aon rud is maith leat a choinneáil. Is é do ríomhaire agus do chomhad é, agus cuireann Omarchy é go léir i bhfeidhm.
- **Téama a suiteáladh ó repo duine éigin eile** le `omarchy theme install` coinníonn sé gach rud ar dath é, agus cailleann sé an dornán comhad a rithfeadh cód ar do ríomhaire.

A bhfuil á ligean titim ó théama suiteáilte, agus cén fáth:

| Comhad | Cén fáth a dtiteann sé amach |
| --- | --- |
| Aon chomhad `.lua` | Is Lua é `hyprland.lua` téama a ritheann do chumadóir ag am logála isteach |
| Cumraíochtaí an teirminéil (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Ainmníonn cumraíocht teirminéil an clár a thosaíonn do theirminéal |
| `vscode.json` | Ainmníonn sé síneadh VSCode le suiteáil |

Mura bhfuil `theme.toml` ag an téama, oibríonn gach rud eile go díreach mar a scríobh údar an téama é: coimeádtar `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, na cúlraí, na réamhamhairc, agus aon deilbhíní, cúrsóirí, spárálaí scáileáin agus clónna. Ní athghintear ach an rud a ligtear titim ó `colors.toml` ar do ríomhaire. Mar sin má tá téama á dháileadh agat, ná déan é a thógáil timpeall na gcomhad sin. Cuir na cumaí céanna in `theme.toml` ina ionad, agus oibreoidh siad do gach duine a shuiteálann é.

Aithníonn Omarchy an dá chineál óna chéile cibé an bhfuil a repo git féin taobh istigh ag an téama, arb é sin a fhágann `omarchy theme install` ina dhiaidh nuair a chlónálann sé.

## Comhad amháin don téama ar fad

Is féidir le `theme.toml` gach rud a choinneáil: na dathanna, cé chomh trédhearcach is atá teirminéil, leagan amach na bhfuinneog, bearnaí, coirnéil, scáileanna agus beochan, an barra, an roghchlár agus na painéil, cúrsóirí na luiche, agus an lógó in About. Ansin ní shuíonn ach na pictiúir in aice leis, agus déantar neamhaird de na comhaid níos sine. Is féidir leis leagan éadrom agus leagan dorcha den téama a choinneáil freisin:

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

Athraigh eatarthu le `omarchy theme mode light` agus `omarchy theme mode dark`. [Liostaítear gach socrú anseo](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
