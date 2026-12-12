# VM Windows

Nuair a bhíonn clár Windows ann nach féidir leat a bheith gan é ar chor ar bith, cosúil le Microsoft Office, is féidir leat Windows 11 a rith i meaisín fíorúil (VM) díreach ar do dheasc Omarchy. Tá sé beartaithe do ghnáthfheidhmchláir: níl pas-trí GPU ar bith ann, mar sin níl sé oiriúnach do chearrbhachas ná d'eagarthóireacht físe. Tá sé ar fáil ar mheaisíní x86_64 agus aarch64 (Windows 11 on Arm á shuiteáil ar aarch64, lena n-áirítear Macanna Apple Silicon atá ag rith Omarchy).

## Suiteáil

Sula dtosaíonn tú, seiceáil dhá rud:

- **Fíorúlú.** Teastaíonn KVM ó do mheaisín, an fíorúlú atá ionsuite i Linux, a dtacaíonn formhór na meaisíní leis. Ar x86_64 bíonn sé múchta sa BIOS uaireanta; ar aarch64 ní mór do Linux tosú le rochtain ar mhodh hipearfhaireora (EL2). Inseoidh an suiteálaí duit mura bhfuil KVM ar fáil.
- **Spás diosca.** Teastaíonn cibé méid a thugann tú do Windows uait, móide thart ar 10GB don íomhá féin.

Ansin:

1. Roghnaigh _Install > Windows_ ó roghchlár Omarchy (`Super + Space`).
2. Tabhair freagra ar cé mhéad RAM, cé mhéad croíleacán CPU, agus cé mhéad diosca atá le tabhairt ar láimh (is é 64GB nó níos mó an t-íosmhéid ciallmhar).
3. Roghnaigh ainm úsáideora agus pasfhocal Windows. Fág bán iad agus gheobhaidh tú `docker` / `admin`.
4. Fan leis an íoslódáil. Is gnách 10-15 nóiméad, agus is féidir leat an dul chun cinn a leanúint sa bhrabhsálaí ag `http://127.0.0.1:8006`. Iarrann an brabhsálaí an t-ainm úsáideora agus an pasfhocal céanna sula n-osclaíonn sé an consól.

![Deasc Windows le Outlook ar oscailt, ag rith i bhfuinneog ar Omarchy](images/windows-vm.webp)

## É a úsáid

Nuair atá sé suiteáilte, seol _Windows_ ó roghchlár Omarchy (`Super + Space`). Tosaíonn sé sin an VM mura bhfuil sé ag rith cheana agus nascann sé thú leis ar lánscáileán thar RDP, prótacal deisce cianda Windows féin. Tabhair 15-30 soicind dó ar thosú ó fhuar.

Iompraíonn an seisiún fuaim, do mhicreafón, agus gearrthaisce roinnte, mar sin oibríonn cóipeáil téacs idir Linux agus Windows gan stró. Leanann an taifeach d'fhuinneog, agus cuireann Omarchy scálú do thaispeána tríd, mar sin ní praiseach doiléir é ar scáileán HiDPI.

Nuair a dhúnann tú an fhuinneog, múchtar an VM go huathoibríoch. Más fearr leat é a fhágáil ag rith, abair go bhfuil rud éigin ag obair leis istigh ann, seol le `omarchy windows vm launch --keep-alive` é ina ionad sin.

Tá an chuid eile de na rialuithe ar an ordú céanna:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Comhaid a roinnt

Roinntear an t-eolaire `~/Windows` i d'eolaire baile leis an VM go huathoibríoch. Cuir comhaid ann más mian leat go mbeidh teacht ag Windows orthu. Tá diosca fíorúil an VM féin in `~/.windows`.

Ní féidir le Windows aon rud eile ar do chóras comhad a bhaint amach, mar sin tá tú sábháilte ó aon rud olc ar thaobh Windows. Ní féidir le haon rud ar do líonra Windows a bhaint amach ach an oiread: ní fhreagraíonn a phoirt ach ar localhost, agus iarrann an consól gréasáin ar phort 8006 ainm úsáideora agus pasfhocal Windows, mar sin ní féidir le cuntas áitiúil eile an VM a thiomáint.

Is féidir leis an dá fhillteán a bheith ina symlinks chuig eolairí ar leatsa iad, rud atá áisiúil nuair a theastaíonn uait an diosca fíorúil a chur ar thiomántán níos mó. Tomhaiseann an suiteálaí an spás saor ar an gcóras comhad a choinníonn `~/.windows` i ndáiríre. Coinnigh an dá cheann mar eolairí ar leith, agus ná cuir ceann taobh istigh den cheann eile: folmhaíonn an bhaint eolaire an diosca agus coinníonn sí an ceann roinnte, agus diúltaíonn Omarchy aon rud a bhaint mura féidir léi an dá cheann a aithint óna chéile.

## Ceadúnú

Is é Windows 11 Pro an leagan a shuiteáiltear, gan ghníomhachtú. Beidh d'eochair cheadúnais féin ag teastáil uait chun na gnéithe faoi ghlas a úsáid.

Más le Windows a seoladh an ríomhaire seo, tá an eochair OEM fós sa bhuanearraí fiú tar éis Omarchy a shuiteáil. Priontáil í le `omarchy windows key`. Tá an eochair sin ceangailte leis an meaisín seo. Gníomhachtóidh sí Windows a athshuiteáiltear ar an gcrua-earraí seo, ach de ghnáth ní ghníomhachtóidh sí an VM.

## É a athrú nó a bhaint

Chun an leithdháileadh acmhainní a athrú níos déanaí, rith `omarchy windows vm install` i teirminéal, a athscríobhann cumraíocht an VM ó do fhreagraí.

Tá comhad Docker Compose an VM ag `/var/lib/omarchy/windows/docker-compose.yml` agus is le root é, mar sin ní féidir le próiseas atá ag rith mar thusa é a athscríobh. Más gá duit é a chur in eagar de láimh (mar shampla chun gléas USB a fheistiú), cuir in eagar le `sudo` é agus féach na roghanna go léir ar [tionscadal Dockur Windows](https://github.com/dockur/windows).

Chun an rud ar fad a dhíchur, úsáid _Remove > Windows_ ó roghchlár Omarchy. Scriosann sé sin diosca an VM in `~/.windows` agus gach rud a suiteáladh taobh istigh de Windows, mar sin cóipeáil aon rud a theastaíonn uait amach as an VM ar dtús. Fágtar d'fhillteán roinnte `~/Windows` mar atá.
