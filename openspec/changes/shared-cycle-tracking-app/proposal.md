## Why

Kadınlara yönelik regl takip uygulamaları çoğunlukla bireysel kullanım senaryosuna odaklanır; oysa bazı kullanıcılar döngü tarihlerini güvendikleri arkadaşlarıyla paylaşarak destek, planlama ve görünürlük kazanmak ister. Bu değişiklik, uygulamayı sıradan bir kişisel takip aracından sosyal bağlamı olan daha ayırt edici bir deneyime taşır.

## What Changes

- Kullanıcıların regl başlangıç tarihlerini, döngü uzunluklarını ve yaklaşan tahmini dönemlerini takip edebileceği temel bir döngü takip deneyimi tanımlanır.
- Kullanıcıların seçtikleri arkadaşlarıyla döngü tarihlerini paylaşabilmesi için izinli paylaşım modeli eklenir.
- Paylaşımın kimlerle yapıldığı, hangi bilginin görünür olduğu ve erişimin geri alınabildiği açık ürün davranışları olarak ele alınır.
- Arkadaş tarafında paylaşılan döngü bilgilerinin anlaşılır, sınırlı ve mahremiyet odaklı biçimde görüntülenmesi kapsama alınır.

## Capabilities

### New Capabilities
- `cycle-tracking`: Kullanıcının regl ve döngü tarihlerini kaydetmesi, güncellemesi ve tahmini sonraki dönemleri görmesi.
- `cycle-sharing`: Kullanıcının döngü tarihlerini seçili arkadaşlarıyla paylaşması, paylaşımı yönetmesi ve paylaşılan bilgileri görüntülemesi.

### Modified Capabilities
- Yok.

## Impact

- Uygulama hedefi iOS native istemcidir; uygulama yüzeyleri Swift/SwiftUI tabanlı yerel iOS deneyimi olarak ele alınır.
- Yeni kullanıcı akışları: döngü kaydı, takvim görünümü, arkadaş seçimi ve paylaşım yönetimi.
- Yeni veri modelleri: döngü kayıtları, paylaşım izinleri ve arkadaş ilişkileri.
- Yeni uygulama yüzeyleri: kullanıcıya ait takip ekranı ve paylaşılan döngü görünümü.
- Mahremiyet ve yetkilendirme kontrolleri, ürünün temel güvenlik gereksinimlerinden biri haline gelir.
