# Güvenlik

Omarchy güvenliği son derece ciddiye alır. Bu, _Gerçek Dünyada_ _Gerçek İşler_ yapmak için kullanabileceğiniz bir işletim sistemi olmak üzere tasarlanmıştır. Kaybolan bir dizüstü bilgisayarın bir güvenlik acil durumuna yol açamayacağı bir sistem. İşte yaptıklarımız:

1. *Tam disk şifrelemesi varsayılan olarak açıktır*: Bu, verilerinizin fiziksel korumasını güvence altına almanın en önemli adımıdır. Bilgisayarınız kaybolur veya çalınırsa, veriler standart LUKS (Linux Unified Key Setup) kullanılarak tamamen şifrelenmiş olur. Yükleyici, geçici makineler için bundan vazgeçmenize izin verir (bkz. [Başlarken](02-getting-started.md)); şifreleme olmadan yapılan bir kurulumda bu korumanın hiçbiri yoktur ve sürücü elinde olan herkes onu okuyabilir.
2. *Güvenlik duvarı varsayılan olarak etkindir*: Gelen tüm trafik varsayılan olarak engellenir, birkaç istisna dışında: [LocalSend](https://localsend.org/) için 53317 numaralı bağlantı noktası; Docker köprü adresindeki (172.17.0.1) bilgisayarın kendi çözümleyicisine yapılan ve Docker'ın kapsayıcılarına verdiği özel adres aralıklarından kabul edilen DNS sorguları; ve yazıcıların ve ağınızdaki diğer cihazların birbirini bulmasını sağlayan ve aynı zamanda bilgisayarınızın adını orada duyuran çok noktaya yayın DNS'i (5353 numaralı bağlantı noktası). Bunların üzerine, güvenlik duvarı UFW'nin ping, yönlendiricinizden adres alma (DHCP) ve UPnP keşfi için standart izinlerini korur. SSH bile, _Kurulum > Güvenlik > SSHD_ üzerinden açana kadar kapalıdır; bu işlem SSH anahtarınızı yetkilendirir, parolalı girişleri kapatır ve ancak ondan sonra 22 numaralı bağlantı noktasını açar (kaba kuvvete karşı hız sınırlamalı). Kapsayıcılarınızın yanlışlıkla dünyaya açılmasını önlemek için [ufw-docker](https://github.com/chaifeng/ufw-docker) kurulumunu kullanarak Docker erişimini bile kilitleriz.
3. *Arch her zaman en son güncellemelere sahiptir*: Omarchy'nin üzerine inşa edildiği temel dağıtım olan Arch, sürekli güncellenen bir dağıtımdır. Bu, herhangi bir pakette keşfedilen ve yamalanan herhangi bir güvenlik açığının `omarchy-update` kullanılarak hızla kurulabilir olduğu anlamına gelir. Bu sayede her zaman her şeyin en son, en güvenli sürümlerini çalıştırırsınız.
4. *Omarchy kendi paketlerini ve yansısını korur*: Omarchy varsayılan olarak yalnızca Arch'ın kendi core/extra/multilib depolarından (ARM makinelerinde Arch Linux ARM'ınkiler, artı Apple Silicon üzerinde Asahi ALARM) ve kendi Omarchy Package Repository'sinden gelen paketlere dayanır. Yazılımı doğrudan AUR'den kurabilirsiniz, ancak temel kurulum bunu yapmaz — yalnızca üçüncü taraf tarayıcılar gibi birkaç isteğe bağlı kurulum AUR'den çeker.
5. *Cloudflare bizi DDoS'tan korur*: Omarchy dağıtım altyapısı — ISO'lar, Omarchy paketleri, Arch yansısı — Cloudflare'in zorlu DDoS kalkanının arkasında korunur ve onların CDN'inde barındırılır. Bu, mükemmel kullanılabilirlik sağlar.

## Parolalarınızı değiştirme

Şifreli bir kurulumda iki parolanız vardır: önyükleme sırasında sürücünün kilidini açan ve oturum açmak ve `sudo` ile kullanmak için kullandığınız. Kurulum bunları aynı yapar. Omarchy menüsündeki _Güncelle > Parola_, ikisini birden değiştirir, böylece aynı kalırlar: geçerli sürücü parolasını, ardından yeni parolayı sorar, sürücününkini değiştirir ve ardından oturum açma parolanızı buna uyacak şekilde ayarlar. Sürücü şifrelemesi olmadan yalnızca oturum açma parolanızı değiştirir. Bir değişiklik yarıda kesilirse, _Güncelle > Parola_'yı tekrar çalıştırın: sürücünün kilidini şu anda açan parolayı sorar, değişikliği tamamlar ve oturum açma parolanızı buna ayarlar. Başka bir şifreli sürücünün parolasını değiştirmek için bir terminalde `omarchy-drive-password` çalıştırın.

## Kullanmış olduğunuz bir makineyi başkasına verme

Makinenizi başka birine veriyorsanız, onu yeniden kurmanız gerekmez. Omarchy menüsünde _Kaldır > Fabrika Sıfırlaması_'nı çalıştırın, onaylamak için `reset` yazın, istenirse sürücü şifreleme parolanızı girin ve yeniden başlatın. Bu, her kullanıcı hesabını ve `/home` içindeki her şeyi siler, kurulumdan bu yana yaptığınız tüm paketleri ve sistem değişikliklerini atar ve makinenin kimliğini — ağ bağlantılarını, ana bilgisayar anahtarlarını ve her şeyi — temizler. Geri gelen, ilk önyüklemedeki kurulum sihirbazıdır; yeni sahibinin kendi adını, parolasını ve şifreleme parolasını girmesi için hazırdır.

Bu, yükleyicinin aldığı temel anlık görüntüyü geri yükleyerek çalışır, bu yüzden yalnızca Omarchy ISO'sundan kurulmuş makinelerde kullanılabilir. Ve şifrelemesiz bir sürücüde, sıfırlama güvenli bir silme değil silme işlemidir, bu yüzden veriler hassassa bunun yerine yeni bir kurulum yapın.

## Parolasız sudo

Bazen `sudo`'nun sormayı bırakmasını istersiniz, en sık da bir AI ajanı sizin için uzun bir sistem işini yaparken. _Kurulum > Güvenlik > Parolasız Sudo_, erişime ne kadar süre izin verileceğini sorar: **15 dakika**, **1 Saat**, **1 Gün** veya **Kalıcı olarak**. Erişim etkinken diğer menü çubuğu göstergelerinin yanında kırmızı bir uyarı simgesi görünür. Erişimi kapatmak için ona tıklayın veya komutu tekrar çalıştırın. `omarchy-sudo-passwordless 30` ile kendi dakika sayınızı (1 ile 1440 arasında) da geçirebilir veya `omarchy-sudo-passwordless permanent` kullanabilirsiniz.

Süreli erişim, son tarihi aşan bir askıya almadan devam edildikten hemen sonra da dahil olmak üzere otomatik olarak sona erer. Bilgisayarı yeniden başlatmak bunu erken bitirir. Kalıcı erişim yeniden başlatmalardan sonra da kalır ve siz devre dışı bırakana kadar etkin kalır.

Omarchy'nin ayarlar paketini güncellemek veya kaldırmak, sona erme desteği değişmeden önce herhangi bir geçici izni sona erdirir. Komut bir yetkilendirme veya temizleme hatası bildirirse, başka bir izin etkinleştirmeye çalışmadan önce bunu çözün; bir hata, parolasız erişimin etkin olmadığı anlamına gelmez.

Bu konuda gözünüz açık olsun: açıkken, kullanıcınız olarak çalışan her şey, sorulmadan root olarak her şeyi yapabilir. Bütün mesele bu, ve bütün risk de bu.

## İmzalama Anahtarları

Tüm ISO imzaları ve Omarchy repo paketi için genel anahtar `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([openpgp.org'da doğrulayın](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi de bunu içerir ve olası güncellemeleri sorunsuz bir şekilde dağıtmak için kullanılacaktır.

Herhangi bir ISO sürümünün imzasını, URL'sine `.sig` ekleyerek bulabilirsiniz, örneğin `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` veya `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
