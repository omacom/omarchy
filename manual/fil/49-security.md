# Seguridad

Sineseryoso nang husto ng Omarchy ang seguridad. Ito ay ginawa bilang isang operating system na magagamit mo para gumawa ng _Tunay na Trabaho_ sa _Tunay na Mundo_, kung saan ang pagkawala ng laptop ay hindi mauuwi sa isang emergency sa seguridad. Gana na agad, wala ka nang kailangang i-setup:

- **Ine-encrypt ng kasalukuyang Omarchy ISO ang iyong system at mga file.** Ginagamit nito ang LUKS, ang karaniwang disk encryption sa Linux. Pinoprotektahan ng password ng iyong disk ang iyong mga file kung mawala o manakaw ang iyong computer. Maaaring na-setup ang mga mas lumang install nang walang encryption.
- **Naka-on ang firewall.** Hinaharang ang lahat ng papasok na traffic maliban sa kaunting kailangan ng isang home network. Tingnan ang [ang firewall](#the-firewall).
- **Mabilis dumating ang mga security fix.** Ang Arch, ang distribution na pinagbatayan ng Omarchy, ay isang rolling distribution, kaya available ang fix para sa anumang vulnerability sa sandaling ma-package ito. Patakbuhin ang `omarchy update` at nasa iyo na ito.
- **Galing ang iyong software sa maikling listahan ng mga source.** Tingnan ang [kung saan galing ang iyong software](#where-your-software-comes-from).

Ang natitira sa kabanatang ito ay ang mga maaari mong baguhin: ang iyong mga password, kung kailan hihingin ng machine ang mga ito, kung paano ipasa ang isang machine, at ang Secure Boot. Para sa fingerprint at FIDO2 login, tingnan ang [hardware authentication](38-hardware-authentication.md).

## Pagpalit ng iyong mga password

May dalawang password ang isang encrypted na install: ang isa ay nag-a-unlock ng drive sa boot, ang isa ay para sa login at `sudo`. Ginagawa ng setup na pareho ang mga ito, at sabay na pinapalitan ng _Update > Password_ sa Omarchy menu (`Super + Space`) ang dalawa, kaya mananatiling pareho ang mga ito. Hihingin nito ang kasalukuyang password ng drive, pagkatapos ang bago, papalitan ang sa drive, at pagkatapos ay ise-set ang iyong login password para tumugma.

- Sa machine na walang drive encryption, ang login password mo lang ang papalitan nito.
- Kung maantala ang isang pagpapalit, patakbuhin ulit ang _Update > Password_. Hihingin nito ang password na nag-a-unlock ng drive ngayon, tatapusin ang pagpapalit, at ise-set ang iyong login password dito.
- Para palitan ang password ng isa pang encrypted na drive, patakbuhin ang `omarchy drive password` sa isang terminal.

## Sudo nang walang password

Minsan gusto mong tumigil na ang `sudo` sa pagtatanong, kadalasan kapag may AI agent na gumagawa ng mahabang system work para sa iyo. Itatanong ng _Setup > Security > Passwordless Sudo_ kung gaano katagal papayagan ang access: **15 minutes**, **1 Hour**, **1 Day**, o **Permanently**. May lalabas na pulang warning icon sa tabi ng iba pang indicator sa top bar habang aktibo ang access. I-click ito o patakbuhin ulit ang command para i-off ang access. Maaari ka ring magpasa ng sarili mong bilang ng minuto (mula 1 hanggang 1440) gamit ang `omarchy security passwordless sudo 30`, o gamitin ang `omarchy security passwordless sudo permanent`.

Awtomatikong mag-e-expire ang timed access, kabilang ang agad pagkatapos mag-resume mula sa isang suspend na lumampas sa deadline. Tinatapos ito nang maaga ng pag-restart ng computer. Nabubuhay ang permanent access sa mga reboot at mananatiling naka-enable hanggang i-disable mo ito.

Maaaring tapusin nang maaga ng isang Omarchy update ang timed access. At kung mag-report ang command ng authorization o cleanup error, resolbahin ito bago subukan ulit: hindi ibig sabihin ng error na naka-off ang passwordless access.

Maging malinaw ang mata dito: habang naka-on ito, anumang tumatakbo bilang iyong user ay maaaring gumawa ng kahit ano bilang root nang hindi tinatanong. Iyon ang buong punto, at iyon din ang buong panganib.

## Login nang walang password

Kailangang magsimula ang ilang machine nang walang sinumang naroon para mag-type ng disk password: isang remote machine, isang home server, o isa na ibinigay mo sa isang agent. Naglalagay ang _Setup > Security > Passwordless Login_ ng key na nag-a-unlock ng disk sa boot image, kaya dumidiretso ang machine sa boot hanggang sa iyong desktop, para sa **Next boot**, sa **Next 3 boots**, o **Always**. Titigil na rin sa paghingi ng iyong password ang paggising mula sa sleep. Patakbuhin ito ulit para i-off ito, na magtatanggal ng key mula sa disk.

Habang naka-on ito, hindi na pinoprotektahan ng encryption ang machine laban sa sinumang kumuha nito: kasama nitong naglalakbay ang key. I-on lang ito hangga't kailangan mo ito. (Para sa hands-off na install ng mga ganoong machine, tingnan ang [unattended installs](06-unattended-installs.md).)

## SSH agent

Kung may passphrase ang iyong SSH key, hihingin ito sa iyo tuwing mag-`ssh` o mag-`git push` ka. Hinahawakan ng SSH agent ang naka-unlock na key para sa iyo, kaya isang beses mo lang iti-type ang passphrase. Hindi nagpapatakbo ang Omarchy ng isa nang gana na agad, pero isang hakbang lang para i-on ito:

1. Piliin ang _Setup > Security > SSH Agent_ sa Omarchy menu.
2. Mag-log out at mag-log in ulit, para malaman ito ng bawat app.

Sa unang beses na gumamit ka ng key na may passphrase, hihingin ito ng isang dialog, na may opsyon na tandaan ito sa iyong keyring para hindi ka na tanungin ulit.

Para i-off ito, piliin ang _Remove > Services > SSH Agent_, at mag-log out at mag-log in ulit.

Kung ginagamit mo ang 1Password para sa iyong mga SSH key, hindi mo ito kailangan. May sarili nitong agent ang 1Password.

## Ang firewall

Naka-on ang firewall bilang default at hinaharang nito ang lahat ng papasok na traffic, na may ilang exception:

| Pinapayagang pumasok | Bakit |
| --- | --- |
| Port 53317 | Pagbabahagi ng file ng [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Hinahayaan nitong makita ng mga printer at iba pang device sa iyong network ang isa't isa. Inaanunsyo rin nito ang pangalan ng iyong computer doon. |
| Ping, DHCP, at UPnP discovery | Mga karaniwang allowance ng UFW, kabilang ang pagkuha ng address mula sa iyong router |
| Mga DNS query mula sa mga Docker container | Tinatanggap lang sa Docker bridge address (172.17.0.1), ang sariling resolver ng computer, mula sa mga private address range na ibinibigay ng Docker sa mga container nito |

Dalawa pang bagay ang naka-lock down na maaaring inaasahan mong bukas:

- **Naka-off ang SSH** hanggang i-on mo ito sa pamamagitan ng _Setup > Security > SSHD_, na nag-o-authorize ng iyong SSH key, nag-o-off ng mga password login, at saka pa lang binubuksan ang port 22 (rate limited laban sa brute force).
- **Hindi aksidenteng makapagbubukas ang Docker ng mga port sa mundo.** Ginagamit ng Omarchy ang [ufw-docker](https://github.com/chaifeng/ufw-docker) setup para hindi ma-expose ang iyong mga container.

## Kung saan galing ang iyong software

Bilang default, umaasa lang ang Omarchy sa mga package mula sa sariling core/extra/multilib repository ng Arch (sa Arch Linux ARM sa mga ARM machine) at sa sarili nitong Omarchy Package Repository. Maaari kang mag-install ng software mula sa AUR, pero hindi ito ginagawa ng base install. Ilang optional install lang, tulad ng mga third-party browser, ang kumukuha mula sa AUR.

Naka-host ang distribution infrastructure ng Omarchy (ang mga ISO, ang mga Omarchy package, ang Arch mirror) sa CDN ng Cloudflare, sa likod ng DDoS protection nito, na pinapanatili itong available. Naka-sign ang lahat, tingnan ang [signing keys](#signing-keys).

## Pagpasa ng machine na nagamit mo na

Kung ibibigay mo ang iyong machine sa iba, hindi mo na ito kailangang i-reinstall. Patakbuhin ang _Remove > Factory Reset_ sa Omarchy menu, i-type ang `reset` para kumpirmahin, ilagay ang iyong drive encryption password kung hingin, at mag-reboot.

Binubura nito ang bawat user account at lahat ng nasa `/home`, itinatapon ang lahat ng package at system change na ginawa mo mula noong installation, at nililinis ang identity ng machine: mga network connection, host key, at lahat. Ang babalik ay ang setup wizard mula sa unang boot, handa para ilagay ng bagong may-ari nito ang sarili nilang pangalan at isang password, na nag-a-unlock din ng drive kung encrypted ito.

Tatlong bagay na dapat malaman muna:

- Gumagana ito sa pamamagitan ng pagpapanumbalik ng baseline [snapshot](48-system-snapshots.md) na kinukuha ng installer, kaya available lang ito sa mga machine na na-install mula sa Omarchy ISO.
- Hindi secure erase ang factory reset. Sa isang unencrypted drive, binubura nito ang iyong mga file, at sa isang encrypted, pinapalitan nito ang password nang hindi nire-re-encrypt ang naroon. Kung sensitibo ang data, gamitin ang secure erase procedure ng manufacturer ng drive bago mag-reinstall at ipasa ang machine.
- Kung in-on mo ang Secure Boot, [i-off ito](#turn-off-secure-boot) bago ang reset. Babalik sa orihinal nitong bootloader ang isang machine na inilipat sa systemd-boot para sa Secure Boot, kaya ise-setup ng susunod nitong may-ari ang Secure Boot mula sa simula.

## Mga Signing Key

Naka-sign ang bawat Omarchy ISO at package, kaya maaari mong suriin na ang na-download mo ay ang inilathala ng Omarchy. Ang public key para sa lahat ng ISO signature at Omarchy repo package ay `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([i-verify sa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Nilalaman din ito ng `omarchy/omarchy-keyring` package, at ito ang paraan kung paano makakarating sa iyong machine ang anumang pagbabago ng key sa hinaharap.

Mahahanap mo ang signature para sa anumang ISO release sa pamamagitan ng pagdagdag ng `.sig` sa URL nito, tulad ng `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Ang mga ISO ng China edition ay nagsisimula sa `omarchy-cn` sa halip, tulad ng `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Pinapasuri ng Secure Boot sa iyong computer na naka-sign ang bootloader (ang maliit na program na nagpapatakbo ng Omarchy) at ang kernel bago patakbuhin ang mga ito, kaya walang na-tamper na makakapag-load sa boot. Hindi mo ito kailangan para sa pang-araw-araw na paggamit, pero kailangan ito ng ilang laro, tulad ng [Fortnite](23-gaming.md#fortnite).

Gumagana ito sa karamihan ng Intel at AMD PC, at sa mga UEFI ARM64 machine na may TPM 2.0, ARM SMMU, at ang naka-sign na ARM64 kernel (`linux-omarchy-efi-signed`, tulad ng mga sinusuportahang Snapdragon laptop). Hindi ito available sa mga Mac, sa Raspberry Pi, sa Steam Deck, sa HP ZBook Ultra G3a 16, o sa mga ARM machine na walang TPM 2.0 o UEFI Secure Boot key management. Kailangan ng ZBook ng sleep workaround na sumasalungat sa Secure Boot.

Ang pinakamadaling paraan para i-setup ito ay ang _Setup > Security > Secure Boot_ sa Omarchy menu (`Super + Space`), na gagabay sa iyo sa lahat ng nasa ibaba at muling bubukas pagkatapos ng bawat reboot. Kung wala ang menu item na iyon, hindi available ang Secure Boot sa install na ito. Ang mga hakbang sa ibaba ay ang parehong bagay na ginawa nang manu-mano.

Ilang hakbang ang nangyayari sa iyong mga UEFI setting, ang firmware setup screen na dating tinatawag na BIOS. Dumidiretso ang `systemctl reboot --firmware-setup` sa pag-restart papasok dito.

### Bago ka magsimula

Alamin kung ano ang isusuko mo:

- Hindi gumagana ang hibernation habang naka-on ang Secure Boot.
- Hindi maibabalik ang ilang mas lumang snapshot.

Pagkatapos ay suriin ang bawat isa sa mga ito:

- **Windows na may BitLocker?** [I-suspend ang BitLocker](#windows-and-bitlocker) bago baguhin ang anumang bagay sa iyong mga UEFI setting.
- **Up to date?** Patakbuhin ang `omarchy update` at mag-reboot kung hilingin nito sa iyo.
- **Naka-on ang TPM 2.0 at IOMMU?** Sa iyong mga UEFI setting, i-on ang **TPM 2.0**, ang security chip sa iyong computer (madalas tinatawag na Intel PTT o AMD fTPM), at **IOMMU**, na naghihiwalay sa kung ano ang maaabot ng mga device sa memory (Intel VT-d o AMD-Vi).
- **Maaari mo bang i-clear ang mga Secure Boot key?** Kailangang payagan ka ng iyong mga UEFI setting. Ang ilang laptop, tulad ng maraming Razer Blade, ay hindi, at hindi pa makakagamit ng Secure Boot.
- **Aling bootloader?** Patakbuhin ang `omarchy boot backend`. Kung sabihin nitong `limine`, kailangan mong gamitin ang menu sa halip na ang mga hakbang sa ibaba, dahil inililipat muna nito ang iyong computer sa systemd-boot, ang bootloader na kailangan ng Secure Boot. Tumatagal iyon ng dalawang reboot at hindi na maaaring i-undo. Binubura ng paglipat ang iyong mga mas lumang snapshot, at maaaring mawala ang Windows sa boot menu, kaya tiyaking makakapagsimula ng Windows ang sariling boot menu ng iyong computer bago ka magsimula.

### I-on ang Secure Boot

1. Suriin kung handa na ang iyong computer.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kung wala itong ilimbag, handa ka na. Kung mag-report ito ng problema, ayusin ito (tingnan ang [Troubleshooting](#troubleshooting)) at patakbuhin ulit ang check.

2. Kung na-setup mo na ang Omarchy Secure Boot at itinago ang mga key nito, o pinamamahalaan mo ang iyong mga key gamit ang `sbctl`, lumaktaw sa hakbang 3. Kung umaasa ka sa iba pang custom Secure Boot key, huminto dito at makipag-ugnayan sa sinumang namamahala sa mga key na iyon. Maaaring pigilan ng pag-clear sa mga ito ang isa pang operating system sa pag-boot. Kung hindi, mag-reboot papasok sa iyong mga UEFI setting gamit ang `systemctl reboot --firmware-setup`, i-clear ang lahat ng Secure Boot key tulad ng ipinapakita sa talahanayan sa ibaba, pagkatapos ay mag-save at lumabas.

3. Pagbalik sa Omarchy, i-enroll ang mga Secure Boot key:

   ```bash
   sudo omarchy boot secure enable
   ```

   Sa Snapdragon X2 HP OmniBook Ultra 14, mag-reboot nang diretso papasok sa mga UEFI setting gamit ang `systemctl reboot --firmware-setup` at i-set ang **Secure Boot** sa **Enabled** bago mag-boot ng Omarchy. Sa unang boot agad pagkatapos ng **Clear All Secure Boot Keys**, maaaring burahin ng HP firmware nang isang beses ang mga bagong na-enroll na key (kahit direktang pumasok sa UEFI); kung ipinapakita pa rin ng UEFI ang **Platform Key: Not Enrolled**, lumabas nang hindi nagse-save, mag-enroll ulit nang isang beses pa, pagkatapos ay i-enable ang **Secure Boot** sa UEFI. Sa iba pang modelo, mag-reboot nang normal.

4. Karamihan ng computer ay kusang nag-o-on ng Secure Boot pagkatapos nito. Kung hindi ganoon ang sa iyo, i-on ito sa iyong mga UEFI setting. Sa mga ASUS board, i-set din ang **OS Type** sa **Windows UEFI Mode**.

5. Suriin na gumagana ito. Dapat sabihin ng bawat linya na `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kung isinuspend mo ang BitLocker, mag-boot sa Windows at [i-on itong muli](#windows-and-bitlocker).

### Pag-clear ng mga Secure Boot key

Piliin ang opsyon na nagki-clear ng **lahat** ng key. Huwag piliin ang **Restore Factory Keys**, **Reset All Keys**, o **Reset BIOS Defaults**. Nag-iiba ang mga pangalan ng menu sa bawat modelo, kaya tingnan ang manual ng iyong computer kung hindi mo ito makita.

| Brand | Kung saan ito makikita |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: i-enable ang **Custom Mode**, pagkatapos ay **Delete All Keys**. Iwanang naka-on ang Custom Mode. Kung manatiling itim ang screen sa startup pagkatapos sa isang desktop na may graphics card, isaksak ang monitor sa motherboard sa halip. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Sa ilang modelo, hindi nililinis ng **Reset to Setup Mode** ang lahat ng ito. |
| **ASUS** | _Boot > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, pagkatapos ay _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, i-off ang **Provision Factory Default Keys**, pagkatapos ay _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, pagkatapos ay _Key Management > Reset to Setup Mode_. Sagutin ng hindi kung mag-alok ito ng **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, pagkatapos ay _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ sa OmniBook): **Clear All Secure Boot Keys**, pagkatapos ay kumpirmahin kapag nag-reboot ka. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Iwanang naka-on ang **Enforce Secure Boot**. |

### Windows at BitLocker

Ang BitLocker ay ang disk encryption ng Windows, at maaari nitong hingin ang recovery key nito kapag nagbago ang boot setup. Kaya kung gumagamit ka rin ng Windows na may BitLocker, i-suspend ito habang ise-setup mo ang Secure Boot. (Sapat na ang pagsuspend dito. Iba ang pag-install ng Omarchy sa tabi ng Windows: para doon, kailangang [ganap na i-off](04-dual-boot-install.md#bitlocker) ang BitLocker.)

Una, i-save ang iyong 48-digit recovery key sa lugar na iba sa computer na ito. Pagkatapos, bago baguhin ang anumang UEFI setting, magbukas ng terminal bilang administrator sa Windows at patakbuhin:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kapag handa ka nang i-on ulit ang BitLocker, simulan ang Windows mula sa sariling boot menu ng iyong computer at patakbuhin ito sa isang administrator terminal.

```powershell
manage-bde -protectors -enable C:
```

### I-off ang Secure Boot

1. Kung gumagamit ka ng Windows na may BitLocker, [i-suspend muna ito](#windows-and-bitlocker).
2. Mag-reboot papasok sa iyong mga UEFI setting gamit ang `systemctl reboot --firmware-setup` at i-set ang **Secure Boot** sa **Disabled**.
3. Pagbalik sa Omarchy, patakbuhin:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kung isinuspend mo ang BitLocker, mag-boot sa Windows at [i-on itong muli](#windows-and-bitlocker).

### Pag-troubleshoot

| Problema | Solusyon |
|---|---|
| Binabanggit ng check ang mga DKMS module | Ang mga DKMS module ay mga driver na ang computer mo mismo ang bumuo, at hindi makakapag-load ang Secure Boot ng mga iyon. Tanggalin ang `-dkms` package na pinangalanan nito at ang natirang folder nito sa `/var/lib/dkms`, o palitan ito ng naka-sign na bersyon ng Omarchy, tulad ng `linux-omarchy-nvidia-open` para sa `nvidia-open-dkms`. Para sa mga Xbox controller, patakbuhin ang `omarchy install gaming xbox-controllers`. Kailangan ng mga naka-sign na driver na ang `linux-omarchy` ang iyong tanging kernel, at hindi pinipigilan sa mga update. |
| Nawawala ang TPM 2.0 | I-on ang **TPM 2.0** (Intel PTT o AMD fTPM) sa iyong mga UEFI setting. Kung may PCR bank setting, piliin ang **SHA-256**. |
| Hindi available ang IOMMU | I-on ang **Intel VT-d** o **AMD-Vi** sa iyong mga UEFI setting. |
| `iommu.passthrough=0 missing or overridden` | Patakbuhin ang `sudo omarchy boot rebuild` at mag-reboot. |
| Isang `immutable` key error habang nag-e-enroll | Maaaring isang key lang ang na-clear ng iyong firmware. Kung nagse-setup ka gamit ang mga bagong key, gamitin ang opsyon na nagki-clear ng **lahat** ng Secure Boot key. |
| `SecureBoot=0` pagkatapos mag-reboot | I-on ang **Secure Boot** sa iyong mga UEFI setting. Sa mga ASUS board, i-set din ang **OS Type** sa **Windows UEFI Mode**. |
| Isang `extra signature` error | Muling pinirmahan ng isa pang tool, tulad ng `sbctl sign`, ang mga boot file ng Omarchy. Patakbuhin ang `sudo omarchy boot secure status` at gamitin ang `sudo sbctl remove-file <path>` para sa bawat path na nakalista sa `sbctl tracking` line. Kung pinangalanan ng error ang kernel, i-reinstall ito gamit ang `sudo pacman -S linux-omarchy`. Kung pinangalanan nito ang loader, patakbuhin ang `sudo pacman -S systemd-boot-omarchy-signed`. Pagkatapos ay patakbuhin ang `sudo omarchy boot rebuild`. Huwag gamitin ang `sbctl sign` sa mga file ng Omarchy. |
| Tumangging tumakbo ang factory reset o snapshot restore | [I-off muna ang Secure Boot](#turn-off-secure-boot). |
