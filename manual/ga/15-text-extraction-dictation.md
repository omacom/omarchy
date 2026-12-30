# Eastóscadh Téacs & Deachtú

Dhá bhealach chun téacs a fháil gan é a chlóscríobh: é a tharraingt amach as aon rud ar an scáileán, nó é a labhairt.

### Eastóscadh Téacs

Buail `Super + Ctrl + Print Screen` chun réigiún ar an scáileán a roghnú le haghaidh eastóscadh téacs. Déanfaidh Tesseract, inneall OCR (aithint téacs) foinse oscailte, an rogha sin a thiontú ina théacs go tapa ansin agus é a chur ar an ngearrthaisce. Ansin ní gá duit ach `Super + V` a bhualadh chun é a ghreamú. Tá sé faoi _Trigger > Capture_ i roghchlár Omarchy freisin, in éineacht leis na [huirlisí gabhála](14-screenshots-recording.md) eile.

Tá sé seo an-chabhrach chun seoltaí a tharraingt amach as buntásca íomhánna nó uimhreacha gutháin atá leabaithe i gceannlínte suíomhanna gréasáin.

![Fógra ag deimhniú gur cóipeáladh téacs ón rogha chuig an ngearrthaisce](images/text-extraction.webp)

### Deachtú

Coinnigh `Right Alt` síos agus labhair, agus beidh an téacs deachtaithe le feiceáil sa limistéar ionchuir atá i bhfócas. Nó brúigh `Alt + Space` chun tosú ag deachtú agus arís chun stopadh.

Tacaítear le ceithre backend deachtúcháin (na cláir a dhéanann an tras-scríobh), agus oibríonn na heochracha teo céanna le gach ceann acu. Roghnaigh ceann acu trí _Setup > Dictation > Engine_ i roghchlár Omarchy. Má roghnaíonn tú backend, suiteálfar é más gá agus déanfar é mar an réamhshocrú don deachtú.

| Backend | Conas a oibríonn sé | Socruithe |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | An réamhshocrú ar shuiteálacha úra i ngach teanga eile, ag úsáid próiseála néil gan íoslódálacha samhlacha as líne | A fhuinneog socruithe féin, áit a roghnaíonn tú próiseáil néil nó áitiúil. Coinnítear cothrom le dáta é le `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | An réamhshocrú ar shuiteálacha úra in Araibis, Sínis, Ollainnis, Béarla, Fraincis, Gearmáinis, Gréigis, Iodáilis, Seapáinis, Cóiréis, Polainnis, Portaingéilis, Spáinnis agus Vítneaimis, agus cloiseann sé leis féin cé acu díobh a labhraíonn tú. Ritheann sé go hiomlán ar do mheaisín, gan chuntas ná seirbhís cúlra. Íoslódáil 430MB, móide thart ar 440MB ar Intel Panther Lake, áit a ritheann sé ar an NPU. Baineann sé "um"anna agus tosuithe bréagacha amach freisin | Níl aon rud le socrú. Clóscríobhann sé ar fad ag an am céanna nuair a stopann tú, nó de réir mar a labhraíonn tú le _Setup > Dictation > Live_. Tagann ainmneacha san fhuinneog ina ndeachtaíonn tú amach i gceart, mar léann sé an fhuinneog fad a labhraíonn tú, gan aon rud a stóráil ná a sheoladh. Liostaigh ainmneacha agus téarmaí eile a fhaigheann sé mícheart faoi _Setup > Dictation > Words_, ceann ar gach líne. Fad a bhíonn sé ag éisteacht, sosann ceol agus físeáin, taispeántar deilbhín micreafóin sa bharra uachtarach agus leanann lonrú do ghuth feadh bhun na fuinneoige |
| [Voxtype](https://voxtype.io/) | Ritheann sé ar do mheaisín. Lódálann sé samhail bhunúsach Béarla a thógann 150MB | Athraigh an tsamhail le `voxtype setup model`, agus socruithe eile in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Ritheann sé ar do mheaisín. Íoslódálann sé a shamhail cainte le linn an tsocraithe agus ritheann sé mar an tseirbhís úsáideora `hex.service` | Oscail a fhuinneog ón deilbhín sa tráidire sa bharra uachtarach nó trí `hex` a rith chun an tsamhail agus socruithe eile a athrú |

Rith `omarchy default dictation` chun a fheiceáil cé acu ceann a roghnaíodh.

Cúpla rud ar cheart duit a bheith ar an eolas fúthu maidir leis na heochracha:

- Tosaíonn `Right Alt` an deachtú freisin nuair a úsáidtear é in éineacht le modhnóir eile, mar sin bain úsáid as `Left Alt` le haghaidh eochracha teo a dteastaíonn Alt uathu.
- Ar leagan amach méarchláir ina bhfuil `Right Alt` ina AltGr, lena n-áirítear nuair is leagan amach é sin a aistríonn tú chuige, coinnigh síos leis féin é ar feadh nóiméid chun deachtú. Clóscríobhann AltGr a charachtar fós nuair a bhrúitear é in éineacht le heochair eile.
- Díchumasaíonn roghnú Superwhisper a eochair teo coinnigh-síos féin agus socraíonn sé a scorán féin go `Ctrl + Alt + Space`, á choinneáil ar leithligh ó eochracha taifeadta Omarchy. Teastaíonn ó Superwhisper eochair teo taifeadta amháin dá chuid féin ar a laghad, agus fanann a eochair teo cealaithe ar fáil. Níl aon chumraíocht Superwhisper ag teastáil in `~/.config/hypr/`.
- Má shocraigh tú an deachtú sular tháinig `Alt + Space` chun bheith ina réamhshocrú, d'fhéadfadh sé go bhfuil `F9` agat fós le haghaidh brú-chun-labhairt nó `Super + Ctrl + X` chun an deachtú a scoránú. Úsáideann painéal na ngníomhairí `Super + Ctrl + X` freisin. Chun na heochracha sin a shaoradh d'aipeanna agus don phainéal, bain aon cheangail deachtúcháin oidhreachta faoi _Setup > Keyboard > Keybindings_.

Le haghaidh d'eochracha teo agus do scripteanna féin, bain úsáid as `omarchy dictation start`, `omarchy dictation stop`, agus `omarchy dictation toggle`. Láimhseálann an backend roghnaithe an taifeadadh agus an tras-scríobh.

### Backend Eile a Chur Leis

Is féidir le backendanna breise comhtháthú gan Omarchy a athrú:

- Cuir comhad inrite ar fáil darb ainm `omarchy-dictation-<backend>` ar `PATH` a ghlacann le `start`, `stop`, agus `toggle` agus a fhilleann go pras, le stádas neamhnialasach ar theip. Caithfidh `stop` éirí leis nuair atá an soláthraí díomhaoin nó nach bhfuil sé ar fáil.
- Cuir `omarchy-install-dictation-<backend>` ar fáil le haghaidh an tsocraithe; seolann `omarchy default dictation <backend>` é. Cumraíonn sé an soláthraí agus glaonn sé `omarchy-dictation-use <backend>` tar éis socrú rathúil, a stopann an backend roimhe seo agus a shábhálann an rogha.
- Úsáideann ainmneacha backend litreacha beaga, digití, agus fleiscíní.
- Cuir iontráil roghchláir leis faoi `setup.dictation.engine` trí shíneadh roghchláir Omarchy chun glaoch ar an roghnóir sin.
- Is féidir le comhtháthú deisce roghnach a bheith in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
