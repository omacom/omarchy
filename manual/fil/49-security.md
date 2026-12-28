# Seguridad

Sineseryoso ng Omarchy ang seguridad nang lubos. Layunin nitong maging isang operating system na magagamit mo para gumawa ng _Real Work_ sa _Real World_, kung saan ang pagkawala ng laptop ay hindi maaaring humantong sa isang emergency sa seguridad. Out of the box, nang wala kang kailangang i-set up:

- **Ine-encrypt ng kasalukuyang Omarchy ISO ang iyong system at mga file.** Gumagamit ito ng LUKS, ang karaniwang Linux disk encryption. Pinoprotektahan ng iyong disk password ang iyong mga file kung mawala o manakaw ang iyong computer. Maaaring na-set up nang walang encryption ang mas lumang mga install.
- **Naka-on ang firewall.** Hinaharangan ang lahat ng papasok na traffic maliban sa kaunting kailangan ng isang home network. Tingnan ang [ang firewall](#the-firewall).
- **Mabilis dumating ang mga security fix.** Ang Arch, ang distribution na pinagbatayan ng Omarchy, ay isang rolling distribution, kaya ang fix para sa kahit anong vulnerability ay available sa sandaling ma-package ito. Patakbuhin ang `omarchy update` at makukuha mo na ito.
- **Nagmumula ang iyong software sa maikling listahan ng mga source.** Tingnan ang [kung saan nagmumula ang iyong software](#where-your-software-comes-from).

Ang natitira sa kabanatang ito ay kung ano ang maaari mong baguhin: ang iyong mga password, kailan humihingi ang machine ng mga ito, paano ipasa ang isang machine, at ang Secure Boot. Para sa fingerprint at FIDO2 login, tingnan ang [hardware authentication](38-hardware-authentication.md).

## Pagpapalit ng iyong mga password

May dalawang password ang isang naka-encrypt na install: ang isa ay nag-a-unlock ng drive sa boot, ang isa pa ay para sa login at `sudo`. Ginagawa ng Setup na pareho sila, at sabay na binabago ng _Update > Password_ sa Omarchy menu (`Super + Space`) ang dalawa, kaya nananatili silang pareho. Hihingin nito ang kasalukuyang password ng drive, pagkatapos ang bago, babaguhin ang sa drive, at pagkatapos ay itatakda ang iyong login password para tumugma.

- Sa isang machine na walang drive encryption, binabago lang nito ang iyong login password.
- Kung naantala ang isang pagpapalit, patakbuhin ulit ang _Update > Password_. Hihingin nito ang password na nag-a-unlock ng drive ngayon, tatapusin ang pagpapalit, at itatakda ang iyong login password dito.
- Para palitan ang password ng isa pang naka-encrypt na drive, patakbuhin ang `omarchy drive password` sa isang terminal.

## Passwordless sudo

Minsan gusto mong tumigil sa paghingi ang `sudo`, kadalasan kapag may AI agent na gumagawa ng mahabang trabaho sa system para sa iyo. Ino-on iyon ng _Setup > Security > Passwordless Sudo_, at nananatili itong naka-on, kahit sa mga reboot, hanggang patayin mo ito. May warning icon, pula sa karamihan ng mga theme, na nakaupo katabi ng iba pang mga indicator sa top bar sa buong oras. I-click ito, o patakbuhin ulit ang command, para patayin ang passwordless sudo. Mula sa isang terminal, ito ay `omarchy security passwordless sudo`.

Kung nag-ulat ang command ng isang authorization o cleanup error, resolbahin ito bago subukan ulit: hindi nangangahulugang naka-off ang passwordless sudo dahil sa isang error.

Maging malinaw ang mata mo rito: habang naka-on ito, kahit ano na tumatakbo bilang iyong user ay makakagawa ng kahit ano bilang root nang hindi tinatanong. Iyon ang buong punto, at iyon din ang buong panganib.

## Disk lock

Sa isang computer na may TPM 2.0 security chip, itinatali ng _Setup > Security > Disk Lock_ ang iyong naka-encrypt na disk sa computer na ito. Itina-type mo pa rin ang parehong disk password sa startup, pero gumagana lang ito kasama ng chip, kaya ang sinumang kumuha ng disk, o kumopya nito, ay hindi ito mabubuksan gamit lang ang password. Karaniwang ino-on ito nang kusa ng isang bagong install kapag sinusuportahan ito ng computer, pero iniiwan itong naka-off sa isang naka-encrypt na disk na ikaw mismo ang naghanda.

Ang pag-on nito ay magbibigay sa iyo ng isang recovery key, maliban kung mayroon na ang disk. I-save ito sa iyong password manager: binubuksan nito ang disk kung ma-reset o mapalitan man ang chip. Piliin ulit ang Disk Lock para patayin ito, na dapat mong gawin bago ilipat ang disk sa ibang computer o palitan ang motherboard. Sa isang terminal, ganun din ang ginagawa ng `omarchy security tpm`.

## Passwordless login

May ilang machine na kailangang magsimula nang walang tao roon para mag-type ng disk password: isang remote machine, isang home server, o isa na ibinigay mo sa isang agent. Naglalagay ang _Setup > Security > Passwordless Login_ ng isang key na nag-a-unlock ng disk sa boot image, kaya dumidiretso ang machine sa boot papunta sa iyong desktop. Humihinto rin sa paghingi ng iyong password ang paggising mula sa sleep. Nananatili itong naka-on, na may warning icon sa top bar, hanggang i-click mo ang icon na iyon o patakbuhin ulit ito para patayin, na nag-aalis ng key mula sa disk.

Habang naka-on ito, hindi na pinoprotektahan ng encryption ang machine laban sa sinumang kumuha nito: kasama nitong naglalakbay ang key. I-on lang ito hangga't kailangan mo ito. (Para sa hands-off na mga install ng mga ganitong machine, tingnan ang [unattended installs](06-unattended-installs.md).)

## SSH keys

Bawat computer na may TPM, ang security chip na built-in sa karamihan ng mga laptop simula 2016, ay maaaring magkaroon ng sarili nitong SSH key, na nakatali sa chip na iyon. Walang sikreto ang kinokopya kailanman sa pagitan ng iyong mga computer, at ang pagkawala ng isang laptop ay nangangahulugang pag-aalis ng isang key. Patakbuhin ang `omarchy security ssh key` para makita ang public key ng computer na ito. Sa unang beses, gagawa ito ng isa.

Gumagana ang key nang walang passphrase o prompt, at walang silbi ang file nito sa kahit anong ibang machine, kaya hindi ito makokopya at magagamit sa ibang lugar. Magagamit pa rin ito ng isang program na tumatakbo bilang ikaw sa computer na ito habang tumatakbo ito. ECDSA ang mga TPM key, hindi Ed25519, na tinatanggap ng GitHub at OpenSSH pareho.

Ang isang computer na walang TPM, tulad ng isang Apple Silicon Mac, ay hindi nakakakuha ng key mula sa Omarchy. Magdala ka ng sarili mo, na may passphrase.

Para gamitin ang key sa pagitan ng iyong mga computer, mag-sign in gamit ang `gh auth login` para ipakita ang Publish at Revoke sa SSH menu.

1. Piliin ang _Setup > Security > SSH > Publish Key to GitHub_ sa bawat computer, o patakbuhin ang `omarchy security ssh publish`. Gagawa ito ng key kung wala pa, kokopyahin ito, at bubuksan ang page ng GitHub para sa pagdagdag nito. Bigyan ito ng title gamit ang pangalan ng computer, para matukoy mo sila. Iyon din ang nagbibigay-daan sa iyong mag-`git push` sa SSH.
2. Sa isang computer na gusto mong log-in-an, piliin ang _Setup > Security > SSH > Allow Logins_ at piliing kunin ang iyong mga key mula sa GitHub.
3. Kapag nagdagdag o nag-retire ka ng isang computer, piliin ang _Setup > Security > SSH > Sync Keys from GitHub_ (o patakbuhin ang `omarchy security ssh sync`) sa mga nilo-log-in mo. Idinaragdag nito ang mga key na na-publish simula noon at inaalis ang mga binura mo mula sa GitHub. Iniiwan lang ang mga key na idinagdag mo nang mano-mano. Naka-pin ang bawat account sa GitHub account ID nito, kaya kung may ibang tao na kumuha ng iyong username kailanman, tatanggi ang sync sa halip na papasukin ang kanilang mga key. Pagkatapos palitan ang pangalan ng sarili mong account, i-sync ang bagong pangalan.

Para mag-retire ng isang computer, o putulin ang isa na nawala sa iyo, piliin ang _Setup > Security > SSH > Revoke Key on GitHub_ (o patakbuhin ang `omarchy security ssh revoke`). Bubuksan nito ang page ng GitHub ng iyong mga key at ipapakita ang fingerprint ng computer na ito, kaya mabubura mo ang tamang isa, pagkatapos ay mag-sync tulad sa step 3. Kung buburahin mo ang huling key sa iyong GitHub account, tatanggi ang sync sa halip na i-lock out ka, kaya alisin nang mano-mano ang `github:` line nito mula sa `~/.ssh/authorized_keys`.

Kung ang bawat key sa isang naka-sync na account ay mayroon nang mga local SSH restriction, itinatala ng sync ang GitHub account ID nito sa isang `# omarchy-ssh-sync` comment sa `~/.ssh/authorized_keys`. Alisin ang comment na iyon para tumigil sa pag-sync habang pinapanatili ang iyong mga restricted key.

Inaalis ng GitHub ang mga key na hindi nagamit dito sa loob ng isang taon. Ang isang computer na tanging naglo-log in lang sa iyong iba pang mga computer ay mawawala sa ganoong paraan, at aalisin ng susunod na sync ang access nito.

## SSH agent

Sa isang computer na may TPM, nagpapatakbo ang Omarchy ng isang SSH agent out of the box: ang TPM agent, na humahawak ng key ng computer na ito. Ang iba pang mga key na idinaragdag mo gamit ang `ssh-add` ay napupunta sa sariling agent ng OpenSSH sa likod nito, kaya isang agent ang nagsisilbi sa dalawa, at itina-type mo ang passphrase ng isang key nang isang beses bawat login.

Kung na-set up mo ang mas lumang gcr agent dati, iniwan lang ito ng Omarchy. Piliin ang _Setup > Security > SSH > Switch to TPM_ para lumipat, pagkatapos ay mag-log out at mag-log in ulit. Gagawa ito ng key ng computer na ito, at kung ipinapadala ng `~/.ssh/config` ang ssh sa gcr, ituturo nito ang line na iyon sa TPM agent at pananatilihin ang lumang file bilang `~/.ssh/config.bak`. Patakbuhin ang `ssh-add path/to/private-key` pagkatapos ng bawat login para i-unlock ang isang key na dating ina-unlock ng gcr mula sa iyong keyring.

Kung gumagamit ka ng 1Password para sa SSH, ipinapadala ng `IdentityAgent` line nito sa `~/.ssh/config` ang ssh lampas sa key ng computer na ito, at sinasabi iyon ng `omarchy security ssh key`. Alisin ang line na iyon para gamitin ang TPM key, o panatilihin ang dalawa: ipinapakita ng `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` kung paano hayaang maabot din ng TPM agent ang mga key ng 1Password.

## Ang firewall

Naka-on ang firewall bilang default at hinaharangan ang lahat ng papasok na traffic, na may ilang exception:

| Pinapayagang pumasok | Bakit |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) pagbabahagi ng file |
| Multicast DNS (port 5353) | Hinahayaan nitong maghanapan ang mga printer at iba pang device sa iyong network. Inaanunsyo rin nito ang pangalan ng iyong computer doon. |
| Ping, DHCP, at UPnP discovery | Mga karaniwang allowance ng UFW, kabilang ang pagkuha ng isang address mula sa iyong router |
| Mga DNS query mula sa mga Docker container | Tinatanggap lang sa Docker bridge address (172.17.0.1), ang sariling resolver ng computer, mula sa mga private address range na ibinibigay ng Docker sa mga container nito |

Dalawang bagay pa ang naka-lock down na maaaring inaasahan mong bukas:

- **Naka-off ang SSH** hanggang i-on mo ito via _Setup > Security > SSH > Allow Logins_, na nag-o-authorize ng iyong SSH key, nag-o-off ng mga password login, at saka lang binubuksan ang port 22 (rate limited laban sa brute force). Ino-off ulit ito ng _Stop Logins_ sa parehong menu.
- **Hindi makakapagbukas ang Docker ng mga port sa mundo nang hindi sinasadya.** Ginagamit ng Omarchy ang [ufw-docker](https://github.com/chaifeng/ufw-docker) setup para hindi ma-expose ang iyong mga container.

## Kung saan nagmumula ang iyong software

Bilang default, umaasa lang ang Omarchy sa mga package mula sa sariling core/extra/multilib repository ng Arch (sa Arch Linux ARM sa mga ARM machine) at sa sarili nitong Omarchy Package Repository. Maaari kang mag-install ng software mula sa AUR, pero hindi ginagawa iyon ng base install. Iilang optional install lang, tulad ng mga third-party browser, ang kumukuha mula sa AUR.

Ang distribution infrastructure ng Omarchy (ang mga ISO, ang mga Omarchy package, ang Arch mirror) ay naka-host sa CDN ng Cloudflare, sa likod ng DDoS protection nito, na nagpapanatili ritong available. Pirmado ang lahat, tingnan ang [signing keys](#signing-keys).

## Pagpapasa ng isang machine na nagamit mo na

Kung ibibigay mo ang iyong machine sa ibang tao, hindi mo kailangang i-reinstall ito. Patakbuhin ang _Remove > Factory Reset_ sa Omarchy menu, i-type ang `reset` para kumpirmahin, ilagay ang iyong drive encryption password kung hihingin, at mag-reboot.

Binubura nito ang bawat user account at lahat ng nasa `/home`, itinatapon ang lahat ng mga package at pagbabago sa system na ginawa mo simula ng installation, at nililinis ang identity ng machine: mga network connection, mga host key, at lahat. Ang babalik ay ang setup wizard mula sa unang boot, handa para sa bagong may-ari nito na ilagay ang sarili nilang pangalan at isang password, na nag-a-unlock din ng drive kung naka-encrypt ito.

Tatlong bagay na dapat malaman muna:

- Gumagana ito sa pamamagitan ng pagpapanumbalik ng baseline [snapshot](48-system-snapshots.md) na kinukuha ng installer, kaya available lang ito sa mga machine na na-install mula sa Omarchy ISO.
- Hindi isang secure erase ang factory reset. Sa isang hindi naka-encrypt na drive, binubura nito ang iyong mga file, at sa isang naka-encrypt, binabago nito ang password nang hindi muling ine-encrypt kung ano ang naroon. Kung sensitibo ang data, gamitin ang secure erase procedure ng manufacturer ng drive bago mag-reinstall at ipasa ang machine.
- Kung in-on mo ang Secure Boot, [patayin ito](#turn-off-secure-boot) bago ang reset. Ang isang machine na inilipat sa systemd-boot para sa Secure Boot ay babalik sa orihinal nitong bootloader, kaya ang susunod nitong may-ari ay magse-set up ng Secure Boot mula sa simula.

## Mga Signing Key

Bawat Omarchy ISO at package ay pirmado, kaya masusuri mo na ang na-download mo ay ang inilathala ng Omarchy. Ang public key para sa lahat ng ISO signature at Omarchy repo package ay `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([i-verify sa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Nilalaman din ito ng `omarchy/omarchy-keyring` package, at ito ang paraan kung paano makakarating sa iyong machine ang kahit anong pagbabago ng key sa hinaharap.

Mahahanap mo ang signature para sa kahit anong ISO release sa pagdagdag ng `.sig` sa URL nito, tulad ng `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Ang mga ISO ng China edition ay nagsisimula sa `omarchy-cn` sa halip, tulad ng `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Ginagawa ng Secure Boot na suriin ng iyong computer na pirmado ang bootloader (ang maliit na program na nagsisimula ng Omarchy) at ang kernel bago simulan ang mga ito, kaya walang na-tamper ang makaka-load sa boot. Hindi mo ito kailangan para sa pang-araw-araw na gamit, pero kailangan ito ng ilang laro, tulad ng [Fortnite](23-gaming.md#fortnite).

Gumagana ito sa karamihan ng mga Intel at AMD PC, at sa mga UEFI ARM64 machine na may TPM 2.0, ARM SMMU, at ang pirmadong ARM64 kernel (`linux-omarchy-efi-signed`, tulad ng mga sinusuportahang Snapdragon laptop). Hindi ito available sa mga Mac, sa Raspberry Pi, sa Steam Deck, o sa mga ARM machine na walang TPM 2.0 o UEFI Secure Boot key management.

Ang pinakamadaling paraan para i-set up ito ay _Setup > Security > Secure Boot_ sa Omarchy menu (`Super + Space`), na gumagabay sa iyo sa setup at muling bubukas pagkatapos ng bawat reboot. Kung wala roon ang menu item na iyon, hindi available ang Secure Boot sa install na ito. Ang mga hakbang sa ibaba ay ang parehong bagay na ginawa nang mano-mano. Sa mga MSI board, tingnan din ang firmware preset sa step 4 ng [I-on ang Secure Boot](#turn-on-secure-boot).

Maraming hakbang ang nangyayari sa iyong mga UEFI setting, ang firmware setup screen na dating tinatawag na BIOS. Ang `systemctl reboot --firmware-setup` ay dumidiretso sa pag-restart doon.

### Bago ka magsimula

Alamin kung ano ang isusuko mo:

- Hindi gumagana ang hibernation habang naka-on ang Secure Boot.
- May ilang mas lumang snapshot na hindi maibabalik.

Pagkatapos suriin ang bawat isa sa mga ito:

- **Windows na may BitLocker?** [I-suspend ang BitLocker](#windows-and-bitlocker) bago baguhin ang kahit ano sa iyong mga UEFI setting.
- **Up to date?** Patakbuhin ang `omarchy update` at mag-reboot kung hihingin nito.
- **Naka-on ba ang TPM 2.0 at IOMMU?** Sa iyong mga UEFI setting, i-on ang **TPM 2.0**, ang security chip sa iyong computer (madalas tinatawag na Intel PTT o AMD fTPM), at **IOMMU**, na naghihiwalay kung ano ang maaaring maabot ng mga device sa memory (Intel VT-d o AMD-Vi).
- **Maaari mo bang i-clear ang mga Secure Boot key?** Dapat payagan ka ng iyong mga UEFI setting. May ilang laptop, tulad ng maraming Razer Blade, na hindi, at hindi pa makakagamit ng Secure Boot.
- **Nasa Limine pa rin na may MBR disk?** Bago makalipat ang Omarchy sa systemd-boot para sa Secure Boot, dapat gumamit ng GPT ang disk na naglalaman ng iyong EFI system partition. Humihinto ang paglipat bago gumawa ng mga pagbabago kung makakita ito ng MBR (`dos`).
- **Aling bootloader?** Patakbuhin ang `omarchy boot backend`. Kung sinabi nitong `limine`, kailangan mong gamitin ang menu sa halip na ang mga hakbang sa ibaba, dahil inililipat muna nito ang iyong computer sa systemd-boot, ang bootloader na kailangan ng Secure Boot. Nangangailangan iyon ng dalawang reboot at hindi na maibabalik. Buburahin ng paglipat ang iyong mas lumang mga snapshot, at maaaring mawala ang Windows sa boot menu, kaya siguraduhing makakapagsimula ng Windows ang sariling boot menu ng iyong computer bago ka magsimula.

### I-on ang Secure Boot

1. Suriin kung handa na ang iyong computer.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kung wala itong ini-print, handa ka na. Kung nag-ulat ito ng isang problema, ayusin ito (tingnan ang [Troubleshooting](#troubleshooting)) at patakbuhin ulit ang check.

2. Kung na-set up mo na ang Omarchy Secure Boot at pinanatili ang mga key nito, o pinamamahalaan mo ang iyong mga key gamit ang `sbctl`, laktawan papunta sa step 3. Kung umaasa ka sa iba pang custom Secure Boot key, huminto rito at makipag-ugnayan sa sinumang namamahala ng mga key na iyon. Ang pag-clear sa mga ito ay maaaring pumigil sa isa pang operating system na mag-boot. Kung hindi, mag-reboot papunta sa iyong mga UEFI setting gamit ang `systemctl reboot --firmware-setup`, i-clear ang lahat ng Secure Boot key tulad ng ipinapakita sa table sa ibaba, pagkatapos ay i-save at lumabas.

3. Bumalik sa Omarchy, i-enroll ang mga Secure Boot key:

   ```bash
   sudo omarchy boot secure enable
   ```

   Sa Snapdragon X2 HP OmniBook Ultra 14, mag-reboot dumidiretso sa mga UEFI setting gamit ang `systemctl reboot --firmware-setup` at itakda ang **Secure Boot** sa **Enabled** bago mag-boot ng Omarchy. Sa unang boot kaagad pagkatapos ng **Clear All Secure Boot Keys**, maaaring burahin ng HP firmware nang isang beses ang mga bagong na-enroll na key (kahit direktang pumasok sa UEFI); kung ipinapakita pa rin ng UEFI ang **Platform Key: Not Enrolled**, lumabas nang hindi nagse-save, mag-enroll ulit nang isang beses pa, pagkatapos ay i-enable ang **Secure Boot** sa UEFI. Sa iba pang mga modelo, mag-reboot nang normal.

4. Karamihan ng mga computer ay kusang ino-on ang Secure Boot pagkatapos nito. Kung hindi ginagawa ng sa iyo, i-on ito sa iyong mga UEFI setting. Sa mga ASUS board, itakda rin ang **OS Type** sa **Windows UEFI Mode**.

   Sa mga MSI board, kung may **Secure Boot Preset** option ang iyong mga UEFI setting, siguraduhing nakatakda ito sa **Maximum Security**, kahit kusang nag-on ang Secure Boot. Gawin ito bago ipagpatuloy ang BitLocker kung sinuspinde mo ito. Maaaring payagan ng **Hardware/OS Compatibility** preset ang mga boot component na nabibigo sa mga signature check.

5. Suriin kung gumagana ito. Dapat sabihin ng bawat line na `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kung sinuspinde mo ang BitLocker, mag-boot sa Windows at [i-on ito ulit](#windows-and-bitlocker).

### Pag-clear ng mga Secure Boot key

Piliin ang option na nagki-clear ng **lahat** ng key. Huwag piliin ang **Restore Factory Keys**, **Reset All Keys**, o **Reset BIOS Defaults**. Nag-iiba ang mga pangalan ng menu sa pagitan ng mga modelo, kaya tingnan ang manual ng iyong computer kung hindi mo ito mahanap.

| Brand | Kung saan ito hahanapin |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: i-enable ang **Custom Mode**, pagkatapos **Delete All Keys**. Iwanang naka-on ang Custom Mode. Sa mga modelo na may InsydeH2O _Security_ menu (tulad ng XPS 13 DX13260), itakda ang **Secure Boot** sa **Enabled**, **Select Secure Mode** sa **Audit Mode**, pagkatapos sa ilalim ng _Expert Key Management_ i-enable ang **Custom Mode** at itakda ang **Delete all Keys** sa **YES**; tanggapin ang kahit anong confirmation code na ipinapakita sa reboot. Tingnan ang [Troubleshooting](#troubleshooting). Kung mananatiling itim ang screen sa startup pagkatapos sa isang desktop na may graphics card, isaksak ang monitor sa motherboard sa halip. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Sa ilang modelo, hindi nililinis ng **Reset to Setup Mode** ang lahat ng ito. |
| **ASUS** | _Boot > Secure Boot_: itakda ang **Secure Boot Mode** sa **Custom**, pagkatapos _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: itakda ang **Secure Boot Mode** sa **Custom**, patayin ang **Provision Factory Default Keys**, pagkatapos _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: itakda ang **Secure Boot Mode** sa **Custom**, pagkatapos _Key Management > Reset to Setup Mode_. Sumagot ng hindi kung aalukin itong **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: itakda ang **Secure Boot Mode** sa **Custom**, pagkatapos _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ sa OmniBook): **Clear All Secure Boot Keys**, pagkatapos kumpirmahin kapag nag-reboot ka. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Iwanang naka-on ang **Enforce Secure Boot**. |

### Windows at BitLocker

Ang BitLocker ay disk encryption ng Windows, at maaari nitong hingin ang recovery key nito kapag nagbago ang boot setup. Kaya kung gumagamit ka rin ng Windows na may BitLocker, i-suspend ito habang ise-set up mo ang Secure Boot. (Sapat na ang pag-suspend rito. Iba ang pag-install ng Omarchy katabi ng Windows: para roon, kailangang [ganap na patayin](04-dual-boot-install.md#bitlocker) ang BitLocker.)

Una, i-save ang iyong 48-digit recovery key sa isang lugar na iba sa computer na ito. Pagkatapos, bago baguhin ang kahit anong UEFI setting, magbukas ng isang terminal bilang administrator sa Windows at patakbuhin:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kapag handa ka nang i-on ulit ang BitLocker, simulan ang Windows mula sa sariling boot menu ng iyong computer at patakbuhin ito sa isang administrator terminal.

```powershell
manage-bde -protectors -enable C:
```

### Patayin ang Secure Boot

1. Kung gumagamit ka ng Windows na may BitLocker, [i-suspend ito](#windows-and-bitlocker) muna.
2. Mag-reboot papunta sa iyong mga UEFI setting gamit ang `systemctl reboot --firmware-setup` at itakda ang **Secure Boot** sa **Disabled**.
3. Bumalik sa Omarchy, patakbuhin:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kung sinuspinde mo ang BitLocker, mag-boot sa Windows at [i-on ito ulit](#windows-and-bitlocker).

### Troubleshooting

| Problema | Ayos |
|---|---|
| Binabanggit ng check ang mga DKMS module | Ang mga DKMS module ay mga driver na binuo mismo ng iyong computer, at hindi ma-load ng Secure Boot ang mga iyon. Alisin ang `-dkms` package na pinangalanan nito at ang natitirang folder nito sa `/var/lib/dkms`, o palitan ito ng pirmadong version ng Omarchy, tulad ng `linux-omarchy-nvidia-open` para sa `nvidia-open-dkms`. Para sa mga Xbox controller, patakbuhin ang `omarchy install gaming xbox-controllers`. Kailangan ng mga pirmadong driver na ang `linux-omarchy` ang iyong tanging kernel, at hindi pinipigilan sa mga update. |
| Nawawala ang TPM 2.0 | I-on ang **TPM 2.0** (Intel PTT o AMD fTPM) sa iyong mga UEFI setting. Kung may PCR bank setting, piliin ang **SHA-256**. |
| Hindi available ang IOMMU | I-on ang **Intel VT-d** o **AMD-Vi** sa iyong mga UEFI setting. |
| `iommu.passthrough=0 missing or overridden` | Patakbuhin ang `sudo omarchy boot rebuild` at mag-reboot. |
| Isang `immutable` key error habang nag-e-enroll | Maaaring isang key lang ang na-clear ng iyong firmware. Kung nagse-set up ka gamit ang mga bagong key, gamitin ang option na nagki-clear ng **lahat** ng Secure Boot key. |
| Patuloy na humihingi ang Setup na i-clear mo ang mga key, o **Audit Mode** lang ang inaalok ng UEFI | Sa apektadong Dell firmware, i-clear ang lahat ng Secure Boot key at piliin ang **Audit Mode** sa UEFI. Sa XPS 13 DX13260 InsydeH2O firmware (_Security_ tab), itakda ang **Secure Boot** sa **Enabled**, **Select Secure Mode** sa **Audit Mode**, pagkatapos sa ilalim ng _Expert Key Management_ itakda ang **Custom Mode** sa **Enabled** at **Delete all Keys** sa **YES**, at tanggapin ang confirmation code na ipinapakita sa reboot. Nananatiling naka-off ang pagpapatupad ng Secure Boot habang nasa Audit Mode ang firmware. Mag-boot ng Omarchy at buksan ang _Setup > Security > Secure Boot_. Piliin ang **Re-enroll Secure Boot keys** kung inaalok, pagkatapos kumpirmahin ang **Enable Secure Boot now?** at sundin ang mga tagubilin sa reboot ng wizard. |
| `SecureBoot=0` pagkatapos mag-reboot | I-on ang **Secure Boot** sa iyong mga UEFI setting. Sa mga ASUS board, itakda rin ang **OS Type** sa **Windows UEFI Mode**. |
| Isang `extra signature` error | May isa pang tool, tulad ng `sbctl sign`, na muling pumirma sa mga boot file ng Omarchy. Patakbuhin ang `sudo omarchy boot secure status` at gamitin ang `sudo sbctl remove-file <path>` para sa bawat path na nakalista sa `sbctl tracking` line. Kung pinangalanan ng error ang kernel, i-reinstall ito gamit ang `sudo pacman -S linux-omarchy`. Kung pinangalanan nito ang loader, patakbuhin ang `sudo pacman -S systemd-boot-omarchy-signed`. Pagkatapos patakbuhin ang `sudo omarchy boot rebuild`. Huwag gamitin ang `sbctl sign` sa mga file ng Omarchy. |
| Tumangging tumakbo ang factory reset o snapshot restore | [Patayin ang Secure Boot](#turn-off-secure-boot) muna. |
