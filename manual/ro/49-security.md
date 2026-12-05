# Securitate

Omarchy tratează securitatea extrem de serios. Acesta este menit să fie un sistem de operare pe care îl poți folosi pentru a face _Muncă Adevărată_ în _Lumea Reală_, unde pierderea unui laptop nu poate duce la o urgență de securitate. Din cutie, fără nimic de configurat din partea ta:

- **ISO-ul actual Omarchy îți criptează sistemul și fișierele.** Folosește LUKS, criptarea standard de disc din Linux. Parola discului îți protejează fișierele dacă îți pierzi computerul sau ți se fură. Instalările mai vechi este posibil să fi fost configurate fără criptare.
- **Firewall-ul este pornit.** Tot traficul de intrare este blocat, cu excepția puținului de care are nevoie o rețea de acasă. Vezi [firewall-ul](#the-firewall).
- **Remedierile de securitate ajung rapid.** Arch, distribuția pe care este construit Omarchy, este o distribuție rolling, așa că o remediere pentru orice vulnerabilitate este disponibilă imediat ce este împachetată. Rulează `omarchy update` și o ai.
- **Software-ul tău provine dintr-o listă scurtă de surse.** Vezi [de unde provine software-ul tău](#where-your-software-comes-from).

Restul acestui capitol este ceea ce poți schimba: parolele tale, când computerul ți le cere, cum să dai mai departe un computer și Secure Boot. Pentru autentificarea cu amprentă și FIDO2, vezi [autentificarea hardware](38-hardware-authentication.md).

## Schimbarea parolelor

O instalare criptată are două parole: una deblochează unitatea la pornire, cealaltă este pentru autentificare și `sudo`. Configurarea le face identice, iar _Update > Password_ din meniul Omarchy (`Super + Space`) le schimbă pe amândouă împreună, astfel încât rămân identice. Îți cere parola actuală a unității, apoi pe cea nouă, o schimbă pe cea a unității și apoi îți setează parola de autentificare să se potrivească.

- Pe un computer fără criptarea unității, schimbă doar parola de autentificare.
- Dacă o schimbare este întreruptă, rulează din nou _Update > Password_. Îți cere parola care deblochează unitatea acum, finalizează schimbarea și îți setează parola de autentificare la aceasta.
- Pentru a schimba parola altei unități criptate, rulează `omarchy drive password` într-un terminal.

## Sudo fără parolă

Uneori vrei ca `sudo` să nu mai întrebe, cel mai adesea atunci când un agent AI face o porțiune lungă de muncă de sistem pentru tine. _Setup > Security > Passwordless Sudo_ întreabă cât timp să permită accesul: **15 minute**, **1 Hour**, **1 Day** sau **Permanently**. O pictogramă roșie de avertizare apare lângă ceilalți indicatori din bara de sus cât timp accesul este activ. Fă clic pe ea sau rulează din nou comanda pentru a opri accesul. De asemenea, poți trece propriul număr de minute (de la 1 la 1440) cu `omarchy sudo passwordless 30` sau poți folosi `omarchy sudo passwordless permanent`.

Accesul limitat în timp expiră automat, inclusiv imediat după reluarea dintr-o suspendare care a depășit termenul-limită. Repornirea computerului îl încheie mai devreme. Accesul permanent supraviețuiește repornirilor și rămâne activat până când îl dezactivezi.

O actualizare Omarchy poate încheia mai devreme accesul limitat în timp. Și dacă comanda raportează o eroare de autorizare sau de curățare, rezolv-o înainte de a încerca din nou: o eroare nu înseamnă că accesul fără parolă este oprit.

Fii lucid în privința acesteia: cât timp este pornită, orice rulează sub utilizatorul tău poate face orice ca root fără să fie întrebat. Acesta este întregul scop și este, de asemenea, întregul risc.

## Autentificare fără parolă

Unele computere trebuie să pornească fără nimeni acolo care să tasteze parola discului: un computer la distanță, un server de acasă sau unul pe care l-ai dat unui agent. _Setup > Security > Passwordless Login_ pune în imaginea de pornire o cheie care deblochează discul, astfel încât computerul pornește direct la desktopul tău, pentru **Next boot**, **Next 3 boots** sau **Always**. Și trezirea din repaus încetează să-ți mai ceară parola. Ruleaz-o din nou pentru a o opri, ceea ce elimină cheia de pe disc.

Cât timp este pornită, criptarea nu mai protejează computerul împotriva cuiva care îl ia: cheia călătorește odată cu el. Pornește-o doar atâta timp cât ai nevoie de ea. (Pentru instalări fără intervenție ale unor astfel de computere, vezi [instalări nesupravegheate](06-unattended-installs.md).)

## Agentul SSH

Dacă cheia ta SSH are o frază de acces, ți se cere de fiecare dată când faci `ssh` sau `git push`. Un agent SSH păstrează cheia deblocată pentru tine, astfel încât tastezi fraza de acces o singură dată. Omarchy nu rulează unul din cutie, dar este un singur pas pentru a-l porni:

1. Alege _Setup > Security > SSH Agent_ în meniul Omarchy.
2. Deconectează-te și conectează-te din nou, astfel încât fiecare aplicație să știe despre el.

Prima dată când folosești o cheie cu o frază de acces, un dialog ți-o cere, cu opțiunea de a o reține în keyringul tău, astfel încât să nu ți se mai ceară.

Pentru a-l opri, alege _Remove > Services > SSH Agent_ și deconectează-te și conectează-te din nou.

Dacă folosești 1Password pentru cheile tale SSH, nu ai nevoie de acesta. 1Password are propriul său agent.

## Firewall-ul

Firewall-ul este pornit în mod implicit și blochează tot traficul de intrare, cu câteva excepții:

| Intrare permisă | De ce |
| --- | --- |
| Portul 53317 | Partajarea de fișiere [LocalSend](https://localsend.org/) |
| Multicast DNS (portul 5353) | Permite imprimantelor și altor dispozitive din rețeaua ta să se găsească între ele. De asemenea, anunță acolo numele computerului tău. |
| Descoperirea Ping, DHCP și UPnP | Permisiunile standard ale UFW, inclusiv obținerea unei adrese de la routerul tău |
| Interogări DNS de la containerele Docker | Acceptate doar la adresa bridge Docker (172.17.0.1), resolverul propriu al computerului, din intervalele de adrese private pe care Docker le oferă containerelor sale |

Alte două lucruri sunt blocate, deși poate te-ai aștepta să fie deschise:

- **SSH este oprit** până când îl pornești prin _Setup > Security > SSHD_, care îți autorizează cheia SSH, oprește autentificările cu parolă și abia apoi deschide portul 22 (limitat ca ritm împotriva forței brute).
- **Docker nu poate deschide accidental porturi către lume.** Omarchy folosește configurația [ufw-docker](https://github.com/chaifeng/ufw-docker) pentru a împiedica expunerea containerelor tale.

## De unde provine software-ul tău

În mod implicit, Omarchy se bazează doar pe pachete din depozitele proprii core/extra/multilib ale Arch (ale Arch Linux ARM pe computerele ARM) și pe propriul său Omarchy Package Repository. Poți instala software din AUR, dar instalarea de bază nu o face. Doar câteva instalări opționale, cum ar fi browserele terțe, trag din AUR.

Infrastructura de distribuție a Omarchy (ISO-urile, pachetele Omarchy, oglinda Arch) este găzduită pe CDN-ul Cloudflare, în spatele protecției sale DDoS, care o menține disponibilă. Totul este semnat, vezi [cheile de semnare](#signing-keys).

## Darea mai departe a unui computer pe care l-ai folosit deja

Dacă dai computerul tău altcuiva, nu trebuie să-l reinstalezi. Rulează _Remove > Factory Reset_ în meniul Omarchy, tastează `reset` pentru confirmare, introdu parola de criptare a unității dacă ți se cere și repornește.

Aceasta șterge fiecare cont de utilizator și tot ce se află în `/home`, aruncă toate pachetele și modificările de sistem pe care le-ai făcut de la instalare și șterge identitatea computerului: conexiuni de rețea, chei de gazdă și tot. Ceea ce revine este expertul de configurare de la prima pornire, pregătit ca noul său proprietar să-și introducă propriul nume și o parolă, care deblochează și unitatea dacă este criptată.

Trei lucruri de știut mai întâi:

- Funcționează prin restaurarea [instantaneei](48-system-snapshots.md) de referință pe care o ia programul de instalare, așa că este disponibilă doar pe computerele instalate din ISO-ul Omarchy.
- Resetarea din fabrică nu este o ștergere sigură. Pe o unitate necriptată îți șterge fișierele, iar pe una criptată schimbă parola fără a recripta ce se afla acolo. Dacă datele au fost sensibile, folosește procedura de ștergere sigură a producătorului unității înainte de a reinstala și de a da computerul mai departe.
- Dacă ai pornit Secure Boot, [dezactivează-l](#turn-off-secure-boot) înainte de resetare. Un computer care a fost mutat la systemd-boot pentru Secure Boot revine la bootloaderul său original, astfel încât următorul său proprietar configurează Secure Boot de la început.

## Chei de semnare

Fiecare ISO și pachet Omarchy este semnat, astfel încât poți verifica dacă ce ai descărcat este ce a publicat Omarchy. Cheia publică pentru toate semnăturile ISO și pachetele din depozitul Omarchy este `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifică la openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Și pachetul `omarchy/omarchy-keyring` o conține și este modul în care orice viitoare schimbare de cheie ajunge la computerul tău.

Poți găsi semnătura pentru orice versiune ISO adăugând `.sig` la URL-ul său, cum ar fi `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` sau `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ISO-urile ediției China încep în schimb cu `omarchy-cn`, cum ar fi `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot face computerul tău să verifice dacă bootloaderul (micul program care pornește Omarchy) și kernelul sunt semnate înainte de a le porni, astfel încât nimic modificat să nu se poată încărca la pornire. Nu ai nevoie de el pentru utilizarea zilnică, dar unele jocuri da, cum ar fi [Fortnite](23-gaming.md#fortnite).

Funcționează pe majoritatea PC-urilor Intel și AMD. Nu este disponibil pe computerele ARM (laptopuri RTX Spark, DGX Spark, laptopuri Snapdragon, Raspberry Pi), pe Mac-uri, pe Steam Deck sau pe HP ZBook Ultra G3a 16. ZBook are nevoie de o soluție alternativă pentru repaus care intră în conflict cu Secure Boot.

Cea mai ușoară modalitate de a-l configura este _Setup > Security > Secure Boot_ în meniul Omarchy (`Super + Space`), care te ghidează prin tot ce urmează mai jos și se redeschide după fiecare repornire. Dacă acel element de meniu nu este acolo, Secure Boot nu este disponibil pe această instalare. Pașii de mai jos sunt același lucru făcut manual.

Mai mulți pași au loc în setările tale UEFI, ecranul de configurare al firmware-ului care obișnuia să fie numit BIOS. `systemctl reboot --firmware-setup` repornește direct în el.

### Înainte de a începe

Să știi la ce renunți:

- Hibernarea nu funcționează cât timp Secure Boot este pornit.
- Unele instantanee mai vechi nu pot fi restaurate.

Apoi verifică fiecare dintre acestea:

- **Windows cu BitLocker?** [Suspendă BitLocker](#windows-and-bitlocker) înainte de a schimba orice în setările tale UEFI.
- **La zi?** Rulează `omarchy update` și repornește dacă îți cere asta.
- **TPM 2.0 și IOMMU pornite?** În setările tale UEFI, pornește **TPM 2.0**, cipul de securitate din computerul tău (numit adesea Intel PTT sau AMD fTPM), și **IOMMU**, care delimitează ce pot accesa dispozitivele în memorie (Intel VT-d sau AMD-Vi).
- **Poți șterge cheile Secure Boot?** Setările tale UEFI trebuie să-ți permită. Unele laptopuri, cum ar fi multe Razer Blades, nu permit, și încă nu pot folosi Secure Boot.
- **Ce bootloader?** Rulează `omarchy boot backend`. Dacă spune `limine`, trebuie să folosești meniul mai degrabă decât pașii de mai jos, deoarece mai întâi îți mută computerul la systemd-boot, bootloaderul de care are nevoie Secure Boot. Aceasta necesită două reporniri și nu poate fi anulată. Mutarea îți șterge instantaneele mai vechi, iar Windows poate dispărea din meniul de pornire, așa că asigură-te că meniul de pornire propriu al computerului tău poate porni Windows înainte de a începe.

### Activarea Secure Boot

1. Verifică dacă computerul tău este pregătit.

   ```bash
   sudo omarchy boot secure --check
   ```

   Dacă nu afișează nimic, ești pregătit. Dacă raportează o problemă, rezolv-o (vezi [Depanare](#troubleshooting)) și rulează din nou verificarea.

2. Dacă ai configurat deja Omarchy Secure Boot și i-ai păstrat cheile sau îți gestionezi cheile cu `sbctl`, treci la pasul 3. Dacă te bazezi pe alte chei Secure Boot personalizate, oprește-te aici și discută cu oricine gestionează acele chei. Ștergerea lor poate împiedica pornirea altui sistem de operare. În caz contrar, repornește în setările tale UEFI cu `systemctl reboot --firmware-setup`, șterge toate cheile Secure Boot așa cum se arată în tabelul de mai jos, apoi salvează și ieși.

3. Înapoi în Omarchy, pornește Secure Boot și repornește:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Majoritatea computerelor pornesc Secure Boot singure după aceasta. Dacă al tău nu o face, pornește-l în setările tale UEFI. Pe plăcile ASUS, setează și **OS Type** la **Windows UEFI Mode**.

5. Verifică dacă funcționează. Fiecare linie ar trebui să spună `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Dacă ai suspendat BitLocker, pornește în Windows și [pornește-l din nou](#windows-and-bitlocker).

### Ștergerea cheilor Secure Boot

Alege opțiunea care șterge **toate** cheile. Nu alege **Restore Factory Keys**, **Reset All Keys** sau **Reset BIOS Defaults**. Numele meniurilor variază între modele, așa că consultă manualul computerului tău dacă nu o găsești.

| Marcă | Unde o găsești |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: activează **Custom Mode**, apoi **Delete All Keys**. Lasă Custom Mode pornit. Dacă ecranul rămâne negru la pornire ulterior pe un desktop cu o placă grafică, conectează în schimb monitorul la placa de bază. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Pe unele modele, **Reset to Setup Mode** nu le șterge pe toate. |
| **ASUS** | _Boot > Secure Boot_: setează **Secure Boot Mode** la **Custom**, apoi _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: setează **Secure Boot Mode** la **Custom**, dezactivează **Provision Factory Default Keys**, apoi _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: setează **Secure Boot Mode** la **Custom**, apoi _Key Management > Reset to Setup Mode_. Răspunde nu dacă îți oferă **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: setează **Secure Boot Mode** la **Custom**, apoi _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, apoi confirmă când repornești. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lasă **Enforce Secure Boot** pornit. |

### Windows și BitLocker

BitLocker este criptarea de disc a Windows și îți poate cere cheia sa de recuperare atunci când configurația de pornire se schimbă. Așadar, dacă folosești și Windows cu BitLocker, suspendă-l cât timp configurezi Secure Boot. (Suspendarea este suficientă aici. Instalarea Omarchy alături de Windows este diferită: pentru aceea, BitLocker trebuie [oprit complet](04-dual-boot-install.md#bitlocker).)

Mai întâi, salvează-ți cheia de recuperare din 48 de cifre undeva în altă parte decât pe acest computer. Apoi, înainte de a schimba orice setări UEFI, deschide un terminal ca administrator în Windows și rulează:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Când ești pregătit să pornești din nou BitLocker, pornește Windows din meniul de pornire propriu al computerului tău și rulează aceasta într-un terminal de administrator.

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

4. Dacă ai suspendat BitLocker, pornește în Windows și [pornește-l din nou](#windows-and-bitlocker).

### Depanare

| Problemă | Remediere |
|---|---|
| Verificarea menționează module DKMS | Modulele DKMS sunt drivere pe care computerul tău le-a construit singur, iar Secure Boot nu le poate încărca pe acelea. Elimină pachetul `-dkms` pe care îl numește și folderul său rămas în `/var/lib/dkms` sau înlocuiește-l cu versiunea semnată de la Omarchy, cum ar fi `linux-omarchy-nvidia-open` pentru `nvidia-open-dkms`. Pentru controllere Xbox, rulează `omarchy install gaming xbox-controllers`. Driverele semnate au nevoie ca `linux-omarchy` să fie singurul tău kernel și să nu fie reținut de la actualizări. |
| TPM 2.0 lipsește | Pornește **TPM 2.0** (Intel PTT sau AMD fTPM) în setările tale UEFI. Dacă există o setare pentru banca PCR, alege **SHA-256**. |
| IOMMU nu este disponibil | Pornește **Intel VT-d** sau **AMD-Vi** în setările tale UEFI. |
| `iommu.passthrough=0 missing or overridden` | Rulează `sudo omarchy boot rebuild` și repornește. |
| O eroare de cheie `immutable` în timpul înscrierii | Este posibil ca firmware-ul tău să fi șters doar o cheie. Dacă configurezi cu chei noi, folosește opțiunea care șterge **toate** cheile Secure Boot. |
| `SecureBoot=0` după repornire | Pornește **Secure Boot** în setările tale UEFI. Pe plăcile ASUS, setează și **OS Type** la **Windows UEFI Mode**. |
| O eroare `extra signature` | Un alt instrument, cum ar fi `sbctl sign`, a resemnat fișierele de pornire ale Omarchy. Rulează `sudo omarchy boot secure status` și folosește `sudo sbctl remove-file <path>` pentru fiecare cale listată pe linia `sbctl tracking`. Dacă eroarea numește kernelul, reinstalează-l cu `sudo pacman -S linux-omarchy`. Dacă numește încărcătorul, rulează `sudo pacman -S systemd-boot-omarchy-signed`. Apoi rulează `sudo omarchy boot rebuild`. Nu folosi `sbctl sign` pe fișierele Omarchy. |
| Resetarea din fabrică sau restaurarea unei instantanee refuză să ruleze | [Dezactivează mai întâi Secure Boot](#turn-off-secure-boot). |
