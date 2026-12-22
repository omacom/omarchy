# Rețea

Pentru a te conecta la Wi-Fi, fă clic pe pictograma de rețea din [bara superioară](09-the-top-bar.md) sau apasă `Super + Ctrl + N`. Acel panou scanează rețelele Wi-Fi, arată puterea semnalului și te conectează. Ethernet nu are nevoie de nimic: îl conectezi și funcționează.

Dacă preferi să rămâi în terminal, `nmtui` îți oferă aceleași comenzi, iar mai există și un grup de comenzi `omarchy network`, prezentat [mai jos](#networking-from-the-terminal). În spate se află NetworkManager, serviciul standard de rețea de pe Linux.

## Autentificarea pe rețelele Wi-Fi de hotel și aeroport

Hotelurile, aeroporturile și cafenelele te lasă adesea să te alături rețelei lor Wi-Fi, dar blochează accesul la internet până când te autentifici sau accepți condițiile lor pe o pagină web. Omarchy observă când o rețea face asta.

1. Conectează-te la rețea ca de obicei, din panoul de rețea (`Super + Ctrl + N`).
2. Rețeaua este marcată _Autentificare necesară_, iar panoul afișează un buton _Autentificare în rețea_. Fă clic pe el.
3. Pagina de autentificare a rețelei se deschide într-o fereastră plutitoare mică. Autentifică-te sau acceptă condițiile.
4. Fereastra se închide singură odată ce ești online.

Dacă folosești un nod de ieșire [Tailscale](#tailscale), Omarchy îl pune pe pauză cât timp te autentifici, pentru că pagina de autentificare nu poate fi accesată prin tunel, și reactivează același nod de ieșire odată ce ești online. O notificare te anunță când face ambele lucruri.

Dacă panoul spune în schimb _Acces limitat la internet_, rețeaua nu are nicio pagină de autentificare de oferit. Este conectată, dar internetul din spatele ei nu răspunde.

## Partajarea rețelei tale Wi-Fi

În loc să citești cu voce tare o parolă lungă, deschide _Configurare > Rețea > Cod QR_ în meniul Omarchy (`Super + Space`) cât timp ești conectat la Wi-Fi. Astfel pui pe ecran un cod QR pe care orice cameră de telefon îl poate scana pentru a se alătura rețelei. E unul dintre acele lucruri pe care le vei folosi mai des decât te-ai aștepta odată ce știi că există.

Dacă ai nevoie de parola propriu-zisă, `omarchy network password <interface>` o afișează.

## Wi-Fi de la serviciu și de la universitate

Pentru eduroam sau pentru Wi-Fi-ul de la serviciu, urmează instrucțiunile de configurare pentru Linux ale instituției tale. Folosește profilul de conexiune pe care ți-l oferă sau configurează în NetworkManager metoda de autentificare, certificatul de încredere și numele serverului pe care le specifică.

Panoul de rețea Omarchy și comanda sa Wi-Fi pot crea un profil PEAP/MSCHAPv2 dintr-un nume de utilizator și o parolă. Ambele lasă necompletate setările certificatului serverului, așa că computerul tău nu poate verifica dacă rețeaua aparține într-adevăr instituției tale.

## Rețele ascunse

O rețea care nu își difuzează numele nu va apărea în listă, așa că te alături ei după nume, din terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Dacă ți se cere, introdu parola Wi-Fi. NetworkManager salvează conexiunea pentru data viitoare.

## O adresă IP statică pe Ethernet

Ethernet își primește adresa automat. Dacă ai nevoie de una fixă, de exemplu pentru un server sau pentru o rețea fără DHCP, o setezi din terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` restabilește adresarea automată, iar `omarchy network ethernet status` arată viteza legăturii și adresa curentă. Dacă setezi DNS cu `--dns`, profilul cu fir păstrează acea setare. Pentru a restabili DNS-ul automat la nivelul întregului sistem, alege _Configurare > Rețea > DNS > DHCP_.

## Rețeaua din terminal

Tot ce face panoul de rețea are o comandă, care este și cea pe care o folosește agentul tău:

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

Omarchy folosește DNS-ul pe care rețeaua ta ți-l oferă prin DHCP. Poți înlocui această setare pentru întregul computer în _Configurare > Rețea > DNS_, unde Cloudflare și Google sunt la un clic distanță. Alege _Personalizat_ pentru a introduce propriile tale servere.

Din terminal, `omarchy dns` afișează furnizorul curent, iar `omarchy dns Cloudflare` setează unul.

## Fixarea benzii Wi-Fi

Dacă routerul tău pune 2.4GHz, 5GHz și 6GHz sub același nume de rețea, laptopul tău se va agăța uneori de cea lentă. `omarchy network band` arată pe ce bandă ești, iar `omarchy network band 5` o fixează. Folosește `auto` pentru a-l lăsa să aleagă din nou.

Aceasta fixează banda, nu un anumit punct de acces, așa că vei continua să te muți normal între AP-uri.

## Cât de rapidă este?

_Declanșator > Test de viteză > Test de viteză a rețelei_ îți măsoară viteza reală de descărcare și de încărcare cu o pereche de cadrane. Din terminal, comanda este `omarchy network speedtest down` sau `up`. Măsurarea se face prin serviciul propriu al Omarchy și contorizează doar transferurile sale de test, așa că alte descărcări care rulează în același timp pot încetini rezultatul, dar nu sunt adăugate la el. (Lângă el în acel meniu se află și un test de viteză pentru disc, dacă măsori și celălalt punct de blocaj.)

## Redenumirea computerului tău

Numele computerului tău este cel pe care celelalte computere îl văd în rețea și în Tailscale. L-ai ales în timpul configurării și îl schimbi cu _Configurare > Rețea > Nume gazdă_ în meniul Omarchy sau cu `omarchy setup hostname workshop` într-un terminal.

Un nume poate folosi litere, cifre și cratime, până la 63 de caractere, și nu poate începe sau se poate termina cu o cratimă.

## Firewallul

Firewallul este activat în mod implicit și blochează tot traficul de intrare, cu o singură excepție: portul 53317, pentru ca partajarea de fișiere prin LocalSend (vezi [interfețele grafice](20-guis.md)) să funcționeze din prima.

SSH, pentru autentificarea de la distanță pe acest computer, este dezactivat până când îl activezi cu _Configurare > Securitate > SSH > Permite autentificări SSH_, ceea ce pornește serviciul, deschide portul 22 cu limitare de frecvență împotriva atacurilor prin forță brută și autorizează o cheie. Și Docker este restricționat, așa că containerele nu se pot expune accidental lumii. Vezi [securitate](49-security.md#the-firewall) pentru toată povestea.

## Tailscale

[Tailscale](https://tailscale.com/) este un VPN de tip mesh care face accesarea tuturor computerelor și serverelor tale prin internet simplă și sigură. Îl instalezi cu _Instalare > Serviciu > Tailscale_.

Asta îți oferă un panou Tailscale în bara superioară, care conectează și deconectează tailnet-ul tău (numele folosit de Tailscale pentru rețeaua ta privată de computere), schimbă conturile și alege un nod de ieșire. Atât computerele tale, cât și regiunile Mullvad apar în acea listă.

Panoul îți răsfoiește și computerele, iar acolo se află Taildrop, funcția de trimitere de fișiere a Tailscale:

| Tastă | Pe computerul selectat |
| --- | --- |
| `s` | Trimite-i fișiere |
| `c` | Copiază-i adresa IP |
| `n` | Copiază-i numele |
| `d` | Copiază-i numele DNS complet |

Echivalentul în terminal este `omarchy tailscale send <machine> [file...]`. Fișierele care ți se trimit ajung automat în `~/Downloads`, iar notificarea care anunță o sosire așteaptă până când faci clic pe ea pentru a o deschide sau o închizi, așa că un fișier care apare cât timp ești plecat este tot acolo când te întorci.

Instalarea adaugă și o aplicație web pentru consola de administrare Tailscale.

### Accesarea unei alte rețele tailnet

Tailscale se află pe un singur tailnet la un moment dat, așa că accesarea computerelor de la serviciu din tailnet-ul tău de acasă înseamnă să comuți înainte și înapoi. O punte te scutește de asta. Alege cealaltă conexiune în panoul Tailscale și apasă `b` (sau butonul său de punte), autentifică-te la ea în browser, iar computerele ei răspund prin ssh la `<machine>.<tailnet>.local` în timp ce Tailscale rămâne unde este:

```
ssh server.example.com.local
```

Asta acoperă tot ce trece prin ssh, cum ar fi git, rsync, scp și terminalele la distanță. Și depozitele Git la distanță, cum ar fi `https://server.example.com/app.git`, funcționează, pe portul standard. Site-urile sale se deschid în Chromium, Chrome și Brave după numele lor proprii, cum ar fi `https://server.example.com` sau numele `ts.net` al computerului, odată ce browserul repornește după crearea punții, lucru pe care Omarchy se oferă să îl facă pentru tine. Cât timp puntea este căzută, acele site-uri se conectează direct, așa că se deschid în continuare când Tailscale însuși se află pe acel tailnet. Puntea apare în celălalt tailnet ca un computer de sine stătător, numit după acesta, cu `-bridge` la sfârșit, și pornește din nou la fiecare autentificare până când apeși `b` încă o dată. Asta o deconectează, ceea ce o lasă în lista de computere a celuilalt tailnet ca offline până când cineva o elimină din consola de administrare. Computerele sale apar și sub Computere în panou, cu numele la care ssh le accesează, iar Taildrop funcționează cu dispozitivele tale proprii de acolo în ambele sensuri: trimite-le fișiere din panou, iar ceea ce trimit ele punții ajunge în `~/Downloads` ca orice altceva. Echivalentul în terminal este `omarchy tailscale bridge add|remove|list`.

## Alte VPN-uri

Tailscale și NordVPN au programe de instalare în _Instalare > Serviciu_ (vezi [aplicații și servicii comerciale](22-commercial-apps-services.md)). Pentru un VPN pe care angajatorul sau furnizorul ți-l oferă ca fișier de configurare, folosești NetworkManager direct din terminal. Panoul de rețea nu listează conexiunile VPN, așa că activarea și dezactivarea lor se fac tot acolo.

**WireGuard** nu are nevoie de nimic instalat. Cu fișierul `.conf` care ți-a fost dat:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Conexiunea este numită după fișier. NetworkManager activează conectarea automată pentru tunelul importat. Pentru o conexiune pe care vrei să o pornești manual, rulează `nmcli connection modify work connection.autoconnect no`. Păstrează fișierul de configurare original privat, pentru că conține cheia ta privată.

**OpenVPN** are nevoie mai întâi de pluginul NetworkManager, care nu este preinstalat:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` cere numele de utilizator și parola dacă VPN-ul le vrea. Și `nmtui` poate activa și dezactiva oricare dintre cele două tipuri, în _Activează o conexiune_.

## Când nu mai funcționează

Înainte de a reporni computerul, încearcă să repornești doar componenta problematică: _Actualizare > Hardware > Wi-Fi_ în meniul Omarchy. Vezi [depanare](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Pentru a verifica dacă hardware-ul Wi-Fi și Bluetooth funcționează măcar, rulează `omarchy rollcall`. Vezi [funcționează tot hardware-ul meu?](50-troubleshooting.md#is-all-my-hardware-working).
