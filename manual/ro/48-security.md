# Securitate

Omarchy ia securitatea extrem de în serios. Acesta este menit să fie un sistem de operare pe care îl poți folosi pentru a face _Muncă Adevărată_ în _Lumea Reală_. Unde pierderea unui laptop nu poate duce la o urgență de securitate. Deci iată ce facem:

1. *Criptarea completă a discului este întotdeauna activată*: Acesta este cel mai important pas pentru securizarea protecției fizice a datelor tale. Dacă îți este pierdut sau furat calculatorul, datele sunt criptate complet folosind LUKS standard (Linux Unified Key Setup).
2. *Firewallul este activat implicit*: Tot traficul de intrare este blocat implicit, cu câteva excepții: portul 53317 pentru [LocalSend](https://localsend.org/); interogările DNS către rezolvitorul propriu al calculatorului la adresa bridge-ului Docker (172.17.0.1), acceptate din intervalele de adrese private pe care Docker le dă containerelor sale; și DNS multicast (portul 5353), care permite imprimantelor și altor dispozitive din rețeaua ta să se găsească între ele și anunță și numele calculatorului tău acolo. Pe lângă acestea, firewallul păstrează permisiunile standard ale UFW pentru ping, obținerea unei adrese de la routerul tău (DHCP) și descoperirea UPnP. Chiar și ssh este dezactivat până îl activezi prin _Setup > Security > SSHD_, care îți autorizează cheia SSH, dezactivează autentificările cu parolă și abia apoi deschide portul 22 (limitat ca ritm împotriva atacurilor prin forță brută). Blocăm chiar și accesul la Docker folosind configurația [ufw-docker](https://github.com/chaifeng/ufw-docker) pentru a împiedica expunerea accidentală a containerelor tale către lume.
3. *Arch are întotdeauna cele mai recente actualizări*: Arch, distribuția subiacentă pe care este construit Omarchy, este o distribuție rolling. Aceasta înseamnă că orice vulnerabilitate de securitate descoperită și corectată în orice pachet devine rapid disponibilă pentru instalare folosind `omarchy-update`. Astfel rulezi întotdeauna cele mai recente și mai sigure versiuni ale tuturor lucrurilor.
4. *Omarchy își întreține propriile pachete și oglindă*: Omarchy se bazează implicit doar pe pachete din depozitele proprii core/extra/multilib ale Arch (cele ale Arch Linux ARM pe mașinile ARM) și din propriul său Omarchy Package Repository. Poți instala software direct din AUR, dar instalarea de bază nu o face — doar câteva instalări opționale, cum ar fi browserele terțe, preiau din AUR.
5. *Cloudflare ne protejează de DDoS*: Infrastructura de distribuție Omarchy — ISO-urile, pachetele Omarchy, oglinda Arch — este protejată în spatele formidabilului scut DDoS al Cloudflare și găzduită pe CDN-ul lor. Aceasta oferă o disponibilitate excelentă.

## Schimbarea parolelor

Ai două parole pe o instalare criptată: cea care deblochează unitatea la pornire și cea cu care te autentifici și folosești `sudo`. Programul de configurare le face identice. _Update > Password_ din meniul Omarchy le schimbă pe amândouă deodată, astfel încât rămân identice: cere parola actuală a unității, apoi pe cea nouă, o schimbă pe cea a unității și apoi îți setează parola de autentificare să coincidă. Fără criptarea unității, schimbă doar parola de autentificare. Dacă o schimbare este întreruptă, rulează din nou _Update > Password_: cere parola care deblochează acum unitatea, finalizează schimbarea și îți setează parola de autentificare la aceasta. Pentru a schimba parola altei unități criptate, rulează `omarchy-drive-password` într-un terminal.

## Predarea unui calculator pe care l-ai folosit deja

Dacă predai calculatorul altcuiva, nu trebuie să-l reinstalezi. Rulează _Remove > Factory Reset_ în meniul Omarchy, tastează `reset` pentru confirmare, introdu parola de criptare a unității dacă ți se cere și repornește. Aceasta șterge fiecare cont de utilizator și tot ce se află în `/home`, elimină toate pachetele și modificările de sistem pe care le-ai făcut de la instalare și șterge identitatea mașinii — conexiuni de rețea, chei de gazdă și tot. Ceea ce pornește este asistentul de configurare de la prima pornire, pregătit ca noul său proprietar să-și introducă propriul nume și o parolă, care deblochează și unitatea dacă este criptată.

Funcționează prin restaurarea instantaneului de bază pe care îl face programul de instalare, deci este disponibil numai pe mașinile instalate de pe ISO-ul Omarchy. Iar pe o unitate instalată fără criptare, cum permiteau programele de instalare mai vechi, o resetare este o ștergere, nu o ștergere sigură, deci dacă datele au fost sensibile, fă în schimb o instalare proaspătă. Dacă ai activat Secure Boot, [dezactivează-l](#turn-off-secure-boot) înainte de resetare. O mașină care a fost mutată pe systemd-boot pentru Secure Boot revine la încărcătorul său de pornire original, deci următorul său proprietar configurează Secure Boot de la început.

## Sudo fără parolă

Uneori vrei ca `sudo` să nu mai ceară, cel mai adesea când un agent AI face pentru tine o perioadă lungă de lucru de sistem. _Setup > Security > Passwordless Sudo_ întreabă cât timp să permită accesul: **15 minute**, **1 oră**, **1 zi** sau **permanent**. O pictogramă roșie de avertizare apare lângă ceilalți indicatori din bara de meniu cât timp accesul este activ. Dă clic pe ea sau rulează din nou comanda pentru a dezactiva accesul. Poți, de asemenea, să treci propriul număr de minute (de la 1 la 1440) cu `omarchy-sudo-passwordless 30` sau să folosești `omarchy-sudo-passwordless permanent`.

Accesul temporizat expiră automat, inclusiv imediat după revenirea dintr-o suspendare care a depășit termenul-limită. Repornirea calculatorului îl încheie mai devreme. Accesul permanent supraviețuiește repornirilor și rămâne activat până îl dezactivezi.

Actualizarea sau eliminarea pachetului de setări al Omarchy încheie orice acordare temporară înainte ca suportul său de expirare să se schimbe. Dacă comanda raportează o eroare de autorizare sau de curățare, rezolv-o înainte de a încerca să activezi o altă acordare; o eroare nu înseamnă că accesul fără parolă este inactiv.

Fii lucid în privința acesteia: cât timp este activat, orice rulează ca utilizatorul tău poate face orice ca root fără să fie întrebat. Acesta este întregul scop și este, de asemenea, întregul risc.

## Autentificare fără parolă

Unele mașini trebuie să pornească fără nimeni acolo care să tasteze parola discului: o mașină la distanță, un server de acasă sau una pe care ai predat-o unui agent. _Setup > Security > Passwordless Login_ pune în imaginea de pornire o cheie care deblochează discul, astfel încât mașina pornește direct pe desktopul tău, pentru **următoarea pornire**, **următoarele 3 porniri** sau **întotdeauna**. Și trezirea din repaus încetează să-ți mai ceară parola. Rulează-l din nou pentru a-l dezactiva, ceea ce elimină cheia de pe disc.

Cât timp este activat, criptarea nu mai protejează mașina împotriva cuiva care o ia: cheia călătorește cu ea. Activează-l numai atât timp cât ai nevoie de el.

## Secure Boot

Secure Boot face calculatorul tău să verifice dacă încărcătorul de pornire și kernelul sunt semnate înainte de a le porni. Unele jocuri au nevoie de el, cum ar fi [Fortnite](26-gaming.md#fortnite). Funcționează pe majoritatea PC-urilor Intel și AMD. Nu este disponibil pe mașinile ARM (laptopuri RTX Spark, DGX Spark, laptopuri Snapdragon, Raspberry Pi), pe Mac-uri, pe Steam Deck sau pe HP ZBook Ultra G3a 16. ZBook are nevoie de o soluție de ocolire pentru repaus care intră în conflict cu Secure Boot.

### Înainte de a începe

- Dacă folosești și Windows cu BitLocker, [suspendă BitLocker](#windows-and-bitlocker) înainte de a schimba orice în setările tale UEFI.
- Rulează `omarchy update` și repornește dacă îți cere.
- În setările tale UEFI, activează **TPM 2.0** (adesea numit Intel PTT sau AMD fTPM) și **IOMMU** (Intel VT-d sau AMD-Vi).
- Setările tale UEFI trebuie să-ți permită să ștergi cheile Secure Boot. Unele laptopuri, cum ar fi multe Razer Blades, nu permit și nu pot folosi Secure Boot încă.
- Cea mai ușoară cale este _Setup > Security > Secure Boot_ în meniul Omarchy (`Super + Space`), care te ghidează prin tot ce urmează și se redeschide după fiecare repornire. Dacă acel element de meniu nu este acolo, Secure Boot nu este disponibil pe această instalare.
- Rulează mai întâi `omarchy-boot-backend`. Dacă spune `limine`, trebuie să folosești meniul, pentru că mai întâi îți mută calculatorul pe systemd-boot, încărcătorul de pornire de care are nevoie Secure Boot. Aceasta necesită două reporniri și nu poate fi anulată. Mutarea îți șterge instantaneele mai vechi, iar Windows poate dispărea din meniul de pornire, deci asigură-te că meniul de pornire propriu al calculatorului tău poate porni Windows înainte de a începe.
- Hibernarea nu funcționează cât timp Secure Boot este activat, iar unele instantanee mai vechi nu pot fi restaurate.

### Activarea Secure Boot

1. Verifică dacă calculatorul tău este pregătit.

   ```bash
   sudo omarchy boot secure --check
   ```

   Dacă nu afișează nimic, ești pregătit. Dacă raportează o problemă, rezolv-o (vezi [Depanare](#troubleshooting)) și rulează din nou verificarea.

2. Dacă ai configurat deja Omarchy Secure Boot și i-ai păstrat cheile sau îți gestionezi cheile cu `sbctl`, treci la pasul 3. Dacă te bazezi pe alte chei Secure Boot personalizate, oprește-te aici și consultă-te cu cine gestionează acele chei. Ștergerea lor poate împiedica pornirea altui sistem de operare. În caz contrar, repornește în setările tale UEFI cu `systemctl reboot --firmware-setup`, șterge toate cheile Secure Boot, așa cum se arată în tabelul de mai jos, apoi salvează și ieși.

3. Înapoi în Omarchy, activează Secure Boot și repornește:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Majoritatea calculatoarelor activează singure Secure Boot după aceasta. Dacă al tău nu o face, activează-l în setările tale UEFI. Pe plăcile ASUS, setează, de asemenea, **OS Type** la **Windows UEFI Mode**.

5. Verifică dacă funcționează. Fiecare linie ar trebui să spună `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Dacă ai suspendat BitLocker, pornește în Windows și [reactivează-l](#windows-and-bitlocker).

### Ștergerea cheilor Secure Boot

Alege opțiunea care șterge **toate** cheile. Nu alege **Restore Factory Keys**, **Reset All Keys** sau **Reset BIOS Defaults**. Numele meniurilor variază între modele, deci consultă manualul calculatorului tău dacă nu o găsești.

| Marcă | Unde o găsești |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: activează **Custom Mode**, apoi **Delete All Keys**. Lasă Custom Mode activat. Dacă ecranul rămâne negru la pornire după aceea pe un desktop cu o placă grafică, conectează monitorul la placa de bază în schimb. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Pe unele modele, **Reset to Setup Mode** nu le șterge pe toate. |
| **ASUS** | _Boot > Secure Boot_: setează **Secure Boot Mode** la **Custom**, apoi _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: setează **Secure Boot Mode** la **Custom**, dezactivează **Provision Factory Default Keys**, apoi _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: setează **Secure Boot Mode** la **Custom**, apoi _Key Management > Reset to Setup Mode_. Răspunde nu dacă oferă **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: setează **Secure Boot Mode** la **Custom**, apoi _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, apoi confirmă când repornești. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lasă **Enforce Secure Boot** activat. |

### Windows și BitLocker

Dacă folosești și Windows cu BitLocker, salvează-ți cheia de recuperare de 48 de cifre undeva în afara acestui calculator. Înainte de a schimba orice setare UEFI, deschide un terminal ca administrator în Windows și rulează:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Când ești pregătit să reactivezi BitLocker, pornește Windows din meniul de pornire propriu al calculatorului tău și rulează aceasta într-un terminal de administrator.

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
| Verificarea menționează module DKMS | Secure Boot nu poate încărca drivere pe care calculatorul tău le-a construit singur. Elimină pachetul `-dkms` pe care îl numește și folderul său rămas în `/var/lib/dkms` sau înlocuiește-l cu versiunea semnată a Omarchy, cum ar fi `linux-omarchy-nvidia-open` pentru `nvidia-open-dkms`. Pentru controllere Xbox, rulează `omarchy install gaming xbox-controllers`. Driverele semnate au nevoie ca `linux-omarchy` să fie singurul tău kernel și să nu fie reținut de la actualizări. |
| TPM 2.0 lipsește | Activează **TPM 2.0** (Intel PTT sau AMD fTPM) în setările tale UEFI. Dacă există o setare pentru banca PCR, alege **SHA-256**. |
| IOMMU este indisponibil | Activează **Intel VT-d** sau **AMD-Vi** în setările tale UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rulează `sudo omarchy-boot-rebuild` și repornește. |
| O eroare de cheie `immutable` în timpul înrolării | Firmware-ul tău poate să fi șters doar o cheie. Dacă configurezi cu chei noi, folosește opțiunea care șterge **toate** cheile Secure Boot. |
| `SecureBoot=0` după repornire | Activează **Secure Boot** în setările tale UEFI. Pe plăcile ASUS, setează, de asemenea, **OS Type** la **Windows UEFI Mode**. |
| O eroare `extra signature` | Un alt instrument, cum ar fi `sbctl sign`, a resemnat fișierele de pornire ale Omarchy. Rulează `sudo omarchy boot secure status` și folosește `sudo sbctl remove-file <path>` pentru fiecare cale listată pe linia `sbctl tracking`. Dacă eroarea numește kernelul, reinstalează-l cu `sudo pacman -S linux-omarchy`. Dacă numește încărcătorul, rulează `sudo pacman -S systemd-boot-omarchy-signed`. Apoi rulează `sudo omarchy-boot-rebuild`. Nu folosi `sbctl sign` pe fișierele Omarchy. |
| Resetarea la setările din fabrică sau restaurarea instantaneului refuză să ruleze | [Dezactivează Secure Boot](#turn-off-secure-boot) mai întâi. |

## Chei de semnare

Cheia publică pentru toate semnăturile ISO și pachetul din depozitul Omarchy este `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifică la openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pachetul `omarchy/omarchy-keyring` conține, de asemenea, aceasta și va fi folosit pentru a implementa fără probleme orice posibile actualizări.

Poți găsi semnătura pentru orice versiune ISO adăugând `.sig` la URL-ul ei, cum ar fi `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` sau `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-urile ediției pentru China încep cu `omarchy-cn` în schimb, cum ar fi `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
