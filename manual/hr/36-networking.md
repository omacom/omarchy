# Mrežno povezivanje

Za povezivanje na Wi-Fi kliknite ikonu mreže u [gornjoj traci](09-the-top-bar.md) ili pritisnite `Super + Ctrl + N`. Ta ploča traži Wi-Fi mreže, prikazuje jačinu signala i povezuje se. Za Ethernet ne treba ništa: uključite ga i radi.

Ako radije ostajete u terminalu, `nmtui` vam daje iste kontrole, a postoji i skupina naredbi `omarchy network`, opisana [ispod](#networking-from-the-terminal). Iza svega stoji NetworkManager, standardna Linux usluga za mrežno povezivanje.

## Prijava na Wi-Fi u hotelima i zračnim lukama

Hoteli, zračne luke i kafići često vam dopuštaju da se pridružite njihovu Wi-Fi-ju, ali blokiraju internet dok se ne prijavite ili ne prihvatite njihove uvjete na web stranici. Omarchy primjećuje kada mreža to radi.

1. Povežite se na mrežu kao i obično s mrežne ploče (`Super + Ctrl + N`).
2. Mreža je označena kao _Potrebna je prijava_, a ploča prikazuje gumb _Prijava na mrežu_. Kliknite ga.
3. Stranica za prijavu na mrežu otvara se u malom plutajućem prozoru. Prijavite se ili prihvatite uvjete.
4. Prozor se sam zatvara čim budete na mreži.

Ako koristite izlazni čvor servisa [Tailscale](#tailscale), Omarchy će ga pauzirati dok se prijavljujete jer se stranici za prijavu ne može pristupiti kroz tunel, a isti će izlazni čvor ponovno uključiti čim budete na mreži. Obavijest će vam reći kada učini oboje.

Ako ploča umjesto toga kaže _Ograničen pristup internetu_, mreža nema stranicu za prijavu koju bi ponudila. Povezana je, ali internet iza nje ne odgovara.

## Dijeljenje vašeg Wi-Fi-ja

Umjesto da dugu lozinku čitate naglas, pokrenite _Postavke > Mreža > QR kod_ u izborniku Omarchy (`Super + Space`) dok ste na Wi-Fi-ju. To će na zaslon staviti QR kod koji može skenirati bilo koja kamera telefona kako bi se pridružila. To je jedna od onih stvari koje ćete koristiti češće nego što biste očekivali kada znate da je tu.

Ako vam zapravo treba sama lozinka, `omarchy network password <interface>` će je ispisati.

## Wi-Fi na poslu i na sveučilištu

Za eduroam ili poslovni Wi-Fi slijedite upute svoje institucije za postavljanje na Linuxu. Upotrijebite profil veze koji ona pruža ili u NetworkManageru konfigurirajte način autentifikacije, pouzdani certifikat i naziv poslužitelja koje ona navodi.

Mrežna ploča sustava Omarchy i njegova naredba za Wi-Fi mogu stvoriti profil PEAP/MSCHAPv2 na temelju korisničkog imena i lozinke. Obje ostavljaju postavke certifikata poslužitelja praznima, pa vaše računalo ne može provjeriti pripada li mreža vašoj instituciji.

## Skrivene mreže

Mreža koja ne emitira svoje ime neće biti na popisu, pa joj se pridružujete prema imenu iz terminala:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ako se to od vas zatraži, unesite lozinku za Wi-Fi. NetworkManager sprema vezu za sljedeći put.

## Statična IP adresa na Ethernetu

Ethernet svoju adresu dobiva automatski. Ako vam treba fiksna, recimo za poslužitelj ili za mrežu bez DHCP-a, postavite je iz terminala:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` vraća automatsko adresiranje, a `omarchy network ethernet status` prikazuje brzinu veze i trenutačnu adresu. Ako DNS postavite pomoću `--dns`, žični profil zadržava tu postavku. Za vraćanje automatskog DNS-a u cijelom sustavu odaberite _Postavke > Mreža > DNS > DHCP_.

## Mrežno povezivanje iz terminala

Sve što radi mrežna ploča ima naredbu, a to je i ono što koristi vaš agent:

| Naredba | Što radi |
| --- | --- |
| `omarchy network wifi status` | Radio, veza, signal, pojas i IP |
| `omarchy network wifi list --rescan` | Mreže u blizini (`--known` za spremljene) |
| `omarchy network wifi connect <ssid>` | Pridruživanje mreži |
| `omarchy network wifi disconnect` | Napuštanje trenutačne mreže |
| `omarchy network wifi forget <ssid>` | Brisanje spremljene mreže |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi radio |
| `omarchy network ethernet status` | Žična sučelja, brzina veze i IP |
| `omarchy network ethernet static`, `dhcp` | Fiksna ili automatska adresa |

Većini njih dodajte `--json` za izlaz koji skripta može pročitati.

## DNS

Omarchy koristi onaj DNS koji vam mreža dodijeli putem DHCP-a. To možete zaobići za cijelo računalo pod _Postavke > Mreža > DNS_, gdje su Cloudflare i Google udaljeni jedan klik. Odaberite _Prilagođeno_ kako biste upisali vlastite poslužitelje.

Iz terminala `omarchy dns` ispisuje trenutačnog pružatelja, a `omarchy dns Cloudflare` postavlja jednoga.

## Fiksiranje pojasa Wi-Fi-ja

Ako vaš usmjerivač stavlja 2.4GHz, 5GHz i 6GHz pod isto ime mreže, vaše će se prijenosno računalo ponekad držati onoga sporog. `omarchy network band` prikazuje na kojem ste pojasu, a `omarchy network band 5` ga fiksira. Upotrijebite `auto` kako biste mu ponovno dopustili da bira.

Time se fiksira pojas, a ne određena pristupna točka, pa se i dalje normalno krećete između AP-ova.

## Koliko je brzo?

_Okidač > Test brzine > Mreža_ mjeri vašu stvarnu brzinu preuzimanja i slanja pomoću para brojčanika. Iz terminala je to `omarchy network speedtest down` ili `up`. Mjeri prema vlastitoj usluzi sustava Omarchy i broji samo vlastite testne prijenose, pa druga preuzimanja koja se odvijaju u isto vrijeme mogu usporiti rezultat, ali mu se ne pribrajaju. (U tom izborniku odmah pokraj njega nalazi se i test brzine diska, ako testirate ono drugo usko grlo.)

## Preimenovanje računala

Ime vašeg računala ono je što drugi strojevi vide na mreži i u servisu Tailscale. Odabrali ste ga tijekom postavljanja, a mijenjate ga pomoću _Postavke > Mreža > Naziv računala_ u izborniku Omarchy ili pomoću `omarchy setup hostname workshop` u terminalu.

Ime može koristiti slova, brojeve i crtice, do 63 znaka, i ne može počinjati ni završavati crticom.

## Vatrozid

Vatrozid je prema zadanim postavkama uključen i blokira sav dolazni promet, uz jednu iznimku: priključak 53317, kako bi dijeljenje datoteka putem aplikacije LocalSend (pogledajte [GUI-je](20-guis.md)) radilo odmah po instalaciji.

SSH, za udaljenu prijavu na ovaj stroj, isključen je dok ga ne uključite pomoću _Postavke > Sigurnost > SSH > Dopusti prijave_, što pokreće uslugu, otvara priključak 22 uz ograničenje brzine protiv napada grubom silom i autorizira ključ. I Docker je zaključan, pa se spremnici ne mogu slučajno izložiti svijetu. Cijelu priču pogledajte u odjeljku [sigurnost](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) je mesh VPN koji dosezanje svih vaših računala i poslužitelja putem interneta čini jednostavnim i sigurnim. Instalirajte ga pomoću _Instalacija > Usluga > Tailscale_.

To vam daje ploču Tailscale u gornjoj traci, koja povezuje i odspaja vaš tailnet (naziv servisa Tailscale za vašu privatnu mrežu strojeva), prebacuje račune i bira izlazni čvor. Na tom popisu pojavljuju se i vaši vlastiti strojevi i regije servisa Mullvad.

Ploča također pregledava vaše strojeve, a tu se nalazi i Taildrop, slanje datoteka servisa Tailscale:

| Tipka | Na odabranom stroju |
| --- | --- |
| `s` | Slanje datoteka na njega |
| `c` | Kopiranje njegove IP adrese |
| `n` | Kopiranje njegova imena |
| `d` | Kopiranje njegova punog DNS naziva |

Ekvivalent u terminalu je `omarchy tailscale send <machine> [file...]`. Datoteke poslane vama automatski završavaju u `~/Downloads`, a obavijest koja najavljuje dolazak čeka dok je ne kliknete da biste je otvorili ili je ne odbacite, pa je datoteka koja stigne dok ste odsutni i dalje tamo kada se vratite.

Njegova instalacija dodaje i web aplikaciju za administratorsku konzolu servisa Tailscale.

### Dosezanje drugog tailneta

Tailscale je istodobno na jednom tailnetu, pa dosezanje poslovnih strojeva s vašeg kućnog tailneta znači prebacivanje naprijed-natrag. Most vas toga štedi. Odaberite drugu vezu na ploči Tailscale i pritisnite `b` (ili njegov gumb za most), prijavite se na nju u pregledniku, a njezini strojevi odgovaraju putem ssh-a na `<machine>.<tailnet>.local` dok Tailscale ostaje gdje jest:

```
ssh server.example.com.local
```

To pokriva sve što ide kroz ssh, kao što su git, rsync, scp i udaljeni terminali. Udaljeni Git repozitoriji poput `https://server.example.com/app.git` također rade, na standardnom priključku. Njegove web stranice otvaraju se u preglednicima Chromium, Chrome i Brave pod vlastitim imenima, poput `https://server.example.com` ili imena `ts.net` stroja, kada se preglednik ponovno pokrene nakon premošćivanja, što Omarchy nudi učiniti za vas. Dok je most isključen, te se stranice povezuju izravno, pa se i dalje otvaraju kada je sam Tailscale na tom tailnetu. Most se u drugom tailnetu pojavljuje kao vlastiti stroj, nazvan prema ovome uz `-bridge` na kraju, i ponovno se pokreće pri svakoj prijavi dok ponovno ne pritisnete `b`. Time ga odjavljujete, što ga u popisu strojeva drugog tailneta ostavlja kao izvanmrežnog dok ga netko ne ukloni u administratorskoj konzoli. Njegovi strojevi također se pojavljuju pod Strojevi na ploči, pod imenom na kojem ih ssh doseže, a Taildrop tamo radi s vašim vlastitim uređajima u oba smjera: šaljite im datoteke s ploče, a ono što oni pošalju mostu završava u `~/Downloads` kao i sve ostalo. Ekvivalent u terminalu je `omarchy tailscale bridge add|remove|list`.

## Ostali VPN-ovi

Tailscale i NordVPN imaju instalacijske programe pod _Instalacija > Usluga_ (pogledajte [komercijalne aplikacije i usluge](22-commercial-apps-services.md)). Za VPN koji vam poslodavac ili pružatelj usluge preda kao konfiguracijsku datoteku, NetworkManager koristite izravno iz terminala. Mrežna ploča ne navodi VPN veze, pa se i njihovo uključivanje i isključivanje tamo obavlja.

**WireGuard** ne treba ništa instalirati. S datotekom `.conf` koju ste dobili:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Veza je nazvana prema datoteci. NetworkManager omogućuje automatsko povezivanje za uvezeni tunel. Za vezu koju želite pokrenuti ručno, pokrenite `nmcli connection modify work connection.autoconnect no`. Izvornu konfiguracijsku datoteku držite privatnom jer sadrži vaš privatni ključ.

**OpenVPN** prvo treba dodatak za NetworkManager, koji nije unaprijed instaliran:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` traži korisničko ime i lozinku ako ih VPN želi. I `nmtui` može uključiti i isključiti obje vrste, pod _Aktiviraj vezu_.

## Kada prestane raditi

Prije ponovnog pokretanja pokušajte ponovno pokrenuti samo dio koji stvara probleme: _Ažuriranje > Hardver > Wi-Fi_ u izborniku Omarchy. Pogledajte [rješavanje problema](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Kako biste provjerili radi li hardver za Wi-Fi i Bluetooth uopće, pokrenite `omarchy rollcall`. Pogledajte [radi li sav moj hardver?](50-troubleshooting.md#is-all-my-hardware-working).
