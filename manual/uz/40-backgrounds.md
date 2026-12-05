# Fon rasmlari

Har bir mavzu o‘zining fon rasmlari to‘plami bilan birga keladi. Joriy mavzuingizdagilari orasidan tanlash uchun `Super + Ctrl + W` ni bosing. O‘z fon rasmlariga ega bo‘lmagan mavzuga uning ranglaridan chizilgan bitta fon beriladi: mavzuning fon rangida uning urg‘u rangidagi Omarchy logotipi.

## O‘zingiznikini qo‘shish

Qo‘shimcha fon rasmlari har bir mavzu uchun alohida saqlanadi, shuning uchun siz qo‘shgani faqat uni qo‘shgan mavzuingiz bilan birga ko‘rinadi. Bitta qo‘shish uchun:

1. Omarchy menyusida (`Super + Space`) _Install > Style > Background_ ga o‘ting. Bu joriy mavzuingizning fon rasmlari saqlanadigan papkani ochadi.
2. Boshqa fayl menejerini ishga tushirish uchun `Super + Shift + F` ni bosing, fon rasmingizni toping va uni nusxalab o‘tkazing.
3. `Super + Ctrl + W` ni bosing, shunda u tanlovlar qatoriga qo‘shiladi.

O‘z fon rasmlari bo‘lmagan mavzuga o‘zingiznikini qo‘shish chizilgan logotipli fonning o‘rnini bosadi.

Saralangan ajoyib fon rasmlarining ulkan to‘plamini [dharmx/walls](https://github.com/dharmx/walls) da topishingiz mumkin.

## Video fon rasmlari

Fon rasmlari harakatsiz tasvirlar bilan bir qatorda videolar ham bo‘lishi mumkin. Xuddi shu papkaga `mp4`, `m4v`, `mov`, `webm`, `mkv` yoki `avi` faylini tashlang va u tasvirlar yonida paydo bo‘ladi.

Videolar OWE wallpaper engine tomonidan ijro etiladi. U videoni barcha monitorlar uchun bir marta dekodlaydi, uning ovozini standart audio chiqishi orqali uzatadi va uni hech narsa ko‘ra olmaganda ijroni to‘xtatadi. Video fon harakatsiz fonga qaraganda baribir ancha ko‘p quvvat sarflaydi.

Qulflash ekrani video fonning harakatsiz kadrini ko‘rsatadi, xuddi animatsiyalanadigan GIF ning harakatsiz kadrini ko‘rsatgani kabi.

## Kirish videolari va takroriy videolar

Mavzu harakatsiz fonga ikki xil hamroh video berishi mumkin. Ularning hech biri fon tanlash oynasida ko‘rinmaydi.

| | Kirish videosi | Takroriy video |
| --- | --- | --- |
| Bu nima | Bir marta ijro etiladigan, so‘ng harakatsiz tasvirga qaytadigan qisqa video | Harakatsiz tasvirning o‘rnida ko‘rsatiladigan, harakatlanishda davom etadigan o‘sha tasvirning sokin versiyasi |
| `backgrounds/road.webp` uchun fayl | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Qachon ijro etiladi | Yuklanishda, o‘sha fon tanlangan mavzuga o‘tishda va o‘sha fonni tanlashda. Mavzuni yangilashda emas. | Doimo, agar kirish videosi bo‘lsa, undan keyin. Batareyada buning o‘rniga harakatsiz tasvir ko‘rsatiladi va siz quvvatga ulashingiz bilan takroriy video qaytadi. |

_Appearance > Animations Off_ ni tanlash kirish videolarini ham, takroriy videolarni ham o‘chiradi va Omarchy virtual mashinada sukut bo‘yicha shunday qiladi. Faqat kirish videolarini o‘chirish uchun `omarchy theme bg intro toggle` ni ishga tushiring.
