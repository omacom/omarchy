# Pencereler ve Çalışma Alanları

Omarchy döşemeli bir masaüstüdür: pencereler üst üste binmek yerine ekranı dolduracak şekilde kendilerini düzenler ve sen onlar arasında ve çalışma alanları (sanal masaüstleri) arasında klavyeden hareket edersin. Omarchy'de her şey klavye üzerinden olur. _HER ŞEY!_

Sistem ilk açıldığında, üst çubuk ve dock ile birlikte boş bir çalışma alanı alırsın ve dock'taki bir uygulamaya ya da üst çubuktaki Omarchy logosuna tıklayabilirsin. Ama hızlı yol, Omarchy menüsünü ortaya çıkarmak için `Super + Space` tuşlarına basmaktır ve buradan hemen hemen her şeyi yapabilirsin.

![Yukarıda üst çubuk ve aşağıda sabitlenmiş uygulamaların dock'u ile boş bir çalışma alanı](images/navigation-dock.webp)

Ama Omarchy menüsü, sistemi çoğu zaman çalıştırmanın ana yolu olarak bile tasarlanmadı. Bundan daha hızlı olabilirsin! En önemli uygulamaların tümü doğrudan ayrı kısayol tuşlarına bağlıdır. Terminali `Super + Return` ile ve bir tarayıcıyı `Super + Shift + Return` ile başlatırsın. Birini diğerinin ardından yapmayı dene ve Hyprland'in döşemesinin sihrini iş başında göreceksin:

![Yan yana döşenmiş bir tarayıcı ve bir terminal](images/navigation-browser-terminal.webp)

Ardından onları yan yana yerine üst üste istiflemek için `Super + J` tuşlarına basabilirsin:

![Terminalin üstüne istiflenmiş tarayıcı](images/navigation-stacked.webp)

Onları yan yana konumlarına geri döndürmek için tekrar `Super + J` tuşlarına bas. Ardından pencereleri takas etmek için tarayıcıdayken `Super + Shift + Arrow Right` tuşlarını dene.

Şimdi Activity Monitor'ü başlatmak için `Super + Shift + T` tuşlarını dene. Bu, sürükleyebileceğin bir başlık çubuğu ve onu simge durumuna küçültme, ekranı kaplama, döşeme ve kapatma düğmeleriyle birlikte yüzen bir pencere olarak görünecektir. Her yüzen pencere, nerede olursa olsun bir tane alır. Onu döşeme düğmesini kullanarak ya da `Super + T` ile döşeyebilirsin (ve tekrar yüzen hale getirmek için buna tekrar basabilirsin, çünkü döşenmiş bir pencerenin başlık çubuğu yoktur). Şimdi dosya yöneticisini açmak için `Super + Shift + F` tuşlarına bas. Düzenli bir dörtlü kurulumun olacak:

![Dört döşenmiş pencere: tarayıcı, terminal, activity monitor ve dosya yöneticisi](images/navigation-fourway-tiling.webp)

### Etrafta dolaşma

Bunlar tüm gün kullanacağın kısayol tuşlarıdır. Tam liste [kısayol tuşları](10-hotkeys.md) içindedir ve `Super + K` bunu ekranda gösterir.

| Kısayol tuşu | İşlev |
| --- | --- |
| `Super + Arrow` | Odağı o yöndeki pencereye taşı. İmleç onun merkezine hareket eder ve bir ekranın kenarında odak o taraftaki monitöre devam eder |
| `Super + Shift + Arrow` | Pencereyi o yöndeki pencereyle takas et |
| `Super + 2` | İkinci çalışma alanına git |
| `Super + Shift + 2` | Odaktaki pencereyi ikinci çalışma alanına taşı (`Super + Shift + 1` onu geri taşır) |
| `Super + Shift + Alt + 2` | Odaktaki pencereyi ona geçmeden ikinci çalışma alanına taşı |
| `Super + W` or `Super + Q` | Pencereyi kapat |
| `Ctrl + Alt + Delete` | Tüm pencereleri kapat |
| `Super + F` | Tam ekran |
| `Super + Alt + F` | Üst çubuğu koruyarak tam genişlik |
| `Super + Ctrl + F` | Pencere içinde tam ekran (YouTube için iyidir!) |

`Super` tuşunu basılı tutar ve fareyle bir pencereye tıklarsan, onun nerede durduğunu yeniden düzenleyebilirsin. `Super` tuşunu basılı tutar ve farede sağ düğmeyi kullanırsan, pencereyi serbestçe yeniden boyutlandırabilirsin.

### Birden fazla monitör

Birden fazla monitörle, her monitörün kendine ait 1'den 10'a kadar çalışma alanları vardır ve her monitörün üst çubuğu kendi çalışma alanlarını ve gösterdiğini gösterir.

- `Super + 2` üzerinde olduğun monitörün ikinci çalışma alanına gider.
- `Super + Tab` üzerinde olduğun monitördeki çalışma alanları arasında dolaşır.
- `Super + Shift + Ctrl + Arrows` üzerinde olduğun pencereyi o yöndeki monitöre, onun gösterdiği çalışma alanına taşır.
- `Super + Shift + Alt + Arrows` üzerinde olduğun çalışma alanını o yöndeki monitöre taşır, orada boşsa aynı numarayı alır.

Bir monitör, fişini çektiğinde çalışma alanlarını korur: başka bir ekranınkine katılırlar, onun zaten sahip olduklarının ardından numaralandırılırlar ve monitör geri döndüğünde eski numaralarına geri dönerler.

### Dwindle'a karşı kaydırmalı düzen

Omarchy'nin varsayılan düzeni dwindle olarak adlandırılır. Tek bir çalışma alanında açtığın tüm pencereleri, onları küçültmek zorunda kalsa bile her zaman görünür tutar.

![Bir çalışma alanını paylaşan üç pencereyle dwindle düzeni](images/navigation-dwindle-layout.webp)

Ama bir çalışma alanını, pencerelerin ekranın görünür kenarının ötesinde yan yana sıralandığı kaydırmalı düzene dönüştürmeyi de seçebilirsin. Ya da onu, pencerelerin serbestçe üst üste bindiği ve onları kendinin yerleştirdiği yüzen düzene getirebilirsin.

![İki tam yükseklikte pencere ve çalışma alanı düzeninin kaydırmalı olarak ayarlandığına dair bir bildirim içeren kaydırmalı düzen](images/navigation-scrolling-layout.webp)

`Super + L` tuşlarına basmak tek bir çalışma alanını yüzen yapar, tekrar basmak onu kaydırmalı yapar ve üçüncü bir basış onu dwindle'a geri döndürür. `Super + Alt + L` bunların içinden diğer yönde gider.

Üst çubuk, üzerinde olduğun çalışma alanını düzeniyle işaretler: dwindle için bir kare, yüzen için bir üçgen ve kaydırmalı için bir daire. O işarete tıklamak da düzeni dolaştırır ve buna sahip dizüstü bilgisayarlardaki ekran tuşu da aynısını yapar.

Seçim çalışma alanı başınadır ve kalıcıdır. Yani 1. çalışma alanını gezinmek için dwindle'da ve 2. çalışma alanını kod için kaydırmalıda tutabilirsin ve bir yeniden başlatmadan sonra bu şekilde geri gelirler.

Zaten yüzen bir pencere (`Super + T` ile dışarı çıkardığın bir pencere ya da her zaman yüzen açılan bir uygulama), çalışma alanı döşemeye geri döndüğünde yüzen kalır.

### Varsayılan düzen

Yeni çalışma alanları ve `Super + L` ile kendilerine ait bir düzen vermediklerin, varsayılan düzeni kullanır. Onu _Görünüm > Çalışma Alanı Düzeni_ altında seç: Döşeme, Yüzen veya Kaydırmalı. `omarchy hyprland workspace layout default scrolling` bunu bir terminalden ayarlar.

Varsayılanı değiştirmek, penceresi olmayan her çalışma alanını ona sıfırlar, üzerinde pencereler olan biri ise sahip olduğu düzeni korur. Dock'a simge durumuna küçültülmüş bir pencere hâlâ terk ettiği çalışma alanında bir pencere olarak sayılır.

### Yüzen çalışma alanları

Yüzen bir çalışma alanı geleneksel bir masaüstü gibi çalışır: pencereler üst üste biner ve onları kendin taşır ve boyutlandırırsın. Her pencere, simge durumuna küçültme, ekranı kaplama, döşeme ve kapatma düğmeleriyle temanın renklerinde bir başlık çubuğu alır.

![Üst üste binen pencerelerle, her biri başlık çubuğu ve simge durumuna küçültme, ekranı kaplama, döşeme ve kapatma düğmeleri içeren yüzen bir çalışma alanı](images/navigation-floating-workspace.webp)

- Öne getirmek için bir pencereye tıkla.
- Onu herhangi bir kenardan ya da köşeden yeniden boyutlandır.
- Üst çubuğu görünür tutarken pencereyi ekranı kaplayacak şekilde büyütmek için bir başlık çubuğuna çift tıkla ve eski boyutunu geri almak için tekrar çift tıkla.
- `Super + M` de odaktaki pencereyi simge durumuna küçültür. Simge durumuna küçültülmüş bir pencere dock'ta bekler; onu geri getirmek için uygulamasına tıkla.

Chrome ve diğer Chromium tabanlı tarayıcılar aynı başlık çubuğunu alır, çünkü Omarchy onları sistem başlık çubuğunu kullanmaya ayarlar. Kendi çerçevesine geri çevirdiğin bir tarayıcı başlık çubuğunu atlar ve bunun yerine kendi başlığını kullanır; `Super + Alt + F` onu ekranı kaplatır ve `Super + M` onu simge durumuna küçültür.

### Dock

Her çalışma alanının, sabitlenmiş uygulamaların, çalışan her şeyin ve her uygulamanın bir ızgarasını açan bir uygulamalar düğmesinin bulunduğu bir dock'u vardır. `Super + Alt + Space` ve Omarchy menüsündeki _Uygulamalar_ da o ızgarayı açar. Dock, bir çalışma alanı boşken dışarıda kalır ve çalışma alanının bir penceresi olduğunda, işaretçi kenarına ulaşana kadar gizlenir. Tam ekran bir pencere onu tamamen gizler.

![İki döşenmiş pencerenin, dosya yöneticisi ve Neovim'in üzerinde gösterilen dock](images/navigation-dock-windows.webp)

![Bir arama alanı ve yüklü her uygulama için bir simge içeren uygulamalar ızgarası](images/navigation-apps-grid.webp)

| Bunu yap | Amacı |
| --- | --- |
| Bir uygulamaya tıkla | Onu aç ya da penceresini öne getir. Pencereleri arasında dolaşmak için tekrar tıkla |
| Bir uygulamaya orta tıkla | Yeni bir pencere aç |
| Bir uygulamaya sağ tıkla | Onu dock'ta tut, dock'tan çıkar ya da ondan çık |
| Bir simgeyi dock boyunca sürükle | Onu taşı. Çalışan bir uygulamayı diğerlerinin arasına sürüklemek onu orada tutar |
| Uygulamalar düğmesini ekranın başka bir kenarına doğru sürükle | Dock'u oraya taşı |
| Uygulamalar düğmesine sağ tıkla | _Konum_, _Düzen_, _Görünürlük_ ve _Arka Plan_ ayarla |
| Izgaradaki bir uygulamaya sağ tıkla ya da `Delete` tuşuna bas | Onu kaldır |

Birkaç uygulama bir tıklamaya farklı yanıt verir. Files yalnızca üzerinde olduğun çalışma alanından bir pencereyi geri getirir ve aksi takdirde yeni bir tane açar. Terminal ve Agent her zaman başka bir pencere başlatır, ancak simge durumuna küçültülmüş bir pencere önce geri gelir. Dock'ta tuttuğun uygulamalar, çalışmadıkları sırada soluktur.

Uygulamalar düğmesinin menüsü, Omarchy menüsündeki _Görünüm_ ve bir terminaldeki komutların tümü aynı ayarları değiştirir:

| Ayar | Ne yapar | Omarchy menüsünde | Bir terminalden |
| --- | --- | --- | --- |
| _Konum_ | Dock'un oturduğu ekran kenarını seçer | _Görünüm > Dock > Konum_ | `omarchy dock position left` |
| _Düzen_ | [varsayılan düzeni](#the-default-layout) ayarlar | _Görünüm > Çalışma Alanı Düzeni_ | `omarchy hyprland workspace layout default scrolling` |
| _Görünürlük_ | Dock'u her zaman açık tutar, ilk uygulamanın onu gizlemesini sağlar ya da onu her zaman gizli tutar | _Görünüm > Dock > Görünürlük_ | `omarchy dock visibility always` |
| _Arka Plan_ | Simgeleri her zaman _Cam Gibi_ ya da _Şeffaf_ tutar | _Görünüm > Dock > Arka Plan_ | `omarchy dock background glassy` |

Bir arka plan ayarlamadıkça, simgeler boş bir çalışma alanında çıplak durur ve çalışma alanının bir penceresi olduğunda arkalarındaki her şeyi bulanıklaştıran cam gibi bir raf üzerinde durur.

Dock'u kapatmak için _Görünüm > Dock > Görünürlük > Devre Dışı Bırak_ seçeneğini ya da `omarchy dock visibility off` komutunu kullan.

### Masaüstü simgeleri

Masaüstü geldiği gibi çıplaktır. _Görünüm > Masaüstü Simgeleri_, bilgisayarın, ev klasörün, belgelerin, diskin, ağın, tarayıcın, terminalin, ayarların ve çöpün için onun sol ya da sağ tarafına simgeler yerleştirir. Açmak için birine çift tıkla.

Yalnızca bazılarına sahip olmak için, istediklerini sırayla adlandır:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Pencereleri gruplama

Bir grup, sekmeler gibi tek bir döşemeyi paylaşan birkaç penceredir. `Super + G` kullanarak pencereleri gruplarsın. Bir grubun içinde olduğunda, bu etkinken başlattığın her pencere gruba ait olacaktır. `Super + Ctrl + Arrow Left/Right` kullanarak ya da sırayla gruplanmış pencerelere doğrudan gitmek için `Super + Alt + 1/2/3/4` kullanarak bu gruplanmış pencereler arasında hareket edebilirsin.

Bir pencereyi `Super + Alt + G` ile grubun dışına taşıyabilir ya da tekrar `Super + G` tuşlarına basarak tüm grubu dağıtabilirsin. Son olarak, grubun dışındaki pencereleri `Super + Alt + Arrows` ile onun içine taşıyabilirsin.

### Pencereleri dışarı çıkarma

Bir pencereyi `Super + O` ile çalışma alanı yerleşiminin dışına çıkarabilirsin. Bu, onu gittiğin her çalışma alanında seni takip eden yüzen bir pencere olarak sabitler. Video oynatıcılar ve benzerleri için harikadır.

![İki döşenmiş pencerenin üzerinde dışarı çıkarılmış ve yüzen activity monitor](images/navigation-popped-window.webp)

### Scratchpad çalışma alanı

Şu anda üzerinde olduğun çalışma alanının üzerine binen özel, tam boyutlu bir scratchpad çalışma alanı vardır. Üzerindekilere `Super + S` kullanarak erişirsin ve pencereleri oraya `Super + Alt + S` kullanarak yerleştirirsin.

Mevcut çalışma alanından ayrılmadan hızlıca etkileşim kurmak istediğin kontroller ya da bir terminal için iyi çalışır.

### Quake konsolu

Son olarak, şu anda üzerinde olduğun çalışma alanının üzerine aşağı açılan yarım yükseklikte bir Quake konsolu vardır. Onu `Super + the key above Tab` (ABD düzenlerinde grave) ile açıp kapatırsın ve `Super + Shift + the key above Tab` kullanarak oraya bir pencere yerleştirirsin.

İlk açıldığında, varsayılan [agent](32-ai.md) aracını başlatır ya da henüz birini seçmediysen senden birini seçmeni ister. Konsol tek bir pencere tutarken, ekranı kaplamak yerine ortalanmış bir panel olarak aşağı açılır. Üzerine ikinci bir uygulama koyarsan tam genişliğe geri döner, böylece ikisinin yan yana oturacak yeri olur.

Bir pencereyi scratchpad'den ya da konsoldan taşımak için, onu `Super + Shift + 1` gibi bir şeyle doğrudan başka bir çalışma alanına gönder.

### Alışmak biraz zaman alır!

Masaüstünde bu şekilde gezinmeye alışmak biraz zaman alır, ama alıştığında geleneksel fareyle sürülen bir masaüstü deneyimine geri dönmek zor olacaktır!
