# Arka Planlar

Her tema kendi arka plan setiyle birlikte gelir. Mevcut temanız için olanlar arasından seçim yapmak için `Super + Ctrl + W` tuşlarına basın. Kendine ait arka planı olmayan bir tema, renklerinden çizilen bir arka plan alır: temanın arka plan rengi üzerinde, vurgu rengindeki Omarchy logosu.

## Kendi arka planınızı ekleme

Ekstra arka planlar tema başına tutulur, bu yüzden eklediğiniz bir arka plan yalnızca onu eklediğiniz temayla birlikte görünür. Bir tane eklemek için:

1. Omarchy menüsünde (`Super + Space`) _Görünüm > Arka Plan > Yükle_ yolunu izleyin. Bu, mevcut temanızın arka planlarının saklandığı klasörü açar.
2. Başka bir dosya yöneticisi başlatmak için `Super + Shift + F` tuşlarına basın, arka planınızı bulun ve buraya kopyalayın.
3. `Super + Ctrl + W` tuşlarına basın; arka planınız seçenekler arasına eklenir.

Hiç arka planı olmayan bir temaya kendi arka planınızı eklemek, çizilen logolu arka planın yerini alır.

[dharmx/walls](https://github.com/dharmx/walls) içinde özenle seçilmiş harika arka planlardan oluşan dev bir koleksiyon bulabilirsiniz.

## Video arka planları

Arka planlar hareketsiz görsellerin yanı sıra videolar da olabilir. Aynı klasöre bir `mp4`, `m4v`, `mov`, `webm`, `mkv` veya `avi` dosyası bırakın; dosya görsellerin yanında görünür.

Videolar OWE duvar kağıdı motoru tarafından oynatılır. Motor, videoyu tüm monitörler için bir kez çözer, sesini varsayılan ses çıkışından çalar ve hiçbir şey onu göremediğinde oynatmayı durdurur. Video duvar kağıdı yine de hareketsiz bir duvar kağıdından çok daha fazla güç harcar.

Kilit ekranı, video arka planın hareketsiz bir karesini gösterir; tıpkı animasyonlu bir GIF'in hareketsiz bir karesini gösterdiği gibi.

## Giriş videoları ve döngüler

Bir tema, hareketsiz bir arka plana iki tür eşlikçi video verebilir. İkisi de arka plan seçicisinde görünmez.

| | Giriş | Döngü |
| --- | --- | --- |
| Nedir | Bir kez oynatılan, ardından hareketsiz görsele dönen kısa bir video | Aynı resmin, hareketsiz görselin yerine gösterilen, sürekli hareket eden sakin bir sürümü |
| `backgrounds/road.webp` için dosya | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Ne zaman oynatılır | Açılışta, o arka planın seçili olduğu bir temaya geçildiğinde ve o arka plan seçildiğinde. Bir tema yenilendiğinde oynatılmaz. | Her zaman; varsa giriş videosundan sonra. Pildeyken bunun yerine hareketsiz görsel gösterilir ve fişe taktığınızda döngü geri gelir. |

_Görünüm > Animasyonları Kapat_ seçeneğini seçmek hem giriş videolarını hem de döngüleri kapatır ve Omarchy bunu sanal makinede varsayılan olarak yapar. Yalnızca giriş videolarını kapatmak için `omarchy theme bg intro toggle` komutunu çalıştırın.
