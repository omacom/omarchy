# Netkerfi

Til að komast á Wi-Fi skaltu smella á netmerkið í [efri stikunni](09-the-top-bar.md) eða ýta á `Super + Ctrl + N`. Það spjald skannar eftir Wi-Fi netum, sýnir merkjastyrk og tengist. Ethernet þarf ekkert yfirleitt: stinga því í samband og það virkar.

Ef þú vilt frekar vera í skipanalínunni gefur `nmtui` þér sömu stjórntæki, og það er líka til skipanaflokkurinn `omarchy network`, sem fjallað er um [hér fyrir neðan](#networking-from-the-terminal). Á bak við allt saman er NetworkManager, staðlaða netþjónustan í Linux.

## Að skrá sig inn á Wi-Fi á hótelum og flugvöllum

Hótel, flugvellir og kaffihús leyfa þér oft að tengjast Wi-Fi netinu sínu en loka fyrir internetið þar til þú hefur skráð þig inn eða samþykkt skilmála þeirra á vefsíðu. Omarchy tekur eftir því þegar net gerir þetta.

1. Tengstu við netið eins og venjulega frá netspjaldinu (`Super + Ctrl + N`).
2. Netið er merkt _Sign-in required_ og spjaldið sýnir hnappinn _Sign into network_. Smelltu á hann.
3. Innskráningarsíða netsins opnast í litlum fljótandi glugga. Skráðu þig inn eða samþykktu skilmálana.
4. Glugginn lokast af sjálfu sér þegar þú ert kominn á netið.

Ef þú notar [Tailscale](#tailscale) exit node setur Omarchy hann í hlé meðan þú skráir þig inn, því ekki er hægt að ná til innskráningarsíðunnar í gegnum göngin, og kveikir á sama exit node aftur þegar þú ert kominn á netið. Tilkynning lætur þig vita þegar það gerir hvort tveggja.

Ef spjaldið segir þess í stað _Limited internet access_ hefur netið enga innskráningarsíðu fram að færa. Það er tengt, en internetið á bak við það svarar ekki.

## Að deila Wi-Fi netinu þínu

Í stað þess að lesa langt lykilorð upphátt skaltu keyra _Setup > Network > QR Code_ í Omarchy valmyndinni (`Super + Space`) meðan þú ert á Wi-Fi. Það setur QR kóða á skjáinn sem hvaða símamyndavél sem er getur skannað til að tengjast. Þetta er eitt af því sem þú munt nota oftar en þú heldur þegar þú veist að það er til staðar.

Ef þú þarft í raun lykilorðið sjálft prentar `omarchy network password <interface>` það út.

## Wi-Fi í vinnu og háskóla

Fyrir eduroam eða Wi-Fi í vinnunni skaltu fylgja Linux uppsetningarleiðbeiningum stofnunarinnar þinnar. Notaðu tengisniðið sem hún veitir, eða stilltu auðkenniaðferðina, trausta vottorðið og nafn netþjónsins sem hún tilgreinir í NetworkManager.

Omarchy netspjaldið og Wi-Fi skipun þess geta búið til PEAP/MSCHAPv2 snið út frá notandanafni og aðgangsorði. Bæði skilja stillingar netþjónsvottorðsins eftir auðar, svo tölvan þín getur ekki staðfest að netið tilheyri stofnuninni þinni.

## Falin net

Net sem sendir ekki út nafn sitt verður ekki á listanum, svo þú tengist því eftir nafni frá skipanalínunni:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ef beðið er um það skaltu slá inn Wi-Fi lykilorðið. NetworkManager vistar tenginguna fyrir næst.

## Föst IP-tala á Ethernet

Ethernet fær vistfang sitt sjálfkrafa. Ef þú þarft fast vistfang, segjum fyrir netþjón eða net án DHCP, skaltu stilla það frá skipanalínunni:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` endurheimtir sjálfkrafa vistföng, og `omarchy network ethernet status` sýnir tengihraða og núverandi vistfang. Ef þú stillir DNS með `--dns` heldur sniðið fyrir snúrutenginguna þeirri stillingu. Til að endurheimta sjálfvirkt DNS um allt kerfið skaltu velja _Setup > Network > DNS > DHCP_.

## Netkerfi frá skipanalínunni

Allt sem netspjaldið gerir hefur skipun, sem er líka það sem agentinn þinn notar:

| Skipun | Hvað hún gerir |
| --- | --- |
| `omarchy network wifi status` | Sendir, tenging, merki, tíðnisvið og IP |
| `omarchy network wifi list --rescan` | Net í grenndinni (`--known` fyrir vistuð net) |
| `omarchy network wifi connect <ssid>` | Tengjast neti |
| `omarchy network wifi disconnect` | Yfirgefa núverandi net |
| `omarchy network wifi forget <ssid>` | Eyða vistuðu neti |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi sendirinn |
| `omarchy network ethernet status` | Þráðbundin netviðmót, tengihraði og IP |
| `omarchy network ethernet static`, `dhcp` | Fast eða sjálfvirkt vistfang |

Bættu `--json` við flestar þeirra fyrir úttak sem forskrift getur lesið.

## DNS

Omarchy notar það DNS sem netið þitt afhendir yfir DHCP. Þú getur hnekkt því fyrir alla vélina undir _Setup > Network > DNS_, þar sem Cloudflare og Google eru í eins smells fjarlægð. Veldu _Custom_ til að slá inn þína eigin netþjóna.

Frá skipanalínunni prentar `omarchy dns` núverandi veitu og `omarchy dns Cloudflare` stillir eina.

## Að festa Wi-Fi tíðnisviðið

Ef beinirinn þinn setur 2.4GHz, 5GHz og 6GHz á sama netnafn mun fartölvan þín stundum hanga á því hæga. `omarchy network band` sýnir hvaða tíðnisviði þú ert á, og `omarchy network band 5` festir það. Notaðu `auto` til að láta það velja aftur.

Þetta festir tíðnisviðið frekar en tiltekinn aðgangspunkt, svo þú heldur áfram að flakka á milli AP-a eins og venjulega.

## Hversu hratt er það?

_Trigger > Speed Test > Network Speed Test_ mælir raunverulegan hraða þinn upp og niður með tveimur mælum. Frá skipanalínunni er það `omarchy network speedtest down` eða `up`. Það mælir á móti eigin þjónustu Omarchy og telur aðeins eigin prófflutninga, svo önnur niðurhöl sem keyra á sama tíma geta hægt á niðurstöðunni en bætast ekki við hana. (Það er diskhraðapróf við hliðina á því í þeirri valmynd, ef þú ert að mæla hinn flöskuhálsinn.)

## Að endurnefna tölvuna þína

Nafn tölvunnar þinnar er það sem aðrar vélar sjá á netinu og í Tailscale. Þú valdir það við uppsetningu, og þú breytir því með _Setup > Network > Hostname_ í Omarchy valmyndinni, eða `omarchy setup hostname workshop` í skipanalínu.

Nafn má nota bókstafi, tölustafi og bandstrik, allt að 63 stafi, og má ekki byrja eða enda á bandstriki.

## Eldveggurinn

Eldveggurinn er kveiktur sjálfgefið og lokar fyrir alla umferð inn á við, með einni undantekningu: port 53317, svo LocalSend skráadeiling (sjá [GUIs](20-guis.md)) virki beint úr kassanum.

SSH, til að skrá sig inn á þessa vél úr fjarlægð, er slökkt þar til þú kveikir á því með _Setup > Security > SSH > Allow SSH Logins_, sem ræsir þjónustuna, opnar port 22 með hraðatakmörkun gegn brute force og heimilar lykil. Docker er líka læst niður, svo gáma geta ekki óvart opnað sig fyrir heiminum. Sjá [öryggi](49-security.md#the-firewall) fyrir alla söguna.

## Tailscale

[Tailscale](https://tailscale.com/) er mesh VPN sem gerir það einfalt og öruggt að ná til allra tölva og netþjóna þinna yfir internetið. Settu það upp með _Install > Service > Tailscale_.

Það gefur þér Tailscale spjald í efri stikunni, sem tengir og aftengir tailnetið þitt (nafn Tailscale yfir einkanet véla þinna), skiptir um reikninga og velur exit node. Bæði þínar eigin vélar og Mullvad svæði birtast á þeim lista.

Spjaldið flettir líka vélunum þínum, og þar býr Taildrop, skráasending Tailscale:

| Lykill | Á valinni vél |
| --- | --- |
| `s` | Sendu henni skrár |
| `c` | Afrita IP hennar |
| `n` | Afrita nafn hennar |
| `d` | Afrita fullt DNS nafn hennar |

Samsvarandi skipun í skipanalínunni er `omarchy tailscale send <machine> [file...]`. Skrár sem þér eru sendar lenda sjálfkrafa í `~/Downloads`, og tilkynningin sem tilkynnir komu bíður þar til þú smellir henni opna eða vísar henni frá, svo skrá sem birtist meðan þú ert í burtu er enn til staðar þegar þú kemur til baka.

Uppsetningin bætir líka við vefforriti fyrir stjórnborð Tailscale.

### Að ná til annars tailnets

Tailscale er á einu tailneti í einu, svo að ná til vinnuvéla frá heimatailnetinu þínu þýðir að skipta fram og til baka. Brú bjargar þér frá því. Veldu hina tenginguna í Tailscale spjaldinu og ýttu á `b` (eða brúarhnapp hennar), skráðu þig inn á hana í vafranum, og vélar hennar svara yfir ssh á `<machine>.<tailnet>.local` meðan Tailscale helst þar sem það er:

```
ssh server.example.com.local
```

Það nær yfir allt sem fer í gegnum ssh, eins og git, rsync, scp og fjartengdar skipanalínur. Vefsíður þess opnast í Chromium, Chrome og Brave undir eigin nöfnum, eins og `https://server.example.com` eða `ts.net` nafni vélarinnar, þegar vafrinn hefur endurræst eftir brúun, sem Omarchy býðst til að gera fyrir þig. Meðan brúin er niðri tengjast þessar síður beint, svo þær opnast enn þegar Tailscale sjálft er á því tailneti. Brúin birtist í hinu tailnetinu sem vél út af fyrir sig, nefnd eftir þessari með `-bridge` á endanum, og hún ræsist aftur við hverja innskráningu þar til þú ýtir á `b` einu sinni enn. Það skráir hana út, sem skilur hana eftir á vélalista hins tailnetsins sem offline þar til einhver fjarlægir hana í stjórnborðinu. Vélar þess birtast líka undir Machines í spjaldinu, undir nafninu sem ssh nær til þeirra á, og Taildrop virkar með þínum eigin tækjum þar í báðar áttir: sendu þeim skrár frá spjaldinu, og það sem þau senda brúnni lendir í `~/Downloads` eins og allt annað. Samsvarandi skipun í skipanalínunni er `omarchy tailscale bridge add|remove|list`.

## Önnur VPN

Tailscale og NordVPN hafa uppsetningarforrit undir _Install > Service_ (sjá [viðskiptaforrit og -þjónustur](22-commercial-apps-services.md)). Fyrir VPN sem vinnuveitandinn eða veitan þín afhendir þér sem stillingarskrá notar þú NetworkManager beint frá skipanalínunni. Netspjaldið listar ekki VPN tengingar, svo að kveikja og slökkva á þeim gerist þar líka.

**WireGuard** þarf ekkert uppsett. Með `.conf` skránni sem þú fékkst:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Tengingin er nefnd eftir skránni. NetworkManager virkjar sjálfvirka tengingu fyrir innfluttu göngin. Fyrir tengingu sem þú vilt ræsa handvirkt skaltu keyra `nmcli connection modify work connection.autoconnect no`. Haltu upprunalegu stillingarskránni einkamál því hún inniheldur einkalykilinn þinn.

**OpenVPN** þarf fyrst viðbót NetworkManager, sem er ekki foruppsett:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` biður um notandanafn og lykilorð ef VPN-ið vill þau. `nmtui` getur líka kveikt og slökkt á báðum tegundum, undir _Activate a connection_.

## Þegar það hættir að virka

Áður en þú endurræsir skaltu reyna að endurræsa viðkomandi hlut út af fyrir sig: _Update > Hardware > Wi-Fi_ í Omarchy valmyndinni. Sjá [úrræðaleit](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Til að athuga hvort Wi-Fi og Bluetooth vélbúnaðurinn virkar yfirleitt skaltu keyra `omarchy rollcall`. Sjá [virkar allur vélbúnaðurinn minn?](50-troubleshooting.md#is-all-my-hardware-working).
