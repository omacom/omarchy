# Seguridad

Sineseryoso nang lubos ng Omarchy ang seguridad. Ito ay ginawa para maging isang operating system na magagamit mo para gumawa ng _Real Work_ sa _Real World_, kung saan ang pagkawala ng laptop ay hindi maaaring humantong sa isang emergency sa seguridad. Mula sa simula, nang wala kang kailangang i-set up:

- **Ine-encrypt ng kasalukuyang Omarchy ISO ang iyong system at mga file.** Gumagamit ito ng LUKS, ang karaniwang disk encryption sa Linux. Pinoprotektahan ng password ng iyong disk ang iyong mga file kung mawala o manakaw ang iyong computer. Maaaring na-setup ang mas lumang mga install nang walang encryption.
- **Naka-on ang firewall.** Hinaharangan ang lahat ng papasok na traffic maliban sa kaunting kailangan ng home network. Tingnan ang [ang firewall](#the-firewall).
- **Mabilis dumating ang mga security fix.** Ang Arch, ang distribution na pinagbatayan ng Omarchy, ay isang rolling distribution, kaya available ang fix para sa anumang vulnerability sa sandaling ma-package ito. Patakbuhin ang `omarchy update` at makukuha mo na ito.
- **Nagmumula ang iyong software sa maikling listahan ng mga source.** Tingnan ang [kung saan nagmumula ang iyong software](#where-your-software-comes-from).

Ang natitirang bahagi ng kabanatang ito ay tungkol sa mga maaari mong baguhin: ang iyong mga password, kung kailan humihingi ang machine ng mga ito, kung paano ipasa ang isang machine, at ang Secure Boot. Para sa login gamit ang fingerprint at FIDO2, tingnan ang [pagpapatunay ng hardware](38-hardware-authentication.md).

## Pagpapalit ng iyong mga password

May dalawang password ang isang naka-encrypt na install: ang isa ay nag-a-unlock ng drive sa boot, ang isa pa ay para sa login at `sudo`. Ginagawa ng setup na pareho ang mga ito, at sabay na binabago ng _Update > Password_ sa menu ng Omarchy (`Super + Space`) ang dalawa, kaya mananatiling pareho ang mga ito. Hihingin nito ang kasalukuyang password ng drive, pagkatapos ang bago, babaguhin ang sa drive, at pagkatapos ay ise-set ang iyong login password para tumugma.

- Sa machine na walang drive encryption, ang login password mo lang ang babaguhin nito.
- Kung maantala ang isang pagpapalit, patakbuhin muli ang _Update > Password_. Hihingin nito ang password na nag-a-unlock ng drive ngayon, tatapusin ang pagpapalit, at ise-set dito ang iyong login password.
- Para palitan ang password ng isa pang naka-encrypt na drive, patakbuhin ang `omarchy drive password` sa isang terminal.

## Sudo na walang password

Minsan gusto mong tumigil na sa paghingi ang `sudo`, kadalasan kapag may AI agent na gumagawa ng mahabang trabaho sa system para sa iyo. Itatanong ng _Setup > Security > Passwordless Sudo_ kung gaano katagal papayagan ang access: **15 minuto**, **1 Oras**, **1 Araw**, o **Permanente**. May lalabas na pulang warning icon sa tabi ng iba pang mga indicator sa top bar habang aktibo ang access. I-click ito o patakbuhin muli ang command para i-off ang access. Maaari ka ring magpasa ng sarili mong bilang ng minuto (mula 1 hanggang 1440) gamit ang `omarchy security passwordless sudo 30`, o gamitin ang `omarchy security passwordless sudo permanent`.

Awtomatikong mag-e-expire ang may taning na access, kabilang na kaagad pagkatapos mag-resume mula sa isang suspend na lumampas sa deadline. Tatapusin ito nang maaga ng pag-restart ng computer. Mananatili ang permanenteng access kahit pagkatapos ng mga reboot at mananatiling naka-enable hanggang i-disable mo ito.

Maaaring tapusin nang maaga ng isang Omarchy update ang may taning na access. At kung mag-ulat ang command ng error sa authorization o cleanup, ayusin ito bago subukang muli: hindi nangangahulugang naka-off ang passwordless access dahil sa isang error.

Maging malinaw ka tungkol dito: habang naka-on ito, anumang tumatakbo bilang iyong user ay maaaring gumawa ng kahit ano bilang root nang hindi tinatanong. Iyon ang buong punto, at iyon din ang buong panganib.

## Login na walang password

Kailangang magsimula ang ilang machine nang walang taong magta-type ng password ng disk: isang remote machine, isang home server, o isang ibinigay mo sa isang agent. Naglalagay ang _Setup > Security > Passwordless Login_ ng key na nag-a-unlock ng disk sa boot image, kaya direktang magbu-boot ang machine papunta sa iyong desktop, para sa **Susunod na boot**, sa **Susunod na 3 boot**, o **Palagi**. Titigil na rin ang paggising mula sa sleep sa paghingi ng iyong password. Patakbuhin itong muli para i-off ito, na mag-aalis ng key mula sa disk.

Habang naka-on ito, hindi na pinoprotektahan ng encryption ang machine laban sa sinumang kumuha nito: kasama nito ang key sa paglalakbay. I-on ito lamang hangga't kailangan mo ito. (Para sa hands-off na pag-install ng ganoong mga machine, tingnan ang [mga unattended install](06-unattended-installs.md).)

## Mga SSH key

Bawat computer na may TPM, ang security chip na nakapaloob sa karamihan ng laptop mula pa noong 2016, ay maaaring magkaroon ng sarili nitong SSH key, na nakatali sa chip na iyon. Walang sikreto ang kinokopya kailanman sa pagitan ng iyong mga computer, at ang pagkawala ng laptop ay nangangahulugang pag-aalis ng isang key. Patakbuhin ang `omarchy security ssh key` para makita ang public key ng computer na ito. Sa unang pagkakataon, gagawa ito ng isa.

Gumagana ang key nang walang passphrase o prompt, at walang silbi ang file nito sa anumang ibang machine, kaya hindi ito maaaring kopyahin at gamitin sa ibang lugar. Magagamit pa rin ito ng isang program na tumatakbo bilang ikaw sa computer na ito habang tumatakbo ito. ECDSA ang mga TPM key, hindi Ed25519, na tinatanggap ng GitHub at OpenSSH.

Ang computer na walang TPM, tulad ng Apple Silicon Mac, ay hindi nakakakuha ng key mula sa Omarchy. Magdala ka ng sarili mo, na may passphrase.

Para gamitin ang key sa pagitan ng iyong mga computer, mag-sign in gamit ang `gh auth login` para ipakita ang Publish at Revoke sa SSH menu.

1. Piliin ang _Setup > Security > SSH > Publish SSH Key to GitHub_ sa bawat computer, o patakbuhin ang `omarchy security ssh publish`. Gagawa ito ng key kung wala pa, kokopyahin ito, at bubuksan ang page ng GitHub para sa pagdaragdag nito. Bigyan ito ng pamagat gamit ang pangalan ng computer, para makilala mo ang mga ito. Iyon din ang nagpapahintulot sa iyong mag-`git push` sa pamamagitan ng SSH.
2. Sa computer na gusto mong i-log in, piliin ang _Setup > Security > SSH > Allow SSH Logins_ at piliing kunin ang iyong mga key mula sa GitHub.
3. Kapag nagdagdag o nagretiro ka ng computer, piliin ang _Setup > Security > SSH > Sync SSH Keys from GitHub_ (o patakbuhin ang `omarchy security ssh sync`) sa mga computer na nilo-log in mo. Idaragdag nito ang mga key na na-publish mula noon at aalisin ang mga tinanggal mo mula sa GitHub. Hindi gagalawin ang mga key na ikaw mismo ang nagdagdag. Naka-pin ang bawat account sa GitHub account ID nito, kaya kung may ibang taong kumuha ng iyong username kailanman, tatanggi ang sync sa halip na papasukin ang kanilang mga key. Pagkatapos mong palitan ang pangalan ng sarili mong account, i-sync ang bagong pangalan.

Para magretiro ng computer, o putulin ang isa na nawala mo, piliin ang _Setup > Security > SSH > Revoke SSH Key on GitHub_ (o patakbuhin ang `omarchy security ssh revoke`). Bubuksan nito ang page ng GitHub ng iyong mga key at ipapakita ang fingerprint ng computer na ito, para matanggal mo ang tamang key, pagkatapos ay mag-sync tulad sa hakbang 3. Kung tatanggalin mo ang huling key sa iyong GitHub account, tatanggi ang sync sa halip na i-lock out ka, kaya alisin nang manu-mano ang linyang `github:` nito mula sa `~/.ssh/authorized_keys`.

Kung ang bawat key sa isang naka-sync na account ay mayroon nang mga lokal na SSH restriction, itatala ng sync ang GitHub account ID nito sa isang komentong `# omarchy-ssh-sync` sa `~/.ssh/authorized_keys`. Alisin ang komentong iyon para tumigil sa pag-sync habang pinapanatili ang iyong mga restricted key.

Inaalis ng GitHub ang mga key na hindi pa nagagamit dito sa loob ng isang taon. Ang computer na tanging naglo-log in lamang sa iba mong mga computer ay mawawala sa ganoong paraan, at aalisin ng susunod na sync ang access nito.

## SSH agent

Sa computer na may TPM, nagpapatakbo ang Omarchy ng SSH agent mula sa simula: ang TPM agent, na humahawak ng key ng computer na ito. Ang iba pang key na idinaragdag mo gamit ang `ssh-add` ay mapupunta sa sariling agent ng OpenSSH sa likod nito, kaya isang agent ang nagsisilbi sa dalawa, at isang beses kada login mo lang ita-type ang passphrase ng isang key.

Kung dati mong na-setup ang mas lumang gcr agent, hindi ito ginalaw ng Omarchy. Piliin ang _Setup > Security > SSH > Switch SSH to TPM_ para lumipat, pagkatapos ay mag-log out at mag-log in muli. Gagawa ito ng key ng computer na ito, at kung ipinapadala ng `~/.ssh/config` ang ssh sa gcr, ituturo nito ang linyang iyon sa TPM agent at pananatilihin ang lumang file bilang `~/.ssh/config.bak`. Patakbuhin ang `ssh-add path/to/private-key` pagkatapos ng bawat login para i-unlock ang key na dating ina-unlock ng gcr mula sa iyong keyring.

Kung gumagamit ka ng 1Password para sa SSH, ipinapadala ng linyang `IdentityAgent` nito sa `~/.ssh/config` ang ssh nang lampas sa key ng computer na ito, at sinasabi ito ng `omarchy security ssh key`. Alisin ang linyang iyon para gamitin ang TPM key, o panatilihin ang dalawa: ipinapakita ng `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` kung paano pahintulutan ang TPM agent na maabot din ang mga key ng 1Password.

## Ang firewall

Naka-on ang firewall bilang default at hinaharangan ang lahat ng papasok na traffic, na may ilang eksepsiyon:

| Pinapayagang pumasok | Bakit |
| --- | --- |
| Port 53317 | Pagbabahagi ng file ng [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Hinahayaan ang mga printer at iba pang device sa iyong network na mahanap ang isa't isa. Inaanunsyo rin nito ang pangalan ng iyong computer doon. |
| Ping, DHCP, at UPnP discovery | Mga karaniwang allowance ng UFW, kabilang ang pagkuha ng address mula sa iyong router |
| Mga DNS query mula sa mga Docker container | Tinatanggap lamang sa Docker bridge address (172.17.0.1), ang sariling resolver ng computer, mula sa mga private address range na ibinibigay ng Docker sa mga container nito |

Dalawa pang bagay ang naka-lock down na maaaring inaasahan mong bukas:

- **Naka-off ang SSH** hanggang i-on mo ito sa pamamagitan ng _Setup > Security > SSH > Allow SSH Logins_, na nag-a-authorize ng iyong SSH key, nag-o-off ng mga password login, at saka lamang bubuksan ang port 22 (may rate limit laban sa brute force). I-o-off itong muli ng _Stop SSH Logins_ sa parehong menu.
- **Hindi maaaring aksidenteng magbukas ang Docker ng mga port sa mundo.** Ginagamit ng Omarchy ang setup na [ufw-docker](https://github.com/chaifeng/ufw-docker) para hindi ma-expose ang iyong mga container.

## Kung saan nagmumula ang iyong software

Bilang default, umaasa lamang ang Omarchy sa mga package mula sa sariling core/extra/multilib repository ng Arch (sa Arch Linux ARM sa mga ARM machine) at sa sarili nitong Omarchy Package Repository. Maaari kang mag-install ng software mula sa AUR, ngunit hindi ito ginagawa ng base install. Ilang opsyonal na install lamang, tulad ng mga third-party browser, ang kumukuha mula sa AUR.

Naka-host ang distribution infrastructure ng Omarchy (ang mga ISO, ang mga Omarchy package, ang Arch mirror) sa CDN ng Cloudflare, sa likod ng DDoS protection nito, na nagpapanatili ritong available. Naka-sign ang lahat, tingnan ang [mga signing key](#signing-keys).

## Pagpasa ng machine na nagamit mo na

Kung ibibigay mo ang iyong machine sa ibang tao, hindi mo kailangang i-reinstall ito. Patakbuhin ang _Remove > Factory Reset_ sa menu ng Omarchy, i-type ang `reset` para kumpirmahin, ilagay ang password ng drive encryption mo kung hingin, at mag-reboot.

Binubura nito ang bawat user account at lahat ng nasa `/home`, itinatapon ang lahat ng package at pagbabago sa system na ginawa mo mula noong installation, at nililinis ang identity ng machine: mga network connection, host key, at lahat. Ang babalik ay ang setup wizard mula sa unang boot, handa para ilagay ng bagong may-ari ang sarili nilang pangalan at isang password, na nag-a-unlock din ng drive kung naka-encrypt ito.

Tatlong bagay na dapat malaman muna:

- Gumagana ito sa pamamagitan ng pag-restore ng baseline [snapshot](48-system-snapshots.md) na kinukuha ng installer, kaya available lamang ito sa mga machine na na-install mula sa Omarchy ISO.
- Hindi secure erase ang factory reset. Sa hindi naka-encrypt na drive, binubura nito ang iyong mga file, at sa naka-encrypt, binabago nito ang password nang hindi muling ine-encrypt ang naroon. Kung sensitibo ang data, gamitin ang secure erase procedure ng manufacturer ng drive bago mag-reinstall at ipasa ang machine.
- Kung in-on mo ang Secure Boot, [i-off ito](#turn-off-secure-boot) bago ang reset. Ang machine na inilipat sa systemd-boot para sa Secure Boot ay babalik sa orihinal nitong bootloader, kaya ang susunod na may-ari nito ay magse-setup ng Secure Boot mula sa simula.

## Mga Signing Key

Naka-sign ang bawat Omarchy ISO at package, kaya masusuri mo na ang na-download mo ay ang inilathala ng Omarchy. Ang public key para sa lahat ng ISO signature at Omarchy repo package ay `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([i-verify sa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Nilalaman din ito ng package na `omarchy/omarchy-keyring`, at ito ang paraan kung paano makakarating sa iyong machine ang anumang pagbabago ng key sa hinaharap.

Mahahanap mo ang signature para sa anumang ISO release sa pamamagitan ng pagdaragdag ng `.sig` sa URL nito, tulad ng `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Nagsisimula ang mga ISO ng China edition sa `omarchy-cn` sa halip, tulad ng `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Pinapasuri ng Secure Boot sa iyong computer na naka-sign ang bootloader (ang maliit na program na nagpapasimula ng Omarchy) at ang kernel bago nito pasimulan ang mga ito, kaya walang na-tamper ang maaaring mag-load sa boot. Hindi mo ito kailangan para sa pang-araw-araw na paggamit, ngunit kailangan ito ng ilang laro, tulad ng [Fortnite](23-gaming.md#fortnite).

Gumagana ito sa karamihan ng Intel at AMD PC, at sa mga UEFI ARM64 machine na may TPM 2.0, ARM SMMU, at ang naka-sign na ARM64 kernel (`linux-omarchy-efi-signed`, tulad ng mga sinusuportahang Snapdragon laptop). Hindi ito available sa mga Mac, sa Raspberry Pi, sa Steam Deck, sa HP ZBook Ultra G3a 16, o sa mga ARM machine na walang TPM 2.0 o UEFI Secure Boot key management. Kailangan ng ZBook ng workaround para sa sleep na sumasalungat sa Secure Boot.

Ang pinakamadaling paraan para i-setup ito ay ang _Setup > Security > Secure Boot_ sa menu ng Omarchy (`Super + Space`), na gagabay sa iyo sa setup at muling bubukas pagkatapos ng bawat reboot. Kung wala ang menu item na iyon, hindi available ang Secure Boot sa install na ito. Ang mga hakbang sa ibaba ay ang parehong bagay na ginawa nang manu-mano. Sa mga MSI board, tingnan din ang firmware preset sa hakbang 4 ng [I-on ang Secure Boot](#turn-on-secure-boot).

Ilang hakbang ang nangyayari sa iyong mga UEFI setting, ang firmware setup screen na dating tinatawag na BIOS. Direktang magre-restart ang `systemctl reboot --firmware-setup` papunta rito.

### Bago ka magsimula

Alamin kung ano ang isusuko mo:

- Hindi gumagana ang hibernation habang naka-on ang Secure Boot.
- Hindi maibabalik ang ilang mas lumang snapshot.

Pagkatapos ay suriin ang bawat isa sa mga ito:

- **Windows na may BitLocker?** [I-suspend ang BitLocker](#windows-and-bitlocker) bago baguhin ang anuman sa iyong mga UEFI setting.
- **Napapanahon ba?** Patakbuhin ang `omarchy update` at mag-reboot kung hihilingin nito sa iyo.
- **Naka-on ba ang TPM 2.0 at IOMMU?** Sa iyong mga UEFI setting, i-on ang **TPM 2.0**, ang security chip sa iyong computer (madalas tinatawag na Intel PTT o AMD fTPM), at ang **IOMMU**, na naglalagay ng harang sa kung ano ang maaaring maabot ng mga device sa memory (Intel VT-d o AMD-Vi).
- **Maaari mo bang i-clear ang mga Secure Boot key?** Kailangang pahintulutan ito ng iyong mga UEFI setting. Ang ilang laptop, tulad ng maraming Razer Blade, ay hindi, at hindi pa makakagamit ng Secure Boot.
- **Nasa Limine pa rin ba na may MBR disk?** Bago makalipat ang Omarchy sa systemd-boot para sa Secure Boot, kailangang gumamit ng GPT ang disk na naglalaman ng iyong EFI system partition. Titigil ang paglipat bago gumawa ng mga pagbabago kung makakita ito ng MBR (`dos`).
- **Aling bootloader?** Patakbuhin ang `omarchy boot backend`. Kung sasabihin nitong `limine`, kailangan mong gamitin ang menu sa halip na ang mga hakbang sa ibaba, dahil ililipat muna nito ang iyong computer sa systemd-boot, ang bootloader na kailangan ng Secure Boot. Nangangailangan iyon ng dalawang reboot at hindi maaaring i-undo. Buburahin ng paglipat ang iyong mas lumang mga snapshot, at maaaring mawala ang Windows sa boot menu, kaya tiyaking kayang pasimulan ng sariling boot menu ng iyong computer ang Windows bago ka magsimula.

### I-on ang Secure Boot

1. Suriin kung handa na ang iyong computer.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kung wala itong ipi-print, handa ka na. Kung mag-ulat ito ng problema, ayusin ito (tingnan ang [Pag-troubleshoot](#troubleshooting)) at patakbuhin muli ang check.

2. Kung na-setup mo na ang Omarchy Secure Boot at pinanatili ang mga key nito, o pinamamahalaan mo ang iyong mga key gamit ang `sbctl`, lumaktaw sa hakbang 3. Kung umaasa ka sa iba pang custom na Secure Boot key, huminto rito at makipag-ugnayan sa sinumang namamahala ng mga key na iyon. Maaaring pigilan ng pag-clear sa mga ito ang pag-boot ng isa pang operating system. Kung hindi, mag-reboot papunta sa iyong mga UEFI setting gamit ang `systemctl reboot --firmware-setup`, i-clear ang lahat ng Secure Boot key tulad ng ipinapakita sa talahanayan sa ibaba, pagkatapos ay i-save at lumabas.

3. Pagbalik sa Omarchy, i-enroll ang mga Secure Boot key:

   ```bash
   sudo omarchy boot secure enable
   ```

   Sa Snapdragon X2 HP OmniBook Ultra 14, direktang mag-reboot papunta sa mga UEFI setting gamit ang `systemctl reboot --firmware-setup` at i-set ang **Secure Boot** sa **Enabled** bago i-boot ang Omarchy. Sa unang boot kaagad pagkatapos ng **Clear All Secure Boot Keys**, maaaring burahin ng HP firmware nang isang beses ang mga bagong na-enroll na key (kahit direktang pumasok sa UEFI); kung ipinapakita pa rin ng UEFI ang **Platform Key: Not Enrolled**, lumabas nang hindi nagse-save, mag-enroll muli nang isang beses, pagkatapos ay i-enable ang **Secure Boot** sa UEFI. Sa iba pang modelo, mag-reboot nang normal.

4. Karamihan ng computer ay kusang nag-o-on ng Secure Boot pagkatapos nito. Kung hindi ganoon ang sa iyo, i-on ito sa iyong mga UEFI setting. Sa mga ASUS board, i-set din ang **OS Type** sa **Windows UEFI Mode**.

   Sa mga MSI board, kung may opsyong **Secure Boot Preset** ang iyong mga UEFI setting, tiyaking naka-set ito sa **Maximum Security**, kahit awtomatikong nag-on ang Secure Boot. Gawin ito bago ipagpatuloy ang BitLocker kung sinuspinde mo ito. Maaaring pahintulutan ng preset na **Hardware/OS Compatibility** ang mga boot component na nabibigo sa mga signature check.

5. Suriin na gumagana ito. Dapat sabihin ng bawat linya ang `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kung sinuspinde mo ang BitLocker, mag-boot sa Windows at [i-on itong muli](#windows-and-bitlocker).

### Pag-clear ng mga Secure Boot key

Piliin ang opsyong nagki-clear ng **lahat** ng key. Huwag piliin ang **Restore Factory Keys**, **Reset All Keys**, o **Reset BIOS Defaults**. Nag-iiba ang mga pangalan ng menu sa pagitan ng mga modelo, kaya tingnan ang manual ng iyong computer kung hindi mo ito mahanap.

| Brand | Saan ito mahahanap |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: i-enable ang **Custom Mode**, pagkatapos ay **Delete All Keys**. Iwanang naka-on ang Custom Mode. Sa mga model na may InsydeH2O _Security_ menu (tulad ng XPS 13 DX13260), i-set ang **Secure Boot** sa **Enabled**, ang **Select Secure Mode** sa **Audit Mode**, pagkatapos sa ilalim ng _Expert Key Management_ i-enable ang **Custom Mode** at i-set ang **Delete all Keys** sa **YES**; tanggapin ang anumang confirmation code na ipapakita sa reboot. Tingnan ang [Pag-troubleshoot](#troubleshooting). Kung mananatiling itim ang screen sa startup pagkatapos sa isang desktop na may graphics card, isaksak ang monitor sa motherboard sa halip. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Sa ilang modelo, hindi nililinis ng **Reset to Setup Mode** ang lahat ng ito. |
| **ASUS** | _Boot > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, pagkatapos ay _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, i-off ang **Provision Factory Default Keys**, pagkatapos ay _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, pagkatapos ay _Key Management > Reset to Setup Mode_. Sumagot ng hindi kung aalukin nitong **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, pagkatapos ay _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ sa OmniBook): **Clear All Secure Boot Keys**, pagkatapos ay kumpirmahin kapag nag-reboot ka. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Iwanang naka-on ang **Enforce Secure Boot**. |

### Windows at BitLocker

Ang BitLocker ay disk encryption ng Windows, at maaari nitong hingin ang recovery key nito kapag nagbago ang boot setup. Kaya kung gumagamit ka rin ng Windows na may BitLocker, i-suspend ito habang sine-setup mo ang Secure Boot. (Sapat na rito ang pag-suspend. Iba ang pag-install ng Omarchy sa tabi ng Windows: para roon, kailangang [ganap na i-off](04-dual-boot-install.md#bitlocker) ang BitLocker.)

Una, i-save ang iyong 48-digit recovery key sa lugar na iba sa computer na ito. Pagkatapos, bago baguhin ang anumang UEFI setting, magbukas ng terminal bilang administrator sa Windows at patakbuhin:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kapag handa ka nang i-on muli ang BitLocker, pasimulan ang Windows mula sa sariling boot menu ng iyong computer at patakbuhin ito sa isang administrator terminal.

```powershell
manage-bde -protectors -enable C:
```

### I-off ang Secure Boot

1. Kung gumagamit ka ng Windows na may BitLocker, [i-suspend muna ito](#windows-and-bitlocker).
2. Mag-reboot papunta sa iyong mga UEFI setting gamit ang `systemctl reboot --firmware-setup` at i-set ang **Secure Boot** sa **Disabled**.
3. Pagbalik sa Omarchy, patakbuhin:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kung sinuspinde mo ang BitLocker, mag-boot sa Windows at [i-on itong muli](#windows-and-bitlocker).

### Pag-troubleshoot

| Problema | Ayos |
|---|---|
| Binabanggit ng check ang mga DKMS module | Ang mga DKMS module ay mga driver na ang computer mo mismo ang bumuo, at hindi maiko-load ng Secure Boot ang mga iyon. Alisin ang package na `-dkms` na pinapangalanan nito at ang natitirang folder nito sa `/var/lib/dkms`, o palitan ito ng naka-sign na bersyon ng Omarchy, tulad ng `linux-omarchy-nvidia-open` para sa `nvidia-open-dkms`. Para sa mga Xbox controller, patakbuhin ang `omarchy install gaming xbox-controllers`. Kailangan ng mga naka-sign na driver na ang `linux-omarchy` ang iyong tanging kernel, at hindi pinipigilan sa mga update. |
| Nawawala ang TPM 2.0 | I-on ang **TPM 2.0** (Intel PTT o AMD fTPM) sa iyong mga UEFI setting. Kung may PCR bank setting, piliin ang **SHA-256**. |
| Hindi available ang IOMMU | I-on ang **Intel VT-d** o **AMD-Vi** sa iyong mga UEFI setting. |
| `iommu.passthrough=0 missing or overridden` | Patakbuhin ang `sudo omarchy boot rebuild` at mag-reboot. |
| Error na `immutable` key habang nag-e-enroll | Maaaring isang key lamang ang na-clear ng iyong firmware. Kung nagse-setup ka gamit ang mga bagong key, gamitin ang opsyong nagki-clear ng **lahat** ng Secure Boot key. |
| Paulit-ulit na hinihiling ng setup na i-clear mo ang mga key, o **Audit Mode** lamang ang inaalok ng UEFI | Sa apektadong Dell firmware, i-clear ang lahat ng Secure Boot key at piliin ang **Audit Mode** sa UEFI. Sa XPS 13 DX13260 InsydeH2O firmware (tab na _Security_), i-set ang **Secure Boot** sa **Enabled**, ang **Select Secure Mode** sa **Audit Mode**, pagkatapos sa ilalim ng _Expert Key Management_ i-set ang **Custom Mode** sa **Enabled** at ang **Delete all Keys** sa **YES**, at tanggapin ang confirmation code na ipapakita sa reboot. Mananatiling naka-off ang pagpapatupad ng Secure Boot habang nasa Audit Mode ang firmware. I-boot ang Omarchy at buksan ang _Setup > Security > Secure Boot_. Piliin ang **Re-enroll Secure Boot keys** kung iaalok, pagkatapos ay kumpirmahin ang **Enable Secure Boot now?** at sundin ang mga tagubilin sa reboot ng wizard. |
| `SecureBoot=0` pagkatapos mag-reboot | I-on ang **Secure Boot** sa iyong mga UEFI setting. Sa mga ASUS board, i-set din ang **OS Type** sa **Windows UEFI Mode**. |
| Error na `extra signature` | Muling pinirmahan ng isa pang tool, tulad ng `sbctl sign`, ang mga boot file ng Omarchy. Patakbuhin ang `sudo omarchy boot secure status` at gamitin ang `sudo sbctl remove-file <path>` para sa bawat path na nakalista sa linyang `sbctl tracking`. Kung pinapangalanan ng error ang kernel, i-reinstall ito gamit ang `sudo pacman -S linux-omarchy`. Kung pinapangalanan nito ang loader, patakbuhin ang `sudo pacman -S systemd-boot-omarchy-signed`. Pagkatapos ay patakbuhin ang `sudo omarchy boot rebuild`. Huwag gamitin ang `sbctl sign` sa mga file ng Omarchy. |
| Tumangging tumakbo ang factory reset o snapshot restore | [I-off muna ang Secure Boot](#turn-off-secure-boot). |
