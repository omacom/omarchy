# Snaipseanna Córais

Cruthaímid snaipseanna go huathoibríoch le gach nuashonrú ar Omarchy, ach más mian leat do cheann féin a chruthú, is féidir leat `omarchy-snapshot create` a úsáid.

Braitheann an chaoi a dtosaíonn tú agus a n-athchóiríonn tú snaipse ar an lódálaí tosaithe a úsáideann do mheaisín ag tosú. Úsáideann suiteálacha nua UEFI systemd-boot; úsáideann suiteálacha níos sine, meaisíní BIOS, agus ríomhairí Mac le Intel Limine. Insíonn `omarchy-boot-backend` duit cé acu ceann atá agat. Bogann suiteáil níos sine go systemd-boot nuair a ritheann tú _Setup > Security > Secure Boot_ (féach [Tosú Slán](48-security.md#secure-boot)). Ní féidir an t-aistriú sin a chur ar ceal agus scriosann sé na snaipseanna a tógadh roimhe, mar sin déan cinnte nach dteastaíonn aon cheann acu uait ar dtús.

## Le systemd-boot

Roghnaigh _System > Snapshots_ i roghchlár Omarchy agus roghnaigh an snaipse ar mhaith leat tosú isteach ann. Atosaíonn an meaisín ann uair amháin. Nó coinnigh Space síos agus an meaisín ag tosú chun an roghchlár tosaithe a fheiceáil, áit a liostáiltear gach snaipse, an ceann is nuaí ar dtús, lena leagan Omarchy agus a dháta.

Tosaíonn snaipse le ciseal sealadach ar a bharr, mar sin is féidir leat é a úsáid mar is gnáth, ach imeoidh aon rud a athraíonn tú ag an gcéad atosaigh eile. Chun é a choinneáil, déan do chóras de: cliceáil an fógra a thagann chun solais nuair a logálann tú isteach, roghnaigh _System > Snapshots > Restore This Snapshot_, nó rith `omarchy-snapshot restore`. Tarlaíonn an t-athchóiriú agus an meaisín ag atósú. Fanann an córas mar a bhí sé roimhe sin sa roghchlár tosaithe mar _Before restore_, agus cuireann `omarchy-snapshot restore backup` ar ais é.

Ón teirminéal:

- liostálann `omarchy-snapshot list` na snaipseanna is féidir leat tosú iontu;
- atosaíonn `omarchy-snapshot boot 12` isteach i snaipse 12 uair amháin;
- déanann `omarchy-snapshot restore 12` córas de snaipse 12 ag an gcéad atosaigh eile, agus athraíonn `omarchy-snapshot restore --cancel` d’intinn roimh an atosaigh sin.

## Le Limine

Chun snaipse a thosú agus a athchóiriú, roghnaíonn tú é ó lódálaí tosaithe Limine. Fanann an roghchlár tosaithe i bhfolach de réir réamhshocraithe, mar sin brúigh eochair ar bith chomh luath agus a thosaíonn Limine chun é a thabhairt chun solais.

Ón scáileán sin, roghnaigh an snaipse ar mhaith leat tosú isteach ann bunaithe ar an dáta agus ar an leagan. Is féidir leagan Omarchy ag am an snaipse a fheiceáil sa chúinne íochtair ar chlé.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Nuair a shroicheann tú isteach, preabfaidh fógra aníos ag cur in iúl duit go bhfuil tú i snaipse intosaite agus, má chliceálann tú é, tosóidh sé an próiseas athchóirithe. Nó is féidir leat `omarchy-snapshot restore` a úsáid.

 ![snapshots-restore](images/snapshots-restore.webp)

## Cad a chlúdaíonn athchóiriú

Tugann athchóiriú do chóras comhad fréimhe ar ais, ach ní thugann sé do `/home` ar ais. Mar sin oibríonn sé chun nuashonrú córais briste a fhilleadh, ach ní chun comhaid phearsanta caillte a aisghabháil.

Ciallaíonn sé seo freisin go gcoimeádtar do chomhadlann `~/.config` mar atá sí. Mar sin má tá tú ag filleadh ar leagan níos luaithe de leabharlann nó d’fheidhmchlár a stórálann comhaid chumraíochta i bhformáid nua, beidh ort é sin a réiteach de láimh.

Baineann an rud céanna le taifead Omarchy féin ar na himircí a ritheadh cheana: tá sé i do chomhadlann bhaile, mar sin mairfidh sé tríd an athchóiriú. Fanann imircí a ritheadh tar éis an snaipse a thógáil marcáilte mar déanta, cé gur cuireadh na hathruithe a rinne siad ar an gcóras comhad fréimhe ar ceal, agus ní rithfidh an chéad `omarchy update` eile iad arís. Mar sin má nuashonraíonn tú arís tar éis athchóirithe agus má tá rud éigin a bhunaigh nuashonrú níos luaithe fós ar iarraidh, is dócha gurb é sin an chúis.
