# Umrežavanje

Za spajanje na Wi-Fi kliknite ikonu mreže u [gornjoj traci](09-the-top-bar.md) ili pritisnite `Super + Ctrl + N`. Ta ploča traži Wi-Fi mreže, prikazuje jačinu signala i povezuje se. Za Ethernet ne treba baš ništa: uključite ga i radi.

Ako radije ostajete u terminalu, `nmtui` vam daje iste kontrole, a postoji i skupina naredbi `omarchy network`, opisana [u nastavku](#networking-from-the-terminal). Iza svega stoji NetworkManager, standardna Linuxova usluga za umrežavanje.

## Prijava na Wi-Fi u hotelima i zračnim lukama

Hoteli, zračne luke i kafići često vam dopuštaju spajanje na njihov Wi-Fi, ali blokiraju internet dok se ne prijavite ili ne prihvatite njihove uvjete na web-stranici. Omarchy primjećuje kada mreža to radi.

1. Povežite se na mrežu kao i obično iz mrežne ploče (`Super + Ctrl + N`).
2. Mreža je označena kao _Potrebna je prijava_, a ploča prikazuje gumb _Prijava u mrežu_. Kliknite ga.
3. Stranica za prijavu u mrežu otvara se u malom plutajućem prozoru. Prijavite se ili prihvatite uvjete.
4. Prozor se sam zatvara čim budete na mreži.

Ako koristite izlazni čvor usluge [Tailscale](#tailscale), Omarchy ga pauzira dok se prijavljujete, jer se stranica za prijavu ne može dohvatiti kroz tunel, i ponovno uključuje isti izlazni čvor čim budete na mreži. Obavijest vam govori kada učini oboje.

Ako ploča umjesto toga kaže _Ograničen pristup internetu_, mreža nema stranicu za prijavu koju bi ponudila. Povezana je, ali internet iza nje ne odgovara.

## Dijeljenje vaše Wi-Fi mreže

Umjesto da naglas čitate dugu lozinku, pokrenite _Postavljanje > Mreža > QR Code_ u izborniku Omarchy (`Super + Space`) dok ste na Wi-Fi mreži. To na zaslon stavlja QR kod koji svaka kamera telefona može skenirati za spajanje. To je jedna od onih stvari koje ćete koristiti češće nego što biste očekivali kad jednom znate da je tu.

Ako vam zapravo treba sama lozinka, `omarchy network password <interface>` je ispisuje.

## Wi-Fi na poslu i sveučilištu

Za eduroam ili poslovni Wi-Fi slijedite Linuxove upute za postavljanje svoje ustanove. Koristite profil veze koji ona nudi ili konfigurirajte način autentifikacije, pouzdani certifikat i naziv poslužitelja koje navodi u NetworkManageru.

Mrežna ploča Omarchyja i njegova naredba za Wi-Fi mogu stvoriti profil PEAP/MSCHAPv2 od korisničkog imena i pristupne fraze. Obje ostavljaju postavke certifikata poslužitelja praznima, pa vaše računalo ne može provjeriti pripada li mreža vašoj ustanovi.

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

`omarchy network ethernet dhcp` vraća automatsko adresiranje, a `omarchy network ethernet status` prikazuje brzinu veze i trenutačnu adresu. Ako postavite DNS s `--dns`, ožičeni profil zadržava tu postavku. Za vraćanje automatskog DNS-a u cijelom sustavu odaberite _Postavljanje > Mreža > DNS > DHCP_.

## Umrežavanje iz terminala

Sve što mrežna ploča radi ima naredbu, a to koristi i vaš agent:

| Naredba | Što radi |
| --- | --- |
| `omarchy network wifi status` | Bežični radio, veza, signal, pojas i IP |
| `omarchy network wifi list --rescan` | Obližnje mreže (`--known` za spremljene) |
| `omarchy network wifi connect <ssid>` | Spajanje na mrežu |
| `omarchy network wifi disconnect` | Napuštanje trenutačne mreže |
| `omarchy network wifi forget <ssid>` | Brisanje spremljene mreže |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi radio |
| `omarchy network ethernet status` | Žičana sučelja, brzina veze i IP |
| `omarchy network ethernet static`, `dhcp` | Fiksna ili automatska adresa |

Dodajte `--json` većini njih za izlaz koji skripta može čitati.

## DNS

Omarchy koristi bilo koji DNS koji mu vaša mreža dodijeli putem DHCP-a. To možete zaobići za cijeli stroj pod _Postavljanje > Mreža > DNS_, gdje su Cloudflare i Google udaljeni jednim klikom. Odaberite _Prilagođeno_ da biste upisali vlastite poslužitelje.

Iz terminala `omarchy dns` ispisuje trenutačnog davatelja, a `omarchy dns Cloudflare` postavlja jednoga.

## Fiksiranje Wi-Fi pojasa

Ako vaš usmjerivač 2.4GHz, 5GHz i 6GHz stavlja pod isti naziv mreže, vaše će se prijenosno računalo ponekad držati sporoga. `omarchy network band` pokazuje u kojem ste pojasu, a `omarchy network band 5` ga fiksira. Koristite `auto` da biste mu ponovno dopustili da sam bira.

Time se fiksira pojas, a ne određena pristupna točka, pa se i dalje normalno krećete između AP-ova.

## Koliko je brz?

_Pokretač > Test brzine > Test brzine mreže_ mjeri vašu stvarnu brzinu preuzimanja i slanja pomoću para mjerača. Iz terminala je to `omarchy network speedtest down` ili `up`. Mjeri prema vlastitoj usluzi Omarchyja i broji samo vlastite testne prijenose, pa ga druga preuzimanja koja se odvijaju istodobno mogu usporiti, ali se ne dodaju rezultatu. (U tom se izborniku odmah pokraj njega nalazi test brzine diska, ako testirate drugo usko grlo.)

## Preimenovanje računala

Ime vašeg računala ono je što drugi strojevi vide na mreži i u Tailscaleu. Odabrali ste ga tijekom postavljanja, a mijenjate ga putem _Postavljanje > Mreža > Naziv računala_ u izborniku Omarchy ili naredbom `omarchy setup hostname workshop` u terminalu.

Ime može koristiti slova, brojke i crtice, do 63 znaka, i ne može počinjati ni završavati crticom.

## Vatrozid

Vatrozid je prema zadanim postavkama uključen i blokira sav dolazni promet, uz jednu iznimku: port 53317, kako bi dijeljenje datoteka putem LocalSenda (pogledajte [grafička sučelja](20-guis.md)) radilo odmah po instalaciji.

SSH, za udaljenu prijavu na ovaj stroj, isključen je dok ga ne uključite putem _Postavljanje > Sigurnost > SSH > Dopusti SSH prijave_, čime se pokreće usluga, otvara port 22 uz ograničenu brzinu pokušaja prijave radi zaštite od napada grubom silom i odobrava ključ. I Docker je zaključan, pa se spremnici ne mogu slučajno izložiti svijetu. Cijelu priču pogledajte u odjeljku [sigurnost](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) je mesh VPN koji čini dosezanje svih vaših računala i poslužitelja putem interneta jednostavnim i sigurnim. Instalirajte ga putem _Instalacija > Usluga > Tailscale_.

To vam daje ploču Tailscale u gornjoj traci, koja povezuje i odspaja vaš tailnet (Tailscaleov naziv za vašu privatnu mrežu strojeva), mijenja račune i bira izlazni čvor. Na tom se popisu pojavljuju i vaši vlastiti strojevi i Mullvad regije.

Ploča također pregledava vaše strojeve, a tu živi i Taildrop, Tailscaleovo slanje datoteka:

| Tipka | Na odabranom stroju |
| --- | --- |
| `s` | Slanje datoteka |
| `c` | Kopiranje njegove IP adrese |
| `n` | Kopiranje njegova imena |
| `d` | Kopiranje njegova punog DNS imena |

Ekvivalent u terminalu je `omarchy tailscale send <machine> [file...]`. Datoteke poslane vama automatski stižu u `~/Downloads`, a obavijest koja najavljuje dolazak čeka dok je ne kliknete da biste je otvorili ili odbacili, pa je datoteka koja se pojavi dok ste odsutni i dalje tamo kad se vratite.

Njegova instalacija dodaje i web-aplikaciju za administratorsku konzolu Tailscalea.

### Dosezanje drugog tailneta

Tailscale je istodobno na jednom tailnetu, pa dosezanje poslovnih strojeva iz vašeg kućnog tailneta znači prebacivanje naprijed-natrag. Most vas toga štedi. Odaberite drugu vezu na ploči Tailscale i pritisnite `b` (ili njegov gumb za most), prijavite se u nju u pregledniku, a njezini strojevi odgovaraju putem ssh-a na `<machine>.<tailnet>.local`, dok Tailscale ostaje gdje jest:

```
ssh server.example.com.local
```

To pokriva sve što ide kroz ssh, poput gita, rsynca, scp-a i udaljenih terminala. Udaljeni Git repozitoriji poput `https://server.example.com/app.git` također rade, na standardnom portu. Njegove web-stranice otvaraju se u Chromiumu, Chromeu i Braveu pod svojim vlastitim imenima, poput `https://server.example.com` ili imena `ts.net` stroja, čim se preglednik ponovno pokrene nakon premošćivanja, što vam Omarchy nudi učiniti umjesto vas. Dok most nije aktivan, te se stranice povezuju izravno, pa se i dalje otvaraju kad je sam Tailscale na tom tailnetu. Most se u drugom tailnetu pojavljuje kao zaseban stroj, nazvan prema ovome uz `-bridge` na kraju, i ponovno se pokreće pri svakoj prijavi dok još jednom ne pritisnete `b`. Time ga odjavljujete, što ga ostavlja na popisu strojeva drugog tailneta u izvanmrežnom stanju dok ga netko ne ukloni u administratorskoj konzoli. Njegovi se strojevi također pojavljuju pod _Strojevi_ na ploči, pod imenom pod kojim ih ssh doseže, a Taildrop tamo radi s vašim vlastitim uređajima u oba smjera: šaljite im datoteke s ploče, a ono što oni pošalju mostu stiže u `~/Downloads` kao i sve ostalo. Ekvivalent u terminalu je `omarchy tailscale bridge add|remove|list`.

## Drugi VPN-ovi

Tailscale i NordVPN imaju instalacijske programe pod _Instalacija > Usluga_ (pogledajte [komercijalne aplikacije i usluge](22-commercial-apps-services.md)). Za VPN koji vam poslodavac ili davatelj preda kao konfiguracijsku datoteku, NetworkManager koristite izravno iz terminala. Mrežna ploča ne prikazuje VPN veze, pa se i njihovo uključivanje i isključivanje tamo odvija.

**WireGuard** ne treba ništa instalirati. S datotekom `.conf` koju ste dobili:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Veza je nazvana prema datoteci. NetworkManager omogućuje automatsko povezivanje za uvezeni tunel. Za vezu koju želite pokretati ručno, pokrenite `nmcli connection modify work connection.autoconnect no`. Izvornu konfiguracijsku datoteku držite privatnom jer sadrži vaš privatni ključ.

**OpenVPN** prvo treba dodatak za NetworkManager, koji nije unaprijed instaliran:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` traži korisničko ime i lozinku ako ih VPN želi. `nmtui` također može uključiti i isključiti bilo koju vrstu, pod _Aktiviraj vezu_.

## Kada prestane raditi

Prije ponovnog pokretanja pokušajte ponovno pokrenuti samo sporni dio: _Ažuriranje > Hardver > Wi-Fi_ u izborniku Omarchy. Pogledajte [rješavanje problema](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Za provjeru radi li Wi-Fi i Bluetooth hardver uopće, pokrenite `omarchy rollcall`. Pogledajte [radi li sav moj hardver?](50-troubleshooting.md#is-all-my-hardware-working).
