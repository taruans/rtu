## Why

Açılış ekranı şu anda kayıt eklemeyi ayrı bir tarih seçici ve buton akışıyla sunuyor; kullanıcı için en doğal davranış takvim üzerinde günü görüp doğrudan o günü seçerek kayıt girmektir. Takvim alanını açılış deneyiminin belirgin bir parçası yapmak, regl kaydı ekleme akışını daha hızlı ve anlaşılır hale getirir.

## What Changes

- Açılış sayfasında kullanıcının hemen görebileceği bir takvim görünümü yer alır.
- Kullanıcı takvimde bir güne dokunarak yeni regl başlangıç kaydı ekleme akışını başlatabilir.
- Seçilen gün kayıt formuna otomatik aktarılır; kullanıcı onayladığında kayıt o gün için oluşturulur.
- Takvim, kayıtlı ve tahmini günleri göstermeye devam ederken seçili günü de ayırt eder.

## Capabilities

### New Capabilities
- Yok.

### Modified Capabilities
- `cycle-tracking`: Açılış ekranındaki takvim görünümü ve takvimden gün seçerek regl kaydı ekleme davranışı eklenir.

## Impact

- SwiftUI açılış ekranı ve takvim bölümü güncellenecek.
- `CycleTrackingViewModel` seçili takvim günü ve takvimden kayıt ekleme eylemini destekleyecek.
- Takvim görünümünün kayıtlı, tahmini ve seçili günleri ayırt etmesi gerekecek.
- Testler, takvimden gün seçiminin yeni kayıt tarihini belirlediğini ve onayla kayıt oluşturduğunu doğrulayacak.
