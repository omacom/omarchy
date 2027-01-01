# Seatanna den Chóras

Is cóip shábháilte de do chóras é seatán ar féidir leat tosú ar ais isteach ann nuair a bhriseann rud éigin. Tógann Omarchy ceann go huathoibríoch roimh gach nuashonrú, mar sin níl nuashonrú dona níos mó ná atosaigh amháin ó bheith curtha ar ceal. Is féidir leat do cheann féin a thógáil am ar bith le `omarchy snapshot create`.

Clúdaíonn seatán an córas, ní do chomhaid féin. Tugann sé ar ais an córas comhad fréimhe, áit a bhfuil an córas oibriúcháin agus a phacáistí, ach ní `/home`. Mar sin is é an réiteach é ar nuashonrú córais briste, agus ní bealach é chun comhaid phearsanta caillte a aisghabháil. Chuige sin teastaíonn cúltaca díot féin: féach [ní cúltacaí iad seatanna](#snapshots-are-not-backups).

## Cén luchtóir tosaithe atá agat?

Is é an luchtóir tosaithe an clár beag a thosaíonn Omarchy nuair a chastar an meaisín air, agus is ann freisin a liostaítear seatanna ag am tosaithe. Úsáideann Omarchy ceann de dhá cheann, agus tá na céimeanna éagsúil. Rith `omarchy boot backend` chun a fheiceáil cé acu ceann atá agat:

| A phriontálann sé | Atá agat | Le fáil ar |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Suiteálacha nua UEFI |
| `limine` | Limine | Suiteálacha níos sine, meaisíní BIOS, agus Macanna Intel |

## Le systemd-boot

1. **Tosaigh an seatán.** Roghnaigh _System > Snapshots_ sa roghchlár Omarchy (`Super + Space`) agus roghnaigh an seatán ar mhaith leat tosú isteach ann. Atosóidh an meaisín isteach ann uair amháin. Mura dtosóidh an córas fada go leor chuige sin, coinnigh `Space` síos agus an meaisín ag tosú chun an roghchlár tosaithe a fheiceáil, áit a liostaítear gach seatán agus an ceann is nuaí ar dtús lena leagan Omarchy agus a dháta.
2. **Bain triail as.** Tosóidh seatán le sraith shealadach ar a bharr, mar sin is féidir leat é a úsáid mar is gnách, ach beidh aon rud a athraíonn tú imithe ag an gcéad atosaigh eile.
3. **Déan do chóras de.** Cliceáil an fógra a thagann aníos nuair a logálann tú isteach, roghnaigh _System > Snapshots > Restore This Snapshot_, nó rith `omarchy snapshot restore`. Tarlaíonn an t-aischur agus an meaisín ag atosú.

Fanann an córas mar a bhí sé roimh an aischur sa roghchlár tosaithe mar _Before restore_, agus cuireann `omarchy snapshot restore backup` ar ais é.

Ón teirminéal:

| Ordú | A ndéanann sé |
| --- | --- |
| `omarchy snapshot list` | Liostaíonn sé na seatanna ar féidir leat tosú iontu |
| `omarchy snapshot boot 12` | Atosaíonn sé isteach i seatán 12 uair amháin |
| `omarchy snapshot restore 12` | Déanann sé seatán 12 ina chóras ag an gcéad atosaigh eile |
| `omarchy snapshot restore --cancel` | Ligeann sé duit d'intinn a athrú roimh an atosaigh sin |

## Le Limine

1. **Oscail an roghchlár tosaithe.** Fanann sé i bhfolach de réir réamhshocraithe, mar sin brúigh eochair ar bith chomh luath is a thosaíonn Limine chun é a thaispeáint.
2. **Tosaigh an seatán.** Roghnaigh an seatán ar mhaith leat tosú isteach ann de réir an dáta agus an leagain. Taispeántar leagan Omarchy ag am an tseatáin sa chúinne íochtarach ar chlé.

   ![Roghchlár tosaithe Limine le liosta seatanna dátaithe faoi Omarchy](images/snapshots-bootloader.webp)

3. **Déan do chóras de.** Nuair atá tú logáilte isteach, tagann fógra aníos ag insint duit go bhfuil tú i seatán intosaithe. Cliceáil é chun an t-aischur a thosú, nó rith `omarchy snapshot restore`.

   ![Fógra ag rá go bhfuil tú i seatán agus gur cheart duit é a aischur roimh atosú](images/snapshots-restore.webp)

Bogann suiteáil Limine go systemd-boot nuair a ritheann tú _Setup > Security > Secure Boot_ (féach [Secure Boot](49-security.md#secure-boot)). Ní féidir an bogadh sin a chur ar ceal agus scriosann sé na seatanna a tógadh roimhe, mar sin déan cinnte nach dteastaíonn aon cheann acu uait ar dtús.

## Cad nach mbaineann aischur leis

Toisc nach rolltar `/home` ar ais, is féidir le dhá rud iontas a chur ort tar éis aischurtha:

- **Coinnítear d'eolaire `~/.config` mar atá.** Má tá tú ag rolladh ar ais go leagan níos luaithe de leabharlann nó d'fheidhmchlár a stórálann a chomhaid chumraíochta i bhformáid níos nuaí, beidh ort é sin a réiteach de láimh tú féin.
- **Coinnítear taifead Omarchy ar na himircí a ritheadh freisin.** Cónaíonn sé i d'eolaire baile, mar sin fanann imircí a ritheadh tar éis an seatán a thógáil marcáilte mar déanta, cé go bhfuil na hathruithe a rinne siad ar an gcóras comhad fréimhe rollta ar ais, agus ní rithfidh an chéad `omarchy update` eile iad arís. Mar sin má nuashonraíonn tú arís tar éis aischurtha agus má tá rud ar iarraidh fós a bhí curtha ar bun ag nuashonrú níos luaithe, sin an chúis is dóichí.

## Ní cúltacaí iad seatanna

Cosnaíonn seatanna an córas, ní d'obair. Ní chuimsíonn siad d'eolaire baile, agus cónaíonn siad ar an tiomántán céanna le gach rud eile, mar sin ní féidir leo comhad a scrios tú a thabhairt ar ais, agus imíonn siad má fhaigheann an tiomántán bás nó má ghoidtear an ríomhaire glúine. Ní dhéanann Omarchy cúltaca de do chomhaid duit. Caithfidh tú bealach a roghnú agus é a chur ar bun.

Tá na rudaí ar fiú iad a choinneáil i d'eolaire baile ar fad: do dhoiciméid, do phictiúir, agus do thionscadail, do shocruithe i `~/.config`, agus d'eochracha i `~/.ssh`. Trí bhealach éasca chun an dara cóip a choinneáil:

- **Sioncrónaigh leis an néal.** Suiteáil Dropbox le _Install > Service > Dropbox_ agus coinnigh do dhoiciméid ina fhillteán. Féach [aipeanna agus seirbhísí tráchtála](22-commercial-apps-services.md).
- **Cóipeáil chuig tiomántán seachtrach.** Plugáil isteach é agus seiceáil cá háit a fheictear é in Files. Má ghléasann sé ag `/run/media/$USER/Backup`, rith `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Cóipeálann rití níos déanaí comhaid athraithe agus coinníonn siad comhaid a scrios tú ón ríomhaire glúine. Úsáid tiomántán criptithe má tá comhaid íogaire á gcóipeáil agat amhail eochracha SSH.
- **Cóipeáil chuig meaisín eile.** Oibríonn an `rsync` céanna thar SSH: `rsync -a ~/Work/ nas:Work/`. Le haghaidh fillteáin ar mhaith leat é a bheith á scáthánú go leanúnach agus tú ag obair, féach `rsw` i [feidhmeanna na blaosc](28-shell-functions.md).

Is sábháilte cód nuair a bhrúitear chuig cianda git é. Chun a fháil amach cé na comhaid socruithe is leatsa le coinneáil, féach [dotfiles](44-dotfiles.md).

Cibé ceann a roghnaíonn tú, ní chlúdaíonn cúltaca atá sa mhála céanna leis an ríomhaire glúine ach leath den mhéid a d'fhéadfadh dul amú.
