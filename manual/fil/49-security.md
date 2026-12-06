# Seguridad

Sineseryoso nang husto ng Omarchy ang seguridad. Ginawa ito para maging isang operating system na magagamit mo para gumawa ng _Real Work_ sa _Real World_, kung saan hindi maaaring mauwi sa isang emergency sa seguridad ang pagkawala ng laptop. Agad-agad, wala ka nang kailangang i-set up:

- **Ine-encrypt ng kasalukuyang Omarchy ISO ang iyong system at mga file.** Gumagamit ito ng LUKS, ang karaniwang disk encryption sa Linux. Pinoprotektahan ng password ng disk mo ang iyong mga file kung mawala o manakaw ang computer mo. Maaaring na-set up ang mas lumang mga install nang walang encryption.
- **Naka-on ang firewall.** Hinaharangan ang lahat ng papasok na traffic maliban sa kaunting kailangan ng isang home network. Tingnan ang [ang firewall](#the-firewall).
- **Mabilis dumating ang mga security fix.** Ang Arch, ang distribution na pinagbatayan ng Omarchy, ay isang rolling distribution, kaya available ang isang fix para sa anumang vulnerability sa sandaling ma-package ito. Patakbuhin ang `omarchy update` at nasa iyo na ito.
- **Nanggagaling ang iyong software sa maikling listahan ng mga source.** Tingnan ang [saan nanggagaling ang iyong software](#where-your-software-comes-from).

Ang natitira sa kabanatang ito ay ang maaari mong baguhin: ang iyong mga password, kung kailan humihingi ang machine ng mga ito, paano ipapasa ang isang machine, at ang Secure Boot. Para sa fingerprint at FIDO2 login, tingnan ang [pagpapatunay gamit ang hardware](38-hardware-authentication.md).

## Pagpapalit ng iyong mga password

May dalawang password ang isang naka-encrypt na install: binubuksan ng isa ang drive sa boot, at ang isa naman ay para sa login at `sudo`. Ginagawa ng Setup na pareho sila, at sabay na binabago ng _Update > Password_ sa Omarchy menu (`Super + Space`) ang dalawa, kaya mananatili silang pareho. Hihingin nito ang kasalukuyang password ng drive, pagkatapos ang bago, babaguhin ang sa drive, at pagkatapos ay ise-set ang iyong login password para tumugma.

- Sa isang machine na walang drive encryption, binabago lang nito ang iyong login password.
- Kung maantala ang isang pagpapalit, patakbuhin ulit ang _Update > Password_. Hihingin nito ang password na nagbubukas sa drive ngayon, tatapusin ang pagpapalit, at ise-set ang iyong login password dito.
- Para palitan ang password ng isa pang naka-encrypt na drive, patakbuhin ang `omarchy drive password` sa isang terminal.

## Passwordless sudo

Minsan gusto mong tumigil ang `sudo` sa paghingi, kadalasan kapag may isang AI agent na gumagawa ng mahabang trabaho sa system para sa iyo. Itatanong ng _Setup > Security > Passwordless Sudo_ kung gaano katagal papayagan ang access: **15 minuto**, **1 Oras**, **1 Araw**, o **Permanente**. May lalabas na pulang warning icon sa tabi ng iba pang mga indicator sa top bar habang aktibo ang access. I-click ito o patakbuhin ulit ang command para i-off ang access. Maaari ka ring magbigay ng sarili mong bilang ng minuto (mula 1 hanggang 1440) gamit ang `omarchy sudo passwordless 30`, o gamitin ang `omarchy sudo passwordless permanent`.

Awtomatikong nag-e-expire ang timed access, kabilang na agad pagkatapos mag-resume mula sa isang suspend na lumampas sa deadline. Tinatapos ito nang maaga ng pag-restart ng computer. Nabubuhay ang permanent access sa mga reboot at mananatiling naka-enable hanggang i-disable mo ito.

Maaaring tapusin nang maaga ng isang Omarchy update ang timed access. At kung mag-ulat ang command ng isang authorization o cleanup error, ayusin ito bago subukan ulit: hindi nangangahulugan ang isang error na naka-off ang passwordless access.

Maging malinaw ang mata tungkol dito: habang naka-on ito, anumang tumatakbo bilang iyong user ay maaaring gumawa ng kahit ano bilang root nang hindi tinatanong. Iyon ang buong punto, at iyon din ang buong panganib.

## Passwordless login

Ang ilang machine ay kailangang magsimula nang walang tao roon para i-type ang password ng disk: isang remote machine, isang home server, o isa na ipinasa mo sa isang agent. Naglalagay ang _Setup > Security > Passwordless Login_ ng isang key na nagbubukas sa disk sa boot image, kaya direktang nagbu-boot ang machine sa iyong desktop, para sa **Susunod na boot**, sa **Susunod na 3 boot**, o **Palagi**. Titigil din ang paggising mula sa sleep sa paghingi ng iyong password. Patakbuhin ito ulit para i-off ito, na nag-aalis ng key mula sa disk.

Habang naka-on ito, hindi na pinoprotektahan ng encryption ang machine laban sa sinumang kumuha nito: kasama nito ang key sa paglalakbay. I-on lang ito hangga't kailangan mo ito. (Para sa mga hands-off install ng ganitong mga machine, tingnan ang [mga unattended install](06-unattended-installs.md).)

## SSH agent

Kung may passphrase ang iyong SSH key, hihingin ito sa iyo tuwing mag-`ssh` o mag-`git push` ka. Hinahawakan ng isang SSH agent ang naka-unlock na key para sa iyo, kaya isang beses mo lang iti-type ang passphrase. Hindi nagpapatakbo ang Omarchy ng isa agad-agad, pero isang hakbang lang para i-on ito:

1. Piliin ang _Setup > Security > SSH Agent_ sa Omarchy menu.
2. Mag-log out at mag-log in ulit, para malaman ito ng bawat app.

Sa unang beses na gumamit ka ng isang key na may passphrase, hihingin ito ng isang dialog, na may opsyong tandaan ito sa iyong keyring para hindi ka na tanungin ulit.

Para i-off ito, piliin ang _Remove > Services > SSH Agent_, at mag-log out at mag-log in ulit.

Kung gumagamit ka ng 1Password para sa iyong mga SSH key, hindi mo kailangan ito. May sariling agent ang 1Password.

## Ang firewall

Naka-on ang firewall bilang default at hinaharangan ang lahat ng papasok na traffic, na may ilang eksepsiyon:

| Pinapayagang pumasok | Bakit |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) file sharing |
| Multicast DNS (port 5353) | Hinahayaan ang mga printer at iba pang device sa iyong network na mahanap ang isa't isa. Inaanunsyo rin nito roon ang pangalan ng iyong computer. |
| Ping, DHCP, at UPnP discovery | Ang mga karaniwang allowance ng UFW, kabilang ang pagkuha ng address mula sa iyong router |
| Mga DNS query mula sa mga Docker container | Tinatanggap lang sa Docker bridge address (172.17.0.1), ang sariling resolver ng computer, mula sa mga private address range na ibinibigay ng Docker sa mga container nito |

Dalawa pang bagay ang naka-lock down na maaaring inaasahan mong bukas:

- **Naka-off ang SSH** hanggang i-on mo ito sa pamamagitan ng _Setup > Security > SSHD_, na nag-o-authorize sa iyong SSH key, nag-o-off ng mga password login, at saka lang binubuksan ang port 22 (rate limited laban sa brute force).
- **Hindi maaaring magbukas ang Docker ng mga port sa mundo nang hindi sinasadya.** Ginagamit ng Omarchy ang [ufw-docker](https://github.com/chaifeng/ufw-docker) setup para hindi ma-expose ang iyong mga container.

## Saan nanggagaling ang iyong software

Bilang default, umaasa lang ang Omarchy sa mga package mula sa sariling core/extra/multilib repository ng Arch (sa Arch Linux ARM sa mga ARM machine) at sa sarili nitong Omarchy Package Repository. Maaari kang mag-install ng software mula sa AUR, pero hindi ginagawa iyon ng base install. Ilang opsyonal na install lang, tulad ng mga third-party browser, ang kumukuha mula sa AUR.

Naka-host ang distribution infrastructure ng Omarchy (ang mga ISO, ang mga Omarchy package, ang Arch mirror) sa CDN ng Cloudflare, sa likod ng DDoS protection nito, na nagpapanatili rito na available. Pirmado ang lahat, tingnan ang [mga signing key](#signing-keys).

## Pagpapasa ng machine na nagamit mo na

Kung ipapasa mo ang iyong machine sa iba, hindi mo kailangang i-reinstall ito. Patakbuhin ang _Remove > Factory Reset_ sa Omarchy menu, i-type ang `reset` para kumpirmahin, ilagay ang iyong drive encryption password kung hingin, at mag-reboot.

Binubura niyon ang bawat user account at lahat ng nasa `/home`, itinatapon ang lahat ng package at pagbabago sa system na ginawa mo mula noong installation, at nililinis ang identity ng machine: mga network connection, host key, at lahat. Ang babalik ay ang setup wizard mula sa unang boot, handa para sa bagong may-ari nito na ilagay ang sarili nilang pangalan at isang password, na nagbubukas din sa drive kung naka-encrypt ito.

Tatlong bagay na dapat malaman muna:

- Gumagana ito sa pamamagitan ng pag-restore ng baseline [snapshot](48-system-snapshots.md) na kinukuha ng installer, kaya available lang ito sa mga machine na na-install mula sa Omarchy ISO.
- Hindi isang secure erase ang factory reset. Sa isang hindi naka-encrypt na drive, binubura nito ang iyong mga file, at sa isang naka-encrypt, binabago nito ang password nang hindi muling ine-encrypt ang naroon. Kung sensitibo ang data, gamitin ang secure erase procedure ng manufacturer ng drive bago mag-reinstall at ipasa ang machine.
- Kung in-on mo ang Secure Boot, [i-off ito](#turn-off-secure-boot) bago ang reset. Ang isang machine na inilipat sa systemd-boot para sa Secure Boot ay babalik sa orihinal nitong bootloader, kaya ise-set up ng susunod nitong may-ari ang Secure Boot mula sa simula.

## Mga Signing Key

Pirmado ang bawat Omarchy ISO at package, kaya maaari mong suriin na ang na-download mo ay ang inilathala ng Omarchy. Ang public key para sa lahat ng ISO signature at Omarchy repo package ay `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([i-verify sa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Nilalaman din ito ng `omarchy/omarchy-keyring` package, at ito ang paraan kung paano makakarating sa iyong machine ang anumang pagbabago ng key sa hinaharap.

Mahahanap mo ang signature para sa anumang ISO release sa pamamagitan ng pagdaragdag ng `.sig` sa URL nito, tulad ng `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Nagsisimula ang mga ISO ng China edition sa `omarchy-cn` sa halip, tulad ng `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Pinapasuri ng Secure Boot sa iyong computer na pirmado ang bootloader (ang maliit na program na nagsisimula ng Omarchy) at ang kernel bago nito simulan ang mga ito, kaya walang na-tamper na maaaring mag-load sa boot. Hindi mo ito kailangan para sa pang-araw-araw na paggamit, pero kailangan ito ng ilang laro, tulad ng [Fortnite](23-gaming.md#fortnite).

Gumagana ito sa karamihan ng Intel at AMD PC, at sa mga UEFI ARM64 machine na may TPM 2.0, ARM SMMU, at ang pirmadong ARM64 kernel (`linux-omarchy-efi-signed`, tulad ng mga sinusuportahang Snapdragon laptop). Hindi ito available sa mga Mac, sa Raspberry Pi, sa Steam Deck, sa HP ZBook Ultra G3a 16, o sa mga ARM machine na walang TPM 2.0 o UEFI Secure Boot key management. Kailangan ng ZBook ng isang sleep workaround na sumasalungat sa Secure Boot.

Ang pinakamadaling paraan para i-set up ito ay ang _Setup > Security > Secure Boot_ sa Omarchy menu (`Super + Space`), na gagabay sa iyo sa lahat ng nasa ibaba at muling bubukas pagkatapos ng bawat reboot. Kung wala roon ang menu item na iyon, hindi available ang Secure Boot sa install na ito. Ang mga hakbang sa ibaba ay ang parehong bagay na ginawa nang manu-mano.

Ilang hakbang ang nangyayari sa iyong mga UEFI setting, ang firmware setup screen na dating tinatawag na BIOS. Direktang nagre-restart ang `systemctl reboot --firmware-setup` papunta rito.

### Bago ka magsimula

Alamin kung ano ang isusuko mo:

- Hindi gumagana ang hibernation habang naka-on ang Secure Boot.
- Hindi maibabalik ang ilang mas lumang snapshot.

Pagkatapos suriin ang bawat isa sa mga ito:

- **Windows na may BitLocker?** [Isuspinde ang BitLocker](#windows-and-bitlocker) bago baguhin ang anumang bagay sa iyong mga UEFI setting.
- **Napapanahon?** Patakbuhin ang `omarchy update` at mag-reboot kung hihingin nito.
- **Naka-on ba ang TPM 2.0 at IOMMU?** Sa iyong mga UEFI setting, i-on ang **TPM 2.0**, ang security chip sa iyong computer (madalas tinatawag na Intel PTT o AMD fTPM), at ang **IOMMU**, na naglalagay ng harang sa kung ano ang maaaring maabot ng mga device sa memory (Intel VT-d o AMD-Vi).
- **Maaari mo bang i-clear ang mga Secure Boot key?** Kailangang pahintulutan ka ng iyong mga UEFI setting. Ang ilang laptop, tulad ng maraming Razer Blade, ay hindi, at hindi pa makakagamit ng Secure Boot.
- **Aling bootloader?** Patakbuhin ang `omarchy boot backend`. Kung sasabihin nitong `limine`, kailangan mong gamitin ang menu sa halip na mga hakbang sa ibaba, dahil inililipat muna nito ang iyong computer sa systemd-boot, ang bootloader na kailangan ng Secure Boot. Tumatagal iyon ng dalawang reboot at hindi maaaring i-undo. Binubura ng paglipat ang iyong mas lumang mga snapshot, at maaaring mawala ang Windows sa boot menu, kaya tiyaking makakapagsimula ng Windows ang sariling boot menu ng iyong computer bago ka magsimula.

### I-on ang Secure Boot

1. Suriin kung handa na ang iyong computer.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kung wala itong i-print, handa ka na. Kung mag-ulat ito ng problema, ayusin ito (tingnan ang [Pag-troubleshoot](#troubleshooting)) at patakbuhin ulit ang check.

2. Kung na-set up mo na ang Omarchy Secure Boot at itinago ang mga key nito, o pinamamahalaan mo ang iyong mga key gamit ang `sbctl`, lumaktaw sa hakbang 3. Kung umaasa ka sa iba pang custom Secure Boot key, huminto rito at sumangguni sa sinumang namamahala sa mga key na iyon. Maaaring pigilan ng pag-clear sa mga ito ang isa pang operating system sa pag-boot. Kung hindi, mag-reboot papunta sa iyong mga UEFI setting gamit ang `systemctl reboot --firmware-setup`, i-clear ang lahat ng Secure Boot key gaya ng ipinapakita sa talahanayan sa ibaba, pagkatapos ay i-save at lumabas.

3. Bumalik sa Omarchy, i-enroll ang mga Secure Boot key:

   ```bash
   sudo omarchy boot secure enable
   ```

   Sa Snapdragon X2 HP OmniBook Ultra 14, direktang mag-reboot papunta sa mga UEFI setting gamit ang `systemctl reboot --firmware-setup` at i-set ang **Secure Boot** sa **Enabled** bago i-boot ang Omarchy. Sa unang boot agad pagkatapos ng **Clear All Secure Boot Keys**, maaaring burahin minsan ng HP firmware ang mga bagong na-enroll na key (kahit direktang pumasok sa UEFI); kung ipinapakita pa rin ng UEFI ang **Platform Key: Not Enrolled**, lumabas nang hindi nagse-save, mag-enroll ulit nang isa pang beses, pagkatapos ay i-enable ang **Secure Boot** sa UEFI. Sa iba pang modelo, mag-reboot nang normal.

4. Karamihan sa mga computer ay kusang nag-o-on ng Secure Boot pagkatapos nito. Kung hindi ganoon ang sa iyo, i-on ito sa iyong mga UEFI setting. Sa mga ASUS board, i-set din ang **OS Type** sa **Windows UEFI Mode**.

5. Suriin na gumagana ito. Dapat sabihin ng bawat linya ang `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kung sinuspinde mo ang BitLocker, mag-boot sa Windows at [i-on ito ulit](#windows-and-bitlocker).

### Pag-clear ng mga Secure Boot key

Piliin ang opsyong nagki-clear ng **lahat** ng key. Huwag piliin ang **Restore Factory Keys**, **Reset All Keys**, o **Reset BIOS Defaults**. Nag-iiba ang mga pangalan ng menu sa pagitan ng mga modelo, kaya tingnan ang manual ng iyong computer kung hindi mo ito mahanap.

| Brand | Saan ito mahahanap |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: i-enable ang **Custom Mode**, pagkatapos ang **Delete All Keys**. Iwanang naka-on ang Custom Mode. Kung mananatiling itim ang screen sa startup pagkatapos sa isang desktop na may graphics card, isaksak ang monitor sa motherboard sa halip. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Sa ilang modelo, hindi nililinis ng **Reset to Setup Mode** ang lahat ng ito. |
| **ASUS** | _Boot > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, pagkatapos _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, i-off ang **Provision Factory Default Keys**, pagkatapos _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, pagkatapos _Key Management > Reset to Setup Mode_. Sagutin ng hindi kung mag-alok itong **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, pagkatapos _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ sa OmniBook): **Clear All Secure Boot Keys**, pagkatapos kumpirmahin kapag nag-reboot ka. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Iwanang naka-on ang **Enforce Secure Boot**. |

### Windows at BitLocker

Ang BitLocker ay ang disk encryption ng Windows, at maaari nitong hingin ang recovery key nito kapag nagbago ang boot setup. Kaya kung gumagamit ka rin ng Windows na may BitLocker, isuspinde ito habang ise-set up mo ang Secure Boot. (Sapat na ang pagsuspinde rito. Iba ang pag-install ng Omarchy sa tabi ng Windows: para roon, kailangang [ganap na i-off](04-dual-boot-install.md#bitlocker) ang BitLocker.)

Una, i-save ang iyong 48-digit na recovery key sa isang lugar na iba sa computer na ito. Pagkatapos, bago baguhin ang anumang UEFI setting, magbukas ng terminal bilang administrator sa Windows at patakbuhin:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kapag handa ka nang i-on ulit ang BitLocker, simulan ang Windows mula sa sariling boot menu ng iyong computer at patakbuhin ito sa isang administrator terminal.

```powershell
manage-bde -protectors -enable C:
```

### I-off ang Secure Boot

1. Kung gumagamit ka ng Windows na may BitLocker, [isuspinde ito](#windows-and-bitlocker) muna.
2. Mag-reboot papunta sa iyong mga UEFI setting gamit ang `systemctl reboot --firmware-setup` at i-set ang **Secure Boot** sa **Disabled**.
3. Bumalik sa Omarchy, patakbuhin:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kung sinuspinde mo ang BitLocker, mag-boot sa Windows at [i-on ito ulit](#windows-and-bitlocker).

### Pag-troubleshoot

| Problema | Ayos |
|---|---|
| Binabanggit ng check ang mga DKMS module | Ang mga DKMS module ay mga driver na binuo mismo ng iyong computer, at hindi mai-load ng Secure Boot ang mga iyon. Alisin ang `-dkms` package na pinapangalanan nito at ang natirang folder nito sa `/var/lib/dkms`, o palitan ito ng pirmadong bersyon ng Omarchy, tulad ng `linux-omarchy-nvidia-open` para sa `nvidia-open-dkms`. Para sa mga Xbox controller, patakbuhin ang `omarchy install gaming xbox-controllers`. Kailangan ng mga pirmadong driver na ang `linux-omarchy` ang iyong tanging kernel, at hindi pinipigilan sa mga update. |
| Nawawala ang TPM 2.0 | I-on ang **TPM 2.0** (Intel PTT o AMD fTPM) sa iyong mga UEFI setting. Kung may PCR bank setting, piliin ang **SHA-256**. |
| Hindi available ang IOMMU | I-on ang **Intel VT-d** o **AMD-Vi** sa iyong mga UEFI setting. |
| `iommu.passthrough=0 missing or overridden` | Patakbuhin ang `sudo omarchy boot rebuild` at mag-reboot. |
| Isang `immutable` key error habang nag-e-enroll | Maaaring isang key lang ang na-clear ng iyong firmware. Kung nagse-set up ka gamit ang mga bagong key, gamitin ang opsyong nagki-clear ng **lahat** ng Secure Boot key. |
| `SecureBoot=0` pagkatapos mag-reboot | I-on ang **Secure Boot** sa iyong mga UEFI setting. Sa mga ASUS board, i-set din ang **OS Type** sa **Windows UEFI Mode**. |
| Isang `extra signature` error | Muling pinirmahan ng isa pang tool, tulad ng `sbctl sign`, ang mga boot file ng Omarchy. Patakbuhin ang `sudo omarchy boot secure status` at gamitin ang `sudo sbctl remove-file <path>` para sa bawat path na nakalista sa `sbctl tracking` line. Kung pinapangalanan ng error ang kernel, i-reinstall ito gamit ang `sudo pacman -S linux-omarchy`. Kung pinapangalanan nito ang loader, patakbuhin ang `sudo pacman -S systemd-boot-omarchy-signed`. Pagkatapos patakbuhin ang `sudo omarchy boot rebuild`. Huwag gamitin ang `sbctl sign` sa mga file ng Omarchy. |
| Tumangging tumakbo ang factory reset o snapshot restore | [I-off ang Secure Boot](#turn-off-secure-boot) muna. |
