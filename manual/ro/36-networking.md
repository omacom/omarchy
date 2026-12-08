# Rețea

Pentru a te conecta la Wi-Fi, fă clic pe pictograma de rețea din [bara superioară](09-the-top-bar.md) sau apasă `Super + Ctrl + N`. Panoul respectiv caută rețele Wi-Fi, arată puterea semnalului și se conectează. Ethernet nu are nevoie de nimic: îl conectezi și funcționează.

Dacă preferi să rămâi în terminal, `nmtui` îți oferă aceleași comenzi și există și un grup de comenzi `omarchy network`, prezentat [mai jos](#networking-from-the-terminal). În spatele tuturor acestora se află NetworkManager, serviciul standard de rețea din Linux.

## Conectarea la rețele Wi-Fi de hotel și aeroport

Hotelurile, aeroporturile și cafenelele îți permit adesea să te alături rețelei lor Wi-Fi, dar blochează internetul până când te-ai autentificat sau ai acceptat termenii lor pe o pagină web. Omarchy observă când o rețea face acest lucru.

1. Conectează-te la rețea ca de obicei, din panoul de rețea (`Super + Ctrl + N`).
2. Rețeaua este marcată _Sign-in required_, iar panoul afișează un buton _Sign into network_. Fă clic pe el.
3. Pagina de conectare a rețelei se deschide într-o fereastră plutitoare mică. Autentifică-te sau acceptă termenii.
4. Fereastra se închide singură odată ce ești online.

Dacă folosești un nod de ieșire [Tailscale](#tailscale), Omarchy îl pune pe pauză cât timp te autentifici, deoarece pagina de conectare nu poate fi accesată prin tunel, și reactivează același nod de ieșire odată ce ești online. O notificare te anunță când face ambele lucruri.

Dacă panoul spune în schimb _Limited internet access_, rețeaua nu are nicio pagină de conectare de oferit. Este conectată, dar internetul din spatele ei nu răspunde.

## Partajarea rețelei Wi-Fi

În loc să citești o parolă lungă cu voce tare, rulează _Setup > Network > QR Code_ în meniul Omarchy (`Super + Space`) cât timp ești conectat la Wi-Fi. Astfel apare pe ecran un cod QR pe care îl poate scana orice cameră de telefon pentru a se conecta. Este unul dintre acele lucruri pe care le vei folosi mai mult decât te-ai aștepta odată ce știi că există.

Dacă chiar ai nevoie de parola în sine, `omarchy network password <interface>` o afișează.

## Wi-Fi de la serviciu și de la universitate

Pentru eduroam sau Wi-Fi de la serviciu, urmează instrucțiunile de configurare pentru Linux ale instituției tale. Folosește profilul de conexiune pe care îl oferă sau configurează în NetworkManager metoda de autentificare, certificatul de încredere și numele de server pe care le specifică.

Panoul de rețea Omarchy și comanda sa Wi-Fi pot crea un profil PEAP/MSCHAPv2 dintr-un nume de utilizator și o parolă. Ambele lasă necompletate setările certificatului de server, așa că calculatorul tău nu poate verifica dacă rețeaua aparține instituției tale.

## Rețele ascunse

O rețea care nu își difuzează numele nu va apărea în listă, așa că te conectezi la ea după nume, din terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Dacă ți se cere, introdu parola Wi-Fi. NetworkManager salvează conexiunea pentru data viitoare.

## Un IP static pe Ethernet

Ethernet își obține adresa automat. Dacă ai nevoie de una fixă, de exemplu pentru un server sau pentru o rețea fără DHCP, o setezi din terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` restabilește adresarea automată, iar `omarchy network ethernet status` arată viteza legăturii și adresa curentă. Dacă setezi DNS cu `--dns`, profilul prin cablu păstrează această setare. Pentru a restabili DNS automat în tot sistemul, alege _Setup > Network > DNS > DHCP_.

## Rețea din terminal

Tot ce face panoul de rețea are o comandă, care este și ceea ce folosește agentul tău:

| Comandă | Ce face |
| --- | --- |
| `omarchy network wifi status` | Radio, conexiune, semnal, bandă și IP |
| `omarchy network wifi list --rescan` | Rețele din apropiere (`--known` pentru cele salvate) |
| `omarchy network wifi connect <ssid>` | Conectare la o rețea |
| `omarchy network wifi disconnect` | Părăsirea rețelei curente |
| `omarchy network wifi forget <ssid>` | Ștergerea unei rețele salvate |
| `omarchy network wifi on`, `off`, `toggle` | Radioul Wi-Fi |
| `omarchy network ethernet status` | Interfețe prin cablu, viteza legăturii și IP |
| `omarchy network ethernet static`, `dhcp` | Adresă fixă sau automată |

Adaugă `--json` la majoritatea dintre ele pentru o ieșire pe care o poate citi un script.

## DNS

Omarchy folosește orice DNS îi oferă rețeaua ta prin DHCP. Poți înlocui acest lucru pentru întreaga mașină în _Setup > Network > DNS_, unde Cloudflare și Google sunt la un clic distanță. Alege _Custom_ pentru a introduce propriile tale servere.

Din terminal, `omarchy dns` afișează furnizorul curent, iar `omarchy dns Cloudflare` setează unul.

## Fixarea benzii Wi-Fi

Dacă routerul tău pune 2.4GHz, 5GHz și 6GHz sub același nume de rețea, laptopul tău se va agăța uneori de cea lentă. `omarchy network band` arată pe ce bandă ești, iar `omarchy network band 5` o fixează. Folosește `auto` pentru a-l lăsa să aleagă din nou.

Aceasta fixează banda, nu un anumit punct de acces, așa că continui să te muți normal între AP-uri.

## Cât de rapidă este?

_Trigger > Speed Test > Network Speed Test_ măsoară viteza reală de descărcare și încărcare cu o pereche de cadrane. Din terminal este `omarchy network speedtest down` sau `up`. Măsoară prin serviciul propriu Omarchy și numără doar transferurile sale de test, așa că alte descărcări care rulează în același timp pot încetini rezultatul, dar nu sunt adăugate la el. (Lângă el, în acel meniu, se află și un test de viteză pentru disc, dacă măsori celălalt blocaj.)

## Redenumirea calculatorului tău

Numele calculatorului tău este ceea ce văd alte mașini în rețea și în Tailscale. L-ai ales în timpul configurării și îl schimbi cu _Setup > Network > Hostname_ în meniul Omarchy sau cu `omarchy setup hostname workshop` într-un terminal.

Un nume poate folosi litere, cifre și cratime, până la 63 de caractere, și nu poate începe sau se termina cu o cratimă.

## Firewall-ul

Firewall-ul este activat implicit și blochează tot traficul de intrare, cu o singură excepție: portul 53317, astfel încât partajarea de fișiere prin LocalSend (vezi [interfețe grafice](20-guis.md)) funcționează din prima.

SSH, pentru autentificarea de la distanță pe această mașină, este dezactivat până când îl activezi cu _Setup > Security > SSHD_, ceea ce pornește serviciul, deschide portul 22 cu limitare de rată împotriva atacurilor prin forță brută și autorizează o cheie. Și Docker este restricționat, astfel încât containerele să nu se poată expune accidental lumii. Vezi [securitate](49-security.md#the-firewall) pentru întreaga poveste.

## Tailscale

[Tailscale](https://tailscale.com/) este un VPN de tip mesh care face accesarea tuturor calculatoarelor și serverelor tale prin internet simplă și sigură. Îl instalezi cu _Install > Service > Tailscale_.

Acest lucru îți oferă un panou Tailscale în bara superioară, care conectează și deconectează tailnet-ul tău (numele folosit de Tailscale pentru rețeaua ta privată de mașini), schimbă conturile și alege un nod de ieșire. Atât mașinile tale, cât și regiunile Mullvad apar în acea listă.

Panoul îți permite și să răsfoiești mașinile, iar acolo se află Taildrop, sistemul de trimitere de fișiere al Tailscale:

| Tastă | Pe mașina selectată |
| --- | --- |
| `s` | Trimite-i fișiere |
| `c` | Copiază IP-ul ei |
| `n` | Copiază numele ei |
| `d` | Copiază numele ei DNS complet |

Echivalentul în terminal este `omarchy tailscale send <machine> [file...]`. Fișierele trimise ție ajung automat în `~/Downloads`, iar notificarea care anunță o sosire așteaptă până când faci clic pe ea pentru a o deschide sau o închizi, astfel încât un fișier care apare cât ești plecat este tot acolo când te întorci.

Instalarea lui adaugă și o aplicație web pentru consola de administrare Tailscale.

## Alte VPN-uri

Tailscale și NordVPN au programe de instalare în _Install > Service_ (vezi [aplicații și servicii comerciale](22-commercial-apps-services.md)). Pentru un VPN pe care angajatorul sau furnizorul ți-l oferă ca fișier de configurare, folosești NetworkManager direct din terminal. Panoul de rețea nu listează conexiunile VPN, așa că pornirea și oprirea lor se fac tot acolo.

**WireGuard** nu are nevoie de nimic instalat. Cu fișierul `.conf` pe care l-ai primit:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Conexiunea este numită după fișier. NetworkManager activează conectarea automată pentru tunelul importat. Pentru o conexiune pe care vrei să o pornești manual, rulează `nmcli connection modify work connection.autoconnect no`. Păstrează privat fișierul original de configurare, deoarece conține cheia ta privată.

**OpenVPN** are nevoie mai întâi de pluginul NetworkManager, care nu este preinstalat:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` cere numele de utilizator și parola dacă VPN-ul le solicită. Și `nmtui` poate porni și opri oricare dintre cele două tipuri, în _Activate a connection_.

## Când nu mai funcționează

Înainte să repornești, încearcă să repornești separat componenta cu probleme: _Update > Hardware > Wi-Fi_ în meniul Omarchy. Vezi [depanare](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Pentru a verifica dacă hardware-ul Wi-Fi și Bluetooth funcționează deloc, rulează `omarchy rollcall`. Vezi [funcționează tot hardware-ul meu?](50-troubleshooting.md#is-all-my-hardware-working).
