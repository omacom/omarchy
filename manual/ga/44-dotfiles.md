# Comhaid Cumraíochta (Dotfiles)

Tá beagnach gach rud faoi Omarchy socraithe i gcomhaid téacs réidh, agus ciallaíonn athrú a dhéanamh ar do shocrú ceann acu a chur in eagar. Ar Linux tugtar dotfiles orthu seo, mar go gcónaíonn siad i bhfillteáin fholaithe a dtosaíonn a n-ainmneacha le ponc. Tá dhá áit ar gá duit aithne a chur orthu:

- Coinníonn `~/.config` do chomhaid, do d'athruithe féin. Fágann nuashonruithe iad ina n-aonar, ach amháin ar an ócáid neamhchoitianta nuair a chaithfidh nuashonrú cumraíocht a chur ar ais mar a bhí sí ar dtús, agus ansin coimeádtar do leagan in aice leis mar chomhad `.bak.<timestamp>`.
- Coinníonn `/usr/share/omarchy` réamhshocruithe Omarchy féin. Ná cuir iad seo in eagar: baineann siad leis an bpacáiste Omarchy, mar sin forscríobhtar do chuid athruithe go simplí ag an gcéad nuashonrú eile. Chun réamhshocrú a athrú, sáraigh a luach in `~/.config` ina áit sin.

Is é roghchlár Omarchy an bealach is éasca isteach (`Super + Space`): osclaíonn _Setup > Keyboard > Keybindings_, _Setup > Hardware > Input_, agus _Setup > Config > [file]_ na príomhchumraíochtaí i d'eagarthóir (Plain ar shuiteálacha nua, Neovim ar mheaisíní a suiteáladh roimh 4.6; athraigh é faoi _Setup > Defaults > Editor_). Nuair a chuireann tú comhad in eagar ar an mbealach seo, atosaítear duit aon rud a chaithfidh a atosú nuair a dhúnann tú an t-eagarthóir.

### Na príomhchomhaid

| Comhad | Cuspóir |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | An phríomhchumraíocht Hyprland. Lódálann sí réamhshocruithe Omarchy móide do chomhaid sáraithe thíos. [Tuilleadh eolais faoi chumraíochtaí Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Do eochracha aicearra féin agus sáruithe ar na réamhshocruithe. |
| `~/.config/hypr/monitors.lua` | Socruithe monatóra nach gclúdaíonn an painéal monatóra, amhail rothlú, modhanna breise, nó monatóir a choinneáil múchta. |
| `~/.config/hypr/input.lua` | Rialaíonn sé leagan amach do mhéarchláir, do luiche, agus socruithe do thaipéid. |
| `~/.config/hypr/looknfeel.lua` | Rialaíonn sé bearnaí, imill, beochana, agus an chuid eile den chuma. |
| `~/.config/hypr/autostart.lua` | Rialaíonn sé próisis bhreise a thosaítear leis an seisiún. |
| `~/.config/omarchy/shell.json` | Rialaíonn sé an bhlaosc Omarchy: suíomh an bharra, an leagan amach, agus giuirléidí, móide uainiúcháin an spárálaí scáileáin, an ghlais, agus an díomhaointis. |
| `~/.config/foot/foot.ini` | Rialaíonn sé do theirminéal (is é foot an réamhshocrú). |
| `~/.XCompose` | Sainíonn sé d'emoji mearrochtana agus uathchríochnú ainm/ríomhphoist. Bí cinnte `omarchy restart xcompose` a rith tar éis athruithe a dhéanamh. |

Má dhéanann tú go leor athruithe sa deireadh chun do shocrú féin a mhionathrú, is smaoineamh maith é cúltaca a dhéanamh de na dotfiles seo go léir. [Is bealach iontach é Stow chun é sin a dhéanamh](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Ag athshocrú go dtí na réamhshocruithe

Má dhéanann tú praiseach de do chumraíocht, tá trí leibhéal cealaithe ann, ó éadrom go drámata:

| Cad é | Conas | Cad a dhéanann sé |
| --- | --- | --- |
| Cumraíocht amháin | _Update > Config_ i roghchlár Omarchy | Athshocraíonn sé an chumraíocht a roghnaíonn tú go dtí réamhshocrú Omarchy |
| Gach cumraíocht | `omarchy reinstall configs` | Athshocraíonn sé gach cumraíocht go dtí an réamhshocrú |
| Cumraíochtaí agus pacáistí | `omarchy reinstall` | Athshuiteálann sé gach pacáiste réamhshocraithe Omarchy, cuireann sé ar an gcainéal cobhsaí thú (edge ar Apple Silicon), íosghrádaíonn sé aon phacáistí atá ró-nua, agus athshocraíonn sé na comhaid chumraíochta go léir |

Forscríobhann an triúr acu do chuid athruithe féin ar na cumraíochtaí a athshocraíonn siad, mar sin cóipeáil aon rud is mian leat a choinneáil ar dtús.

Má tháinig an fhadhb ó nuashonrú seachas ó d'eagarthóireacht féin, [rollaigh ar ais go seat](48-system-snapshots.md) ina áit sin.

### Ag athrú eochair aicearra

Is féidir leat beagnach gach réamhshocrú a athrú ó `~/.config`, amhail na heochracha aicearra réamhshocraithe. Cuir `~/.config/hypr/bindings.lua` in eagar chun, abair, [Joplin](https://joplinapp.org/) a chur in áit [Obsidian](https://obsidian.md/) (suiteáil le `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

Baineann `o.rebind` an ceangal atá ann cheana sula gcuireann sé a ionad leis. Glacann sé na hargóintí céanna le `o.bind`, lena n-áirítear cabhróirí seolta agus roghanna ceangail. Úsáid `o.bind` chun ceangal a chur leis, nó `hl.unbind` chun ceann a bhaint gan ionad a chur ina áit.

### D'aipeanna féin a thosú leis an seisiún

Más mian leat rud éigin a rith gach uair a logálann tú isteach, amhail deamhan sioncronaithe, aip comhrá, nó do script féin, cuir in `~/.config/hypr/autostart.lua` é:

```lua
o.launch_on_start("my-service")
```

Tosaíonn sé sin an t-ordú mar chuid den seisiún, mar sin glantar é i gceart nuair a logálann tú amach arís.

### Do chuid onnmhairí blaosc, feidhmeanna, agus ailiasanna féin a chur leis

Tagann cuid mhaith ailiasanna eirgeanamaíochta agus feidhmeanna cabhracha le Omarchy, ach is an-choitianta é gur mian leat do chuid féin a chur leis. Cuir ailiasanna, feidhmeanna, agus onnmhairí leis in `~/.bashrc`. Ní fhorscríobhfar an comhad seo ag nuashonruithe. Más mian leat aon cheann de réamhshocruithe Omarchy a athrú, is féidir leat é a dhéanamh go sábháilte anseo freisin.

### Athróga timpeallachta a shocrú don deasc

Athróga ba cheart don deasc ar fad a fheiceáil, aipeanna grafacha san áireamh, baineann siad le comhaid faoi `~/.config/uwsm/env.d/`. Léann cabhróir seisiúin Omarchy na comhaid Bash seo sula dtosaíonn sé Hyprland. Coinnigh teirminéal atá ag obair ar oscailt agus tú á gcur in eagar. Chun sárú a dhíchumasú, bog amach as `env.d` é. Féach [aisghabháil logála isteach](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) má chuireann athrú cosc ar logáil isteach.

### D'iontrálacha roghchláir féin a chur leis

Is féidir roghchlár Omarchy (`Super + Space`) a leathnú le do shraitheanna féin trí `~/.config/omarchy/extensions/omarchy-menu.jsonc` a chur in eagar. Tá iontrálacha eochraithe de réir id poncaithe, agus is é an id a chuireann sa chrann iad, mar sin taispeántar `personal` ar an roghchlár fréimhe agus taispeántar `personal.notes` taobh istigh de:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Athúsáid id atá ann cheana agus sáraíonn tú an tsraith sin in áit ceann nua a chur leis. Tagann an comhad agus gach réimse atá ar fáil doiciméadaithe mar thuairimí.

### Scripteanna a rith ar imeachtaí córais

Scaoileann Omarchy crúcaí ag roinnt mhaith tráthanna, agus is féidir leat do scripteanna féin a chrochadh díobh. Cónaíonn siad in `~/.config/omarchy/hooks/<event>.d/`, eolaire amháin in aghaidh an imeachta, agus ritheann gach comhad ansin nach gcríochnaíonn le `.sample` le bash, mar do úsáideoir, nuair a tharlaíonn an t-imeacht:

| Imeacht | Cathain a ritheann sé |
| ----- | ------------ |
| `post-boot` | Díreach tar éis don deasc tosú |
| `post-update` | Ag druidim le deireadh `omarchy update`, tar éis pacáistí, aistrithe, agus atosuithe seirbhíse, sula nuashonraítear uirlisí mise |
| `pre-refresh-pacman` | Tar éis do `omarchy refresh pacman` cumraíocht na bpacáistí a athshioncronú, sula nuashonraíonn sé pacáistí; ritheann athrú cainéil é le linn na céime athnuachana céanna sin |
| `theme-set` | Tar éis athrú téama (ainm an téama in `$1`) |
| `font-set` | Tar éis athrú cló (ainm an chló in `$1`) |
| `battery-low` | Nuair a éiríonn an ceallraí íseal (céatadán in `$1`) |

Tá comhad `.sample` i ngach ceann de na heolairí sin cheana a thaispeánann cruth crúca. Buail `.sample` ón ainm chun é a chur ag obair. Chun script atá scríofa agat in áit eile a shuiteáil, úsáid `omarchy hook install post-boot ~/my-hook`, a chóipeálann isteach é agus a dhéanann inrite é.

Dhá nóta faoi chrúcaí na bpacáistí:

- Is in `pre-refresh-pacman` a bhaineann stórtha saincheaptha nó línte `IgnorePkg`, mar go ritheann sé roimh idirbheart na bpacáistí.
- Ní iarrfaidh crúca a úsáideann `sudo` d'fhocal faire ort arís: ritheann `post-update` fad atá údarú sudo `omarchy update` fós úr, agus ritheann `pre-refresh-pacman` díreach tar éis do `omarchy refresh pacman` sudo a úsáid é féin.

### Ag hacáil ar Omarchy féin

Féach, is é seo do ríomhaire. Is féidir leat cibé rud is mian leat a dhéanamh leis. Ach má éilíonn tú comhaid inmheánacha Omarchy a athrú, ná cuir `/usr/share/omarchy` in eagar. Athraigh go dtí an cainéal dev trí _Update > Channel > Dev_ ina áit sin. Nascann sé sin Omarchy le seiceáil amach git den chód foinse in `~/omarchy`, a bhfuil cead agat a athrú mar is mian le do chroí. Níl duine ar bith anseo chun a rá leat cad ba cheart duit a dhéanamh!
