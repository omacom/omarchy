# Securitate

Omarchy tratează securitatea extrem de serios. Acesta este menit să fie un sistem de operare pe care îl poți folosi pentru a face _Muncă Reală_ în _Lumea Reală_. Unde pierderea unui laptop nu poate duce la o urgență de securitate. Așadar, iată ce facem:

1. *Criptarea completă a discului este mereu activată*: Acesta este cel mai important pas pentru securizarea protecției fizice a datelor tale. Dacă computerul tău este pierdut sau furat, datele sunt complet criptate folosind LUKS (Linux Unified Key Setup) standard.
2. *Firewallul este activat implicit*: Tot traficul de intrare este blocat implicit, cu câteva excepții: portul 53317 pentru [LocalSend](https://localsend.org/); interogările DNS către resolverul propriu al computerului, la adresa bridge-ului Docker (172.17.0.1), acceptate din intervalele de adrese private pe care Docker le oferă containerelor sale; și DNS multicast (portul 5353), care permite imprimantelor și altor dispozitive din rețeaua ta să se găsească între ele și anunță, de asemenea, numele computerului tău acolo. Pe lângă acestea, firewallul păstrează permisiunile standard UFW pentru ping, obținerea unei adrese de la routerul tău (DHCP) și descoperirea UPnP. Chiar și ssh este dezactivat până când îl activezi prin _Configurare > Securitate > SSHD_, care îți autorizează cheia SSH, dezactivează autentificările cu parolă și abia apoi deschide portul 22 (cu rată limitată împotriva atacurilor brute force). Blocăm chiar și accesul Docker folosind configurația [ufw-docker](https://github.com/chaifeng/ufw-docker), pentru a împiedica expunerea accidentală a containerelor tale către lume.
3. *Arch are mereu cele mai recente actualizări*: Arch, distribuția de bază pe care este construit Omarchy, este o distribuție rolling. Aceasta înseamnă că orice vulnerabilitate de securitate descoperită și reparată în orice pachet devine rapid disponibilă pentru instalare folosind `omarchy-update`. În acest fel, rulezi mereu cele mai recente și mai sigure versiuni ale tuturor lucrurilor.
4. *Omarchy își menține propriile pachete și propria oglindă*: Implicit, Omarchy se bazează doar pe pachete din depozitele proprii Arch core/extra/multilib (ale Arch Linux ARM pe mașinile ARM) și din propriul său Omarchy Package Repository. Poți instala software direct din AUR, dar instalarea de bază nu face acest lucru — doar câteva instalări opționale, cum ar fi browserele terțe, preiau pachete din AUR.
5. *Cloudflare ne protejează de DDoS*: Infrastructura de distribuție Omarchy — imaginile ISO, pachetele Omarchy, oglinda Arch — este protejată în spatele formidabilului scut DDoS al Cloudflare și găzduită pe CDN-ul lor. Acest lucru oferă o disponibilitate superbă.

## Schimbarea parolelor tale

Pe o instalare criptată ai două parole: cea care deblochează unitatea la pornire și cea cu care te autentifici și folosești `sudo`. Configurarea le face să fie identice. _Actualizare > Parolă_ din meniul Omarchy le schimbă pe amândouă deodată, astfel încât să rămână identice: solicită parola actuală a unității, apoi pe cea nouă, o schimbă pe cea a unității și apoi setează parola ta de autentificare astfel încât să corespundă. Fără criptarea unității, schimbă doar parola ta de autentificare. Dacă o schimbare este întreruptă, rulează din nou _Actualizare > Parolă_: solicită parola care deblochează acum unitatea, finalizează schimbarea și setează parola ta de autentificare la aceasta. Pentru a schimba parola altei unități criptate, rulează `omarchy-drive-password` într-un terminal.

## Predarea unei mașini pe care ai folosit-o deja

Dacă îți predai mașina altcuiva, nu trebuie să o reinstalezi. Rulează _Eliminare > Resetare din fabrică_ din meniul Omarchy, tastează `reset` pentru confirmare, introdu parola de criptare a unității dacă ți se solicită și repornește. Acest lucru șterge fiecare cont de utilizator și tot ce se află în `/home`, elimină toate pachetele și modificările de sistem pe care le-ai făcut de la instalare și șterge identitatea mașinii — conexiuni de rețea, chei de gazdă și tot. Ceea ce pornește din nou este asistentul de configurare de la prima pornire, pregătit ca noul său proprietar să își introducă propriul nume, propria parolă și propria parolă de criptare.

Funcționează prin restaurarea instantaneului de referință pe care îl face programul de instalare, așa că este disponibil doar pe mașinile instalate de pe ISO-ul Omarchy. Iar pe o unitate instalată fără criptare, așa cum permiteau programele de instalare mai vechi, o resetare înseamnă ștergere, nu ștergere securizată, așa că, dacă datele erau sensibile, fă în schimb o instalare proaspătă.

## Sudo fără parolă

Uneori vrei ca `sudo` să nu te mai întrebe, cel mai adesea atunci când un agent AI face o perioadă lungă de lucru de sistem pentru tine. _Configurare > Securitate > Sudo fără parolă_ te întreabă cât timp să permită accesul: **15 minute**, **1 oră**, **1 zi** sau **Permanent**. O pictogramă roșie de avertizare apare lângă ceilalți indicatori din bara de meniu cât timp accesul este activ. Dă clic pe ea sau rulează din nou comanda pentru a dezactiva accesul. Poți, de asemenea, să treci propriul număr de minute (de la 1 la 1440) cu `omarchy-sudo-passwordless 30` sau să folosești `omarchy-sudo-passwordless permanent`.

Accesul temporizat expiră automat, inclusiv imediat după reluarea dintr-o suspendare care a depășit termenul-limită. Repornirea computerului îl încheie mai devreme. Accesul permanent supraviețuiește repornirilor și rămâne activat până când îl dezactivezi.

Actualizarea sau eliminarea pachetului de setări Omarchy încheie orice acordare temporară înainte ca suportul său pentru expirare să se schimbe. Dacă comanda raportează o eroare de autorizare sau de curățare, rezolv-o înainte de a încerca să activezi o altă acordare; o eroare nu înseamnă că accesul fără parolă este inactiv.

Fii lucid în privința acestui lucru: cât timp este activat, orice rulează sub utilizatorul tău poate face orice ca root, fără să fie întrebat. Acesta este întregul scop și este, de asemenea, întregul risc.

## Autentificare fără parolă

Unele mașini trebuie să pornească fără nimeni acolo care să tasteze parola discului: o mașină la distanță, un server de acasă sau una pe care ai încredințat-o unui agent. _Configurare > Securitate > Autentificare fără parolă_ pune în imaginea de pornire o cheie care deblochează discul, astfel încât mașina pornește direct pe desktopul tău, pentru **Următoarea pornire**, pentru **Următoarele 3 porniri** sau **Mereu**. Nici trezirea din repaus nu îți mai cere parola. Rulează-l din nou pentru a-l dezactiva, ceea ce elimină cheia de pe disc.

Cât timp este activat, criptarea nu mai protejează mașina împotriva cuiva care o ia: cheia călătorește odată cu ea. Activează-l doar atât timp cât ai nevoie de el.

## Chei de semnare

Cheia publică pentru toate semnăturile ISO și pachetele din depozitul Omarchy este `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifică la openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pachetul `omarchy/omarchy-keyring` o conține, de asemenea, și va fi folosit pentru a distribui fără probleme orice eventuale actualizări.

Poți găsi semnătura pentru orice versiune ISO adăugând `.sig` la URL-ul său, cum ar fi `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` sau `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
