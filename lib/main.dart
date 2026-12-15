import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'app.dart';
import 'core/config.dart';
import 'core/state.dart';
import 'data/catalog.dart';
import 'data/demo_repo.dart';
import 'data/supabase_repo.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await appState.loadPrefs();
  await Catalog.load();

  if (AppConfig.demoOnly) {
    if (kReleaseMode && (AppConfig.demoFlag || AppConfig.missingReleaseBackend)) {
      runApp(const ReleaseConfigurationError());
      return;
    }
    repo = DemoRepo();
  } else {
    try {
      await Supabase.initialize(url: AppConfig.supabaseUrl, anonKey: AppConfig.supabaseAnonKey);
      repo = SupabaseRepo();
    } catch (_) {
      if (kReleaseMode) {
        runApp(const ReleaseConfigurationError());
        return;
      }
      repo = DemoRepo();
    }
  }
  runApp(const MakApp());
}

class ReleaseConfigurationError extends StatelessWidget {
  const ReleaseConfigurationError({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Directionality(
          textDirection: TextDirection.rtl,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.cloud_off, size: 64),
                  SizedBox(height: 16),
                  Text(
                    'تعذر تشغيل التطبيق في وضع الإصدار',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'إعدادات Supabase غير مكتملة. راجع أسرار GitHub ثم أعد تشغيل البناء.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
