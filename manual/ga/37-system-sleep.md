# Cumhacht, Codladh & Codladh Geimhridh

Clúdaíonn an chaibidil seo an chaoi a sábhálann do mheaisín cumhacht: an phróifíl chumhachta ina ritheann sé, fionraí (codladh, agus do sheisiún coinnithe sa chuimhne), agus codladh geimhridh (do sheisiún sábháilte ar an diosca agus an meaisín múchta). Tá fionraí ar siúl de réir réamhshocraithe. Ní thógann codladh geimhridh ach ordú amháin le cur ar bun. Má iompraíonn ceachtar acu go dona ar do chrua-earraí, is féidir leat é a mhúchadh.

### Próifílí cumhachta

Malartaíonn próifíl chumhachta feidhmíocht ar shaol na ceallraí. Ar ríomhaire glúine, cuimhníonn Omarchy do phróifíl ar leithligh agus tú plugáilte isteach agus agus tú ag rith ar an gceallra, agus aistríonn sé idir an dá cheann de réir mar a phlugálann tú isteach agus amach. As an mbosca, ciallaíonn sé sin feidhmíocht ar AC agus cothrom ar cheallra.

Is é an bealach is tapúla é a athrú ná an painéal cumhachta sa bharra ag an mbarr (`Super + Ctrl + P`), a liostaíonn na próifílí a thairgeann do mheaisín. Ar ríomhairí glúine a dtacaítear leo socraíonn sé teorainn luchta freisin, le barrlíonadh go 100% do nuair a thaistealaíonn tú.

![An painéal cumhachta ag taispeáint lucht na ceallraí, a sláinte, lá de stair na ceallraí, agus na trí phróifíl chumhachta](images/power-panel.webp)

Ón teirminéal:

| Ordú | Cad a dhéanann sé |
| --- | --- |
| `omarchy powerprofiles list` | Taispeánann sé na próifílí a thairgeann do mheaisín |
| `omarchy powerprofiles set autodetect power-saver` | Socraíonn sé an phróifíl don staid ina bhfuil tú faoi láthair |
| `omarchy powerprofiles set battery power-saver` | Socraíonn sé an phróifíl do staid de réir ainm, gan aon rud a dhíphlugáil |

Is é cibé rud a roghnaíonn tú an rud a gheobhaidh tú ar ais an chéad uair eile a bheidh tú sa staid sin.

Ar mheaisín a bhfuil an-bheagán cuimhne aige, nó ceann ar cheart dó gach a bhfuil aige a thabhairt do jab aonair, is féidir leat Omarchy a rith gan an barra ag an mbarr, na painéil, agus na beochaintí ar chor ar bith. Féach [Bídeach](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Scoránaigh fionraí

Tá fionraí sa roghchlár córais, faoi _System_ sa roghchlár Omarchy nó ar `Super + Esc`. Cuireann dúnadh clúdach ríomhaire glúine ar cheallra i bhfionraí é freisin (féach [monatóirí](34-monitors.md#extending-and-mirroring-laptop-displays) le haghaidh a ndéanann an clúdach nuair a bhíonn tú plugáilte isteach).

Mura n-oibríonn fionraí go comhsheasmhach ar do mheaisín, rith `omarchy toggle suspend` sa teirminéal chun an rogha a cheilt ón roghchlár córais. Tugann an t-ordú céanna ar ais í.

### Scoránaigh codladh geimhridh

Ní chuirtear codladh geimhridh ar bun go dtí go n-iarrann tú é:

1. Cinntigh go bhfuil an spás diosca agat. Cruthaíonn codladh geimhridh toirt `/swap` ar do thiomántán tosaithe ar mhéid do RAM, mar sin ar mheaisín 32GB, beidh 32GB+ saor ag teastáil uait dó i gcónaí.
2. Rith `omarchy hibernation setup` sa teirminéal.
3. Cuardaigh an rogha codladh geimhridh sa roghchlár córais (_System_ nó `Super + Esc`), agus féach an n-oibríonn sé go comhsheasmhach ar do chóras.

Mura n-oibríonn, bain arís é le `omarchy hibernation remove`.

Oibríonn codladh geimhridh le ceachtar tosaitheoir (systemd-boot nó Limine), ach ní oibríonn sé fad a bhíonn [Secure Boot](49-security.md#secure-boot) ar siúl, agus níl sé ar fáil ar Apple Silicon Macs.

### NVIDIA DGX Spark agus meaisíní GB10 eile

Ar mheaisíní NVIDIA GB10, amhail an DGX Spark agus an ASUS Ascent GX10, tá fionraí agus codladh geimhridh múchta, mar atá siad i DGX OS de chuid NVIDIA, toisc nach bhfuil sé léirithe go fóill go n-oibríonn codladh ar na crua-earraí sin. Ní bhaineann an scorán fionraí agus socrú an chodlata geimhridh leo ansin.

Chun codladh a chur ar siúl arís mar sin féin, bain `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` le `sudo rm`. Fillfidh fionraí ar an roghchlár ansin, agus is féidir codladh geimhridh a chur ar bun mar is féidir ar mheaisíní eile. Cuireann rith `sudo omarchy apply hardware --install-user "$USER"` an comhad ar ais.
