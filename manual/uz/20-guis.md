# Ish stoli ilovalari

Bular terminalda qilishni istamaydigan ishlaringiz uchun Omarchy bilan birga keladigan grafik ilovalardir. Ularning ko‘pi Omarchy menyusidan (`Super + Space`, keyin nomini yozasiz) ishga tushadi, har kuni ishlatadiganlaringizning esa alohida tezkor tugmasi bor. Brauzerlarning [o‘z bobi](18-browsers.md) bor, [veb-ilovalar](19-web-apps.md) va [terminal ilovalari](29-tuis.md) ham xuddi shunday.

## Fayllar va disklar

### Files

Files (Folio) — grafik fayl menejeri. `Super + Shift + F` uni ochadi, `Super + Shift + Alt + F` esa uni terminalingiz hozir turgan katalogda ochadi, bu juda ko‘p bosishdan qutqaradi. `Ctrl + L` yo‘lni yozish imkonini beradi, biror faylda `Space` bosilsa, uni ochmasdan to‘liq hajmda oldindan ko‘rsatadi.

![Files Pictures papkasini ustunlar ko‘rinishida, tanlangan rasmning oldindan ko‘rinishi va tafsilotlari bilan ko‘rsatmoqda](images/guis-folio.webp)

USB fleshka yoki SD kartani ulang va u avtomatik ulanadi, shuning uchun u yon panelda shunchaki paydo bo‘ladi. Murakkabroq ishlar — diskni formatlash, SMART salomatligini tekshirish, bo‘limlar yaratish — uchun Omarchy menyusidan (`Super + Space`) _Disks_ ni ishga tushiring. SMART — diskning o‘z salomatlik hisoboti.

Shifrlangan disk ulanganda parolini so‘raydi. Uning o‘zi ochilishi uchun:

1. Unga `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` bilan keyfile qo‘shing.
2. `lsblk -dno UUID /dev/sdX1` bilan shifrlangan bo‘limning UUID sini toping.
3. Keyfile ni `~/.config/omarchy/drive-keys/<UUID>` ga qo‘ying, u faqat siz o‘qiy oladigan bo‘lsin (`chmod 600`).

Agar o‘sha keyfile bo‘lmasa yoki rad etilsa, sizdan odatdagidek parol so‘raladi.

Ikki marta bosish oqilona standartlarga amal qiladi: rasmlar, videolar va musiqa Omaview da, PDFlar Document Viewer da, Markdown Omawrite da, oddiy matn esa muharriringizda ochiladi, _Setup > Defaults > Editor_ ostida boshqasini tanlamasangiz, bu Plain bo‘ladi.

#### Boshqa kompyuterlar, tarmoq ulashuvlari va telefonlar

[Tailscale](36-networking.md#tailscale) tarmog‘ingizdagi mashinalar Files yon panelida o‘zlari paydo bo‘ladi va SFTP orqali ochiladi. Bu o‘z kompyuterlaringizga yetishning eng oson yo‘li.

Windows ulashuvi yoki NAS uchun avval terminalda bitta buyruq kerak. Omarchy ularni ulash uchun kerakli narsalar bilan birga keladi, lekin Files da buning tugmasi yo‘q:

```
gio mount smb://nas.local/photos
```

Ulashuv talab qilsa, u foydalanuvchi nomi va parolni so‘raydi. Keyin ulashuv `/run/user/$UID/gvfs/` ostida papka sifatida paydo bo‘ladi, uni Files da `Ctrl + L` bosib va o‘sha yo‘lni yozib ochishingiz mumkin, keyingi safar bir bosishda ochilishi uchun esa `Ctrl + P` bilan mahkamlab qo‘yishingiz mumkin. NFS ham `nfs://server/path` bilan xuddi shunday ishlaydi. `gio mount -u smb://nas.local/photos` uni uzadi.

Android telefon USB kabel orqali xuddi shunday ishlaydi. Telefon kabel nima uchun kerakligini so‘raganda uni _File transfer_ ga qo‘ying, keyin uning manzilini ko‘rish uchun `gio mount -li` ni ishga tushiring (u `mtp://` bilan boshlanadi), uni `gio mount` bilan ulang, uning xotirasi xuddi o‘sha papkada paydo bo‘ladi.

iPhonelar kabel orqali qo‘llab-quvvatlanmaydi. Buning o‘rniga [LocalSend](#localsend) dan foydalaning, u xuddi o‘sha Wi-Fi dagi istalgan telefon bilan ishlaydi va umuman kabel kerak emas.

#### Faylni boshqa ilovada ochish

Bitta faylni standart ilovadan boshqasida ochish uchun Files da uni o‘ng tugma bilan bosing (yoki `Alt + Enter` ni bosing) va uni boshqa ilova bilan ochishni tanlang.

Brauzeringiz, terminalingiz va muharriringiz Omarchy menyusida _Setup > Defaults_ ostida tanlanadi va har bir ilova o‘sha tanlovga amal qiladi.

Boshqa har qanday turdagi fayl uchun standartni terminaldan o‘zgartirasiz. Aytaylik, PDFlar Document Viewer o‘rniga Chrome da ochilishini xohlaysiz:

1. Bu qanday turdagi fayl ekanini so‘rang: `xdg-mime query filetype ~/Documents/report.pdf` `application/pdf` deb javob beradi.
2. Ilovaning nomini toping: `ls /usr/share/applications ~/.local/share/applications` har bir ilovani `.desktop` fayl sifatida ro‘yxatga oladi va Chrome niki `google-chrome.desktop` dir.
3. Ikkalasini birlashtiring: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` hozir nima o‘rnatilganini ko‘rsatadi.

### Disktree

Disk to‘lib qolsa va uni nima yeb qo‘yayotganini bilmasangiz, Omarchy menyusidan (`Super + Space`) [Disktree](https://github.com/tobi/disktree) ni ishga tushiring. U uy katalogingizning grafik treemap ini ko‘rsatadi. Kattaroq bloklar ko‘proq joy egallaydi; kataloglarga klaviatura yoki sichqoncha bilan kiring, ketishi kerak bo‘lganini belgilang va biror narsani o‘chirishdan oldin tanlaganlaringizni ko‘rib chiqing. Butun diskni skanerlash uchun `disktree --disk` ni ishga tushiring.

## Yozish va ofis

### Plain

[Plain](https://github.com/omacom/plain) — Omarchy ning config fayllar uchun o‘ta sodda matn muharriri, `Ctrl + S`, `Ctrl + Z` va `Ctrl + F` kabi oddiy tugmalar bilan. U yangi o‘rnatishlarda standart muharrir, shuning uchun _Setup > Defaults > Editor_ ostida boshqasini tanlamasangiz, config va matn fayllarini u ochadi.

![Plain yon panelda fayllar ro‘yxati bilan Lua config faylini tahrirlamoqda](images/guis-plain.webp)

Plain ni `Super + Shift + N` bilan yoki Omarchy menyusi (`Super + Space`) orqali _Text Editor_ sifatida ishga tushirasiz.

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) — Omarchy ning o‘ta sodda Markdown yozish ilovasi. Vaultlar yo‘q, plaginlar yo‘q, faqat siz va so‘zlar.

Omawrite ni `Super + Shift + W` bilan ishga tushirasiz.

### Obsidian

[Obsidian](https://obsidian.md/) — saqlash uchun oddiy Markdown fayllardan foydalanadigan bepul va juda kengaytiriladigan qayd olish ilovasi.

Obsidian barcha maqsadlar, jumladan shaxsiy, tijorat va notijorat foydalanish uchun bepul. U shuningdek, iOS va Android dagi mobil ilovalar bilan [sinxronlash uchun tijorat qo‘shimchasini](https://obsidian.md/sync) taklif qiladi ([narxlarni](https://obsidian.md/pricing) ko‘ring).

Obsidian ni `Super + Shift + O` bilan ishga tushirasiz. U Omarchy mavzuingizga amal qilishi uchun ilova ichida _Appearance > Themes_ orqali Omarchy mavzusini tanlang.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) — matn protsessori, elektron jadval, taqdimotlar, chizish ilovasi va boshqalarni o‘z ichiga olgan to‘liq ofis to‘plami. U Microsoft Office fayllari bilan mos, shuning uchun bu o‘sha Word hujjatlarini ocha olishning ajoyib usuli.

LibreOffice ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

### Hype

[Hype](https://github.com/omacom/hype) — Omarchy ning o‘z taqdimot ilovasi. Taqdimotingiz bitta Markdown fayl bo‘lib, uning rasmlari va videolari yonida turadi: har bir slaydni jonli oldindan ko‘rinish ostida yozing, slaydlarni tartibga tortib olib boring, keyin to‘liq ekranda taqdim eting yoki PDF va PowerPoint ga eksport qiling. U hatto Omarchy mavzuingizni ham oladi.

![Hype slaydni tahrirlamoqda, chapda slayd eskizlari va oldindan ko‘rinish ostida slaydning Markdown matni](images/guis-hype.webp)

Hype ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz. Har bir tezkor tugmani ko‘rish uchun uning ichida `?` ni bosing.

### Signed

[Signed](https://github.com/omacom/signed) — PDFlarni imzolash va ularni to‘ldirishning Omarchy dagi o‘z usuli. Saqlangan imzoingizni, matnni va bugungi sanani sahifaning istalgan joyiga qo‘ying, keyin asl nusxaning yoniga imzolangan nusxani saqlang. Qanday qilishni [PDFlarni to‘ldirish](21-filling-out-pdfs.md) dan ko‘ring.

![Signed ijara shartnomasini sanalar va imzo bilan to‘ldirgan holda ko‘rsatmoqda](images/guis-signed.webp)

Signed ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz yoki fayl menejeridan PDF ni u bilan ochasiz.

## Rasmlar, video va musiqa

### Omaview

[Omaview](https://github.com/omacom/omaview) — Omarchy ning o‘z rasm ko‘ruvchisi va media pleeri: suratlaringiz, videolaringiz va musiqangiz uchun bitta oyna. Suratni oching va strelka tugmalari uning papkasidagi qolganlari bo‘ylab yuradi, `N` va `P` buni hamma narsa uchun qiladi, `Ctrl + M` esa butun papkani panjara sifatida ko‘rsatadi. U HEIC, AVIF va JPEG XL suratlarni ham ko‘rsatadi va uzun narsalarda qayerda to‘xtaganingizdan davom etadi.

![Omaview rasmlar papkasini eskizlar panjarasi sifatida ko‘rsatmoqda](images/guis-omaview.webp)

To‘liq ekran uchun `F` ni, suratni Omasnap da tahrirlash yoki videoni Omacut da kesish uchun `E` ni, suratni chop etish uchun `Ctrl + P` ni va faylni Trash ga ko‘chirish uchun `Delete` ni bosing (`Ctrl + Z` uni qaytarib olib keladi). Har bir tezkor tugmani ko‘rish uchun uning ichida `?` ni bosing.

Omaview ni Omarchy menyusi (`Super + Space`) orqali _Media Viewer_ sifatida ishga tushirasiz yoki fayl menejerida rasm, video yoki qo‘shiqni shunchaki ikki marta bosasiz.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) — Omarchy ning o‘z video kesuvchisi. Sizga kerak bo‘lgani klipning boshi va oxirini kesish bo‘lsa, u to‘liq video muharrirni ishga tushirishdan ustun turadi.

Omacut ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

### Monologue

[Monologue](https://github.com/omacom/monologue) — Omarchy ning o‘z webcam yozuvchisi. Kamera va mikrofoningizni bir marta tanlang, keyin yozish uchun `Space` ni bosing, xuddi o‘sha dubleni pauza qilish va davom ettirish uchun yana bosing. U har doim kamerangizning eng yuqori aniqligida yozadi, boshlashdan oldin darajangizni tekshirishingiz uchun jonli mikrofon o‘lchagichi bilan.

Dubleni to‘xtating va u o‘rnatilgan muharrirda darhol ochiladi. Klipni bo‘lish uchun uni ikki marta bosing, har bir bo‘lakni kesish uchun tutqichlarni torting va xohlamagan qismlaringizni olib tashlang. Keyin uni MP4 sifatida saqlang. Asl yozuvingiz uni tashlab yubormaguningizcha saqlanadi, shuning uchun har doim qaytib kelib uni boshqacha kesishingiz mumkin.

Monologue ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) Omarchy ning [mahalliy modellari](32-ai.md#local-models) bilan o‘z mashinangizda rasmlar, video kliplar va qo‘shiqlar yaratadi. Suratni tasvirlang va uning paydo bo‘lishini tomosha qiling, keyin nima o‘zgarishi kerakligini aytib uni o‘zgartiring.

![Fantasi yaratilgan rasmni, yon tomonda avvalgi natijalar bilan ko‘rsatmoqda](images/guis-fantasi.webp)

Fantasi ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) siz tanlagan janrda cheksiz musiqa chaladi, u o‘z mashinangizda mahalliy musiqa modeli tomonidan yaratiladi.

![Flowtunes to‘lqin shakli va ijro boshqaruvlari bilan lo-fi kuy chalmoqda](images/guis-flowtunes.webp)

Flowtunes ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

## Ulashish va xabar almashish

### LocalSend

[LocalSend](https://localsend.org/) Apple ning AirDrop i kabi, ilovani ishlatayotgan xuddi o‘sha tarmoqdagi boshqa qurilmalarga fayllar yuborish imkonini beradi. Lekin u platformalararo, shuning uchun fayllarni Windows, macOS, Android, iOS va, albatta, Linux ga va ulardan yuborishingiz mumkin.

Share menyusini `Super + Ctrl + S` da yoki Omarchy menyusida _Trigger > Share_ ostida ochishingiz mumkin. U sizga to‘rtta variant beradi:

- **Clipboard** nusxa olgan narsangizni matn fayli sifatida yuboradi. Havola yoki parchani o‘zingizga email qilmasdan telefoningizga o‘tkazish uchun ajoyib.
- **File** bir vaqtning o‘zida bir nechtasini tanlashingiz mumkin bo‘lgan fayl tanlagichni ochadi.
- **Folder** butun katalogni yuboradi.
- **Receive** boshqa qurilma sizga biror narsa yubora olishi uchun LocalSend ning o‘zini ochadi.

Xuddi shu narsa terminaldan `omarchy share clipboard`, `omarchy share file [path]` va `omarchy share folder [path]` bilan ishlaydi. Yo‘lni tashlab qo‘ying va tanlagichga ega bo‘lasiz.

Fayl menejeridan ham to‘g‘ridan-to‘g‘ri yuborishingiz mumkin: Files da istalgan tanlovni o‘ng tugma bilan bosing va uni LocalSend bilan ulashing.

Omarchy ning firewall i LocalSend portidan tashqari standart bo‘yicha yopiq, shuning uchun bu yangi o‘rnatishda qutidan chiqqan holda ishlaydi. [Xavfsizlikni](49-security.md) ko‘ring.

### Signal

[Signal](https://signal.org/) — uchdan-uchgacha shifrlangan xabar almashishning kashshofi va yirik texnologiya konglomeratlaridan biri orqali o‘tishni istamaydigan har kim uchun ajoyib aloqa varianti.

Signal ni `Super + Shift + G` bilan ishga tushirasiz. U asosiy o‘rnatishning qismi emas, shuning uchun buni birinchi marta bossangiz, Omarchy uni siz uchun o‘rnatishni taklif qiladi (u Omarchy menyusida _Install > Service_ ostida ham bor).

## Yordamchi dasturlar va o‘yinlar

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) — Omarchy ning o‘z kalkulyatori, u suzuvchi oynada ochiladi.

Omacalc ni `Super + Shift + Q` bilan (yoki klaviaturangizda bo‘lsa, kalkulyator tugmasi bilan) ishga tushirasiz.

### Aether

[Aether](https://github.com/bjarneo/aether) — fon rasmdan ranglar ajratib olib, ularni to‘liq, uyg‘un mavzuga aylantira oladigan mavzulashtirish ilovasi. Bu [o‘z mavzuingizni yaratishning](43-making-your-own-theme.md) eng oson yo‘li.

Aether ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

### Game Vibes

Game Vibes, Omarchy menyusida (`Super + Space`), Omarchy ning kichik o‘yinlari yashaydigan joy. Har biri mavzuingizga amal qiladigan bitta veb-sahifa:

![Cards tanlangan va o‘ngda yana o‘yinlar ko‘rinayotgan Game Vibes ishga tushirgichi](images/guis-game-vibes.webp)

- **Checkmate** — do‘stingizga yoki o‘rnatilgan raqibga qarshi 3D shaxmat o‘yini.
- **Cards** — Klondike pasyansi.
- **Death Wish** — tikanlar va arralar bilan to‘la o‘nta xonadan iborat pikselgacha aniq platformer.
- **Neon Swarm** — arkada otishma o‘yini.

Game Vibes to‘liq ekran ochiladi: `Super + F` uni oynaga aylantiradi va `Super + W` uni yopadi.

| Tugma | Funksiya |
| --- | --- |
| Strelka tugmalari va `Return` | O‘yin tanlash |
| O‘yinning sarlavha ekranida `Esc`, yoki u pauza qilinganda `Q` | Ro‘yxatga qaytish |
| Ro‘yxatda `N` | [Agentingiz](32-ai.md) bilan yangi o‘yin boshlash |
| Ro‘yxatda `T` | Ishga tushirgich mavzusini almashtirish: Cracktro, Synthwave, Arcade yoki Terminal |
| O‘yinda `V` | Uni yonida agent chati bilan ochish va unda jonli ishlashda davom etish |

Agent bilan yaratgan o‘yinlaringiz ham shu yerda paydo bo‘ladi: agentlar panelida _Make something cool > Game_ ni tanlang va bittasini tasvirlang, yoki unda ishlashda davom etish uchun Game Vibes da allaqachon bor o‘yinni nomlang. Agent uni `~/Games/vibes` ga nusxa oladi, u yerda u o‘zgartirishingiz uchun sizniki bo‘ladi va tayyor bo‘lganda uni ochadi. O‘sha nusxani o‘zingiz `omarchy games vibes copy <game>` bilan yaratishingiz mumkin.

Boshqa birov ulashgan o‘yin mavzu kabi o‘rnatiladi: _Install > Gaming > Game Vibes_ ni tanlang va uning git manzilini joylashtiring, yoki `omarchy games vibes install <git-repo-url>` ni ishga tushiring. _Remove > Gaming_ bittasini yana olib tashlaydi va _Update > Game Vibes Games_ yangi versiyalarni olib keladi. O‘yinlar Omarchy bilan birga keladigan three.js nusxasidan foydalanadi, shuning uchun ular ulanishsiz o‘ynaladi.
