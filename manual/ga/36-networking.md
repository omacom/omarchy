# Líonrú

Chun dul ar Wi-Fi, cliceáil an deilbhín líonra sa [barra uachtarach](09-the-top-bar.md) nó brúigh `Super + Ctrl + N`. Déanann an painéal sin scanadh le haghaidh líonraí Wi-Fi, taispeánann sé láidreacht an chomhartha, agus nascann sé. Ní theastaíonn dada ó Ethernet: plugáil isteach é agus oibríonn sé.

Más fearr leat fanacht sa teirminéal, tugann `nmtui` na rialuithe céanna duit, agus tá grúpa orduithe `omarchy network` ann freisin, a chlúdaítear [thíos](#networking-from-the-terminal). Taobh thiar de ar fad tá NetworkManager, an tseirbhís chaighdeánach líonraithe ar Linux.

## Ag síniú isteach i Wi-Fi óstáin agus aerfoirt

Is minic a ligeann óstáin, aerfoirt agus siopaí caife duit dul isteach ina Wi-Fi ach cuireann siad bac ar an idirlíon go dtí go mbeidh tú sínithe isteach nó go mbeidh a gcuid téarmaí glactha agat ar leathanach gréasáin. Tugann Omarchy faoi deara nuair a dhéanann líonra é sin.

1. Nasc leis an líonra mar is gnách ón bpainéal líonra (`Super + Ctrl + N`).
2. Tá an líonra marcáilte _Sínigh isteach ag teastáil_, agus taispeánann an painéal cnaipe _Sínigh isteach sa líonra_. Cliceáil é.
3. Osclaíonn leathanach sínithe isteach an líonra i bhfuinneog bheag ar snámh. Sínigh isteach nó glac leis na téarmaí.
4. Dúnann an fhuinneog léi féin a luaithe a bhíonn tú ar líne.

Más rud é go n-úsáideann tú nód éalaithe [Tailscale](#tailscale), cuireann Omarchy ar sos é agus tú ag síniú isteach, mar ní féidir an leathanach sínithe isteach a bhaint amach tríd an tollán, agus casann sé an nód éalaithe céanna ar ais air a luaithe a bhíonn tú ar líne. Insíonn fógra duit cathain a dhéanann sé an dá rud.

Má deir an painéal _Rochtain theoranta ar an idirlíon_ ina áit sin, níl aon leathanach sínithe isteach le tairiscint ag an líonra. Tá sé nasctha, ach níl an t-idirlíon taobh thiar de ag freagairt.

## Ag roinnt do Wi-Fi

Seachas pasfhocal fada a léamh os ard, rith _Socrú > Líonra > Cód QR_ i roghchlár Omarchy (`Super + Space`) agus tú ar Wi-Fi. Cuireann sé sin cód QR ar an scáileán ar féidir le ceamara fóin ar bith é a scanadh chun dul isteach. Tá sé ar cheann de na rudaí sin a úsáidfidh tú níos mó ná mar a bheifeá ag súil leis a luaithe a bhíonn a fhios agat go bhfuil sé ann.

Más é an pasfhocal féin atá uait i ndáiríre, priontálann `omarchy network password <interface>` é.

## Wi-Fi oibre agus ollscoile

Maidir le eduroam nó Wi-Fi oibre, lean treoracha socraithe Linux d'institiúide. Úsáid an phróifíl naisc a sholáthraíonn sí, nó cumraigh an modh fíordheimhnithe, an teastas iontaofa agus ainm an fhreastalaí a shonraíonn sí in NetworkManager.

Is féidir le painéal líonra Omarchy agus a ordú Wi-Fi próifíl PEAP/MSCHAPv2 a chruthú ó ainm úsáideora agus pasfhrása. Fágann an dá cheann socruithe theastas an fhreastalaí bán, mar sin ní féidir le do ríomhaire a fhíorú gur le d'institiúid an líonra.

## Líonraí ceilte

Ní bheidh líonra nach gcraolann a ainm ar an liosta, mar sin téann tú isteach ann de réir ainm ón teirminéal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Má iarrtar ort, cuir isteach pasfhocal an Wi-Fi. Sábhálann NetworkManager an nasc don chéad uair eile.

## IP statach ar Ethernet

Faigheann Ethernet a sheoladh go huathoibríoch. Más seoladh seasta atá uait, abair le haghaidh freastalaí nó líonra gan DHCP, socraigh ón teirminéal é:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

Athbhunaíonn `omarchy network ethernet dhcp` seoladh uathoibríoch, agus taispeánann `omarchy network ethernet status` luas an naisc agus an seoladh reatha. Má shocraíonn tú DNS le `--dns`, coinníonn an phróifíl sreangaithe an socrú sin. Chun DNS uathoibríoch a athbhunú ar fud an chórais, roghnaigh _Socrú > Líonra > DNS > DHCP_.

## Líonrú ón teirminéal

Tá ordú ann do gach rud a dhéanann an painéal líonra, agus is é sin a úsáideann d'agent freisin:

| Ordú | Cad a dhéanann sé |
| --- | --- |
| `omarchy network wifi status` | Raidió, nasc, comhartha, banda, agus IP |
| `omarchy network wifi list --rescan` | Líonraí in aice láimhe (`--known` do chinn shábháilte) |
| `omarchy network wifi connect <ssid>` | Téigh isteach i líonra |
| `omarchy network wifi disconnect` | Fág an líonra reatha |
| `omarchy network wifi forget <ssid>` | Scrios líonra sábháilte |
| `omarchy network wifi on`, `off`, `toggle` | Raidió an Wi-Fi |
| `omarchy network ethernet status` | Comhéadain sreangaithe, luas naisc, agus IP |
| `omarchy network ethernet static`, `dhcp` | Seoladh seasta nó uathoibríoch |

Cuir `--json` leis an gcuid is mó acu chun aschur a fháil is féidir le script a léamh.

## DNS

Úsáideann Omarchy pé DNS a thugann do líonra amach thar DHCP duit. Is féidir leat é sin a shárú don mheaisín ar fad faoi _Socrú > Líonra > DNS_, áit a bhfuil Cloudflare agus Google cliceáil amháin ar shiúl. Roghnaigh _Saincheaptha_ chun do fhreastalaithe féin a chlóscríobh isteach.

Ón teirminéal, priontálann `omarchy dns` an soláthraí reatha agus socraíonn `omarchy dns Cloudflare` ceann.

## Banda an Wi-Fi a phionnáil

Má chuireann do ródaire 2.4GHz, 5GHz, agus 6GHz ar an ainm líonra céanna, cloífidh do ríomhaire glúine leis an gceann mall uaireanta. Taispeánann `omarchy network band` cén banda a bhfuil tú air, agus pionnálann `omarchy network band 5` é. Úsáid `auto` chun ligean dó roghnú arís.

Pionnálann sé seo an banda seachas pointe rochtana ar leith, mar sin leanann tú ag fánaíocht idir APanna mar is gnách.

## Cé chomh tapa is atá sé?

Tomhaiseann _Truicear > Tástáil Luais > Líonra_ do luas iarbhír suas agus síos le péire diaileanna. Ón teirminéal is é `omarchy network speedtest down` nó `up` é. Tomhaiseann sé in aghaidh sheirbhís Omarchy féin agus ní áiríonn sé ach a aistrithe tástála féin, mar sin is féidir le híoslódálacha eile atá ag rith ag an am céanna an toradh a mhoilliú ach ní chuirtear leis é iad. (Tá tástáil luais diosca ina suí in aice leis sa roghchlár sin, má tá tú ag tagarmharcáil an bhacainn eile.)

## Ainm nua a chur ar do ríomhaire

Is é ainm do ríomhaire an rud a fheiceann meaisíní eile ar an líonra agus in Tailscale. Roghnaigh tú é le linn an tsocraithe, agus athraíonn tú é le _Socrú > Líonra > Ainm óstaigh_ i roghchlár Omarchy, nó `omarchy setup hostname workshop` i dteirminéal.

Is féidir le hainm litreacha, uimhreacha agus fleiscíní a úsáid, suas le 63 carachtar, agus ní féidir leis tosú ná críochnú le fleiscín.

## An balla dóiteáin

Tá an balla dóiteáin ar siúl de réir réamhshocraithe agus cuireann sé bac ar gach trácht isteach, le heisceacht amháin: port 53317, mar sin oibríonn comhroinnt comhad LocalSend (féach [GUIanna](20-guis.md)) díreach as an mbosca.

Tá SSH, chun logáil isteach sa mheaisín seo go cianda, múchta go dtí go gcasann tú air é le _Socrú > Slándáil > SSH > Ceadaigh Logálacha Isteach_, a thosaíonn an tseirbhís, a osclaíonn port 22 le teorainn ráta in aghaidh ionsaithe brúidiúla, agus a údaraíonn eochair. Tá Docker faoi ghlas freisin, mar sin ní féidir le coimeádáin iad féin a nochtadh don domhan de thaisme. Féach [an tslándáil](49-security.md#the-firewall) don scéal iomlán.

## Tailscale

Is VPN mogalra é [Tailscale](https://tailscale.com/) a fhágann go bhfuil sé simplí agus slán do ríomhairí agus freastalaithe ar fad a bhaint amach thar an idirlíon. Suiteáil é le _Suiteáil > Seirbhís > Tailscale_.

Tugann sé sin painéal Tailscale duit sa bharra uachtarach, a nascann agus a dhínascann do tailnet (ainm Tailscale ar do líonra príobháideach meaisíní), a athraíonn cuntais, agus a roghnaíonn nód éalaithe. Tá do mheaisíní féin agus réigiúin Mullvad araon le feiceáil sa liosta sin.

Brabhsálann an painéal do mheaisíní freisin, agus is ann a chónaíonn Taildrop, seoladh comhad Tailscale:

| Eochair | Ar an meaisín roghnaithe |
| --- | --- |
| `s` | Seol comhaid chuige |
| `c` | Cóipeáil a IP |
| `n` | Cóipeáil a ainm |
| `d` | Cóipeáil a ainm DNS iomlán |

Is é `omarchy tailscale send <machine> [file...]` an choibhéis teirminéil. Tuirlingíonn comhaid a sheoltar chugat i `~/Downloads` go huathoibríoch, agus fanann an fógra a fhógraíonn teacht go dtí go gcliceálann tú é chun é a oscailt nó go ndéanann tú é a dhíbhe, mar sin tá comhad a thagann agus tú ar shiúl fós ann nuair a fhilleann tú.

Cuireann a shuiteáil aip ghréasáin leis freisin do chonsól riaracháin Tailscale.

### Tailnet eile a bhaint amach

Bíonn Tailscale ar tailnet amháin ag an am, mar sin ciallaíonn meaisíní oibre a bhaint amach ó do tailnet baile aistriú anonn is anall. Sábhálann droichead tú uaidh sin. Roghnaigh an nasc eile sa phainéal Tailscale agus brúigh `b` (nó a chnaipe droichid), sínigh isteach ann sa bhrabhsálaí, agus freagraíonn a mheaisíní thar ssh ag `<machine>.<tailnet>.local` agus Tailscale ag fanacht mar a bhfuil sé:

```
ssh server.example.com.local
```

Clúdaíonn sé sin gach rud a théann trí ssh, cosúil le git, rsync, scp, agus teirminéil chianda. Oibríonn cianda Git cosúil le `https://server.example.com/app.git` freisin, ar an bport caighdeánach. Osclaíonn a shuíomhanna gréasáin in Chromium, in Chrome, agus in Brave de réir a n-ainmneacha féin, cosúil le `https://server.example.com` nó ainm `ts.net` an mheaisín, a luaithe a aththosaíonn an brabhsálaí tar éis an droichead a dhéanamh, rud a thairgeann Omarchy a dhéanamh duit. Fad atá an droichead síos, nascann na suíomhanna sin go díreach, mar sin osclaíonn siad fós nuair a bhíonn Tailscale féin ar an tailnet sin. Tá an droichead le feiceáil sa tailnet eile mar mheaisín dá chuid féin, ainmnithe i ndiaidh an chinn seo le `-bridge` ar an deireadh, agus tosaíonn sé arís ag gach logáil isteach go dtí go mbrúnn tú `b` arís eile. Sínionn sé sin amach é, rud a fhágann é i liosta meaisíní an tailnet eile mar as líne go dtí go mbainfidh duine éigin é sa chonsól riaracháin. Tá a mheaisíní le feiceáil freisin faoi Meaisíní sa phainéal, de réir an ainm a shroicheann ssh iad ag, agus oibríonn Taildrop le do ghléasanna féin ann sa dá threo: seol comhaid chucu ón bpainéal, agus tuirlingíonn an rud a sheolann siad chuig an droichead i `~/Downloads` cosúil le haon rud eile. Is é `omarchy tailscale bridge add|remove|list` an choibhéis teirminéil.

## VPNanna eile

Tá suiteálaithe ag Tailscale agus ag NordVPN faoi _Suiteáil > Seirbhís_ (féach [aipeanna agus seirbhísí tráchtála](22-commercial-apps-services.md)). Maidir le VPN a thugann d'fhostóir nó do sholáthraí duit mar chomhad cumraíochta, úsáideann tú NetworkManager go díreach ón teirminéal. Ní liostaíonn an painéal líonra naisc VPN, mar sin tarlaíonn a gcasadh air agus as ann freisin.

Ní theastaíonn dada suiteáilte ó **WireGuard**. Leis an gcomhad `.conf` a tugadh duit:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Ainmnítear an nasc i ndiaidh an chomhaid. Cumasaíonn NetworkManager nascadh uathoibríoch don tollán iompórtáilte. Le haghaidh naisc ar mhaith leat é a thosú de láimh, rith `nmcli connection modify work connection.autoconnect no`. Coinnigh an comhad cumraíochta bunaidh príobháideach mar go bhfuil d'eochair phríobháideach ann.

Teastaíonn breiseán NetworkManager ó **OpenVPN** ar dtús, nach bhfuil réamhshuiteáilte:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

Iarrann `--ask` an t-ainm úsáideora agus an pasfhocal má theastaíonn siad ón VPN. Is féidir le `nmtui` ceachtar cineál a chasadh air agus as freisin, faoi _Gníomhachtaigh nasc_.

## Nuair a stopann sé ag obair

Sula ndéanann tú atosaigh, bain triail as an bpíosa ciontach a atosú leis féin: _Nuashonrú > Crua-earraí > Wi-Fi_ i roghchlár Omarchy. Féach [fabhtcheartú](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Chun a sheiceáil an bhfuil crua-earraí Wi-Fi agus Bluetooth ag obair ar chor ar bith, rith `omarchy rollcall`. Féach [an bhfuil mo chrua-earraí go léir ag obair?](50-troubleshooting.md#is-all-my-hardware-working).
