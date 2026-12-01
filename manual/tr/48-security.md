# Güvenlik

Omarchy güvenliği son derece ciddiye alır. Bu, _Gerçek Dünya_'da _Gerçek İş_ yapmak için kullanabileceğin bir işletim sistemi olmak üzere tasarlandı. Bir dizüstü bilgisayarı kaybetmek bir güvenlik acil durumuna yol açamamalı. İşte yaptıklarımız:

1. *Tam disk şifrelemesi her zaman açık*: Bu, verilerinin fiziksel korunmasını sağlamanın en önemli adımıdır. Bilgisayarın kaybolur ya da çalınırsa, veriler standart LUKS (Linux Unified Key Setup) kullanılarak tamamen şifrelenmiş durumdadır.
2. *Güvenlik duvarı varsayılan olarak etkin*: Gelen tüm trafik varsayılan olarak engellenir, birkaç istisna dışında: [LocalSend](https://localsend.org/) için 53317 numaralı bağlantı noktası; Docker köprü adresindeki (172.17.0.1) bilgisayarın kendi çözümleyicisine yönelik DNS sorguları, Docker'ın kapsayıcılarına verdiği özel adres aralıklarından kabul edilir; ve çok noktaya yayın DNS'i (5353 numaralı bağlantı noktası), yazıcıların ve ağındaki diğer cihazların birbirini bulmasını sağlar ve ayrıca bilgisayarının adını orada duyurur. Bunların üzerine, güvenlik duvarı UFW'nin ping, yönlendiricinden adres alma (DHCP) ve UPnP keşfi için standart izinlerini korur. ssh bile, sen _Ayarlar > Güvenlik > SSHD_ üzerinden açana kadar kapalıdır; bu, SSH anahtarını yetkilendirir, parolayla oturum açmayı kapatır ve ancak ondan sonra 22 numaralı bağlantı noktasını açar (kaba kuvvet saldırılarına karşı hız sınırlamalıdır). Docker erişimini bile, kapsayıcılarının yanlışlıkla dünyaya açılmasını önlemek için [ufw-docker](https://github.com/chaifeng/ufw-docker) kurulumunu kullanarak kilitliyoruz.
3. *Arch her zaman en son güncellemelere sahip*: Omarchy'nin üzerine inşa edildiği temel dağıtım olan Arch, yuvarlanan bir dağıtımdır. Bu, herhangi bir pakette keşfedilen ve yamalanan herhangi bir güvenlik açığının `omarchy-update` kullanılarak hızla kurulabilecek duruma geldiği anlamına gelir. Bu şekilde her zaman her şeyin en son, en güvenli sürümlerini çalıştırırsın.
4. *Omarchy kendi paketlerini ve mirror'ını sürdürür*: Omarchy varsayılan olarak yalnızca Arch'ın kendi core/extra/multilib depolarındaki (ARM makinelerde Arch Linux ARM'ın) paketlere ve kendi Omarchy Package Repository'sine güvenir. Yazılımı doğrudan AUR'dan kurabilirsin, ancak temel kurulum bunu yapmaz — yalnızca üçüncü taraf tarayıcılar gibi birkaç isteğe bağlı kurulum AUR'dan çeker.
5. *Cloudflare bizi DDoS'tan korur*: Omarchy dağıtım altyapısı — ISO'lar, Omarchy paketleri, Arch mirror'ı — Cloudflare'ın zorlu DDoS kalkanının arkasında korunur ve onların CDN'si üzerinde barındırılır. Bu, olağanüstü erişilebilirlik sağlar.

## Parolalarını değiştirme

Şifreli bir kurulumda iki parolan vardır: biri önyükleme sırasında sürücünün kilidini açan, diğeri oturum açmak ve `sudo` ile kullandığın. Kurulum bunları aynı yapar. Omarchy menüsündeki _Güncelle > Parola_, ikisini birden değiştirir, böylece aynı kalırlar: mevcut sürücü parolasını, ardından yeni parolayı sorar, sürücününkini değiştirir ve sonra oturum açma parolanı eşleşecek şekilde ayarlar. Sürücü şifrelemesi olmadan yalnızca oturum açma parolanı değiştirir. Bir değişiklik yarıda kesilirse, _Güncelle > Parola_'yı tekrar çalıştır: sürücünün kilidini şimdi açan parolayı sorar, değişikliği tamamlar ve oturum açma parolanı ona ayarlar. Başka bir şifreli sürücünün parolasını değiştirmek için bir terminalde `omarchy-drive-password` çalıştır.

## Zaten kullandığın bir makineyi devretme

Makineni bir başkasına teslim ediyorsan, onu yeniden kurmak zorunda değilsin. Omarchy menüsünde _Kaldır > Fabrika Sıfırlaması_'nı çalıştır, onaylamak için `reset` yaz, istenirse sürücü şifreleme parolanı gir ve yeniden başlat. Bu, her kullanıcı hesabını ve `/home` içindeki her şeyi siler, kurulumdan bu yana yaptığın tüm paketleri ve sistem değişikliklerini atar ve makinenin kimliğini — ağ bağlantıları, host anahtarları ve hepsini — temizler. Geri gelen şey, ilk önyüklemedeki kurulum sihirbazıdır; yeni sahibinin kendi adını, parolasını ve şifreleme parolasını girmesi için hazırdır.

Yükleyicinin aldığı temel anlık görüntüyü geri yükleyerek çalışır, bu yüzden yalnızca Omarchy ISO'sundan kurulmuş makinelerde kullanılabilir. Ve eski yükleyicilerin izin verdiği gibi şifreleme olmadan kurulmuş bir sürücüde, sıfırlama güvenli bir silme değil silmedir; bu yüzden veriler hassassa bunun yerine sıfırdan kurulum yap.

## Parolasız sudo

Bazen `sudo`'nun sormayı bırakmasını istersin; en sık da bir AI agent'ı senin için uzun bir sistem işi yaparken. _Ayarlar > Güvenlik > Parolasız Sudo_, erişime ne kadar süre izin verileceğini sorar: **15 dakika**, **1 Saat**, **1 Gün** veya **Kalıcı olarak**. Erişim aktifken diğer menü çubuğu göstergelerinin yanında kırmızı bir uyarı simgesi görünür. Erişimi kapatmak için ona tıkla ya da komutu tekrar çalıştır. `omarchy-sudo-passwordless 30` ile kendi dakika sayını da (1 ile 1440 arasında) verebilirsin ya da `omarchy-sudo-passwordless permanent` kullanabilirsin.

Süreli erişim, son tarihi aşan bir askıya alma durumundan devam ettikten hemen sonra da dahil olmak üzere otomatik olarak sona erer. Bilgisayarı yeniden başlatmak onu erkenden bitirir. Kalıcı erişim yeniden başlatmalardan sonra da sürer ve sen devre dışı bırakana kadar etkin kalır.

Omarchy'nin ayarlar paketini güncellemek veya kaldırmak, süre sonu desteği değişmeden önce her türlü geçici izni sona erdirir. Komut bir yetkilendirme veya temizleme hatası bildirirse, başka bir izin etkinleştirmeye çalışmadan önce onu çöz; bir hata, parolasız erişimin etkin olmadığı anlamına gelmez.

Bu konuda gözün açık olsun: açıkken, kullanıcın olarak çalışan her şey, kendisine sorulmadan root olarak her şeyi yapabilir. Bütün mesele bu, bütün risk de bu.

## Parolasız oturum açma

Bazı makinelerin, disk parolasını yazacak kimse orada olmadan başlaması gerekir: uzak bir makine, bir ev sunucusu ya da bir agent'a teslim ettiğin bir makine. _Ayarlar > Güvenlik > Parolasız Oturum Açma_, diskin kilidini açan bir anahtarı önyükleme görüntüsüne koyar, böylece makine **Sonraki önyükleme**, **Sonraki 3 önyükleme** veya **Her zaman** için doğrudan masaüstüne önyüklenir. Uykudan uyanmak da parolanı sormayı bırakır. Kapatmak için tekrar çalıştır; bu, anahtarı diskten kaldırır.

Açıkken, şifreleme artık makineyi onu alan birine karşı korumaz: anahtar onunla birlikte gider. Onu yalnızca ihtiyacın olduğu sürece aç.

## İmzalama Anahtarları

Tüm ISO imzaları ve Omarchy repo paketi için genel anahtar `40DFB630FF42BCFFB047046CF0134EE680CAC571` değeridir ([openpgp.org'da doğrula](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi de bunu içerir ve olası güncellemeleri sorunsuz bir şekilde sunmak için kullanılacaktır.

Herhangi bir ISO sürümünün imzasını, URL'sine `.sig` ekleyerek bulabilirsin; örneğin `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` veya `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
