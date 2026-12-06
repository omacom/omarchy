# Mtandao

Ili kuingia kwenye Wi-Fi, bofya aikoni ya mtandao kwenye [upau wa juu](09-the-top-bar.md) au bonyeza `Super + Ctrl + N`. Paneli hiyo hutafuta mitandao ya Wi-Fi, huonyesha nguvu ya mawimbi, na kuunganisha. Ethernet haihitaji chochote kabisa: ichomeke na inafanya kazi.

Ikiwa unapendelea kubaki kwenye terminali, `nmtui` inakupa vidhibiti vile vile, na pia kuna kikundi cha amri cha `omarchy network`, kinachoelezwa [hapa chini](#networking-from-the-terminal). Nyuma ya yote hayo kuna NetworkManager, huduma ya kawaida ya mtandao ya Linux.

## Kuingia kwenye Wi-Fi ya hoteli na uwanja wa ndege

Hoteli, viwanja vya ndege, na maduka ya kahawa mara nyingi hukuruhusu kujiunga na Wi-Fi yao lakini huzuia intaneti hadi uwe umeingia au umekubali masharti yao kwenye ukurasa wa wavuti. Omarchy hugundua mtandao unapofanya hivyo.

1. Unganisha kwenye mtandao kama kawaida kutoka paneli ya mtandao (`Super + Ctrl + N`).
2. Mtandao huwekwa alama _Kuingia kunahitajika_, na paneli huonyesha kitufe cha _Ingia kwenye mtandao_. Kibofye.
3. Ukurasa wa kuingia wa mtandao hufunguka kwenye dirisha dogo linaloelea. Ingia au kubali masharti.
4. Dirisha hujifunga lenyewe mara tu unapokuwa mtandaoni.

Ikiwa unatumia nodi ya kutoka ya [Tailscale](#tailscale), Omarchy huisitisha unapoingia, kwa kuwa ukurasa wa kuingia hauwezi kufikiwa kupitia handaki hilo, na huwasha tena nodi ile ile ya kutoka mara tu unapokuwa mtandaoni. Arifa hukueleza inapotekeleza yote mawili.

Ikiwa paneli badala yake inasema _Ufikiaji mdogo wa intaneti_, mtandao hauna ukurasa wa kuingia wa kutoa. Umeunganishwa, lakini intaneti iliyo nyuma yake haijibu.

## Kushiriki Wi-Fi yako

Kuliko kusoma nenosiri refu kwa sauti, endesha _Mipangilio > Mtandao > Msimbo wa QR_ kwenye menyu ya Omarchy (`Super + Space`) ukiwa kwenye Wi-Fi. Hiyo huweka msimbo wa QR kwenye skrini ambao kamera yoyote ya simu inaweza kuuchanganua ili kujiunga. Ni mojawapo ya mambo ambayo utayatumia zaidi ya ulivyotarajia mara tu unapojua yapo pale.

Ikiwa unahitaji nenosiri lenyewe hasa, `omarchy network password <interface>` hulichapisha.

## Wi-Fi ya kazini na chuo kikuu

Kwa eduroam au Wi-Fi ya kazini, fuata maelekezo ya usanidi wa Linux ya taasisi yako. Tumia wasifu wa muunganisho unaotoa, au sanidi mbinu ya uthibitishaji, cheti kinachoaminika, na jina la seva inavyobainisha katika NetworkManager.

Paneli ya mtandao ya Omarchy na amri yake ya Wi-Fi zinaweza kuunda wasifu wa PEAP/MSCHAPv2 kutoka kwa jina la mtumiaji na kaulisiri. Zote mbili huacha mipangilio ya cheti cha seva wazi, kwa hiyo kompyuta yako haiwezi kuthibitisha kuwa mtandao ni wa taasisi yako.

## Mitandao iliyofichwa

Mtandao usiotangaza jina lake hautakuwa kwenye orodha, kwa hiyo unajiunga nao kwa jina kutoka kwenye terminali:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ukiombwa, ingiza nenosiri la Wi-Fi. NetworkManager huhifadhi muunganisho kwa mara ijayo.

## IP tuli kwenye Ethernet

Ethernet hupata anwani yake kiotomatiki. Ikiwa unahitaji iliyowekwa, kwa mfano kwa seva au mtandao usio na DHCP, iweke kutoka kwenye terminali:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` hurejesha utoaji anwani kiotomatiki, na `omarchy network ethernet status` huonyesha kasi ya kiungo na anwani ya sasa. Ikiwa utaweka DNS kwa `--dns`, wasifu wa waya huhifadhi mpangilio huo. Ili kurejesha DNS kiotomatiki katika mfumo mzima, chagua _Mipangilio > Mtandao > DNS > DHCP_.

## Mtandao kutoka kwenye terminali

Kila kitu ambacho paneli ya mtandao hufanya kina amri, ambayo pia ndiyo inayotumiwa na wakala wako:

| Amri | Inachofanya |
| --- | --- |
| `omarchy network wifi status` | Redio, muunganisho, mawimbi, bendi, na IP |
| `omarchy network wifi list --rescan` | Mitandao iliyo karibu (`--known` kwa iliyohifadhiwa) |
| `omarchy network wifi connect <ssid>` | Jiunga na mtandao |
| `omarchy network wifi disconnect` | Ondoka kwenye mtandao wa sasa |
| `omarchy network wifi forget <ssid>` | Futa mtandao uliohifadhiwa |
| `omarchy network wifi on`, `off`, `toggle` | Redio ya Wi-Fi |
| `omarchy network ethernet status` | Violesura vya waya, kasi ya kiungo, na IP |
| `omarchy network ethernet static`, `dhcp` | Anwani iliyowekwa au ya kiotomatiki |

Ongeza `--json` kwa nyingi kati yao kwa matokeo ambayo skripti inaweza kusoma.

## DNS

Omarchy hutumia DNS yoyote ambayo mtandao wako hutoa kupitia DHCP. Unaweza kubatilisha hiyo kwa mashine nzima chini ya _Mipangilio > Mtandao > DNS_, ambapo Cloudflare na Google ziko umbali wa mbofyo mmoja. Chagua _Maalum_ kuandika seva zako mwenyewe.

Kutoka kwenye terminali, `omarchy dns` huchapisha mtoa huduma wa sasa na `omarchy dns Cloudflare` huweka mmoja.

## Kubandika bendi ya Wi-Fi

Ikiwa ruta yako huweka 2.4GHz, 5GHz, na 6GHz kwenye jina moja la mtandao, kompyuta yako mpakato wakati mwingine itang'ang'ania ile ya polepole. `omarchy network band` huonyesha ni bendi ipi ulipo, na `omarchy network band 5` huibandika. Tumia `auto` kuiruhusu ichague tena.

Hii hubandika bendi badala ya kituo mahususi cha ufikiaji, kwa hiyo unaendelea kuzurura kati ya AP kama kawaida.

## Ina kasi kiasi gani?

_Anzisha > Jaribio la Kasi > Jaribio la Kasi ya Mtandao_ hupima kasi yako halisi ya kupakia na kupakua kwa jozi ya diali. Kutoka kwenye terminali ni `omarchy network speedtest down` au `up`. Hupima dhidi ya huduma ya Omarchy yenyewe na huhesabu tu uhamishaji wake wenyewe wa majaribio, kwa hiyo vipakuzi vingine vinavyoendeshwa kwa wakati ule ule vinaweza kupunguza matokeo lakini haviongezwi kwake. (Kuna jaribio la kasi ya diski lililo karibu nayo kwenye menyu hiyo, ikiwa unapima sehemu nyingine inayopunguza kasi.)

## Kubadilisha jina la kompyuta yako

Jina la kompyuta yako ndilo ambalo mashine nyingine huona kwenye mtandao na katika Tailscale. Ulilichagua wakati wa usanidi, na unalibadilisha kwa _Mipangilio > Mtandao > Jina la Mwenyeji_ kwenye menyu ya Omarchy, au `omarchy setup hostname workshop` kwenye terminali.

Jina linaweza kutumia herufi, namba, na kistariungio, hadi vibambo 63, na haliwezi kuanza au kuishia na kistariungio.

## Ngome

Ngome huwashwa kwa chaguo-msingi na huzuia trafiki yote inayoingia, isipokuwa moja: mlango 53317, kwa hiyo ushirikishaji faili wa LocalSend (tazama [GUIs](20-guis.md)) hufanya kazi mara moja.

SSH, kwa kuingia kwenye mashine hii kwa mbali, imezimwa hadi uiwashwe kwa _Mipangilio > Usalama > SSHD_, ambayo huanzisha huduma, hufungua mlango 22 uliowekewa kikomo cha kasi dhidi ya majaribio ya kubahatisha kwa nguvu, na huruhusu ufunguo. Docker pia imefungwa, kwa hiyo kontena haziwezi kujianika duniani kwa bahati mbaya. Tazama [usalama](49-security.md#the-firewall) kwa hadithi kamili.

## Tailscale

[Tailscale](https://tailscale.com/) ni VPN ya mtandao wa wavu inayorahisisha na kuimarisha usalama wa kufikia kompyuta na seva zako zote kupitia intaneti. Isakinishe kwa _Sakinisha > Huduma > Tailscale_.

Hiyo inakupa paneli ya Tailscale kwenye upau wa juu, ambayo huunganisha na kutenganisha tailnet yako (jina la Tailscale kwa mtandao wako wa kibinafsi wa mashine), hubadilisha akaunti, na huchagua nodi ya kutoka. Mashine zako mwenyewe na maeneo ya Mullvad yote huonekana kwenye orodha hiyo.

Paneli pia huvinjari mashine zako, na hapo ndipo Taildrop, utumaji faili wa Tailscale, unapopatikana:

| Kitufe | Kwenye mashine iliyochaguliwa |
| --- | --- |
| `s` | Itumie faili |
| `c` | Nakili IP yake |
| `n` | Nakili jina lake |
| `d` | Nakili jina lake kamili la DNS |

Sawa na hiyo kwenye terminali ni `omarchy tailscale send <machine> [file...]`. Faili zinazotumwa kwako hufika kwenye `~/Downloads` kiotomatiki, na arifa inayotangaza kuwasili husubiri hadi uibofye kuifungua au uiondoe, kwa hiyo faili inayojitokeza ukiwa mbali bado ipo unaporejea.

Kuisakinisha pia huongeza programu ya wavuti kwa konsoli ya usimamizi ya Tailscale.

## VPN nyingine

Tailscale na NordVPN zina visakinishi chini ya _Sakinisha > Huduma_ (tazama [programu na huduma za kibiashara](22-commercial-apps-services.md)). Kwa VPN ambayo mwajiri wako au mtoa huduma wako anakupa kama faili ya usanidi, unatumia NetworkManager moja kwa moja kutoka kwenye terminali. Paneli ya mtandao haionyeshi miunganisho ya VPN, kwa hiyo kuiwasha na kuizima hufanyika huko pia.

**WireGuard** haihitaji chochote kusakinishwa. Ukiwa na faili ya `.conf` uliyopewa:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Muunganisho hupewa jina la faili. NetworkManager huwezesha muunganisho wa kiotomatiki kwa handaki iliyoingizwa. Kwa muunganisho unaotaka kuanzisha mwenyewe, endesha `nmcli connection modify work connection.autoconnect no`. Weka faili asili ya usanidi faragha kwa kuwa ina ufunguo wako wa kibinafsi.

**OpenVPN** inahitaji programu-jalizi ya NetworkManager kwanza, ambayo haijasakinishwa awali:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` huomba jina la mtumiaji na nenosiri ikiwa VPN inavitaka. `nmtui` inaweza kuwasha na kuzima aina yoyote pia, chini ya _Washa muunganisho_.

## Inapoacha kufanya kazi

Kabla ya kuwasha upya, jaribu kuwasha upya kipande kinachosumbua chenyewe: _Sasisha > Vifaa > Wi-Fi_ kwenye menyu ya Omarchy. Tazama [utatuzi wa matatizo](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Ili kuangalia kama vifaa vya Wi-Fi na Bluetooth vinafanya kazi kabisa, endesha `omarchy rollcall`. Tazama [je, vifaa vyangu vyote vinafanya kazi?](50-troubleshooting.md#is-all-my-hardware-working).
