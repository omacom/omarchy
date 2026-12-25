# Mtandao

Ili kuingia kwenye Wi-Fi, bofya aikoni ya mtandao katika [upau wa juu](09-the-top-bar.md) au bonyeza `Super + Ctrl + N`. Paneli hiyo hutafuta mitandao ya Wi-Fi, huonyesha nguvu ya mawimbi, na huunganisha. Ethernet haihitaji chochote kabisa: ichomeke na inafanya kazi.

Ukipendelea kubaki kwenye terminal, `nmtui` inakupa vidhibiti hivyo hivyo, na pia kuna kikundi cha amri cha `omarchy network`, kilichoelezwa [hapa chini](#networking-from-the-terminal). Nyuma ya yote hayo kuna NetworkManager, huduma ya kawaida ya mtandao ya Linux.

## Kuingia kwenye Wi-Fi ya hoteli na uwanja wa ndege

Hoteli, viwanja vya ndege, na mikahawa mara nyingi hukuruhusu kujiunga na Wi-Fi yao lakini huzuia intaneti hadi uwe umeingia au umekubali masharti yao kwenye ukurasa wa wavuti. Omarchy hugundua mtandao unapofanya hivyo.

1. Unganisha kwenye mtandao kama kawaida kutoka paneli ya mtandao (`Super + Ctrl + N`).
2. Mtandao huwekwa alama ya _Kuingia kunahitajika_, na paneli huonyesha kitufe cha _Ingia kwenye mtandao_. Kibofye.
3. Ukurasa wa kuingia wa mtandao hufunguka katika dirisha dogo linaloelea. Ingia au kubali masharti.
4. Dirisha hujifunga lenyewe mara tu unapokuwa mtandaoni.

Ukitumia nodi ya kutoka ya [Tailscale](#tailscale), Omarchy huisitisha unapoingia, kwa sababu ukurasa wa kuingia hauwezi kufikiwa kupitia handaki hilo, na huiwasha tena nodi hiyo hiyo ya kutoka mara tu unapokuwa mtandaoni. Arifa hukueleza inapolifanya yote mawili.

Ikiwa paneli inasema _Ufikiaji mdogo wa intaneti_ badala yake, mtandao hauna ukurasa wa kuingia wa kutoa. Umeunganishwa, lakini intaneti iliyo nyuma yake haijibu.

## Kushiriki Wi-Fi yako

Badala ya kusoma nenosiri refu kwa sauti, endesha _Usanidi > Mtandao > QR Code_ katika menyu ya Omarchy (`Super + Space`) ukiwa kwenye Wi-Fi. Hiyo huweka QR code kwenye skrini ambayo kamera yoyote ya simu inaweza kuichanganua ili kujiunga. Ni mojawapo ya mambo ambayo utayatumia zaidi kuliko unavyotarajia mara tu unapojua yapo pale.

Ikiwa unahitaji nenosiri lenyewe hasa, `omarchy network password <interface>` hulichapisha.

## Wi-Fi ya kazini na chuo kikuu

Kwa eduroam au Wi-Fi ya kazini, fuata maelekezo ya usanidi wa Linux ya taasisi yako. Tumia wasifu wa muunganisho unaotoa, au sanidi mbinu ya uthibitishaji, cheti kinachoaminika, na jina la seva inayotaja katika NetworkManager.

Paneli ya mtandao ya Omarchy na amri yake ya Wi-Fi vinaweza kuunda wasifu wa PEAP/MSCHAPv2 kutoka jina la mtumiaji na kauli ya siri. Vyote viwili huacha mipangilio ya cheti cha seva wazi, kwa hiyo kompyuta yako haiwezi kuthibitisha kwamba mtandao ni wa taasisi yako kweli.

## Mitandao iliyofichwa

Mtandao usiotangaza jina lake hautakuwa kwenye orodha, kwa hiyo unajiunga nao kwa jina kutoka kwenye terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ukiombwa, ingiza nenosiri la Wi-Fi. NetworkManager huhifadhi muunganisho kwa mara ijayo.

## IP tuli kwenye Ethernet

Ethernet hupata anwani yake kiotomatiki. Ukihitaji moja isiyobadilika, tuseme kwa seva au mtandao usio na DHCP, iweke kutoka kwenye terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` hurejesha utoaji wa anwani kiotomatiki, na `omarchy network ethernet status` huonyesha kasi ya muunganisho na anwani ya sasa. Ukiweka DNS kwa `--dns`, wasifu wa waya huhifadhi mpangilio huo. Ili kurejesha DNS kiotomatiki katika mfumo mzima, chagua _Usanidi > Mtandao > DNS > DHCP_.

## Mtandao kutoka kwenye terminal

Kila kitu ambacho paneli ya mtandao hufanya kina amri, ambayo pia ndiyo inayotumiwa na wakala wako:

| Amri | Inachofanya |
| --- | --- |
| `omarchy network wifi status` | Redio, muunganisho, mawimbi, bendi, na IP |
| `omarchy network wifi list --rescan` | Mitandao iliyo karibu (`--known` kwa iliyohifadhiwa) |
| `omarchy network wifi connect <ssid>` | Jiunge na mtandao |
| `omarchy network wifi disconnect` | Ondoka kwenye mtandao wa sasa |
| `omarchy network wifi forget <ssid>` | Futa mtandao uliohifadhiwa |
| `omarchy network wifi on`, `off`, `toggle` | Redio ya Wi-Fi |
| `omarchy network ethernet status` | Violesura vya waya, kasi ya muunganisho, na IP |
| `omarchy network ethernet static`, `dhcp` | Anwani isiyobadilika au ya kiotomatiki |

Ongeza `--json` kwa nyingi kati yazo kwa matokeo ambayo hati inaweza kusoma.

## DNS

Omarchy hutumia DNS yoyote ambayo mtandao wako hutoa kupitia DHCP. Unaweza kubatilisha hiyo kwa mashine nzima chini ya _Usanidi > Mtandao > DNS_, ambapo Cloudflare na Google viko kwa kubofya mara moja. Chagua _Maalum_ kuandika seva zako mwenyewe.

Kutoka kwenye terminal, `omarchy dns` huchapisha mtoa huduma wa sasa na `omarchy dns Cloudflare` huweka mmoja.

## Kuifunga Wi-Fi kwenye bendi moja

Ikiwa kipanga njia chako huweka 2.4GHz, 5GHz, na 6GHz kwenye jina moja la mtandao, laptop yako wakati mwingine itang'ang'ania ile ya polepole. `omarchy network band` huonyesha uko kwenye bendi gani, na `omarchy network band 5` huibandika hapo. Tumia `auto` kuiruhusu ichague tena.

Hii hubandika bendi badala ya kituo mahususi cha ufikiaji, kwa hiyo unaendelea kuzunguka kati ya APs kama kawaida.

## Ni ya kasi kiasi gani?

_Kianzishi > Jaribio la Kasi > Jaribio la Kasi ya Mtandao_ hupima kasi yako halisi ya kupakia juu na kushuka kwa jozi ya dayali. Kutoka kwenye terminal ni `omarchy network speedtest down` au `up`. Hupima dhidi ya huduma ya Omarchy yenyewe na huhesabu tu uhamishaji wake mwenyewe wa majaribio, kwa hiyo vipakuliwa vingine vinavyoendelea kwa wakati mmoja vinaweza kupunguza matokeo lakini haviongezwi kwake. (Kuna jaribio la kasi ya diski lililo karibu nalo katika menyu hiyo, ikiwa unapima kizuizi kingine.)

## Kubadilisha jina la kompyuta yako

Jina la kompyuta yako ndilo ambalo mashine nyingine huona kwenye mtandao na katika Tailscale. Ulichichagua wakati wa usanidi, na unalibadilisha kwa _Usanidi > Mtandao > Jina la Kompyuta_ katika menyu ya Omarchy, au `omarchy setup hostname workshop` katika terminal.

Jina linaweza kutumia herufi, nambari, na vihyphen, hadi vibambo 63, na haliwezi kuanza au kuishia na kihyphen.

## Firewall

Firewall imewashwa kwa chaguo-msingi na huzuia trafiki yote inayoingia, isipokuwa moja: bandari 53317, ili ushirikishaji faili wa LocalSend (tazama [GUIs](20-guis.md)) ufanye kazi mara moja bila usanidi wa ziada.

SSH, kwa ajili ya kuingia kwenye mashine hii kwa mbali, imezimwa hadi uiwashie kwa _Usanidi > Usalama > SSH > Ruhusu Kuingia kwa SSH_, ambayo huanzisha huduma, hufungua bandari 22 ikiwa na kikomo cha kasi dhidi ya mashambulizi ya kubahatisha, na huidhinisha ufunguo. Docker pia imefungwa, kwa hiyo makontena hayawezi kujianika kwa ulimwengu kwa bahati mbaya. Tazama [usalama](49-security.md#the-firewall) kwa hadithi kamili.

## Tailscale

[Tailscale](https://tailscale.com/) ni VPN ya mesh inayorahisisha na kuifanya salama kufikia kompyuta na seva zako zote kupitia intaneti. Isakinishe kwa _Sakinisha > Huduma > Tailscale_.

Hiyo inakupa paneli ya Tailscale katika upau wa juu, ambayo huunganisha na kutenganisha tailnet yako (jina la Tailscale kwa mtandao wako wa kibinafsi wa mashine), hubadilisha akaunti, na huchagua nodi ya kutoka. Mashine zako mwenyewe na maeneo ya Mullvad yote huonekana katika orodha hiyo.

Paneli pia hupekua mashine zako, na hapo ndipo Taildrop, huduma ya Tailscale ya kutuma faili, inapoishi:

| Kitufe | Kwenye mashine iliyochaguliwa |
| --- | --- |
| `s` | Itumie faili |
| `c` | Nakili IP yake |
| `n` | Nakili jina lake |
| `d` | Nakili jina lake kamili la DNS |

Sawa na hiyo kwenye terminal ni `omarchy tailscale send <machine> [file...]`. Faili zinazotumwa kwako hutua katika `~/Downloads` kiotomatiki, na arifa inayotangaza kuwasili husubiri hadi uibofye kuifungua au uiondoe, kwa hiyo faili inayojitokeza ukiwa mbali bado ipo pale unaporudi.

Kuisanisi pia huongeza programu ya wavuti kwa konsoli ya usimamizi ya Tailscale.

### Kufikia tailnet nyingine

Tailscale iko kwenye tailnet moja kwa wakati mmoja, kwa hiyo kufikia mashine za kazini kutoka tailnet yako ya nyumbani kunamaanisha kubadilisha na kurudi. Daraja huokoa hilo. Chagua muunganisho mwingine katika paneli ya Tailscale na ubonyeze `b` (au kitufe chake cha daraja), ingia nayo katika kivinjari, na mashine zake hujibu kupitia ssh katika `<machine>.<tailnet>.local` wakati Tailscale inabaki pale pale:

```
ssh server.example.com.local
```

Hiyo inashughulikia kila kitu kinachopitia ssh, kama git, rsync, scp, na terminal za mbali. Git remotes kama `https://server.example.com/app.git` pia hufanya kazi, kwenye bandari ya kawaida. Tovuti zake hufunguka katika Chromium, Chrome, na Brave kwa majina yao yenyewe, kama `https://server.example.com` au jina la `ts.net` la mashine, mara kivinjari kinapoanzishwa upya baada ya kuunda daraja, jambo ambalo Omarchy hutoa kulifanya kwa niaba yako. Daraja likiwa limezimwa, tovuti hizo huunganisha moja kwa moja, kwa hiyo bado hufunguka wakati Tailscale yenyewe iko kwenye tailnet hiyo. Daraja hujitokeza katika tailnet nyingine kama mashine yake yenyewe, iliyopewa jina la hii ukiongeza `-bridge` mwishoni, na huanza tena kila unapoingia hadi ubonyeze `b` tena. Hiyo huitia kutoka, jambo ambalo huiacha katika orodha ya mashine ya tailnet nyingine ikiwa nje ya mtandao hadi mtu aiondoe katika konsoli ya usimamizi. Mashine zake pia huonekana chini ya Mashine katika paneli, kwa jina ambalo ssh huzifikia nalo, na Taildrop hufanya kazi na vifaa vyako mwenyewe huko kwa pande zote mbili: vitumie faili kutoka kwenye paneli, na kile wanachokituma kwa daraja hutua katika `~/Downloads` kama vingine vyovyote. Sawa na hiyo kwenye terminal ni `omarchy tailscale bridge add|remove|list`.

## VPN nyingine

Tailscale na NordVPN vina visakinishi chini ya _Sakinisha > Huduma_ (tazama [programu na huduma za kibiashara](22-commercial-apps-services.md)). Kwa VPN ambayo mwajiri wako au mtoa huduma anakupa kama faili ya usanidi, unatumia NetworkManager moja kwa moja kutoka kwenye terminal. Paneli ya mtandao haionyeshi miunganisho ya VPN, kwa hiyo kuiwasha na kuizima pia hufanyika huko.

**WireGuard** haihitaji chochote kusakinishwa. Ukiwa na faili ya `.conf` uliyopewa:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Muunganisho hupewa jina la faili. NetworkManager huwezesha muunganisho wa kiotomatiki kwa handaki lililoingizwa. Kwa muunganisho unaotaka kuwasha kwa mkono, endesha `nmcli connection modify work connection.autoconnect no`. Weka faili asili ya usanidi faragha kwa sababu ina ufunguo wako wa kibinafsi.

**OpenVPN** inahitaji kwanza programu-jalizi ya NetworkManager, ambayo haijasakinishwa awali:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` huomba jina la mtumiaji na nenosiri ikiwa VPN inavitaka. `nmtui` pia inaweza kuwasha au kuzima aina yoyote, chini ya _Washa muunganisho_.

## Inapoacha kufanya kazi

Kabla ya kuwasha upya, jaribu kuwasha upya kipande kinachosumbua chenyewe: _Sasisha > Vifaa > Wi-Fi_ katika menyu ya Omarchy. Tazama [utatuzi wa matatizo](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Ili kuangalia ikiwa vifaa vya Wi-Fi na Bluetooth vinafanya kazi kabisa, endesha `omarchy rollcall`. Tazama [je, vifaa vyangu vyote vinafanya kazi?](50-troubleshooting.md#is-all-my-hardware-working).
