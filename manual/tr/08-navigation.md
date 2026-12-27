# Pencereler ve Çalışma Alanları

Omarchy döşemeli bir masaüstüdür: pencereler üst üste binmek yerine ekranı dolduracak şekilde düzenlenir ve klavyeden aralarında, ayrıca çalışma alanları (sanal masaüstleri) arasında geçiş yaparsınız. Omarchy'de her şey klavyeyle yapılır. _HER ŞEY!_

Sistem ilk başladığında, üst çubuğu ve dock'u olan boş bir çalışma alanı elde edersiniz ve dock'taki bir uygulamaya ya da üst çubuktaki Omarchy logosuna tıklayabilirsiniz. Ama hızlı yol, Omarchy menüsünü göstermek için `Super + Space` tuşlarına basmaktır ve buradan hemen hemen her şeyi yapabilirsiniz.

![Üstte üst çubuğu ve altta sabitlenmiş uygulamaların dock'u olan boş bir çalışma alanı](images/navigation-dock.webp)

Ama Omarchy menüsü, çoğu zaman sistemi çalıştırmanın ana yolu olması için bile tasarlanmadı. Bundan daha hızlı olabilirsiniz! En önemli uygulamaların tümü doğrudan ayrı kısayol tuşlarına bağlıdır. Terminali `Super + Return` ile ve bir tarayıcıyı `Super + Shift + Return` ile başlatırsınız. Birini diğerinin arkasından yapmayı deneyin, Hyprland'in döşemesinin büyüsünü çalışırken göreceksiniz:

![Yan yana döşenmiş bir tarayıcı ve bir terminal](images/navigation-browser-terminal.webp)

Ardından yan yana yerine üst üste dizmek için `Super + J` tuşlarına basabilirsiniz:

![Terminalin üstüne dizilmiş tarayıcı](images/navigation-stacked.webp)

Yan yana konumlarına döndürmek için tekrar `Super + J` tuşlarına basın. Ardından pencereleri değiştirmek için tarayıcıdayken `Super + Shift + Arrow Right` tuşlarını deneyin.

Şimdi Activity Monitor'ü başlatmak için `Super + Shift + T` tuşlarını deneyin. Bu, sürükleyebileceğiniz bir başlık çubuğu ve simge durumuna küçültme, ekranı kaplama, döşeme ve kapatma düğmeleri olan yüzen bir pencere olarak görünecektir. Her yüzen pencere, nerede olursa olsun bir tane alır. Döşeme düğmesini ya da `Super + T` tuşlarını kullanarak döşeyebilirsiniz (ve döşeli bir pencerenin başlık çubuğu olmadığından, tekrar yüzen hale getirmek için buna tekrar basın). Şimdi dosya yöneticisini açmak için `Super + Shift + F` tuşlarına basın. Düzenli bir dörtlü kurulumunuz olacak:

![Döşenmiş dört pencere: tarayıcı, terminal, etkinlik izleyicisi ve dosya yöneticisi](images/navigation-fourway-tiling.webp)

### Etrafta dolaşma

Bunlar bütün gün kullanacağınız kısayol tuşlarıdır. Tam liste [kısayol tuşları](10-hotkeys.md) içindedir ve `Super + K` bunu ekranda gösterir.

| Kısayol Tuşu | İşlev |
| --- | --- |
| `Super + Arrow` | Odağı o yöndeki pencereye taşır. İmleç onun merkezine gider ve bir ekranın kenarında odak o taraftaki monitöre geçer |
| `Super + Shift + Arrow` | Pencereyi o yöndeki pencereyle değiştirir |
| `Super + 2` | İkinci çalışma alanına gider |
| `Super + Shift + 2` | Odaklanılan pencereyi ikinci çalışma alanına taşır (`Super + Shift + 1` onu geri taşır) |
| `Super + Shift + Alt + 2` | Odaklanılan pencereyi, ona geçmeden ikinci çalışma alanına taşır |
| `Super + W` veya `Super + Q` | Pencereyi kapatır |
| `Ctrl + Alt + Delete` | Tüm pencereleri kapatır |
| `Super + F` | Tam ekran |
| `Super + Alt + F` | Üst çubuğu koruyarak tam genişlik |
| `Super + Ctrl + F` | Pencere içinde tam ekran (YouTube için iyidir!) |

`Super` tuşunu basılı tutar ve fareyle bir pencereye tıklarsanız, oturduğu yeri yeniden düzenleyebilirsiniz. `Super` tuşunu basılı tutar ve farede sağ düğmeyi kullanırsanız, pencereyi serbestçe yeniden boyutlandırabilirsiniz.

### Birden fazla monitör

Birden fazla monitörle, her monitörün kendine ait 1'den 10'a kadar çalışma alanları vardır ve her monitörün üst çubuğu kendi çalışma alanlarını ve gösterdiğini gösterir.

- `Super + 2`, üzerinde olduğunuz monitörün ikinci çalışma alanına gider.
- `Super + Tab`, üzerinde olduğunuz monitördeki çalışma alanları arasında geçiş yapar.
- `Super + Shift + Ctrl + Arrows`, üzerinde olduğunuz pencereyi o yöndeki monitöre, onun gösterdiği çalışma alanına taşır.
- `Super + Shift + Alt + Arrows`, üzerinde olduğunuz çalışma alanını o yöndeki monitörün üzerine taşır; orada boşsa aynı numarayı alır.

Bir monitör, fişini çektiğinizde çalışma alanlarını korur: başka bir ekranınkine katılırlar, onun zaten sahip olduklarından sonra numaralandırılırlar ve monitör geri geldiğinde eski numaralarının altına geri giderler.

### Dwindle ve kaydırmalı yerleşim

Omarchy'nin varsayılan yerleşimine dwindle denir. Tek bir çalışma alanında açtığınız tüm pencereleri, onları küçültmek zorunda kalsa bile her zaman görünür tutar.

![Tek bir çalışma alanını paylaşan üç pencereli dwindle yerleşimi](images/navigation-dwindle-layout.webp)

Ama bir çalışma alanını, pencerelerin yan yana, ekranın görünür kenarının ötesinde sıralandığı kaydırmalı yerleşime dönüştürmeyi de seçebilirsiniz. Ya da pencerelerin serbestçe üst üste bindiği ve onları kendiniz yerleştirdiğiniz yüzen hale getirebilirsiniz.

![İki tam yükseklikte pencereli ve çalışma alanı yerleşiminin kaydırmalı olarak ayarlandığına dair bir bildirim içeren kaydırmalı yerleşim](images/navigation-scrolling-layout.webp)

`Super + L` tuşlarına basmak tek bir çalışma alanını yüzen yapar, tekrar basmak onu kaydırmalı yapar ve üçüncü bir basış onu dwindle'a döndürür. `Super + Alt + L` bunlardan diğer yönde geçer.

Üst çubuk, üzerinde olduğunuz çalışma alanını yerleşimiyle işaretler: dwindle için bir kare, yüzen için bir üçgen ve kaydırma için bir daire. Bu işarete tıklamak da yerleşimi döndürür ve sahip olan dizüstü bilgisayarlardaki ekran tuşu da bunu yapar.

Seçim çalışma alanı başına yapılır ve kalıcı olur. Böylece 1. çalışma alanını gezinmek için dwindle'da ve 2. çalışma alanını kod için kaydırmalıda tutabilirsiniz ve yeniden başlatmadan sonra bu şekilde geri gelirler.

Her durumda yüzen bir pencere ( `Super + T` ile dışarı çıkardığınız bir pencere ya da her zaman yüzen açılan bir uygulama), çalışma alanı döşemeye geri döndüğünde yüzen kalır.

### Varsayılan yerleşim

Yeni çalışma alanları ve `Super + L` ile kendine ait bir yerleşim vermedikleriniz, varsayılan yerleşimi kullanır. Bunu _Appearance > Workspace Layout_ altında seçin: Tiling, Floating ya da Scrolling. `omarchy hyprland workspace layout default scrolling` bunu bir terminalden ayarlar.

Varsayılanı değiştirmek, penceresi olmayan her çalışma alanını ona sıfırlar; penceresi olan biri ise sahip olduğu yerleşimi korur. Dock'a simge durumuna küçültülmüş bir pencere, hâlâ ayrıldığı çalışma alanındaki bir pencere olarak sayılır.

### Yüzen çalışma alanları

Yüzen bir çalışma alanı geleneksel bir masaüstü gibi çalışır: pencereler üst üste biner ve onları kendiniz taşıyıp boyutlandırırsınız. Her pencere, temanızın renklerinde, simge durumuna küçültme, ekranı kaplama, döşeme ve kapatma düğmeleri olan bir başlık çubuğu alır.

![Üst üste binen pencereli, her birinde bir başlık çubuğu ve simge durumuna küçültme, ekranı kaplama, döşeme ve kapatma düğmeleri olan yüzen bir çalışma alanı](images/navigation-floating-workspace.webp)

- Öne getirmek için bir pencereye tıklayın.
- Herhangi bir kenardan ya da köşeden yeniden boyutlandırın.
- Üst çubuğu görünürde tutarken pencereyi ekranı kaplatmak için bir başlık çubuğuna çift tıklayın ve eski boyutunu geri almak için tekrar çift tıklayın.
- `Super + M` de odaklanılan pencereyi simge durumuna küçültür. Simge durumuna küçültülmüş bir pencere dock'ta bekler; geri getirmek için uygulamasına tıklayın.

Chrome ve Chromium tabanlı diğer tarayıcılar aynı başlık çubuğunu alır, çünkü Omarchy onları sistem başlık çubuğunu kullanmaya ayarlar. Kendi çerçevesine geri çevirdiğiniz bir tarayıcı başlık çubuğunu atlar ve bunun yerine kendi başlığını kullanır; `Super + Alt + F` onu ekranı kaplatır ve `Super + M` onu simge durumuna küçültür.

### Dock

Her çalışma alanının, sabitlenmiş uygulamalarınız, çalışan her şey ve her uygulamanın bir ızgarasını açan bir uygulamalar düğmesi olan bir dock'u vardır. `Super + Alt + Space` ve Omarchy menüsündeki _Apps_ de bu ızgarayı açar. Dock, bir çalışma alanı boşken dışarıda kalır ve çalışma alanında bir pencere olduğunda, işaretçi kenarına ulaşana kadar gizlenir. Tam ekran bir pencere onu tamamen gizler.

![İki döşenmiş pencerenin, dosya yöneticisi ve Neovim'in üzerinde gösterilen dock](images/navigation-dock-windows.webp)

![Bir arama alanı ve yüklü her uygulama için bir simge içeren uygulamalar ızgarası](images/navigation-apps-grid.webp)

| Bunu yapın | Bunun için |
| --- | --- |
| Bir uygulamaya tıklayın | Onu açın ya da penceresini öne getirin. Pencereleri arasında geçiş yapmak için tekrar tıklayın |
| Bir uygulamaya orta tıklayın | Yeni bir pencere açın |
| Bir uygulamaya sağ tıklayın | Onu dock'ta tutun, çıkarın ya da kapatın |
| Bir simgeyi dock boyunca sürükleyin | Onu taşıyın. Çalışan bir uygulamayı diğerlerinin arasına sürüklemek onu orada tutar |
| Uygulamalar düğmesini ekranın başka bir kenarına doğru sürükleyin | Dock'u oraya taşıyın |
| Uygulamalar düğmesine sağ tıklayın | _Position_, _Layout_, _Visibility_ ve _Background_ ayarlarını yapın |
| Izgaradaki bir uygulamaya sağ tıklayın ya da `Delete` tuşuna basın | Onu kaldırın |

Birkaç uygulama bir tıklamaya farklı yanıt verir. Files yalnızca üzerinde olduğunuz çalışma alanından bir pencereyi geri getirir ve aksi halde yeni bir tane açar. Terminal ve Agent her zaman başka bir pencere başlatır, ancak simge durumuna küçültülmüş bir pencere önce geri gelir. Dock'ta tuttuğunuz uygulamalar, çalışmadıklarında soluktur.

Uygulamalar düğmesinin menüsü, Omarchy menüsündeki _Appearance_ ve bir terminaldeki komutların tümü aynı ayarları değiştirir:

| Ayar | Ne yapar | Omarchy menüsünde | Bir terminalden |
| --- | --- | --- | --- |
| _Position_ | Dock'un oturduğu ekran kenarını seçer | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | [Varsayılan yerleşimi](#the-default-layout) ayarlar | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Dock'u her zaman açık tutar, ilk uygulamanın onu gizlemesini sağlar ya da her zaman gizli tutar | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Simgeleri her zaman _Glassy_ ya da _Clear_ tutar | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Bir arka plan ayarlamadıkça, simgeler boş bir çalışma alanında çıplak durur ve çalışma alanında bir pencere olduğunda arkalarındaki her şeyi bulanıklaştıran cam gibi bir rafta durur.

Dock'u kapatmak için _Appearance > Dock > Visibility > Disable_ seçeneğini ya da `omarchy dock visibility off` komutunu kullanın.

### Masaüstü simgeleri

Masaüstü geldiği haliyle çıplaktır. _Appearance > Desktop Icons_, bilgisayarınız, ev klasörünüz, belgeleriniz, diskiniz, ağınız, tarayıcınız, terminaliniz, ayarlarınız ve çöpünüz için simgeleri onun sol ya da sağ tarafına yerleştirir. Açmak için birine çift tıklayın.

Yalnızca bazılarına sahip olmak için, istediklerinizi sırayla adlandırın:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Pencereleri gruplama

Bir grup, sekmeler gibi tek bir döşemeyi paylaşan birkaç penceredir. `Super + G` kullanarak pencereleri gruplarsınız. Bir gruba girdikten sonra, bu aktifken başlattığınız her pencere gruba ait olacaktır. `Super + Ctrl + Arrow Left/Right` kullanarak ya da doğrudan sırayla gruplanmış pencerelere gitmek için `Super + Alt + 1/2/3/4` kullanarak bu gruplanmış pencereler arasında geçiş yapabilirsiniz.

Bir pencereyi `Super + Alt + G` ile gruptan çıkarabilir ya da tekrar `Super + G` tuşlarına basarak tüm grubu dağıtabilirsiniz. Son olarak, grup dışındaki pencereleri `Super + Alt + Arrows` ile içine taşıyabilirsiniz.

### Pencereleri dışarı çıkarma

Bir pencereyi `Super + O` ile çalışma alanı tahsisinden dışarı çıkarabilirsiniz. Bu, onu hangi çalışma alanına giderseniz gidin sizi takip eden yüzen bir pencere olarak sabitler. Video oynatıcılar ve benzerleri için harikadır.

![Dışarı çıkarılmış ve iki döşenmiş pencerenin üzerinde yüzen etkinlik izleyicisi](images/navigation-popped-window.webp)

### Scratchpad çalışma alanı

Üzerinde olduğunuz çalışma alanının üstüne binen özel, tam boyutlu bir scratchpad çalışma alanı vardır. Üzerindekilere `Super + S` kullanarak erişirsiniz ve `Super + Alt + S` kullanarak oraya pencereler yerleştirirsiniz.

Geçerli çalışma alanından ayrılmadan hızlıca etkileşim kurmak istediğiniz kontroller ya da bir terminal için iyi çalışır.

### Quake konsolu

Son olarak, üzerinde olduğunuz çalışma alanının üzerine aşağı açılan yarım yükseklikte bir Quake konsolu vardır. `Super + the key above Tab` ile onu açıp kapatın (ABD yerleşimlerinde grave) ve `Super + Shift + the key above Tab` kullanarak oraya bir pencere yerleştirin.

İlk açıldığında bir terminal başlatır. Orada bunun yerine varsayılan [agent](32-ai.md) aracınızı tercih ederseniz, onu _Setup > Keyboard > Qconsole_ altında seçin. Bu ayar var olmadan önce kurulan makineler, siz değiştirene kadar agent'ta kalır.

Konsol tek bir pencere tutarken, ekranı kaplamak yerine ortalanmış bir panel olarak aşağı açılır. Üzerine ikinci bir uygulama koyun, ikisinin yan yana oturması için yer olması amacıyla tam genişliğe geri döner.

Bir pencereyi scratchpad'den ya da konsoldan çıkarmak için, onu `Super + Shift + 1` gibi bir şeyle doğrudan başka bir çalışma alanına gönderin.

### Alışması biraz zaman alıyor!

Masaüstünüzde bu şekilde gezinmeye alışmak biraz zaman alır, ama alıştığınızda geleneksel fareyle çalışan bir masaüstü deneyimine geri dönmek zor olacaktır!
