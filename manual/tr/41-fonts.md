# Yazı Tipleri

Omarchy her şey için tek bir tek aralıklı yazı tipi kullanır: terminal, üst çubuk ve tek aralıklı yazı tipi isteyen başka her şey. Kutudan çıktığı haliyle bu, JetBrainsMono Nerd Font'tur; Basitleştirilmiş Çince bir kurulum hariç, o Maple Mono CN ile başlar (aşağıya bakın).

![Neovim'de JetBrainsMono Nerd Font ile Ruby kodu](images/fonts-jetbrainsmono.webp)

Bunu Omarchy menüsünde (`Super + Space`) _Görünüm > Yazı Tipi_ altından değiştirin.

Diğer popüler programlama yazı tiplerini _Görünüm > Yazı Tipi > Yükle_ yoluyla yükleyin: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka ve Maple Mono CN, hepsi tek tık uzağınızda. Bunlar, üst çubuğun ve terminalin dayandığı simge gliflerini ekleyen Nerd Font sürümleriyle gelir. Birini yüklemek tüm sistemi de ona geçirir ve _Görünüm > Yazı Tipi_ altından istediğiniz zaman geri dönebilirsiniz.

## Çince, Japonca ve Korece

Çince, Japonca ve Korece birçok karakteri paylaşır ancak bazılarını farklı çizer, bu yüzden aynı karakter bir okuyucuya doğru, diğerine yabancı görünür. _Kurulum > Bölge > Dil_ altında bu dillerden birini veya onun giriş yöntemini seçmek, eşleşen biçimleri sizin için ayarlar.

Bunları kendiniz seçmek için bir terminalde şunlardan biriyle `omarchy font cjk` çalıştırın:

| Argüman | Biçimler |
| --- | --- |
| `jp` | Japonca |
| `kr` | Korece |
| `sc` | Basitleştirilmiş Çince |
| `tc` | Geleneksel Çince (Tayvan) |
| `hk` | Geleneksel Çince (Hong Kong) |
| `default` | Sistemin tercihi, yani Japonca biçimleri |

Siz ne ayarlarsanız ayarlayın iki şey kendi biçimlerini korur: bir web sayfasının veya belgenin kendi diliyle işaretlediği metin ve dili bu üç dilden biriyken tüm masaüstü.

Çince gösteren bir terminal için Maple Mono CN kullanın. Han karakterlerini kendisi çizer, her biri tam iki hücre genişliğindedir ve Latin harfleri ve simgeleriyle aynı tarzdadır. Basitleştirilmiş Çince olarak kurulan Omarchy onunla başlar ve dili sonradan değiştirmek yazı tipini değiştirmez.

Maple Mono CN, Han karakterlerini her zaman Çin anakarasının biçimleriyle çizer. Bu yüzden tek aralıklı yazı tipiniz olduğu her yerde tek aralıklı Han metni onun tarzında görünür ve bunu ne yukarıdaki biçimler ayarı ne de bir sayfanın kendi dil etiketi değiştirir. Bunlar yalnızca diğer yazı tiplerine ulaşır.
