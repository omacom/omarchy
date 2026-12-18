# Mrežno povezivanje

Da biste se spojili na Wi-Fi, kliknite ikonu mreže u [gornjoj traci](09-the-top-bar.md) ili pritisnite `Super + Ctrl + N`. Taj panel traži Wi-Fi mreže, prikazuje jačinu signala i povezuje vas. Za Ethernet ne treba baš ništa: uključite kabel i sve radi.

Ako radije ostajete u terminalu, `nmtui` vam daje iste kontrole, a postoji i skupina naredbi `omarchy network`, obrađena [u nastavku](#networking-from-the-terminal). Iza svega stoji NetworkManager, standardna Linuxova usluga za mrežno povezivanje.

## Prijava na Wi-Fi u hotelima i zračnim lukama

Hoteli, zračne luke i kafići često vam dopuštaju da se pridružite njihovoj Wi-Fi mreži, ali blokiraju internet dok se ne prijavite ili ne prihvatite njihove uvjete na web-stranici. Omarchy primjećuje kad mreža to radi.

1. Povežite se na mrežu kao i obično iz mrežnog panela (`Super + Ctrl + N`).
2. Mreža je označena kao _Potrebna je prijava_, a panel prikazuje gumb _Prijava na mrežu_. Kliknite ga.
3. Stranica za prijavu na mrežu otvara se u malom plutajućem prozoru. Prijavite se ili prihvatite uvjete.
4. Prozor se sam zatvara čim ste na mreži.

Ako koristite izlazni čvor [Tailscalea](#tailscale), Omarchy ga pauzira dok se prijavljujete, jer se do stranice za prijavu ne može doći kroz tunel, i ponovno uključuje isti izlazni čvor čim ste na mreži. Obavijest vam javlja kad učini oboje.

Ako panel umjesto toga kaže _Ograničen pristup internetu_, mreža nema stranicu za prijavu koju bi ponudila. Povezana je, ali internet iza nje ne odgovara.

## Dijeljenje vaše Wi-Fi mreže

Umjesto da naglas čitate dugu lozinku, pokrenite _Setup > Network > QR Code_ u izborniku Omarchy (`Super + Space`) dok ste na Wi-Fi mreži. To na zaslon stavlja QR kod koji svaka kamera telefona može skenirati za pridruživanje. To je jedna od onih stvari koje ćete koristiti češće nego što biste očekivali kad jednom znate da je tu.

Ako vam zapravo treba sama lozinka, `omarchy network password <interface>` je ispisuje.

## Wi-Fi na poslu i na sveučilištu

Za eduroam ili poslovni Wi-Fi slijedite upute svoje institucije za postavljanje na Linuxu. Upotrijebite profil veze koji ona pruža ili konfigurirajte način provjere autentičnosti, pouzdani certifikat i naziv poslužitelja koje navodi u NetworkManageru.

Omarchyjev mrežni panel i njegova Wi-Fi naredba mogu stvoriti PEAP/MSCHAPv2 profil od korisničkog imena i lozinke. Oboje ostavlja postavke certifikata poslužitelja praznima, pa vaše računalo ne može provjeriti pripada li mreža vašoj instituciji.

## Skrivene mreže

Mreža koja ne emitira svoje ime neće biti na popisu, pa joj se pridružujete po imenu iz terminala:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ako se to zatraži, unesite lozinku za Wi-Fi. NetworkManager sprema vezu za sljedeći put.

## Statička IP adresa na Ethernetu

Ethernet svoju adresu dobiva automatski. Ako vam treba fiksna, recimo za poslužitelj ili za mrežu bez DHCP-a, postavite je iz terminala:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` vraća automatsko adresiranje, a `omarchy network ethernet status` prikazuje brzinu veze i trenutačnu adresu. Ako postavite DNS s `--dns`, žični profil zadržava tu postavku. Da biste vratili automatski DNS na cijelom sustavu, odaberite _Setup > Network > DNS > DHCP_.

## Mrežno povezivanje iz terminala

Sve što mrežni panel radi ima naredbu, a to je i ono što vaš agent koristi:

| Command | What it does |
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

Omarchy koristi onaj DNS koji vam mreža dodijeli preko DHCP-a. To možete zaobići za cijelo računalo pod _Setup > Network > DNS_, gdje su Cloudflare i Google udaljeni jedan klik. Odaberite _Custom_ da biste upisali vlastite poslužitelje.

Iz terminala `omarchy dns` ispisuje trenutačnog pružatelja, a `omarchy dns Cloudflare` postavlja jednoga.

## Fiksiranje Wi-Fi pojasa

Ako vaš usmjerivač stavi 2.4GHz, 5GHz i 6GHz pod isto ime mreže, vaše će se prijenosno računalo ponekad držati onoga sporoga. `omarchy network band` pokazuje na kojem ste pojasu, a `omarchy network band 5` ga fiksira. Upotrijebite `auto` da mu dopustite da ponovno bira.

Time se fiksira pojas, a ne određena pristupna točka, pa i dalje normalno lutete između AP-ova.

## Koliko je brza?

_Trigger > Speed Test > Network Speed Test_ mjeri vašu stvarnu brzinu preuzimanja i slanja parom brojčanika. Iz terminala to je `omarchy network speedtest down` ili `up`. Mjeri prema Omarchyjevoj vlastitoj usluzi i broji samo vlastite testne prijenose, pa ga druga preuzimanja koja se istodobno odvijaju mogu usporiti, ali mu se ne pribrajaju. (U tom izborniku odmah do njega stoji i test brzine diska, ako mjerite ono drugo usko grlo.)

## Preimenovanje računala

Ime vašeg računala ono je što drugi strojevi vide na mreži i u Tailscaleu. Odabrali ste ga tijekom postavljanja, a mijenjate ga s _Setup > Network > Hostname_ u izborniku Omarchy ili s `omarchy setup hostname workshop` u terminalu.

Ime može koristiti slova, brojeve i crtice, do 63 znaka, i ne može počinjati ni završavati crticom.

## Vatrozid

Vatrozid je uključen prema zadanim postavkama i blokira sav dolazni promet, uz jednu iznimku: port 53317, pa dijeljenje datoteka putem LocalSenda (pogledajte [GUIs](20-guis.md)) radi odmah po instalaciji.

SSH, za udaljenu prijavu na ovo računalo, isključen je dok ga ne uključite s _Setup > Security > SSH > Allow SSH Logins_, što pokreće uslugu, otvara port 22 s ograničenjem brzine protiv napada grubom silom i autorizira ključ. I Docker je zaključan, pa se spremnici ne mogu slučajno izložiti svijetu. Pogledajte [security](49-security.md#the-firewall) za cijelu priču.

## Tailscale

[Tailscale](https://tailscale.com/) je mesh VPN koji čini dosezanje svih vaših računala i poslužitelja preko interneta jednostavnim i sigurnim. Instalirajte ga s _Install > Service > Tailscale_.

To vam daje Tailscale panel u gornjoj traci, koji povezuje i odspaja vaš tailnet (Tailscaleov naziv za vašu privatnu mrežu strojeva), mijenja račune i bira izlazni čvor. U tom se popisu pojavljuju i vaši vlastiti strojevi i Mullvadove regije.

Panel također pregledava vaše strojeve, i tu živi Taildrop, Tailscaleovo slanje datoteka:

| Key | On the selected machine |
| --- | --- |
| `s` | Pošaljite mu datoteke |
| `c` | Kopirajte njegov IP |
| `n` | Kopirajte njegovo ime |
| `d` | Kopirajte njegovo puno DNS ime |

Ekvivalent u terminalu je `omarchy tailscale send <machine> [file...]`. Datoteke poslane vama automatski slijeću u `~/Downloads`, a obavijest koja najavljuje dolazak čeka dok je ne kliknete da je otvorite ili ne odbacite, pa je datoteka koja stigne dok vas nema i dalje tu kad se vratite.

Instaliranje dodaje i web-aplikaciju za administratorsku konzolu Tailscalea.

### Dosezanje drugog tailneta

Tailscale je odjednom na jednom tailnetu, pa dosezanje poslovnih strojeva s kućnog tailneta znači prebacivanje naprijed-natrag. Most vas toga spašava. Odaberite drugu vezu u Tailscale panelu i pritisnite `b` (ili njegov gumb za most), prijavite se na nju u pregledniku, i njezini strojevi odgovaraju preko ssh na `<machine>.<tailnet>.local` dok Tailscale ostaje gdje jest:

```
ssh server.example.com.local
```

To pokriva sve što ide kroz ssh, poput gita, rsynca, scp-a i udaljenih terminala. Njegove web-stranice otvaraju se u Chromiumu, Chromeu i Braveu pod vlastitim imenima, poput `https://server.example.com` ili `ts.net` imena stroja, čim se preglednik ponovno pokrene nakon premošćivanja, što vam Omarchy ponudi učiniti za vas. Dok je most isključen, te se stranice povezuju izravno, pa se i dalje otvaraju kad je sam Tailscale na tom tailnetu. Most se u drugom tailnetu pojavljuje kao vlastiti stroj, nazvan prema ovom vašem s `-bridge` na kraju, i ponovno se pokreće pri svakoj prijavi dok još jednom ne pritisnete `b`. Time se odjavljuje, što ga u popisu strojeva drugog tailneta ostavlja kao izvanmrežnog dok ga netko ne ukloni u administratorskoj konzoli. Njegovi se strojevi također pojavljuju pod Machines u panelu, pod imenom pod kojim ih ssh doseže, a Taildrop ondje radi s vašim vlastitim uređajima u oba smjera: šaljite im datoteke s panela, a ono što oni pošalju mostu slijeće u `~/Downloads` kao i sve ostalo. Ekvivalent u terminalu je `omarchy tailscale bridge add|remove|list`.

## Ostali VPN-ovi

Tailscale i NordVPN imaju programe za instalaciju pod _Install > Service_ (pogledajte [commercial apps and services](22-commercial-apps-services.md)). Za VPN koji vam poslodavac ili pružatelj usluge preda kao konfiguracijsku datoteku, NetworkManager koristite izravno iz terminala. Mrežni panel ne navodi VPN veze, pa se i njihovo uključivanje i isključivanje ondje obavlja.

**WireGuard** ne treba ništa instalirano. S `.conf` datotekom koju ste dobili:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Veza je nazvana prema datoteci. NetworkManager omogućuje automatsko povezivanje za uvezeni tunel. Za vezu koju želite pokretati ručno, pokrenite `nmcli connection modify work connection.autoconnect no`. Izvornu konfiguracijsku datoteku držite privatnom jer sadrži vaš privatni ključ.

**OpenVPN** prvo treba dodatak za NetworkManager, koji nije predinstaliran:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` traži korisničko ime i lozinku ako ih VPN želi. `nmtui` može uključiti i isključiti bilo koju od te dvije vrste također, pod _Activate a connection_.

## Kad prestane raditi

Prije ponovnog pokretanja računala pokušajte ponovno pokrenuti samo onaj dio koji radi probleme: _Update > Hardware > Wi-Fi_ u izborniku Omarchy. Pogledajte [troubleshooting](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Da biste provjerili radi li Wi-Fi i Bluetooth hardver uopće, pokrenite `omarchy rollcall`. Pogledajte [is all my hardware working?](50-troubleshooting.md#is-all-my-hardware-working).
