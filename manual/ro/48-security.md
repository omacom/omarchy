# Securitate

Omarchy ia securitatea extrem de în serios. Acesta este menit să fie un sistem de operare pe care îl poți folosi pentru a face _Muncă Adevărată_ în _Lumea Reală_. Unde pierderea unui laptop nu poate duce la o urgență de securitate. Așadar, iată ce facem:

1. *Criptarea completă a discului este întotdeauna activată*: Acesta este cel mai important pas pentru asigurarea protecției fizice a datelor tale. Dacă computerul tău este pierdut sau furat, datele sunt complet criptate folosind LUKS standard (Linux Unified Key Setup).
2. *Firewall-ul este activat în mod implicit*: Tot traficul de intrare este blocat în mod implicit, cu câteva excepții: portul 53317 pentru [LocalSend](https://localsend.org/); interogări DNS către resolverul propriu al computerului la adresa bridge Docker (172.17.0.1), acceptate din intervalele de adrese private pe care Docker le atribuie containerelor sale; și DNS multicast (portul 5353), care permite imprimantelor și altor dispozitive din rețeaua ta să se găsească reciproc și, de asemenea, anunță acolo numele computerului tău. Pe lângă acestea, firewall-ul păstrează permisiunile standard UFW pentru ping, obținerea unei adrese de la routerul tău (DHCP) și descoperirea UPnP. Chiar și ssh este dezactivat până când îl activezi prin _Setup > Security > SSHD_, care autorizează cheia ta SSH, dezactivează autentificările cu parolă și abia apoi deschide portul 22 (limitat ca rată împotriva atacurilor brute force). Blocăm chiar și accesul Docker folosind configurația [ufw-docker](https://github.com/chaifeng/ufw-docker) pentru a împiedica expunerea accidentală a containerelor tale către lume.
3. *Arch are întotdeauna cele mai recente actualizări*: Arch, distribuția de bază pe care este construit Omarchy, este o distribuție rolling. Asta înseamnă că orice vulnerabilitate de securitate descoperită și remediată în orice pachet este disponibilă rapid pentru instalare folosind `omarchy-update`. În felul acesta rulezi întotdeauna cele mai recente și mai sigure versiuni ale tuturor lucrurilor.
4. *Omarchy își întreține propriile pachete și mirror*: Omarchy se bazează în mod implicit doar pe pachete din depozitele proprii core/extra/multilib ale Arch (cele ale Arch Linux ARM pe mașinile ARM, plus Asahi ALARM pe Apple Silicon) și din propriul său Omarchy Package Repository. Poți instala software direct din AUR, dar instalarea de bază nu o face — doar câteva instalări opționale, cum ar fi browserele terțe, preiau din AUR.
5. *Cloudflare ne protejează de DDoS*: Infrastructura de distribuție Omarchy — imaginile ISO, pachetele Omarchy, mirror-ul Arch — este protejată în spatele formidabilului scut DDoS al Cloudflare și găzduită pe CDN-ul lor. Acest lucru oferă o disponibilitate superbă.

## Schimbarea parolelor tale

Ai două parole la o instalare criptată: cea care deblochează unitatea la pornire și cea cu care te autentifici și folosești `sudo`. Setup le face identice. _Update > Password_ din meniul Omarchy le schimbă pe amândouă odată, astfel încât să rămână identice: îți cere parola actuală a unității, apoi pe cea nouă, o schimbă pe cea a unității și apoi setează parola ta de autentificare să se potrivească. Fără criptarea unității, schimbă doar parola ta de autentificare. Dacă o schimbare este întreruptă, rulează din nou _Update > Password_: îți cere parola care deblochează unitatea acum, finalizează schimbarea și setează parola ta de autentificare la aceasta. Pentru a schimba parola altei unități criptate, rulează `omarchy-drive-password` într-un terminal.

## Predarea unei mașini pe care ai folosit-o deja

Dacă predai mașina ta altcuiva, nu trebuie să o reinstalezi. Rulează _Remove > Factory Reset_ în meniul Omarchy, tastează `reset` pentru confirmare, introdu parola de criptare a unității dacă ți se cere și repornește. Asta șterge fiecare cont de utilizator și tot ce se află în `/home`, aruncă toate pachetele și modificările de sistem pe care le-ai făcut de la instalare și șterge identitatea mașinii — conexiuni de rețea, chei de gazdă și tot. Ce revine este expertul de configurare de la prima pornire, gata ca noul său proprietar să își introducă propriul nume, propria parolă și propria parolă de criptare.

Funcționează prin restaurarea instantaneului de referință pe care îl face programul de instalare, așa că este disponibil doar pe mașinile instalate de pe ISO-ul Omarchy. Și pe o unitate instalată fără criptare, așa cum permiteau programele de instalare mai vechi, o resetare este o ștergere, nu o ștergere sigură, așa că, dacă datele au fost sensibile, fă în schimb o instalare proaspătă.

## sudo fără parolă

Uneori vrei ca `sudo` să nu mai ceară, cel mai adesea atunci când un agent AI face pentru tine o perioadă lungă de lucru pe sistem. _Setup > Security > Passwordless Sudo_ întreabă cât timp să permiți accesul: **15 minute**, **1 oră**, **1 zi** sau **Permanent**. O pictogramă roșie de avertizare apare lângă ceilalți indicatori din bara de meniu cât timp accesul este activ. Fă clic pe ea sau rulează din nou comanda pentru a dezactiva accesul. Poți, de asemenea, să treci propriul număr de minute (de la 1 la 1440) cu `omarchy-sudo-passwordless 30` sau să folosești `omarchy-sudo-passwordless permanent`.

Accesul temporizat expiră automat, inclusiv imediat după reluarea dintr-o suspendare care a depășit termenul-limită. Repornirea computerului îl încheie mai devreme. Accesul permanent supraviețuiește repornirilor și rămâne activat până când îl dezactivezi.

Actualizarea sau eliminarea pachetului de setări Omarchy încheie orice acordare temporară înainte ca suportul său de expirare să se schimbe. Dacă comanda raportează o eroare de autorizare sau de curățare, rezolv-o înainte de a încerca să activezi o altă acordare; o eroare nu înseamnă că accesul fără parolă este inactiv.

Fii lucid în privința acestui lucru: cât timp este activat, orice rulează sub utilizatorul tău poate face orice ca root fără să fie întrebat. Acesta este întregul scop și este, de asemenea, întregul risc.

## Autentificare fără parolă

Unele mașini trebuie să pornească fără nimeni acolo care să tasteze parola discului: o mașină la distanță, un server de acasă sau una pe care ai predat-o unui agent. _Setup > Security > Passwordless Login_ pune o cheie care deblochează discul în imaginea de pornire, astfel încât mașina pornește direct la desktopul tău, pentru **Următoarea pornire**, **Următoarele 3 porniri** sau **Întotdeauna**. Și trezirea din somn încetează să îți mai ceară parola. Rulează-l din nou pentru a-l dezactiva, ceea ce elimină cheia de pe disc.

Cât timp este activat, criptarea nu mai protejează mașina împotriva cuiva care o ia: cheia călătorește cu ea. Activează-l doar atât timp cât ai nevoie de el.

## Chei de semnare

Cheia publică pentru toate semnăturile ISO și pentru pachetul din depozitul Omarchy este `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifică la openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pachetul `omarchy/omarchy-keyring` o conține, de asemenea, și va fi folosit pentru a implementa fără probleme orice eventuale actualizări.

Poți găsi semnătura pentru orice lansare ISO adăugând `.sig` la URL-ul său, cum ar fi `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` sau `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
