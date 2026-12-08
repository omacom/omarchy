# Netkerfi

Til að komast á Wi-Fi skaltu smella á netkerfistáknið í [efri stikunni](09-the-top-bar.md) eða ýta á `Super + Ctrl + N`. Það spjald leitar að Wi-Fi netum, sýnir merkjastyrk og tengist. Ethernet þarf ekkert yfirleitt: stingdu því í samband og það virkar.

Ef þú vilt frekar vera í terminalinu gefur `nmtui` þér sömu stjórntæki, og það er líka `omarchy network` skipanahópur, sem fjallað er um [hér fyrir neðan](#networking-from-the-terminal). Á bak við þetta allt er NetworkManager, staðlaða Linux netkerfisþjónustan.

## Að skrá sig inn á Wi-Fi á hótelum og flugvöllum

Hótel, flugvellir og kaffihús leyfa þér oft að tengjast Wi-Fi netinu sínu en loka fyrir internetið þar til þú hefur skráð þig inn eða samþykkt skilmála þeirra á vefsíðu. Omarchy tekur eftir því þegar net gerir þetta.

1. Tengstu við netið eins og venjulega úr netkerfissjaldinu (`Super + Ctrl + N`).
2. Netið er merkt _Innskráning nauðsynleg_, og spjaldið sýnir hnappinn _Skrá inn á net_. Smelltu á hann.
3. Innskráningarsíða netsins opnast í litlum fljótandi glugga. Skráðu þig inn eða samþykktu skilmálana.
4. Glugginn lokast af sjálfu sér um leið og þú ert kominn á netið.

Ef þú notar [Tailscale](#tailscale) útgönguhnút gerir Omarchy hlé á honum á meðan þú skráir þig inn, þar sem ekki er hægt að ná til innskráningarsíðunnar í gegnum göngin, og kveikir á sama útgönguhnútinum aftur um leið og þú ert kominn á netið. Tilkynning lætur þig vita þegar það gerir hvort tveggja.

Ef spjaldið segir _Takmarkað internetaðgengi_ í staðinn hefur netið enga innskráningarsíðu fram að færa. Það er tengt, en internetið á bak við það svarar ekki.

## Að deila Wi-Fi netinu þínu

Í stað þess að lesa langt lykilorð upphátt skaltu keyra _Uppsetning > Netkerfi > QR Code_ í Omarchy valmyndinni (`Super + Space`) á meðan þú ert á Wi-Fi. Það setur QR kóða á skjáinn sem hvaða myndavél síma sem er getur skannað til að tengjast. Þetta er eitt af því sem þú notar oftar en þú myndir búast við þegar þú veist að það er til.

Ef þú þarft í raun lykilorðið sjálft prentar `omarchy network password <interface>` það út.

## Wi-Fi í vinnu og háskóla

Fyrir eduroam eða Wi-Fi í vinnu skaltu fylgja Linux uppsetningarleiðbeiningum stofnunarinnar þinnar. Notaðu tengisniðið sem hún veitir, eða stilltu auðkenningaraðferðina, trausta vottorðið og nafn netþjónsins sem hún tilgreinir í NetworkManager.

Netkerfissjald Omarchy og Wi-Fi skipun þess geta búið til PEAP/MSCHAPv2 snið út frá notandanafni og lykilsetningu. Bæði skilja stillingar netþjónsvottorðsins eftir auðar, svo tölvan þín getur ekki staðfest að netið tilheyri stofnuninni þinni.

## Falinn net

Net sem sendir ekki út nafn sitt verður ekki á listanum, svo þú tengist því með nafni úr terminalinu:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ef beðið er um það skaltu slá inn Wi-Fi lykilorðið. NetworkManager vistar tenginguna fyrir næst.

## Fast IP tala á Ethernet

Ethernet fær vistfang sitt sjálfkrafa. Ef þú þarft fast vistfang, segjum fyrir netþjón eða net án DHCP, skaltu stilla það úr terminalinu:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` endurheimtir sjálfvirk vistföng, og `omarchy network ethernet status` sýnir tengihraða og núverandi vistfang. Ef þú stillir DNS með `--dns` heldur þráðtengda sniðið þeirri stillingu. Til að endurheimta sjálfvirkt DNS í öllu kerfinu skaltu velja _Uppsetning > Netkerfi > DNS > DHCP_.

## Netkerfi úr terminalinu

Allt sem netkerfissjaldið gerir er til sem skipun, sem er líka það sem agentinn þinn notar:

| Skipun | Hvað hún gerir |
| --- | --- |
| `omarchy network wifi status` | Útvarp, tenging, merki, band og IP |
| `omarchy network wifi list --rescan` | Nálæg net (`--known` fyrir vistuð net) |
| `omarchy network wifi connect <ssid>` | Tengjast neti |
| `omarchy network wifi disconnect` | Yfirgefa núverandi net |
| `omarchy network wifi forget <ssid>` | Eyða vistuðu neti |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi útvarpið |
| `omarchy network ethernet status` | Þráðtengd viðmót, tengihraði og IP |
| `omarchy network ethernet static`, `dhcp` | Fast eða sjálfvirkt vistfang |

Bættu `--json` við flestar þeirra fyrir úttak sem skrift getur lesið.

## DNS

Omarchy notar það DNS sem netið þitt afhendir í gegnum DHCP. Þú getur hnekkt því fyrir alla vélina undir _Uppsetning > Netkerfi > DNS_, þar sem Cloudflare og Google eru í eins smellis fjarlægð. Veldu _Sérsniðið_ til að slá inn þína eigin netþjóna.

Úr terminalinu prentar `omarchy dns` núverandi veitu og `omarchy dns Cloudflare` stillir eina.

## Að festa Wi-Fi bandið

Ef beinirinn þinn setur 2.4GHz, 5GHz og 6GHz á sama nafn netsins mun fartölvan þín stundum hanga á því hæga. `omarchy network band` sýnir hvaða bandi þú ert á, og `omarchy network band 5` festir það. Notaðu `auto` til að láta það velja aftur.

Þetta festir bandið frekar en tiltekinn aðgangsstað, svo þú heldur áfram að flakka á milli AP-a eins og venjulega.

## Hversu hratt er það?

_Kveikja > Hraðapróf > Hraðapróf nets_ mælir raunverulegan hraða þinn upp og niður með tveimur mælum. Úr terminalinu er það `omarchy network speedtest down` eða `up`. Það mælir gagnvart eigin þjónustu Omarchy og telur aðeins eigin prófflutninga sína, svo önnur niðurhöl sem keyra á sama tíma geta hægt á niðurstöðunni en bætast ekki við hana. (Það er hraðapróf fyrir disk við hliðina á því í þeirri valmynd, ef þú ert að mæla hinn flöskuhálsinn.)

## Að endurnefna tölvuna þína

Nafn tölvunnar þinnar er það sem aðrar vélar sjá á netinu og í Tailscale. Þú valdir það við uppsetningu, og þú breytir því með _Uppsetning > Netkerfi > Gestgjafanafn_ í Omarchy valmyndinni, eða `omarchy setup hostname workshop` í terminali.

Nafn getur notað stafi, tölustafi og bandstrik, allt að 63 stafi, og má ekki byrja eða enda á bandstriki.

## Eldveggurinn

Eldveggurinn er kveiktur sjálfgefið og lokar fyrir alla umferð inn, með einni undantekningu: port 53317, svo deiling skráa með LocalSend (sjá [GUIs](20-guis.md)) virki beint úr kassanum.

SSH, til að skrá sig inn á þessa vél úr fjarlægð, er slökkt þar til þú kveikir á því með _Uppsetning > Öryggi > SSHD_, sem ræsir þjónustuna, opnar port 22 með hraðatakmörkun gegn þvingunarárásum og heimilar lykil. Docker er líka læst niður, svo gámar geta ekki óvart opnað sig fyrir heiminum. Sjá [öryggi](49-security.md#the-firewall) fyrir alla söguna.

## Tailscale

[Tailscale](https://tailscale.com/) er möskva VPN sem gerir það einfalt og öruggt að ná til allra tölvanna þinna og netþjóna yfir internetið. Settu það upp með _Setja upp > Þjónusta > Tailscale_.

Það gefur þér Tailscale spjald í efri stikunni, sem tengir og aftengir tailnetið þitt (nafn Tailscale á einkanetinu þínu af vélum), skiptir um reikninga og velur útgönguhnút. Bæði þínar eigin vélar og Mullvad svæði birtast á þeim lista.

Spjaldið flettir líka vélunum þínum, og þar býr Taildrop, skráasending Tailscale:

| Lykill | Á valinni vél |
| --- | --- |
| `s` | Senda henni skrár |
| `c` | Afrita IP hennar |
| `n` | Afrita nafn hennar |
| `d` | Afrita fullt DNS nafn hennar |

Samsvarandi í terminali er `omarchy tailscale send <machine> [file...]`. Skrár sem sendar eru til þín lenda sjálfkrafa í `~/Downloads`, og tilkynningin sem tilkynnir komu bíður þar til þú smellir á hana til að opna eða vísar henni frá, svo skrá sem birtist á meðan þú ert fjarverandi er enn þar þegar þú kemur til baka.

Uppsetning þess bætir líka við vefforriti fyrir stjórnborð Tailscale.

## Önnur VPN

Tailscale og NordVPN eru með uppsetningarforrit undir _Setja upp > Þjónusta_ (sjá [viðskiptaforrit og þjónustur](22-commercial-apps-services.md)). Fyrir VPN sem vinnuveitandinn þinn eða veitan þín afhendir þér sem stillingarskrá notar þú NetworkManager beint úr terminalinu. Netkerfissjaldið listar ekki VPN tengingar, svo það að kveikja og slökkva á þeim gerist þar líka.

**WireGuard** þarf ekkert uppsett. Með `.conf` skránni sem þú fékkst:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Tengingin er nefnd eftir skránni. NetworkManager virkjar sjálfvirka tengingu fyrir innfluttu göngin. Fyrir tengingu sem þú vilt ræsa handvirkt skaltu keyra `nmcli connection modify work connection.autoconnect no`. Haltu upprunalegu stillingarskránni einkamálum því hún inniheldur einkalykilinn þinn.

**OpenVPN** þarf fyrst viðbót NetworkManager, sem er ekki foruppsett:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` biður um notandanafn og lykilorð ef VPN-ið vill þau. `nmtui` getur líka kveikt og slökkt á báðum gerðum, undir _Virkja tengingu_.

## Þegar það hættir að virka

Áður en þú endurræsir skaltu reyna að endurræsa viðkomandi hlut einan og sér: _Uppfæra > Vélbúnaður > Wi-Fi_ í Omarchy valmyndinni. Sjá [úrræðaleit](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Til að athuga hvort Wi-Fi og Bluetooth vélbúnaðurinn virki yfirleitt skaltu keyra `omarchy rollcall`. Sjá [virkar allur vélbúnaðurinn minn?](50-troubleshooting.md#is-all-my-hardware-working).
