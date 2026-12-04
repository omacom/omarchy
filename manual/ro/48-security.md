# Securitate

Omarchy ia securitatea extrem de în serios. Acesta este menit să fie un sistem de operare pe care îl poți folosi pentru a face _Muncă Adevărată_ în _Lumea Reală_. Unde pierderea unui laptop nu poate duce la o urgență de securitate. Iată ce facem:

1. *Criptarea completă a discului este întotdeauna activată*: Acesta este cel mai important pas pentru securizarea protecției fizice a datelor tale. Dacă îți pierzi computerul sau ți se fură, datele sunt complet criptate folosind LUKS (Linux Unified Key Setup) standard.
2. *Firewall-ul este activat în mod implicit*: Tot traficul de intrare este blocat în mod implicit, cu câteva excepții: portul 53317 pentru [LocalSend](https://localsend.org/); interogările DNS către resolverul propriu al computerului la adresa bridge-ului Docker (172.17.0.1), acceptate din intervalele de adrese private pe care Docker le atribuie containerelor sale; și DNS multicast (portul 5353), care permite imprimantelor și altor dispozitive din rețeaua ta să se găsească între ele și, de asemenea, anunță acolo numele computerului tău. Pe lângă acestea, firewall-ul păstrează permisiunile standard ale UFW pentru ping, obținerea unei adrese de la routerul tău (DHCP) și descoperirea UPnP. Chiar și ssh este oprit până când îl pornești prin _Configurare > Securitate > SSHD_, care îți autorizează cheia SSH, dezactivează autentificările cu parolă și abia apoi deschide portul 22 (cu limitare de rată împotriva atacurilor prin forță brută). Blocăm chiar și accesul la Docker folosind configurația [ufw-docker](https://github.com/chaifeng/ufw-docker) pentru a împiedica expunerea accidentală a containerelor tale către lume.
3. *Arch are întotdeauna cele mai recente actualizări*: Arch, distribuția subiacentă pe care este construit Omarchy, este o distribuție rolling. Asta înseamnă că orice vulnerabilitate de securitate descoperită și reparată în orice pachet devine rapid disponibilă pentru instalare folosind `omarchy-update`. Astfel rulezi întotdeauna cele mai recente și mai sigure versiuni ale tuturor lucrurilor.
4. *Omarchy își întreține propriile pachete și mirror*: Omarchy se bazează în mod implicit doar pe pachete din depozitele proprii core/extra/multilib ale Arch (cele ale Arch Linux ARM pe mașinile ARM) și din propriul său Omarchy Package Repository. Poți instala software direct din AUR, dar instalarea de bază nu o face — doar câteva instalări opționale, precum browserele terțe, preiau din AUR.
5. *Cloudflare ne protejează de DDoS*: Infrastructura de distribuție Omarchy — ISO-urile, pachetele Omarchy, mirror-ul Arch — este protejată în spatele formidabilului scut DDoS al Cloudflare și găzduită pe CDN-ul lor. Acest lucru oferă o disponibilitate superbă.

## Schimbarea parolelor tale

Pe o instalare criptată ai două parole: cea care deblochează unitatea la pornire și cea cu care te autentifici și folosești `sudo`. Configurarea le face identice. _Actualizare > Parolă_ din meniul Omarchy le schimbă pe ambele simultan, astfel încât rămân identice: îți cere parola actuală a unității, apoi pe cea nouă, o schimbă pe cea a unității și apoi îți setează parola de autentificare pentru a se potrivi. Fără criptarea unității, schimbă doar parola ta de autentificare. Dacă o schimbare este întreruptă, rulează din nou _Actualizare > Parolă_: îți cere parola care deblochează acum unitatea, finalizează schimbarea și îți setează parola de autentificare la aceasta. Pentru a schimba parola unei alte unități criptate, rulează `omarchy-drive-password` într-un terminal.

## Predarea unei mașini pe care ai folosit-o deja

Dacă predai mașina ta altcuiva, nu trebuie să o reinstalezi. Rulează _Eliminare > Resetare din fabrică_ din meniul Omarchy, tastează `reset` pentru confirmare, introdu parola de criptare a unității dacă ți se cere și repornește. Aceasta șterge fiecare cont de utilizator și tot ce se află în `/home`, elimină toate pachetele și modificările de sistem pe care le-ai făcut de la instalare și șterge identitatea mașinii — conexiuni de rețea, chei de gazdă și tot. Ce revine este asistentul de configurare de la prima pornire, gata pentru ca noul său proprietar să-și introducă propriul nume și o parolă, care deblochează și unitatea dacă este criptată.

Funcționează prin restaurarea snapshot-ului de referință pe care îl face programul de instalare, deci este disponibil doar pe mașinile instalate de pe ISO-ul Omarchy. Iar pe o unitate instalată fără criptare, așa cum permiteau programele de instalare mai vechi, o resetare este o ștergere, nu o ștergere securizată, așa că dacă datele au fost sensibile, fă în schimb o instalare proaspătă.

## sudo fără parolă

Uneori vrei ca `sudo` să nu mai întrebe, cel mai adesea atunci când un agent AI face o perioadă lungă de lucru de sistem pentru tine. _Configurare > Securitate > Sudo fără parolă_ te întreabă cât timp să permiți accesul: **15 minute**, **1 oră**, **1 zi** sau **Permanent**. O pictogramă roșie de avertizare apare lângă ceilalți indicatori din bara de meniu cât timp accesul este activ. Dă clic pe ea sau rulează din nou comanda pentru a opri accesul. Poți, de asemenea, să treci propriul tău număr de minute (de la 1 la 1440) cu `omarchy-sudo-passwordless 30` sau să folosești `omarchy-sudo-passwordless permanent`.

Accesul temporizat expiră automat, inclusiv imediat după revenirea dintr-o suspendare care a depășit termenul limită. Repornirea computerului îl încheie mai devreme. Accesul permanent supraviețuiește repornirilor și rămâne activat până când îl dezactivezi.

Actualizarea sau eliminarea pachetului de setări al Omarchy încheie orice acordare temporară înainte ca suportul său de expirare să se schimbe. Dacă comanda raportează o eroare de autorizare sau de curățare, rezolv-o înainte de a încerca să activezi o altă acordare; o eroare nu înseamnă că accesul fără parolă este inactiv.

Fii lucid în privința acesteia: cât timp este activat, orice rulează sub utilizatorul tău poate face orice ca root fără să fie întrebat. Acesta este întregul scop și este, de asemenea, întregul risc.

## Autentificare fără parolă

Unele mașini trebuie să pornească fără nimeni acolo care să tasteze parola discului: o mașină la distanță, un server de acasă sau una pe care ai predat-o unui agent. _Configurare > Securitate > Autentificare fără parolă_ pune o cheie care deblochează discul în imaginea de boot, astfel încât mașina pornește direct pe desktopul tău, pentru **Următoarea pornire**, **Următoarele 3 porniri** sau **Mereu**. Și trezirea din somn încetează să-ți mai ceară parola. Ruleaz-o din nou pentru a o opri, ceea ce elimină cheia de pe disc.

Cât timp este activată, criptarea nu mai protejează mașina împotriva cuiva care o ia: cheia călătorește cu ea. Activeaz-o doar atât timp cât ai nevoie de ea.

## Secure Boot

Secure Boot face computerul tău să verifice dacă bootloader-ul și kernelul sunt semnate înainte de a le porni. Unele jocuri au nevoie de el, precum [Fortnite](26-gaming.md#fortnite). Funcționează pe majoritatea PC-urilor Intel și AMD. Mac-urile, Steam Deck și HP ZBook Ultra G3a 16 sunt excluse. ZBook are nevoie de o soluție de ocolire pentru somn care intră în conflict cu Secure Boot.

### Înainte de a începe

- Dacă folosești și Windows cu BitLocker, [suspendă BitLocker](#windows-and-bitlocker) înainte de a schimba orice în setările tale UEFI.
- Rulează `omarchy update` și repornește dacă îți cere.
- În setările tale UEFI, activează **TPM 2.0** (numit adesea Intel PTT sau AMD fTPM) și **IOMMU** (Intel VT-d sau AMD-Vi).
- Rulează `omarchy-boot-backend`. Dacă spune `limine`, treci mai întâi la systemd-boot cu _Actualizare > Secure Bootloader_ din meniul Omarchy (`Super + Space`) și repornește de două ori când ți se cere. Trecerea șterge snapshot-urile tale mai vechi, iar Windows poate dispărea din meniul de boot (îl poți porni în continuare din meniul de boot propriu al computerului tău). Dacă acel element de meniu nu este acolo, Secure Boot nu este disponibil pe această instalare.
- Setările tale UEFI trebuie să-ți permită să ștergi cheile Secure Boot. Unele laptopuri, precum multe Razer Blades, nu permit și nu pot folosi Secure Boot încă.
- Hibernarea nu funcționează cât timp Secure Boot este activat, iar unele snapshot-uri mai vechi nu pot fi restaurate.

### Activarea Secure Boot

1. Verifică dacă computerul tău este pregătit.

   ```bash
   sudo omarchy boot secure --check
   ```

   Dacă nu afișează nimic, ești pregătit. Dacă raportează o problemă, rezolv-o (vezi [Depanare](#troubleshooting)) și rulează din nou verificarea.

2. Dacă ai configurat deja Omarchy Secure Boot și ți-ai păstrat cheile sau îți gestionezi cheile cu `sbctl`, sari la pasul 3. Dacă te bazezi pe alte chei Secure Boot personalizate, oprește-te aici și consultă-te cu oricine gestionează acele chei. Ștergerea lor poate împiedica pornirea altui sistem de operare. În caz contrar, repornește în setările tale UEFI cu `systemctl reboot --firmware-setup`, șterge toate cheile Secure Boot așa cum se arată în tabelul de mai jos, apoi salvează și ieși.

3. Înapoi în Omarchy, activează Secure Boot și repornește:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Majoritatea computerelor activează singure Secure Boot după aceasta. Dacă al tău nu o face, activează-l în setările tale UEFI. Pe plăcile ASUS, setează, de asemenea, **OS Type** la **Windows UEFI Mode**.

5. Verifică dacă funcționează. Fiecare linie ar trebui să spună `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Dacă ai suspendat BitLocker, pornește în Windows și [reactivează-l](#windows-and-bitlocker).

### Ștergerea cheilor Secure Boot

Alege opțiunea care șterge **toate** cheile. Nu alege **Restore Factory Keys**, **Reset All Keys** sau **Reset BIOS Defaults**. Numele meniurilor variază între modele, așa că consultă manualul computerului tău dacă nu o găsești.

| Marcă | Unde o găsești |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: activează **Custom Mode**, apoi **Delete All Keys**. Lasă Custom Mode activat. Dacă după aceea ecranul rămâne negru la pornire pe un desktop cu placă grafică, conectează monitorul la placa de bază în schimb. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Pe unele modele, **Reset to Setup Mode** nu le șterge pe toate. |
| **ASUS** | _Boot > Secure Boot_: setează **Secure Boot Mode** la **Custom**, apoi _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: setează **Secure Boot Mode** la **Custom**, dezactivează **Provision Factory Default Keys**, apoi _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: setează **Secure Boot Mode** la **Custom**, apoi _Key Management > Reset to Setup Mode_. Răspunde nu dacă oferă **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: setează **Secure Boot Mode** la **Custom**, apoi _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, apoi confirmă când repornești. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lasă **Enforce Secure Boot** activat. |

### Windows și BitLocker

Dacă folosești și Windows cu BitLocker, salvează-ți cheia de recuperare de 48 de cifre undeva în altă parte decât pe acest computer. Înainte de a schimba orice setări UEFI, deschide un terminal ca administrator în Windows și rulează:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Când ești gata să reactivezi BitLocker, pornește Windows din meniul de boot propriu al computerului tău și rulează acest lucru într-un terminal de administrator.

```powershell
manage-bde -protectors -enable C:
```

### Dezactivarea Secure Boot

1. Dacă folosești Windows cu BitLocker, [suspendă-l](#windows-and-bitlocker) mai întâi.
2. Repornește în setările tale UEFI cu `systemctl reboot --firmware-setup` și setează **Secure Boot** la **Disabled**.
3. Înapoi în Omarchy, rulează:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Dacă ai suspendat BitLocker, pornește în Windows și [reactivează-l](#windows-and-bitlocker).

### Depanare

| Problemă | Remediere |
|---|---|
| Verificarea menționează module DKMS | Secure Boot nu poate încărca drivere pe care computerul tău le-a construit singur. Elimină pachetul `-dkms` pe care îl numește și folderul său rămas în `/var/lib/dkms` sau înlocuiește-l cu versiunea semnată a Omarchy, precum `linux-omarchy-nvidia-open` pentru `nvidia-open-dkms`. Pentru controllerele Xbox, rulează `omarchy install gaming xbox-controllers`. Driverele semnate au nevoie ca `linux-omarchy` să fie singurul tău kernel și să nu fie reținut de la actualizări. |
| TPM 2.0 lipsește | Activează **TPM 2.0** (Intel PTT sau AMD fTPM) în setările tale UEFI. Dacă există o setare pentru banca PCR, alege **SHA-256**. |
| IOMMU este indisponibil | Activează **Intel VT-d** sau **AMD-Vi** în setările tale UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rulează `sudo omarchy-boot-rebuild` și repornește. |
| O eroare de cheie `immutable` în timpul înrolării | Este posibil ca firmware-ul tău să fi șters doar o cheie. Dacă configurezi cu chei noi, folosește opțiunea care șterge **toate** cheile Secure Boot. |
| `SecureBoot=0` după repornire | Activează **Secure Boot** în setările tale UEFI. Pe plăcile ASUS, setează, de asemenea, **OS Type** la **Windows UEFI Mode**. |
| O eroare `extra signature` | Un alt instrument, precum `sbctl sign`, a resemnat fișierele de boot ale Omarchy. Rulează `sudo omarchy boot secure status` și folosește `sudo sbctl remove-file <path>` pentru fiecare cale listată pe linia `sbctl tracking`. Dacă eroarea numește kernelul, reinstalează-l cu `sudo pacman -S linux-omarchy`. Dacă numește loader-ul, rulează `sudo pacman -S systemd-boot-omarchy-signed`. Apoi rulează `sudo omarchy-boot-rebuild`. Nu folosi `sbctl sign` pe fișierele Omarchy. |
| Resetarea din fabrică sau restaurarea unui snapshot refuză să ruleze | [Dezactivează Secure Boot](#turn-off-secure-boot) mai întâi. |

## Chei de semnare

Cheia publică pentru toate semnăturile ISO și pachetul din depozitul Omarchy este `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifică la openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pachetul `omarchy/omarchy-keyring` conține, de asemenea, această cheie și va fi folosit pentru a distribui fără probleme orice potențiale actualizări.

Poți găsi semnătura pentru orice lansare ISO adăugând `.sig` la URL-ul său, precum `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` sau `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
