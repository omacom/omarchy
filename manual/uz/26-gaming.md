# O‘yinlar

Omarchy shunchaki _pRoDUcTiVItY_ uchun emas, u ko‘ngil ochish uchun ham, o‘yindan ko‘ra qiziqarliroq nima bor? Omarchy o‘yin imkoniyatlarining butun to‘plami bilan keladi — mahalliy va retro o‘yinlar uchun Steam va RetroArch, Steam’dan tashqari do‘konlar uchun Epic Games Launcher, Battle.net, Lutris va Heroic, PC oqimi uchun Moonlight, bulut uchun Xbox Cloud Gaming + NVIDIA GeForce NOW, shuningdek hech qachon eskirmaydigan Minecraft.

Valve’ning [Proton moslik qatlami](https://en.wikipedia.org/wiki/Proton_(software)) ustidagi ajoyib ishi tufayli, hozir Linux’da o‘ynasa bo‘ladigan o‘n minglab zamonaviy o‘yinlar bor. Ha, aytgancha, [Steam Deck](https://store.steampowered.com/steamdeck/) aslida Arch’da ishlashini bilarmidingiz!

Barcha o‘yin o‘rnatuvchilari Omarchy menyusidagi _Install > Gaming_ ostida joylashgan (`Super + Space`). Agar ulardan birini bekor qilmoqchi bo‘lsangiz, _Remove > Gaming_ dan foydalaning. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris va Heroic faqat x86 mashinalarida taklif etiladi.

O‘yin fokusda bo‘lganida, sichqoncha kursori yo‘ldan chetga chiqadi: bir necha soniya harakatsiz qolsa yashirinadi, sichqonchani qimirlatganingizda esa qaytib keladi. Kontroller bilan o‘ynaganingizda qulay.

## Steam

Omarchy menyusidan (`Super + Space`) _Install > Gaming > Steam_ ni tanlab, [Steam](https://store.steampowered.com/) ni o‘rnating.

Uni o‘rnatganingizdan so‘ng, Steam’ni `Super + Space` bilan ishga tushira olasiz.

E’tibor bering, Steam ishga tushishi uchun 10-20 soniya ketishi mumkin va u yuklanayotganiga dair hech qanday vizual ishora bermaydi.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy menyusidan (`Super + Space`) _Install > Gaming > Epic Games_ ni tanlab, [Epic Games Launcher](https://launcher.epicgames.com/) ni o‘rnating.

### Fortnite

Fortnite Omarchy’da Epic’ning Linux beta versiyasida, Secure Boot sozlangan Intel va AMD PC’larda ishlaydi:

1. [Secure Boot](48-security.md#secure-boot) ni sozlang.
2. Epic Games Launcher’ni o‘rnating, hisobingizga kiring va Fortnite’ni o‘rnating.
3. Fortnite’ni ishga tushiring va Easy Anti-Cheat ko‘rsatmalariga amal qiling.

Turnirlar Linux beta versiyasida hali mavjud emas. [Epic’ning Linux beta bo‘yicha tez-tez so‘raladigan savollari](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) ga qarang.

## RetroArch

Omarchy menyusidan (`Super + Space`) _Install > Gaming > RetroArch_ ni tanlab, [RetroArch](https://www.retroarch.com/) ni o‘rnating. U libretro yadrolarining to‘liq to‘plami bilan keladi, shuning uchun barcha klassik tizimlar qamrab olingan.

RetroArch o‘sha mukammal retro ko‘rinish uchun chiroyli CRT Royale shaderi bilan to‘liq oldindan sozlangan. Uning menyusi — neon panjara ustidagi piksel-art uslubidagi quyosh botishi, u joriy mavzuingiz ranglarida chizilgan, ROM’laringizni skanerlaganingizdan so‘ng har bir o‘yin yonida quti rasmi turadi. Mavzuni almashtiring, RetroArch’ni keyingi safar ishga tushirganingizda menyu ham unga moslashadi.

Boshlash uchun:

1. BIOS fayllaringizni `~/Games/bios` ga, ROM’laringizni esa `~/Games/roms` ga tashlang.
2. RetroArch’ni `Super + Space` bilan ishga tushiring va `retro` deb yozing.
3. `~/Games/roms` katalogini skanerlang, shunda o‘ynashga tayyorsiz.

Sevimli o‘yingizga _Install > Gaming > RetroArch Game Launcher_ yordamida ilova ishga tushirgichida alohida yozuv ham berishingiz mumkin, u yadro va ROM tanlashga, `Super + Space` dan to‘g‘ridan-to‘g‘ri o‘yinga o‘tishga imkon beradi.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy menyusidan (`Super + Space`) _Install > Gaming > Xbox Cloud Gaming_ ni tanlab, Xbox Cloud Gaming veb-ilovasini o‘rnating. Bu xizmat uchun “shunchaki” veb-ilova, lekin u tez ishga tushadi va 1080p’da ajoyib ishlaydi.

Xizmat mavjud bo‘lgan joylarda Fortnite Microsoft hisobi bilan bepul oqimda o‘ynaladi, bulutli o‘yin imkoniyati bor Game Pass rejalari esa katalogning qolgan qismini ochadi.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy menyusidan (`Super + Space`) _Install > Gaming > NVIDIA GeForce NOW_ ni tanlab, bulutli o‘yin xizmatini, [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ni o‘rnating. Linux’da mahalliy tarzda mavjud bo‘lmagan nomlarni o‘ynashning yana bir ajoyib usuli.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy menyusidan (`Super + Space`) _Install > Gaming > Minecraft_ ni tanlab, Minecraft’ni o‘rnating.

Steam kabi, e’tibor bering, hisobga kirganingizdan yoki ishga tushganidan keyin keyingi ekran paydo bo‘lgunicha biroz vaqt ketishi mumkin va siz kutayotganingizda hech qanday ishora olmaysiz.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Xbox kontrollerlari shunchaki ishlaydi. Bittasini USB kabeli bilan ulang yoki uni Bluetooth orqali ulang (`Super + Ctrl + B`).

Agar simsiz kontroller ulanganidan keyin ham miltillayversa, agar u yerda bo‘lsa, Omarchy menyusidan (`Super + Space`) _Install > Gaming > Xbox Controllers_ ni ishga tushiring, keyin kontrollerni unuting va uni qaytadan ulang. Boshqa Bluetooth qurilmalarini ham qaytadan ulash kerak bo‘lishi mumkin.

Agar boshqa yadro o‘rnatgan bo‘lsangiz yoki Omarchy yadrosini yangilanishlardan ushlab qolgan bo‘lsangiz, _Install > Gaming > Xbox Controllers_ Secure Boot o‘chiq holda foydalanish uchun Bluetooth qo‘llab-quvvatlashini qo‘shadi. Imzolangan drayverga o‘tish uchun faqat Omarchy yadrosiga qayting, uning yangilanishiga ruxsat bering, keyin `omarchy install gaming xbox-controllers` ni ishga tushiring.

## Gaming Tools

Omarchy menyusidan (`Super + Space`) _Install > Gaming > Gaming Tools_ ni tanlab, MangoHud, Gamescope va GameMode’ni bir yo‘la o‘rnating. Ulardan Steam’dagi yoki boshqa ishga tushirgichdagi o‘yinning ishga tushirish parametrlarida foydalaning: `MANGOHUD=1 %command%` FPS va kadr vaqtlari bilan ustki qatlamni ko‘rsatadi, `gamemoderun %command%` o‘yinga CPU ustuvorligini beradi, `gamescope -f -- %command%` esa uni o‘zining mikro-kompozitorida ishga tushiradi. GameMode ustuvorlik kuchaytirishlarini qo‘llay olishi uchun o‘rnatganingizdan keyin tizimdan chiqib, qaytadan kiring.

## Moonlight (Game streaming from a PC)

Omarchy menyusidan (`Super + Space`) _Install > Gaming > Moonlight_ ni tanlab, [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) ni o‘rnating, shunda [Sunshine](https://app.lizardbyte.dev/Sunshine/) ishlayotgan Windows PC’dan o‘yinlarni oqimda uzata olasiz.

Ikkala mashina ham sim orqali ulangan bo‘lsa, oqim o‘zini mahalliydek his qiladi. Mahalliy ruxsat, 120Hz va maksimal bit tezligini o‘rnating, shunda Omarchy ish stolidan Valorant yoki Call of Duty kabi faqat Windows uchun mo‘ljallangan o‘yinlarni o‘ynay olasiz.

`omarchy install service sunshine` ni ishga tushirib, Omarchy mashinasini ham hostga aylantirishingiz mumkin, bu Sunshine’ni o‘rnatadi va LAN va Tailscale’ingiz uchun Moonlight oqim portlarini ochadi.

## Battle.net

Omarchy menyusidan (`Super + Space`) _Install > Gaming > Battle.net_ ni tanlab, [Battle.net](https://eu.shop.battle.net/en-us) ni o‘rnating. Bu sizga Diablo, Starcraft va World of Warcraft kabi nomlarni GE-Proton ostida ishlaydigan mustaqil o‘rnatma sifatida beradi — Steam, Lutris yoki Heroic kerak emas.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

Omarchy menyusidan (`Super + Space`) _Install > Gaming > Lutris_ ni tanlab, [Lutris](https://lutris.net/) ni o‘rnating. Lutris — yuqorida o‘z o‘rnatuvchisiga ega bo‘lmagan EA va Ubisoft Connect kabi do‘konlardan Windows o‘yinlarini o‘ynash usuli.

O‘rnatish biroz noqulay va ba’zan hech narsa bo‘lmayotgandek ko‘rinadi — shunchaki sabr qiling, u fonda ishlayapti.

## Heroic Launcher

Omarchy menyusidan (`Super + Space`) _Install > Gaming > Heroic Launcher_ ni tanlab, [Heroic Launcher](https://heroicgameslauncher.com/) ni o‘rnating. Heroic — GOG va Amazon Prime Gaming o‘yinlari uchun ochiq manbali ishga tushirgich, u Epic Games kutubxonangizni ham ishga tushira oladi.

Lutris kabi, u o‘yinlarni o‘rnatayotganda sekin va noqulay his qilinishi mumkin. Unga vaqt bering.
