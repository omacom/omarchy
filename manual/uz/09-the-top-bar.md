# Yuqori panel

Ekraningizning yuqori qismidagi tasma — bu yuqori panel. U ish maydonlaringizni, soatni hamda ovoz, tarmoq, batareya va boshqalar holatini ko'rsatadi va undagi har bir belgi o'sha narsalarni o'zgartiradigan panelni ochadi. Bu ish stolining doim ekranda turadigan yagona qismi, shuning uchun o'sha kichkina gliflar nima qilishini bilib qo'ygan ma'qul.

Yuqori panel Omarchy shell tarkibiga kiradi — menyuni, bildirishnomalarni, ovoz balandligi va yorqinlik ochiluvchi oynalarini hamda qulflash ekranini ham chizadigan yagona dastur. Shuning uchun u qolgan hamma narsa bilan mukammal uyg'unlashadi va shuning uchun panel yangi ilovani ishga tushirmasdan, bir zumda ochiladi.

## Odatiy holatda unda nimalar bor

Yuqori panel uchta bo'limdan iborat:

- **Chap:** Omarchy logotipi (Omarchy menyusini ochadi) va ish maydonlari ko'rsatkichlari.
- **O'rta:** holat [ko'rsatkichlari](#indicators), soat, Elsewhen (dunyo soati), ob-havo va Omarchy yangilanish belgisi.
- **O'ng:** tizim treyi (ishlab turgan ilovalarning belgilari), klaviatura tartibi, agentlar, bluetooth, audio, tarmoq, displey va quvvat.

![Yuqori panelning chap qismi: Omarchy logotipi va ish maydoni raqamlari](images/top-bar-left.webp)
![Yuqori panelning o'rta qismi: holat ko'rsatkichlari, soat, dunyo soati va ob-havo](images/top-bar-center.webp)

![Yuqori panelning o'ng qismi: trey, so'ngra agentlar, bluetooth, audio, displey, tarmoq va quvvat](images/top-bar-right.webp)

Ulardan bir qanchasi faqat aytadigan gapi bo'lgandagina ko'rinadi:

- Klaviatura tartibi faqat bir nechta tartib yoki kiritish usulini sozlagan bo'lsangizgina paydo bo'ladi.
- Yangilanish belgisi faqat Omarchy yangilanishi kutib turgandagina paydo bo'ladi.
- Veb-kamerangiz ishlatilayotganda o'ng tomonda kamera vidjeti paydo bo'ladi, uning tasviri uchun gamma, kontrast va to'yinganlik bilan.
- Shure MV7+ vidjeti o'sha mikrofon ulangan vaqtda o'ng tomonda paydo bo'ladi.

## Bosish usullari

Deyarli har bir vidjet chap, o'ng va o'rta bosishda nimadir qiladi, bir qanchasi esa aylantirishga ham javob beradi. Odamlar aynan shu qismni o'tkazib yuboradi: yaxshi narsalarning ko'pi o'ng va o'rta tugmalarda yashiringan.

| Vidjet | Chap | O'ng | O'rta / aylantirish |
| --- | --- | --- | --- |
| Menyu | Omarchy menyusi | Yangi terminal | — |
| Ish maydonlari | Shu monitorda o'sha ish maydoniga o'tish | — | Aylantirish: keyingi/oldingi ish maydoni |
| Soat | Kalendar ochiluvchi oynasi | Yorliq formatini almashtirish | O'rta: vaqt mintaqasini tanlash |
| Dunyo soati | Dunyo soati paneli | Yangilash | O'rta: yangilash |
| Ob-havo | Prognoz ochiluvchi oynasi | To'liq ob-havoni bildirishnoma sifatida | O'rta: yangilash |
| Audio | Audio paneli | Ovozni o'chirish | O'rta: panel · aylantirish: ovoz balandligi |
| Mikrofon | Mikrofon ovozini o'chirish | — | O'rta: audio paneli · aylantirish: kirish ovozi balandligi |
| Tarmoq | Tarmoq paneli | — | — |
| Bluetooth | Bluetooth paneli | Radioni yoqish/o'chirish | — |
| Displey | Displey paneli | — | Aylantirish: yorqinlik |
| Quvvat | Quvvat paneli | Batareya foizini yoqish/o'chirish | — |
| Media | Ijro/pauza | Muqova rasmi ochiluvchi oynasi | O'rta: keyingi · aylantirish: oldingi/keyingi |
| Agentlar | Agentlar paneli | Agentingizni ishga tushirish | O'rta: foydalanishni yangilash |
| Trey | Tortmani ko'rsatish uchun ustiga olib borish | Boshqarish uchun shevron ustida o'ng tugmani bosish | — |
| Omarchy yangilanishi | Yangilanishni ishga tushirish | — | — |

O'sha jadvaldagi hamma narsa ham yuqori panelingizda dastlabki holatda bo'lavermaydi. Media vidjeti (hozir nima ijro etilayotgani, aylanib turadigan trek va ijrochi bilan) va mikrofon vidjeti — ikkalasi ham ichiga o'rnatilgan, lekin odatiy holatda o'chirilgan. Xohlasangiz, [panelni qayta tartiblash](#rearranging-the-bar) ostida tasvirlanganidek, ularni qo'shing.

## Panellar

Yuqori paneldagi belgini bosish panelni ochadi; bu maslahat oynasi emas, slayderlar, ro'yxatlar va klaviatura navigatsiyasi bor to'laqonli ochiluvchi oyna. Har birining tezkor tugmasi ham bor, shuning uchun 16 pikselli glifni nishonga olishga hech qachon to'g'ri kelmaydi:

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

Panellar shunchaki ko'rsatkichlar emas. Siz aynan o'sha yerda ishni bajarasiz:

- **Audio** da asosiy ovoz balandligi slayderi, chiqish qurilmasini tanlash vositasi va har bir ilova uchun mikser bor, shuning uchun qolgan hamma narsaga tegmasdan o'sha bitta brauzer yorlig'ining ovozini pasaytirishingiz mumkin.
- **Tarmoq** Wi-Fi ni qidiradi, signal kuchini ko'rsatadi, ulanadi va DNS provayderini tanlash imkonini beradi.
- **Bluetooth** qurilmalaringizni ulanish/uzish va batareya darajalari bilan ro'yxat qiladi. Yangisini juftlash [ovoz va Bluetooth](#sound-and-bluetooth) ostida yoritilgan.
- **Quvvat** batareyangizning zaryadi, hajmi va sog'lig'ini hamda oxirgi uyqu qancha batareya sarflaganini ko'rsatadi. U oxirgi 24 soatdagi batareya darajasi va quvvatda bo'lgan vaqt grafigini chizadi (bir soat ustiga olib borsangiz, u nimani sarflaganini ko'rasiz), ekran yoniq bo'lgan vaqtingiz bilan yonma-yon. U batareyani ayash uchun zaryadlashni ham cheklaydi (sayohat qilganingizda kerak bo'ladigan bir martalik 100% gacha to'ldirish bilan) va quvvat profillarini almashtiradi (batareya va AC uchun alohida tanlovni eslab qoladi).
- **Displey** bir vaqtda bitta displeyni, uning yorqinligi, matn o'lchami, masshtabi, piksellar soni va yangilanish tezligi bilan ko'rsatadi. Bir nechta ekran bo'lsa, pastdagi xarita ularning hammasini nisbiy o'lchamlari bilan ko'rsatadi: tartiblash uchun birini boshqasining yoniga sudrang, aylantirish uchun birini o'ng tugma bilan bosing yoki butun tartibni Extend va Mirror o'rtasida almashtiring. Batafsil ma'lumot uchun [monitorlar](34-monitors.md) ga qarang.
- **Soat** ISO hafta raqamlari va oylar bo'yicha o'tish bilan oylik panjarani ochadi.
- **Dunyo soati** har bir shahar uchun bitta qator saqlaydi, uning ob-havosi va kuni qanday o'tayotgani bilan. Qidiruv vaqt mintaqalari bilan birga shaharchalarni ham topadi, shuning uchun Fort Lauderdale — bu Fort Lauderdale, New York emas. Agar tepadagi qator noto'g'ri shaharni nomlasa, uni bosing va qayerda ekaningizni ayting. Boshqa vaqt mintaqasidagi biror joyni tanlang va tizim soati ham o'sha yerga ko'chadi, bu sayohatda asqatadi. Shahar ustiga olib boring va u yerda kim yashashini aytish uchun odam tugmasini bosing: oddiy ismlar yoki ularning yuzlarini ham olib kelish uchun `@` GitHub handle lari.

Har bir panel sichqoncha bilan birga klaviaturani ham qabul qiladi: strelkalar harakatlanadi, `Return` faollashtiradi, `Tab` qo'shni panelga o'tadi va `Esc` yopadi.

`Super + Ctrl + 1-9` o'ng bo'limdagi panellarni chapdan o'ngga sanaydi, o'z paneli bo'lmagan treyni o'tkazib yuboradi. Shunday qilib, raqam siz ko'rsatadigan belgiga mos keladi.

### Tailscale va Dropbox

Yana ikkita vidjet yuqori panelda faqat mos xizmatni _Install > Service_ dan o'rnatganingizdagina paydo bo'ladi va ikkalasi ham shunchaki holatni xabar qilishdan ko'prog'ini qiladi. Xizmatlarning o'zi haqida [tijorat ilovalari va xizmatlari](22-commercial-apps-services.md) ga qarang.

**Tailscale** paneli tailnet ingizni (Tailscale mashinalaringizdan yasaydigan shaxsiy tarmoq) ulaydi va uzadi, hisoblar o'rtasida almashadi hamda chiqish tugunini — internet trafigingiz chiqib ketadigan mashinani tanlaydi (o'z mashinalaringiz ham, Mullvad mintaqalari ham o'sha ro'yxatda ko'rinadi).

U mashinalaringizni ham ko'rib chiqadi. Bittasi tanlanganda, `s` unga Taildrop, ya'ni Tailscale ning fayl uzatishi orqali fayllar yuboradi, bu faylni telefoningizga yoki boshqa noutbukka ko'chirishning eng tez usuli. `c` mashinaning IP sini, `n` uning nomini va `d` uning to'liq DNS nomini nusxalaydi. Bosishni afzal ko'rsangiz, har bir mashina qatorida yuborish tugmasi ham bor. Terminaldan xuddi shu narsa `omarchy tailscale send <machine> [file...]` dir. Batafsil ma'lumot uchun [tarmoq](36-networking.md) ga qarang.

**Dropbox** paneli kirishni boshqaradi, qancha saqlash joyi ishlatganingizni ko'rsatadi va yaqinda sinxronlangan fayllarni ro'yxat qiladi.

Har ikkala xizmatni olib tashlash uning vidjetini ham yuqori paneldan olib tashlaydi.

## Ovoz va Bluetooth

Nima eshitishingiz va nima sizni eshitishi haqidagi hamma narsani ikkita panel qamrab oladi: `Super + Ctrl + A` dagi Audio va `Super + Ctrl + B` dagi Bluetooth. Ikkalasi ham yuqori paneldagi belgilaridan ochiladi.

### Bluetooth quloqchinlar, karnaylar, sichqonchalar va klaviaturalarni ulash

1. Qurilmani juftlash rejimiga o'tkazing. Bu odatda uning quvvat yoki Bluetooth tugmasini chiroq miltillay boshlaguncha uzoq bosib turishdir.
2. Bluetooth panelini `Super + Ctrl + B` bilan oching. U ochilishi bilanoq qidiradi. Agar Bluetooth o'chirilgan bo'lsa, avval panelda uni yoqing.
3. Qurilmani _AVAILABLE_ ostidan toping va _Pair_ ni bosing.

Bo'ldi. Qurilma _CONNECTED_ ga ko'tariladi va shundan keyin yaqin atrofda yoqilganda o'zi qayta ulanadi. U uzoqda bo'lganida panelda _PAIRED_ ostida qoladi, u yerda uni qo'lda _Connect_ qilishingiz, _Disconnect_ qilishingiz yoki boshidan boshlash uchun _Forget_ qilishingiz mumkin.

Agar quloqchinlar ulangandan keyin ham ovoz noutbukdan chiqishda davom etsa, Audio panelida ularni chiqish sifatida tanlang.

### Ovoz qayerdan chiqishi va qayerga kirishini tanlash

Audio paneli uch qismdan iborat:

- _OUTPUT_ da ovoz balandligi va ovoz borishi mumkin bo'lgan har bir joy bor: noutbuk karnaylari, quloqchinlar, HDMI orqali monitor, Bluetooth karnay. Hammasini o'sha yerga, allaqachon ijro etilayotganini ham qo'shib yuborish uchun birini bosing.
- _INPUT_ mikrofonlar uchun xuddi shuni qiladi.
- _SOURCES_ hozir ovoz chiqarayotgan har bir ilovani o'z ovoz balandligi bilan ro'yxat qiladi, shuning uchun qolganlariga tegmasdan bitta brauzer yorlig'i yoki o'yinning ovozini pasaytirishingiz mumkin. U faqat nimadir ijro etilayotgandagina ko'rinadi.

Klaviaturada ovoz balandligi va ovozni o'chirish tugmalari kutilganini qiladi, ovoz balandligini oshirish yoki pasaytirish bilan birga `Alt` esa nozikroq qadamlar bilan harakatlanadi. `Shift + Mute` keyingi chiqishga sakraydi, bu karnaylar va quloqchinlar o'rtasida almashishning tez usuli. Mikrofonni o'chirish tugmasi mikrofon ovozini o'chiradi.

### Terminaldan

| Buyruq | Nima qiladi |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth yoqilganmi va nima ulangan |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radiosi, qayta yuklashlardan keyin ham eslab qolinadi |
| `omarchy bluetooth scan` | Yaqindagi qurilmalarni qidirish |
| `omarchy bluetooth pair "AirPods Pro"` | Qurilmani nomi yoki manzili bo'yicha juftlash, ishonish va ulash |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Panel tugmalarining o'zi |
| `omarchy audio output switch` | Keyingi chiqishga o'tish |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Ovoz balandligi yoki nozik qadamlar uchun `+1` va `-1` |
| `omarchy audio input mute` | Mikrofon ovozini o'chirish yoki yoqish |

Agar ovoz yoki Bluetooth butunlay ishlashdan to'xtasa, [muammolarni bartaraf etish](50-troubleshooting.md) ga qarang.

## Ko'rsatkichlar

O'rtadagi kichkina to'plam — ko'rsatkichlar vidjeti. Bular siz yoqqan rejimlar uchun holat gliflaridir: bezovta qilmang, tungi chiroq, navbatdagi [eslatma](13-reminders.md), faol ekran yozuvi va uyg'oq qolish, shuningdek parolsiz sudo yoki [parolsiz kirish](49-security.md#passwordless-login) yoqilgan vaqtdagi qizil ogohlantirishlar. Ular rejim faol bo'lganda yonadi va aks holda yo'lda turmaydi. Ularning yoniga, faol bo'lmaganlari o'tiradigan joyga olib boring va ular xiralashgan holda paydo bo'ladi, shuning uchun tezkor tugmasini bilmasdan turib, yoqish uchun birini bosishingiz mumkin. Faolini bosish uni yana o'chiradi. Yana bittasi faqat holat uchun: kimdir bu mashinaga gliff orqali ulangan vaqtda masofaviy sessiya qizil bo'lib yonadi. Rejimlarning o'zi [almashuv tugmalari](16-toggles-idle-screensaver.md) da yoritilgan.

Agar ularning doim ko'rinib turishini afzal ko'rsangiz, [konfiguratsiya fayli](#the-config-file) dagi `omarchy.indicators` yozuvida `alwaysShow` ni `true` ga sozlang. Va agar ulardan faqat ba'zilari sizga muhim bo'lsa, xohlaganlaringizni `items` da ro'yxat qiling: `["Dnd", "Reminder", "NightLight"]`. Sizda bir nechta ko'rsatkichlar vidjeti bo'lishi mumkin, shuning uchun turli bo'limlar turli to'plamlarni ko'rsatishi mumkin.

## Panelni qayta tartiblash

Narsalarni ko'chirish uchun konfiguratsiya faylini ochishingiz shart emas. Buni sichqoncha bilan qilasiz:

- **Panelni ko'chirish.** Panelning o'rta atrofidagi bo'sh joyidan ushlang va uni boshqa ekran chetiga tomon sudrang, panel o'sha yerga ko'chadi. Chap, o'ng, yuqori yoki past — hammasi ishlaydi va har bir vidjet moslashadi (vertikal panellar ixcham, faqat belgilardan iborat shakllarga qaytadi). Bosib ushlab turish ham xuddi shu sudrashni boshlaydi.
- **Uning fonini o'zgartirish.** Panel fonini shaffofdan shishasimonga, undan xirasiga almashtirish uchun o'sha bo'sh joyni chap tugma bilan ikki marta bosing.
- **Vidjetni ko'chirish.** Har qanday vidjetni qayta tartiblash yoki boshqa bo'limga tashlash uchun sudrang. Boshqa vidjetlar u qo'nadigan joyga joy ochish uchun ikki tomonga suriladi.

Panelning o'rtasi — bu quti: undagi hamma narsa bitta guruh sifatida markazda qoladi, uning ikki tomonidagi vidjetlar esa uning chetlariga osilib turadi. Vidjetni sudrayotganingizda quti kontur sifatida ko'rinadi yoki u bo'sh bo'lganda panel bo'ylab chiziq sifatida ko'rinadi va siz uning ichiga yoki yoniga tashlashingiz mumkin. Tashlash qutiga tushadigan bo'lsa, quti vidjetni qabul qilish uchun kattalashadi.

Doim yonida, lekin doim ko'rinishda bo'lishi shart bo'lmagan vidjet treyning tortmasiga borishi mumkin: uni trey ustiga sudrang va tortma uni qabul qilish uchun ochiladi. U u yerda ilova belgilaridan keyin o'tiradi, tortma qachon ko'rinsa, o'shanda ko'rinadi va paneli ochiq turganda tortmasini ochiq tutadi. Uni qaytarib qo'yish uchun panel ustiga qayta sudrab chiqaring.

Agar menyudan tanlashni afzal ko'rsangiz, _Appearance > Menu Bar_ da joylashuv bor va _Bar Background_ panel qanday chizilishini tanlaydi: _Opaque Bar_, _Glassy Bar_ (shaffof, orqasidagi narsa xiralashtirilgan holda) yoki _Clear Bar_.

Xuddi shu narsalarning buyruqlari ham bor, [dotfiles](44-dotfiles.md) sozlamasi uchun sizga aynan shu kerak bo'ladi:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Vidjetni butunlay qo'shish yoki olib tashlash uchun plagin buyruqlaridan foydalaning. `omarchy plugin list` shell biladigan har bir vidjetni uning id si bilan chop etadi va keyin:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Panelni yashirish

`Super + Shift + Space` panelni o'chiradi va yana yoqadi. Panellar va tezkor tugmalar ishlashda davom etadi, siz shunchaki piksellarni qaytarib olasiz. U menyuda _Appearance > Menu Bar > Hide Bar_ ostida ham bor.

## Konfiguratsiya fayli

Bularning barchasi `~/.config/omarchy/shell.json` da, `bar` kaliti ostida saqlanadi. Mana qisqartirilgan versiyasi:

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

Har bir vidjet beshta tartib massivlaridan biridagi bitta yozuvdir va uning sozlamalari o'sha yozuvning o'zida joylashadi. Alohida sozlamalar fayli ham, `config` kichik obyekti ham yo'q. Soatning `format`, `formatAlt` (o'ng bosish nimaga almashtirishi) va `verticalFormat` — barchasi to'g'ridan-to'g'ri `{ "id": "omarchy.clock" }` da yashaydi.

`center` — panel o'rtasidagi quti: undagi hamma narsa ekranda bitta guruh sifatida markazlashtiriladi. `centerBegin` va `centerEnd` qutining ikki tomoniga osilib turadi, soat ob-havo va yangilanish belgisi kelib-ketib turganda ham aniq markazda qolishi shunday ta'minlanadi. `center` ga bir nechta vidjet qo'ying, ular birga markazlashtiriladi; uni bo'sh qoldiring, `centerBegin` va `centerEnd` panel o'rtasida uchrashadi.

Yodda tutishga arziydigan bitta qoida: **o'zingizning `shell.json` ingiz bo'lishi bilanoq, hisobga olinadigani o'sha**. Biror narsani moslashtirmaguningizcha, shell Omarchy ning odatiy faylini o'qiydi. Vidjetni sudragan, `omarchy bar` ni ishga tushirgan yoki faylni o'zingiz tahrirlagan zahotingiz, u sizniki bo'ladi. Omarchy o'zining odatiy qiymatlarini faylingizga aralashtirmaydi, shuning uchun kelajakdagi Omarchy nashrlaridagi yangi odatiy vidjetlar panelingizda avtomatik paydo bo'lmaydi. Toza holatdan boshlashni xohlaganingizda, `omarchy bar defaults` yetkazib berilgan tartibni qaytaradi.

Xuddi shu fayl yuqori darajada, `bar` kalitidan tashqarida, bo'sh turish vaqtlaringizni ham saqlaydi. [bo'sh turish](16-toggles-idle-screensaver.md#idle) ga qarang.
