# Securitate

Omarchy tratează securitatea extrem de serios. Acesta este menit să fie un sistem de operare pe care îl poți folosi pentru a face _Lucruri Reale_ în _Lumea Reală_, unde pierderea unui laptop nu poate duce la o urgență de securitate. Din cutie, fără nimic de configurat de tine:

- **ISO-ul Omarchy actual criptează sistemul și fișierele tale.** Folosește LUKS, criptarea standard de disc pentru Linux. Parola discului îți protejează fișierele dacă computerul este pierdut sau furat. Instalările mai vechi este posibil să fi fost configurate fără criptare.
- **Firewall-ul este activat.** Tot traficul de intrare este blocat, cu excepția puținului de care are nevoie o rețea de acasă. Vezi [firewall-ul](#the-firewall).
- **Corecțiile de securitate sosesc rapid.** Arch, distribuția pe care este construit Omarchy, este o distribuție rolling, așa că o corecție pentru orice vulnerabilitate este disponibilă imediat ce este împachetată. Rulează `omarchy update` și o ai.
- **Software-ul tău provine dintr-o listă scurtă de surse.** Vezi [de unde provine software-ul tău](#where-your-software-comes-from).

Restul acestui capitol este despre ce poți schimba: parolele tale, când aparatul le cere, cum să predai mai departe un aparat și Secure Boot. Pentru autentificarea cu amprentă și FIDO2, vezi [autentificare hardware](38-hardware-authentication.md).

## Schimbarea parolelor

O instalare criptată are două parole: una deblochează unitatea la pornire, cealaltă este pentru autentificare și `sudo`. Configurarea le face identice, iar _Update > Password_ în meniul Omarchy (`Super + Space`) le schimbă pe amândouă împreună, așa că rămân identice. Cere parola actuală a unității, apoi pe cea nouă, o schimbă pe cea a unității și apoi setează parola de autentificare să coincidă.

- Pe un aparat fără criptarea unității, schimbă doar parola de autentificare.
- Dacă o schimbare este întreruptă, rulează din nou _Update > Password_. Cere parola care deblochează acum unitatea, finalizează schimbarea și setează parola de autentificare la aceasta.
- Pentru a schimba parola altei unități criptate, rulează `omarchy drive password` într-un terminal.

## Sudo fără parolă

Uneori vrei ca `sudo` să nu mai întrebe, cel mai adesea când un agent AI face pentru tine o perioadă lungă de lucru de sistem. _Setup > Security > Passwordless Sudo_ activează asta și rămâne activat, inclusiv după reporniri, până îl dezactivezi. O pictogramă de avertizare, roșie în majoritatea temelor, stă lângă ceilalți indicatori în bara de sus tot timpul. Dă clic pe ea sau rulează din nou comanda pentru a dezactiva sudo fără parolă. Dintr-un terminal, este `omarchy security passwordless sudo`.

Dacă comanda raportează o eroare de autorizare sau de curățare, rezolv-o înainte să încerci din nou: o eroare nu înseamnă că sudo fără parolă este dezactivat.

Fii lucid în privința acesteia: cât timp este activată, orice rulează sub utilizatorul tău poate face orice ca root fără să fie întrebat. Acesta este tot rostul și este, de asemenea, tot riscul.

## Blocarea discului

Pe un computer cu un cip de securitate TPM 2.0, _Setup > Security > Disk Lock_ leagă discul criptat de acest computer. Tot tastezi aceeași parolă a discului la pornire, dar funcționează doar împreună cu cipul, așa că cineva care scoate discul sau îl copiază nu îl poate deschide doar cu parola. O instalare nouă activează în mod normal asta singură când computerul o acceptă, dar o lasă dezactivată pe un disc criptat pe care l-ai pregătit singur.

Activarea îți oferă o cheie de recuperare, cu excepția cazului în care discul are deja una. Salveaz-o în managerul de parole: deschide discul dacă cipul este vreodată resetat sau înlocuit. Alege din nou Disk Lock pentru a o dezactiva, lucru pe care ar trebui să îl faci înainte de a muta discul pe alt computer sau de a înlocui placa de bază. Într-un terminal, `omarchy security tpm` face același lucru.

## Autentificare fără parolă

Unele aparate trebuie să pornească fără nimeni acolo care să tasteze parola discului: un aparat la distanță, un server de acasă sau unul pe care l-ai predat unui agent. _Setup > Security > Passwordless Login_ pune o cheie care deblochează discul în imaginea de pornire, așa că aparatul pornește direct la desktopul tău. Trezirea din repaus sau dintr-un ecran inactiv încetează, de asemenea, să îți ceară parola, așa că ești întrebat doar când ai blocat tu însuți ecranul. Rămâne activată, cu o pictogramă de avertizare în bara de sus, până când dai clic pe acea pictogramă sau o rulezi din nou pentru a o dezactiva, ceea ce elimină cheia de pe disc.

Cât timp este activată, criptarea nu mai protejează aparatul împotriva cuiva care îl ia: cheia călătorește cu el. Activeaz-o doar atât timp cât ai nevoie de ea. (Pentru instalări fără intervenție ale unor astfel de aparate, vezi [instalări nesupravegheate](06-unattended-installs.md).)

## Chei SSH

Fiecare computer cu un TPM, cipul de securitate integrat în majoritatea laptopurilor din 2016 încoace, poate avea propria cheie SSH, legată de acel cip. Nimic secret nu este copiat vreodată între computerele tale, iar pierderea unui laptop înseamnă eliminarea unei singure chei. Rulează `omarchy security ssh key` pentru a vedea cheia publică a acestui computer. Prima dată, creează una.

Cheia funcționează fără parolă de acces sau solicitare, iar fișierul ei este inutil pe orice alt aparat, așa că nu poate fi copiată de acolo și folosită în altă parte. Un program care rulează ca tine pe acest computer o poate folosi în continuare cât timp rulează. Cheile TPM sunt ECDSA, nu Ed25519, ceea ce GitHub și OpenSSH acceptă amândouă.

Un computer fără TPM, cum ar fi un Mac cu Apple Silicon, nu primește nicio cheie de la Omarchy. Adu-ți propria cheie, cu o parolă de acces.

Pentru a folosi cheia între computerele tale, autentifică-te cu `gh auth login` pentru a afișa Publish și Revoke în meniul SSH.

1. Alege _Setup > Security > SSH > Publish Key to GitHub_ pe fiecare computer sau rulează `omarchy security ssh publish`. Creează cheia dacă nu există deja una, o copiază și deschide pagina GitHub pentru adăugarea ei. Intituleaz-o cu numele computerului, ca să le poți deosebi. Asta îți permite, de asemenea, să faci `git push` prin SSH.
2. Pe un computer pe care vrei să te autentifici, alege _Setup > Security > SSH > Allow Logins_ și alege să îți iei cheile de pe GitHub.
3. Când adaugi sau retragi un computer, alege _Setup > Security > SSH > Sync Keys from GitHub_ (sau rulează `omarchy security ssh sync`) pe cele pe care te autentifici. Adaugă cheile publicate între timp și le elimină pe cele pe care le-ai șters de pe GitHub. Cheile pe care le-ai adăugat manual sunt lăsate în pace. Fiecare cont este fixat la ID-ul său de cont GitHub, așa că dacă altcineva preia vreodată numele tău de utilizator, sincronizarea refuză, în loc să lase cheile acelei persoane să intre. După ce îți redenumești propriul cont, sincronizează noul nume.

Pentru a retrage un computer sau a-l tăia pe unul pe care l-ai pierdut, alege _Setup > Security > SSH > Revoke Key on GitHub_ (sau rulează `omarchy security ssh revoke`). Deschide pagina GitHub cu cheile tale și arată amprenta acestui computer, ca să o poți șterge pe cea potrivită, apoi sincronizează ca la pasul 3. Dacă ștergi ultima cheie din contul tău GitHub, sincronizarea refuză, în loc să te blocheze afară, așa că elimină manual linia ei `github:` din `~/.ssh/authorized_keys`.

Dacă fiecare cheie dintr-un cont sincronizat are deja restricții SSH locale, sincronizarea înregistrează ID-ul contului său GitHub într-un comentariu `# omarchy-ssh-sync` în `~/.ssh/authorized_keys`. Elimină acel comentariu pentru a opri sincronizarea, păstrând în același timp cheile restricționate.

GitHub elimină cheile care nu au fost folosite cu el timp de un an. Un computer care doar se autentifică pe celelalte computere ale tale va dispărea în acest fel, iar următoarea sincronizare îi elimină accesul.

## Agent SSH

Pe un computer cu un TPM, Omarchy rulează din cutie un agent SSH: agentul TPM, care deține cheia acestui computer. Alte chei pe care le adaugi cu `ssh-add` merg la propriul agent al OpenSSH, aflat în spatele lui, așa că un singur agent le deservește pe amândouă, iar tu tastezi parola de acces a unei chei o singură dată per autentificare.

Dacă ai configurat înainte agentul gcr mai vechi, Omarchy l-a lăsat în pace. Alege _Setup > Security > SSH > Switch to TPM_ pentru a trece la noul agent, apoi deconectează-te și conectează-te din nou. Creează cheia acestui computer, iar dacă `~/.ssh/config` trimite ssh la gcr, îndreaptă acea linie către agentul TPM și păstrează vechiul fișier ca `~/.ssh/config.bak`. Rulează `ssh-add path/to/private-key` după fiecare autentificare pentru a debloca o cheie pe care gcr obișnuia să o deblocheze din inelul tău de chei.

Dacă folosești 1Password pentru SSH, linia sa `IdentityAgent` din `~/.ssh/config` trimite ssh dincolo de cheia acestui computer, iar `omarchy security ssh key` spune acest lucru. Elimină acea linie pentru a folosi cheia TPM sau păstrează-le pe amândouă: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` arată cum să permiți agentului TPM să ajungă și la cheile 1Password.

## Firewall-ul

Firewall-ul este activat implicit și blochează tot traficul de intrare, cu câteva excepții:

| Permis la intrare | Motiv |
| --- | --- |
| Port 53317 | Partajare de fișiere [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Permite imprimantelor și altor dispozitive din rețeaua ta să se găsească între ele. De asemenea, anunță acolo numele computerului tău. |
| Ping, DHCP și descoperire UPnP | Permisiunile standard ale UFW, inclusiv obținerea unei adrese de la routerul tău |
| Interogări DNS de la containere Docker | Acceptate doar la adresa podului Docker (172.17.0.1), rezolvatorul propriu al computerului, din intervalele de adrese private pe care Docker le oferă containerelor sale |

Două lucruri în plus sunt blocate, deși te-ai putea aștepta să fie deschise:

- **SSH este dezactivat** până îl activezi prin _Setup > Security > SSH > Allow Logins_, care autorizează cheia ta SSH, dezactivează autentificările cu parolă și abia apoi deschide portul 22 (limitat ca ritm împotriva forței brute). _Stop Logins_ în același meniu îl dezactivează din nou.
- **Docker nu poate deschide accidental porturi către lume.** Omarchy folosește configurația [ufw-docker](https://github.com/chaifeng/ufw-docker) pentru a împiedica expunerea containerelor tale.

## De unde provine software-ul tău

Implicit, Omarchy se bazează doar pe pachete din depozitele proprii core/extra/multilib ale Arch (cele ale Arch Linux ARM pe aparatele ARM) și pe propriul său Omarchy Package Repository. Instalatoarele integrate de browser și editor folosesc, de asemenea, aceste depozite. Poți instala în continuare software din AUR folosind _Install > AUR_.

Infrastructura de distribuție a Omarchy (ISO-urile, pachetele Omarchy, oglinda Arch) este găzduită pe CDN-ul Cloudflare, în spatele protecției sale DDoS, ceea ce o menține disponibilă. Totul este semnat, vezi [chei de semnare](#signing-keys).

## Predarea unui aparat pe care l-ai folosit deja

Dacă predai aparatul tău altcuiva, nu trebuie să îl reinstalezi. Rulează _Remove > Factory Reset_ în meniul Omarchy, tastează `reset` pentru confirmare, introdu parola de criptare a unității dacă ți se cere și repornește.

Asta șterge fiecare cont de utilizator și tot ce este în `/home`, aruncă toate pachetele și modificările de sistem pe care le-ai făcut de la instalare și șterge identitatea aparatului: conexiuni de rețea, chei de gazdă și tot restul. Ce pornește din nou este asistentul de configurare de la prima pornire, gata pentru ca noul său proprietar să își introducă propriul nume și o parolă, care deblochează, de asemenea, unitatea dacă este criptată.

Trei lucruri de știut înainte:

- Funcționează prin restaurarea [instantaneului](48-system-snapshots.md) de bază pe care îl face instalatorul, așa că este disponibil doar pe aparatele instalate din ISO-ul Omarchy.
- Resetarea la setările din fabrică nu este o ștergere sigură. Pe o unitate necriptată șterge fișierele tale, iar pe una criptată schimbă parola fără a recripta ce era acolo. Dacă datele au fost sensibile, folosește procedura de ștergere sigură a producătorului unității înainte de a reinstala și de a preda aparatul.
- Dacă ai activat Secure Boot, [dezactivează-l](#turn-off-secure-boot) înainte de resetare. Un aparat care a fost mutat la systemd-boot pentru Secure Boot revine la bootloaderul său original, așa că următorul său proprietar configurează Secure Boot de la început.

## Chei de semnare

Fiecare ISO și pachet Omarchy este semnat, așa că poți verifica dacă ce ai descărcat este ce a publicat Omarchy. Cheia publică pentru toate semnăturile ISO și pachetele din depozitul Omarchy este `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifică la openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pachetul `omarchy/omarchy-keyring` o conține, de asemenea, și este modul în care orice schimbare viitoare a cheii ajunge la aparatul tău.

Poți găsi semnătura pentru orice versiune ISO adăugând `.sig` la URL-ul său, cum ar fi `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` sau `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-urile ediției pentru China încep în schimb cu `omarchy-cn`, cum ar fi `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot face computerul să verifice dacă bootloaderul (micul program care pornește Omarchy) și nucleul sunt semnate înainte de a le porni, așa că nimic modificat nu se poate încărca la pornire. Nu ai nevoie de el pentru utilizarea zilnică, dar unele jocuri au, cum ar fi [Fortnite](23-gaming.md#fortnite).

Funcționează pe majoritatea PC-urilor Intel și AMD și pe aparatele UEFI ARM64 cu TPM 2.0, ARM SMMU și nucleul ARM64 semnat (`linux-omarchy-efi-signed`, cum ar fi laptopurile Snapdragon acceptate). Nu este disponibil pe Mac-uri, pe Raspberry Pi, pe Steam Deck sau pe aparatele ARM fără TPM 2.0 sau fără gestionarea cheilor UEFI Secure Boot.

Cea mai ușoară cale de a-l configura este _Setup > Security > Secure Boot_ în meniul Omarchy (`Super + Space`), care te ghidează prin configurare și se redeschide după fiecare repornire. Dacă acel element de meniu nu este acolo, Secure Boot nu este disponibil pe această instalare. Pașii de mai jos sunt același lucru făcut manual. Pe plăcile MSI, verifică, de asemenea, presetarea firmware-ului la pasul 4 din [Activează Secure Boot](#turn-on-secure-boot).

Mai mulți pași au loc în setările UEFI, ecranul de configurare a firmware-ului care obișnuia să se numească BIOS. `systemctl reboot --firmware-setup` repornește direct în el.

### Înainte să începi

Știi la ce renunți:

- Hibernarea nu funcționează cât timp Secure Boot este activat.
- Unele instantanee mai vechi nu pot fi restaurate.

Apoi verifică fiecare dintre acestea:

- **Windows cu BitLocker?** [Suspendă BitLocker](#windows-and-bitlocker) înainte de a schimba orice în setările UEFI.
- **La zi?** Rulează `omarchy update` și repornește dacă îți cere asta.
- **TPM 2.0 și IOMMU activate?** În setările UEFI, activează **TPM 2.0**, cipul de securitate din computerul tău (adesea numit Intel PTT sau AMD fTPM), și **IOMMU**, care îngrădește ce pot accesa dispozitivele în memorie (Intel VT-d sau AMD-Vi).
- **Poți șterge cheile Secure Boot?** Setările UEFI trebuie să îți permită asta. Unele laptopuri, cum ar fi multe Razer Blades, nu permit și nu pot folosi Secure Boot încă.
- **Încă pe Limine cu un disc MBR?** Înainte ca Omarchy să poată trece la systemd-boot pentru Secure Boot, discul care conține partiția de sistem EFI trebuie să folosească GPT. Trecerea se oprește înainte de a face modificări dacă găsește MBR (`dos`).
- **Ce bootloader?** Rulează `omarchy boot backend`. Dacă spune `limine`, trebuie să folosești meniul, mai degrabă decât pașii de mai jos, pentru că mai întâi mută computerul la systemd-boot, bootloaderul de care are nevoie Secure Boot. Asta necesită două reporniri și nu poate fi anulat. Mutarea șterge instantaneele mai vechi, iar Windows poate dispărea din meniul de pornire, așa că asigură-te că meniul propriu de pornire al computerului poate porni Windows înainte să începi.

### Activează Secure Boot

1. Verifică dacă computerul tău este pregătit.

   ```bash
   sudo omarchy boot secure --check
   ```

   Dacă nu afișează nimic, ești pregătit. Dacă raportează o problemă, rezolv-o (vezi [Depanare](#troubleshooting)) și rulează din nou verificarea.

2. Dacă ai configurat deja Omarchy Secure Boot și ți-ai păstrat cheile sau îți gestionezi cheile cu `sbctl`, sari la pasul 3. Dacă te bazezi pe alte chei Secure Boot personalizate, oprește-te aici și verifică cu cine gestionează acele chei. Schimbarea lor poate împiedica pornirea altui sistem de operare. În caz contrar, repornește în setările UEFI cu `systemctl reboot --firmware-setup` și urmează pașii pentru firmware-ul tău de mai jos pentru a intra în Setup Mode. Salvează modificările finale și pornește Omarchy.

3. Înapoi în Omarchy, înrolează cheile Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Pe Snapdragon X2 HP OmniBook Ultra 14, repornește direct în setările UEFI cu `systemctl reboot --firmware-setup` și setează **Secure Boot** la **Enabled** înainte de a porni Omarchy. La prima pornire imediat după **Clear All Secure Boot Keys**, firmware-ul HP poate șterge o dată cheile nou înrolate (chiar și când intri direct în UEFI); dacă UEFI arată în continuare **Platform Key: Not Enrolled**, ieși fără să salvezi, înrolează încă o dată, apoi activează **Secure Boot** în UEFI. Pe alte modele, repornește normal.

4. Majoritatea computerelor activează singure Secure Boot după asta. Dacă al tău nu o face, activează-l în setările UEFI. Pe plăcile ASUS, setează, de asemenea, **OS Type** la **Windows UEFI Mode**.

   Pe plăcile MSI, dacă setările UEFI au o opțiune **Secure Boot Preset**, asigură-te că este setată la **Maximum Security**, chiar dacă Secure Boot s-a activat automat. Fă asta înainte de a relua BitLocker dacă l-ai suspendat. Presetarea **Hardware/OS Compatibility** poate permite componente de pornire care nu trec verificările de semnătură.

5. Verifică dacă funcționează. Fiecare linie ar trebui să spună `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Dacă ai suspendat BitLocker, pornește în Windows și [reactivează-l](#windows-and-bitlocker).

### Ștergerea cheilor Secure Boot

Folosește pașii pentru firmware-ul tău pentru a intra în Setup Mode. Pe alte mărci, alege opțiunea care șterge **toate** cheile Secure Boot. Alege **Restore Factory Keys** doar când acei pași cer asta. Evită **Reset All Keys** și **Reset BIOS Defaults**. Numele meniurilor variază între modele, așa că verifică manualul computerului dacă nu găsești opțiunea.

| Marcă | Unde se găsește |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: activează **Custom Mode**, apoi **Delete All Keys**. Lasă Custom Mode activat. Pe modelele cu un meniu _Security_ InsydeH2O (cum ar fi XPS 13 DX13260), setează **Secure Boot** la **Enabled**, **Select Secure Mode** la **Audit Mode**, apoi sub _Expert Key Management_ activează **Custom Mode** și setează **Delete all Keys** la **YES**; acceptă orice cod de confirmare afișat la repornire. Vezi [Depanare](#troubleshooting). Dacă ecranul rămâne negru la pornire ulterior pe un desktop cu o placă grafică, conectează monitorul la placa de bază în schimb. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Pe unele modele, **Reset to Setup Mode** nu le șterge pe toate. |
| **ASUS** | _Boot > Secure Boot_: setează **Secure Boot Mode** la **Custom**, apoi _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: setează **Secure Boot Mode** la **Custom**, dezactivează **Provision Factory Default Keys**, apoi _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: setează **Secure Boot Mode** la **Custom**, apoi _Key Management > Reset to Setup Mode_. Răspunde nu dacă oferă **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: setează **Secure Boot Mode** la **Custom**, apoi _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (sau _Boot Options_ pe OmniBook): **Clear All Secure Boot Keys**, apoi confirmă când repornești. |
| **Framework** | _Security > Secure Boot > PK Options_: șterge doar **Platform Key (PK)**. Lasă **Enforce Secure Boot** cum este în timp ce ștergi PK. Evită **Erase all Secure Boot Settings**, care poate ascunde starea Secure Boot față de Linux pe firmware-ul afectat. Dacă ai șters deja cheile, dezactivează **Enforce Secure Boot**, alege **Restore Secure Boot to Factory Settings**, apoi salvează și pornește Omarchy o dată. Revino la firmware pentru a șterge PK și lasă **Enforce Secure Boot** dezactivat până când Omarchy își înrolează cheile. După înrolare și repornire, reactivează **Enforce Secure Boot** în UEFI dacă Secure Boot rămâne dezactivat. |

### Windows și BitLocker

BitLocker este criptarea de disc a Windows și poate cere cheia sa de recuperare când configurația de pornire se schimbă. Așa că, dacă folosești și Windows cu BitLocker, suspendă-l cât timp configurezi Secure Boot. (Suspendarea este suficientă aici. Instalarea Omarchy alături de Windows este diferită: pentru asta, BitLocker trebuie să fie [dezactivat complet](04-dual-boot-install.md#bitlocker).)

Mai întâi, salvează cheia de recuperare de 48 de cifre undeva în afara acestui computer. Apoi, înainte de a schimba orice setări UEFI, deschide un terminal ca administrator în Windows și rulează:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Când ești gata să reactivezi BitLocker, pornește Windows din meniul propriu de pornire al computerului și rulează asta într-un terminal de administrator.

```powershell
manage-bde -protectors -enable C:
```

### Dezactivează Secure Boot

1. Dacă folosești Windows cu BitLocker, [suspendă-l](#windows-and-bitlocker) mai întâi.
2. Repornește în setările UEFI cu `systemctl reboot --firmware-setup` și setează **Secure Boot** la **Disabled**.
3. Înapoi în Omarchy, rulează:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Dacă ai suspendat BitLocker, pornește în Windows și [reactivează-l](#windows-and-bitlocker).

### Depanare

| Problemă | Corecție |
|---|---|
| Verificarea menționează module DKMS | Modulele DKMS sunt drivere pe care computerul tău le-a construit singur, iar Secure Boot nu le poate încărca. Elimină pachetul `-dkms` pe care îl numește și folderul său rămas în `/var/lib/dkms` sau înlocuiește-l cu versiunea semnată a Omarchy, cum ar fi `linux-omarchy-nvidia-open` pentru `nvidia-open-dkms`. Pentru controlerele Xbox, rulează `omarchy install gaming xbox-controllers`. Driverele semnate au nevoie ca `linux-omarchy` să fie singurul tău nucleu și să nu fie reținut de la actualizări. |
| TPM 2.0 lipsește | Activează **TPM 2.0** (Intel PTT sau AMD fTPM) în setările UEFI. Dacă există o setare pentru banca PCR, alege **SHA-256**. |
| IOMMU nu este disponibil | Activează **Intel VT-d** sau **AMD-Vi** în setările UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rulează `sudo omarchy boot rebuild` și repornește. |
| O eroare de cheie `immutable` în timpul înrolării | O cheie de firmware existentă poate bloca înrolarea. Dacă configurezi cu chei noi, urmează [instrucțiunile pentru firmware-ul tău](#clearing-secure-boot-keys) pentru a intra în Setup Mode. |
| Configurarea îți cere în continuare să ștergi cheile sau UEFI oferă doar **Audit Mode** | Pe firmware-ul Dell afectat, șterge toate cheile Secure Boot și selectează **Audit Mode** în UEFI. Pe firmware-ul InsydeH2O al XPS 13 DX13260 (fila _Security_), setează **Secure Boot** la **Enabled**, **Select Secure Mode** la **Audit Mode**, apoi sub _Expert Key Management_ setează **Custom Mode** la **Enabled** și **Delete all Keys** la **YES** și acceptă codul de confirmare afișat la repornire. Aplicarea Secure Boot rămâne dezactivată cât timp firmware-ul este în Audit Mode. Pornește Omarchy și deschide _Setup > Security > Secure Boot_. Alege **Re-enroll Secure Boot keys** dacă este oferită, apoi confirmă **Enable Secure Boot now?** și urmează instrucțiunile asistentului pentru repornire. |
| `SecureBoot=0` după repornire | Activează **Secure Boot** în setările UEFI. Pe plăcile ASUS, setează, de asemenea, **OS Type** la **Windows UEFI Mode**. |
| O eroare `extra signature` | Un alt instrument, cum ar fi `sbctl sign`, a resemnat fișierele de pornire ale Omarchy. Rulează `sudo omarchy boot secure status` și folosește `sudo sbctl remove-file <path>` pentru fiecare cale listată pe linia `sbctl tracking`. Dacă eroarea numește nucleul, reinstalează-l cu `sudo pacman -S linux-omarchy`. Dacă numește încărcătorul, rulează `sudo pacman -S systemd-boot-omarchy-signed`. Apoi rulează `sudo omarchy boot rebuild`. Nu folosi `sbctl sign` pe fișierele Omarchy. |
| Resetarea la setările din fabrică sau restaurarea unui instantaneu refuză să ruleze | [Dezactivează Secure Boot](#turn-off-secure-boot) mai întâi. |
