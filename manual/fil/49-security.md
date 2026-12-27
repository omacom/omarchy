# Seguridad

Sineseryoso nang husto ng Omarchy ang seguridad. Dapat itong maging isang operating system na magagamit mo para gumawa ng _Real Work_ sa _Real World_, kung saan hindi maaaring humantong sa isang emergency sa seguridad ang pagkawala ng laptop. Agad-agad, nang wala kang kailangang i-set up:

- **Ini-encrypt ng kasalukuyang Omarchy ISO ang iyong system at mga file.** Gumagamit ito ng LUKS, ang karaniwang disk encryption sa Linux. Pinoprotektahan ng iyong disk password ang iyong mga file kung mawala o manakaw ang iyong computer. Maaaring na-set up ang mas lumang mga install nang walang encryption.
- **Naka-on ang firewall.** Hinaharangan ang lahat ng papasok na traffic maliban sa kaunting kailangan ng isang home network. Tingnan ang [ang firewall](#the-firewall).
- **Mabilis dumating ang mga security fix.** Ang Arch, ang distribution na pinagbatayan ng Omarchy, ay isang rolling distribution, kaya available ang isang fix para sa anumang vulnerability sa sandaling ma-package ito. Patakbuhin ang `omarchy update` at mayroon ka na nito.
- **Galing ang iyong software sa maikling listahan ng mga pinagmulan.** Tingnan ang [kung saan galing ang iyong software](#where-your-software-comes-from).

Ang natitirang bahagi ng kabanatang ito ay tungkol sa maaari mong baguhin: ang iyong mga password, kung kailan humihingi ang makina ng mga ito, kung paano ipasa ang isang makina, at ang Secure Boot. Para sa login gamit ang fingerprint at FIDO2, tingnan ang [hardware authentication](38-hardware-authentication.md).

## Pagpapalit ng iyong mga password

May dalawang password ang isang encrypted na install: binubuksan ng isa ang drive sa boot, at ang isa ay para sa login at `sudo`. Ginagawa ng setup na pareho ang mga ito, at sabay na binabago ng _Update > Password_ sa menu ng Omarchy (`Super + Space`) ang dalawa, kaya mananatili silang pareho. Hihingin nito ang kasalukuyang password ng drive, pagkatapos ang bago, babaguhin ang sa drive, at pagkatapos ay itatakda ang iyong login password para tumugma.

- Sa isang makinang walang drive encryption, ang login password mo lang ang binabago nito.
- Kung maantala ang isang pagbabago, patakbuhin muli ang _Update > Password_. Hihingin nito ang password na nagbubukas sa drive ngayon, tatapusin ang pagbabago, at itatakda ang iyong login password dito.
- Para palitan ang password ng isa pang encrypted na drive, patakbuhin ang `omarchy drive password` sa isang terminal.

## Sudo na walang password

Minsan gusto mong tumigil ang `sudo` sa paghingi, kadalasan kapag isang AI agent ang gumagawa ng mahabang trabaho sa system para sa iyo. Ino-on ito ng _Setup > Security > Passwordless Sudo_, at mananatili itong naka-on, pati sa mga reboot, hanggang i-off mo ito. May pulang warning icon na nakaupo sa tabi ng iba pang mga indicator sa top bar sa buong panahon. I-click ito, o patakbuhin muli ang command, para i-off ang passwordless sudo. Mula sa isang terminal, ito ay `omarchy security passwordless sudo`.

Kung mag-ulat ang command ng error sa authorization o cleanup, lutasin ito bago subukang muli: hindi nangangahulugang naka-off ang passwordless sudo dahil sa isang error.

Maging malinaw ang mata tungkol dito: habang naka-on ito, anumang tumatakbo bilang iyong user ay maaaring gumawa ng anuman bilang root nang hindi tinatanong. Iyan ang buong punto, at iyan din ang buong panganib.

## Lock ng Disk

Sa isang computer na may TPM 2.0 security chip, itinatali ng _Setup > Security > Disk Lock_ ang iyong encrypted na disk sa computer na ito. Itina-type mo pa rin ang parehong disk password sa startup, pero gumagana lang ito kasama ng chip, kaya hindi ito mabubuksan ng sinumang kumuha ng disk, o kumopya nito, gamit lang ang password. Karaniwang ino-on ito ng isang bagong install nang kusa kapag sinusuportahan ito ng computer, pero iniiwan itong naka-off sa isang encrypted na disk na ikaw mismo ang naghanda.

Kapag ino-on ito, bibigyan ka ng isang recovery key, maliban kung mayroon na ang disk. I-save ito sa iyong password manager: binubuksan nito ang disk kung ma-reset o mapalitan man ang chip. Piliin muli ang Disk Lock para i-off ito, na dapat mong gawin bago ilipat ang disk sa ibang computer o palitan ang motherboard. Sa isang terminal, ganito rin ang ginagawa ng `omarchy security tpm`.

## Login na walang password

Kailangang magsimula ang ilang makina nang walang sinumang naroon para mag-type ng disk password: isang remote na makina, isang home server, o isang ipinasa mo sa isang agent. Naglalagay ang _Setup > Security > Passwordless Login_ ng isang key na nagbubukas sa disk sa boot image, kaya direktang nagbu-boot ang makina sa iyong desktop. Tumitigil din ang paggising mula sa sleep sa paghingi ng iyong password. Mananatili itong naka-on, na may pulang warning icon sa top bar, hanggang i-click mo ang icon na iyon o patakbuhin itong muli para i-off ito, na nag-aalis ng key mula sa disk.

Habang naka-on ito, hindi na pinoprotektahan ng encryption ang makina laban sa sinumang kumuha nito: kasama nito ang key sa paglalakbay. I-on lang ito hangga't kailangan mo ito. (Para sa mga hands-off na install ng mga ganoong makina, tingnan ang [unattended installs](06-unattended-installs.md).)

## Mga SSH key

Ang bawat computer na may TPM, ang security chip na nakapaloob sa karamihan ng mga laptop mula pa noong 2016, ay maaaring magkaroon ng sarili nitong SSH key, na nakatali sa chip na iyon. Walang sikreto ang kinokopya kailanman sa pagitan ng iyong mga computer, at ang pagkawala ng isang laptop ay nangangahulugang pag-aalis ng isang key. Patakbuhin ang `omarchy security ssh key` para makita ang public key ng computer na ito. Sa unang pagkakataon, gagawa ito ng isa.

Gumagana ang key nang walang passphrase o prompt, at walang silbi ang file nito sa anumang ibang makina, kaya hindi ito makokopya at magagamit sa ibang lugar. Magagamit pa rin ito ng isang program na tumatakbo bilang ikaw sa computer na ito habang tumatakbo ito. Ang mga TPM key ay ECDSA, hindi Ed25519, na parehong tinatanggap ng GitHub at OpenSSH.

Ang isang computer na walang TPM, tulad ng isang Apple Silicon Mac, ay walang nakukuhang key mula sa Omarchy. Magdala ka ng sarili mo, na may passphrase.

Para magamit ang key sa pagitan ng iyong mga computer, mag-sign in gamit ang `gh auth login` para ipakita ang Publish at Revoke sa SSH menu.

1. Piliin ang _Setup > Security > SSH > Publish Key to GitHub_ sa bawat computer, o patakbuhin ang `omarchy security ssh publish`. Ginagawa nito ang key kung wala pa, kinokopya ito, at binubuksan ang page ng GitHub para sa pagdaragdag nito. Bigyan ito ng pamagat gamit ang pangalan ng computer, para makilala mo ang mga ito. Iyan din ang nagbibigay-daan sa iyong mag-`git push` sa SSH.
2. Sa isang computer na gusto mong i-log in, piliin ang _Setup > Security > SSH > Allow Logins_ at piliing kunin ang iyong mga key mula sa GitHub.
3. Kapag nagdagdag o nagretiro ka ng isang computer, piliin ang _Setup > Security > SSH > Sync Keys from GitHub_ (o patakbuhin ang `omarchy security ssh sync`) sa mga nilo-log in mo. Idinaragdag nito ang mga key na na-publish mula noon at inaalis ang mga tinanggal mo mula sa GitHub. Ang mga key na idinagdag mo nang mano-mano ay iniiwang mag-isa. Naka-pin ang bawat account sa GitHub account ID nito, kaya kung sakaling kunin ng iba ang iyong username, tatanggi ang sync sa halip na papasukin ang kanilang mga key. Pagkatapos palitan ang pangalan ng sarili mong account, i-sync ang bagong pangalan.

Para magretiro ng isang computer, o putulin ang isang nawala sa iyo, piliin ang _Setup > Security > SSH > Revoke Key on GitHub_ (o patakbuhin ang `omarchy security ssh revoke`). Binubuksan nito ang page ng GitHub ng iyong mga key at ipinapakita ang fingerprint ng computer na ito, para matanggal mo ang tamang isa, pagkatapos ay mag-sync tulad sa hakbang 3. Kung tatanggalin mo ang huling key sa iyong GitHub account, tatanggi ang sync sa halip na i-lock out ka, kaya alisin nang mano-mano ang linyang `github:` nito mula sa `~/.ssh/authorized_keys`.

Kung ang bawat key sa isang naka-sync na account ay mayroon nang mga local na SSH restriction, itinatala ng sync ang GitHub account ID nito sa isang komentong `# omarchy-ssh-sync` sa `~/.ssh/authorized_keys`. Alisin ang komentong iyon para tumigil sa pag-sync habang pinapanatili ang iyong mga restricted na key.

Inaalis ng GitHub ang mga key na hindi pa nagagamit dito sa loob ng isang taon. Ang isang computer na naglo-log in lang sa iyong iba pang mga computer ay mawawala sa ganoong paraan, at aalisin ng susunod na sync ang access nito.

## SSH agent

Sa isang computer na may TPM, nagpapatakbo ang Omarchy ng isang SSH agent agad-agad: ang TPM agent, na humahawak sa key ng computer na ito. Ang iba pang mga key na idinaragdag mo gamit ang `ssh-add` ay napupunta sa sariling agent ng OpenSSH sa likod nito, kaya isang agent ang naglilingkod sa dalawa, at itina-type mo ang passphrase ng isang key nang isang beses bawat login.

Kung na-set up mo ang mas lumang gcr agent noon, iniwan ito ng Omarchy nang mag-isa. Piliin ang _Setup > Security > SSH > Switch to TPM_ para lumipat, pagkatapos ay mag-log out at mag-log in muli. Ginagawa nito ang key ng computer na ito, at kung ipinapadala ng `~/.ssh/config` ang ssh sa gcr, itinuturo nito ang linyang iyon sa TPM agent at pinapanatili ang lumang file bilang `~/.ssh/config.bak`. Patakbuhin ang `ssh-add path/to/private-key` pagkatapos ng bawat login para i-unlock ang isang key na dati ay binubuksan ng gcr mula sa iyong keyring.

Kung gumagamit ka ng 1Password para sa SSH, ipinapadala ng linyang `IdentityAgent` nito sa `~/.ssh/config` ang ssh lampas sa key ng computer na ito, at sinasabi ito ng `omarchy security ssh key`. Alisin ang linyang iyon para gamitin ang TPM key, o panatilihin ang dalawa: ipinapakita ng `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` kung paano hayaang maabot din ng TPM agent ang mga key ng 1Password.

## Ang firewall

Naka-on ang firewall bilang default at hinaharangan ang lahat ng papasok na traffic, na may ilang eksepsiyon:

| Pinapayagang pumasok | Bakit |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) pagbabahagi ng file |
| Multicast DNS (port 5353) | Hinahayaan ang mga printer at iba pang device sa iyong network na mahanap ang isa't isa. Inaanunsyo rin nito ang pangalan ng iyong computer doon. |
| Ping, DHCP, at UPnP discovery | Ang mga karaniwang allowance ng UFW, kabilang ang pagkuha ng address mula sa iyong router |
| Mga DNS query mula sa mga Docker container | Tinatanggap lang sa Docker bridge address (172.17.0.1), ang sariling resolver ng computer, mula sa mga private address range na ibinibigay ng Docker sa mga container nito |

Dalawa pang bagay ang naka-lock down na maaaring inaasahan mong bukas:

- **Naka-off ang SSH** hanggang i-on mo ito sa pamamagitan ng _Setup > Security > SSH > Allow Logins_, na nag-o-authorize sa iyong SSH key, nag-o-off sa mga password login, at saka lang binubuksan ang port 22 (rate limited laban sa brute force). Ino-off itong muli ng _Stop Logins_ sa parehong menu.
- **Hindi aksidenteng makapagbubukas ang Docker ng mga port sa mundo.** Ginagamit ng Omarchy ang setup na [ufw-docker](https://github.com/chaifeng/ufw-docker) para hindi ma-expose ang iyong mga container.

## Kung saan galing ang iyong software

Bilang default, umaasa lang ang Omarchy sa mga package mula sa sariling core/extra/multilib repository ng Arch (sa Arch Linux ARM sa mga ARM machine) at sa sarili nitong Omarchy Package Repository. Maaari kang mag-install ng software mula sa AUR, pero hindi ito ginagawa ng base install. Iilang opsyonal na install lang, tulad ng mga third-party browser, ang kumukuha mula sa AUR.

Ang distribution infrastructure ng Omarchy (ang mga ISO, ang mga Omarchy package, ang Arch mirror) ay naka-host sa CDN ng Cloudflare, sa likod ng DDoS protection nito, na nagpapanatili ditong available. Pirmado ang lahat, tingnan ang [mga signing key](#signing-keys).

## Pagpapasa ng makinang nagamit mo na

Kung ipapasa mo ang iyong makina sa iba, hindi mo kailangang i-reinstall ito. Patakbuhin ang _Remove > Factory Reset_ sa menu ng Omarchy, i-type ang `reset` para kumpirmahin, ilagay ang iyong drive encryption password kung hingin, at mag-reboot.

Binubura niyon ang bawat user account at lahat ng nasa `/home`, itinatapon ang lahat ng package at pagbabago sa system na ginawa mo mula noong installation, at nililinis ang identity ng makina: mga network connection, host key, at lahat. Ang babalik ay ang setup wizard mula sa unang boot, handa para ilagay ng bagong may-ari nito ang sarili nilang pangalan at isang password, na nagbubukas din sa drive kung naka-encrypt ito.

Tatlong bagay na dapat malaman muna:

- Gumagana ito sa pamamagitan ng pagbabalik ng baseline [snapshot](48-system-snapshots.md) na kinukuha ng installer, kaya available lang ito sa mga makinang na-install mula sa Omarchy ISO.
- Ang factory reset ay hindi isang secure erase. Sa isang unencrypted na drive, tinatanggal nito ang iyong mga file, at sa isang encrypted, binabago nito ang password nang hindi muling ini-encrypt ang naroon. Kung sensitibo ang data, gamitin ang secure erase procedure ng manufacturer ng drive bago mag-reinstall at ipasa ang makina.
- Kung ino-on mo ang Secure Boot, [i-off ito](#turn-off-secure-boot) bago ang reset. Ang isang makinang inilipat sa systemd-boot para sa Secure Boot ay bumabalik sa orihinal nitong bootloader, kaya ise-set up ng susunod nitong may-ari ang Secure Boot mula sa simula.

## Mga Signing Key

Pirmado ang bawat Omarchy ISO at package, kaya masusuri mo na ang na-download mo ay ang inilathala ng Omarchy. Ang public key para sa lahat ng ISO signature at Omarchy repo package ay `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([beripikahin sa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Laman din ito ng package na `omarchy/omarchy-keyring`, at ito ang paraan para makarating sa iyong makina ang anumang pagbabago ng key sa hinaharap.

Mahahanap mo ang signature para sa anumang ISO release sa pamamagitan ng pagdaragdag ng `.sig` sa URL nito, tulad ng `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Ang mga ISO ng China edition ay nagsisimula sa `omarchy-cn` sa halip, tulad ng `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Pinapasuri ng Secure Boot sa iyong computer na pirmado ang bootloader (ang maliit na program na nagpapasimula sa Omarchy) at ang kernel bago nito pasimulan ang mga ito, kaya walang na-tamper ang makaka-load sa boot. Hindi mo ito kailangan para sa pang-araw-araw na paggamit, pero kailangan ito ng ilang laro, tulad ng [Fortnite](23-gaming.md#fortnite).

Gumagana ito sa karamihan ng mga Intel at AMD PC, at sa mga UEFI ARM64 machine na may TPM 2.0, ARM SMMU, at ang pirmadong ARM64 kernel (`linux-omarchy-efi-signed`, tulad ng mga sinusuportahang Snapdragon laptop). Hindi ito available sa mga Mac, sa Raspberry Pi, sa Steam Deck, o sa mga ARM machine na walang TPM 2.0 o UEFI Secure Boot key management.

Ang pinakamadaling paraan para i-set up ito ay ang _Setup > Security > Secure Boot_ sa menu ng Omarchy (`Super + Space`), na gumagabay sa iyo sa setup at muling nagbubukas pagkatapos ng bawat reboot. Kung wala ang menu item na iyon doon, hindi available ang Secure Boot sa install na ito. Ang mga hakbang sa ibaba ay ang parehong bagay na ginawa nang mano-mano. Sa mga MSI board, tingnan din ang firmware preset sa hakbang 4 ng [I-on ang Secure Boot](#turn-on-secure-boot).

Nangyayari ang ilang hakbang sa iyong mga UEFI setting, ang firmware setup screen na dating tinatawag na BIOS. Direktang nagre-restart ang `systemctl reboot --firmware-setup` dito.

### Bago ka magsimula

Alamin kung ano ang isusuko mo:

- Hindi gumagana ang hibernation habang naka-on ang Secure Boot.
- Hindi maibabalik ang ilang mas lumang snapshot.

Pagkatapos ay suriin ang bawat isa sa mga ito:

- **Windows na may BitLocker?** [Isuspinde ang BitLocker](#windows-and-bitlocker) bago baguhin ang anuman sa iyong mga UEFI setting.
- **Up to date?** Patakbuhin ang `omarchy update` at mag-reboot kung hihingin nito sa iyo.
- **Naka-on ba ang TPM 2.0 at IOMMU?** Sa iyong mga UEFI setting, i-on ang **TPM 2.0**, ang security chip sa iyong computer (madalas tinatawag na Intel PTT o AMD fTPM), at ang **IOMMU**, na naglalagay ng bakod sa kung ano ang maaabot ng mga device sa memory (Intel VT-d o AMD-Vi).
- **Maaari mo bang i-clear ang mga Secure Boot key?** Dapat payagan ka ng iyong mga UEFI setting. Ang ilang laptop, tulad ng maraming Razer Blades, ay hindi, at hindi pa makakagamit ng Secure Boot.
- **Nasa Limine pa rin ba na may MBR disk?** Bago makalipat ang Omarchy sa systemd-boot para sa Secure Boot, dapat gumamit ng GPT ang disk na naglalaman ng iyong EFI system partition. Humihinto ang paglipat bago gumawa ng mga pagbabago kung makakahanap ito ng MBR (`dos`).
- **Aling bootloader?** Patakbuhin ang `omarchy boot backend`. Kung sinasabi nitong `limine`, kailangan mong gamitin ang menu sa halip na ang mga hakbang sa ibaba, dahil inililipat muna nito ang iyong computer sa systemd-boot, ang bootloader na kailangan ng Secure Boot. Tumatagal iyon ng dalawang reboot at hindi na maaaring bawiin. Tinatanggal ng paglipat ang iyong mas lumang mga snapshot, at maaaring mawala ang Windows sa boot menu, kaya tiyaking makakapagsimula ang sariling boot menu ng iyong computer sa Windows bago ka magsimula.

### I-on ang Secure Boot

1. Suriin kung handa na ang iyong computer.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kung wala itong ini-print, handa ka na. Kung nag-ulat ito ng problema, ayusin ito (tingnan ang [Pag-troubleshoot](#troubleshooting)) at patakbuhin muli ang pagsusuri.

2. Kung na-set up mo na ang Omarchy Secure Boot at pinanatili ang mga key nito, o pinamamahalaan mo ang iyong mga key gamit ang `sbctl`, lumaktaw sa hakbang 3. Kung umaasa ka sa iba pang custom na Secure Boot key, huminto dito at sumangguni sa sinumang namamahala sa mga key na iyon. Maaaring pigilan ng pag-clear sa mga ito ang pag-boot ng isa pang operating system. Kung hindi, mag-reboot sa iyong mga UEFI setting gamit ang `systemctl reboot --firmware-setup`, i-clear ang lahat ng Secure Boot key tulad ng ipinapakita sa talahanayan sa ibaba, pagkatapos ay i-save at lumabas.

3. Pagbalik sa Omarchy, i-enroll ang mga Secure Boot key:

   ```bash
   sudo omarchy boot secure enable
   ```

   Sa Snapdragon X2 HP OmniBook Ultra 14, direktang mag-reboot sa mga UEFI setting gamit ang `systemctl reboot --firmware-setup` at itakda ang **Secure Boot** sa **Enabled** bago mag-boot sa Omarchy. Sa unang boot kaagad pagkatapos ng **Clear All Secure Boot Keys**, maaaring burahin ng HP firmware nang isang beses ang mga bagong na-enroll na key (kahit direktang pumasok sa UEFI); kung ipinapakita pa rin ng UEFI ang **Platform Key: Not Enrolled**, lumabas nang hindi nagse-save, mag-enroll muli nang isang beses pa, pagkatapos ay i-enable ang **Secure Boot** sa UEFI. Sa ibang mga modelo, mag-reboot nang normal.

4. Karamihan sa mga computer ay kusang ino-on ang Secure Boot pagkatapos nito. Kung hindi sa iyo, i-on ito sa iyong mga UEFI setting. Sa mga ASUS board, itakda rin ang **OS Type** sa **Windows UEFI Mode**.

   Sa mga MSI board, kung may opsyong **Secure Boot Preset** ang iyong mga UEFI setting, tiyaking nakatakda ito sa **Maximum Security**, kahit awtomatikong na-on ang Secure Boot. Gawin ito bago ipagpatuloy ang BitLocker kung sinuspinde mo ito. Maaaring payagan ng preset na **Hardware/OS Compatibility** ang mga boot component na nabibigo sa mga signature check.

5. Suriin kung gumagana ito. Dapat sabihin ng bawat linya ang `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kung sinuspinde mo ang BitLocker, mag-boot sa Windows at [i-on itong muli](#windows-and-bitlocker).

### Pag-clear ng mga Secure Boot key

Piliin ang opsyong nagki-clear ng **lahat** ng key. Huwag piliin ang **Restore Factory Keys**, **Reset All Keys**, o **Reset BIOS Defaults**. Nag-iiba ang mga pangalan ng menu sa pagitan ng mga modelo, kaya tingnan ang manual ng iyong computer kung hindi mo ito makita.

| Brand | Kung saan ito makikita |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: i-enable ang **Custom Mode**, pagkatapos ay **Delete All Keys**. Iwanang naka-on ang Custom Mode. Sa mga modelong may InsydeH2O _Security_ menu (tulad ng XPS 13 DX13260), itakda ang **Secure Boot** sa **Enabled**, ang **Select Secure Mode** sa **Audit Mode**, pagkatapos sa ilalim ng _Expert Key Management_ ay i-enable ang **Custom Mode** at itakda ang **Delete all Keys** sa **YES**; tanggapin ang anumang confirmation code na ipinapakita sa reboot. Tingnan ang [Pag-troubleshoot](#troubleshooting). Kung mananatiling itim ang screen sa startup pagkatapos sa isang desktop na may graphics card, isaksak ang monitor sa motherboard sa halip. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Sa ilang modelo, hindi nililinis ng **Reset to Setup Mode** ang lahat. |
| **ASUS** | _Boot > Secure Boot_: itakda ang **Secure Boot Mode** sa **Custom**, pagkatapos ay _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: itakda ang **Secure Boot Mode** sa **Custom**, i-off ang **Provision Factory Default Keys**, pagkatapos ay _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: itakda ang **Secure Boot Mode** sa **Custom**, pagkatapos ay _Key Management > Reset to Setup Mode_. Sagutin ng hindi kung mag-aalok itong **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: itakda ang **Secure Boot Mode** sa **Custom**, pagkatapos ay _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ sa OmniBook): **Clear All Secure Boot Keys**, pagkatapos ay kumpirmahin kapag nag-reboot ka. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Iwanang naka-on ang **Enforce Secure Boot**. |

### Windows at BitLocker

Ang BitLocker ay ang disk encryption ng Windows, at maaari nitong hingin ang recovery key nito kapag nagbago ang boot setup. Kaya kung gumagamit ka rin ng Windows na may BitLocker, isuspinde ito habang ise-set up mo ang Secure Boot. (Sapat na ang pagsuspinde dito. Iba ang pag-install ng Omarchy sa tabi ng Windows: para doon, kailangang [ganap na i-off](04-dual-boot-install.md#bitlocker) ang BitLocker.)

Una, i-save ang iyong 48-digit na recovery key sa isang lugar na hindi sa computer na ito. Pagkatapos, bago baguhin ang anumang UEFI setting, magbukas ng terminal bilang administrator sa Windows at patakbuhin:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kapag handa ka nang i-on muli ang BitLocker, simulan ang Windows mula sa sariling boot menu ng iyong computer at patakbuhin ito sa isang administrator terminal.

```powershell
manage-bde -protectors -enable C:
```

### I-off ang Secure Boot

1. Kung gumagamit ka ng Windows na may BitLocker, [isuspinde ito](#windows-and-bitlocker) muna.
2. Mag-reboot sa iyong mga UEFI setting gamit ang `systemctl reboot --firmware-setup` at itakda ang **Secure Boot** sa **Disabled**.
3. Pagbalik sa Omarchy, patakbuhin:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kung sinuspinde mo ang BitLocker, mag-boot sa Windows at [i-on itong muli](#windows-and-bitlocker).

### Pag-troubleshoot

| Problema | Solusyon |
|---|---|
| Binabanggit ng pagsusuri ang mga DKMS module | Ang mga DKMS module ay mga driver na ang computer mo mismo ang nag-build, at hindi mai-load ng Secure Boot ang mga iyon. Alisin ang package na `-dkms` na pinapangalanan nito at ang natitirang folder nito sa `/var/lib/dkms`, o palitan ito ng pirmadong bersyon ng Omarchy, tulad ng `linux-omarchy-nvidia-open` para sa `nvidia-open-dkms`. Para sa mga Xbox controller, patakbuhin ang `omarchy install gaming xbox-controllers`. Kailangan ng mga pirmadong driver na ang `linux-omarchy` ang iyong tanging kernel, at hindi pinipigilan sa mga update. |
| Nawawala ang TPM 2.0 | I-on ang **TPM 2.0** (Intel PTT o AMD fTPM) sa iyong mga UEFI setting. Kung may setting para sa PCR bank, piliin ang **SHA-256**. |
| Hindi available ang IOMMU | I-on ang **Intel VT-d** o **AMD-Vi** sa iyong mga UEFI setting. |
| `iommu.passthrough=0 missing or overridden` | Patakbuhin ang `sudo omarchy boot rebuild` at mag-reboot. |
| Isang `immutable` na key error sa panahon ng enrollment | Maaaring isang key lang ang na-clear ng iyong firmware. Kung nagse-set up ka gamit ang mga bagong key, gamitin ang opsyong nagki-clear ng **lahat** ng Secure Boot key. |
| Patuloy na hinihiling ng setup na i-clear mo ang mga key, o nag-aalok lang ang UEFI ng **Audit Mode** | Sa apektadong Dell firmware, i-clear ang lahat ng Secure Boot key at piliin ang **Audit Mode** sa UEFI. Sa XPS 13 DX13260 InsydeH2O firmware (tab na _Security_), itakda ang **Secure Boot** sa **Enabled**, ang **Select Secure Mode** sa **Audit Mode**, pagkatapos sa ilalim ng _Expert Key Management_ ay itakda ang **Custom Mode** sa **Enabled** at ang **Delete all Keys** sa **YES**, at tanggapin ang confirmation code na ipinapakita sa reboot. Mananatiling naka-off ang pagpapatupad ng Secure Boot habang nasa Audit Mode ang firmware. Mag-boot sa Omarchy at buksan ang _Setup > Security > Secure Boot_. Piliin ang **Re-enroll Secure Boot keys** kung inaalok, pagkatapos ay kumpirmahin ang **Enable Secure Boot now?** at sundin ang mga tagubilin sa reboot ng wizard. |
| `SecureBoot=0` pagkatapos mag-reboot | I-on ang **Secure Boot** sa iyong mga UEFI setting. Sa mga ASUS board, itakda rin ang **OS Type** sa **Windows UEFI Mode**. |
| Isang `extra signature` na error | Muling pinirmahan ng isa pang tool, tulad ng `sbctl sign`, ang mga boot file ng Omarchy. Patakbuhin ang `sudo omarchy boot secure status` at gamitin ang `sudo sbctl remove-file <path>` para sa bawat path na nakalista sa linyang `sbctl tracking`. Kung pinapangalanan ng error ang kernel, i-reinstall ito gamit ang `sudo pacman -S linux-omarchy`. Kung pinapangalanan nito ang loader, patakbuhin ang `sudo pacman -S systemd-boot-omarchy-signed`. Pagkatapos ay patakbuhin ang `sudo omarchy boot rebuild`. Huwag gumamit ng `sbctl sign` sa mga file ng Omarchy. |
| Tumangging tumakbo ang factory reset o snapshot restore | [I-off muna ang Secure Boot](#turn-off-secure-boot). |
