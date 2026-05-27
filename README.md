# HukukçuPDF

PDF görüntüleyici ve düzenleyici. Açıklama ekleme, birleştirme, ayırma, metin düzenleme, çizim, imzalama, yazdırma, düzleştirme ve parola korumalı PDF'leri açma. Kurulum veya taşınabilir çalıştırma. Tek Windows EXE, ~6 MB, ek runtime gerektirmez.

HukukçuPDF, GPLv3 lisanslı KillerPDF projesinden türetilmiş bir fork'tur.

Orijinal proje:
https://github.com/SteveTheKiller/KillerPDF

## Özellikler

- PDFium üzerinden yüksek kaliteli render
- Birden fazla PDF birleştirme ve seçili sayfaları ayırma, sürükle-bırak sayfa sıralama
- PDF sayfalarını yüksek kalitede PNG, JPG veya TIFF görsellerine dönüştürme ve kaydetme
- PNG, JPG veya TIFF formatındaki tek veya çoklu görselleri PDF'e dönüştürme (çoklu görselleri tek PDF'te birleştirme seçeneğiyle)
- Orijinal belgeye uyumlu font eşleştirmesiyle satır içi metin düzenleme
- Metin kutuları, serbest çizim ve ayarlanabilir renk, boyut ve opaklıkla vurgulama
- Yeniden kullanılabilir imza çizme veya PNG/JPG/BMP görselini imza olarak içe aktarma, sayfaya tıklayarak yerleştirme
- Herhangi bir sayfaya yeniden boyutlandırılabilir görsel ekleme — köşe tutacağını sürükleyerek ölçeklendirin, kaydederken PDF'e gömülür
- Köşe sürükleme tutucaklarıyla kırpma aracı; Enter ile uygula, Escape ile iptal, bir veya tüm sayfalardan kırpmayı kaldır
- Sağ tık kenar çubuğu: boş sayfa ekle, saat/ters saat yönünde döndür, yukarı/aşağı taşı, ayıkla veya sil — çoklu sayfa seçiminde çalışır
- Tıklanabilir PDF bağlantıları ve iç çapraz referanslar, TOC geri bağlantıları dahil
- Çok sayfalı grid görünümü — tüm sayfaların kaydırılabilir grid'i ile odaklı tek sayfa görünümü arasında geçiş
- Kaydırma tekerleği senkronizasyonlu yakınlaştırma önayarı; Pencere boyutunda Sığdır ve Sayfayı Sığdır otomatik uygulanır
- Araç çubuğunda sayfa numarası atlama kutusu — sayfa numarası yazıp Enter'a basın
- Ok tuşu gezintisi ve orta fare düğmesiyle kaydırma
- Ctrl+S mevcut dosyaya kaydeder; Ctrl+Shift+S Farklı Kaydet açar
- Klavye kısayolu katmanı — tam kısayol referansı için Ctrl+? tuşlarına basın
- Sonuç vurgulama ile tüm belgede tam metin arama, metin kopyalamak için sürükle-seç
- Açıklamaların yazdırma çıktısına düzleştirildiği yazdırma desteği
- Düzleştirilmiş PDF kaydetme: her sayfayı 150 DPI'da rasterize ederek tamamen düzenlenemez belge oluşturur
- Parola korumalı PDF desteği: hata vermek yerine parola sorar
- Kendi kendini kuran EXE: kullanıcı başına %LOCALAPPDATA%'ya kurar (UAC gerektirmez), PDF dosya işleyicisi olarak kaydeder, Başlat Menüsü ve isteğe bağlı Masaüstü kısayolları ekler, Program Ekle/Kaldır üzerinden temiz kaldırır

## Gereksinimler

- Windows 10 veya 11 (x64)
- Ek runtime kurulumu gerekmez. Gerekli her şey EXE içinde (her desteklenen Windows sürümünde bulunan .NET Framework 4.8 hedeflenir).

## İndirme

Son sürüm GitHub Releases üzerinden indirilebilir:

[HukukçuPDF.exe indir](https://github.com/ZekaiSuni/HukukcuPDF/releases/latest/download/HukukcuPDF.exe)

## Kaynaktan derleme

```powershell
git clone https://github.com/ZekaiSuni/HukukcuPDF.git
cd HukukcuPDF
dotnet publish KillerPDF.csproj -c Release
```

Çıktı `bin/Release/net48/publish/` konumuna yazılır.

Derlemek için .NET 8 SDK veya üzeri gereklidir (çıktı .NET Framework 4.8 hedeflese de).

## Değişiklik Günlüğü

[CHANGELOG.md](CHANGELOG.md) dosyasına bakın.

## Gizlilik

HukukçuPDF yerel çalışan bir uygulamadır. PDF içeriği, dosya adı, kullanıcı verisi veya işlem geçmişi herhangi bir sunucuya gönderilmez.

Uygulama çalışma zamanında dış bağlantı açmaz ve kullanıcı dosyalarını herhangi bir sunucuya göndermez. PDF dosyalarının içinde bulunan harici bağlantılar güvenlik ve gizlilik gerekçesiyle devre dışı bırakılmıştır.

## Lisans

GPLv3. [LICENSE](LICENSE) dosyasına bakın. Fork, değişiklik veya yeniden dağıtım yaparsanız, sürümünüz de kaynak koduyla birlikte GPLv3 altında yayınlanmalıdır.
