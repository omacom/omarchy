# Securitate

Omarchy tratează securitatea extrem de serios. Acesta este menit să fie un sistem de operare pe care îl poți folosi pentru a face _Muncă Adevărată_ în _Lumea Reală_, unde pierderea unui laptop nu poate duce la o urgență de securitate. Direct din cutie, fără nimic de configurat de tine:

- **ISO-ul Omarchy actual îți criptează sistemul și fișierele.** Folosește LUKS, criptarea standard de disc din Linux. Parola discului îți protejează fișierele dacă îți pierzi computerul sau ți se fură. Este posibil ca instalările mai vechi să fi fost configurate fără criptare.
- **Firewall-ul este pornit.** Tot traficul de intrare este blocat, cu excepția puținului de care are nevoie o rețea de acasă. Vezi [firewall-ul](#the-firewall).
- **Corecțiile de securitate sosesc rapid.** Arch, distribuția pe care este construit Omarchy, este o distribuție rolling, așa că o corecție pentru orice vulnerabilitate este disponibilă imediat ce este împachetată. Rulează `omarchy update` și o ai.
- **Software-ul tău provine dintr-o listă scurtă de surse.** Vezi [de unde provine software-ul tău](#where-your-software-comes-from).

Restul acestui capitol este despre ce poți schimba: parolele tale, când ți le cere mașina, cum să predai mai departe o mașină și Secure Boot. Pentru autentificarea cu amprentă și FIDO2, vezi [autentificare hardware](38-hardware-authentication.md).

## Schimbarea parolelor tale

O instalare criptată are două parole: una deblochează unitatea la pornire, cealaltă este pentru autentificare și `sudo`. Configurarea le face identice, iar _Update > Password_ din meniul Omarchy (`Super + Space`) le schimbă pe amândouă împreună, așa că rămân identice. Îți cere parola actuală a unității, apoi pe cea nouă, o schimbă pe cea a unității, apoi îți setează parola de autentificare să se potrivească.

- Pe o mașină fără criptarea unității, îți schimbă doar parola de autentificare.
- Dacă o schimbare este întreruptă, rulează din nou _Update > Password_. Îți cere parola care deblochează unitatea acum, termină schimbarea și îți setează parola de autentificare la aceasta.
- Pentru a schimba parola altei unități criptate, rulează `omarchy drive password` într-un terminal.

## sudo fără parolă

Uneori vrei ca `sudo` să nu mai întrebe, cel mai des atunci când un agent AI face o perioadă lungă de lucru de sistem pentru tine. _Setup > Security > Passwordless Sudo_ activează asta, și rămâne activat, și după reporniri, până când îl dezactivezi. O pictogramă de avertizare, roșie în majoritatea temelor, stă lângă ceilalți indicatori din bara de sus tot timpul. Dă clic pe ea, sau rulează din nou comanda, pentru a dezactiva sudo fără parolă. Dintr-un terminal, este `omarchy security passwordless sudo`.

Dacă comanda raportează o eroare de autorizare sau de curățare, rezolv-o înainte să încerci din nou: o eroare nu înseamnă că sudo fără parolă este dezactivat.

Fii lucid în privința asta: cât timp este activat, orice rulează ca utilizatorul tău poate face orice ca root fără să fie întrebat. Acesta este tot rostul, și este de asemenea tot riscul.

## Blocarea discului

Pe un computer cu un cip de securitate TPM 2.0, _Setup > Security > Disk Lock_ leagă discul tău criptat de acest computer. Tot tastezi aceeași parolă de disc la pornire, dar funcționează doar împreună cu cipul, așa că cineva care scoate discul, sau îl copiază, nu îl poate deschide doar cu parola. O instalare nouă activează în mod normal asta de la sine atunci când computerul o acceptă, dar o lasă dezactivată pe un disc criptat pe care l-ai pregătit singur.

Activarea îți dă o cheie de recuperare, cu excepția cazului în care discul are deja una. Salveaz-o în managerul tău de parole: deschide discul dacă cipul este vreodată resetat sau înlocuit. Alege Disk Lock din nou pentru a o dezactiva, lucru pe care ar trebui să îl faci înainte să muți discul pe alt computer sau să înlocuiești placa de bază. Într-un terminal, `omarchy security tpm` face același lucru.

## Autentificare fără parolă

Unele mașini trebuie să pornească fără nimeni acolo care să tasteze parola discului: o mașină la distanță, un server de acasă, sau una pe care ai predat-o unui agent. _Setup > Security > Passwordless Login_ pune o cheie care deblochează discul în imaginea de pornire, așa că mașina pornește direct pe desktopul tău. Nici la trezirea din repaus nu îți mai cere parola. Rămâne activat, cu o pictogramă de avertizare în bara de sus, până când dai clic pe acea pictogramă sau îl rulezi din nou pentru a-l dezactiva, ceea ce elimină cheia de pe disc.

Cât timp este activat, criptarea nu mai protejează mașina împotriva cuiva care o ia: cheia călătorește cu ea. Activează-l doar atât timp cât ai nevoie de el. (Pentru instalări fără intervenție ale unor astfel de mașini, vezi [instalări nesupravegheate](06-unattended-installs.md).)

## Chei SSH

Fiecare computer cu un TPM, cipul de securitate integrat în majoritatea laptopurilor din 2016 încoace, poate avea propria sa cheie SSH, legată de acel cip. Nimic secret nu este copiat vreodată între computerele tale, iar pierderea unui laptop înseamnă eliminarea unei singure chei. Rulează `omarchy security ssh key` pentru a vedea cheia publică a acestui computer. Prima dată, creează una.

Cheia funcționează fără o frază de acces sau o solicitare, iar fișierul ei este inutil pe orice altă mașină, așa că nu poate fi copiată de aici și folosită în altă parte. Un program care rulează ca tine pe acest computer o poate folosi în continuare cât timp rulează. Cheile TPM sunt ECDSA, nu Ed25519, pe care atât GitHub, cât și OpenSSH le acceptă.

Un computer fără TPM, cum ar fi un Mac cu Apple Silicon, nu primește nicio cheie de la Omarchy. Adu-ți propria cheie, cu o frază de acces.

Pentru a folosi cheia între computerele tale, autentifică-te cu `gh auth login` pentru a afișa Publish și Revoke în meniul SSH.

1. Alege _Setup > Security > SSH > Publish Key to GitHub_ pe fiecare computer, sau rulează `omarchy security ssh publish`. Creează cheia dacă nu există încă una, o copiază și deschide pagina GitHub pentru adăugarea ei. Intituleaz-o cu numele computerului, ca să le poți deosebi. Asta îți permite de asemenea să faci `git push` prin SSH.
2. Pe un computer pe care vrei să te autentifici, alege _Setup > Security > SSH > Allow Logins_ și alege să îți iei cheile de pe GitHub.
3. Când adaugi sau retragi un computer, alege _Setup > Security > SSH > Sync Keys from GitHub_ (sau rulează `omarchy security ssh sync`) pe cele pe care te autentifici. Adaugă cheile publicate între timp și le elimină pe cele pe care le-ai șters de pe GitHub. Cheile pe care le-ai adăugat manual sunt lăsate în pace. Fiecare cont este fixat la ID-ul său de cont GitHub, așa că dacă altcineva îți preia vreodată numele de utilizator, sincronizarea refuză în loc să lase cheile acestuia să intre. După ce îți redenumești propriul cont, sincronizează noul nume.

Pentru a retrage un computer, sau pentru a tăia accesul unuia pe care l-ai pierdut, alege _Setup > Security > SSH > Revoke Key on GitHub_ (sau rulează `omarchy security ssh revoke`). Deschide pagina GitHub cu cheile tale și arată amprenta acestui computer, ca să o poți șterge pe cea potrivită, apoi sincronizează ca la pasul 3. Dacă ștergi ultima cheie din contul tău GitHub, sincronizarea refuză în loc să te blocheze afară, așa că elimină manual linia ei `github:` din `~/.ssh/authorized_keys`.

Dacă fiecare cheie dintr-un cont sincronizat are deja restricții SSH locale, sincronizarea înregistrează ID-ul său de cont GitHub într-un comentariu `# omarchy-ssh-sync` în `~/.ssh/authorized_keys`. Elimină acel comentariu pentru a opri sincronizarea păstrându-ți în același timp cheile restricționate.

GitHub elimină cheile care nu au fost folosite cu el timp de un an. Un computer care se autentifică doar vreodată pe celelalte computere ale tale va dispărea în acest fel, iar următoarea sincronizare îi elimină accesul.

## Agent SSH

Pe un computer cu TPM, Omarchy rulează un agent SSH direct din cutie: agentul TPM, care deține cheia acestui computer. Alte chei pe care le adaugi cu `ssh-add` merg mai departe la agentul propriu al OpenSSH din spatele lui, așa că un singur agent le deservește pe amândouă, iar tu tastezi fraza de acces a unei chei o dată per autentificare.

Dacă ai configurat înainte agentul gcr mai vechi, Omarchy l-a lăsat în pace. Alege _Setup > Security > SSH > Switch to TPM_ pentru a trece la cel nou, apoi deconectează-te și conectează-te din nou. Creează cheia acestui computer, iar dacă `~/.ssh/config` trimite ssh la gcr, îndreaptă acea linie către agentul TPM și păstrează fișierul vechi ca `~/.ssh/config.bak`. Rulează `ssh-add path/to/private-key` după fiecare autentificare pentru a debloca o cheie pe care gcr o debloca din inelul tău de chei.

Dacă folosești 1Password pentru SSH, linia sa `IdentityAgent` din `~/.ssh/config` trimite ssh dincolo de cheia acestui computer, iar `omarchy security ssh key` spune asta. Elimină acea linie pentru a folosi cheia TPM, sau păstrează-le pe amândouă: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` arată cum să lași agentul TPM să ajungă și la cheile 1Password.

## Firewall-ul

Firewall-ul este pornit în mod implicit și blochează tot traficul de intrare, cu câteva excepții:

| Permis la intrare | De ce |
| --- | --- |
| Portul 53317 | Partajarea de fișiere [LocalSend](https://localsend.org/) |
| Multicast DNS (portul 5353) | Permite imprimantelor și altor dispozitive din rețeaua ta să se găsească reciproc. De asemenea, anunță acolo numele computerului tău. |
| Ping, DHCP și descoperirea UPnP | Permisiunile standard ale UFW, inclusiv obținerea unei adrese de la routerul tău |
| Interogări DNS de la containere Docker | Acceptate doar la adresa bridge Docker (172.17.0.1), rezolvatorul propriu al computerului, din intervalele de adrese private pe care Docker le dă containerelor sale |

Alte două lucruri sunt blocate, deși te-ai putea aștepta să fie deschise:

- **SSH este dezactivat** până când îl activezi prin _Setup > Security > SSH > Allow Logins_, care autorizează cheia ta SSH, dezactivează autentificările cu parolă și abia apoi deschide portul 22 (limitat ca rată împotriva atacurilor brute force). _Stop Logins_ din același meniu îl dezactivează din nou.
- **Docker nu poate deschide porturi către lume din greșeală.** Omarchy folosește configurația [ufw-docker](https://github.com/chaifeng/ufw-docker) pentru a împiedica expunerea containerelor tale.

## De unde provine software-ul tău

În mod implicit, Omarchy se bazează doar pe pachete din depozitele proprii core/extra/multilib ale Arch (ale Arch Linux ARM pe mașinile ARM) și din propriul său Omarchy Package Repository. Instalatoarele integrate pentru browser și editor folosesc de asemenea aceste depozite. Poți instala în continuare software din AUR folosind _Install > AUR_.

Infrastructura de distribuție a Omarchy (ISO-urile, pachetele Omarchy, oglinda Arch) este găzduită pe CDN-ul Cloudflare, în spatele protecției sale DDoS, ceea ce o menține disponibilă. Totul este semnat, vezi [chei de semnare](#signing-keys).

## Predarea mai departe a unei mașini pe care ai folosit-o deja

Dacă predai mașina ta altcuiva, nu trebuie să o reinstalezi. Rulează _Remove > Factory Reset_ din meniul Omarchy, tastează `reset` pentru a confirma, introdu parola de criptare a unității dacă ți se cere și repornește.

Asta șterge fiecare cont de utilizator și tot ce este în `/home`, aruncă toate pachetele și modificările de sistem pe care le-ai făcut de la instalare și șterge identitatea mașinii: conexiuni de rețea, chei de gazdă și tot. Ceea ce pornește înapoi este asistentul de configurare de la prima pornire, gata pentru ca noul său proprietar să își introducă propriul nume și o parolă, care deblochează de asemenea unitatea dacă este criptată.

Trei lucruri de știut mai întâi:

- Funcționează prin restaurarea [instantaneului](48-system-snapshots.md) de bază pe care îl ia instalatorul, așa că este disponibil doar pe mașinile instalate din ISO-ul Omarchy.
- Resetarea la setările din fabrică nu este o ștergere sigură. Pe o unitate necriptată îți șterge fișierele, iar pe una criptată schimbă parola fără să recripteze ceea ce era acolo. Dacă datele au fost sensibile, folosește procedura de ștergere sigură a producătorului unității înainte de a reinstala și de a preda mașina.
- Dacă ai activat Secure Boot, [dezactivează-l](#turn-off-secure-boot) înainte de resetare. O mașină care a fost mutată pe systemd-boot pentru Secure Boot revine la bootloaderul său original, așa că următorul său proprietar configurează Secure Boot de la început.

## Chei de semnare

Fiecare ISO și pachet Omarchy este semnat, așa că poți verifica că ceea ce ai descărcat este ceea ce a publicat Omarchy. Cheia publică pentru toate semnăturile ISO și pachetele din depozitul Omarchy este `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifică la openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Pachetul `omarchy/omarchy-keyring` o conține de asemenea și este modul prin care orice viitoare schimbare de cheie ajunge pe mașina ta.

Poți găsi semnătura pentru orice lansare ISO adăugând `.sig` la URL-ul său, cum ar fi `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, sau `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-urile ediției China încep cu `omarchy-cn` în schimb, cum ar fi `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot face computerul tău să verifice că bootloaderul (micul program care pornește Omarchy) și nucleul sunt semnate înainte să le pornească, așa că nimic modificat nu se poate încărca la pornire. Nu ai nevoie de el pentru utilizarea de zi cu zi, dar unele jocuri da, cum ar fi [Fortnite](23-gaming.md#fortnite).

Funcționează pe majoritatea PC-urilor Intel și AMD, și pe mașinile UEFI ARM64 cu TPM 2.0, ARM SMMU și nucleul ARM64 semnat (`linux-omarchy-efi-signed`, cum ar fi laptopurile Snapdragon acceptate). Nu este disponibil pe Mac-uri, Raspberry Pi, Steam Deck sau mașini ARM fără TPM 2.0 sau fără gestionarea cheilor UEFI Secure Boot.

Cel mai ușor mod de a-l configura este _Setup > Security > Secure Boot_ din meniul Omarchy (`Super + Space`), care te ghidează prin configurare și se redeschide după fiecare repornire. Dacă acel element de meniu nu este acolo, Secure Boot nu este disponibil pe această instalare. Pașii de mai jos sunt același lucru făcut manual. Pe plăcile MSI, verifică de asemenea presetarea firmware-ului la pasul 4 din [Activarea Secure Boot](#turn-on-secure-boot).

Mai mulți pași au loc în setările tale UEFI, ecranul de configurare al firmware-ului care obișnuia să fie numit BIOS. `systemctl reboot --firmware-setup` repornește direct în el.

### Înainte să începi

Știi la ce renunți:

- Hibernarea nu funcționează cât timp Secure Boot este activat.
- Unele instantanee mai vechi nu pot fi restaurate.

Apoi verifică fiecare dintre acestea:

- **Windows cu BitLocker?** [Suspendă BitLocker](#windows-and-bitlocker) înainte să schimbi orice în setările tale UEFI.
- **La zi?** Rulează `omarchy update` și repornește dacă îți cere asta.
- **TPM 2.0 și IOMMU activate?** În setările tale UEFI, activează **TPM 2.0**, cipul de securitate din computerul tău (adesea numit Intel PTT sau AMD fTPM), și **IOMMU**, care izolează ce pot atinge dispozitivele în memorie (Intel VT-d sau AMD-Vi).
- **Poți șterge cheile Secure Boot?** Setările tale UEFI trebuie să îți permită. Unele laptopuri, cum ar fi multe Razer Blades, nu îți permit, și încă nu pot folosi Secure Boot.
- **Încă pe Limine cu un disc MBR?** Înainte ca Omarchy să poată trece la systemd-boot pentru Secure Boot, discul care deține partiția ta de sistem EFI trebuie să folosească GPT. Trecerea se oprește înainte să facă modificări dacă găsește MBR (`dos`).
- **Ce bootloader?** Rulează `omarchy boot backend`. Dacă spune `limine`, trebuie să folosești meniul mai degrabă decât pașii de mai jos, pentru că mai întâi îți mută computerul la systemd-boot, bootloaderul de care are nevoie Secure Boot. Asta necesită două reporniri și nu poate fi anulat. Mutarea îți șterge instantaneele mai vechi, iar Windows ar putea dispărea din meniul de pornire, așa că asigură-te că meniul de pornire propriu al computerului tău poate porni Windows înainte să începi.

### Activarea Secure Boot

1. Verifică dacă computerul tău este pregătit.

   ```bash
   sudo omarchy boot secure --check
   ```

   Dacă nu afișează nimic, ești pregătit. Dacă raportează o problemă, rezolv-o (vezi [Depanare](#troubleshooting)) și rulează verificarea din nou.

2. Dacă ai configurat deja Omarchy Secure Boot și i-ai păstrat cheile, sau îți gestionezi cheile cu `sbctl`, treci la pasul 3. Dacă te bazezi pe alte chei Secure Boot personalizate, oprește-te aici și verifică cu cine gestionează acele chei. Schimbarea lor poate împiedica pornirea altui sistem de operare. În caz contrar, repornește în setările tale UEFI cu `systemctl reboot --firmware-setup` și urmează pașii pentru firmware-ul tău de mai jos pentru a intra în Setup Mode. Salvează modificările finale și pornește Omarchy.

3. Înapoi în Omarchy, înscrie cheile Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Pe Snapdragon X2 HP OmniBook Ultra 14, repornește direct în setările UEFI cu `systemctl reboot --firmware-setup` și setează **Secure Boot** la **Enabled** înainte să pornești Omarchy. La prima pornire imediat după **Clear All Secure Boot Keys**, firmware-ul HP poate șterge o dată cheile nou înscrise (chiar și atunci când intri direct în UEFI); dacă UEFI arată încă **Platform Key: Not Enrolled**, ieși fără să salvezi, înscrie-le încă o dată, apoi activează **Secure Boot** în UEFI. Pe alte modele, repornește normal.

4. Majoritatea computerelor activează Secure Boot de la sine după asta. Dacă al tău nu o face, activează-l în setările tale UEFI. Pe plăcile ASUS, setează de asemenea **OS Type** la **Windows UEFI Mode**.

   Pe plăcile MSI, dacă setările tale UEFI au o opțiune **Secure Boot Preset**, asigură-te că este setată la **Maximum Security**, chiar dacă Secure Boot s-a activat automat. Fă asta înainte să reiei BitLocker dacă l-ai suspendat. Presetarea **Hardware/OS Compatibility** poate permite componente de pornire care nu trec verificările de semnătură.

5. Verifică că funcționează. Fiecare linie ar trebui să spună `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Dacă ai suspendat BitLocker, pornește în Windows și [reactivează-l](#windows-and-bitlocker).

### Ștergerea cheilor Secure Boot

Folosește pașii pentru firmware-ul tău pentru a intra în Setup Mode. La alte mărci, alege opțiunea care șterge **toate** cheile Secure Boot. Alege **Restore Factory Keys** doar atunci când acei pași cer asta. Evită **Reset All Keys** și **Reset BIOS Defaults**. Numele meniurilor variază între modele, așa că verifică manualul computerului tău dacă nu poți găsi opțiunea.

| Marcă | Unde o găsești |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: activează **Custom Mode**, apoi **Delete All Keys**. Lasă Custom Mode activat. Pe modelele cu un meniu _Security_ InsydeH2O (cum ar fi XPS 13 DX13260), setează **Secure Boot** la **Enabled**, **Select Secure Mode** la **Audit Mode**, apoi sub _Expert Key Management_ activează **Custom Mode** și setează **Delete all Keys** la **YES**; acceptă orice cod de confirmare afișat la repornire. Vezi [Depanare](#troubleshooting). Dacă ecranul rămâne negru la pornire după aceea pe un desktop cu o placă grafică, conectează monitorul la placa de bază în schimb. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Pe unele modele, **Reset to Setup Mode** nu le șterge pe toate. |
| **ASUS** | _Boot > Secure Boot_: setează **Secure Boot Mode** la **Custom**, apoi _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: setează **Secure Boot Mode** la **Custom**, dezactivează **Provision Factory Default Keys**, apoi _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: setează **Secure Boot Mode** la **Custom**, apoi _Key Management > Reset to Setup Mode_. Răspunde nu dacă îți oferă **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: setează **Secure Boot Mode** la **Custom**, apoi _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (sau _Boot Options_ pe OmniBook): **Clear All Secure Boot Keys**, apoi confirmă atunci când repornești. |
| **Framework** | _Security > Secure Boot > PK Options_: șterge doar **Platform Key (PK)**. Lasă **Enforce Secure Boot** așa cum este în timp ce ștergi PK-ul. Evită **Erase all Secure Boot Settings**, care poate ascunde starea Secure Boot față de Linux pe firmware-ul afectat. Dacă ai șters deja cheile, dezactivează **Enforce Secure Boot**, alege **Restore Secure Boot to Factory Settings**, apoi salvează și pornește Omarchy o dată. Revino la firmware pentru a șterge PK-ul și lasă **Enforce Secure Boot** dezactivat până când Omarchy își înscrie cheile. După înscriere și repornire, reactivează **Enforce Secure Boot** în UEFI dacă Secure Boot rămâne dezactivat. |

### Windows și BitLocker

BitLocker este criptarea de disc a Windows și poate cere cheia sa de recuperare atunci când configurația de pornire se schimbă. Așa că, dacă folosești și Windows cu BitLocker, suspendă-l în timp ce configurezi Secure Boot. (Suspendarea este suficientă aici. Instalarea Omarchy lângă Windows este diferită: pentru asta, BitLocker trebuie să fie [dezactivat complet](04-dual-boot-install.md#bitlocker).)

Mai întâi, salvează-ți cheia de recuperare de 48 de cifre în altă parte decât pe acest computer. Apoi, înainte să schimbi orice setări UEFI, deschide un terminal ca administrator în Windows și rulează:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Când ești gata să reactivezi BitLocker, pornește Windows din meniul de pornire propriu al computerului tău și rulează asta într-un terminal de administrator.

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
| Verificarea menționează module DKMS | Modulele DKMS sunt drivere pe care computerul tău le-a construit singur, iar Secure Boot nu le poate încărca. Elimină pachetul `-dkms` pe care îl numește și folderul său rămas în `/var/lib/dkms`, sau înlocuiește-l cu versiunea semnată a Omarchy, cum ar fi `linux-omarchy-nvidia-open` pentru `nvidia-open-dkms`. Pentru controlere Xbox, rulează `omarchy install gaming xbox-controllers`. Driverele semnate au nevoie ca `linux-omarchy` să fie singurul tău nucleu și să nu fie reținut de la actualizări. |
| TPM 2.0 lipsește | Activează **TPM 2.0** (Intel PTT sau AMD fTPM) în setările tale UEFI. Dacă există o setare PCR bank, alege **SHA-256**. |
| IOMMU este indisponibil | Activează **Intel VT-d** sau **AMD-Vi** în setările tale UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rulează `sudo omarchy boot rebuild` și repornește. |
| O eroare de cheie `immutable` în timpul înscrierii | O cheie de firmware existentă ar putea bloca înscrierea. Dacă configurezi cu chei noi, urmează [instrucțiunile pentru firmware-ul tău](#clearing-secure-boot-keys) pentru a intra în Setup Mode. |
| Configurarea îți tot cere să ștergi cheile, sau UEFI oferă doar **Audit Mode** | Pe firmware-ul Dell afectat, șterge toate cheile Secure Boot și selectează **Audit Mode** în UEFI. Pe firmware-ul InsydeH2O al XPS 13 DX13260 (fila _Security_), setează **Secure Boot** la **Enabled**, **Select Secure Mode** la **Audit Mode**, apoi sub _Expert Key Management_ setează **Custom Mode** la **Enabled** și **Delete all Keys** la **YES** și acceptă codul de confirmare afișat la repornire. Aplicarea Secure Boot rămâne dezactivată cât timp firmware-ul este în Audit Mode. Pornește Omarchy și deschide _Setup > Security > Secure Boot_. Alege **Re-enroll Secure Boot keys** dacă este oferit, apoi confirmă **Enable Secure Boot now?** și urmează instrucțiunile de repornire ale asistentului. |
| `SecureBoot=0` după repornire | Activează **Secure Boot** în setările tale UEFI. Pe plăcile ASUS, setează de asemenea **OS Type** la **Windows UEFI Mode**. |
| O eroare `extra signature` | Un alt instrument, cum ar fi `sbctl sign`, a resemnat fișierele de pornire ale Omarchy. Rulează `sudo omarchy boot secure status` și folosește `sudo sbctl remove-file <path>` pentru fiecare cale listată pe linia `sbctl tracking`. Dacă eroarea numește nucleul, reinstalează-l cu `sudo pacman -S linux-omarchy`. Dacă numește încărcătorul, rulează `sudo pacman -S systemd-boot-omarchy-signed`. Apoi rulează `sudo omarchy boot rebuild`. Nu folosi `sbctl sign` pe fișierele Omarchy. |
| Resetarea la setările din fabrică sau restaurarea instantaneului refuză să ruleze | [Dezactivează Secure Boot](#turn-off-secure-boot) mai întâi. |
