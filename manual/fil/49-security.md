# Seguridad

Sineseryoso ng Omarchy ang seguridad. Idinisenyo ito para maging operating system na magagamit mo para sa _Real Work_ sa _Real World_, kung saan hindi dapat mauwi sa emergency sa seguridad ang pagkawala ng laptop. Mula sa simula, nang wala kang kailangang i-set up:

- **Ine-encrypt ng kasalukuyang Omarchy ISO ang system at mga file mo.** Gumagamit ito ng LUKS, ang karaniwang disk encryption ng Linux. Pinoprotektahan ng disk password mo ang mga file mo kung mawala o manakaw ang computer mo. Maaaring na-set up ang mas lumang mga install nang walang encryption.
- **Naka-on ang firewall.** Hinaharangan ang lahat ng papasok na traffic maliban sa kaunting kailangan ng home network. Tingnan ang [ang firewall](#the-firewall).
- **Mabilis dumating ang mga security fix.** Rolling distribution ang Arch, ang distribution na pinagbatayan ng Omarchy, kaya available ang fix para sa anumang vulnerability sa sandaling ma-package ito. Patakbuhin ang `omarchy update` at makukuha mo na ito.
- **Nagmumula ang software mo sa maikling listahan ng mga source.** Tingnan ang [kung saan nagmumula ang software mo](#where-your-software-comes-from).

Ang natitirang bahagi ng kabanatang ito ay tungkol sa mga maaari mong baguhin: ang mga password mo, kung kailan hihingi ang machine ng mga ito, kung paano ipasa ang machine sa iba, at ang Secure Boot. Para sa fingerprint at FIDO2 login, tingnan ang [pagpapatunay gamit ang hardware](38-hardware-authentication.md).

## Pagpapalit ng mga password mo

Ang encrypted na install ay may dalawang password: ang isa ay nag-a-unlock ng drive sa boot, ang isa pa ay para sa login at `sudo`. Ginagawa ng Setup na pareho ang dalawa, at sabay na binabago ng _Update > Password_ sa Omarchy menu (`Super + Space`) ang dalawa, para manatiling pareho ang mga ito. Hihingin nito ang kasalukuyang password ng drive, pagkatapos ang bago, babaguhin ang sa drive, at pagkatapos ay ise-set ang password mo sa pag-login para tumugma.

- Sa machine na walang drive encryption, tanging password mo sa pag-login lang ang babaguhin nito.
- Kung maantala ang pagpapalit, patakbuhin ulit ang _Update > Password_. Hihingin nito ang password na nag-a-unlock ng drive ngayon, tatapusin ang pagpapalit, at ise-set ang password mo sa pag-login dito.
- Para palitan ang password ng ibang encrypted drive, patakbuhin ang `omarchy drive password` sa terminal.

## Sudo na walang password

Minsan gusto mong tumigil ang `sudo` sa paghingi, kadalasan kapag may AI agent na gumagawa ng mahabang trabaho sa system para sa iyo. Ino-on ito ng _Setup > Security > Passwordless Sudo_, at mananatili itong naka-on, kahit sa mga reboot, hanggang patayin mo ito. May warning icon, pula sa karamihan ng mga theme, na katabi ng iba pang indicator sa top bar sa buong oras. I-click ito, o patakbuhin ulit ang command, para patayin ang passwordless sudo. Mula sa terminal, ito ay `omarchy security passwordless sudo`.

Kung mag-ulat ang command ng error sa authorization o cleanup, ayusin ito bago subukang muli: hindi ibig sabihin ng error na naka-off ang passwordless sudo.

Maging malinaw ang mata mo rito: habang naka-on ito, kayang gawin ng anumang tumatakbo bilang user mo ang anumang bagay bilang root nang hindi tinatanong. Iyon ang buong punto, at iyon din ang buong panganib.

## Lock ng disk

Sa computer na may TPM 2.0 security chip, itinatali ng _Setup > Security > Disk Lock_ ang naka-encrypt mong disk sa computer na ito. Itina-type mo pa rin ang parehong disk password sa startup, pero gumagana lang ito kasama ang chip, kaya hindi ito mabubuksan ng sinumang kumuha ng disk, o kumopya nito, gamit lang ang password. Karaniwang ino-on ito nang kusa ng bagong install kapag sinusuportahan ito ng computer, pero iniiwan itong naka-off sa naka-encrypt na disk na ikaw mismo ang naghanda.

Binibigyan ka ng pag-on nito ng recovery key, maliban kung mayroon na ang disk. I-save ito sa password manager mo: binubuksan nito ang disk kung ma-reset o mapalitan man ang chip. Piliin ulit ang Disk Lock para patayin ito, na dapat mong gawin bago ilipat ang disk sa ibang computer o palitan ang motherboard. Sa terminal, ganito rin ang ginagawa ng `omarchy security tpm`.

## Pag-login na walang password

Kailangang magsimula ang ilang machine nang walang taong magta-type ng disk password: isang remote machine, isang home server, o isang ipinasa mo sa isang agent. Inilalagay ng _Setup > Security > Passwordless Login_ ang key na nag-a-unlock ng disk sa boot image, kaya diretso ang machine sa boot papunta sa desktop mo. Humihinto rin sa paghingi ng password mo ang paggising mula sa sleep o mula sa idle screen, kaya tatanungin ka lang kapag ikaw mismo ang nag-lock ng screen. Mananatili itong naka-on, na may warning icon sa top bar, hanggang i-click mo ang icon na iyon o patakbuhin ito ulit para patayin, na nag-aalis ng key mula sa disk.

Habang naka-on ito, hindi na pinoprotektahan ng encryption ang machine laban sa sinumang kumuha nito: kasama nitong naglalakbay ang key. I-on lang ito hangga't kailangan mo. (Para sa hands-off na install ng ganitong mga machine, tingnan ang [mga unattended install](06-unattended-installs.md).)

## Mga SSH key

Ang bawat computer na may TPM, ang security chip na built-in sa karamihan ng laptop simula 2016, ay maaaring magkaroon ng sarili nitong SSH key, na nakatali sa chip na iyon. Walang sikreto ang kinokopya kailanman sa pagitan ng mga computer mo, at ang pagkawala ng laptop ay nangangahulugan ng pag-aalis ng isang key. Patakbuhin ang `omarchy security ssh key` para makita ang public key ng computer na ito. Sa unang pagkakataon, gagawa ito ng isa.

Gumagana ang key nang walang passphrase o prompt, at walang silbi ang file nito sa anumang ibang machine, kaya hindi ito makokopya at magagamit sa ibang lugar. Magagamit pa rin ito ng program na tumatakbo bilang ikaw sa computer na ito habang tumatakbo ito. ECDSA ang mga TPM key, hindi Ed25519, na parehong tinatanggap ng GitHub at OpenSSH.

Hindi nakakakuha ng key mula sa Omarchy ang computer na walang TPM, tulad ng Apple Silicon Mac. Magdala ka ng sarili mo, na may passphrase.

Para magamit ang key sa pagitan ng mga computer mo, mag-sign in gamit ang `gh auth login` para ipakita ang Publish at Revoke sa SSH menu.

1. Piliin ang _Setup > Security > SSH > Publish Key to GitHub_ sa bawat computer, o patakbuhin ang `omarchy security ssh publish`. Gagawa ito ng key kung wala pa, kokopyahin ito, at bubuksan ang page ng GitHub para idagdag ito. Pamagatan ito gamit ang pangalan ng computer, para makilala mo ang mga ito. Iyon din ang nagbibigay-daan sa iyong mag-`git push` gamit ang SSH.
2. Sa computer na gusto mong pag-login-an, piliin ang _Setup > Security > SSH > Allow Logins_ at piliing kunin ang mga key mo mula sa GitHub.
3. Kapag nagdagdag o nagretiro ka ng computer, piliin ang _Setup > Security > SSH > Sync Keys from GitHub_ (o patakbuhin ang `omarchy security ssh sync`) sa mga computer na pinaglo-login-an mo. Idinaragdag nito ang mga key na na-publish simula noon at inaalis ang mga binura mo mula sa GitHub. Iniiwan lang nito ang mga key na manu-mano mong idinagdag. Naka-pin ang bawat account sa GitHub account ID nito, kaya kung sakaling agawin ng ibang tao ang username mo, tatanggi ang sync sa halip na papasukin ang mga key nila. Pagkatapos mong palitan ang pangalan ng sarili mong account, i-sync ang bagong pangalan.

Para magretiro ng computer, o putulin ang isa na nawala sa iyo, piliin ang _Setup > Security > SSH > Revoke Key on GitHub_ (o patakbuhin ang `omarchy security ssh revoke`). Binubuksan nito ang page ng GitHub ng mga key mo at ipinapakita ang fingerprint ng computer na ito, para mabura mo ang tamang isa, pagkatapos ay mag-sync tulad ng sa hakbang 3. Kung buburahin mo ang huling key sa GitHub account mo, tatanggi ang sync sa halip na i-lock out ka, kaya manu-manong alisin ang `github:` line nito mula sa `~/.ssh/authorized_keys`.

Kung ang bawat key sa naka-sync na account ay mayroon nang local SSH restrictions, itinatala ng sync ang GitHub account ID nito sa isang `# omarchy-ssh-sync` comment sa `~/.ssh/authorized_keys`. Alisin ang comment na iyon para tumigil sa pag-sync habang pinapanatili ang mga restricted key mo.

Inaalis ng GitHub ang mga key na hindi pa nagagamit dito sa loob ng isang taon. Ang computer na naglo-login lang kailanman sa iba mong mga computer ay mawawala sa ganoong paraan, at aalisin ng susunod na sync ang access nito.

## SSH agent

Sa computer na may TPM, nagpapatakbo ang Omarchy ng SSH agent mula sa simula: ang TPM agent, na humahawak sa key ng computer na ito. Ang iba pang key na idinaragdag mo gamit ang `ssh-add` ay napupunta sa sariling agent ng OpenSSH sa likod nito, kaya isang agent ang nagsisilbi sa dalawa, at isang beses kada login mo lang itina-type ang passphrase ng key.

Kung na-set up mo na noon ang mas lumang gcr agent, iniwan lang ito ng Omarchy. Piliin ang _Setup > Security > SSH > Switch to TPM_ para lumipat, pagkatapos ay mag-log out at mag-log in ulit. Gagawa ito ng key ng computer na ito, at kung ipinapadala ng `~/.ssh/config` ang ssh sa gcr, ituturo nito ang line na iyon sa TPM agent at iingatan ang lumang file bilang `~/.ssh/config.bak`. Patakbuhin ang `ssh-add path/to/private-key` pagkatapos ng bawat login para i-unlock ang key na dating ina-unlock ng gcr mula sa keyring mo.

Kung gumagamit ka ng 1Password para sa SSH, ipinapadala ng `IdentityAgent` line nito sa `~/.ssh/config` ang ssh lampas sa key ng computer na ito, at sinasabi iyon ng `omarchy security ssh key`. Alisin ang line na iyon para gamitin ang TPM key, o panatilihin ang dalawa: ipinapakita ng `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` kung paano hayaang maabot din ng TPM agent ang mga key ng 1Password.

## Ang firewall

Naka-on ang firewall bilang default at hinaharangan ang lahat ng papasok na traffic, na may ilang exception:

| Pinapayagang pumasok | Bakit |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) pagbabahagi ng file |
| Multicast DNS (port 5353) | Hinahayaan nitong makita ng mga printer at iba pang device sa network mo ang isa't isa. Inaanunsyo rin nito roon ang pangalan ng computer mo. |
| Ping, DHCP, at UPnP discovery | Mga karaniwang allowance ng UFW, kabilang ang pagkuha ng address mula sa router mo |
| DNS queries from Docker containers | Tinatanggap lang sa Docker bridge address (172.17.0.1), ang sariling resolver ng computer, mula sa mga private address range na ibinibigay ng Docker sa mga container nito |

Dalawa pang bagay ang naka-lock down na maaaring inaasahan mong bukas:

- **Naka-off ang SSH** hanggang i-on mo ito sa pamamagitan ng _Setup > Security > SSH > Allow Logins_, na nag-a-authorize ng SSH key mo, nag-o-off ng password login, at saka lang bubuksan ang port 22 (rate limited laban sa brute force). Ino-off ulit ito ng _Stop Logins_ sa parehong menu.
- **Hindi aksidenteng makapagbubukas ng port sa mundo ang Docker.** Ginagamit ng Omarchy ang [ufw-docker](https://github.com/chaifeng/ufw-docker) setup para hindi ma-expose ang mga container mo.

## Kung saan nagmumula ang software mo

Bilang default, umaasa lang ang Omarchy sa mga package mula sa sariling core/extra/multilib repositories ng Arch (sa Arch Linux ARM sa mga ARM machine) at sa sarili nitong Omarchy Package Repository. Ginagamit din ng built-in browser at editor installers ang mga repository na ito. Maaari ka pa ring mag-install ng software mula sa AUR gamit ang _Install > AUR_.

Ang distribution infrastructure ng Omarchy (ang mga ISO, ang mga Omarchy package, ang Arch mirror) ay naka-host sa CDN ng Cloudflare, sa likod ng DDoS protection nito, na nagpapanatili ritong available. Naka-sign ang lahat, tingnan ang [mga signing key](#signing-keys).

## Pagpapasa ng machine na nagamit mo na

Kung ipapasa mo ang machine mo sa ibang tao, hindi mo kailangang i-reinstall ito. Patakbuhin ang _Remove > Factory Reset_ sa Omarchy menu, i-type ang `reset` para kumpirmahin, ilagay ang drive encryption password mo kung hilingin, at mag-reboot.

Binubura niyan ang bawat user account at lahat ng nasa `/home`, itinatapon ang lahat ng package at system changes na ginawa mo simula ng installation, at nililinis ang identity ng machine: mga network connection, host key, at lahat. Ang babalik ay ang setup wizard mula sa unang boot, handa para ilagay ng bagong may-ari nito ang sarili nilang pangalan at password, na nag-a-unlock din ng drive kung naka-encrypt ito.

Tatlong bagay na dapat malaman muna:

- Gumagana ito sa pamamagitan ng pagpapanumbalik ng baseline [snapshot](48-system-snapshots.md) na kinukuha ng installer, kaya available lang ito sa mga machine na na-install mula sa Omarchy ISO.
- Hindi secure erase ang factory reset. Sa hindi naka-encrypt na drive, binubura nito ang mga file mo, at sa naka-encrypt, binabago nito ang password nang hindi muling ine-encrypt ang naroon. Kung sensitibo ang data, gamitin ang secure erase procedure ng manufacturer ng drive bago mag-reinstall at ipasa ang machine.
- Kung in-on mo ang Secure Boot, [patayin ito](#turn-off-secure-boot) bago ang reset. Ang machine na inilipat sa systemd-boot para sa Secure Boot ay babalik sa orihinal nitong bootloader, kaya ise-set up ng susunod nitong may-ari ang Secure Boot mula sa simula.

## Mga Signing Key

Naka-sign ang bawat Omarchy ISO at package, kaya masusuri mo na ang na-download mo ay ang inilathala ng Omarchy. Ang public key para sa lahat ng ISO signature at Omarchy repo package ay `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([i-verify sa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Nilalaman din ito ng `omarchy/omarchy-keyring` package, at ito ang paraan kung paano makakarating sa machine mo ang anumang pagbabago ng key sa hinaharap.

Mahahanap mo ang signature para sa anumang ISO release sa pamamagitan ng pagdaragdag ng `.sig` sa URL nito, tulad ng `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Ang mga ISO ng China edition ay nagsisimula sa `omarchy-cn` sa halip, tulad ng `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Tinitiyak ng Secure Boot na sinusuri ng computer mo na naka-sign ang bootloader (ang maliit na program na nagsisimula sa Omarchy) at ang kernel bago simulan ang mga ito, kaya walang na-tamper ang makakapag-load sa boot. Hindi mo ito kailangan para sa pang-araw-araw na paggamit, pero kailangan ito ng ilang laro, tulad ng [Fortnite](23-gaming.md#fortnite).

Gumagana ito sa karamihan ng Intel at AMD PC, at sa mga UEFI ARM64 machine na may TPM 2.0, ARM SMMU, at signed ARM64 kernel (`linux-omarchy-efi-signed`, tulad ng mga sinusuportahang Snapdragon laptop). Hindi ito available sa mga Mac, Raspberry Pi, Steam Deck, o mga ARM machine na walang TPM 2.0 o UEFI Secure Boot key management.

Ang pinakamadaling paraan para i-set up ito ay ang _Setup > Security > Secure Boot_ sa Omarchy menu (`Super + Space`), na gagabay sa iyo sa setup at muling magbubukas pagkatapos ng bawat reboot. Kung wala roon ang menu item na iyon, hindi available ang Secure Boot sa install na ito. Ang mga hakbang sa ibaba ay ang parehong bagay na ginawa nang manu-mano. Sa mga MSI board, suriin din ang firmware preset sa hakbang 4 ng [I-on ang Secure Boot](#turn-on-secure-boot).

Maraming hakbang ang nangyayari sa UEFI settings mo, ang firmware setup screen na dating tinatawag na BIOS. Direktang nagre-restart ang `systemctl reboot --firmware-setup` papunta roon.

### Bago ka magsimula

Alamin kung ano ang isusuko mo:

- Hindi gumagana ang hibernation habang naka-on ang Secure Boot.
- Hindi maibabalik ang ilang mas lumang snapshot.

Pagkatapos ay suriin ang bawat isa sa mga ito:

- **Windows na may BitLocker?** [Isuspende ang BitLocker](#windows-and-bitlocker) bago baguhin ang anuman sa UEFI settings mo.
- **Up to date?** Patakbuhin ang `omarchy update` at mag-reboot kung hilingin nito.
- **Naka-on ba ang TPM 2.0 at IOMMU?** Sa UEFI settings mo, i-on ang **TPM 2.0**, ang security chip sa computer mo (madalas tinatawag na Intel PTT o AMD fTPM), at **IOMMU**, na naghihiwalay sa kung ano ang maaaring maabot ng mga device sa memory (Intel VT-d o AMD-Vi).
- **Maaari mo bang i-clear ang mga Secure Boot key?** Dapat hayaan ka ng UEFI settings mo. Ang ilang laptop, tulad ng maraming Razer Blade, ay hindi, at hindi pa makakagamit ng Secure Boot.
- **Nasa Limine pa rin ba na may MBR disk?** Bago makalipat ang Omarchy sa systemd-boot para sa Secure Boot, dapat gumamit ng GPT ang disk na naglalaman ng EFI system partition mo. Humihinto ang paglipat bago gumawa ng mga pagbabago kung makakita ito ng MBR (`dos`).
- **Aling bootloader?** Patakbuhin ang `omarchy boot backend`. Kung sabihin nitong `limine`, kailangan mong gamitin ang menu sa halip na ang mga hakbang sa ibaba, dahil inililipat muna nito ang computer mo sa systemd-boot, ang bootloader na kailangan ng Secure Boot. Tumatagal iyon ng dalawang reboot at hindi na maaaring i-undo. Binubura ng paglipat ang mas lumang mga snapshot mo, at maaaring mawala ang Windows sa boot menu, kaya tiyaking kayang simulan ng sariling boot menu ng computer mo ang Windows bago ka magsimula.

### I-on ang Secure Boot

1. Suriin kung handa na ang computer mo.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kung wala itong i-print, handa ka na. Kung mag-ulat ito ng problema, ayusin ito (tingnan ang [Pag-troubleshoot](#troubleshooting)) at patakbuhin ulit ang check.

2. Kung na-set up mo na ang Omarchy Secure Boot at pinanatili ang mga key nito, o pinamamahalaan mo ang mga key mo gamit ang `sbctl`, lumakta sa hakbang 3. Kung umaasa ka sa iba pang custom Secure Boot key, huminto rito at makipag-ugnayan sa sinumang namamahala sa mga key na iyon. Ang pagpapalit sa mga ito ay maaaring makapigil sa ibang operating system sa pag-boot. Kung hindi, mag-reboot papunta sa UEFI settings mo gamit ang `systemctl reboot --firmware-setup` at sundin ang mga hakbang para sa firmware mo sa ibaba para pumasok sa Setup Mode. I-save ang mga huling pagbabago mo at i-boot ang Omarchy.

3. Balik sa Omarchy, i-enroll ang mga Secure Boot key:

   ```bash
   sudo omarchy boot secure enable
   ```

   Sa Snapdragon X2 HP OmniBook Ultra 14, direktang mag-reboot papunta sa UEFI settings gamit ang `systemctl reboot --firmware-setup` at i-set ang **Secure Boot** sa **Enabled** bago i-boot ang Omarchy. Sa unang boot kaagad pagkatapos ng **Clear All Secure Boot Keys**, maaaring burahin ng HP firmware nang isang beses ang mga bagong na-enroll na key (kahit direktang pumasok sa UEFI); kung ipinapakita pa rin ng UEFI ang **Platform Key: Not Enrolled**, lumabas nang hindi nagse-save, mag-enroll ulit nang isang beses pa, pagkatapos ay i-enable ang **Secure Boot** sa UEFI. Sa ibang mga modelo, mag-reboot nang normal.

4. Karamihan ng computer ay kusang ino-on ang Secure Boot pagkatapos nito. Kung hindi sa iyo, i-on ito sa UEFI settings mo. Sa mga ASUS board, i-set din ang **OS Type** sa **Windows UEFI Mode**.

   Sa mga MSI board, kung may **Secure Boot Preset** option ang UEFI settings mo, tiyaking naka-set ito sa **Maximum Security**, kahit awtomatikong na-on ang Secure Boot. Gawin ito bago ipagpatuloy ang BitLocker kung isinuspinde mo ito. Maaaring hayaan ng **Hardware/OS Compatibility** preset ang mga boot component na nabibigo sa signature check.

5. Suriin na gumagana ito. Dapat sabihin ng bawat line ang `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kung isinuspinde mo ang BitLocker, mag-boot sa Windows at [i-on ito ulit](#windows-and-bitlocker).

### Pag-clear ng mga Secure Boot key

Gamitin ang mga hakbang para sa firmware mo para pumasok sa Setup Mode. Sa ibang brand, piliin ang option na nagki-clear ng **lahat** ng Secure Boot key. Piliin lang ang **Restore Factory Keys** kapag tinatawag iyon ng mga hakbang na iyon. Iwasan ang **Reset All Keys** at **Reset BIOS Defaults**. Nag-iiba ang mga pangalan ng menu sa bawat modelo, kaya tingnan ang manual ng computer mo kung hindi mo mahanap ang option.

| Brand | Kung saan ito mahahanap |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: i-enable ang **Custom Mode**, pagkatapos **Delete All Keys**. Iwanang naka-on ang Custom Mode. Sa mga modelo na may InsydeH2O _Security_ menu (tulad ng XPS 13 DX13260), i-set ang **Secure Boot** sa **Enabled**, **Select Secure Mode** sa **Audit Mode**, pagkatapos sa ilalim ng _Expert Key Management_ i-enable ang **Custom Mode** at i-set ang **Delete all Keys** sa **YES**; tanggapin ang anumang confirmation code na ipinakita sa reboot. Tingnan ang [Pag-troubleshoot](#troubleshooting). Kung manatiling itim ang screen sa startup pagkatapos sa desktop na may graphics card, isaksak ang monitor sa motherboard sa halip. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Sa ilang modelo, hindi nililinis ng **Reset to Setup Mode** ang lahat ng ito. |
| **ASUS** | _Boot > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, pagkatapos _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, patayin ang **Provision Factory Default Keys**, pagkatapos _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, pagkatapos _Key Management > Reset to Setup Mode_. Sumagot ng hindi kung mag-alok itong **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, pagkatapos _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ sa OmniBook): **Clear All Secure Boot Keys**, pagkatapos kumpirmahin kapag nag-reboot ka. |
| **Framework** | _Security > Secure Boot > PK Options_: burahin lang ang **Platform Key (PK)**. Iwan ang **Enforce Secure Boot** kung ano ito habang binubura ang PK. Iwasan ang **Erase all Secure Boot Settings**, na maaaring magtago ng Secure Boot state mula sa Linux sa apektadong firmware. Kung nabura mo na ang mga key, patayin ang **Enforce Secure Boot**, piliin ang **Restore Secure Boot to Factory Settings**, pagkatapos i-save at i-boot ang Omarchy nang isang beses. Bumalik sa firmware para burahin ang PK at iwanang naka-off ang **Enforce Secure Boot** hanggang i-enroll ng Omarchy ang mga key nito. Pagkatapos mag-enroll at mag-reboot, i-on ulit ang **Enforce Secure Boot** sa UEFI kung manatiling naka-off ang Secure Boot. |

### Windows at BitLocker

Ang BitLocker ay disk encryption ng Windows, at maaari nitong hingin ang recovery key nito kapag nagbago ang boot setup. Kaya kung gumagamit ka rin ng Windows na may BitLocker, isuspende ito habang ise-set up mo ang Secure Boot. (Sapat na rito ang pagsuspende. Iba ang pag-install ng Omarchy katabi ng Windows: para roon, kailangang [ganap na patayin](04-dual-boot-install.md#bitlocker) ang BitLocker.)

Una, i-save ang 48-digit recovery key mo sa ibang lugar maliban sa computer na ito. Pagkatapos, bago baguhin ang anumang UEFI settings, buksan ang terminal bilang administrator sa Windows at patakbuhin:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kapag handa ka nang i-on ulit ang BitLocker, simulan ang Windows mula sa sariling boot menu ng computer mo at patakbuhin ito sa administrator terminal.

```powershell
manage-bde -protectors -enable C:
```

### Patayin ang Secure Boot

1. Kung gumagamit ka ng Windows na may BitLocker, [isuspende muna ito](#windows-and-bitlocker).
2. Mag-reboot papunta sa UEFI settings mo gamit ang `systemctl reboot --firmware-setup` at i-set ang **Secure Boot** sa **Disabled**.
3. Balik sa Omarchy, patakbuhin:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kung isinuspinde mo ang BitLocker, mag-boot sa Windows at [i-on ito ulit](#windows-and-bitlocker).

### Pag-troubleshoot

| Problema | Solusyon |
|---|---|
| Binabanggit ng check ang mga DKMS module | Ang mga DKMS module ay mga driver na binuo mismo ng computer mo, at hindi ma-load ng Secure Boot ang mga iyon. Alisin ang `-dkms` package na pinangalanan nito at ang natirang folder nito sa `/var/lib/dkms`, o palitan ito ng signed version ng Omarchy, tulad ng `linux-omarchy-nvidia-open` para sa `nvidia-open-dkms`. Para sa mga Xbox controller, patakbuhin ang `omarchy install gaming xbox-controllers`. Kailangan ng mga signed driver na ang `linux-omarchy` ang tanging kernel mo, at hindi pinipigilan sa mga update. |
| Nawawala ang TPM 2.0 | I-on ang **TPM 2.0** (Intel PTT o AMD fTPM) sa UEFI settings mo. Kung may PCR bank setting, piliin ang **SHA-256**. |
| Hindi available ang IOMMU | I-on ang **Intel VT-d** o **AMD-Vi** sa UEFI settings mo. |
| `iommu.passthrough=0 missing or overridden` | Patakbuhin ang `sudo omarchy boot rebuild` at mag-reboot. |
| Isang `immutable` key error habang nag-e-enroll | Maaaring humaharang sa enrollment ang umiiral na firmware key. Kung nagse-set up ka gamit ang mga bagong key, sundin ang [mga tagubilin para sa firmware mo](#clearing-secure-boot-keys) para pumasok sa Setup Mode. |
| Paulit-ulit kang hinihiling ng Setup na i-clear ang mga key, o **Audit Mode** lang ang inaalok ng UEFI | Sa apektadong Dell firmware, i-clear ang lahat ng Secure Boot key at piliin ang **Audit Mode** sa UEFI. Sa XPS 13 DX13260 InsydeH2O firmware (_Security_ tab), i-set ang **Secure Boot** sa **Enabled**, **Select Secure Mode** sa **Audit Mode**, pagkatapos sa ilalim ng _Expert Key Management_ i-set ang **Custom Mode** sa **Enabled** at **Delete all Keys** sa **YES**, at tanggapin ang confirmation code na ipinakita sa reboot. Mananatiling naka-off ang Secure Boot enforcement habang nasa Audit Mode ang firmware. I-boot ang Omarchy at buksan ang _Setup > Security > Secure Boot_. Piliin ang **Re-enroll Secure Boot keys** kung iaalok, pagkatapos kumpirmahin ang **Enable Secure Boot now?** at sundin ang mga tagubilin sa reboot ng wizard. |
| `SecureBoot=0` pagkatapos mag-reboot | I-on ang **Secure Boot** sa UEFI settings mo. Sa mga ASUS board, i-set din ang **OS Type** sa **Windows UEFI Mode**. |
| Isang `extra signature` error | Muling nilagdaan ng ibang tool, tulad ng `sbctl sign`, ang mga boot file ng Omarchy. Patakbuhin ang `sudo omarchy boot secure status` at gamitin ang `sudo sbctl remove-file <path>` para sa bawat path na nakalista sa `sbctl tracking` line. Kung pangalanan ng error ang kernel, i-reinstall ito gamit ang `sudo pacman -S linux-omarchy`. Kung pangalanan nito ang loader, patakbuhin ang `sudo pacman -S systemd-boot-omarchy-signed`. Pagkatapos ay patakbuhin ang `sudo omarchy boot rebuild`. Huwag gamitin ang `sbctl sign` sa mga file ng Omarchy. |
| Tumangging tumakbo ang factory reset o snapshot restore | [Patayin muna ang Secure Boot](#turn-off-secure-boot). |
