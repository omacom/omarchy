# Markalama

Ekran koruyucu ve Hakkında ekranının ikisi de metin karakterleriyle çizilmiş Omarchy logosunu gösterir. Bunu şirket logonuzla, kendi çalışmanızla ya da birkaç kelimeyle değiştirebilirsiniz. İkisi de Omarchy menüsünde (`Super + Space`) _Görünüm > Markalama_ altında değiştirilir.

### Ekran Koruyucu

Ekran koruyucunun logosunu _Görünüm > Markalama > Ekran Koruyucu_ altında değiştirin. Bu bir ASCII logosu, yani metni doğrudan düzenleyebilirsiniz, ama ona bir png veya svg görüntüsü de verebilirsiniz; Omarchy bunu ASCII'ye dönüştürür. Oldukça havalı görünüyor.

![Ekran koruyucunun Omarchy logosunu metin karakterleriyle canlandırması](images/branding-screensaver.webp)

O menüde üç giriş var:

- **Metni Düzenle**, düzenleyicinizde `~/.config/omarchy/branding/screensaver.txt` dosyasını açar. İstediğinizi yazın ya da yapıştırın: ASCII sanatı, adınız, kaba bir kelime. Kaydedip çıkın; ekran koruyucu, görebilmeniz için hemen devreye girer.
- **Görüntüden Ayarla**, bir png veya svg için dosya seçici açar, onu ASCII'ye dönüştürür ve sonucu size gösterir. Net silüete sahip logolar, fotoğraflardan çok daha iyi sonuç verir.
- **Varsayılanı Geri Yükle**, Omarchy logosunu geri getirir.

### Hakkında ekranı

Aynı üç seçenek, Omarchy menüsünden açtığınız _Hakkında_ ekranı için _Görünüm > Markalama > Hakkında_ altında bulunur ve birebir aynı şekilde çalışır. Dosya `~/.config/omarchy/branding/about.txt` dosyasıdır ve Hakkında penceresi her değişiklikten sonra açılır. Hakkında çalışması, ekran koruyucununkinden daha küçük bir boyuta dönüştürülür; çünkü ekranınızı doldurmak yerine bir pencereye sığmak zorundadır.

Pencere açıkken, parlak beyaz bir ışık bandı birkaç saniyede bir çalışmanın üzerinden geçer. İçindeki her karakter tek sütun genişliğinde olduğu sürece sizin çalışmanız da bunu alır; _Görüntüden Ayarla_ ile üretilen her şey de öyledir. Emoji veya çift genişlikli karakterlerle oluşturulmuş çalışmalar hareketsiz kalır; kendi fastfetch yapılandırmanızı korursanız ekran da öyle kalır. Bu bilerek yapılmıştır, bir hata değildir.

![Donanım ve yazılım ayrıntılarının yanında Omarchy logosunu gösteren Hakkında ekranı](images/branding-about.webp)

### Görüntüleri kendiniz dönüştürme

İki _Görüntüden Ayarla_ seçeneği de sadece `omarchy transcode ascii` komutunu çağırır; dönüştürme üzerinde denetim istiyorsanız bunu doğrudan çalıştırabilirsiniz:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

`--width` ve `--height` değerlerini terminal sütunları ve satırları cinsinden, `braille` (varsayılan ve çok daha ince ayrıntılı) ya da `block` olabilen bir `--mode` değerini, hangi piksellerin logonun parçası sayılacağına karar vermeye yarayan bir `--threshold` yüzdesini ve logonuz koyu bir arka plan üzerinde açık renkli olduğunda kullanmak üzere `--invert` seçeneğini kabul eder. Bir dönüştürme lekeden ibaret çıkarsa, genellikle çevirmeniz gereken ayar eşik değeridir.

### Logo yerine kelimeler

`omarchy ascii`, metni Omarchy kelime işaretinin kendisinin de çizildiği FIGlet yazı tipi olan Delta Corps Priest 1 ile çizer; böylece bir ekran koruyucu resim göstermek yerine bir şey söyleyebilir:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Metni bağımsız değişken olarak alır ya da hiç verilmezse bir pipe üzerinden okur. Yazı tipinde yalnızca harfler ve boşluklar var, rakam ya da noktalama işareti yok; bu yüzden başka her şey dışarıda bırakılır ve komut hangi karakterleri attığını size söyler.
