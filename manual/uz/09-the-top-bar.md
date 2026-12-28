# Yuqori panel

Ekraningizning yuqori qismidagi chiziq — bu yuqori panel. U ish joylaringizni, soatni hamda ovoz, tarmoq, batareya va qolgan narsalar holatini ko'rsatadi, undagi har bir belgi esa o'sha narsalarni o'zgartiradigan panelni ochadi. Bu — ish stolining doim ekranda turadigan yagona qismi, shuning uchun o'sha kichkina belgilar nima qilishini bilib qo'ygan yaxshi.

Yuqori panel Omarchy shell tarkibiga kiradi — menyuni, bildirishnomalarni, ovoz va yorqinlik qalqib chiquvchi oynalarini hamda qulflash ekranini ham chizadigan o'sha bitta dastur. Shuning uchun u qolgan hamma narsa bilan mukammal moslashadi va shuning uchun panel yangi ilovani ishga tushirmasdan, darhol ochiladi.

## Standart holatda unda nimalar bor

Yuqori panel uchta bo'limdan iborat:

- **Chap:** Omarchy logotipi (Omarchy menyusini ochadi) va ish joylari indikatorlari.
- **Markaz:** holat [indikatorlari](#indicators), soat, Elsewhen (dunyo soati), ob-havo va Omarchy yangilanishi belgisi.
- **O'ng:** tizim treyi (ishlab turgan ilovalardan belgilar), klaviatura tartibi, agentlar, bluetooth, audio, tarmoq, displey va quvvat.

![Yuqori panelning chap qismi: Omarchy logotipi va ish joylari raqamlari](images/top-bar-left.webp)
![Yuqori panelning markazi: holat indikatorlari, soat, dunyo soati va ob-havo](images/top-bar-center.webp)

![Yuqori panelning o'ng qismi: trey, keyin agentlar, bluetooth, audio, displey, tarmoq va quvvat](images/top-bar-right.webp)

Ulardan ba'zilari faqat aytadigan gapi bo'lganda chiqadi:

- Klaviatura tartibi faqat bittadan ortiq tartib yoki kiritish usulini sozlagan bo'lsangiz chiqadi.
- Yangilanish belgisi faqat Omarchy yangilanishi kutib turganda chiqadi.
- Veb-kamerangiz ishlatilayotganda o'ng tomonda kamera vidjeti chiqadi, uning tasviri uchun gamma, kontrast va to'yinganlik bilan.
- Shure MV7+ vidjeti o'sha mikrofon ulangan paytda o'ng tomonda chiqadi.

## Sichqoncha bilan bosish

Deyarli har bir vidjet chap, o'ng va o'rta bosishga nimadir qiladi, bir nechtasi aylantirishga ham javob beradi. Odamlar aynan shu qismni o'tkazib yuboradi: yaxshi narsalarning ko'pi o'ng va o'rta tugmalarda yashiringan.

| Vidjet | Chap | O'ng | O'rta / aylantirish |
| --- | --- | --- | --- |
| Menyu | Omarchy menyusi | Yangi terminal | — |
| Ish joylari | Shu monitorda o'sha ish joyiga diqqatni o'tkazish | — | Aylantirish: keyingi/oldingi ish joyi |
| Soat | Kalendar qalqib chiquvchi oynasi | Yorliq formatini almashtirish | O'rta: vaqt mintaqasini tanlash |
| Dunyo soati | Dunyo soati paneli | Yangilash | O'rta: yangilash |
| Ob-havo | Prognoz qalqib chiquvchi oynasi | To'liq ob-havo bildirishnoma sifatida | O'rta: yangilash |
| Audio | Audio paneli | Ovozni o'chirish | O'rta: panel · aylantirish: ovoz balandligi |
| Mikrofon | Mikrofonni o'chirish | — | O'rta: audio paneli · aylantirish: kirish ovozi |
| Tarmoq | Tarmoq paneli | — | — |
| Bluetooth | Bluetooth paneli | Radioni yoqib-o'chirish | — |
| Displey | Displey paneli | — | Aylantirish: yorqinlik |
| Quvvat | Quvvat paneli | Batareya foizini yoqib-o'chirish | — |
| Media | Ijro/pauza | Muqova rasmi qalqib chiquvchi oynasi | O'rta: keyingi · aylantirish: oldingi/keyingi |
| Agentlar | Agentlar paneli | Agentingizni ishga tushirish | O'rta: foydalanishni yangilash |
| Trey | Tortmani ko'rsatish uchun ustiga olib borish | Boshqarish uchun shevronni o'ng bosish | — |
| Omarchy yangilanishi | Yangilanishni ishga tushirish | — | — |

O'sha jadvaldagi hamma narsa ham yuqori panelingizda dastlabki holatda bo'lavermaydi. Media vidjeti (hozir nima ijro etilayotgani, aylanib turadigan trek va ijrochi bilan) va mikrofon vidjeti — ikkalasi ham ichiga o'rnatilgan, lekin standart holatda o'chirilgan. Xohlasangiz ularni qo'shing, [panel tartibini o'zgartirish](#rearranging-the-bar) ostida tasvirlanganidek.

## Panellar

Yuqori paneldagi belgini bosish panelni ochadi — bu maslahat o'rniga slayderlari, ro'yxatlari va klaviatura navigatsiyasi bor to'laqonli qalqib chiquvchi oyna. Har birida tugmalar birikmasi ham bor, shunda 16 pikselli belgini nishanlab o'tirishingizga hech qachon to'g'ri kelmaydi:

| Tugmalar birikmasi | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Tarmoq |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Displey |
| `Super + Ctrl + P` | Quvvat |
| `Super + Ctrl + Alt + D` | Kalendar |
| `Super + Ctrl + Alt + E` | Dunyo soati |
| `Super + Ctrl + X` | Agentlar |
| `Super + Ctrl + 1-9` | O'ng bo'limdagi n-panelni yoqib-o'chirish |

Bluetooth, Audio, Display va Power Omarchy menyusida _Setup > Hardware_ ostida ham bor, Wi-Fi esa _Setup > Network_ ostida, har biri uning belgisi panelda turgan vaqtgacha.

Panellar shunchaki ko'rsatkichlar emas. Siz aynan ularda ishni bajarasiz:

- **Audio** da asosiy ovoz balandligi slayderi, chiqish qurilmasini tanlash va har bir ilova uchun mikser bor, shunda qolgan hammasiga tegmasdan o'sha bitta brauzer yorlig'ining ovozini pasaytirishingiz mumkin.
- **Network** Wi-Fi ni qidiradi, signal kuchini ko'rsatadi, ulanadi va DNS provayderini tanlash imkonini beradi.
- **Bluetooth** qurilmalaringizni ulanish/uzish va batareya darajalari bilan ro'yxatlaydi. Yangisini juftlash [ovoz va Bluetooth](#sound-and-bluetooth) ostida yoritilgan.
- **Power** batareyangiz zaryadini, hajmini va sog'lig'ini hamda oxirgi uyqu qancha batareya ishlatganini ko'rsatadi. U oxirgi 24 soatdagi batareya darajasi va quvvatda bo'lgan vaqt grafigini ekran yoqilgan vaqtingiz yonida chizadi (soat ustiga olib borsangiz, u nima ishlatganini ko'rasiz). U batareyani ayash uchun zaryadlashni ham cheklaydi (sayohat qilganingizda uchun bir martalik 100% gacha to'ldirish bilan) va quvvat profillarini almashtiradi (batareya va AC uchun alohida tanlovni eslab qoladi).
- **Display** bitta displeyni bir vaqtda, uning yorqinligi, matn o'lchami, masshtabi, o'lchamlari va yangilanish chastotasi bilan ko'rsatadi. Bittadan ortiq ekran bo'lsa, pastdagi xarita ularning hammasini nisbiy o'lchamlari bilan ko'rsatadi: tartibga solish uchun birini boshqasining yoniga sudrab olib boring, aylantirish uchun birini o'ng bosing yoki butun tartibni Extend va Mirror o'rtasida almashtiring. Batafsil uchun [monitorlar](34-monitors.md) ga qarang.
- **Clock** ISO hafta raqamlari va oy bo'ylab qadam tashlash bilan oylik panjarani ochadi.
- **World clock** har bir shahar uchun uning ob-havosi va kuni qanday o'tayotgani bilan bitta qator saqlaydi. Qidiruv vaqt mintaqalarini ham, shaharchalarni ham topadi, shuning uchun Fort Lauderdale — Fort Lauderdale, New York emas. Yuqoridagi qator noto'g'ri shaharni nomlasa, uni bosing va qayerda ekaningizni ayting. Boshqa vaqt mintaqasidagi joyni tanlang va tizim soati ham o'sha yerga ko'chadi, bu sayohat qilganda qo'l keladi. Shahar ustiga olib boring va u yerda kim yashashini aytish uchun odam tugmasini bosing: oddiy ismlar yoki ularning yuzlarini ham olib kelish uchun `@` GitHub handle lari.

Har bir panel sichqonchani ham, klaviaturani ham qabul qiladi: strelkalar harakatlanadi, `Return` faollashtiradi, `Tab` qo'shni panelga qadam tashlaydi va `Esc` yopadi.

`Super + Ctrl + 1-9` o'ng bo'limdagi panellarni chapdan o'ngga sanaydi, trey o'z paneliga ega bo'lmagani uchun uni o'tkazib yuboradi. Shunda raqam siz ko'rsatadigan belgiga mos keladi.

### Tailscale va Dropbox

Ikkita yana vidjet yuqori panelda faqat mos xizmatni _Install > Service_ dan o'rnatganingizdan keyingina chiqadi va ikkalasi ham holatni xabar qilishdan ko'proq ish qiladi. Xizmatlarning o'zi uchun [tijorat ilovalari va xizmatlari](22-commercial-apps-services.md) ga qarang.

**Tailscale** paneli tailnet ingizga (Tailscale mashinalaringizdan yasaydigan shaxsiy tarmoq) ulaydi va undan uzadi, hisoblar o'rtasida almashadi va chiqish tugunini — internet trafigingiz chiqib ketadigan mashinani tanlaydi (o'z mashinalaringiz ham, Mullvad mintaqalari ham o'sha ro'yxatda chiqadi).

U mashinalaringizni ham ko'rib chiqadi. Bittasi tanlanganda, `s` unga Taildrop — Tailscale ning fayl uzatishi orqali fayllar yuboradi, bu faylni telefoningizga yoki boshqa noutbukka ko'chirishning eng tez yo'li. `c` mashinaning IP sini, `n` uning nomini va `d` uning to'liq DNS nomini nusxalaydi. Har bir mashina qatorida yuborish tugmasi ham bor, agar bosishni afzal ko'rsangiz. Terminaldan xuddi shu narsa `omarchy tailscale send <machine> [file...]`. Batafsil uchun [tarmoq](36-networking.md) ga qarang.

**Dropbox** paneli tizimga kirishni boshqaradi, qancha saqlash joyi ishlatganingizni ko'rsatadi va yaqinda sinxronlangan fayllarni ro'yxatlaydi.

Ikkala xizmatdan birini olib tashlash uning vidjetini yuqori paneldan ham olib tashlaydi.

## Ovoz va Bluetooth

Ikkita panel eshitadiganingiz va sizni eshitadigan narsa haqidagi hamma narsani qamrab oladi: Audio `Super + Ctrl + A` da va Bluetooth `Super + Ctrl + B` da. Ikkalasi ham yuqori paneldagi belgilaridan ochiladi.

### Bluetooth quloqchinlari, karnaylari, sichqonchalari va klaviaturalarini ulash

1. Qurilmani juftlash rejimiga qo'ying. Bu odatda chiroq miltillaguncha uning quvvat yoki Bluetooth tugmasini uzoq bosib turish.
2. Bluetooth panelini `Super + Ctrl + B` bilan oching. U ochilishi bilan qidiradi. Bluetooth o'chirilgan bo'lsa, avval panelda uni yoqing.
3. Qurilmani _MAVJUD_ ostida toping va _Juftlash_ ni bosing.

Bo'ldi. Qurilma _ULANGAN_ ga ko'tariladi va shundan keyin yaqinda yoqilganda o'zi qayta ulanadi. U uzoqda bo'lgan paytda panelda _JUFTLANGAN_ ostida qoladi, u yerda uni qo'lda _Ulash_, _Uzish_ yoki boshidan boshlash uchun _Unutish_ mumkin.

Quloqchinlar ulangandan keyin ham ovoz noutbukdan chiqaversa, ularni Audio panelida chiqish sifatida tanlang.

### Ovoz qayerdan chiqishi va qayerga kirishini tanlash

Audio paneli uch qismdan iborat:

- _CHIQISH_ da ovoz balandligi va ovoz borishi mumkin bo'lgan har bir joy bor: noutbuk karnaylari, quloqchinlar, HDMI orqali monitor, Bluetooth karnayi. Hammasini o'sha yerga, allaqachon ijro etilayotganini ham qo'shib yuborish uchun bittasini bosing. Shovqinni bekor qiladigan AirPods bu yerda batareyasini va uchta tinglash rejimini ham ko'rsatadi: _Shovqinsiz_ dunyoni to'sadi, _Moslashuvchan_ unga moslashadi va _Shaffof_ uni ichkariga kiritadi.
- _KIRISH_ mikrofonlar uchun xuddi shuni qiladi.
- _MANBALAR_ hozir ovoz chiqarayotgan har bir ilovani o'z ovozi bilan ro'yxatlaydi, shunda qolganiga tegmasdan bitta brauzer yorlig'i yoki o'yinning ovozini pasaytirishingiz mumkin. U faqat nimadir ijro etilayotganda chiqadi.

Klaviaturada ovoz balandligi va ovozni o'chirish tugmalari siz kutgandek ishlaydi va ovoz balandligi yuqoriga yoki pastga bilan `Alt` nozikroq qadamlar bilan harakatlanadi. `Shift + Mute` keyingi chiqishga sakraydi, bu karnaylar va quloqchinlar o'rtasida almashishning tez yo'li. Mikrofonni o'chirish tugmasi mikrofonni o'chiradi.

### Terminaldan

| Buyruq | Nima qiladi |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth yoqilganmi va nima ulangan |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radiosi, qayta yuklashlardan keyin ham eslab qolinadi |
| `omarchy bluetooth scan` | Yaqin atrofdagi qurilmalarni qidirish |
| `omarchy bluetooth pair "AirPods Pro"` | Qurilmani nomi yoki manzili bo'yicha juftlash, ishonish va ulash |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Panel tugmalari bilan bir xil |
| `omarchy audio output switch` | Keyingi chiqishga sakrash |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Ovoz balandligi, yoki nozik qadamlar uchun `+1` va `-1` |
| `omarchy audio input mute` | Mikrofonni o'chirish yoki yoqish |

Ovoz yoki Bluetooth butunlay ishlamay qolsa, [muammolarni bartaraf etish](50-troubleshooting.md) ga qarang.

## Indikatorlar

Markazdagi kichkina to'plam — indikatorlar vidjeti. Bular siz yoqqan rejimlar uchun holat belgilari: bezovta qilmang, tungi yorug'lik, navbatdagi [eslatma](13-reminders.md), faol ekran yozuvi va uyg'oq qolish, shuningdek parolsiz sudo yoki [parolsiz kirish](49-security.md#passwordless-login) yoqilgan paytdagi qizil ogohlantirishlar. Rejim faol bo'lganda ular yonadi, aks holda yo'ldan chetda turadi. Ularning yoniga, faol bo'lmaganlari o'tiradigan joyga olib boring, shunda ular xira bo'lib chiqadi, shunda tugmalar birikmasini bilmasdan uni yoqish uchun bittasini bosishingiz mumkin. Faolini bosish uni qayta o'chiradi. Yana bittasi faqat holat uchun: kimdir gliff orqali shu mashinaga ulangan paytda masofaviy sessiya qizil yonadi. Rejimlarning o'zi [almashtirgichlar](16-toggles-idle-screensaver.md) da yoritilgan.

[Omarchy Dictation](15-text-extraction-dictation.md) tinglayotgan paytda panelda mikrofon chiqadi. Yozuvni to'xtatish va matnni joylashtirish uchun uni bosing.

Agar ular doim ko'rinib turishini afzal ko'rsangiz, [konfiguratsiya fayli](#the-config-file) dagi `omarchy.indicators` yozuvida `alwaysShow` ni `true` ga o'rnating. Va agar faqat ba'zilari sizga muhim bo'lsa, xohlaganlaringizni `items` da ro'yxatlang: `["Dnd", "Reminder", "NightLight"]`. Bittadan ortiq indikatorlar vidjetiga ega bo'lishingiz mumkin, shunda turli bo'limlar turli to'plamlarni ko'rsatishi mumkin.

## Panel tartibini o'zgartirish

Narsalarni ko'chirish uchun konfiguratsiya faylini ochishingiz shart emas. Buni sichqoncha bilan qilasiz:

- **Panelni ko'chirish.** Panelning markaz atrofidagi bo'sh joyidan ushlang va uni boshqa ekran chetiga sudrab olib boring, panel o'sha yerga ko'chadi. Chap, o'ng, yuqori yoki past — hammasi ishlaydi va har bir vidjet moslashadi (vertikal panellar ixcham faqat-belgi shakllariga qaytadi). Bosib ushlab turish ham o'sha sudrashni boshlaydi.
- **Uning fonini o'zgartirish.** Panel fonini tiniqdan shishasimonga, undan shaffofmasga almashtirish uchun o'sha bo'sh joyni chap bilan ikki marta bosing.
- **Vidjetni ko'chirish.** Tartibini o'zgartirish yoki uni boshqa bo'limga tashlash uchun istalgan vidjetni sudrab olib boring. Qolgan vidjetlar u qo'nadigan joyda joy ochish uchun ikki tomonga suriladi.

Panelning o'rtasi — quti: undagi narsa bitta guruh sifatida markazda qoladi, uning ikki tomonidagi vidjetlar esa uning chetlariga osilib turadi. Vidjetni sudraganingizda quti kontur sifatida, bo'sh bo'lganda esa panel bo'ylab chiziq sifatida ko'rinadi va siz uning ichiga yoki yoniga tashlashingiz mumkin. Tashlash qutiga tushadigan bo'lsa, quti vidjetni qabul qilish uchun o'sadi.

Atrofda bo'lishini xohlagan, lekin doim ko'rinib turishini xohlamagan vidjet treyning tortmasiga kirishi mumkin: uni trey ustiga sudrab olib boring, tortma uni qabul qilish uchun ochiladi. U ilova belgilaridan keyin o'sha yerda o'tiradi, tortma chiqqan har safar chiqadi va paneli ochiq paytda tortmasini ochiq tutadi. Uni panelga qaytarish uchun tortmadan panelga sudrab chiqaring.

Agar menyudan tanlashni afzal ko'rsangiz, _Appearance > Menu Bar_ da pozitsiya bor, _Background_ esa panel qanday chizilishini tanlaydi: _Opaque_, _Glassy_ (shaffof, orqasidagi narsa xiralashgan) yoki _Clear_.

Xuddi shu narsalarda buyruqlar ham bor, bu [dotfiles](44-dotfiles.md) sozlamasi uchun xohlaydiganingiz:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Vidjetni butunlay qo'shish yoki olib tashlash uchun plagin buyruqlaridan foydalaning. `omarchy plugin list` shell biladigan har bir vidjetni uning id si bilan chop etadi, keyin:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Vazifalar paneli yoki menyu paneli

Yana uchta vidjet ichiga o'rnatilgan va standart holatda o'chirilgan, siz kelgan kompyuterdagidek ishlaydigan panel uchun. Ular yuqori yoki pastdagi panelda chiqadi.

| Vidjet | Nima u | Uni yoqish |
| --- | --- | --- |
| Oynalar ro'yxati | Ish joyining oynalari belgi va sarlavha bo'yicha. Diqqatni o'tkazish uchun bittasini bosing, yoki o'zingiz turganini kichraytirish uchun; o'rta bosish uni yopadi | `omarchy plugin enable omarchy.window-list` |
| Menyu paneli | Siz turgan ilova va uning oynalari uchun menyular, Omarchy menyusi panelda bo'lmaganda tizim uchun bittasi | `omarchy plugin enable omarchy.menu-bar` |
| Ekran sarlavhasi | Omarchy versiyasi va bo'sh xotira | `omarchy plugin enable omarchy.screen-title` |

Oynalar ro'yxati va menyu paneli kichraytirilgan oynalarni ham qaytarib olib keladi. Ikkalasisiz ham, o'chirilgan dok oyna kichraytirilgan paytda chiqadi.

Omarchy menyusi o'z logotipi yonida Start kabi so'z olib yurishi mumkin:

```bash
omarchy bar set omarchy.menu label Start
```

## Panelni yashirish

`Super + Shift + Space` panelni o'chiradi va qayta yoqadi. Panellar va tugmalar birikmalari ishlashda davom etadi, siz shunchaki piksellarni qaytarib olasiz. U menyuda _Appearance > Menu Bar > Hide_ ostida ham bor.

## Konfiguratsiya fayli

Bularning hammasi `~/.config/omarchy/shell.json` da, `bar` kaliti ostida saqlanadi. Mana qisqartirilgan versiyasi:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Har bir vidjet beshta tartib massivlaridan biridagi bitta yozuv va uning sozlamalari o'sha yozuvning o'zida o'tiradi. Alohida sozlamalar fayli ham, `config` sub-ob'ekti ham yo'q. Soatning `format`, `formatAlt` (o'ng bosish nimaga almashtirishi) va `verticalFormat` — hammasi aynan o'sha yerda, `{ "id": "omarchy.clock" }` da yashaydi.

`center` — panel o'rtasidagi quti: undagi hamma narsa bitta guruh sifatida ekranda markazlashtiriladi. `centerBegin` va `centerEnd` qutining ikki tomoniga osilib turadi, shuning uchun ob-havo va yangilanish belgisi kelib-ketib turganda ham soat aniq markazda qoladi. `center` ga bittadan ortiq vidjet qo'ying va ular birga markazlashtiriladi; uni bo'sh qoldiring va `centerBegin` bilan `centerEnd` panel o'rtasida uchrashadi.

Ichga singdirishga arziydigan bitta qoida: **o'zingizning `shell.json` ingiz bo'lishi bilan, hisobga olinadigani — o'sha**. Biror narsani moslashtirmaguningizcha, shell Omarchy ning standart faylini o'qiydi. Vidjetni sudragan, `omarchy bar` ni ishga tushirgan yoki faylni o'zingiz tahrirlagan oningizda, u sizniki bo'ladi. Omarchy o'z standartlarini faylingizga aralashtirmaydi, shuning uchun kelajakdagi Omarchy relizlaridagi yangi standart vidjetlar panelingizda avtomatik chiqmaydi. Toza holat xohlagan har safaringizda `omarchy bar defaults` yetkazilgan tartibni qaytaradi.

Xuddi shu fayl yuqori darajada, `bar` kalitidan tashqarida, bekor turish vaqtlaringizni ham saqlaydi. [bekor turish](16-toggles-idle-screensaver.md#idle) ga qarang.
