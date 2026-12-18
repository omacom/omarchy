# Líonrú

Chun dul ar Wi-Fi, cliceáil an deilbhín líonra sa [bharra barr](09-the-top-bar.md) nó brúigh `Super + Ctrl + N`. Déanann an painéal sin scanadh ar líonraí Wi-Fi, taispeánann sé neart na comhartha, agus ceanglaíonn sé. Ní theastaíonn dada ar chor ar bith ó Ethernet: plugáil isteach é agus oibríonn sé.

Más fearr leat fanacht sa teirminéal, tugann `nmtui` na rialuithe céanna duit, agus tá grúpa ordaithe `omarchy network` ann freisin, a chlúdaítear [thíos](#networking-from-the-terminal). Taobh thiar de ar fad tá NetworkManager, an tseirbhís líonraithe chaighdeánach Linux.

## Ag síniú isteach i Wi-Fi óstán agus aerfoirt

Is minic a ligeann óstáin, aerfoirt, agus siopaí caife duit dul isteach ina Wi-Fi ach cuireann siad bac ar an idirlíon go dtí go bhfuil tú sínithe isteach nó go bhfuil a dtéarmaí glactha agat ar leathanach gréasáin. Tugann Omarchy faoi deara nuair a dhéanann líonra é sin.

1. Ceangail leis an líonra mar is gnách ón bpainéal líonra (`Super + Ctrl + N`).
2. Marcáiltear an líonra _Síniú isteach de dhíth_, agus taispeánann an painéal cnaipe _Sínigh isteach sa líonra_. Cliceáil é.
3. Osclaíonn leathanach sínithe isteach an líonra i bhfuinneog bheag ar snámh. Sínigh isteach nó glac leis na téarmaí.
4. Dúnann an fhuinneog léi féin a luaithe a bhíonn tú ar líne.

Má úsáideann tú nód imeachta [Tailscale](#tailscale), cuireann Omarchy ar sos é agus tú ag síniú isteach, óir ní féidir an leathanach sínithe isteach a bhaint amach tríd an tollán, agus cuireann sé an nód imeachta céanna ar ais ar siúl a luaithe a bhíonn tú ar líne. Insíonn fógra duit nuair a dhéanann sé an dá rud.

Má deir an painéal _Rochtain theoranta ar an idirlíon_ ina ionad sin, níl leathanach sínithe isteach ar bith le tairiscint ag an líonra. Tá sé ceangailte, ach níl an t-idirlíon taobh thiar de ag freagairt.

## Ag roinnt do Wi-Fi

In ionad pasfhocal fada a léamh os ard, rith _Socrú > Líonra > Cód QR_ sa roghchlár Omarchy (`Super + Space`) agus tú ar Wi-Fi. Cuireann sé sin cód QR ar an scáileán ar féidir le haon cheamara fóin é a scanadh chun dul isteach. Tá sé ar cheann de na rudaí sin a úsáidfidh tú níos mó ná mar a bheifeá ag súil leis a luaithe a bhíonn a fhios agat go bhfuil sé ann.

Más é an pasfhocal féin a theastaíonn uait i ndáiríre, priontálann `omarchy network password <interface>` é.

## Wi-Fi oibre agus ollscoile

Le haghaidh eduroam nó Wi-Fi oibre, lean treoracha socraithe Linux d'institiúide. Úsáid an phróifíl cheangail a sholáthraíonn sé, nó cumraigh an modh fíordheimhnithe, an teastas iontaofa, agus ainm an fhreastalaí a shonraíonn sé i NetworkManager.

Is féidir le painéal líonra Omarchy agus lena ordú Wi-Fi próifíl PEAP/MSCHAPv2 a chruthú ó ainm úsáideora agus ó phasfhrása. Fágann an dá cheann socruithe theastas an fhreastalaí bán, mar sin ní féidir le do ríomhaire a fhíorú gur le d'institiúid an líonra.

## Líonraí folaithe

Ní bheidh líonra nach gcraolann a ainm sa liosta, mar sin téann tú isteach ann de réir ainm ón teirminéal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Má iarrtar ort, cuir isteach pasfhocal an Wi-Fi. Sábhálann NetworkManager an ceangal don chéad uair eile.

## IP statach ar Ethernet

Faigheann Ethernet a sheoladh go huathoibríoch. Má theastaíonn ceann seasta uait, abair le haghaidh freastalaí nó líonra gan DHCP, socraigh ón teirminéal é:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

Cuireann `omarchy network ethernet dhcp` seolú uathoibríoch ar ais, agus taispeánann `omarchy network ethernet status` luas an nasctha agus an seoladh reatha. Má shocraíonn tú DNS le `--dns`, coimeádann an phróifíl shreangaithe an socrú sin. Chun DNS uathoibríoch a chur ar ais ar fud an chórais, roghnaigh _Socrú > Líonra > DNS > DHCP_.

## Líonrú ón teirminéal

Tá ordú ann do gach rud a dhéanann an painéal líonra, agus is é sin a úsáideann d'oibreán freisin:

| Ordú | Cad a dhéanann sé |
| --- | --- |
| `omarchy network wifi status` | Raidió, ceangal, comhartha, banda, agus IP |
| `omarchy network wifi list --rescan` | Líonraí in aice láimhe (`--known` do chinn shábháilte) |
| `omarchy network wifi connect <ssid>` | Téigh isteach i líonra |
| `omarchy network wifi disconnect` | Fág an líonra reatha |
| `omarchy network wifi forget <ssid>` | Scrios líonra sábháilte |
| `omarchy network wifi on`, `off`, `toggle` | Raidió an Wi-Fi |
| `omarchy network ethernet status` | Comhéadain shreangaithe, luas an nasctha, agus IP |
| `omarchy network ethernet static`, `dhcp` | Seoladh seasta nó uathoibríoch |

Cuir `--json` leis an gcuid is mó acu le haghaidh aschuir is féidir le script a léamh.

## DNS

Úsáideann Omarchy pé DNS a thugann do líonra amach thar DHCP. Is féidir leat é sin a shárú don mheaisín ar fad faoi _Socrú > Líonra > DNS_, áit a bhfuil Cloudflare agus Google cliceáil amháin ar shiúl. Roghnaigh _Saincheaptha_ chun do fhreastalaithe féin a chlóscríobh isteach.

Ón teirminéal, priontálann `omarchy dns` an soláthraí reatha agus socraíonn `omarchy dns Cloudflare` ceann.

## An banda Wi-Fi a phionnáil

Má chuireann do ródaire 2.4GHz, 5GHz, agus 6GHz ar an ainm líonra céanna, greamóidh do ríomhaire glúine den cheann mall uaireanta. Taispeánann `omarchy network band` cén banda ar a bhfuil tú, agus pionnálann `omarchy network band 5` é. Úsáid `auto` chun ligean dó roghnú arís.

Pionnálann sé seo an banda seachas pointe rochtana ar leith, mar sin leanann tú ag fánaíocht idir APanna mar is gnách.

## Cé chomh tapa is atá sé?

Tomhaiseann _Truicear > Tástáil Luais > Tástáil Luais Líonra_ do luas iarbhír suas agus síos le péire diaileanna. Ón teirminéal is é `omarchy network speedtest down` nó `up` é. Tomhaiseann sé in aghaidh seirbhíse Omarchy féin agus ní áiríonn sé ach a aistrithe tástála féin, mar sin is féidir le híoslódálacha eile atá ag rith ag an am céanna an toradh a mhoilliú ach ní chuirtear leis é. (Tá tástáil luais diosca ina suí in aice leis sa roghchlár sin, má tá tú ag tagarmharcáil an scóig eile.)

## Ainm do ríomhaire a athrú

Is é ainm do ríomhaire an rud a fheiceann meaisíní eile ar an líonra agus in Tailscale. Roghnaigh tú é le linn an tsocraithe, agus athraíonn tú é le _Socrú > Líonra > Óstainm_ sa roghchlár Omarchy, nó `omarchy setup hostname workshop` i dteirminéal.

Is féidir le hainm litreacha, uimhreacha, agus fleiscíní a úsáid, suas le 63 carachtar, agus ní féidir leis tosú ná críochnú le fleiscín.

## An balla dóiteáin

Tá an balla dóiteáin ar siúl de réir réamhshocraithe agus cuireann sé bac ar gach trácht isteach, le heisceacht amháin: port 53317, mar sin oibríonn comhroinnt comhad LocalSend (féach [GUIanna](20-guis.md)) díreach as an mbosca.

Tá SSH, chun logáil isteach sa mheaisín seo go cianda, múchta go dtí go gcuireann tú ar siúl é le _Socrú > Slándáil > SSH > Ceadaigh Logálacha Isteach SSH_, a thosaíonn an tseirbhís, a osclaíonn port 22 arna theorannú ó thaobh ráta in aghaidh brute force, agus a údarú eochair. Tá Docker faoi ghlas freisin, mar sin ní féidir le coimeádáin iad féin a nochtadh don domhan de thaisme. Féach [slándáil](49-security.md#the-firewall) don scéal ar fad.

## Tailscale

Is VPN mogalra é [Tailscale](https://tailscale.com/) a fhágann go bhfuil sé simplí agus slán do ríomhairí agus freastalaithe ar fad a bhaint amach thar an idirlíon. Suiteáil é le _Suiteáil > Seirbhís > Tailscale_.

Tugann sé sin painéal Tailscale duit sa bharra barr, a cheanglaíonn agus a dhícheanglaíonn do tailnet (ainm Tailscale ar do líonra príobháideach meaisíní), a mhalartaíonn cuntais, agus a roghnaíonn nód imeachta. Taispeántar do mheaisíní féin agus réigiúin Mullvad sa liosta sin.

Brabhsálann an painéal do mheaisíní freisin, agus is ann a chónaíonn Taildrop, seoladh comhad Tailscale:

| Eochair | Ar an meaisín roghnaithe |
| --- | --- |
| `s` | Seol comhaid chuige |
| `c` | Cóipeáil a IP |
| `n` | Cóipeáil a ainm |
| `d` | Cóipeáil a ainm DNS iomlán |

Is é an choibhéis teirminéil ná `omarchy tailscale send <machine> [file...]`. Tuirlingíonn comhaid a sheoltar chugat in `~/Downloads` go huathoibríoch, agus fanann an fógra a fhógraíonn teacht go dtí go gcliceálann tú ar oscailt é nó go ndíbríonn tú é, mar sin bíonn comhad a thagann agus tú ar shiúl fós ann nuair a fhilleann tú.

Cuireann a shuiteáil feidhmchlár gréasáin leis freisin do chonsól riaracháin Tailscale.

### Tailnet eile a bhaint amach

Tá Tailscale ar tailnet amháin ag an am, mar sin ciallaíonn meaisíní oibre a bhaint amach ó do tailnet baile malartú anonn is anall. Sábhálann droichead tú uaidh sin. Roghnaigh an ceangal eile sa phainéal Tailscale agus brúigh `b` (nó a chnaipe droichid), sínigh isteach ann sa bhrabhsálaí, agus freagraíonn a mheaisíní thar ssh ag `<machine>.<tailnet>.local` agus Tailscale ag fanacht mar a bhfuil sé:

```
ssh server.example.com.local
```

Clúdaíonn sé sin gach rud a théann trí ssh, cosúil le git, rsync, scp, agus teirminéil chianda. Osclaíonn a shuíomhanna gréasáin in Chromium, Chrome, agus Brave faoina n-ainmneacha féin, cosúil le `https://server.example.com` nó ainm `ts.net` an mheaisín, a luaithe a atosaíonn an brabhsálaí tar éis droichid a dhéanamh, rud a thairgeann Omarchy a dhéanamh duit. Agus an droichead síos, ceanglaíonn na suíomhanna sin go díreach, mar sin osclaíonn siad fós nuair a bhíonn Tailscale féin ar an tailnet sin. Taispeántar an droichead sa tailnet eile mar mheaisín dá chuid féin, ainmnithe i ndiaidh an chinn seo le `-bridge` ag an deireadh, agus tosaíonn sé arís ag gach logáil isteach go dtí go mbrúnn tú `b` arís eile. Sínionn sé sin amach é, rud a fhágann é i liosta meaisíní an tailnet eile mar as líne go dtí go mbaineann duine é sa chonsól riaracháin. Taispeántar a mheaisíní freisin faoi Meaisíní sa phainéal, faoin ainm a shroicheann ssh iad ag, agus oibríonn Taildrop le do ghléasanna féin ansin sa dá threo: seol comhaid chucu ón bpainéal, agus tuirlingíonn an rud a sheolann siad chuig an droichead in `~/Downloads` cosúil le haon rud eile. Is é an choibhéis teirminéil ná `omarchy tailscale bridge add|remove|list`.

## VPNanna eile

Tá suiteálaithe ag Tailscale agus NordVPN faoi _Suiteáil > Seirbhís_ (féach [feidhmchláir agus seirbhísí tráchtála](22-commercial-apps-services.md)). Le haghaidh VPN a thugann d'fhostóir nó do sholáthraí duit mar chomhad cumraíochta, úsáideann tú NetworkManager go díreach ón teirminéal. Ní liostaíonn an painéal líonra ceangail VPN, mar sin tarlaíonn a gcur ar siúl agus a múchadh ansin freisin.

Ní theastaíonn dada suiteáilte ó **WireGuard**. Leis an gcomhad `.conf` a tugadh duit:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Ainmnítear an ceangal i ndiaidh an chomhaid. Cumasaíonn NetworkManager ceangal uathoibríoch don tollán allmhairithe. Le haghaidh ceangail is mian leat a thosú de láimh, rith `nmcli connection modify work connection.autoconnect no`. Coinnigh an comhad cumraíochta bunaidh príobháideach mar go bhfuil d'eochair phríobháideach ann.

Teastaíonn forlíontán NetworkManager ó **OpenVPN** ar dtús, nach bhfuil réamhshuiteáilte:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

Iarrann `--ask` an t-ainm úsáideora agus an pasfhocal má theastaíonn siad ón VPN. Is féidir le `nmtui` ceachtar cineál a chur ar siúl agus a mhúchadh freisin, faoi _Gníomhachtaigh ceangal_.

## Nuair a stopann sé ag obair

Sula ndéanann tú atosaigh, bain triail as an bpíosa ciontach a atosú leis féin: _Nuashonrú > Crua-earraí > Wi-Fi_ sa roghchlár Omarchy. Féach [fabhtcheartú](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Chun a sheiceáil an bhfuil crua-earraí Wi-Fi agus Bluetooth ag obair ar chor ar bith, rith `omarchy rollcall`. Féach [an bhfuil mo chrua-earraí ar fad ag obair?](50-troubleshooting.md#is-all-my-hardware-working).
