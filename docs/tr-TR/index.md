---
title: Bildirimler
description: Bildirim ve rahatsız etme modunu kontrol etmek için kullanın.
---

`argvus-notifications` bildirim komutunu ve Dunst yapılandırmasını sağlar. Genel arayüzü şunları içerir:

```sh
argvus notifications status
argvus notifications dnd status
argvus notifications dnd on
argvus notifications dnd off
argvus notifications dnd toggle
argvus notifications corners RADIUS
```

`argvus notifications corners RADIUS` bildirim kartlarının köşe yarıçapını piksel olarak ayarlar. Düzen ayarları bu yarıçapı uygulamak için kullanır; kullanıcılar bunu Denetim Merkezi üzerinden değiştirir.

Geçmiş, Rahatsız Etmeyin açıkken de görünür. Bildirimler uygulamaya göre gruplanır ve başlangıçta son önizlemeyle daraltılır. Grubu genişletip başlığı seçerek tam metni okuyabilirsiniz. Bir grubu veya tüm geçmişi temizleyebilirsiniz. Güncellemeler açık grupları korur. Tema yeniden yüklemesi Rahatsız Etmeyin sırasında ertelenir.

Açılır bildirimler 280–380 px genişliğinde kartlardır ve yüksekliği dinamik olarak en fazla 160 px'tir; taşma göstergesiyle iki bildirim görünebilir. Her kart 48 px simge, temanın vurgu renginde uygulama adı, kalın başlık ve ileti metnini gösterir. Gönderen bir ilerleme değeri verdiğinde ilerleme çubuğu görünür. Uygulama adı vermeyen gönderenlerde ("notify-send" bildirenler) ad satırı gösterilmez. Kritik bildirimler temanın kritik arka planını ve daha belirgin bir kenarlığı kullanır.

Kart köşeleri pencere köşelerini izler: Sticky modunda köşeler kare, Denetim Merkezi'nin kenarlık ayarlarında Rounded etkinse aynı yarıçapla yuvarlaktır (Spaced varsayılan olarak etkinleştirir). Kart arka planı, saydamlık efekti etkinse yarı saydam, devre dışıysa opaktır.

Kart, uygulamanın gönderdiği simgeyi veya görseli gösterir. Tanınan bir uygulama (tarayıcılar, Discord, Spotify, Telegram, Slack, Steam ve diğerleri; `[argvus-app-*]` kurallarında tanımlı) simge göndermezse kendi simgesi kullanılır; diğer her gönderici, önem derecesine göre seçilen genel bir simge alır. ARGVUS'un kendi gönderdiği bildirimler ARGVUS adını ve konusuna uygun bir simge gösterir. Paket, gizli bir `argvus-notifications` simge teması kurar; böylece Flatpak kurulu olsa bile paketlenmiş uygulamaların simgeleri bulunur ve paket `papirus-icon-theme` paketine bağlıdır. Mevcut kurulumlar simge kurallarını, oturum açma veya yapılandırma yeniden yüklemesinde yalnızca `icon_theme` hâlâ önceki paket değerindeyse ya da eski kart düzeni taşınıyorsa alır; özelleştirilmiş `icon_theme` korunur ve bu durumda simge kuralları da eklenmez.

Başka bir uygulama için yedek simge eklemek üzere, `$XDG_CONFIG_HOME/argvus/data/dunst/dunstrc` dosyasındaki kendi `dunstrc` dosyanıza aşağıdaki örnekteki gibi bir kural ekleyin. Dunst kuralında `icon` bir eşleşme koşuludur, gösterilecek simge değildir; simgeyi `default_icon` belirler.

```ini
[my-app]
    appname = "My App*"
    default_icon = my-app
```

Mevcut kurulumlar: Kullanıcının `dunstrc` dosyasındaki, hâlâ önceki bir paket varsayılanına eşit olan değerler oturum açılırken veya yapılandırma yeniden yüklenirken yeni karta göre güncellenir; özelleştirilmiş değerler korunur. Kullanıcı genel `format` anahtarını özelleştirmişse eski boyut ve aralık değerleri olduğu gibi bırakılır. `corner_radius`, `icon_corner_radius` ve `progress_bar_corner_radius` anahtarlarını ARGVUS yönetir.

```ini
dmenu = /usr/bin/argvus notification-action-picker
```
