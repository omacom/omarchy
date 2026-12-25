# Securitate

Omarchy tratează securitatea extrem de serios. Acesta este menit să fie un sistem de operare pe care îl poți folosi pentru a face _Real Work_ în _Real World_, unde pierderea unui laptop nu poate duce la o urgență de securitate. Din cutie, fără nimic de configurat de tine:

- **Imaginea ISO actuală Omarchy îți criptează sistemul și fișierele.** Folosește LUKS, criptarea standard de disc pe Linux. Parola discului îți protejează fișierele dacă computerul este pierdut sau furat. Instalările mai vechi este posibil să fi fost configurate fără criptare.
- **Firewallul este pornit.** Tot traficul de intrare este blocat, cu excepția puținului de care are nevoie o rețea de acasă. Vezi [firewallul](#the-firewall).
- **Remedierile de securitate sosesc rapid.** Arch, distribuția pe care este construit Omarchy, este o distribuție rolling, așa că o remediere pentru orice vulnerabilitate este disponibilă imediat ce este împachetată. Rulează `omarchy update` și o ai.
- **Software-ul tău provine dintr-o listă scurtă de surse.** Vezi [de unde provine software-ul tău](#where-your-software-comes-from).

Restul acestui capitol este despre ce poți schimba: parolele tale, când aparatul le cere, cum să predai un aparat mai departe și Secure Boot. Pentru autentificarea cu amprentă și FIDO2, vezi [autentificare hardware](38-hardware-authentication.md).

## Schimbarea parolelor tale

O instalare criptată are două parole: una deblochează unitatea la pornire, cealaltă este pentru autentificare și `sudo`. Configurarea le face identice, iar _Update > Password_ din meniul Omarchy (`Super + Space`) le schimbă pe amândouă împreună, așa că rămân identice. Cere parola curentă a unității, apoi pe cea nouă, o schimbă pe cea a unității, apoi setează parola ta de autentificare să coincidă.

- Pe un aparat fără criptarea unității, schimbă doar parola ta de autentificare.
- Dacă o schimbare este întreruptă, rulează din nou _Update > Password_. Cere parola care deblochează unitatea acum, termină schimbarea și setează parola ta de autentificare la aceasta.
- Pentru a schimba parola altei unități criptate, rulează `omarchy drive password` într-un terminal.

## sudo fără parolă

Uneori vrei ca `sudo` să nu mai întrebe, cel mai adesea atunci când un agent AI face o bucată lungă de muncă de sistem pentru tine. _Setup > Security > Passwordless Sudo_ activează acest lucru și rămâne activ, și după reporniri, până când îl oprești. O pictogramă roșie de avertizare stă lângă ceilalți indicatori din bara de sus tot timpul. Dă clic pe ea, sau rulează din nou comanda, pentru a opri sudo fără parolă. Dintr-un terminal, este `omarchy security passwordless sudo`.

Dacă comanda raportează o eroare de autorizare sau de curățare, rezolv-o înainte să încerci din nou: o eroare nu înseamnă că sudo fără parolă este oprit.

Fii cu ochii deschiși la acest aspect: cât timp este activ, orice rulează ca utilizatorul tău poate face orice ca root fără să fie întrebat. Acesta este întregul scop și este, de asemenea, întregul risc.

## Blocarea discului

Pe un computer cu un cip de securitate TPM 2.0, _Setup > Security > Disk Lock_ leagă discul tău criptat de acest computer. Tot tastezi aceeași parolă de disc la pornire, dar funcționează doar împreună cu cipul, așa că cineva care scoate discul, sau îl copiază, nu îl poate deschide doar cu parola. O instalare nouă activează în mod normal acest lucru de la sine atunci când computerul îl acceptă, dar îl lasă oprit pe un disc criptat pe care l-ai pregătit singur.

Activarea lui îți dă o cheie de recuperare, cu excepția cazului în care discul are deja una. Salveaz-o în managerul tău de parole: deschide discul dacă cipul este vreodată resetat sau înlocuit. Alege din nou Disk Lock pentru a-l opri, ceea ce ar trebui să faci înainte să muți discul pe alt computer sau să înlocuiești placa de bază. Într-un terminal, `omarchy security tpm` face același lucru.

## Autentificare fără parolă

Unele aparate trebuie să pornească fără nimeni acolo care să tasteze parola discului: un aparat la distanță, un server de acasă sau unul pe care l-ai predat unui agent. _Setup > Security > Passwordless Login_ pune o cheie care deblochează discul în imaginea de pornire, așa că aparatul pornește direct pe desktopul tău. Și trezirea din repaus nu mai cere parola ta. Rămâne activ, cu o pictogramă roșie de avertizare în bara de sus, până când dai clic pe acea pictogramă sau îl rulezi din nou pentru a-l opri, ceea ce elimină cheia de pe disc.

Cât timp este activ, criptarea nu mai protejează aparatul împotriva cuiva care îl ia: cheia călătorește cu el. Activează-l doar atât timp cât ai nevoie de el. (Pentru instalări nesupravegheate ale unor astfel de aparate, vezi [instalări nesupravegheate](06-unattended-installs.md).)

## Chei SSH

Fiecare computer cu un TPM, cipul de securitate încorporat în majoritatea laptopurilor din 2016 încoace, poate avea o cheie SSH a lui, legată de acel cip. Nimic secret nu este copiat vreodată între computerele tale, iar pierderea unui laptop înseamnă eliminarea unei singure chei. Rulează `omarchy security ssh key` pentru a vedea cheia publică a acestui computer. Prima dată, creează una.

Cheia funcționează fără frază de acces sau solicitare, iar fișierul ei este inutil pe orice alt aparat, așa că nu poate fi copiată de acolo și folosită în altă parte. Un program care rulează ca tine pe acest computer o poate folosi în continuare cât timp rulează. Cheile TPM sunt ECDSA, nu Ed25519, ceea ce GitHub și OpenSSH acceptă amândouă.

Un computer fără TPM, cum ar fi un Mac cu Apple Silicon, nu primește nicio cheie de la Omarchy. Adu-o pe a ta, cu o frază de acces.

Pentru a folosi cheia între computerele tale, autentifică-te cu `gh auth login` pentru a afișa Publish și Revoke în meniul SSH.

1. Alege _Setup > Security > SSH > Publish Key to GitHub_ pe fiecare computer, sau rulează `omarchy security ssh publish`. Creează cheia dacă nu există încă una, o copiază și deschide pagina GitHub pentru adăugarea ei. Intituleaz-o cu numele computerului, ca să le poți deosebi. Asta îți permite și să faci `git push` prin SSH.
2. Pe un computer pe care vrei să te autentifici, alege _Setup > Security > SSH > Allow Logins_ și alege să îți iei cheile de pe GitHub.
3. Când adaugi sau retragi un computer, alege _Setup > Security > SSH > Sync Keys from GitHub_ (sau rulează `omarchy security ssh sync`) pe cele pe care te autentifici. Adaugă cheile publicate de atunci și le elimină pe cele pe care le-ai șters de pe GitHub. Cheile pe care le-ai adăugat manual sunt lăsate în pace. Fiecare cont este fixat la ID-ul său de cont GitHub, așa că, dacă altcineva îți preia vreodată numele de utilizator, sincronizarea refuză în loc să lase cheile lui să intre. După ce îți redenumești propriul cont, sincronizează noul nume.

Pentru a retrage un computer, sau a-l tăia pe unul pe care l-ai pierdut, alege _Setup > Security > SSH > Revoke Key on GitHub_ (sau rulează `omarchy security ssh revoke`). Deschide pagina GitHub cu cheile tale și arată amprenta acestui computer, ca să o poți șterge pe cea potrivită, apoi sincronizează ca la pasul 3. Dacă ștergi ultima cheie din contul tău GitHub, sincronizarea refuză în loc să te blocheze afară, așa că elimină manual linia ei `github:` din `~/.ssh/authorized_keys`.

Dacă fiecare cheie dintr-un cont sincronizat are deja restricții SSH locale, sincronizarea înregistrează ID-ul său de cont GitHub într-un comentariu `# omarchy-ssh-sync` în `~/.ssh/authorized_keys`. Elimină acel comentariu pentru a opri sincronizarea, păstrându-ți în același timp cheile restricționate.

GitHub elimină cheile care nu au fost folosite cu el timp de un an. Un computer care se autentifică doar pe celelalte computere ale tale va dispărea în acest fel, iar următoarea sincronizare îi elimină accesul.

## Agent SSH

Pe un computer cu un TPM, Omarchy rulează un agent SSH din cutie: agentul TPM, care deține cheia acestui computer. Alte chei pe care le adaugi cu `ssh-add` merg la agentul propriu al OpenSSH din spatele lui, așa că un singur agent le deservește pe amândouă, iar tu tastezi fraza de acces a unei chei o dată per autentificare.

Dacă ai configurat înainte agentul gcr mai vechi, Omarchy l-a lăsat în pace. Alege _Setup > Security > SSH > Switch to TPM_ pentru a trece la el, apoi deconectează-te și conectează-te din nou. Creează cheia acestui computer, iar dacă `~/.ssh/config` trimite ssh la gcr, îndreaptă acea linie către agentul TPM și păstrează fișierul vechi ca `~/.ssh/config.bak`. Rulează `ssh-add path/to/private-key` după fiecare autentificare pentru a debloca o cheie pe care gcr o debloca din inelul tău de chei.

Dacă folosești 1Password pentru SSH, linia lui `IdentityAgent` din `~/.ssh/config` trimite ssh dincolo de cheia acestui computer, iar `omarchy security ssh key` spune acest lucru. Elimină acea linie pentru a folosi cheia TPM, sau păstrează-le pe amândouă: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` arată cum să lași agentul TPM să ajungă și la cheile 1Password.

## Firewallul

Firewallul este activ în mod implicit și blochează tot traficul de intrare, cu câteva excepții:

| Admis la intrare | De ce |
| --- | --- |
| Port 53317 | Partajare de fișiere [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Permite imprimantelor și altor dispozitive din rețeaua ta să se găsească reciproc. De asemenea, anunță acolo numele computerului tău. |
| Ping, DHCP și descoperire UPnP | Permisiunile standard ale UFW, inclusiv obținerea unei adrese de la routerul tău |
| Interogări DNS de la containere Docker | Acceptate doar la adresa punții Docker (172.17.0.1), rezolvatorul propriu al computerului, din intervalele de adrese private pe care Docker le dă containerelor sale |

Încă două lucruri sunt blocate, la care te-ai putea aștepta să fie deschise:

- **SSH este oprit** până când îl pornești prin _Setup > Security > SSH > Allow Logins_, care autorizează cheia ta SSH, oprește autentificările cu parolă și abia apoi deschide portul 22 (limitat ca ritm împotriva forței brute). _Stop Logins_ din același meniu îl oprește din nou.
- **Docker nu poate deschide porturi către lume din greșeală.** Omarchy folosește configurația [ufw-docker](https://github.com/chaifeng/ufw-docker) pentru a împiedica expunerea containerelor tale.

## De unde provine software-ul tău

În mod implicit, Omarchy se bazează doar pe pachete din depozitele proprii core/extra/multilib ale Arch (cele ale Arch Linux ARM pe aparatele ARM) și pe propriul său Omarchy Package Repository. Poți instala software din AUR, dar instalarea de bază nu o face. Doar câteva instalări opționale, cum ar fi browserele terțe, trag din AUR.

Infrastructura de distribuție a Omarchy (imaginile ISO, pachetele Omarchy, oglinda Arch) este găzduită pe CDN-ul Cloudflare, în spatele protecției sale DDoS, ceea ce o menține disponibilă. Totul este semnat, vezi [chei de semnare](#signing-keys).

## Predarea unui aparat pe care l-ai folosit deja

Dacă predai aparatul tău altcuiva, nu trebuie să îl reinstalezi. Rulează _Remove > Factory Reset_ în meniul Omarchy, tastează `reset` pentru a confirma, introdu parola de criptare a unității dacă ți se cere și repornește.

Asta șterge fiecare cont de utilizator și tot ce se află în `/home`, aruncă toate pachetele și schimbările de sistem pe care le-ai făcut de la instalare și șterge identitatea aparatului: conexiuni de rețea, chei de gazdă și tot. Ceea ce revine este expertul de configurare de la prima pornire, pregătit pentru ca noul său proprietar să introducă propriul nume și o parolă, care deblochează și unitatea dacă este criptată.

Trei lucruri de știut mai întâi:

- Funcționează prin restaurarea [instantaneului](48-system-snapshots.md) de bază pe care îl face programul de instalare, așa că este disponibil doar pe aparate instalate din imaginea ISO Omarchy.
- Resetarea la setările din fabrică nu este o ștergere sigură. Pe o unitate necriptată îți șterge fișierele, iar pe una criptată schimbă parola fără a recripta ce era acolo. Dacă datele au fost sensibile, folosește procedura de ștergere sigură a producătorului unității înainte de a reinstala și a preda aparatul.
- Dacă ai activat Secure Boot, [oprește-l](#turn-off-secure-boot) înainte de resetare. Un aparat care a fost mutat la systemd-boot pentru Secure Boot revine la bootloaderul său original, așa că următorul său proprietar configurează Secure Boot de la început.

## Chei de semnare

Fiecare imagine ISO și pachet Omarchy este semnat, ca să poți verifica dacă ce ai descărcat este ce a publicat Omarchy. Cheia publică pentru toate semnăturile ISO și pachetele din depozitul Omarchy este `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifică la openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pachetul `omarchy/omarchy-keyring` o conține, de asemenea, și este modul în care orice schimbare viitoare de cheie ajunge la aparatul tău.

Poți găsi semnătura pentru orice lansare ISO adăugând `.sig` la adresa ei URL, ca `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` sau `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Imaginile ISO ale ediției China încep în schimb cu `omarchy-cn`, ca `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot face ca computerul tău să verifice dacă bootloaderul (micul program care pornește Omarchy) și nucleul sunt semnate înainte să le pornească, ca nimic modificat să nu se poată încărca la pornire. Nu ai nevoie de el pentru utilizarea zilnică, dar unele jocuri au, ca [Fortnite](23-gaming.md#fortnite).

Funcționează pe majoritatea PC-urilor Intel și AMD și pe aparatele UEFI ARM64 cu TPM 2.0, ARM SMMU și nucleul ARM64 semnat (`linux-omarchy-efi-signed`, cum ar fi laptopurile Snapdragon acceptate). Nu este disponibil pe Mac-uri, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 sau aparate ARM fără TPM 2.0 sau fără gestionarea cheilor UEFI Secure Boot. ZBook are nevoie de o soluție alternativă pentru repaus care intră în conflict cu Secure Boot.

Cea mai ușoară cale de a-l configura este _Setup > Security > Secure Boot_ în meniul Omarchy (`Super + Space`), care te ghidează prin configurare și se redeschide după fiecare repornire. Dacă acel element de meniu nu este acolo, Secure Boot nu este disponibil pe această instalare. Pașii de mai jos sunt același lucru făcut manual. Pe plăcile MSI, verifică și presetarea firmware-ului la pasul 4 din [Pornirea Secure Boot](#turn-on-secure-boot).

Mai mulți pași au loc în setările tale UEFI, ecranul de configurare a firmware-ului care obișnuia să se numească BIOS. `systemctl reboot --firmware-setup` repornește direct în el.

### Înainte să începi

Află la ce renunți:

- Hibernarea nu funcționează cât timp Secure Boot este activ.
- Unele instantanee mai vechi nu pot fi restaurate.

Apoi verifică fiecare dintre acestea:

- **Windows cu BitLocker?** [Suspendă BitLocker](#windows-and-bitlocker) înainte să schimbi ceva în setările tale UEFI.
- **La zi?** Rulează `omarchy update` și repornește dacă îți cere asta.
- **TPM 2.0 și IOMMU activate?** În setările tale UEFI, activează **TPM 2.0**, cipul de securitate din computerul tău (adesea numit Intel PTT sau AMD fTPM), și **IOMMU**, care împrejmuiește ce pot atinge dispozitivele în memorie (Intel VT-d sau AMD-Vi).
- **Poți șterge cheile Secure Boot?** Setările tale UEFI trebuie să îți permită asta. Unele laptopuri, ca multe Razer Blades, nu o permit și încă nu pot folosi Secure Boot.
- **Încă pe Limine cu un disc MBR?** Înainte ca Omarchy să poată trece la systemd-boot pentru Secure Boot, discul care deține partiția ta de sistem EFI trebuie să folosească GPT. Trecerea se oprește înainte de a face schimbări dacă găsește MBR (`dos`).
- **Care bootloader?** Rulează `omarchy boot backend`. Dacă spune `limine`, trebuie să folosești meniul în loc de pașii de mai jos, deoarece mai întâi mută computerul tău la systemd-boot, bootloaderul de care are nevoie Secure Boot. Asta necesită două reporniri și nu poate fi anulat. Mutarea șterge instantaneele tale mai vechi, iar Windows poate dispărea din meniul de pornire, așa că asigură-te că meniul de pornire propriu al computerului tău poate porni Windows înainte să începi.

### Pornirea Secure Boot

1. Verifică dacă computerul tău este pregătit.

   ```bash
   sudo omarchy boot secure --check
   ```

   Dacă nu afișează nimic, ești pregătit. Dacă raportează o problemă, rezolv-o (vezi [Depanare](#troubleshooting)) și rulează din nou verificarea.

2. Dacă ai configurat deja Omarchy Secure Boot și i-ai păstrat cheile, sau îți gestionezi cheile cu `sbctl`, sari la pasul 3. Dacă te bazezi pe alte chei Secure Boot personalizate, oprește-te aici și verifică cu cine gestionează acele chei. Ștergerea lor poate împiedica pornirea altui sistem de operare. În caz contrar, repornește în setările tale UEFI cu `systemctl reboot --firmware-setup`, șterge toate cheile Secure Boot după cum se arată în tabelul de mai jos, apoi salvează și ieși.

3. Înapoi în Omarchy, înrolează cheile Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Pe Snapdragon X2 HP OmniBook Ultra 14, repornește direct în setările UEFI cu `systemctl reboot --firmware-setup` și setează **Secure Boot** la **Enabled** înainte de a porni Omarchy. La prima pornire imediat după **Clear All Secure Boot Keys**, firmware-ul HP poate șterge o dată cheile nou înrolate (chiar și atunci când intri direct în UEFI); dacă UEFI arată încă **Platform Key: Not Enrolled**, ieși fără să salvezi, înrolează o dată în plus, apoi activează **Secure Boot** în UEFI. Pe alte modele, repornește normal.

4. Majoritatea computerelor activează Secure Boot de la sine după asta. Dacă al tău nu o face, activează-l în setările tale UEFI. Pe plăcile ASUS, setează și **OS Type** la **Windows UEFI Mode**.

   Pe plăcile MSI, dacă setările tale UEFI au o opțiune **Secure Boot Preset**, asigură-te că este setată la **Maximum Security**, chiar dacă Secure Boot s-a activat automat. Fă asta înainte de a relua BitLocker dacă l-ai suspendat. Presetarea **Hardware/OS Compatibility** poate permite componente de pornire care nu trec verificările de semnătură.

5. Verifică dacă funcționează. Fiecare linie ar trebui să spună `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Dacă ai suspendat BitLocker, pornește în Windows și [activează-l din nou](#windows-and-bitlocker).

### Ștergerea cheilor Secure Boot

Alege opțiunea care șterge **toate** cheile. Nu alege **Restore Factory Keys**, **Reset All Keys** sau **Reset BIOS Defaults**. Numele meniurilor variază între modele, așa că verifică manualul computerului tău dacă nu o poți găsi.

| Marcă | Unde o găsești |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: activează **Custom Mode**, apoi **Delete All Keys**. Lasă Custom Mode activ. Pe modelele cu un meniu _Security_ InsydeH2O (cum ar fi XPS 13 DX13260), setează **Secure Boot** la **Enabled**, **Select Secure Mode** la **Audit Mode**, apoi sub _Expert Key Management_ activează **Custom Mode** și setează **Delete all Keys** la **YES**; acceptă orice cod de confirmare afișat la repornire. Vezi [Depanare](#troubleshooting). Dacă ecranul rămâne negru la pornire după aceea pe un desktop cu placă grafică, conectează monitorul la placa de bază în schimb. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Pe unele modele, **Reset to Setup Mode** nu le șterge pe toate. |
| **ASUS** | _Boot > Secure Boot_: setează **Secure Boot Mode** la **Custom**, apoi _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: setează **Secure Boot Mode** la **Custom**, dezactivează **Provision Factory Default Keys**, apoi _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: setează **Secure Boot Mode** la **Custom**, apoi _Key Management > Reset to Setup Mode_. Răspunde nu dacă îți oferă **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: setează **Secure Boot Mode** la **Custom**, apoi _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (sau _Boot Options_ pe OmniBook): **Clear All Secure Boot Keys**, apoi confirmă când repornești. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lasă **Enforce Secure Boot** activ. |

### Windows și BitLocker

BitLocker este criptarea de disc a Windows, iar el poate cere cheia lui de recuperare atunci când configurația de pornire se schimbă. Așa că, dacă folosești și Windows cu BitLocker, suspendă-l cât timp configurezi Secure Boot. (Suspendarea este suficientă aici. Instalarea Omarchy lângă Windows este diferită: pentru aceea, BitLocker trebuie să fie [dezactivat complet](04-dual-boot-install.md#bitlocker).)

Mai întâi, salvează-ți cheia de recuperare de 48 de cifre undeva în afara acestui computer. Apoi, înainte de a schimba orice setare UEFI, deschide un terminal ca administrator în Windows și rulează:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Când ești gata să activezi din nou BitLocker, pornește Windows din meniul de pornire propriu al computerului tău și rulează asta într-un terminal de administrator.

```powershell
manage-bde -protectors -enable C:
```

### Oprirea Secure Boot

1. Dacă folosești Windows cu BitLocker, [suspendă-l](#windows-and-bitlocker) mai întâi.
2. Repornește în setările tale UEFI cu `systemctl reboot --firmware-setup` și setează **Secure Boot** la **Disabled**.
3. Înapoi în Omarchy, rulează:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Dacă ai suspendat BitLocker, pornește în Windows și [activează-l din nou](#windows-and-bitlocker).

### Depanare

| Problemă | Remediere |
|---|---|
| Verificarea menționează module DKMS | Modulele DKMS sunt drivere pe care computerul tău le-a construit singur, iar Secure Boot nu le poate încărca. Elimină pachetul `-dkms` pe care îl numește și folderul lui rămas în `/var/lib/dkms`, sau înlocuiește-l cu versiunea semnată a Omarchy, cum ar fi `linux-omarchy-nvidia-open` pentru `nvidia-open-dkms`. Pentru controlere Xbox, rulează `omarchy install gaming xbox-controllers`. Driverele semnate au nevoie ca `linux-omarchy` să fie singurul tău nucleu și să nu fie reținut de la actualizări. |
| TPM 2.0 lipsește | Activează **TPM 2.0** (Intel PTT sau AMD fTPM) în setările tale UEFI. Dacă există o setare de bancă PCR, alege **SHA-256**. |
| IOMMU nu este disponibil | Activează **Intel VT-d** sau **AMD-Vi** în setările tale UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rulează `sudo omarchy boot rebuild` și repornește. |
| O eroare de cheie `immutable` în timpul înrolării | Este posibil ca firmware-ul tău să fi șters doar o cheie. Dacă configurezi cu chei noi, folosește opțiunea care șterge **toate** cheile Secure Boot. |
| Configurarea îți cere întruna să ștergi cheile, sau UEFI oferă doar **Audit Mode** | Pe firmware-ul Dell afectat, șterge toate cheile Secure Boot și selectează **Audit Mode** în UEFI. Pe firmware-ul XPS 13 DX13260 InsydeH2O (fila _Security_), setează **Secure Boot** la **Enabled**, **Select Secure Mode** la **Audit Mode**, apoi sub _Expert Key Management_ setează **Custom Mode** la **Enabled** și **Delete all Keys** la **YES** și acceptă codul de confirmare afișat la repornire. Impunerea Secure Boot rămâne oprită cât timp firmware-ul este în Audit Mode. Pornește Omarchy și deschide _Setup > Security > Secure Boot_. Alege **Re-enroll Secure Boot keys** dacă este oferit, apoi confirmă **Enable Secure Boot now?** și urmează instrucțiunile de repornire ale expertului. |
| `SecureBoot=0` după repornire | Activează **Secure Boot** în setările tale UEFI. Pe plăcile ASUS, setează și **OS Type** la **Windows UEFI Mode**. |
| O eroare `extra signature` | Alt instrument, cum ar fi `sbctl sign`, a resemnat fișierele de pornire ale Omarchy. Rulează `sudo omarchy boot secure status` și folosește `sudo sbctl remove-file <path>` pentru fiecare cale listată pe linia `sbctl tracking`. Dacă eroarea numește nucleul, reinstalează-l cu `sudo pacman -S linux-omarchy`. Dacă numește încărcătorul, rulează `sudo pacman -S systemd-boot-omarchy-signed`. Apoi rulează `sudo omarchy boot rebuild`. Nu folosi `sbctl sign` pe fișierele Omarchy. |
| Resetarea la setările din fabrică sau restaurarea unui instantaneu refuză să ruleze | [Oprește Secure Boot](#turn-off-secure-boot) mai întâi. |
