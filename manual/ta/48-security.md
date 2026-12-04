# பாதுகாப்பு

Omarchy பாதுகாப்பை மிகவும் தீவிரமாக எடுத்துக்கொள்கிறது. இது _உண்மையான உலகில்_ _உண்மையான வேலையைச்_ செய்ய நீங்கள் பயன்படுத்தக்கூடிய ஒரு operating system ஆக இருக்க வேண்டும் என்பதே நோக்கம். ஒரு laptop தொலைந்துபோவது ஒரு பாதுகாப்பு அவசரநிலைக்கு வழிவகுக்க முடியாத இடம். எனவே நாங்கள் செய்வது இதுதான்:

1. *முழு வட்டு குறியாக்கம் எப்போதும் இயக்கத்தில் உள்ளது*: உங்கள் தரவின் பௌதிகப் பாதுகாப்பை உறுதிப்படுத்துவதில் இதுவே மிக முக்கியமான படியாகும். உங்கள் கணினி தொலைந்துபோனாலோ திருடப்பட்டாலோ, தரவு நிலையான LUKS (Linux Unified Key Setup) ஐப் பயன்படுத்தி முழுமையாகக் குறியாக்கம் செய்யப்பட்டிருக்கும்.
2. *ஃபயர்வால் இயல்பாகவே இயக்கப்பட்டிருக்கும்*: உள்வரும் அனைத்து போக்குவரத்தும் இயல்பாகவே தடுக்கப்படும், சில விதிவிலக்குகளுடன்: [LocalSend](https://localsend.org/) க்கான port 53317; Docker bridge முகவரியில் (172.17.0.1) கணினியின் சொந்த resolver க்கான DNS வினவல்கள், Docker தனது containers க்கு வழங்கும் private முகவரி வரம்புகளிலிருந்து ஏற்றுக்கொள்ளப்படும்; மற்றும் multicast DNS (port 5353), இது உங்கள் network இல் உள்ள printers மற்றும் பிற சாதனங்கள் ஒன்றையொன்று கண்டறிய அனுமதிக்கிறது, மேலும் உங்கள் கணினியின் பெயரை அங்கும் அறிவிக்கிறது. அவற்றுக்கு மேல், ping, உங்கள் router இடமிருந்து ஒரு முகவரியைப் பெறுதல் (DHCP), மற்றும் UPnP discovery ஆகியவற்றுக்கான UFW இன் நிலையான அனுமதிகளை ஃபயர்வால் தக்கவைக்கிறது. _Setup > Security > SSHD_ வழியாக நீங்கள் அதை இயக்கும் வரை ssh கூட அணைக்கப்பட்டிருக்கும்; அது உங்கள் SSH விசையை அங்கீகரிக்கிறது, கடவுச்சொல் உள்நுழைவுகளை அணைக்கிறது, அதன் பிறகே port 22 ஐத் திறக்கிறது (brute force க்கு எதிராக rate limited). உங்கள் containers தற்செயலாக உலகுக்கு வெளிப்படுவதைத் தடுக்க, [ufw-docker](https://github.com/chaifeng/ufw-docker) அமைப்பைப் பயன்படுத்தி Docker அணுகலையும் நாங்கள் கட்டுப்படுத்துகிறோம்.
3. *Arch எப்போதும் சமீபத்திய புதுப்பிப்புகளைக் கொண்டுள்ளது*: Omarchy கட்டமைக்கப்பட்டுள்ள அடிப்படை distro வான Arch, ஒரு rolling distribution ஆகும். அதாவது, எந்தவொரு package இலும் கண்டறியப்பட்டு சரிசெய்யப்படும் எந்தவொரு பாதுகாப்புக் குறைபாடும் `omarchy-update` ஐப் பயன்படுத்தி நிறுவுவதற்கு விரைவாகக் கிடைக்கும். அந்த வழியில் நீங்கள் எப்போதும் எல்லாவற்றின் சமீபத்திய, மிகவும் பாதுகாப்பான பதிப்புகளையே இயக்குகிறீர்கள்.
4. *Omarchy தனது சொந்த packages மற்றும் mirror ஐப் பராமரிக்கிறது*: Omarchy இயல்பாக Arch இன் சொந்த core/extra/multilib repositories (ARM கணினிகளில் Arch Linux ARM இன்) மற்றும் அதன் சொந்த Omarchy Package Repository இலிருந்து வரும் packages ஐ மட்டுமே நம்பியிருக்கிறது. நீங்கள் AUR இலிருந்து நேரடியாக மென்பொருளை நிறுவலாம், ஆனால் அடிப்படை நிறுவல் அவ்வாறு செய்யாது — third-party browsers போன்ற சில விருப்ப நிறுவல்கள் மட்டுமே AUR இலிருந்து பெறுகின்றன.
5. *Cloudflare எங்களை DDoS இலிருந்து பாதுகாக்கிறது*: Omarchy distribution infrastructure — ISOs, Omarchy packages, Arch mirror — Cloudflare இன் வலிமையான DDoS கவசத்தின் பின்னால் பாதுகாக்கப்பட்டு, அவர்களின் CDN இல் hosted செய்யப்பட்டுள்ளது. இது மிகச் சிறந்த availability ஐ வழங்குகிறது.

## உங்கள் கடவுச்சொற்களை மாற்றுதல்

குறியாக்கம் செய்யப்பட்ட நிறுவலில் உங்களுக்கு இரண்டு கடவுச்சொற்கள் உள்ளன: boot இல் drive ஐத் திறக்கும் ஒன்று, மற்றும் நீங்கள் உள்நுழையவும் `sudo` செய்யவும் பயன்படுத்தும் ஒன்று. Setup அவற்றை ஒன்றாகவே ஆக்குகிறது. Omarchy menu வில் உள்ள _Update > Password_ இரண்டையும் ஒரே நேரத்தில் மாற்றுகிறது, எனவே அவை ஒன்றாகவே இருக்கும்: அது தற்போதைய drive கடவுச்சொல்லைக் கேட்கிறது, பின்னர் புதியதைக் கேட்கிறது, drive இன் கடவுச்சொல்லை மாற்றுகிறது, பின்னர் உங்கள் உள்நுழைவுக் கடவுச்சொல்லை அதற்கு ஏற்றவாறு அமைக்கிறது. drive குறியாக்கம் இல்லாமல் அது உங்கள் உள்நுழைவுக் கடவுச்சொல்லை மட்டும் மாற்றுகிறது. ஒரு மாற்றம் இடையில் தடைபட்டால், _Update > Password_ ஐ மீண்டும் இயக்கவும்: அது இப்போது drive ஐத் திறக்கும் கடவுச்சொல்லைக் கேட்கிறது, மாற்றத்தை முடிக்கிறது, மற்றும் உங்கள் உள்நுழைவுக் கடவுச்சொல்லை அதுவாக அமைக்கிறது. மற்றொரு குறியாக்கம் செய்யப்பட்ட drive இன் கடவுச்சொல்லை மாற்ற, ஒரு terminal இல் `omarchy-drive-password` ஐ இயக்கவும்.

## நீங்கள் ஏற்கனவே பயன்படுத்திய ஒரு கணினியை வேறொருவரிடம் கொடுத்தல்

உங்கள் கணினியை வேறொருவரிடம் கொடுக்கிறீர்கள் என்றால், அதை நீங்கள் மீண்டும் நிறுவ வேண்டியதில்லை. Omarchy menu வில் _Remove > Factory Reset_ ஐ இயக்கவும், உறுதிப்படுத்த `reset` என்று type செய்யவும், கேட்கப்பட்டால் உங்கள் drive குறியாக்கக் கடவுச்சொல்லை உள்ளிடவும், மற்றும் reboot செய்யவும். அது ஒவ்வொரு user account ஐயும் `/home` இல் உள்ள அனைத்தையும் அழிக்கிறது, நிறுவலுக்குப் பிறகு நீங்கள் செய்த அனைத்து packages மற்றும் system மாற்றங்களையும் நீக்குகிறது, மற்றும் கணினியின் அடையாளத்தைத் துடைக்கிறது — network connections, host keys, மற்றும் அனைத்தையும். மீண்டும் தொடங்குவது முதல் boot இல் வந்த setup wizard ஆகும், அதன் புதிய உரிமையாளர் தங்கள் சொந்தப் பெயரையும் ஒரு கடவுச்சொல்லையும் உள்ளிடத் தயாராக இருக்கும், அது குறியாக்கம் செய்யப்பட்டிருந்தால் drive ஐயும் திறக்கும்.

அது installer எடுக்கும் baseline snapshot ஐ மீட்டமைப்பதன் மூலம் செயல்படுகிறது, எனவே அது Omarchy ISO விலிருந்து நிறுவப்பட்ட கணினிகளில் மட்டுமே கிடைக்கும். மேலும், பழைய installers அனுமதித்தது போல, குறியாக்கம் இல்லாமல் நிறுவப்பட்ட drive இல், ஒரு reset என்பது secure erase அல்ல, வெறும் deletion மட்டுமே, எனவே தரவு உணர்திறன் வாய்ந்ததாக இருந்தால், அதற்குப் பதிலாக ஒரு fresh install செய்யவும்.

## கடவுச்சொல் இல்லாத sudo

சில நேரங்களில் `sudo` கேட்பதை நிறுத்த வேண்டும் என்று நீங்கள் விரும்புவீர்கள், பெரும்பாலும் ஒரு AI agent உங்களுக்காக நீண்ட நேரம் system வேலையைச் செய்யும்போது. _Setup > Security > Passwordless Sudo_ எவ்வளவு நேரம் அணுகலை அனுமதிக்க வேண்டும் என்று கேட்கிறது: **15 நிமிடங்கள்**, **1 மணி நேரம்**, **1 நாள்**, அல்லது **நிரந்தரமாக**. அணுகல் செயலில் இருக்கும்போது மற்ற menu bar indicators க்கு அருகில் ஒரு சிவப்பு எச்சரிக்கை icon தோன்றும். அதை click செய்யவும் அல்லது அணுகலை அணைக்க command ஐ மீண்டும் இயக்கவும். `omarchy-sudo-passwordless 30` உடன் உங்கள் சொந்த நிமிடங்களின் எண்ணிக்கையையும் (1 முதல் 1440 வரை) நீங்கள் வழங்கலாம், அல்லது `omarchy-sudo-passwordless permanent` ஐப் பயன்படுத்தலாம்.

காலக்கெடுவைத் தாண்டிய ஒரு suspend இலிருந்து மீண்டும் தொடங்கிய உடனேயே உட்பட, கால அணுகல் தானாகவே காலாவதியாகிறது. கணினியை மறுதொடக்கம் செய்வது அதை முன்கூட்டியே முடிக்கிறது. நிரந்தர அணுகல் reboots க்குப் பிறகும் நீடிக்கும், நீங்கள் அதை முடக்கும் வரை இயக்கப்பட்டே இருக்கும்.

Omarchy இன் settings package ஐப் புதுப்பிப்பது அல்லது அகற்றுவது, அதன் expiry support மாறுவதற்கு முன்பே எந்தவொரு தற்காலிக grant ஐயும் முடிக்கிறது. command ஒரு authorization அல்லது cleanup பிழையைப் புகாரளித்தால், மற்றொரு grant ஐ இயக்க முயற்சிக்கும் முன் அதைத் தீர்க்கவும்; ஒரு பிழை என்பது கடவுச்சொல் இல்லாத அணுகல் செயலில் இல்லை என்று அர்த்தமல்ல.

இதைப் பற்றித் தெளிவாக இருங்கள்: அது இயக்கத்தில் இருக்கும்போது, உங்கள் user ஆக இயங்கும் எதுவும் கேட்கப்படாமலேயே root ஆக எதையும் செய்ய முடியும். அதுதான் முழு நோக்கமும், அதுவே முழு அபாயமும் கூட.

## கடவுச்சொல் இல்லாத உள்நுழைவு

சில கணினிகள் disk கடவுச்சொல்லை type செய்ய யாரும் இல்லாமல் தொடங்க வேண்டும்: ஒரு remote machine, ஒரு home server, அல்லது நீங்கள் ஒரு agent இடம் கொடுத்த ஒன்று. _Setup > Security > Passwordless Login_ disk ஐத் திறக்கும் ஒரு விசையை boot image இல் வைக்கிறது, எனவே கணினி நேரடியாக உங்கள் desktop க்கு boot ஆகிறது, **அடுத்த boot** க்கு, **அடுத்த 3 boots** க்கு, அல்லது **எப்போதும்**. sleep இலிருந்து விழிப்பதும் உங்கள் கடவுச்சொல்லைக் கேட்பதை நிறுத்துகிறது. அதை அணைக்க அதை மீண்டும் இயக்கவும், அது disk இலிருந்து விசையை அகற்றுகிறது.

அது இயக்கத்தில் இருக்கும்போது, குறியாக்கம் இனி கணினியை அதை எடுத்துச் செல்லும் ஒருவரிடமிருந்து பாதுகாக்காது: விசை அதனுடனேயே பயணிக்கிறது. உங்களுக்குத் தேவைப்படும் வரை மட்டுமே அதை இயக்கவும்.

## Secure Boot

Secure Boot உங்கள் கணினி bootloader மற்றும் kernel ஐத் தொடங்குவதற்கு முன்பு அவை கையொப்பமிடப்பட்டுள்ளனவா என்று சரிபார்க்கச் செய்கிறது. [Fortnite](26-gaming.md#fortnite) போல சில games க்கு அது தேவைப்படுகிறது. அது பெரும்பாலான Intel மற்றும் AMD PCs இல் செயல்படுகிறது. Macs, Steam Deck, மற்றும் HP ZBook Ultra G3a 16 ஆகியவை விலக்கப்பட்டுள்ளன. ZBook க்கு Secure Boot உடன் முரண்படும் ஒரு sleep workaround தேவைப்படுகிறது.

### நீங்கள் தொடங்குவதற்கு முன்

- நீங்கள் Windows ஐ BitLocker உடன் பயன்படுத்தினால், உங்கள் UEFI settings இல் எதையும் மாற்றுவதற்கு முன்பு [BitLocker ஐ இடைநிறுத்தவும்](#windows-and-bitlocker).
- `omarchy update` ஐ இயக்கவும், அது கேட்டால் reboot செய்யவும்.
- உங்கள் UEFI settings இல், **TPM 2.0** (பெரும்பாலும் Intel PTT அல்லது AMD fTPM என்று அழைக்கப்படுகிறது) மற்றும் **IOMMU** (Intel VT-d அல்லது AMD-Vi) ஐ இயக்கவும்.
- உங்கள் UEFI settings Secure Boot விசைகளை அழிக்க உங்களை அனுமதிக்க வேண்டும். பல Razer Blades போன்ற சில laptops அவ்வாறு செய்யாது, இன்னும் Secure Boot ஐப் பயன்படுத்த முடியாது.
- `omarchy-boot-backend` ஐ இயக்கவும். அது `limine` என்று சொன்னால், கீழே உள்ள படிகளுக்குப் பதிலாக Omarchy menu வில் (`Super + Space`) _Setup > Security > Secure Boot_ ஐப் பயன்படுத்தவும். அது முதலில் உங்கள் கணினியை Secure Boot க்குத் தேவையான boot loader ஆன systemd-boot க்கு மாற்றுகிறது, இதற்கு இரண்டு reboots தேவைப்படும் மற்றும் அதைச் செயல்தவிர்க்க முடியாது, பின்னர் Secure Boot ஐ இயக்குவதன் வழியாக உங்களை அழைத்துச் செல்கிறது. இந்த மாற்றம் உங்கள் பழைய snapshots ஐ நீக்குகிறது, மேலும் Windows boot menu விலிருந்து விலகக்கூடும், எனவே நீங்கள் தொடங்குவதற்கு முன்பு உங்கள் கணினியின் சொந்த boot menu Windows ஐத் தொடங்க முடியும் என்பதை உறுதிப்படுத்தவும். அந்த menu item அங்கு இல்லை என்றால், இந்த நிறுவலில் Secure Boot கிடைக்காது.
- Secure Boot இயக்கத்தில் இருக்கும்போது Hibernation செயல்படாது, மேலும் சில பழைய snapshots ஐ மீட்டமைக்க முடியாது.

### Secure Boot ஐ இயக்கவும்

1. உங்கள் கணினி தயாராக உள்ளதா என்று சரிபார்க்கவும்.

   ```bash
   sudo omarchy boot secure --check
   ```

   அது எதையும் print செய்யவில்லை என்றால், நீங்கள் தயாராக உள்ளீர்கள். அது ஒரு சிக்கலைப் புகாரளித்தால், அதைச் சரிசெய்யவும் ([சிக்கல் தீர்த்தல்](#troubleshooting) ஐப் பார்க்கவும்) மற்றும் check ஐ மீண்டும் இயக்கவும்.

2. நீங்கள் ஏற்கனவே Omarchy Secure Boot ஐ அமைத்து அதன் விசைகளைத் தக்கவைத்திருந்தால், அல்லது உங்கள் விசைகளை `sbctl` உடன் நிர்வகித்தால், படி 3 க்குச் செல்லவும். நீங்கள் மற்ற custom Secure Boot விசைகளை நம்பியிருந்தால், இங்கேயே நிறுத்தி அந்த விசைகளை நிர்வகிப்பவரிடம் சரிபார்க்கவும். அவற்றை அழிப்பது மற்றொரு operating system boot ஆவதைத் தடுக்கலாம். இல்லையெனில், `systemctl reboot --firmware-setup` உடன் உங்கள் UEFI settings க்கு reboot செய்யவும், கீழே உள்ள அட்டவணையில் காட்டப்பட்டுள்ளபடி அனைத்து Secure Boot விசைகளையும் அழிக்கவும், பின்னர் save செய்து exit செய்யவும்.

3. Omarchy க்குத் திரும்பியதும், Secure Boot ஐ இயக்கி reboot செய்யவும்:

   ```bash
   sudo omarchy boot secure enable
   ```

4. பெரும்பாலான கணினிகள் இதற்குப் பிறகு Secure Boot ஐத் தாங்களாகவே இயக்குகின்றன. உங்களுடையது அவ்வாறு செய்யவில்லை என்றால், அதை உங்கள் UEFI settings இல் இயக்கவும். ASUS boards இல், **OS Type** ஐ **Windows UEFI Mode** என்றும் அமைக்கவும்.

5. அது செயல்படுகிறதா என்று சரிபார்க்கவும். ஒவ்வொரு வரியும் `PASS` என்று சொல்ல வேண்டும்:

   ```bash
   sudo omarchy boot secure status
   ```

6. நீங்கள் BitLocker ஐ இடைநிறுத்தியிருந்தால், Windows க்கு boot செய்து [அதை மீண்டும் இயக்கவும்](#windows-and-bitlocker).

### Secure Boot விசைகளை அழித்தல்

**அனைத்து** விசைகளையும் அழிக்கும் option ஐத் தேர்ந்தெடுக்கவும். **Restore Factory Keys**, **Reset All Keys**, அல்லது **Reset BIOS Defaults** ஐத் தேர்ந்தெடுக்காதீர்கள். Menu பெயர்கள் models க்கு இடையில் மாறுபடும், எனவே அதைக் கண்டுபிடிக்க முடியவில்லை என்றால் உங்கள் கணினியின் manual ஐப் பார்க்கவும்.

| பிராண்ட் | அதை எங்கே கண்டுபிடிப்பது |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** ஐ இயக்கவும், பின்னர் **Delete All Keys**. Custom Mode ஐ இயக்கத்திலேயே விடவும். graphics card உள்ள desktop இல் அதன் பிறகு startup இல் திரை கருப்பாகவே இருந்தால், அதற்குப் பதிலாக monitor ஐ motherboard இல் செருகவும். |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. சில models இல், **Reset to Setup Mode** அவை அனைத்தையும் அழிக்காது. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** ஐ **Custom** என அமைக்கவும், பின்னர் _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** ஐ **Custom** என அமைக்கவும், **Provision Factory Default Keys** ஐ அணைக்கவும், பின்னர் _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** ஐ **Custom** என அமைக்கவும், பின்னர் _Key Management > Reset to Setup Mode_. **Reset without saving** என்று அது வழங்கினால் no என்று பதிலளிக்கவும். |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** ஐ **Custom** என அமைக்கவும், பின்னர் _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, பின்னர் நீங்கள் reboot செய்யும்போது உறுதிப்படுத்தவும். |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot** ஐ இயக்கத்திலேயே விடவும். |

### Windows மற்றும் BitLocker

நீங்கள் Windows ஐ BitLocker உடன் பயன்படுத்தினால், உங்கள் 48-digit recovery key ஐ இந்தக் கணினியைத் தவிர வேறு எங்காவது save செய்யவும். எந்தவொரு UEFI settings ஐயும் மாற்றுவதற்கு முன்பு, Windows இல் administrator ஆக ஒரு terminal ஐத் திறந்து இதை இயக்கவும்:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

நீங்கள் BitLocker ஐ மீண்டும் இயக்கத் தயாராக இருக்கும்போது, உங்கள் கணினியின் சொந்த boot menu விலிருந்து Windows ஐத் தொடங்கி, ஒரு administrator terminal இல் இதை இயக்கவும்.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot ஐ அணைக்கவும்

1. நீங்கள் Windows ஐ BitLocker உடன் பயன்படுத்தினால், முதலில் [அதை இடைநிறுத்தவும்](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` உடன் உங்கள் UEFI settings க்கு reboot செய்து **Secure Boot** ஐ **Disabled** என அமைக்கவும்.
3. Omarchy க்குத் திரும்பியதும், இதை இயக்கவும்:

   ```bash
   sudo omarchy boot secure disable
   ```

4. நீங்கள் BitLocker ஐ இடைநிறுத்தியிருந்தால், Windows க்கு boot செய்து [அதை மீண்டும் இயக்கவும்](#windows-and-bitlocker).

### சிக்கல் தீர்த்தல்

| சிக்கல் | தீர்வு |
|---|---|
| check DKMS modules ஐக் குறிப்பிடுகிறது | Secure Boot உங்கள் கணினி தானே உருவாக்கிய drivers ஐ load செய்ய முடியாது. அது பெயரிடும் `-dkms` package ஐயும் `/var/lib/dkms` இல் உள்ள அதன் மீதமுள்ள folder ஐயும் அகற்றவும், அல்லது `nvidia-open-dkms` க்கான `linux-omarchy-nvidia-open` போன்ற Omarchy இன் கையொப்பமிடப்பட்ட பதிப்பால் அதை மாற்றவும். Xbox controllers க்கு, `omarchy install gaming xbox-controllers` ஐ இயக்கவும். கையொப்பமிடப்பட்ட drivers க்கு `linux-omarchy` உங்கள் ஒரே kernel ஆக இருக்க வேண்டும், மற்றும் updates இலிருந்து தடுத்து வைக்கப்படக்கூடாது. |
| TPM 2.0 காணவில்லை | உங்கள் UEFI settings இல் **TPM 2.0** (Intel PTT அல்லது AMD fTPM) ஐ இயக்கவும். ஒரு PCR bank setting இருந்தால், **SHA-256** ஐத் தேர்ந்தெடுக்கவும். |
| IOMMU கிடைக்கவில்லை | உங்கள் UEFI settings இல் **Intel VT-d** அல்லது **AMD-Vi** ஐ இயக்கவும். |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy-boot-rebuild` ஐ இயக்கி reboot செய்யவும். |
| enrollment இன் போது ஒரு `immutable` விசைப் பிழை | உங்கள் firmware ஒரே ஒரு விசையை மட்டும் அழித்திருக்கலாம். நீங்கள் புதிய விசைகளுடன் அமைக்கிறீர்கள் என்றால், **அனைத்து** Secure Boot விசைகளையும் அழிக்கும் option ஐப் பயன்படுத்தவும். |
| reboot செய்த பிறகு `SecureBoot=0` | உங்கள் UEFI settings இல் **Secure Boot** ஐ இயக்கவும். ASUS boards இல், **OS Type** ஐ **Windows UEFI Mode** என்றும் அமைக்கவும். |
| ஒரு `extra signature` பிழை | `sbctl sign` போன்ற மற்றொரு tool, Omarchy இன் boot files ஐ மீண்டும் கையொப்பமிட்டுள்ளது. `sudo omarchy boot secure status` ஐ இயக்கவும் மற்றும் `sbctl tracking` வரியில் பட்டியலிடப்பட்டுள்ள ஒவ்வொரு path க்கும் `sudo sbctl remove-file <path>` ஐப் பயன்படுத்தவும். பிழை kernel ஐப் பெயரிட்டால், அதை `sudo pacman -S linux-omarchy` உடன் மீண்டும் நிறுவவும். அது loader ஐப் பெயரிட்டால், `sudo pacman -S systemd-boot-omarchy-signed` ஐ இயக்கவும். பின்னர் `sudo omarchy-boot-rebuild` ஐ இயக்கவும். Omarchy இன் files இல் `sbctl sign` ஐப் பயன்படுத்தாதீர்கள். |
| Factory reset அல்லது snapshot restore இயங்க மறுக்கிறது | முதலில் [Secure Boot ஐ அணைக்கவும்](#turn-off-secure-boot). |

## கையொப்ப விசைகள்

அனைத்து ISO signatures மற்றும் Omarchy repo package க்கான public key `40DFB630FF42BCFFB047046CF0134EE680CAC571` ஆகும் ([openpgp.org இல் சரிபார்க்கவும்](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` package இதையும் கொண்டுள்ளது, மேலும் சாத்தியமான எந்தப் புதுப்பிப்புகளையும் தடையின்றி வெளியிட இது பயன்படுத்தப்படும்.

எந்தவொரு ISO release இன் signature ஐயும் அதன் URL இல் `.sig` ஐச் சேர்ப்பதன் மூலம் நீங்கள் கண்டுபிடிக்கலாம், `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` அல்லது `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` போல.
