# Securitate

Omarchy tratează securitatea extrem de serios. Acesta este menit să fie un sistem de operare pe care îl poți folosi pentru a face _Muncă Adevărată_ în _Lumea Reală_. Unde pierderea unui laptop nu poate duce la o urgență de securitate. Deci iată ce facem:

1. *Criptarea completă a discului este activată implicit*: Acesta este cel mai important pas pentru securizarea protecției fizice a datelor tale. Dacă computerul tău este pierdut sau furat, datele sunt complet criptate folosind LUKS (Linux Unified Key Setup) standard. Programul de instalare îți permite să renunți la aceasta pentru mașinile de unică folosință (vezi [Noțiuni introductive](02-getting-started.md)); o instalare fără criptare nu are deloc această protecție, iar oricine deține discul îl poate citi.
2. *Firewall-ul este activat implicit*: Tot traficul de intrare este blocat implicit, cu câteva excepții: portul 53317 pentru [LocalSend](https://localsend.org/); interogările DNS către propriul resolver al computerului la adresa bridge Docker (172.17.0.1), acceptate din intervalele de adrese private pe care Docker le oferă containerelor sale; și DNS multicast (portul 5353), care permite imprimantelor și altor dispozitive din rețeaua ta să se găsească reciproc și, de asemenea, anunță numele computerului tău acolo. Pe lângă acestea, firewall-ul păstrează permisiunile standard UFW pentru ping, obținerea unei adrese de la routerul tău (DHCP) și descoperirea UPnP. Chiar și ssh este dezactivat până când îl activezi prin _Setup > Security > SSHD_, care autorizează cheia ta SSH, dezactivează autentificările cu parolă și abia apoi deschide portul 22 (cu limitare de rată împotriva atacurilor de tip brute force). Blocăm chiar și accesul Docker folosind configurația [ufw-docker](https://github.com/chaifeng/ufw-docker) pentru a împiedica expunerea accidentală a containerelor tale către lume.
3. *Arch are întotdeauna cele mai recente actualizări*: Arch, distribuția subiacentă pe care este construit Omarchy, este o distribuție rolling. Aceasta înseamnă că orice vulnerabilitate de securitate descoperită și corectată în orice pachet este disponibilă rapid pentru instalare folosind `omarchy-update`. În acest fel rulezi întotdeauna cele mai recente și mai sigure versiuni ale tuturor lucrurilor.
4. *Omarchy își menține propriile pachete și propria oglindă*: Omarchy se bazează implicit doar pe pachete din propriile depozite core/extra/multilib ale Arch (cele Arch Linux ARM pe mașinile ARM, plus Asahi ALARM pe Apple Silicon) și din propriul său Omarchy Package Repository. Poți instala software direct din AUR, dar instalarea de bază nu o face — doar câteva instalări opționale, cum ar fi browserele terțe, preiau din AUR.
5. *Cloudflare ne protejează de DDoS*: Infrastructura de distribuție Omarchy — ISO-urile, pachetele Omarchy, oglinda Arch — este protejată în spatele formidabilului scut DDoS al Cloudflare și găzduită pe CDN-ul lor. Acest lucru oferă o disponibilitate superbă.

## Schimbarea parolelor tale

Ai două parole la o instalare criptată: cea care deblochează discul la pornire și cea cu care te autentifici și folosești `sudo`. Setup le face identice. _Update > Password_ din meniul Omarchy le schimbă pe ambele simultan, astfel încât să rămână identice: cere parola curentă a discului, apoi pe cea nouă, o schimbă pe cea a discului și apoi setează parola ta de autentificare să corespundă. Fără criptarea discului, schimbă doar parola ta de autentificare. Dacă o schimbare este întreruptă, rulează din nou _Update > Password_: cere parola care deblochează discul acum, finalizează schimbarea și setează parola ta de autentificare la aceasta. Pentru a schimba parola altui disc criptat, rulează `omarchy-drive-password` într-un terminal.

## Predarea unei mașini pe care ai folosit-o deja

Dacă predai mașina ta altcuiva, nu trebuie să o reinstalezi. Rulează _Remove > Factory Reset_ în meniul Omarchy, tastează `reset` pentru confirmare, introdu parola de criptare a discului dacă ți se cere și repornește. Acest lucru șterge fiecare cont de utilizator și tot ce se află în `/home`, elimină toate pachetele și modificările de sistem pe care le-ai făcut de la instalare și șterge identitatea mașinii — conexiunile de rețea, cheile de gazdă și tot. Ce revine este expertul de configurare de la prima pornire, gata pentru ca noul său proprietar să își introducă propriul nume, parolă și parolă de criptare.

Funcționează prin restaurarea instantaneului de bază pe care îl face programul de instalare, deci este disponibil doar pe mașinile instalate de pe ISO-ul Omarchy. Și pe un disc fără criptare, o resetare este o ștergere, mai degrabă decât o ștergere sigură, deci dacă datele au fost sensibile, fă în schimb o instalare proaspătă.

## sudo fără parolă

Uneori vrei ca `sudo` să nu mai ceară, cel mai adesea atunci când un agent AI face o perioadă lungă de lucru de sistem pentru tine. _Setup > Security > Passwordless Sudo_ întreabă cât timp să permită accesul: **15 minute**, **1 oră**, **1 zi** sau **Permanent**. O pictogramă roșie de avertizare apare lângă ceilalți indicatori din bara de meniu în timp ce accesul este activ. Fă clic pe ea sau rulează din nou comanda pentru a dezactiva accesul. Poți, de asemenea, să treci propriul număr de minute (de la 1 la 1440) cu `omarchy-sudo-passwordless 30`, sau să folosești `omarchy-sudo-passwordless permanent`.

Accesul temporizat expiră automat, inclusiv imediat după reluarea dintr-o suspendare care a depășit termenul limită. Repornirea computerului îl încheie mai devreme. Accesul permanent supraviețuiește repornirilor și rămâne activat până când îl dezactivezi.

Actualizarea sau eliminarea pachetului de setări Omarchy încheie orice acordare temporară înainte ca suportul său de expirare să se schimbe. Dacă comanda raportează o eroare de autorizare sau de curățare, rezolv-o înainte de a încerca să activezi o altă acordare; o eroare nu înseamnă că accesul fără parolă este inactiv.

Fii lucid în privința acesteia: cât timp este activat, orice rulează ca utilizatorul tău poate face orice ca root fără să fie întrebat. Acesta este întregul scop și este, de asemenea, întregul risc.

## Chei de semnare

Cheia publică pentru toate semnăturile ISO și pachetele din depozitul Omarchy este `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifică la openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pachetul `omarchy/omarchy-keyring` conține și aceasta și va fi folosit pentru a implementa fără probleme orice actualizări potențiale.

Poți găsi semnătura pentru orice versiune ISO adăugând `.sig` la URL-ul său, cum ar fi `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` sau `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
