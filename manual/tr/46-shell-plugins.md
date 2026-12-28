# Kabuk Eklentileri

Omarchy masaüstünde gördüğünüz neredeyse her şey bir eklentidir: üst çubuk ve üzerindeki her widget, ondan aşağı açılan paneller, emoji seçici ve pano yöneticisi gibi tam ekran katmanlar, Omarchy menüsünün kendisi, kilit ekranı ve pilinizi izleyen ve geceleri ekranınızı ısıtan arka plan servisleri. Hepsi, Quickshell üzerine inşa edilmiş, `omarchy-shell` adlı uzun ömürlü tek bir programın içinde çalışır.

Bu sizin için önemlidir, çünkü masaüstünün parçalarını kapatabilir, başkalarıyla değiştirebilir, başkalarının yaptığı eklentileri ekleyebilir veya kendinizinkini yazabilirsiniz; hem de Omarchy'nin kaynak kodunun tek bir satırına bile dokunmadan.

İki tür vardır:

- **Yerleşik eklentiler** Omarchy ile birlikte gelir ve `$OMARCHY_PATH/shell/plugins/` içinde yaşar. Kimliklerinin hepsi `omarchy.` ile başlar; `omarchy.clock`, `omarchy.network` ve `omarchy.notifications` gibi. Bu önek rezerve edilmiştir, yani başka hiç kimsenin eklentisi onu sahiplenemez.
- **Üçüncü taraf eklentiler**, kendiniz eklediğiniz her şeydir; kendi denemeleriniz veya internette bulduğunuz bir şey. `~/.config/omarchy/plugins/` içinde yaşarlar ve kabuğa, yerleşik eklentilere göre daha sınırlı bir bakış açısı elde ederler.

## Elinizde ne olduğunu görmek

```
omarchy plugin list
```

Bu, her eklentiyi kimliğiyle, etkin olup olmadığıyla, yerleşik mi üçüncü taraf mı olduğuyla, türleriyle ve görünen adıyla birlikte yazdırır. Başka bir şeye besliyorsanız `--json` ekleyin.

## Onları açıp kapatmak

Omarchy menüsündeki (`Super + Space`) _Setup > Plugins_ yolunu kullanın; orada Enable, Disable, Add, Clone ve Remove vardır ve her birinde yalnızca o eylem için mantıklı olan eklentileri sunan bir seçici bulunur. Veya terminalden:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Çubuğun kendisi, kapalı durumu olmayan bir eklentidir. Her zaman tam olarak bir çubuk vardır, yani onu başka birini etkinleştirerek değiştirirsiniz. Widget'ların çubukta nerede durduğu [üst çubuk](09-the-top-bar.md) bölümünde anlatılıyor.

Omarchy'nin masaüstü yetkilendirme istemlerinin (Polkit), kilidinizin açık olduğunu doğrulamak için kilit ekranına ihtiyacı vardır. Çalışan bir yedeği olmadan `omarchy.lock` eklentisini devre dışı bırakırsanız, masaüstü, siz masaüstünü kullanırken bile, bir istem göstermeden istekleri reddeder. `omarchy plugin enable omarchy.lock` komutunu çalıştırın ve eylemi yeniden deneyin. Bu, `sudo` komutunun bir terminalde çalışma şeklini değiştirmez.

## Başkasının yaptığı bir eklentiyi eklemek

Omarchy kabuk eklentilerinin pazar yeri olan [plugins.omarchy.org](https://plugins.omarchy.org) adresinden başlayın. Üçüncü taraf bir eklenti, kökünde bir `manifest.json` bulunan bir git deposundan ibarettir, yani birini URL'siyle, _Setup > Plugins > Add_ yolundan veya terminalden eklersiniz:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Herhangi bir şey yapmadan önce size URL'yi gösterir ve onaylamanızı ister. Bunu ciddiye alın: bir eklenti, masaüstünüzün içinde çalışan, kullanıcı hesabınızın ulaşabildiği her şeye sahip, korumalı alan olmadan çalışan bir koddur. Omarchy, kimlik doğrulama servislerini üçüncü taraf bir eklentinin erişiminin dışında tutar, ama tek duvar budur. Yalnızca çalıştırmaya razı olduğunuz depoları ekleyin ve etkinleştirmeden önce onları okuyun.

Bir eklenti eklemek yalnızca dosyaları kopyalar. Depoyu indirir, geçerli bir eklenti olduğunu kontrol eder, başka bir eklenti zaten aynı kimliği sahipleniyorsa reddeder ve onu `~/.config/omarchy/plugins/<id>/` içine taşır. Eklentiden hiçbir şeyi asla çalıştırmaz, bir kurulum kancasını asla yürütmez ve asla sudo istemez. `--enable` olmadan, onu şimdi açmak isteyip istemediğinizi sorar; hayır diyebilir ve önce kodu okumaya gidebilirsiniz.

Bir çubuk widget'ının nereye gideceğini söylemek için ona bir yerleşim verin: `--section tray`, `--index 2` veya başka bir widget'a göre `--before`/`--after`. Bu, onu sormadan tam orada etkinleştirir.

### Güncelleme

```
omarchy plugin update acme.weather
omarchy plugin update
```

Kimlik verilmezse, git'ten eklediğiniz her eklentiyi günceller. Uygulamadan önce size diff'i gösterir, üzerinden hızlı ileri alamayacağı yerel değişiklikleriniz varsa güncellemeyi reddeder ve yeni sürüm doğrulamada başarısız olursa geri alır.

### Kaldırma

```
omarchy plugin remove acme.weather
```

Kaldırma işlemi önce eklentiyi devre dışı bırakır, ardından git'ten geldiyse onu siler (depo hâlâ çevrimiçi durur) veya bir symlink ise bağlantısını kaldırır. Git deposu olmayan, elle yapılmış bir eklenti klasörü, doğrudan silinmek yerine eklentiler dizininin içinde zaman damgalı bir yedeğe taşınır.

## Değiştirmek için yerleşik bir eklentiyi klonlamak

Bu benim en sevdiğim kısım. Yerleşik bir widget'ın nasıl davrandığını değiştirmek istiyorsanız, `$OMARCHY_PATH` altındaki dosyaları düzenlemeyin. Onlar pakete aittir ve bir sonraki güncelleme üzerlerine yazacaktır. Onun yerine klonlayın:

```
omarchy plugin clone omarchy.clock
```

Bu, eklentinin tamamını `~/.config/omarchy/plugins/dhh.clock` içine kopyalar (sizin kullanıcı adınız, benimki değil), adını "My Clock" olarak değiştirir, etkinleştirir ve kabuğu yerleşik eklentiden sizin kopyanıza geçirirken var olan bir çubuk widget'ının konumunu ve ayarlarını korur. Yeni dizini hemen `$EDITOR` içinde açmak için `--edit` ekleyin; menüdeki _Setup > Plugins > Clone_ sizin için tam da bunu yapar.

Kullanıcı adı öneki, klonunuzun kimliğini size ait tutar, yani onu paylaşmak başka hiç kimseninkiyle çakışmaz. `omarchy.clock` öğesine başvuran her şey klonunuza yönlendirilir, yani başka hiçbir şeyin güncellenmesi gerekmez. Ve ortalığı batırırsanız, `omarchy plugin remove dhh.clock` yerleşik eklentiyi geri getirir.

`~/.config/omarchy/plugins/` altında herhangi bir yere bir dosya kaydetmek eklentiyi otomatik olarak yeniden yükler, yani düzenleyiciyi açık bırakıp değişikliklerinizin gerçekleştiğini izleyebilirsiniz.

## Kendinizinkini yazmak

Bir eklenti, bir `manifest.json` ve Quickshell arayüzlerinin yazıldığı dil olan biraz QML içeren bir dizindir. Manifest, `schemaVersion: 1`, bir `id`, `name`, `version`, bir veya daha fazla `kinds` ve her tür için QML dosyasını işaret eden bir `entryPoints` nesnesi bildirir:

| Tür | Nedir |
|------|------------|
| `bar-widget` | Etkin çubuğun bir bölüme bırakabildiği bir bileşen |
| `panel` | Kalıcı veya çağrılan kayan bir pencere |
| `overlay` | Tam ekran bir katman |
| `menu` | Çağrılan bir menü yüzeyi |
| `service` | Arayüzü olmayan başsız bir tekil örnek |
| `bar` | Yerleşik olanın yerini alan tam bir çubuk |

Bir eklenti aynı anda birkaç tür bildirebilir: medya eklentisi hem bir `service` hem de bir `bar-widget`tır. Çubuk widget'ları, görünen bir ad, bir kategori, isteğe bağlı bir `defaultSection` ve çubukta birden fazla olmasının mantıklı olup olmadığını söyleyen `allowMultiple` içeren ekstra bir `barWidget` bloğu alır. Çoğu widget bunu `false` olarak ayarlar; aralayıcılar ve göstergeler `true` olarak ayarlar.

Bir şey yayımlamadan önce onu kontrol edin:

```
omarchy plugin validate ./my-plugin
```

Bu, kabuğun yükleme sırasında yaptığı kontrollerin aynısını çalıştırır: şema sürümü, gerekli alanlar, rezerve edilmemiş bir kimlik, güvenli göreli yollar olan ve gerçekten var olan giriş noktaları, sahiplendiğiniz her tür için bir giriş noktası ve klasörün içinde hiçbir yerde symlink olmaması.

Eklenti geliştirme için [kabuk referansı](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) ve [birinci taraf eklenti kataloğu](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md) bölümlerine bakın.

### Üçüncü taraf eklentilerin yapabildikleri ve yapamadıkları

- Üçüncü taraf bir eklenti, kimlik doğrulama servislerine doğrudan erişimi olmadan, kendi servisi ve yaşam döngüsüyle sınırlı bir arayüz alır. Görsel eklentiler hâlâ kabuğun QML sahnesini paylaşır ve tüm eklenti kodları, kullanıcı hesabınızın ulaşabildiği her şeyle çalışır.
- Yerleşik bir eklentinin klonu, yalnızca orijinalinin ihtiyaç duyduğu yapılandırma ve UI çağrılarını korur.
- Yedek bir çubuk kurulu widget'ları gösterebilir, ancak kendi arka plan servisine bağımlı üçüncü taraf bir widget orada azaltılmış işlevselliğe sahip olabilir, çünkü çubuğun başka bir eklentinin canlı servisini istemesine izin verilmez. Böyle bir widget'ın yoldaş servisine ihtiyacı varsa, yerleşik `omarchy.bar` eklentisine geri dönün.

### Etkin durumu nasıl saklanır

Etkin durumu `~/.config/omarchy/shell.json` içinde yaşar. Üçüncü taraf bir eklenti, kimliği o dosyada bir yerde göründüğünde tam olarak etkindir: bir çubuk yerleşimi girdisi olarak, `plugins[]` içinde bir girdi olarak veya `bar.id` olarak. Çubuk widget'ı olmayan yerleşik eklentilerde durum bunun tersidir: varsayılan olarak açıktırlar ve yalnızca `disabledPlugins[]` içinde listelenerek kapanırlar.

## Kendinizinkini dünyayla paylaşmak

Beğendiğiniz bir şey yaptıktan sonra, onu herkese açık bir git deposuna koyun. Dağıtım mekanizmasının tamamı budur: herkes daha sonra URL'nize karşı `omarchy plugin add` çalıştırabilir ve saniyeler içinde çalışır hale getirebilir.

İnsanların onu gerçekten bulmasına yardımcı olmak için [plugins.omarchy.org](https://plugins.omarchy.org) adresinde listeleyin. Ayrıca yazmak üzere olduğunuz widget'ı birinin zaten yapıp yapmadığını merak ettiğinizde bakılacak ilk yer de burasıdır. Başlamadan önce ona göz atın!
