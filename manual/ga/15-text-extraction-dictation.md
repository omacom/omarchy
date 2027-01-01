# Eastóscadh Téacs & Deachtú

Dhá bhealach chun téacs a fháil gan é a chlóscríobh: é a tharraingt amach as aon rud ar an scáileán, nó é a labhairt.

### Eastóscadh Téacs

Brúigh `Super + Ctrl + Print Screen` chun réigiún ar an scáileán a roghnú le haghaidh eastóscadh téacs. Ansin tiontóidh Tesseract, inneall OCR (aithint téacs) foinse oscailte, an roghnú sin ina théacs go tapa agus cuirfidh sé ar an ngearrthaisce é. Ansin níl le déanamh agat ach `Super + V` a bhrú chun greamú. Tá sé faoi _Trigger > Capture_ freisin sa roghchlár Omarchy, in éineacht leis na [huirlisí gabhála](14-screenshots-recording.md) eile.

Tá sé seo an-chabhrach chun seoltaí a tharraingt amach as buntásca íomhánna nó uimhreacha gutháin atá leabaithe i gceannlínte suíomhanna gréasáin.

![Fógra a dheimhníonn gur cóipeáladh téacs ón roghnú chuig an ngearrthaisce](images/text-extraction.webp)

### Deachtú

Coinnigh `Right Alt` síos agus labhair, agus beidh an téacs deachtaithe le feiceáil sa réimse ionchuir atá i bhfócas. Nó brúigh `Alt + Space` chun tosú ag deachtú agus arís chun stopadh.

Tacaítear le dhá chúlra deachtúcháin (na cláir a dhéanann an trascríobh), agus oibríonn na haicearraí céanna leis an dá cheann. Roghnaigh ceann trí _Setup > Dictation > Engine_ sa roghchlár Omarchy. Suiteálann roghnú cúlra é más gá agus déanann sé an réamhshocrú é le haghaidh deachtúcháin.

| Cúlra | Conas a oibríonn sé | Socruithe |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | An réamhshocrú ar shuiteálacha úra i ngach teanga eile, áit a suiteálann brú `Alt + Space` don chéad uair é (íoslódáil 65MB). Úsáideann sé próiseáil scamall gan íoslódálacha samhlacha as líne | A fhuinneog socruithe féin, áit a roghnaíonn tú próiseáil scamall nó logánta. Coinnítear cothrom le dáta é le `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | An réamhshocrú ar shuiteálacha úra in Araibis, Sínis, Ollainnis, Béarla, Fraincis, Gearmáinis, Gréigis, Iodáilis, Seapáinis, Cóiréis, Polainnis, Portaingéilis, Spáinnis agus Vítneaimis, agus aithníonn sé leis féin cé acu díobh a labhraíonn tú. Ritheann sé go hiomlán ar do mheaisín, gan chuntas ná seirbhís chúlra. Íoslódáil 430MB, móide thart ar 440MB ar Intel Panther Lake, áit a ritheann sé ar an NPU. Baineann sé "um"anna agus tosuithe bréagacha amach freisin | Níl aon rud le socrú. Clóscríobhann sé ar aon iarraidh nuair a stopann tú, nó de réir mar a labhraíonn tú le _Setup > Dictation > Live_. Tagann ainmneacha san fhuinneog a ndeachtaíonn tú inti amach i gceart, mar léann sé an fhuinneog fad a labhraíonn tú, gan aon rud a stóráil ná a sheoladh. Liostaigh ainmneacha agus téarmaí eile a fhaigheann sé mícheart faoi _Setup > Dictation > Words_, ceann amháin in aghaidh na líne. Nuair a bhíonn sé ag éisteacht, sosann ceol agus físeáin, taispeántar deilbhín micreafóin sa bharra uachtarach agus leanann lonrú do ghuth feadh bhun na fuinneoige |

Rith `omarchy default dictation` le feiceáil cé acu atá roghnaithe.

Cúpla rud ar cheart eolas a bheith agat orthu faoi na heochracha:

- Tosaíonn `Right Alt` an deachtú freisin nuair a úsáidtear é in éineacht le mionathraitheoir eile, mar sin úsáid `Left Alt` le haghaidh aicearraí a dteastaíonn Alt uathu.
- Ar leaganacha amach méarchláir ina bhfuil `Right Alt` ina AltGr, lena n-áirítear nuair is leagan amach é a aistríonn tú chuige, coinnigh síos leis féin é ar feadh nóiméid chun deachtú. Clóscríobhann AltGr a charachtar fós nuair a bhrúitear é in éineacht le heochair eile.
- Díchumasaíonn roghnú Superwhisper a aicearra coinnithe féin agus socraíonn sé a scorán féin chuig `Ctrl + Alt + Space`, agus é á choinneáil ar leith ó eochracha taifeadta Omarchy. Teastaíonn ó Superwhisper aicearra taifeadta amháin ar a laghad dá chuid féin, agus fanann a aicearra cealaithe ar fáil. Níl aon chumraíocht Superwhisper ag teastáil in `~/.config/hypr/`.
- Má shocraigh tú deachtú sular tháinig `Alt + Space` chun bheith ina réamhshocrú, seans go bhfuil `F9` fós agat le haghaidh brú-agus-labhair nó `Super + Ctrl + X` chun deachtú a scoránú. Úsáideann painéal na ngníomhairí `Super + Ctrl + X` freisin. Chun na heochracha sin a shaoradh d'aipeanna agus don phainéal, bain aon cheangail deachtúcháin oidhreachta faoi _Setup > Keyboard > Keybindings_.

Le haghaidh d'aicearraí agus do scripteanna féin, úsáid `omarchy dictation start`, `omarchy dictation stop`, agus `omarchy dictation toggle`. Láimhseálann an cúlra roghnaithe an taifeadadh agus an trascríobh.

### Cúlra eile a chur leis

Is féidir le cúlraí breise comhtháthú gan Omarchy a athrú:

- Cuir comhad inrite ar fáil darbh ainm `omarchy-dictation-<backend>` ar `PATH` a ghlacann le `start`, `stop`, agus `toggle` agus a fhilleann go pras, le stádas neamh-nialasach ar theip. Caithfidh `stop` éirí leis nuair atá an soláthraí díomhaoin nó dorochtana.
- Cuir `omarchy-install-dictation-<backend>` ar fáil le haghaidh socraithe; seolann `omarchy default dictation <backend>` é. Cumraíonn sé an soláthraí agus glaonn sé `omarchy-dictation-use <backend>` tar éis socrú rathúil, rud a stopann an cúlra roimhe seo agus a shábhálann an rogha.
- Úsáideann ainmneacha cúlra litreacha cás íochtair, digití, agus fleiscíní.
- Cuir iontráil roghchláir faoi `setup.dictation.engine` trí shíneadh roghchláir Omarchy chun an roghnóir sin a ghlaoch.
- Is féidir le comhtháthú roghnach deisce a bheith in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
