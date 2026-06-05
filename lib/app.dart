import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

const _title = 'TMDB Client Template';
const _subtitle = 'Starter project for the Stepik Flutter course.';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final useCupertino = !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

    if (useCupertino) {
      return const CupertinoApp(title: _title, home: _CupertinoHomePage());
    }

    return MaterialApp(
      title: _title,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
      ),
      home: const _MaterialHomePage(),
    );
  }
}

class _MaterialHomePage extends StatelessWidget {
  const _MaterialHomePage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(_title)),
      body: const _StarterContent(
        icon: Icons.movie_outlined,
        useCupertinoStyle: false,
      ),
    );
  }
}

class _CupertinoHomePage extends StatelessWidget {
  const _CupertinoHomePage();

  @override
  Widget build(BuildContext context) {
    return const CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(middle: Text(_title)),
      child: SafeArea(
        child: _StarterContent(
          icon: CupertinoIcons.film,
          useCupertinoStyle: true,
        ),
      ),
    );
  }
}

class _StarterContent extends StatelessWidget {
  const _StarterContent({
    required this.icon,
    required this.useCupertinoStyle,
  });

  final IconData icon;
  final bool useCupertinoStyle;

  @override
  Widget build(BuildContext context) {
    final materialTextTheme = Theme.of(context).textTheme;
    final cupertinoTextTheme = CupertinoTheme.of(context).textTheme;
    final titleStyle = useCupertinoStyle
        ? cupertinoTextTheme.navTitleTextStyle.copyWith(fontSize: 22)
        : materialTextTheme.titleLarge;
    final subtitleStyle = useCupertinoStyle
        ? cupertinoTextTheme.textStyle.copyWith(
            color: CupertinoColors.secondaryLabel.resolveFrom(context),
          )
        : materialTextTheme.bodyMedium;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 72),
            const SizedBox(height: 24),
            Text(_title, textAlign: TextAlign.center, style: titleStyle),
            const SizedBox(height: 8),
            Text(_subtitle, textAlign: TextAlign.center, style: subtitleStyle),
          ],
        ),
      ),
    );
  }
}
