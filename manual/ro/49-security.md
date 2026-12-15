# Securitate

Omarchy ia securitatea extrem de în serios. Acesta trebuie să fie un sistem de operare pe care îl poți folosi pentru _Muncă Adevărată_ în _Lumea Reală_, unde pierderea unui laptop nu poate duce la o urgență de securitate. Din cutie, fără nimic de configurat de tine:

- **ISO-ul Omarchy actual criptează sistemul și fișierele tale.** Folosește LUKS, criptarea standard de disc din Linux. Parola discului îți protejează fișierele dacă computerul este pierdut sau furat. Instalările mai vechi este posibil să fi fost configurate fără criptare.
- **Firewall-ul este pornit.** Tot traficul de intrare este blocat, cu excepția puținului de care are nevoie o rețea de acasă. Vezi [firewall-ul](#the-firewall).
- **Remedierile de securitate ajung rapid.** Arch, distribuția pe care este construit Omarchy, este o distribuție rolling, așa că o remediere pentru orice vulnerabilitate este disponibilă imediat ce este împachetată. Rulează `omarchy update` și o ai.
- **Software-ul tău provine dintr-o listă scurtă de surse.** Vezi [de unde provine software-ul tău](#where-your-software-comes-from).

Restul acestui capitol este despre ce poți schimba: parolele tale, când îți cere mașina parolele, cum predai mai departe o mașină și Secure Boot. Pentru autentificarea cu amprentă și FIDO2, vezi [autentificarea hardware](38-hardware-authentication.md).

## Schimbarea parolelor

O instalare criptată are două parole: una deblochează unitatea la pornire, cealaltă este pentru conectare și `sudo`. Configurarea le face identice, iar _Actualizare > Parolă_ din meniul Omarchy (`Super + Space`) le schimbă pe ambele împreună, așa că rămân identice. Îți cere parola actuală a unității, apoi pe cea nouă, o schimbă pe cea a unității și apoi setează parola ta de conectare ca să se potrivească.

- Pe o mașină fără criptarea unității, schimbă doar parola ta de conectare.
- Dacă o schimbare este întreruptă, rulează din nou _Actualizare > Parolă_. Îți cere parola care deblochează unitatea acum, termină schimbarea și setează parola ta de conectare la aceasta.
- Ca să schimbi parola altei unități criptate, rulează `omarchy drive password` într-un terminal.

## Sudo fără parolă

Uneori vrei ca `sudo` să nu mai întrebe, cel mai adesea când un agent AI face o perioadă lungă de lucru de sistem pentru tine. _Configurare > Securitate > Sudo fără parolă_ te întreabă cât timp să permiți accesul: **15 minute**, **1 oră**, **1 zi** sau **Permanent**. O pictogramă roșie de avertizare apare lângă ceilalți indicatori din bara de sus cât timp accesul este activ. Dă clic pe ea sau rulează din nou comanda ca să oprești accesul. Poți trece și propriul număr de minute (de la 1 la 1440) cu `omarchy security passwordless sudo 30` sau poți folosi `omarchy security passwordless sudo permanent`.

Accesul temporizat expiră automat, inclusiv imediat după revenirea dintr-o suspendare care a depășit termenul-limită. Repornirea computerului îl încheie mai devreme. Accesul permanent supraviețuiește repornirilor și rămâne activat până când îl dezactivezi.

O actualizare Omarchy poate încheia mai devreme accesul temporizat. Și dacă comanda raportează o eroare de autorizare sau de curățare, rezolv-o înainte să încerci din nou: o eroare nu înseamnă că accesul fără parolă este oprit.

Fii lucid în privința acesteia: cât timp este pornit, orice rulează ca utilizatorul tău poate face orice ca root fără să fie întrebat. Acesta este întregul scop și este, de asemenea, întregul risc.

## Conectare fără parolă

Unele mașini trebuie să pornească fără nimeni acolo care să tasteze parola discului: o mașină la distanță, un server de acasă sau una pe care ai predat-o unui agent. _Configurare > Securitate > Conectare fără parolă_ pune o cheie care deblochează discul în imaginea de pornire, așa că mașina pornește direct la desktopul tău, pentru **Următoarea pornire**, pentru **Următoarele 3 porniri** sau **Întotdeauna**. Și trezirea din repaus încetează să-ți mai ceară parola. Rulează-l din nou ca să îl oprești, ceea ce elimină cheia de pe disc.

Cât timp este pornit, criptarea nu mai protejează mașina împotriva cuiva care o ia: cheia călătorește cu ea. Pornește-l doar atât timp cât ai nevoie de el. (Pentru instalări fără intervenție ale unor astfel de mașini, vezi [instalări nesupravegheate](06-unattended-installs.md).)

## Chei SSH

Fiecare computer cu un TPM, cipul de securitate încorporat în majoritatea laptopurilor din 2016 încoace, poate avea o cheie SSH proprie, legată de acel cip. Nimic secret nu este copiat vreodată între computerele tale, iar pierderea unui laptop înseamnă eliminarea unei singure chei. Rulează `omarchy security ssh key` ca să vezi cheia publică a acestui computer. Prima dată, creează una.

Cheia funcționează fără frază de acces sau solicitare, iar fișierul ei este inutil pe orice altă mașină, așa că nu poate fi copiată de aici și folosită în altă parte. Un program care rulează ca tine pe acest computer o poate folosi în continuare cât timp rulează. Cheile TPM sunt ECDSA, nu Ed25519, ceea ce GitHub și OpenSSH acceptă ambele.

Un computer fără TPM, cum ar fi un Mac cu Apple Silicon, nu primește nicio cheie de la Omarchy. Adu-ți propria cheie, cu o frază de acces.

Ca să folosești cheia între computerele tale, autentifică-te cu `gh auth login` ca să apară Publish și Revoke în meniul SSH.

1. Alege _Configurare > Securitate > SSH > Publică cheia SSH pe GitHub_ pe fiecare computer sau rulează `omarchy security ssh publish`. Creează cheia dacă nu există încă una, o copiază și deschide pagina GitHub pentru adăugarea ei. Intituleaz-o cu numele computerului, ca să le poți deosebi. Asta îți permite și să faci `git push` prin SSH.
2. Pe un computer la care vrei să te conectezi, alege _Configurare > Securitate > SSH > Permite conectări SSH_ și alege să-ți iei cheile de pe GitHub.
3. Când adaugi sau retragi un computer, alege _Configurare > Securitate > SSH > Sincronizează cheile SSH de pe GitHub_ (sau rulează `omarchy security ssh sync`) pe cele la care te conectezi. Adaugă cheile publicate de atunci și le elimină pe cele pe care le-ai șters de pe GitHub. Cheile pe care le-ai adăugat manual sunt lăsate în pace. Fiecare cont este fixat la ID-ul său de cont GitHub, așa că, dacă altcineva îți preia vreodată numele de utilizator, sincronizarea refuză în loc să lase cheile acelei persoane să intre. După ce îți redenumești propriul cont, sincronizează noul nume.

Ca să retragi un computer sau să-l tai pe unul pe care l-ai pierdut, alege _Configurare > Securitate > SSH > Revocă cheia SSH pe GitHub_ (sau rulează `omarchy security ssh revoke`). Deschide pagina GitHub cu cheile tale și arată amprenta acestui computer, ca să poți șterge cheia corectă, apoi sincronizează ca la pasul 3. Dacă ștergi ultima cheie din contul tău GitHub, sincronizarea refuză în loc să te blocheze afară, așa că elimină manual linia ei `github:` din `~/.ssh/authorized_keys`.

Dacă fiecare cheie dintr-un cont sincronizat are deja restricții SSH locale, sincronizarea înregistrează ID-ul său de cont GitHub într-un comentariu `# omarchy-ssh-sync` în `~/.ssh/authorized_keys`. Elimină acel comentariu ca să oprești sincronizarea, păstrându-ți în același timp cheile restricționate.

GitHub elimină cheile care nu au fost folosite cu el timp de un an. Un computer care se conectează doar la celelalte computere ale tale va dispărea în acest fel, iar următoarea sincronizare îi elimină accesul.

## Agent SSH

Pe un computer cu TPM, Omarchy rulează din cutie un agent SSH: agentul TPM, care deține cheia acestui computer. Alte chei pe care le adaugi cu `ssh-add` merg la agentul propriu al OpenSSH din spatele lui, așa că un singur agent le deservește pe ambele și tastezi fraza de acces a unei chei o singură dată per conectare.

Dacă ai configurat înainte agentul gcr mai vechi, Omarchy l-a lăsat în pace. Alege _Configurare > Securitate > SSH > Comută SSH la TPM_ ca să treci la el, apoi deconectează-te și conectează-te din nou. Creează cheia acestui computer și, dacă `~/.ssh/config` trimite ssh la gcr, îndreaptă acea linie către agentul TPM și păstrează fișierul vechi ca `~/.ssh/config.bak`. Rulează `ssh-add path/to/private-key` după fiecare conectare ca să deblochezi o cheie pe care gcr obișnuia să o deblocheze din inelul tău de chei.

Dacă folosești 1Password pentru SSH, linia sa `IdentityAgent` din `~/.ssh/config` trimite ssh dincolo de cheia acestui computer, iar `omarchy security ssh key` spune acest lucru. Elimină acea linie ca să folosești cheia TPM sau păstrează-le pe ambele: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` arată cum să lași agentul TPM să ajungă și la cheile 1Password.

## Firewall-ul

Firewall-ul este pornit implicit și blochează tot traficul de intrare, cu câteva excepții:

| Permis la intrare | De ce |
| --- | --- |
| Portul 53317 | Partajare de fișiere [LocalSend](https://localsend.org/) |
| Multicast DNS (portul 5353) | Permite imprimantelor și altor dispozitive din rețeaua ta să se găsească reciproc. Anunță acolo și numele computerului tău. |
| Ping, DHCP și descoperire UPnP | Permisiunile standard ale UFW, inclusiv obținerea unei adrese de la routerul tău |
| Interogări DNS de la containere Docker | Acceptate numai la adresa bridge Docker (172.17.0.1), rezolvatorul propriu al computerului, din intervalele de adrese private pe care Docker le dă containerelor sale |

Alte două lucruri sunt închise, deși te-ai putea aștepta să fie deschise:

- **SSH este oprit** până când îl pornești prin _Configurare > Securitate > SSH > Permite conectări SSH_, care autorizează cheia ta SSH, oprește conectările cu parolă și abia apoi deschide portul 22 (limitat ca rată împotriva forței brute). _Oprește conectările SSH_ din același meniu îl oprește din nou.
- **Docker nu poate deschide porturi către lume din greșeală.** Omarchy folosește configurarea [ufw-docker](https://github.com/chaifeng/ufw-docker) ca să împiedice expunerea containerelor tale.

## De unde provine software-ul tău

În mod implicit, Omarchy se bazează numai pe pachete din depozitele proprii core/extra/multilib ale Arch (ale Arch Linux ARM pe mașinile ARM) și din propriul său Omarchy Package Repository. Poți instala software din AUR, dar instalarea de bază nu o face. Doar câteva instalări opționale, cum ar fi browserele terțe, trag din AUR.

Infrastructura de distribuție a Omarchy (ISO-urile, pachetele Omarchy, oglinda Arch) este găzduită pe CDN-ul Cloudflare, în spatele protecției sale DDoS, ceea ce o menține disponibilă. Totul este semnat, vezi [chei de semnare](#signing-keys).

## Predarea unei mașini pe care ai folosit-o deja

Dacă predai mașina ta altcuiva, nu trebuie să o reinstalezi. Rulează _Eliminare > Resetare la setările din fabrică_ în meniul Omarchy, tastează `reset` pentru confirmare, introdu parola de criptare a unității dacă ți se cere și repornește.

Aceasta șterge fiecare cont de utilizator și tot ce se află în `/home`, aruncă toate pachetele și modificările de sistem pe care le-ai făcut de la instalare și șterge identitatea mașinii: conexiuni de rețea, chei de gazdă și tot. Ce revine este expertul de configurare de la prima pornire, gata ca noul său proprietar să-și introducă propriul nume și o parolă, care deblochează și unitatea dacă este criptată.

Trei lucruri de știut mai întâi:

- Funcționează prin restaurarea [instantaneului](48-system-snapshots.md) de bază pe care îl face programul de instalare, așa că este disponibil numai pe mașinile instalate din ISO-ul Omarchy.
- Resetarea la setările din fabrică nu este o ștergere securizată. Pe o unitate necriptată îți șterge fișierele, iar pe una criptată schimbă parola fără să recripteze ce se afla acolo. Dacă datele au fost sensibile, folosește procedura de ștergere securizată a producătorului unității înainte să reinstalezi și să predai mașina.
- Dacă ai pornit Secure Boot, [oprește-l](#turn-off-secure-boot) înainte de resetare. O mașină care a fost mutată la systemd-boot pentru Secure Boot revine la bootloader-ul său original, așa că următorul său proprietar configurează Secure Boot de la început.

## Chei de semnare

Fiecare ISO și pachet Omarchy este semnat, așa că poți verifica dacă ce ai descărcat este ce a publicat Omarchy. Cheia publică pentru toate semnăturile ISO și pachetele din depozitul Omarchy este `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifică la openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pachetul `omarchy/omarchy-keyring` o conține, de asemenea, și este modul în care orice schimbare viitoare a cheii ajunge la mașina ta.

Poți găsi semnătura pentru orice lansare ISO adăugând `.sig` la URL-ul ei, cum ar fi `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` sau `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-urile ediției pentru China încep în schimb cu `omarchy-cn`, cum ar fi `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot face computerul tău să verifice dacă bootloader-ul (micul program care pornește Omarchy) și kernelul sunt semnate înainte să le pornească, așa că nimic modificat nu se poate încărca la pornire. Nu ai nevoie de el pentru utilizarea zilnică, dar unele jocuri au, cum ar fi [Fortnite](23-gaming.md#fortnite).

Funcționează pe majoritatea PC-urilor Intel și AMD și pe mașinile UEFI ARM64 cu TPM 2.0, ARM SMMU și kernelul ARM64 semnat (`linux-omarchy-efi-signed`, cum ar fi laptopurile Snapdragon acceptate). Nu este disponibil pe Mac-uri, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 sau pe mașinile ARM fără TPM 2.0 sau fără gestionarea cheilor UEFI Secure Boot. ZBook are nevoie de o soluție alternativă pentru repaus care intră în conflict cu Secure Boot.

Cea mai ușoară modalitate de a-l configura este _Configurare > Securitate > Secure Boot_ în meniul Omarchy (`Super + Space`), care te ghidează prin tot ce este mai jos și se redeschide după fiecare repornire. Dacă acel element de meniu nu este acolo, Secure Boot nu este disponibil pe această instalare. Pașii de mai jos sunt același lucru făcut manual.

Câțiva pași au loc în setările tale UEFI, ecranul de configurare a firmware-ului care obișnuia să se numească BIOS. `systemctl reboot --firmware-setup` repornește direct în el.

### Înainte să începi

Știi ce pierzi:

- Hibernarea nu funcționează cât timp Secure Boot este pornit.
- Unele instantanee mai vechi nu pot fi restaurate.

Apoi verifică fiecare dintre acestea:

- **Windows cu BitLocker?** [Suspendă BitLocker](#windows-and-bitlocker) înainte să schimbi orice în setările tale UEFI.
- **La zi?** Rulează `omarchy update` și repornește dacă îți cere asta.
- **TPM 2.0 și IOMMU pornite?** În setările tale UEFI, pornește **TPM 2.0**, cipul de securitate din computerul tău (numit adesea Intel PTT sau AMD fTPM), și **IOMMU**, care îngrădește ce pot accesa dispozitivele în memorie (Intel VT-d sau AMD-Vi).
- **Poți șterge cheile Secure Boot?** Setările tale UEFI trebuie să-ți permită. Unele laptopuri, cum ar fi multe Razer Blade, nu o permit și nu pot folosi încă Secure Boot.
- **Încă pe Limine cu un disc MBR?** Înainte ca Omarchy să poată comuta la systemd-boot pentru Secure Boot, discul care deține partiția ta de sistem EFI trebuie să folosească GPT. Comutarea se oprește înainte să facă modificări dacă găsește MBR (`dos`).
- **Care bootloader?** Rulează `omarchy boot backend`. Dacă spune `limine`, trebuie să folosești meniul mai degrabă decât pașii de mai jos, deoarece mai întâi îți mută computerul la systemd-boot, bootloader-ul de care are nevoie Secure Boot. Asta durează două reporniri și nu poate fi anulat. Mutarea șterge instantaneele tale mai vechi, iar Windows poate dispărea din meniul de pornire, așa că asigură-te că meniul de pornire propriu al computerului tău poate porni Windows înainte să începi.

### Pornește Secure Boot

1. Verifică dacă computerul tău este pregătit.

   ```bash
   sudo omarchy boot secure --check
   ```

   Dacă nu afișează nimic, ești pregătit. Dacă raportează o problemă, rezolv-o (vezi [Depanare](#troubleshooting)) și rulează verificarea din nou.

2. Dacă ai configurat deja Omarchy Secure Boot și ți-ai păstrat cheile sau îți gestionezi cheile cu `sbctl`, treci la pasul 3. Dacă te bazezi pe alte chei Secure Boot personalizate, oprește-te aici și verifică cu oricine gestionează acele chei. Ștergerea lor poate împiedica pornirea altui sistem de operare. În caz contrar, repornește în setările tale UEFI cu `systemctl reboot --firmware-setup`, șterge toate cheile Secure Boot așa cum se arată în tabelul de mai jos, apoi salvează și ieși.

3. Înapoi în Omarchy, înrolează cheile Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Pe Snapdragon X2 HP OmniBook Ultra 14, repornește direct în setările UEFI cu `systemctl reboot --firmware-setup` și setează **Secure Boot** la **Enabled** înainte să pornești Omarchy. La prima pornire imediat după **Clear All Secure Boot Keys**, firmware-ul HP poate șterge o dată cheile nou înrolate (chiar și când intri direct în UEFI); dacă UEFI arată în continuare **Platform Key: Not Enrolled**, ieși fără să salvezi, înrolează încă o dată, apoi activează **Secure Boot** în UEFI. Pe alte modele, repornește normal.

4. Majoritatea computerelor pornesc singure Secure Boot după aceasta. Dacă al tău nu o face, pornește-l în setările tale UEFI. Pe plăcile ASUS, setează și **OS Type** la **Windows UEFI Mode**.

5. Verifică dacă funcționează. Fiecare linie ar trebui să spună `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Dacă ai suspendat BitLocker, pornește în Windows și [pornește-l din nou](#windows-and-bitlocker).

### Ștergerea cheilor Secure Boot

Alege opțiunea care șterge **toate** cheile. Nu alege **Restore Factory Keys**, **Reset All Keys** sau **Reset BIOS Defaults**. Numele meniurilor variază între modele, așa că verifică manualul computerului tău dacă nu o găsești.

| Marcă | Unde o găsești |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: activează **Custom Mode**, apoi **Delete All Keys**. Lasă Custom Mode pornit. Pe modelele cu un meniu _Security_ InsydeH2O (cum ar fi XPS 13 DX13260), setează **Secure Boot** la **Enabled**, **Select Secure Mode** la **Audit Mode**, apoi, sub _Expert Key Management_, activează **Custom Mode** și setează **Delete all Keys** la **YES**; acceptă orice cod de confirmare afișat la repornire. Vezi [Depanare](#troubleshooting). Dacă ecranul rămâne negru la pornire ulterior pe un desktop cu o placă grafică, conectează monitorul la placa de bază în schimb. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Pe unele modele, **Reset to Setup Mode** nu le șterge pe toate. |
| **ASUS** | _Boot > Secure Boot_: setează **Secure Boot Mode** la **Custom**, apoi _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: setează **Secure Boot Mode** la **Custom**, oprește **Provision Factory Default Keys**, apoi _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: setează **Secure Boot Mode** la **Custom**, apoi _Key Management > Reset to Setup Mode_. Răspunde nu dacă oferă **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: setează **Secure Boot Mode** la **Custom**, apoi _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (sau _Boot Options_ pe OmniBook): **Clear All Secure Boot Keys**, apoi confirmă când repornești. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lasă **Enforce Secure Boot** pornit. |

### Windows și BitLocker

BitLocker este criptarea de disc a Windows și poate cere cheia sa de recuperare când configurarea de pornire se schimbă. Așa că, dacă folosești și Windows cu BitLocker, suspendă-l cât timp configurezi Secure Boot. (Suspendarea este suficientă aici. Instalarea Omarchy lângă Windows este diferită: pentru aceea, BitLocker trebuie să fie [oprit complet](04-dual-boot-install.md#bitlocker).)

Mai întâi, salvează cheia ta de recuperare de 48 de cifre undeva în afara acestui computer. Apoi, înainte să schimbi orice setare UEFI, deschide un terminal ca administrator în Windows și rulează:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Când ești gata să pornești BitLocker din nou, pornește Windows din meniul de pornire propriu al computerului tău și rulează aceasta într-un terminal de administrator.

```powershell
manage-bde -protectors -enable C:
```

### Oprește Secure Boot

1. Dacă folosești Windows cu BitLocker, [suspendă-l](#windows-and-bitlocker) mai întâi.
2. Repornește în setările tale UEFI cu `systemctl reboot --firmware-setup` și setează **Secure Boot** la **Disabled**.
3. Înapoi în Omarchy, rulează:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Dacă ai suspendat BitLocker, pornește în Windows și [pornește-l din nou](#windows-and-bitlocker).

### Depanare

| Problemă | Remediere |
|---|---|
| Verificarea menționează module DKMS | Modulele DKMS sunt drivere pe care computerul tău le-a construit singur, iar Secure Boot nu le poate încărca. Elimină pachetul `-dkms` pe care îl numește și folderul său rămas în `/var/lib/dkms` sau înlocuiește-l cu versiunea semnată a Omarchy, cum ar fi `linux-omarchy-nvidia-open` pentru `nvidia-open-dkms`. Pentru controllere Xbox, rulează `omarchy install gaming xbox-controllers`. Driverele semnate au nevoie ca `linux-omarchy` să fie singurul tău kernel și să nu fie reținut de la actualizări. |
| TPM 2.0 lipsește | Pornește **TPM 2.0** (Intel PTT sau AMD fTPM) în setările tale UEFI. Dacă există o setare pentru banca PCR, alege **SHA-256**. |
| IOMMU este indisponibil | Pornește **Intel VT-d** sau **AMD-Vi** în setările tale UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rulează `sudo omarchy boot rebuild` și repornește. |
| O eroare de cheie `immutable` în timpul înrolării | Este posibil ca firmware-ul tău să fi șters doar o cheie. Dacă configurezi cu chei noi, folosește opțiunea care șterge **toate** cheile Secure Boot. |
| Configurarea îți cere în continuare să ștergi cheile sau UEFI oferă numai **Audit Mode** | Pe firmware-ul Dell afectat, șterge toate cheile Secure Boot și selectează **Audit Mode** în UEFI. Pe firmware-ul XPS 13 DX13260 InsydeH2O (fila _Security_), setează **Secure Boot** la **Enabled**, **Select Secure Mode** la **Audit Mode**, apoi, sub _Expert Key Management_, setează **Custom Mode** la **Enabled** și **Delete all Keys** la **YES** și acceptă codul de confirmare afișat la repornire. Aplicarea Secure Boot rămâne oprită cât timp firmware-ul este în Audit Mode. Pornește Omarchy și deschide _Configurare > Securitate > Secure Boot_. Alege **Re-enroll Secure Boot keys** dacă este oferit, apoi confirmă **Enable Secure Boot now?** și urmează instrucțiunile de repornire ale expertului. |
| `SecureBoot=0` după repornire | Pornește **Secure Boot** în setările tale UEFI. Pe plăcile ASUS, setează și **OS Type** la **Windows UEFI Mode**. |
| O eroare `extra signature` | Un alt instrument, cum ar fi `sbctl sign`, a resemnat fișierele de pornire ale Omarchy. Rulează `sudo omarchy boot secure status` și folosește `sudo sbctl remove-file <path>` pentru fiecare cale listată pe linia `sbctl tracking`. Dacă eroarea numește kernelul, reinstalează-l cu `sudo pacman -S linux-omarchy`. Dacă numește încărcătorul, rulează `sudo pacman -S systemd-boot-omarchy-signed`. Apoi rulează `sudo omarchy boot rebuild`. Nu folosi `sbctl sign` pe fișierele Omarchy. |
| Resetarea la setările din fabrică sau restaurarea unui instantaneu refuză să ruleze | [Oprește Secure Boot](#turn-off-secure-boot) mai întâi. |
