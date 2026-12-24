# Windows உடன் Dual Boot

அதே drive-இல் Windows (அல்லது மற்றொரு OS) பக்கத்திலேயே Omarchy-ஐ நிறுவி, computer தொடங்கும்போது அவற்றில் ஒன்றைத் தேர்ந்தெடுக்கலாம். Omarchy-க்குத் தேவை ஒதுக்கப்படாத இடம் மட்டுமே; Windows-ஐச் சுருக்கி அந்த இடத்தை உருவாக்கலாம். Omarchy பக்கம் முழு-drive நிறுவலைப் போலவே சரியாக மறையாக்கம் செய்யப்படும்; தரமான Linux disk மறையாக்கமான LUKS உடன்.

மொத்த வேலையும் நான்கு படிகள்தான்:

1. Windows-இல் [BitLocker](#bitlocker) இயக்கத்தில் இருந்தால் அதை அணைக்கவும்.
2. Windows partition-ஐச் சுருக்கி [இடம் உருவாக்கவும்](#making-space-on-windows).
3. அந்தக் காலி இடத்தில் [Omarchy-ஐ நிறுவவும்](#installing-omarchy).
4. Boot-இல் [உங்கள் OS-ஐத் தேர்ந்தெடுக்கவும்](#choosing-your-os-at-boot).

தொடங்குவதற்கு முன் இழக்க முடியாத எதையும் backup செய்யவும். Partition-களின் அளவை மாற்றுவது வழக்கமான வேலைதான், ஆனாலும் அது உங்கள் drive-இல் செய்யும் அறுவை சிகிச்சைதான்.

## BitLocker

BitLocker என்பது Windows-இன் disk மறையாக்கம்; disk இன்னும் அதைப் பயன்படுத்தினால் Omarchy installer நின்றுவிடும். எனவே முதலில் அதை அணைக்கவும்:

1. Windows-இல், அந்த disk-இல் உள்ள ஒவ்வொரு drive-க்கும் **Control Panel > BitLocker Drive Encryption**-இல் BitLocker-ஐ அணைக்கவும், அல்லது **Settings > Privacy & security > Device encryption**-ஐ அணைக்கவும்.
2. Volume-ஐச் சுருக்குவதற்கு முன் மறையாக்கம் நீக்கம் முடியும் வரை காத்திருக்கவும்.

BitLocker-ஐ இடைநிறுத்துவது இங்கே போதாது. (இடைநிறுத்துவது என்பது [Secure Boot-ஐ அமைப்பதற்கு](49-security.md#windows-and-bitlocker) முன் செய்வது; அது வேறு வேலை.)

![Device encryption அணைக்கப்பட்ட Windows Settings](images/dual-boot-7.webp)

## Windows-இல் இடம் உருவாக்குதல்

1. Start menu-வில் `disk management` என்று type செய்து **Create and format hard disk partitions** என்ற விருப்பத்தைத் தேர்ந்தெடுக்கவும்.

!["disk management" என்று Windows start menu-வில் தேடுதல்](images/dual-boot-1.webp)

2. Windows partition-ஐ right-click செய்து **Shrink Volume** என்பதைத் தேர்ந்தெடுக்கவும்.

![Disk Management-இல் C: partition-ஐ right-click செய்து Shrink Volume தேர்ந்தெடுத்தல்](images/dual-boot-2.webp)

3. Volume-ஐ எவ்வளவு சுருக்க விரும்புகிறீர்கள் என்பதை உள்ளிடவும். இதுதான் அதன் boot partition உட்பட உங்கள் எதிர்கால Omarchy நிறுவலின் அளவாக இருக்கும்.

![Shrink dialog-இல் சுருக்க வேண்டிய அளவாக 51200 MB உள்ளிடப்பட்டுள்ளது](images/dual-boot-3.webp)

முடித்த பிறகு, இது போன்ற ஒன்றைக் காண வேண்டும்; இந்த எடுத்துக்காட்டில் 50GB பகுதியில்தான் Omarchy நிறுவப்படும்.

![C: partition-க்குப் பிறகு 50 GB ஒதுக்கப்படாத இடத்தைக் காட்டும் Disk Management](images/dual-boot-4.webp)

## Omarchy-ஐ நிறுவுதல்

Omarchy USB stick-ஐ boot செய்து, [Omarchy-ஐ நிறுவுதலில்](02-getting-started.md) உள்ளது போல installer வழியாகச் செல்லவும். ஒரே வித்தியாசம் உங்கள் disk-ஐத் தேர்ந்தெடுத்த பிறகு வரும்: உங்களுக்கு **Free space install** என்ற விருப்பம் வழங்கப்படும். Installer முழு disk-ஐயும் அழித்துவிடாமல் இருக்க அதைத் தேர்ந்தெடுக்கவும்.

!["Free space install (alongside existing data)" தேர்ந்தெடுக்கப்பட்ட installer](images/dual-boot-5.webp)

எல்லாம் சரியாக இருக்கிறதா என்று உறுதிசெய்து, வழக்கம் போல நிறுவல் முடியும் வரை காத்திருக்கவும்.

![50 GB காலி இடத்தில் Omarchy-ஐ நிறுவுவதை உறுதிசெய்யக் கேட்கும் installer](images/dual-boot-6.webp)

## Boot-இல் உங்கள் OS-ஐத் தேர்ந்தெடுத்தல்

Omarchy-க்கும் Windows-க்கும் இடையே எப்படித் தேர்ந்தெடுப்பது என்பது உங்கள் bootloader-ஐப் பொறுத்தது; bootloader என்பது operating system-ஐத் தொடங்கும் சிறிய program. உங்களிடம் எது இருக்கிறது என்று பார்க்க `omarchy boot backend` என்று run செய்யவும்:

| அது அச்சிடுவது | Windows-க்குச் செல்வது எப்படி |
| --- | --- |
| `systemd-boot` | Windows boot menu-வில் தானாகவே தோன்றும். Menu தோன்றாவிட்டால், computer தொடங்கும்போது `Space`-ஐப் பிடித்து வைக்கவும். Windows பட்டியலில் இல்லையென்றால், அதற்குப் பதிலாக உங்கள் computer-இன் சொந்த boot menu-விலிருந்து Windows Boot Manager-ஐத் தேர்ந்தெடுக்கவும். |
| `limine` | Windows-ஐ menu-வில் சேர்க்க `limine-scan` என்று run செய்யவும். Menu-வைத் திறக்க Limine தொடங்கியவுடன் ஏதேனும் key-ஐ அழுத்தவும். |

## BitLocker-ஐ மீண்டும் இயக்குதல்

பின்னர் BitLocker-ஐ மீண்டும் இயக்கினால், Omarchy-இன் menu-விலிருந்து அல்லாமல் உங்கள் computer-இன் சொந்த boot menu-விலிருந்து Windows-ஐத் தொடங்கவும். Omarchy-இன் menu-விலிருந்து தொடங்கினால், Windows அதன் BitLocker recovery key-ஐக் கேட்கும்.

அதன் பிறகு Secure Boot-ஐ அமைத்தால், அதைச் செய்வதற்கு முன் [BitLocker-ஐ இடைநிறுத்தவும்](49-security.md#windows-and-bitlocker).

## Windows-ஐ மீண்டும் நிறுவுதல்

இந்த computer Windows உடன் வந்திருந்தால், அதன் product key firmware-இல் சேமிக்கப்பட்டிருக்கும். அதை அச்சிட `omarchy windows key` என்று run செய்யவும்; இதனால் இந்த machine-இல் Windows-ஐ எப்போதாவது மீண்டும் நிறுவினால் அதை மீண்டும் activate செய்யலாம்.
