# Ag Déanamh Do Théama Féin

Is fillteán é téama in `~/.config/omarchy/themes`. Is é a chroí comhad amháin dathanna, `colors.toml`, a iompaíonn Omarchy ina chumraíochtaí meaitseála do gach aip a théamaíonn sé. Chomh fada agus atá do théama taobh istigh den fhillteán sin, tá sé san áireamh sa roghchlár roghnúcháin téamaí.

Tá dhá bhealach ann chun ceann a dhéanamh:

- **De láimh.** Cóipeáil ceann de na téamaí atá ann cheana mar bhonn (féach in `/usr/share/omarchy/themes`), ansin athraigh é mar is mian leat.
- **Le Aether.** Ligeann feidhmchlár Aether, atá san áireamh, duit téama nua a chruthú ag baint úsáide as GUI álainn chun imirt le dathanna agus chun cúlraí a chuardach. Tosaigh é ón eangach aipeanna ar `Super + Alt + Space`.

### Cad a théamaíonn colors.toml

Is é `colors.toml` an príomhchomhad a chaithfidh tú a athrú. Sainmhíníonn sé an sraith dathanna a úsáidtear chun cumraíochtaí a ghiniúint do:

- Blaosc iomlán Omarchy (an barra barr, an roghchlár, na fógraí, OSD, agus an scáileán glais) agus Hyprland
- An teirminéal (Foot/Alacritty/Ghostty/Kitty) agus btop
- Chrome agus brabhsálaithe Chromium eile
- Neovim, Helix, VSCode, agus Obsidian
- Aipeanna Qt, deilbhíní na n-aipeanna, an modh ionchuir, agus an roghnóir comhroinnte scáileáin
- Soilsiú cúil an mhéarchláir
- Roinnt uirlisí AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mód geal

Más téama móid gheal atá á dhéanamh agat, socraigh `mode = "light"` ag barr do `colors.toml`. Ansin péireálfar go huathoibríoch é le mód geal do na haipeanna go léir. (Oibríonn sé freisin comhad folamh darb ainm `light.mode` a scaoileadh i bhfréamh do théama.)

### Scáileáin tosaithe agus logála isteach

Tarraingíonn an scáileán a iarrann pasfhocal an tiomántáin ag am tosaithe, agus an scáileán logála isteach, lógó Omarchy i ndath `accent` do théama ar a `background`, agus an réimse pasfhocail ina `foreground` agus `red` le haghaidh pasfhocail mhíchirt. Níl aon rud breise le cur ar fáil dóibh, agus ní úsáidtear `unlock.png` ná `preview-unlock.png` téama. Ar Apple Silicon Macs, coinníonn scáileán pasfhocal an tiomántáin cuma réamhshocraithe Omarchy cibé téama atá ann.

### Ag téamaíocht aipeanna nach gclúdaíonn Omarchy

Má úsáideann tú aip nach bhfuil sa liosta thuas, is féidir leat a mhúineadh do Omarchy é a théamaíocht duit féin le teimpléad. Scaoil comhad in `~/.config/omarchy/themed/` a ainmnítear i ndiaidh na cumraíochta a ghineann sé móide síneadh `.tpl`, agus scríobh an chumraíocht le `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` go `{{ color15 }}`, agus an chuid eile den phailéad mar shealbhóirí áite. Gach uair a athraíonn tú téamaí, athghintear an comhad le dathanna an téama sin.

Tá `alacritty.toml.tpl.sample` lán-nótaí tráchta san fhillteán sin ar féidir leat cóipeáil uaidh. Liostaíonn sé gach athróg is féidir leat a úsáid, móide na modhnóirí `_strip` agus `_rgb` d'aipeanna ar mian leo a ndathanna gan an `#` nó mar RGB deachúlach. Tá tosaíocht ag do theimpléid thar theimpléid Omarchy féin, mar sin is féidir leat é seo a úsáid freisin chun sárú a dhéanamh ar conas a théamaítear aip ionsuite.

### Do théama a dháileadh

Chun do théama a chomhroinnt, cuir ar fhreastalaí git poiblí é, cosúil le GitHub. Ansin is féidir le daoine é a shuiteáil ag baint úsáide as _Install > Style > Theme_ i roghchlár Omarchy (`Super + Space`) leis an URL sin.

Ainmnigh an repo `omarchy-[themename]-theme`, agus taispeántar an téama i gceart mar díreach `[themename]` sa roghchlár roghnúcháin téamaí tar éis na suiteála. Éiríonn an `[themename]` sin ina ainm eolaire ar an téama, mar sin tá rialacha ann dó:

- Caithfidh sé tosú le litir, le digit, nó le fostríoc.
- Is féidir litreacha, digití, `.`, `_`, `+`, agus `-` a bheith sa chuid eile.
- Íslítear ceannlitreacha duit.
- Diúltaítear aon rud eile, cosúil le spás, comhartha athfhriotail, nó carachtar neamh-Bhéarla, ag am suiteála.

Mar sin suiteálann `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, agus `omarchy-c++-theme` go léir go breá.

Is féidir leat do théama a chur le [leathanach na dtéamaí breise](https://omarchy.org/themes/) trí iarratas tarraingthe a sheoladh chuig [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Cad is féidir a bheith i dtéama suiteáilte

Ba cheart go n-athródh suiteáil téama duine éigin cuma do dheisce, ní cad a ritheann sé choíche. Mar sin láimhseálann Omarchy an dá chineál téama ar bhealach difriúil:

- **Téama a scríobhann tú féin** in `~/.config/omarchy/themes` is féidir leis aon rud is mian leat a bheith ann. Is é do mheaisín agus do chomhad é, agus cuireann Omarchy é go léir i bhfeidhm.
- **Téama a suiteáladh ó repo duine éigin eile** le `omarchy theme install` coinníonn sé gach rud atá ina dhath, agus cailleann sé an dornán comhad a rithfeadh cód ar do mheaisín.

Cad a scaoiltear ó théama suiteáilte, agus cén fáth:

| Comhad | Cén fáth a scaoiltear é |
| --- | --- |
| Aon chomhad `.lua` | Is Lua é `hyprland.lua` téama a ritheann do chumadóir ag am logála isteach |
| Na cumraíochtaí teirminéil (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Ainmníonn cumraíocht teirminéil an clár a thosaíonn do theirminéal |
| `vscode.json` | Ainmníonn sé síneadh VSCode le suiteáil |

Oibríonn gach rud eile go díreach mar a scríobh údar an téama é: coimeádtar `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, na cúlraí agus na réamhamhairc go léir. Ní athghintear ach an méid a scaoileadh ó `colors.toml` ar do mheaisín. Mar sin má tá téama á dháileadh agat, ná déan é a thógáil timpeall ar na comhaid sin.

Insíonn Omarchy an dá chineál óna chéile cibé an bhfuil a repo git féin taobh istigh ag an téama, rud a fhágann `omarchy theme install` ina dhiaidh nuair a chlónálann sé.
