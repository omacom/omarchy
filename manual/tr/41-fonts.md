# Yazı Tipleri

Omarchy her şey için tek bir monospace yazı tipi kullanır: terminal, üst çubuk ve monospace yazı tipi isteyen her şey. Varsayılan olarak bu JetBrainsMono Nerd Font'tur; Basitleştirilmiş Çince bir kurulum ise istisnadır ve Maple Mono CN ile başlar (aşağıya bakın).

![Neovim, JetBrainsMono Nerd Font ile Ruby kodu gösteriyor](images/fonts-jetbrainsmono.webp)

Bunu Omarchy menüsünde (`Super + Space`) _Görünüm > Yazı Tipi_ altından değiştirin.

Diğer popüler programlama yazı tiplerini _Kurulum > Stil > Yazı Tipi_ üzerinden kurun: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka ve Maple Mono CN tek tıklamayla kurulabilir. Bunlar, üst çubuğun ve terminalin dayandığı simge gliflerini ekleyen Nerd Font sürümleriyle gelir. Birini kurmak tüm sistemi de ona geçirir ve istediğiniz zaman _Görünüm > Yazı Tipi_ altından geri dönebilirsiniz.

## Çince, Japonca ve Korece

Çince, Japonca ve Korece birçok karakteri paylaşır ancak bazılarını farklı çizer; bu yüzden aynı karakter bir okuyucuya doğru, diğerine yabancı görünür. _Kurulum > Bölge > Dil_ altında bu dillerden birini veya onun giriş yöntemini seçmek, eşleşen biçimleri sizin için ayarlar.

Bunları kendiniz seçmek için bir terminalde şunlardan biriyle `omarchy font cjk` komutunu çalıştırın:

| Argüman | Biçimler |
| --- | --- |
| `jp` | Japonca |
| `kr` | Korece |
| `sc` | Basitleştirilmiş Çince |
| `tc` | Geleneksel Çince (Tayvan) |
| `hk` | Geleneksel Çince (Hong Kong) |
| `default` | Sistemin seçimi; bu Japonca biçimlerdir |

Ne ayarlarsanız ayarlayın, iki şey kendi biçimlerini korur: bir web sayfasının veya belgenin kendi diliyle işaretlediği metin ve dili bu üçünden biri olduğu sürece masaüstünün tamamı.

Çince gösteren bir terminal için Maple Mono CN kullanın. Han karakterlerini kendisi çizer; her biri tam olarak iki hücre genişliğindedir ve Latin harfleriyle simgeleriyle aynı stildedir. Basitleştirilmiş Çince olarak kurulan Omarchy onunla başlar ve dili sonradan değiştirmek yazı tipini değiştirmez.

Maple Mono CN, Han karakterlerini her zaman Çin anakarasının biçimleriyle çizer. Dolayısıyla monospace yazı tipiniz olduğu her yerde monospace Han metni onun tarzında görünür ve ne yukarıdaki biçimler ayarı ne de bir sayfanın kendi dil etiketi bunu değiştirir. Bunlar yalnızca diğer yazı tiplerine ulaşır.
