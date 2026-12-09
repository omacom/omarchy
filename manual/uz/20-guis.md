# Ish stoli ilovalari

Bular Omarchy bilan birga keladigan grafik ilovalar — terminalda qilishni istamaydigan ishlaringiz uchun. Ko‘pchiligi Omarchy menyusidan (`Super + Space`, keyin nomini yozasiz) ishga tushadi, har kuni ishlatadiganlaringizning esa alohida tezkor tugmasi bor. Brauzerlarning [alohida bobi](18-browsers.md) bor, [veb-ilovalarniki](19-web-apps.md) va [terminal ilovalarniki](29-tuis.md) ham shunday.

## Fayllar va disklar

### Files

Files (Folio) — grafik fayl menejeri. `Super + Shift + F` uni ochadi, `Super + Shift + Alt + F` esa terminalingiz turgan katalogda ochadi, bu juda ko‘p bosishdan qutqaradi. `Ctrl + L` yo‘l yozish imkonini beradi, biror faylda `Space` bosish esa uni ochmasdan to‘liq o‘lchamda oldindan ko‘rsatadi.

![Files Pictures papkasini ustunlar ko‘rinishida, tanlangan rasmning oldindan ko‘rinishi va tafsilotlari bilan ko‘rsatmoqda](images/guis-folio.webp)

USB fleshka yoki SD kartani ulasang, u avtomatik ulanadi, shuning uchun yon panelda shunchaki paydo bo‘ladi. Murakkabroq ishlar — diskni formatlash, SMART holatini tekshirish, bo‘limlar yaratish — uchun Omarchy menyusidan (`Super + Space`) _Disks_ ni ishga tushiring. SMART — diskning o‘z holati haqidagi hisoboti.

Shifrlangan disk ulanganda parolini so‘raydi. Uning o‘zi ochilishi uchun:

1. Unga `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` bilan kalit fayl qo‘shing.
2. `lsblk -dno UUID /dev/sdX1` bilan shifrlangan bo‘limning UUID sini toping.
3. Kalit faylni faqat o‘zingiz o‘qiy oladigan qilib (`chmod 600`) `~/.config/omarchy/drive-keys/<UUID>` ga qo‘ying.

Agar o‘sha kalit fayl bo‘lmasa yoki rad etilsa, odatdagidek parol so‘raladi.

Ikki marta bosish oqilona standartlarga amal qiladi: rasmlar, videolar va musiqa Omaview da, PDF lar Document Viewer da, Markdown Omawrite da, oddiy matn esa muharriringizda ochiladi — _Sozlash > Standartlar > Muharrir_ ostida boshqasini tanlamasangiz, Plain da.

#### Boshqa kompyuterlar, tarmoq ulashuvlari va telefonlar

[Tailscale](36-networking.md#tailscale) tarmog‘ingizdagi mashinalar Files yon panelida o‘zlari paydo bo‘ladi va SFTP orqali ochiladi. Bu o‘z kompyuterlaringizga yetishning eng oson yo‘li.

Windows ulashuvi yoki NAS uchun avval terminalda bitta buyruq kerak. Omarchy ularni ulash uchun kerakli narsalar bilan keladi, lekin Files da buning tugmasi yo‘q:

```
gio mount smb://nas.local/photos
```

Ulashuv talab qilsa, foydalanuvchi nomi va parol so‘raydi. Keyin ulashuv `/run/user/$UID/gvfs/` ostida papka sifatida paydo bo‘ladi, uni Files da `Ctrl + L` bosib, o‘sha yo‘lni yozib ochishingiz va keyingi safar bir bosishda ochish uchun `Ctrl + P` bilan mahkamlashingiz mumkin. NFS ham `nfs://server/path` bilan xuddi shunday ishlaydi. `gio mount -u smb://nas.local/photos` uni uzadi.

Android telefon USB kabel orqali xuddi shunday ishlaydi. Telefon kabel nima uchun ishlatilishini so‘raganda _File transfer_ ni tanlang, keyin uning manzilini ko‘rish uchun `gio mount -li` ni ishga tushiring (u `mtp://` bilan boshlanadi), uni `gio mount` bilan ulang, shunda uning xotirasi o‘sha papkada paydo bo‘ladi.

iPhone lar kabel orqali qo‘llab-quvvatlanmaydi. Buning o‘rniga [LocalSend](#localsend) dan foydalaning, u bir xil Wi-Fi dagi istalgan telefon bilan ishlaydi va umuman kabel talab qilmaydi.

#### Faylni boshqa ilovada ochish

Bitta faylni standart ilovadan boshqasida ochish uchun Files da uni o‘ng tugma bilan bosing (yoki `Alt + Enter` bosing) va boshqa ilova bilan ochishni tanlang.

Brauzeringiz, terminalingiz va muharriringiz Omarchy menyusida _Sozlash > Standartlar_ ostida tanlanadi va har bir ilova o‘sha tanlovga amal qiladi.

Boshqa har qanday fayl turi uchun standartni terminaldan o‘zgartirasiz. Aytaylik, PDF lar Document Viewer o‘rniga Chrome da ochilishini xohlaysiz:

1. Bu qanday fayl ekanini so‘rang: `xdg-mime query filetype ~/Documents/report.pdf` `application/pdf` deb javob beradi.
2. Ilovaning nomini toping: `ls /usr/share/applications ~/.local/share/applications` har bir ilovani `.desktop` fayl sifatida ro‘yxatlaydi, Chrome niki esa `google-chrome.desktop`.
3. Ikkovini birlashtiring: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` hozir nima belgilanganini ko‘rsatadi.

### Disktree

Disk to‘lib qolsa va uni nima yeb qo‘yayotganini bilmasangiz, Omarchy menyusidan (`Super + Space`) [Disktree](https://github.com/tobi/disktree) ni ishga tushiring. U uy katalogingizning grafik daraxt xaritasini ko‘rsatadi. Kattaroq bloklar ko‘proq joy egallaydi; klaviatura yoki sichqoncha bilan kataloglar ichiga kiring, ketishi kerak bo‘lganini belgilang va biror narsani o‘chirishdan oldin tanlovlaringizni ko‘rib chiqing. Butun diskni skanerlash uchun `disktree --disk` ni ishga tushiring.

## Yozish va ofis

### Plain

[Plain](https://github.com/omacom/plain) — Omarchy ning konfiguratsiya fayllari uchun o‘zining o‘ta sodda matn muharriri, `Ctrl + S`, `Ctrl + Z` va `Ctrl + F` kabi odatiy tugmalari bor. U yangi o‘rnatishlarda standart muharrir, shuning uchun _Sozlash > Standartlar > Muharrir_ ostida boshqasini tanlamasangiz, konfiguratsiya va matn fayllari unda ochiladi.

![Plain yon panelda fayllar ro‘yxati bilan Lua konfiguratsiya faylini tahrirlamoqda](images/guis-plain.webp)

Plain ni `Super + Shift + N` bilan yoki Omarchy menyusi (`Super + Space`) orqali _Text Editor_ sifatida ishga tushirasiz.

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) — Omarchy ning o‘zining o‘ta sodda Markdown yozish ilovasi. Na omborlar, na plaginlar, faqat siz va so‘zlar.

Omawrite ni `Super + Shift + W` bilan ishga tushirasiz.

### Obsidian

[Obsidian](https://obsidian.md/) — saqlash uchun oddiy Markdown fayllaridan foydalanadigan bepul va juda kengaytiriladigan qayd olish ilovasi.

Obsidian barcha maqsadlar uchun bepul, jumladan shaxsiy, tijorat va notijorat foydalanish uchun. U iOS va Android dagi mobil ilovalar bilan sinxronlash uchun [tijorat qo‘shimchasini](https://obsidian.md/sync) ham taklif qiladi (qarang: [narxlar](https://obsidian.md/pricing)).

Obsidian ni `Super + Shift + O` bilan ishga tushirasiz. U Omarchy mavzuingizga amal qilishi uchun ilova ichida _Appearance > Themes_ orqali Omarchy mavzusini tanlang.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) — matn protsessori, elektron jadval, taqdimotlar, chizish ilovasi va boshqalarni o‘z ichiga olgan to‘liq ofis to‘plami. U Microsoft Office fayllari bilan mos keladi, shuning uchun o‘sha Word hujjatlarini ochishning ajoyib usuli.

LibreOffice ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

### Hype

[Hype](https://github.com/omacom/hype) — Omarchy ning o‘z taqdimot ilovasi. Taqdimotingiz — rasmlari va videolari yonida turgan bitta Markdown fayli: har bir slaydni jonli oldindan ko‘rinish ostida yozing, slaydlarni tartibga tortib joylashtiring, keyin to‘liq ekranda taqdim qiling yoki PDF va PowerPoint ga eksport qiling. U hatto Omarchy mavzuingizni ham oladi.

![Hype slaydni tahrirlamoqda, chapda slayd eskizlari va oldindan ko‘rinish ostida slaydning Markdown i bor](images/guis-hype.webp)

Hype ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz. Har bir tezkor tugmani ko‘rish uchun uning ichida `?` bosing.

### Signed

[Signed](https://github.com/omacom/signed) — Omarchy ning PDF larni imzolash va to‘ldirishning o‘z usuli. Saqlangan imzoingizni, matnni va bugungi sanani sahifaning istalgan joyiga qo‘ying, keyin asl nusxa yoniga imzolangan nusxani saqlang. Qanday qilishni [PDF larni to‘ldirish](21-filling-out-pdfs.md) dan ko‘ring.

![Signed da sanalar va imzo bilan to‘ldirilgan ijara shartnomasi](images/guis-signed.webp)

Signed ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz yoki fayl menejeridan PDF ni u bilan ochasiz.

## Rasmlar, video va musiqa

### Omaview

[Omaview](https://github.com/omacom/omaview) — Omarchy ning o‘z rasm ko‘ruvchisi va media pleyeri: fotosuratlaringiz, videolaringiz va musiqangiz uchun bitta oyna. Fotosuratni oching va strelka tugmalari uning papkasidagi qolganlarini birma-bir o‘tkazadi, `N` va `P` buni istalgan narsa uchun qiladi, `Ctrl + M` esa butun papkani panjara sifatida ko‘rsatadi. U HEIC, AVIF va JPEG XL fotosuratlarini ham ko‘rsatadi va uzun narsalarda to‘xtagan joyingizdan davom etadi.

![Omaview rasmlar papkasini eskizlar panjarasi sifatida ko‘rsatmoqda](images/guis-omaview.webp)

To‘liq ekran uchun `F`, rasmni Omasnap da tahrirlash yoki videoni Omacut da kesish uchun `E`, rasmni chop etish uchun `Ctrl + P` va faylni Trash ga ko‘chirish uchun `Delete` bosing (`Ctrl + Z` uni qaytaradi). Har bir tezkor tugmani ko‘rish uchun uning ichida `?` bosing.

Omaview ni Omarchy menyusi (`Super + Space`) orqali _Media Viewer_ sifatida ishga tushirasiz yoki fayl menejerida rasm, video yoki qo‘shiqni ikki marta bosasiz.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) — Omarchy ning o‘z video kesuvchisi. Sizga faqat klipning boshi va oxirini kesish kerak bo‘lganda, u to‘liq video muharririni ishga tushirishdan ustun turadi.

Omacut ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

### Monologue

[Monologue](https://github.com/omacom/monologue) — Omarchy ning o‘z veb-kamera yozuvchisi. Kamera va mikrofoningizni bir marta tanlang, keyin yozish uchun `Space` bosing, o‘sha yozuvni pauza qilish va davom ettirish uchun yana bosing. U har doim kamerangizning eng yuqori aniqligida yozadi, boshlashdan oldin darajangizni tekshirishingiz uchun jonli mikrofon o‘lchagichi bor.

Yozuvni to‘xtating va u darhol o‘rnatilgan muharrirda ochiladi. Klipni bo‘lish uchun uni ikki marta bosing, har bir bo‘lakni kesish uchun tutqichlarni torting va istamagan qismlaringizni olib tashlang. Keyin uni MP4 sifatida saqlang. Asl yozuvingiz uni tashlab yuborguningizcha saqlanadi, shuning uchun har doim qaytib, uni boshqacha kesishingiz mumkin.

Monologue ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

### Pinta

[Pinta](https://www.pinta-project.com/) — kesish, o‘lchamini o‘zgartirish va boshqa asosiy amallar uchun ajoyib asosiy rasm tahrirlash vositasi. Faqat Photoshop muqobilini kutmang. Lekin unda baribir Magic Wand va qatlamlar bor!

Pinta ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) Omarchy ning [mahalliy modellari](32-ai.md#local-models) bilan o‘z mashinangizda rasmlar, video kliplar va qo‘shiqlar yaratadi. Rasmni tasvirlang va uning paydo bo‘lishini tomosha qiling, keyin nima o‘zgarishi kerakligini aytib, uni o‘zgartiring.

![Fantasi yaratilgan rasmni, yon tomonda oldingi natijalar bilan ko‘rsatmoqda](images/guis-fantasi.webp)

Fantasi ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) siz tanlagan janrda cheksiz musiqa ijro etadi, u o‘z mashinangizda mahalliy musiqa modeli tomonidan yaratiladi.

![Flowtunes to‘lqin shakli va ijro boshqaruvlari bilan lo-fi kuy ijro etmoqda](images/guis-flowtunes.webp)

Flowtunes ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

## Ulashish va xabar almashish

### LocalSend

[LocalSend](https://localsend.org/) ilovani ishga tushirayotgan bir xil tarmoqdagi boshqa qurilmalarga fayllar yuborish imkonini beradi, Apple ning AirDrop i kabi. Lekin u platformalararo, shuning uchun Windows, macOS, Android, iOS va albatta Linux ga va ulardan fayllar yuborishingiz mumkin.

Share menyusini `Super + Ctrl + S` da yoki Omarchy menyusida _Trigger > Share_ ostida ochishingiz mumkin. U sizga to‘rtta variant beradi:

- **Clipboard** nusxa olgan narsangizni matn fayli sifatida yuboradi. Havola yoki parchani o‘zingizga elektron pochta yubormasdan telefoningizga o‘tkazish uchun ajoyib.
- **File** bir vaqtning o‘zida bir nechtasini tanlashingiz mumkin bo‘lgan fayl tanlagichni ochadi.
- **Folder** butun katalogni yuboradi.
- **Receive** boshqa qurilma sizga biror narsa yuborishi uchun LocalSend ning o‘zini ochadi.

Xuddi shu narsa terminaldan `omarchy share clipboard`, `omarchy share file [path]` va `omarchy share folder [path]` bilan ham ishlaydi. Yo‘lni qoldirib yuboring va tanlagich chiqadi.

Fayl menejeridan ham to‘g‘ridan-to‘g‘ri yuborishingiz mumkin: Files da istalgan tanlovni o‘ng tugma bilan bosing va uni LocalSend bilan ulashing.

Omarchy xavfsizlik devori sukut bo‘yicha LocalSend portidan tashqari yopiq, shuning uchun bu yangi o‘rnatishda qutidan chiqqan holda ishlaydi. Qarang: [xavfsizlik](49-security.md).

### Signal

[Signal](https://signal.org/) — uchdan-uchgacha shifrlangan xabar almashishning kashshofi va yirik texnologik konglomeratlardan biridan o‘tishni istamaydigan har bir kishi uchun ajoyib aloqa varianti.

Signal ni `Super + Shift + G` bilan ishga tushirasiz. U asosiy o‘rnatishning bir qismi emas, shuning uchun uni birinchi marta bossangiz, Omarchy uni siz uchun o‘rnatishni taklif qiladi (u Omarchy menyusida _Install > Service_ ostida ham bor).

## Utilitalar va o‘yinlar

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) — Omarchy ning suzuvchi oynada ochiladigan o‘z kalkulyatori.

Omacalc ni `Super + Shift + Q` bilan (yoki klaviaturangizda bo‘lsa, kalkulyator tugmasi bilan) ishga tushirasiz.

### Aether

[Aether](https://github.com/bjarneo/aether) — fon rasmdan ranglarni ajratib olib, ularni to‘liq, uyg‘un mavzuga aylantira oladigan mavzulashtirish ilovasi. Bu [o‘z mavzungizni yaratishning](43-making-your-own-theme.md) eng oson yo‘li.

Aether ni Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

### Game Vibes

Omarchy menyusidagi (`Super + Space`) Game Vibes — Omarchy ning kichik o‘yinlari yashaydigan joy. Har biri mavzuingizga amal qiladigan bitta veb-sahifa:

![Game Vibes ishga tushirgichi, Cards tanlangan va o‘ngda ko‘proq o‘yinlar bor](images/guis-game-vibes.webp)

- **Checkmate** — do‘stingizga yoki o‘rnatilgan raqibga qarshi 3D shaxmat o‘yini.
- **Cards** — Klondike solitaire.
- **Death Wish** — tikanlar va arralar bilan to‘la o‘nta xonadan iborat piksel aniqligidagi platformer.
- **Neon Swarm** — arkada otishma o‘yini.

Game Vibes to‘liq ekranda ochiladi: `Super + F` uni oynaga aylantiradi, `Super + W` esa yopadi.

| Tugma | Vazifasi |
| --- | --- |
| Strelkalar va `Return` | O‘yin tanlash |
| O‘yinning sarlavha ekranidan `Esc` yoki u pauzada bo‘lganda `Q` | Ro‘yxatga qaytish |
| Ro‘yxatda `N` | [agentingiz](32-ai.md) bilan yangi o‘yin boshlash |
| O‘yinda `V` | Uni yonida agent chati bilan ochish va unda jonli ishlashda davom etish |

Agent bilan yaratgan o‘yinlaringiz ham shu yerda paydo bo‘ladi: agentlar panelida _Make something cool > Game_ ni tanlang va bittasini tasvirlang yoki unda ishlashda davom etish uchun Game Vibes da allaqachon bor o‘yinni nomlang. Agent uni `~/Games/vibes` ga nusxa oladi, u yerda uni o‘zgartirish sizniki bo‘ladi va tugagach uni ochadi. O‘sha nusxani o‘zingiz `omarchy games vibes copy <game>` bilan yaratishingiz mumkin.

Boshqa birov ulashgan o‘yin mavzu kabi o‘rnatiladi: _Install > Gaming > Game Vibes_ ni tanlang va uning git manzilini joylashtiring yoki `omarchy games vibes install <git-repo-url>` ni ishga tushiring. _Remove > Gaming_ bittasini yana olib tashlaydi, _Update > Game Vibes Games_ esa yangi versiyalarni olib keladi. O‘yinlar Omarchy bilan keladigan three.js nusxasidan foydalanadi, shuning uchun ular ulanishsiz o‘ynaladi.
