# Pencereler ve Çalışma Alanları

Omarchy döşeyen bir masaüstüdür: pencereler üst üste binmek yerine ekranı dolduracak şekilde kendilerini düzenler ve siz de klavyeden aralarında ve çalışma alanları (sanal masaüstleri) arasında geçiş yaparsınız. Omarchy'de her şey klavyeyle olur. _HER ŞEY!_

Sistem ilk açıldığında, üst çubuk ve dock ile birlikte boş bir çalışma alanı karşınıza gelir ve dock'taki bir uygulamaya ya da üst çubuktaki Omarchy logosuna tıklayabilirsiniz. Ama hızlı yol, Omarchy menüsünü göstermek için `Super + Space` tuşlarına basmaktır ve buradan neredeyse her şeyi yapabilirsiniz.

![Üstte üst çubuk ve altta sabitlenmiş uygulamaların dock'u ile boş bir çalışma alanı](images/navigation-dock.webp)

Ama Omarchy menüsü, sistemi çoğu zaman çalıştırmanın ana yolu olarak bile tasarlanmadı. Bundan daha hızlı olabilirsiniz! En önemli uygulamaların tümü doğrudan ayrı kısayol tuşlarına bağlıdır. Terminali `Super + Return` ile ve bir tarayıcıyı `Super + Shift + Return` ile başlatırsınız. Birbiri ardına birini sonra diğerini denerseniz, Hyprland'in döşeme sihrini iş başında göreceksiniz:

![Yan yana döşenmiş bir tarayıcı ve bir terminal](images/navigation-browser-terminal.webp)

Sonra yan yana yerine üst üste dizmek için `Super + J` tuşlarına basabilirsiniz:

![Tarayıcı terminalin üzerine dizilmiş](images/navigation-stacked.webp)

Yan yana konumlarına döndürmek için `Super + J` tuşlarına tekrar basın. Sonra tarayıcıdayken pencereleri takas etmek için `Super + Shift + Arrow Right` tuşlarını deneyin.

Şimdi Activity Monitor'ü başlatmak için `Super + Shift + T` tuşlarını deneyin. Bu, sürükleyebileceğiniz bir başlık çubuğu ve simge durumuna küçültme, ekranı kaplama, döşeme ve kapatma düğmeleriyle birlikte yüzen bir pencere olarak görünür. Her yüzen pencere, nerede olursa olsun bir tane alır. Döşeme düğmesini ya da `Super + T` kullanarak döşeyebilirsiniz (ve tekrar basarsanız yine yüzen hale gelir, çünkü döşenmiş bir pencerenin başlık çubuğu yoktur). Şimdi dosya yöneticisini açmak için `Super + Shift + F` tuşlarına basın. Düzenli bir dörtlü kurulumunuz olacak:

![Dört döşenmiş pencere: tarayıcı, terminal, etkinlik izleyici ve dosya yöneticisi](images/navigation-fourway-tiling.webp)

### Gezinme

Bunlar gün boyu kullanacağınız kısayollar. Tam liste [kısayollar](10-hotkeys.md) içinde ve `Super + K` bunu ekranda gösterir.

| Kısayol | İşlev |
| --- | --- |
| `Super + Arrow` | Odağı o yöndeki pencereye taşır. İmleç onun merkezine gider ve ekranın kenarında odak o taraftaki monitöre devam eder |
| `Super + Shift + Arrow` | Pencereyi o yöndeki pencereyle takas eder |
| `Super + 2` | İkinci çalışma alanına git |
| `Super + Shift + 2` | Odaktaki pencereyi ikinci çalışma alanına taşır (`Super + Shift + 1` onu geri taşır) |
| `Super + Shift + Alt + 2` | Odaktaki pencereyi ona geçmeden ikinci çalışma alanına taşır |
| `Super + W` veya `Super + Q` | Pencereyi kapatır |
| `Ctrl + Alt + Delete` | Tüm pencereleri kapatır |
| `Super + F` | Tam ekran |
| `Super + Alt + F` | Üst çubuğu koruyarak tam genişlik |
| `Super + Ctrl + F` | Pencere içinde tam ekran (YouTube için iyidir!) |

`Super` tuşunu basılı tutup fareyle bir pencereye tıklarsanız, oturduğu yeri yeniden düzenleyebilirsiniz. `Super` tuşunu basılı tutup farenin sağ düğmesini kullanırsanız, pencereyi serbestçe yeniden boyutlandırabilirsiniz.

### Birden fazla monitör

Birden fazla monitörle, her monitörün kendine ait 1'den 10'a kadar çalışma alanları vardır ve her monitörün üst çubuğu kendi çalışma alanlarını ve gösterdiğini gösterir.

- `Super + 2` üzerinde bulunduğunuz monitörün ikinci çalışma alanına gider.
- `Super + Tab` üzerinde bulunduğunuz monitördeki çalışma alanları arasında geçiş yapar.
- `Super + Shift + Ctrl + Arrows` üzerinde bulunduğunuz pencereyi o yöndeki monitöre, onun gösterdiği çalışma alanına taşır.
- `Super + Shift + Alt + Arrows` üzerinde bulunduğunuz çalışma alanını o yöndeki monitöre taşır, orada boşsa aynı numarayı alır.

Bir monitör fişini çektiğinizde çalışma alanlarını korur: başka bir ekranınkine katılırlar, onun zaten sahip olduklarının ardından numaralandırılırlar ve monitör geri döndüğünde eski numaralarıyla geri dönerler.

### Dwindle ile kaydırmalı düzen

Omarchy'nin varsayılan düzeni dwindle olarak adlandırılır. Tek bir çalışma alanında açtığınız tüm pencereleri, onları küçültmek zorunda kalsa bile her zaman görünür tutar.

![Tek bir çalışma alanını paylaşan üç pencereyle dwindle düzeni](images/navigation-dwindle-layout.webp)

Ama bir çalışma alanını, pencerelerin yan yana, ekranın görünür kenarının ötesinde dizildiği kaydırmalı düzene dönüştürmeyi de seçebilirsiniz. Ya da onu, pencerelerin serbestçe üst üste bindiği ve onları kendiniz yerleştirdiğiniz yüzen düzene getirebilirsiniz.

![İki tam yükseklikli pencere ve çalışma alanı düzeninin kaydırmalı olarak ayarlandığına dair bir bildirimle kaydırmalı düzen](images/navigation-scrolling-layout.webp)

`Super + L` tuşlarına basmak tek bir çalışma alanını yüzen yapar, tekrar basmak kaydırmalı yapar ve üçüncü basış onu dwindle'a döndürür. `Super + Alt + L` bunlardan diğer yönde geçer.

Üst çubuk, üzerinde bulunduğunuz çalışma alanını düzeniyle işaretler: dwindle için bir kare, yüzen için bir üçgen ve kaydırmalı için bir daire. O işarete tıklamak da düzeni değiştirir ve aynısını bir tane olan dizüstü bilgisayarlardaki ekran tuşu da yapar.

Seçim çalışma alanı başınadır ve kalıcıdır. Yani 1. çalışma alanını gezinmek için dwindle'da ve 2. çalışma alanını kod için kaydırmalıda tutabilirsiniz ve yeniden başlatmadan sonra o şekilde geri gelirler.

Zaten yüzen bir pencere (`Super + T` ile dışarı çıkardığınız ya da her zaman yüzen açılan bir uygulama) çalışma alanı döşemeye geri döndüğünde yüzer durumda kalır.

### Varsayılan düzen

Yeni çalışma alanları ve `Super + L` ile kendine ait bir düzen vermediğiniz tüm çalışma alanları varsayılan düzeni kullanır. Onu _Görünüm > Çalışma Alanı Düzeni_ altında seçin: Döşeme, Yüzen veya Kaydırmalı. `omarchy hyprland workspace layout default scrolling` bunu bir terminalden ayarlar.

Varsayılanı değiştirmek, penceresi olmayan her çalışma alanını ona sıfırlar, üzerinde pencereler olan ise sahip olduğu düzeni korur. Dock'a küçültülmüş bir pencere, ayrıldığı çalışma alanında hâlâ bir pencere sayılır.

### Yüzen çalışma alanları

Yüzen bir çalışma alanı geleneksel bir masaüstü gibi çalışır: pencereler üst üste biner ve onları kendiniz taşır ve boyutlandırırsınız. Her pencere, temanızın renklerinde, simge durumuna küçültme, ekranı kaplama, döşeme ve kapatma düğmeleri olan bir başlık çubuğu alır.

![Üst üste binen pencerelerle yüzen bir çalışma alanı, her birinde bir başlık çubuğu ve simge durumuna küçültme, ekranı kaplama, döşeme ve kapatma düğmeleri](images/navigation-floating-workspace.webp)

- Öne getirmek için bir pencereye tıklayın.
- Herhangi bir kenardan veya köşeden yeniden boyutlandırın.
- Üst çubuğu görünürde tutarken pencereyi büyütmek için bir başlık çubuğuna çift tıklayın ve eski boyutunu geri almak için tekrar çift tıklayın.
- `Super + M` de odaklanan pencereyi simge durumuna küçültür. Küçültülmüş bir pencere dock'ta bekler; geri getirmek için uygulamasına tıklayın.

Chrome ve diğer Chromium tabanlı tarayıcılar aynı başlık çubuğunu alır, çünkü Omarchy onları sistem başlık çubuğunu kullanmaya ayarlar. Kendi çerçevesine geri döndürdüğünüz bir tarayıcı başlık çubuğunu atlar ve bunun yerine kendi başlığını kullanır; `Super + Alt + F` onu büyütür ve `Super + M` onu simge durumuna küçültür.

### Dock

Her çalışma alanında, sabitlenmiş uygulamalarınız, çalışan her şey ve her uygulamanın bir ızgarasını açan bir uygulamalar düğmesi olan bir dock vardır. `Super + Alt + Space` ve Omarchy menüsündeki _Apps_ de o ızgarayı açar. Dock, bir çalışma alanı boşken dışarıda kalır ve çalışma alanında bir pencere olduğunda işaretçi kenarına ulaşana kadar gizlenir. Tam ekran bir pencere onu tamamen gizler.

![İki döşenmiş pencerenin üzerinde gösterilen dock, dosya yöneticisi ve Neovim](images/navigation-dock-windows.webp)

![Bir arama alanı ve yüklü her uygulama için bir simge içeren uygulamalar ızgarası](images/navigation-apps-grid.webp)

| Bunu yapın | Bunun için |
| --- | --- |
| Bir uygulamaya tıklayın | Onu açın ya da penceresini öne getirin. Pencereleri arasında geçiş yapmak için tekrar tıklayın |
| Bir uygulamaya orta tıklayın | Yeni bir pencere açın |
| Bir uygulamaya sağ tıklayın | Onu dock'ta tutun, çıkarın veya uygulamadan çıkın |
| Bir simgeyi dock boyunca sürükleyin | Onu taşıyın. Çalışan bir uygulamayı diğerlerinin arasına sürüklemek onu orada tutar |
| Uygulamalar düğmesini ekranın başka bir kenarına doğru sürükleyin | Dock'u oraya taşıyın |
| Uygulamalar düğmesine sağ tıklayın | _Konum_, _Düzen_, _Görünürlük_ ve _Arka Plan_ ayarlayın |
| Izgaradaki bir uygulamaya sağ tıklayın veya `Delete` tuşuna basın | Onu kaldırın |

Birkaç uygulama bir tıklamaya farklı yanıt verir. Files yalnızca üzerinde bulunduğunuz çalışma alanından bir pencereyi geri getirir ve aksi halde yeni bir tane açar. Terminal ve Agent her zaman başka bir pencere başlatır, ancak küçültülmüş bir pencere önce geri gelir. Dock'ta tuttuğunuz uygulamalar çalışmadıklarında soluktur.

Uygulamalar düğmesinin menüsü, Omarchy menüsündeki _Görünüm_ ve bir terminaldeki komutların tümü aynı ayarları değiştirir:

| Ayar | Ne yapar | Omarchy menüsünde | Bir terminalden |
| --- | --- | --- | --- |
| _Konum_ | Dock'un oturduğu ekran kenarını seçer | _Görünüm > Dock > Konum_ | `omarchy dock position left` |
| _Düzen_ | [Varsayılan düzeni](#the-default-layout) ayarlar | _Görünüm > Çalışma Alanı Düzeni_ | `omarchy hyprland workspace layout default scrolling` |
| _Görünürlük_ | Dock'u her zaman açık tutar, ilk uygulamanın onu gizlemesini sağlar veya her zaman gizli tutar | _Görünüm > Dock > Görünürlük_ | `omarchy dock visibility always` |
| _Arka Plan_ | Simgeleri her zaman _Glassy_ veya _Clear_ tutar | _Görünüm > Dock > Arka Plan_ | `omarchy dock background glassy` |

Bir arka plan ayarlamadıkça, simgeler boş bir çalışma alanında çıplak durur ve çalışma alanında bir pencere olduğunda arkalarında ne varsa bulanıklaştıran cam gibi bir rafta durur.

Dock'u kapatmak için _Görünüm > Dock > Görünürlük > Devre Dışı Bırak_ seçeneğini veya `omarchy dock visibility off` komutunu kullanın.

### Pencereleri gruplama

Bir grup, sekmeler gibi tek bir döşemeyi paylaşan birkaç penceredir. Pencereleri `Super + G` kullanarak gruplarsınız. Bir gruba girdikten sonra, o aktifken başlattığınız her pencere gruba ait olur. Bu gruplandırılmış pencereler arasında `Super + Ctrl + Arrow Left/Right` kullanarak ya da sırayla gruplandırılmış pencerelere doğrudan gitmek için `Super + Alt + 1/2/3/4` kullanarak hareket edebilirsiniz.

Bir pencereyi `Super + Alt + G` ile gruplamadan çıkarabilir veya `Super + G` tuşlarına tekrar basarak tüm grubu dağıtabilirsiniz. Son olarak, grubun dışındaki pencereleri `Super + Alt + Arrows` ile içine taşıyabilirsiniz.

### Pencereleri dışarı çıkarma

Bir pencereyi `Super + O` ile çalışma alanı tahsisinden dışarı çıkarabilirsiniz. Bu onu, gittiğiniz her çalışma alanında sizi takip eden yüzen bir pencere olarak sabitler. Video oynatıcılar ve benzerleri için harika.

![Etkinlik izleyici dışarı çıkarılmış ve iki döşenmiş pencerenin üzerinde yüzer durumda](images/navigation-popped-window.webp)

### Karalama defteri çalışma alanı

Şu anda üzerinde bulunduğunuz çalışma alanının üzerine binen özel tam boyutlu bir karalama defteri çalışma alanı var. Üzerindekilere `Super + S` kullanarak erişirsiniz ve pencereleri oraya `Super + Alt + S` kullanarak yerleştirirsiniz.

Mevcut çalışma alanından ayrılmadan hızlıca etkileşim kurmak istediğiniz kontroller veya bir terminal için iyi çalışır.

### Quake konsolu

Son olarak, şu anda üzerinde bulunduğunuz çalışma alanının üzerine açılan yarım yükseklikte bir Quake konsolu var. Onu `Super + the key above Tab` ile açıp kapatın (ABD düzenlerinde grave) ve `Super + Shift + the key above Tab` kullanarak oraya bir pencere yerleştirin.

İlk açıldığında, varsayılan [agent](32-ai.md) ögenizi başlatır veya henüz bir tane seçmediyseniz bir tane seçmenizi ister. Konsol tek bir pencere tutarken, ekranı kaplamak yerine ortalanmış bir panel olarak açılır. Üzerine ikinci bir uygulama koyun ve tam genişliğe geri döner, böylece ikisinin yan yana oturacak yeri olur.

Bir pencereyi karalama defterinden veya konsoldan çıkarmak için, onu `Super + Shift + 1` gibi bir şeyle doğrudan başka bir çalışma alanına gönderin.

### Alışmak biraz zaman alır!

Masaüstünüzde bu şekilde gezinmeye alışmak biraz zaman alır, ancak alıştığınızda geleneksel fareyle yönetilen bir masaüstü deneyimine geri dönmek zor olacak!
