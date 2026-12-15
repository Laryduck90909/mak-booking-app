# نشر إصدار الإنتاج

يعمل سير العمل `.github/workflows/release.yml` على مشروع Flutter الموجود في جذر المستودع، لا على النسخة الأقدم داخل `MAK_Booking/`. عند إنشاء وسم مثل `v2.0.0` يبني ويرفع إلى صفحة GitHub Release ملفات منفصلة:

- `MAK-Booking-android.apk`: APK موقّع بمفتاح إصدار Android.
- `MAK-Booking-Windows-Setup.exe`: مُثبّت Windows بصيغة EXE يضم ملفات Flutter اللازمة؛ لا يُنشر مجلد الملفات أو ZIP.
- `MAK-Booking-ios.ipa`: IPA موقّع للتوزيع عبر App Store Connect.

يُبنى التطبيق مع `DEMO_MODE=false`. يفشل الإصدار إذا لم تُضبط بيانات Supabase أو مفاتيح التوقيع، بدلاً من إنشاء حزمة تجريبية أو غير موقّعة.

## إعدادات GitHub Actions

أضف المتغيرات التالية من **Settings → Secrets and variables → Actions → Variables**:

- `IOS_BUNDLE_ID`: معرّف التطبيق المسجّل لدى Apple، ويجب أن يطابق ملف التوزيع.
- `IOS_TEAM_ID`: معرّف فريق Apple Developer.

وأضف الأسرار التالية من تبويب **Secrets**:

- `SUPABASE_URL` و`SUPABASE_ANON_KEY`.
- `ANDROID_KEYSTORE_BASE64` و`ANDROID_KEYSTORE_PASSWORD` و`ANDROID_KEY_ALIAS` و`ANDROID_KEY_PASSWORD` لمفتاح التوقيع الذي ستستمر باستخدامه لكل تحديث Android.
- `IOS_CERTIFICATE_BASE64` و`IOS_CERTIFICATE_PASSWORD` و`IOS_PROVISIONING_PROFILE_BASE64` لشهادة Apple Distribution وملف App Store provisioning المطابقين لمعرّف التطبيق.

لا تضع `service_role` أو كلمة مرور قاعدة البيانات في التطبيق أو في `SUPABASE_ANON_KEY`. استخدم ملف keystore وشهادة Apple الخاصين بحسابك، ولا تشاركهما أو تنشئ مفتاح Android جديداً عند كل إصدار.

## SQL في Supabase

للمشروع الحالي في جذر المستودع، افتح **Supabase → SQL Editor** ونفّذ محتوى الملفين كاملين، بهذا الترتيب:

1. `supabase/schema_v3_fixed.sql` لإنشاء المخطط الأساسي والسياسات والدوال والتخزين.
2. `supabase/schema_v2_additions.sql` لإضافة ميزات النسخة الحالية؛ هذا الملف يعتمد على مخطط V3 رغم اسمه، ويذكر ترتيب التشغيل في مقدمته.

إذا كانت قاعدة البيانات قد طُبّق عليها ملف V3 بالفعل، شغّل ملف الإضافات فقط. احتفظ بنسخة احتياطية قبل ترقية قاعدة إنتاجية. لا تستخدم `MAK_Booking/supabase/schema.sql` لهذا الإصدار؛ فهو يخص نسخة التطبيق الأقدم داخل المجلد الفرعي.
