# Oʻtkazgichlar, boʻsh turish va ekranni saqlagich

Kundalik oʻzgartiradigan narsalaringizning koʻpi aslida sozlama emas. Bu bir soatga yoqib, keyin yana oʻchirib qoʻyadigan rejimdir: kech ishlayotganingizda tungi yorugʻlik, taqdimot qilayotganingizda bezovta qilmaslik, biror narsani tomosha qilayotganingizda uygʻoq qolish. Omarchy bularni oʻtkazgichlar deb ataydi va ularning barchasi bir xil ishlaydi: tezkor tugma, menyu bandi va buyruq — barchasi bitta oʻtkazgichni bosadi.

Ushbu bobda siz uzoqlashganingizda nima sodir boʻlishi ham yoritilgan: ekranni saqlagich, boʻsh turishda qulflash va qulflash ekrani.

### Oʻtkazgich menyusi

`Super + Ctrl + O` _Ishga tushirish > Oʻtkazish_ bandini toʻgʻridan-toʻgʻri ochadi, yoki u yerga Omarchy menyusidan (`Super + Space`) ham borishingiz mumkin. Ish stoli qanday koʻrinishini boshqaradigan oʻtkazgichlar uning yonida, _Tashqi koʻrinish_ ostida joylashgan.

Terminaldan xuddi shu oʻtkazgichlar `omarchy toggle <thing>` koʻrinishida boʻladi. Butun guruhni koʻrish uchun `omarchy toggle` ni oʻzini ishga tushiring.

| Oʻtkazgich | Tezkor tugma | Buyruq |
| ------ | ------ | ------- |
| Tungi yorugʻlik | — | `omarchy toggle nightlight` |
| Bildirishnomalarni jim qilish | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Uygʻoq qolish (boʻsh turishda qulflanmaydi) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Buzilishni yozib olish | — | `omarchy toggle crash-capture` |
| Ekranni saqlagich | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) mavzusini sinxronlash | — | `omarchy toggle theme sync` |
| Yuqori panel | `Super + Shift + Space` | `omarchy toggle bar` |
| Toʻliq ekranli ish stoli (panel ham, boʻshliqlar ham yoʻq) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animatsiyalar, xiralashtirish va soyalar | — | `omarchy toggle animations` |
| Sensor panel | `Touchpad Toggle` tugmasi | `omarchy device touchpad` |
| Sensorli ekran | — | `omarchy device touchscreen` |
| Toʻxtatib turish | — | `omarchy toggle suspend` |
| Gibrid GPU | — | `omarchy device gpu hybrid` |

Sensor panel, sensorli ekran va gibrid GPU oʻtkazgichlari Oʻtkazish ostida emas, _Ishga tushirish > Apparat_ (`Super + Ctrl + H`) ostida joylashgan, chunki ular faqat sizda haqiqatan ham oʻsha apparat boʻlgandagina koʻrinadi. Oʻchirib qoʻygan sensor panelingiz yoki sensorli ekraningiz qayta ishga tushirgandan keyin ham oʻchiq qoladi.

_Tashqi koʻrinish_ yuqori panelni (_Menyu paneli_ ostida) va animatsiyalarni, shuningdek `omarchy toggle` buyruqlari boʻlmasa ham xuddi shunday ishlaydigan bir nechta narsani oʻz ichiga oladi: yuqori panelda batareya foizi, standart ish maydoni tartibi va _Oynalar_ ostida oyna boʻshliqlari (`Super + Shift + Backspace`) hamda 1 oynali kvadrat nisbat (`Super + Ctrl + Backspace`).

Ish stolida chizish uchun GPU boʻlmasa va buning oʻrniga CPU da chizishga toʻgʻri kelsa, masalan GPU si hali qoʻllab-quvvatlanmaydigan Mac larda, aksariyat virtual mashinalarda yoki grafik drayver yuklana olmaganda, Omarchy oʻsha sessiya uchun animatsiyalar, xiralashtirish va soyalarni oʻchirib qoʻyadi va bu haqda sizga bir marta bildirishnoma bilan xabar beradi. _Tashqi koʻrinish > Animatsiyalarni yoqish_ ularni qaytaradi va Omarchy buni keyingi sessiyalar uchun ham eslab qoladi.

Oʻtkazgichni skriptdan tekshirish uchun chiqish kodi bilan javob beradigan `omarchy toggle enabled` dan foydalaning:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Aksariyat oʻtkazgichlar `~/.local/state/omarchy/toggles/` ostidagi bayroq faylidir. Bayroqlar oʻchiq holat nomi bilan atalgan (`screensaver-off`, `suspend-off`, `bar-off`), shuning uchun ularning mavjudligi funksiya oʻchirilganini bildiradi.

### Yuqori paneldagi koʻrsatkichlar

Rejim yoqilganida, yuqori panelning oʻrtasida, soat yonida kichkina belgi olasiz. Rejimni yana oʻchirish uchun uni bosing. Har biri nimani anglatishi va ularni qanday qilib doim koʻrinadigan qilib saqlash haqida [koʻrsatkichlar](09-the-top-bar.md#indicators) ga qarang.

### Tungi yorugʻlik

Tungi yorugʻlik ekranni 4000K gacha isitadi, uni yana oʻtkazish esa 6500K ga qaytaradi. Uni oʻtkazgich menyusidan (`Super + Ctrl + O`) yoki `omarchy toggle nightlight` bilan almashtiring. U hyprsunset deb ataladigan dastur tomonidan boshqariladi, agar u allaqachon ishlamayotgan boʻlsa, oʻtkazgich uni siz uchun ishga tushiradi.

Standart boʻyicha, siz iliqlik soʻramaguningizcha ekran tegilmay qoladi. Agar uning oʻrniga soat boʻyicha almashinishini istasangiz, _Sozlash > Konfiguratsiya > Hyprsunset_ ni oching va profilni vaqt profili bilan almashtiring:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Keyin `~/.config/hypr/autostart.lua` ga `o.launch_on_start("hyprsunset")` ni qoʻshish orqali hyprsunset ni kirishda ishga tushiring. Oʻtkazgich foydalanadigan 4000K/6500K juftligi qatʼiy belgilangan, shuning uchun boshqa harorat istasangiz ham _Sozlash > Konfiguratsiya > Hyprsunset_ ga borasiz.

### Bezovta qilmaslik

`Super + Ctrl + Alt + ,` bildirishnomalarni jim qiladi va u yoqilgan paytda yuqori panelda ustiga chiziq tortilgan qoʻngʻiroq koʻrsatkichi oʻtiradi. Hech narsa yoʻqolmaydi: jim qilingan bildirishnomalar ushlab turiladi va `Super + Shift + Alt + ,` oxirgi bir nechtasini ekranga qaytaradi. Nimalar baribir oʻtib ketishi haqida [bildirishnomalarni jim qilish](12-notices.md#silencing-notifications) ga qarang.

### Boʻsh turish

Mashinadan foydalanishni toʻxtatganingizda, ekranni saqlagich ikki yarim daqiqadan keyin ishga tushadi va ekran besh daqiqadan keyin qulflanadi. Vaqtlar `~/.config/omarchy/shell.json` dagi yuqori darajadagi `idle` blokidir:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Ikkala raqam ham siz boʻsh qolgan paytdan boshlab sanaladigan soniyalar, bir-biridan emas. Shunday qilib, standartlar bilan qulflash ekrani ekranni saqlagich ishlagan-ishlamaganidan qatʼi nazar, besh daqiqada egallab oladi. Faylni saqlang va qobiq yangi vaqtlarni darhol qabul qiladi.

Agar qulflash muddati kelishidan oldin ekranni saqlagichni yopsangiz, bu faollik deb hisoblanadi va kutilayotgan qulflash bekor qilinadi. Mashinangizga bir qarab qoʻyganingiz uchun qulflanib qolmaysiz.

Boʻsh turishda qulflashni butunlay toʻxtatish uchun `Super + Ctrl + I` (yoki `omarchy toggle idle`) uygʻoq qolishni yoqadi va yuqori panelda qahva chashkasi koʻrsatkichi paydo boʻladi. Uzun taqdimotdan yoki tomosha qilmoqchi boʻlgan yigʻilishdan oldin bosiladigani aynan shu. Normal holatga qaytish uchun uni yana bosing. Agar skriptdan kerak boʻlsa, `omarchy toggle idle status` joriy holatni JSON sifatida chop etadi.

Bu qulflash va ekranni saqlagich haqida, quvvat haqida emas. Toʻxtatib turish va gibernatsiyaning oʻz sozlamasi [tizim uyqusi](37-system-sleep.md) da bor.

### Ekranni saqlagich

Omarchy ekranni saqlagichi tasodifiy matn effektlari orqali ishlaydigan ASCII sanʼati boʻlib, har bir monitor uchun bittadan nusxada ishlaydi. Har qanday tugma, bosish, aylantirish yoki sichqoncha harakati uni yopadi.

Uni talab boʻyicha _Tizim > Ekranni saqlagich_ dan ishga tushirishingiz mumkin (`Super + Esc` Tizim menyusini ochadi), bu boʻsh turishdagi ekranni saqlagichni oʻchirib qoʻygan boʻlsangiz ham uni majburan chiqaradi. Standart boʻyicha uning oʻz tezkor tugmasi yoʻq.

Agar ishlashdan toʻgʻridan-toʻgʻri qulflangan holatga oʻtishni afzal koʻrsangiz, boʻsh turishdagisini oʻchiradigan narsa `omarchy toggle screensaver` dir.

U chizadigan logotipni _Tashqi koʻrinish > Brending > Ekranni saqlagich_ ostida oʻzgartirish sizga bogʻliq. png yoki svg yuklang va Omarchy uni ASCII ga aylantiradi. [brending](42-branding.md) ga qarang.

### Qulflash ekrani

`Super + Ctrl + L` mashinani qulflaydi. Bu Omarchy qobigʻidan qulflash ekranini ishga tushiradi, displeyni boʻshatadi, parolingizni notoʻgʻri alifboda yozib qoʻymasligingiz uchun klaviatura tartibini birinchisiga qaytaradi va, agar u ishlayotgan boʻlsa, chiqishda 1Password ni qulflaydi.

Qulflash ekrani parolni qabul qiladi va siz barmoq izini sozlaganingizdan keyin uni ham qabul qiladi. Bu va autentifikatsiyaning boshqa usullari [apparat autentifikatsiyasi](38-hardware-authentication.md) da yoritilgan.
