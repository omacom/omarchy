# Líonrú

Chun dul ar Wi-Fi, cliceáil an deilbhín líonra sa [barra barr](09-the-top-bar.md) nó brúigh `Super + Ctrl + N`. Déanann an painéal sin scanadh le haghaidh líonraí Wi-Fi, taispeánann sé láidreacht an chomhartha, agus ceanglaíonn sé. Ní theastaíonn dada ar chor ar bith ó Ethernet: plugáil isteach é agus oibríonn sé.

Más fearr leat fanacht sa teirminéal, tugann `nmtui` na rialuithe céanna duit, agus tá grúpa orduithe `omarchy network` ann freisin, atá clúdaithe [thíos](#networking-from-the-terminal). Taobh thiar de ar fad tá NetworkManager, an tseirbhís líonraithe caighdeánach Linux.

## Ag síniú isteach ar Wi-Fi óstáin agus aerfoirt

Is minic a ligeann óstáin, aerfoirt, agus siopaí caife duit dul isteach ar a Wi-Fi ach cuireann siad bac ar an idirlíon go dtí go mbeidh tú sínithe isteach nó go mbeidh a gcuid téarmaí glactha agat ar leathanach gréasáin. Tugann Omarchy faoi deara nuair a dhéanann líonra é sin.

1. Ceangail leis an líonra mar is gnách ón bpainéal líonra (`Super + Ctrl + N`).
2. Tá an líonra marcáilte _Síniú isteach ag teastáil_, agus taispeánann an painéal cnaipe _Sínigh isteach sa líonra_. Cliceáil é.
3. Osclaíonn leathanach sínithe isteach an líonra i bhfuinneog bheag ar snámh. Sínigh isteach nó glac leis na téarmaí.
4. Dúnann an fhuinneog leis féin a luaithe a bhíonn tú ar líne.

Má úsáideann tú nód imeachta [Tailscale](#tailscale), cuireann Omarchy ar sos é fad a bhíonn tú ag síniú isteach, mar nach féidir an leathanach sínithe isteach a bhaint amach tríd an tollán, agus casann sé an nód imeachta céanna ar ais air a luaithe a bhíonn tú ar líne. Insíonn fógra duit nuair a dhéanann sé an dá rud.

Más é _Rochtain theoranta ar an idirlíon_ a deir an painéal ina áit sin, níl aon leathanach sínithe isteach le tairiscint ag an líonra. Tá sé ceangailte, ach níl an t-idirlíon taobh thiar de ag freagairt.

## Do Wi-Fi a roinnt

Seachas pasfhocal fada a léamh os ard, rith _Socrú > Líonra > QR Code_ sa roghchlár Omarchy (`Super + Space`) fad a bhíonn tú ar Wi-Fi. Cuireann sé sin cód QR ar an scáileán ar féidir le haon cheamara fóin é a scanadh chun dul isteach. Tá sé ar cheann de na rudaí sin a úsáidfidh tú níos mó ná mar a bheifeá ag súil leis a luaithe a bhíonn a fhios agat go bhfuil sé ann.

Má theastaíonn an pasfhocal féin uait i ndáiríre, priontálann `omarchy network password <interface>` é.

## Wi-Fi oibre agus ollscoile

Maidir le eduroam nó Wi-Fi oibre, lean treoracha socraithe Linux d'institiúide. Úsáid an phróifíl cheangail a sholáthraíonn sé, nó cumraigh an modh fíordheimhnithe, an teastas iontaofa, agus an t-ainm freastalaí a shonraíonn sé in NetworkManager.

Is féidir le painéal líonra Omarchy agus a ordú Wi-Fi próifíl PEAP/MSCHAPv2 a chruthú ó ainm úsáideora agus ó phasfhrás. Fágann an dá cheann socruithe teastais an fhreastalaí bán, mar sin ní féidir le do ríomhaire a fhíorú gur le d'institiúid an líonra.

## Líonraí folaithe

Ní bheidh líonra nach gcraolann a ainm sa liosta, mar sin téann tú isteach ann de réir ainm ón teirminéal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Má iarrtar ort, cuir isteach an pasfhocal Wi-Fi. Sábhálann NetworkManager an ceangal don chéad uair eile.

## IP statach ar Ethernet

Faigheann Ethernet a sheoladh go huathoibríoch. Má theastaíonn ceann seasta uait, abair le haghaidh freastalaí nó líonra gan DHCP, socraigh ón teirminéal é:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

Cuireann `omarchy network ethernet dhcp` seoladh uathoibríoch ar ais, agus taispeánann `omarchy network ethernet status` luas an naisc agus an seoladh reatha. Má shocraíonn tú DNS le `--dns`, coinníonn an phróifíl sreangaithe an socrú sin. Chun DNS uathoibríoch a chur ar ais ar fud an chórais, roghnaigh _Socrú > Líonra > DNS > DHCP_.

## Líonrú ón teirminéal

Tá ordú ann do gach rud a dhéanann an painéal líonra, agus is é sin a úsáideann do ghníomhaire freisin:

| Ordú | Cad a dhéanann sé |
| --- | --- |
| `omarchy network wifi status` | Raidió, ceangal, comhartha, banda, agus IP |
| `omarchy network wifi list --rescan` | Líonraí in aice láimhe (`--known` do chinn shábháilte) |
| `omarchy network wifi connect <ssid>` | Dul isteach ar líonra |
| `omarchy network wifi disconnect` | An líonra reatha a fhágáil |
| `omarchy network wifi forget <ssid>` | Líonra sábháilte a scriosadh |
| `omarchy network wifi on`, `off`, `toggle` | An raidió Wi-Fi |
| `omarchy network ethernet status` | Comhéadain sreangaithe, luas naisc, agus IP |
| `omarchy network ethernet static`, `dhcp` | Seoladh seasta nó uathoibríoch |

Cuir `--json` leis an gcuid is mó acu le haghaidh aschuir is féidir le script a léamh.

## DNS

Úsáideann Omarchy cibé DNS a thugann do líonra amach thar DHCP. Is féidir leat é sin a shárú don mheaisín ar fad faoi _Socrú > Líonra > DNS_, áit a bhfuil Cloudflare agus Google cliceáil amháin ar shiúl. Roghnaigh _Custom_ chun do chuid freastalaithe féin a chlóscríobh isteach.

Ón teirminéal, priontálann `omarchy dns` an soláthraí reatha agus socraíonn `omarchy dns Cloudflare` ceann.

## An banda Wi-Fi a phionnáil

Má chuireann do ródaire 2.4GHz, 5GHz, agus 6GHz ar an ainm líonra céanna, cloífidh do ríomhaire glúine leis an gceann mall uaireanta. Taispeánann `omarchy network band` cén banda a bhfuil tú air, agus pionnálann `omarchy network band 5` é. Úsáid `auto` chun ligean dó roghnú arís.

Pionnálann sé seo an banda seachas pointe rochtana ar leith, mar sin leanann tú ar aghaidh ag fánaíocht idir APanna mar is gnách.

## Cén luas atá ann?

Tomhaiseann _Truicear > Tástáil Luais > Tástáil Luais Líonra_ do luas iarbhír suas agus síos le dhá dhiail. Ón teirminéal is é `omarchy network speedtest down` nó `up` é. Tomhaiseann sé i gcoinne sheirbhís Omarchy féin agus ní áiríonn sé ach a aistrithe tástála féin, mar sin is féidir le híoslódálacha eile atá ag rith ag an am céanna an toradh a mhoilliú ach ní chuirtear leis é. (Tá tástáil luais diosca ina suí in aice leis sa roghchlár sin, má tá tú ag tagarmharcáil an scrogaill eile.)

## Ainm nua a chur ar do ríomhaire

Is é ainm do ríomhaire an rud a fheiceann meaisíní eile ar an líonra agus in Tailscale. Roghnaigh tú é le linn an tsocraithe, agus athraíonn tú é le _Socrú > Líonra > Hostname_ sa roghchlár Omarchy, nó `omarchy setup hostname workshop` i teirminéal.

Is féidir le hainm litreacha, uimhreacha, agus fleiscíní a úsáid, suas le 63 carachtar, agus ní féidir leis tosú ná críochnú le fleiscín.

## An balla dóiteáin

Tá an balla dóiteáin ar siúl de réir réamhshocraithe agus cuireann sé bac ar gach trácht isteach, le heisceacht amháin: port 53317, mar sin oibríonn comhroinnt comhad LocalSend (féach [GUIanna](20-guis.md)) díreach as an mbosca.

Tá SSH, chun logáil isteach ar an meaisín seo go cianda, múchta go dtí go gcasann tú air é le _Socrú > Slándáil > SSHD_, a thosaíonn an tseirbhís, a osclaíonn port 22 le teorainn ráta i gcoinne brúidiúlachta, agus a údaraíonn eochair. Tá Docker faoi ghlas freisin, mar sin ní féidir le coimeádáin iad féin a nochtadh don domhan de thaisme. Féach [slándáil](49-security.md#the-firewall) don scéal ar fad.

## Tailscale

Is VPN mogalra é [Tailscale](https://tailscale.com/) a fhágann go bhfuil sé simplí agus slán do chuid ríomhairí agus freastalaithe ar fad a bhaint amach thar an idirlíon. Suiteáil é le _Suiteáil > Seirbhís > Tailscale_.

Tugann sé sin painéal Tailscale duit sa bharra barr, a cheanglaíonn agus a dhícheanglaíonn do tailnet (ainm Tailscale ar do líonra príobháideach meaisíní), a athraíonn cuntais, agus a roghnaíonn nód imeachta. Taispeántar do chuid meaisíní féin agus réigiúin Mullvad araon sa liosta sin.

Brabhsálann an painéal do chuid meaisíní freisin, agus is ann a chónaíonn Taildrop, seoladh comhad Tailscale:

| Eochair | Ar an meaisín roghnaithe |
| --- | --- |
| `s` | Seol comhaid chuige |
| `c` | Cóipeáil a IP |
| `n` | Cóipeáil a ainm |
| `d` | Cóipeáil a ainm DNS iomlán |

Is é an coibhéis teirminéil ná `omarchy tailscale send <machine> [file...]`. Tuirlingíonn comhaid a sheoltar chugat in `~/Downloads` go huathoibríoch, agus fanann an fógra a fhógraíonn teacht go dtí go gcliceálann tú oscailte é nó go ndíbríonn tú é, mar sin bíonn comhad a thagann fad a bhíonn tú ar shiúl fós ann nuair a fhilleann tú.

Cuireann a shuiteáil feidhmchlár gréasáin leis freisin do chonsól riaracháin Tailscale.

## VPNanna eile

Tá suiteálaithe ag Tailscale agus NordVPN faoi _Suiteáil > Seirbhís_ (féach [aipeanna agus seirbhísí tráchtála](22-commercial-apps-services.md)). Le haghaidh VPN a thugann d'fhostóir nó do sholáthraí duit mar chomhad cumraíochta, úsáideann tú NetworkManager go díreach ón teirminéal. Ní liostaíonn an painéal líonra ceangail VPN, mar sin tarlaíonn a gcasadh air agus as ansin freisin.

**WireGuard** ní theastaíonn dada suiteáilte. Leis an gcomhad `.conf` a tugadh duit:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Ainmnítear an ceangal i ndiaidh an chomhaid. Cumasaíonn NetworkManager ceangal uathoibríoch don tollán iompórtáilte. Le haghaidh ceangail ar mian leat é a thosú de láimh, rith `nmcli connection modify work connection.autoconnect no`. Coinnigh an comhad cumraíochta bunaidh príobháideach mar go bhfuil d'eochair phríobháideach ann.

**OpenVPN** teastaíonn breiseán NetworkManager ar dtús, nach bhfuil réamhshuiteáilte:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

Iarrann `--ask` an t-ainm úsáideora agus an pasfhocal má theastaíonn siad ón VPN. Is féidir le `nmtui` ceachtar cineál a chasadh air agus as freisin, faoi _Gníomhachtaigh ceangal_.

## Nuair a stopann sé ag obair

Sula ndéanann tú atosaigh, bain triail as an bpíosa ciontach a atosú leis féin: _Nuashonrú > Crua-earraí > Wi-Fi_ sa roghchlár Omarchy. Féach [fabhtcheartú](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Chun a sheiceáil an bhfuil crua-earraí Wi-Fi agus Bluetooth ag obair ar chor ar bith, rith `omarchy rollcall`. Féach [an bhfuil mo chrua-earraí go léir ag obair?](50-troubleshooting.md#is-all-my-hardware-working).
