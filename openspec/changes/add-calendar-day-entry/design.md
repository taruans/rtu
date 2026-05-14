## Context

Uygulama native iOS SwiftUI yapısında ilerliyor. Mevcut açılış ekranında profil, yeni kayıt için `DatePicker`, kayıt listesi ve takvim bölümü aynı `List` içinde yer alıyor. Takvim bölümü bugün kayıtlı ve tahmini dönemleri liste formatında gösteriyor; kullanıcı takvimdeki bir güne dokunarak kayıt ekleyemiyor.

Bu değişiklik, açılış ekranındaki takvim alanını pasif liste görünümünden etkileşimli bir gün seçme yüzeyine dönüştürür. İlk sürümde harici takvim kütüphanesi eklenmeden SwiftUI ile basit aylık grid görünümü uygulanmalıdır.

## Goals / Non-Goals

**Goals:**
- Açılış sayfasında görünür, aylık takvim benzeri bir grid göstermek.
- Kullanıcının takvimde bir güne dokunarak o günü yeni regl başlangıç tarihi olarak seçmesini sağlamak.
- Seçilen günün kayıt ekleme akışında otomatik kullanılmasını sağlamak.
- Kayıtlı, tahmini ve seçili günlerin görsel olarak ayırt edilmesini sağlamak.
- Mevcut dönem kayıt yönetimi ve tahmin davranışını bozmamak.

**Non-Goals:**
- Çok aylı gelişmiş takvim navigasyonu, sonsuz kaydırma veya sistem Calendar entegrasyonu eklemek.
- Kayıt ekleme için yeni backend veya kalıcı veri katmanı oluşturmak.
- Arkadaş paylaşımı davranışını değiştirmek.
- Regl bitiş günü veya semptom kaydı gibi yeni sağlık verisi alanları eklemek.

## Decisions

1. Takvim grid’i açılış ekranındaki `CycleCalendarSection` içinde gösterilir.
   - Rationale: Kullanıcı uygulamayı açtığında kayıtlı/tahmini durum ve yeni kayıt eylemi aynı bağlamda görünür.
   - Alternative considered: Ayrı bir takvim sekmesi eklemek daha fazla alan sağlar, ancak kullanıcının hızlı kayıt ihtiyacını açılış ekranından uzaklaştırır.

2. Gün seçimi `CycleTrackingViewModel.selectedCalendarDate` üzerinden yönetilir.
   - Rationale: Seçili gün hem görsel vurguyu hem de kayıt eyleminde kullanılacak tarihi tek kaynakta tutar.
   - Alternative considered: Takvim view içinde lokal state tutmak daha kolaydır, ancak kayıt ekleme davranışıyla senkronizasyonu kırılgan hale getirir.

3. Takvimden kayıt ekleme mevcut `addPeriodRecord` davranışını kullanır.
   - Rationale: Yeni akış mevcut domain davranışını tekrar kullanır ve kayıt/tahmin hesaplamalarını tek yerde tutar.
   - Alternative considered: Takvim için ayrı kayıt metodu eklemek UI niyetini daha açık yapabilir, ancak domain davranışını çoğaltır.

4. İlk uygulama basit ay grid’i ile sınırlıdır.
   - Rationale: İstek açılış sayfasında takvim görünümü ve gün seçimi gerektiriyor; üçüncü parti bağımlılık veya karmaşık takvim navigasyonu gerekli değildir.
   - Alternative considered: Apple `DatePicker` graphical style kullanılabilir, ancak kayıtlı/tahmini/seçili günleri özelleştirilmiş şekilde ayırt etmek daha sınırlıdır.

## Risks / Trade-offs

- Ay grid’i küçük ekranlarda sıkışabilir -> Hücreler sabit minimum boyutla ve kısa gün numarasıyla tasarlanmalıdır.
- Kullanıcı yanlış güne dokunup kayıt ekleyebilir -> Seçili gün açıkça vurgulanmalı ve kayıt ekleme butonu seçili günü metin olarak göstermelidir.
- Kayıtlı ve tahmini günler aynı güne denk gelebilir -> Kayıtlı durum görsel öncelik almalı, tahmini durum ikincil işaretlenmelidir.
- İlk sürümde ay değiştirme yoksa kullanıcı geçmiş/gelecek ay kaydı girmekte zorlanabilir -> Takvim grid’i mevcut ay için uygulanır, eski `DatePicker` veya sonraki iterasyonda ay navigasyonu ekleme yolu korunur.

## Migration Plan

Veri migrasyonu yoktur. UI ve view model değişikliği mevcut kayıt API’sini kullanır. Geri alma durumunda yeni takvim grid’i kaldırılarak mevcut `DatePicker` + buton akışına dönülebilir.

## Open Questions

- İlk uygulamada ay değiştirme kontrolleri de istenecek mi, yoksa sadece mevcut ay yeterli mi?
- Seçilen güne dokununca kayıt doğrudan mı oluşturulmalı, yoksa kullanıcının ayrı bir "Kaydet" onayı vermesi mi tercih edilmeli?
