# Kabuk Eklentileri

Omarchy masaüstünde gördüğünüz neredeyse her şey bir eklentidir: üst çubuk ve üzerindeki her widget, üst çubuktan aşağı açılan paneller, emoji seçici ve pano yöneticisi gibi tam ekran katmanlar, Omarchy menüsünün kendisi, kilit ekranı ve pilinizi izleyen ve geceleri ekranınızı ısıtan arka plan hizmetleri. Hepsi Quickshell üzerine inşa edilmiş, `omarchy-shell` adlı uzun ömürlü tek bir programın içinde çalışır.

Bu sizin için önemlidir, çünkü masaüstünün parçalarını kapatabilir, başka parçalarla değiştirebilir, başkalarının yaptığı parçaları ekleyebilir veya kendinizinkileri yazabilirsiniz; hem de Omarchy'nin kaynak kodunun tek bir satırına bile dokunmadan.

İki tür vardır:

- **Yerleşik eklentiler** Omarchy ile birlikte gelir ve `$OMARCHY_PATH/shell/plugins/` içinde yaşar. Kimliklerinin hepsi `omarchy.` ile başlar; `omarchy.clock`, `omarchy.network` ve `omarchy.notifications` gibi. Bu önek rezerve edilmiştir, yani başka hiç kimsenin eklentisi onu sahiplenemez.
- **Üçüncü taraf eklentiler**, kendiniz eklediğiniz her şeydir; kendi deneyleriniz ya da çevrimiçi bulduğunuz bir şey. Bunlar `~/.config/omarchy/plugins/` içinde yaşar ve kabuğa yerleşiklere kıyasla daha sınırlı bir açıdan bakar.

## Elinizdekileri görme

```
omarchy plugin list
```

Bu, her eklentiyi kimliği, etkin olup olmadığı, yerleşik mi üçüncü taraf mı olduğu, türleri ve görünen adıyla birlikte yazdırır. Çıktıyı başka bir şeye verecekseniz `--json` ekleyin.

## Açma ve kapatma

Omarchy menüsündeki (`Super + Space`) _Kurulum > Eklentiler_ yolunu kullanın; burada Etkinleştir, Devre Dışı Bırak, Ekle, Klonla ve Kaldır vardır ve her birinde yalnızca o eylem için anlamlı olan eklentileri sunan bir seçici bulunur. Ya da terminalden:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Çubuğun kendisi, kapalı durumu olmayan bir eklentidir. Her zaman tam olarak bir çubuk vardır, yani onu başka birini etkinleştirerek değiştirirsiniz. Widget'ların çubukta nereye oturduğunu [üst çubuk](09-the-top-bar.md) anlatır.

Omarchy'nin masaüstü yetkilendirme istemlerinin (Polkit), kilidinizin açık olduğunu doğrulamak için kilit ekranına ihtiyacı vardır. Çalışan bir yedeği olmadan `omarchy.lock` eklentisini devre dışı bırakırsanız, masaüstünü kullanıyor olsanız bile masaüstü istekleri bir istem göstermeden reddeder. `omarchy plugin enable omarchy.lock` komutunu çalıştırın ve eylemi yeniden deneyin. Bu, `sudo` komutunun terminalde nasıl çalıştığını değiştirmez.

## Başkasının yaptığı bir eklentiyi ekleme

Omarchy kabuk eklentilerinin pazarı olan [plugins.omarchy.org](https://plugins.omarchy.org) adresinden başlayın. Üçüncü taraf bir eklenti, kökünde bir `manifest.json` bulunan bir git deposundan ibarettir; yani bir eklentiyi URL'siyle, _Kurulum > Eklentiler > Ekle_ yolundan ya da terminalden eklersiniz:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Herhangi bir şey yapmadan önce size URL'yi gösterir ve onaylamanızı ister. Bunu ciddiye alın: bir eklenti, masaüstünüzün içinde çalışan ve kullanıcı hesabınızın erişebildiği her şeye erişen, korumalı alana alınmamış bir koddur. Omarchy, kimlik doğrulama hizmetlerini üçüncü taraf bir eklentinin erişiminin dışında tutar, ancak tek duvar budur. Yalnızca çalıştırmaya razı olduğunuz depoları ekleyin ve etkinleştirmeden önce onları okuyun.

Bir eklenti eklemek yalnızca dosyaları kopyalar. Depoyu indirir, geçerli bir eklenti olduğunu denetler, başka bir eklenti aynı kimliği zaten sahiplenmişse reddeder ve eklentiyi `~/.config/omarchy/plugins/<id>/` içine taşır. Eklentiden hiçbir şeyi asla çalıştırmaz, bir kurulum kancasını asla yürütmez ve asla sudo istemez. `--enable` olmadan, şimdi açık olmasını isteyip istemediğinizi sorar; hayır diyebilir ve önce kodu okumaya gidebilirsiniz.

Bir çubuk widget'ının nereye gideceğini söylemek için ona bir yerleşim verin: `--section tray`, `--index 2` ya da başka bir widget'a göre `--before`/`--after`. Bu, onu sormadan tam oraya açar.

### Güncelleme

```
omarchy plugin update acme.weather
omarchy plugin update
```

Kimlik verilmezse git üzerinden eklediğiniz her eklentiyi günceller. Uygulamadan önce size farkı gösterir ve yerel düzenlemeleri ya da yoksayılan dosyaları ezecek güncellemeleri reddeder. Kurulu kopyayı değiştirmeden önce, güncellemeyi korunan yerel düzenlemelerle birlikte doğrular. Doğrulama başarısız olursa kurulu sürüm ve yerel düzenlemeler olduğu gibi kalır.

### Kaldırma

```
omarchy plugin remove acme.weather
```

Kaldırma işlemi önce eklentiyi devre dışı bırakır, sonra eklenti git üzerinden geldiyse siler (depo hâlâ çevrimiçidir) ya da bir sembolik bağ ise bağlantısını kaldırır. Git deposu olmayan, elle yapılmış bir eklenti klasörü, doğrudan silinmek yerine eklentiler dizininin içinde zaman damgalı bir yedeğe taşınır.

## Değiştirmek için bir yerleşiği klonlama

Bu benim en sevdiğim kısım. Yerleşik bir widget'ın nasıl davrandığını değiştirmek istiyorsanız `$OMARCHY_PATH` altındaki dosyaları düzenlemeyin. Onlar pakete aittir ve bir sonraki güncelleme üzerlerine yazacaktır. Onun yerine klonlayın:

```
omarchy plugin clone omarchy.clock
```

Bu, eklentinin tamamını `~/.config/omarchy/plugins/dhh.clock` içine kopyalar (benimki değil, sizin kullanıcı adınız), onu “Benim Saatim” olarak yeniden adlandırır, etkinleştirir ve var olan bir çubuk widget'ının konumunu ve ayarlarını koruyarak kabuğu yerleşik olandan sizin kopyanıza geçirir. Yeni dizini hemen `$EDITOR` içinde açmak için `--edit` ekleyin; menüdeki _Kurulum > Eklentiler > Klonla_ yolunun sizin için yaptığı şey de budur.

Kullanıcı adı öneki, klonunuzun kimliğinin size ait kalmasını sağlar, yani onu paylaşmak başka hiç kimseyle çakışmaz. `omarchy.clock` eklentisine başvuran her şey klonunuza yönlendirilir, yani başka hiçbir şeyin güncellenmesi gerekmez. Ve işleri berbat ederseniz `omarchy plugin remove dhh.clock`, yerleşik olanı geri getirir.

`~/.config/omarchy/plugins/` altında herhangi bir yere bir dosya kaydetmek eklentiyi otomatik olarak yeniden yükler, yani düzenleyiciyi açık bırakabilir ve değişikliklerinizin yerli yerine oturduğunu izleyebilirsiniz.

## Kendi eklentinizi yazma

Bir eklenti, bir `manifest.json` ve Quickshell arayüzlerinin yazıldığı dil olan biraz QML içeren bir dizindir. Bildirim, `schemaVersion: 1`, bir `id`, `name`, `version`, bir ya da daha fazla `kinds` ve her tür için QML dosyasına işaret eden bir `entryPoints` nesnesi bildirir:

| Tür | Nedir |
|------|------------|
| `bar-widget` | Etkin çubuğun bir bölüme bırakabileceği bir bileşen |
| `panel` | Kalıcı ya da çağrılan yüzen bir pencere |
| `overlay` | Tam ekran bir katman |
| `menu` | Çağrılan bir menü yüzeyi |
| `service` | Kullanıcı arayüzü olmayan tekil bir hizmet |
| `bar` | Yerleşik olanın yerini alan tam bir çubuk |

Bir eklenti aynı anda birkaç tür bildirebilir: medya eklentisi hem bir `service` hem de bir `bar-widget` eklentisidir. Çubuk widget'ları, görünen bir ad, bir kategori, isteğe bağlı bir `defaultSection` ve çubukta birden fazla olmasının anlamlı olup olmadığını söyleyen `allowMultiple` içeren fazladan bir `barWidget` bloğu alır. Çoğu widget bunu `false` olarak ayarlar; aralayıcılar ve göstergeler `true` olarak ayarlar.

Herhangi bir şey yayımlamadan önce onu denetleyin:

```
omarchy plugin validate ./my-plugin
```

Bu, kabuğun yükleme zamanında yaptığı denetimlerin aynısını çalıştırır: şema sürümü, gerekli alanlar, rezerve edilmemiş bir kimlik, güvenli göreli yollar olan ve gerçekten var olan giriş noktaları, öne sürdüğünüz her tür için bir giriş noktası ve klasörün içinde hiçbir yerde sembolik bağ olmaması.

Eklenti geliştirme için [kabuk başvuru kılavuzuna](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) ve [birinci taraf eklenti kataloğuna](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md) bakın.

### Üçüncü taraf eklentiler ne yapabilir ve ne yapamaz

- Üçüncü taraf bir eklenti, kimlik doğrulama hizmetlerine doğrudan erişimi olmadan, kendi hizmeti ve yaşam döngüsüyle sınırlı bir arayüz alır. Görsel eklentiler yine kabuğun QML sahnesini paylaşır ve tüm eklenti kodu, kullanıcı hesabınızın erişebildiği her şeyle çalışır.
- Yerleşik bir eklentinin klonu, yalnızca asıl eklentinin ihtiyaç duyduğu yapılandırma ve UI çağrılarını korur.
- Yedek bir çubuk, kurulu widget'ları gösterebilir, ancak kendi arka plan hizmetine bağlı üçüncü taraf bir widget'ın orada işlevselliği azalabilir, çünkü çubuğun başka bir eklentinin canlı hizmetini istemesine izin verilmez. Böyle bir widget'ın eşlik eden hizmetine ihtiyacı varsa yerleşik `omarchy.bar` eklentisine geri dönün.

### Etkin durumu nasıl saklanır

Etkin durumu `~/.config/omarchy/shell.json` içinde yaşar. Üçüncü taraf bir eklenti, tam olarak kimliği o dosyada bir yerde göründüğünde etkindir: bir çubuk düzeni girdisi olarak, `plugins[]` içindeki bir girdi olarak veya `bar.id` olarak. Çubuk widget'ı olmayan yerleşik eklentilerde durum bunun tersidir: varsayılan olarak açıktırlar ve yalnızca `disabledPlugins[]` içinde listelenerek kapanırlar.

## Kendi eklentinizi dünyayla paylaşma

Beğendiğiniz bir şey yaptıktan sonra onu herkese açık bir git deposuna koyun. Dağıtım mekanizmasının tamamı budur: daha sonra herkes URL'nize karşı `omarchy plugin add` komutunu çalıştırabilir ve onu saniyeler içinde çalışır durumda elde edebilir.

İnsanların onu gerçekten bulmasına yardımcı olmak için [plugins.omarchy.org](https://plugins.omarchy.org) adresinde listeleyin. Yazmak üzere olduğunuz widget'ı birinin zaten yapıp yapmadığını merak ettiğinizde bakılacak ilk yer de burasıdır. Başlamadan önce göz atın!
