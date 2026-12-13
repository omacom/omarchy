# Arka Planlar

Her tema kendi arka plan setiyle birlikte gelir. Mevcut temanız için olanlar arasında seçim yapmak için `Super + Ctrl + W` tuşlarına basın. Kendi arka planı olmayan bir tema, renklerinden üretilmiş bir tane alır: temanın arka plan rengi üzerinde, vurgu renginde Omarchy logosu.

## Kendi arka planlarınızı ekleme

Ekstra arka planlar tema başına tutulur, yani eklediğiniz bir arka plan yalnızca eklediğiniz temayla birlikte görünür. Bir tane eklemek için:

1. Omarchy menüsünde (`Super + Space`) _Install > Style > Background_ yoluna gidin. Bu, mevcut temanızın arka planlarının saklandığı klasörü açar.
2. Başka bir dosya yöneticisi başlatmak için `Super + Shift + F` tuşlarına basın, arka planınızı bulun ve buraya kopyalayın.
3. `Super + Ctrl + W` tuşlarına basın; arka planınız seçeneklere dahil edilir.

Hiç arka planı olmayan bir temaya kendi arka planınızı eklemek, çizilmiş logo arka planının yerini alır.

Harika özenle seçilmiş arka planlardan oluşan devasa bir koleksiyonu [dharmx/walls](https://github.com/dharmx/walls) adresinde bulabilirsiniz.

## Video arka planlar

Arka planlar sabit görüntüler olabileceği gibi videolar da olabilir. Aynı klasöre bir `mp4`, `m4v`, `mov`, `webm`, `mkv` veya `avi` dosyası bırakın; görüntülerle birlikte görünür.

Videolar OWE duvar kağıdı motoru tarafından oynatılır. Videoyu tüm monitörler için bir kez çözer, sesini varsayılan ses çıkışından oynatır ve hiçbir şey onu göremediğinde oynatmayı durdurur. Bir video duvar kağıdı, sabit bir duvar kağıdından hâlâ çok daha fazla güç tüketir.

Kilit ekranı, bir video arka planın sabit bir karesini gösterir; tıpkı animasyonlu bir GIF'in sabit bir karesini gösterdiği gibi.

## İntrolar ve döngüler

Bir tema, sabit bir arka plana iki tür eşlik videosu verebilir. İkisi de arka plan seçicide görünmez.

| | İntro | Döngü |
| --- | --- | --- |
| Nedir | Bir kez oynatılan, sonra sabit görüntüye dönen kısa bir video | Aynı resmin sürekli hareket eden sessiz bir sürümü, sabit görüntünün yerine gösterilir |
| `backgrounds/road.webp` için dosya | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Ne zaman oynatılır | Açılışta, o arka planın seçili olduğu bir temaya geçildiğinde ve o arka plan seçildiğinde. Bir tema yenilenirken oynatılmaz. | Her zaman, varsa introdan sonra. Pildeyken bunun yerine sabit görüntü gösterilir ve fişe taktığınızda döngü geri gelir. |

_Appearance > Animations Off_ seçeneğini seçmek hem introları hem de döngüleri kapatır ve Omarchy bunu bir sanal makinede varsayılan olarak yapar. Yalnızca introları kapatmak için `omarchy theme bg intro toggle` komutunu çalıştırın.
