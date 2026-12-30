# Seguridad

Sineseryoso nang husto ng Omarchy ang seguridad. Ito ay operating system na magagamit mo para gumawa ng _Tunay na Trabaho_ sa _Tunay na Mundo_, kung saan hindi dapat mauwi sa emergency sa seguridad ang pagkawala ng laptop. Agad, wala ka nang kailangang i-set up:

- **Ini-encrypt ng kasalukuyang Omarchy ISO ang iyong system at mga file.** Gumagamit ito ng LUKS, ang karaniwang disk encryption sa Linux. Pinoprotektahan ng password ng iyong disk ang iyong mga file kung mawala o manakaw ang iyong computer. Maaaring na-set up ang mas lumang mga install nang walang encryption.
- **Nakabukas ang firewall.** Naka-block ang lahat ng papasok na traffic maliban sa kaunting kailangan ng home network. Tingnan ang [firewall](#the-firewall).
- **Mabilis dumating ang mga security fix.** Ang Arch, ang distribution na pinagbatayan ng Omarchy, ay rolling distribution, kaya available ang fix para sa anumang vulnerability sa sandaling ma-package ito. Patakbuhin ang `omarchy update` at makukuha mo na ito.
- **Nagmumula ang iyong software sa maikling listahan ng mga source.** Tingnan ang [kung saan nanggagaling ang iyong software](#where-your-software-comes-from).

Tungkol sa mga maaari mong baguhin ang natitirang bahagi ng kabanatang ito: ang iyong mga password, kung kailan hihingin ng makina ang mga ito, kung paano ipasa ang isang makina, at ang Secure Boot. Para sa fingerprint at FIDO2 login, tingnan ang [pagpapatunay gamit ang hardware](38-hardware-authentication.md).

## Pagpapalit ng iyong mga password

May dalawang password ang isang encrypted na install: ang isa ay nag-a-unlock ng drive sa boot, at ang isa ay para sa login at `sudo`. Ginagawa ng Setup na pareho ang mga ito, at sabay na binabago ng _Update > Password_ sa Omarchy menu (`Super + Space`) ang dalawa, kaya nananatiling pareho ang mga ito. Hihingin nito ang kasalukuyang password ng drive, pagkatapos ang bago, babaguhin ang sa drive, at pagkatapos ay ise-set ang iyong login password para tumugma.

- Sa makinang walang drive encryption, tanging ang iyong login password lang ang binabago nito.
- Kung maantala ang isang pagpapalit, patakbuhin ulit ang _Update > Password_. Hihingin nito ang password na nag-a-unlock ng drive ngayon, tatapusin ang pagpapalit, at ise-set ang iyong login password dito.
- Para palitan ang password ng ibang encrypted drive, patakbuhin ang `omarchy drive password` sa isang terminal.

## Sudo na walang password

Minsan gusto mong tumigil ang `sudo` sa paghingi, kadalasan kapag may AI agent na gumagawa ng mahabang system work para sa iyo. Binubuksan iyon ng _Setup > Security > Passwordless Sudo_, at nananatili itong nakabukas, kahit pagkatapos ng mga reboot, hanggang patayin mo ito. May warning icon, pula sa karamihan ng mga theme, na katabi ng iba pang mga indicator sa top bar sa buong oras. I-click ito, o patakbuhin ulit ang command, para patayin ang passwordless sudo. Mula sa terminal, ito ay `omarchy security passwordless sudo`.

Kung mag-ulat ang command ng authorization o cleanup error, ayusin ito bago subukan ulit: hindi nangangahulugang nakapatay ang passwordless sudo kapag may error.

Maging malinaw ang pananaw tungkol dito: habang nakabukas ito, anumang tumatakbo bilang iyong user ay maaaring gumawa ng anumang bagay bilang root nang hindi tinatanong. Iyon ang buong punto, at iyon din ang buong panganib.

## Lock ng disk

Sa computer na may TPM 2.0 security chip, itinatali ng _Setup > Security > Disk Lock_ ang iyong encrypted disk sa computer na ito. Itina-type mo pa rin ang parehong disk password sa startup, pero gumagana lang ito kasama ng chip, kaya hindi ito mabubuksan gamit lang ang password ng sinumang kumuha ng disk, o kumopya nito. Karaniwang binubuksan ito nang kusa ng bagong install kapag sinusuportahan ito ng computer, pero iniiwan itong nakapatay sa encrypted disk na ikaw mismo ang naghanda.

Bibigyan ka ng pagbukas nito ng recovery key, maliban kung mayroon na nito ang disk. I-save ito sa iyong password manager: binubuksan nito ang disk kung ma-reset o mapalitan ang chip. Piliin ulit ang Disk Lock para patayin ito, na dapat mong gawin bago ilipat ang disk sa ibang computer o palitan ang motherboard. Sa terminal, ganoon din ang ginagawa ng `omarchy security tpm`.

## Login na walang password

Kailangang magsimula ang ilang makina nang walang tao roon para mag-type ng disk password: isang remote machine, isang home server, o isa na ibinigay mo sa isang agent. Naglalagay ang _Setup > Security > Passwordless Login_ ng key na nag-a-unlock ng disk sa boot image, kaya dumidiretso ang makina sa boot papunta sa iyong desktop. Titigil din sa paghingi ng iyong password ang paggising mula sa sleep. Nananatili itong nakabukas, na may warning icon sa top bar, hanggang i-click mo ang icon na iyon o patakbuhin mo itong muli para patayin ito, na nag-aalis ng key mula sa disk.

Habang nakabukas ito, hindi na pinoprotektahan ng encryption ang makina laban sa sinumang kumuha nito: kasama nitong naglalakbay ang key. Buksan lang ito hangga't kailangan mo ito. (Para sa hands-off na mga install ng ganoong mga makina, tingnan ang [mga unattended install](06-unattended-installs.md).)

## Mga SSH key

Bawat computer na may TPM, ang security chip na naka-built-in sa karamihan ng mga laptop mula pa noong 2016, ay maaaring magkaroon ng sarili nitong SSH key, na nakatali sa chip na iyon. Walang sikreto ang kinokopya kailanman sa pagitan ng iyong mga computer, at ang pagkawala ng laptop ay nangangahulugang pag-aalis ng isang key. Patakbuhin ang `omarchy security ssh key` para makita ang public key ng computer na ito. Sa unang pagkakataon, gagawa ito ng isa.

Gumagana ang key nang walang passphrase o prompt, at walang silbi ang file nito sa anumang ibang makina, kaya hindi ito makokopya at magagamit sa ibang lugar. Magagamit pa rin ito ng program na tumatakbo bilang ikaw sa computer na ito habang tumatakbo ito. ECDSA ang mga TPM key, hindi Ed25519, na tinatanggap ng GitHub at OpenSSH pareho.

Ang computer na walang TPM, tulad ng Apple Silicon Mac, ay hindi nakakakuha ng key mula sa Omarchy. Magdala ng sarili mo, na may passphrase.

Para gamitin ang key sa pagitan ng iyong mga computer, mag-sign in gamit ang `gh auth login` para ipakita ang Publish at Revoke sa SSH menu.

1. Piliin ang _Setup > Security > SSH > Publish Key to GitHub_ sa bawat computer, o patakbuhin ang `omarchy security ssh publish`. Gagawa ito ng key kung wala pa, kokopyahin ito, at bubuksan ang page ng GitHub para sa pagdaragdag nito. Bigyan ito ng titulo gamit ang pangalan ng computer, para makilala mo ang mga ito nang magkakaiba. Iyon din ang nagbibigay-daan sa iyong mag-`git push` sa pamamagitan ng SSH.
2. Sa computer na gusto mong pag-login-an, piliin ang _Setup > Security > SSH > Allow Logins_ at piliing kunin ang iyong mga key mula sa GitHub.
3. Kapag nagdagdag o nagretiro ka ng computer, piliin ang _Setup > Security > SSH > Sync Keys from GitHub_ (o patakbuhin ang `omarchy security ssh sync`) sa mga pinaglo-login-an mo. Idinaragdag nito ang mga key na na-publish mula noon at inaalis ang mga binura mo mula sa GitHub. Iniiwan lang ang mga key na manu-mano mong idinagdag. Naka-pin ang bawat account sa GitHub account ID nito, kaya kung may ibang makakuha ng iyong username, tatanggi ang sync sa halip na papasukin ang kanilang mga key. Pagkatapos palitan ang pangalan ng sarili mong account, i-sync ang bagong pangalan.

Para magretiro ng computer, o putulin ang isa na nawala sa iyo, piliin ang _Setup > Security > SSH > Revoke Key on GitHub_ (o patakbuhin ang `omarchy security ssh revoke`). Bubuksan nito ang page ng GitHub ng iyong mga key at ipapakita ang fingerprint ng computer na ito, para mabura mo ang tama, pagkatapos mag-sync tulad sa hakbang 3. Kung buburahin mo ang huling key sa iyong GitHub account, tatanggi ang sync sa halip na i-lock out ka, kaya manu-manong alisin ang linyang `github:` nito mula sa `~/.ssh/authorized_keys`.

Kung mayroon nang mga local SSH restriction ang bawat key sa isang naka-sync na account, itinatala ng sync ang GitHub account ID nito sa komentong `# omarchy-ssh-sync` sa `~/.ssh/authorized_keys`. Alisin ang komentong iyon para ihinto ang pag-sync habang pinapanatili ang iyong mga restricted key.

Inaalis ng GitHub ang mga key na hindi nagamit dito sa loob ng isang taon. Ang computer na naglo-login lang sa iyong iba pang mga computer ay mawawala sa ganoong paraan, at aalisin ng susunod na sync ang access nito.

## SSH agent

Sa computer na may TPM, nagpapatakbo ang Omarchy ng SSH agent agad: ang TPM agent, na humahawak ng key ng computer na ito. Ang ibang mga key na idinaragdag mo gamit ang `ssh-add` ay napupunta sa sariling agent ng OpenSSH sa likod nito, kaya isang agent ang nagsisilbi sa dalawa, at isang beses kada login mo lang itina-type ang passphrase ng isang key.

Kung na-set up mo na dati ang mas lumang gcr agent, iniwan lang ito ng Omarchy. Piliin ang _Setup > Security > SSH > Switch to TPM_ para lumipat, pagkatapos mag-log out at mag-log in ulit. Gagawa ito ng key ng computer na ito, at kung ipinapadala ng `~/.ssh/config` ang ssh sa gcr, ituturo nito ang linyang iyon sa TPM agent at pananatilihin ang lumang file bilang `~/.ssh/config.bak`. Patakbuhin ang `ssh-add path/to/private-key` pagkatapos ng bawat login para i-unlock ang key na dating ina-unlock ng gcr mula sa iyong keyring.

Kung gumagamit ka ng 1Password para sa SSH, ipinapadala ng linyang `IdentityAgent` nito sa `~/.ssh/config` ang ssh lampas sa key ng computer na ito, at sinasabi iyon ng `omarchy security ssh key`. Alisin ang linyang iyon para gamitin ang TPM key, o panatilihin ang dalawa: ipinapakita ng `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` kung paano hayaang maabot din ng TPM agent ang mga key ng 1Password.

## Ang firewall

Nakabukas ang firewall bilang default at niba-block nito ang lahat ng papasok na traffic, na may ilang eksepsiyon:

| Pinapayagang pumasok | Bakit |
| --- | --- |
| Port 53317 | Pagbabahagi ng file ng [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Hinahayaan nitong makita ng mga printer at iba pang device sa iyong network ang isa't isa. Inaanunsyo rin nito ang pangalan ng iyong computer doon. |
| Ping, DHCP, and UPnP discovery | Mga karaniwang allowance ng UFW, kabilang ang pagkuha ng address mula sa iyong router |
| Mga DNS query mula sa mga Docker container | Tinatanggap lang sa Docker bridge address (172.17.0.1), ang sariling resolver ng computer, mula sa mga private address range na ibinibigay ng Docker sa mga container nito |

Dalawa pang bagay ang naka-lock down na maaaring inaasahan mong nakabukas:

- **Nakapatay ang SSH** hanggang buksan mo ito sa pamamagitan ng _Setup > Security > SSH > Allow Logins_, na nag-o-authorize ng iyong SSH key, nagpapatay ng mga password login, at saka lang bubuksan ang port 22 (rate limited laban sa brute force). Pinapatay itong muli ng _Stop Logins_ sa parehong menu.
- **Hindi makapagbubukas ang Docker ng mga port sa mundo nang hindi sinasadya.** Ginagamit ng Omarchy ang setup na [ufw-docker](https://github.com/chaifeng/ufw-docker) para hindi ma-expose ang iyong mga container.

## Kung saan nanggagaling ang iyong software

Bilang default, umaasa lang ang Omarchy sa mga package mula sa sariling core/extra/multilib repository ng Arch (sa Arch Linux ARM sa mga ARM machine) at sa sarili nitong Omarchy Package Repository. Maaari kang mag-install ng software mula sa AUR, pero hindi iyon ginagawa ng base install. Iilan lang na optional install, tulad ng mga third-party browser, ang kumukuha mula sa AUR.

Naka-host ang distribution infrastructure ng Omarchy (ang mga ISO, ang mga Omarchy package, ang Arch mirror) sa CDN ng Cloudflare, sa likod ng DDoS protection nito, na nagpapanatili ritong available. Naka-sign ang lahat, tingnan ang [mga signing key](#signing-keys).

## Pagpapasa ng makinang nagamit mo na

Kung ipapasa mo ang iyong makina sa ibang tao, hindi mo kailangang i-reinstall ito. Patakbuhin ang _Remove > Factory Reset_ sa Omarchy menu, i-type ang `reset` para kumpirmahin, ilagay ang iyong drive encryption password kung hingin, at mag-reboot.

Binubura niyon ang bawat user account at lahat ng nasa `/home`, itinatapon ang lahat ng package at system change na ginawa mo mula noong installation, at nililinis ang identity ng makina: mga network connection, host key, at lahat. Ang babalik ay ang setup wizard mula sa unang boot, handa para ilagay ng bagong may-ari nito ang sarili nilang pangalan at password, na nag-a-unlock din ng drive kung ito ay encrypted.

Tatlong bagay na dapat malaman muna:

- Gumagana ito sa pamamagitan ng pag-restore ng baseline [snapshot](48-system-snapshots.md) na kinukuha ng installer, kaya available lang ito sa mga makinang na-install mula sa Omarchy ISO.
- Hindi secure erase ang factory reset. Sa unencrypted drive, binubura nito ang iyong mga file, at sa encrypted, binabago nito ang password nang hindi nire-re-encrypt ang naroon. Kung sensitibo ang data, gamitin ang secure erase procedure ng manufacturer ng drive bago mag-reinstall at ipasa ang makina.
- Kung binuksan mo ang Secure Boot, [patayin ito](#turn-off-secure-boot) bago ang reset. Ang makinang inilipat sa systemd-boot para sa Secure Boot ay babalik sa orihinal nitong bootloader, kaya ise-set up ng susunod nitong may-ari ang Secure Boot mula sa simula.

## Mga Signing Key

Naka-sign ang bawat Omarchy ISO at package, kaya maaari mong suriin na ang na-download mo ay ang inilathala ng Omarchy. Ang public key para sa lahat ng ISO signature at Omarchy repo package ay `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([i-verify sa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Naglalaman din nito ang package na `omarchy/omarchy-keyring`, at ito ang paraan kung paano makakarating sa iyong makina ang anumang pagbabago ng key sa hinaharap.

Mahahanap mo ang signature para sa anumang ISO release sa pamamagitan ng pagdaragdag ng `.sig` sa URL nito, tulad ng `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Ang mga ISO ng China edition ay nagsisimula sa `omarchy-cn` sa halip, tulad ng `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Pinapasuri ng Secure Boot sa iyong computer na naka-sign ang bootloader (ang maliit na program na nagsisimula ng Omarchy) at ang kernel bago nito simulan ang mga ito, kaya walang napakialaman ang maaaring mag-load sa boot. Hindi mo ito kailangan para sa pang-araw-araw na paggamit, pero kailangan ito ng ilang laro, tulad ng [Fortnite](23-gaming.md#fortnite).

Gumagana ito sa karamihan ng mga Intel at AMD PC, at sa mga UEFI ARM64 machine na may TPM 2.0, ARM SMMU, at ang naka-sign na ARM64 kernel (`linux-omarchy-efi-signed`, tulad ng mga sinusuportahang Snapdragon laptop). Hindi ito available sa mga Mac, sa Raspberry Pi, sa Steam Deck, o sa mga ARM machine na walang TPM 2.0 o UEFI Secure Boot key management.

Ang pinakamadaling paraan para i-set up ito ay ang _Setup > Security > Secure Boot_ sa Omarchy menu (`Super + Space`), na gagabay sa iyo sa setup at muling bubukas pagkatapos ng bawat reboot. Kung wala ang menu item na iyon, hindi available ang Secure Boot sa install na ito. Ang mga hakbang sa ibaba ay ang parehong bagay na ginawa nang manu-mano. Sa mga MSI board, suriin din ang firmware preset sa hakbang 4 ng [Pagbukas ng Secure Boot](#turn-on-secure-boot).

Nangyayari ang ilang hakbang sa iyong mga UEFI setting, ang firmware setup screen na dating tinatawag na BIOS. Dumidiretso ang `systemctl reboot --firmware-setup` sa pag-restart papunta rito.

### Bago ka magsimula

Alamin kung ano ang isusuko mo:

- Hindi gumagana ang hibernation habang nakabukas ang Secure Boot.
- Hindi maibabalik ang ilang mas lumang snapshot.

Pagkatapos suriin ang bawat isa sa mga ito:

- **Windows na may BitLocker?** [I-suspend ang BitLocker](#windows-and-bitlocker) bago baguhin ang anumang bagay sa iyong mga UEFI setting.
- **Napapanahon ba?** Patakbuhin ang `omarchy update` at mag-reboot kung hingin nito.
- **Nakabukas ba ang TPM 2.0 at IOMMU?** Sa iyong mga UEFI setting, buksan ang **TPM 2.0**, ang security chip sa iyong computer (madalas tinatawag na Intel PTT o AMD fTPM), at ang **IOMMU**, na nagbabakod sa kung ano ang maaabot ng mga device sa memory (Intel VT-d o AMD-Vi).
- **Mabubura mo ba ang mga Secure Boot key?** Dapat hayaan ka ng iyong mga UEFI setting. Ang ilang laptop, tulad ng maraming Razer Blades, ay hindi, at hindi pa makakagamit ng Secure Boot.
- **Nasa Limine pa rin na may MBR disk?** Bago makalipat ang Omarchy sa systemd-boot para sa Secure Boot, dapat gumamit ng GPT ang disk na naglalaman ng iyong EFI system partition. Hihinto ang paglipat bago gumawa ng mga pagbabago kung makakita ito ng MBR (`dos`).
- **Aling bootloader?** Patakbuhin ang `omarchy boot backend`. Kung sabihin nitong `limine`, kailangan mong gamitin ang menu sa halip na ang mga hakbang sa ibaba, dahil ililipat muna nito ang iyong computer sa systemd-boot, ang bootloader na kailangan ng Secure Boot. Nangangailangan iyon ng dalawang reboot at hindi na maibabalik. Binubura ng paglipat ang iyong mas lumang mga snapshot, at maaaring mawala ang Windows sa boot menu, kaya tiyakin na kayang simulan ng sariling boot menu ng iyong computer ang Windows bago ka magsimula.

### Pagbukas ng Secure Boot

1. Suriin kung handa na ang iyong computer.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kung wala itong i-print, handa ka na. Kung mag-ulat ito ng problema, ayusin ito (tingnan ang [Pag-troubleshoot](#troubleshooting)) at patakbuhin ulit ang pagsusuri.

2. Kung na-set up mo na ang Omarchy Secure Boot at pinanatili ang mga key nito, o pinamamahalaan mo ang iyong mga key gamit ang `sbctl`, lumaktaw sa hakbang 3. Kung umaasa ka sa iba pang custom Secure Boot key, huminto rito at sumangguni sa sinumang namamahala ng mga key na iyon. Maaaring pigilan ng pagbabago sa mga ito ang ibang operating system sa pag-boot. Kung hindi, mag-reboot papunta sa iyong mga UEFI setting gamit ang `systemctl reboot --firmware-setup` at sundin ang mga hakbang para sa iyong firmware sa ibaba para pumasok sa Setup Mode. I-save ang iyong mga huling pagbabago at i-boot ang Omarchy.

3. Balik sa Omarchy, i-enroll ang mga Secure Boot key:

   ```bash
   sudo omarchy boot secure enable
   ```

   Sa Snapdragon X2 HP OmniBook Ultra 14, dumiretso sa pag-reboot papunta sa mga UEFI setting gamit ang `systemctl reboot --firmware-setup` at i-set ang **Secure Boot** sa **Enabled** bago i-boot ang Omarchy. Sa unang boot kaagad pagkatapos ng **Clear All Secure Boot Keys**, maaaring burahin ng HP firmware ang mga bagong na-enroll na key nang isang beses (kahit kapag direktang pumapasok sa UEFI); kung ipinapakita pa rin ng UEFI ang **Platform Key: Not Enrolled**, lumabas nang hindi nagse-save, mag-enroll ulit nang isa pang beses, pagkatapos i-enable ang **Secure Boot** sa UEFI. Sa iba pang mga modelo, mag-reboot nang normal.

4. Karamihan ng mga computer ay kusang binubuksan ang Secure Boot pagkatapos nito. Kung hindi ganoon ang sa iyo, buksan ito sa iyong mga UEFI setting. Sa mga ASUS board, i-set din ang **OS Type** sa **Windows UEFI Mode**.

   Sa mga MSI board, kung may opsyong **Secure Boot Preset** ang iyong mga UEFI setting, tiyaking naka-set ito sa **Maximum Security**, kahit kusang bumukas ang Secure Boot. Gawin ito bago ipagpatuloy ang BitLocker kung sinuspinde mo ito. Maaaring payagan ng preset na **Hardware/OS Compatibility** ang mga boot component na nabibigo sa mga signature check.

5. Suriin na gumagana ito. Dapat sabihin ng bawat linya ang `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kung sinuspinde mo ang BitLocker, mag-boot papunta sa Windows at [buksan itong muli](#windows-and-bitlocker).

### Pagbura ng mga Secure Boot key

Gamitin ang mga hakbang para sa iyong firmware para pumasok sa Setup Mode. Sa iba pang mga brand, piliin ang opsyon na nagbubura ng **lahat** ng Secure Boot key. Piliin lang ang **Restore Factory Keys** kapag hinihingi iyon ng mga hakbang na iyon. Iwasan ang **Reset All Keys** at **Reset BIOS Defaults**. Nag-iiba ang mga pangalan ng menu sa pagitan ng mga modelo, kaya suriin ang manual ng iyong computer kung hindi mo mahanap ang opsyon.

| Brand | Kung saan ito mahahanap |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: i-enable ang **Custom Mode**, pagkatapos ang **Delete All Keys**. Iwanang nakabukas ang Custom Mode. Sa mga modelo na may InsydeH2O _Security_ menu (tulad ng XPS 13 DX13260), i-set ang **Secure Boot** sa **Enabled**, ang **Select Secure Mode** sa **Audit Mode**, pagkatapos sa ilalim ng _Expert Key Management_ i-enable ang **Custom Mode** at i-set ang **Delete all Keys** sa **YES**; tanggapin ang anumang confirmation code na ipinapakita sa reboot. Tingnan ang [Pag-troubleshoot](#troubleshooting). Kung mananatiling itim ang screen sa startup pagkatapos sa desktop na may graphics card, isaksak ang monitor sa motherboard sa halip. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Sa ilang modelo, hindi binubura ng **Reset to Setup Mode** ang lahat ng ito. |
| **ASUS** | _Boot > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, pagkatapos _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, patayin ang **Provision Factory Default Keys**, pagkatapos _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, pagkatapos _Key Management > Reset to Setup Mode_. Sumagot ng hindi kung mag-alok ito ng **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: i-set ang **Secure Boot Mode** sa **Custom**, pagkatapos _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ sa OmniBook): **Clear All Secure Boot Keys**, pagkatapos kumpirmahin kapag nag-reboot ka. |
| **Framework** | _Security > Secure Boot > PK Options_: burahin lang ang **Platform Key (PK)**. Iwan ang **Enforce Secure Boot** kung ano ito habang binubura ang PK. Iwasan ang **Erase all Secure Boot Settings**, na maaaring magtago ng Secure Boot state mula sa Linux sa apektadong firmware. Kung nabura mo na ang mga key, patayin ang **Enforce Secure Boot**, piliin ang **Restore Secure Boot to Factory Settings**, pagkatapos i-save at i-boot ang Omarchy nang isang beses. Bumalik sa firmware para burahin ang PK at iwanang nakapatay ang **Enforce Secure Boot** hanggang ma-enroll ng Omarchy ang mga key nito. Pagkatapos mag-enroll at mag-reboot, buksang muli ang **Enforce Secure Boot** sa UEFI kung mananatiling nakapatay ang Secure Boot. |

### Windows and BitLocker

Ang BitLocker ay disk encryption ng Windows, at maaari nitong hingin ang recovery key nito kapag nagbago ang boot setup. Kaya kung gumagamit ka rin ng Windows na may BitLocker, i-suspend ito habang ise-set up mo ang Secure Boot. (Sapat na rito ang pag-suspend. Iba ang pag-install ng Omarchy katabi ng Windows: para roon, kailangang [ganap na patayin](04-dual-boot-install.md#bitlocker) ang BitLocker.)

Una, i-save ang iyong 48-digit recovery key sa lugar na iba sa computer na ito. Pagkatapos, bago baguhin ang anumang UEFI setting, magbukas ng terminal bilang administrator sa Windows at patakbuhin:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kapag handa ka nang buksang muli ang BitLocker, simulan ang Windows mula sa sariling boot menu ng iyong computer at patakbuhin ito sa isang administrator terminal.

```powershell
manage-bde -protectors -enable C:
```

### Pagpatay ng Secure Boot

1. Kung gumagamit ka ng Windows na may BitLocker, [i-suspend muna ito](#windows-and-bitlocker).
2. Mag-reboot papunta sa iyong mga UEFI setting gamit ang `systemctl reboot --firmware-setup` at i-set ang **Secure Boot** sa **Disabled**.
3. Balik sa Omarchy, patakbuhin:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kung sinuspinde mo ang BitLocker, mag-boot papunta sa Windows at [buksan itong muli](#windows-and-bitlocker).

### Pag-troubleshoot

| Problema | Pag-ayos |
|---|---|
| Binabanggit ng pagsusuri ang mga DKMS module | Ang mga DKMS module ay mga driver na ang computer mo mismo ang nag-build, at hindi mai-load ng Secure Boot ang mga iyon. Alisin ang package na `-dkms` na pinapangalanan nito at ang natitirang folder nito sa `/var/lib/dkms`, o palitan ito ng naka-sign na bersyon ng Omarchy, tulad ng `linux-omarchy-nvidia-open` para sa `nvidia-open-dkms`. Para sa mga Xbox controller, patakbuhin ang `omarchy install gaming xbox-controllers`. Kailangan ng mga naka-sign na driver na ang `linux-omarchy` ang iyong tanging kernel, at hindi pinipigilan sa mga update. |
| Nawawala ang TPM 2.0 | Buksan ang **TPM 2.0** (Intel PTT o AMD fTPM) sa iyong mga UEFI setting. Kung may PCR bank setting, piliin ang **SHA-256**. |
| Hindi available ang IOMMU | Buksan ang **Intel VT-d** o **AMD-Vi** sa iyong mga UEFI setting. |
| `iommu.passthrough=0 missing or overridden` | Patakbuhin ang `sudo omarchy boot rebuild` at mag-reboot. |
| May `immutable` key error habang nag-e-enroll | Maaaring may umiiral na firmware key na humaharang sa enrollment. Kung nagse-set up ka gamit ang mga bagong key, sundin ang [mga tagubilin para sa iyong firmware](#clearing-secure-boot-keys) para pumasok sa Setup Mode. |
| Patuloy kang hinihilingan ng setup na burahin ang mga key, o **Audit Mode** lang ang iniaalok ng UEFI | Sa apektadong Dell firmware, burahin ang lahat ng Secure Boot key at piliin ang **Audit Mode** sa UEFI. Sa XPS 13 DX13260 InsydeH2O firmware (_Security_ tab), i-set ang **Secure Boot** sa **Enabled**, ang **Select Secure Mode** sa **Audit Mode**, pagkatapos sa ilalim ng _Expert Key Management_ i-set ang **Custom Mode** sa **Enabled** at ang **Delete all Keys** sa **YES**, at tanggapin ang confirmation code na ipinapakita sa reboot. Nananatiling nakapatay ang pagpapatupad ng Secure Boot habang nasa Audit Mode ang firmware. I-boot ang Omarchy at buksan ang _Setup > Security > Secure Boot_. Piliin ang **Re-enroll Secure Boot keys** kung iniaalok, pagkatapos kumpirmahin ang **Enable Secure Boot now?** at sundin ang mga tagubilin ng wizard para sa reboot. |
| `SecureBoot=0` pagkatapos mag-reboot | Buksan ang **Secure Boot** sa iyong mga UEFI setting. Sa mga ASUS board, i-set din ang **OS Type** sa **Windows UEFI Mode**. |
| May `extra signature` error | May ibang tool, tulad ng `sbctl sign`, na muling nag-sign ng mga boot file ng Omarchy. Patakbuhin ang `sudo omarchy boot secure status` at gamitin ang `sudo sbctl remove-file <path>` para sa bawat path na nakalista sa linyang `sbctl tracking`. Kung pinapangalanan ng error ang kernel, i-reinstall ito gamit ang `sudo pacman -S linux-omarchy`. Kung pinapangalanan nito ang loader, patakbuhin ang `sudo pacman -S systemd-boot-omarchy-signed`. Pagkatapos patakbuhin ang `sudo omarchy boot rebuild`. Huwag gamitin ang `sbctl sign` sa mga file ng Omarchy. |
| Tumangging tumakbo ang factory reset o snapshot restore | [Patayin muna ang Secure Boot](#turn-off-secure-boot). |
