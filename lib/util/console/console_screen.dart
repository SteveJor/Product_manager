import 'package:flutter/material.dart';
import 'package:logging_flutter/logging_flutter.dart';

import '../../app/navigation/routes.dart';

class ConsoleScreen extends StatelessWidget {
  const ConsoleScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final body = ListView(
      children: [
        ListTile(
          title: const Text('Logs'),
          trailing: Icon(
            Icons.chevron_right,
            color: Theme.of(context).colorScheme.primary,
          ),
          onTap: () => LogConsole.open(context),
        ),
        ListTile(
          title: const Text('Environments'),
          trailing: Icon(
            Icons.chevron_right,
            color: Theme.of(context).colorScheme.primary,
          ),
          onTap: () => _navigateTo(context, Routes.environments),
        ),
        ListTile(
          title: const Text('Logins'),
          trailing: Icon(
            Icons.chevron_right,
            color: Theme.of(context).colorScheme.primary,
          ),
          onTap: () => _navigateTo(context, Routes.logins),
        ),
        ListTile(
          title: const Text('QA Configs'),
          trailing: Icon(
            Icons.chevron_right,
            color: Theme.of(context).colorScheme.primary,
          ),
          onTap: () => _navigateTo(context, Routes.qaConfigs),
        ),
      ],
    );
    return Scaffold(
      appBar: AppBar(title: const Text('QA Console')),
      body: body,
    );
  }

  void _navigateTo(BuildContext context, String route) {
    //AutoRouter.of(context).navigateNamed(route);
  }
}
