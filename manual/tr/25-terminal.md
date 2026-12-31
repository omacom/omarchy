# Terminal

Terminal, komutları yazdığınız yerdir ve Omarchy'de onu çok kullanacaksınız. `Super + Return` kullanarak yenisini açarsınız.

[Foot](https://codeberg.org/dnkl/foot), Omarchy'nin varsayılan terminalidir. Hızlıdır, hafiftir ve eski bilgisayarlarla bile uyumludur. Ne var ki yerel sekme ya da bölme desteği yoktur.

[Tmux](#tmux) kullanıyorsanız bu sizi rahatsız etmeyebilir, ama kullanmıyorsanız Omarchy ayrıca seçenek olarak _Alacritty_, _Ghostty_ ve _Kitty_'yi de tam anlamıyla destekler. Tercihinizi Omarchy menüsünde _Kurulum > Terminal_ altında seçin. `Super + Return`, bu şekilde kurduğunuz terminal hangisiyse otomatik olarak onu açar ve kurulu terminaller arasında _Ayarlar > Varsayılanlar > Terminal_ altında geçiş yapabilirsiniz.

## Tmux

Tmux tek bir terminali bölmelere ve pencerelere (yani sekmelere) ayırır ve terminali kapattıktan sonra da bir oturum içinde çalışmaya devam etmelerini sağlar. Terminaliniz ne olursa olsun aynı şekilde çalışır, hatta uzak sunucularda bile öyledir; yani bir sunucuya SSH ile bağlanırken de aynı yaklaşımı kullanabilirsiniz.

`Super + Alt + Return`, yeni bir terminalde Tmux açar. İlk seferinde Work adlı bir oturum başlatır. O terminali kapatmak oturumu sonlandırmaz ve aynı kısayol sizi doğrudan onun içine geri bırakır.

Çoğu Tmux kısayolu önek tuşuyla başlar: `Ctrl + Space` tuşuna basın, bırakın, sonra sonraki tuşa basın. Yani `Ctrl + Space` ardından `s`, tüm etkin oturumlarınızı gösterir.

Omarchy, ergonomik açıdan optimize edilmiş bir Tmux yapılandırmasıyla gelir ve öğrenilecek çok sayıda kısayolu vardır; o yüzden [kısayol listesini elinizin altında tutun](10-hotkeys.md#tmux) (`Super + Alt + K` bunu ekranda gösterir).

## Tmux düzen fonksiyonları

Tmux programlanabilir olduğu için tek bir komut koca bir düzeni kurabilir. Omarchy, yaygın geliştirici düzenleri için dört fonksiyonla gelir. Bunları bir Tmux oturumunun içinde çalıştırın. Kısa liste [shell fonksiyonları](28-shell-functions.md#dev-layouts) içinde yer alır.

`tdl [agent]`, solda düzenleyiciniz, sağda seçtiğiniz [AI ajanı](32-ai.md) (opencode için `c`, Claude için `cx` ya da OpenAI için `codex` gibi) ve altta bir terminal ile üç parçaya bölünmüş, IDE benzeri bir arayüz başlatır.

Düzenleyici, `$EDITOR` neyi gösteriyorsa odur; o yüzden önce _Ayarlar > Varsayılanlar > Düzenleyici_ altında Neovim'i (ya da başka bir terminal düzenleyicisini) seçin. Yeni kurulumlarda varsayılan olan Plain, bölme yerine kendi penceresinde açılır.

Yani `tdl c` şunu başlatır (ya da sadece `ic`):

![tdl düzeni: solda düzenleyici, sağda bir ajan ve altta boylu boyunca bir terminal](images/tmux-tdl.webp)

`tdl c cx` (opencode + claude) ile ikinci bir ajan da başlatabilirsiniz (ya da sadece `icx`):

![Sağda üst üste iki ajan bulunan tdl düzeni](images/tmux-tdl2.webp)

Bir de `tds` var; bu, sol üstte Neovim, sağ üstte canlı bir diff izleyicisi, sol altta bir terminal ve sağ altta opencode ile dört parçalı bir kare başlatır. Bunun için _Kurulum > CLI_ altından Hunk ve _Kurulum > AI > CLI_ altından OpenCode gerekir.

Bu düzen yapılandırmasını geçerli dizindeki her alt dizin için `tdlm [agent]` kullanarak da başlatabilir, ardından `Alt + 1/2/3/4/5/...` kullanarak gezinebilirsiniz:

![Her proje klasörü için bir tmux penceresi bulunan tdlm düzeni](images/tmux-tdlm.webp)

Son olarak, `tsl [panes] [command]` kullanarak bir ajan sürüsü başlatabilirsiniz. Yani `tsl 4 c` size dört parçalı bir opencode ajanları ızgarası verir:

![Dört ajanın bir ızgarada yer aldığı tsl düzeni](images/tmux-tsl.webp)
