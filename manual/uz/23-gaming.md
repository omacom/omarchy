# Oʻyinlar

Omarchy faqat _pRoDUcTiVItY_ uchun emas, u koʻngil ochish uchun ham, oʻyin oʻynashdan koʻra qiziqarliroq nima bor? Valveʼning Windows oʻyinlarini Linuxʼda ishlatishga imkon beradigan [Proton moslik qatlami](https://en.wikipedia.org/wiki/Proton_(software)) ustidagi ajoyib ishi tufayli, hozir bu yerda oʻynash mumkin boʻlgan oʻn minglab zamonaviy oʻyinlar bor. Oh, aytgancha, [Steam Deck](https://store.steampowered.com/steamdeck/) aslida Archʼda ishlashini bilarmidingiz!

Har bir oʻyin oʻrnatuvchisi Omarchy menyusida _Install > Gaming_ ostida joylashgan (`Super + Space`), _Remove > Gaming_ esa ularning istalganini bekor qiladi. Oʻrnatilgandan keyin, har birini xuddi boshqa ilovalar kabi, u yerda nomini yozib ishga tushirasiz.

| Oʻrnatuvchi | Nima uchun | Mashinalar |
| --- | --- | --- |
| [Steam](#steam) | Steam kutubxonangiz, Windows oʻyinlari Proton orqali ishlaydi | Barchasi |
| [Epic Games](#epic-games) | Epic Games Launcher, Fortnite ham kiradi | faqat x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | faqat x86 |
| [Lutris](#lutris-windows-games) | EA va Ubisoft Connect kabi doʻkonlardan Windows oʻyinlari | faqat x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming va Epic kutubxonangiz | faqat x86 |
| [RetroArch](#retroarch) | Klassik tizimlarni emulyatsiya qilish | Barchasi |
| [Minecraft](#minecraft) | Minecraft | faqat x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Microsoftʼdan bulutli striming | Barchasi |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | NVIDIAʼdan bulutli striming | faqat x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Oʻz oʻyin kompyuteringizdan striming | Barchasi |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope va GameMode | Barchasi |
| [Xbox Controllers](#xbox-controllers) | Ulanmaydigan simsiz kontrollerlar uchun tuzatish | Barchasi |

Oʻyin fokusda boʻlganda, sichqoncha kursori yoʻldan chekinadi: bir necha soniya harakatsiz qolsa yashirinadi, sichqonchani qimirlatganingizda qaytadi. Kontroller bilan oʻynaganingizda qulay.

## Steam

[Steam](https://store.steampowered.com/) ni _Install > Gaming > Steam_ orqali oʻrnating.

Eʼtibor bering, Steam ishga tushishi 10-20 soniya olishi mumkin va yuklanayotgani haqida hech qanday vizual ishora bermaydi.

![Omarchyʼda ishlayotgan Steam doʻkoni](images/gaming-steam.webp)

## Epic Games

[Epic Games Launcher](https://launcher.epicgames.com/) ni _Install > Gaming > Epic Games_ orqali oʻrnating.

### Fortnite

Fortnite Omarchyʼda Epicʼning Linux beta versiyasida, Secure Boot sozlangan Intel va AMD kompyuterlarida ishlaydi:

1. [Secure Boot](49-security.md#secure-boot) ni sozlang.
2. Epic Games Launcherʼni oʻrnating, tizimga kiring va Fortniteʼni oʻrnating.
3. Fortniteʼni ishga tushiring va Easy Anti-Cheat koʻrsatmalariga amal qiling.

Turnirlar Linux beta versiyasida hozircha mavjud emas. [Epicʼning Linux beta FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) ga qarang.

## Battle.net

[Battle.net](https://eu.shop.battle.net/en-us) ni _Install > Gaming > Battle.net_ orqali oʻrnating. Bu sizga Diablo, Starcraft va World of Warcraft kabi oʻyinlarni GE-Proton (Protonʼning hamjamiyat tomonidan yigʻilgan versiyasi) ostida ishlaydigan mustaqil oʻrnatma sifatida beradi, shuning uchun Steam, Lutris yoki Heroic kerak emas.

![Battle.net orqali ishlayotgan StarCraft](images/gaming-starcraft.webp)

## Lutris (Windows oʻyinlari)

[Lutris](https://lutris.net/) ni _Install > Gaming > Lutris_ orqali oʻrnating. Lutris — bu yerda oʻz oʻrnatuvchisi boʻlmagan EA va Ubisoft Connect kabi doʻkonlardan Windows oʻyinlarini oʻynash usuli.

Oʻrnatish biroz gʻalati va baʼzan hech narsa boʻlmayotgandek koʻrinadi. Sabr qiling, u orqa fonda ishlayapti.

## Heroic Launcher

[Heroic Launcher](https://heroicgameslauncher.com/) ni _Install > Gaming > Heroic Launcher_ orqali oʻrnating. Heroic — GOG va Amazon Prime Gaming oʻyinlari uchun ochiq manbali ishga tushiruvchi va u Epic Games kutubxonangizni ham ishlata oladi.

Lutris kabi, oʻyinlarni oʻrnatayotganda sekin va gʻalati tuyulishi mumkin. Unga vaqt bering.

## RetroArch

[RetroArch](https://www.retroarch.com/) ni _Install > Gaming > RetroArch_ orqali oʻrnating. U libretro yadrolarining (emulyatorlarning oʻzi) toʻliq toʻplami bilan keladi, shuning uchun barcha klassik tizimlar qamrab olingan.

RetroArch oʻsha mukammal retro koʻrinish uchun chiroyli CRT Royale shaderi bilan toʻliq oldindan sozlangan. Uning menyusi neon panjara ustidagi piksel-art uslubidagi quyosh botishi boʻlib, joriy mavzungiz ranglarida chizilgan, ROMʼlaringizni skanerlaganingizdan keyin har bir oʻyin yonida quti rasmi chiqadi. Mavzuni almashtiring va keyingi safar RetroArchʼni ishga tushirganingizda menyu ham unga moslashadi.

Boshlash uchun:

1. BIOS fayllaringizni `~/Games/bios` ga, ROMʼlaringizni `~/Games/roms` ga tashlang.
2. `Super + Space` ni bosib, `retro` deb yozib RetroArchʼni ishga tushiring.
3. `~/Games/roms` katalogini skanerlang va oʻynashga tayyorsiz.

Sevimli oʻyingizga _Install > Gaming > RetroArch Game Launcher_ orqali Omarchy menyusida alohida yozuv ham berishingiz mumkin, bu sizga yadro va ROM tanlash va `Super + Space` dan toʻgʻridan-toʻgʻri oʻyinga oʻtish imkonini beradi.

![CRT filtri bilan RetroArchʼda ishlayotgan arkada oʻyini](images/gaming-retroarch.webp)

## Minecraft

Minecraftʼni _Install > Gaming > Minecraft_ orqali oʻrnating.

Steam kabi, tizimga kirganingizdan yoki ishga tushirganingizdan keyin keyingi ekran chiqishi biroz vaqt olishi mumkin va kutayotganingizda hech qanday ishora olmaysiz.

![Minecraft ishga tushiruvchisi](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Xbox Cloud Gaming veb-ilovasini _Install > Gaming > Xbox Cloud Gaming_ orqali oʻrnating. Bu xizmat uchun "shunchaki" veb-ilova, lekin tez ishga tushadi va 1080p da ajoyib ishlaydi.

Xizmat mavjud boʻlgan joylarda Fortnite Microsoft hisobi bilan bepul strim qilinadi, bulutli oʻyinli Game Pass tariflari esa katalogning qolgan qismini ochadi.

![Xbox Cloud Gaming kutubxonasi](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Bulutli oʻyin xizmati [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ni _Install > Gaming > NVIDIA GeForce NOW_ orqali oʻrnating. Linuxʼda nativ mavjud boʻlmagan oʻyinlarni oʻynashning yana bir ajoyib usuli.

![NVIDIA GeForce NOW oʻyinlar kutubxonasi](images/gaming-geforce-now.webp)

## Moonlight (Kompyuterdan oʻyin strimingi)

[Moonlight client](https://github.com/moonlight-stream/moonlight-qt) ni _Install > Gaming > Moonlight_ orqali oʻrnating va [Sunshine](https://app.lizardbyte.dev/Sunshine/) ishlayotgan Windows kompyuteridan oʻyinlarni strim qilishingiz mumkin.

Ikkala mashina ham simli ulangan boʻlsa, strim xuddi lokaldek tuyuladi. Nativ oʻlcham, 120Hz va maksimal bitrate ni oʻrnating va Omarchy ish stolingizdan Valorant yoki Call of Duty kabi faqat Windows uchun oʻyinlarni oʻynashingiz mumkin.

`omarchy install service sunshine` ni ishga tushirib Omarchy mashinasini hostga ham aylantirishingiz mumkin, bu Sunshineʼni oʻrnatadi va LAN hamda Tailscale uchun Moonlight striming portlarini ochadi.

## Gaming Tools

MangoHud, Gamescope va GameMode ni _Install > Gaming > Gaming Tools_ orqali bir yoʻla oʻrnating. Ulardan Steam yoki boshqa ishga tushiruvchida oʻyinning ishga tushirish parametrlarida foydalanasiz:

| Ishga tushirish parametri | Nima qiladi |
| --- | --- |
| `MANGOHUD=1 %command%` | FPS va kadr vaqtlarini koʻrsatadigan qoplamani chiqaradi |
| `gamemoderun %command%` | Oʻyinga CPU ustuvorligini beradi |
| `gamescope -f -- %command%` | Oʻyinni ish stolidan ajratilgan, oʻzining kichik kompozitorida toʻliq ekranda ishga tushiradi |

GameMode ustuvorlik kuchaytirishlarini qoʻllashi uchun oʻrnatgandan keyin tizimdan chiqib, qayta kiring.

## Ikkita GPUʼli noutbuklar

Baʼzi oʻyin noutbuklarida, masalan ASUS ROG Zephyrus G14 da, ham kam quvvat sarflaydigan integratsiyalashgan GPU, ham oʻyinlar uchun ajratilgan GPU bor. Ularda Omarchy menyusida _Trigger > Hardware_ (`Super + Ctrl + H`) ostida oʻzgartirgich bor:

- _Switch to iGPU_ faqat integratsiyalashgan GPU dan foydalanadi va ajratilganini oʻchiq holda saqlaydi. Bu batareya muddati uchun moʻljallangan.
- _Switch to dGPU_ gibrid rejimga qaytadi, bunda ajratilgan GPU oʻyinlar uchun mavjud boʻladi.

Faqat hozir foydalanmayotganingiz koʻrsatiladi. Uni tanlash tasdiqlashingizni soʻraydi, keyin qayta yuklanadi, chunki oʻzgarish faqat yangi ishga tushirishda kuchga kiradi. Birinchi marta u almashtirishni bajaradigan `supergfxctl` vositasini ham oʻrnatadi.

Terminaldan `omarchy device gpu hybrid` ham xuddi shuni qiladi. Bitta GPUʼli mashinada bu yozuv menyuda umuman boʻlmaydi.

## Xbox Controllers

Xbox kontrollerlari shunchaki ishlaydi. Bittasini USB kabel bilan ulang yoki Bluetooth (`Super + Ctrl + B`) orqali juftlang.

Simsiz kontroller juftlangandan keyin ham miltillashda davom etsa, agar u yerda boʻlsa _Install > Gaming > Xbox Controllers_ ni ishga tushiring, keyin kontrollerni unuting va qayta juftlang. Boshqa Bluetooth qurilmalarini ham qayta juftlash kerak boʻlishi mumkin.

Boshqa yadro oʻrnatgan boʻlsangiz yoki Omarchy yadrosini yangilanishlardan ushlab qolgan boʻlsangiz, _Install > Gaming > Xbox Controllers_ faqat [Secure Boot](49-security.md#secure-boot) oʻchiq boʻlganda ishlaydigan Bluetooth qoʻllab-quvvatlashini qoʻshadi. Imzolangan drayverga oʻtish uchun faqat Omarchy yadrosiga qayting, uning yangilanishiga ruxsat bering, keyin `omarchy install gaming xbox-controllers` ni ishga tushiring.
