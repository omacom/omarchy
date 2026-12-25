# Rețele

Pentru a te conecta la Wi-Fi, fă clic pe pictograma de rețea din [bara de sus](09-the-top-bar.md) sau apasă `Super + Ctrl + N`. Panoul respectiv caută rețele Wi-Fi, arată puterea semnalului și se conectează. Ethernet nu are nevoie de nimic: îl conectezi și funcționează.

Dacă preferi să rămâi în terminal, `nmtui` îți oferă aceleași comenzi și există și un grup de comenzi `omarchy network`, prezentat [mai jos](#networking-from-the-terminal). În spate se află NetworkManager, serviciul standard de rețea din Linux.

## Conectarea la rețele Wi-Fi din hoteluri și aeroporturi

Hotelurile, aeroporturile și cafenelele îți permit adesea să te conectezi la Wi-Fi-ul lor, dar blochează accesul la internet până când te autentifici sau accepți termenii lor pe o pagină web. Omarchy observă când o rețea face asta.

1. Conectează-te la rețea ca de obicei, din panoul de rețea (`Super + Ctrl + N`).
2. Rețeaua este marcată _Autentificare necesară_, iar panoul afișează un buton _Conectează-te la rețea_. Fă clic pe el.
3. Pagina de autentificare a rețelei se deschide într-o fereastră plutitoare mică. Autentifică-te sau acceptă termenii.
4. Fereastra se închide singură după ce ești online.

Dacă folosești un nod de ieșire [Tailscale](#tailscale), Omarchy îl pune pe pauză cât timp te autentifici, deoarece pagina de autentificare nu poate fi accesată prin tunel, și reactivează același nod de ieșire după ce ești online. O notificare îți spune când le face pe amândouă.

Dacă panoul spune în schimb _Acces limitat la internet_, rețeaua nu are nicio pagină de autentificare de oferit. E conectată, dar internetul din spatele ei nu răspunde.

## Partajarea rețelei Wi-Fi

În loc să citești cu voce tare o parolă lungă, rulează _Configurare > Rețea > QR Code_ în meniul Omarchy (`Super + Space`) cât timp ești conectat la Wi-Fi. Astfel apare pe ecran un QR code pe care orice cameră de telefon îl poate scana pentru a se conecta. E unul dintre lucrurile pe care le vei folosi mai des decât te-ai aștepta, odată ce știi că e acolo.

Dacă ai de fapt nevoie de parola în sine, `omarchy network password <interface>` o afișează.

## Wi-Fi de la serviciu și de la universitate

Pentru eduroam sau Wi-Fi-ul de la serviciu, urmează instrucțiunile de configurare pentru Linux ale instituției tale. Folosește profilul de conexiune pe care îl oferă sau configurează în NetworkManager metoda de autentificare, certificatul de încredere și numele serverului pe care le specifică.

Panoul de rețea Omarchy și comanda sa Wi-Fi pot crea un profil PEAP/MSCHAPv2 dintr-un nume de utilizator și o parolă. Ambele lasă necompletate setările certificatului serverului, așa că computerul tău nu poate verifica dacă rețeaua aparține instituției tale.

## Rețele ascunse

O rețea care nu își difuzează numele nu va apărea în listă, așa că te conectezi la ea după nume, din terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Dacă ți se cere, introdu parola Wi-Fi. NetworkManager salvează conexiunea pentru data viitoare.

## Un IP static pe Ethernet

Ethernet își primește adresa automat. Dacă ai nevoie de una fixă, de exemplu pentru un server sau pentru o rețea fără DHCP, o setezi din terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` restabilește adresarea automată, iar `omarchy network ethernet status` arată viteza legăturii și adresa curentă. Dacă setezi DNS cu `--dns`, profilul cu fir păstrează acea setare. Pentru a restabili DNS-ul automat în tot sistemul, alege _Configurare > Rețea > DNS > DHCP_.

## Rețeaua din terminal

Tot ce face panoul de rețea are o comandă, care e și cea pe care o folosește agentul tău:

| Comandă | Ce face |
| --- | --- |
| `omarchy network wifi status` | Radio, conexiune, semnal, bandă și IP |
| `omarchy network wifi list --rescan` | Rețele din apropiere (`--known` pentru cele salvate) |
| `omarchy network wifi connect <ssid>` | Conectare la o rețea |
| `omarchy network wifi disconnect` | Părăsirea rețelei curente |
| `omarchy network wifi forget <ssid>` | Ștergerea unei rețele salvate |
| `omarchy network wifi on`, `off`, `toggle` | Radioul Wi-Fi |
| `omarchy network ethernet status` | Interfețe cu fir, viteza legăturii și IP |
| `omarchy network ethernet static`, `dhcp` | Adresă fixă sau automată |

Adaugă `--json` la majoritatea dintre ele pentru o ieșire pe care o poate citi un script.

## DNS

Omarchy folosește orice DNS primește rețeaua ta prin DHCP. Poți înlocui asta pentru întreaga mașină la _Configurare > Rețea > DNS_, unde Cloudflare și Google sunt la un clic distanță. Alege _Personalizat_ pentru a introduce propriile servere.

Din terminal, `omarchy dns` afișează furnizorul curent, iar `omarchy dns Cloudflare` setează unul.

## Fixarea benzii Wi-Fi

Dacă routerul tău pune 2.4GHz, 5GHz și 6GHz sub același nume de rețea, laptopul tău se va agăța uneori de cea lentă. `omarchy network band` arată pe ce bandă ești, iar `omarchy network band 5` o fixează. Folosește `auto` pentru a-l lăsa să aleagă din nou.

Asta fixează banda, nu un anumit punct de acces, așa că vei continua să te muți normal între AP-uri.

## Cât de rapidă e?

_Declanșator > Test de viteză > Rețea_ îți măsoară viteza reală de descărcare și încărcare cu o pereche de cadrane. Din terminal, e `omarchy network speedtest down` sau `up`. Măsoară prin serviciul propriu Omarchy și numără doar transferurile sale de test, așa că alte descărcări care rulează în același timp pot încetini rezultatul, dar nu sunt adăugate la el. (Lângă el în acel meniu se află un test de viteză pentru disc, dacă măsori celălalt blocaj.)

## Redenumirea computerului

Numele computerului tău e ceea ce văd alte mașini în rețea și în Tailscale. L-ai ales în timpul configurării și îl schimbi cu _Configurare > Rețea > Hostname_ în meniul Omarchy sau cu `omarchy setup hostname workshop` într-un terminal.

Un nume poate folosi litere, cifre și cratime, până la 63 de caractere, și nu poate începe sau se termina cu o cratimă.

## Firewallul

Firewallul e activat în mod implicit și blochează tot traficul de intrare, cu o singură excepție: portul 53317, pentru ca partajarea de fișiere prin LocalSend (vezi [interfețele grafice](20-guis.md)) să funcționeze din prima.

SSH, pentru conectarea de la distanță la această mașină, e dezactivat până când îl activezi cu _Configurare > Securitate > SSH > Permite autentificările_, care pornește serviciul, deschide portul 22 cu limitare de frecvență împotriva atacurilor brute force și autorizează o cheie. Și Docker e restricționat, așa că containerele nu se pot expune accidental lumii. Vezi [securitate](49-security.md#the-firewall) pentru întreaga poveste.

## Tailscale

[Tailscale](https://tailscale.com/) e un VPN mesh care face ca accesarea tuturor computerelor și serverelor tale prin internet să fie simplă și sigură. Instalează-l cu _Instalare > Serviciu > Tailscale_.

Asta îți oferă un panou Tailscale în bara de sus, care conectează și deconectează tailnet-ul tău (numele dat de Tailscale rețelei tale private de mașini), comută conturile și alege un nod de ieșire. Atât mașinile tale, cât și regiunile Mullvad apar în lista aceea.

Panoul îți permite și să răsfoiești mașinile, iar acolo se află Taildrop, sistemul de trimitere de fișiere al Tailscale:

| Tastă | Pe mașina selectată |
| --- | --- |
| `s` | Trimite-i fișiere |
| `c` | Copiază-i IP-ul |
| `n` | Copiază-i numele |
| `d` | Copiază-i numele DNS complet |

Echivalentul în terminal e `omarchy tailscale send <machine> [file...]`. Fișierele trimise ție ajung automat în `~/Downloads`, iar notificarea care anunță o sosire așteaptă până când faci clic pe ea pentru a o deschide sau o închizi, așa că un fișier care apare cât timp ești plecat e tot acolo când te întorci.

Instalarea adaugă și o aplicație web pentru consola de administrare Tailscale.

### Accesarea unui alt tailnet

Tailscale e pe un singur tailnet la un moment dat, așa că accesarea mașinilor de la serviciu din tailnet-ul de acasă înseamnă să comuți înainte și înapoi. O punte te scutește de asta. Alege cealaltă conexiune în panoul Tailscale și apasă `b` (sau butonul său de punte), autentifică-te la ea în browser, iar mașinile ei răspund prin ssh la `<machine>.<tailnet>.local` cât timp Tailscale rămâne unde e:

```
ssh server.example.com.local
```

Asta acoperă tot ce trece prin ssh, cum ar fi git, rsync, scp și terminalele de la distanță. Și depozitele Git de la distanță precum `https://server.example.com/app.git` funcționează, pe portul standard. Site-urile sale se deschid în Chromium, Chrome și Brave după numele lor proprii, precum `https://server.example.com` sau numele `ts.net` al mașinii, după ce browserul repornește în urma conectării punții, lucru pe care Omarchy se oferă să îl facă pentru tine. Cât timp puntea e oprită, acele site-uri se conectează direct, așa că se deschid în continuare și când Tailscale însuși e pe acel tailnet. Puntea apare în celălalt tailnet ca o mașină de sine stătătoare, numită după aceasta, cu `-bridge` la sfârșit, și pornește din nou la fiecare autentificare până când apeși din nou `b`. Asta o deconectează, ceea ce o lasă în lista de mașini a celuilalt tailnet ca offline până când cineva o elimină din consola de administrare. Mașinile sale apar și la Machines în panou, cu numele la care le accesează ssh, iar Taildrop funcționează cu dispozitivele tale proprii de acolo în ambele sensuri: trimite-le fișiere din panou, iar ce trimit ele punții ajunge în `~/Downloads` ca orice altceva. Echivalentul în terminal e `omarchy tailscale bridge add|remove|list`.

## Alte VPN-uri

Tailscale și NordVPN au programe de instalare la _Instalare > Serviciu_ (vezi [aplicații și servicii comerciale](22-commercial-apps-services.md)). Pentru un VPN pe care angajatorul sau furnizorul ți-l oferă ca fișier de configurare, folosești NetworkManager direct din terminal. Panoul de rețea nu listează conexiunile VPN, așa că pornirea și oprirea lor se face tot acolo.

**WireGuard** nu are nevoie de nimic instalat. Cu fișierul `.conf` pe care l-ai primit:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Conexiunea e numită după fișier. NetworkManager activează conectarea automată pentru tunelul importat. Pentru o conexiune pe care vrei să o pornești manual, rulează `nmcli connection modify work connection.autoconnect no`. Păstrează privat fișierul de configurare original, deoarece conține cheia ta privată.

**OpenVPN** are nevoie mai întâi de pluginul NetworkManager, care nu e preinstalat:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` cere numele de utilizator și parola dacă VPN-ul le vrea. Și `nmtui` poate porni și opri oricare dintre cele două tipuri, la _Activează o conexiune_.

## Când nu mai funcționează

Înainte să repornești, încearcă să repornești singură componenta problematică: _Actualizare > Hardware > Wi-Fi_ în meniul Omarchy. Vezi [depanare](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Pentru a verifica dacă hardware-ul Wi-Fi și Bluetooth funcționează măcar, rulează `omarchy rollcall`. Vezi [funcționează tot hardware-ul meu?](50-troubleshooting.md#is-all-my-hardware-working).
