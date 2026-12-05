# Windows VM

Nuair a bhíonn clár Windows ann a chaithfidh a bheith agat go géar, cosúil le Microsoft Office, is féidir leat Windows 11 a rith i meaisín fíorúil (VM) díreach ar do dheasc Omarchy. Tá sé beartaithe do ghnáthfheidhmchláir: níl aon GPU passthrough ann, mar sin níl sé oiriúnach do chearrbhachas ná d'eagarthóireacht físe. Níl sé ar fáil ach ar mheaisíní x86_64.

## Suiteáil

Sula dtosaíonn tú, seiceáil dhá rud:

- **Fíorúlú.** Teastaíonn KVM ó do mheaisín, an fíorúlú atá ionsuite i Linux, a dtacaíonn formhór na meaisíní leis. Bíonn sé múchta sa BIOS uaireanta, agus inseoidh an suiteálaí duit más amhlaidh atá.
- **Spás diosca.** Teastaíonn cibé rud a thugann tú do Windows, móide thart ar 10GB don íomhá féin.

Ansin:

1. Roghnaigh _Install > Windows_ ó roghchlár Omarchy (`Super + Space`).
2. Freagair cé mhéad RAM, cé mhéad croíleacán CPU, agus cé mhéad diosca atá le tabhairt ar láimh (is é 64GB nó níos mó an t-íosmhéid ciallmhar).
3. Roghnaigh ainm úsáideora agus pasfhocal Windows. Fág bán iad agus gheobhaidh tú `docker` / `admin`.
4. Fan leis an íoslódáil. Is gnách 10-15 nóiméad, agus is féidir leat an dul chun cinn a leanúint sa bhrabhsálaí ag `http://127.0.0.1:8006`. Iarrann an brabhsálaí an t-ainm úsáideora agus an pasfhocal céanna sula n-osclaíonn sé an consól.

![Deasc Windows le Outlook ar oscailt, ag rith i bhfuinneog ar Omarchy](images/windows-vm.webp)

## Á úsáid

Nuair atá sé suiteáilte, seol _Windows_ ó roghchlár Omarchy (`Super + Space`). Tosaíonn sé sin an VM mura bhfuil sé ag rith cheana féin agus nascann sé thú leis go lánscáileán thar RDP, prótacal deisce cianda Windows féin. Tabhair 15-30 soicind dó nuair a thosaíonn sé ó fhuar.

Iompraíonn an seisiún fuaim, do mhicreafón, agus gearrthaisce chomhroinnte, mar sin oibríonn cóipeáil téacs idir Linux agus Windows gan stró. Leanann an taifeach d'fhuinneog, agus cuireann Omarchy scálú do thaispeána ar aghaidh tríd, mar sin ní praiseach doiléir é ar scáileán HiDPI.

Nuair a dhúnann tú an fhuinneog, múchtar an VM go huathoibríoch. Más fearr leat é a fhágáil ag rith, abair go bhfuil rud éigin ag obair leis istigh ann, seol é le `omarchy windows vm launch --keep-alive` ina ionad.

Tá an chuid eile de na rialuithe ar an ordú céanna:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Comhaid a roinnt

Tá an t-eolaire `~/Windows` i d'eolaire baile comhroinnte go huathoibríoch leis an VM. Cuir comhaid ann más mian leat go mbeidh Windows in ann teacht orthu. Tá diosca fíorúil an VM féin in `~/.windows`.

Ní féidir le Windows teacht ar aon rud eile ar do chóras comhad, mar sin tá tú sábháilte ó aon rud olc ar thaobh Windows. Ní féidir le haon rud ar do líonra teacht ar Windows ach an oiread: ní fhreagraíonn a phoist ach ar localhost, agus iarrann an consól gréasáin ar phort 8006 ainm úsáideora agus pasfhocal Windows, mar sin ní féidir le cuntas áitiúil eile an VM a thiomáint.

Is féidir leis an dá fhillteán a bheith ina symlinks chuig eolairí leat féin, rud atá áisiúil nuair is mian leat an diosca fíorúil a chur ar thiomántán níos mó. Tomhaiseann an suiteálaí an spás saor ar an gcóras comhad ina bhfuil `~/.windows` i ndáiríre. Coinnigh an dá cheann mar eolairí ar leith, agus ná cuir ceann acu taobh istigh den cheann eile: folmhaíonn an bhaint eolaire an diosca agus coinníonn sí an ceann comhroinnte, agus diúltaíonn Omarchy aon rud a bhaint mura féidir léi an dá cheann a aithint óna chéile.

## Ceadúnú

Is é Windows 11 Pro an leagan a shuiteáiltear, gan ghníomhachtú. Beidh d'eochair cheadúnais féin ag teastáil uait chun na gnéithe faoi gheata a úsáid.

Má tháinig an ríomhaire seo le Windows, tá an eochair OEM fós sa bhuanfhirmware fiú tar éis Omarchy a shuiteáil. Priontáil í le `omarchy windows key`. Tá an eochair sin ceangailte leis an meaisín seo. Gníomhachtóidh sí Windows a athshuiteáiltear ar an gcrua-earraí seo, ach de ghnáth ní ghníomhachtóidh sí an VM.

## É a athrú nó a bhaint

Chun an leithdháileadh acmhainní a athrú níos déanaí, rith `omarchy windows vm install` i teirminéal, a athscríobhann cumraíocht an VM ó do fhreagraí.

Tá comhad Docker Compose an VM ag `/var/lib/omarchy/windows/docker-compose.yml` agus is le root é, mar sin ní féidir le próiseas a ritheann mar tusa é a athscríobh. Más gá duit é a chur in eagar de láimh (mar shampla chun gléas USB a chur suas), cuir in eagar é le `sudo` agus féach na roghanna go léir ar [tionscadal Dockur Windows](https://github.com/dockur/windows).

Chun an rud ar fad a dhíchur, bain úsáid as _Remove > Windows_ ó roghchlár Omarchy. Scriosann sé sin diosca an VM in `~/.windows` agus gach rud a suiteáladh taobh istigh de Windows, mar sin cóipeáil aon rud a theastaíonn uait amach as an VM ar dtús. Fágtar d'fhillteán comhroinnte `~/Windows` mar atá.
