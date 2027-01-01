# Yuqori panel

Ekraningizning yuqori qismidagi tasma yuqori paneldir. U ish maydonlaringizni, soatni hamda ovoz, tarmoq, batareya va qolganlarining holatini ko'rsatadi, va undagi har bir piktogramma o'sha narsalarni o'zgartiradigan panelni ochadi. Bu ish stolining doim ekranda turadigan yagona qismi, shuning uchun o'sha kichkina gliflarning hammasi nima qilishini bilib qo'ygan ma'qul.

Yuqori panel Omarchy qobig'ining bir qismi; shu bitta dastur menyuni, bildirishnomalarni, ovoz balandligi va yorqinlik ochiluvchi oynalarini hamda qulflash ekranini ham chizadi. Shuning uchun u qolgan hamma narsa bilan mukammal uyg'unlashadi va panel yangi dastur ishga tushirilmasdan, bir zumda ochiladi.

## Odatda unda nimalar bo'ladi

Yuqori panelda uchta bo'lim bor:

- **Chap:** Omarchy logotipi (Omarchy menyusini ochadi) va ish maydoni ko'rsatkichlari.
- **Markaz:** holat [ko'rsatkichlari](#indicators), soat, Elsewhen (dunyo soati), ob-havo va Omarchy yangilanish belgisi.
- **O'ng:** tizim paneli (ishlayotgan dasturlarning piktogrammalari), klaviatura tartibi, agentlar, bluetooth, audio, tarmoq, displey va quvvat. Bir nechta odam [kompyuterni baham ko'rganda](49-security.md#sharing-a-computer), oxirida ular orasida almashish uchun piktogramma bo'ladi.

![Yuqori panelning chap qismi: Omarchy logotipi va ish maydoni raqamlari](images/top-bar-left.webp)
![Yuqori panelning markaziy qismi: holat ko'rsatkichlari, soat, dunyo soati va ob-havo](images/top-bar-center.webp)

![Yuqori panelning o'ng qismi: tizim paneli, keyin agentlar, bluetooth, audio, displey, tarmoq va quvvat](images/top-bar-right.webp)

Ularning bir nechtasi faqat aytadigan gapi bo'lgandagina ko'rinadi:

- Klaviatura tartibi faqat birdan ortiq tartib yoki kiritish usulini sozlagan bo'lsangizgina paydo bo'ladi.
- Yangilanish belgisi faqat Omarchy yangilanishi kutilayotgandagina paydo bo'ladi.
- Web-kamerangiz ishlatilayotganda o'ng tomonda kamera vidjeti paydo bo'ladi; uning tasviri uchun gamma, kontrast va to'yinganlik sozlamalari bilan.
- Shure MV7+ vidjeti o'sha mikrofon ulangan vaqtda o'ng tomonda paydo bo'ladi.

## Atrofni bosish

Deyarli har bir vidjet chap, o'ng va o'rta bosishga nimadir qiladi, bir nechtasi aylantirishga ham javob beradi. Odamlar aynan shu qismni o'tkazib yuboradi: yaxshi narsalarning ko'pi o'ng va o'rta tugmalarda yashiringan.

| Vidjet | Chap | O'ng | O'rta / aylantirish |
| --- | --- | --- | --- |
| Menyu | Omarchy menyusi | Yangi terminal | — |
| Ish maydonlari | Shu monitorda o'sha ish maydoniga fokuslash | — | Aylantirish: keyingi/oldingi ish maydoni |
| Soat | Taqvim ochiluvchi oynasi | Yorliq formatini navbat bilan almashtirish | O'rta: vaqt mintaqasi tanlagichi |
| Dunyo soati | Dunyo soati paneli | Yangilash | O'rta: yangilash |
| Ob-havo | Prognoz ochiluvchi oynasi | To'liq ob-havo bildirishnoma sifatida | O'rta: yangilash |
| Audio | Audio paneli | Ovozni o'chirish | O'rta: panel · aylantirish: ovoz balandligi |
| Mikrofon | Mikrofonni o'chirish | — | O'rta: audio paneli · aylantirish: kirish ovoz balandligi |
| Tarmoq | Tarmoq paneli | — | — |
| Bluetooth | Bluetooth paneli | Radioni yoqish/o'chirish | — |
| Displey | Displey paneli | — | Aylantirish: yorqinlik |
| Quvvat | Quvvat paneli | Batareya foizini yoqish/o'chirish | — |
| Media | Ijro/pauza | Muqova rasmi ochiluvchi oynasi | O'rta: keyingi · aylantirish: oldingi/keyingi |
| Agentlar | Agentlar paneli | Agentingizni ishga tushirish | O'rta: foydalanishni yangilash |
| Tizim paneli | Tortmani ochish uchun sichqonchani olib borish | Boshqarish uchun chevronga o'ng bosish | — |
| Omarchy yangilanishi | Yangilanishni ishga tushirish | — | — |

O'sha jadvaldagi hamma narsa ham yuqori panelingizda dastlabki holatda bo'lmaydi. Media vidjeti (hozir nima ijro etilayotgani, aylanib turadigan trek va ijrochi bilan) hamda mikrofon vidjeti — ikkalasi ham o'rnatilgan, lekin odatda o'chirilgan. Xohlasangiz ularni qo'shing; bu [panelni qayta tartiblash](#rearranging-the-bar) bo'limida tasvirlangan.

## Panellar

Yuqori paneldagi piktogrammani bosish panelni ochadi; bu maslahat oynasi emas, slayderlar, ro'yxatlar va klaviatura navigatsiyasi bor haqiqiy ochiluvchi oyna. Har birida klaviatura yorlig'i ham bor, shuning uchun 16 pikselli glifga mo'ljallab o'tirish shart emas:

| Klaviatura yorlig'i | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Tarmoq |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Displey |
| `Super + Ctrl + P` | Quvvat |
| `Super + Ctrl + Alt + D` | Taqvim |
| `Super + Ctrl + Alt + E` | Dunyo soati |
| `Super + Ctrl + X` | Agentlar |
| `Super + Ctrl + 1-9` | O'ng bo'limdagi n-panelini yoqish/o'chirish |

Bluetooth, Audio, Display va Power Omarchy menyusida _Setup > Hardware_ ostida ham bor, Wi-Fi esa _Setup > Network_ ostida; har biri uning piktogrammasi panelda turganicha.

Panellar shunchaki ko'rsatkichlar emas. Ular ishni haqiqatan bajaradigan joy:

- **Audio** da asosiy ovoz balandligi slayderi, chiqish qurilmasi tanlagichi va har bir dastur uchun mikser bor, shuning uchun qolgan hamma narsaga tegmasdan o'sha bitta brauzer yorlig'ining ovozini pasaytirishingiz mumkin.
- **Network** Wi-Fi tarmoqlarni qidiradi, signal kuchini ko'rsatadi, ulanadi va DNS provayderini tanlash imkonini beradi.
- **Bluetooth** qurilmalaringizni ulanish/uzish va batareya darajalari bilan ro'yxat qiladi. Yangisini ulash [ovoz va Bluetooth](#sound-and-bluetooth) bo'limida yoritilgan.
- **Power** batareyangizning quvvati, hajmi va sog'lig'ini hamda oxirgi uyqu qancha batareya ishlatganini ko'rsatadi. U oxirgi 24 soatdagi batareya darajasi va quvvatda bo'lgan vaqt grafigini chizadi (bir soat ustiga olib borsangiz, u nima ishlatganini ko'rasiz), ekran yoniq bo'lgan vaqtingiz bilan birga. U batareyani asrash uchun zaryadlashni ham cheklaydi (sayohat qilganingizda kerak bo'ladigan, bir martalik 100% gacha to'ldirish bilan), va quvvat profillarini almashtiradi (batareya va AC uchun alohida tanlovni eslab qoladi).
- **Display** bir vaqtda bitta displeyni ko'rsatadi: uning yorqinligi, matn o'lchami, masshtabi, aniqlik darajasi va yangilanish tezligi bilan. Birdan ortiq ekran bo'lsa, pastdagi xarita ularning hammasini nisbiy o'lchamlari bilan ko'rsatadi: tartibga solish uchun birini boshqasining yoniga sudrab boring, aylantirish uchun biriga o'ng bosing, yoki butun tartibni Extend va Mirror orasida almashtiring. Batafsil ma'lumot uchun [monitorlar](34-monitors.md) ga qarang.
- **Clock** ISO hafta raqamlari va oylar bo'yicha o'tish bilan oylik to'rni ochadi.
- **World clock** har bir shahar uchun alohida qator saqlaydi: uning ob-havosi va kuni qanday o'tayotgani bilan. Qidiruv vaqt mintaqalarini ham, shaharlarni ham topadi, shuning uchun Fort Lauderdale — Fort Lauderdale, New York emas. Yuqoridagi qatorda noto'g'ri shahar nomi turgan bo'lsa, uni bosing va qayerda ekaningizni ayting. Boshqa vaqt mintaqasidagi joyni tanlasangiz, tizim soati ham o'sha yerga ko'chadi; sayohatda bu qulay. Shahar ustiga sichqonchani olib boring va u yerda kim yashashini aytish uchun odam tugmasini bosing: oddiy ismlar, yoki ularning yuzlarini ham olib kelish uchun `@` GitHub taxalluslari.

Har bir panel sichqoncha kabi klaviaturani ham qabul qiladi: strelkalar harakatlanadi, `Return` faollashtiradi, `Tab` qo'shni panelga o'tadi va `Esc` yopadi.

`Super + Ctrl + 1-9` o'ng bo'limdagi panellarni chapdan o'ngga sanaydi, tizim panelini o'tkazib yuboradi, chunki uning o'z paneli yo'q. Shuning uchun raqam siz ko'rsatadigan piktogrammaga mos keladi.

### Tailscale va Dropbox

Yana ikkita vidjet yuqori panelda faqat mos xizmatni _Install > Service_ dan o'rnatganingizdangina paydo bo'ladi, va ikkalasi ham holatni xabar qilishdan ko'proq ish qiladi. Xizmatlarning o'zi uchun [tijorat dasturlari va xizmatlari](22-commercial-apps-services.md) ga qarang.

**Tailscale** paneli tailnet ingizni (Tailscale mashinalaringizdan yasaydigan xususiy tarmoq) ulaydi va uzadi, hisoblar orasida almashadi va exit node ni tanlaydi; bu internet trafikingiz chiqib ketadigan mashina (o'z mashinalaringiz ham, Mullvad hududlari ham o'sha ro'yxatda ko'rinadi).

U mashinalaringizni ham ko'rib chiqadi. Bittasi tanlanganda, `s` unga Taildrop, ya'ni Tailscale ning fayl uzatishi orqali fayllar yuboradi; bu faylni telefoningizga yoki boshqa noutbukka ko'chirishning eng tez yo'li. `c` mashinaning IP sini, `n` uning nomini va `d` uning to'liq DNS nomini nusxalaydi. Xohlasangiz bosishingiz uchun har bir mashina qatorida yuborish tugmasi ham bor. Terminaldan xuddi shu narsa `omarchy tailscale send <machine> [file...]` dir. Batafsil ma'lumot uchun [tarmoq](36-networking.md) ga qarang.

**Dropbox** paneli tizimga kirishni boshqaradi, qancha xotiradan foydalanganingizni ko'rsatadi va yaqinda sinxronlangan fayllarni ro'yxat qiladi.

Ikkala xizmatdan birini olib tashlash uning vidjetini yuqori paneldan ham olib tashlaydi.

## Ovoz va Bluetooth

Nima eshitishingiz va sizni nima eshitishi haqidagi hamma narsani ikkita panel qamrab oladi: `Super + Ctrl + A` da Audio va `Super + Ctrl + B` da Bluetooth. Ikkalasi ham yuqori paneldagi piktogrammalaridan ochiladi.

### Bluetooth quloqchinlar, karnaylar, sichqonchalar va klaviaturalarni ulash

1. Qurilmani ulash rejimiga o'tkazing. Bu odatda uning quvvat yoki Bluetooth tugmasini chiroq miltillaguncha uzoq bosib turishdir.
2. `Super + Ctrl + B` bilan Bluetooth panelini oching. U ochilishi bilanoq qidiradi. Bluetooth o'chirilgan bo'lsa, avval panelda uni yoqing.
3. Qurilmani _AVAILABLE_ ostida toping va _Pair_ ni bosing.

Bo'ldi. Qurilma _CONNECTED_ ga ko'tariladi, va shundan keyin yaqin atrofda yoqilganda o'zi qayta ulanadi. U uzoqda bo'lganda panelda _PAIRED_ ostida turadi; u yerda uni qo'lda _Connect_ qilishingiz, _Disconnect_ qilishingiz yoki boshidan boshlash uchun _Forget_ qilishingiz mumkin.

Quloqchinlar ulangandan keyin ham ovoz noutbukdan chiqaversa, Audio panelida ularni chiqish sifatida tanlang.

### Ovoz qayerdan chiqishi va qayerga kirishini tanlash

Audio panelida uchta qism bor:

- _OUTPUT_ da ovoz balandligi va ovoz borishi mumkin bo'lgan har bir joy bor: noutbuk karnaylari, quloqchinlar, HDMI orqali monitor, Bluetooth karnay. Hammasini o'sha yerga yuborish uchun bittasini bosing, allaqachon ijro etilayotgani ham shu jumladan. Shovqinni bekor qiladigan AirPods bu yerda batareyasini va uchta tinglash rejimini ham ko'rsatadi: _Noiseless_ dunyoni to'sadi, _Adaptive_ unga moslashadi va _Transparent_ uni ichkariga kiritadi.
- _INPUT_ mikrofonlar uchun xuddi shuni qiladi.
- _SOURCES_ hozir ovoz chiqarayotgan har bir dasturini o'z ovoz balandligi bilan ro'yxat qiladi, shuning uchun qolganlariga tegmasdan bitta brauzer yorlig'i yoki o'yinning ovozini pasaytirishingiz mumkin. U faqat nimadir ijro etilayotgandagina ko'rinadi.

Klaviaturada ovoz balandligi va ovozni o'chirish tugmalari kutilganini qiladi, va ovoz balandligini oshirish yoki pasaytirish bilan `Alt` yanada nozik qadamlar bilan harakatlanadi. `Shift + Mute` keyingi chiqishga sakraydi; bu karnaylar va quloqchinlar orasida almashishning tez yo'li. Mikrofonni o'chirish tugmasi mikrofonni o'chiradi.

### Terminaldan

| Buyruq | Nima qiladi |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth yoqilganmi va nima ulangan |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radiosi, qayta yuklashlardan keyin ham eslab qolinadi |
| `omarchy bluetooth scan` | Yaqin atrofdagi qurilmalarni qidirish |
| `omarchy bluetooth pair "AirPods Pro"` | Qurilmani nomi yoki manzili bo'yicha ulash, ishonish va bog'lash |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Panel tugmalari bilan bir xil |
| `omarchy audio output switch` | Keyingi chiqishga sakrash |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Ovoz balandligi, yoki nozik qadamlar uchun `+1` va `-1` |
| `omarchy audio input mute` | Mikrofonni o'chirish yoki yoqish |

Ovoz yoki Bluetooth butunlay ishlamay qolsa, [muammolarni bartaraf etish](50-troubleshooting.md) ga qarang.

## Ko'rsatkichlar

Markazdagi kichkina to'plam ko'rsatkichlar vidjetidir. Bular siz yoqqan rejimlar uchun holat gliflari: bezovta qilmaslik, tungi chiroq, navbatga qo'yilgan [eslatma](13-reminders.md), faol ekran yozuvi va uyg'oq turish, shuningdek, parolsiz sudo yoki [parolsiz kirish](49-security.md#passwordless-login) yoqilganda, ko'pchilik mavzularda qizil rangda yonadigan ogohlantirishlar. Ular rejim faol bo'lganda yonadi, aks holda xalaqit bermaydi. Sichqonchani ularning yoniga, faol bo'lmaganlari o'tiradigan joyga olib boring; o'shanda ular xira yonib ko'rinadi, shuning uchun klaviatura yorlig'ini bilmasdan ham yoqish uchun bittasini bosishingiz mumkin. Faol bo'lganini bosish uni qayta o'chiradi. Yana bittasi faqat holat uchun: kimdir gliff orqali shu mashinaga ulangan vaqtda masofaviy sessiya qizil yonadi. Rejimlarning o'zi [almashtirgichlar](16-toggles-idle-screensaver.md) da yoritilgan.

[Omarchy Dictation](15-text-extraction-dictation.md) tinglayotgan vaqtda panelda mikrofon paydo bo'ladi. Yozishni to'xtatish va matnni joylashtirish uchun uni bosing.

Ular doim ko'rinib turishini xohlasangiz, [konfiguratsiya fayli](#the-config-file) dagi `omarchy.indicators` yozuvida `alwaysShow` ni `true` qilib qo'ying. Va faqat ba'zilari sizga muhim bo'lsa, xohlaganlaringizni `items` da sanang: `["Dnd", "Reminder", "NightLight"]`. Ko'rsatkichlar vidjetidan bir nechta bo'lishi mumkin, shuning uchun turli bo'limlar turli to'plamlarni ko'rsatishi mumkin.

## Panelni qayta tartiblash

Narsalarni ko'chirish uchun konfiguratsiya faylini ochish shart emas. Buni sichqoncha bilan qilasiz:

- **Panelni ko'chirish.** Panelning markaz atrofidagi bo'sh joyidan ushlang va uni boshqa ekran chetiga sudrab boring; panel o'sha yerga ko'chadi. Chap, o'ng, yuqori yoki past — hammasi ishlaydi, va har bir vidjet moslashadi (vertikal panellar ixcham, faqat piktogrammali shakllarga qaytadi). Bosib ushlab turish ham xuddi shu sudrashni boshlaydi.
- **Uning fonini o'zgartirish.** Xuddi shu bo'sh joyga ikki marta chap bosing; panel foni shaffofdan oynasimon va xira holatga navbat bilan o'tadi.
- **Vidjetni ko'chirish.** Har qanday vidjetni qayta tartiblash uchun yoki boshqa bo'limga tashlash uchun sudrab boring. Boshqa vidjetlar u tushadigan joyga joy ochish uchun ikki tomonga siljiydi.

Panelning o'rtasi — quti: undagi hamma narsa bitta guruh sifatida markazda qoladi, uning ikki tomonidagi vidjetlar uning chetlariga osilib turadi. Vidjetni sudrayotganingizda quti kontur sifatida ko'rinadi, yoki bo'sh bo'lsa panel bo'ylab chiziq sifatida; uni uning ichiga yoki yoniga tashlashingiz mumkin. Tashlash qutiga tushadigan bo'lsa, quti vidjetni qabul qilish uchun kattalashadi.

Yoningizda bo'lishini xohlagan, lekin doim ko'rinib turishini istamagan vidjet tizim panelining tortmasiga kirishi mumkin: uni tizim paneliga sudrab boring, tortma uni qabul qilish uchun ochiladi. U dastur piktogrammalaridan keyin o'sha yerda o'tiradi, tortma qachon ko'rinsa o'shanda ko'rinadi, va paneli ochiq turganda tortmasini ochiq ushlab turadi. Uni panelga qaytarish uchun tortmadan panelga sudrab chiqaring.

Buning o'rniga menyudan tanlashni ma'qul ko'rsangiz, _Appearance > Menu Bar_ da joylashuv bor, va _Background_ panel qanday chizilishini tanlaydi: _Opaque_, _Glassy_ (shaffof, orqasidagi narsa xiralashgan) yoki _Clear_.

Xuddi shu narsalarning buyruqlari ham bor; [dotfiles](44-dotfiles.md) tartibi uchun aynan shular kerak:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Vidjetni butunlay qo'shish yoki olib tashlash uchun plugin buyruqlaridan foydalaning. `omarchy plugin list` qobiq biladigan har bir vidjetni uning id si bilan chop etadi, keyin esa:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Vazifalar paneli yoki menyu paneli

Yana uchta vidjet o'rnatilgan va odatda o'chirilgan; ular panelni siz kelgan kompyuterdagi panel kabi ishlashi uchun. Ular yuqori yoki past bo'ylab joylashgan panelda ko'rinadi.

| Vidjet | Nima bu | Uni yoqish |
| --- | --- | --- |
| Oyna ro'yxati | Ish maydonidagi oynalar piktogramma va sarlavha bo'yicha. Bittasini fokuslash uchun, yoki o'zingiz turganini kichraytirish uchun bosing; o'rta bosish uni yopadi | `omarchy plugin enable omarchy.window-list` |
| Menyu paneli | Siz turgan dastur va uning oynalari uchun menyular, va Omarchy menyusi panelda bo'lmaganda tizim uchun bittasi | `omarchy plugin enable omarchy.menu-bar` |
| Ekran sarlavhasi | Omarchy versiyasi va bo'sh xotira | `omarchy plugin enable omarchy.screen-title` |

Oyna ro'yxati va menyu paneli kichraytirilgan oynalarni ham qaytarib olib keladi. Ikkalasi ham bo'lmasa, o'chirilgan dock oyna kichraytirilgan vaqtda chiqib keladi.

Omarchy menyusi logotipi yonida Start kabi so'z olib yurishi mumkin:

```bash
omarchy bar set omarchy.menu label Start
```

Menyu ekran o'rtasida ochiladi. Buning o'rniga, start menyusi qilganidek, uning tugmasiga yopishgan holda ochilishi uchun:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Panelni yashirish

`Super + Shift + Space` panelni o'chiradi va qayta yoqadi. Panellar va klaviatura yorliqlari ishlashda davom etadi, siz shunchaki piksellarni qaytarib olasiz. U menyuda _Appearance > Menu Bar > Hide_ ostida ham bor.

## Konfiguratsiya fayli

Bularning hammasi `~/.config/omarchy/shell.json` da, `bar` kaliti ostida saqlanadi. Mana qisqartirilgan versiya:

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

Har bir vidjet beshta tartib massividan biridagi bitta yozuv, va uning sozlamalari o'sha yozuvning o'zida joylashgan. Alohida sozlamalar fayli ham, `config` pastki obyekti ham yo'q. Soatning `format`, `formatAlt` (o'ng bosish nimaga navbat bilan o'tishi) va `verticalFormat` i — hammasi aynan `{ "id": "omarchy.clock" }` ning o'zida turadi.

`center` panel o'rtasidagi quti: undagi hamma narsa bitta guruh sifatida ekran markazida turadi. `centerBegin` va `centerEnd` qutining ikki tomoniga osilib turadi; ob-havo va yangilanish belgisi kelib-ketib turganda ham soat aynan markazda qolishi shu tufayli. `center` ga bir nechta vidjet qo'ysangiz, ular birga markazlashadi; uni bo'sh qoldirsangiz, `centerBegin` va `centerEnd` panel o'rtasida uchrashadi.

Ichga singdirishga arziydigan bitta qoida: **o'z `shell.json` ingiz bo'lishi bilanoq, ahamiyatlisi o'sha**. Hali hech narsani moslashtirmagan ekansiz, qobiq Omarchy ning standart faylini o'qiydi. Vidjetni sudragan, `omarchy bar` ni ishga tushirgan yoki faylni o'zingiz tahrirlagan zahotingiz, u sizniki bo'ladi. Omarchy standartlarini faylingizga aralashtirmaydi, shuning uchun kelajakdagi Omarchy nashrlaridagi yangi standart vidjetlar panelingizda avtomatik paydo bo'lmaydi. Toza holatdan boshlashni xohlaganingizda `omarchy bar defaults` yetkazib berilgan tartibni qaytaradi.

Xuddi shu fayl `bar` kalitidan tashqarida, yuqori darajada bo'sh turish vaqtlaringizni ham saqlaydi. [bo'sh turish](16-toggles-idle-screensaver.md#idle) ga qarang.
