# Seguridad

Sineseryoso nang husto ng Omarchy ang seguridad. Ito ay ginawa para maging isang operating system na magagamit mo para gumawa ng _Real Work_ sa _Real World_. Kung saan ang pagkawala ng laptop ay hindi maaaring humantong sa isang emergency sa seguridad. Kaya narito ang ginagawa namin:

1. *Palaging naka-on ang full-disk encryption*: Ito ang pinakamahalagang hakbang sa pag-secure ng pisikal na proteksyon ng data mo. Kung mawala o manakaw ang computer mo, ganap na naka-encrypt ang data gamit ang karaniwang LUKS (Linux Unified Key Setup).
2. *Naka-enable ang firewall bilang default*: Naka-block ang lahat ng papasok na traffic bilang default, maliban sa iilang eksepsiyon: port 53317 para sa [LocalSend](https://localsend.org/); mga DNS query sa sariling resolver ng computer sa Docker bridge address (172.17.0.1), na tinatanggap mula sa mga private address range na ibinibigay ng Docker sa mga container nito; at multicast DNS (port 5353), na hinahayaan ang mga printer at iba pang device sa network mo na mahanap ang isa't isa at inanunsyo rin doon ang pangalan ng computer mo. Bukod sa mga iyon, pinapanatili ng firewall ang mga karaniwang allowance ng UFW para sa ping, pagkuha ng address mula sa router mo (DHCP), at UPnP discovery. Kahit ang ssh ay naka-off hanggang i-on mo ito sa pamamagitan ng _Setup > Security > SSHD_, na nag-o-authorize sa SSH key mo, nag-o-off ng mga password login, at saka lamang binubuksan ang port 22 (naka-rate limit laban sa brute force). Ni-lock down pa namin ang access sa Docker gamit ang [ufw-docker](https://github.com/chaifeng/ufw-docker) setup para maiwasang aksidenteng ma-expose sa mundo ang mga container mo.
3. *Palaging may pinakabagong mga update ang Arch*: Ang Arch, ang pinagbatayang distro ng Omarchy, ay isang rolling distribution. Ibig sabihin, anumang kahinaan sa seguridad na matuklasan at ma-patch sa anumang package ay mabilis na magagamit para i-install gamit ang `omarchy-update`. Sa ganoong paraan, palagi mong pinapatakbo ang pinakabago at pinakaligtas na mga bersyon ng lahat.
4. *Ang Omarchy ang nagpapanatili ng sarili nitong mga package at mirror*: Umaasa lamang ang Omarchy, bilang default, sa mga package mula sa sariling core/extra/multilib repository ng Arch (Arch Linux ARM sa mga ARM machine) at sa sarili nitong Omarchy Package Repository. Maaari kang mag-install ng software diretso mula sa AUR, pero hindi ginagawa iyon ng base install — iilang opsyonal na install lamang, tulad ng mga third-party browser, ang kumukuha mula sa AUR.
5. *Pinoprotektahan tayo ng Cloudflare laban sa DDoS*: Ang imprastraktura ng pamamahagi ng Omarchy — ang mga ISO, ang mga package ng Omarchy, ang Arch mirror — ay protektado sa likod ng mabigat na DDoS shield ng Cloudflare at naka-host sa CDN nila. Nagbibigay ito ng napakahusay na availability.

## Pagpapalit ng mga password mo

May dalawa kang password sa isang naka-encrypt na install: ang isa na nag-a-unlock ng drive sa boot, at ang isa na ginagamit mo sa pag-log in at sa `sudo`. Ginagawa ng Setup na pareho sila. Pinapalitan ng _Update > Password_ sa Omarchy menu ang dalawa nang sabay, kaya mananatili silang pareho: hihingin nito ang kasalukuyang password ng drive, pagkatapos ang bago, papalitan ang sa drive at saka itatakda ang login password mo para tumugma. Kung walang drive encryption, papalitan lamang nito ang login password mo. Kung maantala ang isang pagpapalit, patakbuhin muli ang _Update > Password_: hihingin nito ang password na nag-a-unlock ng drive ngayon, tatapusin ang pagpapalit, at itatakda ang login password mo dito. Para palitan ang password ng ibang naka-encrypt na drive, patakbuhin ang `omarchy-drive-password` sa isang terminal.

## Pagpapasa ng makinang nagamit mo na

Kung ibibigay mo ang makina mo sa ibang tao, hindi mo kailangang i-reinstall ito. Patakbuhin ang _Remove > Factory Reset_ sa Omarchy menu, i-type ang `reset` para kumpirmahin, ilagay ang drive encryption password mo kung hingin, at mag-reboot. Buburahin niyan ang bawat user account at lahat ng nasa `/home`, itatapon ang lahat ng package at pagbabago sa system na ginawa mo mula noong installation, at buburahin ang pagkakakilanlan ng makina — mga network connection, host key, at lahat. Ang babalik ay ang setup wizard mula sa unang boot, handa para ilagay ng bagong may-ari nito ang sarili nilang pangalan at isang password, na nag-a-unlock din ng drive kung naka-encrypt ito.

Gumagana ito sa pamamagitan ng pagpapanumbalik ng baseline snapshot na kinukuha ng installer, kaya available lamang ito sa mga makinang in-install mula sa Omarchy ISO. At sa isang drive na in-install nang walang encryption, gaya ng pinayagan ng mas lumang mga installer, ang reset ay pagbura sa halip na isang secure erase, kaya kung sensitibo ang data, magsagawa na lang ng fresh install.

## Passwordless sudo

Minsan gusto mong tumigil ang `sudo` sa pagtatanong, kadalasan kapag isang AI agent ang gumagawa ng mahabang trabaho sa system para sa iyo. Itatanong ng _Setup > Security > Passwordless Sudo_ kung gaano katagal papayagan ang access: **15 minuto**, **1 Oras**, **1 Araw**, o **Permanente**. May pulang warning icon na lalabas sa tabi ng iba pang indicator sa menu bar habang aktibo ang access. I-click ito o patakbuhin muli ang command para i-off ang access. Maaari ka ring magpasa ng sarili mong bilang ng minuto (mula 1 hanggang 1440) gamit ang `omarchy-sudo-passwordless 30`, o gamitin ang `omarchy-sudo-passwordless permanent`.

Awtomatikong mag-e-expire ang may oras na access, kabilang kaagad pagkatapos mag-resume mula sa isang suspend na lumampas sa deadline. Ang pag-restart ng computer ay tatapusin ito nang maaga. Ang permanenteng access ay mananatili kahit mag-reboot at mananatiling naka-enable hanggang i-disable mo ito.

Ang pag-update o pag-alis ng settings package ng Omarchy ay tatapusin ang anumang pansamantalang grant bago magbago ang suporta nito sa expiry. Kung mag-ulat ang command ng error sa authorization o cleanup, lutasin ito bago subukang mag-enable ng isa pang grant; ang isang error ay hindi nangangahulugang hindi aktibo ang passwordless access.

Maging malinaw tungkol dito: habang naka-on ito, anumang tumatakbo bilang user mo ay maaaring gumawa ng kahit ano bilang root nang hindi tinatanong. Iyon ang buong punto, at iyon din ang buong panganib.

## Passwordless login

May mga makina na kailangang magsimula nang walang tao roon para mag-type ng disk password: isang remote machine, isang home server, o isa na ibinigay mo sa isang agent. Inilalagay ng _Setup > Security > Passwordless Login_ ang isang key na nag-a-unlock ng disk sa boot image, kaya diretso ang boot ng makina papunta sa desktop mo, para sa **Susunod na boot**, sa **Susunod na 3 boot**, o **Palagi**. Ang paggising mula sa sleep ay titigil na rin sa paghingi ng password mo. Patakbuhin itong muli para i-off ito, na mag-aalis ng key mula sa disk.

Habang naka-on ito, hindi na pinoprotektahan ng encryption ang makina laban sa sinumang kumuha nito: kasama nito ang key. I-on lamang ito hangga't kailangan mo ito.

## Secure Boot

Nag-aalok ang Omarchy ng opt-in na UEFI Secure Boot sa x86_64 na may mga bootloader at kernel na nilagdaan ng Omarchy. Hindi ka gagawa, mag-iimbak, o magro-rotate ng mga kernel signing key sa makina mo: sentral na nilalagdaan ng Omarchy ang bootloader at kernel, at ine-enroll ng `omarchy-boot-secure` ang pampublikong Root CA ng Omarchy kasama ng mga key ng Microsoft.

Bago i-enable ang Secure Boot, kumpirmahing natutugunan ng makina mo ang mga kinakailangang ito:

- **x86_64 UEFI firmware** na may **TPM 2.0** at **hardware IOMMU** (Intel VT-d o AMD-Vi) na naka-enable sa mga UEFI setting. Hindi suportado sa ngayon ang BIOS/legacy boot, Intel at T2 Macs, Steam Deck, HP ZBook Ultra G3a 16, at ARM (`aarch64`).
- **Aktibo ang `systemd-boot`:** tingnan gamit ang `omarchy-boot-backend`. Kung gumagamit ang makina mo ng Limine, lumipat muna gamit ang _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`), na nangangailangan ng dalawang matagumpay na boot para makumpleto, at kumpirmahin ang `Switch: active` gamit ang `omarchy-boot-switch status`. Ang paglipat ay nag-aalis ng mga Limine snapshot at maaaring magtanggal ng ibang OS entry mula sa boot menu.
- **Walang aktibong DKMS module:** sa ilalim ng kernel lockdown, hindi maaaring mag-load ang mga lokal na ginawang unsigned DKMS module. Alisin ang anumang `*-dkms` package at natitirang tree sa ilalim ng `/var/lib/dkms`, o lumipat sa mga prebuilt na Omarchy driver package (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (o umiiral na `sbctl` key):** dapat hayaan ka ng firmware mo na burahin ang mga Secure Boot key papunta sa Setup Mode para ma-enroll ng `omarchy-boot-secure` ang Root CA ng Omarchy. Ang mga laptop na ang firmware ay nagtatago ng Secure Boot key management (tulad ng maraming modelo ng Razer Blade) ay hindi makakapag-enroll ng mga custom CA hanggang magpadala ang Omarchy ng isang Microsoft-signed shim.
- **Trade-off sa hibernation:** bina-block ng kernel lockdown ang pag-resume ng mga hindi na-verify na hibernation image, kaya hindi available ang hibernation habang naka-enable ang Secure Boot.

### Pag-enable ng Secure Boot

1. Patakbuhin ang `omarchy update` at mag-reboot kung may bagong kernel na na-install.

2. I-install ang setup tool at tingnan ang makina mo bago galawin ang mga UEFI setting:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Kung nagdu-dual-boot ka ng Windows na may **BitLocker**, i-suspend ang BitLocker sa isang elevated Windows PowerShell **bago** palitan ang anumang Secure Boot key o setting (kabilang ang mga User Mode key update), at panatilihing malapit ang 48-digit BitLocker recovery key mo:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Pumasok sa UEFI Setup Mode (isang beses na hakbang sa BIOS).** Laktawan ang hakbang na ito kung pinamamahalaan mo na ang mga key gamit ang `sbctl` sa User Mode o kung naka-enroll na ang Root CA ng Omarchy. I-back up ang anumang custom key na gusto mong panatilihin, mag-reboot papunta sa mga UEFI setting gamit ang `systemctl reboot --firmware-setup`, at burahin ang **lahat** ng Secure Boot key (huwag piliin ang _Restore Factory Keys_, ang _Reset All Keys_ ng Dell, o ang _Reset BIOS Defaults_):

   | Firmware / Vendor | Saan papasok sa Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (panatilihing naka-enable ang _Enforce Secure Boot_). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Panatilihing naka-enable ang _Custom Mode_ at iwasan ang _Reset All Keys_. Sa mga Dell XPS desktop na may discrete GPU (tulad ng XPS 8950/8960), ilipat ang monitor sa integrated display output kung mag-blank ang POST pagkatapos burahin ang mga key. |
   | **ThinkPad / Lenovo** | Gamitin ang model-specific na opsyon sa ilalim ng _Security > Secure Boot_ na nagbubura ng **lahat** ng Secure Boot key. Ang pagbura lamang ng `PK` ay maaaring mag-iwan sa `KEK` at `db` na hindi mababago. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, desktops)** | _Security_ o _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (o _Delete all Secure Boot variables_). |

5. Bumalik sa Omarchy at i-enable ang Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Mag-reboot. Maraming board ang awtomatikong nag-o-on ng Secure Boot pagkatapos ng enrollment; kung hindi ito i-on ng iyo, buksan ang mga UEFI setting at itakda ang **Secure Boot** sa **Enabled**. Pagkatapos bumalik sa Omarchy, i-verify na pumasa ang lahat ng 14 check:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Kung nagdu-dual-boot ka ng Windows, i-boot ang Windows sa pamamagitan ng firmware boot menu mo para kumpirmahing malinis itong nagsisimula. Kung na-suspend ang BitLocker sa hakbang 3, i-verify na ibinabalik ng `Confirm-SecureBootUEFI` ang `True` sa isang elevated PowerShell at i-resume ang BitLocker para mag-reseal ito laban sa na-update na Secure Boot database:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Huwag kailanman patakbuhin ang `sbctl sign` sa kernel ng Omarchy o sa `systemd-boot` — pareho silang dumadating na pre-signed ng Omarchy, at tinatanggihan ng `omarchy-boot-secure` ang mga lokal na muling nilagdaang kopya.

### Pag-disable ng Secure Boot

1. Kung nagdu-dual-boot ka ng Windows na may BitLocker, i-suspend ang BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) bago palitan ang mga UEFI Secure Boot setting o i-restore ang mga factory key.
2. Mag-reboot papunta sa mga UEFI firmware setting at itakda ang **Secure Boot** sa **Disabled**.
3. Bumalik sa Omarchy at patakbuhin:

   ```bash
   sudo omarchy-boot-secure disable
   ```

Tumatanggi ang `omarchy-boot-secure disable` habang iniuulat pa ng firmware na naka-enable ang Secure Boot kaya hindi mo aksidenteng maiiwan ang makina mo na hindi makapag-boot. Kapag na-disable na, maaari mong opsyonal na i-restore ang mga factory key sa BIOS at saka i-boot ang Windows para i-resume ang BitLocker.

### Pag-troubleshoot

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Alisin ang nakalistang `*-dkms` package at natitirang directory sa ilalim ng `/var/lib/dkms`, o lumipat sa isang prebuilt signed package tulad ng `linux-omarchy-nvidia-open` o `linux-omarchy-nvidia-580xx`, saka muling patakbuhin ang `sudo omarchy-boot-secure --check`.
- **`File is immutable: .../KEK-...` or `db-...`:** Ang `PK` lamang ang nabura. Gamitin ang firmware option na nagbubura ng **lahat** ng Secure Boot key, mag-reboot, at muling subukan ang `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` or `Signed systemd-boot loader has an extra signature`:** I-untrack ang iniulat na path gamit ang `sudo sbctl remove-file <path>`, muling i-install ang `linux-omarchy` o `systemd-boot-omarchy-signed`, patakbuhin ang `sudo omarchy-boot-rebuild`, at muling subukan.
- **`Omarchy Secure Boot is enabled` habang nagfa-factory reset o nagre-restore ng lumang snapshot:** I-off ang Secure Boot sa firmware at patakbuhin muna ang `sudo omarchy-boot-secure disable`.

## Mga Signing Key

Ang public key para sa lahat ng ISO signature at Omarchy repo package ay `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([i-verify sa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Nilalaman din ito ng `omarchy/omarchy-keyring` package at gagamitin ito para ma-rollout nang walang problema ang anumang posibleng update.

Makikita mo ang signature para sa anumang ISO release sa pamamagitan ng pagdagdag ng `.sig` sa URL nito, tulad ng `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
