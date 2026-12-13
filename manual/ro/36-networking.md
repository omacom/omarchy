# Rețea

Pentru a te conecta la Wi-Fi, dă clic pe pictograma de rețea din [bara de sus](09-the-top-bar.md) sau apasă `Super + Ctrl + N`. Panoul respectiv caută rețele Wi-Fi, arată puterea semnalului și te conectează. Pentru Ethernet nu ai nevoie de nimic: îl conectezi și funcționează.

Dacă preferi să rămâi în terminal, `nmtui` îți oferă aceleași controale și există și un grup de comenzi `omarchy network`, prezentat [mai jos](#networking-from-the-terminal). În spate se află NetworkManager, serviciul standard de rețea din Linux.

## Autentificarea pe Wi-Fi de hotel și aeroport

Hotelurile, aeroporturile și cafenelele te lasă adesea să te alături rețelei lor Wi-Fi, dar blochează internetul până când te autentifici sau accepți condițiile lor pe o pagină web. Omarchy observă când o rețea face asta.

1. Conectează-te la rețea ca de obicei din panoul de rețea (`Super + Ctrl + N`).
2. Rețeaua este marcată _Autentificare necesară_, iar panoul afișează un buton _Conectează-te la rețea_. Dă clic pe el.
3. Pagina de autentificare a rețelei se deschide într-o fereastră plutitoare mică. Autentifică-te sau acceptă condițiile.
4. Fereastra se închide singură de îndată ce ești online.

Dacă folosești un nod de ieșire [Tailscale](#tailscale), Omarchy îl pune pe pauză cât timp te autentifici, deoarece pagina de autentificare nu poate fi accesată prin tunel, și reactivează același nod de ieșire de îndată ce ești online. O notificare te anunță când face ambele lucruri.

Dacă panoul spune _Acces limitat la internet_ în schimb, rețeaua nu are nicio pagină de autentificare de oferit. Este conectată, dar internetul din spatele ei nu răspunde.

## Partajarea rețelei Wi-Fi

În loc să citești o parolă lungă cu voce tare, rulează _Configurare > Rețea > QR Code_ în meniul Omarchy (`Super + Space`) cât timp ești conectat la Wi-Fi. Astfel apare pe ecran un cod QR pe care orice cameră de telefon îl poate scana pentru a se conecta. Este unul dintre acele lucruri pe care le vei folosi mai mult decât te-ai aștepta odată ce știi că există.

Dacă chiar ai nevoie de parola în sine, `omarchy network password <interface>` o afișează.

## Wi-Fi de la serviciu și de la universitate

Pentru eduroam sau Wi-Fi de la serviciu, urmează instrucțiunile de configurare pentru Linux ale instituției tale. Folosește profilul de conexiune pe care îl furnizează sau configurează în NetworkManager metoda de autentificare, certificatul de încredere și numele de server pe care le specifică.

Panoul de rețea Omarchy și comanda sa Wi-Fi pot crea un profil PEAP/MSCHAPv2 dintr-un nume de utilizator și o parolă. Ambele lasă necompletate setările pentru certificatul serverului, așa că computerul tău nu poate verifica dacă rețeaua aparține instituției tale.

## Rețele ascunse

O rețea care nu își difuzează numele nu va apărea în listă, așa că te alături ei după nume, din terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Dacă ți se cere, introdu parola Wi-Fi. NetworkManager salvează conexiunea pentru data viitoare.

## Un IP static pe Ethernet

Ethernet își obține adresa automat. Dacă ai nevoie de una fixă, să zicem pentru un server sau pentru o rețea fără DHCP, o setezi din terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` restabilește adresarea automată, iar `omarchy network ethernet status` arată viteza legăturii și adresa curentă. Dacă setezi DNS cu `--dns`, profilul prin cablu păstrează acea setare. Pentru a restabili DNS automat în întregul sistem, alege _Configurare > Rețea > DNS > DHCP_.

## Rețeaua din terminal

Tot ce face panoul de rețea are o comandă, care este și ceea ce folosește agentul tău:

| Comandă | Ce face |
| --- | --- |
| `omarchy network wifi status` | Radio, conexiune, semnal, bandă și IP |
| `omarchy network wifi list --rescan` | Rețele din apropiere (`--known` pentru cele salvate) |
| `omarchy network wifi connect <ssid>` | Alătură-te unei rețele |
| `omarchy network wifi disconnect` | Părăsește rețeaua curentă |
| `omarchy network wifi forget <ssid>` | Șterge o rețea salvată |
| `omarchy network wifi on`, `off`, `toggle` | Radioul Wi-Fi |
| `omarchy network ethernet status` | Interfețe prin cablu, viteza legăturii și IP |
| `omarchy network ethernet static`, `dhcp` | Adresă fixă sau automată |

Adaugă `--json` la majoritatea dintre ele pentru o ieșire pe care o poate citi un script.

## DNS

Omarchy folosește orice DNS îi oferă rețeaua ta prin DHCP. Poți înlocui asta pentru întreaga mașină sub _Configurare > Rețea > DNS_, unde Cloudflare și Google sunt la un clic distanță. Alege _Personalizat_ pentru a introduce propriile servere.

Din terminal, `omarchy dns` afișează furnizorul curent, iar `omarchy dns Cloudflare` setează unul.

## Fixarea benzii Wi-Fi

Dacă routerul tău pune 2.4GHz, 5GHz și 6GHz sub același nume de rețea, laptopul se va agăța uneori de cea lentă. `omarchy network band` arată pe ce bandă ești, iar `omarchy network band 5` o fixează. Folosește `auto` pentru a-l lăsa să aleagă din nou.

Asta fixează banda, nu un punct de acces anume, așa că continui să te muți normal între AP-uri.

## Cât de rapid este?

_Declanșator > Test de viteză > Test de viteză al rețelei_ măsoară viteza reală de descărcare și încărcare cu o pereche de cadrane. Din terminal este `omarchy network speedtest down` sau `up`. Măsoară prin serviciul propriu Omarchy și contorizează doar propriile transferuri de test, așa că alte descărcări care rulează în același timp pot încetini rezultatul, dar nu sunt adăugate la el. (Lângă el în acel meniu se află și un test de viteză pentru disc, dacă măsori celălalt blocaj.)

## Redenumirea computerului

Numele computerului tău este ceea ce văd alte mașini în rețea și în Tailscale. L-ai ales în timpul configurării și îl schimbi cu _Configurare > Rețea > Hostname_ în meniul Omarchy sau cu `omarchy setup hostname workshop` într-un terminal.

Un nume poate folosi litere, cifre și cratime, până la 63 de caractere, și nu poate începe sau se poate termina cu o cratimă.

## Firewallul

Firewallul este activat implicit și blochează tot traficul de intrare, cu o singură excepție: portul 53317, așa că partajarea de fișiere LocalSend (vezi [interfețe grafice](20-guis.md)) funcționează din prima.

SSH, pentru autentificarea de la distanță pe această mașină, este dezactivat până când îl activezi cu _Configurare > Securitate > SSH > Permite autentificări SSH_, care pornește serviciul, deschide portul 22 cu limitare de rată împotriva atacurilor de tip brute force și autorizează o cheie. Și Docker este restricționat, așa că containerele nu se pot expune accidental lumii. Vezi [securitatea](49-security.md#the-firewall) pentru toată povestea.

## Tailscale

[Tailscale](https://tailscale.com/) este un VPN mesh care face simplă și sigură accesarea tuturor computerelor și serverelor tale prin internet. Instalează-l cu _Instalare > Serviciu > Tailscale_.

Asta îți oferă un panou Tailscale în bara de sus, care conectează și deconectează tailnet-ul tău (numele dat de Tailscale rețelei tale private de mașini), comută conturile și alege un nod de ieșire. Atât mașinile tale proprii, cât și regiunile Mullvad apar în acea listă.

Panoul îți permite și să răsfoiești mașinile, și acolo se află Taildrop, sistemul Tailscale de trimitere de fișiere:

| Tastă | Pe mașina selectată |
| --- | --- |
| `s` | Trimite-i fișiere |
| `c` | Copiază-i IP-ul |
| `n` | Copiază-i numele |
| `d` | Copiază-i numele DNS complet |

Echivalentul în terminal este `omarchy tailscale send <machine> [file...]`. Fișierele care ți se trimit ajung automat în `~/Downloads`, iar notificarea care anunță sosirea așteaptă până când dai clic pe ea ca să o deschizi sau o închizi, așa că un fișier care apare cât timp ești plecat este tot acolo când te întorci.

Instalarea lui adaugă și o aplicație web pentru consola de administrare Tailscale.

## Alte VPN-uri

Tailscale și NordVPN au programe de instalare sub _Instalare > Serviciu_ (vezi [aplicații și servicii comerciale](22-commercial-apps-services.md)). Pentru un VPN pe care angajatorul sau furnizorul ți-l oferă ca fișier de configurare, folosești NetworkManager direct din terminal. Panoul de rețea nu listează conexiunile VPN, așa că activarea și dezactivarea lor se face tot acolo.

**WireGuard** nu are nevoie de nimic instalat. Cu fișierul `.conf` care ți-a fost dat:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Conexiunea este numită după fișier. NetworkManager activează conectarea automată pentru tunelul importat. Pentru o conexiune pe care vrei să o pornești manual, rulează `nmcli connection modify work connection.autoconnect no`. Păstrează privat fișierul de configurare original, deoarece conține cheia ta privată.

**OpenVPN** are mai întâi nevoie de pluginul NetworkManager, care nu este preinstalat:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` cere numele de utilizator și parola dacă VPN-ul le vrea. Și `nmtui` le poate activa și dezactiva pe ambele, sub _Activează o conexiune_.

## Când nu mai funcționează

Înainte să repornești, încearcă să repornești separat componenta cu probleme: _Actualizare > Hardware > Wi-Fi_ în meniul Omarchy. Vezi [depanarea](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Pentru a verifica dacă hardware-ul Wi-Fi și Bluetooth funcționează măcar, rulează `omarchy rollcall`. Vezi [funcționează tot hardware-ul meu?](50-troubleshooting.md#is-all-my-hardware-working).
