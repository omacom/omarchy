# Yuqori panel

Ekraningizning yuqori qismi bo'ylab cho'zilgan chiziq — yuqori paneldir. Unda ish joylaringiz, soat hamda ovoz, tarmoq, batareya va qolgan narsalarning holati ko'rsatiladi, undagi har bir belgi esa o'sha narsalarni o'zgartiradigan panelni ochadi. Bu ish stolining doim ekranda qoladigan yagona qismi, shuning uchun o'sha kichkina piktogrammalarning har biri nima qilishini bilib olishga arziydi.

Yuqori panel Omarchy shell tarkibiga kiradi — bu bitta dastur menyuni, bildirishnomalarni, ovoz balandligi va yorqinlik qalqib chiquvchi oynalarini hamda qulflash ekranini ham chizadi. Shuning uchun u qolgan hamma narsa bilan mukammal uyg'unlashadi va panel yangi ilovani ishga tushirishni kutmasdan bir zumda ochiladi.

## Odatiy holatda unda nimalar bor

Yuqori panel uchta bo'limdan iborat:

- **Chap:** Omarchy logotipi (Omarchy menyusini ochadi) va ish joylari ko'rsatkichlari.
- **Markaz:** holat [ko'rsatkichlari](#indicators), soat, Elsewhen (dunyo soati), ob-havo va Omarchy yangilanishi nishoni.
- **O'ng:** tizim paneli (ishlayotgan ilovalarning belgilari), klaviatura tartibi, agentlar, bluetooth, audio, tarmoq, displey va quvvat.

![Yuqori panelning chap qismi: Omarchy logotipi va ish joylari raqamlari](images/top-bar-left.webp)
![Yuqori panelning markazi: holat ko'rsatkichlari, soat, dunyo soati va ob-havo](images/top-bar-center.webp)

![Yuqori panelning o'ng qismi: tizim paneli, keyin agentlar, bluetooth, audio, displey, tarmoq va quvvat](images/top-bar-right.webp)

Ularning bir nechtasi faqat aytadigan gapi bo'lgandagina ko'rinadi:

- Klaviatura tartibi faqat bir nechta tartib yoki kiritish usulini sozlagan bo'lsangizgina paydo bo'ladi.
- Yangilanish nishoni faqat Omarchy yangilanishi kutib turgan bo'lsagina paydo bo'ladi.
- Veb-kamerangiz ishlatilayotganda o'ng tomonda kamera vidjeti paydo bo'ladi, unda uning tasviri uchun gamma, kontrast va to'yinganlik bo'ladi.
- O'sha mikrofon ulangan vaqtda o'ng tomonda Shure MV7+ vidjeti paydo bo'ladi.

## Sichqoncha bilan bosish

Deyarli har bir vidjet chap, o'ng va o'rta tugma bosilganda nimadir qiladi, bir nechtasi esa aylantirishga ham javob beradi. Odamlar aynan shu qismni o'tkazib yuboradi: yaxshi narsalarning ko'pi o'ng va o'rta tugmalarda yashiringan.

| Vidjet | Chap | O'ng | O'rta / aylantirish |
| --- | --- | --- | --- |
| Menyu | Omarchy menyusi | Yangi terminal | — |
| Ish joylari | Shu monitorda o'sha ish joyiga o'tish | — | Aylantirish: keyingi/oldingi ish joyi |
| Soat | Kalendar qalqib chiquvchi oynasi | Yorliq formatini navbat bilan almashtirish | O'rta: vaqt mintaqasini tanlash |
| Dunyo soati | Dunyo soati paneli | Yangilash | O'rta: yangilash |
| Ob-havo | Ob-havo ma'lumoti qalqib chiquvchi oynasi | To'liq ob-havo bildirishnoma sifatida | O'rta: yangilash |
| Audio | Audio paneli | Ovozni o'chirish | O'rta: panel · aylantirish: ovoz balandligi |
| Mikrofon | Mikrofon ovozini o'chirish | — | O'rta: audio paneli · aylantirish: kirish ovoz balandligi |
| Tarmoq | Tarmoq paneli | — | — |
| Bluetooth | Bluetooth paneli | Radioni yoqish/o'chirish | — |
| Displey | Displey paneli | — | Aylantirish: yorqinlik |
| Quvvat | Quvvat paneli | Batareya foizini yoqish/o'chirish | — |
| Media | Ijro/pauza | Muqova rasmi qalqib chiquvchi oynasi | O'rta: keyingi · aylantirish: oldingi/keyingi |
| Agentlar | Agentlar paneli | Agentingizni ishga tushirish | O'rta: foydalanishni yangilash |
| Tizim paneli | Tortmani ko'rsatish uchun ustiga olib borish | Boshqarish uchun shevron ustida o'ng tugma | — |
| Omarchy yangilanishi | Yangilanishni ishga tushirish | — | — |

O'sha jadvaldagi hamma narsa ham yuqori panelingizda dastlabki holatda bo'lavermaydi. Media vidjeti (hozir nima ijro etilayotgani, aylanib turadigan trek va ijrochi bilan) va mikrofon vidjeti — ikkalasi ham o'rnatilgan, lekin odatiy holatda o'chirilgan. Xohlasangiz ularni qo'shing, bu [panelni qayta tartiblash](#rearranging-the-bar) bo'limida tasvirlangan.

## Panellar

Yuqori paneldagi belgini bosish panelni ochadi, bu maslahat oynasi emas, balki slayderlar, ro'yxatlar va klaviaturadan boshqarish imkoniyati bor to'liq qalqib chiquvchi oyna. Ularning har birida tezkor tugma ham bor, shuning uchun 16 pikselli piktogrammani nishonga olishga hech qachon majbur bo'lmaysiz:

| Tezkor tugma | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Tarmoq |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Displey |
| `Super + Ctrl + P` | Quvvat |
| `Super + Ctrl + Alt + D` | Kalendar |
| `Super + Ctrl + Alt + E` | Dunyo soati |
| `Super + Ctrl + X` | Agentlar |
| `Super + Ctrl + 1-9` | O'ng bo'limdagi n-panelni yoqish/o'chirish |

Panellar shunchaki ko'rsatkichlar emas. Ular aynan o'sha ishni bajaradigan joy:

- **Audio** da asosiy ovoz balandligi slayderi, chiqish qurilmasini tanlash va har bir ilova uchun mikser bor, shuning uchun qolgan hamma narsaga tegmasdan o'sha bitta brauzer yorlig'ining ovozini pasaytirishingiz mumkin.
- **Tarmoq** Wi-Fi ni qidiradi, signal kuchini ko'rsatadi, ulanadi va DNS provayderini tanlash imkonini beradi.
- **Bluetooth** qurilmalaringizni ulash/uzish va batareya darajalari bilan ro'yxat qiladi. Yangisini ulash [ovoz va Bluetooth](#sound-and-bluetooth) bo'limida yoritilgan.
- **Quvvat** batareyangizning quvvati, hajmi va sog'lig'ini hamda oxirgi uyqu qancha batareya sarflaganini ko'rsatadi. U oxirgi 24 soatdagi batareya darajasi va quvvatda bo'lgan vaqt grafigini (bir soat ustiga olib borsangiz, u nimaga sarflanganini ko'rasiz) ekran yoqilgan vaqtingiz bilan birga chizadi. Shuningdek, u batareyani asrash uchun zaryadlashni cheklaydi (sayohat qilganingizda uchun bir martalik 100% gacha to'ldirish bilan) va quvvat profillarini almashtiradi (batareya va AC uchun alohida tanlovni eslab qoladi).
- **Displey** bir vaqtda bitta displeyni, uning yorqinligi, matn o'lchami, masshtabi, o'lchamlari va yangilanish chastotasi bilan ko'rsatadi. Bir nechta ekran bo'lsa, pastdagi xarita ularning hammasini nisbiy o'lchamlari bilan ko'rsatadi: tartibga solish uchun birini boshqasining yoniga sudrab boring, aylantirish uchun ustida o'ng tugmani bosing yoki butun sozlamani Extend va Mirror o'rtasida almashtiring. Batafsil ma'lumot uchun [monitorlar](34-monitors.md) ga qarang.
- **Soat** ISO hafta raqamlari va oylar bo'ylab o'tish imkoniyati bilan oylik to'rni ochadi.
- **Dunyo soati** har bir shahar uchun bitta qator saqlaydi, uning ob-havosi va uning kuni qanday o'tayotgani bilan. Qidiruv vaqt mintaqalarini ham, shaharchalarni ham topadi, shuning uchun Fort Lauderdale — Fort Lauderdale, New York emas. Yuqoridagi qatorda noto'g'ri shahar nomi yozilgan bo'lsa, uni bosing va qayerda ekaningizni ayting. Boshqa vaqt mintaqasidagi joyni tanlang va tizim soati ham o'sha yerga ko'chadi, bu sayohat qilganingizda qulay. Shahar ustiga olib boring va u yerda kim yashashini aytish uchun odam tugmasini bosing: oddiy ismlar yoki ularning yuzlarini ham olib kelish uchun `@` GitHub taxalluslari.

Har bir panel sichqonchani ham, klaviaturani ham qabul qiladi: strelkalar harakatlanadi, `Return` faollashtiradi, `Tab` qo'shni panelga o'tadi va `Esc` yopadi.

`Super + Ctrl + 1-9` o'ng bo'limdagi panellarni chapdan o'ngga sanaydi, tizim panelini o'tkazib yuboradi, chunki uning o'z paneli yo'q. Shuning uchun raqam siz ko'rsatadigan belgiga mos keladi.

### Tailscale va Dropbox

Yana ikkita vidjet yuqori panelda faqat mos xizmatni _Install > Service_ dan o'rnatganingizdagina paydo bo'ladi va ikkalasi ham holatni shunchaki xabar qilishdan ko'proq ish qiladi. Xizmatlarning o'zi haqida [tijorat ilovalari va xizmatlari](22-commercial-apps-services.md) ga qarang.

**Tailscale** paneli tailnet ingizni (Tailscale mashinalaringizdan yasaydigan xususiy tarmoq) ulaydi va uzadi, hisoblar o'rtasida almashadi hamda chiqish tugunini — internet trafigingiz chiqib ketadigan mashinani — tanlaydi (o'z mashinalaringiz ham, Mullvad hududlari ham o'sha ro'yxatda ko'rinadi).

U mashinalaringizni ham ko'rib chiqadi. Bittasi tanlangan holda, `s` unga Taildrop, Tailscale ning fayl uzatishi orqali fayllar yuboradi, bu faylni telefoningizga yoki boshqa noutbukka ko'chirishning eng tezkor usuli. `c` mashinaning IP manzilini, `n` uning nomini va `d` uning to'liq DNS nomini nusxalaydi. Har bir mashina qatorida yuborish tugmasi ham bor, bosishni afzal ko'rsangiz. Terminaldan xuddi shu narsa `omarchy tailscale send <machine> [file...]`. Batafsil ma'lumot uchun [tarmoq](36-networking.md) ga qarang.

**Dropbox** paneli tizimga kirishni boshqaradi, qancha xotiradan foydalanganingizni ko'rsatadi va yaqinda sinxronlangan fayllarni ro'yxat qiladi.

Ikkala xizmatdan birini olib tashlash uning vidjetini yuqori paneldan ham olib tashlaydi.

## Ovoz va Bluetooth

Eshitadigan va sizni eshitadigan hamma narsa ikkita panelda yoritilgan: `Super + Ctrl + A` dagi Audio va `Super + Ctrl + B` dagi Bluetooth. Ikkalasi ham yuqori paneldagi belgilaridan ochiladi.

### Bluetooth quloqchinlar, karnaylar, sichqonchalar va klaviaturalarni ulash

1. Qurilmani ulanish rejimiga o'tkazing. Bu odatda uning quvvat yoki Bluetooth tugmasini chiroq miltillaguncha uzoq bosib turish.
2. Bluetooth panelini `Super + Ctrl + B` bilan oching. U ochilishi bilan qidiradi. Bluetooth o'chirilgan bo'lsa, avval panelda uni yoqing.
3. Qurilmani _AVAILABLE_ ostida toping va _Pair_ ni bosing.

Hammasi shu. Qurilma _CONNECTED_ ga ko'tariladi va shundan keyin yaqin atrofda yoqilganda o'zi qayta ulanadi. U uzoqda bo'lganda panelda _PAIRED_ ostida qoladi, u yerda uni qo'lda _Connect_ qilishingiz, _Disconnect_ qilishingiz yoki qaytadan boshlash uchun _Forget_ qilishingiz mumkin.

Quloqchinlar ulangandan keyin ham ovoz noutbukdan chiqaversa, Audio panelida ularni chiqish sifatida tanlang.

### Ovoz qayerdan chiqishi va qayerga kirishini tanlash

Audio paneli uchta qismdan iborat:

- _OUTPUT_ da ovoz balandligi va ovoz borishi mumkin bo'lgan har bir joy bor: noutbuk karnaylari, quloqchinlar, HDMI orqali monitor, Bluetooth karnay. Hammasini o'sha yerga yuborish uchun bittasini bosing, allaqachon ijro etilayotgani ham shu jumladan.
- _INPUT_ mikrofonlar uchun xuddi shuni qiladi.
- _SOURCES_ hozir ovoz chiqarayotgan har bir ilovani o'z ovoz balandligi bilan ro'yxat qiladi, shuning uchun bitta brauzer yorlig'i yoki o'yinning ovozini qolganlariga tegmasdan pasaytirishingiz mumkin. U faqat nimadir ijro etilayotgandagina ko'rinadi.

Klaviaturada ovoz balandligi va ovozni o'chirish tugmalari siz kutgandek ishlaydi, `Alt` bilan ovoz balandligini oshirish yoki pasaytirish esa kichikroq qadamlar bilan harakatlanadi. `Shift + Mute` keyingi chiqishga sakraydi, bu karnaylar va quloqchinlar o'rtasida almashishning tezkor usuli. Mikrofon ovozini o'chirish tugmasi mikrofon ovozini o'chiradi.

### Terminaldan

| Buyruq | Nima qiladi |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth yoqilganmi va nimalar ulangan |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radiosi, qayta yuklashlarda ham eslab qolinadi |
| `omarchy bluetooth scan` | Yaqin atrofdagi qurilmalarni qidirish |
| `omarchy bluetooth pair "AirPods Pro"` | Qurilmani nomi yoki manzili bo'yicha ulash, ishonish va bog'lash |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Panel tugmalari bilan bir xil |
| `omarchy audio output switch` | Keyingi chiqishga sakrash |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Ovoz balandligi, yoki nozik qadamlar uchun `+1` va `-1` |
| `omarchy audio input mute` | Mikrofon ovozini o'chirish yoki yoqish |

Ovoz yoki Bluetooth butunlay ishlamay qolsa, [muammolarni bartaraf etish](50-troubleshooting.md) ga qarang.

## Ko'rsatkichlar

Markazdagi kichkina to'plam — ko'rsatkichlar vidjeti. Bular siz yoqqan rejimlar uchun holat piktogrammalari: bezovta qilmaslik, tungi chiroq, navbatdagi [eslatma](13-reminders.md), faol ekran yozuvi va uyg'oq qolish, shuningdek parolsiz sudo yoki [parolsiz kirish](49-security.md#passwordless-login) yoqilgan vaqtdagi qizil ogohlantirishlar. Ular rejim faol bo'lganda yonadi va aks holda yo'lda turmaydi. Ularning yoniga, faol bo'lmaganlari turadigan joyga olib boring va ular xiralashgan holda paydo bo'ladi, shuning uchun tezkor tugmasini bilmasdan ham yoqish uchun bittasini bosishingiz mumkin. Faol bittasini bosish uni yana o'chiradi. Yana bittasi faqat holat uchun: kimdir gliff orqali shu mashinaga ulangan vaqtda masofaviy sessiya qizil bo'lib yonadi. Rejimlarning o'zi [almashtirgichlar](16-toggles-idle-screensaver.md) da yoritilgan.

Ular doim ko'rinib turishini afzal ko'rsangiz, [konfiguratsiya fayli](#the-config-file) dagi `omarchy.indicators` yozuvida `alwaysShow` ni `true` ga o'rnating. Agar ulardan faqat ba'zilari sizga muhim bo'lsa, xohlaganlaringizni `items` da ro'yxat qiling: `["Dnd", "Reminder", "NightLight"]`. Bir nechta ko'rsatkichlar vidjetiga ega bo'lishingiz mumkin, shuning uchun turli bo'limlar turli to'plamlarni ko'rsatishi mumkin.

## Panelni qayta tartiblash

Narsalarni ko'chirish uchun konfiguratsiya faylini ochishingiz shart emas. Buni sichqoncha bilan qilasiz:

- **Panelni ko'chirish.** Panelning markaz atrofidagi bo'sh joyidan ushlang va uni ekraning boshqa chetiga qarab sudrab boring, panel o'sha yerga ko'chadi. Chap, o'ng, yuqori yoki past — hammasi ishlaydi va har bir vidjet moslashadi (vertikal panellar ixcham, faqat belgilardan iborat shakllarga qaytadi). Bosib ushlab turish ham xuddi shu sudrashni boshlaydi.
- **Uning fonini o'zgartirish.** O'sha bo'sh joyni chap tugma bilan ikki marta bosing va panel foni shaffofdan oynasimon va xira holatga navbat bilan o'tadi.
- **Vidjetni ko'chirish.** Har qanday vidjetni qayta tartiblash yoki boshqa bo'limga tashlash uchun sudrab boring. Boshqa vidjetlar u tushadigan joyga joy ochish uchun ikki tomonga siljiydi.

Panelning o'rtasi — quti: undagi hamma narsa bitta guruh sifatida markazda qoladi, uning ikki tomonidagi vidjetlar esa uning chetlariga osilib turadi. Vidjetni sudraganingizda quti kontur sifatida ko'rinadi, bo'sh bo'lganda esa panel bo'ylab chiziq sifatida ko'rinadi va uni ichiga yoki yoniga tashlashingiz mumkin. Tashlash qutiga tushadigan bo'lsa, quti vidjetni qabul qilish uchun kattalashadi.

Doim yoningizda, lekin har doim ham ko'rinib turishi shart bo'lmagan vidjet tizim panelining tortmasiga kirishi mumkin: uni tizim paneli ustiga sudrab boring, tortma uni qabul qilish uchun ochiladi. U u yerda ilova belgilaridan keyin turadi, tortma ko'ringan har safar paydo bo'ladi va paneli ochiq turganda tortmasini ham ochiq saqlaydi. Uni panelga qaytarish uchun tortmadan panelga sudrab chiqaring.

Buning o'rniga menyudan tanlashni afzal ko'rsangiz, _Appearance > Menu Bar_ da joylashuv bor, _Background_ esa panel qanday chizilishini tanlaydi: _Opaque_, _Glassy_ (shaffof, orqasidagi narsa xiralashgan) yoki _Clear_.

Xuddi shu narsalarda buyruqlar ham bor, [dotfiles](44-dotfiles.md) sozlamasi uchun aynan shu kerak bo'ladi:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Vidjetni butunlay qo'shish yoki olib tashlash uchun plagin buyruqlaridan foydalaning. `omarchy plugin list` shell biladigan har bir vidjetni uning id si bilan chop etadi, keyin esa:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Panelni yashirish

`Super + Shift + Space` panelni o'chiradi va yana yoqadi. Panellar va tezkor tugmalar ishlashda davom etadi, siz shunchaki piksellarni qaytarib olasiz. U menyuda _Appearance > Menu Bar > Hide_ ostida ham bor.

## Konfiguratsiya fayli

Bularning hammasi `~/.config/omarchy/shell.json` da, `bar` kaliti ostida saqlanadi. Mana uning qisqartirilgan versiyasi:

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

Har bir vidjet beshta tartib massivlaridan biridagi bitta yozuv va uning sozlamalari aynan o'sha yozuvning ichida joylashgan. Alohida sozlamalar fayli ham yo'q, `config` sub-ob'ekti ham yo'q. Soatning `format` i, `formatAlt` i (o'ng tugma nimaga navbat bilan o'tishi) va `verticalFormat` i — hammasi aynan `{ "id": "omarchy.clock" }` da joylashgan.

`center` — panelning o'rtasidagi quti: undagi hamma narsa bitta guruh sifatida ekranning markazida turadi. `centerBegin` va `centerEnd` qutining ikki tomoniga osilib turadi, soat ob-havo va yangilanish nishoni kelib-ketib tursa ham aynan markazda qolishi shunday ta'minlanadi. `center` ga bir nechta vidjet qo'ying, ular birgalikda markazlanadi; uni bo'sh qoldiring, `centerBegin` va `centerEnd` panelning o'rtasida uchrashadi.

Yodda tutishga arziydigan bitta qoida: **o'z `shell.json` ingiz bo'lishi bilan, aynan u hisobga olinadi**. Hech nimani moslashtirmaguningizcha, shell Omarchy ning odatiy faylini o'qiydi. Vidjetni sudragan, `omarchy bar` ni ishga tushirgan yoki faylni o'zingiz tahrirlagan zahotingiz, u sizniki bo'ladi. Omarchy o'zining odatiy sozlamalarini faylingizga aralashtirmaydi, shuning uchun kelajakdagi Omarchy nashrlaridagi yangi odatiy vidjetlar panelingizda avtomatik paydo bo'lmaydi. `omarchy bar defaults` toza holatdan boshlamoqchi bo'lgan har safaringizda yetkazib berilgan tartibni qaytaradi.

Xuddi shu fayl yuqori darajada, `bar` kalitidan tashqarida, bo'sh turish vaqtlaringizni ham saqlaydi. [bo'sh turish](16-toggles-idle-screensaver.md#idle) ga qarang.
