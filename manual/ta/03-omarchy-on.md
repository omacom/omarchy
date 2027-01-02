# ஆதரிக்கப்படும் வன்பொருள் மற்றும் Virtual Machines

Intel அல்லது AMD processor கொண்ட PC இல், [Omarchy ஐ நிறுவுதல்](02-getting-started.md) இல் விவரிக்கப்பட்டுள்ளபடி x86 ISO கொண்டு Omarchy ஐ நிறுவுவீர்கள். இந்த அத்தியாயம் மற்ற அனைத்தையும் உள்ளடக்குகிறது: Omarchy ஆதரிக்கும் ARM இயந்திரங்கள் மற்றும் Macs, மற்றும் அதை virtual machine இல் எப்படி முயற்சிப்பது.

## ஆதரிக்கப்படும் இயந்திரங்கள்

| இயந்திரம் | எப்படி நிறுவுவது | குறிப்புகள் |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3, மற்றும் MacBook Neo) | macOS இலிருந்து, macOS க்கு அருகில் | [Apple Silicon க்கான Omarchy](05-mac-support.md#omarchy-for-apple-silicon) ஐப் பார்க்கவும் |
| Intel Macs | x86 ISO | macOS ஐ மாற்றுகிறது. [Intel Macs](05-mac-support.md#intel-macs) ஐப் பார்க்கவும் |
| NVIDIA RTX Spark laptops | ARM ISO | [கீழே](#nvidia-rtx-spark-laptops) பார்க்கவும் |
| NVIDIA DGX Spark | ARM ISO | [கீழே](#nvidia-dgx-spark) பார்க்கவும் |
| Snapdragon laptops | Snapdragon ISO | [கீழே](#snapdragon-laptops) பார்க்கவும் |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth மற்றும் 1440p வரையிலான displays |

### NVIDIA RTX Spark laptops

ASUS ProArt P14 மற்றும் Dell XPS 16 Creator Edition முழுமையாக ஆதரிக்கப்படுகின்றன. [Omarchy ஐ நிறுவுதல்](02-getting-started.md) இல் உள்ளபடி ARM ISO கொண்டு நிறுவவும். MSI, Lenovo, மற்றும் HP இடமிருந்து வரும் RTX Spark இயந்திரங்களையும் விரைவில் சான்றளிக்க நாங்கள் பணியாற்றி வருகிறோம்.

முதலில் laptop இன் firmware ஐப் புதுப்பிக்கவும்: pre-release firmware இல் NVIDIA GPU தொடங்க முடியாது, அதற்குப் பதிலாக desktop ஐ processor வரைகிறது.

### NVIDIA DGX Spark

DGX Spark முழு Omarchy desktop ஐ இயக்குகிறது, எனவே அது உங்கள் அன்றாட computer ஆகவும் [உள்ளூர் மாடல்கள்](32-ai.md#local-models) க்கான box ஆகவும் இருக்க முடியும். ARM ISO கொண்டு நிறுவவும். இந்த இயந்திரத்தில் suspend மற்றும் hibernation அணைக்கப்பட்டுள்ளன, [மின்சாரம், தூக்கம் மற்றும் hibernation](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines) ஐப் பார்க்கவும்.

### Snapdragon laptops

Snapdragon ISO கொண்டு நிறுவவும். உங்கள் model க்கான sound, battery, மற்றும் graphics firmware ஐ Omarchy நிறுவுகிறது, எனவே Windows ஒருபோதும் இல்லாத இயந்திரத்திலும் அது வேலை செய்கிறது.

முதன்மையான தேர்வுகள் **ASUS Zenbook A14** மற்றும் **Zenbook A16**, மற்றும் **Lenovo Yoga Slim 7x**. சரிபார்க்கப்பட்ட அனைத்து models:

| தலைமுறை | Models |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) and Zenbook A16; HP OmniBook Ultra 14 and OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), and IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" and 15") and Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, and S 16, and ProArt PZ13; Dell XPS 13 9345 (including Googlebook) and Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, and OmniBook 3 (14-hz0 and 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, and IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" and 15"), Surface Pro 11, and Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" and 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

மேலும் விவரங்களுக்கு [Are We ARM Yet?](https://arewearmyet.com/) ஐப் பார்க்கவும்.

### Raspberry Pi 4

Raspberry Pi 4 Model B, ARM ISO இலிருந்து Omarchy ஐ இயக்குகிறது, Bluetooth மற்றும் 1440p வரையிலான displays உடன்.

## Virtual machines

Virtual machine (VM) நீங்கள் ஏற்கனவே இயக்கும் operating system க்குள்ளேயே Omarchy ஐ முயற்சிக்க உதவுகிறது, உங்கள் disk இல் எதையும் நிறுவாமல்.

| எங்கே | எப்படி |
| --- | --- |
| Apple Silicon Mac | [Omarchy ஐ முயற்சிக்கவும்](https://github.com/omacom/try-omarchy) macOS 15 அல்லது அதற்குப் புதியது கொண்ட எந்த Apple Silicon Mac இலும் Omarchy ஐ virtual machine இல் இயக்குகிறது, macOS க்கு அருகில் partition செய்யவோ நிறுவவோ எதுவும் இல்லாமல் |
| VirtualBox | [அதற்குள்ளும் Omarchy ஐ இயக்கலாம்](https://github.com/omacom/omarchy/discussions/176), ஆனால் performance அநேகமாக சிறப்பாக இருக்காது |
| VMware Workstation on Windows 11 | [Omarchy அதற்குள்ளும் அமைக்கப்பட்டுள்ளது](https://github.com/omacom/omarchy/discussions/572) |

ஏற்கனவே Omarchy இல் இருக்கிறீர்களா? Omamox அதற்குள் மேலும் Omarchy இயந்திரங்களை இயக்குகிறது, இது எதையாவது முயற்சித்துப் பார்க்கவோ அல்லது agent க்கு அதற்கென ஒரு computer ஐக் கொடுக்கவோ வசதியாக இருக்கும். `omarchy pkg add omamox` கொண்டு அதை நிறுவவும், பிறகு `omarchy vm open` ஐ இயக்கவும்.

நிறுவாமலேயே உண்மையான PC இலும் Omarchy ஐ முயற்சிக்கலாம்: [Omarchy ஐ நிறுவுதல்](02-getting-started.md) இல் விவரிக்கப்பட்டுள்ளபடி installer இன் welcome screen இல் `Space` ஐ அழுத்தவும்.

## வேறு ஏதாவது!

இங்கு உள்ளடக்கப்படாத configuration இல் Omarchy ஐ இயக்க முயற்சிக்கிறீர்கள் என்றால், [சமூக Discord](https://discord.gg/tXFUdasqhY) இல் #omarchy-on-other channel இல் சேரவும்.
