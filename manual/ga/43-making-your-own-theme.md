# Do Théama Féin a Dhéanamh

Is fillteán in `~/.config/omarchy/themes` é téama. Is comhad dathanna amháin, `colors.toml`, atá ina chroílár, agus déanann Omarchy cumraíochtaí meaitseála as sin do gach aip a théamaíonn sé. Chomh fada is atá do théama taobh istigh den fhillteán sin, bíonn sé sa roghchlár roghnúcháin téamaí.

Tá trí bhealach ann chun ceann a dhéanamh:

- **Le gníomhaire.** Roghnaigh _Vibe Studios > Téama_ sa phainéal gníomhairí, oscail Theme Studio ón lainseálaí aip, nó rith `omarchy studio theme`, agus cuir síos ar chuma, ar ghiúmar, nó ar áit. Tarraingíonn Theme Studio an téama mar dheasc fad is atá do ghníomhaire ag obair air. Cliceáil an deasc chun an roghchlár agus na painéil a fheiceáil, agus arís chun an páipéar balla amháin a fheiceáil, athraigh aon dath nó páipéar balla tú féin, agus brúigh _Cuir an téama i bhfeidhm_ nuair a thaitníonn sé leat. Cuir tic le _Téama iomlán_ chun ceann a fháil ina bhfuil gach rud is féidir a bheith i dtéama: éadrom agus dorcha, coirnéil fuinneog, bearnaí agus imill, beochan, teirminéil thrédhearcacha, roghchláir, cúrsóirí, agus lógónna. Taispeánann _Sa téama seo_ cad atá i dtéama agus cuireann sé leis an méid atá in easnamh air, ionas gur féidir le téama simplí fás níos déanaí.
- **De láimh.** Cóipeáil ceann de na téamaí atá ann cheana mar bhunús (féach in `/usr/share/omarchy/themes`), ansin athraigh é mar is mian leat.
- **Le Aether.** Ligeann an feidhmchlár Aether atá san áireamh duit téama nua a chruthú le GUI álainn chun spraoi a bhaint as dathanna agus chun cúlraí a chuardach. Tosaigh é ón eangach aip ar `Super + Alt + Space`.

### Cad a théamaíonn colors.toml

Is é `colors.toml` an príomhchomhad a chaithfidh tú a athrú. Sainíonn sé an tacar dathanna a úsáidtear chun cumraíochtaí a ghiniúint do:

- An bhlaosc iomlán Omarchy (an barra uachtarach, an roghchlár, fógraí, OSD, agus an scáileán glasála) agus Hyprland
- An teirminéal (Foot/Alacritty/Ghostty/Kitty) agus btop
- Chrome agus brabhsálaithe Chromium eile
- Neovim, Helix, VSCode, agus Obsidian
- Aipeanna Qt, deilbhíní na n-aipeanna, an modh ionchuir, agus roghnóir na comhroinnte scáileáin
- Soilsiú cúil an mhéarchláir
- Roinnt uirlisí AI (Claude, Pi, Hermes, T3 Code, Herdr)

### An mód éadrom

Má tá téama sa mhód éadrom á dhéanamh agat, socraigh `mode = "light"` ag barr do `colors.toml`. Ansin péireálfar go huathoibríoch leis an mód éadrom é do na haipeanna go léir. (Oibríonn sé freisin má scaoileann tú comhad folamh darb ainm `light.mode` i bhfréamh do théama.)

### Scáileáin tosaithe agus logála isteach

Tarraingíonn an scáileán a iarrann pasfhocal an tiomántáin ag am tosaithe, agus an scáileán logála isteach, lógó Omarchy i ndath `accent` do théama ar a `background`, agus an réimse pasfhocail ina `foreground` agus `red` le haghaidh pasfhocal mícheart. Níl aon rud breise le soláthar dóibh, ach is féidir le téama: glacann `splash/unlock.png` áit an lógó, agus glacann `splash/shutdown.png` áit dheilbhín an scáileáin múchta. Tarraing iad mar ealaín phicteilíní suas le 320 faoi 200 picteilín agus 16 dhath. Laghdaítear cinn níos mó go dtí sin. Ní úsáidtear `unlock.png` ná `preview-unlock.png` in aice le `colors.toml`. Ar Macanna Apple Silicon, coinníonn scáileán phasfhocal an tiomántáin cuma réamhshocraithe Omarchy is cuma cén téama atá ann.

### Fuaim tosaithe

Is féidir le téama beannú duit le fuaim nuair a logálann tú isteach. Cuir `startup.mp3`, `startup.ogg` nó `startup.wav` de thart ar dhá shoicind le fréamh do théama; gearrtar aon rud thar dhá shoicind go leith. Bíonn fuaimeanna tosaithe múchta go dtí go gcuireann tú ar siúl iad faoi _Dealramh > Fuaimeanna > Tosú_, a sheinneann fuaim an téama reatha freisin ionas gur féidir leat í a chloisteáil. Chun í a chloisteáil arís, rith `omarchy theme startup sound play`.

### Deilbhíní, cúrsóirí, spárálaí scáileáin agus clónna

Is féidir le téama dul thar dathanna agus a chuid féin de gach ceann acu a thabhairt leis. Taispeántar iad fad is atá do théama ar siúl, agus tagann an méid a bhí roghnaithe ag daoine iad féin ar ais leis an gcéad téama eile:

- Tá deilbhíní aip in `icons/`, leagtha amach mar [tacar deilbhíní](39-themes.md).
- Tá cúrsóirí luiche in `cursors/`, leagtha amach mar thacar cúrsóirí.
- Tá `screensaver.mp4` a lúbann, nó shader `screensaver.frag` a tharraingíonn an cárta grafach, in `screensaver/`.
- Tá clónna don bharra, do na roghchláir agus do na fógraí in `fonts/`. Roghnaíonn `family`, ainm an chló, agus `file`, a chomhad san fhillteán, ceann amháin: faoi `[font]` in `shell.toml` do théama a bhfuil `colors.toml` aige, nó faoi `[shell.font]` do théama a bhfuil `theme.toml` aige, ina bhfuil an téama iomlán agus a ghlacann áit `colors.toml`. Coinníonn an teirminéal an cló a roghnaigh daoine.

### Aipeanna nach gclúdaíonn Omarchy a théamú

Má úsáideann tú aip nach bhfuil sa liosta thuas, is féidir leat féin a mhúineadh do Omarchy conas í a théamú le teimpléad. Scaoil comhad in `~/.config/omarchy/themed/` a bhfuil ainm na cumraíochta a ghineann sé air móide iarmhír `.tpl`, agus scríobh an chumraíocht le `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` go `{{ color15 }}`, agus an chuid eile den phailéad mar shealbhóirí áite. Gach uair a athraíonn tú téamaí, athghintear an comhad le dathanna an téama sin.

Tá `alacritty.toml.tpl.sample` le nótaí iomlána air san fhillteán sin le cóipeáil uaidh. Liostaíonn sé gach athróg is féidir leat a úsáid, móide na modhnóirí `_strip` agus `_rgb` d'aipeanna ar mian leo a ndathanna gan an `#` nó mar RGB deachúil. Tá tosaíocht ag do theimpléid ar theimpléid Omarchy féin, ionas gur féidir leat é seo a úsáid freisin chun an dóigh a dtéamaítear aip ionsuite a shárú.

### Do théama a dháileadh

Chun do théama a roinnt, cuir ar fhreastalaí git poiblí é, mar GitHub. Ansin is féidir le daoine é a shuiteáil leis an URL sin trí _Dealramh > Téama > Suiteáil_ a úsáid sa roghchlár Omarchy (`Super + Space`).

Ainmnigh an stór `omarchy-[themename]-theme`, agus taispeántar an téama i gceart mar `[themename]` amháin sa roghchlár roghnúcháin téamaí tar éis na suiteála. Éiríonn an `[themename]` sin ina ainm eolaire ar an téama, mar sin tá rialacha ann dó:

- Caithfidh sé tosú le litir, le digit, nó le fostríce.
- Féadfaidh litreacha, digití, `.`, `_`, `+`, agus `-` a bheith sa chuid eile.
- Cuirtear litreacha móra i gcás íochtair duit.
- Diúltaítear d'aon rud eile, mar spás, comhartha athfhriotail, nó carachtar neamh-Bhéarla, ag am na suiteála.

Mar sin suiteálann `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, agus `omarchy-c++-theme` go breá.

Is féidir leat do théama a chur le [leathanach na dtéamaí breise](https://omarchy.org/themes/) trí iarratas tarraingthe a sheoladh chuig [stór omarchy-site](https://github.com/omacom-io/omarchy-site).

### Cad is féidir a bheith i dtéama suiteáilte

Ba chóir go n-athródh suiteáil téama duine éigin an chuma atá ar do dheasc, ní an méid a ritheann sé choíche. Mar sin caitheann Omarchy go difriúil leis an dá chineál téama:

- **Téama a scríobhann tú féin** in `~/.config/omarchy/themes` is féidir aon rud is mian leat a bheith ann. Is leatsa an meaisín agus an comhad, agus cuireann Omarchy é go léir i bhfeidhm.
- **Téama a suiteáladh ó stór duine éigin eile** le `omarchy theme install` coinníonn sé gach rud a bhaineann le dath, agus cailleann sé an dornán comhad a rithfeadh cód ar do mheaisín.

Cad a chailltear ó théama suiteáilte, agus cén fáth:

| Comhad | Cén fáth a chailltear é |
| --- | --- |
| Aon chomhad `.lua` | Is Lua é `hyprland.lua` téama a ritheann do chumadóir ag am logála isteach |
| Na cumraíochtaí teirminéil (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Ainmníonn cumraíocht teirminéil an clár a thosaíonn do theirminéal |
| `vscode.json` | Ainmníonn sé síneadh VSCode atá le suiteáil |

Mura bhfuil `theme.toml` ag an téama, oibríonn gach rud eile fós go díreach mar a scríobh údar an téama é: coimeádtar `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, na cúlraí, na réamhamhairc, agus aon deilbhíní, cúrsóirí, spárálaí scáileáin agus clónna. Ní athghintear ach an méid a cailleadh ó `colors.toml` ar do mheaisín. Mar sin má tá téama á dháileadh agat, ná déan é a thógáil thart ar na comhaid sin. Cuir na cumaí céanna in `theme.toml` ina ionad sin, agus oibreoidh siad do gach duine a shuiteálann é.

Déanann Omarchy idirdhealú idir an dá chineál de réir an bhfuil a stór git féin taobh istigh den téama, agus is é sin an méid a fhágann `omarchy theme install` ina dhiaidh nuair a chlónálann sé.

## Comhad amháin don téama iomlán

Is féidir le `theme.toml` gach rud a choinneáil: na dathanna, cé chomh trédhearcach is atá teirminéil, leagan amach na bhfuinneog, bearnaí, coirnéil, scáthanna agus beochan, an barra, an roghchlár agus na painéil, cúrsóirí na luiche, agus an lógó in About. Ansin ní shuíonn ach na pictiúir in aice leis, agus déantar neamhaird de na comhaid níos sine. Is féidir leagan éadrom agus leagan dorcha den téama a bheith ann freisin:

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
