# Do théama féin a dhéanamh

Is féidir leat do théamaí féin a chur le `~/.config/omarchy/themes`. Cóipeáil ceann de na cinn atá ann cheana mar bhonn (féach in `/usr/share/omarchy/themes`), ansin athraigh é mar is mian leat. Chomh fada is atá do théama taobh istigh den fhillteán sin, beidh sé san áireamh i roghchlár roghnúcháin na dtéamaí.

Is é `colors.toml` an príomhchomhad a chaithfidh tú a athrú. Sainíonn sé sin an tacar dathanna a úsáidtear ansin chun cumraíochtaí a ghiniúint don teirminéal (Foot/Alacritty/Ghostty/Kitty), btop, Chrome agus brabhsálaithe Chromium eile, Hyprland, Neovim, Helix, VSCode, Obsidian, aipeanna Qt, solas cúil an mhéarchláir, an modh ionchuir, roghnóir comhroinnte an scáileáin, deilbhíní na n-aipeanna, roinnt uirlisí AI (Claude, Pi, Hermes, T3 Code, Herdr), agus blaosc iomlán Omarchy (an barra uachtarach, an roghchlár, fógraí, OSD, agus an scáileán glais).

Is féidir leat an feidhmchlár Aether atá san áireamh a úsáid freisin chun téama nua a chruthú ag baint úsáide as comhéadan GUI álainn chun spraoi a bheith agat le dathanna agus chun cúlraí a chuardach. Tosaigh é ón eangach aipeanna ar `Super + Alt + Space`.

### Cad is féidir a bheith i dtéama suiteáilte

Is féidir cibé rud is mian leat a bheith i dtéama a scríobhann tú féin in `~/.config/omarchy/themes` — is é do ríomhaire agus do chomhad é, agus cuireann Omarchy é go léir i bhfeidhm.

Coinníonn téama a shuiteálann tú ó stór duine eile le `omarchy theme install` gach rud a bhaineann le dath, agus cailleann sé an dornán comhad a rithfeadh cód ar do ríomhaire: aon chomhad `.lua`, cumraíochtaí an teirminéil (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`), agus `vscode.json`. Is Lua é `hyprland.lua` téama a ritheann do chumadóir ag logáil isteach, ainmníonn cumraíocht teirminéil an clár a thosaíonn do theirminéal, agus ainmníonn `vscode.json` síneadh VSCode atá le suiteáil. Ba cheart go n-athródh suiteáil téama duine éigin cuma do dheisce, ní an rud a ritheann sé choíche.

Oibríonn gach rud eile fós díreach mar a scríobh údar an téama é — coimeádtar `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, na cúlraí agus na réamhamhairc go léir. Ní athghintear ach an rud a caitheadh amach ó `colors.toml` ar do ríomhaire.

Déanann Omarchy idirdhealú idir an dá cheann de réir an bhfuil a stór git féin taobh istigh den téama, agus is é sin a fhágann `omarchy theme install` ina dhiaidh nuair a chlónálann sé. Mar sin fanann téama a scríobh tú leat féin, agus fanann ceann a tharraing tú ón idirlíon ina dhathanna.

### Mód geal

Má tá téama i mód geal á dhéanamh agat, socraigh `mode = "light"` ag barr do `colors.toml`. Ansin péireálfar go huathoibríoch é le mód geal do na haipeanna go léir. (Oibríonn an seanbhealach freisin, comhad folamh darb ainm `light.mode` a chur i bhfréamh do théama.)

### Scáileáin tosaithe agus logála isteach

Tarraingíonn an scáileán a iarrann pasfhocal an tiomántáin ag tosú, agus an scáileán logála isteach, lógó Omarchy i ndath `accent` do théama ar a `background`, agus an réimse pasfhocail ina `foreground` agus `red` le haghaidh pasfhocal mícheart. Níl aon rud breise le seoladh chucu: ní úsáideann Omarchy `unlock.png` nó `preview-unlock.png` téama a thuilleadh. Ar ríomhairí Apple Silicon Mac, coinníonn scáileán pasfhocal an tiomántáin cuma réamhshocraithe Omarchy beag beann ar an téama.

### Aipeanna a théamú nach gcumhdaíonn Omarchy

Má úsáideann tú aip nach bhfuil sa liosta sin, is féidir leat a mhúineadh do Omarchy conas í a théamú tú féin le teimpléad. Cuir comhad in `~/.config/omarchy/themed/` ainmnithe i ndiaidh na cumraíochta a ghineann sé móide síneadh `.tpl`, agus scríobh an chumraíocht le `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` go `{{ color15 }}`, agus an chuid eile den phailéad mar shealbhóirí áite. Gach uair a athraíonn tú téamaí, athghintear an comhad le dathanna an téama sin.

Tá `alacritty.toml.tpl.sample` lán-nótaí tráchta san fhillteán sin le cóipeáil uaidh — liostaíonn sé gach athróg is féidir leat a úsáid, móide na modhnóirí `_strip` agus `_rgb` le haghaidh aipeanna ar mian leo a ndathanna gan an `#` nó mar RGB deachúil. Tá tosaíocht ag do theimpléid thar theimpléid Omarchy féin, mar sin is féidir leat é seo a úsáid freisin chun an chaoi a dtéamaítear aip ionsuite a shárú.

### Do théama a dháileadh

Más mian leat do théama a dháileadh ionas go bhféadfadh daoine eile é a úsáid, caithfidh tú é a chur ar fhreastalaí git poiblí, cosúil le GitHub. Ansin is féidir le daoine é a shuiteáil ag baint úsáide as _Install > Style > Theme_ i roghchlár Omarchy ag baint úsáide as an URL sin. Moltar duit coinbhinsiún ainmniúcháin `omarchy-[themename]-theme` a leanúint, mar thaispeánfar an téama i gceart mar `[themename]` amháin i roghchlár roghnúcháin na dtéamaí tar éis na suiteála.

Éiríonn an `[themename]` atá fágtha sin ina ainm eolaire ar an téama, mar sin caithfidh sé a bheith ar cheann is féidir le Omarchy a thabhairt thart go sábháilte: caithfidh sé tosú le litir, digit, nó fleiscín íochtair, agus féadfaidh litreacha, digití, `.`, `_`, `+`, agus `-` a bheith sa chuid eile. Íslítear ceannlitreacha duit, ach diúltaítear aon rud eile — spás, comhartha athfhriotail, carachtar neamh-Bhéarla — ag am na suiteála seachas é a iompú ina ainm eolaire. Mar sin suiteálann `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, agus `omarchy-c++-theme` go breá.

Cuimhnigh, a luaithe a shuiteáiltear ó stór é, go gcaitear amach aon `.lua`, cumraíocht teirminéil nó `vscode.json` a sheolann sé, mar sin ná tóg an téama timpeall orthu sin.

Is féidir leat do théama a chur le [leathanach na dtéamaí breise](https://omarchy.org/themes/) trí iarratas tarraingthe a sheoladh chuig [stór omarchy-site](https://github.com/omacom-io/omarchy-site).
