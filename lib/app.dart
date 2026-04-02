import 'package:base_project/routes/routes.dart';
import 'package:core_package/generated/core_translation/core_translations.dart';
import 'package:flutter/material.dart';
import 'features/core/presentation/page/home_page.dart';
import 'generated/translation/translations.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  void initState() {
    super.initState();
    AppRoutes.init(HomePage.path);
    // ScreenLoader.setDialogProvider(MainScreenLoaderDialogProvider());
    // WidgetsBinding.instance.addPostFrameCallback((e) {
    //   getIt<AuthCubit>().init();
    // });
  }

  // var authCubit = getIt<AuthCubit>();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      localizationsDelegates: [
        ...CoreTranslations.localizationsDelegates,
        ...Translations.localizationsDelegates,
      ],
      supportedLocales: [
        ...CoreTranslations.supportedLocales,
        ...Translations.supportedLocales,
      ],
      // theme: context.theme,
      locale: Locale('ar'),
      debugShowCheckedModeBanner: false,
      routerConfig: AppRoutes.goRouterConfig,
      builder: (context, child) {
        return Builder(
          builder: (context) {
            if (child == null) {
              return const SizedBox();
            }
            return Listener(
              behavior: HitTestBehavior.translucent,
              onPointerDown: (_) {
                FocusManager.instance.primaryFocus?.unfocus();
              },
              child: MediaQuery(
                data: MediaQuery.of(
                  context,
                ).copyWith(textScaler: TextScaler.linear(1)),
                child: SafeArea(
                  top: false,
                  left: false,
                  right: false,
                  child: child,
                ),
              ),
            );
          },
        );
      },
    );
  }
}
