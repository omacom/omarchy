# Eastóscadh Téacs & Deachtú

Dhá bhealach le téacs a fháil gan é a chlóscríobh: é a tharraingt amach as aon ní ar an scáileán, nó é a labhairt.

### Eastóscadh Téacs

Brúigh `Super + Ctrl + Print Screen` chun réigiún a roghnú ar an scáileán le haghaidh eastóscadh téacs. Ansin dhéanfaidh Tesseract, inneall OCR (aitheantas téacs) foinse oscailte, an rogha sin a thiontú go téacs go tapa agus a chur ar an ngearrthaisce. Ansin ní gá ach `Super + V` a bhrú chun é a ghreamú. Tá sé faoi _Trigger > Capture_ sa roghchlár Omarchy freisin, in éineacht leis na [huirlisí gabhála](14-screenshots-recording.md) eile.

Tá sé seo an-chabhrach chun seoltaí a fháil as buntásca íomhánna nó uimhreacha gutháin atá leabaithe i gceannlínte suíomhanna gréasáin.

![Fógra a dheimhníonn gur cóipeáladh téacs ón rogha chuig an ngearrthaisce](images/text-extraction.webp)

### Deachtú

Coinnigh `Right Alt` síos agus labhair, agus beidh an téacs deachtaithe le feiceáil sa réimse ionchuir atá faoi fhócas. Nó brúigh `Alt + Space` chun tosú ag deachtú agus arís chun stopadh.

Tacaítear le ceithre chúlbhrainse deachtúcháin (na cláir a dhéanann an tras-scríobh), agus oibríonn na heochracha teo céanna le gach ceann acu. Roghnaigh ceann trí _Setup > Dictation > Engine_ sa roghchlár Omarchy. Má roghnaíonn tú cúlbhrainse, suiteálfar é más gá agus déanfar é mar réamhshocrú don deachtú.

| Cúlbhrainse | Conas a oibríonn sé | Socruithe |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | An réamhshocrú ar shuiteálacha úra i ngach teanga eile, ag úsáid próiseála néil gan íoslódálacha samhlacha as líne | A fhuinneog socruithe féin, áit a roghnaíonn tú próiseáil néil nó áitiúil. Coinnítear cothrom le dáta é le `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | An réamhshocrú ar shuiteálacha úra in Araibis, Sínís, Ollainnis, Béarla, Fraincis, Gearmáinis, Gréigis, Iodáilis, Seapáinis, Cóiréis, Polainnis, Portaingéilis, Spáinnis agus Vítneaimis, agus aithníonn sé leis féin cé acu díobh a labhraíonn tú. Ritheann sé go hiomlán ar do mheaisín, gan cuntas ná seirbhís chúlra. Íoslódáil 430MB, móide thart ar 440MB ar Intel Panther Lake, áit a ritheann sé ar an NPU. Baineann sé "um"anna agus tosuithe bréagacha amach freisin | Níl aon rud le socrú. Clóscríobhann sé ar fad ag an am céanna nuair a stopann tú, nó agus tú ag labhairt le _Setup > Dictation > Live_. Liostaigh ainmneacha agus téarmaí a fhaigheann sé mícheart faoi _Setup > Dictation > Words_, ceann ar gach líne. Agus é ag éisteacht, sosann ceol agus físeáin, taispeántar deilbhín micreafóin sa bharra uachtarach agus leanann lonrú do ghuth feadh bhun na fuinneoige |
| [Voxtype](https://voxtype.io/) | Ritheann sé ar do mheaisín. Lódálann sé samhail bhunúsach Bhéarla a thógann 150MB | Athraigh an tsamhail le `voxtype setup model`, agus socruithe eile in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Ritheann sé ar do mheaisín. Íoslódálann sé a shamhail cainte le linn an tsocraithe agus ritheann sé mar an tseirbhís úsáideora `hex.service` | Oscail a fhuinneog ón deilbhín tráidire sa bharra uachtarach nó trí `hex` a rith chun an tsamhail agus socruithe eile a athrú |

Rith `omarchy default dictation` chun a fheiceáil cé acu ceann atá roghnaithe.

Cúpla rud ba chóir a bheith ar eolas agat faoi na heochracha:

- Tosaíonn `Right Alt` deachtú freisin nuair a úsáidtear é in éineacht le modhnóir eile, mar sin úsáid `Left Alt` le haghaidh eochracha teo a dteastaíonn Alt uathu.
- Ar leagan amach méarchláir ina bhfuil `Right Alt` ina AltGr, lena n-áirítear nuair is leagan amach é sin a aistríonn tú chuige, coinnigh síos leis féin é ar feadh nóiméid chun deachtú. Má bhrúitear AltGr in éineacht le heochair eile, clóscríobhann sé a charachtar fós.
- Má roghnaíonn tú Superwhisper, díchumasaítear a eochair teo coinneála féin agus socraítear a scorán féin go `Ctrl + Alt + Space`, á choinneáil ar leith ó eochracha taifeadta Omarchy. Éilíonn Superwhisper eochair teo taifeadta amháin ar a laghad dá chuid féin, agus fanann a eochair teo cealaithe ar fáil. Níl aon chumraíocht Superwhisper ag teastáil in `~/.config/hypr/`.
- Má shocraigh tú deachtú sula ndearnadh réamhshocrú de `Alt + Space`, seans go bhfuil `F9` fós agat le haghaidh brú-chun-labhairt nó `Super + Ctrl + X` chun deachtú a scoránú. Úsáideann painéal na ngníomhairí `Super + Ctrl + X` freisin. Chun na heochracha sin a shaoradh d'aipeanna agus don phainéal, bain aon cheangail deachtúcháin leagáide faoi _Setup > Keyboard > Keybindings_.

Le haghaidh d'eochracha teo agus do scripteanna féin, úsáid `omarchy dictation start`, `omarchy dictation stop`, agus `omarchy dictation toggle`. Láimhseálann an cúlbhrainse roghnaithe an taifeadadh agus an tras-scríobh.

### Cúlbhrainse eile a chur leis

Is féidir le cúlbhrainsí breise comhtháthú gan Omarchy a athrú:

- Cuir comhad inrite ar fáil darbh ainm `omarchy-dictation-<backend>` ar `PATH` a ghlacann le `start`, `stop`, agus `toggle` agus a fhilleann go pras, le stádas neamh-nialasach ar theip. Caithfidh `stop` éirí leis nuair atá an soláthraí díomhaoin nó gan a bheith ar fáil.
- Cuir `omarchy-install-dictation-<backend>` ar fáil don socrú; seolann `omarchy default dictation <backend>` é. Cumraíonn sé an soláthraí agus glaonn sé `omarchy-dictation-use <backend>` tar éis socrú rathúil, rud a stopann an cúlbhrainse roimhe agus a shábhálann an rogha.
- Úsáideann ainmneacha cúlbhrainse litreacha cás íochtair, digití, agus fleiscíní.
- Cuir iontráil roghchláir faoi `setup.dictation.engine` trí shíneadh roghchláir Omarchy chun an roghnóir sin a ghlaoch.
- Is féidir le comhtháthú deisce roghnach a bheith in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
