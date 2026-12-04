# Terminal

[Foot](https://codeberg.org/dnkl/foot), Omarchy için varsayılan terminaldir. Hızlıdır, hafiftir ve eski bilgisayarlarla bile uyumludur. Ancak yerel sekmeleri veya bölmeleri desteklemez.

Tmux kullanıyorsanız bunu dert etmeyebilirsiniz, ama kullanmıyorsanız seçenek olarak _Alacritty_, _Ghostty_ ve _Kitty_'yi de tam olarak destekliyoruz. Tercihinizi Omarchy menüsünde _Install > Terminal_ altından seçin.

Yeni bir terminali `Super + Return` ile başlatırsınız. (Bu kısayol, _Install > Terminal_ üzerinden kurduğunuz Terminal hangisiyse otomatik olarak onu gösterir ve kurulu terminaller arasında _Setup > Defaults > Terminal_ altından geçiş yapabilirsiniz.)

## Tmux

Tmux, terminalinizden bağımsız olarak bölmeler, pencereler (diğer adıyla sekmeler) ve sürdürülebilir oturumlar için tutarlı, programlanabilir bir arayüz sağlar. Uzak ana bilgisayarlarda bile çalışır, yani bir sunucuya SSH ile bağlandığınızda aynı yaklaşımı kullanabilirsiniz.

`Super + Alt + Return`, Tmux'ı yeni bir terminalde açar. İlk seferde Work adlı bir oturum başlatır; Tmux kalıcı bir süreç olduğu için o terminali kapatmak onu sonlandırmaz ve aynı kısayol sizi doğrudan onun içine geri bırakır. Tüm etkin oturumlarınızı görmek için `Ctrl + Space` (önek tuşu olarak adlandırılır) ve ardından `s` tuşuna basın.

Omarchy, ergonomik olarak optimize edilmiş bir Tmux yapılandırmasıyla gelir; öğrenilecek çok sayıda tuş ataması vardır, bu yüzden [kopya kağıdını elinizin altında tutun](07-hotkeys.md#tmux).

## Tmux düzen işlevleri

Tmux programlanabilir olduğu için düzenler oluşturmak üzere işlevler kullanabiliriz. Omarchy, yaygın geliştirici düzenleri için dört farklı işlevle gelir.

`tdl [agent]`, üç yönlü bölünmüş IDE benzeri bir arayüz başlatır: solda düzenleyiciniz, sağda seçtiğiniz AI aracınız (örneğin opencode için `c`, Claude için `cx` veya OpenAI için `codex`) ve altta bir terminal. Düzenleyici, `$EDITOR` neyi gösteriyorsa odur, bu yüzden önce _Setup > Defaults > Editor_ altından Neovim'i (veya başka bir terminal düzenleyicisini) seçin; yeni kurulumlarda varsayılan olan Plain, bölme yerine kendi penceresinde açılır.

Yani `tdl c` şunu başlatır (veya sadece `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

`tdl c cx` (opencode + claude) ile ikinci bir aracı da başlatabilirsiniz (veya sadece `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

Ayrıca `tds` de var; sol üstte Neovim, sağ üstte canlı bir diff izleyicisi, sol altta bir terminal ve sağ altta opencode ile dört yönlü bir kare başlatır. Bunun için _Install > CLI_ altından Hunk ve _Install > AI > CLI_ altından OpenCode gerekir.

Bu düzen yapılandırmasını geçerli dizindeki her alt dizin için `tdlm [agent]` kullanarak da başlatabilir, ardından `alt + 1/2/3/4/5/...` ile gezinebilirsiniz:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Son olarak, `tsl [panes] [command]` kullanarak bir aracı sürüsü başlatabilirsiniz. Yani `tsl 4 c` size dört yönlü bir opencode aracı ızgarası verir:

 ![tmux-tsl](images/tmux-tsl.webp)
