import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../themes/theme_cubit.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeCubit = context.watch<ThemeCubit>();

    bool isDarkMode = themeCubit.isDarkMode;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
      ),
      body: Column(children: [
        ListTile(
          title: Text("Dark Mode"),
          trailing: Switch(
            value: isDarkMode,
            onChanged: (value) {
              themeCubit.toggleTheme();
            },
          ),
        )
      ],)
    );
  }
}