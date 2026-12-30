# Eastóscadh Téacs & Deachtú

Dhá bhealach chun téacs a fháil gan é a chlóscríobh: é a tharraingt amach as aon rud ar an scáileán, nó é a labhairt.

### Eastóscadh Téacs

Buail `Super + Ctrl + Print Screen` chun réigiún ar an scáileán a roghnú le haghaidh eastóscadh téacs. Ansin tiontóidh Tesseract, inneall OCR (aithint téacs) foinse oscailte, an roghnúchán sin go téacs go tapa agus cuirfidh sé ar an ngearrthaisce é. Ansin níl le déanamh agat ach `Super + V` a bhualadh chun greamú. Tá sé faoi _Trigger > Capture_ freisin sa roghchlár Omarchy, leis an gcuid eile de na [huirlisí gabhála](14-screenshots-recording.md).

Tá sé seo an-chabhrach chun seoltaí a tharraingt as buntásca íomhánna nó uimhreacha gutháin atá leabaithe i gceannlínte suíomhanna gréasáin.

![Fógra ag deimhniú gur cóipeáladh téacs ón roghnúchán chuig an ngearrthaisce](images/text-extraction.webp)

### Deachtú

Coinnigh `Right Alt` síos agus labhair, agus beidh an téacs deachtaithe le feiceáil sa limistéar ionchuir atá i bhfócas. Nó brúigh `Alt + Space` chun tosú ag deachtú agus arís chun stopadh.

Tacaítear le ceithre chúlbhrainse deachtúcháin (na cláir a dhéanann an tras-scríobh), agus oibríonn na heochracha teo céanna le gach ceann acu. Roghnaigh ceann acu trí _Setup > Dictation > Engine_ sa roghchlár Omarchy. Má roghnaíonn tú cúlbhrainse, suiteálfar é más gá agus déanfar é mar réamhshocrú don deachtú.

| Cúlbhrainse | Conas a oibríonn sé | Socruithe |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | An réamhshocrú ar shuiteálacha úra i ngach teanga eile, áit a suiteálann brú `Alt + Space` don chéad uair é (íoslódáil 65MB). Úsáideann sé próiseáil scamall gan íoslódálacha múnla as líne | A fhuinneog socruithe féin, áit a roghnaíonn tú próiseáil scamall nó áitiúil. Coinnítear cothrom le dáta é le `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | An réamhshocrú ar shuiteálacha úra in Araibis, Sínis, Ollainnis, Béarla, Fraincis, Gearmáinis, Gréigis, Iodáilis, Seapáinis, Cóiréis, Polainnis, Portaingéilis, Spáinnis agus Vítneaimis, agus cloiseann sé leis féin cé acu díobh a labhraíonn tú. Ritheann sé go hiomlán ar do mheaisín, gan chuntas ná seirbhís chúlra. Íoslódáil 430MB, móide thart ar 440MB ar Intel Panther Lake, áit a ritheann sé ar an NPU. Bainann sé "um"anna agus tosuithe bréagacha amach freisin | Níl aon rud le socrú. Clóscríobhann sé ar fad ag an am céanna nuair a stopann tú, nó de réir mar a labhraíonn tú le _Setup > Dictation > Live_. Tagann ainmneacha san fhuinneog ina ndeachtaíonn tú amach i gceart, mar léann sé an fhuinneog agus tú ag labhairt, gan aon rud a stóráil ná a sheoladh. Liostaigh ainmneacha agus téarmaí eile a fhaigheann sé mícheart faoi _Setup > Dictation > Words_, ceann ar gach líne. Fad a bhíonn sé ag éisteacht, sosann ceol agus físeáin, taispeántar deilbhín micreafóin sa bharra uachtarach agus leanann lonrú do ghuth feadh bhun na fuinneoige |
| [Voxtype](https://voxtype.io/) | Ritheann sé ar do mheaisín. Lódálann sé bunchúnla Béarla a thógann 150MB | Athraigh an múnla le `voxtype setup model`, agus socruithe eile in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Ritheann sé ar do mheaisín. Íoslódálann sé a mhúnla cainte le linn an tsocraithe agus ritheann sé mar sheirbhís úsáideora `hex.service` | Oscail a fhuinneog ón deilbhín tráidire sa bharra uachtarach nó trí `hex` a rith chun an múnla agus socruithe eile a athrú |

Rith `omarchy default dictation` chun a fheiceáil cé acu ceann a roghnaíodh.

Cúpla rud ar chóir a bheith ar eolas agat faoi na heochracha:

- Tosaíonn `Right Alt` deachtú freisin nuair a úsáidtear é in éineacht le modhnóir eile, mar sin bain úsáid as `Left Alt` le haghaidh eochracha teo a dteastaíonn Alt uathu.
- Ar leagan amach méarchláir ina bhfuil `Right Alt` ina AltGr, lena n-áirítear nuair is leagan amach é sin a aistríonn tú chuige, coinnigh síos leis féin é ar feadh nóiméid chun deachtú. Nuair a bhrúitear AltGr in éineacht le heochair eile, clóscríobhann sé a charachtar fós.
- Má roghnaíonn tú Superwhisper, díchumasaítear a eochair teo choinneála féin agus socraítear a scorán féin go `Ctrl + Alt + Space`, á choinneáil ar leith ó eochracha taifeadta Omarchy. Éilíonn Superwhisper ar a laghad eochair teo taifeadta amháin dá chuid féin, agus fanann a eochair teo cealaithe ar fáil. Ní theastaíonn aon chumraíocht Superwhisper in `~/.config/hypr/`.
- Má shocraigh tú deachtú sular tháinig `Alt + Space` chun bheith ina réamhshocrú, d'fhéadfadh sé go bhfuil `F9` agat fós le haghaidh brúigh-chun-labhairt nó `Super + Ctrl + X` chun deachtú a scoránú. Úsáideann painéal na ngníomhairí `Super + Ctrl + X` freisin. Chun na heochracha sin a shaoradh d'aipeanna agus don phainéal, bain aon cheangail deachtúcháin oidhreachta faoi _Setup > Keyboard > Keybindings_.

Le haghaidh d'eochracha teo agus do scripteanna féin, bain úsáid as `omarchy dictation start`, `omarchy dictation stop`, agus `omarchy dictation toggle`. Láimhseálann an cúlbhrainse roghnaithe an taifeadadh agus an tras-scríobh.

### Cúlbhrainse eile a chur leis

Is féidir le cúlbhrainsí breise comhtháthú gan Omarchy a athrú:

- Cuir comhad inrite ar fáil darbh ainm `omarchy-dictation-<backend>` ar `PATH` a ghlacann le `start`, `stop`, agus `toggle` agus a fhilleann go pras, le stádas neamh-nialasach ar theip. Caithfidh `stop` éirí leis nuair atá an soláthraí díomhaoin nó dorochtana.
- Cuir `omarchy-install-dictation-<backend>` ar fáil don socrú; seolann `omarchy default dictation <backend>` é. Cumraíonn sé an soláthraí agus glaonn sé `omarchy-dictation-use <backend>` tar éis socrú rathúil, rud a stopann an cúlbhrainse roimhe agus a shábhálann an rogha.
- Úsáideann ainmneacha cúlbhrainse litreacha cás íochtair, digití, agus fleiscíní.
- Cuir iontráil roghchláir leis faoi `setup.dictation.engine` trí shíneadh roghchláir Omarchy chun an roghnóir sin a ghlaoch.
- Is féidir le comhtháthú deisce roghnach a bheith in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
