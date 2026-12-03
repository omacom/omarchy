# Gezinme

Omarchy'de her şey klavyeyle olur — _HER ŞEY!_ Sistem ilk başladığında, yalnızca fareyle kelimenin tam anlamıyla hiçbir şey yapamazsınız. Ama `Super + Space` tuşuna basarak Omarchy Menu'yü görüntüleyebilirsiniz ve buradan hemen hemen her şeyi yapabilirsiniz.

Ama Omarchy menüsünün çoğu zaman sistemi çalıştırmanın ana yolu olması bile amaçlanmıyor. Bundan daha hızlısını yapabiliriz! En önemli uygulamaların tümü doğrudan tek tek kısayol tuşlarına bağlıdır. Terminali `Super + Return` ile ve bir tarayıcıyı `Super + Shift + Return` ile başlatırsınız. Birini diğerinin ardından deneyin, Hyprland'in döşeme düzeninin büyüsünü iş başında göreceksiniz:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Ardından bunları yan yana yerine üst üste dizmek için `Super + J` tuşuna basabilirsiniz:

 ![navigation-stacked](images/navigation-stacked.webp)

Onları yan yana konumlarına döndürmek için `Super + J` tuşuna tekrar basın. Ardından pencereleri takas etmek için tarayıcıdayken `Super + Shift + Arrow Right` tuşunu deneyin.

Şimdi Activity monitörünü başlatmak için `Super + Shift + T` tuşunu deneyin. Bu, sürükleyebileceğiniz bir başlık çubuğu ve simge durumuna küçültme, büyütme, döşeme ve kapatma düğmeleriyle kayan bir pencere olarak görünür. Nerede olursa olsun her kayan pencere bunlardan birini alır. Onu döşeme düğmesiyle ya da `Super + T` ile döşeyebilirsiniz (ve döşenmiş bir pencerenin başlık çubuğu olmadığı için, tekrar kayan hâle getirmek için buna tekrar basabilirsiniz). Şimdi dosya yöneticisini açmak için `Super + Shift + F` tuşuna basın. Şık bir dörtlü düzeniniz olacak:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Etkin olmasını istediğiniz pencereye `Super + Arrow` ile geçersiniz. Bu, odağı değiştirir ve imleci yeni uygulamanın merkezine taşır. Bir ekranın kenarında, o taraftaki monitörde devam eder.

`Super + Shift + 2` tuşuna basarsanız, o anda odaklanılan uygulamayı ikinci çalışma alanına taşırsınız. `Super + Shift + 1` onu geri taşır. (Ve `Super + Shift + Alt + 2`, o anda odaklanılan uygulamayı ona geçmeden ikinci çalışma alanına taşır).

Birden çok monitörle, her monitörün kendine ait 1'den 10'a kadar çalışma alanları vardır. `Super + 2`, üzerinde olduğunuz monitörün ikinci çalışma alanına gider ve her monitörün üst çubuğu kendi çalışma alanlarını ve gösterdiği çalışma alanını gösterir. `Super + Tab`, üzerinde olduğunuz monitördeki çalışma alanları arasında dolaşır. `Super + Shift + Ctrl + Arrows`, üzerinde olduğunuz pencereyi o yöndeki monitöre, onun gösterdiği çalışma alanına taşır ve `Super + Shift + Alt + Arrows`, üzerinde olduğunuz çalışma alanını o yöndeki monitöre taşır; orada boşsa aynı numarayı alır. Bir monitör, fişini çektiğinizde çalışma alanlarını korur: bunlar başka bir ekranın çalışma alanlarına katılır, onun zaten sahip olduklarından sonra numaralandırılır ve monitör geri döndüğünde eski numaralarıyla geri döner.

`Super` tuşunu basılı tutar ve fareyle bir pencereye tıklarsanız, onun nerede durduğunu yeniden düzenleyebilirsiniz. `Super` tuşunu basılı tutar ve farenin sağ düğmesini kullanırsanız, pencereyi serbestçe yeniden boyutlandırabilirsiniz.

Bir pencereyi `Super + W` ya da `Super + Q` ile kapatırsınız (ve tüm pencereleri `Ctrl + Alt + Delete` ile kapatırsınız).

`Super + F` ile tam ekrana, `Super + Alt + F` ile yalnızca tam genişliğe (üst çubuğu koruyarak) ya da `Super + Ctrl + F` ile bir pencere içinde tam ekrana da geçebilirsiniz (YouTube için iyidir!).

### Dwindle ile kaydırmalı düzen

Omarchy'nin varsayılan düzenine dwindle denir. Onları küçültmek zorunda kalsa bile, tek bir çalışma alanında açtığınız tüm pencereleri her zaman görünür tutar.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ama bir çalışma alanını, pencerelerin yan yana dizildiği ve ekranın görünür kenarının ötesine uzandığı kaydırmalı düzene çevirmeyi de seçebilirsiniz. Ya da onu, pencerelerin serbestçe üst üste bindiği ve onları kendiniz yerleştirdiğiniz kayan düzene getirebilirsiniz.

`Super + L` tuşuna basmak tek bir çalışma alanını kayan yapar, tekrar basmak kaydırmalı yapar ve üçüncü bir basış onu dwindle'a döndürür. `Super + Alt + L` bunlardan diğer yönde geçer. Zaten kayan bir pencere — `Super + T` ile dışarı çıkardığınız ya da her zaman kayan açılan bir uygulama — çalışma alanı döşemeye geri döndüğünde kayan kalır. Üst çubuk, üzerinde olduğunuz çalışma alanını düzeniyle işaretler: dwindle için bir kare, kayan için bir üçgen ve kaydırmalı için bir daire. O işarete tıklamak da düzeni değiştirir, buna sahip dizüstü bilgisayarlardaki ekran tuşu da aynısını yapar.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Seçim çalışma alanı bazındadır ve kalıcıdır. Yani 1. çalışma alanını gezinmek için dwindle'da ve 2. çalışma alanını kod için kaydırmalı düzende tutabilirsiniz; yeniden başlatmanın ardından da o şekilde geri gelirler.

Kaydırmalı düzeni varsayılan olarak kullanmak isterseniz, bunu `~/.config/hypr/looknfeel.lua` içinde ayarlayabilirsiniz:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Kayan çalışma alanları

Kayan bir çalışma alanı geleneksel bir masaüstü gibi çalışır: pencereler üst üste biner ve onları kendiniz taşıyıp boyutlandırırsınız. Her pencere, temanızın renklerinde, simge durumuna küçültme, büyütme, döşeme ve kapatma düğmeleri olan bir başlık çubuğu alır. `Super + M` de odaklanılan pencereyi simge durumuna küçültür. Simge durumuna küçültülmüş bir pencere dock'ta bekler; onu geri getirmek için uygulamasına tıklayın. Bir pencereyi öne getirmek için ona tıklayın. Onu herhangi bir kenardan ya da köşeden yeniden boyutlandırın. Üst çubuğu görünürde tutarken pencereyi büyütmek için bir başlık çubuğuna çift tıklayın ve eski boyutunu geri almak için tekrar çift tıklayın. Chrome ve diğer Chromium tabanlı tarayıcılar, Disks ve Document Viewer başlık çubuğunu atlar ve bunun yerine kendi başlıklarını kullanır; `Super + Alt + F` onları büyütür ve `Super + M` onları simge durumuna küçültür.

Her çalışma alanının bir dock'u vardır; sabitlenmiş uygulamalarınız, çalışan her şey ve uygulamalar düğmesinin arkasında her uygulamanın bir ızgarası bulunur; `Super + Alt + Space` ve Omarchy menüsündeki _Uygulamalar_ da bunu açar. Bir uygulamayı kaldırmak için ızgarada ona sağ tıklayın ya da `Delete` tuşuna basın. Onu açmak ya da penceresini öne getirmek için bir uygulamaya tıklayın; pencereleri arasında dolaşmak için tekrar tıklayın. Files yalnızca üzerinde olduğunuz çalışma alanından bir pencereyi geri getirir ve aksi hâlde yeni bir tane açar; Terminal ve Agent her zaman bir tane daha başlatır, ancak simge durumuna küçültülmüş bir pencere önce geri gelir. Orta tıklama yeni bir pencere açar. Bir simgeyi taşımak için onu dock boyunca sürükleyin; çalışan bir uygulamayı diğerlerinin arasına sürüklemek onu orada tutar. Bir uygulamayı dock'ta tutmak, oradan çıkarmak ya da uygulamadan çıkmak için sağ tıklayın. Dock, bir çalışma alanı boşken dışarıda kalır ve çalışma alanında bir pencere olduğunda, işaretçi kenarına ulaşana kadar gizlenir. Tam ekran bir pencere onu tamamen gizler. Dock'u oraya taşımak için uygulamalar düğmesini ekranın başka bir kenarına doğru sürükleyin. Bir kenar seçmek için _Konum_'a, _Görünüm > Çalışma Alanı Düzeni_'nin yaptığı gibi varsayılan düzeni ayarlamak için _Düzen_'e ve dock'u her zaman açık tutmak, ilk uygulamanın onu gizlemesini sağlamak ya da her zaman gizli tutmak için _Görünürlük_'e ulaşmak üzere ona sağ tıklayın. `omarchy dock visibility always` bunu bir terminalden ayarlar. Simgeler boş bir çalışma alanında çıplak durur ve çalışma alanında bir pencere olduğunda, arkalarındakini bulanıklaştıran camsı bir rafta durur; aynı menüdeki _Arka Plan_, _Görünüm > Dock > Dock Arka Planı_'nın ve `omarchy dock background glassy` komutunun yaptığı gibi, onları bunun yerine her zaman _Camsı_ ya da _Şeffaf_ tutar. Konum ayrıca _Görünüm > Dock > Dock Konumu_ altındadır ve `omarchy dock position left` bunu bir terminalden ayarlar. Dock'ta tuttuğunuz uygulamalar çalışmadıklarında soluk görünür. Dock'u kapatmak için _Görünüm > Dock > Dock Görünürlüğü > Dock'u Devre Dışı Bırak_ seçeneğini ya da `omarchy dock visibility off` komutunu kullanın.

Yeni çalışma alanları ve `Super + L` ile kendine ait bir düzen vermediğiniz tüm çalışma alanları varsayılan düzeni kullanır. Varsayılanı değiştirmek, penceresi olmayan her çalışma alanını ona sıfırlar; penceresi olan bir çalışma alanı ise sahip olduğu düzeni korur. Dock'a simge durumuna küçültülmüş bir pencere hâlâ ayrıldığı çalışma alanında bir pencere olarak sayılır. Onu _Görünüm > Çalışma Alanı Düzeni_ altında seçin: Döşeme, Kayan ya da Kaydırmalı. `omarchy hyprland workspace layout default scrolling` bunu bir terminalden ayarlar.

### Pencereleri gruplama

Pencereler `Super + G` kullanılarak gruplandırılabilir. Bir gruba girdikten sonra, o etkin iken başlattığınız her pencere gruba ait olur. Bu gruplandırılmış pencereler arasında `Super + Ctrl + Arrow Left/Right` ile ya da sıralı olarak gruplandırılmış pencerelere doğrudan gitmek için `Super + Alt + 1/2/3/4` ile hareket edebilirsiniz.

Bir pencereyi `Super + Alt + G` ile gruplamanın dışına taşıyabilir ya da `Super + G` tuşuna tekrar basarak tüm grubu dağıtabilirsiniz. Son olarak, grup dışındaki pencereleri `Super + Alt + Arrows` ile grubun içine taşıyabilirsiniz.

### Pencereleri dışarı çıkarma

Bir pencereyi `Super + O` ile çalışma alanı tahsisinin dışına çıkarabilirsiniz. Bu, onu gittiğiniz çalışma alanı ne olursa olsun sizi takip eden kayan bir pencere olarak sabitler. Video oynatıcılar ve benzerleri için harikadır.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad çalışma alanı

Üzerinde olduğunuz çalışma alanının üzerinde katmanlanan özel, tam boyutlu bir scratchpad çalışma alanı vardır. Üzerindekilere `Super + S` kullanarak erişirsiniz ve pencereleri oraya `Super + Alt + S` kullanarak yerleştirirsiniz.

Mevcut çalışma alanından ayrılmadan hızlıca etkileşimde bulunmak istediğiniz kontroller ya da bir terminal için iyi çalışır.

### Quake konsolu

Son olarak, üzerinde olduğunuz çalışma alanının üzerine aşağı açılan, yarı yükseklikte bir Quake konsolu vardır. Onu `Super + the key above Tab` (ABD düzenlerinde grave) ile açıp kapatın ve `Super + Shift + the key above Tab` kullanarak oraya bir pencere yerleştirin.

İlk kez açıldığında, varsayılan agent'ınızı başlatır ya da henüz bir tane seçmediyseniz bir tane seçmenizi ister. Konsol tek bir pencere barındırırken, ekranı kaplamak yerine ortalanmış bir panel olarak aşağı açılır. Üzerine ikinci bir uygulama koyduğunuzda tam genişliğe geri döner, böylece ikisinin yan yana oturacak yeri olur.

Bir pencereyi scratchpad'den ya da konsoldan taşımak için, onu `Super + Shift + 1` gibi bir tuşla doğrudan başka bir çalışma alanına gönderin.

### Alışmak biraz zaman alır!

Masaüstünüzde bu şekilde gezinmeye alışmak biraz zaman alır ama alıştığınızda geleneksel, fareyle yürütülen bir masaüstü deneyimine geri dönmek zor olacaktır!
