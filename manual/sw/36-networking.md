# Mtandao

Ili kuingia kwenye Wi-Fi, bofya aikoni ya mtandao katika [upau wa juu](09-the-top-bar.md) au bonyeza `Super + Ctrl + N`. Paneli hiyo hutafuta mitandao ya Wi-Fi, huonyesha nguvu ya mawimbi, na huunganisha. Ethernet haihitaji chochote kabisa: ichomeke na itafanya kazi.

Ukipendelea kubaki kwenye terminal, `nmtui` hukupa vidhibiti hivyo hivyo, na pia kuna kikundi cha amri cha `omarchy network`, kilichoelezwa [hapa chini](#networking-from-the-terminal). Nyuma ya yote hayo ni NetworkManager, huduma ya kawaida ya mtandao ya Linux.

## Kuingia kwenye Wi-Fi ya hoteli na uwanja wa ndege

Hoteli, viwanja vya ndege, na mikahawa ya kahawa mara nyingi hukuruhusu kujiunga na Wi-Fi yao lakini huzuia intaneti hadi uwe umeingia au umekubali masharti yao kwenye ukurasa wa wavuti. Omarchy hutambua mtandao unapofanya hivyo.

1. Unganisha kwenye mtandao kama kawaida kutoka paneli ya mtandao (`Super + Ctrl + N`).
2. Mtandao umewekwa alama ya _Sign-in required_, na paneli huonyesha kitufe cha _Sign into network_. Kibofye.
3. Ukurasa wa kuingia wa mtandao hufunguka katika dirisha dogo linaloelea. Ingia au kubali masharti.
4. Dirisha hujifunga lenyewe mara tu unapokuwa mtandaoni.

Ukitumia nodi ya kutoka ya [Tailscale](#tailscale), Omarchy huisitisha unapoingia, kwa kuwa ukurasa wa kuingia hauwezi kufikiwa kupitia handaki hilo, na huiwasha tena nodi hiyo hiyo ya kutoka mara tu unapokuwa mtandaoni. Arifa hukujulisha inapofanya yote mawili.

Paneli ikisema _Limited internet access_ badala yake, mtandao hauna ukurasa wa kuingia wa kutoa. Umeunganishwa, lakini intaneti iliyo nyuma yake haijibu.

## Kushiriki Wi-Fi yako

Badala ya kusoma nenosiri refu kwa sauti, endesha _Setup > Network > QR Code_ katika menyu ya Omarchy (`Super + Space`) ukiwa kwenye Wi-Fi. Hiyo huweka msimbo wa QR kwenye skrini ambao kamera yoyote ya simu inaweza kuuchanganua ili kujiunga. Ni moja ya vitu utakavyovitumia zaidi ya unavyotarajia mara tu unapojua viko hapo.

Kama kweli unahitaji nenosiri lenyewe, `omarchy network password <interface>` hulichapisha.

## Wi-Fi ya kazini na chuo kikuu

Kwa eduroam au Wi-Fi ya kazini, fuata maelekezo ya usanidi wa Linux ya taasisi yako. Tumia wasifu wa muunganisho unaotoa, au sanidi mbinu ya uthibitishaji, cheti kinachoaminika, na jina la seva inayotaja katika NetworkManager.

Paneli ya mtandao ya Omarchy na amri yake ya Wi-Fi zinaweza kuunda wasifu wa PEAP/MSCHAPv2 kutoka jina la mtumiaji na nenosiri. Zote mbili huacha mipangilio ya cheti cha seva tupu, kwa hivyo kompyuta yako haiwezi kuthibitisha kuwa mtandao ni wa taasisi yako.

## Mitandao iliyofichwa

Mtandao usiotangaza jina lake hautakuwa kwenye orodha, kwa hivyo unajiunga nao kwa jina kutoka kwenye terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ukiombwa, weka nenosiri la Wi-Fi. NetworkManager huhifadhi muunganisho kwa mara ijayo.

## IP tuli kwenye Ethernet

Ethernet hupata anwani yake kiotomatiki. Ukihitaji ya kudumu, sema kwa seva au mtandao usio na DHCP, iweke kutoka kwenye terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` hurejesha uwekaji anwani kiotomatiki, na `omarchy network ethernet status` huonyesha kasi ya kiungo na anwani ya sasa. Ukiweka DNS kwa `--dns`, wasifu wa waya huhifadhi mpangilio huo. Kurejesha DNS kiotomatiki katika mfumo mzima, chagua _Setup > Network > DNS > DHCP_.

## Mtandao kutoka kwenye terminal

Kila kitu paneli ya mtandao hufanya kina amri, ambayo pia ni ile inayotumiwa na wakala wako:

| Amri | Inafanya nini |
| --- | --- |
| `omarchy network wifi status` | Redio, muunganisho, mawimbi, bendi, na IP |
| `omarchy network wifi list --rescan` | Mitandao ya karibu (`--known` kwa iliyohifadhiwa) |
| `omarchy network wifi connect <ssid>` | Jiunge na mtandao |
| `omarchy network wifi disconnect` | Toka kwenye mtandao wa sasa |
| `omarchy network wifi forget <ssid>` | Futa mtandao uliohifadhiwa |
| `omarchy network wifi on`, `off`, `toggle` | Redio ya Wi-Fi |
| `omarchy network ethernet status` | Violesura vya waya, kasi ya kiungo, na IP |
| `omarchy network ethernet static`, `dhcp` | Anwani ya kudumu au ya kiotomatiki |

Ongeza `--json` kwa nyingi zao kwa matokeo ambayo hati inaweza kusoma.

## DNS

Omarchy hutumia DNS yoyote mtandao wako unayotoa kupitia DHCP. Unaweza kubatilisha hiyo kwa mashine nzima chini ya _Setup > Network > DNS_, ambapo Cloudflare na Google ziko kwa kubofya mara moja. Chagua _Custom_ kuandika seva zako mwenyewe.

Kutoka kwenye terminal, `omarchy dns` huchapisha mtoa huduma wa sasa na `omarchy dns Cloudflare` huweka mmoja.

## Kubandika bendi ya Wi-Fi

Ruta yako ikiweka 2.4GHz, 5GHz, na 6GHz kwenye jina moja la mtandao, laptop yako wakati mwingine itang'ang'ania ile ya polepole. `omarchy network band` huonyesha uko kwenye bendi gani, na `omarchy network band 5` huibandika. Tumia `auto` kuiruhusu ichague tena.

Hii hubandika bendi badala ya kituo maalum cha ufikiaji, kwa hivyo unaendelea kuzurura kati ya AP kama kawaida.

## Ina kasi kiasi gani?

_Trigger > Speed Test > Network Speed Test_ hupima kasi yako halisi ya kupakia juu na chini kwa jozi ya diali. Kutoka kwenye terminal ni `omarchy network speedtest down` au `up`. Hupima dhidi ya huduma ya Omarchy yenyewe na huhesabu tu uhamishaji wake wa majaribio, kwa hivyo vipakuliwa vingine vinavyoendeshwa kwa wakati mmoja vinaweza kupunguza matokeo lakini haviongezwi kwake. (Kuna jaribio la kasi ya diski lililo karibu nayo katika menyu hiyo, kama unapima kikwazo kingine.)

## Kubadilisha jina la kompyuta yako

Jina la kompyuta yako ndilo mashine zingine huona kwenye mtandao na katika Tailscale. Ulichichagua wakati wa usanidi, na unalibadilisha kwa _Setup > Network > Hostname_ katika menyu ya Omarchy, au `omarchy setup hostname workshop` katika terminal.

Jina linaweza kutumia herufi, nambari, na kistari, hadi vibambo 63, na haliwezi kuanza au kuishia na kistari.

## Ngome

Ngome imewashwa kwa chaguo-msingi na huzuia trafiki yote inayoingia, isipokuwa moja: mlango 53317, ili ushiriki wa faili wa LocalSend (tazama [GUIs](20-guis.md)) ufanye kazi mara moja.

SSH, kwa kuingia kwenye mashine hii kwa mbali, imezimwa hadi uiwashwe kwa _Setup > Security > SSH > Allow SSH Logins_, ambayo huanzisha huduma, hufungua mlango 22 uliowekewa kikomo cha kasi dhidi ya uvamizi wa nguvu, na kuidhinisha ufunguo. Docker pia imefungwa, ili makontena yasiweze kujionyesha kwa bahati mbaya kwa ulimwengu. Tazama [usalama](49-security.md#the-firewall) kwa hadithi nzima.

## Tailscale

[Tailscale](https://tailscale.com/) ni VPN ya mesh inayofanya kufikia kompyuta na seva zako zote kupitia intaneti kuwa rahisi na salama. Isakinishe kwa _Install > Service > Tailscale_.

Hiyo hukupa paneli ya Tailscale katika upau wa juu, ambayo huunganisha na kukata tailnet yako (jina la Tailscale kwa mtandao wako wa kibinafsi wa mashine), hubadilisha akaunti, na huchagua nodi ya kutoka. Mashine zako mwenyewe na maeneo ya Mullvad yote huonekana katika orodha hiyo.

Paneli pia huvinjari mashine zako, na hapo ndipo Taildrop, utumaji faili wa Tailscale, ulipo:

| Kitufe | Kwenye mashine iliyochaguliwa |
| --- | --- |
| `s` | Itumie faili |
| `c` | Nakili IP yake |
| `n` | Nakili jina lake |
| `d` | Nakili jina lake kamili la DNS |

Sawa na terminal ni `omarchy tailscale send <machine> [file...]`. Faili zinazotumwa kwako hutua katika `~/Downloads` kiotomatiki, na arifa inayotangaza kuwasili husubiri hadi uibofye kuifungua au kuiondoa, ili faili inayotokea ukiwa mbali bado iko hapo unaporudi.

Kuisakinisha pia huongeza programu ya wavuti kwa konsoli ya usimamizi ya Tailscale.

## VPN zingine

Tailscale na NordVPN zina visakinishi chini ya _Install > Service_ (tazama [programu na huduma za kibiashara](22-commercial-apps-services.md)). Kwa VPN ambayo mwajiri au mtoa huduma wako hukupa kama faili ya usanidi, unatumia NetworkManager moja kwa moja kutoka kwenye terminal. Paneli ya mtandao haiorodheshi miunganisho ya VPN, kwa hivyo kuiwasha na kuizima pia hufanyika hapo.

**WireGuard** haihitaji chochote kilichosakinishwa. Ukiwa na faili ya `.conf` uliyopewa:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Muunganisho umepewa jina la faili. NetworkManager huwezesha muunganisho wa kiotomatiki kwa handaki lililoingizwa. Kwa muunganisho unaotaka kuanzisha kwa mkono, endesha `nmcli connection modify work connection.autoconnect no`. Weka faili asili ya usanidi kuwa ya faragha kwa sababu ina ufunguo wako wa faragha.

**OpenVPN** inahitaji programu-jalizi ya NetworkManager kwanza, ambayo haijasakinishwa awali:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` huomba jina la mtumiaji na nenosiri kama VPN inazitaka. `nmtui` inaweza kuwasha na kuzima aina yoyote pia, chini ya _Activate a connection_.

## Inapoacha kufanya kazi

Kabla ya kuwasha upya, jaribu kuwasha tena kipande kinachosumbua chenyewe: _Update > Hardware > Wi-Fi_ katika menyu ya Omarchy. Tazama [utatatuzi wa matatizo](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Kuangalia kama maunzi ya Wi-Fi na Bluetooth yanafanya kazi kabisa, endesha `omarchy rollcall`. Tazama [je, maunzi yangu yote yanafanya kazi?](50-troubleshooting.md#is-all-my-hardware-working).
