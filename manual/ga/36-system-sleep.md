# Codladh an chórais

Cumasaíonn Omarchy fionraí de réir réamhshocraithe, agus geimhriú nuair a bheidh sé socraithe, ach má bhíonn fadhbanna agat le ceachtar acu ar do mheaisín, is féidir leat iad a scoránú as.

Ar mheaisíní NVIDIA GB10, ar nós an DGX Spark agus an ASUS Ascent GX10, tá fionraí agus geimhriú múchta, mar atá siad in DGX OS de chuid NVIDIA, mar nach bhfuil sé léirithe fós go n-oibríonn codladh ar an gcrua-earraí sin. Ní bhaineann an scoránú fionraí ná socrú an gheimhrithe leis na meaisíní sin. Chun codladh a chasadh air arís, bain `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` le `sudo rm`; filleann Fionraí ansin ar an roghchlár, agus is féidir geimhriú a shocrú mar ar mheaisíní eile. Cuireann rith `sudo omarchy apply hardware --install-user "$USER"` an comhad ar ais.

### Próifílí cumhachta

Ar ríomhaire glúine, cuimhiníonn Omarchy do phróifíl chumhachta ar leithligh don staid plugáilte isteach agus don staid ag rith ar cheallra, agus athraíonn sé idir an dá cheann de réir mar a phlugálann tú isteach agus a dhíphlugálann tú. Díreach as an mbosca, ciallaíonn sé sin feidhmíocht ar AC agus cothrom ar cheallra.

Is é an bealach is tapúla chun é a athrú ná an painéal cumhachta sa bharra uachtarach (`Super + Ctrl + P`), a liostaíonn na próifílí a thairgeann do mheaisín. Ar ríomhairí glúine a dtacaítear leo, socraíonn sé teorainn luchtaithe freisin, le barrlíonadh go 100% don uair a bheidh tú ag taisteal.

Is féidir leat a fheiceáil cad a thairgeann do mheaisín le `omarchy powerprofiles list`, agus an ceann atá uait don staid ina bhfuil tú faoi láthair a shocrú le `omarchy powerprofiles set autodetect power-saver`. Chun an staid eile a shocrú gan aon rud a dhíphlugáil, ainmnigh go díreach í: `omarchy powerprofiles set battery power-saver`. Cibé rud a roghnaíonn tú, is é sin a gheobhaidh tú ar ais an chéad uair eile a bheidh tú sa staid sin.

### Scoránaigh fionraí

Scoránaíonn tú fionraí trí `omarchy toggle suspend` a rith ón teirminéal. Ní dhéanann sé sin ach an rogha faoi _System_ (nó `Super + Esc`) a thaispeáint/a cheilt, agus ansin is féidir leat a fheiceáil an n-oibríonn sé go comhsheasmhach ar do chóras. Mura n-oibríonn, is féidir leat é a cheilt arís leis an ordú céanna.

### Scoránaigh geimhriú

Socraíonn tú geimhriú trí `omarchy hibernation setup` a rith ón teirminéal (níl sé ar fáil ar ríomhairí Mac le Apple Silicon). Cruthaíonn geimhriú foghlúim /swap ar do thiomántán tosaithe ar mhéid do leithdháilte RAM fhisiciúil, mar sin déan cinnte go bhfuil neart spáis le spáráil agat. Ar mheaisín 32GB, beidh 32GB+ saor in aisce ag teastáil uait i gcónaí don ghlúim seo. Oibríonn geimhriú le systemd-boot agus le Limine araon, ach ní oibríonn sé agus [Secure Boot](48-security.md#secure-boot) ar siúl.

Nuair a bheidh sé socraithe, feicfidh tú an rogha geimhrithe faoi _System_ (nó `Super + Esc`), agus ansin is féidir leat a fheiceáil an n-oibríonn sé go comhsheasmhach ar do chóras. Mura n-oibríonn, is féidir leat é a bhaint arís trí `omarchy hibernation remove` a rith.
