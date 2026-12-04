# Terminal

[Foot](https://codeberg.org/dnkl/foot) — Omarchy uchun standart terminal. U tez, yengil va hatto eski kompyuterlar bilan ham mos keladi. Biroq u tug‘ma yorliqlar yoki bo‘linishlarni qo‘llab-quvvatlamaydi.

Agar siz Tmux dan foydalansangiz, bu sizni bezovta qilmasligi mumkin, lekin foydalanmasangiz, biz variantlar sifatida _Alacritty_, _Ghostty_ va _Kitty_ ni ham to‘liq qo‘llab-quvvatlaymiz. Omarchy menyusidagi _Install > Terminal_ bo‘limida o‘zingizga ma’qulini tanlang.

Yangi terminalni `Super + Return` yordamida ochasiz. (Bu bog‘lama avtomatik ravishda _Install > Terminal_ orqali o‘rnatgan terminalingizga ishora qiladi, o‘rnatilgan terminallar orasida esa _Setup > Defaults > Terminal_ bo‘limida almashishingiz mumkin.)

## Tmux

Tmux terminalingizdan qat’i nazar, panellar, oynalar (ya’ni yorliqlar) va qayta davom ettiriladigan sessiyalar uchun izchil, dasturlashtiriladigan interfeysni taqdim etadi. U hatto masofaviy hostlarda ham ishlaydi, shuning uchun serverga SSH orqali ulanayotganingizda ham xuddi shu yondashuvdan foydalanishingiz mumkin.

`Super + Alt + Return` yangi terminalda Tmux ni ochadi. Birinchi marta u Work deb nomlangan sessiyani boshlaydi; Tmux doimiy jarayon bo‘lgani uchun, o‘sha terminalni yopish uni tugatmaydi va xuddi shu tezkor tugma sizni to‘g‘ridan-to‘g‘ri o‘shanga qaytaradi. Barcha faol sessiyalaringizni ko‘rish uchun `Ctrl + Space` (prefiks tugmasi deb ataladi) tugmasini, keyin `s` tugmasini bosing.

Omarchy ergonomik jihatdan optimallashtirilgan Tmux konfiguratsiyasi bilan keladi, unda o‘rganish kerak bo‘lgan ko‘plab tugmalar bog‘lamalari bor, shuning uchun [qisqa ma’lumotnomani qo‘l ostingizda tuting](07-hotkeys.md#tmux).

## Tmux tartib funksiyalari

Tmux dasturlashtiriladigan bo‘lgani uchun, tartiblarni yaratishda funksiyalardan foydalanishimiz mumkin. Omarchy keng tarqalgan dasturchi tartiblari uchun to‘rtta turli funksiya bilan keladi.

`tdl [agent]` chapda muharriringiz, o‘ngda tanlagan AI agentingiz (masalan, opencode uchun `c` yoki Claude uchun `cx` yoki OpenAI uchun `codex`) va pastda terminal joylashgan, uch qismga bo‘lingan IDE ga o‘xshash interfeysni ishga tushiradi. Muharrir `$EDITOR` ishora qiladigan narsadir, shuning uchun avval _Setup > Defaults > Editor_ bo‘limida Neovim (yoki boshqa terminal muharririni) tanlang; yangi o‘rnatishlarda standart bo‘lgan Plain panel o‘rniga o‘zining alohida oynasida ochiladi.

Shunday qilib, `tdl c` buni ishga tushiradi (yoki shunchaki `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

`tdl c cx` (opencode + claude) yordamida ikkinchi agentni ham ishga tushirishingiz mumkin (yoki shunchaki `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

Yana `tds` ham bor, u yuqori chapda Neovim, yuqori o‘ngda jonli diff kuzatuvchisi, pastki chapda terminal va pastki o‘ngda opencode joylashgan to‘rt qismli kvadrat tartibni ishga tushiradi. Unga _Install > CLI_ bo‘limidan Hunk va _Install > AI > CLI_ bo‘limidan OpenCode kerak bo‘ladi.

`tdlm [agent]` yordamida ushbu tartib konfiguratsiyasini joriy katalogdagi har bir pastki katalog uchun ham ishga tushirishingiz mumkin, keyin `alt + 1/2/3/4/5/...` yordamida harakatlanasiz:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Nihoyat, `tsl [panes] [command]` yordamida agentlar to‘dasini ishga tushirishingiz mumkin. Shunday qilib, `tsl 4 c` sizga opencode agentlarining to‘rt qismli panjarasini beradi:

 ![tmux-tsl](images/tmux-tsl.webp)
