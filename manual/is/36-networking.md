# Netkerfi

Til að komast á Wi-Fi skaltu smella á netkerfistáknið í [efri stikunni](09-the-top-bar.md) eða ýta á `Super + Ctrl + N`. Það spjald leitar að Wi-Fi netkerfum, sýnir merkisstyrk og tengist. Ethernet þarf ekkert: stingdu því í samband og það virkar.

Ef þú vilt frekar vera í skipanalínunni gefur `nmtui` þér sömu stýringar, og það er líka til `omarchy network` skipanahópur, sem fjallað er um [hér fyrir neðan](#networking-from-the-terminal). Á bak við allt saman er NetworkManager, staðlaða netkerfisþjónustan í Linux.

## Að skrá sig inn á Wi-Fi á hótelum og flugvöllum

Hótel, flugvellir og kaffihús leyfa þér oft að tengjast Wi-Fi netkerfi sínu en loka fyrir internetið þar til þú hefur skráð þig inn eða samþykkt skilmála þeirra á vefsíðu. Omarchy tekur eftir því þegar netkerfi gerir þetta.

1. Tengstu við netkerfið eins og venjulega frá netkerfaspjaldinu (`Super + Ctrl + N`).
2. Netkerfið er merkt _Innskráning nauðsynleg_ og spjaldið sýnir hnappinn _Skrá inn á netkerfi_. Smelltu á hann.
3. Innskráningarsíða netkerfisins opnast í litlum fljótandi glugga. Skráðu þig inn eða samþykktu skilmálana.
4. Glugginn lokast af sjálfu sér þegar þú ert á netinu.

Ef þú notar útgönguhnút í [Tailscale](#tailscale) setur Omarchy hann í hlé á meðan þú skráir þig inn, því ekki er hægt að ná í innskráningarsíðuna í gegnum göngin, og kveikir á sama útgönguhnút aftur þegar þú ert á netinu. Tilkynning lætur þig vita þegar hann gerir hvort tveggja.

Ef spjaldið segir _Takmarkaður internetaðgangur_ í staðinn hefur netkerfið enga innskráningarsíðu fram að færa. Það er tengt, en internetið á bak við það svarar ekki.

## Að deila Wi-Fi netinu þínu

Í stað þess að lesa langt lykilorð upphátt skaltu keyra _Uppsetning > Netkerfi > QR-kóði_ í Omarchy valmyndinni (`Super + Space`) á meðan þú ert á Wi-Fi. Það setur QR-kóða á skjáinn sem myndavél hvaða síma sem er getur skannað til að tengjast. Þetta er eitt af því sem þú notar meira en þú áttar þig á þegar þú veist að það er þarna.

Ef þú þarft í raun lykilorðið sjálft prentar `omarchy network password <interface>` það.

## Wi-Fi í vinnu og háskóla

Fyrir eduroam eða Wi-Fi í vinnunni skaltu fylgja uppsetningarleiðbeiningum stofnunarinnar þinnar fyrir Linux. Notaðu tengisniðið sem hún veitir, eða stilltu auðkenningaraðferðina, treysta vottorðið og netþjónsnafnið sem hún tilgreinir í NetworkManager.

Omarchy netkerfaspjaldið og Wi-Fi skipun þess geta búið til PEAP/MSCHAPv2 snið úr notandanafni og aðgangsorði. Bæði skilja stillingar netþjónsvottorðsins eftir auðar, svo tölvan þín getur ekki staðfest að netkerfið tilheyri stofnuninni þinni.

## Falin netkerfi

Netkerfi sem sendir ekki út nafn sitt verður ekki á listanum, svo þú tengist því með nafni frá skipanalínunni:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ef beðið er um það skaltu slá inn Wi-Fi lykilorðið. NetworkManager vistar tenginguna fyrir næst.

## Föst IP-tala á Ethernet

Ethernet fær vistfang sitt sjálfkrafa. Ef þú þarft fast vistfang, segjum fyrir netþjón eða netkerfi án DHCP, skaltu stilla það frá skipanalínunni:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` endurheimtir sjálfvirka vistfangsgjöf og `omarchy network ethernet status` sýnir tengihraða og núverandi vistfang. Ef þú stillir DNS með `--dns` heldur þráðtengda sniðið þeirri stillingu. Til að endurheimta sjálfvirkt DNS um allt kerfið skaltu velja _Uppsetning > Netkerfi > DNS > DHCP_.

## Netkerfi frá skipanalínunni

Allt sem netkerfaspjaldið gerir hefur skipun, sem er líka það sem umboðsmaðurinn þinn notar:

| Skipun | Hvað hún gerir |
| --- | --- |
| `omarchy network wifi status` | Þráðlaus búnaður, tenging, merki, tíðnisvið og IP |
| `omarchy network wifi list --rescan` | Netkerfi í nágrenninu (`--known` fyrir vistuð netkerfi) |
| `omarchy network wifi connect <ssid>` | Tengjast netkerfi |
| `omarchy network wifi disconnect` | Yfirgefa núverandi netkerfi |
| `omarchy network wifi forget <ssid>` | Eyða vistuðu netkerfi |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi þráðlausi búnaðurinn |
| `omarchy network ethernet status` | Þráðtengd viðmót, tengihraði og IP |
| `omarchy network ethernet static`, `dhcp` | Fast eða sjálfvirkt vistfang |

Bættu `--json` við flestar þeirra fyrir úttak sem forskrift getur lesið.

## DNS

Omarchy notar það DNS sem netkerfið þitt afhendir í gegnum DHCP. Þú getur hnekkt því fyrir alla vélina undir _Uppsetning > Netkerfi > DNS_, þar sem Cloudflare og Google eru í eins smells fjarlægð. Veldu _Sérsniðið_ til að slá inn þína eigin netþjóna.

Frá skipanalínunni prentar `omarchy dns` núverandi veitu og `omarchy dns Cloudflare` stillir eina.

## Að festa Wi-Fi tíðnisviðið

Ef beinirinn þinn setur 2.4GHz, 5GHz og 6GHz á sama netkerfisnafn mun fartölvan þín stundum halda fast í það hæga. `omarchy network band` sýnir hvaða tíðnisviði þú ert á og `omarchy network band 5` festir það. Notaðu `auto` til að leyfa henni að velja aftur.

Þetta festir tíðnisviðið frekar en tiltekinn aðgangsstað, svo þú heldur áfram að flakka á milli AP-a eins og venjulega.

## Hversu hratt er það?

_Kveikja > Hraðapróf > Netkerfi_ mælir raunverulegan hraða þinn upp og niður með pari af mælum. Frá skipanalínunni er það `omarchy network speedtest down` eða `up`. Það mælir gagnvart eigin þjónustu Omarchy og telur aðeins eigin prófflutninga, svo önnur niðurhöl sem eru í gangi á sama tíma geta hægt á niðurstöðunni en bætast ekki við hana. (Það er diskahraðapróf við hliðina á því í þeirri valmynd, ef þú ert að mæla hinn flöskuhálsinn.)

## Að endurnefna tölvuna þína

Nafn tölvunnar þinnar er það sem aðrar vélar sjá á netkerfinu og í Tailscale. Þú valdir það við uppsetningu og þú breytir því með _Uppsetning > Netkerfi > Vélarnafn_ í Omarchy valmyndinni, eða `omarchy setup hostname workshop` í skipanalínu.

Nafn getur notað stafi, tölustafi og bandstrik, allt að 63 stafi, og getur ekki byrjað eða endað á bandstriki.

## Eldveggurinn

Eldveggurinn er kveiktur sjálfgefið og lokar fyrir alla umferð inn, með einni undantekningu: gátt 53317, svo LocalSend skráadeiling (sjá [grafísk viðmót](20-guis.md)) virkar strax úr kassanum.

SSH, til að skrá sig inn á þessa vél úr fjarlægð, er slökkt þar til þú kveikir á því með _Uppsetning > Öryggi > SSH > Leyfa innskráningar_, sem ræsir þjónustuna, opnar gátt 22 með hraðatakmörkun gegn brute force og heimilar lykil. Docker er líka læst niður, svo gámar geta ekki óvart opnað sig fyrir heiminum. Sjá [öryggi](49-security.md#the-firewall) fyrir alla söguna.

## Tailscale

[Tailscale](https://tailscale.com/) er mesh VPN sem gerir það einfalt og öruggt að ná í allar tölvur þínar og netþjóna yfir internetið. Settu það upp með _Setja inn > Þjónusta > Tailscale_.

Það gefur þér Tailscale spjald í efri stikunni, sem tengir og aftengir tailnet-ið þitt (nafn Tailscale á einkanetkerfi vélanna þinna), skiptir um reikninga og velur útgönguhnút. Bæði þínar eigin vélar og Mullvad svæði birtast á þeim lista.

Spjaldið vafrar líka um vélarnar þínar, og þar býr Taildrop, skráasending Tailscale:

| Lykill | Á valinni vél |
| --- | --- |
| `s` | Senda henni skrár |
| `c` | Afrita IP-tölu hennar |
| `n` | Afrita nafn hennar |
| `d` | Afrita fullt DNS-nafn hennar |

Samsvarandi skipun í skipanalínunni er `omarchy tailscale send <machine> [file...]`. Skrár sem þér eru sendar lenda í `~/Downloads` sjálfkrafa, og tilkynningin sem tilkynnir komu bíður þar til þú smellir á hana til að opna eða vísar henni frá, svo skrá sem birtist á meðan þú ert í burtu er enn þar þegar þú kemur til baka.

Uppsetningin bætir líka við vefforriti fyrir stjórnborð Tailscale.

### Að ná í annað tailnet

Tailscale er á einu tailnet-i í einu, svo að ná í vinnuvélar frá heimatailnet-inu þínu þýðir að skipta fram og til baka. Brú bjargar þér frá því. Veldu hina tenginguna í Tailscale spjaldinu og ýttu á `b` (eða brúarhnappinn hennar), skráðu þig inn á hana í vafranum, og vélar hennar svara yfir ssh á `<machine>.<tailnet>.local` á meðan Tailscale er þar sem það er:

```
ssh server.example.com.local
```

Það nær yfir allt sem fer í gegnum ssh, eins og git, rsync, scp og fjarlægar skipanalínur. Git fjargeymslur eins og `https://server.example.com/app.git` virka líka, á staðlaðri gátt. Vefsíður þess opnast í Chromium, Chrome og Brave undir eigin nöfnum, eins og `https://server.example.com` eða `ts.net` nafn vélarinnar, þegar vafrinn endurræsir eftir brúun, sem Omarchy býðst til að gera fyrir þig. Á meðan brúin er niðri tengjast þær síður beint, svo þær opnast enn þegar Tailscale sjálft er á því tailnet-i. Brúin birtist í hinu tailnet-inu sem vél út af fyrir sig, nefnd eftir þessari með `-bridge` á endanum, og hún ræsir aftur við hverja innskráningu þar til þú ýtir á `b` einu sinni enn. Það skráir hana út, sem skilur hana eftir á vélalista hins tailnet-sins sem ótengda þar til einhver fjarlægir hana í stjórnborðinu. Vélar hennar birtast líka undir Vélar í spjaldinu, undir nafninu sem ssh nær í þær á, og Taildrop virkar með þínum eigin tækjum þar í báðar áttir: sendu þeim skrár frá spjaldinu, og það sem þau senda brúnni lendir í `~/Downloads` eins og allt annað. Samsvarandi skipun í skipanalínunni er `omarchy tailscale bridge add|remove|list`.

## Önnur VPN

Tailscale og NordVPN eru með uppsetningarforrit undir _Setja inn > Þjónusta_ (sjá [viðskiptaforrit og þjónustur](22-commercial-apps-services.md)). Fyrir VPN sem vinnuveitandinn þinn eða veitan afhendir þér sem stillingarskrá notar þú NetworkManager beint frá skipanalínunni. Netkerfaspjaldið listar ekki VPN tengingar, svo það að kveikja og slökkva á þeim gerist þar líka.

**WireGuard** þarf ekkert uppsett. Með `.conf` skránni sem þú fékkst:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Tengingin er nefnd eftir skránni. NetworkManager virkjar sjálfvirka tengingu fyrir innfluttu göngin. Fyrir tengingu sem þú vilt ræsa handvirkt skaltu keyra `nmcli connection modify work connection.autoconnect no`. Geymdu upprunalegu stillingarskrána sem einkamál því hún inniheldur einkalykilinn þinn.

**OpenVPN** þarf fyrst viðbót NetworkManager, sem er ekki fyrirfram uppsett:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` biður um notandanafn og lykilorð ef VPN-ið vill þau. `nmtui` getur líka kveikt og slökkt á báðum gerðum, undir _Virkja tengingu_.

## Þegar það hættir að virka

Áður en þú endurræsir skaltu reyna að endurræsa viðkomandi hluta út af fyrir sig: _Uppfærsla > Vélbúnaður > Wi-Fi_ í Omarchy valmyndinni. Sjá [úrræðaleit](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Til að athuga hvort Wi-Fi og Bluetooth vélbúnaðurinn virkar yfirleitt skaltu keyra `omarchy rollcall`. Sjá [virkar allur vélbúnaðurinn minn?](50-troubleshooting.md#is-all-my-hardware-working).
