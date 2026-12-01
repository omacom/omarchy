# Securitate

Omarchy tratează securitatea extrem de serios. Acesta este menit să fie un sistem de operare pe care îl poți folosi pentru a face _Muncă Adevărată_ în _Lumea Reală_. Unde pierderea unui laptop nu poate duce la o urgență de securitate. Așadar, iată ce facem:

1. *Criptarea întregului disc este mereu activată*: Acesta este cel mai important pas pentru securizarea protecției fizice a datelor tale. Dacă îți este pierdut sau furat computerul, datele sunt complet criptate folosind LUKS standard (Linux Unified Key Setup).
2. *Firewall-ul este activat implicit*: Tot traficul de intrare este blocat implicit, cu câteva excepții: portul 53317 pentru [LocalSend](https://localsend.org/); interogările DNS către propriul resolver al computerului, la adresa bridge Docker (172.17.0.1), acceptate din intervalele de adrese private pe care Docker le dă containerelor sale; și DNS multicast (portul 5353), care le permite imprimantelor și altor dispozitive din rețeaua ta să se găsească reciproc și, de asemenea, anunță acolo numele computerului tău. Pe lângă acestea, firewall-ul păstrează permisiunile standard UFW pentru ping, obținerea unei adrese de la routerul tău (DHCP) și descoperirea UPnP. Chiar și ssh este oprit până când îl pornești prin _Setup > Security > SSHD_, care îți autorizează cheia SSH, dezactivează autentificările cu parolă și abia apoi deschide portul 22 (limitat ca ritm împotriva atacurilor prin forță brută). Blocăm chiar și accesul Docker folosind configurația [ufw-docker](https://github.com/chaifeng/ufw-docker) pentru a împiedica expunerea accidentală a containerelor tale către lume.
3. *Arch are mereu cele mai recente actualizări*: Arch, distribuția de bază pe care este construit Omarchy, este o distribuție rolling. Asta înseamnă că orice vulnerabilitate de securitate descoperită și reparată în orice pachet devine rapid disponibilă pentru instalare folosind `omarchy-update`. Astfel rulezi mereu cele mai recente și mai sigure versiuni ale tuturor lucrurilor.
4. *Omarchy își întreține propriile pachete și propriul mirror*: Implicit, Omarchy se bazează doar pe pachete din propriile depozite core/extra/multilib ale Arch (ale Arch Linux ARM pe mașinile ARM) și din propriul său Omarchy Package Repository. Poți instala software direct din AUR, dar instalarea de bază nu o face — doar câteva instalări opționale, cum ar fi browserele terțe, preiau din AUR.
5. *Cloudflare ne protejează de DDoS*: Infrastructura de distribuție Omarchy — imaginile ISO, pachetele Omarchy, mirror-ul Arch — este protejată în spatele formidabilului scut DDoS al Cloudflare și găzduită pe CDN-ul lor. Asta oferă o disponibilitate excelentă.

## Schimbarea parolelor

Pe o instalare criptată ai două parole: cea care deblochează discul la pornire și cea cu care te autentifici și folosești `sudo`. Configurarea le face identice. _Update > Password_ din meniul Omarchy le schimbă pe amândouă deodată, astfel încât rămân identice: îți cere parola actuală a discului, apoi pe cea nouă, o schimbă pe cea a discului și apoi îți setează parola de autentificare să se potrivească. Fără criptarea discului, o schimbă doar pe cea de autentificare. Dacă o schimbare este întreruptă, rulează din nou _Update > Password_: îți cere parola care deblochează acum discul, finalizează schimbarea și îți setează parola de autentificare la aceasta. Pentru a schimba parola altui disc criptat, rulează `omarchy-drive-password` într-un terminal.

## Predarea unei mașini pe care ai folosit-o deja

Dacă îi predai mașina ta altcuiva, nu trebuie să o reinstalezi. Rulează _Remove > Factory Reset_ din meniul Omarchy, tastează `reset` pentru confirmare, introdu parola de criptare a discului dacă ți se cere și repornește. Asta șterge fiecare cont de utilizator și tot ce se află în `/home`, renunță la toate pachetele și modificările de sistem pe care le-ai făcut de la instalare și șterge identitatea mașinii — conexiuni de rețea, chei de gazdă și tot. Ce pornește înapoi este asistentul de configurare de la prima pornire, gata ca noul proprietar să-și introducă propriul nume și o parolă, care deblochează și discul dacă este criptat.

Funcționează prin restaurarea snapshot-ului de bază pe care îl face programul de instalare, așa că este disponibil doar pe mașinile instalate din imaginea ISO Omarchy. Iar pe un disc instalat fără criptare, așa cum permiteau programele de instalare mai vechi, o resetare este o ștergere, nu o ștergere securizată, așa că, dacă datele au fost sensibile, fă în schimb o instalare de la zero.

## sudo fără parolă

Uneori vrei ca `sudo` să nu te mai întrebe, cel mai adesea atunci când un agent AI face o perioadă lungă de lucrări de sistem pentru tine. _Setup > Security > Passwordless Sudo_ te întreabă cât timp să permiți accesul: **15 minute**, **1 oră**, **1 zi** sau **Permanent**. O pictogramă roșie de avertizare apare lângă ceilalți indicatori din bara de meniu cât timp accesul este activ. Dă clic pe ea sau rulează din nou comanda pentru a opri accesul. Poți, de asemenea, să treci propriul număr de minute (de la 1 la 1440) cu `omarchy-sudo-passwordless 30` sau să folosești `omarchy-sudo-passwordless permanent`.

Accesul temporizat expiră automat, inclusiv imediat după revenirea dintr-o suspendare care a trecut de termenul-limită. Repornirea computerului îl încheie mai devreme. Accesul permanent supraviețuiește repornirilor și rămâne activat până când îl dezactivezi.

Actualizarea sau eliminarea pachetului de setări Omarchy încheie orice acordare temporară înainte ca suportul său pentru expirare să se schimbe. Dacă comanda raportează o eroare de autorizare sau de curățare, rezolv-o înainte să încerci să activezi altă acordare; o eroare nu înseamnă că accesul fără parolă este inactiv.

Fii cu ochii deschiși la asta: cât timp este pornit, orice rulează sub utilizatorul tău poate face orice ca root, fără să fie întrebat. Acesta este întregul scop și este, de asemenea, întregul risc.

## Autentificare fără parolă

Unele mașini trebuie să pornească fără nimeni acolo care să tasteze parola discului: o mașină la distanță, un server de acasă sau una pe care ai predat-o unui agent. _Setup > Security > Passwordless Login_ pune o cheie care deblochează discul în imaginea de pornire, astfel încât mașina pornește direct la desktopul tău, pentru **Următoarea pornire**, **Următoarele 3 porniri** sau **Mereu**. Nici trezirea din repaus nu-ți mai cere parola. Ruleaz-o din nou pentru a o opri, ceea ce elimină cheia de pe disc.

Cât timp este pornită, criptarea nu mai protejează mașina împotriva cuiva care o ia: cheia călătorește odată cu ea. Pornește-o doar pentru atât timp cât ai nevoie de ea.

## Chei de semnare

Cheia publică pentru toate semnăturile ISO și pentru pachetul din depozitul Omarchy este `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifică la openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pachetul `omarchy/omarchy-keyring` conține, de asemenea, această cheie și va fi folosit pentru a distribui fără probleme orice posibile actualizări.

Poți găsi semnătura pentru orice lansare ISO adăugând `.sig` la URL-ul său, cum ar fi `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` sau `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
