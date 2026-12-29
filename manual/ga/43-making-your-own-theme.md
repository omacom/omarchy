# Do Théama Féin a Dhéanamh

Is fillteán i `~/.config/omarchy/themes` é téama. Is é croí an téama comhad dathanna amháin, `colors.toml`, a iompaíonn Omarchy ina chumraíochtaí meaitseála do gach feidhmchlár a théamaíonn sé. Chomh fada is a bhíonn do théama taobh istigh den fhillteán sin, bíonn sé san áireamh i roghchlár roghnúcháin na dtéamaí.

Tá trí bhealach ann chun ceann a dhéanamh:

- **Le gníomhaire.** Roghnaigh _Vibe Studios > Téama_ sa phainéal gníomhairí, oscail Theme Studio ón lainseálaí feidhmchlár, nó rith `omarchy studio theme`, agus cuir síos ar chuma, ar ghiúmar, nó ar áit. Tarraingíonn Theme Studio an téama mar dheasc agus do ghníomhaire ag obair air. Cliceáil an deasc chun an roghchlár agus na painéil a fheiceáil, agus arís chun an páipéar balla amháin a fheiceáil, athraigh aon dath nó páipéar balla tú féin, agus brúigh _Cuir an téama i bhfeidhm_ nuair a thaitníonn sé leat. Cuir tic le _Téama iomlán_ chun ceann a fháil le gach rud is féidir a bheith i dtéama: geal agus dorcha, coirnéil fuinneog, bearnaí agus teorainneacha, beochana, teirminéil thrédhearcacha, roghchláir, cúrsóirí, agus lógónna. Taispeánann _Sa téama seo_ a bhfuil i dtéama agus cuireann sé leis a bhfuil in easnamh air, ionas gur féidir le ceann simplí fás ar ball.
- **De láimh.** Cóipeáil ceann de na téamaí atá ann cheana mar bhonn (féach in `/usr/share/omarchy/themes`), ansin athraigh é mar is áil leat.
- **Le Aether.** Ligeann an feidhmchlár Aether atá san áireamh duit téama nua a chruthú le GUI álainn chun spraoi a bheith agat le dathanna agus cúlraí a chuardach. Tosaigh é ón eangach feidhmchlár ar `Super + Alt + Space`.

### Cad a théamaíonn colors.toml

Is é `colors.toml` an príomhchomhad a chaithfidh tú a athrú. Sainíonn sé an tacar dathanna a úsáidtear chun cumraíochtaí a ghiniúint do:

- An bhlaosc Omarchy ar fad (an barra uachtarach, an roghchlár, na fógraí, an OSD, agus an scáileán glais) agus Hyprland
- An teirminéal (Foot/Alacritty/Ghostty/Kitty) agus btop
- Chrome agus brabhsálaithe Chromium eile
- Neovim, Helix, VSCode, agus Obsidian
- Feidhmchláir Qt, deilbhíní na bhfeidhmchlár, an modh ionchuir, agus an roghnóir scáileánroinnte
- Soilsiú cúil an mhéarchláir
- Roinnt uirlisí AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mód geal

Má tá téama sa mhód geal á dhéanamh agat, socraigh `mode = "light"` ag barr do `colors.toml`. Ansin péireálfar go huathoibríoch leis an mód geal é do na feidhmchláir ar fad. (Oibríonn sé freisin má scaoileann tú comhad folamh darb ainm `light.mode` i bhfréamh do théama.)

### Scáileáin tosaithe agus logála isteach

Tarraingíonn an scáileán a iarrann pasfhocal an tiomántáin ag an tosú, agus an scáileán logála isteach, lógó Omarchy i ndath `accent` do théama ar a `background`, agus an réimse pasfhocail ina `foreground` agus `red` le haghaidh pasfhocal mícheart. Níl aon rud breise le cur ar fáil dóibh, ach is féidir le téama é seo a dhéanamh: glacann `splash/unlock.png` áit an lógó, agus glacann `splash/shutdown.png` áit dheilbhín an scáileáin múchta. Caitear le híomhánna beaga suas le 320 faoi 200 picteilín mar ealaín picteilíní agus méadaítear iad i gcéimeanna iomlána; rindreáiltear íomhánna níos mó go réidh ag lántaifeach (suas le 1920 faoi 1200 don díghlasáil agus 960 faoi 540 don mhúchadh). Ní úsáidtear `unlock.png` nó `preview-unlock.png` in aice le `colors.toml`. Ar Mhic Apple Silicon, coinníonn scáileán pasfhocal an tiomántáin cuma réamhshocraithe Omarchy is cuma cén téama atá ann.

### Fuaim tosaithe

Is féidir le téama beannú duit le fuaim nuair a logálann tú isteach. Cuir `startup.mp3`, `startup.ogg` nó `startup.wav` de thart ar dhá shoicind le fréamh do théama; gearrtar aon rud thar dhá shoicind go leith. Bíonn fuaimeanna tosaithe múchta go dtí go gcuireann tú ar siúl iad faoi _Dealramh > Fuaimeanna > Tosú_, a sheinneann fuaim an téama reatha freisin ionas gur féidir leat í a chloisteáil. Chun í a chloisteáil arís, rith `omarchy theme startup sound play`.

### Deilbhíní, cúrsóirí, spárálaí scáileáin agus clónna

Is féidir le téama dul thar dathanna agus a chuid féin de gach ceann acu a thabhairt leis. Taispeántar iad agus do théama ar siúl, agus tagann an méid a bhí roghnaithe ag daoine iad féin ar ais leis an gcéad téama eile:

- Coinníonn `icons/` deilbhíní feidhmchlár, leagtha amach cosúil le [tacar deilbhíní](39-themes.md).
- Coinníonn `cursors/` cúrsóirí luiche, leagtha amach cosúil le tacar cúrsóirí.
- Coinníonn `screensaver/` `screensaver.mp4` a lúbann, nó scáthaitheoir `screensaver.frag` don chárta grafaicí le tarraingt.
- Coinníonn `fonts/` clónna don bharra, do na roghchláir agus do na fógraí. Roghnaíonn `family`, ainm an chló, agus `file`, a chomhad san fhillteán, ceann amháin: faoi `[font]` in `shell.toml` do théama le `colors.toml`, nó faoi `[shell.font]` do théama le `theme.toml`, a choinníonn an téama ar fad agus a ghlacann áit `colors.toml`. Coinníonn an teirminéal an cló a roghnaigh daoine, mura bhfuil `font` faoi `[terminal]` ag `theme.toml`.

### Feidhmchláir nach gcumhdaíonn Omarchy a théamú

Má úsáideann tú feidhmchlár nach bhfuil sa liosta thuas, is féidir leat a mhúineadh do Omarchy é a théamú tú féin le teimpléad. Scaoil comhad in `~/.config/omarchy/themed/` a ainmnítear i ndiaidh na cumraíochta a ghineann sé móide iarmhír `.tpl`, agus scríobh an chumraíocht le `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` go `{{ color15 }}`, agus an chuid eile den phailéad mar shealbhóirí áite. Gach uair a athraíonn tú téamaí, athghintear an comhad le dathanna an téama sin.

Tá `alacritty.toml.tpl.sample` lán-nótaí san fhillteán sin le cóipeáil uaidh. Liostaíonn sé gach athróg is féidir leat a úsáid, móide na modhnóirí `_strip` agus `_rgb` d'fheidhmchláir ar mian leo a ndathanna gan an `#` nó mar RGB deachúil. Tá tosaíocht ag do theimpléid ar theimpléid Omarchy féin, mar sin is féidir leat é seo a úsáid freisin chun an chaoi a dtéamaítear feidhmchlár ionsuite a shárú.

### Do théama a dháileadh

Chun do théama a roinnt, cuir ar fhreastalaí git poiblí é, cosúil le GitHub. Ansin is féidir le daoine é a shuiteáil le _Dealramh > Téama > Suiteáil_ i roghchlár Omarchy (`Super + Space`) leis an URL sin.

Ainmnigh an stór `omarchy-[themename]-theme`, agus taispeántar an téama i gceart mar `[themename]` amháin i roghchlár roghnúcháin na dtéamaí tar éis na suiteála. Éiríonn an `[themename]` sin ina ainm eolaire ar an téama, mar sin tá rialacha ann dó:

- Caithfidh sé tosú le litir, le digit, nó le fostríce.
- Is féidir leis an gcuid eile litreacha, digití, `.`, `_`, `+`, agus `-` a choinneáil.
- Íslítear ceannlitreacha duit.
- Diúltaítear d'aon rud eile, cosúil le spás, comhartha athfhriotail, nó carachtar neamh-Bhéarla, tráth na suiteála.

Mar sin suiteálann `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, agus `omarchy-c++-theme` go breá ar fad.

Is féidir leat do théama a chur le [leathanach na dtéamaí breise](https://omarchy.org/themes/) trí iarratas tarraingthe a sheoladh chuig [stór omarchy-site](https://github.com/omacom-io/omarchy-site).

### Cad is féidir a bheith i dtéama suiteáilte

Ba cheart go n-athródh suiteáil téama duine éigin an chuma atá ar do dheasc, ní an méid a ritheann sé go deo. Mar sin caitheann Omarchy leis an dá chineál téama ar bhealach difriúil:

- **Téama a scríobhann tú féin** in `~/.config/omarchy/themes` is féidir leis aon rud is mian leat a choinneáil. Is é do mheaisín agus do chomhad é, agus cuireann Omarchy é ar fad i bhfeidhm.
- Coinníonn **téama a suiteáladh ó stór duine éigin eile** le `omarchy theme install` gach rud is dath ann, agus cailleann sé an dornán comhad a rithfeadh cód ar do mheaisín.

A bhfuil á scaoileadh ó théama suiteáilte, agus an fáth:

| Comhad | An fáth a scaoiltear é |
| --- | --- |
| Aon chomhad `.lua` | Is Lua é `hyprland.lua` téama a ritheann do chumadóir ag logáil isteach |
| Cumraíochtaí an teirminéil (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Ainmníonn cumraíocht teirminéil an clár a thosaíonn do theirminéal |
| `vscode.json` | Ainmníonn sé síneadh VSCode le suiteáil |

Mura bhfuil `theme.toml` ag an téama, oibríonn gach rud eile go díreach mar a scríobh údar an téama é fós: coimeádtar `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, na cúlraí, na réamhamhairc, agus aon deilbhíní, cúrsóirí, spárálaí scáileáin agus clónna ar fad. Ní athghintear ach an méid a scaoileadh ó `colors.toml` ar do mheaisín. Mar sin má tá téama á dháileadh agat, ná déan é a thógáil thart ar na comhaid sin. Cuir na cumaí céanna in `theme.toml` ina ionad, agus oibríonn siad do gach duine a shuiteálann é.

Insíonn Omarchy an dá chineál óna chéile de réir an bhfuil a stór git féin taobh istigh den téama, agus is é sin a fhágann `omarchy theme install` ina dhiaidh nuair a chlónálann sé.

## Comhad amháin don téama ar fad

Is féidir le `theme.toml` gach rud a choinneáil: na dathanna, cé chomh trédhearcach is atá teirminéil, leagan amach na bhfuinneog, bearnaí, coirnéil, scáthanna, beochana, barraí teidil agus frámaí pictiúr, an barra, an roghchlár agus na painéil, cúrsóirí na luiche, agus an lógó in About. Is féidir leis an barra, an duga agus na deilbhíní ar an deasc a shocrú freisin, agus bíonn do chuid féin ar ais nuair a athraíonn tú go téama eile. Ansin ní shuíonn ach na pictiúir in aice leis, agus déantar neamhaird de na comhaid níos sine. Is féidir leis leagan geal agus leagan dorcha den téama a choinneáil freisin:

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

Athraigh eatarthu le `omarchy theme mode light` agus `omarchy theme mode dark`. [Tá gach socrú liostaithe anseo](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
