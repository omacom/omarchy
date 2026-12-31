# ஆதரிக்கப்படும் வன்பொருள் மற்றும் மெய்நிகர் இயந்திரங்கள்

Intel அல்லது AMD processor கொண்ட PC-இல், [Omarchy-ஐ நிறுவுதல்](02-getting-started.md)-இல் விவரிக்கப்பட்டுள்ளபடி x86 ISO கொண்டு Omarchy-ஐ நிறுவுவீர்கள். மற்ற எல்லாவற்றையும் இந்த அத்தியாயம் உள்ளடக்குகிறது: Omarchy ஆதரிக்கும் ARM இயந்திரங்கள் மற்றும் Mac-கள், அதை மெய்நிகர் இயந்திரத்தில் எப்படி முயற்சிப்பது, மற்றும் அதை இன்னும் முன்னெடுத்துச் செல்லும் சமூகத் திட்டங்கள்.

## ஆதரிக்கப்படும் இயந்திரங்கள்

| இயந்திரம் | எப்படி நிறுவுவது | குறிப்புகள் |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3, மற்றும் MacBook Neo) | macOS-இலிருந்து, macOS-க்கு அருகிலேயே | [Apple Silicon-க்கான Omarchy](05-mac-support.md#omarchy-for-apple-silicon) பார்க்கவும் |
| Intel Macs | x86 ISO | macOS-ஐ மாற்றிவிடும். [Intel Macs](05-mac-support.md#intel-macs) பார்க்கவும் |
| NVIDIA RTX Spark laptops | ARM ISO | [கீழே](#nvidia-rtx-spark-laptops) பார்க்கவும் |
| NVIDIA DGX Spark | ARM ISO | [கீழே](#nvidia-dgx-spark) பார்க்கவும் |
| Snapdragon laptops | Snapdragon ISO | [கீழே](#snapdragon-laptops) பார்க்கவும் |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth மற்றும் 1440p வரையிலான திரைகள் |

### NVIDIA RTX Spark laptops

ASUS ProArt P14 மற்றும் Dell XPS 16 Creator Edition முழுமையாக ஆதரிக்கப்படுகின்றன. [Omarchy-ஐ நிறுவுதல்](02-getting-started.md)-இல் உள்ளபடி ARM ISO கொண்டு நிறுவவும்.

முதலில் laptop-இன் firmware-ஐப் புதுப்பிக்கவும்: வெளியீட்டுக்கு முந்தைய firmware-இல் NVIDIA GPU தொடங்க முடியாது, அதற்குப் பதிலாக processor தான் desktop-ஐ வரையும்.

### NVIDIA DGX Spark

DGX Spark முழு Omarchy desktop-ஐயும் இயக்குகிறது, எனவே அது உங்கள் அன்றாடக் கணினியாகவும், [உள்ளூர் மாடல்களுக்கான](32-ai.md#local-models) ஒரு பெட்டியாகவும் இருக்க முடியும். ARM ISO கொண்டு நிறுவவும். இந்த இயந்திரத்தில் Suspend மற்றும் hibernation அணைக்கப்பட்டுள்ளன, [மின்சாரம், தூக்கம் மற்றும் hibernation](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines) பார்க்கவும்.

### Snapdragon laptops

Snapdragon ISO கொண்டு நிறுவவும். உங்கள் மாடலுக்கான ஒலி, battery மற்றும் graphics firmware-ஐ Omarchy நிறுவுகிறது, எனவே Windows ஒருபோதும் இருந்திராத இயந்திரத்தில்கூட அது வேலை செய்யும்.

முதன்மையான தேர்வுகள் **ASUS Zenbook A14** மற்றும் **Zenbook A16**, அவற்றுக்கு நேர் பின்னாலேயே **Lenovo Yoga Slim 7x**. சரிபார்க்கப்பட்ட அனைத்து மாடல்களும்:

| தலைமுறை | மாடல்கள் |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) மற்றும் Zenbook A16; HP OmniBook Ultra 14 மற்றும் OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 மற்றும் Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" மற்றும் 15") மற்றும் Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, மற்றும் S 16, மற்றும் ProArt PZ13; Dell XPS 13 9345 (Googlebook உட்பட) மற்றும் Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, மற்றும் OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x, மற்றும் IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" மற்றும் 15"), Surface Pro 11, மற்றும் Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" மற்றும் 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

மேலும் விவரங்களுக்கு [Are We ARM Yet?](https://arewearmyet.com/) பார்க்கவும்.

### Raspberry Pi 4

Raspberry Pi 4 Model B, Bluetooth மற்றும் 1440p வரையிலான திரைகளுடன் ARM ISO-இலிருந்து Omarchy-ஐ இயக்குகிறது.

## மெய்நிகர் இயந்திரங்கள்

மெய்நிகர் இயந்திரம் (VM) உங்கள் disk-இல் எதையும் நிறுவாமல், நீங்கள் ஏற்கனவே இயக்கும் operating system-க்குள்ளேயே Omarchy-ஐ முயற்சிக்க உங்களை அனுமதிக்கிறது.

| எங்கே | எப்படி |
| --- | --- |
| Apple Silicon Mac | [Omarchy-ஐ முயற்சிக்கவும்](https://github.com/omacom/try-omarchy) macOS 15 அல்லது அதற்குப் பிறகான பதிப்புள்ள எந்த Apple Silicon Mac-இலும், macOS-க்கு அருகில் எதையும் பிரிக்கவோ நிறுவவோ தேவையில்லாமல், மெய்நிகர் இயந்திரத்தில் Omarchy-ஐ இயக்குகிறது |
| VirtualBox | [அதற்குள்ளும் Omarchy-ஐ இயக்கலாம்](https://github.com/omacom/omarchy/discussions/176), ஆனால் செயல்திறன் அநேகமாக சிறப்பாக இருக்காது |
| Windows 11-இல் VMware Workstation | [அதற்குள்ளும் Omarchy அமைக்கப்பட்டுள்ளது](https://github.com/omacom/omarchy/discussions/572) |

நிறுவாமலேயே உண்மையான PC-இலும் Omarchy-ஐ முயற்சிக்கலாம்: [Omarchy-ஐ நிறுவுதல்](02-getting-started.md)-இல் விவரிக்கப்பட்டுள்ளபடி, installer-இன் வரவேற்புத் திரையில் `Space` அழுத்தவும்.

## சமூகத் திட்டங்கள்

இவை சமூக உறுப்பினர்களால் உருவாக்கப்பட்டவை, Omarchy-ஆல் அல்ல.

### Steam Deck

Steam Deck Arch-இல் இயங்குகிறது, அதாவது உங்கள் Steam Deck-இல் Omarchy-ஐ இயக்கலாம். Altynbek Orumbayev-இடம் [அதை எப்படிச் செய்வது என்பதற்கான முழு setup script மற்றும் விளக்கம்](https://github.com/aorumbayev/deckarchy) உள்ளது. எவ்வளவு அருமை!

### NixOS

Omarchy உண்மையில் Arch + Hyprland தான், ஆனால் Henry Sipp [இந்த அமைப்பின் சாரத்தை NixOS-க்குக் கொண்டுவந்துள்ளார்](https://github.com/henrysipp/omarchy-nix). எனவே நீங்கள் nix-பித்து பிடித்தவராக இருந்தால், இது ஒரு நல்ல தொடக்கப் புள்ளி. சமீபத்திய Omarchy மாற்றங்களுடன் அது புதுப்பித்த நிலையில் இருக்கலாம் அல்லது இல்லாமலும் போகலாம், ஆனால் எப்படியிருந்தாலும் அது மிகவும் அருமை!

## வேறு ஏதாவது!

இங்கே உள்ளடக்கப்படாத உள்ளமைவில் Omarchy-ஐ இயக்க முயற்சிக்கிறீர்கள் என்றால், [சமூக Discord](https://discord.gg/tXFUdasqhY)-இல் #omarchy-on-other channel-இல் சேரவும்.
