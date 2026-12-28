# Baint Téacs & Deachtú

Dhá bhealach chun téacs a fháil gan é a chlóscríobh: é a tharraingt amach as aon rud ar an scáileán, nó é a labhairt.

### Baint Téacs

Buail `Super + Ctrl + Print Screen` chun réigiún ar an scáileán a roghnú le haghaidh baint téacs. Déanfaidh Tesseract, inneall OCR (aithint téacs) foinse oscailte, an rogha sin a thiontú go téacs go tapa ansin agus cuirfidh sé ar an ngearrthaisce é. Ansin níl le déanamh agat ach `Super + V` a bhrú chun é a ghreamú. Tá sé faoi _Trigger > Capture_ freisin i roghchlár Omarchy, in éineacht leis na [huirlisí gabhála](14-screenshots-recording.md) eile.

Tá sé seo an-úsáideach chun seoltaí a ghabháil as buntásca íomhánna nó uimhreacha gutháin atá leabaithe i gceannlínte suíomhanna gréasáin.

![Fógra a dheimhníonn gur cóipeáladh téacs ón rogha chuig an ngearrthaisce](images/text-extraction.webp)

### Deachtú

Coinnigh `Right Alt` síos agus labhair, agus beidh an téacs deachtaithe le feiceáil sa limistéar ionchuir faoi fhócas nuair a scaoileann tú uait é. Nó brúigh `Alt + Space` chun tosú ag deachtú agus arís chun stopadh.

Tacaítear le ceithre backend deachtúcháin (na cláir a dhéanann an tras-scríobh), agus oibríonn na heochracha teo céanna le gach ceann acu. Roghnaigh ceann trí _Setup > Defaults > Dictation_ i roghchlár Omarchy. Má roghnaíonn tú backend, suiteálfar é más gá agus déanfar é an réamhshocrú don deachtú.

| Backend | Conas a oibríonn sé | Socruithe |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Is é an réamhshocrú é ar shuiteálacha úra, agus próiseáil scamall in úsáid aige gan íoslódálacha samhlacha as líne | A fhuinneog socruithe féin, áit a roghnaíonn tú próiseáil scamall nó áitiúil. Coinníonn `omarchy update` cothrom le dáta é |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Ritheann sé go hiomlán ar do mheaisín, gan chuntas ná seirbhís chúlra. Íoslódáil 430MB, móide thart ar 440MB ar Intel Panther Lake, áit a ritheann sé ar an NPU. Baineann sé "um"anna agus tosuithe bréagacha amach freisin | Níl aon rud le socrú. Fad a bhíonn sé ag éisteacht, taispeántar deilbhín micreafóin sa bharra uachtarach agus leanann lonrú do ghuth feadh bhun na fuinneoige |
| [Voxtype](https://voxtype.io/) | Ritheann sé ar do mheaisín. Lódálann sé samhail bhunúsach Bhéarla a thógann 150MB | Athraigh an tsamhail le `voxtype setup model`, agus socruithe eile in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Ritheann sé ar do mheaisín. Íoslódálann sé a shamhail urlabhra le linn an tsocraithe agus ritheann sé mar an tseirbhís úsáideora `hex.service` | Oscail a fhuinneog ón deilbhín tráidire sa bharra uachtarach nó trí `hex` a rith chun an tsamhail agus socruithe eile a athrú |

Rith `omarchy default dictation` chun a fheiceáil cé acu ceann atá roghnaithe.

Cúpla rud ba chóir a bheith ar eolas agat faoi na heochracha:

- Tosaíonn `Right Alt` deachtú freisin nuair a úsáidtear é in éineacht le modhnóir eile, mar sin bain úsáid as `Left Alt` le haghaidh eochracha teo a dteastaíonn Alt uathu.
- Ar leaganacha amach méarchláir ina bhfuil `Right Alt` ina AltGr, lena n-áirítear nuair is leagan amach den sórt sin ceann a aistríonn tú chuige, coinnigh síos é leis féin ar feadh nóiméid chun deachtú. Nuair a bhrúitear AltGr in éineacht le heochair eile, clóscríobhann sé a charachtar fós.
- Má roghnaíonn tú Superwhisper, díchumasaítear a eochair the choinneála féin agus socraítear a scorán féin go `Ctrl + Alt + Space`, ionas go gcoinnítear ar leithligh ó eochracha taifeadta Omarchy é. Teastaíonn ar a laghad eochair the taifeadta amháin dá chuid féin ó Superwhisper, agus fanann a eochair the cealaithe ar fáil. Ní theastaíonn aon chumraíocht Superwhisper in `~/.config/hypr/`.
- Má shocraigh tú deachtú sular tháinig `Alt + Space` chun bheith ina réamhshocrú, seans go bhfuil `F9` fós agat le haghaidh brú-agus-labhair nó `Super + Ctrl + X` chun deachtú a scoránú. Úsáideann painéal na ngníomhairí `Super + Ctrl + X` freisin. Chun na heochracha sin a shaoradh d'aipeanna agus don phainéal, bain aon cheangaltáin oidhreachta deachtúcháin faoi _Setup > Keyboard > Keybindings_.

Le haghaidh d'eochracha teo agus do scripteanna féin, bain úsáid as `omarchy dictation start`, `omarchy dictation stop`, agus `omarchy dictation toggle`. Láimhseálann an backend roghnaithe an taifeadadh agus an tras-scríobh.

### Backend eile a chur leis

Is féidir le backends breise comhtháthú gan Omarchy a athrú:

- Cuir comhad inrite ar fáil darbh ainm `omarchy-dictation-<backend>` ar `PATH` a ghlacann le `start`, `stop`, agus `toggle` agus a fhilleann go pras, le stádas neamhnialasach ar theip. Caithfidh `stop` éirí leis nuair a bhíonn an soláthraí díomhaoin nó dorochtana.
- Cuir `omarchy-install-dictation-<backend>` ar fáil don socrú; seolann `omarchy default dictation <backend>` é. Cumraíonn sé an soláthraí agus glaonn sé ar `omarchy-dictation-use <backend>` tar éis socrú rathúil, rud a stopann an backend roimhe seo agus a shábhálann an rogha.
- Úsáideann ainmneacha backend litreacha cás íochtair, digití, agus fleiscíní.
- Cuir iontráil roghchláir Defaults leis trí shíneadh roghchláir Omarchy chun glaoch ar an roghnóir sin.
- Is féidir le comhtháthú roghnach deisce a bheith in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
