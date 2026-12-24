# Do Théama Féin a Dhéanamh

Is fillteán i `~/.config/omarchy/themes` é téama. Is comhad dathanna amháin, `colors.toml`, atá ina chroílár, agus déanann Omarchy cumraíochtaí comhoiriúnacha de sin do gach aip a dtugann sé téama di. Fad atá do théama istigh san fhillteán sin, beidh sé san áireamh sa roghchlár roghnúcháin téamaí.

Tá trí bhealach ann le ceann a dhéanamh:

- **Le gníomhaire.** Roghnaigh _Make something cool > Theme_ sa phainéal gníomhairí, oscail Theme Studio ón tosaitheoir aipeanna, nó rith `omarchy studio theme`, agus déan cur síos ar chuma, ar ghiúmar, nó ar áit. Tarraingíonn Theme Studio an téama mar dheasc agus do ghníomhaire ag obair air. Cliceáil an deasc chun an páipéar balla a fheiceáil gan fuinneoga, athraigh aon dath nó páipéar balla tú féin, agus brúigh _Apply theme_ nuair a thaitníonn sé leat.
- **De láimh.** Cóipeáil ceann de na téamaí atá ann cheana mar bhunús (féach in `/usr/share/omarchy/themes`), ansin athraigh é mar is mian leat.
- **Le Aether.** Cuireann an aip Aether atá san áireamh ar do chumas téama nua a chruthú le GUI álainn chun spraoi a bheith agat le dathanna agus cúlraí a chuardach. Tosaigh é ón eangach aipeanna ar `Super + Alt + Space`.

### Cad a dtugann colors.toml téama dó

Is é `colors.toml` an príomhchomhad a chaithfidh tú a athrú. Sainmhíníonn sé an tacar dathanna a úsáidtear chun cumraíochtaí a ghiniúint do:

- An bhlaosc Omarchy ar fad (an barra barr, an roghchlár, fógraí, OSD, agus an scáileán glais) agus Hyprland
- An teirminéal (Foot/Alacritty/Ghostty/Kitty) agus btop
- Chrome agus brabhsálaithe Chromium eile
- Neovim, Helix, VSCode, agus Obsidian
- Aipeanna Qt, deilbhíní na n-aipeanna, an modh ionchuir, agus roghnóir comhroinnte an scáileáin
- Soilsiú cúil an mhéarchláir
- Roinnt uirlisí AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mód geal

Má tá téama móid gheal á dhéanamh agat, socraigh `mode = "light"` ag barr do `colors.toml`. Ansin péireálfar go huathoibríoch é le mód geal do na haipeanna go léir. (Oibríonn sé freisin má scaoileann tú comhad folamh darb ainm `light.mode` i bhfréamh do théama.)

### Scáileáin tosaithe agus logála isteach

Tarraingíonn an scáileán a iarrann pasfhocal an tiomántáin ag am tosaithe, agus an scáileán logála isteach, lógó Omarchy i ndath `accent` do théama ar a `background`, agus réimse an phasfhocail ina `foreground` agus `red` le haghaidh pasfhocal mícheart. Níl aon rud breise le cur ar fáil dóibh, agus ní úsáidtear `unlock.png` ná `preview-unlock.png` téama. Ar ríomhairí Apple Silicon Mac, coinníonn scáileán phasfhocal an tiomántáin cuma réamhshocraithe Omarchy cibé téama atá ann.

### Téamaí a thabhairt d'aipeanna nach gclúdaíonn Omarchy

Má úsáideann tú aip nach bhfuil sa liosta thuas, is féidir leat a mhúineadh do Omarchy conas téama a thabhairt di tú féin le teimpléad. Scaoil comhad in `~/.config/omarchy/themed/` a bhfuil ainm na cumraíochta a ghineann sé air móide iarmhír `.tpl`, agus scríobh an chumraíocht le `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` go `{{ color15 }}`, agus an chuid eile den phailéad mar shealbhóirí áite. Gach uair a athraíonn tú téamaí, athghintear an comhad le dathanna an téama sin.

Tá `alacritty.toml.tpl.sample` lán-nótaí san fhillteán sin ar féidir leat cóipeáil uaidh. Liostaíonn sé gach athróg is féidir leat a úsáid, móide na modhnóirí `_strip` agus `_rgb` d'aipeanna ar mian leo a ndathanna gan an `#` nó mar RGB deachúil. Tá tosaíocht ag do theimpléid ar theimpléid Omarchy féin, mar sin is féidir leat é seo a úsáid freisin chun an dóigh a dtugtar téama d'aip ionsuite a shárú.

### Do théama a dháileadh

Chun do théama a roinnt, cuir ar fhreastalaí git poiblí é, cosúil le GitHub. Ansin is féidir le daoine é a shuiteáil le _Install > Style > Theme_ sa roghchlár Omarchy (`Super + Space`) leis an URL sin.

Ainmnigh an stór `omarchy-[themename]-theme`, agus taispeántar an téama i gceart mar `[themename]` amháin sa roghchlár roghnúcháin téamaí tar éis na suiteála. Éiríonn an `[themename]` sin ina ainm eolaire ar an téama, mar sin tá rialacha ann dó:

- Caithfidh sé tosú le litir, le digit, nó le fostríoc.
- Féadfaidh litreacha, digití, `.`, `_`, `+`, agus `-` a bheith sa chuid eile.
- Déantar litreacha móra a ísliú duit.
- Diúltaítear d'aon rud eile, cosúil le spás, comhartha athfhriotail, nó carachtar neamh-Bhéarla, ag am na suiteála.

Mar sin suiteáiltear `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, agus `omarchy-c++-theme` go léir gan fadhb.

Is féidir do théama a chur le [leathanach na dtéamaí breise](https://omarchy.org/themes/) trí iarratas tarraingthe a sheoladh chuig [stór omarchy-site](https://github.com/omacom-io/omarchy-site).

### Cad is féidir a bheith i dtéama suiteáilte

Ba cheart go n-athródh suiteáil téama duine éigin an chuma atá ar do dheasc, ní cad a ritheann sé choíche. Mar sin caitheann Omarchy go difriúil leis an dá chineál téama:

- **Téama a scríobhann tú féin** in `~/.config/omarchy/themes` is féidir aon rud is mian leat a bheith ann. Is é do ríomhaire agus do chomhad é, agus cuireann Omarchy é go léir i bhfeidhm.
- **Téama a suiteáladh ó stór duine éigin eile** le `omarchy theme install` coinníonn sé gach rud a bhaineann le dath, agus cailleann sé an dornán comhad a rithfeadh cód ar do ríomhaire.

Cad a chaitear amach as téama suiteáilte, agus cén fáth:

| Comhad | Cén fáth a chaitear amach é |
| --- | --- |
| Aon chomhad `.lua` | Is Lua é `hyprland.lua` téama a ritheann do chumadóir ag am logála isteach |
| Cumraíochtaí an teirminéil (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Ainmníonn cumraíocht teirminéil an clár a thosaíonn do theirminéal |
| `vscode.json` | Ainmníonn sé breiseán VSCode atá le suiteáil |

Oibríonn gach rud eile go díreach mar a scríobh údar an téama é: coimeádtar `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, na cúlraí agus na réamhamhairc go léir. Ní athghintear ó `colors.toml` ar do ríomhaire ach an méid a caitheadh amach. Mar sin má tá téama á dháileadh agat, ná déan é a thógáil thart ar na comhaid sin.

Déanann Omarchy an dá chineál a aithint óna chéile de réir an bhfuil a stór git féin istigh sa téama, agus sin a fhágann `omarchy theme install` ina dhiaidh nuair a chlónálann sé.
