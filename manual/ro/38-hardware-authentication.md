# Autentificare hardware

Nu trebuie să-ți tastezi parola de fiecare dată. Omarchy te poate autentifica cu senzorul de amprentă al laptopului sau cu o cheie de securitate FIDO2. Ambele se configurează din meniul Omarchy (`Super + Space`).

| | Amprentă | Cheie FIDO2 |
| --- | --- | --- |
| Deblocare din ecranul de blocare | Da | Nu |
| `sudo` în terminal | Da | Da |
| Solicitări de autorizare a sistemului | Da | Da |

### Autentificare cu amprentă

Rulează _Configurare > Securitate > Amprentă_ în meniul Omarchy. Se deschide o amprentă pe tot ecranul care se umple pe măsură ce atingi senzorul. În spate, Omarchy instalează pachetul pentru amprentă, îți înregistrează amprenta și o verifică.

De atunci, îți poți folosi amprenta pentru a debloca din ecranul de blocare (pe care îl poți activa cu `Super + Ctrl + L`), pentru a intra în modul sudo și pentru a autoriza solicitările sistemului.

Câteva lucruri de știut:

- Odată ce ecranul de blocare a stins afișajul, senzorul intră în repaus pentru a economisi energie, așa că trezește ecranul cu orice tastă sau cu touchpadul înainte să-l atingi.
- Când capacul laptopului este închis, solicitarea amprentei este sărită automat, așa că ajungi direct la solicitarea parolei, în loc să aștepți un senzor la care nu poți ajunge.
- Dacă altfel trebuie să lucrezi pe o tastatură externă care nu are senzor, apasă `Ctrl + C` când `sudo` îți cere amprenta.

Elimină autentificarea cu amprentă cu _Eliminare > Securitate > Amprentă_.

### Autentificare FIDO2

Dacă folosești un dispozitiv FIDO2, configurează-l cu _Configurare > Securitate > Cheie de securitate_. Acoperă `sudo` și solicitările de autorizare a sistemului, dar nu și deblocarea computerului.

Elimină-l cu _Eliminare > Securitate > Cheie de securitate_.
