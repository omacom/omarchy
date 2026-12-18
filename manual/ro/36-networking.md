# Rețea

Pentru a te conecta la Wi-Fi, apasă pe pictograma de rețea din [bara de sus](09-the-top-bar.md) sau apasă `Super + Ctrl + N`. Acel panou caută rețele Wi-Fi, arată puterea semnalului și te conectează. Ethernet nu are nevoie de nimic: îl conectezi și funcționează.

Dacă preferi să rămâi în terminal, `nmtui` îți oferă aceleași controale, și există și un grup de comenzi `omarchy network`, prezentat [mai jos](#networking-from-the-terminal). În spatele tuturor se află NetworkManager, serviciul standard de rețea din Linux.

## Autentificarea pe rețelele Wi-Fi din hoteluri și aeroporturi

Hotelurile, aeroporturile și cafenelele îți permit adesea să te conectezi la rețeaua lor Wi-Fi, dar blochează internetul până când te autentifici sau le accepți termenii pe o pagină web. Omarchy observă când o rețea face acest lucru.

1. Conectează-te la rețea ca de obicei, din panoul de rețea (`Super + Ctrl + N`).
2. Rețeaua este marcată _Este necesară autentificarea_, iar panoul afișează un buton _Autentifică-te în rețea_. Apasă pe el.
3. Pagina de autentificare a rețelei se deschide într-o fereastră mică plutitoare. Autentifică-te sau acceptă termenii.
4. Fereastra se închide singură odată ce ești online.

Dacă folosești un nod de ieșire [Tailscale](#tailscale), Omarchy îl oprește temporar cât timp te autentifici, deoarece pagina de autentificare nu poate fi accesată prin tunel, și reactivează același nod de ieșire odată ce ești online. O notificare te anunță când face ambele lucruri.

Dacă, în schimb, panoul afișează _Acces limitat la internet_, rețeaua nu are de oferit nicio pagină de autentificare. Este conectată, dar internetul din spatele ei nu răspunde.

## Partajarea rețelei tale Wi-Fi

În loc să citești cu voce tare o parolă lungă, rulează _Setup > Network > QR Code_ din meniul Omarchy (`Super + Space`) în timp ce ești conectat la Wi-Fi. Astfel, pe ecran apare un cod QR pe care orice cameră de telefon îl poate scana pentru a se conecta. Este unul dintre acele lucruri pe care le vei folosi mai mult decât te aștepți, odată ce știi că există.

Dacă ai de fapt nevoie de parolă, `omarchy network password <interface>` o afișează.

## Wi-Fi la serviciu și la universitate

Pentru eduroam sau pentru Wi-Fi-ul de la serviciu, urmează instrucțiunile de configurare pentru Linux oferite de instituția ta. Folosește profilul de conexiune pe care îl furnizează sau configurează în NetworkManager metoda de autentificare, certificatul de încredere și numele de server specificate de aceasta.

Panoul de rețea Omarchy și comanda sa pentru Wi-Fi pot crea un profil PEAP/MSCHAPv2 pornind de la un nume de utilizator și o frază de acces. Ambele lasă necompletate setările pentru certificatul serverului, așa că computerul tău nu poate verifica dacă rețeaua aparține cu adevărat instituției tale.

## Rețele ascunse

O rețea care nu își difuzează numele nu va apărea în listă, așa că te conectezi la ea după nume, din terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Dacă ți se solicită, introdu parola Wi-Fi. NetworkManager salvează conexiunea pentru data viitoare.

## Un IP static pe Ethernet

Ethernet își obține adresa automat. Dacă ai nevoie de una fixă, de exemplu pentru un server sau pentru o rețea fără DHCP, seteaz-o din terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` restabilește adresarea automată, iar `omarchy network ethernet status` arată viteza legăturii și adresa curentă. Dacă setezi DNS cu `--dns`, profilul prin cablu păstrează acea setare. Pentru a restabili DNS-ul automat la nivelul întregului sistem, alege _Setup > Network > DNS > DHCP_.

## Lucrul în rețea din terminal

Tot ce face panoul de rețea are o comandă, care este și cea pe care o folosește agentul tău:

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

Adaugă `--json` la majoritatea acestora pentru o ieșire pe care o poate citi un script.

## DNS

Omarchy folosește DNS-ul pe care rețeaua ta îl oferă prin DHCP. Poți înlocui acest lucru pentru întreaga mașină în _Setup > Network > DNS_, unde Cloudflare și Google se află la un clic distanță. Alege _Custom_ pentru a introduce propriile tale servere.

Din terminal, `omarchy dns` afișează furnizorul curent, iar `omarchy dns Cloudflare` setează unul.

## Fixarea benzii Wi-Fi

Dacă routerul tău pune 2.4GHz, 5GHz și 6GHz sub același nume de rețea, laptopul tău se va agăța uneori de cea lentă. `omarchy network band` arată pe ce bandă ești, iar `omarchy network band 5` o fixează. Folosește `auto` pentru a-l lăsa să aleagă din nou.

Aceasta fixează banda, nu un punct de acces anume, așa că vei continua să te muți normal între AP-uri.

## Cât de rapidă este?

_Trigger > Speed Test > Network Speed Test_ măsoară viteza ta reală de încărcare și descărcare cu o pereche de cadrane. Din terminal, este `omarchy network speedtest down` sau `up`. Măsoară folosind serviciul propriu al Omarchy și ia în calcul numai propriile transferuri de test, așa că alte descărcări care rulează simultan pot încetini rezultatul, dar nu sunt adăugate la acesta. (În același meniu, chiar lângă el, se află un test de viteză pentru disc, dacă măsori celălalt blocaj.)

## Redenumirea computerului tău

Numele computerului tău este ceea ce văd alte mașini în rețea și în Tailscale. L-ai ales în timpul configurării și îl schimbi cu _Setup > Network > Hostname_ din meniul Omarchy sau cu `omarchy setup hostname workshop` într-un terminal.

Un nume poate folosi litere, cifre și cratime, cu cel mult 63 de caractere, și nu poate începe sau se poate termina cu o cratimă.

## Firewall-ul

Firewall-ul este activat implicit și blochează tot traficul de intrare, cu o singură excepție: portul 53317, pentru ca partajarea de fișiere prin LocalSend (vezi [GUI-uri](20-guis.md)) să funcționeze din prima.

SSH, pentru conectarea de la distanță la această mașină, este dezactivat până când îl activezi cu _Setup > Security > SSH > Allow SSH Logins_, care pornește serviciul, deschide portul 22 cu limitarea frecvenței împotriva atacurilor prin forță brută și autorizează o cheie. Și Docker este restricționat, astfel încât containerele să nu se poată expune accidental lumii. Vezi [securitate](49-security.md#the-firewall) pentru povestea completă.

## Tailscale

[Tailscale](https://tailscale.com/) este un VPN de tip mesh care face simplă și sigură accesarea tuturor computerelor și serverelor tale prin internet. Instalează-l cu _Install > Service > Tailscale_.

Aceasta îți oferă un panou Tailscale în bara de sus, care conectează și deconectează tailnet-ul tău (numele folosit de Tailscale pentru rețeaua ta privată de mașini), schimbă conturile și alege un nod de ieșire. În acea listă apar atât propriile tale mașini, cât și regiunile Mullvad.

Panoul îți permite, de asemenea, să navighezi printre mașinile tale, iar acolo se găsește Taildrop, funcția de trimitere de fișiere a Tailscale:

| Tastă | Pe mașina selectată |
| --- | --- |
| `s` | Îi trimite fișiere |
| `c` | Îi copiază IP-ul |
| `n` | Îi copiază numele |
| `d` | Îi copiază numele DNS complet |

Echivalentul în terminal este `omarchy tailscale send <machine> [file...]`. Fișierele care îți sunt trimise ajung automat în `~/Downloads`, iar notificarea care anunță sosirea lor așteaptă până când dai clic pe ea pentru a o deschide sau până când o închizi, așa că un fișier care sosește cât timp ești plecat va fi tot acolo când te întorci.

Instalarea adaugă, de asemenea, o aplicație web pentru consola de administrare Tailscale.

### Accesarea unui alt tailnet

Tailscale se află pe un singur tailnet la un moment dat, așa că accesarea mașinilor de la serviciu din tailnet-ul tău de acasă înseamnă să comuți încolo și încoace. O punte te scutește de acest lucru. Alege cealaltă conexiune în panoul Tailscale și apasă `b` (sau butonul ei de punte), autentifică-te în aceea în browser, iar mașinile acesteia vor răspunde prin ssh la `<machine>.<tailnet>.local`, în timp ce Tailscale rămâne unde este:

```
ssh server.example.com.local
```

Aceasta acoperă tot ce trece prin ssh, cum ar fi git, rsync, scp și terminalele la distanță. Site-urile sale se deschid în Chromium, Chrome și Brave sub numele lor, cum ar fi `https://server.example.com` sau numele `ts.net` al mașinii, odată ce browserul repornește după crearea punții, lucru pe care Omarchy se oferă să îl facă pentru tine. Cât timp puntea este dezactivată, acele site-uri se conectează direct, așa că ele se deschid în continuare și atunci când Tailscale însuși se află pe acel tailnet. Puntea apare în celălalt tailnet ca o mașină de sine stătătoare, numită după aceasta, cu `-bridge` la final, și pornește din nou la fiecare autentificare, până când apeși `b` încă o dată. Aceasta o deconectează, ceea ce o lasă în lista de mașini a celuilalt tailnet ca fiind offline, până când cineva o elimină din consola de administrare. Mașinile acesteia apar și la Machines în panou, sub numele la care ssh le poate accesa, iar Taildrop funcționează acolo și cu propriile tale dispozitive, în ambele sensuri: le poți trimite fișiere din panou, iar ceea ce trimit ele punții ajunge în `~/Downloads` ca orice altceva. Echivalentul în terminal este `omarchy tailscale bridge add|remove|list`.

## Alte VPN-uri

Tailscale și NordVPN au programe de instalare în _Install > Service_ (vezi [aplicații și servicii comerciale](22-commercial-apps-services.md)). Pentru un VPN pe care angajatorul sau furnizorul ți-l oferă sub forma unui fișier de configurare, folosești NetworkManager direct din terminal. Panoul de rețea nu afișează conexiunile VPN, așa că activarea și dezactivarea lor au loc tot acolo.

**WireGuard** nu necesită nimic instalat. Cu fișierul `.conf` pe care l-ai primit:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Conexiunea primește numele fișierului. NetworkManager activează conectarea automată pentru tunelul importat. Pentru o conexiune pe care vrei să o pornești manual, rulează `nmcli connection modify work connection.autoconnect no`. Păstrează privat fișierul de configurare original, deoarece acesta conține cheia ta privată.

**OpenVPN** are nevoie mai întâi de pluginul NetworkManager, care nu este preinstalat:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` solicită numele de utilizator și parola, dacă VPN-ul le cere. Și `nmtui` poate activa sau dezactiva oricare dintre cele două tipuri, la _Activate a connection_.

## Când nu mai funcționează

Înainte de a reporni, încearcă să repornești separat componenta care dă probleme: _Update > Hardware > Wi-Fi_ din meniul Omarchy. Vezi [depanare](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Pentru a verifica dacă hardware-ul Wi-Fi și Bluetooth funcționează măcar, rulează `omarchy rollcall`. Vezi [funcționează tot hardware-ul meu?](50-troubleshooting.md#is-all-my-hardware-working).
