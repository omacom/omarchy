# இரட்டை துவக்க நிறுவல்

Windows அல்லது பிற நிறுவல்களுடன் சேர்த்து, ஒரே ஒரு partition இல் Omarchy ஐ நிறுவ முடியும்.

இந்த நிறுவல் முறையிலும் partition க்கான LUKS encryption இயல்பாகவே வரும்; எனவே நடைமுறையில் இது முழு drive நிறுவலிலிருந்து வேறுபட்டதல்ல, disk இல் free space இருந்தால் மட்டும் போதும்.

## Windows இல் இடம் உருவாக்குதல்

Windows உடன் சேர்த்து நிறுவ, start menu இல் `disk management` என்று தட்டச்சு செய்து, **Create and format hard disk partitions** என்ற விருப்பத்தைத் தேர்ந்தெடுக்கவும்.

 ![dual-boot-1](images/dual-boot-1.webp)

Windows BitLocker ஐப் பயன்படுத்தினால், முதலில் [அதை அணைக்கவும்](#bitlocker). பிறகு partition ஐ வலது-click செய்து **Shrink Volume** ஐத் தேர்ந்தெடுக்கவும்.

![dual-boot-2](images/dual-boot-2.webp)

 volume ஐ எவ்வளவு shrink செய்ய விரும்புகிறீர்கள் என்ற அளவை உள்ளிடவும். இதுவே boot partition உட்பட உங்கள் எதிர்கால Omarchy நிறுவலின் அளவாக இருக்கும் என்பதைக் கவனத்தில் கொள்ளவும்.

 ![dual-boot-3](images/dual-boot-3.webp)

முடித்ததும், இது போன்ற ஒன்றை நீங்கள் காண வேண்டும்; இந்த எடுத்துக்காட்டில் 50GB பகுதியில்தான் Omarchy ஐ நிறுவப் போகிறோம்.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy ஐ நிறுவுதல்

Omarchy க்கான நிறுவல் செயல்முறை நடைமுறையில் வழக்கமானதைப் போலவேதான். உங்கள் disk ஐத் தேர்ந்தெடுத்த பிறகு, **Free space install** என்ற விருப்பம் உங்களுக்கு வழங்கப்படும். முழு disk ஐயும் அழிப்பதைத் தவிர்க்க அந்த விருப்பத்தைத் தேர்ந்தெடுக்கவும்.

 ![dual-boot-5](images/dual-boot-5.webp)

எல்லாம் சரியாக இருக்கிறதா என்பதை உறுதிப்படுத்திவிட்டு, வழக்கம் போல நிறுவல் முடியும் வரை காத்திருக்கவும்.
 ![dual-boot-6](images/dual-boot-6.webp)

## துவக்கத்தில் உங்கள் OS ஐத் தேர்ந்தெடுத்தல்

உங்களிடம் எந்த boot menu உள்ளது என்பதைப் பார்க்க `omarchy-boot-backend` ஐ இயக்கவும்:

- **`systemd-boot`:** Windows தானாகவே menu இல் தோன்றும். menu தோன்றவில்லை என்றால், computer தொடங்கும்போது `Space` ஐ அழுத்திப் பிடிக்கவும். Windows பட்டியலில் இல்லை என்றால், அதற்குப் பதிலாக உங்கள் computer இன் சொந்த boot menu இலிருந்து Windows Boot Manager ஐத் தேர்ந்தெடுக்கவும்.
- **`limine`:** Windows ஐ menu இல் சேர்க்க `limine-scan` ஐ இயக்கவும். Limine தொடங்கியவுடன் menu ஐத் திறக்க ஏதேனும் ஒரு key ஐ அழுத்தவும்.

## BitLocker

disk இன்னும் BitLocker ஐப் பயன்படுத்தினால் installer நின்றுவிடும். Windows இல், அந்த disk இல் உள்ள ஒவ்வொரு drive க்கும் **Control Panel > BitLocker Drive Encryption** இல் BitLocker ஐ அணைக்கவும், அல்லது **Settings > Privacy & security > Device encryption** ஐ அணைக்கவும். volume ஐ shrink செய்வதற்கு முன் decryption முடியும் வரை காத்திருக்கவும். BitLocker ஐ suspend செய்வது மட்டும் போதாது.

 ![dual-boot-7](images/dual-boot-7.webp)

பின்னர் BitLocker ஐ மீண்டும் இயக்கினால், Secure Boot ஐ அமைப்பதற்கு முன் [அதை suspend செய்யவும்](48-security.md#windows-and-bitlocker).

## Windows ஐ மீண்டும் நிறுவுதல்

இந்த computer Windows உடன் வந்திருந்தால், அதன் product key firmware இல் சேமிக்கப்பட்டிருக்கும். அதை அச்சிட `omarchy windows key` ஐ இயக்கவும்; இதனால் இந்த machine இல் Windows ஐ எப்போதாவது மீண்டும் நிறுவினால் அதை மீண்டும் activate செய்ய முடியும்.
