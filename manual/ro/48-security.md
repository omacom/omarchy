# Securitate

Omarchy tratează securitatea extrem de serios. Acesta este menit să fie un sistem de operare pe care îl poți folosi pentru a face _Muncă Reală_ în _Lumea Reală_. În care pierderea unui laptop nu poate duce la o urgență de securitate. Așadar, iată ce facem:

1. *Criptarea completă a discului este întotdeauna activă*: Acesta este cel mai important pas pentru securizarea protecției fizice a datelor tale. Dacă îți pierzi computerul sau ți se fură, datele sunt criptate complet folosind LUKS standard (Linux Unified Key Setup).
2. *Firewall-ul este activat implicit*: Tot traficul de intrare este blocat implicit, cu câteva excepții: portul 53317 pentru [LocalSend](https://localsend.org/); interogările DNS către resolverul propriu al computerului, la adresa bridge Docker (172.17.0.1), acceptate din intervalele de adrese private pe care Docker le atribuie containerelor sale; și multicast DNS (portul 5353), care le permite imprimantelor și altor dispozitive din rețeaua ta să se găsească între ele și, de asemenea, anunță acolo numele computerului tău. Pe lângă acestea, firewall-ul păstrează permisiunile standard UFW pentru ping, obținerea unei adrese de la routerul tău (DHCP) și descoperirea UPnP. Chiar și ssh este oprit până când îl activezi prin _Setup > Security > SSHD_, care îți autorizează cheia SSH, dezactivează autentificările cu parolă și abia apoi deschide portul 22 (cu limită de rată împotriva atacurilor prin forță brută). Ba chiar restricționăm accesul la Docker folosind configurația [ufw-docker](https://github.com/chaifeng/ufw-docker) pentru a împiedica expunerea accidentală a containerelor tale în lume.
3. *Arch are întotdeauna cele mai recente actualizări*: Arch, distribuția subiacentă pe care este construit Omarchy, este o distribuție rolling. Asta înseamnă că orice vulnerabilitate de securitate descoperită și reparată în orice pachet devine rapid disponibilă pentru instalare folosind `omarchy-update`. În felul acesta rulezi întotdeauna cele mai recente și mai sigure versiuni ale tuturor lucrurilor.
4. *Omarchy își întreține propriile pachete și oglindă*: Omarchy se bazează implicit doar pe pachete din depozitele proprii Arch core/extra/multilib (ale Arch Linux ARM pe mașinile ARM) și pe propriul Omarchy Package Repository. Poți instala software direct din AUR, dar instalarea de bază nu o face — doar câteva instalări opționale, cum ar fi browserele terțe, preiau din AUR.
5. *Cloudflare ne protejează de DDoS*: Infrastructura de distribuție Omarchy — imaginile ISO, pachetele Omarchy, oglinda Arch — este protejată în spatele formidabilului scut DDoS al Cloudflare și găzduită pe CDN-ul lor. Asta oferă o disponibilitate excelentă.

## Schimbarea parolelor tale

Ai două parole la o instalare criptată: cea care deblochează unitatea la pornire și cea cu care te autentifici și folosești `sudo`. Configurarea le face să fie aceleași. _Update > Password_ din meniul Omarchy le schimbă pe amândouă deodată, astfel încât rămân la fel: îți cere parola actuală a unității, apoi pe cea nouă, o schimbă pe cea a unității și apoi îți setează parola de autentificare să corespundă. Fără criptarea unității, îți schimbă doar parola de autentificare. Dacă o schimbare este întreruptă, rulează din nou _Update > Password_: îți cere parola care deblochează unitatea acum, finalizează schimbarea și îți setează parola de autentificare la aceasta. Pentru a schimba parola altei unități criptate, rulează `omarchy-drive-password` într-un terminal.

## Predarea unei mașini pe care ai folosit-o deja

Dacă predai mașina ta altcuiva, nu trebuie să o reinstalezi. Rulează _Remove > Factory Reset_ în meniul Omarchy, tastează `reset` pentru confirmare, introdu parola de criptare a unității dacă ți se cere și repornește. Asta șterge fiecare cont de utilizator și tot ce se află în `/home`, aruncă toate pachetele și modificările de sistem pe care le-ai făcut de la instalare și șterge identitatea mașinii — conexiuni de rețea, chei de gazdă și tot. Ceea ce pornește este asistentul de configurare de la prima pornire, gata ca noul proprietar să-și introducă propriul nume și o parolă, care deblochează și unitatea dacă este criptată.

Funcționează prin restaurarea instantaneului de bază pe care îl face programul de instalare, așa că este disponibil doar pe mașinile instalate de pe imaginea ISO Omarchy. Iar pe o unitate instalată fără criptare, așa cum permiteau programele de instalare mai vechi, o resetare este o ștergere, nu o ștergere sigură, așa că, dacă datele erau sensibile, fă în schimb o instalare proaspătă.

## Sudo fără parolă

Uneori vrei ca `sudo` să nu mai ceară, cel mai adesea atunci când un agent AI face o perioadă lungă de lucru de sistem pentru tine. _Setup > Security > Passwordless Sudo_ te întreabă cât timp să permiți accesul: **15 minute**, **1 oră**, **1 zi** sau **permanent**. O pictogramă roșie de avertizare apare lângă ceilalți indicatori din bara de meniu cât timp accesul este activ. Fă clic pe ea sau rulează din nou comanda pentru a opri accesul. De asemenea, poți transmite propriul număr de minute (de la 1 la 1440) cu `omarchy-sudo-passwordless 30` sau folosește `omarchy-sudo-passwordless permanent`.

Accesul temporizat expiră automat, inclusiv imediat după reluarea dintr-o suspendare care a depășit termenul limită. Repornirea computerului îl încheie mai devreme. Accesul permanent supraviețuiește repornirilor și rămâne activat până când îl dezactivezi.

Actualizarea sau eliminarea pachetului de setări Omarchy încheie orice acordare temporară înainte ca suportul său de expirare să se schimbe. Dacă comanda raportează o eroare de autorizare sau de curățare, rezolv-o înainte de a încerca să activezi o altă acordare; o eroare nu înseamnă că accesul fără parolă este inactiv.

Fii lucid în privința acesteia: cât timp este activat, orice rulează sub utilizatorul tău poate face orice ca root, fără să fie întrebat. Acesta este întregul scop și este, de asemenea, întregul risc.

## Autentificare fără parolă

Unele mașini trebuie să pornească fără nimeni acolo care să tasteze parola discului: o mașină la distanță, un server de acasă sau una pe care ai predat-o unui agent. _Setup > Security > Passwordless Login_ pune o cheie care deblochează discul în imaginea de pornire, astfel încât mașina pornește direct pe desktopul tău, pentru **următoarea pornire**, pentru **următoarele 3 porniri** sau **întotdeauna**. Și trezirea din repaus încetează să-ți mai ceară parola. Rulează-l din nou pentru a-l opri, ceea ce elimină cheia de pe disc.

Cât timp este activat, criptarea nu mai protejează mașina împotriva cuiva care o ia: cheia călătorește odată cu ea. Activează-l doar atât timp cât ai nevoie de el.

## Secure Boot

Omarchy oferă UEFI Secure Boot opțional pe x86_64, cu bootloadere și nuclee semnate de Omarchy. Nu generezi, nu stochezi și nu rotești chei de semnare a nucleului pe mașina ta: Omarchy semnează bootloaderul și nucleul la nivel central, iar `omarchy-boot-secure` înregistrează CA-ul rădăcină public al Omarchy alături de cheile Microsoft.

Înainte de a activa Secure Boot, confirmă că mașina ta îndeplinește aceste cerințe:

- **Firmware UEFI x86_64** cu **TPM 2.0** și **IOMMU hardware** (Intel VT-d sau AMD-Vi) activat în setările UEFI. BIOS/legacy boot, Mac-urile Intel și T2, Steam Deck, HP ZBook Ultra G3a 16 și ARM (`aarch64`) nu sunt acceptate astăzi.
- **`systemd-boot` activ:** verifică cu `omarchy-boot-backend`. Dacă mașina ta folosește Limine, comută mai întâi cu _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`), care necesită două porniri reușite pentru a se finaliza, și confirmă `Switch: active` cu `omarchy-boot-switch status`. Comutarea elimină instantaneele Limine și poate elimina alte intrări de sisteme de operare din meniul de pornire.
- **Niciun modul DKMS activ:** în condiții de lockdown al nucleului, modulele DKMS nesemnate, construite local, nu se pot încărca. Elimină orice pachete `*-dkms` și arborii rămași sub `/var/lib/dkms` sau comută la pachete de drivere Omarchy precompilate (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (sau chei `sbctl` existente):** firmware-ul tău trebuie să-ți permită să ștergi cheile Secure Boot în Setup Mode, astfel încât `omarchy-boot-secure` să poată înregistra CA-ul rădăcină al Omarchy. Laptopurile al căror firmware ascunde gestionarea cheilor Secure Boot (cum ar fi multe modele Razer Blade) nu pot înregistra CA-uri personalizate până când Omarchy nu livrează un shim semnat de Microsoft.
- **Compromisul hibernării:** lockdown-ul nucleului blochează reluarea imaginilor de hibernare neverificate, așa că hibernarea nu este disponibilă cât timp Secure Boot este activat.

### Activarea Secure Boot

1. Rulează `omarchy update` și repornește dacă a fost instalat un nucleu nou.

2. Instalează instrumentul de configurare și verifică-ți mașina înainte de a atinge setările UEFI:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Dacă faci dual-boot cu Windows cu **BitLocker**, suspendă BitLocker într-un Windows PowerShell cu privilegii ridicate **înainte** de a schimba orice chei sau setări Secure Boot (inclusiv actualizările de chei în User Mode) și ține la îndemână cheia ta de recuperare BitLocker de 48 de cifre:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Intră în UEFI Setup Mode (un pas BIOS unic).** Sari peste acest pas dacă gestionezi deja cheile cu `sbctl` în User Mode sau dacă CA-ul rădăcină al Omarchy este deja înregistrat. Fă backup oricăror chei personalizate pe care vrei să le păstrezi, repornește în setările UEFI cu `systemctl reboot --firmware-setup` și șterge **toate** cheile Secure Boot (nu alege _Restore Factory Keys_, _Reset All Keys_ de la Dell sau _Reset BIOS Defaults_):

   | Firmware / Producător | Unde intri în Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (păstrează _Enforce Secure Boot_ activat). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Lasă _Custom Mode_ activat și evită _Reset All Keys_. Pe desktopurile Dell XPS cu GPU-uri discrete (cum ar fi XPS 8950/8960), comută monitorul la ieșirea de afișare integrată dacă POST devine negru după ștergerea cheilor. |
   | **ThinkPad / Lenovo** | Folosește opțiunea specifică modelului de sub _Security > Secure Boot_ care șterge **toate** cheile Secure Boot. Ștergerea doar a `PK` poate lăsa `KEK` și `db` imposibil de modificat. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, desktops)** | _Security_ sau _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (sau _Delete all Secure Boot variables_). |

5. Pornește înapoi în Omarchy și activează Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Repornește. Multe plăci activează automat Secure Boot după înregistrare; dacă a ta îl lasă oprit, deschide setările UEFI și setează **Secure Boot** la **Enabled**. După ce pornești înapoi în Omarchy, verifică dacă toate cele 14 verificări trec:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Dacă faci dual-boot cu Windows, pornește Windows prin meniul de pornire al firmware-ului pentru a confirma că pornește curat. Dacă BitLocker a fost suspendat la pasul 3, verifică dacă `Confirm-SecureBootUEFI` returnează `True` într-un PowerShell cu privilegii ridicate și reia BitLocker astfel încât să se resigileze față de baza de date Secure Boot actualizată:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Nu rula niciodată `sbctl sign` pe nucleul Omarchy sau pe `systemd-boot` — amândouă sosesc presemnate de Omarchy, iar `omarchy-boot-secure` respinge copiile resemnate local.

### Dezactivarea Secure Boot

1. Dacă faci dual-boot cu Windows cu BitLocker, suspendă BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) înainte de a schimba setările UEFI Secure Boot sau de a restaura cheile din fabrică.
2. Repornește în setările firmware-ului UEFI și setează **Secure Boot** la **Disabled**.
3. Pornește înapoi în Omarchy și rulează:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` refuză cât timp firmware-ul raportează încă Secure Boot ca fiind activat, astfel încât să nu poți lăsa accidental mașina imposibil de pornit. Odată dezactivat, poți, opțional, să restaurezi cheile din fabrică în BIOS și apoi să pornești Windows pentru a relua BitLocker.

### Depanare

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Elimină pachetul `*-dkms` listat și directorul rămas sub `/var/lib/dkms` sau comută la un pachet presemnat precompilat, cum ar fi `linux-omarchy-nvidia-open` sau `linux-omarchy-nvidia-580xx`, apoi rulează din nou `sudo omarchy-boot-secure --check`.
- **`File is immutable: .../KEK-...` sau `db-...`:** A fost șters doar `PK`. Folosește opțiunea de firmware care șterge **toate** cheile Secure Boot, repornește și încearcă din nou `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` sau `Signed systemd-boot loader has an extra signature`:** Nu mai urmări calea raportată cu `sudo sbctl remove-file <path>`, reinstalează `linux-omarchy` sau `systemd-boot-omarchy-signed`, rulează `sudo omarchy-boot-rebuild` și încearcă din nou.
- **`Omarchy Secure Boot is enabled` în timpul resetării din fabrică sau al restaurării unui instantaneu vechi:** Oprește Secure Boot în firmware și rulează mai întâi `sudo omarchy-boot-secure disable`.

## Chei de semnare

Cheia publică pentru toate semnăturile ISO și pachetul din depozitul Omarchy este `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifică la openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pachetul `omarchy/omarchy-keyring` conține, de asemenea, aceasta și va fi folosit pentru a implementa fără probleme orice eventuale actualizări.

Poți găsi semnătura pentru orice versiune ISO adăugând `.sig` la URL-ul său, cum ar fi `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` sau `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
