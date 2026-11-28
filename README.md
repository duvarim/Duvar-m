# BENİ EZİKLE! — GitHub Pages + Supabase

## 1) Supabase veritabanı
1. Supabase projesi oluştur.
2. Sol menüden **SQL Editor** > **New query** aç.
3. `supabase.sql` dosyasının tamamını yapıştır ve **Run** düğmesine bas.

## 2) Supabase bağlantı bilgileri
1. Supabase panelinde **Project Settings** > **API** bölümünü aç.
2. **Project URL** ve **anon / publishable public key** değerlerini kopyala.
3. `index.html` dosyasında şu iki satırı bul:
   - `const SUPABASE_URL = "BURAYA_PROJECT_URL";`
   - `const SUPABASE_ANON_KEY = "BURAYA_ANON_PUBLIC_KEY";`
4. Tırnakların içindeki örnek yazıları kendi bilgilerinle değiştir. Gizli `service_role` / secret key'i ASLA siteye koyma.

## 3) GitHub Pages
1. GitHub'da deponu aç.
2. `index.html` dosyasını deponun ana dizinine yükle (README ve supabase.sql de yüklenebilir).
3. **Settings** > **Pages** bölümüne gir.
4. **Deploy from a branch** seç; `main` ve `/ (root)` seçip Save'e bas.
5. GitHub Pages'in verdiği adresi aç.

## Notlar
- Mesajlar Supabase veritabanında tutulur ve aynı siteyi ziyaret edenler ortak duvarı görür.
- Bu örnek temel bir başlangıçtır; herkese açık gönderim spam ve uygunsuz içerik riski taşır. Siteyi geniş kitleye açmadan önce CAPTCHA, hız sınırı ve moderasyon/şikâyet-kaldırma sistemi ekle.
- Anon/public key tarayıcıda kullanılmak içindir; güvenlik RLS politikalarıyla sağlanır. `service_role` anahtarını paylaşma.
