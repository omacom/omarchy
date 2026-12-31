# Seguridad

Lubos na siniseryoso ng Omarchy ang seguridad. Ito ay ginawa para maging isang operating system na magagamit mo para gumawa ng _Real Work_ sa _Real World_, kung saan ang pagkawala ng laptop ay hindi maaaring humantong sa isang emergency sa seguridad. Mula sa simula, nang wala kang kailangang i-set up:

- **Ine-encrypt ng kasalukuyang Omarchy ISO ang iyong system at mga file.** Gumagamit ito ng LUKS, ang karaniwang disk encryption sa Linux. Pinoprotektahan ng password ng iyong disk ang iyong mga file kung mawala o manakaw ang iyong computer. Maaaring na-set up nang walang encryption ang mga mas lumang install.
- **Naka-on ang firewall.** Hinaharangan ang lahat ng papasok na traffic maliban sa kaunting kailangan ng isang home network. Tingnan [ang firewall](#the-firewall).
- **Mabilis dumating ang mga security fix.** Ang Arch, ang distribution na pinagbatayan ng Omarchy, ay isang rolling distribution, kaya available ang isang fix para sa anumang vulnerability sa sandaling ma-package ito. Patakbuhin ang `omarchy update` at mayroon ka na nito.
- **Nagmumula ang iyong software sa isang maikling listahan ng mga source.** Tingnan [kung saan nagmumula ang iyong software](#where-your-software-comes-from).

Ang natitira sa kabanatang ito ay kung ano ang maaari mong baguhin: ang iyong mga password, kung kailan hihingi ang makina ng mga ito, kung paano ipasa ang isang makina, at ang Secure Boot. Para sa fingerprint at FIDO2 login, tingnan ang [pagpapatunay ng hardware](38-hardware-authentication.md).

## Pagpapalit ng iyong mga password

May dalawang password ang isang encrypted na install: ang isa ay nag-a-unlock ng drive sa boot, ang isa pa ay para sa login at `sudo`. Ginagawa ng Setup na pareho sila, at sabay silang pinapalitan ng _Update > Password_ sa menu ng Omarchy (`Super + Space`), kaya nananatili silang pareho. Hihingiin nito ang kasalukuyang password ng drive, pagkatapos ang bago, papalitan ang sa drive, at pagkatapos ay ise-set ang iyong login password para tumugma.

- Sa isang makinang walang drive encryption, pinapalitan lamang nito ang iyong login password.
- Kung maantala ang isang pagpapalit, patakbuhin ulit ang _Update > Password_. Hihingiin nito ang password na nag-a-unlock ng drive ngayon, tatapusin ang pagpapalit, at ise-set ang iyong login password dito.
- Para palitan ang password ng isa pang encrypted drive, patakbuhin ang `omarchy drive password` sa isang terminal.

## Pagbabahagi ng computer

Binibigyan ng _Setup > Users > Add_ ang ibang tao ng isang account sa iyong computer. Bawat isa ay pipili ng sarili niyang password, at ang password na iyon lang ang kailangan para sabihin kung sino ka: i-type ang sa iyo kapag nagsimula ang computer at bubuksan nito ang iyong desktop, i-type ang sa kanila at bubuksan nito ang sa kanila. Ganoon din gumagana ang login screen.

Para magpalit ng tao, i-lock ang screen at ipa-type sa kanila ang kanilang password. Mananatiling bukas ang iyong desktop sa likod ng sa kanila, at babalik ito kung paano mo iniwan kapag ni-lock mo ang sa kanila at tina-type ang sa iyo. Ipinapakita ng icon ng mga tao sa kanang dulo ng top bar kung sino ang naka-sign in at kung gaano kalaking space ang ginagamit ng mga file ng bawat isa; ang pagpili ng isang tao doon ay magla-lock ng screen para sa iyo. Nagbabala ang pag-shut down o pag-restart kapag may iba pang naka-sign in.

- Maaaring baguhin ng **Administrators** ang system at magdagdag o magtanggal ng mga tao. Hindi maaari ang **Standard** users.
- Dapat iba ang bawat password sa password ng lahat ng iba. Maaaring mag-set ang isang administrator ng bago para sa sinuman sa ilalim ng _Setup > Users_. Pinapalitan ng Standard users ang sa kanila sa ilalim ng _Update > Password_, maliban kung encrypted ang computer, kung saan isang administrator ang gumagawa nito.
- Sa isang encrypted na computer, binubuksan ng password ng bawat tao ang disk, kaya kasing-ligtas lang ng disk ang pinakamahinang password sa kanila. Inilalayo ng mga account ang mga tao sa mga file ng isa't isa sa pang-araw-araw na gamit, pero ang sinumang makakapagbukas ng disk at marunong ay makakabasa ng lahat ng nasa loob nito, kaya ibahagi ang isang computer sa mga taong pinagkakatiwalaan mo.
- Para sa isang tao lang gumagana ang Disk Lock (sa ibaba). Ang pagdaragdag ng pangalawa ay mag-o-off nito, kasama ang recovery key nito.
- Kapag nagtanggal ka ng isang tao, titigil ang kanyang password sa pagbubukas ng disk. Maaari mong panatilihin ang kanyang mga file, na magiging sa iyo na.

## sudo nang walang password

Minsan gusto mong tumigil ang `sudo` sa paghingi, kadalasan kapag may isang AI agent na gumagawa ng mahabang system work para sa iyo. Ino-on iyon ng _Setup > Security > Passwordless Sudo_, at mananatili itong naka-on, kahit sa mga reboot, hanggang i-off mo ito. May isang warning icon, pula sa karamihan ng mga theme, na nakaupo katabi ng iba pang mga indicator sa top bar sa buong panahon. I-click ito, o patakbuhin ulit ang command, para i-off ang passwordless sudo. Mula sa isang terminal, ito ay `omarchy security passwordless sudo`.

Kung mag-ulat ang command ng isang authorization o cleanup error, lutasin ito bago subukan ulit: hindi nangangahulugang naka-off ang passwordless sudo kapag may error.

Maging malinaw ang mata mo tungkol dito: habang naka-on ito, anumang tumatakbo bilang user mo ay maaaring gumawa ng anuman bilang root nang hindi tinatanong. Iyon ang buong punto, at iyon din ang buong panganib.

## Disk lock

Sa isang computer na may TPM 2.0 security chip, itinatali ng _Setup > Security > Disk Lock_ ang iyong encrypted disk sa computer na ito. Iti-type mo pa rin ang parehong disk password sa startup, pero gumagana lamang ito kasama ang chip, kaya ang sinumang kukuha ng disk, o kokopya nito, ay hindi ito mabubuksan gamit lang ang password. Karaniwang ino-on ito ng isang bagong install nang kusa kapag sinusuportahan ito ng computer, pero iniiwan itong naka-off sa isang encrypted disk na ikaw mismo ang naghanda.

Ang pag-on nito ay magbibigay sa iyo ng isang recovery key, maliban kung mayroon na ang disk. I-save ito sa iyong password manager: binubuksan nito ang disk kung ma-reset o mapalitan man ang chip. Piliin ulit ang Disk Lock para i-off ito, na dapat mong gawin bago ilipat ang disk sa ibang computer o palitan ang motherboard. Sa isang terminal, ganoon din ang ginagawa ng `omarchy security tpm`.

## Login nang walang password

May ilang makina na kailangang magsimula nang walang tao roon para mag-type ng disk password: isang remote machine, isang home server, o isa na ibinigay mo sa isang agent. Naglalagay ang _Setup > Security > Passwordless Login_ ng isang key na nag-a-unlock ng disk sa boot image, kaya dumidiretso ang makina sa iyong desktop sa boot. Ang paggising mula sa sleep o mula sa isang idle screen ay titigil din sa paghingi ng iyong password, kaya tatanungin ka lang kapag ikaw mismo ang nag-lock ng screen. Mananatili itong naka-on, na may isang warning icon sa top bar, hanggang i-click mo ang icon na iyon o patakbuhin ulit ito para i-off, na mag-aalis ng key mula sa disk.

Habang naka-on ito, hindi na pinoprotektahan ng encryption ang makina laban sa sinumang kukuha nito: kasama nitong naglalakbay ang key. I-on lang ito hangga't kailangan mo. (Para sa mga hands-off install ng ganitong mga makina, tingnan ang [mga pag-install na walang bantay](06-unattended-installs.md).)

## Mga SSH key

Bawat computer na may TPM, ang security chip na built-in sa karamihan ng mga laptop mula 2016, ay maaaring magkaroon ng sarili nitong SSH key, na nakatali sa chip na iyon. Walang sikreto na kinokopya kailanman sa pagitan ng iyong mga computer, at ang pagkawala ng isang laptop ay nangangahulugang pag-aalis ng isang key. Patakbuhin ang `omarchy security ssh key` para makita ang public key ng computer na ito. Sa unang pagkakataon, gagawa ito ng isa.

Gumagana ang key nang walang passphrase o prompt, at walang silbi ang file nito sa anumang ibang makina, kaya hindi ito makokopya at magagamit sa ibang lugar. Magagamit pa rin ito ng isang program na tumatakbo bilang ikaw sa computer na ito habang tumatakbo ito. ECDSA ang mga TPM key, hindi Ed25519, na parehong tinatanggap ng GitHub at OpenSSH.

Ang isang computer na walang TPM, gaya ng isang Apple Silicon Mac, ay hindi nakakakuha ng key mula sa Omarchy. Magdala ng sa iyo, na may passphrase.

Para gamitin ang key sa pagitan ng iyong mga computer, mag-sign in gamit ang `gh auth login` para ipakita ang Publish at Revoke sa SSH menu.

1. Piliin ang _Setup > Security > SSH > Publish Key to GitHub_ sa bawat computer, o patakbuhin ang `omarchy security ssh publish`. Gagawa ito ng key kung wala pa, kokopyahin ito, at bubuksan ang page ng GitHub para sa pagdaragdag nito. I-title ito gamit ang pangalan ng computer, para makilala mo sila. Iyon din ang nagbibigay-daan sa iyong mag-`git push` sa SSH.
2. Sa isang computer na gusto mong i-log in, piliin ang _Setup > Security > SSH > Allow Logins_ at piliing kunin ang iyong mga key mula sa GitHub.
3. Kapag nagdagdag o nagretiro ka ng isang computer, piliin ang _Setup > Security > SSH > Sync Keys from GitHub_ (o patakbuhin ang `omarchy security ssh sync`) sa mga kini-log in mo. Idinaragdag nito ang mga key na na-publish mula noon at inaalis ang mga tinanggal mo mula sa GitHub. Iniiwang mag-isa ang mga key na idinagdag mo nang mano-mano. Naka-pin ang bawat account sa GitHub account ID nito, kaya kung may ibang taong kumuha ng iyong username kailanman, tatanggi ang sync sa halip na papasukin ang kanilang mga key. Pagkatapos palitan ang pangalan ng sarili mong account, i-sync ang bagong pangalan.

Para magretiro ng isang computer, o putulin ang isa na nawala sa iyo, piliin ang _Setup > Security > SSH > Revoke Key on GitHub_ (o patakbuhin ang `omarchy security ssh revoke`). Bubuksan nito ang page ng GitHub ng iyong mga key at ipapakita ang fingerprint ng computer na ito, para matanggal mo ang tamang isa, pagkatapos ay mag-sync gaya sa hakbang 3. Kung tatanggalin mo ang huling key sa iyong GitHub account, tatanggi ang sync sa halip na i-lock out ka, kaya alisin nang mano-mano ang `github:` line nito mula sa `~/.ssh/authorized_keys`.

Kung ang bawat key sa isang naka-sync na account ay mayroon nang mga local SSH restriction, itinatala ng sync ang GitHub account ID nito sa isang `# omarchy-ssh-sync` comment sa `~/.ssh/authorized_keys`. Alisin ang comment na iyon para tumigil sa pag-sync habang pinapanatili ang iyong mga restricted key.

Inaalis ng GitHub ang mga key na hindi nagamit dito sa loob ng isang taon. Ang isang computer na nagla-log in lang sa iyong iba pang mga computer ay mawawala sa paraang iyon, at aalisin ng susunod na sync ang access nito.

## SSH agent

Sa isang computer na may TPM, nagpapatakbo ang Omarchy ng isang SSH agent mula sa simula: ang TPM agent, na humahawak ng key ng computer na ito. Ang iba pang mga key na idinagdag mo gamit ang `ssh-add` ay napupunta sa sariling agent ng OpenSSH sa likod nito, kaya isang agent ang naglilingkod sa dalawa, at iti-type mo ang passphrase ng isang key nang isang beses bawat login.

Kung na-set up mo ang mas lumang gcr agent noon, iniwan ito ng Omarchy. Piliin ang _Setup > Security > SSH > Switch to TPM_ para lumipat, pagkatapos ay mag-log out at mag-log in ulit. Gagawa ito ng key ng computer na ito, at kung ipinapadala ng `~/.ssh/config` ang ssh sa gcr, ituturo nito ang line na iyon sa TPM agent at pananatilihin ang lumang file bilang `~/.ssh/config.bak`. Patakbuhin ang `ssh-add path/to/private-key` pagkatapos ng bawat login para i-unlock ang isang key na dating ina-unlock ng gcr mula sa iyong keyring.

Kung gumagamit ka ng 1Password para sa SSH, ipinapadala ng `IdentityAgent` line nito sa `~/.ssh/config` ang ssh lampas sa key ng computer na ito, at sinasabi iyon ng `omarchy security ssh key`. Alisin ang line na iyon para gamitin ang TPM key, o panatilihin ang dalawa: ipinapakita ng `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` kung paano pahintulutan ang TPM agent na maabot din ang mga key ng 1Password.

## Ang firewall

Naka-on ang firewall bilang default at hinaharangan ang lahat ng papasok na traffic, na may ilang exception:

| Pinapayagan papasok | Bakit |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) file sharing |
| Multicast DNS (port 5353) | Hinahayaan nitong makita ng mga printer at iba pang device sa iyong network ang isa't isa. Inaanunsyo rin nito ang pangalan ng iyong computer doon. |
| Ping, DHCP, at UPnP discovery | Mga karaniwang allowance ng UFW, kasama ang pagkuha ng isang address mula sa iyong router |
| DNS queries mula sa Docker containers | Tinatanggap lamang sa Docker bridge address (172.17.0.1), ang sariling resolver ng computer, mula sa mga private address range na ibinibigay ng Docker sa mga container nito |

Dalawa pang bagay ang naka-lock down na maaaring inaasahan mong bukas:

- **Naka-off ang SSH** hanggang i-on mo ito sa pamamagitan ng _Setup > Security > SSH > Allow Logins_, na nag-o-authorize ng iyong SSH key, nag-o-off ng password logins, at saka pa lang bubuksan ang port 22 (rate limited laban sa brute force). Ino-off ito ulit ng _Stop Logins_ sa parehong menu.
- **Hindi makakapagbukas ang Docker ng mga port sa mundo nang hindi sinasadya.** Ginagamit ng Omarchy ang [ufw-docker](https://github.com/chaifeng/ufw-docker) setup para hindi ma-expose ang iyong mga container.

## Kung saan nagmumula ang iyong software

Bilang default, umaasa lang ang Omarchy sa mga package mula sa sariling core/extra/multilib repositories ng Arch (sa Arch Linux ARM sa mga ARM machine) at sa sarili nitong Omarchy Package Repository. Ginagamit din ng mga built-in browser at editor installer ang mga repository na ito. Maaari ka pa ring mag-install ng software mula sa AUR gamit ang _Install > AUR_.

Naka-host ang distribution infrastructure ng Omarchy (ang mga ISO, ang mga Omarchy package, ang Arch mirror) sa CDN ng Cloudflare, sa likod ng DDoS protection nito, na nagpapanatili ritong available. Pirmado ang lahat, tingnan ang [mga signing key](#signing-keys).

## Pagpapasa ng makinang nagamit mo na

Kung ibibigay mo ang iyong makina sa ibang tao, hindi mo kailangang i-reinstall ito. Patakbuhin ang _Remove > Factory Reset_ sa menu ng Omarchy, i-type ang `reset` para kumpirmahin, ilagay ang iyong drive encryption password kung hingin, at mag-reboot.

Binubura nito ang bawat user account at lahat ng nasa `/home`, itinatapon ang lahat ng mga package at pagbabago sa system na ginawa mo mula sa installation, at nililinis ang identity ng makina: mga network connection, host key, at lahat. Ang babalik ay ang setup wizard mula sa unang boot, handa para ilagay ng bagong may-ari nito ang sarili niyang pangalan at isang password, na nag-a-unlock din ng drive kung encrypted ito.

Tatlong bagay na dapat malaman muna:

- Gumagana ito sa pamamagitan ng pagpapanumbalik ng baseline [snapshot](48-system-snapshots.md) na kinukuha ng installer, kaya available lang ito sa mga makinang na-install mula sa Omarchy ISO.
- Hindi isang secure erase ang factory reset. Sa isang unencrypted drive, tinatanggal nito ang iyong mga file, at sa isang encrypted, pinapalitan nito ang password nang hindi muling ine-encrypt kung ano ang naroon. Kung sensitibo ang data, gamitin ang secure erase procedure ng manufacturer ng drive bago mag-reinstall at ibigay ang makina.
- Kung in-on mo ang Secure Boot, [i-off ito](#turn-off-secure-boot) bago ang reset. Ang isang makina na inilipat sa systemd-boot para sa Secure Boot ay babalik sa orihinal nitong bootloader, kaya ise-set up ng susunod na may-ari nito ang Secure Boot mula sa simula.

## Mga Signing Key

Pirmado ang bawat Omarchy ISO at package, kaya masusuri mo na ang na-download mo ay ang inilathala ng Omarchy. Ang public key para sa lahat ng ISO signature at Omarchy repo package ay `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([i-verify sa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Nilalaman din ito ng `omarchy/omarchy-keyring` package, at ito kung paano makakarating sa iyong makina ang anumang pagbabago ng key sa hinaharap.

Makikita mo ang signature para sa anumang ISO release sa pamamagitan ng pagdaragdag ng `.sig` sa URL nito, gaya ng `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Nagsisimula ang mga ISO ng China edition sa `omarchy-cn` sa halip, gaya ng `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Pinapasuri ng Secure Boot sa iyong computer na pirmado ang bootloader (ang maliit na program na nagsisimula ng Omarchy) at ang kernel bago nito simulan ang mga ito, kaya walang na-tamper na maaaring mag-load sa boot. Hindi mo ito kailangan para sa pang-araw-araw na gamit, pero kailangan ito ng ilang laro, gaya ng [Fortnite](23-gaming.md#fortnite).

Gumagana ito sa karamihan ng Intel at AMD PC, at sa mga UEFI ARM64 machine na may TPM 2.0, ARM SMMU, at ang pirmadong ARM64 kernel (`linux-omarchy-efi-signed`, gaya ng mga suportadong Snapdragon laptop). Hindi ito available sa mga Mac, Raspberry Pi, Steam Deck, o mga ARM machine na walang TPM 2.0 o UEFI Secure Boot key management.

Ang pinakamadaling paraan para i-set up ito ay ang _Setup > Security > Secure Boot_ sa menu ng Omarchy (`Super + Space`), na gagabay sa iyo sa setup at muling bubukas pagkatapos ng bawat reboot. Kung wala ang menu item na iyon, hindi available ang Secure Boot sa install na ito. Ang mga hakbang sa ibaba ay parehong bagay na ginawa nang mano-mano. Sa mga MSI board, tingnan din ang firmware preset sa hakbang 4 ng [Pag-on ng Secure Boot](#turn-on-secure-boot).

Ilang hakbang ang nangyayari sa iyong UEFI settings, ang firmware setup screen na dating tinatawag na BIOS. Dumidiretso ang `systemctl reboot --firmware-setup` sa pag-restart doon.

### Bago ka magsimula

Alamin kung ano ang isusuko mo:

- Hindi gumagana ang Hibernation habang naka-on ang Secure Boot.
- May ilang mas lumang snapshot na hindi maibabalik.

Pagkatapos suriin ang bawat isa sa mga ito:

- **Windows na may BitLocker?** [I-suspend ang BitLocker](#windows-and-bitlocker) bago baguhin ang anuman sa iyong UEFI settings.
- **Up to date?** Patakbuhin ang `omarchy update` at mag-reboot kung hihilingin nito.
- **Naka-on ang TPM 2.0 at IOMMU?** Sa iyong UEFI settings, i-on ang **TPM 2.0**, ang security chip sa iyong computer (madalas tinatawag na Intel PTT o AMD fTPM), at **IOMMU**, na naghihiwalay kung ano ang maaabot ng mga device sa memory (Intel VT-d o AMD-Vi).
- **Maaari mo bang i-clear ang mga Secure Boot key?** Dapat pahintulutan iyon ng iyong UEFI settings. May ilang laptop, gaya ng maraming Razer Blades, na hindi, at hindi pa makakagamit ng Secure Boot.
- **Nasa Limine pa rin na may MBR disk?** Bago makalipat ang Omarchy sa systemd-boot para sa Secure Boot, dapat gumamit ng GPT ang disk na humahawak ng iyong EFI system partition. Hihinto ang paglipat bago gumawa ng mga pagbabago kung makakita ito ng MBR (`dos`).
- **Aling bootloader?** Patakbuhin ang `omarchy boot backend`. Kung sinasabi nitong `limine`, kailangan mong gamitin ang menu sa halip ng mga hakbang sa ibaba, dahil ililipat muna nito ang iyong computer sa systemd-boot, ang bootloader na kailangan ng Secure Boot. Mangangailangan iyon ng dalawang reboot at hindi na maaaring bawiin. Buburahin ng paglipat ang iyong mga mas lumang snapshot, at maaaring mawala ang Windows sa boot menu, kaya tiyaking makakapagsimula ng Windows ang sariling boot menu ng iyong computer bago ka magsimula.

### Pag-on ng Secure Boot

1. Suriin kung handa ang iyong computer.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kung wala itong ini-print, handa ka na. Kung nag-ulat ito ng isang problema, ayusin ito (tingnan ang [Pag-troubleshoot](#troubleshooting)) at patakbuhin ulit ang check.

2. Kung na-set up mo na ang Omarchy Secure Boot at pinanatili ang mga key nito, o pinamamahalaan mo ang iyong mga key gamit ang `sbctl`, laktawan patungo sa hakbang 3. Kung umaasa ka sa iba pang custom Secure Boot key, huminto dito at sumangguni sa sinumang namamahala ng mga key na iyon. Ang pagpapalit sa kanila ay maaaring huminto sa pag-boot ng ibang operating system. Kung hindi, mag-reboot sa iyong UEFI settings gamit ang `systemctl reboot --firmware-setup` at sundin ang mga hakbang para sa iyong firmware sa ibaba para pumasok sa Setup Mode. I-save ang iyong huling mga pagbabago at i-boot ang Omarchy.

3. Bumalik sa Omarchy, i-enroll ang mga Secure Boot key:

   ```bash
   sudo omarchy boot secure enable
   ```

   Sa Snapdragon X2 HP OmniBook Ultra 14, mag-reboot nang diretso sa UEFI settings gamit ang `systemctl reboot --firmware-setup` at i-set ang **Secure Boot** sa **Enabled** bago i-boot ang Omarchy. Sa unang boot kaagad pagkatapos ng **Clear All Secure Boot Keys**, maaaring burahin ng HP firmware ang mga bagong na-enroll na key nang isang beses (kahit kapag direktang pumapasok sa UEFI); kung ipinapakita pa rin ng UEFI ang **Platform Key: Not Enrolled**, lumabas nang hindi nagse-save, mag-enroll ulit nang isa pang beses, pagkatapos ay i-enable ang **Secure Boot** sa UEFI. Sa iba pang modelo, mag-reboot nang normal.

4. Karamihan ng mga computer ay kusang nag-o-on ng Secure Boot pagkatapos nito. Kung hindi ang sa iyo, i-on ito sa iyong UEFI settings. Sa mga ASUS board, i-set din ang **OS Type** sa **Windows UEFI Mode**.

   Sa mga MSI board, kung may **Secure Boot Preset** option ang iyong UEFI settings, tiyaking naka-set ito sa **Maximum Security**, kahit awtomatikong nag-on ang Secure Boot. Gawin ito bago ipagpatuloy ang BitLocker kung sinuspinde mo ito. Maaaring pahintulutan ng **Hardware/OS Compatibility** preset ang mga boot component na nabibigo sa mga signature check.

5. Suriin na gumagana ito. Dapat sabihin ng bawat line ang `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kung sinuspinde mo ang BitLocker, mag-boot sa Windows at [i-on ito ulit](#windows-and-bitlocker).

### Pag-clear ng mga Secure Boot key

Gamitin ang mga hakbang para sa iyong firmware para pumasok sa Setup Mode. Sa iba pang brand, piliin ang option na nagki-clear ng **lahat** ng Secure Boot key. Piliin ang **Restore Factory Keys** lamang kapag sinasabi ng mga hakbang na iyon. Iwasan ang **Reset All Keys** at **Reset BIOS Defaults**. Nag-iiba ang mga pangalan ng menu sa pagitan ng mga modelo, kaya tingnan ang manual ng iyong computer kung hindi mo makita ang option.

| Brand | Kung saan ito makikita |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: i-enable ang **Custom Mode**, pagkatapos **Delete All Keys**. Iwanang naka-on ang Custom Mode. Sa mga modelo na may InsydeH2O _Security_ menu (gaya ng XPS 13 DX13260), i-set ang **Secure Boot** sa **Enabled**, **Select Secure Mode** sa **Audit Mode**, pagkatapos sa ilalim ng _Expert Key Management_ i-enable ang **Custom Mode** at i-set ang **Delete all Keys** sa **YES**; tanggapin ang anumang confirmation code na ipinapakita sa reboot. Tingnan ang [Pag-troubleshoot](#troubleshooting). Kung mananatiling itim ang screen sa startup pagkatapos sa isang desktop na may graphics card, isaksak ang monitor sa motherboard sa halip. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Sa ilang modelo, hindi nililinis ng **Reset to Setup Mode** ang lahat ng ito. |
| **ASUS** | _Boot > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, pagkatapos _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, i-off ang **Provision Factory Default Keys**, pagkatapos _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, pagkatapos _Key Management > Reset to Setup Mode_. Sumagot ng hindi kung aalukin nitong **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, pagkatapos _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ sa OmniBook): **Clear All Secure Boot Keys**, pagkatapos kumpirmahin kapag nag-reboot ka. |
| **Framework** | _Security > Secure Boot > PK Options_: tanggalin lamang ang **Platform Key (PK)**. Iwan ang **Enforce Secure Boot** kung ano ito habang tinatanggal ang PK. Iwasan ang **Erase all Secure Boot Settings**, na maaaring magtago ng Secure Boot state mula sa Linux sa apektadong firmware. Kung nabura mo na ang mga key, i-off ang **Enforce Secure Boot**, piliin ang **Restore Secure Boot to Factory Settings**, pagkatapos i-save at i-boot ang Omarchy nang isang beses. Bumalik sa firmware para tanggalin ang PK at iwanang naka-off ang **Enforce Secure Boot** hanggang i-enroll ng Omarchy ang mga key nito. Pagkatapos mag-enroll at mag-reboot, i-on ulit ang **Enforce Secure Boot** sa UEFI kung mananatiling naka-off ang Secure Boot. |

### Windows at BitLocker

Ang BitLocker ay disk encryption ng Windows, at maaari nitong hingin ang recovery key nito kapag nagbago ang boot setup. Kaya kung gumagamit ka rin ng Windows na may BitLocker, i-suspend ito habang ise-set up mo ang Secure Boot. (Sapat na ang pagsuspend dito. Iba ang pag-install ng Omarchy katabi ng Windows: para doon, kailangang [ganap na i-off](04-dual-boot-install.md#bitlocker) ang BitLocker.)

Una, i-save ang iyong 48-digit recovery key sa isang lugar na iba kaysa computer na ito. Pagkatapos, bago baguhin ang anumang UEFI settings, magbukas ng isang terminal bilang administrator sa Windows at patakbuhin:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kapag handa ka nang i-on ulit ang BitLocker, simulan ang Windows mula sa sariling boot menu ng iyong computer at patakbuhin ito sa isang administrator terminal.

```powershell
manage-bde -protectors -enable C:
```

### Pag-off ng Secure Boot

1. Kung gumagamit ka ng Windows na may BitLocker, [i-suspend ito](#windows-and-bitlocker) muna.
2. Mag-reboot sa iyong UEFI settings gamit ang `systemctl reboot --firmware-setup` at i-set ang **Secure Boot** sa **Disabled**.
3. Bumalik sa Omarchy, patakbuhin:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kung sinuspinde mo ang BitLocker, mag-boot sa Windows at [i-on ito ulit](#windows-and-bitlocker).

### Pag-troubleshoot

| Problema | Solusyon |
|---|---|
| Nagbabanggit ang check ng DKMS modules | Ang DKMS modules ay mga driver na binuo mismo ng iyong computer, at hindi mai-load ng Secure Boot ang mga iyon. Alisin ang `-dkms` package na pinangalanan nito at ang natitirang folder nito sa `/var/lib/dkms`, o palitan ito ng pirmadong bersyon ng Omarchy, gaya ng `linux-omarchy-nvidia-open` para sa `nvidia-open-dkms`. Para sa mga Xbox controller, patakbuhin ang `omarchy install gaming xbox-controllers`. Kailangan ng mga pirmadong driver na ang `linux-omarchy` ang iyong tanging kernel, at hindi pinipigilan sa mga update. |
| Nawawala ang TPM 2.0 | I-on ang **TPM 2.0** (Intel PTT o AMD fTPM) sa iyong UEFI settings. Kung may PCR bank setting, piliin ang **SHA-256**. |
| Hindi available ang IOMMU | I-on ang **Intel VT-d** o **AMD-Vi** sa iyong UEFI settings. |
| `iommu.passthrough=0 missing or overridden` | Patakbuhin ang `sudo omarchy boot rebuild` at mag-reboot. |
| Isang `immutable` key error habang nag-e-enroll | Maaaring may isang umiiral na firmware key na humaharang sa enrollment. Kung nagse-set up ka gamit ang mga bagong key, sundin ang [mga tagubilin para sa iyong firmware](#clearing-secure-boot-keys) para pumasok sa Setup Mode. |
| Patuloy na hinihiling ng Setup na i-clear mo ang mga key, o nag-aalok lang ang UEFI ng **Audit Mode** | Sa apektadong Dell firmware, i-clear ang lahat ng Secure Boot key at piliin ang **Audit Mode** sa UEFI. Sa XPS 13 DX13260 InsydeH2O firmware (_Security_ tab), i-set ang **Secure Boot** sa **Enabled**, **Select Secure Mode** sa **Audit Mode**, pagkatapos sa ilalim ng _Expert Key Management_ i-set ang **Custom Mode** sa **Enabled** at **Delete all Keys** sa **YES**, at tanggapin ang confirmation code na ipinapakita sa reboot. Mananatiling naka-off ang pagpapatupad ng Secure Boot habang nasa Audit Mode ang firmware. I-boot ang Omarchy at buksan ang _Setup > Security > Secure Boot_. Piliin ang **Re-enroll Secure Boot keys** kung aalukin, pagkatapos kumpirmahin ang **Enable Secure Boot now?** at sundin ang mga tagubilin sa reboot ng wizard. |
| `SecureBoot=0` pagkatapos mag-reboot | I-on ang **Secure Boot** sa iyong UEFI settings. Sa mga ASUS board, i-set din ang **OS Type** sa **Windows UEFI Mode**. |
| Isang `extra signature` error | Muling pumirma ang ibang tool, gaya ng `sbctl sign`, sa mga boot file ng Omarchy. Patakbuhin ang `sudo omarchy boot secure status` at gamitin ang `sudo sbctl remove-file <path>` para sa bawat path na nakalista sa `sbctl tracking` line. Kung pinangalanan ng error ang kernel, i-reinstall ito gamit ang `sudo pacman -S linux-omarchy`. Kung pinangalanan nito ang loader, patakbuhin ang `sudo pacman -S systemd-boot-omarchy-signed`. Pagkatapos patakbuhin ang `sudo omarchy boot rebuild`. Huwag gumamit ng `sbctl sign` sa mga file ng Omarchy. |
| Tumangging tumakbo ang factory reset o snapshot restore | [I-off muna ang Secure Boot](#turn-off-secure-boot). |
