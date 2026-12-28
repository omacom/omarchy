# Mtandao

Ili kuingia kwenye Wi-Fi, bofya aikoni ya mtandao kwenye [upau wa juu](09-the-top-bar.md) au bonyeza `Super + Ctrl + N`. Paneli hiyo hutafuta mitandao ya Wi-Fi, huonyesha nguvu ya mawimbi, na huunganisha. Ethernet haihitaji chochote kabisa: ichomeke na itafanya kazi.

Kama ungependa kubaki kwenye terminali, `nmtui` hukupa vidhibiti hivyo hivyo, na pia kuna kikundi cha amri cha `omarchy network`, kilichoelezwa [hapa chini](#networking-from-the-terminal). Nyuma ya yote hayo kuna NetworkManager, huduma ya kawaida ya mtandao ya Linux.

## Kuingia kwenye Wi-Fi ya hoteli na uwanja wa ndege

Hoteli, viwanja vya ndege, na maduka ya kahawa mara nyingi hukuruhusu kujiunga na Wi-Fi yao lakini huzuia intaneti hadi uwe umeingia au umekubali masharti yao kwenye ukurasa wa wavuti. Omarchy hutambua mtandao unapofanya hivyo.

1. Unganisha kwenye mtandao kama kawaida kutoka kwenye paneli ya mtandao (`Super + Ctrl + N`).
2. Mtandao huwekwa alama ya _Kuingia kunahitajika_, na paneli huonyesha kitufe cha _Ingia kwenye mtandao_. Kibofye.
3. Ukurasa wa kuingia wa mtandao hufunguka kwenye dirisha dogo linaloelea. Ingia au kubali masharti.
4. Dirisha hujifunga lenyewe mara tu unapokuwa mtandaoni.

Kama unatumia nodi ya kutoka ya [Tailscale](#tailscale), Omarchy huisitisha unapoingia, kwa sababu ukurasa wa kuingia hauwezi kufikiwa kupitia handaki, na huwasha nodi hiyo hiyo ya kutoka tena mara tu unapokuwa mtandaoni. Arifa hukujulisha inapotekeleza yote mawili.

Kama paneli badala yake inasema _Ufikiaji mdogo wa intaneti_, mtandao hauna ukurasa wa kuingia wa kutoa. Umeunganishwa, lakini intaneti iliyo nyuma yake haijibu.

## Kushiriki Wi-Fi yako

Badala ya kusoma nenosiri refu kwa sauti, endesha _Usanidi > Mtandao > Msimbo wa QR_ kwenye menyu ya Omarchy (`Super + Space`) ukiwa kwenye Wi-Fi. Hiyo huweka msimbo wa QR kwenye skrini ambao kamera yoyote ya simu inaweza kuuchanganua ili kujiunga. Ni moja ya vitu utakavyovitumia zaidi ya unavyodhani ukishajua kuwa vipo.

Kama unahitaji kweli nenosiri lenyewe, `omarchy network password <interface>` huliprinti.

## Wi-Fi ya kazini na ya chuo kikuu

Kwa eduroam au Wi-Fi ya kazini, fuata maelekezo ya usanidi wa Linux ya taasisi yako. Tumia wasifu wa muunganisho unaotoa, au sanidi mbinu ya uthibitishaji, cheti kinachoaminika, na jina la seva inavyobainisha katika NetworkManager.

Paneli ya mtandao ya Omarchy na amri yake ya Wi-Fi vinaweza kuunda wasifu wa PEAP/MSCHAPv2 kutoka kwenye jina la mtumiaji na nenosiri. Zote mbili huacha mipangilio ya cheti cha seva wazi, hivyo kompyuta yako haiwezi kuthibitisha kuwa mtandao ni wa taasisi yako kweli.

## Mitandao iliyofichwa

Mtandao usiotangaza jina lake hautakuwa kwenye orodha, hivyo unajiunga nao kwa jina kutoka kwenye terminali:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ukiombwa, ingiza nenosiri la Wi-Fi. NetworkManager huhifadhi muunganisho kwa mara ijayo.

## IP tuli kwenye Ethernet

Ethernet hupata anwani yake kiotomatiki. Kama unahitaji ya kudumu, sema kwa seva au kwa mtandao usio na DHCP, iweke kutoka kwenye terminali:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` hurejesha upeanaji anwani kiotomatiki, na `omarchy network ethernet status` huonyesha kasi ya kiungo na anwani ya sasa. Kama utaweka DNS kwa `--dns`, wasifu wa waya huhifadhi mpangilio huo. Ili kurejesha DNS otomatiki kwenye mfumo mzima, chagua _Usanidi > Mtandao > DNS > DHCP_.

## Mtandao kutoka kwenye terminali

Kila kitu paneli ya mtandao hufanya kina amri, ambayo pia ndiyo wakala wako hutumia:

| Amri | Inafanya nini |
| --- | --- |
| `omarchy network wifi status` | Redio, muunganisho, mawimbi, bendi, na IP |
| `omarchy network wifi list --rescan` | Mitandao iliyo karibu (`--known` kwa iliyohifadhiwa) |
| `omarchy network wifi connect <ssid>` | Jiunge na mtandao |
| `omarchy network wifi disconnect` | Toka kwenye mtandao wa sasa |
| `omarchy network wifi forget <ssid>` | Futa mtandao uliohifadhiwa |
| `omarchy network wifi on`, `off`, `toggle` | Redio ya Wi-Fi |
| `omarchy network ethernet status` | Viunganishi vya waya, kasi ya kiungo, na IP |
| `omarchy network ethernet static`, `dhcp` | Anwani ya kudumu au ya kiotomatiki |

Ongeza `--json` kwa nyingi kati yao kwa matokeo ambayo hati inaweza kusoma.

## DNS

Omarchy hutumia DNS yoyote mtandao wako unayotoa kupitia DHCP. Unaweza kubatilisha hiyo kwa mashine nzima chini ya _Usanidi > Mtandao > DNS_, ambapo Cloudflare na Google ziko kwa kubofya mara moja. Chagua _Maalum_ kuandika seva zako mwenyewe.

Kutoka kwenye terminali, `omarchy dns` huprinti mtoa huduma wa sasa na `omarchy dns Cloudflare` huweka mmoja.

## Kufunga bendi ya Wi-Fi

Kama kipanga njia chako huweka 2.4GHz, 5GHz, na 6GHz kwenye jina moja la mtandao, laptop yako wakati mwingine itang'ang'ania ile ya polepole. `omarchy network band` huonyesha uko kwenye bendi gani, na `omarchy network band 5` huifunga hapo. Tumia `auto` kuiruhusu ichague tena.

Hii hufunga bendi badala ya kituo maalum cha ufikiaji, hivyo unaendelea kutangatanga kati ya APs kama kawaida.

## Ina kasi kiasi gani?

_Anzisha > Jaribio la Kasi > Mtandao_ hupima kasi yako halisi ya kupakia juu na kushuka kwa jozi ya vipimo. Kutoka kwenye terminali ni `omarchy network speedtest down` au `up`. Hupima dhidi ya huduma ya Omarchy yenyewe na huhesabu tu uhamishaji wake wenyewe wa majaribio, hivyo upakuaji mwingine unaoendelea wakati huo huo unaweza kupunguza matokeo lakini hauongezwi juu yake. (Kuna jaribio la kasi ya diski lililo karibu nayo kwenye menyu hiyo, kama unapima kizuizi kingine.)

## Kubadilisha jina la kompyuta yako

Jina la kompyuta yako ndilo mashine nyingine huona kwenye mtandao na katika Tailscale. Ulilichagua wakati wa usanidi, na unalibadilisha kwa _Usanidi > Mtandao > Jina la mwenyeji_ kwenye menyu ya Omarchy, au `omarchy setup hostname workshop` kwenye terminali.

Jina linaweza kutumia herufi, nambari, na kistari, hadi vibambo 63, na haliwezi kuanza au kuishia na kistari.

## Ngome

Ngome huwashwa kwa chaguo-msingi na huzuia trafiki yote inayoingia, isipokuwa moja: mlango 53317, ili ushiriki wa faili wa LocalSend (tazama [GUI](20-guis.md)) ufanye kazi moja kwa moja.

SSH, kwa kuingia kwenye mashine hii kwa mbali, huzimwa hadi utakapoiwasha kwa _Usanidi > Usalama > SSH > Ruhusu Kuingia_, ambayo huwasha huduma, hufungua mlango 22 ukiwa umepunguzwa kiwango dhidi ya mashambulizi ya nguvu, na kuidhinisha ufunguo. Docker pia imefungwa, hivyo vyombo haviwezi kujianika kwa ulimwengu kwa bahati mbaya. Tazama [usalama](49-security.md#the-firewall) kwa hadithi kamili.

## Tailscale

[Tailscale](https://tailscale.com/) ni VPN ya mesh ambayo hurahisisha na kuifanya salama kufikia kompyuta na seva zako zote kupitia intaneti. Isakinishe kwa _Sakinisha > Huduma > Tailscale_.

Hiyo hukupa paneli ya Tailscale kwenye upau wa juu, ambayo huunganisha na kutenganisha tailnet yako (jina la Tailscale kwa mtandao wako binafsi wa mashine), hubadilisha akaunti, na huchagua nodi ya kutoka. Mashine zako mwenyewe na maeneo ya Mullvad huonekana kwenye orodha hiyo.

Paneli pia huvinjari mashine zako, na hapo ndipo Taildrop, utumaji faili wa Tailscale, huishi:

| Kitufe | Kwenye mashine iliyochaguliwa |
| --- | --- |
| `s` | Tuma faili kwake |
| `c` | Nakili IP yake |
| `n` | Nakili jina lake |
| `d` | Nakili jina lake kamili la DNS |

Sawa na hiyo kwenye terminali ni `omarchy tailscale send <machine> [file...]`. Faili zinazotumwa kwako hutua kwenye `~/Downloads` kiotomatiki, na arifa inayotangaza kuwasili husubiri hadi utakapobofya kuifungua au kuipuuza, hivyo faili inayoonekana ukiwa mbali bado ipo unaporejea.

Kuisakinisha pia huongeza programu ya wavuti kwa dashibodi ya usimamizi ya Tailscale.

### Kufikia tailnet nyingine

Tailscale huwa kwenye tailnet moja kwa wakati mmoja, hivyo kufikia mashine za kazini kutoka kwenye tailnet yako ya nyumbani humaanisha kubadilisha na kurudi. Daraja hukuokoa na hilo. Chagua muunganisho mwingine kwenye paneli ya Tailscale na bonyeza `b` (au kitufe chake cha daraja), ingia kwenye kivinjari, na mashine zake hujibu kupitia ssh kwa `<machine>.<tailnet>.local` huku Tailscale ikibaki ilipo:

```
ssh server.example.com.local
```

Hiyo hushughulikia kila kitu kinachopitia ssh, kama git, rsync, scp, na terminali za mbali. Git remotes kama `https://server.example.com/app.git` pia hufanya kazi, kwenye mlango wa kawaida. Tovuti zake hufunguka katika Chromium, Chrome, na Brave kwa majina yao wenyewe, kama `https://server.example.com` au jina la `ts.net` la mashine, mara tu kivinjari kinapoanzishwa upya baada ya kuunganisha daraja, ambalo Omarchy hutoa kulifanya kwa ajili yako. Daraja linapokuwa chini, tovuti hizo huunganisha moja kwa moja, hivyo bado hufunguka wakati Tailscale yenyewe iko kwenye tailnet hiyo. Daraja huonekana kwenye tailnet nyingine kama mashine yake yenyewe, iliyopewa jina la hii pamoja na `-bridge` mwishoni, na huanza tena kila unapoingia hadi utakapobonyeza `b` tena. Hiyo huitoa, ambayo huiacha kwenye orodha ya mashine ya tailnet nyingine kama haiko mtandaoni hadi mtu atakapoiondoa kwenye dashibodi ya usimamizi. Mashine zake pia huonekana chini ya Mashine kwenye paneli, kwa jina ambalo ssh huzifikia nalo, na Taildrop hufanya kazi na vifaa vyako mwenyewe huko kwa njia zote mbili: tuma faili kwao kutoka kwenye paneli, na kile wanachotuma kwenye daraja hutua kwenye `~/Downloads` kama nyingine yoyote. Sawa na hiyo kwenye terminali ni `omarchy tailscale bridge add|remove|list`.

## VPN nyingine

Tailscale na NordVPN zina visakinishi chini ya _Sakinisha > Huduma_ (tazama [programu na huduma za kibiashara](22-commercial-apps-services.md)). Kwa VPN ambayo mwajiri wako au mtoa huduma wako hukupa kama faili ya usanidi, unatumia NetworkManager moja kwa moja kutoka kwenye terminali. Paneli ya mtandao haiorodheshi miunganisho ya VPN, hivyo kuziwasha na kuzima pia hufanyika huko.

**WireGuard** haihitaji chochote kusakinishwa. Kwa faili ya `.conf` uliyopewa:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Muunganisho hupewa jina la faili. NetworkManager huwezesha muunganisho wa kiotomatiki kwa handaki lililoletwa. Kwa muunganisho unaotaka kuanzisha mwenyewe, endesha `nmcli connection modify work connection.autoconnect no`. Weka faili ya awali ya usanidi kuwa ya faragha kwa sababu ina ufunguo wako wa faragha.

**OpenVPN** inahitaji programu-jalizi ya NetworkManager kwanza, ambayo haijasakinishwa awali:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` huomba jina la mtumiaji na nenosiri kama VPN inazitaka. `nmtui` pia inaweza kuwasha au kuzima aina yoyote, chini ya _Washa muunganisho_.

## Inapokoma kufanya kazi

Kabla ya kuwasha upya, jaribu kuwasha upya sehemu yenye kosa yenyewe: _Sasisha > Vifaa > Wi-Fi_ kwenye menyu ya Omarchy. Tazama [utatuzi wa matatizo](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Ili kuangalia kama vifaa vya Wi-Fi na Bluetooth vinafanya kazi kabisa, endesha `omarchy rollcall`. Tazama [je, vifaa vyangu vyote vinafanya kazi?](50-troubleshooting.md#is-all-my-hardware-working).
