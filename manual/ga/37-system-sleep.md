# Cumhacht, Codladh & Geimhriú

Clúdaíonn an chaibidil seo conas a shábhálann do mheaisín cumhacht: an phróifíl chumhachta ina ritheann sé, fionraí (codladh, agus do sheisiún coinnithe sa chuimhne), agus geimhriú (do sheisiún sábháilte ar an diosca agus an meaisín múchta). Tá fionraí ar siúl de réir réamhshocraithe. Ní thógann sé ach ordú amháin chun geimhriú a shocrú. Má iompraíonn ceachtar acu go dona ar do chrua-earraí, is féidir leat é a mhúchadh.

### Próifílí cumhachta

Déanann próifíl chumhachta comhréiteach idir feidhmíocht agus saol ceallra. Ar ríomhaire glúine, cuimhníonn Omarchy do phróifíl ar leithligh don staid phlugáilte isteach agus don staid atá ag rith ar cheallra, agus aistríonn sé idir an dá cheann de réir mar a phlugálann tú isteach agus amach. As an mbosca, ciallaíonn sé sin feidhmíocht ar AC agus cothromaithe ar cheallra.

Is é an bealach is tapúla chun é a athrú ná an painéal cumhachta sa bharra uachtarach (`Super + Ctrl + P`), a liostaíonn na próifílí a thairgeann do mheaisín. Má tá eochair feidhmíochta ar do ríomhaire glúine, timthriallaíonn sé tríothu. Ar ríomhairí glúine a dtacaítear leo, socraíonn sé teorainn luchtaithe freisin, le breisiú go 100% don uair a thaistealaíonn tú.

![An painéal cumhachta ag taispeáint lucht ceallra, sláinte, lá de stair ceallra, agus na trí phróifíl chumhachta](images/power-panel.webp)

Ón teirminéal:

| Ordú | Cad a dhéanann sé |
| --- | --- |
| `omarchy powerprofiles list` | Taispeánann sé na próifílí a thairgeann do mheaisín |
| `omarchy powerprofiles set autodetect power-saver` | Socraíonn sé an phróifíl don staid ina bhfuil tú faoi láthair |
| `omarchy powerprofiles set battery power-saver` | Socraíonn sé an phróifíl do staid de réir ainm, gan aon rud a dhíphlugáil |

Cibé rud a roghnaíonn tú, is é sin a gheobhaidh tú ar ais an chéad uair eile a bheidh tú sa staid sin.

Ar mheaisín a bhfuil fíorbheagán cuimhne air, nó ceann ar cheart dó gach a bhfuil aige a thabhairt d'aon phost amháin, is féidir leat Omarchy a rith gan an barra uachtarach, gan painéil, agus gan beochan ar chor ar bith. Féach [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Scoránaigh fionraí

Tá fionraí sa roghchlár córais, faoi _System_ sa roghchlár Omarchy nó ar `Super + Esc`. Cuireann dúnadh clúdach ríomhaire glúine ar cheallra ar fionraí é freisin (féach [monatóirí](34-monitors.md#extending-and-mirroring-laptop-displays) chun a fháil amach cad a dhéanann an clúdach nuair atá tú plugáilte isteach).

Mura n-oibríonn fionraí go comhsheasmhach ar do mheaisín, rith `omarchy toggle suspend` sa teirminéal chun an rogha a cheilt ón roghchlár córais. Tugann an t-ordú céanna ar ais í.

### Scoránaigh geimhriú

Ní shocraítear geimhriú go dtí go n-iarrann tú é:

1. Déan cinnte go bhfuil an spás diosca agat. Cruthaíonn geimhriú toirt `/swap` ar do thiomántán tosaithe ar mhéid do RAM, mar sin ar mheaisín 32GB, beidh 32GB+ saor ag teastáil uait i gcónaí chuige.
2. Rith `omarchy hibernation setup` sa teirminéal.
3. Cuardaigh an rogha geimhrithe sa roghchlár córais (_System_ nó `Super + Esc`), agus féach an n-oibríonn sé go comhsheasmhach ar do chóras.

Mura n-oibríonn, bain arís é le `omarchy hibernation remove`.

Oibríonn geimhriú le ceachtar tosaitheoir (systemd-boot nó Limine), ach ní oibríonn sé fad atá [Secure Boot](49-security.md#secure-boot) ar siúl, agus níl sé ar fáil ar ríomhairí Mac le Apple Silicon.

### NVIDIA DGX Spark agus meaisíní GB10 eile

Ar mheaisíní NVIDIA GB10, ar nós an DGX Spark agus an ASUS Ascent GX10, tá fionraí agus geimhriú múchta, mar atá siad i DGX OS de chuid NVIDIA, toisc nár léiríodh go n-oibríonn codladh ar na crua-earraí sin go fóill. Ní bhaineann an scorán fionraí ná socrú an gheimhrithe leo sin.

Chun codladh a chasadh air arís mar sin féin, bain `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` le `sudo rm`. Filleann fionraí ar an roghchlár ansin, agus is féidir geimhriú a shocrú mar is féidir ar mheaisíní eile. Cuireann rith `sudo omarchy apply hardware --install-user "$USER"` an comhad ar ais.
