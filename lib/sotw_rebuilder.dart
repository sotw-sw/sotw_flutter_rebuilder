import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class ReBuild with ChangeNotifier {
  void run() => notifyListeners();
}

class ReBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, Function() rebuild) builder;

  const ReBuilder({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ReBuild(),
      child: Builder(
        builder: (context) {
          final _ = watch(context);
          return builder(context, () => rebuild(context));
        },
      ),
    );
  }

  static ReBuild watch(BuildContext context) => context.watch<ReBuild>();
  static void rebuild(BuildContext context) => context.read<ReBuild>().run();
}
