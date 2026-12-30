# Fonlar

Har bir mavzu o'z fonlari to'plami bilan birga keladi. Joriy mavzuingiz uchun mo'ljallanganlari orasidan tanlash uchun `Super + Ctrl + W` tugmalarini bosing. O'z fonlariga ega bo'lmagan mavzuga uning ranglaridan chizilgan bitta fon beriladi: mavzuning aksent rangidagi Omarchy logotipi uning fon rangida.

## O'zingiznikini qo'shish

Qo'shimcha fonlar har bir mavzu uchun alohida saqlanadi, shuning uchun qo'shganingiz faqat uni qo'shgan mavzuingiz bilan birga ko'rinadi. Bittasini qo'shish uchun:

1. Omarchy menyusida (`Super + Space`) _Appearance > Background > Install_ bo'limiga o'ting. Bu joriy mavzuingiz fonlari saqlanadigan papkani ochadi.
2. Boshqa fayl boshqaruvchisini ishga tushirish uchun `Super + Shift + F` tugmalarini bosing, foningizni toping va uni nusxalab o'tkazing.
3. `Super + Ctrl + W` tugmalarini bosing, va u tanlovlar qatoriga qo'shiladi.

Fonlarga ega bo'lmagan mavzuga o'zingiznikini qo'shish chizilgan logotip fonini almashtiradi.

Ajoyib tanlangan fonlarning ulkan to'plamini [dharmx/walls](https://github.com/dharmx/walls) da topishingiz mumkin.

## Video fonlar

Fonlar harakatsiz tasvirlar bilan bir qatorda videolar ham bo'lishi mumkin. Xuddi shu papkaga `mp4`, `m4v`, `mov`, `webm`, `mkv` yoki `avi` faylini tashlang, va u tasvirlar yonida paydo bo'ladi.

Videolarni OWE fon dvigateli ijro etadi. U videoni barcha monitorlar uchun bir marta dekodlaydi, uning ovozini standart audio chiqishi orqali ijro etadi va uni hech narsa ko'ra olmaydigan paytda ijroni to'xtatadi. Video fon baribir harakatsiz fondan ancha ko'p quvvat sarflaydi.

Bloklash ekrani video fonning harakatsiz kadrini ko'rsatadi, xuddi animatsiyalangan GIF ning harakatsiz kadrini ko'rsatgani kabi.

## Kirish videolari va takroriy videolar

Mavzu harakatsiz fonga ikki xil hamroh video berishi mumkin. Ularning hech biri fon tanlagichda ko'rinmaydi.

| | Kirish | Takroriy video |
| --- | --- | --- |
| Bu nima | Bir marta ijro etiladigan, so'ng harakatsiz tasvirga qaytadigan qisqa video | Harakatsiz tasvir o'rniga ko'rsatiladigan, harakatlanishda davom etadigan o'sha tasvirning sokin versiyasi |
| `backgrounds/road.webp` uchun fayl | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Qachon ijro etiladi | Yuklanishda, o'sha fon tanlangan mavzuga o'tganda va o'sha fonni tanlaganda. Mavzuni yangilaganda emas. | Doim, agar kirish videosi bo'lsa, undan keyin. Batareyada uning o'rniga harakatsiz tasvir ko'rsatiladi, va quvvatga ulashingiz bilan takroriy video qaytadi. |

_Appearance > Animations Off_ ni tanlash kirish videolarini ham, takroriy videolarni ham o'chiradi, va Omarchy virtual mashinada buni standart holatda qiladi. Faqat kirish videolarini o'chirish uchun `omarchy theme bg intro toggle` buyrug'ini ishga tushiring.
