# Mtandao

Ili kuingia kwenye Wi-Fi, bofya aikoni ya mtandao kwenye [upau wa juu](09-the-top-bar.md) au bonyeza `Super + Ctrl + N`. Paneli hiyo hutafuta mitandao ya Wi-Fi, huonyesha nguvu ya mawimbi, na huunganisha. Ethernet haihitaji chochote kabisa: ichomeke na inafanya kazi.

Ikiwa unapendelea kubaki kwenye terminal, `nmtui` inakupa vidhibiti vile vile, na pia kuna kikundi cha amri cha `omarchy network`, kilichoelezwa [hapa chini](#networking-from-the-terminal). Nyuma ya yote hayo kuna NetworkManager, huduma ya kawaida ya mtandao ya Linux.

## Kuingia kwenye Wi-Fi ya hoteli na uwanja wa ndege

Hoteli, viwanja vya ndege, na mikahawa mara nyingi hukuruhusu kujiunga na Wi-Fi yao lakini huzuia intaneti hadi uwe umeingia au umekubali masharti yao kwenye ukurasa wa wavuti. Omarchy hutambua mtandao unapofanya hivyo.

1. Unganisha kwenye mtandao kama kawaida kutoka kwenye paneli ya mtandao (`Super + Ctrl + N`).
2. Mtandao huwekewa alama ya _Kuingia kunahitajika_, na paneli huonyesha kitufe cha _Ingia kwenye mtandao_. Kibofye.
3. Ukurasa wa kuingia wa mtandao hufunguka kwenye dirisha dogo linaloelea. Ingia au kubali masharti.
4. Dirisha hujifunga lenyewe mara tu unapokuwa mtandaoni.

Ikiwa unatumia nodi ya kutoka ya [Tailscale](#tailscale), Omarchy huisitisha unapoingia, kwa kuwa ukurasa wa kuingia hauwezi kufikiwa kupitia handaki, na huwasha nodi ile ile ya kutoka tena mara tu unapokuwa mtandaoni. Arifa hukueleza inapolifanya yote mawili.

Ikiwa paneli inasema _Ufikiaji mdogo wa intaneti_ badala yake, mtandao hauna ukurasa wa kuingia wa kukupa. Umeunganishwa, lakini intaneti iliyo nyuma yake haijibu.

## Kushiriki Wi-Fi yako

Badala ya kusoma nenosiri refu kwa sauti, endesha _Mipangilio > Mtandao > QR Code_ kwenye menyu ya Omarchy (`Super + Space`) ukiwa kwenye Wi-Fi. Hiyo huweka msimbo wa QR kwenye skrini ambao kamera yoyote ya simu inaweza kuuskani ili kujiunga. Ni mojawapo ya mambo ambayo utayatumia zaidi ya ulivyotarajia mara tu unapojua yapo.

Ikiwa unahitaji nenosiri lenyewe hasa, `omarchy network password <interface>` hulichapisha.

## Wi-Fi ya kazini na chuo kikuu

Kwa eduroam au Wi-Fi ya kazini, fuata maelekezo ya usanidi wa Linux ya taasisi yako. Tumia wasifu wa muunganisho unaotoa, au sanidi njia ya utambulishaji, cheti kinachoaminika, na jina la seva inavyobainisha katika NetworkManager.

Paneli ya mtandao ya Omarchy na amri yake ya Wi-Fi zinaweza kuunda wasifu wa PEAP/MSCHAPv2 kutoka kwa jina la mtumiaji na nenosiri. Zote mbili huacha mipangilio ya cheti cha seva wazi, kwa hiyo kompyuta yako haiwezi kuthibitisha kuwa mtandao ni wa taasisi yako kweli.

## Mitandao iliyofichwa

Mtandao ambao hautangazi jina lake hautakuwa kwenye orodha, kwa hiyo unajiunga nao kwa jina kutoka kwenye terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ukiombwa, ingiza nenosiri la Wi-Fi. NetworkManager huhifadhi muunganisho kwa mara ijayo.

## IP tuli kwenye Ethernet

Ethernet hupata anwani yake kiotomatiki. Ikiwa unahitaji iliyowekwa, kwa mfano kwa seva au mtandao usio na DHCP, iweke kutoka kwenye terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` hurejesha upataji anwani kiotomatiki, na `omarchy network ethernet status` huonyesha kasi ya kiungo na anwani ya sasa. Ikiwa utaweka DNS kwa `--dns`, wasifu wa waya huhifadhi mpangilio huo. Ili kurejesha DNS ya kiotomatiki kwenye mfumo mzima, chagua _Mipangilio > Mtandao > DNS > DHCP_.

## Mtandao kutoka kwenye terminal

Kila kitu paneli ya mtandao inachofanya kina amri yake, ambayo pia ndiyo wakala wako anayoitumia:

| Amri | Inafanya nini |
| --- | --- |
| `omarchy network wifi status` | Redio, muunganisho, mawimbi, bendi, na IP |
| `omarchy network wifi list --rescan` | Mitandao ya karibu (`--known` kwa iliyohifadhiwa) |
| `omarchy network wifi connect <ssid>` | Jiunge na mtandao |
| `omarchy network wifi disconnect` | Ondoka kwenye mtandao wa sasa |
| `omarchy network wifi forget <ssid>` | Futa mtandao uliohifadhiwa |
| `omarchy network wifi on`, `off`, `toggle` | Redio ya Wi-Fi |
| `omarchy network ethernet status` | Violesura vya waya, kasi ya kiungo, na IP |
| `omarchy network ethernet static`, `dhcp` | Anwani tuli au ya kiotomatiki |

Ongeza `--json` kwa nyingi kati yao kwa matokeo ambayo script inaweza kuyasoma.

## DNS

Omarchy hutumia DNS yoyote mtandao wako unayotoa kupitia DHCP. Unaweza kubatilisha hiyo kwa mashine nzima chini ya _Mipangilio > Mtandao > DNS_, ambapo Cloudflare na Google ziko umbali wa mbofyo mmoja tu. Chagua _Maalum_ ili kuandika seva zako mwenyewe.

Kutoka kwenye terminal, `omarchy dns` huchapisha mtoa huduma wa sasa na `omarchy dns Cloudflare` huweka mmoja.

## Kufunga bendi ya Wi-Fi

Ikiwa kipanga njia chako huweka 2.4GHz, 5GHz, na 6GHz kwenye jina moja la mtandao, kompyuta yako ndogo wakati fulani itang'ang'ania ile yenye kasi ndogo. `omarchy network band` huonyesha bendi uliyo juu yake, na `omarchy network band 5` huifunga. Tumia `auto` ili kuiruhusu ichague tena.

Hii hufunga bendi badala ya kituo maalum cha ufikiaji, kwa hiyo unaendelea kuzunguka kati ya APs kama kawaida.

## Ina kasi kiasi gani?

_Kichocheo > Jaribio la Kasi > Jaribio la Kasi ya Mtandao_ hupima kasi yako halisi ya kupakia na kupakua kwa jozi ya diali. Kutoka kwenye terminal ni `omarchy network speedtest down` au `up`. Hupima dhidi ya huduma ya Omarchy yenyewe na huhesabu tu uhamishaji wake wa majaribio, kwa hiyo upakuaji mwingine unaoendelea kwa wakati uo huo unaweza kupunguza matokeo lakini hauongezwi juu yake. (Kuna jaribio la kasi ya diski lililo karibu nayo kwenye menyu hiyo, ikiwa unapima kizuizi kingine.)

## Kubadilisha jina la kompyuta yako

Jina la kompyuta yako ndilo mashine nyingine zinazoona kwenye mtandao na katika Tailscale. Ulilichagua wakati wa usanidi, na unalibadilisha kwa _Mipangilio > Mtandao > Jina la Mwenyeji_ kwenye menyu ya Omarchy, au `omarchy setup hostname workshop` kwenye terminal.

Jina linaweza kutumia herufi, namba, na kistari, hadi herufi 63, na haliwezi kuanza au kuishia kwa kistari.

## Firewall

Firewall imewashwa kwa chaguo-msingi na huzuia trafiki yote inayoingia, kwa ubaguzi mmoja: bandari 53317, ili ushiriki wa faili wa LocalSend (tazama [GUIs](20-guis.md)) ufanye kazi moja kwa moja.

SSH, kwa ajili ya kuingia kwenye mashine hii kwa mbali, imezimwa hadi uiwashwe kwa _Mipangilio > Usalama > SSH > Ruhusu Kuingia kwa SSH_, ambayo huwasha huduma, hufungua bandari 22 iliyowekewa kikomo cha kasi dhidi ya mashambulizi ya kubahatisha, na kuidhinisha ufunguo. Docker pia imefungwa, ili kontena zisiweze kujianika duniani kwa bahati mbaya. Tazama [usalama](49-security.md#the-firewall) kwa hadithi kamili.

## Tailscale

[Tailscale](https://tailscale.com/) ni VPN ya mesh inayofanya kufikia kompyuta na seva zako zote kupitia intaneti kuwa rahisi na salama. Isakinishe kwa _Sakinisha > Huduma > Tailscale_.

Hiyo hukupa paneli ya Tailscale kwenye upau wa juu, ambayo huunganisha na kutenganisha tailnet yako (jina la Tailscale kwa mtandao wako wa faragha wa mashine), hubadilisha akaunti, na huchagua nodi ya kutoka. Mashine zako mwenyewe na maeneo ya Mullvad huonekana kwenye orodha hiyo.

Paneli pia huvinjari mashine zako, na hapo ndipo Taildrop, huduma ya Tailscale ya kutuma faili, inapokaa:

| Kitufe | Kwenye mashine iliyochaguliwa |
| --- | --- |
| `s` | Ipelekee faili |
| `c` | Nakili IP yake |
| `n` | Nakili jina lake |
| `d` | Nakili jina lake kamili la DNS |

Sawa na hiyo kwenye terminal ni `omarchy tailscale send <machine> [file...]`. Faili zinazotumwa kwako hutua katika `~/Downloads` kiotomatiki, na arifa inayotangaza kuwasili husubiri hadi uibofye kuifungua au kuipuuza, ili faili inayoonekana ukiwa mbali bado iwepo unaporudi.

Kuisakinisha pia huongeza programu ya wavuti kwa dashibodi ya usimamizi ya Tailscale.

### Kufikia tailnet nyingine

Tailscale iko kwenye tailnet moja kwa wakati mmoja, kwa hiyo kufikia mashine za kazini kutoka tailnet yako ya nyumbani kunamaanisha kubadilisha na kurudi. Daraja hukuokoa na hilo. Chagua muunganisho mwingine kwenye paneli ya Tailscale na ubonyeze `b` (au kitufe chake cha daraja), ingia humo kwenye kivinjari, na mashine zake hujibu kupitia ssh katika `<machine>.<tailnet>.local` huku Tailscale ikibaki ilipo:

```
ssh server.example.com.local
```

Hiyo hutosha kwa kila kitu kinachopitia ssh, kama git, rsync, scp, na terminal za mbali. Tovuti zake hufunguka katika Chromium, Chrome, na Brave kwa majina yao yenyewe, kama `https://server.example.com` au jina la `ts.net` la mashine, mara tu kivinjari kinapoanzishwa upya baada ya kuunganisha daraja, jambo ambalo Omarchy hutoa kukufanyia. Daraja likiwa chini, tovuti hizo huunganisha moja kwa moja, kwa hiyo bado hufunguka wakati Tailscale yenyewe iko kwenye tailnet hiyo. Daraja huonekana kwenye tailnet nyingine kama mashine yake mwenyewe, iliyopewa jina la hii pamoja na `-bridge` mwishoni, na huanza tena kila unapoingia hadi ubonyeze `b` mara nyingine. Hiyo huitoa, jambo linaloiacha kwenye orodha ya mashine ya tailnet nyingine kama haiko mtandaoni hadi mtu airejeshe katika dashibodi ya usimamizi. Mashine zake pia huonekana chini ya Mashine kwenye paneli, kwa jina ambalo ssh huzifikia, na Taildrop hufanya kazi na vifaa vyako mwenyewe hapo kwa njia zote mbili: zipelekee faili kutoka kwenye paneli, na kile wanachotuma daraja hutua katika `~/Downloads` kama vingine vyovyote. Sawa na hiyo kwenye terminal ni `omarchy tailscale bridge add|remove|list`.

## VPN nyingine

Tailscale na NordVPN zina visakinishi chini ya _Sakinisha > Huduma_ (tazama [programu na huduma za kibiashara](22-commercial-apps-services.md)). Kwa VPN ambayo mwajiri au mtoa huduma wako hukupa kama faili ya usanidi, unatumia NetworkManager moja kwa moja kutoka kwenye terminal. Paneli ya mtandao haiorodheshi miunganisho ya VPN, kwa hiyo kuiwasha na kuizima pia hutokea hapo.

**WireGuard** haihitaji chochote kisakinishwe. Ukiwa na faili ya `.conf` uliyopewa:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Muunganisho hupewa jina la faili. NetworkManager huwasha muunganisho wa kiotomatiki kwa handaki iliyoingizwa. Kwa muunganisho unaotaka kuwasha kwa mkono, endesha `nmcli connection modify work connection.autoconnect no`. Weka faili asili ya usanidi kuwa ya faragha kwa sababu ina ufunguo wako wa faragha.

**OpenVPN** inahitaji programu jalizi ya NetworkManager kwanza, ambayo haijasakinishwa awali:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` huomba jina la mtumiaji na nenosiri ikiwa VPN inavitaka. `nmtui` inaweza kuwasha au kuzima aina yoyote kati ya hizo pia, chini ya _Washa muunganisho_.

## Inapoacha kufanya kazi

Kabla ya kuwasha upya, jaribu kuwasha upya kipande kinachosumbua peke yake: _Sasisha > Vifaa > Wi-Fi_ kwenye menyu ya Omarchy. Tazama [utatatuzi wa matatizo](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Ili kuangalia kama vifaa vya Wi-Fi na Bluetooth vinafanya kazi kabisa, endesha `omarchy rollcall`. Tazama [je, vifaa vyangu vyote vinafanya kazi?](50-troubleshooting.md#is-all-my-hardware-working).
