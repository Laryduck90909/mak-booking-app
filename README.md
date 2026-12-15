# M.A.K Booking v2.0

تطبيق Flutter موحّد لحجز خدمات التصميم والمواقع والكتابة، بثلاث واجهات: عميل، موظف، ومدير.

## المشروع الحقيقي

أُجري التشغيل والبناء من الجذر. مجلد `MAK_Booking` القديم لم يعد جزءاً من المشروع.

```bash
flutter pub get
flutter run --dart-define=SUPABASE_URL=https://PROJECT.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=YOUR_ANON_KEY
```

بدون مفاتيح Supabase يعمل وضع التجربة محلياً فقط. حزم Release لا ترجع إلى وضع التجربة عند نقص إعدادات Supabase.

## إصدار المنصات

بناء الإصدارات يتم عبر GitHub Actions عند إنشاء tag يبدأ بـ `v`، أو عبر تشغيل workflow يدوياً.

ملفات الإنتاج المطلوبة:

- شعار التطبيق: `assets/logos/mak_icon.png`
- شعارات الأقسام: `assets/logos/mak_design.png` و`assets/logos/mak_webs.png` و`assets/logos/mak_writers.png`
- صور Mockups: `assets/mockups/<key>.png`
- خدمة ووثائق الخلفية: ملفات `supabase/schema_v3_fixed.sql` ثم `supabase/schema_v2_additions.sql`

الأسرار المطلوبة:

| المنصة | الأسرار |
|---|---|
| الجميع | `SUPABASE_URL`, `SUPABASE_ANON_KEY` |
| Android | `ANDROID_KEYSTORE_BASE64`, `ANDROID_STORE_PASSWORD`, `ANDROID_KEY_PASSWORD`, `ANDROID_KEY_ALIAS` |
| iOS | `IOS_P12_BASE64`, `IOS_P12_PASSWORD`, `IOS_PROVISION_BASE64`, `IOS_TEAM_ID`, `IOS_PROFILE_NAME`, `IOS_BUNDLE_ID` |

راجع `docs/ASSETS_GUIDE.md` و`docs/CHANGELOG.md` للتفاصيل.
