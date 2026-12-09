# Netkerfi

Til að komast á Wi-Fi skaltu smella á nettáknið í [efri stikunni](09-the-top-bar.md) eða ýta á `Super + Ctrl + N`. Sá gluggi leitar að Wi-Fi netum, sýnir merkjastyrk og tengist. Ethernet þarf ekkert: stingdu því í samband og það virkar.

Ef þú vilt frekar vera í terminalinu gefur `nmtui` þér sömu stjórntæki, og það er líka til `omarchy network` skipanaflokkur, sem fjallað er um [hér fyrir neðan](#networking-from-the-terminal). Á bak við allt saman er NetworkManager, staðlaða netþjónusta Linux.

## Að skrá sig inn á Wi-Fi á hótelum og flugvöllum

Hótel, flugvellir og kaffihús leyfa þér oft að tengjast Wi-Fi neti sínu en loka fyrir internetið þar til þú hefur skráð þig inn eða samþykkt skilmála þeirra á vefsíðu. Omarchy tekur eftir því þegar net gerir þetta.

1. Tengstu við netið eins og venjulega úr netglugganum (`Super + Ctrl + N`).
2. Netið er merkt _Innskráning nauðsynleg_ og glugginn sýnir hnappinn _Skrá inn á netið_. Smelltu á hann.
3. Innskráningarsíða netsins opnast í litlum fljótandi glugga. Skráðu þig inn eða samþykktu skilmálana.
4. Glugginn lokast af sjálfu sér um leið og þú ert á netinu.

Ef þú notar útgönguhnút í [Tailscale](#tailscale) gerir Omarchy hlé á honum á meðan þú skráir þig inn, því ekki er hægt að ná í innskráningarsíðuna gegnum göngin, og kveikir aftur á sama útgönguhnút um leið og þú ert á netinu. Tilkynning lætur þig vita þegar það gerir hvort tveggja.

Ef glugginn segir þess í stað _Takmarkaður internetaðgangur_ hefur netið enga innskráningarsíðu upp á að bjóða. Það er tengt, en internetið á bak við það svarar ekki.

## Að deila Wi-Fi netinu þínu

Í stað þess að lesa langt lykilorð upphátt skaltu keyra _Uppsetning > Netkerfi > QR-kóði_ í Omarchy valmyndinni (`Super + Space`) á meðan þú ert á Wi-Fi. Það setur QR-kóða á skjáinn sem hvaða myndavél síma sem er getur skannað til að tengjast. Þetta er eitt af því sem þú munt nota oftar en þú áttar þig á þegar þú veist að það er til staðar.

Ef þú þarft í raun lykilorðið sjálft prentar `omarchy network password <interface>` það út.

## Wi-Fi í vinnu og háskóla

Fyrir eduroam eða Wi-Fi í vinnunni skaltu fylgja Linux uppsetningarleiðbeiningum stofnunarinnar þinnar. Notaðu tengisniðið sem hún lætur þér í té, eða stilltu auðkenningaraðferðina, treysta vottorðið og nafn netþjónsins sem hún tilgreinir í NetworkManager.

Netgluggi Omarchy og Wi-Fi skipun hans geta búið til PEAP/MSCHAPv2 snið úr notandanafni og lykilfrasa. Hvorugt stillir vottorð netþjónsins, svo tölvan þín getur ekki staðfest að netið tilheyri stofnuninni þinni.

## Falin net

Net sem sendir ekki út nafn sitt verður ekki á listanum, svo þú tengist því með nafni úr terminalinu:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ef beðið er um það skaltu slá inn Wi-Fi lykilorðið. NetworkManager vistar tenginguna fyrir næst.

## Fast IP á Ethernet

Ethernet fær vistfang sitt sjálfkrafa. Ef þú þarft fast vistfang, segjum fyrir netþjón eða net án DHCP, skaltu stilla það úr terminalinu:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` endurheimtir sjálfkrafa vistföng, og `omarchy network ethernet status` sýnir tengihraða og núverandi vistfang. Ef þú stillir DNS með `--dns` heldur þráðtengda sniðið þeirri stillingu. Til að endurheimta sjálfkrafa DNS í öllu kerfinu skaltu velja _Uppsetning > Netkerfi > DNS > DHCP_.

## Netkerfi úr terminalinu

Allt sem netglugginn gerir á sér skipun, sem er líka það sem agentinn þinn notar:

| Skipun | Hvað hún gerir |
| --- | --- |
| `omarchy network wifi status` | Útvarp, tenging, merki, band og IP |
| `omarchy network wifi list --rescan` | Net í grenndinni (`--known` fyrir vistuð net) |
| `omarchy network wifi connect <ssid>` | Tengjast neti |
| `omarchy network wifi disconnect` | Yfirgefa núverandi net |
| `omarchy network wifi forget <ssid>` | Eyða vistuðu neti |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi útvarpið |
| `omarchy network ethernet status` | Þráðtengd viðmót, tengihraði og IP |
| `omarchy network ethernet static`, `dhcp` | Fast eða sjálfkrafa vistfang |

Bættu `--json` við flestar þeirra til að fá úttak sem skrifta getur lesið.

## DNS

Omarchy notar það DNS sem netið þitt afhendir yfir DHCP. Þú getur hnekkt því fyrir alla vélina undir _Uppsetning > Netkerfi > DNS_, þar sem Cloudflare og Google eru í eins smells fjarlægð. Veldu _Sérsniðið_ til að slá inn þína eigin netþjóna.

Úr terminalinu prentar `omarchy dns` núverandi veitu og `omarchy dns Cloudflare` stillir eina.

## Að festa Wi-Fi bandið

Ef beinirinn þinn setur 2.4GHz, 5GHz og 6GHz á sama nafn netsins mun fartölvan þín stundum hanga á því hæga. `omarchy network band` sýnir hvaða bandi þú ert á, og `omarchy network band 5` festir það. Notaðu `auto` til að láta það velja aftur.

Þetta festir bandið frekar en tiltekinn aðgangsstað, svo þú heldur áfram að flakka á milli APs eins og venjulega.

## Hversu hratt er það?

_Ræsa > Hraðapróf > Hraðapróf nets_ mælir raunverulegan hraða þinn upp og niður með tveimur mælum. Úr terminalinu er það `omarchy network speedtest down` eða `up`. Það mælir á móti eigin þjónustu Omarchy og telur aðeins eigin prófflutninga sína, svo önnur niðurhöl sem eru í gangi á sama tíma geta hægt á niðurstöðunni en bætast ekki við hana. (Það er diskahraðapróf við hliðina á því í þeirri valmynd, ef þú ert að mæla hinn flöskuhálsinn.)

## Að endurnefna tölvuna þína

Nafn tölvunnar þinnar er það sem aðrar vélar sjá á netinu og í Tailscale. Þú valdir það við uppsetningu, og þú breytir því með _Uppsetning > Netkerfi > Hostnafn_ í Omarchy valmyndinni, eða `omarchy setup hostname workshop` í terminali.

Nafn getur notað stafi, tölustafi og bandstrik, allt að 63 stafi, og má ekki byrja eða enda á bandstriki.

## Eldveggurinn

Eldveggurinn er sjálfgefið kveiktur og lokar fyrir alla umferð inn, með einni undantekningu: port 53317, svo LocalSend skráadeiling (sjá [GUIs](20-guis.md)) virki beint úr kassanum.

SSH, til að skrá sig inn á þessa vél úr fjarlægð, er slökkt þar til þú kveikir á því með _Uppsetning > Öryggi > SSH > Leyfa SSH-innskráningar_, sem ræsir þjónustuna, opnar port 22 með hraðatakmörkun gegn brute force og veitir lykli heimild. Docker er líka læst niður, svo gámar geti ekki óvart opnað sig fyrir heiminum. Sjá [öryggi](49-security.md#the-firewall) fyrir alla söguna.

## Tailscale

[Tailscale](https://tailscale.com/) er mesh VPN sem gerir það einfalt og öruggt að ná til allra tölva og netþjóna þinna yfir internetið. Settu það upp með _Setja upp > Þjónusta > Tailscale_.

Það gefur þér Tailscale glugga í efri stikunni, sem tengir og aftengir tailnetið þitt (nafn Tailscale yfir einkanet véla þinna), skiptir um reikninga og velur útgönguhnút. Bæði þínar eigin vélar og Mullvad svæði birtast á þeim lista.

Glugginn leyfir þér líka að skoða vélarnar þínar, og þar býr Taildrop, skráasending Tailscale:

| Lykill | Á valinni vél |
| --- | --- |
| `s` | Senda henni skrár |
| `c` | Afrita IP vistfang hennar |
| `n` | Afrita nafn hennar |
| `d` | Afrita fullt DNS nafn hennar |

Samsvarandi í terminalinu er `omarchy tailscale send <machine> [file...]`. Skrár sem þér eru sendar lenda sjálfkrafa í `~/Downloads`, og tilkynningin sem tilkynnir komu bíður þar til þú smellir á hana til að opna eða hafnar henni, svo skrá sem birtist á meðan þú ert fjarverandi er enn þar þegar þú kemur til baka.

Uppsetningin bætir líka við vefforriti fyrir stjórnborð Tailscale.

## Önnur VPN

Tailscale og NordVPN eiga uppsetningarforrit undir _Setja upp > Þjónusta_ (sjá [viðskiptaforrit og þjónustur](22-commercial-apps-services.md)). Fyrir VPN sem vinnuveitandi þinn eða veita afhendir þér sem stillingarskrá notar þú NetworkManager beint úr terminalinu. Netglugginn listar ekki VPN tengingar, svo það að kveikja og slökkva á þeim gerist þar líka.

**WireGuard** þarf ekkert sett upp. Með `.conf` skránni sem þú fékkst:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Tengingin er nefnd eftir skránni. NetworkManager virkjar sjálfkrafa tengingu fyrir innfluttu göngin. Fyrir tengingu sem þú vilt ræsa handvirkt skaltu keyra `nmcli connection modify work connection.autoconnect no`. Geymdu upprunalegu stillingarskrána sem einkamál því hún inniheldur einkalykilinn þinn.

**OpenVPN** þarf fyrst viðbót NetworkManager, sem er ekki fyrirfram uppsett:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` biður um notandanafn og lykilorð ef VPN-ið vill þau. `nmtui` getur líka kveikt og slökkt á báðum gerðum, undir _Virkja tengingu_.

## Þegar það hættir að virka

Áður en þú endurræsir skaltu prófa að endurræsa hlutinn sem veldur vandanum út af fyrir sig: _Uppfæra > Vélbúnaður > Wi-Fi_ í Omarchy valmyndinni. Sjá [bilanaleit](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Til að athuga hvort Wi-Fi og Bluetooth vélbúnaðurinn virki yfirleitt skaltu keyra `omarchy rollcall`. Sjá [virkar allur vélbúnaðurinn minn?](50-troubleshooting.md#is-all-my-hardware-working).
