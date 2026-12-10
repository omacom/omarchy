# Umrežavanje

Za povezivanje na Wi-Fi kliknite ikonu mreže u [gornjoj traci](09-the-top-bar.md) ili pritisnite `Super + Ctrl + N`. Taj panel pretražuje Wi-Fi mreže, prikazuje jačinu signala i povezuje se. Za Ethernet ne treba ništa: uključite ga i radi.

Ako radije ostajete u terminalu, `nmtui` vam daje iste kontrole, a postoji i skupina naredbi `omarchy network`, obrađena [dolje](#networking-from-the-terminal). Iza svega toga stoji NetworkManager, standardna Linuxova usluga za umrežavanje.

## Prijava na Wi-Fi u hotelima i zračnim lukama

Hoteli, zračne luke i kafići često vam dopuštaju da se pridružite njihovu Wi-Fi-ju, ali blokiraju internet dok se ne prijavite ili ne prihvatite njihove uvjete na web-stranici. Omarchy primjećuje kad mreža to radi.

1. Povežite se na mrežu kao i obično iz mrežnog panela (`Super + Ctrl + N`).
2. Mreža je označena kao _Potrebna je prijava_, a panel prikazuje gumb _Prijavite se na mrežu_. Kliknite ga.
3. Stranica za prijavu na mrežu otvara se u malom plutajućem prozoru. Prijavite se ili prihvatite uvjete.
4. Prozor se sam zatvara čim ste na mreži.

Ako koristite izlazni čvor servisa [Tailscale](#tailscale), Omarchy ga pauzira dok se prijavljujete, jer se stranici za prijavu ne može pristupiti kroz tunel, i ponovno uključuje isti izlazni čvor čim ste na mreži. Obavijest vam javlja kad učini oboje.

Ako panel umjesto toga kaže _Ograničen pristup internetu_, mreža nema stranicu za prijavu koju bi ponudila. Povezana je, ali internet iza nje ne odgovara.

## Dijeljenje vašeg Wi-Fi-ja

Umjesto da naglas čitate dugu lozinku, pokrenite _Postavke > Mreža > QR kod_ u izborniku Omarchy (`Super + Space`) dok ste na Wi-Fi-ju. To na zaslon stavlja QR kod koji bilo koja kamera telefona može skenirati za pridruživanje. To je jedna od onih stvari koje ćete koristiti više nego što biste očekivali kad jednom znate da je tu.

Ako vam zapravo treba sama lozinka, `omarchy network password <interface>` je ispisuje.

## Wi-Fi na poslu i sveučilištu

Za eduroam ili poslovni Wi-Fi slijedite upute svoje institucije za postavljanje na Linuxu. Upotrijebite profil veze koji pruža ili konfigurirajte način provjere autentičnosti, pouzdani certifikat i naziv poslužitelja koje navodi u NetworkManageru.

Omarchyjev mrežni panel i njegova naredba za Wi-Fi mogu stvoriti PEAP/MSCHAPv2 profil od korisničkog imena i lozinke. Oboje ostavlja postavke certifikata poslužitelja praznima, pa vaše računalo ne može provjeriti pripada li mreža vašoj instituciji.

## Skrivene mreže

Mreža koja ne emitira svoje ime neće biti na popisu, pa joj se pridružujete po imenu iz terminala:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ako se to od vas zatraži, unesite Wi-Fi lozinku. NetworkManager sprema vezu za sljedeći put.

## Statička IP adresa na Ethernetu

Ethernet svoju adresu dobiva automatski. Ako vam treba fiksna, recimo za poslužitelj ili za mrežu bez DHCP-a, postavite je iz terminala:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` vraća automatsko adresiranje, a `omarchy network ethernet status` prikazuje brzinu veze i trenutačnu adresu. Ako postavite DNS s `--dns`, žični profil zadržava tu postavku. Za vraćanje automatskog DNS-a u cijelom sustavu odaberite _Postavke > Mreža > DNS > DHCP_.

## Umrežavanje iz terminala

Sve što mrežni panel radi ima naredbu, što je i ono što vaš agent koristi:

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

Dodajte `--json` većini njih za izlaz koji skripta može pročitati.

## DNS

Omarchy koristi bilo koji DNS koji vam mreža dodijeli putem DHCP-a. To možete zaobići za cijelo računalo pod _Postavke > Mreža > DNS_, gdje su Cloudflare i Google udaljeni jedan klik. Odaberite _Prilagođeno_ da biste upisali vlastite poslužitelje.

Iz terminala `omarchy dns` ispisuje trenutačnog pružatelja, a `omarchy dns Cloudflare` postavlja jednoga.

## Fiksiranje Wi-Fi pojasa

Ako vaš usmjernik stavlja 2.4GHz, 5GHz i 6GHz pod isto ime mreže, vaše će se prijenosno računalo ponekad držati sporoga. `omarchy network band` pokazuje na kojem ste pojasu, a `omarchy network band 5` ga fiksira. Upotrijebite `auto` da biste mu dopustili da ponovno bira.

Time se fiksira pojas, a ne određena pristupna točka, pa se i dalje normalno krećete između AP-ova.

## Koliko je brza?

_Okidač > Test brzine > Test brzine mreže_ mjeri vašu stvarnu brzinu preuzimanja i prijenosa parom brojčanika. Iz terminala to je `omarchy network speedtest down` ili `up`. Mjeri prema vlastitoj usluzi Omarchyja i broji samo vlastite testne prijenose, pa ga druga preuzimanja koja se odvijaju u isto vrijeme mogu usporiti, ali mu se ne pribrajaju. (U tom izborniku odmah pokraj njega nalazi se test brzine diska, ako mjerite drugo usko grlo.)

## Preimenovanje računala

Ime vašeg računala ono je što drugi strojevi vide na mreži i u Tailscaleu. Odabrali ste ga tijekom postavljanja i mijenjate ga putem _Postavke > Mreža > Naziv hosta_ u izborniku Omarchy ili naredbom `omarchy setup hostname workshop` u terminalu.

Ime može koristiti slova, brojeve i crtice, do 63 znaka, i ne može započinjati ni završavati crticom.

## Vatrozid

Vatrozid je uključen prema zadanim postavkama i blokira sav dolazni promet, s jednom iznimkom: priključak 53317, pa dijeljenje datoteka putem LocalSenda (pogledajte [GUI-je](20-guis.md)) radi odmah, bez dodatnog podešavanja.

SSH, za daljinsko prijavljivanje na ovo računalo, isključen je dok ga ne uključite putem _Postavke > Sigurnost > SSH > Dopusti SSH prijave_, što pokreće uslugu, otvara priključak 22 s ograničenjem brzine protiv napada grubom silom i odobrava ključ. I Docker je zaključan, pa se spremnici ne mogu slučajno izložiti svijetu. Cijelu priču pogledajte u odjeljku [sigurnost](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) mesh je VPN koji dosezanje svih vaših računala i poslužitelja putem interneta čini jednostavnim i sigurnim. Instalirajte ga putem _Instaliraj > Usluga > Tailscale_.

To vam daje Tailscale panel u gornjoj traci, koji povezuje i odspaja vaš tailnet (Tailscaleov naziv za vašu privatnu mrežu strojeva), mijenja račune i odabire izlazni čvor. I vaši vlastiti strojevi i regije Mullvada pojavljuju se na tom popisu.

Panel također pregledava vaše strojeve, i ondje se nalazi Taildrop, Tailscaleovo slanje datoteka:

| Tipka | Na odabranom stroju |
| --- | --- |
| `s` | Pošaljite mu datoteke |
| `c` | Kopirajte njegov IP |
| `n` | Kopirajte njegovo ime |
| `d` | Kopirajte njegovo puno DNS ime |

Ekvivalent u terminalu je `omarchy tailscale send <machine> [file...]`. Datoteke poslane vama automatski završavaju u `~/Downloads`, a obavijest koja najavljuje dolazak čeka dok je ne kliknete da biste je otvorili ili je ne odbacite, pa je datoteka koja stigne dok vas nema i dalje ondje kad se vratite.

Instaliranje također dodaje web-aplikaciju za administratorsku konzolu Tailscalea.

## Ostali VPN-ovi

Tailscale i NordVPN imaju programe za instalaciju pod _Instaliraj > Usluga_ (pogledajte [komercijalne aplikacije i usluge](22-commercial-apps-services.md)). Za VPN koji vam poslodavac ili pružatelj usluge da kao konfiguracijsku datoteku, NetworkManager koristite izravno iz terminala. Mrežni panel ne navodi VPN veze, pa se i njihovo uključivanje i isključivanje ondje odvija.

**WireGuard** ne treba ništa instalirati. S datotekom `.conf` koju ste dobili:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Veza je nazvana prema datoteci. NetworkManager omogućuje automatsko povezivanje za uvezeni tunel. Za vezu koju želite pokretati ručno, pokrenite `nmcli connection modify work connection.autoconnect no`. Izvornu konfiguracijsku datoteku čuvajte kao privatnu jer sadrži vaš privatni ključ.

**OpenVPN** najprije treba dodatak za NetworkManager, koji nije unaprijed instaliran:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` traži korisničko ime i lozinku ako ih VPN želi. `nmtui` također može uključiti i isključiti bilo koju vrstu, pod _Aktivirajte vezu_.

## Kad prestane raditi

Prije ponovnog pokretanja pokušajte ponovno pokrenuti samo sporni dio: _Ažuriranje > Hardver > Wi-Fi_ u izborniku Omarchy. Pogledajte [rješavanje problema](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Da biste provjerili radi li hardver za Wi-Fi i Bluetooth uopće, pokrenite `omarchy rollcall`. Pogledajte [radi li sav moj hardver?](50-troubleshooting.md#is-all-my-hardware-working).
