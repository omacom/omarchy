# Eastóscadh Téacs & Deachtú

Dhá bhealach chun téacs a fháil gan é a chlóscríobh: tarraing amach as aon rud ar an scáileán é, nó labhair é.

### Eastóscadh Téacs

Brúigh `Super + Ctrl + Print Screen` chun réigiún ar an scáileán a roghnú le haghaidh eastóscadh téacs. Déanfaidh Tesseract, inneall OCR (aithint optúil carachtar) foinse oscailte, an rogha sin a thiontú go téacs go tapa ansin agus é a chur ar an ngearrthaisce. Ansin níl le déanamh agat ach `Super + V` a bhrú chun é a ghreamú. Tá sé faoi _Trigger > Capture_ sa roghchlár Omarchy freisin, in éineacht leis na [huirlisí gabhála](14-screenshots-recording.md) eile.

Tá sé seo an-úsáideach chun seoltaí a tharraingt as buntásca íomhánna nó uimhreacha gutháin atá leabaithe i gceannlínte suíomhanna gréasáin.

![Fógra a dheimhníonn gur cóipeáladh téacs ón rogha chuig an ngearrthaisce](images/text-extraction.webp)

### Deachtú

Coinnigh `Right Alt` brúite agus labhair, agus beidh an téacs deachtaithe le feiceáil sa limistéar ionchuir atá i bhfócas. Nó brúigh `Alt + Space` chun tosú ag deachtú agus arís chun stopadh.

Tacaítear le ceithre chúltaca deachtaithe (na cláir a dhéanann an tras-scríobh), agus oibríonn na heochracha teo céanna leo go léir. Roghnaigh ceann trí _Setup > Defaults > Dictation_ sa roghchlár Omarchy. Má roghnaíonn tú cúltaca, suiteálfar é más gá agus déanfar an réamhshocrú don deachtú de.

| Cúltaca | Conas a oibríonn sé | Socruithe |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | An réamhshocrú ar shuiteálacha úra i ngach teanga eile, ag baint úsáide as próiseáil scamall gan íoslódálacha samhlacha as líne | A fhuinneog socruithe féin, áit a roghnaíonn tú próiseáil scamall nó próiseáil áitiúil. Coinnítear cothrom le dáta é le `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | An réamhshocrú ar shuiteálacha úra in Araibis, Sínis, Ollainnis, Béarla, Fraincis, Gearmáinis, Gréigis, Iodáilis, Seapáinis, Cóiréis, Polainnis, Portaingéilis, Spáinnis agus Vítneaimis, agus cloiseann sé leis féin cé acu díobh a labhraíonn tú. Ritheann sé go hiomlán ar do mheaisín, gan cuntas ná seirbhís chúlra. Íoslódáil 430MB, móide thart ar 440MB ar Intel Panther Lake, áit a ritheann sé ar an NPU. Baineann sé "um"anna agus tosuithe bréagacha amach freisin | Níl aon rud le socrú. Clóscríobhann sé ar fad ag an am céanna nuair a stopann tú, nó de réir mar a labhraíonn tú le `omarchy dictation live on`. Fad a bhíonn sé ag éisteacht, sosann ceol agus físeáin, taispeántar deilbhín micreafóin sa bharra uachtarach agus leanann lonrú do ghuth ar feadh bhun na fuinneoige |
| [Voxtype](https://voxtype.io/) | Ritheann sé ar do mheaisín. Lódálann sé samhail bhunúsach Bhéarla a thógann 150MB | Athraigh an tsamhail le `voxtype setup model`, agus socruithe eile in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Ritheann sé ar do mheaisín. Íoslódálann sé a shamhail cainte le linn an tsocraithe agus ritheann sé mar an tseirbhís úsáideora `hex.service` | Oscail a fhuinneog ón deilbhín tráidire sa bharra uachtarach nó trí `hex` a rith chun an tsamhail agus socruithe eile a athrú |

Rith `omarchy default dictation` chun a fheiceáil cé acu ceann a roghnaíodh.

Cúpla rud ar cheart eolas a bheith agat orthu faoi na heochracha:

- Tosaíonn `Right Alt` deachtú freisin nuair a úsáidtear in éineacht le modhnóir eile é, mar sin bain úsáid as `Left Alt` le haghaidh eochracha teo a dteastaíonn Alt uathu.
- Ar leagan amach méarchláir ina bhfuil `Right Alt` ina AltGr, lena n-áirítear nuair is leagan amach é sin a aistríonn tú chuige, coinnigh brúite leis féin ar feadh nóiméid é chun deachtú. Nuair a bhrúitear AltGr in éineacht le heochair eile, clóscríobhann sé a charachtar fós.
- Má roghnaíonn tú Superwhisper, díchumasaítear a eochair theo coinneála féin agus socraítear a scorán féin go `Ctrl + Alt + Space`, rud a choinníonn ar leithligh ó eochracha taifeadta Omarchy é. Éilíonn Superwhisper eochair theo taifeadta amháin ar a laghad dá chuid féin, agus fanann a eochair theo cealaithe ar fáil. Níl aon chumraíocht Superwhisper ag teastáil in `~/.config/hypr/`.
- Má shocraigh tú deachtú sula ndearnadh réamhshocrú de `Alt + Space`, seans go bhfuil `F9` agat fós le haghaidh brú-chun-labhairt nó `Super + Ctrl + X` chun deachtú a scoránú. Úsáideann painéal na ngníomhairí `Super + Ctrl + X` freisin. Chun na heochracha sin a shaoradh d'aipeanna agus don phainéal, bain aon cheangail deachtaithe oidhreachta faoi _Setup > Keyboard > Keybindings_.

I gcás d'eochracha teo agus do scripteanna féin, bain úsáid as `omarchy dictation start`, `omarchy dictation stop`, agus `omarchy dictation toggle`. Láimhseálann an cúltaca roghnaithe an taifeadadh agus an tras-scríobh.

### Cúltaca eile a chur leis

Is féidir le cúltacaí breise comhtháthú gan Omarchy a athrú:

- Cuir comhad inrite ar fáil darb ainm `omarchy-dictation-<backend>` ar `PATH` a ghlacann le `start`, `stop`, agus `toggle` agus a fhilleann go pras, le stádas neamh-nialasach ar theip. Caithfidh `stop` éirí leis nuair atá an soláthraí díomhaoin nó dorochtana.
- Cuir `omarchy-install-dictation-<backend>` ar fáil don socrú; seolann `omarchy default dictation <backend>` é. Cumraíonn sé an soláthraí agus glaonn sé ar `omarchy-dictation-use <backend>` tar éis socrú rathúil, rud a stopann an cúltaca roimhe seo agus a shábhálann an rogha.
- Úsáideann ainmneacha cúltaca litreacha cás íochtair, digití, agus fleiscíní.
- Cuir iontráil roghchláir Defaults leis trí shíneadh roghchláir Omarchy chun glaoch ar an roghnóir sin.
- Is féidir comhtháthú deisce roghnach a bheith in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
