# Seguridad

Sineseryoso ng Omarchy ang seguridad nang lubusan. Ito ay ginawa para maging isang operating system na magagamit mo para gumawa ng _Real Work_ sa _Real World_, kung saan ang pagkawala ng laptop ay hindi maaaring humantong sa isang emergency sa seguridad. Mula sa kahon, nang wala kang kailangang i-setup:

- **Ine-encrypt ng kasalukuyang Omarchy ISO ang iyong system at mga file.** Gumagamit ito ng LUKS, ang karaniwang disk encryption sa Linux. Pinoprotektahan ng iyong password sa disk ang iyong mga file kung mawala o manakaw ang iyong computer. Maaaring na-setup ang mas lumang mga install nang walang encryption.
- **Naka-on ang firewall.** Hinaharangan ang lahat ng papasok na traffic maliban sa kaunting kailangan ng isang home network. Tingnan ang [firewall](#the-firewall).
- **Mabilis na dumarating ang mga ayos sa seguridad.** Ang Arch, ang distribution na pinagbatayan ng Omarchy, ay isang rolling distribution, kaya ang ayos para sa anumang kahinaan ay makukuha sa sandaling ma-package ito. Patakbuhin ang `omarchy update` at mayroon ka na nito.
- **Nagmumula ang iyong software sa isang maikling listahan ng mga pinagmulan.** Tingnan ang [saan nagmumula ang iyong software](#where-your-software-comes-from).

Ang natitira sa kabanatang ito ay ang maaari mong baguhin: ang iyong mga password, kung kailan ito hihingin ng makina, paano ipasa ang isang makina, at ang Secure Boot. Para sa fingerprint at FIDO2 login, tingnan ang [pagpapatunay gamit ang hardware](38-hardware-authentication.md).

## Pagpapalit ng iyong mga password

Ang isang naka-encrypt na install ay may dalawang password: ang isa ay nag-a-unlock ng drive sa boot, ang isa pa ay para sa login at `sudo`. Ginagawa ng setup na magkapareho sila, at sabay silang pinapalitan ng _Update > Password_ sa menu ng Omarchy (`Super + Space`), kaya nananatili silang magkapareho. Hihingin nito ang kasalukuyang password ng drive, pagkatapos ang bago, papalitan ang sa drive, at pagkatapos ay itatakda ang iyong password sa login para tumugma.

- Sa isang makinang walang drive encryption, ang papalitan lang nito ay ang iyong password sa login.
- Kung maantala ang isang pagpapalit, patakbuhin muli ang _Update > Password_. Hihingin nito ang password na nag-a-unlock sa drive ngayon, tatapusin ang pagpapalit, at itatakda ang iyong password sa login dito.
- Para palitan ang password ng ibang naka-encrypt na drive, patakbuhin ang `omarchy drive password` sa isang terminal.

## Sudo na walang password

Minsan gusto mong tumigil ang `sudo` sa paghingi, kadalasan kapag isang AI agent ang gumagawa ng mahabang trabaho sa system para sa iyo. Tatanungin ng _Setup > Security > Passwordless Sudo_ kung gaano katagal papayagan ang access: **15 minuto**, **1 Oras**, **1 Araw**, o **Permanente**. May lalabas na pulang icon ng babala sa tabi ng iba pang mga indicator sa top bar habang aktibo ang access. I-click ito o patakbuhin muli ang command para i-off ang access. Maaari ka ring magbigay ng sarili mong bilang ng minuto (mula 1 hanggang 1440) gamit ang `omarchy sudo passwordless 30`, o gamitin ang `omarchy sudo passwordless permanent`.

Awtomatikong mag-e-expire ang may taning na access, kasama na kaagad pagkatapos mag-resume mula sa isang suspend na lumampas sa deadline. Ang pag-restart ng computer ay maagang tumatapos dito. Ang permanenteng access ay nananatili kahit mag-reboot at mananatiling naka-enable hanggang i-disable mo ito.

Maaaring maagang tapusin ng isang update ng Omarchy ang may taning na access. At kung mag-ulat ang command ng error sa authorization o cleanup, ayusin ito bago subukang muli: ang error ay hindi nangangahulugang naka-off ang access na walang password.

Maging malinaw ka rito: habang naka-on ito, anumang tumatakbo bilang iyong user ay maaaring gumawa ng kahit ano bilang root nang hindi tinatanong. Iyon ang buong layunin, at iyon din ang buong panganib.

## Login na walang password

Ang ilang makina ay kailangang magsimula nang walang taong magta-type ng password sa disk: isang remote na makina, isang home server, o isang ipinasa mo sa isang agent. Naglalagay ang _Setup > Security > Passwordless Login_ ng isang key na nag-a-unlock ng disk sa boot image, kaya dumidiretso ang makina sa boot papunta sa iyong desktop, para sa **Susunod na boot**, sa **Susunod na 3 boot**, o **Palagi**. Titigil din ang paggising mula sa sleep sa paghingi ng iyong password. Patakbuhin itong muli para i-off ito, na mag-aalis ng key mula sa disk.

Habang naka-on ito, hindi na pinoprotektahan ng encryption ang makina laban sa sinumang kumuha nito: kasama nitong naglalakbay ang key. I-on lang ito hangga't kailangan mo ito. (Para sa mga hands-off na install ng ganoong mga makina, tingnan ang [mga install na walang bantay](06-unattended-installs.md).)

## SSH agent

Kung may passphrase ang iyong SSH key, hihingin ito sa iyo sa tuwing mag-`ssh` o mag-`git push` ka. Hinahawakan ng isang SSH agent ang naka-unlock na key para sa iyo, kaya isang beses mo lang ita-type ang passphrase. Hindi nagpapatakbo ang Omarchy ng isa mula sa kahon, pero isang hakbang lang para i-on ito:

1. Piliin ang _Setup > Security > SSH Agent_ sa menu ng Omarchy.
2. Mag-log out at mag-log in muli, para malaman ito ng bawat app.

Sa unang beses na gumamit ka ng key na may passphrase, hihingin ito ng isang dialog, na may opsyong tandaan ito sa iyong keyring para hindi ka na tanungin muli.

Para i-off ito, piliin ang _Remove > Services > SSH Agent_, at mag-log out at mag-log in muli.

Kung gumagamit ka ng 1Password para sa iyong mga SSH key, hindi mo ito kailangan. May sariling agent ang 1Password.

## Ang firewall

Naka-on ang firewall bilang default at hinaharangan ang lahat ng papasok na traffic, na may ilang eksepsyon:

| Pinapayagang pumasok | Bakit |
| --- | --- |
| Port 53317 | Pagbabahagi ng file ng [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Hinahayaan ang mga printer at iba pang device sa iyong network na mahanap ang isa't isa. Inaanunsyo rin nito roon ang pangalan ng iyong computer. |
| Ping, DHCP, at UPnP discovery | Mga karaniwang pagpapahintulot ng UFW, kasama ang pagkuha ng address mula sa iyong router |
| Mga DNS query mula sa mga Docker container | Tinatanggap lang sa Docker bridge address (172.17.0.1), ang sariling resolver ng computer, mula sa mga private address range na ibinibigay ng Docker sa mga container nito |

Dalawa pang bagay ang naka-lock down na maaaring inaasahan mong bukas:

- **Naka-off ang SSH** hanggang i-on mo ito sa pamamagitan ng _Setup > Security > SSHD_, na nag-a-authorize ng iyong SSH key, nag-o-off ng mga password login, at saka lang binubuksan ang port 22 (rate limited laban sa brute force).
- **Hindi aksidenteng makapagbubukas ang Docker ng mga port sa mundo.** Ginagamit ng Omarchy ang setup ng [ufw-docker](https://github.com/chaifeng/ufw-docker) para hindi ma-expose ang iyong mga container.

## Saan nagmumula ang iyong software

Bilang default, umaasa lang ang Omarchy sa mga package mula sa sariling core/extra/multilib repository ng Arch (sa Arch Linux ARM sa mga ARM machine) at sa sarili nitong Omarchy Package Repository. Maaari kang mag-install ng software mula sa AUR, pero hindi ito ginagawa ng base install. Iilang opsyonal na install lang, tulad ng mga third-party browser, ang kumukuha mula sa AUR.

Ang distribution infrastructure ng Omarchy (ang mga ISO, ang mga Omarchy package, ang Arch mirror) ay naka-host sa CDN ng Cloudflare, sa likod ng DDoS protection nito, na nagpapanatili ritong available. Naka-sign ang lahat, tingnan ang [mga signing key](#signing-keys).

## Pagpapasa ng makinang nagamit mo na

Kung ipapasa mo ang iyong makina sa iba, hindi mo kailangang i-reinstall ito. Patakbuhin ang _Remove > Factory Reset_ sa menu ng Omarchy, i-type ang `reset` para kumpirmahin, ilagay ang iyong password sa drive encryption kung hingin, at mag-reboot.

Binubura nito ang bawat user account at lahat ng nasa `/home`, itinatapon ang lahat ng package at pagbabago sa system na ginawa mo mula nang i-install, at nililinis ang pagkakakilanlan ng makina: mga network connection, host key, at lahat. Ang babalik ay ang setup wizard mula sa unang boot, handa para sa bagong may-ari nito na ilagay ang sarili nilang pangalan at isang password, na nag-a-unlock din ng drive kung naka-encrypt ito.

Tatlong bagay na dapat malaman muna:

- Gumagana ito sa pamamagitan ng pag-restore ng baseline [snapshot](48-system-snapshots.md) na kinukuha ng installer, kaya available lang ito sa mga makinang na-install mula sa Omarchy ISO.
- Ang factory reset ay hindi secure erase. Sa isang hindi naka-encrypt na drive, binubura nito ang iyong mga file, at sa isang naka-encrypt, pinapalitan nito ang password nang hindi muling ine-encrypt ang naroon. Kung sensitibo ang data, gamitin ang secure erase procedure ng manufacturer ng drive bago mag-reinstall at ipasa ang makina.
- Kung in-on mo ang Secure Boot, [i-off ito](#turn-off-secure-boot) bago ang reset. Ang makinang inilipat sa systemd-boot para sa Secure Boot ay babalik sa orihinal nitong bootloader, kaya ang susunod na may-ari nito ang magse-setup ng Secure Boot mula sa simula.

## Mga Signing Key

Naka-sign ang bawat Omarchy ISO at package, kaya maaari mong suriin na ang na-download mo ay ang inilathala ng Omarchy. Ang public key para sa lahat ng ISO signature at Omarchy repo package ay `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([i-verify sa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Nasa `omarchy/omarchy-keyring` package din ito, at ito ang paraan kung paano nakararating sa iyong makina ang anumang pagbabago ng key sa hinaharap.

Mahahanap mo ang signature para sa anumang ISO release sa pamamagitan ng pagdaragdag ng `.sig` sa URL nito, tulad ng `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Ang mga ISO ng China edition ay nagsisimula sa `omarchy-cn` sa halip, tulad ng `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Pinapasuri ng Secure Boot sa iyong computer na naka-sign ang bootloader (ang maliit na program na nagsisimula ng Omarchy) at ang kernel bago nito simulan ang mga ito, kaya walang binago o pinakialaman ang makakapag-load sa boot. Hindi mo ito kailangan para sa pang-araw-araw na paggamit, pero kailangan ito ng ilang laro, tulad ng [Fortnite](23-gaming.md#fortnite).

Gumagana ito sa karamihan ng Intel at AMD PC. Hindi ito available sa mga ARM machine (RTX Spark laptops, ang DGX Spark, Snapdragon laptops, ang Raspberry Pi), Macs, ang Steam Deck, o ang HP ZBook Ultra G3a 16. Kailangan ng ZBook ng isang sleep workaround na sumasalungat sa Secure Boot.

Ang pinakamadaling paraan para i-setup ito ay ang _Setup > Security > Secure Boot_ sa menu ng Omarchy (`Super + Space`), na gagabay sa iyo sa lahat ng nasa ibaba at muling bubukas pagkatapos ng bawat reboot. Kung wala ang menu item na iyon, hindi available ang Secure Boot sa install na ito. Ang mga hakbang sa ibaba ay ang parehong bagay na ginawa nang manu-mano.

Ilang hakbang ang nangyayari sa iyong mga UEFI setting, ang firmware setup screen na dating tinatawag na BIOS. Ang `systemctl reboot --firmware-setup` ay dumidiretso sa pag-restart papunta rito.

### Bago ka magsimula

Alamin kung ano ang isusuko mo:

- Hindi gumagana ang hibernation habang naka-on ang Secure Boot.
- Hindi maibabalik ang ilang mas lumang snapshot.

Pagkatapos suriin ang bawat isa sa mga ito:

- **Windows na may BitLocker?** [Isuspend ang BitLocker](#windows-and-bitlocker) bago baguhin ang anumang bagay sa iyong mga UEFI setting.
- **Napapanahon?** Patakbuhin ang `omarchy update` at mag-reboot kung hilingin nito sa iyo.
- **Naka-on ba ang TPM 2.0 at IOMMU?** Sa iyong mga UEFI setting, i-on ang **TPM 2.0**, ang security chip sa iyong computer (madalas na tinatawag na Intel PTT o AMD fTPM), at ang **IOMMU**, na nagbabakod sa kung ano ang maaabot ng mga device sa memory (Intel VT-d o AMD-Vi).
- **Maaari mo bang i-clear ang mga Secure Boot key?** Kailangan payagan ka ng iyong mga UEFI setting. Ang ilang laptop, tulad ng maraming Razer Blades, ay hindi, at hindi pa makakagamit ng Secure Boot.
- **Aling bootloader?** Patakbuhin ang `omarchy boot backend`. Kung sabihin nitong `limine`, kailangan mong gamitin ang menu sa halip na ang mga hakbang sa ibaba, dahil ililipat muna nito ang iyong computer sa systemd-boot, ang bootloader na kailangan ng Secure Boot. Tumatagal iyon ng dalawang reboot at hindi na maaaring bawiin. Binubura ng paglipat ang iyong mas lumang mga snapshot, at maaaring mawala ang Windows sa boot menu, kaya tiyakin na kayang simulan ng sariling boot menu ng iyong computer ang Windows bago ka magsimula.

### I-on ang Secure Boot

1. Suriin kung handa ang iyong computer.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kung wala itong i-print, handa ka na. Kung mag-ulat ito ng problema, ayusin ito (tingnan ang [Pag-troubleshoot](#troubleshooting)) at patakbuhin muli ang pagsusuri.

2. Kung na-setup mo na ang Omarchy Secure Boot at itinago ang mga key nito, o kung pinamamahalaan mo ang iyong mga key gamit ang `sbctl`, lumaktaw sa hakbang 3. Kung umaasa ka sa iba pang custom na Secure Boot key, huminto rito at sumangguni sa sinumang namamahala sa mga key na iyon. Ang pag-clear sa mga ito ay maaaring pumigil sa pag-boot ng ibang operating system. Kung hindi, mag-reboot papunta sa iyong mga UEFI setting gamit ang `systemctl reboot --firmware-setup`, i-clear ang lahat ng Secure Boot key tulad ng ipinapakita sa talahanayan sa ibaba, pagkatapos ay mag-save at lumabas.

3. Pagbalik sa Omarchy, i-on ang Secure Boot at mag-reboot:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Karamihan sa mga computer ay kusang nag-o-on ng Secure Boot pagkatapos nito. Kung hindi ganoon ang sa iyo, i-on ito sa iyong mga UEFI setting. Sa mga ASUS board, itakda rin ang **OS Type** sa **Windows UEFI Mode**.

5. Suriin na gumagana ito. Dapat sabihin ng bawat linya ay `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kung sinuspend mo ang BitLocker, mag-boot papunta sa Windows at [i-on itong muli](#windows-and-bitlocker).

### Pag-clear ng mga Secure Boot key

Piliin ang opsyong nagki-clear ng **lahat** ng key. Huwag piliin ang **Restore Factory Keys**, **Reset All Keys**, o **Reset BIOS Defaults**. Nag-iiba ang mga pangalan ng menu sa bawat modelo, kaya tingnan ang manual ng iyong computer kung hindi mo ito mahanap.

| Brand | Saan ito makikita |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: i-enable ang **Custom Mode**, pagkatapos ay **Delete All Keys**. Iwanan ang Custom Mode na naka-on. Kung manatiling itim ang screen sa startup pagkatapos nito sa isang desktop na may graphics card, isaksak ang monitor sa motherboard sa halip. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Sa ilang modelo, hindi nililinis ng **Reset to Setup Mode** ang lahat ng ito. |
| **ASUS** | _Boot > Secure Boot_: itakda ang **Secure Boot Mode** sa **Custom**, pagkatapos ay _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: itakda ang **Secure Boot Mode** sa **Custom**, i-off ang **Provision Factory Default Keys**, pagkatapos ay _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: itakda ang **Secure Boot Mode** sa **Custom**, pagkatapos ay _Key Management > Reset to Setup Mode_. Sumagot ng hindi kung alukin itong **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: itakda ang **Secure Boot Mode** sa **Custom**, pagkatapos ay _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, pagkatapos ay kumpirmahin kapag nag-reboot ka. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Iwanan ang **Enforce Secure Boot** na naka-on. |

### Windows at BitLocker

Ang BitLocker ay ang disk encryption ng Windows, at maaari nitong hingin ang recovery key nito kapag nagbago ang boot setup. Kaya kung gumagamit ka rin ng Windows na may BitLocker, isuspend ito habang ise-setup mo ang Secure Boot. (Sapat na ang pagsuspend dito. Ang pag-install ng Omarchy sa tabi ng Windows ay iba: para roon, kailangang [ganap na i-off](04-dual-boot-install.md#bitlocker) ang BitLocker.)

Una, i-save ang iyong 48-digit na recovery key sa isang lugar na hindi sa computer na ito. Pagkatapos, bago baguhin ang anumang UEFI setting, magbukas ng terminal bilang administrator sa Windows at patakbuhin:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kapag handa ka nang i-on muli ang BitLocker, simulan ang Windows mula sa sariling boot menu ng iyong computer at patakbuhin ito sa isang administrator terminal.

```powershell
manage-bde -protectors -enable C:
```

### I-off ang Secure Boot

1. Kung gumagamit ka ng Windows na may BitLocker, [isuspend muna ito](#windows-and-bitlocker).
2. Mag-reboot papunta sa iyong mga UEFI setting gamit ang `systemctl reboot --firmware-setup` at itakda ang **Secure Boot** sa **Disabled**.
3. Pagbalik sa Omarchy, patakbuhin:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kung sinuspend mo ang BitLocker, mag-boot papunta sa Windows at [i-on itong muli](#windows-and-bitlocker).

### Pag-troubleshoot

| Problema | Solusyon |
|---|---|
| Binabanggit ng pagsusuri ang mga DKMS module | Ang mga DKMS module ay mga driver na ang computer mo mismo ang bumuo, at hindi mai-load ng Secure Boot ang mga iyon. Alisin ang `-dkms` package na pinangalanan nito at ang naiwan nitong folder sa `/var/lib/dkms`, o palitan ito ng naka-sign na bersyon ng Omarchy, tulad ng `linux-omarchy-nvidia-open` para sa `nvidia-open-dkms`. Para sa mga Xbox controller, patakbuhin ang `omarchy install gaming xbox-controllers`. Kailangan ng mga naka-sign na driver na ang `linux-omarchy` ang iyong tanging kernel, at hindi pinipigilan sa mga update. |
| Nawawala ang TPM 2.0 | I-on ang **TPM 2.0** (Intel PTT o AMD fTPM) sa iyong mga UEFI setting. Kung may PCR bank setting, piliin ang **SHA-256**. |
| Hindi available ang IOMMU | I-on ang **Intel VT-d** o **AMD-Vi** sa iyong mga UEFI setting. |
| `iommu.passthrough=0 missing or overridden` | Patakbuhin ang `sudo omarchy boot rebuild` at mag-reboot. |
| Isang `immutable` key error sa panahon ng enrollment | Maaaring isang key lang ang na-clear ng iyong firmware. Kung nagse-setup ka gamit ang mga bagong key, gamitin ang opsyong nagki-clear ng **lahat** ng Secure Boot key. |
| `SecureBoot=0` pagkatapos mag-reboot | I-on ang **Secure Boot** sa iyong mga UEFI setting. Sa mga ASUS board, itakda rin ang **OS Type** sa **Windows UEFI Mode**. |
| Isang `extra signature` error | Ang ibang tool, tulad ng `sbctl sign`, ay muling nag-sign sa mga boot file ng Omarchy. Patakbuhin ang `sudo omarchy boot secure status` at gamitin ang `sudo sbctl remove-file <path>` para sa bawat path na nakalista sa linya ng `sbctl tracking`. Kung pinangalanan ng error ang kernel, i-reinstall ito gamit ang `sudo pacman -S linux-omarchy`. Kung pinangalanan nito ang loader, patakbuhin ang `sudo pacman -S systemd-boot-omarchy-signed`. Pagkatapos ay patakbuhin ang `sudo omarchy boot rebuild`. Huwag gamitin ang `sbctl sign` sa mga file ng Omarchy. |
| Tumangging tumakbo ang factory reset o snapshot restore | [I-off muna ang Secure Boot](#turn-off-secure-boot). |
