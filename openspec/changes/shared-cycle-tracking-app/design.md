## Context

Bu değişiklik, uygulamanın ilk ürün kabiliyetlerini tanımlar: kişisel regl/döngü takibi ve bu bilginin seçili arkadaşlarla paylaşılması. Uygulama iOS native olarak geliştirilecektir; istemci tarafında Swift ve SwiftUI temelli yerel iOS mimarisi hedeflenir. Mevcut repo içinde uygulanmış ürün mimarisi veya mevcut spec bulunmadığı için tasarım, iOS istemci sınırlarını ve paylaşım için gereken servis/veri sözleşmelerini belirler.

Döngü verisi hassas kişisel sağlık bilgisi niteliğindedir. Bu yüzden paylaşım deneyimi varsayılan olarak kapalı, kullanıcı tarafından açıkça başlatılan ve her zaman geri alınabilir bir izin modeli üzerine kurulmalıdır.

## Goals / Non-Goals

**Goals:**
- iOS native bir uygulama yüzeyi için SwiftUI tabanlı ekran ve akışları tanımlamak.
- Kullanıcının regl başlangıç tarihi, dönem uzunluğu, döngü uzunluğu ve tahmini sonraki dönemini yönetebileceği temel takip modelini kurmak.
- Kullanıcının yalnızca seçtiği arkadaşlarına sınırlı döngü bilgisi paylaşabilmesini sağlamak.
- Paylaşım izni, iptal, görünürlük ve yetkilendirme kurallarını uygulama davranışının merkezine yerleştirmek.
- İlk sürüm için anlaşılır, test edilebilir ve genişletilebilir bir gereksinim seti üretmek.

**Non-Goals:**
- Android, web veya cross-platform istemci uygulaması oluşturmak.
- Tıbbi teşhis, doğurganlık tedavisi yönlendirmesi veya klinik öneri üretmek.
- Herkese açık profil, sosyal akış veya takipçi tabanlı paylaşım modeli oluşturmak.
- Cihaz entegrasyonları, giyilebilir veri senkronizasyonu veya takvim dışa aktarımı eklemek.
- Uygulama içi sohbet, yorum veya grup topluluğu özelliklerini kapsamak.

## Decisions

1. Kullanıcıya ait döngü kayıtları, tekil dönem kayıtları olarak tutulur.
   - Rationale: Kullanıcı geçmiş başlangıç tarihlerini düzenleyebilir ve tahminler geçmiş veriden türetilebilir.
   - Alternative considered: Sadece son regl tarihini tutmak daha basittir, ancak geçmiş görünümü ve doğruluk iyileştirmesi için yetersizdir.

2. iOS istemci SwiftUI ile native olarak tasarlanır.
   - Rationale: SwiftUI, iOS için hızlı iterasyon, yerel erişilebilirlik desteği ve modern Apple platform bileşenleri sağlar.
   - Alternative considered: React Native veya Flutter daha geniş platform erişimi sağlayabilir, ancak bu değişikliğin hedefi iOS native deneyimdir.

3. Tahmini sonraki dönem, kaydedilen başlangıç tarihi ve döngü uzunluğundan türetilir.
   - Rationale: İlk sürüm için şeffaf ve açıklanabilir bir tahmin modeli yeterlidir.
   - Alternative considered: İstatistiksel veya makine öğrenimi tabanlı tahminler ertelenmiştir; başlangıç için veri ihtiyacı ve hata açıklama maliyeti yüksektir.

4. Paylaşım, arkadaş ilişkisi ve açık kullanıcı onayı gerektirir.
   - Rationale: Hassas veride varsayılan güvenlik davranışı, erişimi yalnızca güvenilir ve seçilmiş kişilere vermelidir.
   - Alternative considered: Bağlantı ile paylaşım veya herkese açık profil daha hızlı yayılabilir, ancak mahremiyet riski yüksektir.

5. Arkadaşlara tam döngü geçmişi yerine sınırlı özet bilgi gösterilir.
   - Rationale: Ürünün ayırt edici değeri planlama ve destek görünürlüğüdür; bunun için tüm geçmiş verinin açılması gerekmez.
   - Alternative considered: Tüm takvimi paylaşmak daha kapsamlıdır, ancak ilk sürümde gereksiz veri ifşası yaratır.

6. Paylaşım iptali anında etkili olmalıdır.
   - Rationale: Kullanıcı güveni, erişimin geri alınabilir olmasına bağlıdır.
   - Alternative considered: Periyodik senkronizasyonla gecikmeli iptal teknik olarak kolay olabilir, ancak hassas veri için uygun değildir.

## Risks / Trade-offs

- Yanlış tahmin kullanıcı güvenini azaltabilir -> Tahminler "beklenen/tahmini" olarak etiketlenmeli ve kullanıcı tarafından düzeltilen kayıtlar esas alınmalıdır.
- iOS'a özgü ilk sürüm platform kapsamını daraltır -> Ürün ve tasarım kararları native iOS kalitesine odaklanmalı, platform genişletme ayrı değişiklik olarak ele alınmalıdır.
- Paylaşım ekranı fazla detay gösterirse mahremiyet riski artar -> Arkadaş görünümü minimum gerekli tarih bilgisiyle sınırlanmalıdır.
- Arkadaşlık ilişkisi doğrulanmadan paylaşım yapılırsa istenmeyen erişim oluşabilir -> Paylaşım yalnızca kabul edilmiş arkadaş ilişkileri için açılmalıdır.
- Kullanıcı paylaşımı kapattıktan sonra eski verinin istemcide kalması kafa karıştırabilir -> Erişim sunucu tarafında kontrol edilmeli ve istemci eski paylaşımları yenilemede kaldırmalıdır.

## Migration Plan

Bu değişiklik yeni kabiliyetler tanımladığı için mevcut veri migrasyonu yoktur. Uygulama aşamasında önce döngü kayıt modeli ve yerel kullanıcı akışı, ardından arkadaş ilişkisi ve paylaşım izin modeli eklenmelidir. Geri alma durumunda paylaşım yüzeyleri kapatılabilir; döngü kayıtları kullanıcıya ait temel veri olarak korunabilir.

## Open Questions

- İlk sürümde arkadaşlık sistemi uygulama içinde mi kurulacak, yoksa Apple Contacts gibi iOS kaynaklarıyla desteklenecek mi?
- Arkadaşlara gösterilecek tarih hassasiyeti tam gün mü olacak, yoksa "yaklaşıyor/devam ediyor" gibi daha sınırlı durum bilgisi mi tercih edilecek?
- Bildirimler ilk sürüme dahil edilecek mi, yoksa sadece uygulama içi görünüm mü sağlanacak?
