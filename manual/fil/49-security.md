# Seguridad

Sineseryoso ng Omarchy ang seguridad nang lubos. Ito ay ginawang operating system na magagamit mo para sa _Real Work_ sa _Real World_, kung saan hindi maaaring mauwi sa emergency sa seguridad ang pagkawala ng laptop. Agad pagka-install, at wala ka nang kailangang i-set up:

- **Ine-encrypt ng kasalukuyang Omarchy ISO ang iyong system at mga file.** Gumagamit ito ng LUKS, ang karaniwang disk encryption sa Linux. Pinoprotektahan ng password ng disk mo ang iyong mga file kung mawala o manakaw ang computer mo. Maaaring na-set up ang mas lumang mga install nang walang encryption.
- **Naka-on ang firewall.** Hinaharangan ang lahat ng papasok na traffic maliban sa kaunting kailangan ng home network. Tingnan [ang firewall](#the-firewall).
- **Mabilis dumating ang mga security fix.** Ang Arch, ang distribution na pinagbatayan ng Omarchy, ay rolling distribution, kaya available ang fix para sa anumang vulnerability sa sandaling ma-package ito. Patakbuhin ang `omarchy update` at makukuha mo na ito.
- **Nagmumula ang iyong software sa maikling listahan ng mga source.** Tingnan [kung saan nanggagaling ang iyong software](#where-your-software-comes-from).

Ang natitirang bahagi ng kabanatang ito ay tungkol sa maaari mong baguhin: ang iyong mga password, kung kailan humihingi ang machine ng mga ito, kung paano ipapasa ang isang machine, at ang Secure Boot. Para sa fingerprint at FIDO2 login, tingnan ang [pagpapatunay ng hardware](38-hardware-authentication.md).

## Pagpapalit ng iyong mga password

May dalawang password ang isang encrypted na install: ang isa ay nag-a-unlock ng drive sa boot, at ang isa ay para sa login at `sudo`. Ginagawa ng Setup na pareho ang mga ito, at sabay na binabago ng _Update > Password_ sa Omarchy menu (`Super + Space`) ang dalawa, kaya mananatiling pareho ang mga ito. Hihingi ito ng kasalukuyang password ng drive, pagkatapos ay ng bago, babaguhin ang sa drive, at pagkatapos ay ise-set ang iyong login password para tumugma rito.

- Sa machine na walang drive encryption, ang login password mo lang ang binabago nito.
- Kung maantala ang isang pagpapalit, patakbuhin muli ang _Update > Password_. Hihingi ito ng password na nag-a-unlock ng drive ngayon, tatapusin ang pagpapalit, at ise-set dito ang iyong login password.
- Para palitan ang password ng isa pang encrypted drive, patakbuhin ang `omarchy drive password` sa terminal.

## Sudo na walang password

Minsan gusto mong tumigil ang `sudo` sa pagtatanong, kadalasan kapag may AI agent na gumagawa ng mahabang trabaho sa system para sa iyo. Ino-on ito ng _Setup > Security > Passwordless Sudo_, at mananatili itong naka-on, kahit pa sa mga reboot, hanggang patayin mo ito. May pulang warning icon na nakaupo katabi ng iba pang indicator sa top bar sa buong panahon. I-click ito, o patakbuhin muli ang command, para patayin ang passwordless sudo. Mula sa terminal, ito ay `omarchy security passwordless sudo`.

Kung mag-ulat ang command ng authorization o cleanup error, lutasin ito bago subukang muli: hindi ibig sabihin ng error na naka-off ang passwordless sudo.

Maging malinaw ang pananaw mo rito: habang naka-on ito, kayang gawin ng anumang tumatakbo bilang user mo ang anumang bagay bilang root nang hindi tinatanong. Iyon ang buong punto, at iyon din ang buong panganib.

## Login na walang password

Kailangang magsimula ang ilang machine nang walang taong magta-type ng password ng disk: isang remote machine, home server, o machine na ipinasa mo sa isang agent. Naglalagay ang _Setup > Security > Passwordless Login_ ng key na nag-a-unlock ng disk sa boot image, kaya dumidiretso ang machine sa pag-boot papunta sa iyong desktop. Titigil din ang paggising mula sa sleep sa paghingi ng iyong password. Mananatili itong naka-on, na may pulang warning icon sa top bar, hanggang i-click mo ang icon na iyon o patakbuhin mo itong muli para patayin ito, na mag-aalis ng key mula sa disk.

Habang naka-on ito, hindi na pinoprotektahan ng encryption ang machine laban sa sinumang kumuha nito: kasama nitong naglalakbay ang key. I-on lang ito hangga't kailangan mo ito. (Para sa hands-off na pag-install ng mga ganoong machine, tingnan ang [mga unattended install](06-unattended-installs.md).)

## Mga SSH key

Ang bawat computer na may TPM, ang security chip na naka-built-in sa karamihan ng laptop simula noong 2016, ay maaaring magkaroon ng sarili nitong SSH key, na nakatali sa chip na iyon. Walang lihim na kinokopya sa pagitan ng iyong mga computer, at ang pagkawala ng laptop ay nangangahulugang pag-aalis ng isang key. Patakbuhin ang `omarchy security ssh key` para makita ang public key ng computer na ito. Sa unang pagkakataon, gagawa ito ng isa.

Gumagana ang key nang walang passphrase o prompt, at walang silbi ang file nito sa anumang ibang machine, kaya hindi ito makokopya at magagamit sa ibang lugar. Kaya pa rin itong gamitin ng programang tumatakbo bilang ikaw sa computer na ito habang tumatakbo ito. ECDSA ang mga TPM key, hindi Ed25519, na tinatanggap ng GitHub at OpenSSH.

Walang key na nakukuha mula sa Omarchy ang computer na walang TPM, gaya ng Apple Silicon Mac. Magdala ka ng sarili mo, na may passphrase.

Para gamitin ang key sa pagitan ng iyong mga computer, mag-sign in gamit ang `gh auth login` para ipakita ang Publish at Revoke sa SSH menu.

1. Piliin ang _Setup > Security > SSH > Publish SSH Key to GitHub_ sa bawat computer, o patakbuhin ang `omarchy security ssh publish`. Gagawa ito ng key kung wala pang key, kokopyahin ito, at bubuksan ang page ng GitHub para sa pagdaragdag nito. Bigyan ito ng title gamit ang pangalan ng computer, para matukoy mo ang pagkakaiba ng mga ito. Iyon din ang magpapahintulot sa iyong mag-`git push` sa pamamagitan ng SSH.
2. Sa computer na gusto mong i-log in, piliin ang _Setup > Security > SSH > Allow SSH Logins_ at piliing kunin ang iyong mga key mula sa GitHub.
3. Kapag nagdagdag o nagretiro ka ng computer, piliin ang _Setup > Security > SSH > Sync SSH Keys from GitHub_ (o patakbuhin ang `omarchy security ssh sync`) sa mga kini-log in mo. Idinaragdag nito ang mga key na na-publish simula noon at inaalis ang mga binura mo mula sa GitHub. Hindi gagalawin ang mga key na ikaw mismo ang nagdagdag. Naka-pin ang bawat account sa GitHub account ID nito, kaya kung sakaling kunin ng ibang tao ang username mo, tatanggi ang sync sa halip na papasukin ang kanilang mga key. Pagkatapos mong palitan ang pangalan ng sarili mong account, i-sync ang bagong pangalan.

Para magretiro ng computer, o putulin ang access ng nawala mo, piliin ang _Setup > Security > SSH > Revoke SSH Key on GitHub_ (o patakbuhin ang `omarchy security ssh revoke`). Bubuksan nito ang page ng GitHub ng iyong mga key at ipapakita ang fingerprint ng computer na ito, para mabura mo ang tamang key, pagkatapos ay mag-sync gaya ng nasa step 3. Kung buburahin mo ang huling key sa iyong GitHub account, tatanggi ang sync sa halip na i-lock out ka, kaya alisin mo nang mano-mano ang linyang `github:` nito mula sa `~/.ssh/authorized_keys`.

Kung may local SSH restriction na ang bawat key sa isang na-sync na account, itatala ng sync ang GitHub account ID nito sa isang `# omarchy-ssh-sync` comment sa `~/.ssh/authorized_keys`. Alisin ang comment na iyon para ihinto ang pag-sync habang pinapanatili ang iyong mga restricted key.

Inaalis ng GitHub ang mga key na hindi pa nagamit kasama nito sa loob ng isang taon. Ang computer na nagla-log in lang sa iba mo pang computer ay mawawala sa ganoong paraan, at aalisin ng susunod na sync ang access nito.

## SSH agent

Sa computer na may TPM, nagpapatakbo ang Omarchy ng SSH agent agad pagka-install: ang TPM agent, na humahawak sa key ng computer na ito. Ang iba pang key na idinaragdag mo gamit ang `ssh-add` ay napupunta sa sariling agent ng OpenSSH sa likod nito, kaya isang agent ang nagsisilbi sa dalawa, at isang beses kada login mo lang ita-type ang passphrase ng isang key.

Kung na-set up mo noon ang mas lumang gcr agent, hindi ito ginalaw ng Omarchy. Piliin ang _Setup > Security > SSH > Switch SSH to TPM_ para lumipat, pagkatapos ay mag-log out at mag-log in muli. Gagawa ito ng key ng computer na ito, at kung ipinapadala ng `~/.ssh/config` ang ssh sa gcr, ituturo ng linyang iyon ang TPM agent at pananatilihin ang lumang file bilang `~/.ssh/config.bak`. Patakbuhin ang `ssh-add path/to/private-key` pagkatapos ng bawat login para i-unlock ang key na dati ay ina-unlock ng gcr mula sa iyong keyring.

Kung gumagamit ka ng 1Password para sa SSH, ipinapadala ng linyang `IdentityAgent` nito sa `~/.ssh/config` ang ssh nang lampas sa key ng computer na ito, at sinasabi iyon ng `omarchy security ssh key`. Alisin ang linyang iyon para gamitin ang TPM key, o panatilihin ang dalawa: ipinapakita ng `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` kung paano pahintulutan ang TPM agent na maabot din ang mga key ng 1Password.

## Ang firewall

Naka-on ang firewall bilang default at hinaharangan ang lahat ng papasok na traffic, na may ilang exception:

| Pinapayagang pumasok | Bakit |
| --- | --- |
| Port 53317 | Pagbabahagi ng file ng [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Hinahayaan ang mga printer at iba pang device sa iyong network na mahanap ang isa't isa. Inaanunsyo rin nito ang pangalan ng computer mo roon. |
| Ping, DHCP, at UPnP discovery | Ang mga karaniwang allowance ng UFW, kabilang ang pagkuha ng address mula sa iyong router |
| Mga DNS query mula sa mga Docker container | Tinatanggap lang sa Docker bridge address (172.17.0.1), ang sariling resolver ng computer, mula sa mga private address range na ibinibigay ng Docker sa mga container nito |

Dalawa pang bagay ang naka-lock down na maaaring inaasahan mong bukas:

- **Naka-off ang SSH** hanggang i-on mo ito sa pamamagitan ng _Setup > Security > SSH > Allow SSH Logins_, na nag-o-authorize ng iyong SSH key, nag-o-off ng mga password login, at saka lang bubuksan ang port 22 (naka-rate limit laban sa brute force). Ino-off itong muli ng _Stop SSH Logins_ sa parehong menu.
- **Hindi aksidenteng makapagbubukas ang Docker ng mga port sa mundo.** Ginagamit ng Omarchy ang setup na [ufw-docker](https://github.com/chaifeng/ufw-docker) para hindi ma-expose ang iyong mga container.

## Kung saan nanggagaling ang iyong software

Bilang default, umaasa lang ang Omarchy sa mga package mula sa sariling core/extra/multilib repository ng Arch (sa Arch Linux ARM sa mga ARM machine) at sa sarili nitong Omarchy Package Repository. Maaari kang mag-install ng software mula sa AUR, pero hindi ginagawa iyon ng base install. Iilang optional install lang, gaya ng mga third-party browser, ang kumukuha mula sa AUR.

Ang distribution infrastructure ng Omarchy (ang mga ISO, ang mga Omarchy package, ang Arch mirror) ay naka-host sa CDN ng Cloudflare, sa likod ng DDoS protection nito, na nagpapanatili rito na available. Pirmado ang lahat, tingnan ang [mga susi sa pagpirma](#signing-keys).

## Pagpapasa ng makinang nagamit mo na

Kung ipapasa mo ang iyong machine sa ibang tao, hindi mo na kailangang i-reinstall ito. Patakbuhin ang _Remove > Factory Reset_ sa Omarchy menu, i-type ang `reset` para kumpirmahin, ilagay ang iyong drive encryption password kung hihingin, at mag-reboot.

Binubura niyon ang bawat user account at lahat ng nasa `/home`, itinatapon ang lahat ng package at pagbabago sa system na ginawa mo simula noong installation, at nililinis ang identity ng machine: mga network connection, host key, at lahat. Ang babalik ay ang setup wizard mula sa unang boot, handa para ilagay ng bagong may-ari nito ang sarili niyang pangalan at password, na nag-a-unlock din ng drive kung naka-encrypt ito.

Tatlong bagay na dapat malaman muna:

- Gumagana ito sa pamamagitan ng pag-restore ng baseline [snapshot](48-system-snapshots.md) na kinukuha ng installer, kaya available lang ito sa mga machine na na-install mula sa Omarchy ISO.
- Hindi secure erase ang factory reset. Sa unencrypted drive, binubura nito ang iyong mga file, at sa encrypted drive, binabago nito ang password nang hindi muling ine-encrypt ang naroon. Kung sensitibo ang data, gamitin ang secure erase procedure ng manufacturer ng drive bago mag-reinstall at ipasa ang machine.
- Kung in-on mo ang Secure Boot, [patayin ito](#turn-off-secure-boot) bago ang reset. Ang machine na inilipat sa systemd-boot para sa Secure Boot ay babalik sa orihinal nitong bootloader, kaya ise-set up ng susunod nitong may-ari ang Secure Boot mula sa simula.

## Mga Susi sa Pagpirma

Pirmado ang bawat Omarchy ISO at package, kaya masusuri mo na ang na-download mo ay ang inilathala ng Omarchy. Ang public key para sa lahat ng ISO signature at Omarchy repo package ay `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([beripikahin sa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Nilalaman din ito ng package na `omarchy/omarchy-keyring`, at iyon ang paraan kung paano makararating sa iyong machine ang anumang pagbabago ng key sa hinaharap.

Mahahanap mo ang signature para sa anumang ISO release sa pamamagitan ng pagdaragdag ng `.sig` sa URL nito, gaya ng `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Ang mga ISO ng China edition ay nagsisimula sa `omarchy-cn` sa halip, gaya ng `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Pinapasuri ng Secure Boot sa iyong computer na pirmado ang bootloader (ang maliit na program na nagsisimula ng Omarchy) at ang kernel bago simulan ang mga ito, kaya walang na-tamper na makakapag-load sa boot. Hindi mo ito kailangan para sa pang-araw-araw na paggamit, pero kailangan ito ng ilang laro, gaya ng [Fortnite](23-gaming.md#fortnite).

Gumagana ito sa karamihan ng Intel at AMD PC, at sa mga UEFI ARM64 machine na may TPM 2.0, ARM SMMU, at pirmadong ARM64 kernel (`linux-omarchy-efi-signed`, gaya ng mga sinusuportahang Snapdragon laptop). Hindi ito available sa mga Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, o mga ARM machine na walang TPM 2.0 o UEFI Secure Boot key management. Kailangan ng ZBook ng sleep workaround na sumasalungat sa Secure Boot.

Ang pinakamadaling paraan para i-set up ito ay ang _Setup > Security > Secure Boot_ sa Omarchy menu (`Super + Space`), na gumagabay sa iyo sa setup at muling bumubukas pagkatapos ng bawat reboot. Kung wala roon ang menu item na iyon, hindi available ang Secure Boot sa install na ito. Ang mga hakbang sa ibaba ay ang parehong bagay na ginawa nang mano-mano. Sa mga MSI board, suriin din ang firmware preset sa step 4 ng [Pagbukas ng Secure Boot](#turn-on-secure-boot).

Maraming hakbang ang nagaganap sa iyong mga UEFI setting, ang firmware setup screen na dating tinatawag na BIOS. Dumidiretso ang `systemctl reboot --firmware-setup` sa pag-restart papunta rito.

### Bago ka magsimula

Alamin kung ano ang isusuko mo:

- Hindi gumagana ang hibernation habang naka-on ang Secure Boot.
- Hindi maibabalik ang ilang mas lumang snapshot.

Pagkatapos ay suriin ang bawat isa sa mga ito:

- **Windows na may BitLocker?** [Isuspinde ang BitLocker](#windows-and-bitlocker) bago baguhin ang anuman sa iyong mga UEFI setting.
- **Napapanahon ba?** Patakbuhin ang `omarchy update` at mag-reboot kung hihingin nito.
- **Naka-on ba ang TPM 2.0 at IOMMU?** Sa iyong mga UEFI setting, i-on ang **TPM 2.0**, ang security chip sa iyong computer (madalas tinatawag na Intel PTT o AMD fTPM), at ang **IOMMU**, na naghihiwalay sa kung ano ang maaaring maabot ng mga device sa memory (Intel VT-d o AMD-Vi).
- **Maaari mo bang i-clear ang mga Secure Boot key?** Dapat pahintulutan ito ng iyong mga UEFI setting. Ang ilang laptop, gaya ng maraming Razer Blade, ay hindi, at hindi pa makakagamit ng Secure Boot.
- **Nasa Limine pa rin ba na may MBR disk?** Bago makalipat ang Omarchy sa systemd-boot para sa Secure Boot, dapat gumamit ng GPT ang disk na naglalaman ng iyong EFI system partition. Hihinto ang paglipat bago gumawa ng mga pagbabago kung makakita ito ng MBR (`dos`).
- **Aling bootloader?** Patakbuhin ang `omarchy boot backend`. Kung sabihin nitong `limine`, kailangan mong gamitin ang menu sa halip na ang mga hakbang sa ibaba, dahil inililipat muna nito ang iyong computer sa systemd-boot, ang bootloader na kailangan ng Secure Boot. Tumatagal iyon ng dalawang reboot at hindi na maaaring i-undo. Binubura ng paglipat ang iyong mas lumang mga snapshot, at maaaring mawala ang Windows sa boot menu, kaya tiyakin na kayang simulan ng sariling boot menu ng computer mo ang Windows bago ka magsimula.

### Pagbukas ng Secure Boot

1. Suriin kung handa na ang iyong computer.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kung wala itong i-print, handa ka na. Kung mag-ulat ito ng problema, ayusin ito (tingnan ang [Pag-troubleshoot](#troubleshooting)) at patakbuhin muli ang pagsusuri.

2. Kung na-set up mo na ang Omarchy Secure Boot at pinanatili mo ang mga key nito, o pinamamahalaan mo ang iyong mga key gamit ang `sbctl`, lumaktaw sa step 3. Kung umaasa ka sa iba pang custom Secure Boot key, huminto rito at makipag-ugnayan sa sinumang namamahala sa mga key na iyon. Ang pag-clear sa mga ito ay maaaring pumigil sa pag-boot ng ibang operating system. Kung hindi, mag-reboot papunta sa iyong mga UEFI setting gamit ang `systemctl reboot --firmware-setup`, i-clear ang lahat ng Secure Boot key gaya ng ipinapakita sa table sa ibaba, pagkatapos ay mag-save at lumabas.

3. Pagbalik sa Omarchy, i-enroll ang mga Secure Boot key:

   ```bash
   sudo omarchy boot secure enable
   ```

   Sa Snapdragon X2 HP OmniBook Ultra 14, mag-reboot nang diretso sa mga UEFI setting gamit ang `systemctl reboot --firmware-setup` at i-set ang **Secure Boot** sa **Enabled** bago i-boot ang Omarchy. Sa unang boot kaagad pagkatapos ng **Clear All Secure Boot Keys**, maaaring burahin ng HP firmware nang isang beses ang mga bagong na-enroll na key (kahit direktang pumasok sa UEFI); kung ipinapakita pa rin ng UEFI ang **Platform Key: Not Enrolled**, lumabas nang hindi nagse-save, mag-enroll muli nang isang beses, pagkatapos ay i-enable ang **Secure Boot** sa UEFI. Sa iba pang modelo, mag-reboot nang normal.

4. Karamihan ng computer ay kusang ino-on ang Secure Boot pagkatapos nito. Kung hindi ganoon ang sa iyo, i-on ito sa iyong mga UEFI setting. Sa mga ASUS board, i-set din ang **OS Type** sa **Windows UEFI Mode**.

   Sa mga MSI board, kung may opsyong **Secure Boot Preset** ang iyong mga UEFI setting, tiyakin na naka-set ito sa **Maximum Security**, kahit awtomatikong na-on ang Secure Boot. Gawin ito bago ipagpatuloy ang BitLocker kung sinuspinde mo ito. Maaaring pahintulutan ng preset na **Hardware/OS Compatibility** ang mga boot component na bumabagsak sa mga signature check.

5. Suriin na gumagana ito. Dapat sabihin ng bawat linya ang `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kung sinuspinde mo ang BitLocker, mag-boot sa Windows at [i-on itong muli](#windows-and-bitlocker).

### Pag-clear ng mga Secure Boot key

Piliin ang opsyon na nagki-clear ng **lahat** ng key. Huwag piliin ang **Restore Factory Keys**, **Reset All Keys**, o **Reset BIOS Defaults**. Iba-iba ang mga pangalan ng menu sa bawat modelo, kaya tingnan ang manual ng computer mo kung hindi mo ito makita.

| Brand | Kung saan ito makikita |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: i-enable ang **Custom Mode**, pagkatapos ay **Delete All Keys**. Iwanang naka-on ang Custom Mode. Sa mga modelong may InsydeH2O _Security_ menu (gaya ng XPS 13 DX13260), i-set ang **Secure Boot** sa **Enabled**, ang **Select Secure Mode** sa **Audit Mode**, pagkatapos sa ilalim ng _Expert Key Management_ i-enable ang **Custom Mode** at i-set ang **Delete all Keys** sa **YES**; tanggapin ang anumang confirmation code na ipapakita sa reboot. Tingnan ang [Pag-troubleshoot](#troubleshooting). Kung mananatiling itim ang screen sa startup pagkatapos nito sa desktop na may graphics card, isaksak ang monitor sa motherboard sa halip. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Sa ilang modelo, hindi nililinis ng **Reset to Setup Mode** ang lahat ng ito. |
| **ASUS** | _Boot > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, pagkatapos ay _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, i-off ang **Provision Factory Default Keys**, pagkatapos ay _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, pagkatapos ay _Key Management > Reset to Setup Mode_. Sumagot ng hindi kung aalukin itong **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, pagkatapos ay _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ sa OmniBook): **Clear All Secure Boot Keys**, pagkatapos ay kumpirmahin kapag nag-reboot ka. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Iwanang naka-on ang **Enforce Secure Boot**. |

### Windows at BitLocker

Ang BitLocker ay disk encryption ng Windows, at maaari nitong hingin ang recovery key nito kapag nagbago ang boot setup. Kaya kung gumagamit ka rin ng Windows na may BitLocker, isuspinde ito habang ise-set up mo ang Secure Boot. (Sapat na rito ang pagsuspinde. Iba ang pag-install ng Omarchy katabi ng Windows: para roon, kailangang [ganap na patayin](04-dual-boot-install.md#bitlocker) ang BitLocker.)

Una, i-save ang iyong 48-digit recovery key sa lugar na iba sa computer na ito. Pagkatapos, bago baguhin ang anumang UEFI setting, magbukas ng terminal bilang administrator sa Windows at patakbuhin:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kapag handa ka nang i-on muli ang BitLocker, simulan ang Windows mula sa sariling boot menu ng computer mo at patakbuhin ito sa terminal ng administrator.

```powershell
manage-bde -protectors -enable C:
```

### Pagpatay ng Secure Boot

1. Kung gumagamit ka ng Windows na may BitLocker, [isuspinde muna ito](#windows-and-bitlocker).
2. Mag-reboot papunta sa iyong mga UEFI setting gamit ang `systemctl reboot --firmware-setup` at i-set ang **Secure Boot** sa **Disabled**.
3. Pagbalik sa Omarchy, patakbuhin:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kung sinuspinde mo ang BitLocker, mag-boot sa Windows at [i-on itong muli](#windows-and-bitlocker).

### Pag-troubleshoot

| Problema | Solusyon |
|---|---|
| Binabanggit ng pagsusuri ang mga DKMS module | Ang mga DKMS module ay mga driver na ang computer mo mismo ang nag-build, at hindi mai-load ng Secure Boot ang mga iyon. Alisin ang package na `-dkms` na pinangalanan nito at ang natitirang folder nito sa `/var/lib/dkms`, o palitan ito ng pirmadong bersyon ng Omarchy, gaya ng `linux-omarchy-nvidia-open` para sa `nvidia-open-dkms`. Para sa mga Xbox controller, patakbuhin ang `omarchy install gaming xbox-controllers`. Kailangan ng mga pirmadong driver na ang `linux-omarchy` lang ang iyong kernel, at hindi ito pinipigilan sa mga update. |
| Nawawala ang TPM 2.0 | I-on ang **TPM 2.0** (Intel PTT o AMD fTPM) sa iyong mga UEFI setting. Kung may PCR bank setting, piliin ang **SHA-256**. |
| Hindi available ang IOMMU | I-on ang **Intel VT-d** o **AMD-Vi** sa iyong mga UEFI setting. |
| `iommu.passthrough=0 missing or overridden` | Patakbuhin ang `sudo omarchy boot rebuild` at mag-reboot. |
| Error na `immutable` key habang nag-e-enroll | Maaaring isang key lang ang na-clear ng iyong firmware. Kung nagse-set up ka gamit ang mga bagong key, gamitin ang opsyon na nagki-clear ng **lahat** ng Secure Boot key. |
| Paulit-ulit kang pinapakiusapan ng Setup na i-clear ang mga key, o **Audit Mode** lang ang inaalok ng UEFI | Sa apektadong Dell firmware, i-clear ang lahat ng Secure Boot key at piliin ang **Audit Mode** sa UEFI. Sa XPS 13 DX13260 InsydeH2O firmware (tab na _Security_), i-set ang **Secure Boot** sa **Enabled**, ang **Select Secure Mode** sa **Audit Mode**, pagkatapos sa ilalim ng _Expert Key Management_ i-set ang **Custom Mode** sa **Enabled** at ang **Delete all Keys** sa **YES**, at tanggapin ang confirmation code na ipapakita sa reboot. Mananatiling naka-off ang pagpapatupad ng Secure Boot habang nasa Audit Mode ang firmware. I-boot ang Omarchy at buksan ang _Setup > Security > Secure Boot_. Piliin ang **Re-enroll Secure Boot keys** kung inaalok, pagkatapos ay kumpirmahin ang **Enable Secure Boot now?** at sundin ang mga tagubilin ng wizard para sa reboot. |
| `SecureBoot=0` pagkatapos mag-reboot | I-on ang **Secure Boot** sa iyong mga UEFI setting. Sa mga ASUS board, i-set din ang **OS Type** sa **Windows UEFI Mode**. |
| Error na `extra signature` | Muling pinirmahan ng ibang tool, gaya ng `sbctl sign`, ang mga boot file ng Omarchy. Patakbuhin ang `sudo omarchy boot secure status` at gamitin ang `sudo sbctl remove-file <path>` para sa bawat path na nakalista sa linyang `sbctl tracking`. Kung pinangalanan ng error ang kernel, i-reinstall ito gamit ang `sudo pacman -S linux-omarchy`. Kung pinangalanan nito ang loader, patakbuhin ang `sudo pacman -S systemd-boot-omarchy-signed`. Pagkatapos ay patakbuhin ang `sudo omarchy boot rebuild`. Huwag gamitin ang `sbctl sign` sa mga file ng Omarchy. |
| Tumangging tumakbo ang factory reset o snapshot restore | [Patayin muna ang Secure Boot](#turn-off-secure-boot). |
