# Fontlar

Omarchy her şey için tek bir monospace font kullanır: terminal, üst çubuk ve monospace isteyen başka her şey. Kutudan çıktığı hâliyle bu, JetBrainsMono Nerd Font'tur; yalnızca Basitleştirilmiş Çince ile yapılan bir kurulum Maple Mono CN ile başlar (aşağıya bakın).

![Neovim'de JetBrainsMono Nerd Font ile gösterilen Ruby kodu](images/fonts-jetbrainsmono.webp)

Bunu Omarchy menüsünde (`Super + Space`) _Appearance > Font_ altından değiştirirsiniz.

Listede başka popüler programlama fontları da bulunur: Cascadia Mono (CaskaydiaMono olarak), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (BitstromWera olarak), Iosevka ve Maple Mono CN. Henüz sizde olmayan birini seçerseniz Omarchy ona geçmeden önce onu indirir. Bunlar, üst çubuğun ve terminalin dayandığı simge gliflerini ekleyen Nerd Font sürümleriyle gelir.

## Çince, Japonca ve Korece

Çince, Japonca ve Korece birçok karakteri paylaşır, ancak bazılarını farklı çizer; bu yüzden aynı karakter bir okura doğru, bir başkasına yabancı görünür. _Setup > Region > Language_ altında bu dillerden birini veya onun giriş yöntemini seçmek, eşleşen biçimleri sizin için ayarlar.

Bunları kendiniz seçmek için bir terminalde şunlardan biriyle `omarchy font cjk` çalıştırın:

| Argüman | Biçimler |
| --- | --- |
| `jp` | Japonca |
| `kr` | Korece |
| `sc` | Basitleştirilmiş Çince |
| `tc` | Geleneksel Çince (Tayvan) |
| `hk` | Geleneksel Çince (Hong Kong) |
| `default` | Sistemin seçimi, yani Japonca biçimler |

Ne ayarlarsanız ayarlayın iki şey kendi biçimlerini korur: bir web sayfasının veya belgenin kendi diliyle işaretlediği metin ve dili bu üç dilden biriyken tüm masaüstü.

Çince gösteren bir terminal için Maple Mono CN kullanın. Han karakterlerini kendisi çizer; her biri tam iki hücre genişliğindedir ve Latin harfleri ile simgeleriyle aynı tarzdadır. Basitleştirilmiş Çince ile kurulan Omarchy onunla başlar ve dili sonradan değiştirmek fontu değiştirmez.

Maple Mono CN, Han karakterlerini her zaman Çin anakarasının biçimleriyle çizer. Bu yüzden monospace fontunuz olduğu her yerde monospace Han metni onun tarzında görünür; ne yukarıdaki biçim ayarı ne de bir sayfanın kendi dil etiketi bunu değiştirir. Bunlar yalnızca diğer fontlara etki eder.
