# Líonrú

Chun dul ar Wi-Fi, cliceáil an deilbhín líonra sa [barra ag an mbarr](09-the-top-bar.md) nó brúigh `Super + Ctrl + N`. Scanann an painéal sin líonraí Wi-Fi, taispeánann sé láidreacht an chomhartha, agus nascann sé. Ní theastaíonn dada ó Ethernet: plugáil isteach é agus oibríonn sé.

Más fearr leat fanacht sa teirminéal, tugann `nmtui` na rialuithe céanna duit, agus tá grúpa ordaithe `omarchy network` ann freisin, a chlúdaítear [thíos](#networking-from-the-terminal). Taobh thiar de ar fad tá NetworkManager, an tseirbhís chaighdeánach líonraithe Linux.

## Logáil isteach i Wi-Fi óstáin agus aerfoirt

Is minic a ligeann óstáin, aerfoirt, agus caiféanna duit dul isteach ina Wi-Fi ach cuireann siad bac ar an idirlíon go dtí go mbeidh tú logáilte isteach nó go nglacfaidh tú lena dtéarmaí ar leathanach gréasáin. Tugann Omarchy faoi deara nuair a dhéanann líonra é sin.

1. Nasc leis an líonra mar is gnách ó phainéal an líonra (`Super + Ctrl + N`).
2. Tá an líonra marcáilte _Logáil isteach riachtanach_, agus taispeánann an painéal cnaipe _Logáil isteach sa líonra_. Cliceáil é.
3. Osclaíonn leathanach logála isteach an líonra i bhfuinneog bheag ar snámh. Logáil isteach nó glac leis na téarmaí.
4. Dúnann an fhuinneog léi féin a luaithe a bhíonn tú ar líne.

Má úsáideann tú nód éalaithe [Tailscale](#tailscale), cuireann Omarchy ar sos é agus tú ag logáil isteach, mar ní féidir an leathanach logála isteach a bhaint amach tríd an tollán, agus casann sé an nód éalaithe céanna ar ais air a luaithe a bhíonn tú ar líne. Insíonn fógra duit nuair a dhéanann sé an dá rud.

Má deir an painéal _Rochtain theoranta ar an idirlíon_ ina áit, níl leathanach logála isteach ar bith le tairiscint ag an líonra. Tá sé nasctha, ach níl an t-idirlíon taobh thiar de ag freagairt.

## Do Wi-Fi a roinnt

In ionad pasfhocal fada a léamh os ard, rith _Socrú > Líonra > Cód QR_ i roghchlár Omarchy (`Super + Space`) agus tú ar Wi-Fi. Cuireann sé sin cód QR ar an scáileán ar féidir le ceamara fóin ar bith é a scanadh chun dul isteach. Tá sé ar cheann de na rudaí sin a úsáidfidh tú níos mó ná mar a bheifeá ag súil leis a luaithe a bhíonn a fhios agat go bhfuil sé ann.

Má theastaíonn an pasfhocal féin uait i ndáiríre, priontálann `omarchy network password <interface>` é.

## Wi-Fi oibre agus ollscoile

I gcás eduroam nó Wi-Fi oibre, lean treoracha socraithe Linux d'institiúide. Úsáid an phróifíl naisc a sholáthraíonn sé, nó cumraigh an modh fíordheimhnithe, an teastas iontaofa, agus ainm an fhreastalaí a shonraíonn sé i NetworkManager.

Is féidir le painéal líonra Omarchy agus a ordú Wi-Fi próifíl PEAP/MSCHAPv2 a chruthú ó ainm úsáideora agus ó phasfhrása. Fágann an dá cheann socruithe theastas an fhreastalaí bán, mar sin ní féidir le do ríomhaire a fhíorú go mbaineann an líonra le d'institiúid.

## Líonraí folaithe

Ní bheidh líonra nach gcraolann a ainm ar an liosta, mar sin téann tú isteach ann de réir ainm ón teirminéal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Má iarrtar ort, cuir isteach pasfhocal Wi-Fi. Sábhálann NetworkManager an nasc don chéad uair eile.

## IP statach ar Ethernet

Faigheann Ethernet a sheoladh go huathoibríoch. Má theastaíonn ceann seasta uait, abair le haghaidh freastalaí nó líonra gan DHCP, socraigh ón teirminéal é:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

Athbhunaíonn `omarchy network ethernet dhcp` seoladh uathoibríoch, agus taispeánann `omarchy network ethernet status` luas an naisc agus an seoladh reatha. Má shocraíonn tú DNS le `--dns`, coimeádann an phróifíl sreangaithe an socrú sin. Chun DNS uathoibríoch a athbhunú ar fud an chórais, roghnaigh _Socrú > Líonra > DNS > DHCP_.

## Líonrú ón teirminéal

Tá ordú ann do gach rud a dhéanann painéal an líonra, agus is é sin a úsáideann d'agent freisin:

| Ordú | Cad a dhéanann sé |
| --- | --- |
| `omarchy network wifi status` | Raidió, nasc, comhartha, banda, agus IP |
| `omarchy network wifi list --rescan` | Líonraí in aice láimhe (`--known` do chinn shábháilte) |
| `omarchy network wifi connect <ssid>` | Dul isteach i líonra |
| `omarchy network wifi disconnect` | An líonra reatha a fhágáil |
| `omarchy network wifi forget <ssid>` | Líonra sábháilte a scriosadh |
| `omarchy network wifi on`, `off`, `toggle` | Raidió Wi-Fi |
| `omarchy network ethernet status` | Comhéadain sreangaithe, luas an naisc, agus IP |
| `omarchy network ethernet static`, `dhcp` | Seoladh seasta nó uathoibríoch |

Cuir `--json` leis an gcuid is mó acu le haghaidh aschuir is féidir le script a léamh.

## DNS

Úsáideann Omarchy cibé DNS a thugann do líonra amach thar DHCP. Is féidir leat é sin a shárú don mheaisín iomlán faoi _Socrú > Líonra > DNS_, áit a bhfuil Cloudflare agus Google cliceáil amháin ar shiúl. Roghnaigh _Saincheaptha_ chun do fhreastalaithe féin a chlóscríobh isteach.

Ón teirminéal, priontálann `omarchy dns` an soláthraí reatha agus socraíonn `omarchy dns Cloudflare` ceann.

## Banda Wi-Fi a phionnáil

Má chuireann do ródaire 2.4GHz, 5GHz, agus 6GHz ar an ainm líonra céanna, cloífidh do ríomhaire glúine leis an gceann mall uaireanta. Taispeánann `omarchy network band` cén banda ar a bhfuil tú, agus pionnaíonn `omarchy network band 5` é. Úsáid `auto` chun ligean dó roghnú arís.

Pionnaíonn sé seo an banda seachas pointe rochtana ar leith, mar sin coinníonn tú ag fánaíocht idir APs mar is gnách.

## Cé chomh tapa is atá sé?

Tomhaiseann _Truicear > Tástáil Luais > Tástáil Luais Líonra_ do luas iarbhír suas agus síos le péire diaileanna. Ón teirminéal is é `omarchy network speedtest down` nó `up` é. Tomhaiseann sé i gcoinne sheirbhís Omarchy féin agus ní áiríonn sé ach a aistrithe tástála féin, mar sin is féidir le híoslódálacha eile atá ar siúl ag an am céanna an toradh a mhoilliú ach ní chuirtear leis é. (Tá tástáil luais diosca ina suí in aice leis sa roghchlár sin, má tá tú ag tagarmharcáil an scrogaill eile.)

## Do ríomhaire a athainmniú

Is é ainm do ríomhaire an rud a fheiceann meaisíní eile ar an líonra agus i Tailscale. Roghnaigh tú é le linn an tsocraithe, agus athraíonn tú é le _Socrú > Líonra > Ainm ósta_ i roghchlár Omarchy, nó le `omarchy setup hostname workshop` i dteirminéal.

Is féidir le hainm litreacha, uimhreacha, agus fleiscíní a úsáid, suas le 63 carachtar, agus ní féidir leis tosú ná críochnú le fleiscín.

## An balla dóiteáin

Tá an balla dóiteáin ar siúl de réir réamhshocraithe agus cuireann sé bac ar gach trácht isteach, le heisceacht amháin: port 53317, mar sin oibríonn comhroinnt comhad LocalSend (féach [comhéadain ghrafacha úsáideora](20-guis.md)) díreach as an mbosca.

Tá SSH, chun logáil isteach sa mheaisín seo go cianda, múchta go dtí go gcasfaidh tú air é le _Socrú > Slándáil > SSH > Ceadaigh Logálacha Isteach SSH_, a thosaíonn an tseirbhís, a osclaíonn port 22 atá teorantaithe ó thaobh ráta de i gcoinne ionsaithe brúidiúla, agus a údaraíonn eochair. Tá Docker glasáilte síos freisin, mar sin ní féidir le coimeádáin iad féin a nochtadh don domhan de thaisme. Féach [slándáil](49-security.md#the-firewall) don scéal iomlán.

## Tailscale

Is VPN mogalra é [Tailscale](https://tailscale.com/) a fhágann go bhfuil sé simplí agus slán do ríomhairí agus do fhreastalaithe go léir a bhaint amach thar an idirlíon. Suiteáil é le _Suiteáil > Seirbhís > Tailscale_.

Tugann sé sin painéal Tailscale duit sa bharra ag an mbarr, a nascann agus a dhínascann do tailnet (ainm Tailscale ar do líonra príobháideach meaisíní), a athraíonn cuntais, agus a roghnaíonn nód éalaithe. Taispeántar do mheaisíní féin agus réigiúin Mullvad sa liosta sin araon.

Brabhsálann an painéal do mheaisíní freisin, agus is ann atá Taildrop, seoladh comhad Tailscale:

| Eochair | Ar an meaisín roghnaithe |
| --- | --- |
| `s` | Comhaid a sheoladh chuige |
| `c` | A IP a chóipeáil |
| `n` | A ainm a chóipeáil |
| `d` | A ainm iomlán DNS a chóipeáil |

Is é an choibhéis teirminéil ná `omarchy tailscale send <machine> [file...]`. Tuirlingíonn comhaid a sheoltar chugat i `~/Downloads` go huathoibríoch, agus fanann an fógra a fhógraíonn teacht go dtí go gcliceálfaidh tú oscailte é nó go ndílsífidh tú é, mar sin bíonn comhad a thagann agus tú ar shiúl fós ann nuair a fhilleann tú.

Cuireann a shuiteáil feidhmchlár gréasáin leis freisin do chonsól riaracháin Tailscale.

### Tailnet eile a bhaint amach

Bíonn Tailscale ar tailnet amháin ag an am, mar sin ciallaíonn meaisíní oibre a bhaint amach ó do tailnet baile a bheith ag athrú anonn is anall. Sábhálann droichead tú uaidh sin. Roghnaigh an nasc eile i bpainéal Tailscale agus brúigh `b` (nó a chnaipe droichid), logáil isteach ann sa bhrabhsálaí, agus freagraíonn a mheaisíní thar ssh ag `<machine>.<tailnet>.local` agus Tailscale fós san áit a bhfuil sé:

```
ssh server.example.com.local
```

Clúdaíonn sé sin gach rud a théann trí ssh, cosúil le git, rsync, scp, agus teirminéil chianda. Oibríonn cianda Git cosúil le `https://server.example.com/app.git` freisin, ar an bport caighdeánach. Osclaíonn a shuíomhanna gréasáin i Chromium, Chrome, agus Brave de réir a n-ainmneacha féin, cosúil le `https://server.example.com` nó ainm `ts.net` an mheaisín, a luaithe a atosaíonn an brabhsálaí tar éis droichid, rud a thairgeann Omarchy a dhéanamh duit. Agus an droichead síos, nascann na suíomhanna sin go díreach, mar sin osclaíonn siad fós nuair a bhíonn Tailscale féin ar an tailnet sin. Taispeántar an droichead sa tailnet eile mar mheaisín dá chuid féin, ainmnithe i ndiaidh an chinn seo le `-bridge` ar an deireadh, agus tosaíonn sé arís ag gach logáil isteach go dtí go mbrúnn tú `b` arís. Logálann sé sin amach é, rud a fhágann é i liosta meaisíní an tailnet eile mar as líne go dtí go mbainfidh duine éigin é sa chonsól riaracháin. Taispeántar a mheaisíní freisin faoi Meaisíní sa phainéal, de réir an ainm ag a mbaineann ssh amach iad, agus oibríonn Taildrop le do ghléasanna féin ann sa dá threo: seol comhaid chucu ón bpainéal, agus tuirlingíonn an méid a sheolann siad chuig an droichead i `~/Downloads` mar a dhéanann aon cheann eile. Is é an choibhéis teirminéil ná `omarchy tailscale bridge add|remove|list`.

## VPNanna eile

Tá suiteálaithe ag Tailscale agus NordVPN faoi _Suiteáil > Seirbhís_ (féach [aipeanna agus seirbhísí tráchtála](22-commercial-apps-services.md)). I gcás VPN a thugann d'fhostóir nó do sholáthraí duit mar chomhad cumraíochta, úsáideann tú NetworkManager go díreach ón teirminéal. Ní liostaíonn painéal an líonra naisc VPN, mar sin tarlaíonn a gcasadh air agus as ansin freisin.

**WireGuard** ní theastaíonn dada a shuiteáil. Leis an gcomhad `.conf` a tugadh duit:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Ainmnítear an nasc i ndiaidh an chomhaid. Cumasaíonn NetworkManager nasc uathoibríoch don tollán allmhairithe. I gcás naisc ar mhaith leat é a thosú de láimh, rith `nmcli connection modify work connection.autoconnect no`. Coinnigh an comhad cumraíochta bunaidh príobháideach mar go bhfuil d'eochair phríobháideach ann.

**OpenVPN** teastaíonn breiseán NetworkManager ar dtús, nach bhfuil réamhshuiteáilte:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

Iarrann `--ask` an t-ainm úsáideora agus an pasfhocal má theastaíonn siad ón VPN. Is féidir le `nmtui` ceachtar cineál a chasadh air agus as freisin, faoi _Nasc a ghníomhachtú_.

## Nuair a stopann sé ag obair

Sula ndéanfaidh tú atosaigh, bain triail as an bpíosa ciontach a atosú leis féin: _Nuashonrú > Crua-earraí > Wi-Fi_ i roghchlár Omarchy. Féach [fabhtcheartú](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Chun a sheiceáil an bhfuil crua-earraí Wi-Fi agus Bluetooth ag obair ar chor ar bith, rith `omarchy rollcall`. Féach [an bhfuil mo chrua-earraí go léir ag obair?](50-troubleshooting.md#is-all-my-hardware-working).
