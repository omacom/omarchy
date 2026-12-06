# Dasturlash vositalari

Omarchy dasturlash uchun yaratilgan. Ushbu bobda allaqachon oʻrnatilgan yoki Omarchy menyusida bitta tanlov narida turgan muharrirlar, dasturlash tillari muhitlari, Docker va Git vositalari haqida soʻz boradi.

## Muqobil muharrirlar

Omarchy yangi oʻrnatishlarda standart muharrir sifatida [Plain](20-guis.md#plain) bilan birga keladi va [Neovim](30-neovim.md) oldindan oʻrnatilgan, lekin agar sizga biroz keng tarqalgan va tanishroq narsa kerak boʻlsa, Omarchy menyusini (`Super + Space`) oching va _Install > Editor_ ostidagi variantlarni koʻrib chiqing: VSCode, Grok Build (ilgari Cursor), Zed, Sublime Text, Helix, Vim va Emacs.

Agar izlayotganingizni topa olmasangiz, buning uchun Arch paketi bor-yoʻqligini koʻrish uchun _Install > Package_ boʻlimini tekshiring, agar boʻlmasa, hamjamiyat tomonidan yaratilgan paketlar ombori — Arch User Repository, yaʼni AURni tekshirish uchun _Install > AUR_ ni sinab koʻring. [boshqa paketlar](17-other-packages.md)ga qarang.

Asl `vi` muharriri ham qutidan chiqqan holda mavjud. Terminalda faylni tahrirlash uchun `vi filename`ni ishga tushiring.

`VSCode`, `Grok Build`, `VSCodium` va `Helix` uchun mavzuni moslashtirish taklif etiladi.

Butun tizim uchun standart muharrirni _Setup > Defaults > Editor_ ostida belgilashingiz mumkin.

## Muhit

Omarchy Omarchy menyusining (`Super + Space`) _Install > Development_ boʻlimi orqali juda koʻp dasturlash muhitlarini oʻrnatishni qoʻllab-quvvatlaydi. Albatta, u yerda _Ruby on Rails_ni topasiz, lekin shuningdek JavaScript uchun uchta asosiy runtime (Node.js, Bun, Deno), shuningdek Laravel va Symfony kabi mashhur PHP freymvorklari ham bor. Ha, yana Go, Rust, Python, Java, Elixir (Phoenix bilan), .NET, OCaml, Zig, Clojure va Scala ham bor. Bu juda keng tanlov!

Ushbu muhitlarning aksariyati [Mise](https://mise.jdx.dev/) tomonidan boshqariladi. Bu bitta mashinada dasturlash tilining bir nechta versiyasini oʻrnatish va ishga tushirish imkonini beradigan vosita. Bu Ruby uchun rbenv yoki rvm, Python uchun virtualenv kabidir, lekin u bir qancha turli muhitlar bilan ishlaydi.

Masalan, Ruby ni oʻzingiz oʻrnatish uchun `mise use -g ruby`ni ishga tushirasiz, bu ham Ruby ni oʻrnatadi, ham uni global standart qilib belgilaydi. Yoki loyihangizda `.ruby-version` fayli boʻlsa, shu loyihaning ildizida `mise i`ni ishga tushirish kifoya.

Mise faqat _Install > Development_ dan yoki oʻzingiz `mise use` bilan oʻrnatgan runtime larni boshqaradi; Omarchy uning orqali oʻzicha hech narsa oʻrnatmaydi. `omarchy update` ularni Omarchy ning qolgan qismi bilan birga yangilaydi, `mup` aliasi esa faqat Mise tomonidan boshqariladigan vositalarni yangilaydi.

## Oldindan oʻrnatilgan CLI vositalari

`uv`, Node.js va `playwright-cli` (agentlar oʻrnatilgan Chrome dan foydalanib brauzerni boshqarishi uchun) paketlar sifatida oʻrnatilgan holda keladi, `omarchy update` esa ularni tizimning qolgan qismi bilan birga dolzarb holatda saqlaydi. [Hunk](https://github.com/modem-dev/hunk) hamda GitHub, Basecamp, Cloudflare va HEY CLI lari _Install > CLI_ ostida bitta tanlov narida, [kod yozish agentlari](32-ai.md) esa _Install > AI > CLI_ ostida.

## Docker

[Docker](https://www.docker.com/)ni deyarli tanishtirish shart emas. U izolyatsiya qilingan konteynerlarni ishga tushirish imkonini beradi va Omarchy uni yaxshi ishlashi uchun kerak boʻlgan hamma narsani, jumladan Docker ning oʻzini va [Docker Compose](https://docs.docker.com/compose/)ni oʻrnatadi.

Buyruq satrida Docker ni `sudo` bilan ishga tushirasiz: `sudo docker ps`, `sudo docker compose up`. Docker bilan ishlaydigan grafik vositalar, masalan [Windows VM](24-windows-vm.md), kerak boʻlganda avtorizatsiya soʻraydi.

Buning sababi shundaki, standart holatda foydalanuvchingiz `docker` guruhida *emas*. Bu guruh amalda parolsiz root dir: undagi har qanday narsa `docker run -v /:/host`ni ishga tushirib, mashinani egallab olishi mumkin, shuning uchun siz sifatida ishlaydigan bitta zararli skript yoki bogʻliqlik aks holda root dan bitta buyruq uzoqlikda boʻlardi.

Agar Docker ni `sudo` siz ishga tushirish qulayligini istasangiz va bu murosaning mohiyatini tushunsangiz, uni _Setup > Security > Sudoless Docker_ dan yoqing (yoki `omarchy setup security sudoless docker`ni ishga tushiring), bu ogohlantirishdan keyin sizni `docker` guruhiga qoʻshadi. Shunda oddiy `docker` va `d` aliasi `sudo` siz ishlaydi.

Omarchy menyusidagi _Install > Development > Docker DB_ yordamida Docker da mahalliy dasturlash uchun keng tarqalgan maʼlumotlar bazalarini oʻrnatishingiz mumkin.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) — bu terminaldan repozitoriylar, issue lar va pull request lar bilan ishlash uchun `gh`. _Setup > Git_ uni u yerda GitHub ga kirishni tanlaganingizda oʻrnatadi: u kompyuteringiz nomi va toʻgʻri scope lar toʻldirilgan holda GitHub ning yangi token sahifasini ochadi, shuning uchun siz faqat tokenni yaratib, uni qayta joylashingiz kerak xolos. Yoki uni alohida _Install > CLI > GitHub_ dan oʻrnating. Keyin `gh repo clone org/repo` repozitoriyni klonlaydi; uning buyruqlarini oʻrganish uchun `gh --help`ni ishga tushiring.

[Lazygit](29-tuis.md#lazygit) Git ning oʻzi bilan ishlash uchun oldindan oʻrnatilgan.
