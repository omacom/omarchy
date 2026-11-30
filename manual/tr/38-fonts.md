# Yazı Tipleri

Omarchy, varsayılan olarak hem terminal hem de sistem yazı tipi olarak JetBrainsMono Nerd Font kullanır; bunun istisnası, Maple Mono CN ile başlayan Çin anakarası kurulumudur (`cn` bölgesi) (aşağıya bakın).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Bunu Omarchy menüsündeki (`Super + Space`) _Görünüm > Yazı Tipi_ menüsünden değiştirebilirsiniz. Bu, monospace yazı tipini her yerde ayarlar: terminalde, barda ve onu isteyen her şeyde.

Diğer popüler programlama yazı tiplerini Omarchy menüsündeki _Yükle > Stil > Yazı Tipi_ yoluyla yükleyebilirsiniz: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka ve Maple Mono CN, bardaki ve terminaldeki gliflerin çalışmaya devam etmesi için Nerd Font sürümleriyle tek tık uzağınızdadır. Bunlardan birini yüklemek tüm sistemi de ona geçirir ve _Görünüm > Yazı Tipi_ altından istediğiniz zaman geri dönebilirsiniz.

## Çince, Japonca ve Korece

Çince, Japonca ve Korece birçok karakteri paylaşır ancak bazılarını farklı çizer, bu yüzden aynı karakter bir okuyucuya doğru, bir başkasına yabancı görünebilir. _Ayarlar > Bölge > Dil_ altından bu dillerden birini ya da onun giriş yöntemini seçmek, eşleşen biçimleri ayarlar. Bunları kendiniz seçmek için bir terminalde `omarchy font cjk jp`, `kr`, `sc`, `tc` (Tayvan) ya da `hk` (Hong Kong) çalıştırın; `omarchy font cjk default`, sistemin tercihine geri döner, bu da Japonca biçimleridir. Bir web sayfasının ya da belgenin kendi diliyle işaretlediği metin ve masaüstünün tamamı bu dillerden birindeyken, o dilin biçimlerini korur.

Çince görüntüleyen bir terminal için Maple Mono CN, Han karakterlerini kendisi çizer; her biri tam olarak iki hücre genişliğinde, Latin harfleri ve simgeleriyle aynı stildedir. Çin anakarası kurulumu bununla başlar. Han karakterlerini kendisi, Çin anakarasının biçimleriyle çizdiği için, yukarıdaki biçim ayarı ve bir sayfanın ya da belgenin metnini etiketlediği dil yalnızca yedek yazı tiplerine ulaşır: Maple Mono'nun monospace yazı tipi olduğu her yerde, monospace metindeki Han karakterleri onun tarzıyla çizilir.
