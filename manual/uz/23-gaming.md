# O'yinlar

Omarchy faqat _pRoDUcTiVItY_ uchun emas, u dam olish uchun ham, o'yindan ko'ra maroqliroq nima bor? Valve'ning Windows o'yinlarini Linuxda ishlash imkonini beradigan [Proton moslik qatlami](https://en.wikipedia.org/wiki/Proton_(software)) ustidagi ajoyib ishi tufayli, bu yerda endi o'n minglab o'ynasa bo'ladigan zamonaviy o'yinlar bor. Oh, [Steam Deck](https://store.steampowered.com/steamdeck/) aslida Arch'da ishlashini bilarmidingiz!

Har bir o'yin o'rnatuvchisi Omarchy menyusida _Install > Gaming_ ostida joylashgan (`Super + Space`), _Remove > Gaming_ esa ularning istalganini bekor qiladi. O'rnatilgandan so'ng, har birini boshqa har qanday ilova kabi o'sha yerda nomini yozib ishga tushirasiz.

| O'rnatuvchi | Nimaga mo'ljallangan | Qurilmalar |
| --- | --- | --- |
| [Steam](#steam) | Steam kutubxonangiz, Windows o'yinlari Proton orqali ishlaydi | Hammasi |
| [Epic Games](#epic-games) | Epic Games Launcher, Fortnite bilan birga | faqat x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | faqat x86 |
| [Lutris](#lutris-windows-games) | EA va Ubisoft Connect kabi do'konlardan Windows o'yinlari | faqat x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming va Epic kutubxonangiz | faqat x86 |
| [RetroArch](#retroarch) | Klassik tizimlarni emulyatsiya qilish | Hammasi |
| [Minecraft](#minecraft) | Minecraft | faqat x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Microsoft'dan bulutli striming | Hammasi |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | NVIDIA'dan bulutli striming | faqat x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | O'zingizning o'yin PC'ngizdan striming | Hammasi |
| [Xbox Controllers](#xbox-controllers) | Juftlashmaydigan simsiz kontrollerlar uchun tuzatish | Hammasi |

O'yin fokusda bo'lganda, sichqoncha kursori yo'ldan chetga chiqadi: u bir necha soniya harakatsiz qolgandan keyin yashirinadi va sichqonchani qimirlatganingizda qaytadi. Kontroller bilan o'ynaganingizda qulay.

## Steam

[Steam](https://store.steampowered.com/)ni _Install > Gaming > Steam_ bilan o'rnating.

E'tibor bering, Steam ishga tushishi 10-20 soniya olishi mumkin va u yuklanayotganini ko'rsatadigan hech qanday vizual belgi bermaydi.

![Omarchy'da ishlayotgan Steam do'koni](images/gaming-steam.webp)

## Epic Games

[Epic Games Launcher](https://launcher.epicgames.com/)ni _Install > Gaming > Epic Games_ bilan o'rnating.

### Fortnite

Fortnite Omarchy'da Epic'ning Linux beta versiyasida, Secure Boot sozlangan Intel va AMD PC'larda ishlaydi:

1. [Secure Boot](49-security.md#secure-boot)ni sozlang.
2. Epic Games Launcher'ni o'rnating, hisobingizga kiring va Fortnite'ni o'rnating.
3. Fortnite'ni ishga tushiring va Easy Anti-Cheat ko'rsatmalariga amal qiling.

Turnirlar Linux beta versiyasida hali mavjud emas. [Epic'ning Linux beta FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta)ga qarang.

## Battle.net

[Battle.net](https://eu.shop.battle.net/en-us)ni _Install > Gaming > Battle.net_ bilan o'rnating. Bu sizga Diablo, Starcraft va World of Warcraft kabi o'yinlarni GE-Proton (Proton'ning hamjamiyat tomonidan yig'ilgan versiyasi) ostida ishlaydigan alohida o'rnatma sifatida beradi, shuning uchun Steam, Lutris yoki Heroic kerak emas.

![Battle.net orqali ishlayotgan StarCraft](images/gaming-starcraft.webp)

## Lutris (Windows o'yinlari)

[Lutris](https://lutris.net/)ni _Install > Gaming > Lutris_ bilan o'rnating. Lutris — bu yerda o'z o'rnatuvchisi bo'lmagan EA va Ubisoft Connect kabi do'konlardan Windows o'yinlarini o'ynash usulidir.

O'rnatish biroz g'alati va ba'zida hech narsa bo'lmayotgandek ko'rinadi. Shunchaki sabr qiling, u orqa fonda ishlayapti.

## Heroic Launcher

[Heroic Launcher](https://heroicgameslauncher.com/)ni _Install > Gaming > Heroic Launcher_ bilan o'rnating. Heroic — GOG va Amazon Prime Gaming o'yinlari uchun ochiq manbali launcher bo'lib, u Epic Games kutubxonangizni ham ishlata oladi.

Lutris kabi, o'yinlarni o'rnatish paytida u sekin va g'alati tuyulishi mumkin. Unga vaqt bering.

## RetroArch

[RetroArch](https://www.retroarch.com/)ni _Install > Gaming > RetroArch_ bilan o'rnating. U libretro yadrolarining (emulyatorlarning o'zi) to'liq to'plami bilan birga keladi, shuning uchun barcha klassik tizimlar qamrab olingan.

RetroArch o'sha mukammal retro ko'rinish uchun chiroyli CRT Royale shaderi bilan to'liq oldindan sozlangan. Uning menyusi — joriy mavzungiz ranglarida chizilgan, neon panjara ustidagi piksel-art quyosh botishi bo'lib, ROM'laringizni skanerlaganingizdan so'ng har bir o'yin yonida box art chiqadi. Mavzuni almashtiring va keyingi safar RetroArch'ni ishga tushirganingizda menyu ham unga moslashadi.

Boshlash uchun:

1. BIOS fayllaringizni `~/Games/bios`ga va ROM'laringizni `~/Games/roms`ga tashlang.
2. `Super + Space`ni bosib va `retro` deb yozib RetroArch'ni ishga tushiring.
3. `~/Games/roms` katalogini skanerlang va o'ynashga tayyorsiz.

Sevimli o'yiningizga Omarchy menyusida _Install > Gaming > RetroArch Game Launcher_ bilan alohida yozuv ham berishingiz mumkin, bu sizga yadro va ROM tanlash va `Super + Space`dan to'g'ridan-to'g'ri o'yinga o'tish imkonini beradi.

![CRT filtri bilan RetroArch'da ishlayotgan arkada o'yini](images/gaming-retroarch.webp)

## Minecraft

Minecraft'ni _Install > Gaming > Minecraft_ bilan o'rnating.

Steam kabi, hisobga kirgandan yoki ishga tushgandan keyin keyingi ekran chiqishi biroz vaqt olishi mumkin va kutayotganingizda hech qanday belgi olmaysiz.

![Minecraft launcheri](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Xbox Cloud Gaming veb-ilovasini _Install > Gaming > Xbox Cloud Gaming_ bilan o'rnating. Bu xizmat uchun "shunchaki" veb-ilova, lekin u tez ishga tushadi va 1080p'da ajoyib ishlaydi.

Xizmat mavjud bo'lgan joylarda Fortnite Microsoft hisobi bilan bepul strim qilinadi va bulutli o'yinni o'z ichiga olgan Game Pass rejalari katalogning qolgan qismini ochadi.

![Xbox Cloud Gaming kutubxonasi](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Bulutli o'yin xizmati [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)ni _Install > Gaming > NVIDIA GeForce NOW_ bilan o'rnating. Linuxda nativ mavjud bo'lmagan o'yinlarni o'ynashning yana bir ajoyib usuli.

![NVIDIA GeForce NOW o'yin kutubxonasi](images/gaming-geforce-now.webp)

## Moonlight (PC'dan o'yin strimingi)

[Moonlight client](https://github.com/moonlight-stream/moonlight-qt)ni _Install > Gaming > Moonlight_ bilan o'rnating va siz [Sunshine](https://app.lizardbyte.dev/Sunshine/) ishlayotgan Windows PC'dan o'yinlarni strim qilishingiz mumkin.

Agar ikkala qurilma ham sim bilan ulangan bo'lsa, strim xuddi mahalliydek tuyuladi. Nativ o'lcham, 120Hz va maksimal bitrate'ni o'rnating va siz Omarchy ish stolidan Valorant yoki Call of Duty kabi faqat Windows uchun mo'ljallangan o'yinlarni o'ynashingiz mumkin.

Shuningdek, `omarchy install service sunshine`ni ishga tushirib Omarchy qurilmasini hostga aylantirishingiz mumkin, bu Sunshine'ni o'rnatadi va LAN hamda Tailscale uchun Moonlight striming portlarini ochadi.

## Ikkita GPU'li noutbuklar

ASUS ROG Zephyrus G14 kabi ba'zi o'yin noutbuklarida ham quvvatni tejaydigan integratsiyalashgan GPU, ham o'yinlar uchun ajratilgan GPU bor. Ularda Omarchy menyusida _Trigger > Hardware_ (`Super + Ctrl + H`) ostida almashtirgich bor:

- _Switch to iGPU_ faqat integratsiyalashgan GPU'dan foydalanadi va ajratilganini o'chirilgan holda saqlaydi. Bu batareya quvvati uchun mo'ljallangan.
- _Switch to dGPU_ gibrid rejimga qaytadi, bunda ajratilgan GPU o'yinlar uchun mavjud bo'ladi.

Faqat siz hozir bo'lmagan rejim ko'rsatiladi. Uni tanlash tasdiqlashingizni so'raydi, keyin qayta yuklanadi, chunki o'zgartirish faqat yangi ishga tushirishda kuchga kiradi. Birinchi marta u almashtirishni bajaradigan `supergfxctl` vositasini ham o'rnatadi.

Terminaldan `omarchy device gpu hybrid` ham xuddi shuni qiladi. Bitta GPU'li qurilmada bu yozuv menyuda umuman yo'q.

## Xbox kontrollerlari

Xbox kontrollerlari shunchaki ishlaydi. Birini USB kabel bilan ulang yoki Bluetooth orqali juftlang (`Super + Ctrl + B`).

Agar simsiz kontroller juftlashgandan keyin ham miltillashda davom etsa, agar u yerda bo'lsa _Install > Gaming > Xbox Controllers_ni ishga tushiring, keyin kontrollerni unuting va uni qayta juftlang. Boshqa Bluetooth qurilmalarini ham qayta juftlash kerak bo'lishi mumkin.

Agar siz boshqa yadro o'rnatgan bo'lsangiz yoki Omarchy yadrosini yangilanishlardan ushlab qolgan bo'lsangiz, _Install > Gaming > Xbox Controllers_ faqat [Secure Boot](49-security.md#secure-boot) o'chirilgan holda ishlaydigan Bluetooth qo'llab-quvvatlashini qo'shadi. Imzolangan drayverga o'tish uchun faqat Omarchy yadrosiga qayting, uning yangilanishiga ruxsat bering, keyin `omarchy install gaming xbox-controllers`ni ishga tushiring.
