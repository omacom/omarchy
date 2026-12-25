# Ag Déanamh Do Théama Féin

Is fillteán é téama in `~/.config/omarchy/themes`. Is é a chroí comhad amháin dathanna, `colors.toml`, a iompaíonn Omarchy ina chumraíochtaí comhoiriúnacha do gach aip a dtéamaíonn sé. Chomh fada is a bhíonn do théama istigh san fhillteán sin, tá sé san áireamh sa roghchlár roghnúcháin téamaí.

Tá trí bhealach ann chun ceann a dhéanamh:

- **Le gníomhaí.** Roghnaigh _Déan rud éigin fionnuar > Téama_ sa phainéal gníomhaithe, oscail Theme Studio ón tosaitheoir aipeanna, nó rith `omarchy studio theme`, agus déan cur síos ar chuma, ar ghiúmar, nó ar áit. Tarraingíonn Theme Studio an téama mar dheasc agus do ghníomhaí ag obair air. Cliceáil an deasc chun an cúlbhrait a fheiceáil gan fuinneoga, athraigh dath nó cúlbhrait ar bith tú féin, agus brúigh _Cuir an téama i bhfeidhm_ nuair a thaitníonn sé leat.
- **De láimh.** Cóipeáil ceann de na téamaí atá ann cheana mar bhunús (féach in `/usr/share/omarchy/themes`), ansin athraigh é mar is mian leat.
- **Le Aether.** Ligeann an aip Aether atá san áireamh duit téama nua a chruthú le GUI álainn chun spraoi a dhéanamh le dathanna agus cúlraí a chuardach. Tosaigh é ó ghreille na n-aipeanna ar `Super + Alt + Space`.

### Cad a théamaíonn colors.toml

Is é `colors.toml` an príomhchomhad a chaithfidh tú a athrú. Sainíonn sé an tacar dathanna a úsáidtear chun cumraíochtaí a ghiniúint do:

- Blaosc iomlán Omarchy (an barra uachtarach, an roghchlár, na fógraí, an OSD, agus an scáileán glais) agus Hyprland
- An teirminéal (Foot/Alacritty/Ghostty/Kitty) agus btop
- Chrome agus brabhsálaithe Chromium eile
- Neovim, Helix, VSCode, agus Obsidian
- Aipeanna Qt, deilbhíní na n-aipeanna, an modh ionchuir, agus an roghnóir comhroinnte scáileáin
- Cúlsolas an mhéarchláir
- Roinnt uirlisí AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mód geal

Má tá téama sa mhód geal á dhéanamh agat, socraigh `mode = "light"` ag barr do `colors.toml`. Ansin beidh sé péireáilte go huathoibríoch leis an mód geal do na haipeanna go léir. (Oibríonn sé freisin comhad folamh darb ainm `light.mode` a fhágáil i bhfréamh do théama.)

### Scáileáin tosaithe agus logála isteach

Tarraingíonn an scáileán a iarrann pasfhocal an tiomántáin ag am tosaithe, agus an scáileán logála isteach, lógó Omarchy i ndath `accent` do théama ar a `background`, agus réimse an phasfhocail ina `foreground` agus `red` do phasfhocal mícheart. Níl aon rud breise le cur ar fáil dóibh, agus ní úsáidtear `unlock.png` nó `preview-unlock.png` téama. Ar ríomhairí Apple Silicon Mac, coinníonn scáileán phasfhocal an tiomántáin cuma réamhshocraithe Omarchy beag beann ar an téama.

### Aipeanna nach gclúdaíonn Omarchy a théamú

Má úsáideann tú aip nach bhfuil sa liosta thuas, is féidir leat a mhúineadh do Omarchy í a théamú tú féin le teimpléad. Fág comhad in `~/.config/omarchy/themed/` a bhfuil ainm na cumraíochta a ghineann sé air móide iarmhír `.tpl`, agus scríobh an chumraíocht le `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` go `{{ color15 }}`, agus an chuid eile den phailéad mar ionadaithe. Gach uair a aistríonn tú téamaí, athghintear an comhad le dathanna an téama sin.

Tá `alacritty.toml.tpl.sample` a bhfuil tráchtanna iomlána air san fhillteán sin ar féidir leat cóip a dhéanamh uaidh. Liostaíonn sé gach athróg is féidir leat a úsáid, móide na modhnóirí `_strip` agus `_rgb` d'aipeanna ar mian leo a ndathanna gan an `#` nó mar RGB deachúil. Tugtar tosaíocht do do theimpléid thar theimpléid Omarchy féin, mar sin is féidir leat é seo a úsáid freisin chun an dóigh a dtéamaítear aip ionsuite a shárú.

### Do théama a dháileadh

Chun do théama a roinnt, cuir ar fhreastalaí git poiblí é, ar nós GitHub. Ansin is féidir le daoine é a shuiteáil leis an URL sin trí _Dealramh > Téama > Suiteáil_ a úsáid i roghchlár Omarchy (`Super + Space`).

Ainmnigh an repo `omarchy-[themename]-theme`, agus taispeántar an téama i gceart mar `[themename]` amháin sa roghchlár roghnúcháin téamaí tar éis na suiteála. Éiríonn an `[themename]` sin ina ainm eolaire don téama, mar sin tá rialacha ann dó:

- Caithfidh sé tosú le litir, le digit, nó le fostríce.
- Is féidir litreacha, digití, `.`, `_`, `+`, agus `-` a bheith sa chuid eile.
- Íslítear ceannlitreacha duit.
- Diúltaítear aon rud eile, ar nós spás, comhartha athfhriotail, nó carachtar nach bhfuil sa Bhéarla, ag am na suiteála.

Mar sin suiteálann `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, agus `omarchy-c++-theme` go breá.

Is féidir leat do théama a chur le [leathanach na dtéamaí breise](https://omarchy.org/themes/) trí iarratas tarraingthe a sheoladh chuig [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Cad is féidir a bheith i dtéama suiteáilte

Ba chóir go n-athródh suiteáil téama duine éigin cuma do dheisce, ní an rud a ritheann sí choíche. Mar sin caitheann Omarchy go difriúil leis an dá chineál téama:

- **Téama a scríobhann tú féin** in `~/.config/omarchy/themes`, is féidir aon rud is mian leat a bheith ann. Is leatsa an meaisín agus an comhad, agus cuireann Omarchy é go léir i bhfeidhm.
- **Téama a suiteáladh ó repo duine éigin eile** le `omarchy theme install`, coinníonn sé gach rud a bhaineann le dath, agus cailleann sé an dornán comhad a rithfeadh cód ar do mheaisín.

Na rudaí a bhaintear as téama suiteáilte, agus cén fáth:

| Comhad | Cén fáth a bhaintear é |
| --- | --- |
| Aon chomhad `.lua` | Is é `hyprland.lua` téama ná Lua a ritheann do chumadóir ag am logála isteach |
| Cumraíochtaí an teirminéil (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Ainmníonn cumraíocht teirminéil an clár a thosaíonn do theirminéal |
| `vscode.json` | Ainmníonn sé síneadh VSCode atá le suiteáil |

Oibríonn gach rud eile go díreach mar a scríobh údar an téama é: coimeádtar `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, na cúlraí agus na réamhamhairc go léir. Ní athghintear ar do mheaisín ó `colors.toml` ach an rud a baineadh. Mar sin má tá téama á dháileadh agat, ná tóg é thart ar na comhaid sin.

Aithníonn Omarchy an dá chineál óna chéile de réir an bhfuil a repo git féin istigh sa téama, agus is é sin an rud a fhágann `omarchy theme install` ina dhiaidh nuair a chlónálann sé.
