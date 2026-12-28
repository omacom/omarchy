# Eastóscadh Téacs & Deachtú

Dhá bhealach le téacs a fháil gan é a chlóscríobh: é a tharraingt amach as rud ar bith ar an scáileán, nó é a labhairt.

### Eastóscadh Téacs

Brúigh `Super + Ctrl + Print Screen` chun réigiún ar an scáileán a roghnú le haghaidh eastóscadh téacs. Ansin tiontóidh Tesseract, inneall OCR (aithint téacs) foinse oscailte, an rogha sin ina téacs go tapa agus cuirfidh sé ar an ngearrthaisce é. Ansin níl le déanamh agat ach `Super + V` a bhrú chun é a ghreamú. Tá sé ar fáil freisin faoi _Truicear > Gabháil_ i roghchlár Omarchy, in éineacht leis na [huirlisí gabhála](14-screenshots-recording.md) eile.

Tá sé seo an-úsáideach chun seoltaí a fháil as buntásca íomhánna nó uimhreacha gutháin atá leabaithe i gceannlínte suíomhanna gréasáin.

![Fógra a dheimhníonn gur cóipeáladh téacs ón rogha chuig an ngearrthaisce](images/text-extraction.webp)

### Deachtú

Coinnigh `Right Alt` síos agus labhair, agus beidh an téacs deachtaithe le feiceáil sa limistéar ionchuir atá i bhfócas nuair a scaoilfidh tú é. Nó brúigh `Alt + Space` chun tosú ag deachtú agus arís chun stopadh.

Tacaítear le ceithre chúlchóras deachtaithe (na cláir a dhéanann an tras-scríobh), agus oibríonn na heochracha aicearra céanna le gach ceann acu. Roghnaigh ceann acu trí _Socrú > Réamhshocruithe > Deachtú_ i roghchlár Omarchy. Má roghnaíonn tú cúlchóras, suiteálfar é más gá agus déanfar an réamhshocrú de le haghaidh deachtaithe.

| Cúlchóras | Mar a oibríonn sé | Socruithe |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | An réamhshocrú ar shuiteálacha úra, agus próiseáil scamall in úsáid aige gan íoslódálacha samhlacha as líne | A fhuinneog socruithe féin, áit a roghnaíonn tú próiseáil scamall nó próiseáil áitiúil. Coinnítear cothrom le dáta é le `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Ritheann sé go hiomlán ar do mheaisín, gan chuntas ná seirbhís chúlra. Íoslódáil 430MB, móide thart ar 440MB ar Intel Panther Lake, áit a ritheann sé ar an NPU. Baineann sé "um"anna agus túsanna bréagacha amach freisin | Níl aon rud le socrú. Fad a bhíonn sé ag éisteacht, sosann ceol agus físeáin, taispeántar deilbhín micreafóin sa bharra uachtarach agus leanann lonrú do ghuth feadh bhun na fuinneoige |
| [Voxtype](https://voxtype.io/) | Ritheann sé ar do mheaisín. Lódálann sé samhail bhunúsach Béarla a thógann 150MB | Athraigh an tsamhail le `voxtype setup model`, agus socruithe eile in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Ritheann sé ar do mheaisín. Íoslódálann sé a shamhail cainte le linn an tsocraithe agus ritheann sé mar sheirbhís úsáideora `hex.service` | Oscail a fhuinneog ón deilbhín tráidire sa bharra uachtarach nó trí `hex` a rith chun an tsamhail agus socruithe eile a athrú |

Rith `omarchy default dictation` chun a fheiceáil cé acu atá roghnaithe.

Cúpla rud ba chóir a bheith ar eolas agat faoi na heochracha:

- Tosaíonn `Right Alt` deachtú freisin nuair a úsáidtear é in éineacht le hathróir eile, mar sin bain úsáid as `Left Alt` le haghaidh eochracha aicearra a dteastaíonn Alt uathu.
- Ar leagan amach méarchláir ina bhfuil `Right Alt` ina AltGr, lena n-áirítear nuair is leagan amach é sin a aistríonn tú chuige, coinnigh síos é leis féin ar feadh nóiméid chun deachtú a dhéanamh. Má bhrúitear AltGr in éineacht le heochair eile, clóscríobhann sé a charachtar fós.
- Má roghnaíonn tú Superwhisper, díchumasaítear a eochair aicearra choinneála féin agus socraítear a scorán féin go `Ctrl + Alt + Space`, rud a choinníonn ar leithligh é ó eochracha taifeadta Omarchy. Teastaíonn ó Superwhisper ar a laghad eochair aicearra taifeadta amháin dá chuid féin, agus fanann a eochair aicearra chealaithe ar fáil. Níl aon chumraíocht Superwhisper ag teastáil in `~/.config/hypr/`.
- Má shocraigh tú deachtú sular tháinig `Alt + Space` chun bheith ina réamhshocrú, d'fhéadfadh sé go bhfuil `F9` fós agat le haghaidh brúigh-chun-labhairt nó `Super + Ctrl + X` chun deachtú a scoránú. Úsáideann painéal na ngníomhairí `Super + Ctrl + X` freisin. Chun na heochracha sin a shaoradh d'aipeanna agus don phainéal, bain aon cheangail deachtaithe oidhreachta faoi _Socrú > Méarchlár > Ceangail Eochracha_.

Le haghaidh d'eochracha aicearra agus do scripteanna féin, bain úsáid as `omarchy dictation start`, `omarchy dictation stop`, agus `omarchy dictation toggle`. Láimhseálann an cúlchóras roghnaithe an taifeadadh agus an tras-scríobh.

### Cúlchóras eile a chur leis

Is féidir le cúlchórais bhreise comhtháthú gan Omarchy a athrú:

- Cuir comhad inrite ar fáil darb ainm `omarchy-dictation-<backend>` ar `PATH` a ghlacann le `start`, `stop`, agus `toggle` agus a fhilleann go pras, le stádas neamhnialasach ar theip. Caithfidh `stop` éirí leis nuair atá an soláthraí díomhaoin nó nach bhfuil sé ar fáil.
- Cuir `omarchy-install-dictation-<backend>` ar fáil le haghaidh socraithe; seolann `omarchy default dictation <backend>` é. Cumraíonn sé an soláthraí agus glaonn sé ar `omarchy-dictation-use <backend>` tar éis socrú rathúil, rud a stopann an cúlchóras roimhe seo agus a shábhálann an rogha.
- Úsáideann ainmneacha cúlchóras litreacha beaga, digití, agus fleiscíní.
- Cuir iontráil sa roghchlár Réamhshocruithe leis trí bhreisíocht roghchlár Omarchy chun glaoch ar an roghnóir sin.
- Is féidir comhtháthú roghnach deisce a bheith in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
