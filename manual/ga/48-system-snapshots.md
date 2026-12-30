# Snapshotanna an Chórais

Is cóip shábháilte de do chóras é snapshot ar féidir leat tosú ar ais inti nuair a bhriseann rud éigin. Tógann Omarchy ceann go huathoibríoch roimh gach nuashonrú, mar sin níl drochnuashonrú riamh níos mó ná atosaí amháin ó bheith cealaithe. Is féidir leat do cheann féin a thógáil am ar bith le `omarchy snapshot create`.

Clúdaíonn snapshot an córas, ní do chomhaid féin. Tugann sé ar ais an fhréamhchóras comhad, áit a bhfuil an córas oibriúcháin agus a phacáistí, ach ní `/home`. Mar sin is é an réiteach é ar nuashonrú córais briste, agus ní bealach é chun comhaid phearsanta chaillte a aisghabháil. Chuige sin teastaíonn cúltaca uait féin: féach [ní cúltacaí iad snapshotanna](#snapshots-are-not-backups).

## Cén lódálaí tosaithe atá agat?

Is é an lódálaí tosaithe an clár beag a thosaíonn Omarchy nuair a chuirtear an meaisín ar siúl, agus is ann freisin a liostaítear snapshotanna ag am tosaithe. Úsáideann Omarchy ceann de dhá cheann, agus tá na céimeanna difriúil. Rith `omarchy boot backend` chun a fheiceáil cé acu atá agat:

| Priontálann sé | Tá sé seo agat | Le fáil ar |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Suiteálacha UEFI nua |
| `limine` | Limine | Suiteálacha níos sine, meaisíní BIOS, agus ríomhairí Intel Mac |

## Le systemd-boot

1. **Tosaigh an snapshot.** Roghnaigh _System > Snapshots_ i roghchlár Omarchy (`Super + Space`) agus roghnaigh an snapshot ar mhaith leat tosú inti. Atosaíonn an meaisín inti uair amháin. Mura dtosóidh an córas fada go leor chuige sin, coinnigh `Space` síos agus an meaisín ag tosú chun an roghchlár tosaithe a fheiceáil, áit a liostaítear gach snapshot, an ceann is nuaí ar dtús, lena leagan Omarchy agus a dháta.
2. **Bain triail aisti.** Tosaíonn snapshot le sraith shealadach ar a barr, mar sin is féidir leat í a úsáid mar is gnách, ach beidh aon rud a athraíonn tú imithe ag an gcéad atosaí eile.
3. **Déan do chóras di.** Cliceáil an fógra a thagann aníos nuair a logálann tú isteach, roghnaigh _System > Snapshots > Restore This Snapshot_, nó rith `omarchy snapshot restore`. Tarlaíonn an t-aischur fad a atosaíonn an meaisín.

Fanann an córas mar a bhí sé roimh an aischur sa roghchlár tosaithe mar _Before restore_, agus cuireann `omarchy snapshot restore backup` ar ais é.

Ón teirminéal:

| Ordú | Cad a dhéanann sé |
| --- | --- |
| `omarchy snapshot list` | Liostaíonn sé na snapshotanna ar féidir leat tosú iontu |
| `omarchy snapshot boot 12` | Atosaíonn sé isteach i snapshot 12 uair amháin |
| `omarchy snapshot restore 12` | Déanann sé snapshot 12 ina córas ag an gcéad atosaí eile |
| `omarchy snapshot restore --cancel` | Athraíonn sé d'intinn roimh an atosaí sin |

## Le Limine

1. **Oscail an roghchlár tosaithe.** Fanann sé i bhfolach de réir réamhshocraithe, mar sin brúigh eochair ar bith chomh luath agus a thosaíonn Limine chun é a thaispeáint.
2. **Tosaigh an snapshot.** Roghnaigh an snapshot ar mhaith leat tosú inti bunaithe ar an dáta agus ar an leagan. Taispeántar leagan Omarchy ag am an snapshot sa chúinne íochtair ar chlé.

![Roghchlár tosaithe Limine le liosta de snapshotanna dátaithe faoi Omarchy](images/snapshots-bootloader.webp)

3. **Déan do chóras di.** Nuair atá tú logáilte isteach, tagann fógra aníos ag insint duit go bhfuil tú i snapshot intosaithe. Cliceáil é chun an t-aischur a thosú, nó rith `omarchy snapshot restore`.

![Fógra ag rá go bhfuil tú i snapshot agus gur cheart duit í a aischur roimh atosú](images/snapshots-restore.webp)

Bogann suiteáil Limine go systemd-boot nuair a ritheann tú _Setup > Security > Secure Boot_ (féach [Secure Boot](49-security.md#secure-boot)). Ní féidir an bogadh sin a chealú agus scriosann sé na snapshotanna a tógadh roimhe, mar sin déan cinnte nach dteastaíonn aon cheann acu uait ar dtús.

## Cad nach mbaineann aischur leis

Ós rud é nach ndéantar `/home` a rolladh ar ais, is féidir le dhá rud iontas a chur ort tar éis aischuir:

- **Coinnítear do dhíreachtóireacht `~/.config` mar atá.** Má tá tú ag rolladh ar ais go leagan níos luaithe de leabharlann nó d'fheidhmchlár a stórálann a chomhaid chumraíochta i bhformáid níos nuaí, beidh ort é sin a réiteach de láimh.
- **Coinnítear taifead Omarchy ar na himircí a ritheadh freisin.** Tá sé i do dhíreachtóireacht baile, mar sin fanann imircí a ritheadh tar éis an snapshot a thógáil marcáilte mar déanta, cé gur rolladh ar ais na hathruithe a rinne siad ar an bhfréamhchóras comhad, agus ní rithfidh an chéad `omarchy update` eile iad arís. Mar sin má nuashonraíonn tú arís tar éis aischuir agus má tá rud éigin a bhí curtha ar bun ag nuashonrú níos luaithe fós ar iarraidh, is é sin an chúis is dóichí.

## Ní cúltacaí iad snapshotanna

Cosnaíonn snapshotanna an córas, ní do chuid oibre. Ní áiríonn siad do dhíreachtóireacht baile, agus tá siad ar an tiomántán céanna le gach rud eile, mar sin ní féidir leo comhad a scrios tú a thabhairt ar ais, agus beidh siad imithe má fhaigheann an tiomántán bás nó má ghoidtear an ríomhaire glúine. Ní dhéanann Omarchy cúltaca de do chomhaid ar do shon. Caithfidh tú bealach a roghnú agus é a chur ar bun.

Tá na rudaí ar fiú iad a choinneáil go léir i do dhíreachtóireacht baile: do dhoiciméid, do phictiúir, agus do thionscadail, do shocruithe in `~/.config`, agus do eochracha in `~/.ssh`. Trí bhealach éasca chun an dara cóip a choinneáil:

- **Sioncrónaigh leis an néal.** Suiteáil Dropbox le _Install > Service > Dropbox_ agus coinnigh do dhoiciméid ina fhilleán. Féach [aipeanna agus seirbhísí tráchtála](22-commercial-apps-services.md).
- **Cóipeáil chuig tiomántán seachtrach.** Plugáil isteach é agus seiceáil cá bhfeictear é in Files. Má ghléasann sé ag `/run/media/$USER/Backup`, rith `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Cóipeálann ritheanna níos déanaí comhaid athraithe agus coinníonn siad comhaid a scrios tú den ríomhaire glúine. Úsáid tiomántán criptithe má tá comhaid íogaire á gcóipeáil agat, eochracha SSH mar shampla.
- **Cóipeáil chuig meaisín eile.** Oibríonn an `rsync` céanna thar SSH: `rsync -a ~/Work/ nas:Work/`. D'fhillteán ar mhaith leat é a scáthánú go leanúnach agus tú ag obair, féach `rsw` in [feidhmeanna an bhlaosc](28-shell-functions.md).

Is sábháilte cód nuair a bhrúitear chuig cianstór git é. Maidir le cé na comhaid socruithe is leatsa a choinneáil, féach [dotfiles](44-dotfiles.md).

Cibé ceann a roghnaíonn tú, ní chlúdaíonn cúltaca a shuíonn sa mhála céanna leis an ríomhaire glúine ach leath den mhéid a d'fhéadfadh dul amú.
