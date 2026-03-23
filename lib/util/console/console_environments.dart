import 'package:flutter/material.dart';

import '../../app/config/environment.dart';
import '../dependancies.dart';

class ConsoleEnvironments extends StatefulWidget {
  const ConsoleEnvironments({Key? key}) : super(key: key);

  @override
  _ConsoleEnvironmentsState createState() => _ConsoleEnvironmentsState();
}

class _ConsoleEnvironmentsState extends State<ConsoleEnvironments> {
  final currentEnvironment = getIt.get<Environment>();

  @override
  Widget build(BuildContext context) {
    final environments = Environment.values();
    return Scaffold(
      appBar: AppBar(title: const Text('Environments')),
      body: ListView.builder(
        itemCount: environments.length,
        itemBuilder: (context, index) {
          final environment = environments[index];
          return RadioListTile<Environment>(
            title: Text(environment.name),
            value: environment,
            groupValue: currentEnvironment,
            onChanged: (environment) => _setEnvironment(context, environment!),
          );
        },
      ),
    );
  }

  Future<void> _setEnvironment(
    BuildContext context,
    Environment environment,
  ) async {
    // Set new environment
    getIt
      ..unregister<Environment>(instance: currentEnvironment)
      ..registerSingleton<Environment>(environment);
    // Restart App
    // AutoRouter.of(context).root.popUntil((route) => false);
    // AutoRouter.of(context).root.navigateNamed(Routes.articles);
  }
}
