# Seguridad

Seryosong-seryoso ang Omarchy pagdating sa seguridad. Ito ay isang operating system na magagamit mo para gumawa ng _Real Work_ sa _Real World_, kung saan hindi maaaring mauwi sa emergency sa seguridad ang pagkawala ng laptop. Sa simula pa lang, nang wala kang kailangang i-setup:

- **Ine-encrypt ng kasalukuyang Omarchy ISO ang iyong system at mga file.** Ginagamit nito ang LUKS, ang karaniwang disk encryption sa Linux. Pinoprotektahan ng password ng disk mo ang iyong mga file kung mawala o manakaw ang computer mo. Maaaring na-setup ang mga mas lumang install nang walang encryption.
- **Naka-on ang firewall.** Hinaharangan ang lahat ng papasok na traffic maliban sa kaunting kailangan ng home network. Tingnan ang [ang firewall](#the-firewall).
- **Mabilis dumating ang mga security fix.** Ang Arch, ang distribution na pinagbatayan ng Omarchy, ay isang rolling distribution, kaya available ang fix para sa anumang vulnerability sa sandaling ma-package ito. Patakbuhin ang `omarchy update` at mayroon ka na nito.
- **Nagmumula ang software mo sa maikling listahan ng mga source.** Tingnan ang [kung saan nagmumula ang software mo](#where-your-software-comes-from).

Ang natitirang bahagi ng kabanatang ito ay kung ano ang mababago mo: ang iyong mga password, kung kailan humihingi ang machine ng mga ito, kung paano ipasa ang isang machine, at ang Secure Boot. Para sa fingerprint at FIDO2 login, tingnan ang [pagpapatunay ng hardware](38-hardware-authentication.md).

## Pagpapalit ng iyong mga password

May dalawang password ang isang encrypted install: binubuksan ng isa ang drive sa boot, ang isa ay para sa login at `sudo`. Ginagawa silang pareho ng setup, at sabay silang pinapalitan ng _Update > Password_ sa Omarchy menu (`Super + Space`), kaya nananatili silang pareho. Hinihingi nito ang kasalukuyang password ng drive, pagkatapos ang bago, pinapalitan ang sa drive, at pagkatapos ay itinatakda ang login password mo para tumugma.

- Sa machine na walang drive encryption, login password mo lang ang pinapalitan nito.
- Kung maantala ang pagpapalit, patakbuhin ulit ang _Update > Password_. Hihingin nito ang password na nagbubukas sa drive ngayon, tatapusin ang pagpapalit, at itatakda ang login password mo dito.
- Para palitan ang password ng ibang encrypted drive, patakbuhin ang `omarchy drive password` sa isang terminal.

## Passwordless sudo

Minsan gusto mong tumigil ang `sudo` sa pagtatanong, kadalasan kapag may AI agent na gumagawa ng mahabang trabaho sa system para sa iyo. Itinatanong ng _Setup > Security > Passwordless Sudo_ kung gaano katagal papayagan ang access: **15 minuto**, **1 Oras**, **1 Araw**, o **Permanente**. May lalabas na pulang warning icon sa tabi ng iba pang mga indicator sa top bar habang aktibo ang access. I-click ito o patakbuhin ulit ang command para i-off ito. Maaari ka ring magpasa ng sarili mong bilang ng minuto (mula 1 hanggang 1440) gamit ang `omarchy security passwordless sudo 30`, o gamitin ang `omarchy security passwordless sudo permanent`.

Awtomatikong nag-e-expire ang timed access, kabilang na kaagad pagkatapos mag-resume mula sa isang suspend na lumampas sa deadline. Tinatapos ito nang maaga ng pag-restart ng computer. Nabubuhay ang permanent access sa mga reboot at nananatiling naka-enable hanggang i-disable mo ito.

Maaaring tapusin nang maaga ng isang Omarchy update ang timed access. At kung mag-ulat ang command ng authorization o cleanup error, ayusin ito bago subukang muli: hindi nangangahulugang naka-off ang passwordless access kapag may error.

Maging malinaw ang mata mo rito: habang naka-on ito, anumang tumatakbo bilang user mo ay maaaring gumawa ng anuman bilang root nang hindi tinatanong. Iyon ang buong punto, at iyon din ang buong panganib.

## Passwordless login

Kailangang magsimula ang ilang machine nang walang taong magta-type ng disk password: isang remote machine, isang home server, o isa na ibinigay mo sa isang agent. Inilalagay ng _Setup > Security > Passwordless Login_ ang isang key na nagbubukas sa disk sa boot image, kaya dumidiretso ang machine sa boot papunta sa desktop mo, para sa **Susunod na boot**, ang **Susunod na 3 boot**, o **Palagi**. Humihinto rin sa paghingi ng password mo ang paggising mula sa sleep. Patakbuhin ulit ito para i-off ito, na nag-aalis ng key mula sa disk.

Habang naka-on ito, hindi na pinoprotektahan ng encryption ang machine laban sa sinumang kumuha nito: kasama nitong naglalakbay ang key. I-on lang ito hangga't kailangan mo ito. (Para sa mga hands-off install ng ganitong mga machine, tingnan ang [mga unattended install](06-unattended-installs.md).)

## SSH keys

Bawat computer na may TPM, ang security chip na built-in sa karamihan ng mga laptop mula pa noong 2016, ay maaaring magkaroon ng sarili nitong SSH key, na nakatali sa chip na iyon. Walang lihim na kinokopya kailanman sa pagitan ng iyong mga computer, at ang pagkawala ng isang laptop ay nangangahulugang pag-aalis ng isang key. Patakbuhin ang `omarchy security ssh key` para makita ang public key ng computer na ito. Sa unang pagkakataon, gagawa ito ng isa.

Gumagana ang key nang walang passphrase o prompt, at walang silbi ang file nito sa anumang ibang machine, kaya hindi ito makokopya at magagamit sa ibang lugar. Magagamit pa rin ito ng isang program na tumatakbo bilang ikaw sa computer na ito habang tumatakbo ito. ECDSA ang mga TPM key, hindi Ed25519, na parehong tinatanggap ng GitHub at OpenSSH.

Walang nakukuhang key mula sa Omarchy ang computer na walang TPM, tulad ng Apple Silicon Mac. Magdala ng sarili mo, na may passphrase.

Para gamitin ang key sa pagitan ng iyong mga computer, mag-sign in gamit ang `gh auth login` para ipakita ang Publish at Revoke sa SSH menu.

1. Piliin ang _Setup > Security > SSH > Publish SSH Key to GitHub_ sa bawat computer, o patakbuhin ang `omarchy security ssh publish`. Gagawa ito ng key kung wala pa, kokopyahin ito, at bubuksan ang page ng GitHub para sa pagdaragdag nito. Pamagatan ito gamit ang pangalan ng computer, para matukoy mo ang pagkakaiba nila. Iyon din ang nagbibigay-daan sa iyong mag-`git push` gamit ang SSH.
2. Sa computer na gusto mong pag-login-an, piliin ang _Setup > Security > SSH > Allow SSH Logins_ at piliing kunin ang iyong mga key mula sa GitHub.
3. Kapag nagdaragdag o nagre-retire ka ng computer, piliin ang _Setup > Security > SSH > Sync SSH Keys from GitHub_ (o patakbuhin ang `omarchy security ssh sync`) sa mga computer na pinaglo-login-an mo. Idinaragdag nito ang mga key na na-publish mula noon at inaalis ang mga na-delete mo mula sa GitHub. Iniiwan lang ang mga key na ikaw mismo ang nagdagdag. Naka-pin ang bawat account sa GitHub account ID nito, kaya kung may ibang taong kumuha ng username mo kailanman, tatanggi ang sync sa halip na papasukin ang kanilang mga key. Pagkatapos palitan ang pangalan ng sarili mong account, i-sync ang bagong pangalan.

Para i-retire ang isang computer, o putulin ang isa na nawala sa iyo, piliin ang _Setup > Security > SSH > Revoke SSH Key on GitHub_ (o patakbuhin ang `omarchy security ssh revoke`). Bubuksan nito ang page ng GitHub ng iyong mga key at ipapakita ang fingerprint ng computer na ito, para ma-delete mo ang tama, pagkatapos ay mag-sync tulad sa hakbang 3. Kung i-delete mo ang huling key sa iyong GitHub account, tatanggi ang sync sa halip na i-lock out ka, kaya alisin nang mano-mano ang `github:` line nito mula sa `~/.ssh/authorized_keys`.

Kung bawat key sa isang naka-sync na account ay mayroon nang mga local SSH restriction, itinatala ng sync ang GitHub account ID nito sa isang `# omarchy-ssh-sync` comment sa `~/.ssh/authorized_keys`. Alisin ang comment na iyon para ihinto ang pag-sync habang pinapanatili ang iyong mga restricted key.

Inaalis ng GitHub ang mga key na hindi pa nagagamit dito sa loob ng isang taon. Mawawala sa ganoong paraan ang isang computer na naglo-login lang sa iyong iba pang mga computer, at aalisin ng susunod na sync ang access nito.

## SSH agent

Sa computer na may TPM, nagpapatakbo ang Omarchy ng isang SSH agent sa simula pa lang: ang TPM agent, na humahawak sa key ng computer na ito. Ang iba pang mga key na idinaragdag mo gamit ang `ssh-add` ay napupunta sa sariling agent ng OpenSSH sa likod nito, kaya isang agent ang nagsisilbi sa dalawa, at isang beses kada login mo lang itina-type ang passphrase ng isang key.

Kung na-setup mo ang mas lumang gcr agent dati, iniwan lang ito ng Omarchy. Piliin ang _Setup > Security > SSH > Switch SSH to TPM_ para lumipat, pagkatapos ay mag-log out at mag-log in ulit. Gagawa ito ng key ng computer na ito, at kung ipinapadala ng `~/.ssh/config` ang ssh sa gcr, ituturo nito ang line na iyon sa TPM agent at pananatilihin ang lumang file bilang `~/.ssh/config.bak`. Patakbuhin ang `ssh-add path/to/private-key` pagkatapos ng bawat login para i-unlock ang isang key na dati ay ina-unlock ng gcr mula sa iyong keyring.

Kung gumagamit ka ng 1Password para sa SSH, ipinapadala ng `IdentityAgent` line nito sa `~/.ssh/config` ang ssh lampas sa key ng computer na ito, at sinasabi iyon ng `omarchy security ssh key`. Alisin ang line na iyon para gamitin ang TPM key, o panatilihin ang dalawa: ipinapakita ng `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` kung paano hayaang maabot din ng TPM agent ang mga key ng 1Password.

## Ang firewall

Naka-on ang firewall bilang default at hinaharangan ang lahat ng papasok na traffic, na may ilang exception:

| Pinapayagang pumasok | Bakit |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) pagbabahagi ng file |
| Multicast DNS (port 5353) | Hinahayaan ang mga printer at iba pang device sa iyong network na mahanap ang isa't isa. Ipinapahayag din nito ang pangalan ng computer mo doon. |
| Ping, DHCP, at UPnP discovery | Mga karaniwang allowance ng UFW, kabilang ang pagkuha ng address mula sa iyong router |
| Mga DNS query mula sa Docker containers | Tinatanggap lang sa Docker bridge address (172.17.0.1), ang sariling resolver ng computer, mula sa mga private address range na ibinibigay ng Docker sa mga container nito |

Dalawa pang bagay ang naka-lock down na maaaring inaasahan mong bukas:

- **Naka-off ang SSH** hanggang i-on mo ito sa pamamagitan ng _Setup > Security > SSH > Allow SSH Logins_, na nag-o-authorize sa iyong SSH key, nag-o-off ng mga password login, at saka lang bubuksan ang port 22 (rate limited laban sa brute force). Ino-off ito ulit ng _Stop SSH Logins_ sa parehong menu.
- **Hindi aksidenteng makapagbubukas ang Docker ng mga port sa mundo.** Ginagamit ng Omarchy ang [ufw-docker](https://github.com/chaifeng/ufw-docker) setup para hindi ma-expose ang iyong mga container.

## Kung saan nagmumula ang software mo

Bilang default, umaasa lang ang Omarchy sa mga package mula sa sariling core/extra/multilib repositories ng Arch (sa Arch Linux ARM sa mga ARM machine) at sa sarili nitong Omarchy Package Repository. Maaari kang mag-install ng software mula sa AUR, pero hindi ginagawa iyon ng base install. Ilang optional install lang, tulad ng mga third-party browser, ang kumukuha mula sa AUR.

Naka-host ang distribution infrastructure ng Omarchy (ang mga ISO, ang mga Omarchy package, ang Arch mirror) sa CDN ng Cloudflare, sa likod ng DDoS protection nito, na nagpapanatili ritong available. Naka-sign ang lahat, tingnan ang [mga signing key](#signing-keys).

## Pagpapasa ng machine na nagamit mo na

Kung ipapasa mo ang machine mo sa ibang tao, hindi mo kailangang i-reinstall ito. Patakbuhin ang _Remove > Factory Reset_ sa Omarchy menu, i-type ang `reset` para kumpirmahin, ilagay ang drive encryption password mo kung hingin, at mag-reboot.

Binubura nito ang bawat user account at lahat ng nasa `/home`, itinatapon ang lahat ng package at system change na ginawa mo mula noong installation, at nililinis ang identity ng machine: mga network connection, host key, at lahat. Ang babalik ay ang setup wizard mula sa unang boot, handa para sa bagong may-ari nito na ilagay ang sarili nilang pangalan at isang password, na nagbubukas din sa drive kung naka-encrypt ito.

Tatlong bagay na dapat malaman muna:

- Gumagana ito sa pamamagitan ng pag-restore ng baseline [snapshot](48-system-snapshots.md) na kinukuha ng installer, kaya available lang ito sa mga machine na na-install mula sa Omarchy ISO.
- Hindi secure erase ang factory reset. Sa isang unencrypted drive, dine-delete nito ang iyong mga file, at sa isang encrypted, pinapalitan nito ang password nang hindi muling ine-encrypt kung ano ang naroon. Kung sensitibo ang data, gamitin ang secure erase procedure ng manufacturer ng drive bago mag-reinstall at ipasa ang machine.
- Kung in-on mo ang Secure Boot, [i-off ito](#turn-off-secure-boot) bago ang reset. Ang machine na inilipat sa systemd-boot para sa Secure Boot ay babalik sa orihinal nitong bootloader, kaya ise-setup ng susunod nitong may-ari ang Secure Boot mula sa simula.

## Mga Signing Key

Naka-sign ang bawat Omarchy ISO at package, kaya masusuri mo na ang na-download mo ay ang inilathala ng Omarchy. Ang public key para sa lahat ng ISO signature at Omarchy repo package ay `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([i-verify sa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Nasa `omarchy/omarchy-keyring` package din ito, at ito ang paraan kung paano nakararating sa machine mo ang anumang pagbabago ng key sa hinaharap.

Mahahanap mo ang signature para sa anumang ISO release sa pamamagitan ng pagdaragdag ng `.sig` sa URL nito, tulad ng `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Nagsisimula ang mga ISO ng China edition sa `omarchy-cn` sa halip, tulad ng `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Pinapasuri ng Secure Boot sa computer mo na naka-sign ang bootloader (ang maliit na program na nagpapasimula sa Omarchy) at ang kernel bago nito pasimulan ang mga ito, kaya walang na-tamper na makakapag-load sa boot. Hindi mo ito kailangan para sa pang-araw-araw na paggamit, pero kailangan ito ng ilang laro, tulad ng [Fortnite](23-gaming.md#fortnite).

Gumagana ito sa karamihan ng mga Intel at AMD PC, at sa mga UEFI ARM64 machine na may TPM 2.0, ARM SMMU, at ang naka-sign na ARM64 kernel (`linux-omarchy-efi-signed`, tulad ng mga suportadong Snapdragon laptop). Hindi ito available sa mga Mac, ang Raspberry Pi, ang Steam Deck, ang HP ZBook Ultra G3a 16, o mga ARM machine na walang TPM 2.0 o UEFI Secure Boot key management. Kailangan ng ZBook ng isang sleep workaround na sumasalungat sa Secure Boot.

Ang pinakamadaling paraan para i-setup ito ay ang _Setup > Security > Secure Boot_ sa Omarchy menu (`Super + Space`), na gagabay sa iyo sa lahat ng nasa ibaba at muling bubukas pagkatapos ng bawat reboot. Kung wala ang menu item na iyon, hindi available ang Secure Boot sa install na ito. Ang mga hakbang sa ibaba ay ang parehong bagay na ginawa nang mano-mano.

Ilang hakbang ang nangyayari sa iyong UEFI settings, ang firmware setup screen na dating tinatawag na BIOS. Dumidiretso ang `systemctl reboot --firmware-setup` sa pag-restart papunta rito.

### Bago ka magsimula

Alamin kung ano ang isusuko mo:

- Hindi gumagana ang Hibernation habang naka-on ang Secure Boot.
- Hindi ma-re-restore ang ilang mas lumang snapshot.

Pagkatapos ay suriin ang bawat isa sa mga ito:

- **Windows na may BitLocker?** [I-suspend ang BitLocker](#windows-and-bitlocker) bago baguhin ang anuman sa iyong UEFI settings.
- **Napapanahon?** Patakbuhin ang `omarchy update` at mag-reboot kung hingin nito.
- **Naka-on ang TPM 2.0 at IOMMU?** Sa iyong UEFI settings, i-on ang **TPM 2.0**, ang security chip sa computer mo (madalas tinatawag na Intel PTT o AMD fTPM), at ang **IOMMU**, na naghihiwalay sa kung ano ang maaabot ng mga device sa memory (Intel VT-d o AMD-Vi).
- **Maaari mo bang i-clear ang mga Secure Boot key?** Kailangang hayaan ka ng iyong UEFI settings. Hindi ginagawa iyon ng ilang laptop, tulad ng maraming Razer Blades, at hindi pa makakagamit ng Secure Boot.
- **Nasa Limine pa rin na may MBR disk?** Bago makalipat ang Omarchy sa systemd-boot para sa Secure Boot, kailangang gumamit ng GPT ang disk na naglalaman ng iyong EFI system partition. Hihinto ang paglipat bago gumawa ng mga pagbabago kung makakita ito ng MBR (`dos`).
- **Aling bootloader?** Patakbuhin ang `omarchy boot backend`. Kung sinasabi nitong `limine`, kailangang gamitin mo ang menu sa halip na ang mga hakbang sa ibaba, dahil inililipat muna nito ang computer mo sa systemd-boot, ang bootloader na kailangan ng Secure Boot. Nangangailangan iyon ng dalawang reboot at hindi na maaaring bawiin. Binubura ng paglipat ang iyong mga mas lumang snapshot, at maaaring mawala ang Windows sa boot menu, kaya tiyaking kayang pasimulan ng sariling boot menu ng computer mo ang Windows bago ka magsimula.

### I-on ang Secure Boot

1. Suriin kung handa na ang computer mo.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kung wala itong ini-print, handa ka na. Kung mag-ulat ito ng problema, ayusin ito (tingnan ang [Pag-troubleshoot](#troubleshooting)) at patakbuhin ulit ang check.

2. Kung na-setup mo na ang Omarchy Secure Boot at pinanatili ang mga key nito, o pinamamahalaan mo ang iyong mga key gamit ang `sbctl`, lumaktaw sa hakbang 3. Kung umaasa ka sa iba pang custom Secure Boot key, huminto rito at sumangguni sa sinumang namamahala sa mga key na iyon. Ang pag-clear sa mga ito ay maaaring pumigil sa pag-boot ng ibang operating system. Kung hindi, mag-reboot papunta sa iyong UEFI settings gamit ang `systemctl reboot --firmware-setup`, i-clear ang lahat ng Secure Boot key tulad ng ipinapakita sa table sa ibaba, pagkatapos ay mag-save at lumabas.

3. Pagbalik sa Omarchy, i-enroll ang mga Secure Boot key:

   ```bash
   sudo omarchy boot secure enable
   ```

   Sa Snapdragon X2 HP OmniBook Ultra 14, dumiretso sa pag-reboot papunta sa UEFI settings gamit ang `systemctl reboot --firmware-setup` at itakda ang **Secure Boot** sa **Enabled** bago i-boot ang Omarchy. Sa unang boot kaagad pagkatapos ng **Clear All Secure Boot Keys**, maaaring burahin minsan ng HP firmware ang mga bagong na-enroll na key (kahit direktang pumasok sa UEFI); kung ipinapakita pa rin ng UEFI ang **Platform Key: Not Enrolled**, lumabas nang hindi nagse-save, mag-enroll ulit nang isa pang beses, pagkatapos ay i-enable ang **Secure Boot** sa UEFI. Sa iba pang mga modelo, mag-reboot nang normal.

4. Karamihan sa mga computer ay kusang ino-on ang Secure Boot pagkatapos nito. Kung hindi ginagawa iyon ng sa iyo, i-on ito sa iyong UEFI settings. Sa mga ASUS board, itakda rin ang **OS Type** sa **Windows UEFI Mode**.

5. Suriin na gumagana ito. Bawat line ay dapat magsabi ng `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kung sinuspinde mo ang BitLocker, mag-boot sa Windows at [i-on ito ulit](#windows-and-bitlocker).

### Pag-clear ng mga Secure Boot key

Piliin ang option na nagki-clear ng **lahat** ng key. Huwag piliin ang **Restore Factory Keys**, **Reset All Keys**, o **Reset BIOS Defaults**. Nag-iiba ang mga pangalan ng menu sa pagitan ng mga modelo, kaya tingnan ang manual ng computer mo kung hindi mo ito mahanap.

| Brand | Saan ito mahahanap |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: i-enable ang **Custom Mode**, pagkatapos ang **Delete All Keys**. Panatilihing naka-on ang Custom Mode. Kung mananatiling itim ang screen sa startup pagkatapos sa isang desktop na may graphics card, isaksak ang monitor sa motherboard sa halip. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Sa ilang modelo, hindi nililinis ng **Reset to Setup Mode** ang lahat ng mga ito. |
| **ASUS** | _Boot > Secure Boot_: itakda ang **Secure Boot Mode** sa **Custom**, pagkatapos _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: itakda ang **Secure Boot Mode** sa **Custom**, i-off ang **Provision Factory Default Keys**, pagkatapos _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: itakda ang **Secure Boot Mode** sa **Custom**, pagkatapos _Key Management > Reset to Setup Mode_. Sumagot ng hindi kung mag-alok ito ng **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: itakda ang **Secure Boot Mode** sa **Custom**, pagkatapos _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ sa OmniBook): **Clear All Secure Boot Keys**, pagkatapos ay kumpirmahin kapag nag-reboot ka. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Panatilihing naka-on ang **Enforce Secure Boot**. |

### Windows at BitLocker

Ang BitLocker ay disk encryption ng Windows, at maaari nitong hingin ang recovery key nito kapag nagbago ang boot setup. Kaya kung gumagamit ka rin ng Windows na may BitLocker, i-suspend ito habang ise-setup mo ang Secure Boot. (Sapat na ang pagsuspinde rito. Iba ang pag-install ng Omarchy sa tabi ng Windows: para doon, kailangang [ganap na i-off](04-dual-boot-install.md#bitlocker) ang BitLocker.)

Una, i-save ang iyong 48-digit recovery key sa ibang lugar maliban sa computer na ito. Pagkatapos, bago baguhin ang anumang UEFI settings, magbukas ng terminal bilang administrator sa Windows at patakbuhin:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kapag handa ka nang i-on ulit ang BitLocker, pasimulan ang Windows mula sa sariling boot menu ng computer mo at patakbuhin ito sa isang administrator terminal.

```powershell
manage-bde -protectors -enable C:
```

### I-off ang Secure Boot

1. Kung gumagamit ka ng Windows na may BitLocker, [i-suspend muna ito](#windows-and-bitlocker).
2. Mag-reboot papunta sa iyong UEFI settings gamit ang `systemctl reboot --firmware-setup` at itakda ang **Secure Boot** sa **Disabled**.
3. Pagbalik sa Omarchy, patakbuhin:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kung sinuspinde mo ang BitLocker, mag-boot sa Windows at [i-on ito ulit](#windows-and-bitlocker).

### Pag-troubleshoot

| Problema | Solusyon |
|---|---|
| Binabanggit ng check ang mga DKMS module | Ang mga DKMS module ay mga driver na ang computer mo mismo ang bumuo, at hindi mai-load ng Secure Boot ang mga iyon. Alisin ang `-dkms` package na pinangalanan nito at ang natitirang folder nito sa `/var/lib/dkms`, o palitan ito ng naka-sign na bersyon ng Omarchy, tulad ng `linux-omarchy-nvidia-open` para sa `nvidia-open-dkms`. Para sa mga Xbox controller, patakbuhin ang `omarchy install gaming xbox-controllers`. Kailangan ng mga naka-sign na driver na ang `linux-omarchy` ang iyong tanging kernel, at hindi pinipigilan mula sa mga update. |
| Nawawala ang TPM 2.0 | I-on ang **TPM 2.0** (Intel PTT o AMD fTPM) sa iyong UEFI settings. Kung may PCR bank setting, piliin ang **SHA-256**. |
| Hindi available ang IOMMU | I-on ang **Intel VT-d** o **AMD-Vi** sa iyong UEFI settings. |
| `iommu.passthrough=0 missing or overridden` | Patakbuhin ang `sudo omarchy boot rebuild` at mag-reboot. |
| Isang `immutable` key error sa panahon ng enrollment | Maaaring isang key lang ang na-clear ng firmware mo. Kung nagse-setup ka gamit ang mga bagong key, gamitin ang option na nagki-clear ng **lahat** ng Secure Boot key. |
| `SecureBoot=0` pagkatapos mag-reboot | I-on ang **Secure Boot** sa iyong UEFI settings. Sa mga ASUS board, itakda rin ang **OS Type** sa **Windows UEFI Mode**. |
| Isang `extra signature` error | Muling pinirmahan ng ibang tool, tulad ng `sbctl sign`, ang mga boot file ng Omarchy. Patakbuhin ang `sudo omarchy boot secure status` at gamitin ang `sudo sbctl remove-file <path>` para sa bawat path na nakalista sa `sbctl tracking` line. Kung pinangalanan ng error ang kernel, i-reinstall ito gamit ang `sudo pacman -S linux-omarchy`. Kung pinangalanan nito ang loader, patakbuhin ang `sudo pacman -S systemd-boot-omarchy-signed`. Pagkatapos ay patakbuhin ang `sudo omarchy boot rebuild`. Huwag gamitin ang `sbctl sign` sa mga file ng Omarchy. |
| Tumangging tumakbo ang factory reset o snapshot restore | [I-off muna ang Secure Boot](#turn-off-secure-boot). |
