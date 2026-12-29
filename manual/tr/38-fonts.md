# Yazı Tipleri

Omarchy varsayılan olarak hem terminal hem de sistem yazı tipi olarak JetBrainsMono Nerd Font kullanır; Basitleştirilmiş Çince ile yapılan bir kurulum bunun istisnasıdır ve Maple Mono CN ile başlar (aşağıya bakın).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Bunu Omarchy menüsündeki (`Super + Space`) _Appearance > Font_ menüsünden değiştirebilirsiniz. Bu, tek aralıklı yazı tipini her yerde ayarlar: terminalde, barda ve onu isteyen her şeyde.

Diğer popüler programlama yazı tiplerini Omarchy menüsündeki _Install > Style > Font_ üzerinden kurabilirsiniz: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka ve Maple Mono CN; hepsi tek tık uzağınızda, bardaki ve terminaldeki simgelerin çalışmaya devam etmesi için Nerd Font sürümleriyle. Birini kurmak tüm sistemi de ona geçirir ve _Appearance > Font_ altından istediğiniz zaman geri dönebilirsiniz.

## Çince, Japonca ve Korece

Çince, Japonca ve Korece birçok karakteri paylaşır ancak bazılarını farklı çizer, bu yüzden aynı karakter bir okura doğru, diğerine yabancı görünür. _Setup > Region > Language_ altında bu dillerden birini veya onun giriş yöntemini seçmek, eşleşen biçimleri ayarlar. Bunları kendiniz seçmek için bir terminalde `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan) veya `hk` (Hong Kong) çalıştırın; `omarchy font cjk default` sistemin seçimine geri döner, bu da Japonca biçimlerdir. Bir web sayfasının veya belgenin kendi diliyle işaretlediği metin ve tüm masaüstü bu dillerden birinde olduğu sürece, o dilin biçimlerini korur.

Çince gösteren bir terminal için Maple Mono CN, Han karakterlerini kendisi çizer; her biri tam olarak iki hücre genişliğindedir ve Latin harfleri ile simgeleriyle aynı tarzdadır. Basitleştirilmiş Çince ile kurulan Omarchy onunla başlar; dili sonradan değiştirmek yazı tipini değiştirmez. Han karakterlerini anakara Çin'in biçimleriyle kendisi çizdiği için, yukarıdaki biçim ayarı ve bir sayfanın veya belgenin metnini etiketlediği dil yalnızca yedek yazı tiplerine ulaşır: Maple Mono'nun tek aralıklı yazı tipi olduğu her yerde, tek aralıklı metindeki Han karakterleri onun tarzıyla çizilir.
