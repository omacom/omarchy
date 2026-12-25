# Ish stoli ilovalari

Bular Omarchy bilan birga keladigan grafik ilovalar — terminalda qilishni xohlamaydigan ishlaringiz uchun. Ko'pi Omarchy menyusidan ishga tushadi (`Super + Space`, keyin nomini yozing), har kuni ishlatadiganlaringizning esa alohida tezkor tugmasi bor. Brauzerlarning [o'z bo'limi](18-browsers.md) bor, [veb-ilovalarning](19-web-apps.md) va [terminal ilovalarining](29-tuis.md) ham xuddi shunday.

## Fayllar va disklar

### Files

Files (Folio) — grafik fayl menejeri. `Super + Shift + F` uni ochadi, `Super + Shift + Alt + F` esa terminalingiz turgan katalogda ochadi, bu juda ko'p bosishlardan qutqaradi. `Ctrl + L` yo'l yozish imkonini beradi, biror faylda `Space` ni bosish esa uni ochmasdan to'liq hajmda oldindan ko'rsatadi.

![Files da ustunlar ko'rinishidagi Pictures papkasi, tanlangan rasmning oldindan ko'rinishi va tafsilotlari bilan](images/guis-folio.webp)

USB fleshka yoki SD kartani ulasangiz, u avtomatik ulanadi, shuning uchun shunchaki yon panelda paydo bo'ladi. Murakkabroq ishlar uchun — drayvni formatlash, SMART holatini tekshirish, bo'limlar yaratish — Omarchy menyusidan (`Super + Space`) _Disks_ ni ishga tushiring. SMART — drayvning o'z holati haqidagi hisoboti.

Shifrlangan drayv ulanganda parolini so'raydi. U o'zi ochilishi uchun:

1. Unga `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` bilan kalit fayl qo'shing.
2. `lsblk -dno UUID /dev/sdX1` bilan shifrlangan bo'limning UUID sini toping.
3. Kalit faylni faqat siz o'qiy oladigan qilib (`chmod 600`) `~/.config/omarchy/drive-keys/<UUID>` ga qo'ying.

Agar o'sha kalit fayl bo'lmasa yoki rad etilsa, odatdagidek parol so'raladi.

Ikki marta bosganda oqilona standartlar ishlaydi: rasmlar, videolar va musiqa Omaview da, PDF lar Document Viewer da, Markdown Omawrite da, oddiy matn esa muharriringizda ochiladi — _Setup > Defaults > Editor_ ostida boshqasini tanlamasangiz, Plain da.

#### Boshqa kompyuterlar, tarmoq ulushlari va telefonlar

[Tailscale](36-networking.md#tailscale) tarmog'ingizdagi mashinalar Files yon panelida o'zlari paydo bo'ladi va SFTP orqali ochiladi. Bu o'z kompyuterlaringizga yetishning eng oson yo'li.

Windows ulushi yoki NAS uchun avval terminalda bitta buyruq kerak. Omarchy ularni ulash uchun kerakli narsalar bilan birga keladi, lekin Files da buning uchun tugma yo'q:

```
gio mount smb://nas.local/photos
```

Agar ulush talab qilsa, foydalanuvchi nomi va parol so'raydi. Keyin ulush `/run/user/$UID/gvfs/` ostidagi papka sifatida paydo bo'ladi, uni Files da `Ctrl + L` ni bosib, o'sha yo'lni yozib ochishingiz va keyingi safar bir bosishda ochish uchun `Ctrl + P` bilan mahkamlashingiz mumkin. NFS ham `nfs://server/path` bilan xuddi shunday ishlaydi. `gio mount -u smb://nas.local/photos` uni uzadi.

Android telefon ham USB kabel orqali xuddi shunday ishlaydi. Telefon kabel nima uchun ishlatilishini so'raganda _File transfer_ ni tanlang, keyin uning manzilini ko'rish uchun `gio mount -li` ni ishga tushiring (u `mtp://` bilan boshlanadi), uni `gio mount` bilan ulang, shunda uning xotirasi o'sha papkada paydo bo'ladi.

iPhone lar kabel orqali qo'llab-quvvatlanmaydi. Buning o'rniga [LocalSend](#localsend) dan foydalaning, u bir xil Wi-Fi dagi istalgan telefon bilan ishlaydi va umuman kabel kerak emas.

#### Faylni boshqa ilovada ochish

Bitta faylni standart ilovadan boshqasida ochish uchun Files da uni o'ng tugma bilan bosing (yoki `Alt + Enter` ni bosing) va uni boshqa ilova bilan ochishni tanlang.

Brauzeringiz, terminalingiz va muharriringiz Omarchy menyusidagi _Setup > Defaults_ ostida tanlanadi va har bir ilova o'sha tanlovga amal qiladi.

Boshqa har qanday turdagi fayl uchun standartni terminaldan o'zgartirasiz. Aytaylik, PDF lar Document Viewer o'rniga Chrome da ochilishini xohlaysiz:

1. Bu qanday turdagi fayl ekanini so'rang: `xdg-mime query filetype ~/Documents/report.pdf` `application/pdf` deb javob beradi.
2. Ilovaning nomini toping: `ls /usr/share/applications ~/.local/share/applications` har bir ilovani `.desktop` fayl sifatida ro'yxatga oladi, Chrome niki esa `google-chrome.desktop`.
3. Ikkalasini birlashtiring: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` hozir nima o'rnatilganini ko'rsatadi.

### Disktree

Drayv to'lib qolsa va uni nima yeyayotganini bilmasangiz, Omarchy menyusidan (`Super + Space`) [Disktree](https://github.com/tobi/disktree) ni ishga tushiring. U uy katalogingizning grafik treemap ini ko'rsatadi. Kattaroq bloklar ko'proq joy egallaydi; kataloglar ichiga klaviatura yoki sichqoncha bilan kiring, ketishi kerak bo'lganlarni belgilang va biror narsani o'chirishdan oldin tanlaganlaringizni ko'rib chiqing. Butun diskni skanerlash uchun `disktree --disk` ni ishga tushiring.

## Yozish va ofis

### Plain

[Plain](https://github.com/omacom/plain) — Omarchy ning konfiguratsiya fayllari uchun mo'ljallangan juda oddiy matn muharriri, `Ctrl + S`, `Ctrl + Z` va `Ctrl + F` kabi oddiy tugmalar bilan. U yangi o'rnatishlarda standart muharrir, shuning uchun _Setup > Defaults > Editor_ ostida boshqasini tanlamasangiz, konfiguratsiya va matn fayllari unda ochiladi.

![Plain yon panelida fayllar ro'yxati bilan Lua konfiguratsiya faylini tahrirlayapti](images/guis-plain.webp)

Plain ni `Super + Shift + N` bilan yoki Omarchy menyusi (`Super + Space`) orqali _Text Editor_ sifatida ishga tushirasiz.

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) — Omarchy ning juda oddiy Markdown yozish ilovasi. Vault ham yo'q, plagin ham yo'q, faqat siz va so'zlar.

Omawrite ni `Super + Shift + W` bilan ishga tushirasiz.

### Obsidian

[Obsidian](https://obsidian.md/) — saqlash uchun oddiy Markdown fayllardan foydalanadigan bepul va juda kengaytiriladigan qayd olish ilovasi.

Obsidian barcha maqsadlar uchun bepul, jumladan shaxsiy, tijorat va notijorat foydalanish uchun. U shuningdek iOS va Android dagi mobil ilovalar bilan sinxronlash uchun [tijorat qo'shimchasini](https://obsidian.md/sync) taklif qiladi (qarang [narxlar](https://obsidian.md/pricing)).

Obsidian ni `Super + Shift + O` bilan ishga tushirasiz. U Omarchy mavzuingizga amal qilishi uchun ilova ichidagi _Appearance > Themes_ orqali Omarchy mavzusini tanlang.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) — matn protsessori, elektron jadval, taqdimotlar, chizish ilovasi va boshqalarni o'z ichiga olgan to'liq ofis to'plami. U Microsoft Office fayllari bilan mos keladi, shuning uchun o'sha Word hujjatlarini ochishning ajoyib yo'li.

LibreOffice ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

### Hype

[Hype](https://github.com/omacom/hype) — Omarchy ning o'z taqdimot ilovasi. Sizning taqdimotingiz — yonida rasmlari va videolari bo'lgan bitta Markdown fayl: har bir slaydni jonli oldindan ko'rinish ostida yozing, slaydlarni tartibga tortib olib boring, keyin to'liq ekranda taqdim eting yoki PDF va PowerPoint ga eksport qiling. U hatto Omarchy mavzuingizni ham oladi.

![Hype slaydni tahrirlayapti, chapda slayd eskizlari va oldindan ko'rinish ostida slaydning Markdown i bilan](images/guis-hype.webp)

Hype ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz. Har bir tezkor tugmani ko'rish uchun uning ichida `?` ni bosing.

### Signed

[Signed](https://github.com/omacom/signed) — Omarchy ning PDF larni imzolash va to'ldirishning o'z usuli. Saqlangan imzoingizni, matnni va bugungi sanani sahifaning istalgan joyiga qo'ying, keyin asl nusxa yoniga imzolangan nusxani saqlang. Qanday qilishni [PDF larni to'ldirish](21-filling-out-pdfs.md) bo'limidan ko'ring.

![Signed da sanalar va imzo bilan to'ldirilgan ijara shartnomasi](images/guis-signed.webp)

Signed ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz yoki fayl menejeridan PDF ni u bilan ochasiz.

## Rasmlar, video va musiqa

### Omaview

[Omaview](https://github.com/omacom/omaview) — Omarchy ning o'z rasm ko'ruvchisi va media pleeri: fotosuratlaringiz, videolaringiz va musiqangiz uchun bitta oyna. Fotosuratni oching va o'q tugmalari uning papkasidagi qolganlarini ketma-ket ko'rsatadi, `N` va `P` buni istalgan narsa uchun qiladi, `Ctrl + M` esa butun papkani panjara sifatida ko'rsatadi. U HEIC, AVIF va JPEG XL fotosuratlarini ham ko'rsatadi va uzun narsalarda to'xtagan joyingizdan davom etadi.

![Omaview rasmlar papkasini eskizlar panjarasi sifatida ko'rsatayapti](images/guis-omaview.webp)

To'liq ekran uchun `F` ni, rasmni Omasnap da tahrirlash yoki videoni Omacut da kesish uchun `E` ni, rasmni chop etish uchun `Ctrl + P` ni va faylni Trash ga ko'chirish uchun `Delete` ni bosing (`Ctrl + Z` uni qaytaradi). Har bir tezkor tugmani ko'rish uchun uning ichida `?` ni bosing.

Omaview ni Omarchy menyusi (`Super + Space`) orqali _Media Viewer_ sifatida ishga tushirasiz yoki fayl menejerida rasm, video yoki qo'shiqni shunchaki ikki marta bosasiz.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) — Omarchy ning o'z video kesuvchisi. Sizga kerak bo'lgan narsa faqat klipning boshi va oxirini kesish bo'lsa, u to'liq video muharrirni ishga tushirishdan yaxshiroq.

Omacut ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

### Monologue

[Monologue](https://github.com/omacom/monologue) — Omarchy ning o'z veb-kamera yozuvchisi. Kamerangiz va mikrofoningizni bir marta tanlang, keyin yozish uchun `Space` ni bosing, o'sha yozuvni pauza qilish va davom ettirish uchun yana bosing. U har doim kamerangizning eng yuqori aniqligida yozadi, boshlashdan oldin darajangizni tekshirishingiz uchun jonli mikrofon o'lchagichi bilan.

Yozuvni to'xtating va u darhol o'rnatilgan muharrirda ochiladi. Klipni bo'lish uchun uni ikki marta bosing, har bir qismni kesish uchun tutqichlarni torting va kerak bo'lmagan qismlarni olib tashlang. Keyin uni MP4 sifatida saqlang. Asl yozuvingiz uni tashlab yuborguningizcha saqlanadi, shuning uchun har doim qaytib, uni boshqacha kesishingiz mumkin.

Monologue ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) Omarchy ning [mahalliy modellari](32-ai.md#local-models) bilan o'z mashinangizda rasmlar, video kliplar va qo'shiqlar yaratadi. Rasmni tasvirlang va uning paydo bo'lishini tomosha qiling, keyin nima o'zgarishi kerakligini aytib, uni o'zgartiring.

![Fantasi yaratilgan rasmni yon tomonida oldingi natijalar bilan ko'rsatayapti](images/guis-fantasi.webp)

Fantasi ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) siz tanlagan janrda cheksiz musiqa ijro etadi, o'z mashinangizda mahalliy musiqa modeli tomonidan yaratilgan.

![Flowtunes to'lqin shakli va ijro boshqaruvi bilan lo-fi kuy ijro etayapti](images/guis-flowtunes.webp)

Flowtunes ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

## Ulashish va xabar almashish

### LocalSend

[LocalSend](https://localsend.org/) bir xil tarmoqda ilovani ishlatayotgan boshqa qurilmalarga fayllar yuborish imkonini beradi, Apple ning AirDrop i kabi. Lekin u platformalararo, shuning uchun Windows, macOS, Android, iOS va, albatta, Linux ga va ulardan fayllar yuborishingiz mumkin.

Share menyusini `Super + Ctrl + S` da yoki Omarchy menyusidagi _Trigger > Share_ ostida ochishingiz mumkin. U sizga to'rtta variant beradi:

- **Clipboard** ko'chirgan narsangizni matn fayli sifatida yuboradi. Havola yoki parchani o'zingizga elektron pochta yubormasdan telefoningizga olish uchun juda qulay.
- **File** bir vaqtning o'zida bir nechtasini tanlashingiz mumkin bo'lgan fayl tanlagichni ochadi.
- **Folder** butun katalogni yuboradi.
- **Receive** LocalSend ning o'zini ochadi, shunda boshqa qurilma sizga biror narsa yubora oladi.

Xuddi shu narsa terminaldan `omarchy share clipboard`, `omarchy share file [path]` va `omarchy share folder [path]` bilan ham ishlaydi. Yo'lni qoldirib yuboring va tanlagichni olasiz.

To'g'ridan-to'g'ri fayl menejeridan ham yuborishingiz mumkin: Files da istalgan tanlovni o'ng tugma bilan bosing va uni LocalSend bilan ulashing.

Omarchy ning xavfsizlik devori standart holatda LocalSend portidan tashqari yopiq, shuning uchun bu yangi o'rnatishda qutidan chiqishi bilanoq ishlaydi. Qarang [xavfsizlik](49-security.md).

### Signal

[Signal](https://signal.org/) — uchdan-uchgacha shifrlangan xabar almashishning kashshofi va yirik texnologiya konglomeratlaridan biri orqali o'tishni istamaydigan har bir kishi uchun ajoyib aloqa varianti.

Signal ni `Super + Shift + G` bilan ishga tushirasiz. U asosiy o'rnatishning bir qismi emas, shuning uchun birinchi marta buni bossangiz, Omarchy uni siz uchun o'rnatishni taklif qiladi (u Omarchy menyusidagi _Install > Service_ ostida ham bor).

## Yordamchi dasturlar va o'yinlar

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) — Omarchy ning o'z kalkulyatori, u suzuvchi oynada ochiladi.

Omacalc ni `Super + Shift + Q` bilan ishga tushirasiz (yoki klaviaturangizda bo'lsa, kalkulyator tugmasi bilan).

### Aether

[Aether](https://github.com/bjarneo/aether) — fon rasmdan ranglarni ajratib olib, ularni to'liq, uyg'un mavzuga aylantira oladigan mavzulashtirish ilovasi. Bu [o'z mavzuingizni yaratishning](43-making-your-own-theme.md) eng oson yo'li.

Aether ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

### Game Vibes

Game Vibes, Omarchy menyusida (`Super + Space`), Omarchy ning kichik o'yinlari yashaydigan joy. Har biri sizning mavzuingizga amal qiladigan bitta veb-sahifa:

![Cards tanlangan va o'ngda ko'proq o'yinlar bo'lgan Game Vibes ishga tushirgichi](images/guis-game-vibes.webp)

- **Checkmate** — do'stingizga yoki o'rnatilgan raqibga qarshi 3D shaxmat o'yini.
- **Cards** — Klondike solitaire.
- **Death Wish** — tikanlar va arralar bilan to'la o'nta xonadan iborat piksel aniqligidagi platformer.
- **Neon Swarm** — arkada otishma o'yini.

Game Vibes to'liq ekranda ochiladi: `Super + F` uni oyna qiladi, `Super + W` esa yopadi.

| Tugma | Vazifasi |
| --- | --- |
| O'qlar va `Return` | O'yinni tanlash |
| O'yinning sarlavha ekranidan `Esc`, yoki pauza qilinganda `Q` | Ro'yxatga qaytish |
| Ro'yxatda `N` | [agentingiz](32-ai.md) bilan yangi o'yin boshlash |
| O'yinda `V` | Uni yonida agent chati bilan ochish va unda jonli ishlashda davom etish |

Agent bilan yaratgan o'yinlaringiz ham shu yerda paydo bo'ladi: agentlar panelida _Make something cool > Game_ ni tanlang va bittasini tasvirlang, yoki ishlashda davom etish uchun Game Vibes da allaqachon bor o'yinni nomlang. Agent uni `~/Games/vibes` ga ko'chiradi, u yerda u sizniki bo'lib, uni o'zgartirishingiz mumkin, va tugagach uni ochadi. O'sha nusxani o'zingiz `omarchy games vibes copy <game>` bilan yaratishingiz mumkin.

Boshqa birov ulashgan o'yin mavzu kabi o'rnatiladi: _Install > Gaming > Game Vibes_ ni tanlang va uning git manzilini qo'ying, yoki `omarchy games vibes install <git-repo-url>` ni ishga tushiring. _Remove > Gaming_ bittasini yana olib tashlaydi, _Update > Game Vibes Games_ esa yangi versiyalarni oladi. O'yinlar Omarchy bilan birga keladigan three.js nusxasidan foydalanadi, shuning uchun ular ulanishsiz o'ynaladi.
