# Umrežavanje

Za spajanje na Wi-Fi kliknite ikonu mreže u [gornjoj traci](09-the-top-bar.md) ili pritisnite `Super + Ctrl + N`. Ta ploča traži Wi-Fi mreže, prikazuje jačinu signala i spaja se. Za Ethernet ne treba baš ništa: uključite ga i radi.

Ako radije ostajete u terminalu, `nmtui` vam nudi iste kontrole, a postoji i skupina naredbi `omarchy network`, opisana [u nastavku](#networking-from-the-terminal). Iza svega toga stoji NetworkManager, standardna Linux usluga za umrežavanje.

## Prijava na Wi-Fi u hotelima i zračnim lukama

Hoteli, zračne luke i kafići često vam dopuštaju spajanje na njihov Wi-Fi, ali blokiraju internet dok se ne prijavite ili ne prihvatite njihove uvjete na web stranici. Omarchy primjećuje kada mreža to radi.

1. Spojite se na mrežu kao i obično iz mrežne ploče (`Super + Ctrl + N`).
2. Mreža je označena kao _Potrebna je prijava_, a ploča prikazuje gumb _Prijavi se na mrežu_. Kliknite ga.
3. Stranica za prijavu na mrežu otvara se u malom plutajućem prozoru. Prijavite se ili prihvatite uvjete.
4. Prozor se sam zatvara čim budete na mreži.

Ako koristite izlazni čvor [Tailscalea](#tailscale), Omarchy ga pauzira dok se prijavljujete, jer se stranici za prijavu ne može pristupiti kroz tunel, i ponovno uključuje isti izlazni čvor čim budete na mreži. Obavijest vam javlja kada napravi oboje.

Ako ploča umjesto toga kaže _Ograničen pristup internetu_, mreža ne nudi stranicu za prijavu. Spojena je, ali internet iza nje ne odgovara.

## Dijeljenje vaše Wi-Fi mreže

Umjesto da naglas čitate dugu lozinku, pokrenite _Postavke > Mreža > QR Code_ u izborniku Omarchyja (`Super + Space`) dok ste spojeni na Wi-Fi. Time se na zaslonu prikazuje QR kod koji može skenirati bilo koja kamera telefona da bi se pridružila. Jedna je od onih stvari koje ćete koristiti češće nego što biste očekivali kad jednom znate da je tu.

Ako vam zapravo treba sama lozinka, `omarchy network password <interface>` će je ispisati.

## Wi-Fi na poslu i sveučilištu

Za eduroam ili poslovni Wi-Fi slijedite upute svoje institucije za postavljanje na Linuxu. Upotrijebite profil veze koji vam daje ili konfigurirajte metodu autentifikacije, pouzdani certifikat i naziv poslužitelja koje navodi u NetworkManageru.

Mrežna ploča Omarchyja i njezina Wi-Fi naredba mogu izraditi PEAP/MSCHAPv2 profil od korisničkog imena i lozinke. Obje ostavljaju postavke certifikata poslužitelja praznima, pa vaše računalo ne može provjeriti pripada li mreža vašoj instituciji.

## Skrivene mreže

Mreža koja ne emitira svoj naziv neće biti na popisu, pa joj se pridružujete po nazivu iz terminala:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ako se to od vas zatraži, unesite lozinku za Wi-Fi. NetworkManager sprema vezu za sljedeći put.

## Statička IP adresa na Ethernetu

Ethernet svoju adresu dobiva automatski. Ako vam treba fiksna, recimo za poslužitelj ili mrežu bez DHCP-a, postavite je iz terminala:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` vraća automatsko adresiranje, a `omarchy network ethernet status` prikazuje brzinu veze i trenutnu adresu. Ako postavite DNS s `--dns`, žični profil zadržava tu postavku. Da biste vratili automatski DNS na cijelom sustavu, odaberite _Postavke > Mreža > DNS > DHCP_.

## Umrežavanje iz terminala

Sve što mrežna ploča radi ima naredbu, a to je i ono što koristi vaš agent:

| Naredba | Što radi |
| --- | --- |
| `omarchy network wifi status` | Radio, veza, signal, pojas i IP |
| `omarchy network wifi list --rescan` | Obližnje mreže (`--known` za spremljene) |
| `omarchy network wifi connect <ssid>` | Spajanje na mrežu |
| `omarchy network wifi disconnect` | Napuštanje trenutne mreže |
| `omarchy network wifi forget <ssid>` | Brisanje spremljene mreže |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi radio |
| `omarchy network ethernet status` | Žična sučelja, brzina veze i IP |
| `omarchy network ethernet static`, `dhcp` | Fiksna ili automatska adresa |

Većini njih dodajte `--json` za izlaz koji skripta može pročitati.

## DNS

Omarchy koristi onaj DNS koji vam mreža dodijeli putem DHCP-a. To možete zaobići za cijelo računalo pod _Postavke > Mreža > DNS_, gdje su Cloudflare i Google udaljeni jedan klik. Odaberite _Prilagođeno_ da biste upisali vlastite poslužitelje.

Iz terminala `omarchy dns` ispisuje trenutnog pružatelja, a `omarchy dns Cloudflare` postavlja jednoga.

## Fiksiranje Wi-Fi pojasa

Ako vaš usmjerivač stavlja 2.4GHz, 5GHz i 6GHz pod isti naziv mreže, vaše će se prijenosno računalo ponekad držati onoga sporog. `omarchy network band` pokazuje u kojem ste pojasu, a `omarchy network band 5` ga fiksira. Upotrijebite `auto` da bi opet samo biralo.

Time se fiksira pojas, a ne određena pristupna točka, pa se i dalje normalno krećete između APs.

## Koliko je brza?

_Pokretač > Test brzine > Test brzine mreže_ mjeri vašu stvarnu brzinu preuzimanja i prijenosa pomoću para brojčanika. Iz terminala je to `omarchy network speedtest down` ili `up`. Mjeri prema vlastitoj usluzi Omarchyja i broji samo vlastite testne prijenose, pa druga preuzimanja koja se izvode u isto vrijeme mogu usporiti rezultat, ali mu se ne pribrajaju. (U tom se izborniku odmah pokraj njega nalazi i test brzine diska, ako testirate ono drugo usko grlo.)

## Preimenovanje računala

Naziv vašeg računala ono je što druga računala vide na mreži i u Tailscaleu. Odabrali ste ga tijekom postavljanja, a mijenjate ga putem _Postavke > Mreža > Naziv računala_ u izborniku Omarchyja ili naredbom `omarchy setup hostname workshop` u terminalu.

Naziv može sadržavati slova, brojeve i crtice, najviše 63 znaka, i ne može počinjati ni završavati crticom.

## Vatrozid

Vatrozid je prema zadanim postavkama uključen i blokira sav dolazni promet, uz jednu iznimku: priključak 53317, pa dijeljenje datoteka putem LocalSenda (pogledajte [GUI-je](20-guis.md)) radi odmah po instalaciji.

SSH, za udaljenu prijavu na ovo računalo, isključen je dok ga ne uključite putem _Postavke > Sigurnost > SSHD_, čime se pokreće usluga, otvara priključak 22 s ograničenjem brzine protiv napada grubom silom i autorizira ključ. I Docker je zaključan, pa se spremnici ne mogu slučajno izložiti svijetu. Cijelu priču pogledajte u [sigurnosti](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) je mesh VPN koji dosezanje svih vaših računala i poslužitelja putem interneta čini jednostavnim i sigurnim. Instalirajte ga putem _Instaliraj > Usluga > Tailscale_.

Time dobivate ploču Tailscale u gornjoj traci, koja spaja i odspaja vaš tailnet (Tailscaleov naziv za vašu privatnu mrežu računala), mijenja račune i odabire izlazni čvor. Na tom se popisu pojavljuju i vaša vlastita računala i regije Mullvada.

Ploča također pregledava vaša računala, a tu živi i Taildrop, Tailscaleovo slanje datoteka:

| Tipka | Na odabranom računalu |
| --- | --- |
| `s` | Pošalji mu datoteke |
| `c` | Kopiraj njegovu IP adresu |
| `n` | Kopiraj njegov naziv |
| `d` | Kopiraj njegov puni DNS naziv |

Ekvivalent u terminalu je `omarchy tailscale send <machine> [file...]`. Datoteke poslane vama automatski stižu u `~/Downloads`, a obavijest o dolasku čeka dok je ne kliknete da biste je otvorili ili je ne odbacite, pa je datoteka koja stigne dok vas nema i dalje tu kad se vratite.

Njegova instalacija dodaje i web aplikaciju za administratorsku konzolu Tailscalea.

## Ostali VPN-ovi

Tailscale i NordVPN imaju instalacijske programe pod _Instaliraj > Usluga_ (pogledajte [komercijalne aplikacije i usluge](22-commercial-apps-services.md)). Za VPN koji vam poslodavac ili pružatelj usluge preda kao konfiguracijsku datoteku, NetworkManager koristite izravno iz terminala. Mrežna ploča ne navodi VPN veze, pa se i njihovo uključivanje i isključivanje obavlja ondje.

**WireGuard** ne treba ništa instalirati. S datotekom `.conf` koju ste dobili:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Veza je nazvana prema datoteci. NetworkManager omogućuje automatsko spajanje za uvezeni tunel. Za vezu koju želite pokretati ručno pokrenite `nmcli connection modify work connection.autoconnect no`. Izvornu konfiguracijsku datoteku držite privatnom jer sadrži vaš privatni ključ.

**OpenVPN** prvo treba dodatak za NetworkManager, koji nije unaprijed instaliran:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` traži korisničko ime i lozinku ako ih VPN želi. I `nmtui` može uključiti i isključiti obje vrste, pod _Aktiviraj vezu_.

## Kad prestane raditi

Prije ponovnog pokretanja pokušajte sami ponovno pokrenuti dio koji stvara probleme: _Ažuriranje > Hardver > Wi-Fi_ u izborniku Omarchyja. Pogledajte [rješavanje problema](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Da biste provjerili radi li hardver za Wi-Fi i Bluetooth uopće, pokrenite `omarchy rollcall`. Pogledajte [radi li sav moj hardver?](50-troubleshooting.md#is-all-my-hardware-working).
